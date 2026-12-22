#!/usr/bin/env python3
"""Check the whole repo. Exit code 1 when an error is found.

    python3 tools/check_repo.py            all checks
    python3 tools/check_repo.py --quick    skip the bash syntax check of every setting
    python3 tools/check_repo.py --shellcheck    also run ShellCheck on the commands of every ready setting

Errors: broken folder layout or file names, BENCHMARKS.md out of step, JSON not matching
schema/benchmark.schema.json, scripts without --check/--undo, ready settings that do not parse,
typographic quotes in commands, command files with a line that is not commented out, risky commands in ready settings, file names with
leftovers (_PDF, __imported__, _Archive, V1.0), older versions not labelled archive,
one product spelled two ways, scripts whose shared code differs, ready settings that change nothing.
Warnings: recommendations with no audit or remediation text.
"""
import argparse
import collections
import json
import os
import re
import shutil
import subprocess
import sys
import tempfile
import urllib.parse

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
CATEGORIES = ['Cloud Providers', 'DISA STIG', 'Desktop Software', 'DevSecOps Tools', 'Mobile Devices',
              'Network Devices', 'Operating Systems', 'Server Software', 'Storage Devices', 'Uncategorized']
BLOCK = re.compile(
    r"(?:^check_for <<'CIS_CHECK'\n(?P<check>.*?)\nCIS_CHECK\n)?"
    r"^setting (?P<id>\S+) (?P<role>\S+) (?P<state>ready|review) '(?P<title>(?:[^']|'\\'')*)' "
    r"'(?P<reason>(?:[^']|'\\'')*)' <<'CIS_COMMANDS'\n(?P<code>.*?)\nCIS_COMMANDS$", re.M | re.S)
SAFE_NAME = re.compile(r'^[A-Za-z0-9._-]+$')
TYPO = re.compile('[\u201c\u201d\u201e\u2018\u2019\u2013\u2014\ufb01\ufb02]')
# Commands that must not be in a ready setting. Settings run as root, without a terminal.
RISKY = [
    (re.compile(r'ca-certificates\.conf'), 'edits /etc/ca-certificates.conf, which can turn off every trusted CA'),
    (re.compile(r'-exec chmod -R\b'), 'runs chmod -R from find, which can reset every file under a system folder'),
    (re.compile(r'\bsed -i[A-Za-z]'), 'joins a letter to sed -i (such as -iE), which sed reads as a backup suffix'),
    (re.compile(r'\b(apt-get|apt|dnf|yum|tdnf|zypper)\s+(install|remove|purge|erase)\b'
                r'(?![^\n]*\s(-y|--yes|--assumeyes|-n|--non-interactive)\b)'),
     'runs a package command without -y, so it stops at the prompt'),
    (re.compile(r'>>\s*"?/etc/'), 'adds a line on every run; use cis_add_lines'),
    (re.compile(r'>\s*/etc/resolv\.conf'), 'empties the DNS settings'),
    (re.compile(r'l_value="[^"]*\|'), 'sets one of several values that CIS accepts, so it can replace a good one'),
    (re.compile(r'(?:\bmkdir|-exec|>)[ \t]*$', re.M), 'has a command that was cut off at the end of a line'),
    (re.compile(r'\[[A-Z][A-Z _]{3,}[\]}]'), 'has a placeholder to fill in'),
    (re.compile(r'systemctl[^\n]*\b(enable|start)\b[^\n]*\bip6?tables\b'), 'starts a firewall, which can cut off remote access'),
    (re.compile(r"\.keytab'|find (-L )?/ [^\n]*(-exec rm\b|\| xargs rm\b)"), 'deletes files that people may need to sign in, or outside the backup'),
]
# A ready setting that only makes a service or the kernel read its files again changes nothing
RELOAD = re.compile(r'^\s*(set -e|:|#.*|export .*|(sudo )?(sysctl --system|systemctl (daemon-reload|(re(start|load)|reload-or-restart) \S+)|'
                    r'dconf update|augenrules --load))?\s*$')
