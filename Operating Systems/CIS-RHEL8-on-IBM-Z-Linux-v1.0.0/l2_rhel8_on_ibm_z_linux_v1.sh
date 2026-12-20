#!/usr/bin/env bash
# CIS RHEL8 on IBM Z Linux Benchmark v1.0.0 - Level 2
# Made by cis_repo_builder.py from the commands in the benchmark.
#
#   ./l2_rhel8_on_ibm_z_linux_v1.sh                          list the settings, change nothing
#   ./l2_rhel8_on_ibm_z_linux_v1.sh --show                   list them with their commands
#   sudo ./l2_rhel8_on_ibm_z_linux_v1.sh --apply             run every "ready" setting
#   sudo ./l2_rhel8_on_ibm_z_linux_v1.sh --apply --only ID   run one setting, also a "review" one
#
# Other options: --profile server|workstation|master|worker|edge, --skip ID, --force (ignore the system check)
# Read the commands and test on a virtual machine first.

APPLY=0; SHOW=0; FORCE=0; PROFILE=""; ONLY=" "; SKIP=" "
NEED_ROOT=1; WANT_SYSTEM='Linux'; WANT_ID='rhel'; WANT_VERSION='8'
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
        echo "This script is for RHEL8 on IBM Z Linux, but this computer runs $system $id $version."
        echo "Use the right script, or --force to run it anyway."
        exit 1
    fi
    LOG="$PWD/l2_rhel8_on_ibm_z_linux_v1-$(date +%Y%m%d-%H%M%S).log"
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

setting 1.1.1.2 all review 'Ensure mounting of vFAT filesystems is limited (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
rmmod vfat
:
CIS_COMMANDS

setting 1.1.22 workstation ready 'Disable Automounting (Automated)' '' <<'CIS_COMMANDS'
set -e
systemctl --now disable autofs
:
CIS_COMMANDS

setting 1.7.1.1 all ready 'Ensure SELinux is installed (Automated)' '' <<'CIS_COMMANDS'
set -e
dnf install libselinux
:
CIS_COMMANDS

setting 1.7.1.2 all review 'Ensure SELinux is not disabled in boot loader configuration (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
grub2-mkconfig -o /boot/grub2/grub.cfg
:
CIS_COMMANDS

setting 1.7.1.6 server review 'Ensure SETroubleshoot is not installed (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
dnf remove setroubleshoot
:
CIS_COMMANDS

setting 1.7.1.7 all review 'Ensure the MCS Translation Service (mcstrans) is not installed (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
dnf remove mcstrans
:
CIS_COMMANDS

setting 1.11 all review 'Ensure system-wide crypto policy is FUTURE or FIPS (Automated)' 'it has alternatives or conditions; FIPS mode can stop software and remote connections from working' <<'CIS_COMMANDS'
set -e
update-crypto-policies --set FUTURE

fips-mode-setup --enable
:
CIS_COMMANDS

setting 2.2.6 all ready 'Disable the pcnfsd service (Automated)' '' <<'CIS_COMMANDS'
set -e
rpm -e pcnfsd
:
CIS_COMMANDS

setting 2.2.7 all ready 'Disable the tcpspray service (Automated)' '' <<'CIS_COMMANDS'
set -e
rpm -e tcpspray
:
CIS_COMMANDS

setting 2.2.18 workstation ready 'Ensure CUPS is not enabled (Automated)' '' <<'CIS_COMMANDS'
set -e
systemctl --now disable cups
:
CIS_COMMANDS

setting 3.1.4 all review 'Enable VEPA mode traffic for OSA network devices (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
echo forward >/sys/devices/qeth/<devno>/isolation
:
CIS_COMMANDS

setting 3.1.5 all review 'Enable traffic isolation between OSA cards (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
echo drop >/sys/devices/qeth/<devno>/isolation
:
CIS_COMMANDS

setting 3.3.2 all review 'Disable forwarding of packets (Automated)' 'it also needs file content or a setting that is not a command; it stops this computer from passing on network traffic, which Docker and virtual machines need' <<'CIS_COMMANDS'
set -e
sysctl -w net.ipv4.ip_forward=0
sysctl -w net.ipv4.route.flush=1
:
CIS_COMMANDS

setting 3.5 workstation review 'Ensure wireless interfaces are disabled (Automated)' 'it turns off Wi-Fi' <<'CIS_COMMANDS'
set -e
nmcli radio all off
:
CIS_COMMANDS

setting 3.6 all review 'Disable IPv6 (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
grub2-mkconfig –o /boot/grub2/grub.cfg
:
CIS_COMMANDS

setting 4.1.1.1 all ready 'Ensure auditd is installed (Automated)' '' <<'CIS_COMMANDS'
set -e
dnf install audit audit-libs
:
CIS_COMMANDS

setting 4.1.1.2 all ready 'Ensure auditd service is enabled (Automated)' '' <<'CIS_COMMANDS'
set -e
systemctl --now enable auditd
:
CIS_COMMANDS

setting 4.1.13 all review 'Ensure use of privileged commands is collected (Automated)' 'it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
find <partition> -xdev \( -perm -4000 -o -perm -2000 \) -type f | awk '{print "-a always,exit -F path=" $1 " -F perm=x -F auid>='"$(awk '/^\s*UID_MIN/{print $2}' /etc/login.defs)"' -F auid!=4294967295 -k privileged" }'

find <partition> -xdev \( -perm -4000 -o -perm -2000 \) -type f | awk '{print "-a always,exit -F path=" $1 " -F perm=x -F auid>='"$(awk '/^\s*UID_MIN/{print $2}' /etc/login.defs)"' -F auid!=4294967295 -k privileged" }' >> /etc/audit/rules.d/privileged.rules
:
CIS_COMMANDS

setting 4.2.4 all ready 'Ensure permissions on operating system resources (OSR) (Automated)' '' <<'CIS_COMMANDS'
set -e
chmod g-wx,o-wrx /var/log/secure
:
CIS_COMMANDS

setting 4.4 all review 'Ensure logging of login success or failure (Automated)' 'part of it is file content or output, not a command; it also needs file content or a setting that is not a command; it uses a value that you have to set first' <<'CIS_COMMANDS'
set -e
printf '1,a\n$ActionFileDefaultTemplate RSYSLOG_TraditionalFileFormat
        \n.\nw\nq\n' | ed $file

printf '*.info;mail.none;authpriv.none;cron.none
       /var/log/messages\n' >> $file

printf 'authpriv.* /var/log/secure\n' >> $file
:
CIS_COMMANDS

setting 6.3 all review 'Enable timeout support for login shells (Automated)' 'it uses a value that you have to set first; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
usermod --shell /bin/bash $Uid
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
