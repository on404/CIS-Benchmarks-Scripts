#!/usr/bin/env bash
# CIS SUSE Linux Enterprise Server 12 Benchmark v1.0.0 (archived) - Level 1
# Made by cis_repo_builder.py from the commands in the benchmark.
#
#   ./l1_suse_linux_enterprise_server_12_v1.sh                          list the settings, change nothing
#   ./l1_suse_linux_enterprise_server_12_v1.sh --show                   list them with their commands
#   sudo ./l1_suse_linux_enterprise_server_12_v1.sh --apply             run every "ready" setting
#   sudo ./l1_suse_linux_enterprise_server_12_v1.sh --apply --only ID   run one setting, also a "review" one
#
# Other options: --profile server|workstation|master|worker|edge, --skip ID, --force (ignore the system check)
# Read the commands and test on a virtual machine first.

APPLY=0; SHOW=0; FORCE=0; PROFILE=""; ONLY=" "; SKIP=" "
NEED_ROOT=1; WANT_SYSTEM='Linux'; WANT_ID='sles'; WANT_VERSION='12'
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
        echo "This script is for SUSE Linux Enterprise Server 12, but this computer runs $system $id $version."
        echo "Use the right script, or --force to run it anyway."
        exit 1
    fi
    LOG="$PWD/l1_suse_linux_enterprise_server_12_v1-$(date +%Y%m%d-%H%M%S).log"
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

TOTAL=96; seen=0; LIVE=0; CLEAR=""; COLS=80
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

setting 1.1 all review 'Install Updates, Patches and Additional Security Software (Not Scored)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
zypper update
:
CIS_COMMANDS

setting 2.6 all review 'Bind Mount the /var/tmp directory to /tmp (Scored)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
mount --bind /tmp /var/tmp
:
CIS_COMMANDS

setting 2.14 all review 'Add nodev Option to /dev/shm Partition (Scored)' 'a file has to be edited' <<'CIS_COMMANDS'
set -e
mount -o remount,nodev /dev/shm
:
CIS_COMMANDS

setting 2.15 all review 'Add nosuid Option to /dev/shm Partition (Scored)' 'a file has to be edited' <<'CIS_COMMANDS'
set -e
mount -o remount,nosuid /dev/shm
:
CIS_COMMANDS

setting 2.16 all review 'Add noexec Option to /dev/shm Partition (Scored)' 'a file has to be edited' <<'CIS_COMMANDS'
set -e
mount -o remount,noexec /dev/shm
:
CIS_COMMANDS

setting 2.17 all review 'Set Sticky Bit on All World-Writable Directories (Scored)' 'part of it is file content or output, not a command' <<'CIS_COMMANDS'
set -e
df --local -P | awk {'if (NR!=1) print $6'} | xargs -I '{}' find '{}' -xdev -type d
-perm -0002 2>/dev/null | chmod a+t
:
CIS_COMMANDS

setting 2.25 all ready 'Disable Automounting (Scored)' '' <<'CIS_COMMANDS'
set -e
systemctl disable autofs
:
CIS_COMMANDS

setting 3.1 all ready 'Set User/Group Owner on bootloader config (Scored)' '' <<'CIS_COMMANDS'
set -e
chown root:root /boot/grub2/grub.cfg
:
CIS_COMMANDS

setting 3.2 all ready 'Set Permissions on bootloader config (Scored)' '' <<'CIS_COMMANDS'
set -e
chmod og-rwx /boot/grub2/grub.cfg
:
CIS_COMMANDS

setting 3.3 all review 'Set Boot Loader Password (Scored)' 'part of it is file content or output, not a command; it has a placeholder to fill in; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
grub2-mkpasswd-pbkdf2
Enter password: <password>
Reenter password: <password>
Your PBKDF2 is <encrypted-password>

grub2-mkconfig -o /boot/grub2/grub.cfg
:
CIS_COMMANDS

setting 4.2 all review 'Enable XD/NX Support on 32-bit x86 Systems (Not Scored)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
zypper install kernel-pae
:
CIS_COMMANDS

