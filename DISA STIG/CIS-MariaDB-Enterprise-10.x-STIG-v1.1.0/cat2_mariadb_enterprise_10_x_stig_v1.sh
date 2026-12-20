#!/usr/bin/env bash
# CIS MariaDB Enterprise 10.x STIG Benchmark v1.1.0 - STIG category II
# Made by cis_repo_builder.py from the commands in the benchmark.
#
#   ./cat2_mariadb_enterprise_10_x_stig_v1.sh                          list the settings, change nothing
#   ./cat2_mariadb_enterprise_10_x_stig_v1.sh --show                   list them with their commands
#   sudo ./cat2_mariadb_enterprise_10_x_stig_v1.sh --apply             run every "ready" setting
#   sudo ./cat2_mariadb_enterprise_10_x_stig_v1.sh --apply --only ID   run one setting, also a "review" one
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
        echo "This script is for MariaDB Enterprise 10.x STIG, but this computer runs $system $id $version."
        echo "Use the right script, or --force to run it anyway."
        exit 1
    fi
    LOG="$PWD/cat2_mariadb_enterprise_10_x_stig_v1-$(date +%Y%m%d-%H%M%S).log"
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

TOTAL=10; seen=0; LIVE=0; CLEAR=""; COLS=80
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

setting 1.14 all review 'MADB-10-002000 The audit information produced by MariaDB must be protected from unauthorized read access. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in; it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
chown user:group /path/to/audit.log
chmod 660 /path/to/audit.log
:
CIS_COMMANDS

setting 1.15 all review 'MADB-10-002100 The audit information produced by MariaDB must be protected from unauthorized modification. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in; it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
chown user:group /path/to/audit.log
chmod 660 /path/to/audit.log
:
CIS_COMMANDS

setting 1.16 all review 'MADB-10-002200 The audit information produced by MariaDB must be protected from unauthorized deletion. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in; it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
chown user:group /path/to/audit.log
chmod 660 /path/to/audit.log
:
CIS_COMMANDS

setting 1.17 all review 'MADB-10-002300 MariaDB must protect its audit features from unauthorized access. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in; it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
chown user:group /path/to/audit.log
chmod 660 /path/to/audit.log
:
CIS_COMMANDS

setting 1.18 all review 'MADB-10-002400 MariaDB must protect its audit configuration from unauthorized modification. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in; it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
chown user:group /path/to/audit.log
chmod 660 /path/to/audit.log
:
CIS_COMMANDS

setting 1.19 all review 'MADB-10-002500 MariaDB must protect its audit features from unauthorized removal. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in; it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
chown user:group /path/to/audit.log
chmod 660 /path/to/audit.log
:
CIS_COMMANDS

setting 1.25 all review 'MADB-10-003100 Default demonstration and sample databases, database objects, and applications must be removed. (Automated)' 'it also needs file content or a setting that is not a command; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
mariadb-secure-installation
:
CIS_COMMANDS

setting 1.66 all review 'MADB-10-008000 MariaDB must produce audit records of its enforcement of access restrictions associated with changes to the configuration of the DBMS or database(s). (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
chown root:root /etc/my.cnf.d
chmod 644 /etc/my.cnf.d
:
CIS_COMMANDS

setting 1.67 all review 'MADB-10-008100 MariaDB must disable network functions, ports, protocols, and services deemed by the organization to be nonsecure, in accord with the Ports, Protocols, and Services Management (PPSM) guidance. (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
ls -la /etc | grep my.cnf
-rw-r--r--.   1 root root      301 Aug 25 12:45 my.cnf
bind-address = 127.0.0.1 #just an example
:
CIS_COMMANDS

setting 1.77 all review 'MADB-10-009200 When updates are applied to the MariaDB software, any software components that have been replaced or made unnecessary must be removed. (Manual)' 'CIS marks it as Manual; it has alternatives or conditions; it comes with an example to adapt; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
sudo yum remove package_name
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
