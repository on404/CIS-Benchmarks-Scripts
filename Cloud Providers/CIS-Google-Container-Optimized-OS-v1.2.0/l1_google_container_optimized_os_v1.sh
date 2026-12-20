#!/usr/bin/env bash
# CIS Google Container-Optimized OS Benchmark v1.2.0 - Level 1
# Made by cis_repo_builder.py from the commands in the benchmark.
#
#   ./l1_google_container_optimized_os_v1.sh                          list the settings, change nothing
#   ./l1_google_container_optimized_os_v1.sh --show                   list them with their commands
#   sudo ./l1_google_container_optimized_os_v1.sh --apply             run every "ready" setting
#   sudo ./l1_google_container_optimized_os_v1.sh --apply --only ID   run one setting, also a "review" one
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
        echo "This script is for Google Container-Optimized OS, but this computer runs $system $id $version."
        echo "Use the right script, or --force to run it anyway."
        exit 1
    fi
    LOG="$PWD/l1_google_container_optimized_os_v1-$(date +%Y%m%d-%H%M%S).log"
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

TOTAL=31; seen=0; LIVE=0; CLEAR=""; COLS=80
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

setting 1.1.2 server review 'Ensure /tmp is configured (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
systemctl edit tmp.mount

systemctl daemon-reload # might be optional
systemctl restart tmp.mount
:
CIS_COMMANDS

setting 1.1.3 server ready 'Ensure nodev option set on /tmp partition (Automated)' '' <<'CIS_COMMANDS'
set -e
mount -o remount,nodev /tmp
:
CIS_COMMANDS

setting 1.1.4 server ready 'Ensure nosuid option set on /tmp partition (Automated)' '' <<'CIS_COMMANDS'
set -e
mount -o remount,nosuid /tmp
:
CIS_COMMANDS

setting 1.1.5 server ready 'Ensure noexec option set on /tmp partition (Automated)' '' <<'CIS_COMMANDS'
set -e
mount -o remount,noexec /tmp
:
CIS_COMMANDS

setting 1.1.9 server ready 'Ensure nodev option set on /home partition (Automated)' '' <<'CIS_COMMANDS'
set -e
mount -o remount,nodev /home
:
CIS_COMMANDS

setting 1.1.10 server ready 'Ensure nodev option set on /dev/shm partition (Automated)' '' <<'CIS_COMMANDS'
set -e
mount -o remount,nodev /dev/shm
:
CIS_COMMANDS

setting 1.1.11 server ready 'Ensure nosuid option set on /dev/shm partition (Automated)' '' <<'CIS_COMMANDS'
set -e
mount -o remount,nosuid /dev/shm
:
CIS_COMMANDS

setting 1.1.12 server ready 'Ensure noexec option set on /dev/shm partition (Automated)' '' <<'CIS_COMMANDS'
set -e
mount -o remount,noexec /dev/shm
:
CIS_COMMANDS

setting 1.1.13 server ready 'Disable Automounting (Automated)' '' <<'CIS_COMMANDS'
set -e
systemctl disable autofs
:
CIS_COMMANDS

setting 1.4.3 server review 'Ensure address space layout randomization (ASLR) is enabled (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sysctl -w kernel.randomize_va_space=2
:
CIS_COMMANDS

setting 1.5.1.2 server ready 'Ensure local login warning banner is configured properly (Automated)' '' <<'CIS_COMMANDS'
set -e
echo "Authorized uses only. All activity may be monitored and reported." > /etc/issue
:
CIS_COMMANDS

setting 1.5.1.3 server ready 'Ensure remote login warning banner is configured properly (Automated)' '' <<'CIS_COMMANDS'
set -e
echo "Authorized uses only. All activity may be monitored and reported." > /etc/issue.net
:
CIS_COMMANDS

setting 1.5.1.5 server ready 'Ensure permissions on /etc/issue are configured (Automated)' '' <<'CIS_COMMANDS'
set -e
chown root:root /etc/issue
chmod 644 /etc/issue
:
CIS_COMMANDS

setting 2.1.3 server ready 'Ensure NFS and RPC are not enabled (Automated)' '' <<'CIS_COMMANDS'
set -e
systemctl --now disable nfs-server
systemctl --now disable rpcbind
:
CIS_COMMANDS