BAD_FILE_NAME = re.compile(r'(_PDF|_FINAL_UPDATE|__|\._|_Archive|_ARCHVE|_V\d+\.\d|[Bb]enchmarkv|_benchmark_|_BENCHMARK_)')
QUICK = False

SHELLCHECK = {}      # code of each ready setting: the first place that has it
SHARED = collections.defaultdict(lambda: collections.defaultdict(list))     # kind of script: {shared code: scripts}

errors = collections.defaultdict(list)
warnings = collections.defaultdict(list)


def err(kind, msg):
    errors[kind].append(msg)


def warn(kind, msg):
    warnings[kind].append(msg)


def read(p):
    with open(p, encoding='utf-8-sig') as f:
        return f.read()


def find_bash4():
    for c in [shutil.which('bash'), '/opt/homebrew/bin/bash', '/usr/local/bin/bash', '/bin/bash']:
        if c and os.path.exists(c):
            try:
                v = subprocess.run([c, '-c', 'echo ${BASH_VERSINFO[0]}'], capture_output=True, text=True).stdout
                if int(v.strip() or 0) >= 4:
                    return c
            except (OSError, ValueError):
                pass
    return None


def folders():
    for c in CATEGORIES:
        p = os.path.join(ROOT, c)
        if os.path.isdir(p):
            for f in sorted(os.listdir(p)):
                if os.path.isdir(os.path.join(p, f)):
                    yield c, f


# --- JSON, the same rules as schema/benchmark.schema.json ------------------------
RECOMMENDATION_KEYS = {'Number', 'Level', 'Levels', 'Title', 'Profile Applicability', 'Description', 'Rationale',
                       'Impact', 'Audit', 'Remediation', 'Default Value', 'References', 'Additional Information'}


def check_json(rel, path):
    try:
        data = json.loads(read(path))
    except ValueError as e:
        err('JSON does not parse', '%s: %s' % (rel, e))
        return None
    for k, t in [('schema_version', int), ('document_title', str), ('document_version', str), ('recommendations', list)]:
        if not isinstance(data.get(k), t):
            err('JSON does not match the schema', '%s: "%s" is missing or not a %s' % (rel, k, t.__name__))
    extra = set(data) - {'schema_version', 'document_title', 'document_version', 'recommendations'}
    if extra:
        err('JSON does not match the schema', '%s: unknown keys %s' % (rel, sorted(extra)))
    recs = data.get('recommendations') or []
    numbers = collections.Counter()
    for i, r in enumerate(recs):
        where = '%s: recommendation %d' % (rel, i + 1)
        if not isinstance(r, dict):
            err('JSON does not match the schema', where + ' is not an object')
            continue
        for k in ('Number', 'Level', 'Title'):
            if not isinstance(r.get(k), str):
                err('JSON does not match the schema', '%s has no %s' % (where, k))
        if not isinstance(r.get('Levels'), list) or not all(isinstance(x, str) for x in r.get('Levels', [])):
            err('JSON does not match the schema', where + ': Levels must be a list of text')
        for k, v in r.items():
            if k not in RECOMMENDATION_KEYS:
                err('JSON does not match the schema', '%s: unknown key "%s"' % (where, k))
            elif k != 'Levels' and not isinstance(v, str):
                err('JSON does not match the schema', '%s: %s must be text' % (where, k))
        numbers[r.get('Number')] += 1
        for k in ('Audit', 'Remediation'):
            if not (r.get(k) or '').strip():
                warn('no %s text (check the PDF)' % k, '%s %s' % (rel, r.get('Number')))
    for n, c in numbers.items():
        if c > 1:
            err('duplicate recommendation numbers', '%s: %s' % (rel, n))
    return data


