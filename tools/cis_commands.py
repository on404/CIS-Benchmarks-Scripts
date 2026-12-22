#!/usr/bin/env python3
"""Pick settings from a command file (.cfg, .sql or .txt), where every setting is commented out.

    python3 tools/cis_commands.py FILE                        list the settings
    python3 tools/cis_commands.py FILE --show                 list them with their commands
    python3 tools/cis_commands.py FILE --only 1.1.1,1.1.2     print the commands of these settings, ready to paste
        --set 'interface=Gi0/1'                               fill in the value <interface> or {interface}
        --force                                               print them even with values left to fill in

It only prints text. It never connects to a device or a database.
"""
import argparse
import re
import sys

HEAD = re.compile(r'^(\S+) === (\S+) \| (\w+) \| (.*)$')
HOLE = re.compile(r'<[\'"]?[A-Za-z][^<>\n]*>|\{[A-Za-z][^{}\n]*\}')


def read(path):
    """[(number, state, title, why, [command, ...])]"""
    out = []
    with open(path, encoding='utf-8') as f:
        for line in f.read().split('\n'):
            m = HEAD.match(line)
            if m:
                mark = m.group(1)
                out.append((m.group(2), m.group(3), m.group(4), [], []))
            elif out and line.startswith(mark + ' why: ') and not out[-1][3]:
                out[-1][3].append(line[len(mark) + 6:])
            elif out and line.startswith(mark):
                out[-1][4].append(line[len(mark) + 1:])
    return out


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument('file')
    ap.add_argument('--show', action='store_true')
    ap.add_argument('--only', default='')
    ap.add_argument('--set', action='append', default=[], metavar='NAME=VALUE')
    ap.add_argument('--force', action='store_true')
    a = ap.parse_args()
    settings = read(a.file)
    if not settings:
        sys.exit('No settings found in ' + a.file)
    if not a.only:
        for number, state, title, why, commands in settings:
            print('[%s] %s %s - %s' % (state, number, title, ' '.join(why)))
            if a.show:
                print('\n'.join('      ' + c for c in commands))
        print('%d settings. To print the commands of some: --only %s' % (len(settings), settings[0][0]))
        return
    wanted = [x.strip() for x in a.only.split(',') if x.strip()]
    known = {s[0]: s for s in settings}
    missing = [x for x in wanted if x not in known]
    if missing:
        sys.exit('Not in this file: ' + ', '.join(missing))
    text = '\n'.join('\n'.join(known[x][4]) for x in wanted)
    for pair in a.set:
        name, eq, value = pair.partition('=')
        if not eq:
            sys.exit('--set needs NAME=VALUE')
        if '<%s>' % name not in text and '{%s}' % name not in text:
            sys.exit('There is no <%s> in these settings' % name)
        text = text.replace('<%s>' % name, value).replace('{%s}' % name, value)
    holes = sorted(set(HOLE.findall(text)))
    if holes and not a.force:
        sys.exit('Fill in these values first with --set, or use --force: ' + ', '.join(holes))
    print(text)


if __name__ == '__main__':
    main()
