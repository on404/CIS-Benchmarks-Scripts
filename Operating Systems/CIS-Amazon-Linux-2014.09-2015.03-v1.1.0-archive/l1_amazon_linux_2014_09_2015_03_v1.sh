#!/usr/bin/env bash
# CIS Amazon Linux 2014.09-2015.03 Benchmark v1.1.0 (archived) - Level 1
# Made by cis_repo_builder.py from the commands in the benchmark.
#
#   ./l1_amazon_linux_2014_09_2015_03_v1.sh                          list the settings, change nothing
#   ./l1_amazon_linux_2014_09_2015_03_v1.sh --show                   list them with their commands
#   sudo ./l1_amazon_linux_2014_09_2015_03_v1.sh --apply             run every "ready" setting
#   sudo ./l1_amazon_linux_2014_09_2015_03_v1.sh --apply --only ID   run one setting, also a "review" one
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
    LOG="$PWD/l1_amazon_linux_2014_09_2015_03_v1-$(date +%Y%m%d-%H%M%S).log"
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

TOTAL=103; seen=0; LIVE=0; CLEAR=""; COLS=80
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

setting 1.1.2 all review 'Set nodev option for /tmp Partition (Scored)' 'a file has to be edited' <<'CIS_COMMANDS'
set -e
mount -o remount,nodev /tmp
:
CIS_COMMANDS

setting 1.1.4 all review 'Set noexec option for /tmp Partition (Scored)' 'a file has to be edited' <<'CIS_COMMANDS'
set -e
mount -o remount,noexec /tmp
:
CIS_COMMANDS

setting 1.1.6 all review 'Bind Mount the /var/tmp directory to /tmp (Scored)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
mount --bind /tmp /var/tmp
:
CIS_COMMANDS

setting 1.1.10 all review 'Add nodev Option to /home (Scored)' 'a file has to be edited' <<'CIS_COMMANDS'
set -e
mount -o remount,nodev /home
:
CIS_COMMANDS

setting 1.1.14 all review 'Add nodev Option to /dev/shm Partition (Scored)' 'a file has to be edited' <<'CIS_COMMANDS'
set -e
mount -o remount,nodev /dev/shm
:
CIS_COMMANDS

setting 1.1.15 all review 'Add nosuid Option to /dev/shm Partition (Scored)' 'a file has to be edited' <<'CIS_COMMANDS'
set -e
mount -o remount,nosuid /dev/shm
:
CIS_COMMANDS

setting 1.1.16 all review 'Add noexec Option to /dev/shm Partition (Scored)' 'a file has to be edited' <<'CIS_COMMANDS'
set -e
mount -o remount,noexec /dev/shm
:
CIS_COMMANDS

setting 1.1.17 all review 'Set Sticky Bit on All World-Writable Directories (Scored)' 'part of it is file content or output, not a command' <<'CIS_COMMANDS'
set -e
df --local -P | awk {'if (NR!=1) print $6'} | xargs -I '{}' find '{}' -xdev -type d
\( -perm -0002 -a ! -perm -1000 \) 2>/dev/null | xargs chmod a+t
:
CIS_COMMANDS

setting 1.2.1 all ready 'Verify Amazon GPG Key is Installed (Scored)' '' <<'CIS_COMMANDS'
set -e
gpg --quiet --with-fingerprint /etc/pki/rpm-gpg/RPM-GPG-KEY-amazon-ga
:
CIS_COMMANDS

setting 1.2.3 all review 'Obtain Software Package Updates with yum (Not Scored)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
yum update
:
CIS_COMMANDS

setting 1.5.1 all ready 'Set User/Group Owner on /etc/grub.conf (Scored)' '' <<'CIS_COMMANDS'
set -e
chown root:root /etc/grub.conf
:
CIS_COMMANDS

setting 1.5.2 all ready 'Set Permissions on /etc/grub.conf (Scored)' '' <<'CIS_COMMANDS'
set -e
chmod og-rwx /etc/grub.conf
:
CIS_COMMANDS

setting 1.5.3 all review 'Set Boot Loader Password (Scored)' 'part of it is file content or output, not a command; it also needs file content or a setting that is not a command; it has a placeholder to fill in; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
grub-md5-crypt
Password:
Retype password:
[Encrypted Password]
:
CIS_COMMANDS

