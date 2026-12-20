#!/usr/bin/env bash
# CIS ROS Melodic Benchmark v1.0.0 (archived) - Level 1
# Made by cis_repo_builder.py from the commands in the benchmark.
#
#   ./l1_ros_melodic_v1.sh                          list the settings, change nothing
#   ./l1_ros_melodic_v1.sh --show                   list them with their commands
#   sudo ./l1_ros_melodic_v1.sh --apply             run every "ready" setting
#   sudo ./l1_ros_melodic_v1.sh --apply --only ID   run one setting, also a "review" one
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
        echo "This script is for ROS Melodic, but this computer runs $system $id $version."
        echo "Use the right script, or --force to run it anyway."
        exit 1
    fi
    LOG="$PWD/l1_ros_melodic_v1-$(date +%Y%m%d-%H%M%S).log"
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

TOTAL=135; seen=0; LIVE=0; CLEAR=""; COLS=80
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

setting 1.1.1.3 all review 'Ensure mounting of jffs2 filesystems is disabled (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
rmmod jffs2
:
CIS_COMMANDS

setting 1.1.1.4 all review 'Ensure mounting of hfs filesystems is disabled (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
rmmod hfs
:
CIS_COMMANDS

setting 1.1.1.5 all review 'Ensure mounting of hfsplus filesystems is disabled (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
rmmod hfsplus
:
CIS_COMMANDS

setting 1.1.1.6 all review 'Ensure mounting of udf filesystems is disabled (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
rmmod udf
:
CIS_COMMANDS

setting 1.1.1.7 all review 'Ensure mounting of FAT filesystems is limited (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
rmmod vfat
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

setting 1.1.22 all review 'Disable Automounting (Automated)' 'it has alternatives or conditions; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
systemctl --now disable autofs

apt purge autofs
:
CIS_COMMANDS

setting 1.3.1 all review 'Ensure sudo is installed (Automated)' 'it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
apt install sudo

apt install sudo-ldap
:
CIS_COMMANDS

setting 1.4.1 all ready 'Ensure AIDE is installed (Automated)' '' <<'CIS_COMMANDS'
set -e
apt install aide aide-common

aideinit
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

setting 1.5.1 all ready 'Ensure permissions on bootloader config are configured (Automated)' '' <<'CIS_COMMANDS'
set -e
chown root:root /boot/grub/grub.cfg
chmod og-rwx /boot/grub/grub.cfg
:
CIS_COMMANDS

setting 1.5.2 all review 'Ensure bootloader password is set (Automated)' 'part of it is file content or output, not a command; it also needs file content or a setting that is not a command; it has a placeholder to fill in; a file has to be edited; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
grub-mkpasswd-pbkdf2
Enter password: <password>
Reenter password: <password>
Your PBKDF2 is <encrypted-password>

update-grub
:
CIS_COMMANDS

setting 1.5.3 all review 'Ensure authentication required for single user mode (Automated)' 'a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
passwd root
:
CIS_COMMANDS

setting 1.6.2 all review 'Ensure address space layout randomization (ASLR) is enabled (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sysctl -w kernel.randomize_va_space=2
:
CIS_COMMANDS

setting 1.6.3 all review 'Ensure prelink is disabled (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
prelink -ua

apt purge prelink
:
CIS_COMMANDS

setting 1.6.4 all review 'Ensure core dumps are restricted (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sysctl -w fs.suid_dumpable=0

systemctl daemon-reload
:
CIS_COMMANDS

setting 1.7.1.1 all ready 'Ensure AppArmor is installed (Automated)' '' <<'CIS_COMMANDS'
set -e
apt install apparmor apparmor-utils
:
CIS_COMMANDS

setting 1.7.1.2 all review 'Ensure AppArmor is enabled in the bootloader configuration (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
update-grub
:
CIS_COMMANDS

