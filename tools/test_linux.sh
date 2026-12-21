#!/usr/bin/env bash
# Test one Linux benchmark's Level 1 script on the system it is for: list the settings,
# --check, apply the cramfs setting twice, check it, then undo it.
#   bash tools/test_linux.sh "Operating Systems/CIS-Ubuntu-Linux-24.04-LTS-v*"
# Runs as root (in a container) or as a user with sudo (on a CI runner).
set -eu
here=$(cd "$(dirname "$0")/.." && pwd)
pattern=${1:?give the benchmark folder, for example "Operating Systems/CIS-Debian-Linux-12-v*"}
# Expand the pattern, splitting on new lines only (folder names have spaces); keep the newest
script=""
IFS='
'
# shellcheck disable=SC2231 # the pattern is meant to expand
for f in $here/$pattern/l1_*.sh; do
    case "$f" in *-archive/*) ;; *) [ -f "$f" ] && script=$f ;; esac
done
unset IFS
[ -n "$script" ] || { echo "no Level 1 script matches $pattern"; exit 1; }
id=$(grep -m 1 "^setting .* ready 'Ensure cramfs kernel module" "$script" | cut -d' ' -f2)
[ -n "$id" ] || { echo "no ready cramfs setting in $script"; exit 1; }
conf=/etc/modprobe.d/60-cramfs.conf
if [ "$(id -u)" = 0 ]; then SUDO=""; else SUDO=sudo; fi
work=$(mktemp -d); cd "$work"
echo "Script: $script, setting $id"

"$script" > list.txt
grep -q '^\[ready\]' list.txt
"$script" --show > show.txt
grep -q 'cis_add_lines' show.txt
"$script" --check > check.txt || true
ls ./*-check-*.csv
grep -q ',pass,\|,fail,' ./*-check-*.csv

had=0; [ -e "$conf" ] && had=1
$SUDO "$script" --apply --only "$id" | tee apply.txt
backup=$(find "$work" -maxdepth 1 -name "*-backup-*" | head -n 1)
$SUDO test -f "$backup/changes.txt"
# The backup holds a copy of /etc, so only root can read it
if [ "$(id -u)" != 0 ] && "$script" --undo "$backup" > /dev/null 2>&1; then echo "a normal user could read the backup"; exit 1; fi
$SUDO "$script" --apply --only "$id" --no-backup
[ "$(grep -c '^install cramfs /bin/false$' "$conf")" = 1 ] || { echo "a second run added the line again"; exit 1; }
"$script" --check --only "$id"

$SUDO "$script" --undo "$backup" | grep -q 'Nothing was changed'
$SUDO "$script" --undo "$backup" --apply
if [ "$had" = 0 ] && [ -e "$conf" ]; then echo "undo left $conf behind"; exit 1; fi
if "$script" --check --only "$id" > /dev/null; then echo "the check passes after undo"; exit 1; fi
echo "Test passed: $script"