setting 2.1.1 all review 'Remove telnet-server (Scored)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
yum erase telnet-server
:
CIS_COMMANDS

setting 2.1.2 all review 'Remove telnet Clients (Scored)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
yum erase telnet
:
CIS_COMMANDS

setting 2.1.3 all review 'Remove rsh-server (Scored)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
yum erase rsh-server
:
CIS_COMMANDS

setting 2.1.4 all review 'Remove rsh (Scored)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
yum erase rsh
:
CIS_COMMANDS

setting 2.1.5 all review 'Remove NIS Client (Scored)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
yum erase ypbind
:
CIS_COMMANDS

setting 2.1.6 all review 'Remove NIS Server (Scored)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
yum erase ypserv
:
CIS_COMMANDS

setting 2.1.7 all review 'Remove tftp (Scored)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
yum erase tftp
:
CIS_COMMANDS

setting 2.1.8 all review 'Remove tftp-server (Scored)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
yum erase tftp-server
:
CIS_COMMANDS

setting 2.1.9 all review 'Remove talk (Scored)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
yum erase talk
:
CIS_COMMANDS

setting 2.1.10 all review 'Remove talk-server (Scored)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
yum erase talk-server
:
CIS_COMMANDS

setting 2.1.12 all ready 'Disable chargen-dgram (Scored)' '' <<'CIS_COMMANDS'
set -e
chkconfig chargen-dgram off
:
CIS_COMMANDS

setting 2.1.13 all ready 'Disable chargen-stream (Scored)' '' <<'CIS_COMMANDS'
set -e
chkconfig chargen-stream off
:
CIS_COMMANDS

setting 2.1.14 all ready 'Disable daytime-dgram (Scored)' '' <<'CIS_COMMANDS'
set -e
chkconfig daytime-dgram off
:
CIS_COMMANDS

setting 2.1.15 all ready 'Disable daytime-stream (Scored)' '' <<'CIS_COMMANDS'
set -e
chkconfig daytime-stream off
:
CIS_COMMANDS

setting 2.1.16 all ready 'Disable echo-dgram (Scored)' '' <<'CIS_COMMANDS'
set -e
chkconfig echo-dgram off
:
CIS_COMMANDS

setting 2.1.17 all ready 'Disable echo-stream (Scored)' '' <<'CIS_COMMANDS'
set -e
chkconfig echo-stream off
:
CIS_COMMANDS

setting 2.1.18 all ready 'Disable tcpmux-server (Scored)' '' <<'CIS_COMMANDS'
set -e
chkconfig tcpmux-server off
:
CIS_COMMANDS

setting 3.2 all review 'Remove the X Window System (Scored)' 'it also needs file content or a setting that is not a command; a file has to be edited; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
yum remove xorg-x11-server-common
:
CIS_COMMANDS

setting 3.3 all review 'Disable Avahi Server (Scored)' 'a file has to be edited' <<'CIS_COMMANDS'
set -e
chkconfig avahi-daemon off
:
CIS_COMMANDS

setting 3.4 all review 'Disable Print Server - CUPS (Not Scored)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
chkconfig cups off
:
CIS_COMMANDS

setting 3.5 all review 'Remove DHCP Server (Scored)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
yum erase dhcp
:
CIS_COMMANDS

setting 3.7 all review 'Remove LDAP (Not Scored)' 'CIS marks it as Manual; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
yum erase openldap-servers
yum erase openldap-clients
:
CIS_COMMANDS

setting 3.8 all review 'Disable NFS and RPC (Not Scored)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
chkconfig nfslock off
chkconfig rpcgssd off
chkconfig rpcbind off
chkconfig rpcidmapd off
chkconfig rpcsvcgssd off
:
CIS_COMMANDS

setting 3.9 all review 'Remove DNS Server (Not Scored)' 'CIS marks it as Manual; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
yum erase bind
:
CIS_COMMANDS

setting 3.10 all review 'Remove FTP Server (Not Scored)' 'CIS marks it as Manual; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
yum erase vsftpd
:
CIS_COMMANDS

setting 3.11 all review 'Remove HTTP Server (Not Scored)' 'CIS marks it as Manual; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
yum erase httpd
:
CIS_COMMANDS

