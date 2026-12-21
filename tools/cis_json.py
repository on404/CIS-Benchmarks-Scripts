#!/usr/bin/env python3
"""Work with the benchmark JSON files.

  python3 tools/cis_json.py list [--search TEXT] [--category NAME]
  python3 tools/cis_json.py show FOLDER_OR_FILE [--level L1] [--number 1.1] [--search TEXT]
                                [--fields Number,Title,Levels] [--format table|csv|json|jsonl] [--snake-case]
  python3 tools/cis_json.py validate [FILE...] [--strict]
  python3 tools/cis_json.py stats

FOLDER_OR_FILE can be a benchmark folder, its JSON file, or part of a folder name ("ubuntu-linux-24.04-lts-v2").
--level matches any entry of Levels (L1, L2, "L1 Server", "CAT II", ...).
--number matches the number and everything under it (--number 5.2 gives 5.2, 5.2.1, 5.2.1.3, ...).
--snake-case writes keys as number, level, levels, title, profile_applicability, ...
validate uses the jsonschema package when it is installed (pip install jsonschema), and with --strict needs it.
"""
import argparse
import csv
import json
import os
import re
import signal
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
SCHEMA = os.path.join(ROOT, 'schema', 'benchmark.schema.json')
SKIP = {'.git', '.github', 'tools', 'schema'}


def all_json():
    for cat in sorted(os.listdir(ROOT)):
        p = os.path.join(ROOT, cat)
        if cat in SKIP or cat.startswith('.') or not os.path.isdir(p):
            continue
        for folder in sorted(os.listdir(p)):
            d = os.path.join(p, folder)
            if os.path.isdir(d):
                for f in os.listdir(d):
                    if f.endswith('.json'):
                        yield cat, folder, os.path.join(d, f)


def load(path):
    with open(path, encoding='utf-8') as f:
        return json.load(f)


def resolve(target):
    for c in (target, os.path.join(ROOT, target)):
        if os.path.isfile(c) and c.endswith('.json'):
            return c
        if os.path.isdir(c):
            js = [f for f in os.listdir(c) if f.endswith('.json')]
            if len(js) == 1:
                return os.path.join(c, js[0])
    hits = [p for cat, folder, p in all_json() if target.lower() in folder.lower()]
    if len(hits) == 1:
        return hits[0]
    if not hits:
        sys.exit('No benchmark matches "%s". Try: cis_json.py list --search WORD' % target)
    sys.exit('"%s" matches %d benchmarks:\n  %s' % (target, len(hits), '\n  '.join(
        os.path.relpath(os.path.dirname(h), ROOT) for h in hits)))


def snake(key):
    return re.sub(r'[^a-z0-9]+', '_', key.lower()).strip('_')


def cmd_list(a):
    rows = []
    for cat, folder, path in all_json():
        if a.category and a.category.lower() not in cat.lower():
            continue
        if a.search and a.search.lower() not in folder.lower():
            continue
        data = load(path)
        rows.append((cat, folder, len(data['recommendations'])))
    for cat, folder, n in rows:
        print('%-20s %-75s %5d' % (cat, folder, n))
    print('%d benchmarks' % len(rows), file=sys.stderr)


def matches(r, a):
    if a.level and not any(a.level.lower() == x.lower() or x.lower().startswith(a.level.lower() + ' ')
                           for x in r.get('Levels') or [r.get('Level', '')]):
        return False
    if a.number and not (r.get('Number') == a.number or (r.get('Number') or '').startswith(a.number + '.')):
        return False
    if a.search:
        text = ' '.join(str(v) for v in r.values()).lower()
        if a.search.lower() not in text:
            return False
    return True


