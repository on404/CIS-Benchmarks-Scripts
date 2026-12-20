#!/usr/bin/env bash
# CIS Amazon Linux 2014.09-2015.03 Benchmark v1.1.0 (archived) - Level 2
# Made by cis_repo_builder.py from the commands in the benchmark.
#
#   ./l2_amazon_linux_2014_09_2015_03_v1.sh                          list the settings, change nothing
#   ./l2_amazon_linux_2014_09_2015_03_v1.sh --show                   list them with their commands
#   sudo ./l2_amazon_linux_2014_09_2015_03_v1.sh --apply             run every "ready" setting
#   sudo ./l2_amazon_linux_2014_09_2015_03_v1.sh --apply --only ID   run one setting, also a "review" one
#
# Other options: --profile server|workstation|master|worker|edge, --skip ID, --force (ignore the system check)
# Read the commands and test on a virtual machine first.

APPLY=0; SHOW=0; FORCE=0; PROFILE=""; ONLY=" "; SKIP=" "
NEED_ROOT=1; WANT_SYSTEM='Linux'; WANT_ID='amzn'; WANT_VERSION='2014.09'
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
        echo "This script is for Amazon Linux 2014.09-2015.03, but this computer runs $system $id $version."
        echo "Use the right script, or --force to run it anyway."
        exit 1
    fi
    LOG="$PWD/l2_amazon_linux_2014_09_2015_03_v1-$(date +%Y%m%d-%H%M%S).log"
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

TOTAL=22; seen=0; LIVE=0; CLEAR=""; COLS=80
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

setting 1.3.1 all review 'Install AIDE (Scored)' 'the command is printed as normal text and may be cut short, so compare it with the PDF' <<'CIS_COMMANDS'
set -e
yum install aide

/usr/sbin/aide --init -B 'database_out=file:/var/lib/aide/aide.db.gz'
:
CIS_COMMANDS

setting 1.3.2 all review 'Implement Periodic Execution of File Integrity (Scored)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
crontab -u root -e
:
CIS_COMMANDS

setting 1.4.4 all review 'Remove SETroubleshoot (Scored)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
yum erase setroubleshoot
:
CIS_COMMANDS

setting 1.4.5 all review 'Remove MCS Translation Service (mcstrans) (Scored)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
yum erase mcstrans
:
CIS_COMMANDS

setting 1.4.7 all ready 'Install SELinux (Scored)' '' <<'CIS_COMMANDS'
set -e
yum install libselinux libselinux-utils policycoreutils

yum install selinux-policy-minimum
yum install selinux-policy-mls
yum install selinux-policy-targeted
:
CIS_COMMANDS

setting 2.1.11 all review 'Remove xinetd (Scored)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
yum erase xinetd
:
CIS_COMMANDS

setting 4.2.3 all review 'Disable Secure ICMP Redirect Acceptance (Scored)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
/sbin/sysctl -w net.ipv4.conf.all.secure_redirects=0
/sbin/sysctl -w net.ipv4.conf.default.secure_redirects=0
/sbin/sysctl -w net.ipv4.route.flush=1
:
CIS_COMMANDS

setting 4.2.7 all review 'Enable RFC-recommended Source Route Validation (Scored)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
/sbin/sysctl -w net.ipv4.conf.all.rp_filter=1
/sbin/sysctl -w net.ipv4.conf.default.rp_filter=1
/sbin/sysctl -w net.ipv4.route.flush=1
:
CIS_COMMANDS

setting 5.2.2 all ready 'Enable auditd Service (Scored)' '' <<'CIS_COMMANDS'
set -e
chkconfig auditd on
:
CIS_COMMANDS

setting 5.2.4 all review 'Record Events That Modify Date and Time Information (Scored)' 'part of it is file content or output, not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
-a always,exit -F arch=b64 -S adjtimex -S settimeofday -k time-change
-a always,exit -F arch=b32 -S adjtimex -S settimeofday -S stime -k time-change
-a always,exit -F arch=b64 -S clock_settime -k time-change
-a always,exit -F arch=b32 -S clock_settime -k time-change
-w /etc/localtime -p wa -k time-change
# Execute the following command to restart auditd
pkill -P 1-HUP auditd