setting 3.12 all review 'Remove Dovecot (IMAP and POP3 services) (Not Scored)' 'CIS marks it as Manual; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
yum erase dovecot
:
CIS_COMMANDS

setting 3.13 all review 'Remove Samba (Not Scored)' 'CIS marks it as Manual; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
yum erase samba
:
CIS_COMMANDS

setting 3.14 all review 'Remove HTTP Proxy Server (Not Scored)' 'CIS marks it as Manual; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
yum erase squid
:
CIS_COMMANDS

setting 3.15 all review 'Remove SNMP Server (Not Scored)' 'CIS marks it as Manual; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
yum erase net-snmp
:
CIS_COMMANDS

setting 3.16 all review 'Configure Mail Transfer Agent for Local-Only Mode (Scored)' 'part of it is file content or output, not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
inet_interfaces = localhost
# Execute the following command to restart postfix
service postfix restart
:
CIS_COMMANDS

setting 4.1.1 all review 'Disable IP Forwarding (Scored)' 'it also needs file content or a setting that is not a command; it stops this computer from passing on network traffic, which Docker and virtual machines need' <<'CIS_COMMANDS'
set -e
/sbin/sysctl -w net.ipv4.ip_forward=0
/sbin/sysctl -w net.ipv4.route.flush=1
:
CIS_COMMANDS

setting 4.1.2 all review 'Disable Send Packet Redirects (Scored)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
/sbin/sysctl -w net.ipv4.conf.all.send_redirects=0
/sbin/sysctl -w net.ipv4.conf.default.send_redirects=0
/sbin/sysctl -w net.ipv4.route.flush=1
:
CIS_COMMANDS

setting 4.2.1 all review 'Disable Source Routed Packet Acceptance (Scored)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
/sbin/sysctl -w net.ipv4.conf.all.accept_source_route=0
/sbin/sysctl -w net.ipv4.conf.default.accept_source_route=0
/sbin/sysctl -w net.ipv4.route.flush=1
:
CIS_COMMANDS

setting 4.2.2 all review 'Disable ICMP Redirect Acceptance (Scored)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
/sbin/sysctl -w net.ipv4.conf.all.accept_redirects=0
/sbin/sysctl -w net.ipv4.conf.default.accept_redirects=0
/sbin/sysctl -w net.ipv4.route.flush=1
:
CIS_COMMANDS

setting 4.2.4 all review 'Log Suspicious Packets (Scored)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
/sbin/sysctl -w net.ipv4.conf.all.log_martians=1
/sbin/sysctl -w net.ipv4.conf.default.log_martians=1
/sbin/sysctl -w net.ipv4.route.flush=1
:
CIS_COMMANDS

setting 4.2.5 all review 'Enable Ignore Broadcast Requests (Scored)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
/sbin/sysctl -w net.ipv4.icmp_echo_ignore_broadcasts=1
/sbin/sysctl -w net.ipv4.route.flush=1
:
CIS_COMMANDS

setting 4.2.6 all review 'Enable Bad Error Message Protection (Scored)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
/sbin/sysctl -w net.ipv4.icmp_ignore_bogus_error_responses=1
/sbin/sysctl -w net.ipv4.route.flush=1
:
CIS_COMMANDS

setting 4.2.8 all ready 'Enable TCP SYN Cookies (Scored)' '' <<'CIS_COMMANDS'
set -e
/sbin/sysctl -w net.ipv4.tcp_syncookies=1
/sbin/sysctl -w net.ipv4.route.flush=1
:
CIS_COMMANDS

setting 4.3.1.1 all review 'Disable IPv6 Router Advertisements (Not Scored)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; computers that get their IPv6 address automatically can lose it' <<'CIS_COMMANDS'
set -e
/sbin/sysctl -w net.ipv6.conf.all.accept_ra=0
/sbin/sysctl -w net.ipv6.conf.default.accept_ra=0
/sbin/sysctl -w net.ipv6.route.flush=1
:
CIS_COMMANDS

setting 4.3.1.2 all review 'Disable IPv6 Redirect Acceptance (Not Scored)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
/sbin/sysctl -w net.ipv6.conf.all.accept_redirects=0
/sbin/sysctl -w net.ipv6.conf.default.accept_redirects=0
/sbin/sysctl -w net.ipv6.route.flush=1
:
CIS_COMMANDS

