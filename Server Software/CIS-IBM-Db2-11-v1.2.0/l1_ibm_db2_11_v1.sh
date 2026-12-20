#!/usr/bin/env bash
# CIS IBM Db2 11 Benchmark v1.2.0 - Level 1
# Made by cis_repo_builder.py from the commands in the benchmark.
#
#   ./l1_ibm_db2_11_v1.sh                          list the settings, change nothing
#   ./l1_ibm_db2_11_v1.sh --show                   list them with their commands
#   sudo ./l1_ibm_db2_11_v1.sh --apply             run every "ready" setting
#   sudo ./l1_ibm_db2_11_v1.sh --apply --only ID   run one setting, also a "review" one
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
        echo "This script is for IBM Db2 11, but this computer runs $system $id $version."
        echo "Use the right script, or --force to run it anyway."
        exit 1
    fi
    LOG="$PWD/l1_ibm_db2_11_v1-$(date +%Y%m%d-%H%M%S).log"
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

TOTAL=21; seen=0; LIVE=0; CLEAR=""; COLS=80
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

setting 2.1 all review 'Prevent Database Users from Logging into the Operating System (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited; the next step depends on what the command shows; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
authconfig --updateall

authselect enable-feature with-pamaccess

db2set | grep DB2LOGINRESTRICTIONS
:
CIS_COMMANDS

setting 3.1.2 all review 'Secure Permissions for Default Database File Path (DFTDBPATH) (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
chmod -R 755
:
CIS_COMMANDS

setting 3.1.4 all review 'Secure Permissions for All Diagnostic Logs (DIAGPATH) (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
chmod -R 3777 .
:
CIS_COMMANDS

setting 3.1.5 all review 'Secure Permissions for Alternate Diagnostic Log Path (ALT_DIAGPATH) (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
chmod -R 3777 .
:
CIS_COMMANDS

setting 3.1.10 all review 'Secure the Java Development Kit Installation Path (JDK_PATH) (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
chmod -R 755
:
CIS_COMMANDS

setting 3.1.11 all review 'Secure the Python Runtime Path (PYTHON_PATH) (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
chmod -R 755
:
CIS_COMMANDS

setting 3.1.12 all review 'Secure the R Runtime Path (R_PATH) (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
chmod -R 755
:
CIS_COMMANDS

setting 3.1.13 all review 'Secure the Communication Buffer Exit Library (COMM_EXIT_LIST) (Automated)' 'it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
chmod 755 <file>
:
CIS_COMMANDS

setting 3.3.1 all review 'Secure Db2 Runtime Library (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
chmod -R 755
:
CIS_COMMANDS

setting 4.1.5 all review 'Secure Permissions for the Primary Archive Log Location (LOGARCHMETH1) (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
chmod -R 755
:
CIS_COMMANDS

setting 4.1.6 all review 'Secure Permissions for the Secondary Archive Log Location (LOGARCHMETH2) (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
chmod -R 755
:
CIS_COMMANDS

setting 4.1.7 all review 'Secure Permissions for the Tertiary Archive Log Location (FAILARCHPATH) (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
chmod -R 755
:
CIS_COMMANDS

setting 4.1.8 all review 'Secure Permissions for the Log Mirror Location (MIRRORLOGPATH) (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
chmod -R 755
:
CIS_COMMANDS

setting 4.1.9 all review 'Secure Permissions for the Log Overflow Location (OVERFLOWLOGPATH) (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
chmod -R 755
:
CIS_COMMANDS

setting 5.7 all review 'Secure Permissions for All Authentication Plugins (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
chmod 755 <file>
:
CIS_COMMANDS

setting 7.1.4 all ready 'Ensure Audit is Enabled Within the Instance (Automated)' '' <<'CIS_COMMANDS'
set -e
db2audit start
:
CIS_COMMANDS

setting 8.2.3 all ready 'Secure the Configuration File (Automated)' '' <<'CIS_COMMANDS'
set -e
chmod 600 ekeystore.cfg
:
CIS_COMMANDS

setting 8.2.4 all review 'Secure the Stash File (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
chmod 600 keystore.sth
:
CIS_COMMANDS

setting 8.2.6 all review 'Create a Strong Password (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
gsk8capicmd_64 -keydb -create -dbmykeystore.p12
     -pw <yourpasswordhere> -strong -stash
:
CIS_COMMANDS

setting 8.2.9 all review 'Rotate the Master Key (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
grep –A 3 "Key Rotation" ~/sqllib/db2dump/db2diag.log || true
Key Rotation successful using label:
DATA #2 : String, 46 bytes
DB2_SYSGEN_db2inst1_SECRET_2021-04-29-11.22.01
:
CIS_COMMANDS

setting 8.2.10 all review 'Turn Off ALLOW_KEY_INSERT_WITHOUT_KEYSTORE_BACKUP (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it uses an example user name' <<'CIS_COMMANDS'
set -e
cat ekeystore.cfg
VERSION=1
PRODUCT_NAME=Luna
ALLOW_KEY_INSERT_WITHOUT_KEYSTORE_BACKUP=false LIBRARY=/usr/safenet/lunaclient/luna6.1/lib/libCryptoki2_64.so SLOT_LABEL=DB2Partition
NEW_OBJECT_TYPE=PRIVATE KEYSTORE_STASH=/home/db2inst1/sqllib/security/pkcs11.sth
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