setting 2.1.4 server ready 'Ensure rsync service is not enabled (Automated)' '' <<'CIS_COMMANDS'
set -e
systemctl --now disable rsyncd
:
CIS_COMMANDS

setting 3.1.1 server review 'Ensure packet redirect sending is disabled (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sysctl -w net.ipv4.conf.all.send_redirects=0
sysctl -w net.ipv4.conf.default.send_redirects=0
sysctl -w net.ipv4.route.flush=1
:
CIS_COMMANDS

setting 3.2.5 server review 'Ensure broadcast ICMP requests are ignored (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sysctl -w net.ipv4.icmp_echo_ignore_broadcasts=1
sysctl -w net.ipv4.route.flush=1
:
CIS_COMMANDS

setting 3.2.6 server review 'Ensure bogus ICMP responses are ignored (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sysctl -w net.ipv4.icmp_ignore_bogus_error_responses=1
sysctl -w net.ipv4.route.flush=1
:
CIS_COMMANDS

setting 3.2.7 server review 'Ensure Reverse Path Filtering is enabled (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sysctl -w net.ipv4.conf.all.rp_filter=1
sysctl -w net.ipv4.conf.default.rp_filter=1
sysctl -w net.ipv4.route.flush=1
:
CIS_COMMANDS

setting 3.2.8 server review 'Ensure TCP SYN Cookies is enabled (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sysctl -w net.ipv4.tcp_syncookies=1
sysctl -w net.ipv4.route.flush=1
:
CIS_COMMANDS

setting 5.1.1 server ready 'Ensure permissions on /etc/ssh/sshd_config are configured (Automated)' '' <<'CIS_COMMANDS'
set -e
chown root:root /etc/ssh/sshd_config
chmod og-rwx /etc/ssh/sshd_config
:
CIS_COMMANDS

setting 5.1.2 server ready 'Ensure permissions on SSH private host key files are configured (Automated)' '' <<'CIS_COMMANDS'
set -e
find /etc/ssh -xdev -type f -name 'ssh_host_*_key' -exec chown root:root {} \;
find /etc/ssh -xdev -type f -name 'ssh_host_*_key' -exec chmod 0600 {} \;
:
CIS_COMMANDS

setting 5.1.3 server review 'Ensure permissions on SSH public host key files are configured (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines' <<'CIS_COMMANDS'
set -e
find /etc/ssh -xdev -type f -name 'ssh_host_*_key.pub' -exec chmod 0644 {} \;
#find /etc/ssh -xdev -type f -name 'ssh_host_*_key.pub' -exec chown root:root {} \;
:
CIS_COMMANDS

setting 5.3.1.3 server review 'Ensure password expiration warning days is 7 or more (Automated)' 'it also needs file content or a setting that is not a command; it has a placeholder to fill in; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
chage --warndays 7 <user>
:
CIS_COMMANDS

setting 5.3.3 server review 'Ensure default group for the root account is GID 0 (Automated)' 'a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
usermod -g 0 root
:
CIS_COMMANDS

setting 6.1.1 server ready 'Ensure permissions on /etc/passwd are configured (Automated)' '' <<'CIS_COMMANDS'
set -e
chown root:root /etc/passwd
chmod 644 /etc/passwd
:
CIS_COMMANDS

setting 6.1.2 server review 'Ensure permissions on /etc/shadow are configured (Automated)' 'it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
chown root:root /etc/shadow
chown root:shadow /etc/shadow
chmod o-rwx,g-wx /etc/shadow
:
CIS_COMMANDS

setting 6.1.3 server ready 'Ensure permissions on /etc/group are configured (Automated)' '' <<'CIS_COMMANDS'
set -e
chown root:root /etc/group
chmod 644 /etc/group
:
CIS_COMMANDS

setting 6.1.4 server review 'Ensure permissions on /etc/gshadow are configured (Automated)' 'it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
chown root:root /etc/gshadow
chown root:shadow /etc/gshadow
chmod o-rwx,g-rw /etc/gshadow
:
CIS_COMMANDS

setting 6.1.7 server ready 'Ensure permissions on /etc/group- are configured (Automated)' '' <<'CIS_COMMANDS'
set -e
chown root:root /etc/group-
chmod u-x,go-wx /etc/group-
:
CIS_COMMANDS

setting 6.2.1 server review 'Ensure password fields are not empty (Automated)' 'it has a placeholder to fill in; it has alternatives or conditions; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
passwd -l <username>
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