setting 4.3.2 all review 'Disable IPv6 (Not Scored)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
/sbin/sysctl net.ipv6.conf.all.disable_ipv6=1
:
CIS_COMMANDS

setting 4.4.1 all review 'Install TCP Wrappers (Not Scored)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
yum install tcp_wrappers

ldd <path-to-daemon> | grep libwrap.so
:
CIS_COMMANDS

setting 4.4.2 all review 'Create /etc/hosts.allow (Not Scored)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
echo "ALL: <net>/<mask>, <net>/<mask>, …" >/etc/hosts.allow
:
CIS_COMMANDS

setting 4.4.3 all ready 'Verify Permissions on /etc/hosts.allow (Scored)' '' <<'CIS_COMMANDS'
set -e
/bin/chmod 644 /etc/hosts.allow
:
CIS_COMMANDS

setting 4.4.4 all review 'Create /etc/hosts.deny (Not Scored)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
echo "ALL: ALL" >> /etc/hosts.deny
:
CIS_COMMANDS

setting 4.4.5 all ready 'Verify Permissions on /etc/hosts.deny (Scored)' '' <<'CIS_COMMANDS'
set -e
/bin/chmod 644 /etc/hosts.deny
:
CIS_COMMANDS

setting 4.5.1 all review 'Disable DCCP (Not Scored)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
echo "install dccp /bin/true" >> /etc/modprobe.d/CIS.conf
:
CIS_COMMANDS

setting 4.5.2 all review 'Disable SCTP (Not Scored)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
echo "install sctp /bin/true" >> /etc/modprobe.d/CIS.conf
:
CIS_COMMANDS

setting 4.5.3 all review 'Disable RDS (Not Scored)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
echo "install rds /bin/true" >> /etc/modprobe.d/CIS.conf
:
CIS_COMMANDS

setting 4.5.4 all review 'Disable TIPC (Not Scored)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
echo "install tipc /bin/true" >> /etc/modprobe.d/CIS.conf
:
CIS_COMMANDS

setting 4.6 all review 'Enable iptables (Scored)' 'it has alternatives or conditions; a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
service iptables restart
chkconfig iptables on
:
CIS_COMMANDS

setting 5.1.1 all ready 'Install the rsyslog package (Scored)' '' <<'CIS_COMMANDS'
set -e
yum install rsyslog
:
CIS_COMMANDS

setting 5.1.2 all ready 'Activate the rsyslog Service (Scored)' '' <<'CIS_COMMANDS'
set -e
chkconfig syslog off
chkconfig rsyslog on
:
CIS_COMMANDS

setting 5.1.3 all review 'Configure /etc/rsyslog.conf (Not Scored)' 'CIS marks it as Manual; part of it is file content or output, not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
auth,user.* /var/log/messages
kern.* /var/log/kern.log
daemon.* /var/log/daemon.log
syslog.* /var/log/syslog
lpr,news,uucp,local0,local1,local2,local3,local4,local5,local6.* /var/log/unused.log
# Execute the following command to restart rsyslogd
pkill -HUP rsyslogd
:
CIS_COMMANDS

setting 5.1.4 all review 'Create and Set Permissions on rsyslog Log Files (Scored)' 'it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
touch <logfile>
chown root:root <logfile>
chmod og-rwx <logfile>

touch <logfile>
chown root:<securegrp> <logfile>
chmod g-wx,o-rwx<logfile>
:
CIS_COMMANDS

setting 5.1.5 all review 'Configure rsyslog to Send Logs to a Remote Log Host (Scored)' 'part of it is file content or output, not a command; it has a placeholder to fill in; a file has to be edited; it uses example details, such as a company name or email, to replace with your own' <<'CIS_COMMANDS'
set -e
*.* @@loghost.example.com
# Execute the following command to restart rsyslogd
pkill -HUP rsyslogd
:
CIS_COMMANDS

setting 5.1.6 all review 'Accept Remote rsyslog Messages Only on Designated Log Hosts (Not Scored)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
pkill -HUP rsyslogd
:
CIS_COMMANDS

setting 6.1.1 all review 'Enable anacron Daemon (Scored)' 'the next step depends on what the command shows' <<'CIS_COMMANDS'
set -e
yum install cronie-anacron
:
CIS_COMMANDS