-a always,exit -F arch=b32 -S adjtimex -S settimeofday -S stime -k time-change
-a always,exit -F arch=b32 -S clock_settime -k time-change
-w /etc/localtime -p wa -k time-change
# Execute the following command to restart auditd
pkill -P 1-HUP auditd
:
CIS_COMMANDS

setting 5.2.5 all review 'Record Events That Modify User/Group Information (Scored)' 'part of it is file content or output, not a command; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
-w /etc/group -p wa -k identity
-w /etc/passwd -p wa -k identity
-w /etc/gshadow -p wa -k identity
-w /etc/shadow -p wa -k identity
-w /etc/security/opasswd -p wa -k identity
# Execute the following command to restart auditd
pkill -P 1-HUP auditd
:
CIS_COMMANDS

setting 5.2.6 all review 'Record Events That Modify the System'\''s Network Environment (Scored)' 'part of it is file content or output, not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
-a always,exit -F arch=b64 -S sethostname -S setdomainname -k system-locale
-a always,exit -F arch=b32 -S sethostname -S setdomainname -k system-locale
-w /etc/issue -p wa -k system-locale
-w /etc/issue.net -p wa -k system-locale
-w /etc/hosts -p wa -k system-locale
-w /etc/sysconfig/network -p wa -k system-locale
# Execute the following command to restart auditd
pkill -P 1-HUP auditd

-a always,exit -F arch=b32 -S sethostname -S setdomainname -k system-locale
-w /etc/issue -p wa -k system-locale
-w /etc/issue.net -p wa -k system-locale
-w /etc/hosts -p wa -k system-locale
-w /etc/sysconfig/network -p wa -k system-locale
# Execute the following command to restart auditd
pkill -P 1-HUP auditd
:
CIS_COMMANDS

setting 5.2.7 all review 'Record Events That Modify the System'\''s Mandatory Access Controls (Scored)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
pkill -P 1-HUP auditd
:
CIS_COMMANDS

setting 5.2.8 all review 'Collect Login and Logout Events (Scored)' 'part of it is file content or output, not a command' <<'CIS_COMMANDS'
set -e
-w /var/log/faillog -p wa -k logins
-w /var/log/lastlog -p wa -k logins
-w /var/log/tallylog -p wa -k logins
# Execute the following command to restart auditd
pkill -HUP -P 1 auditd
:
CIS_COMMANDS

setting 5.2.9 all review 'Collect Session Initiation Information (Scored)' 'part of it is file content or output, not a command' <<'CIS_COMMANDS'
set -e
-w /var/run/utmp -p wa -k session
-w /var/log/wtmp -p wa -k session
-w /var/log/btmp -p wa -k session
# Execute the following command to restart auditd
pkill -HUP -P 1 auditd
:
CIS_COMMANDS

setting 5.2.10 all review 'Collect Discretionary Access Control Permission Modification Events (Scored)' 'part of it is file content or output, not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
-a always,exit -F arch=b64 -S chmod -S fchmod -S fchmodat -F auid>=500 \
-F auid!=4294967295 -k perm_mod
-a always,exit -F arch=b32 -S chmod -S fchmod -S fchmodat -F auid>=500 \
-F auid!=4294967295 -k perm_mod
-a always,exit -F arch=b64 -S chown -S fchown -S fchownat -S lchown -F auid>=500 \
-F auid!=4294967295 -k perm_mod
-a always,exit -F arch=b32 -S chown -S fchown -S fchownat -S lchown -F auid>=500 \
-F auid!=4294967295 -k perm_mod
-a always,exit -F arch=b64 -S setxattr -S lsetxattr -S fsetxattr -S removexattr -S \
lremovexattr -S fremovexattr -F auid>=500 -F auid!=4294967295 -k perm_mod
-a always,exit -F arch=b32 -S setxattr -S lsetxattr -S fsetxattr -S removexattr -S \
lremovexattr -S fremovexattr -F auid>=500 -F auid!=4294967295 -k perm_mod
# Execute the following command to restart auditd
pkill -HUP -P 1 auditd