setting 4.4 all review 'Disable Prelink (Scored)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
/usr/sbin/prelink -ua

zypper remove prelink
:
CIS_COMMANDS

setting 5.1.1 all ready 'Ensure NIS Server is not enabled (Scored)' '' <<'CIS_COMMANDS'
set -e
systemctl disable ypserv
:
CIS_COMMANDS

setting 5.1.2 all review 'Ensure NIS Client is not installed (Scored)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
zypper remove ypbind
:
CIS_COMMANDS

setting 5.1.3 all ready 'Ensure rsh server is not enabled (Scored)' '' <<'CIS_COMMANDS'
set -e
chkconfig rsh off
:
CIS_COMMANDS

setting 5.1.4 all review 'Ensure rsh client is not installed (Scored)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
zypper remove rsh
:
CIS_COMMANDS

setting 5.1.5 all ready 'Ensure talk server is not enabled (Scored)' '' <<'CIS_COMMANDS'
set -e
chkconfig talk off
:
CIS_COMMANDS

setting 5.1.6 all review 'Ensure talk client is not installed (Scored)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
zypper remove talk
:
CIS_COMMANDS

setting 5.1.7 all ready 'Ensure telnet server is not enabled (Scored)' '' <<'CIS_COMMANDS'
set -e
chkconfig telnet off
:
CIS_COMMANDS

setting 5.1.8 all ready 'Ensure tftp-server is not enabled (Scored)' '' <<'CIS_COMMANDS'
set -e
chkconfig tftp off
chkconfig atftpd off
:
CIS_COMMANDS

setting 5.1.9 all ready 'Ensure xinetd is not enabled (Scored)' '' <<'CIS_COMMANDS'
set -e
chkconfig xinetd off
:
CIS_COMMANDS

setting 5.2 all ready 'Ensure chargen-udp is not enabled (Scored)' '' <<'CIS_COMMANDS'
set -e
chkconfig chargen-udp off
:
CIS_COMMANDS

setting 5.3 all ready 'Ensure chargen is not enabled (Scored)' '' <<'CIS_COMMANDS'
set -e
chkconfig chargen off
:
CIS_COMMANDS

setting 5.4 all ready 'Ensure daytime-udp is not enabled (Scored)' '' <<'CIS_COMMANDS'
set -e
chkconfig daytime-udp off
:
CIS_COMMANDS

setting 5.5 all ready 'Ensure daytime is not enabled (Scored)' '' <<'CIS_COMMANDS'
set -e
chkconfig daytime off
:
CIS_COMMANDS

setting 5.6 all ready 'Ensure echo-udp is not enabled (Scored)' '' <<'CIS_COMMANDS'
set -e
chkconfig echo-udp off
:
CIS_COMMANDS

setting 5.7 all ready 'Ensure echo is not enabled (Scored)' '' <<'CIS_COMMANDS'
set -e
chkconfig echo off
:
CIS_COMMANDS

setting 6.1 all review 'Ensure X Windows is not installed (Scored)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
zypper remove xorg-x11*
:
CIS_COMMANDS

setting 6.2 all review 'Ensure Avahi Server is not enabled (Scored)' 'a file has to be edited' <<'CIS_COMMANDS'
set -e
systemctl disable avahi-daemon
:
CIS_COMMANDS

setting 6.3 all review 'Ensure print server is not enabled (Not Scored)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
systemctl disabled cups
:
CIS_COMMANDS

setting 6.4 all ready 'Ensure DHCP Server is not enabled (Scored)' '' <<'CIS_COMMANDS'
set -e
systemctl disable dhcpd
:
CIS_COMMANDS

setting 6.6 all review 'Ensure LDAP is not enabled (Not Scored)' 'CIS marks it as Manual; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
zypper remove openldap2 openldap2-client
:
CIS_COMMANDS

setting 6.7 all review 'Ensure NFS and RPC are not enabled (Not Scored)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
systemctl disable nfsserver
systemctl disable rpcbind
:
CIS_COMMANDS

