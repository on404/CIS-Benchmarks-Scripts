#!/usr/bin/env bash
# CIS ISC BIND DNS Server 9.9 Benchmark v3.0.1 (archived) - settings without a level
# Made by cis_repo_builder.py from the commands in the benchmark.
#
#   ./all_isc_bind_dns_server_9_9_v3.sh                          list the settings, change nothing
#   ./all_isc_bind_dns_server_9_9_v3.sh --show                   list them with their commands
#   sudo ./all_isc_bind_dns_server_9_9_v3.sh --apply             run every "ready" setting
#   sudo ./all_isc_bind_dns_server_9_9_v3.sh --apply --only ID   run one setting, also a "review" one
#
# Other options: --profile server|workstation|master|worker|edge, --skip ID, --force (ignore the system check)
# Read the commands and test on a virtual machine first.

APPLY=0; SHOW=0; FORCE=0; PROFILE=""; ONLY=" "; SKIP=" "
NEED_ROOT=1; WANT_SYSTEM=''; WANT_ID=''; WANT_VERSION=''
need() { [ -n "$2" ] || { echo "$1 needs a value"; exit 2; }; }
while [ $# -gt 0 ]; do
    case "$1" in
        --apply) APPLY=1 ;;
        --show) SHOW=1 ;;
        --force) FORCE=1 ;;
        --profile) need "$1" "$2"; PROFILE="$2"; shift ;;
        --only) need "$1" "$2"; ONLY="$ONLY$2 "; shift ;;
        --skip) need "$1" "$2"; SKIP="$SKIP$2 "; shift ;;
        -h|--help) sed -n '2,13p' "$0"; exit 0 ;;
        *) echo "Unknown option: $1 (see --help)"; exit 2 ;;
    esac
    shift
done
case "$PROFILE" in ""|server|workstation|master|worker|edge) ;; *) echo "--profile must be server, workstation, master, worker or edge"; exit 2 ;; esac

if [ "$APPLY" = 1 ]; then
    [ "$NEED_ROOT" = 0 ] || [ "$(id -u)" = 0 ] || { echo "Run this with sudo."; exit 1; }
    system=$(uname -s); id=""; version=""
    if [ "$system" = Darwin ]; then
        id=macos; version=$(sw_vers -productVersion)
    elif [ "$system" = AIX ]; then
        version=$(oslevel)
    elif [ "$system" = FreeBSD ]; then
        version=$(uname -r)
    elif [ -r /etc/os-release ]; then
        id=$(. /etc/os-release; echo "$ID"); version=$(. /etc/os-release; echo "$VERSION_ID")
    fi
    match=1
    [ -z "$WANT_SYSTEM" ] || [ "$system" = "$WANT_SYSTEM" ] || match=0
    [ -z "$WANT_ID" ] || [ "$id" = "$WANT_ID" ] || match=0
    [ -z "$WANT_VERSION" ] || case "$version." in "$WANT_VERSION".*) ;; *) match=0 ;; esac
    if [ "$match" = 0 ] && [ "$FORCE" = 0 ]; then
        echo "This script is for ISC BIND DNS Server 9.9, but this computer runs $system $id $version."
        echo "Use the right script, or --force to run it anyway."
        exit 1
    fi
    LOG="$PWD/all_isc_bind_dns_server_9_9_v3-$(date +%Y%m%d-%H%M%S).log"
    WORK="${TMPDIR:-/tmp}/cis-$$-$RANDOM$RANDOM"
    (umask 077; mkdir "$WORK" && mkdir "$WORK/empty") || exit 1
    TMP="$WORK/commands"
    # Package managers must not stop to ask a question
    export DEBIAN_FRONTEND=noninteractive
    apt() { command apt-get -y "$@"; }; apt-get() { command apt-get -y "$@"; }
    dnf() { command dnf -y "$@"; }; yum() { command yum -y "$@"; }
    zypper() { command zypper --non-interactive "$@"; }
    export -f apt apt-get dnf yum zypper
    trap 'rm -rf "$WORK"' EXIT
fi
done_count=0; failed=0; review=0; other=0; ready=0

TOTAL=12; seen=0; LIVE=0; CLEAR=""; COLS=80
if [ "$APPLY" = 1 ] && [ -t 1 ]; then
    LIVE=1; CLEAR=$(printf '\r\033[K')
    COLS=$(tput cols 2>/dev/null) || COLS=80
    [ "${COLS:-0}" -gt 20 ] || COLS=80
