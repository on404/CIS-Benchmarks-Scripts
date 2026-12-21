#!/usr/bin/env python3
"""Check the whole repo. Exit code 1 when an error is found.

    python3 tools/check_repo.py            all checks
    python3 tools/check_repo.py --quick    skip the bash syntax check of every setting

Errors: broken folder layout or file names, BENCHMARKS.md out of step, JSON not matching
schema/benchmark.schema.json, scripts without --check/--undo, ready settings that do not parse,
typographic quotes in commands, archive labels out of order.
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
    ready = set()
    for b in blocks:
        where = '%s setting %s' % (rel, b.group('id'))
        if TYPO.search(b.group('code')):
            err('typographic quotes or dashes in commands', where)
        if b.group('state') == 'ready':
            ready.add(b.group('id'))
            if bash:
                r = subprocess.run([bash, '-n'], input=b.group('code'), capture_output=True, text=True)
                if r.returncode:
                    err('ready setting does not parse (move it to review or fix it)', '%s: %s' % (
                        where, r.stderr.strip().splitlines()[-1][:120] if r.stderr.strip() else ''))
        if b.group('check') and bash:
            r = subprocess.run(['sh', '-n'], input=b.group('check'), capture_output=True, text=True)
            if r.returncode:
                err('check does not parse', where)
    return ready


def check_powershell(rel, path):
    text = read(path)
    for p in ('[switch]$Audit', '[string]$Undo', 'function Restore-RegistryBackup'):
        if p not in text:
            err('PowerShell script without -Audit and -Undo', rel)
            break


# --- folders, names, BENCHMARKS.md ---------------------------------------------------
def version_key(folder):
    m = re.match(r'^(.*)-v(\d+(?:\.\d+)*)(-archive)?$', folder)
    return (m.group(1), tuple(int(x) for x in m.group(2).split('.')), bool(m.group(3))) if m else None


def main():
    ap = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    ap.add_argument('--quick', action='store_true', help='skip the bash syntax check of every setting')
    a = ap.parse_args()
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
        if f.endswith('-archive') and js and not re.search(r'_archive\.json$', js[0], re.I):
            err('archive folder with files not named _ARCHIVE', rel)
        data = check_json(os.path.join(rel, js[0]), os.path.join(d, js[0])) if len(js) == 1 else None
        ready = set()
        for s in sh:
            ready |= check_shell(os.path.join(rel, s), os.path.join(d, s), bash)
        for s in ps:
            check_powershell(os.path.join(rel, s), os.path.join(d, s))
        found[rel] = (len(data['recommendations']) if data else None, len(ready), bool(sh), bool(ps))
        k = version_key(f)
        if k:
            groups[k[0]].append((k[1], k[2], rel))
        else:
            warn('folder name has no version (the PDF had none)', rel)

    for product, items in groups.items():
        newest_archived = max([v for v, arch, _ in items if arch], default=None)
        for v, arch, rel in items:
            if newest_archived and not arch and v < newest_archived:
                err('older version not labelled archive', rel)

    bm = read(os.path.join(ROOT, 'BENCHMARKS.md'))
    rows = re.findall(r'^\| \[([^\]]+)\]\(([^)]+)\) \| (\d+) \| (\d+) \| ([^|]+?) \|$', bm, re.M)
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
        if not rel.startswith(rel.split('/')[0]) or ('## ' + rel.split('/')[0]) not in bm:
            err('BENCHMARKS.md section missing', rel)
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