setting 6.8 all review 'Ensure DNS Server is not enabled (Not Scored)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
chkconfig named off
:
CIS_COMMANDS

setting 6.9 all review 'Ensure FTP Server is not enabled (Not Scored)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
systemctl disable vsftpd
:
CIS_COMMANDS

setting 6.10 all review 'Ensure HTTP Server is not enabled (Not Scored)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
systemctl disable apache2
:
CIS_COMMANDS

setting 6.11 all review 'Ensure IMAP and POP server is not enabled (Not Scored)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
systemctl disable dovecot
:
CIS_COMMANDS

setting 6.12 all review 'Ensure Samba is not enabled (Not Scored)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
systemctl disable smb
:
CIS_COMMANDS

setting 6.13 all review 'Ensure HTTP Proxy Server is not enabled (Not Scored)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
systemctl disable squid
:
CIS_COMMANDS

setting 6.14 all review 'Ensure SNMP Server is not enabled (Not Scored)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
chkconfig snmpd off
:
CIS_COMMANDS

setting 6.15 all review 'Configure Mail Transfer Agent for Local-Only Mode (Scored)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
service postfix restart
:
CIS_COMMANDS

setting 6.16 all ready 'Ensure rsync service is not enabled (Scored)' '' <<'CIS_COMMANDS'
set -e
systemctl disable rsyncd
:
CIS_COMMANDS

setting 6.17 all review 'Ensure Biosdevname is not enabled (Scored)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
zypper remove biosdevname
:
CIS_COMMANDS

setting 7.1.1 all review 'Disable IP Forwarding (Scored)' 'it also needs file content or a setting that is not a command; it stops this computer from passing on network traffic, which Docker and virtual machines need' <<'CIS_COMMANDS'
set -e
/sbin/sysctl -w net.ipv4.ip_forward=0
/sbin/sysctl -w net.ipv4.route.flush=1
:
CIS_COMMANDS

setting 7.1.2 all review 'Disable Send Packet Redirects (Scored)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
/sbin/sysctl -w net.ipv4.conf.all.send_redirects=0
/sbin/sysctl -w net.ipv4.default.all.send_redirects=0
/sbin/sysctl -w net.ipv4.route.flush=1
:
CIS_COMMANDS

setting 7.2.1 all review 'Disable Source Routed Packet Acceptance (Scored)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
/sbin/sysctl -w net.ipv4.conf.all.accept_source_route=0
/sbin/sysctl -w net.ipv4.conf.default.accept_source_route=0
/sbin/sysctl -w net.ipv4.route.flush=1
:
CIS_COMMANDS

setting 7.2.2 all review 'Disable ICMP Redirect Acceptance (Scored)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
/sbin/sysctl -w net.ipv4.conf.all.accept_redirects=0
/sbin/sysctl -w net.ipv4.conf.default.accept_redirects=0
/sbin/sysctl -w net.ipv4.route.flush=1
:
CIS_COMMANDS

setting 7.2.3 all review 'Disable Secure ICMP Redirect Acceptance (Scored)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
/sbin/sysctl -w net.ipv4.conf.all.secure_redirects=0
/sbin/sysctl -w net.ipv4.conf.default.secure_redirects=0
/sbin/sysctl -w net.ipv4.route.flush=1
:
CIS_COMMANDS

setting 7.2.4 all review 'Log Suspicious Packets (Scored)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
/sbin/sysctl -w net.ipv4.conf.all.log_martians=1
/sbin/sysctl -w net.ipv4.conf.default.log_martians=1
/sbin/sysctl -w net.ipv4.route.flush=1
:
CIS_COMMANDS

setting 7.2.5 all review 'Enable Ignore Broadcast Requests (Scored)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
/sbin/sysctl -w net.ipv4.icmp_echo_ignore_broadcasts=1
/sbin/sysctl -w net.ipv4.route.flush=1
:
CIS_COMMANDS

setting 7.2.6 all review 'Enable Bad Error Message Protection (Scored)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
/sbin/sysctl -w net.ipv4.icmp_ignore_bogus_error_responses=1
/sbin/sysctl -w net.ipv4.route.flush=1
:
CIS_COMMANDS