setting 6.1.2 all ready 'Enable crond Daemon (Scored)' '' <<'CIS_COMMANDS'
set -e
chkconfig crond on
:
CIS_COMMANDS

setting 6.1.3 all ready 'Set User/Group Owner and Permission on /etc/anacrontab (Scored)' '' <<'CIS_COMMANDS'
set -e
chown root:root /etc/anacrontab
chmod og-rwx /etc/anacrontab
:
CIS_COMMANDS

setting 6.1.4 all ready 'Set User/Group Owner and Permission on /etc/crontab (Scored)' '' <<'CIS_COMMANDS'
set -e
chown root:root /etc/crontab
chmod og-rwx /etc/crontab
:
CIS_COMMANDS

setting 6.1.5 all ready 'Set User/Group Owner and Permission on /etc/cron.hourly (Scored)' '' <<'CIS_COMMANDS'
set -e
chown root:root /etc/cron.hourly
chmod og-rwx /etc/cron.hourly
:
CIS_COMMANDS

setting 6.1.6 all ready 'Set User/Group Owner and Permission on /etc/cron.daily (Scored)' '' <<'CIS_COMMANDS'
set -e
chown root:root /etc/cron.daily
chmod og-rwx /etc/cron.daily
:
CIS_COMMANDS

setting 6.1.7 all ready 'Set User/Group Owner and Permission on /etc/cron.weekly (Scored)' '' <<'CIS_COMMANDS'
set -e
chown root:root /etc/cron.weekly
chmod og-rwx /etc/cron.weekly
:
CIS_COMMANDS

setting 6.1.8 all ready 'Set User/Group Owner and Permission on /etc/cron.monthly (Scored)' '' <<'CIS_COMMANDS'
set -e
chown root:root /etc/cron.monthly
chmod og-rwx /etc/cron.monthly
:
CIS_COMMANDS

setting 6.1.9 all ready 'Set User/Group Owner and Permission on /etc/cron.d (Scored)' '' <<'CIS_COMMANDS'
set -e
chown root:root /etc/cron.d
chmod og-rwx /etc/cron.d
:
CIS_COMMANDS

setting 6.1.10 all ready 'Restrict at Daemon (Scored)' '' <<'CIS_COMMANDS'
set -e
rm /etc/at.deny
touch /etc/at.allow
chown root:root /etc/at.allow
chmod og-rwx /etc/at.allow
:
CIS_COMMANDS

setting 6.1.11 all ready 'Restrict at/cron to Authorized Users (Scored)' '' <<'CIS_COMMANDS'
set -e
/bin/rm /etc/cron.deny
/bin/rm /etc/at.deny
chmod og-rwx /etc/cron.allow
chmod og-rwx /etc/at.allow
chown root:root /etc/cron.allow
chown root:root /etc/at.allow
:
CIS_COMMANDS

setting 6.2.3 all ready 'Set Permissions on /etc/ssh/sshd_config (Scored)' '' <<'CIS_COMMANDS'
set -e
chown root:root /etc/ssh/sshd_config

chmod 600 /etc/ssh/sshd_config
:
CIS_COMMANDS

setting 6.3.1 all review 'Upgrade Password Hashing Algorithm to SHA-512 (Scored)' 'part of it is file content or output, not a command; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
authconfig --passalgo=sha512 --update

cat /etc/passwd | awk -F: '( $3 >=500 && $1 != "nfsnobody" ) { print $1 }' | xargs -
n 1 chage -d 0
:
CIS_COMMANDS

setting 6.3.3 all review 'Set Lockout for Failed Password Attempts (Not Scored)' 'CIS marks it as Manual; part of it is file content or output, not a command; a file has to be edited; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
cat /etc/pam.d/password-auth
#%PAM-1.0
# This file is auto-generated.
# User changes will be destroyed the next time authconfig is run.
auth required pam_env.so
auth required pam_faillock.so preauth audit silent deny=5 unlock_time=900
auth [success=1 default=bad] pam_unix.so
auth [default=die] pam_faillock.so authfail audit deny=5 unlock_time=900
auth sufficient pam_faillock.so authsucc audit deny=5 unlock_time=900
auth required pam_deny.so
cat /etc/pam.d/system-auth
#%PAM-1.0
# This file is auto-generated.
# User changes will be destroyed the next time authconfig is run.
auth required pam_env.so
auth required pam_faillock.so preauth audit silent deny=5 unlock_time=900
auth [success=1 default=bad] pam_unix.so
auth [default=die] pam_faillock.so authfail audit deny=5 unlock_time=900
auth sufficient pam_faillock.so authsucc audit deny=5 unlock_time=900
auth required pam_deny.so
:
CIS_COMMANDS

