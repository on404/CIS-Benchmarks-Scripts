#!/usr/bin/env bash
# Run on Ubuntu 24.04 (the GitHub runner): list, --check, apply one setting twice, check it, undo it.
set -eu
here=$(cd "$(dirname "$0")/.." && pwd)
script=$(ls "$here"/Operating\ Systems/CIS-Ubuntu-Linux-24.04-LTS-v*/l1_ubuntu_linux_24_04_lts_*.sh | tail -n 1)
id=$(grep -m 1 "^setting .* 'Ensure cramfs kernel module" "$script" | cut -d' ' -f2)
conf=/etc/modprobe.d/60-cramfs.conf
work=$(mktemp -d); cd "$work"
echo "Script: $script, setting $id"

"$script" > list.txt
grep -q '^\[ready\]' list.txt
"$script" --check > check.txt || true
ls ./*-check-*.csv
grep -q ',pass,\|,fail,' ./*-check-*.csv

had=0; [ -e "$conf" ] && had=1
sudo "$script" --apply --only "$id" | tee apply.txt
backup=$(ls -d "$work"/*-backup-* | head -n 1)
sudo test -f "$backup/changes.txt"
# The backup holds a copy of /etc, so only root can read it
if [ "$(id -u)" != 0 ] && "$script" --undo "$backup" > /dev/null 2>&1; then echo "a normal user could read the backup"; exit 1; fi
sudo "$script" --apply --only "$id" --no-backup
[ "$(grep -c '^install cramfs /bin/false$' "$conf")" = 1 ] || { echo "a second run added the line again"; exit 1; }
"$script" --check --only "$id"

sudo "$script" --undo "$backup" | grep -q 'Nothing was changed'
sudo "$script" --undo "$backup" --apply
if [ "$had" = 0 ] && [ -e "$conf" ]; then echo "undo left $conf behind"; exit 1; fi
if "$script" --check --only "$id" > /dev/null; then echo "the check passes after undo"; exit 1; fi
echo "Ubuntu test passed"
