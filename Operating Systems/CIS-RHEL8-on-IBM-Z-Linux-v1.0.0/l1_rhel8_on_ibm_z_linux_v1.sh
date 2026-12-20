#!/usr/bin/env bash
# CIS RHEL8 on IBM Z Linux Benchmark v1.0.0 - Level 1
# Made by cis_repo_builder.py from the commands in the benchmark.
#
#   ./l1_rhel8_on_ibm_z_linux_v1.sh                          list the settings, change nothing
#   ./l1_rhel8_on_ibm_z_linux_v1.sh --show                   list them with their commands
#   sudo ./l1_rhel8_on_ibm_z_linux_v1.sh --apply             run every "ready" setting
#   sudo ./l1_rhel8_on_ibm_z_linux_v1.sh --apply --only ID   run one setting, also a "review" one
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
    LOG="$PWD/l1_rhel8_on_ibm_z_linux_v1-$(date +%Y%m%d-%H%M%S).log"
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

TOTAL=130; seen=0; LIVE=0; CLEAR=""; COLS=80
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

setting 1.1.1.1 all review 'Ensure mounting of cramfs filesystems is disabled (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
rmmod cramfs
:
CIS_COMMANDS

setting 1.1.1.3 all review 'Ensure mounting of squashfs filesystems is disabled (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
rmmod squashfs
:
CIS_COMMANDS

setting 1.1.1.4 all review 'Ensure mounting of udf filesystems is disabled (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
rmmod udf
:
CIS_COMMANDS

setting 1.1.2 all review 'Ensure /tmp is configured (Automated)' 'it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited' <<'CIS_COMMANDS'
set -e
systemctl unmask tmp.mount
systemctl enable tmp.mount
:
CIS_COMMANDS

setting 1.1.3 all review 'Ensure nodev option set on /tmp partition (Automated)' 'it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited' <<'CIS_COMMANDS'
set -e
mount -o remount,nodev /tmp

mount -o remount,nodev /tmp
:
CIS_COMMANDS

setting 1.1.4 all review 'Ensure nosuid option set on /tmp partition (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
mount -o remount,nosuid /tmp

mount -o remount,nosuid /tmp
:
CIS_COMMANDS

setting 1.1.5 all review 'Ensure noexec option set on /tmp partition (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
mount -o remount,noexec /tmp

mount -o remount,noexec /tmp
:
CIS_COMMANDS

setting 1.1.8 all review 'Ensure nodev option set on /var/tmp partition (Automated)' 'a file has to be edited' <<'CIS_COMMANDS'
set -e
mount -o remount,nodev /var/tmp
:
CIS_COMMANDS

setting 1.1.9 all review 'Ensure nosuid option set on /var/tmp partition (Automated)' 'a file has to be edited' <<'CIS_COMMANDS'
set -e
mount -o remount,nosuid /var/tmp
:
CIS_COMMANDS

setting 1.1.10 all review 'Ensure noexec option set on /var/tmp partition (Automated)' 'a file has to be edited' <<'CIS_COMMANDS'
set -e
mount -o remount,noexec /var/tmp
:
CIS_COMMANDS

setting 1.1.14 all review 'Ensure nodev option set on /home partition (Automated)' 'a file has to be edited' <<'CIS_COMMANDS'
set -e
mount -o remount,nodev /home
:
CIS_COMMANDS

setting 1.1.15 all review 'Ensure nodev option set on /dev/shm partition (Automated)' 'a file has to be edited' <<'CIS_COMMANDS'
set -e
mount -o remount,nodev /dev/shm
:
CIS_COMMANDS

setting 1.1.16 all review 'Ensure nosuid option set on /dev/shm partition (Automated)' 'a file has to be edited' <<'CIS_COMMANDS'
set -e
mount -o remount,nosuid /dev/shm
:
CIS_COMMANDS

setting 1.1.17 all review 'Ensure noexec option set on /dev/shm partition (Automated)' 'a file has to be edited' <<'CIS_COMMANDS'
set -e
mount -o remount,noexec /dev/shm
:
CIS_COMMANDS

setting 1.1.21 all ready 'Ensure sticky bit is set on all world-writable directories (Automated)' '' <<'CIS_COMMANDS'
set -e
df --local -P | awk '{if (NR!=1) print $6}' | xargs -I '{}' find '{}' -xdev -type d \( -perm -0002 -a ! -perm -1000 \) 2>/dev/null | xargs -I '{}' chmod a+t '{}'
:
CIS_COMMANDS

setting 1.1.22 server ready 'Disable Automounting (Automated)' '' <<'CIS_COMMANDS'
set -e
systemctl --now disable autofs
:
CIS_COMMANDS