def cmd_show(a):
    data = load(resolve(a.target))
    recs = [r for r in data['recommendations'] if matches(r, a)]
    fields = a.fields.split(',') if a.fields else None
    out = []
    for r in recs:
        row = {k: r.get(k, '') for k in fields} if fields else dict(r)
        if a.snake_case:
            row = {snake(k): v for k, v in row.items()}
        out.append(row)
    if a.format == 'json':
        json.dump(out, sys.stdout, indent=2, ensure_ascii=False)
        print()
    elif a.format == 'jsonl':
        for row in out:
            print(json.dumps(row, ensure_ascii=False))
    elif a.format == 'csv':
        keys = list(out[0].keys()) if out else (fields or [])
        w = csv.DictWriter(sys.stdout, fieldnames=keys, extrasaction='ignore')
        w.writeheader()
        for row in out:
            w.writerow({k: '; '.join(v) if isinstance(v, list) else v for k, v in row.items()})
    else:
        for r in recs:
            print('%-12s %-24s %s' % (r.get('Number', ''), ', '.join(r.get('Levels') or [r.get('Level', '')])[:24],
                                      r.get('Title', '')))
    print('%d of %d recommendations' % (len(recs), len(data['recommendations'])), file=sys.stderr)


def cmd_validate(a):
    schema = load(SCHEMA)
    try:
        import jsonschema
    except ImportError:
        jsonschema = None
        if a.strict:
            sys.exit('--strict needs the jsonschema package: pip install jsonschema')
        print('jsonschema is not installed, so only the basic checks run (pip install jsonschema)', file=sys.stderr)
    paths = [resolve(p) for p in a.files] if a.files else [p for _, _, p in all_json()]
    bad = 0
    for p in paths:
        rel = os.path.relpath(p, ROOT)
        try:
            data = load(p)
        except ValueError as e:
            print('ERROR %s: %s' % (rel, e))
            bad += 1
            continue
        problems = []
        if jsonschema:
            v = jsonschema.Draft202012Validator(schema)
            problems = ['%s: %s' % ('/'.join(str(x) for x in e.absolute_path), e.message)
                        for e in sorted(v.iter_errors(data), key=lambda e: list(e.absolute_path))[:5]]
        else:
            for k in schema['required']:
                if k not in data:
                    problems.append('missing ' + k)
            for i, r in enumerate(data.get('recommendations', [])):
                for k in schema['$defs']['recommendation']['required']:
                    if k not in r:
                        problems.append('recommendations/%d: missing %s' % (i, k))
        if problems:
            bad += 1
            for x in problems:
                print('ERROR %s %s' % (rel, x))
    print('%d files checked, %d with errors' % (len(paths), bad))
    sys.exit(1 if bad else 0)


def cmd_stats(a):
    total = 0
    levels = {}
    for _, _, p in all_json():
        for r in load(p)['recommendations']:
            total += 1
            for x in r.get('Levels') or ['(none)']:
                levels[x] = levels.get(x, 0) + 1
    print('%d recommendations' % total)
    for k, v in sorted(levels.items(), key=lambda kv: -kv[1])[:30]:
        print('%7d  %s' % (v, k))


def main():
    if hasattr(signal, 'SIGPIPE'):
        signal.signal(signal.SIGPIPE, signal.SIG_DFL)  # quiet when piped into head
    ap = argparse.ArgumentParser(description='Work with the benchmark JSON files.',
                                 formatter_class=argparse.RawDescriptionHelpFormatter, epilog=__doc__)
    sub = ap.add_subparsers(dest='cmd', required=True)
    p = sub.add_parser('list', help='list the benchmarks')
    p.add_argument('--search')
    p.add_argument('--category')
    p.set_defaults(fn=cmd_list)
    p = sub.add_parser('show', help='show or export the recommendations of one benchmark')
    p.add_argument('target')
    p.add_argument('--level')
    p.add_argument('--number')
    p.add_argument('--search')
    p.add_argument('--fields')
    p.add_argument('--format', choices=['table', 'csv', 'json', 'jsonl'], default='table')
    p.add_argument('--snake-case', action='store_true')
    p.set_defaults(fn=cmd_show)
    p = sub.add_parser('validate', help='check JSON files against schema/benchmark.schema.json')
    p.add_argument('files', nargs='*')
    p.add_argument('--strict', action='store_true', help='fail when jsonschema is not installed')
    p.set_defaults(fn=cmd_validate)
    p = sub.add_parser('stats', help='count recommendations by level')
    p.set_defaults(fn=cmd_stats)
    a = ap.parse_args()
    a.fn(a)


if __name__ == '__main__':
    main()