# --- scripts ----------------------------------------------------------------------
def check_shell(rel, path, bash):
    text = read(path)
    if 'check_for() {' not in text or '--undo' not in text:
        err('shell script without --check and --undo', rel)
    if not os.access(path, os.X_OK):
        err('shell script is not executable (chmod +x)', rel)
    blocks = list(BLOCK.finditer(text))
    m = re.search(r'^TOTAL=(\d+);', text, re.M)
    if not m or int(m.group(1)) != len(blocks):
        err('TOTAL does not match the number of settings', '%s: TOTAL=%s, %d settings' % (rel, m and m.group(1), len(blocks)))
    # Everything around the settings must be the same in every script
    rest = BLOCK.sub('', text)
    rest = rest[rest.index('\nAPPLY=0;'):] if '\nAPPLY=0;' in rest else rest
    rest = re.sub(r"(?m)^(NEED_ROOT=|NAME='|TOTAL=\d).*$", '', rest)
    SHARED['shell'][re.sub(r'\n+', '\n', rest)].append(rel)
    ready = set()
    for b in blocks:
        where = '%s setting %s' % (rel, b.group('id'))
        if re.search(r'(?m)^cis_sysctl \S+\.flush ', b.group('check') or ''):
            err('check that can never pass', where)
        if TYPO.search(b.group('code')):
            err('typographic quotes or dashes in commands', where)
        if b.group('state') == 'ready':
            ready.add(b.group('id'))
            SHELLCHECK.setdefault(b.group('code'), where)
            if not b.group('check') and all(RELOAD.match(x) for x in b.group('code').split('\n')):
                err('ready setting that only reloads a service and changes nothing', where)
            for pattern, why in RISKY:
                if pattern.search(b.group('code')):
                    err('risky command in a ready setting (fix it or move it to review)', '%s: %s' % (where, why))
            if bash:
                r = subprocess.run([bash, '-n'], input=b.group('code'), capture_output=True, text=True)
                if r.returncode:
                    err('ready setting does not parse (move it to review or fix it)', '%s: %s' % (
                        where, r.stderr.strip().splitlines()[-1][:120] if r.stderr.strip() else ''))
        if b.group('check') and not QUICK:
            r = subprocess.run(['sh', '-n'], input=b.group('check'), capture_output=True, text=True)
            if r.returncode:
                err('check does not parse', where)
    return ready


def check_powershell(rel, path):
    text = read(path).replace('\r\n', '\n')
    if re.search('(?m)^    @\\{ Id = .*[\u2018\u2019]', text):
        err('curly quote in a PowerShell text, which ends the text there', rel)
    if 'function Restore-RegistryBackup' in text:
        code = text[text.index('\n$script:Applied = 0\n'):]
        code = re.sub(r"-Activity '(?:[^']|\'\')*'|'(?:[^']|\'\')* finished: '", '', code)
        SHARED['PowerShell'][re.sub(r'\$[a-z0-9]+(hklm|hku|policy)\b', r'$\1', code)].append(rel)
        if re.search(r"Value = '(does not exist|containing )", text):
            err('PowerShell rule writes a description as the value', rel)
        if re.search(r"(?m)^    @\{ Id = .*; Key = '[^']*(Criteria:|If the value|Value for )", text):
            err('PowerShell rule with page text in the registry path', rel)
        title = ''
        for line in text.split('\n'):
            if re.match(r'    # \d', line):
                title = line
            only = re.search(r'\((?:STIG )?(MS|DC)[ -]*only\)', title, re.I)
            if only and line.startswith('    @{') and "Role = '%s'" % only.group(1).upper() not in line:
                err('PowerShell rule for domain controllers or member servers without its role', '%s:%s' % (rel, title[5:80]))
    if '  The commands from the benchmark, one setting at a time. Nothing changes without -Apply.' in text:
        for p in ('[switch]$Apply', '[string[]]$Only', 'if ($Apply -and $chosen.Count -eq 0)'):
            if p not in text:
                err('PowerShell command script without -Apply and -Only', rel)
                break
        return
    for p in ('[switch]$Audit', '[string]$Undo', 'function Restore-RegistryBackup'):
        if p not in text:
            err('PowerShell script without -Audit and -Undo', rel)
            break