setting 1.3.1 all ready 'Ensure sudo is installed (Automated)' '' <<'CIS_COMMANDS'
set -e
dnf install sudo
:
CIS_COMMANDS

setting 1.4.1 all ready 'Ensure AIDE is installed (Automated)' '' <<'CIS_COMMANDS'
set -e
dnf install aide

aide --init
mv /var/lib/aide/aide.db.new.gz /var/lib/aide/aide.db.gz
:
CIS_COMMANDS

setting 1.4.2 all review 'Ensure filesystem integrity is regularly checked (Automated)' 'it also needs file content or a setting that is not a command; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
cp ./config/aidecheck.service /etc/systemd/system/aidecheck.service
cp ./config/aidecheck.timer /etc/systemd/system/aidecheck.timer
chmod 0644 /etc/systemd/system/aidecheck.*
systemctl reenable aidecheck.timer
systemctl restart aidecheck.timer
systemctl daemon-reload

crontab -u root -e
:
CIS_COMMANDS

setting 1.5.2 all ready 'Ensure permissions on the boot loader configuration are configured (Automated)' '' <<'CIS_COMMANDS'
set -e
chown root:root /etc/zipl.conf
chown root:root /boot/loader/entries/*
chmod 600 /etc/zipl.conf
chmod 600 /boot/loader/entries/*
:
CIS_COMMANDS

setting 1.5.3 all review 'Ensure boot loader password is set (Automated)' 'part of it is file content or output, not a command; it has a placeholder to fill in; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
grub2-setpassword
Enter password: <password>
Confirm password: <password>

grub2-mkconfig -o /boot/grub2/grub.cfg
:
CIS_COMMANDS

setting 1.6.1 all review 'Ensure core dumps are restricted (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sysctl -w fs.suid_dumpable=0

systemctl daemon-reload
:
CIS_COMMANDS

setting 1.6.2 all review 'Ensure address space layout randomization (ASLR) is enabled (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sysctl -w kernel.randomize_va_space=2
:
CIS_COMMANDS

setting 1.8.1.1 all review 'Ensure message of the day is configured properly (Automated)' 'it has alternatives or conditions; a file has to be edited' <<'CIS_COMMANDS'
set -e
rm /etc/motd
:
CIS_COMMANDS

setting 1.8.1.2 all ready 'Ensure local login warning banner is configured properly (Automated)' '' <<'CIS_COMMANDS'
set -e
echo "Authorized uses only. All activity may be monitored and reported." > /etc/issue
:
CIS_COMMANDS

setting 1.8.1.3 all ready 'Ensure remote login warning banner is configured properly (Automated)' '' <<'CIS_COMMANDS'
set -e
echo "Authorized uses only. All activity may be monitored and reported." > /etc/issue.net
:
CIS_COMMANDS

setting 1.8.1.4 all ready 'Ensure permissions on /etc/motd are configured (Automated)' '' <<'CIS_COMMANDS'
set -e
chown root:root /etc/motd
chmod u-x,go-wx /etc/motd
:
CIS_COMMANDS

setting 1.8.1.5 all ready 'Ensure permissions on /etc/issue are configured (Automated)' '' <<'CIS_COMMANDS'
set -e
chown root:root /etc/issue
chmod u-x,go-wx /etc/issue
:
CIS_COMMANDS

setting 1.8.1.6 all ready 'Ensure permissions on /etc/issue.net are configured (Automated)' '' <<'CIS_COMMANDS'
set -e
chown root:root /etc/issue.net
chmod u-x,go-wx /etc/issue.net
:
CIS_COMMANDS

setting 1.9 all review 'Ensure updates, patches, and additional security software are installed (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
dnf update
:
CIS_COMMANDS

setting 1.10 all review 'Ensure system-wide crypto policy is not legacy (Automated)' 'it has a placeholder to fill in; it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
update-crypto-policies --set <CRYPTO POLICY>

update-crypto-policies --set DEFAULT

update-crypto-policies
:
CIS_COMMANDS

setting 2.1.1 all review 'Ensure xinetd is not installed (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
dnf remove xinetd
:
CIS_COMMANDS

setting 2.2.1.1 all review 'Ensure time synchronization is in use (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
dnf install chrony
:
CIS_COMMANDS

setting 2.2.2 server review 'Ensure X Window System is not installed (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
dnf remove xorg-x11*
:
CIS_COMMANDS

setting 2.2.3 all ready 'Ensure rsync service is not enabled (Automated)' '' <<'CIS_COMMANDS'
set -e
systemctl --now disable rsyncd
:
CIS_COMMANDS

setting 2.2.4 all ready 'Ensure Avahi Server is not enabled (Automated)' '' <<'CIS_COMMANDS'
set -e
systemctl --now disable avahi-daemon
:
CIS_COMMANDS

setting 2.2.5 all ready 'Ensure SNMP Server is not enabled (Automated)' '' <<'CIS_COMMANDS'
set -e
systemctl --now disable snmpd
:
CIS_COMMANDS

setting 2.2.8 all ready 'Ensure HTTP Proxy Server is not enabled (Automated)' '' <<'CIS_COMMANDS'
set -e
systemctl --now disable squid
:
CIS_COMMANDS

setting 2.2.9 all ready 'Ensure Samba is not enabled (Automated)' '' <<'CIS_COMMANDS'
set -e
systemctl --now disable smb
:
CIS_COMMANDS

setting 2.2.10 all ready 'Ensure IMAP and POP3 server is not enabled (Automated)' '' <<'CIS_COMMANDS'
set -e
systemctl disable dovecot
:
CIS_COMMANDS

setting 2.2.11 all ready 'Ensure HTTP server is not enabled (Automated)' '' <<'CIS_COMMANDS'
set -e
systemctl --now disable httpd
:
CIS_COMMANDS

setting 2.2.12 all ready 'Ensure FTP Server is not enabled (Automated)' '' <<'CIS_COMMANDS'
set -e
systemctl --now disable vsftpd
:
CIS_COMMANDS

setting 2.2.13 all ready 'Ensure DNS Server is not enabled (Automated)' '' <<'CIS_COMMANDS'
set -e
systemctl --now disable named
:
CIS_COMMANDS

setting 2.2.14 all ready 'Ensure NFS is not enabled (Automated)' '' <<'CIS_COMMANDS'
set -e
systemctl --now disable nfs
:
CIS_COMMANDS

setting 2.2.15 all ready 'Ensure RPC is not enabled (Automated)' '' <<'CIS_COMMANDS'
set -e
systemctl --now disable rpcbind
:
CIS_COMMANDS

setting 2.2.16 all ready 'Ensure LDAP server is not enabled (Automated)' '' <<'CIS_COMMANDS'
set -e
systemctl --now disable slapd
:
CIS_COMMANDS

setting 2.2.17 all ready 'Ensure DHCP Server is not enabled (Automated)' '' <<'CIS_COMMANDS'
set -e
systemctl --now disable dhcpd
:
CIS_COMMANDS

setting 2.2.18 server ready 'Ensure CUPS is not enabled (Automated)' '' <<'CIS_COMMANDS'
set -e
systemctl --now disable cups
:
CIS_COMMANDS

setting 2.2.19 all ready 'Ensure NIS Server is not enabled (Automated)' '' <<'CIS_COMMANDS'
set -e
systemctl --now disable ypserv
:
CIS_COMMANDS

setting 2.2.20 all review 'Ensure mail transfer agent is configured for local-only mode (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
systemctl restart postfix
:
CIS_COMMANDS

setting 2.3.1 all review 'Ensure NIS Client is not installed (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
dnf remove ypbind
:
CIS_COMMANDS

setting 2.3.2 all review 'Ensure telnet client is not installed (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
dnf remove telnet
:
CIS_COMMANDS

setting 2.3.3 all review 'Ensure LDAP client is not installed (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
dnf remove openldap-clients
:
CIS_COMMANDS

setting 3.1.1 all review 'Ensure IP forwarding is disabled (Automated)' 'it stops this computer from passing on network traffic, which Docker and virtual machines need' <<'CIS_COMMANDS'
set -e
grep -Els "^\s*net\.ipv4\.ip_forward\s*=\s*1" /etc/sysctl.conf /etc/sysctl.d/*.conf /usr/lib/sysctl.d/*.conf /run/sysctl.d/*.conf | while read filename; do sed -ri "s/^\s*(net\.ipv4\.ip_forward\s*)(=)(\s*\S+\b).*$/# *REMOVED* \1/" $filename; done; sysctl -w net.ipv4.ip_forward=0; sysctl -w net.ipv4.route.flush=1 || true
grep -Els "^\s*net\.ipv6\.conf\.all\.forwarding\s*=\s*1" /etc/sysctl.conf /etc/sysctl.d/*.conf /usr/lib/sysctl.d/*.conf /run/sysctl.d/*.conf | while read filename; do sed -ri "s/^\s*(net\.ipv6\.conf\.all\.forwarding\s*)(=)(\s*\S+\b).*$/# *REMOVED* \1/" $filename; done; sysctl -w net.ipv6.conf.all.forwarding=0; sysctl -w net.ipv6.route.flush=1 || true
:
CIS_COMMANDS

setting 3.1.2 all review 'Ensure packet redirect sending is disabled (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sysctl -w net.ipv4.conf.all.send_redirects=0
sysctl -w net.ipv4.conf.default.send_redirects=0
sysctl -w net.ipv4.route.flush=1
:
CIS_COMMANDS

setting 3.2.1 all review 'Ensure source routed packets are not accepted (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sysctl -w net.ipv4.conf.all.accept_source_route=0
sysctl -w net.ipv4.conf.default.accept_source_route=0
sysctl -w net.ipv6.conf.all.accept_source_route=0
sysctl -w net.ipv6.conf.default.accept_source_route=0
sysctl -w net.ipv4.route.flush=1
sysctl -w net.ipv6.route.flush=1
:
CIS_COMMANDS

setting 3.2.2 all review 'Ensure ICMP redirects are not accepted (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sysctl -w net.ipv4.conf.all.accept_redirects=0
sysctl -w net.ipv4.conf.default.accept_redirects=0
sysctl -w net.ipv6.conf.all.accept_redirects=0
sysctl -w net.ipv6.conf.default.accept_redirects=0
sysctl -w net.ipv4.route.flush=1
sysctl -w net.ipv6.route.flush=1
:
CIS_COMMANDS

setting 3.2.3 all review 'Ensure secure ICMP redirects are not accepted (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sysctl -w net.ipv4.conf.all.secure_redirects=0
sysctl -w net.ipv4.conf.default.secure_redirects=0
sysctl -w net.ipv4.route.flush=1
:
CIS_COMMANDS

setting 3.2.4 all review 'Ensure suspicious packets are logged (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sysctl -w net.ipv4.conf.all.log_martians=1
sysctl -w net.ipv4.conf.default.log_martians=1
sysctl -w net.ipv4.route.flush=1
:
CIS_COMMANDS

setting 3.2.5 all ready 'Ensure broadcast ICMP requests are ignored (Automated)' '' <<'CIS_COMMANDS'
set -e
grep -Els "^\s*net\.ipv4\.icmp_echo_ignore_broadcasts\s*=\s*0" /etc/sysctl.conf /etc/sysctl.d/*.conf /usr/lib/sysctl.d/*.conf /run/sysctl.d/*.conf | while read filename; do sed -ri "s/^\s*(net\.ipv4\.icmp_echo_ignore_broadcasts\s*)(=)(\s*\S+\b).*$/# *REMOVED* \1/" $filename; done; sysctl -w net.icmp_echo_ignore_broadcasts=1; sysctl -w net.ipv4.route.flush=1 || true
:
CIS_COMMANDS

setting 3.2.6 all ready 'Ensure bogus ICMP responses are ignored (Automated)' '' <<'CIS_COMMANDS'
set -e
grep -Els "^\s*net\.ipv4\.icmp_ignore_bogus_error_responses\s*=\s*0" /etc/sysctl.conf /etc/sysctl.d/*.conf /usr/lib/sysctl.d/*.conf /run/sysctl.d/*.conf | while read filename; do sed -ri "s/^\s*(net\.ipv4\.icmp_ignore_bogus_error_responses\s*)(=)(\s*\S+\b).*$/# *REMOVED* \1/" $filename; done; sysctl -w net.ipv4.icmp_ignore_bogus_error_responses=1; sysctl -w net.ipv4.route.flush=1 || true
:
CIS_COMMANDS

setting 3.2.7 all review 'Ensure reverse path filtering is enabled (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sysctl -w net.ipv4.conf.all.rp_filter=1
sysctl -w net.ipv4.conf.default.rp_filter=1
sysctl -w net.ipv4.route.flush=1
:
CIS_COMMANDS

setting 3.2.8 all ready 'Ensure TCP SYN Cookies is enabled (Automated)' '' <<'CIS_COMMANDS'
set -e
grep -Els "^\s*net\.ipv4\.tcp_syncookies\s*=\s*[02]*" /etc/sysctl.conf /etc/sysctl.d/*.conf /usr/lib/sysctl.d/*.conf /run/sysctl.d/*.conf | while read filename; do sed -ri "s/^\s*(net\.ipv4\.tcp_syncookies\s*)(=)(\s*\S+\b).*$/# *REMOVED* \1/" $filename; done; sysctl -w net.ipv4.tcp_syncookies=1; sysctl -w net.ipv4.route.flush=1 || true
:
CIS_COMMANDS

setting 3.2.9 all review 'Ensure IPv6 router advertisements are not accepted (Automated)' 'it also needs file content or a setting that is not a command; computers that get their IPv6 address automatically can lose it' <<'CIS_COMMANDS'
set -e
sysctl -w net.ipv6.conf.all.accept_ra=0
sysctl -w net.ipv6.conf.default.accept_ra=0
sysctl -w net.ipv6.route.flush=1
:
CIS_COMMANDS

setting 3.4.1.1 all review 'Ensure a Firewall package is installed (Automated)' 'it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
dnf install firewalld

dnf install nftables

dnf install iptables
:
CIS_COMMANDS

setting 3.4.2.1 all review 'Ensure firewalld service is enabled and running (Automated)' 'a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
systemctl --now enable firewalld
:
CIS_COMMANDS

setting 3.4.2.2 all ready 'Ensure iptables is not enabled (Automated)' '' <<'CIS_COMMANDS'
set -e
systemctl --now mask iptables
:
CIS_COMMANDS

setting 3.4.2.3 all review 'Ensure nftables is not enabled (Automated)' 'a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
systemctl --now mask nftables
:
CIS_COMMANDS

setting 3.4.2.4 all review 'Ensure default zone is set (Automated)' 'it has a placeholder to fill in; it comes with an example to adapt; a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
firewall-cmd --set-default-zone=<NAME_OF_ZONE>

firewall-cmd --set-default-zone=public
:
CIS_COMMANDS

setting 3.4.2.5 all review 'Ensure network interfaces are assigned to appropriate zone (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in; it comes with an example to adapt; a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
firewall-cmd --zone=<Zone NAME> --change-interface=<INTERFACE NAME>

firewall-cmd --zone=customezone --change-interface=eth0
:
CIS_COMMANDS

setting 3.4.2.6 all review 'Ensure unnecessary services and ports are not accepted (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; it has a placeholder to fill in; it comes with an example to adapt; a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
firewall-cmd --remove-service=<service>

firewall-cmd --remove-port=<port-number>/<port-type>

firewall-cmd --remove-port=25/tcp

firewall-cmd --runtime-to-permanent
:
CIS_COMMANDS

setting 3.4.3.1 all review 'Ensure iptables are flushed (Manual)' 'CIS marks it as Manual; a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
iptables -F

ip6tables -F
:
CIS_COMMANDS

setting 3.4.3.2 all review 'Ensure a table exists (Automated)' 'it has a placeholder to fill in; it comes with an example to adapt; a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
nft create table inet <table name>

nft create table inet filter
:
CIS_COMMANDS

setting 3.4.3.3 all review 'Ensure base chains exist (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in; it comes with an example to adapt; a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
nft create chain inet <table name> <base chain name> { type filter hook <(input|forward|output)> priority 0 \; }

nft create chain inet filter input { type filter hook input priority 0 \; }
nft create chain inet filter forward { type filter hook forward priority 0 \; }
nft create chain inet filter output { type filter hook output priority 0 \;
}
:
CIS_COMMANDS

setting 3.4.3.4 all review 'Ensure loopback traffic is configured (Automated)' 'a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
nft add rule inet filter input iif lo accept
nft create rule inet filter input ip saddr 127.0.0.0/8 counter drop
nft add rule inet filter input ip6 saddr ::1 counter drop
:
CIS_COMMANDS

setting 3.4.3.5 all review 'Ensure outbound and established connections are configured (Manual)' 'CIS marks it as Manual; a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
nft add rule inet filter input ip protocol tcp ct state established accept
nft add rule inet filter input ip protocol udp ct state established accept
nft add rule inet filter input ip protocol icmp ct state established accept
nft add rule inet filter output ip protocol tcp ct state new,related,established accept
nft add rule inet filter output ip protocol udp ct state new,related,established accept
nft add rule inet filter output ip protocol icmp ct state new,related,established accept
:
CIS_COMMANDS

setting 3.4.3.6 all review 'Ensure default deny firewall policy (Automated)' 'it has a placeholder to fill in; it comes with an example to adapt; a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
nft chain <table family> <table name> <chain name> { policy drop \; }

nft chain inet filter input { policy drop \; }
nft chain inet filter forward { policy drop \; }
nft chain inet filter output { policy drop \; }
:
CIS_COMMANDS

setting 3.4.3.7 all review 'Ensure nftables service is enabled (Automated)' 'a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
systemctl --now enable nftables
:
CIS_COMMANDS

setting 3.4.3.8 all review 'Ensure nftables rules are permanent (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited; it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
vi /etc/sysconfig/nftables.conf
:
CIS_COMMANDS

setting 3.4.4.1.1 all review 'Ensure iptables packages are installed (Automated)' 'a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
yum install iptables iptables-services
:
CIS_COMMANDS

setting 3.4.4.1.2 all review 'Ensure nftables is not installed (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
yum remove nftables
:
CIS_COMMANDS

setting 3.4.4.1.3 all review 'Ensure firewalld is not installed or stopped and masked (Automated)' 'it has alternatives or conditions; it removes software, so check that nothing needs it; a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
yum remove firewalld

systemctl --now mask firewalld
:
CIS_COMMANDS

setting 3.4.4.2.1 all review 'Ensure default deny firewall policy (Automated)' 'a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
iptables -P INPUT DROP
iptables -P OUTPUT DROP
iptables -P FORWARD DROP
:
CIS_COMMANDS

setting 3.4.4.2.2 all review 'Ensure loopback traffic is configured (Automated)' 'a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
iptables -A INPUT -i lo -j ACCEPT
iptables -A OUTPUT -o lo -j ACCEPT
iptables -A INPUT -s 127.0.0.0/8 -j DROP
:
CIS_COMMANDS

setting 3.4.4.2.3 all review 'Ensure outbound and established connections are configured (Manual)' 'CIS marks it as Manual; a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
iptables -A OUTPUT -p tcp -m state --state NEW,ESTABLISHED -j ACCEPT
iptables -A OUTPUT -p udp -m state --state NEW,ESTABLISHED -j ACCEPT
iptables -A OUTPUT -p icmp -m state --state NEW,ESTABLISHED -j ACCEPT
iptables -A INPUT -p tcp -m state --state ESTABLISHED -j ACCEPT
iptables -A INPUT -p udp -m state --state ESTABLISHED -j ACCEPT
iptables -A INPUT -p icmp -m state --state ESTABLISHED -j ACCEPT
:
CIS_COMMANDS

setting 3.4.4.2.4 all review 'Ensure firewall rules exist for all open ports (Automated)' 'it has a placeholder to fill in; a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
iptables -A INPUT -p <protocol> --dport <port> -m state --state NEW -j ACCEPT
:
CIS_COMMANDS

setting 3.4.4.3.1 all review 'Ensure IPv6 default deny firewall policy (Automated)' 'a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
ip6tables -P INPUT DROP
ip6tables -P OUTPUT DROP
ip6tables -P FORWARD DROP
:
CIS_COMMANDS

setting 3.4.4.3.2 all review 'Ensure IPv6 loopback traffic is configured (Automated)' 'a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
ip6tables -A INPUT -i lo -j ACCEPT
ip6tables -A OUTPUT -o lo -j ACCEPT
ip6tables -A INPUT -s ::1 -j DROP
:
CIS_COMMANDS

setting 3.4.4.3.3 all review 'Ensure IPv6 outbound and established connections are configured (Manual)' 'CIS marks it as Manual; a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
ip6tables -A OUTPUT -p tcp -m state --state NEW,ESTABLISHED -j ACCEPT
ip6tables -A OUTPUT -p udp -m state --state NEW,ESTABLISHED -j ACCEPT
ip6tables -A OUTPUT -p icmp -m state --state NEW,ESTABLISHED -j ACCEPT
ip6tables -A INPUT -p tcp -m state --state ESTABLISHED -j ACCEPT
ip6tables -A INPUT -p udp -m state --state ESTABLISHED -j ACCEPT
ip6tables -A INPUT -p icmp -m state --state ESTABLISHED -j ACCEPT
:
CIS_COMMANDS

setting 3.4.4.3.4 all review 'Ensure IPv6 firewall rules exist for all open ports (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in; a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
ip6tables -A INPUT -p <protocol> --dport <port> -m state --state NEW -j ACCEPT
:
CIS_COMMANDS

setting 3.5 server review 'Ensure wireless interfaces are disabled (Automated)' 'it turns off Wi-Fi' <<'CIS_COMMANDS'
set -e
nmcli radio all off
:
CIS_COMMANDS

setting 4.2.1.1 all ready 'Ensure rsyslog is installed (Automated)' '' <<'CIS_COMMANDS'
set -e
dnf install rsyslog
:
CIS_COMMANDS

setting 4.2.1.2 all ready 'Ensure rsyslog Service is enabled (Automated)' '' <<'CIS_COMMANDS'
set -e
systemctl --now enable rsyslog
:
CIS_COMMANDS

setting 4.2.1.4 all review 'Ensure logging is configured (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
systemctl restart rsyslog
:
CIS_COMMANDS

setting 4.2.1.5 all review 'Ensure rsyslog is configured to send logs to a remote log host (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
systemctl restart rsyslog
:
CIS_COMMANDS

setting 4.2.1.6 all review 'Ensure remote rsyslog messages are only accepted on designated log hosts. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited; it uses a value that you have to set first' <<'CIS_COMMANDS'
set -e
$ModLoad imtcp
$InputTCPServerRun 514

systemctl restart rsyslog
:
CIS_COMMANDS

setting 4.2.3 all review 'Ensure permissions on all logfiles are configured (Automated)' 'a command was rejoined from several lines' <<'CIS_COMMANDS'
set -e
find /var/log -type f -exec chmod g-wx,o-rwx "{}" + -o -type d -exec chmod g-w,o-rwx "{}" +
:
CIS_COMMANDS

setting 5.1.1 all ready 'Ensure cron daemon is enabled (Automated)' '' <<'CIS_COMMANDS'
set -e
systemctl --now enable crond
:
CIS_COMMANDS

setting 5.1.2 all ready 'Ensure permissions on /etc/crontab are configured (Automated)' '' <<'CIS_COMMANDS'
set -e
chown root:root /etc/crontab
chmod og-rwx /etc/crontab
:
CIS_COMMANDS

setting 5.1.3 all ready 'Ensure permissions on /etc/cron.hourly are configured (Automated)' '' <<'CIS_COMMANDS'
set -e
chown root:root /etc/cron.hourly
chmod og-rwx /etc/cron.hourly
:
CIS_COMMANDS

setting 5.1.4 all ready 'Ensure permissions on /etc/cron.daily are configured (Automated)' '' <<'CIS_COMMANDS'
set -e
chown root:root /etc/cron.daily
chmod og-rwx /etc/cron.daily
:
CIS_COMMANDS

setting 5.1.5 all ready 'Ensure permissions on /etc/cron.weekly are configured (Automated)' '' <<'CIS_COMMANDS'
set -e
chown root:root /etc/cron.weekly
chmod og-rwx /etc/cron.weekly
:
CIS_COMMANDS

setting 5.1.6 all ready 'Ensure permissions on /etc/cron.monthly are configured (Automated)' '' <<'CIS_COMMANDS'
set -e
chown root:root /etc/cron.monthly
chmod og-rwx /etc/cron.monthly
:
CIS_COMMANDS

setting 5.1.7 all ready 'Ensure permissions on /etc/cron.d are configured (Automated)' '' <<'CIS_COMMANDS'
set -e
chown root:root /etc/cron.d
chmod og-rwx /etc/cron.d
:
CIS_COMMANDS

setting 5.1.8 all ready 'Ensure at/cron is restricted to authorized users (Automated)' '' <<'CIS_COMMANDS'
set -e
rm /etc/cron.deny
rm /etc/at.deny
touch /etc/cron.allow
touch /etc/at.allow
chmod og-rwx /etc/cron.allow
chmod og-rwx /etc/at.allow
chown root:root /etc/cron.allow
chown root:root /etc/at.allow
:
CIS_COMMANDS

setting 5.2.1 all ready 'Ensure permissions on /etc/ssh/sshd_config are configured (Automated)' '' <<'CIS_COMMANDS'
set -e
chown root:root /etc/ssh/sshd_config
chmod og-rwx /etc/ssh/sshd_config
:
CIS_COMMANDS

setting 5.2.3 all ready 'Ensure permissions on SSH private host key files are configured (Automated)' '' <<'CIS_COMMANDS'
set -e
find /etc/ssh -xdev -type f -name 'ssh_host_*_key' -exec chown root:root {} \;
find /etc/ssh -xdev -type f -name 'ssh_host_*_key' -exec chmod 0600 {} \;
:
CIS_COMMANDS

setting 5.2.4 all review 'Ensure permissions on SSH public host key files are configured (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines' <<'CIS_COMMANDS'
set -e
find /etc/ssh -xdev -type f -name 'ssh_host_*_key.pub' -exec chmod 0644 {} \;
#find /etc/ssh -xdev -type f -name 'ssh_host_*_key.pub' -exec chown root:root {} \;
:
CIS_COMMANDS

setting 5.2.20 all ready 'Ensure system-wide crypto policy is not over-ridden (Automated)' '' <<'CIS_COMMANDS'
set -e
sed -ri "s/^\s*(CRYPTO_POLICY\s*=.*)$/# \1/" /etc/sysconfig/sshd
systemctl reload sshd
:
CIS_COMMANDS

setting 5.3.1 all review 'Create custom authselect profile (Automated)' 'part of it is file content or output, not a command; it has a placeholder to fill in; it comes with an example to adapt; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
authselect create-profile <custom-profile name> -b <default profile to
copy>

authselect create-profile custom-profile -b sssd --symlink-meta
:
CIS_COMMANDS

setting 5.3.2 all review 'Select authselect profile (Automated)' 'it has a placeholder to fill in; it comes with an example to adapt; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
authselect select custom/<CUSTOM PROFILE NAME> {with-<OPTIONS>}

authselect select custom/custom-profile with-sudo with-faillock without-nullok
:
CIS_COMMANDS

setting 5.3.3 all review 'Ensure authselect includes with-faillock (Automated)' 'it has a placeholder to fill in; it comes with an example to adapt; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
authselect select <PROFILE NAME> with-faillock

authselect select custom/custom-profile with-sudo with-faillock without-nullok
:
CIS_COMMANDS

setting 5.5.1.1 all review 'Ensure password expiration is 365 days or less (Automated)' 'it also needs file content or a setting that is not a command; it has a placeholder to fill in; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
chage --maxdays 365 <user>
:
CIS_COMMANDS

setting 5.5.1.2 all review 'Ensure minimum days between password changes is 7 or more (Automated)' 'it also needs file content or a setting that is not a command; it has a placeholder to fill in; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
chage --mindays 7 <user>
:
CIS_COMMANDS

setting 5.5.1.3 all review 'Ensure password expiration warning days is 7 or more (Automated)' 'it also needs file content or a setting that is not a command; it has a placeholder to fill in; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
chage --warndays 7 <user>
:
CIS_COMMANDS

setting 5.5.1.4 all review 'Ensure inactive password lock is 30 days or less (Automated)' 'it has a placeholder to fill in; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
useradd -D -f 30

chage --inactive 30 <user>
:
CIS_COMMANDS

setting 5.5.2 all review 'Ensure system accounts are secured (Automated)' 'it also needs file content or a setting that is not a command; it has a placeholder to fill in; the next step depends on what the command shows; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
usermod -s $(which nologin) <user>

usermod -L <user>
:
CIS_COMMANDS

setting 5.5.4 all review 'Ensure default group for the root account is GID 0 (Automated)' 'a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
usermod -g 0 root
:
CIS_COMMANDS

setting 6.1.2 all ready 'Ensure permissions on /etc/passwd are configured (Automated)' '' <<'CIS_COMMANDS'
set -e
chown root:root /etc/passwd
chmod 644 /etc/passwd
:
CIS_COMMANDS

setting 6.1.3 all review 'Ensure permissions on /etc/shadow are configured (Automated)' 'it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
chown root:root /etc/shadow
chown root:shadow /etc/shadow
chmod o-rwx,g-wx /etc/shadow
:
CIS_COMMANDS

setting 6.1.4 all ready 'Ensure permissions on /etc/group are configured (Automated)' '' <<'CIS_COMMANDS'
set -e
chown root:root /etc/group
chmod 644 /etc/group
:
CIS_COMMANDS

setting 6.1.5 all review 'Ensure permissions on /etc/gshadow are configured (Automated)' 'it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
chown root:root /etc/gshadow
chown root:shadow /etc/gshadow
chmod o-rwx,g-rw /etc/gshadow
:
CIS_COMMANDS

setting 6.1.6 all ready 'Ensure permissions on /etc/passwd- are configured (Automated)' '' <<'CIS_COMMANDS'
set -e
chown root:root /etc/passwd-
chmod u-x,go-rwx /etc/passwd-
:
CIS_COMMANDS

setting 6.1.7 all review 'Ensure permissions on /etc/shadow- are configured (Automated)' 'it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
chown root:root /etc/shadow-

chown root:shadow /etc/shadow-
chmod u-x,go-rwx /etc/shadow-
:
CIS_COMMANDS

setting 6.1.8 all ready 'Ensure permissions on /etc/group- are configured (Automated)' '' <<'CIS_COMMANDS'
set -e
chown root:root /etc/group-
chmod u-x,go-wx /etc/group-
:
CIS_COMMANDS

setting 6.1.9 all review 'Ensure permissions on /etc/gshadow- are configured (Automated)' 'it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
chown root:root /etc/gshadow-
chown root:shadow /etc/gshadow-
chmod o-rwx,g-rw /etc/gshadow-
:
CIS_COMMANDS

setting 6.1.15 all review 'Ensure udev rules have proper ownership (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
chown -R root.root /usr/lib/udev
chown -R root.root /etc/udev/rules.d
chmod -R go-w /usr/lib/udev
chmod -R go-w /etc/udev/ruled.d
:
CIS_COMMANDS

setting 6.2.1 all review 'Ensure password fields are not empty (Automated)' 'it has a placeholder to fill in; it has alternatives or conditions; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
passwd -l <username>
:
CIS_COMMANDS

setting 7.2.2 all review 'Enable SMART monitor (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
systemctl enable --now smartd.service
:
CIS_COMMANDS

setting 7.3.3 all review 'Ensure that unused PCI Devices are disabled (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
echo 0 >/sys/bus/pci/slots/<slot>/power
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