setting 1.7.1.3 all review 'Ensure all AppArmor Profiles are in enforce or complain mode (Automated)' 'it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
aa-enforce /etc/apparmor.d/*

aa-complain /etc/apparmor.d/*
:
CIS_COMMANDS

setting 1.7.1.4 all review 'Ensure all AppArmor Profiles are enforcing (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
aa-enforce /etc/apparmor.d/*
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

setting 1.9 all review 'Ensure updates, patches, and additional security software are installed (Manual)' 'CIS marks it as Manual; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
apt upgrade

apt dist-upgrade
:
CIS_COMMANDS

setting 2.1.1 all review 'Ensure xinetd is not installed (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
apt purge xinetd
:
CIS_COMMANDS

setting 2.1.2 all review 'Ensure openbsd-inetd is not installed (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
apt-get remove openbsd-inetd
:
CIS_COMMANDS

setting 2.2.1.1 all ready 'Ensure time synchronization is in use (Automated)' '' <<'CIS_COMMANDS'
set -e
atp install chrony

apt install ntp
:
CIS_COMMANDS

setting 2.2.1.2 all review 'Ensure systemd-timesyncd is configured (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
systemctl enable systemd-timesyncd.service

systemctl start systemd-timesyncd.service
timedatectl set-ntp true
:
CIS_COMMANDS

setting 2.2.2 all review 'Ensure X Window System is not installed (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
apt purge xserver-xorg*
:
CIS_COMMANDS

setting 2.2.3 all ready 'Ensure Avahi Server is not enabled (Automated)' '' <<'CIS_COMMANDS'
set -e
systemctl --now disable avahi-daemon
:
CIS_COMMANDS

setting 2.2.4 all review 'Ensure CUPS is not enabled (Automated)' 'it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
systemctl --now disable cups
:
CIS_COMMANDS

setting 2.2.5 all review 'Ensure DHCP Server is not enabled (Automated)' 'it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
systemctl --now disable isc-dhcp-server
systemctl --now disable isc-dhcp-server6
:
CIS_COMMANDS

setting 2.2.6 all review 'Ensure LDAP server is not enabled (Automated)' 'it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
systemctl --now disable slapd
:
CIS_COMMANDS

setting 2.2.7 all ready 'Ensure NFS and RPC are not enabled (Automated)' '' <<'CIS_COMMANDS'
set -e
systemctl --now disable nfs-server
systemctl --now disable rpcbind
:
CIS_COMMANDS

setting 2.2.8 all ready 'Ensure DNS Server is not enabled (Automated)' '' <<'CIS_COMMANDS'
set -e
systemctl --now disable bind9
:
CIS_COMMANDS

setting 2.2.9 all ready 'Ensure FTP Server is not enabled (Automated)' '' <<'CIS_COMMANDS'
set -e
systemctl --now disable vsftpd
:
CIS_COMMANDS

setting 2.2.10 all ready 'Ensure HTTP server is not enabled (Automated)' '' <<'CIS_COMMANDS'
set -e
systemctl --now disable apache2
:
CIS_COMMANDS

setting 2.2.11 all review 'Ensure email services are not enabled (Automated)' 'it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
systemctl --now disable dovecot
:
CIS_COMMANDS

setting 2.2.12 all ready 'Ensure Samba is not enabled (Automated)' '' <<'CIS_COMMANDS'
set -e
systemctl --now disable smbd
:
CIS_COMMANDS

setting 2.2.13 all ready 'Ensure HTTP Proxy Server is not enabled (Automated)' '' <<'CIS_COMMANDS'
set -e
systemctl --now disable squid
:
CIS_COMMANDS

setting 2.2.14 all ready 'Ensure SNMP Server is not enabled (Automated)' '' <<'CIS_COMMANDS'
set -e
systemctl --now disable snmpd
:
CIS_COMMANDS

setting 2.2.15 all review 'Ensure mail transfer agent is configured for local-only mode (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
systemctl restart postfix
:
CIS_COMMANDS

setting 2.2.16 all ready 'Ensure rsync service is not enabled (Automated)' '' <<'CIS_COMMANDS'
set -e
systemctl --now disable rsync
:
CIS_COMMANDS

setting 2.2.17 all ready 'Ensure NIS Server is not enabled (Automated)' '' <<'CIS_COMMANDS'
set -e
systemctl --now disable nis
:
CIS_COMMANDS

setting 2.3.1 all review 'Ensure NIS Client is not installed (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
apt purge nis
:
CIS_COMMANDS

setting 2.3.2 all review 'Ensure rsh client is not installed (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
apt remove rsh-client
:
CIS_COMMANDS

setting 2.3.3 all review 'Ensure talk client is not installed (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
apt remove talk
:
CIS_COMMANDS

setting 2.3.4 all review 'Ensure telnet client is not installed (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
apt purge telnet
:
CIS_COMMANDS

setting 2.3.5 all review 'Ensure LDAP client is not installed (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
apt purge ldap-utils
:
CIS_COMMANDS

setting 3.1.1 all review 'Ensure packet redirect sending is disabled (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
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

setting 3.2.5 all review 'Ensure broadcast ICMP requests are ignored (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sysctl -w net.ipv4.icmp_echo_ignore_broadcasts=1
sysctl -w net.ipv4.route.flush=1
:
CIS_COMMANDS

setting 3.2.6 all review 'Ensure bogus ICMP responses are ignored (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sysctl -w net.ipv4.icmp_ignore_bogus_error_responses=1
sysctl -w net.ipv4.route.flush=1
:
CIS_COMMANDS

setting 3.2.7 all review 'Ensure Reverse Path Filtering is enabled (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sysctl -w net.ipv4.conf.all.rp_filter=1
sysctl -w net.ipv4.conf.default.rp_filter=1
sysctl -w net.ipv4.route.flush=1
:
CIS_COMMANDS

setting 3.2.8 all review 'Ensure TCP SYN Cookies is enabled (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sysctl -w net.ipv4.tcp_syncookies=1
sysctl -w net.ipv4.route.flush=1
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
apt install ufw

apt install nftables

apt install iptables
:
CIS_COMMANDS

setting 3.4.2.1 all review 'Ensure ufw service is enabled (Automated)' 'a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
ufw enable
:
CIS_COMMANDS

setting 3.4.2.2 all review 'Ensure default deny firewall policy (Automated)' 'a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
ufw default deny incoming
ufw default deny outgoing
ufw default deny routed
:
CIS_COMMANDS

setting 3.4.2.3 all review 'Ensure loopback traffic is configured (Automated)' 'a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
ufw allow in on lo
ufw deny in from 127.0.0.0/8
ufw deny in from ::1
:
CIS_COMMANDS

setting 3.4.2.4 all review 'Ensure outbound connections are configured (Manual)' 'CIS marks it as Manual; a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
ufw allow out on all
:
CIS_COMMANDS

setting 3.4.2.5 all review 'Ensure firewall rules exist for all open ports (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in; a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
ufw allow in <port>/<tcp or udp protocol>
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
systemctl enable nftables
:
CIS_COMMANDS

setting 3.4.3.8 all review 'Ensure nftables rules are permanent (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited; it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
vi /etc/sysconfig/nftables.conf
:
CIS_COMMANDS

setting 3.4.4.1.1 all review 'Ensure default deny firewall policy (Automated)' 'a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
iptables -P INPUT DROP
iptables -P OUTPUT DROP
iptables -P FORWARD DROP
:
CIS_COMMANDS

setting 3.4.4.1.2 all review 'Ensure loopback traffic is configured (Automated)' 'a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
iptables -A INPUT -i lo -j ACCEPT
iptables -A OUTPUT -o lo -j ACCEPT
iptables -A INPUT -s 127.0.0.0/8 -j DROP
:
CIS_COMMANDS

setting 3.4.4.1.3 all review 'Ensure outbound and established connections are configured (Manual)' 'CIS marks it as Manual; a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
iptables -A OUTPUT -p tcp -m state --state NEW,ESTABLISHED -j ACCEPT
iptables -A OUTPUT -p udp -m state --state NEW,ESTABLISHED -j ACCEPT
iptables -A OUTPUT -p icmp -m state --state NEW,ESTABLISHED -j ACCEPT
iptables -A INPUT -p tcp -m state --state ESTABLISHED -j ACCEPT
iptables -A INPUT -p udp -m state --state ESTABLISHED -j ACCEPT
iptables -A INPUT -p icmp -m state --state ESTABLISHED -j ACCEPT
:
CIS_COMMANDS

setting 3.4.4.1.4 all review 'Ensure firewall rules exist for all open ports (Automated)' 'it has a placeholder to fill in; a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
iptables -A INPUT -p <protocol> --dport <port> -m state --state NEW -j ACCEPT
:
CIS_COMMANDS

setting 3.4.4.2.1 all review 'Ensure IPv6 default deny firewall policy (Automated)' 'a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
ip6tables -P INPUT DROP
ip6tables -P OUTPUT DROP
ip6tables -P FORWARD DROP
:
CIS_COMMANDS

setting 3.4.4.2.2 all review 'Ensure IPv6 loopback traffic is configured (Automated)' 'a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
ip6tables -A INPUT -i lo -j ACCEPT
ip6tables -A OUTPUT -o lo -j ACCEPT
ip6tables -A INPUT -s ::1 -j DROP
:
CIS_COMMANDS

setting 3.4.4.2.3 all review 'Ensure IPv6 outbound and established connections are configured (Manual)' 'CIS marks it as Manual; a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
ip6tables -A OUTPUT -p tcp -m state --state NEW,ESTABLISHED -j ACCEPT
ip6tables -A OUTPUT -p udp -m state --state NEW,ESTABLISHED -j ACCEPT
ip6tables -A OUTPUT -p icmp -m state --state NEW,ESTABLISHED -j ACCEPT
ip6tables -A INPUT -p tcp -m state --state ESTABLISHED -j ACCEPT
ip6tables -A INPUT -p udp -m state --state ESTABLISHED -j ACCEPT
ip6tables -A INPUT -p icmp -m state --state ESTABLISHED -j ACCEPT
:
CIS_COMMANDS

setting 3.4.4.2.4 all review 'Ensure IPv6 firewall rules exist for all open ports (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in; a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
ip6tables -A INPUT -p <protocol> --dport <port> -m state --state NEW -j ACCEPT
:
CIS_COMMANDS

setting 4.1.1.1 all review 'Ensure auditd is installed (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
apt install auditd audispd-plugins
:
CIS_COMMANDS

setting 4.1.1.2 all review 'Ensure auditd service is enabled (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
systemctl --now enable auditd
:
CIS_COMMANDS

setting 4.1.1.3 all review 'Ensure auditing for processes that start prior to auditd is enabled (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
update-grub
:
CIS_COMMANDS

setting 4.1.1.4 all review 'Ensure audit_backlog_limit is sufficient (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
update-grub
:
CIS_COMMANDS

setting 4.1.10 all review 'Ensure use of privileged commands is collected (Manual)' 'CIS marks it as Manual; a command was rejoined from several lines; it has a placeholder to fill in; a file has to be edited' <<'CIS_COMMANDS'
set -e
find <partition> -xdev \( -perm -4000 -o -perm -2000 \) -type f | awk '{print \
"-a always,exit -F path=" $1 " -F perm=x -F auid>=1000 -F auid!=4294967295 \
-k privileged" }'
:
CIS_COMMANDS

setting 4.2.1.1 all ready 'Ensure rsyslog is installed (Automated)' '' <<'CIS_COMMANDS'
set -e
apt install rsyslog
:
CIS_COMMANDS

setting 4.2.1.2 all ready 'Ensure rsyslog Service is enabled (Automated)' '' <<'CIS_COMMANDS'
set -e
systemctl --now enable rsyslog
:
CIS_COMMANDS

setting 4.2.1.3 all review 'Ensure logging is configured (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
systemctl reload rsyslog
:
CIS_COMMANDS

setting 4.2.1.5 all review 'Ensure rsyslog is configured to send logs to a remote log host (Automated)' 'it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited' <<'CIS_COMMANDS'
set -e
systemctl reload rsyslog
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

setting 5.1.1 all review 'Ensure cron daemon is enabled (Automated)' 'it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
systemctl --now enable cron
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
chmod o-rwx /etc/cron.allow
chmod g-wx /etc/cron.allow
chmod o-rwx /etc/at.allow
chmod g-wx /etc/at.allow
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

setting 5.2.2 all ready 'Ensure permissions on SSH private host key files are configured (Automated)' '' <<'CIS_COMMANDS'
set -e
find /etc/ssh -xdev -type f -name 'ssh_host_*_key' -exec chown root:root {} \;
find /etc/ssh -xdev -type f -name 'ssh_host_*_key' -exec chmod 0600 {} \;
:
CIS_COMMANDS

setting 5.2.3 all ready 'Ensure permissions on SSH public host key files are configured (Automated)' '' <<'CIS_COMMANDS'
set -e
find /etc/ssh -xdev -type f -name 'ssh_host_*_key.pub' -exec chmod 0644 {} \;
find /etc/ssh -xdev -type f -name 'ssh_host_*_key.pub' -exec chown root:root {} \;
:
CIS_COMMANDS

setting 5.3.1 all review 'Ensure password creation requirements are configured (Automated)' 'it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited' <<'CIS_COMMANDS'
set -e
apt install libpam-pwquality
:
CIS_COMMANDS

setting 5.4.1.1 all review 'Ensure password expiration is 365 days or less (Automated)' 'it also needs file content or a setting that is not a command; it has a placeholder to fill in; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
chage --maxdays 365 <user>
:
CIS_COMMANDS

setting 5.4.1.2 all review 'Ensure minimum days between password changes is configured (Automated)' 'it also needs file content or a setting that is not a command; it has a placeholder to fill in; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
chage --mindays 1 <user>
:
CIS_COMMANDS

setting 5.4.1.3 all review 'Ensure password expiration warning days is 7 or more (Automated)' 'it also needs file content or a setting that is not a command; it has a placeholder to fill in; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
chage --warndays 7 <user>
:
CIS_COMMANDS

setting 5.4.1.4 all review 'Ensure inactive password lock is 30 days or less (Automated)' 'it has a placeholder to fill in; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
useradd -D -f 30

chage --inactive 30 <user>
:
CIS_COMMANDS

setting 5.4.2 all review 'Ensure system accounts are secured (Automated)' 'it also needs file content or a setting that is not a command; it has a placeholder to fill in; the next step depends on what the command shows; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
usermod -s $(which nologin) <user>

usermod -L <user>
:
CIS_COMMANDS

setting 5.4.3 all review 'Ensure default group for the root account is GID 0 (Automated)' 'a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
usermod -g 0 root
:
CIS_COMMANDS

setting 5.6 all review 'Ensure access to the su command is restricted (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
groupadd sugroup
:
CIS_COMMANDS

setting 6.1.2 all ready 'Ensure permissions on /etc/passwd are configured (Automated)' '' <<'CIS_COMMANDS'
set -e
chown root:root /etc/passwd
chmod u-x,go-wx /etc/passwd
:
CIS_COMMANDS

setting 6.1.3 all review 'Ensure permissions on /etc/gshadow- are configured (Automated)' 'it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
chown root:root /etc/gshadow-

chown root:shadow /etc/gshadow-
chmod g-wx,o-rwx /etc/gshadow-
:
CIS_COMMANDS

setting 6.1.4 all ready 'Ensure permissions on /etc/shadow are configured (Automated)' '' <<'CIS_COMMANDS'
set -e
chmod o-rwx,g-wx /etc/shadow
chown root:shadow /etc/shadow
:
CIS_COMMANDS

setting 6.1.5 all ready 'Ensure permissions on /etc/group are configured (Automated)' '' <<'CIS_COMMANDS'
set -e
chown root:root /etc/group
chmod 644 /etc/group
:
CIS_COMMANDS

setting 6.1.6 all ready 'Ensure permissions on /etc/passwd- are configured (Automated)' '' <<'CIS_COMMANDS'
set -e
chown root:root /etc/passwd-
chmod u-x,go-rwx /etc/passwd-
:
CIS_COMMANDS

setting 6.1.7 all ready 'Ensure permissions on /etc/shadow- are configured (Automated)' '' <<'CIS_COMMANDS'
set -e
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

setting 6.1.9 all ready 'Ensure permissions on /etc/gshadow are configured (Automated)' '' <<'CIS_COMMANDS'
set -e
chown root:shadow /etc/gshadow
chmod o-rwx,g-wx /etc/gshadow
:
CIS_COMMANDS

setting 6.2.1 all review 'Ensure password fields are not empty (Automated)' 'it has a placeholder to fill in; it has alternatives or conditions; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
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