def check_commands(rel, path, numbers):
    """Device, SQL and system command files: every line must be commented out, so the file changes nothing."""
    lines = read(path).split('\n')
    mark = lines[0].split(' ')[0]
    if mark not in ('!', '#', '--', '*'):
        err('command file does not start with a comment', rel)
        return
    found = 0
    for n, line in enumerate(lines, 1):
        if line and not (line == mark or line.startswith(mark + ' ')):
            err('command file has a line that is not commented out', '%s:%d' % (rel, n))
        m = re.match(re.escape(mark) + r' === (\S+) \| review \| ', line)
        if m:
            found += 1
            if m.group(1) not in numbers:
                err('command file has a setting the JSON does not have', '%s: %s' % (rel, m.group(1)))
    if not found:
        err('command file without settings', rel)


def run_shellcheck():
    """ShellCheck cannot see the commands inside the scripts, because they are quoted text. Give it each one as a file."""
    if not shutil.which('shellcheck'):
        sys.exit('--shellcheck needs shellcheck')
    with tempfile.TemporaryDirectory() as tmp:
        names = {}
        for i, (code, where) in enumerate(SHELLCHECK.items()):
            names['%d.sh' % i] = where
            with open(os.path.join(tmp, '%d.sh' % i), 'w', encoding='utf-8') as f:
                f.write(('' if code.startswith('#!') else '#!/usr/bin/env bash\n') + code + '\n')
        files = sorted(names)
        for i in range(0, len(files), 200):
            r = subprocess.run(['shellcheck', '-S', 'error', '-f', 'gcc'] + files[i:i + 200], cwd=tmp, capture_output=True, text=True)
            for line in r.stdout.splitlines():
                err('ShellCheck error in a ready setting', '%s: %s' % (names.get(line.split(':')[0], '?'), line.split(': ', 1)[-1]))
    print('ShellCheck read the commands of %d ready settings.' % len(names))


# --- folders, names, BENCHMARKS.md ---------------------------------------------------
def version_key(folder):
    m = re.match(r'^(.*)-v(\d+(?:\.\d+)*)(-archive)?$', folder)
    return (m.group(1), tuple(int(x) for x in m.group(2).split('.')), bool(m.group(3))) if m else None


