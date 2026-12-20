#!/usr/bin/env bash
# CIS YugabyteDB Benchmark v2.0.1 - Level 1
# Made by cis_repo_builder.py from the commands in the benchmark.
#
#   ./l1_yugabytedb_v2.sh                          list the settings, change nothing
#   ./l1_yugabytedb_v2.sh --show                   list them with their commands
#   sudo ./l1_yugabytedb_v2.sh --apply             run every "ready" setting
#   sudo ./l1_yugabytedb_v2.sh --apply --only ID   run one setting, also a "review" one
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
        echo "This script is for YugabyteDB, but this computer runs $system $id $version."
        echo "Use the right script, or --force to run it anyway."
        exit 1
    fi
    LOG="$PWD/l1_yugabytedb_v2-$(date +%Y%m%d-%H%M%S).log"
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

TOTAL=8; seen=0; LIVE=0; CLEAR=""; COLS=80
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

setting 1.1 all review 'Ensure packages are obtained from authorized repositories (Manual)' 'CIS marks it as Manual; a long script had wrapped lines' <<'CIS_COMMANDS'
#!/bin/bash
# URL of the file to download FILE_URL="https://software.yugabyte.com/releases/2025.2.4.0/yugabyte-2025.2.4.0-b122-linux-x86_64.tar.gz"
# Download the file
wget $FILE_URL
CIS_COMMANDS

setting 1.2 all review 'Ensure systemd Service Files Are Enabled (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it turns off the graphical desktop' <<'CIS_COMMANDS'
set -e
whoami root
systemctl enable yugabyted
Created symlink /etc/systemd/system/multi-user.target.wants/yugabyted.service → /usr/lib/systemd/system/yugabyted.service.
systemctl list-dependencies multi-user.target | grep -i yugabyted ├─yugabyted.service
:
CIS_COMMANDS

setting 2.1 all review 'Ensure the file permissions mask is correct (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
whoami yugabyte
cd ~
ls -ld .{bash_profile,profile,bashrc}
ls: cannot access '.bash_profile': No such file or directory
ls: cannot access '.profile': No such file or directory
ls: cannot access '.bashrc': No such file or directory
echo "umask 077" >> .bash_profile
source .bash_profile
umask 0077
:
CIS_COMMANDS

setting 4.1 all review 'Ensure sudo is configured correctly (Manual)' 'CIS marks it as Manual; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
echo '%dba ALL= /bin/su - yugabyte' > /etc/sudoers.d/yugabyte
chmod 600 /etc/sudoers.d/yugabyte
:
CIS_COMMANDS

setting 4.2 all review 'Ensure excessive administrative privileges are revoked (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command' <<'CIS_COMMANDS'
set -e
whoami
yugabyte
ysqlsh -c "ALTER ROLE appuser NOSUPERUSER;" ALTER ROLE
ysqlsh -c "ALTER ROLE appuser NOCREATEROLE;" ALTER ROLE
ysqlsh -c "ALTER ROLE appuser NOCREATEDB;" ALTER ROLE
ysqlsh -c "ALTER ROLE appuser NOREPLICATION;" ALTER ROLE
ysqlsh -c "ALTER ROLE appuser NOBYPASSRLS;" ALTER ROLE
ysqlsh -c "ALTER ROLE appuser NOINHERIT;" ALTER ROLE

whoami
yugabyte
ysqlsh -c "\du appuser"
List of roles
Role name | Attributes | Member of
        + +  appuser | | {}
:
CIS_COMMANDS

setting 4.3 all review 'Ensure excessive function privileges are revoked (Automated)' 'it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
whoami root
sudo su - yugabyte
ysqlsh -c "ALTER FUNCTION [functionname] SECURITY INVOKER;"
:
CIS_COMMANDS

setting 6.1 all review 'Ensure login via "local" UNIX Domain Socket is configured correctly (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
./bin/ysqlsh -c "CREATE ROLE user1 WITH LOGIN;" CREATE ROLE

su - user1
whoami user1
./bin/ysqlsh -d yugabyte
yugabyte=#
:
CIS_COMMANDS

setting 6.2 all review 'Ensure login via "host" TCP/IP Socket is configured correctly (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
TYPE DATABASE
USER
ADDRESS
METHOD
hostssl all
yugabyte
0.0.0.0/0
scram-sha-256
hostnossl all
yugabyte
0.0.0.0/0
reject

allow 'yugabyte' user only from 'localhost/loopback' connections # and only if you know the password
(accepts both SSL and non-SSL connections)
TYPE DATABASE USER ADDRESS METHOD
host all yugabyte 127.0.0.1/32 scram-sha- 256
allow users to connect remotely only to the database named after them, # with the correct user password:
(accepts both SSL and non-SSL connections)
TYPE DATABASE USER ADDRESS METHOD
host samerole all 0.0.0.0/0 scram-sha- 256
allow only those users who are a member of the 'rw' role to connect
only to the database named after them, with the correct user password:
(accepts both SSL and non-SSL connections)
TYPE
DATABASE
USER
ADDRESS
METHOD
host
samerole
+rw
0.0.0.0/0
scram-sha-
256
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