fi

# The progress bar: one line that updates in place, only in a terminal
progress() {
    [ "$LIVE" = 1 ] || return 0
    local full=$((seen * 24 / TOTAL)) marks="########################" dots="........................" line
    line="[${marks:0:full}${dots:full}] $((seen * 100 / TOTAL))% $seen/$TOTAL | $1"
    printf '%s%s' "$CLEAR" "${line:0:$((COLS - 1))}"
}
say() { printf '%s%s\n' "$CLEAR" "$1"; }

# Run commands with the shell their first line names (ksh on AIX, for example), or else bash
run_with_shell() {
    local first shell
    first=$(head -n 1 "$1")
    shell=${first#\#!}; shell=${shell%% *}
    case "$first" in
        "#!"*/env\ *) shell=$(command -v "$(printf '%s' "${first#*env }" | cut -d' ' -f1)") ;;
    esac
    if [ "${first:0:2}" = "#!" ] && [ -n "$shell" ] && [ -x "$shell" ]; then "$shell" "$1"; else bash "$1"; fi
}

# setting ID ROLE STATE TITLE REASON, with the commands on standard input
setting() {
    local id="$1" role="$2" state="$3" title="$4" reason="$5" code chosen=0
    code=$(cat)
    progress "$id $title"
    seen=$((seen + 1))
    case "$SKIP" in *" $id "*) return ;; esac
    if [ "$ONLY" != " " ]; then
        case "$ONLY" in *" $id "*) chosen=1 ;; *) return ;; esac
    fi
    if [ "$role" != all ] && [ "$role" != "$PROFILE" ]; then
        other=$((other + 1))
        [ "$PROFILE" ] || say "[$role only] $id $title (choose with --profile)"
        return
    fi
    if [ "$APPLY" = 0 ]; then
        if [ "$state" = ready ]; then ready=$((ready + 1)); else review=$((review + 1)); fi
        say "[$state] $id $title${reason:+ - $reason}"
        [ "$SHOW" = 1 ] && printf '%s\n' "$code" | sed 's/^/      /'
        return
    fi
    if [ "$state" != ready ] && [ "$chosen" = 0 ]; then review=$((review + 1)); return; fi
    if printf '%s\n' "$code" | grep -E '(^|[^<])<[A-Za-z][^<>]*>' > /dev/null; then
        failed=$((failed + 1)); say "[failed] $id $title - first replace the <...> values in this script"; return
    fi
    printf '%s\n' "$code" > "$TMP"
    { echo; echo "=== $id $title"; } >> "$LOG"
    if ! bash -n "$TMP" >> "$LOG" 2>&1; then
        failed=$((failed + 1)); say "[failed] $id $title - the commands are not complete, see the PDF"; return
    fi
    # Run in an empty folder: some commands act on the current folder when a file they expect is missing
    if (cd "$WORK/empty" && run_with_shell "$TMP") < /dev/null > "$WORK/output" 2>&1; then
        done_count=$((done_count + 1)); say "[done] $id $title"
    else
        failed=$((failed + 1)); say "[failed] $id $title - $(grep . "$WORK/output" | tail -n 1 | cut -c1-150)"
    fi
    cat "$WORK/output" >> "$LOG"
}

setting 1.2 all review 'Do Not Install a Multi-Use System (Not Scored)' 'CIS marks it as Manual; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
yum erase
systemctl disable .service
:
CIS_COMMANDS

setting 1.5 all review 'Installing ISC BIND 9 (Scored)' 'part of it is file content or output, not a command' <<'CIS_COMMANDS'
set -e
yum install bind
. . .
yum install bind-chroot
. . .
:
CIS_COMMANDS

setting 2.2 all ready 'Give the BIND User Account an Invalid Shell (Scored)' '' <<'CIS_COMMANDS'
set -e
chsh -s /sbin/nologin named
:
CIS_COMMANDS

setting 2.4 all review 'Set root Ownership of BIND Directories (Scored)' 'it uses a value that you have to set first' <<'CIS_COMMANDS'
set -e
chown -R root $BIND_HOME $RUNDIR
:
CIS_COMMANDS