-a always,exit -F arch=b32 -S chmod -S fchmod -S fchmodat -F auid>=500 \
-F auid!=4294967295 -k perm_mod
-a always,exit -F arch=b32 -S chown -S fchown -S fchownat -S lchown -F auid>=500 \
-F auid!=4294967295 -k perm_mod
-a always,exit -F arch=b32 -S setxattr -S lsetxattr -S fsetxattr -S removexattr -S \
lremovexattr -S fremovexattr -F auid>=500 -F auid!=4294967295 -k perm_mod
# Execute the following command to restart auditd
pkill -HUP -P 1 auditd
:
CIS_COMMANDS

setting 5.2.11 all review 'Collect Unsuccessful Unauthorized Access Attempts to Files (Scored)' 'part of it is file content or output, not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
-a always,exit -F arch=b64 -S creat -S open -S openat -S truncate -S ftruncate \
-F exit=-EACCES -F auid>=500 -F auid!=4294967295 -k access
-a always,exit -F arch=b32 -S creat -S open -S openat -S truncate -S ftruncate \
-F exit=-EACCES -F auid>=500 -F auid!=4294967295 -k access
-a always,exit -F arch=b64 -S creat -S open -S openat -S truncate -S ftruncate \
-F exit=-EPERM -F auid>=500 -F auid!=4294967295 -k access
-a always,exit -F arch=b32 -S creat -S open -S openat -S truncate -S ftruncate \
-F exit=-EPERM -F auid>=500 -F auid!=4294967295 -k access
# Execute the following command to restart auditd
pkill -HUP -P 1 auditd

-a always,exit -F arch=b32 -S creat -S open -S openat -S truncate -S ftruncate \
-F exit=-EACCES -F auid>=500 -F auid!=4294967295 -k access
-a always,exit -F arch=b32 -S creat -S open -S openat -S truncate -S ftruncate \
-F exit=-EPERM -F auid>=500 -F auid!=4294967295 -k access
# Execute the following command to restart auditd
pkill -HUP -P 1 auditd
:
CIS_COMMANDS

setting 5.2.12 all ready 'Collect Use of Privileged Commands (Scored)' '' <<'CIS_COMMANDS'
set -e
find PART -xdev \( -perm -4000 -o -perm -2000 \) -type f | awk '{print \
"-a always,exit -F path=" $1 " -F perm=x -F auid>=500 -F auid!=4294967295 \
-k privileged" }'
:
CIS_COMMANDS

setting 5.2.13 all review 'Collect Successful File System Mounts (Scored)' 'part of it is file content or output, not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
-a always,exit -F arch=b64 -S mount -F auid>=500 -F auid!=4294967295 -k mounts
-a always,exit -F arch=b32 -S mount -F auid>=500 -F auid!=4294967295 -k mounts
# Execute the following command to restart auditd
pkill -HUP -P 1 auditd

-a always,exit -F arch=b32 -S mount -F auid>=500 -F auid!=4294967295 -k mounts
# Execute the following command to restart auditd
pkill -HUP -P 1 auditd
:
CIS_COMMANDS

setting 5.2.14 all review 'Collect File Deletion Events by User (Scored)' 'part of it is file content or output, not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
-a always,exit -F arch=b64 -S unlink -S unlinkat -S rename -S renameat -F auid>=500 \
-F auid!=4294967295 -k delete
-a always,exit -F arch=b32 -S unlink -S unlinkat -S rename -S renameat -F auid>=500 \
-F auid!=4294967295 -k delete
# Execute the following command to restart auditd
pkill -HUP -P 1 auditd

-a always,exit -F arch=b32 -S unlink -S unlinkat -S rename -S renameat -F auid>=500 \
-F auid!=4294967295 -k delete
# Execute the following command to restart auditd
pkill -P 1-HUP auditd
:
CIS_COMMANDS

setting 5.2.15 all review 'Collect Changes to System Administration Scope (sudoers) (Scored)' 'part of it is file content or output, not a command; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
-w /etc/sudoers -p wa -k scope
# Execute the following command to restart auditd
pkill -HUP -P 1 auditd
:
CIS_COMMANDS

setting 5.2.16 all review 'Collect System Administrator Actions (sudolog) (Scored)' 'part of it is file content or output, not a command' <<'CIS_COMMANDS'
set -e
-w /var/log/sudo.log -p wa -k actions
# Execute the following command to restart auditd
pkill -HUP -P 1 auditd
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