setting 7.2.7 all review 'Enable RFC-recommended Source Route Validation (Scored)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
/sbin/sysctl -w net.ipv4.conf.all.rp_filter=1
/sbin/sysctl -w net.ipv4.conf.default.rp_filter=1
/sbin/sysctl -w net.ipv4.route.flush=1
:
CIS_COMMANDS

setting 7.2.8 all review 'Enable TCP SYN Cookies (Scored)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
/sbin/sysctl -w net.ipv4.tcp_syncookies=1
/sbin/sysctl -w net.ipv4.route.flush=1
:
CIS_COMMANDS

setting 7.3.1 all review 'Disable IPv6 Router Advertisements (Not Scored)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; computers that get their IPv6 address automatically can lose it' <<'CIS_COMMANDS'
set -e
/sbin/sysctl -w net.ipv6.conf.all.accept_ra=0
/sbin/sysctl -w net.ipv6.conf.default.accept_ra=0
/sbin/sysctl -w net.ipv6.route.flush=1
:
CIS_COMMANDS

setting 7.3.2 all review 'Disable IPv6 Redirect Acceptance (Not Scored)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
/sbin/sysctl -w net.ipv6.conf.all.accept_redirects=0
/sbin/sysctl -w net.ipv6.conf.default.accept_redirects=0
/sbin/sysctl -w net.ipv6.route.flush=1
:
CIS_COMMANDS

setting 7.3.3 all review 'Disable IPv6 (Not Scored)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited; a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
/sbin/chkconfig ip6tables off
:
CIS_COMMANDS

setting 7.4.1 all review 'Install TCP Wrappers (Scored)' 'it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
zypper install tcpd

ldd <path-to-daemon> | grep libwrap.so
:
CIS_COMMANDS

setting 7.4.2 all review 'Create /etc/hosts.allow (Not Scored)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
echo "ALL: <net>/<mask>, <net>/<mask>, …" >/etc/hosts.allow
:
CIS_COMMANDS

setting 7.4.3 all ready 'Verify Permissions on /etc/hosts.allow (Scored)' '' <<'CIS_COMMANDS'
set -e
/bin/chmod 644 /etc/hosts.allow
:
CIS_COMMANDS

setting 7.4.4 all review 'Create /etc/hosts.deny (Not Scored)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
echo "ALL: ALL" >> /etc/hosts.deny
:
CIS_COMMANDS

setting 7.4.5 all ready 'Verify Permissions on /etc/hosts.deny (Scored)' '' <<'CIS_COMMANDS'
set -e
/bin/chmod 644 /etc/hosts.deny
:
CIS_COMMANDS

setting 7.5.1 all review 'Disable DCCP (Not Scored)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
echo "install dccp /bin/true" >> /etc/modprobe.d/CIS.conf
:
CIS_COMMANDS

setting 7.5.2 all review 'Disable SCTP (Not Scored)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
echo "install sctp /bin/true" >> /etc/modprobe.d/CIS.conf
:
CIS_COMMANDS

setting 7.5.3 all review 'Disable RDS (Not Scored)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
echo "install rds /bin/true" >> /etc/modprobe.d/CIS.conf
:
CIS_COMMANDS

setting 7.5.4 all review 'Disable TIPC (Not Scored)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
echo "install tipc /bin/true" >> /etc/modprobe.d/CIS.conf
:
CIS_COMMANDS

setting 7.6 all review 'Deactivate Wireless Interfaces (Not Scored)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
ifconfig -a
iwconfig
ifdown interface
:
CIS_COMMANDS

setting 7.7 all ready 'SuSEfirewall2 is active (Scored)' '' <<'CIS_COMMANDS'
set -e
systemctl enable SuSEfirewall2
systemctl enable SuSEfirewall2_init
:
CIS_COMMANDS

setting 8.2.1 all ready 'Install the rsyslog package (Scored)' '' <<'CIS_COMMANDS'
set -e
zypper install rsyslog
:
CIS_COMMANDS