setting 2.5 all review 'Set root Ownership of BIND Configuration Files (Scored)' 'the next step depends on what the command shows; it uses a value that you have to set first' <<'CIS_COMMANDS'
set -e
find $BIND_HOME -type f \! -user root | egrep -v \
\^$DYNDIR\|\^$SLAVEDIR\^$DATADIR\|\^$RUNDIR\|\^$LOGDIR\|\^$TMPDIR > \
$TMPDIR/nonroot-files.txt

cat $TMPDIR/nonroot-files.txt | xargs chown root
rm $TMPDIR/nonroot-files.txt
:
CIS_COMMANDS

setting 2.6 all review 'Set Group named or root for BIND Directories and Files (Scored)' 'it uses a value that you have to set first' <<'CIS_COMMANDS'
set -e
chgrp -R named $BIND_HOME $RUNDIR
:
CIS_COMMANDS

setting 2.8 all review 'Set Group and Other Permissions Read-Only for All BIND Files (Scored)' 'it also needs file content or a setting that is not a command; it has alternatives or conditions; the next step depends on what the command shows; it uses a value that you have to set first' <<'CIS_COMMANDS'
set -e
find $BIND_HOME $RUNDIR -type f -perm /022 > $TMPDIR/write-files.txt
xargs -a $TMPDIR/write-files.txt chmod go-w
rm $TMPDIR/write-files.txt
:
CIS_COMMANDS

setting 2.9 all review 'Isolate BIND with chroot'\''ed Subdirectory (Scored)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
systemctl stop named.service
yum install bind-chroot

systemctl start named.service
:
CIS_COMMANDS

setting 4.1 all review 'Use TSIG Keys 256 Bits in Length (Scored)' 'part of it is file content or output, not a command; a command was rejoined from several lines' <<'CIS_COMMANDS'
set -e
dnssec-keygen -a HMAC-SHA256 –b 256 -n HOST ns1-ns2.cisecurity.org.
cat Kns1-ns2.cisecurity.org.+163+21730.key
ns1-ns2.cisecurity.org. IN KEY 512 3 163 ezoZopbE4Q73HShuFYlf3FRvLWjtNXI5fd0TeQAYOug=
:
CIS_COMMANDS

setting 4.2 all review 'Include Cryptographic Key Files (Scored)' 'part of it is file content or output, not a command' <<'CIS_COMMANDS'
set -e
grep -C 1 include /etc/named.conf || true
// Include the key file used for the host1 and host2 TSIG comms
include "/etc/private/host1-host2.cisecurity.org.key";
cat /var/named/chroot/etc/private/host1-host2.cisecurity.org.key
key host1-host2.cisecurity.org {
 algorithm hmac-sha256;
 secret "1R3DP9D81/yWXjqf3hlg2beRpti1883JnZ3s7RVb1HU=";
};
:
CIS_COMMANDS

setting 4.3 all review 'Use Unique Keys for Each Pair of Hosts (Scored)' 'part of it is file content or output, not a command; a command was rejoined from several lines' <<'CIS_COMMANDS'
set -e
dnssec-keygen -a HMAC-SHA256 –b 256 -n HOST ns1-ns2.cisecurity.org
Kns1-ns2.cisecurity.org.+163+13013
cat Kns1-ns2.cisecurity.org.+163+13013.key
ns1-ns2.cisecurity.org. IN KEY 512 3 163 9FQ2dYCQ17HJwDi/uHgANh2dlb8M7eb+F4AjML8tTdA=
:
CIS_COMMANDS

setting 4.4 all review 'Restrict Access to All Key Files (Scored)' 'it also needs file content or a setting that is not a command; the next step depends on what the command shows; it uses a value that you have to set first' <<'CIS_COMMANDS'
set -e
find $BIND_HOME $RUNDIR -type f | xargs fgrep -l secret | sort -u > $TMPDIR/key_files.txt

xargs -a $TMPDIR/key_files.txt chown -R root
xargs -a $TMPDIR/key_files.txt chgrp -R named
xargs -a $TMPDIR/key_files.txt chmod o-r
:
CIS_COMMANDS


progress "finished"
echo
if [ "$APPLY" = 1 ]; then
    echo "$done_count done, $failed failed, $review left to review, $other for another profile. Log: $LOG"
    [ "$failed" = 0 ]
else
    echo "$ready ready, $review to review, $other for another profile. Nothing was changed."
fi