setting 7.1.1 all review 'Set Password Expiration Days (Scored)' 'it also needs file content or a setting that is not a command; it has a placeholder to fill in; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
chage --maxdays 90 <user>
:
CIS_COMMANDS

setting 7.1.2 all review 'Set Password Change Minimum Number of Days (Scored)' 'it also needs file content or a setting that is not a command; it has a placeholder to fill in; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
chage --mindays 7 <user>
:
CIS_COMMANDS

setting 7.2 all review 'Disable System Accounts (Scored)' 'it restarts the computer or removes data; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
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

setting 7.3 all review 'Set Default Group for root Account (Scored)' 'a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
usermod -g 0 root
:
CIS_COMMANDS

setting 7.5 all review 'Lock Inactive User Accounts (Scored)' 'a file has to be edited; the next step depends on what the command shows' <<'CIS_COMMANDS'
set -e
useradd -D -f 35
:
CIS_COMMANDS

setting 8.1 all ready 'Set Warning Banner for Standard Login Services (Scored)' '' <<'CIS_COMMANDS'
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

setting 8.3 all review 'Set GNOME Warning Banner (Not Scored)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
/bin/su -s /bin/sh gdm
gconftool-2 --direct --config-source=xml:readwrite:$HOME/.gconf --type bool --set /apps/gdm/simple-greeter/banner_message_enable true
gconftool-2 --direct --config-source=xml:readwrite:$HOME/.gconf --type string --set /apps/gdm/simple-greeter/banner_message_text "Your-Login-Banner"
:
CIS_COMMANDS

setting 9.1.2 all review 'Verify Permissions on /etc/passwd (Scored)' 'a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
/bin/chmod 644 /etc/passwd
:
CIS_COMMANDS

setting 9.1.3 all ready 'Verify Permissions on /etc/shadow (Scored)' '' <<'CIS_COMMANDS'
set -e
/bin/chmod 000 /etc/shadow
:
CIS_COMMANDS

setting 9.1.4 all ready 'Verify Permissions on /etc/gshadow (Scored)' '' <<'CIS_COMMANDS'
set -e
/bin/chmod 000 /etc/gshadow
:
CIS_COMMANDS

setting 9.1.5 all ready 'Verify Permissions on /etc/group (Scored)' '' <<'CIS_COMMANDS'
set -e
/bin/chmod 644 /etc/group
:
CIS_COMMANDS

setting 9.1.6 all review 'Verify User/Group Ownership on /etc/passwd (Scored)' 'a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
/bin/chown root:root /etc/passwd
:
CIS_COMMANDS

setting 9.1.7 all ready 'Verify User/Group Ownership on /etc/shadow (Scored)' '' <<'CIS_COMMANDS'
set -e
/bin/chown root:root /etc/shadow
:
CIS_COMMANDS

setting 9.1.8 all ready 'Verify User/Group Ownership on /etc/gshadow (Scored)' '' <<'CIS_COMMANDS'
set -e
/bin/chown root:root /etc/gshadow
:
CIS_COMMANDS

setting 9.1.9 all ready 'Verify User/Group Ownership on /etc/group (Scored)' '' <<'CIS_COMMANDS'
set -e
/bin/chown root:root /etc/group
:
CIS_COMMANDS

setting 9.1.13 all review 'Find SUID System Executables (Not Scored)' 'CIS marks it as Manual; part of it is file content or output, not a command; the next step depends on what the command shows' <<'CIS_COMMANDS'
set -e
rpm -V `rpm -qf /usr/bin/sudo`
.......T /usr/bin/sudo
SM5....T /usr/bin/sudoedit
:
CIS_COMMANDS

setting 9.1.14 all review 'Find SGID System Executables (Not Scored)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
/bin/rpm -V `/bin/rpm -qf sudo`
:
CIS_COMMANDS

setting 9.2.1 all review 'Ensure Password Fields are Not Empty (Scored)' 'it has a placeholder to fill in; it has alternatives or conditions; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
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