setting 8.2.2 all ready 'Ensure the rsyslog Service is activated (Scored)' '' <<'CIS_COMMANDS'
set -e
systemctl enable rsyslog
:
CIS_COMMANDS

setting 8.2.3 all review 'Configure /etc/rsyslog.conf (Not Scored)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
pkill -HUP rsyslogd
:
CIS_COMMANDS

setting 8.2.4 all review 'Create and Set Permissions on rsyslog Log Files (Scored)' 'it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
touch <logfile>
chown root:root <logfile>
chmod og-rwx <logfile>

touch <logfile>
chown root:<securegrp> <logfile>
chmod g-wx,o-rwx<logfile>
:
CIS_COMMANDS

setting 8.2.5 all review 'Configure rsyslog to Send Logs to a Remote Log Host (Scored)' 'part of it is file content or output, not a command; it has a placeholder to fill in; a file has to be edited; it uses example details, such as a company name or email, to replace with your own' <<'CIS_COMMANDS'
set -e
*.* @@loghost.example.com
# Execute the following command to restart rsyslogd
pkill -HUP rsyslogd
:
CIS_COMMANDS

setting 8.2.6 all review 'Accept Remote rsyslog Messages Only on Designated Log Hosts (Not Scored)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
pkill -HUP rsyslogd
:
CIS_COMMANDS

setting 9.1.1 all ready 'Enable cron Daemon (Scored)' '' <<'CIS_COMMANDS'
set -e
systemctl enable cron
:
CIS_COMMANDS

setting 9.1.2 all ready 'Set User/Group Owner and Permission on /etc/crontab (Scored)' '' <<'CIS_COMMANDS'
set -e
chown root:root /etc/crontab
chmod og-rwx /etc/crontab
:
CIS_COMMANDS

setting 9.1.3 all ready 'Set User/Group Owner and Permission on /etc/cron.hourly (Scored)' '' <<'CIS_COMMANDS'
set -e
chown root:root /etc/cron.hourly
chmod og-rwx /etc/cron.hourly
:
CIS_COMMANDS

setting 9.1.4 all ready 'Set User/Group Owner and Permission on /etc/cron.daily (Scored)' '' <<'CIS_COMMANDS'
set -e
chown root:root /etc/cron.daily
chmod og-rwx /etc/cron.daily
:
CIS_COMMANDS

setting 9.1.5 all ready 'Set User/Group Owner and Permission on /etc/cron.weekly (Scored)' '' <<'CIS_COMMANDS'
set -e
chown root:root /etc/cron.weekly
chmod og-rwx /etc/cron.weekly
:
CIS_COMMANDS

setting 9.1.6 all ready 'Set User/Group Owner and Permission on /etc/cron.monthly (Scored)' '' <<'CIS_COMMANDS'
set -e
chown root:root /etc/cron.monthly
chmod og-rwx /etc/cron.monthly
:
CIS_COMMANDS

setting 9.1.7 all ready 'Set User/Group Owner and Permission on /etc/cron.d (Scored)' '' <<'CIS_COMMANDS'
set -e
chown root:root /etc/cron.d
chmod og-rwx /etc/cron.d
:
CIS_COMMANDS

setting 9.1.8 all ready 'Restrict at/cron to Authorized Users (Scored)' '' <<'CIS_COMMANDS'
set -e
/bin/rm /etc/cron.deny
/bin/rm /etc/at.deny
touch /etc/cron.allow
touch /etc/at.allow
chmod og-rwx /etc/cron.allow
chmod og-rwx /etc/at.allow
chown root:root /etc/cron.allow
chown root:root /etc/at.allow
:
CIS_COMMANDS

setting 9.2.3 all ready 'Set Permissions on /etc/ssh/sshd_config (Scored)' '' <<'CIS_COMMANDS'
set -e
chown root:root /etc/ssh/sshd_config

chmod 600 /etc/ssh/sshd_config
:
CIS_COMMANDS