def main():
    ap = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    ap.add_argument('--quick', action='store_true', help='skip the bash syntax check of every setting')
    ap.add_argument('--shellcheck', action='store_true', help='also run ShellCheck on the commands of every ready setting')
    a = ap.parse_args()
    global QUICK
    QUICK = a.quick
    bash = None if a.quick else find_bash4()
    if not a.quick and not bash:
        warn('bash 4 or newer not found, so settings were not syntax-checked', 'install it (brew install bash) or let CI run it')

    found = {}
    groups = collections.defaultdict(list)
    for cat, f in folders():
        rel = os.path.join(cat, f)
        d = os.path.join(ROOT, rel)
        files = sorted(os.listdir(d))
        for x in files:
            if not SAFE_NAME.match(x):
                err('file names with spaces or symbols', os.path.join(rel, x))
        js = [x for x in files if x.endswith('.json')]
        xs = [x for x in files if x.endswith('.xlsx')]
        sh = [x for x in files if x.endswith('.sh')]
        ps = [x for x in files if x.endswith('.ps1')]
        if len(js) != 1 or len(xs) != 1:
            err('folder needs exactly one .json and one .xlsx', rel)
        if 'README.md' not in files:
            err('folder without README.md', rel)
        if 'remediation.md' not in files:
            err('folder without remediation.md', rel)
        if re.search(r'-STIG(-|$)', f) and cat != 'DISA STIG':
            err('STIG benchmark outside the DISA STIG folder', rel)
        if f.endswith('-archive') and js and not js[0].endswith('_ARCHIVE.json'):
            err('archive folder with files not named _ARCHIVE', rel)
        if not f.endswith('-archive') and js and js[0].endswith('_ARCHIVE.json'):
            err('files named _ARCHIVE in a folder not labelled -archive', rel)
        if len(js) == 1 and len(xs) == 1 and js[0][:-5] != xs[0][:-5]:
            err('the .json and .xlsx have different names', rel)
        for x in js + xs:
            if BAD_FILE_NAME.search(x) or 'Benchmark' not in x:
                err('file name is not CIS_<Product>_Benchmark_v<version>[_ARCHIVE]', os.path.join(rel, x))
        data = check_json(os.path.join(rel, js[0]), os.path.join(d, js[0])) if len(js) == 1 else None
        ready = set()
        for s in sh:
            ready |= check_shell(os.path.join(rel, s), os.path.join(d, s), bash)
        for s in ps:
            check_powershell(os.path.join(rel, s), os.path.join(d, s))
        numbers = {r.get('Number') for r in data['recommendations']} if data else set()
        for s in files:
            if s.endswith(('.cfg', '.sql', '.txt')):
                check_commands(os.path.join(rel, s), os.path.join(d, s), numbers)
        found[rel] = (len(data['recommendations']) if data else None, len(ready), bool(sh), bool(ps))
        k = version_key(f)
        if k:
            groups[(cat, k[0].lower())].append((k[1], k[2], rel, k[0]))
        else:
            warn('folder name has no version (the PDF had none)', rel)

    for kind, versions in SHARED.items():
        for rels in sorted(versions.values(), key=len)[:-1]:
            for rel in rels:
                err('%s script whose shared code differs from the others' % kind, rel)
    if a.shellcheck:
        run_shellcheck()

    for product, items in groups.items():
        newest = max(v for v, arch, _, _ in items)
        for v, arch, rel, _ in items:
            if not arch and v < newest:
                err('older version not labelled archive (a newer version is here)', rel)
        spellings = sorted({name for _, _, _, name in items})
        if len(spellings) > 1:
            err('one product spelled more than one way', ', '.join(spellings))

    bm = read(os.path.join(ROOT, 'BENCHMARKS.md'))
    row_re = r'^\| \[([^\]]+)\]\(([^)]+)\) \| (\d+) \| (\d+) \| ([^|]+?) \|$'
    rows = re.findall(row_re, bm, re.M)
    section_of = {}
    for part in re.split(r'(?m)^## ', bm)[1:]:
        title = part.split('\n', 1)[0].strip()
        for row in re.findall(row_re, part, re.M):
            section_of[urllib.parse.unquote(row[1])] = title
    listed = collections.Counter(urllib.parse.unquote(l) for _, l, _, _, _ in rows)
    for rel, n in listed.items():
        if n > 1:
            err('BENCHMARKS.md lists a folder twice', rel)
        if rel not in found:
            err('BENCHMARKS.md links to a missing folder', rel)
    for rel in found:
        if rel not in listed:
            err('folder missing from BENCHMARKS.md', rel)
    for name, link, n, ready, rem in rows:
        rel = urllib.parse.unquote(link)
        if rel not in found:
            continue
        count, nready, has_sh, has_ps = found[rel]
        if count is not None and int(n) != count:
            err('BENCHMARKS.md recommendation count is wrong', '%s: %s, JSON has %d' % (rel, n, count))
        if has_sh and int(ready) != nready:
            err('BENCHMARKS.md ready count is wrong', '%s: %s, scripts have %d' % (rel, ready, nready))
        if section_of.get(rel) != rel.split('/')[0]:
            err('BENCHMARKS.md lists the folder under the wrong section', rel)
    m = re.search(r'^(\d+) benchmarks\.', bm, re.M)
    if not m or int(m.group(1)) != len(found):
        err('BENCHMARKS.md total is wrong', 'says %s, there are %d folders' % (m and m.group(1), len(found)))

    print('Checked %d benchmark folders.' % len(found))
    for kind, items in sorted(warnings.items()):
        print('warning: %s (%d)' % (kind, len(items)))
        for x in items[:5]:
            print('    ' + x)
        if len(items) > 5:
            print('    ... and %d more' % (len(items) - 5))
    for kind, items in sorted(errors.items()):
        print('ERROR: %s (%d)' % (kind, len(items)))
        for x in items[:20]:
            print('    ' + x)
        if len(items) > 20:
            print('    ... and %d more' % (len(items) - 20))
    if errors:
        print('%d errors.' % sum(len(v) for v in errors.values()))
        sys.exit(1)
    print('No errors.')


if __name__ == '__main__':
    main()