setting 9.3.1 all review 'Set Password Creation Requirement Parameters Using pam_cracklib (Scored)' 'part of it is file content or output, not a command' <<'CIS_COMMANDS'
set -e
pam-config -a --cracklib --cracklib-retry=3 --cracklib-minlen=14 --cracklib-
dcredit=-1 --cracklib-ucredit=-1 --cracklib-ocredit=-1 --cracklib-lcredit=-1
:
CIS_COMMANDS

setting 9.3.3 all ready 'Limit Password Reuse (Scored)' '' <<'CIS_COMMANDS'
set -e
pam-config -a --pwhistory --pwhistory-remember=5
:
CIS_COMMANDS

setting 10.2 all review 'Disable System Accounts (Scored)' 'it restarts the computer or removes data; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
#!/bin/bash
for user in `awk -F: '($3 < 500) {print $1 }' /etc/passwd`; do
   if [ $user != "root" ]
   then
      /usr/sbin/usermod -L $user
      if [ $user != "sync" ] && [ $user != "shutdown" ] && [ $user != "halt" ]
      then
         /usr/sbin/usermod -s /sbin/nologin $user
      fi
   fi
done
CIS_COMMANDS

setting 10.3 all review 'Set Default Group for root Account (Scored)' 'a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
usermod -g 0 root
:
CIS_COMMANDS

setting 10.5 all review 'Lock Inactive User Accounts (Scored)' 'a file has to be edited; the next step depends on what the command shows' <<'CIS_COMMANDS'
set -e
useradd -D -f 35
:
CIS_COMMANDS

setting 11.1 all ready 'Set Warning Banner for Standard Login Services (Scored)' '' <<'CIS_COMMANDS'
set -e
touch /etc/motd
echo "Authorized uses only. All activity may be \
monitored and reported." > /etc/issue
echo "Authorized uses only. All activity may be \
monitored and reported." > /etc/issue.net
chown root:root /etc/motd
chmod 644 /etc/motd
chown root:root /etc/issue
chmod 644 /etc/issue
chown root:root /etc/issue.net
chmod 644 /etc/issue.net
:
CIS_COMMANDS

setting 11.3 all review 'Set Graphical Warning Banner (Not Scored)' 'CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
/bin/su -s /bin/sh gdm
gconftool-2 -direct -config-source=xml:readwrite:$HOME/.gconf -type bool -set /apps/gdm/simple-greeter/banner_message_enable true
gconftool-2 -direct -config-source=xml:readwrite:$HOME/.gconf -t string -s
/apps/gdm/simple-greeter/banner_message_text "Authorized uses only. All activity may
be monitored and reported."
:
CIS_COMMANDS

setting 12.2 all review 'Verify Permissions on /etc/passwd (Scored)' 'a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
/bin/chmod 644 /etc/passwd
:
CIS_COMMANDS

setting 12.3 all ready 'Verify Permissions on /etc/shadow (Scored)' '' <<'CIS_COMMANDS'
set -e
/bin/chmod o-rwx,g-rw /etc/shadow
:
CIS_COMMANDS

setting 12.4 all ready 'Verify Permissions on /etc/group (Scored)' '' <<'CIS_COMMANDS'
set -e
/bin/chmod 644 /etc/group
:
CIS_COMMANDS

setting 12.5 all review 'Verify User/Group Ownership on /etc/passwd (Scored)' 'a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
/bin/chown root:root /etc/passwd
:
CIS_COMMANDS

setting 12.6 all ready 'Verify User/Group Ownership on /etc/shadow (Scored)' '' <<'CIS_COMMANDS'
set -e
/bin/chown root:shadow /etc/shadow
:
CIS_COMMANDS

setting 12.7 all ready 'Verify User/Group Ownership on /etc/group (Scored)' '' <<'CIS_COMMANDS'
set -e
/bin/chown root:root /etc/group
:
CIS_COMMANDS

setting 13.1 all review 'Ensure Password Fields are Not Empty (Scored)' 'it has a placeholder to fill in; it has alternatives or conditions; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
/usr/bin/passwd -l <username>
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
