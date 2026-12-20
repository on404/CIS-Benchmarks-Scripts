#!/usr/bin/env bash
# CIS FreeBSD 14 Benchmark v1.0.1 - Level 1
# Made by cis_repo_builder.py from the commands in the benchmark.
#
#   ./l1_freebsd_14_v1.sh                          list the settings, change nothing
#   ./l1_freebsd_14_v1.sh --show                   list them with their commands
#   sudo ./l1_freebsd_14_v1.sh --apply             run every "ready" setting
#   sudo ./l1_freebsd_14_v1.sh --apply --only ID   run one setting, also a "review" one
#
# Other options: --profile server|workstation|master|worker|edge, --skip ID, --force (ignore the system check)
# Read the commands and test on a virtual machine first.

APPLY=0; SHOW=0; FORCE=0; PROFILE=""; ONLY=" "; SKIP=" "
NEED_ROOT=1; WANT_SYSTEM='FreeBSD'; WANT_ID=''; WANT_VERSION='14'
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
        echo "This script is for FreeBSD 14, but this computer runs $system $id $version."
        echo "Use the right script, or --force to run it anyway."
        exit 1
    fi
    LOG="$PWD/l1_freebsd_14_v1-$(date +%Y%m%d-%H%M%S).log"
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

TOTAL=77; seen=0; LIVE=0; CLEAR=""; COLS=80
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

setting 1.1.1.1 all review 'Ensure ext2fs kernel module is not available (Manual)' 'CIS marks it as Manual; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
kldunload -f ext2fs
printf "ext2fs_load=\"NO\"\n" >> /boot/loader.conf
:
CIS_COMMANDS

setting 1.1.1.2 all review 'Ensure msdosfs kernel module is not available (Manual)' 'CIS marks it as Manual; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
kldunload -f msdosfs
printf "msdosfs_load=\"NO\"\n" >> /boot/loader.conf
:
CIS_COMMANDS

setting 1.1.1.3 all review 'Ensure zfs kernel module is not available (Manual)' 'CIS marks it as Manual; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
service zfs stop
sysrc zfs_enable="NO"
kldunload -f zfs
printf "zfs_load=\"NO\"\n" >> /boot/loader.conf
:
CIS_COMMANDS

setting 1.1.2.1.1 all review 'Ensure /tmp is a separate partition (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sysrc tmpmfs="YES"
sysrc tmpsize="2g"
:
CIS_COMMANDS

setting 1.1.2.1.2 all review 'Ensure nosuid option set on /tmp partition (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited' <<'CIS_COMMANDS'
set -e
mount -u -o nosuid /tmp
:
CIS_COMMANDS

setting 1.1.2.1.3 all review 'Ensure noexec option set on /tmp partition (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited' <<'CIS_COMMANDS'
set -e
mount -u -o noexec /tmp
:
CIS_COMMANDS

setting 1.1.2.2.2 all review 'Ensure nosuid option set on /home partition (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited' <<'CIS_COMMANDS'
set -e
mount -u -o nosuid /home
:
CIS_COMMANDS

setting 1.1.2.3.2 all review 'Ensure nosuid option set on /var partition (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited' <<'CIS_COMMANDS'
set -e
mount -u -o nosuid /var
:
CIS_COMMANDS

setting 1.1.2.4.2 all review 'Ensure nosuid option set on /var/tmp partition (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited' <<'CIS_COMMANDS'
set -e
mount -u -o nosuid /var/tmp
:
CIS_COMMANDS

setting 1.1.2.4.3 all review 'Ensure noexec option set on /var/tmp partition (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited' <<'CIS_COMMANDS'
set -e
mount -u -o noexec /var/tmp
:
CIS_COMMANDS

setting 1.1.2.5.2 all review 'Ensure nosuid option set on /var/log partition (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited' <<'CIS_COMMANDS'
set -e
mount -u -o nosuid /var/log
:
CIS_COMMANDS

setting 1.1.2.5.3 all review 'Ensure noexec option set on /var/log partition (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited' <<'CIS_COMMANDS'
set -e
mount -u -o noexec /var/log
:
CIS_COMMANDS

setting 1.1.2.6.2 all review 'Ensure nosuid option set on /var/audit partition (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited' <<'CIS_COMMANDS'
set -e
mount -u -o nosuid /var/audit
:
CIS_COMMANDS

setting 1.1.2.6.3 all review 'Ensure noexec option set on /var/audit partition (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited' <<'CIS_COMMANDS'
set -e
mount -u -o noexec /var/audit
:
CIS_COMMANDS

setting 1.2.3 all review 'Ensure updates, patches, and additional security software are installed (Manual)' 'CIS marks it as Manual; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
freebsd-update fetch install

pkg update
pkg upgrade
:
CIS_COMMANDS

setting 1.3.2 all review 'Ensure permissions on bootloader config are configured (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
[ -f /boot/loader.conf ] && chown root:wheel /boot/loader.conf
[ -f /boot/loader.conf ] && chmod u-x,go-rwx /boot/loader.conf
[ -e /boot/loader.conf.local ] && chown root:wheel /boot/loader.conf.local
[ -e /boot/loader.conf.local ] && chmod u-x,go-rwx /boot/loader.conf.local
:
CIS_COMMANDS

setting 1.4.1 all review 'Ensure address space layout randomization (ASLR) is enabled (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
printf "
kern.elf64.aslr.enable=1
" >> /etc/sysctl.conf

sysctl kern.elf64.aslr.enable=1
:
CIS_COMMANDS

setting 1.4.2 all review 'Ensure core dump backtraces are disabled (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
service savecore onestop
service savecore disable
:
CIS_COMMANDS

setting 1.4.3 all review 'Ensure core dump storage is disabled (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
sysrc dumpdev=NO
:
CIS_COMMANDS

setting 1.6.1 all review 'Ensure message of the day is configured properly (Manual)' 'CIS marks it as Manual; it has alternatives or conditions; a file has to be edited' <<'CIS_COMMANDS'
set -e
rm -f /etc/motd
service motd stop
service motd disable
cat /etc/mot

cp /etc/motd.template /etc/motd
:
CIS_COMMANDS

setting 1.6.2 all review 'Ensure local login warning banner is configured properly (Manual)' 'CIS marks it as Manual; it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
echo "Authorized users only. All activity may be monitored and reported." > /etc/issue
:
CIS_COMMANDS

setting 1.6.3 all review 'Ensure remote login warning banner is configured properly (Manual)' 'CIS marks it as Manual; it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
echo "Authorized users only. All activity may be monitored and reported." > /etc/issue.net
:
CIS_COMMANDS

setting 1.6.4 all review 'Ensure access to /etc/motd is configured (Manual)' 'CIS marks it as Manual; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
chown root:wheel $(readlink -f /etc/motd)
chmod u-x,go-wx $(readlink -f /etc/motd)

rm /etc/motd
:
CIS_COMMANDS

setting 1.6.5 all review 'Ensure access to /etc/issue is configured (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
chown root:root $(readlink -e /etc/issue)
chmod u-x,go-wx $(readlink -e /etc/issue)
:
CIS_COMMANDS

setting 2.1.1 all review 'Ensure time synchronization is in use (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
service ntpd enable
sysrc ntpd_sync_on_start="YES"
service ntpd start
:
CIS_COMMANDS

setting 2.2.1 all review 'Ensure autofs services are not in use (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
service automount onestop
service automount onedisable
:
CIS_COMMANDS

setting 2.2.2 all review 'Ensure ftp server services are not in use (Manual)' 'CIS marks it as Manual; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
service onestop vsftpd
service onestop vsftpd6
pkg remove -g 'vsftpd*'

service vsftpd onestop
service vsftpd6 onestop
service vsftpd onedisable
service vsftpd6 onedisable
:
CIS_COMMANDS

setting 2.2.3 all review 'Ensure message access server services are not in use (Manual)' 'CIS marks it as Manual; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
service dovecot onestop
service cyrus_imapd onestop
pkg remove -g 'dovecot*' 'cyrus-imap*'

service dovecot onestop
service cyrus_imapd onestop
service dovecot onedisable
service cyrus_imapd onedisable
:
CIS_COMMANDS

setting 2.2.4 all review 'Ensure network file system services are not in use (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
service nfsd onestop
service nfsd onedisable
:
CIS_COMMANDS

setting 2.2.5 all review 'Ensure nis server services are not in use (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
service ypserv onestop
service ypserv onedisable
:
CIS_COMMANDS

setting 2.2.6 all review 'Ensure rpcbind services are not in use (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
service rpcbind onestop
service rpcbind onedisable
:
CIS_COMMANDS

setting 2.2.7 all review 'Ensure snmp services are not in use (Manual)' 'CIS marks it as Manual; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
service snmpd onestop
pkg remove net-snmp

service snmpd onestop
service snmpd onedisable
:
CIS_COMMANDS

setting 2.2.8 all review 'Ensure telnet server services are not in use (Manual)' 'CIS marks it as Manual; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
sed -i '' -e 's|^telnet|#telnet|g' /etc/inetd.conf
service inetd restart

pkg remove freebsd-telnetd
:
CIS_COMMANDS

setting 2.2.9 all review 'Ensure tftp server services are not in use (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
sed -i '' -e 's|^tftp|#tftp|g' /etc/inetd.conf
service inetd restart
:
CIS_COMMANDS

setting 2.2.10 all review 'Ensure web proxy server services are not in use (Manual)' 'CIS marks it as Manual; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
service squid onestop
pkg remove squid

service squid onestop
service squid onedisable
:
CIS_COMMANDS

setting 2.2.11 all review 'Ensure mail transfer agents are configured for local-only mode (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
service restart postfix
:
CIS_COMMANDS

setting 2.2.12 all review 'Ensure only approved services are listening on a network interface (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
service <service_name> stop
pkg remove <service_name>

service <service_name> stop
service <service_name> disable
:
CIS_COMMANDS

setting 3.3.1 all review 'Ensure ip forwarding is disabled (Manual)' 'CIS marks it as Manual; it has alternatives or conditions; it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
service gateway stop
service gateway disable

service ipv6_gateway stop
service ipv6_gateway disable
:
CIS_COMMANDS

setting 3.3.2 all review 'Ensure packet redirect sending is disabled (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
printf "
net.inet.ip.redirect=0
net.inet6.ip6.redirect=0
" >> /etc/sysctl.conf

{
   sysctl net.inet.ip.redirect=0
   sysctl net.inet6.ip6.redirect=0
}
:
CIS_COMMANDS

setting 3.3.3 all review 'Ensure broadcast & multicast icmp requests are ignored (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
printf "
net.inet.icmp.bmcastecho=0
net.inet.icmp.tstamprepl=0
" >> /etc/sysctl.conf

sysctl net.inet.icmp.bmcastecho=0
sysctl net.inet.icmp.tstamprepl=0
:
CIS_COMMANDS

setting 3.3.4 all review 'Ensure icmp redirects are not accepted (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; it has alternatives or conditions; it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
printf "
net.inet.icmp.drop_redirect: 1
" >> /etc/sysctl.conf

sysctl net.inet.icmp.drop_redirect=1

printf "
net.inet6.icmp6.rediraccept: 0
" >> /etc/sysctl.conf

sysctl net.inet6.icmp6.rediraccept=0
:
CIS_COMMANDS

setting 3.3.5 all review 'Ensure source routed packets are not accepted (Manual)' 'CIS marks it as Manual; it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
printf "net.inet.ip.accept_sourceroute=0\n" >> /etc/sysctlconf

sysctl net.inet.ip.accept_sourceroute=0
:
CIS_COMMANDS

setting 3.3.6 all review 'Ensure tcp syn cookies is enabled (Manual)' 'CIS marks it as Manual; it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
printf "net.inet.tcp.syncookies=1\n" >> /etc/sysctl.conf

sysctl net.inet.tcp_syncookies=1
:
CIS_COMMANDS

setting 3.3.7 all review 'Ensure ipv6 router advertisements are not accepted (Manual)' 'CIS marks it as Manual; it has alternatives or conditions; it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
printf "net.inet6.ip6.accept_rtadv=0\n" >> /etc/sysctl.conf

sysctl net.inet6.ip6.accept_rtadv=0
:
CIS_COMMANDS

setting 3.4.1.1 all review 'Ensure ipfw is enabled and configured (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; it restarts the computer or removes data' <<'CIS_COMMANDS'
set -e
sysrc firewall_enable="YES"
sysrc firewall_type="workstation"
firewall_myservices+="22/tcp"
firewall_allowservices="any"

reboot

service ipfw restart

firewall_myservices+="443/tcp"
firewall_myservices: 22/tcp -> 22/tcp 443/tcp
service ipfw restart
Flushed all rules.
00100 allow ip from any to any via lo0
00200 deny ip from any to 127.0.0.0/8
00300 deny ip from 127.0.0.0/8 to any
00400 deny ip from any to ::1
00500 deny ip from ::1 to any
00600 allow ipv6-icmp from :: to ff02::/16
00700 allow ipv6-icmp from fe80::/10 to fe80::/10
00800 allow ipv6-icmp from fe80::/10 to ff02::/16
00900 allow ipv6-icmp from any to any icmp6types 1
01000 allow ipv6-icmp from any to any icmp6types 2,135,136
00000 check-state :default
01200 allow tcp from me to any established
00000 allow tcp from me to any setup keep-state :default
00000 allow udp from me to any keep-state :default
00000 allow icmp from me to any keep-state :default
00000 allow ipv6-icmp from me to any keep-state :default
01700 allow udp from 0.0.0.0 68 to 255.255.255.255 67 out
01800 allow udp from any 67 to me 68 in
01900 allow udp from any 67 to 255.255.255.255 68 in
02000 allow udp from fe80::/10 to me 546 in
02100 allow icmp from any to any icmptypes 8
02200 allow ipv6-icmp from any to any icmp6types 128,129
02300 allow icmp from any to any icmptypes 3,4,11
02400 allow ipv6-icmp from any to any icmp6types 3
02600 allow tcp from any to me 22
02700 allow tcp from any to me 443
65000 count ip from any to any
65100 deny { tcp or udp } from any to any 135-139,445 in
65200 deny { tcp or udp } from any to any 1026,1027 in
65300 deny { tcp or udp } from any to any 1433,1434 in
65400 deny ip from any to 255.255.255.255
65500 deny ip from any to 224.0.0.0/24 in
65500 deny udp from any to any 520 in
65500 deny tcp from any 80,443 to any 1024-65535 in
65500 deny ip from any to any
Firewall rules loaded.
:
CIS_COMMANDS

setting 3.4.1.2 all review 'Ensure a single firewall utility is in use (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
service ipfilter stop
service ipfilter disable

service firewall stop
service firewall disable

service pf stop
service pf disable
:
CIS_COMMANDS

setting 4.1.1.1 all ready 'Ensure permissions on /etc/crontab are configured (Automated)' '' <<'CIS_COMMANDS'
set -e
chown root:wheel /etc/crontab
chmod og-rwx /etc/crontab
:
CIS_COMMANDS

setting 4.1.1.2 all ready 'Ensure permissions on /etc/cron.d are configured (Automated)' '' <<'CIS_COMMANDS'
set -e
chown root:wheel /etc/cron.d/
chmod og-rwx /etc/cron.d/
:
CIS_COMMANDS

setting 4.1.1.3 all review 'Ensure crontab is restricted to authorized users (Manual)' 'CIS marks it as Manual; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
[ ! -e "/var/cron/allow" ] && touch /var/cron/allow
chown root:wheel /var/cron/allow
chmod u-x,g-wx,o-rwx /var/cron/allow

[ -e "/var/cron/deny" ] && chown root:wheel /var/cron/deny
[ -e "/var/cron/deny" ] && chmod u-x,g-wx,o-rwx /var/cron/deny
:
CIS_COMMANDS

setting 4.1.2.1 all review 'Ensure at is restricted to authorized users (Manual)' 'CIS marks it as Manual; it has alternatives or conditions' <<'CIS_COMMANDS'
#!/bin/sh
{
   [ ! -e "/var/at/at.allow" ] && touch /var/at/at.allow
   chown root:wheel /var/at/at.allow
   chmod u-x,g-wx,o-rwx /var/at/at.allow
   [ -e "/var/at/at.deny" ] && chown root:wheel /var/at/at.deny
   [ -e "/var/at/at.deny" ] && chmod u-x,g-wx,o-rwx /var/at/at.deny
}
CIS_COMMANDS

setting 4.2.1 all review 'Ensure permissions on /etc/ssh/sshd_config are configured (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
chmod u-x,og-rwx /etc/ssh/sshd_config
chown root:wheel /etc/ssh/sshd_config
:
CIS_COMMANDS

setting 4.2.2 all review 'Ensure permissions on SSH private host key files are configured (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
find /etc/ssh  -type f -name "ssh_host_*_key" -exec sh -c "chown -vv root:wheel {}; chmod -vv 600 {}" \;
:
CIS_COMMANDS

setting 4.2.3 all review 'Ensure permissions on SSH public host key files are configured (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
find /etc/ssh  -type f -name "ssh_host_*_key.pub" -exec sh -c "chown -vv root:wheel {}; chmod -vv 644 {}" \;
:
CIS_COMMANDS

setting 4.2.20 all review 'Ensure sshd PermitUserEnvironment is disabled (Automated)' 'a command was rejoined from several lines; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sed -i '' 's|^#PermitUserEnvironment.*|PermitUserEnvironment no' /etc/ssh/sshd_config
:
CIS_COMMANDS

setting 4.2.21 all review 'Ensure sshd UsePAM is enabled (Automated)' 'a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sed -i '' -e 's|^#UsePAM.*yes|UsePAM yes|g' /etc/ssh/sshd_config
:
CIS_COMMANDS

setting 4.3.1 all review 'Ensure sudo is installed (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
pkg install -y sudo
:
CIS_COMMANDS

setting 4.3.7 all review 'Ensure access to the su command is restricted (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
pw groupadd sugroup
:
CIS_COMMANDS

setting 4.4.1.2.1 all review 'Ensure pam_unix does not include nullok (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; it has alternatives or conditions; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
grep -E --'^\s*(auth|account|password|session)\s+(requisite|required|sufficient)\s+pam_unix\.so\b' /etc/pam.d/{passwd,system} | grep -E -- '\bnullok\b' || true

find /etc/pam.d -type f -exec sed -i '' -E 's|[[:space:]]?nullok||g' {} \;
:
CIS_COMMANDS

setting 4.5.1.1 all review 'Ensure strong password hashing algorithm is configured (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
cap_mkdb /etc/login.conf
:
CIS_COMMANDS

setting 4.5.1.2 all review 'Ensure password expiration is 365 days or less (Automated)' 'it also needs file content or a setting that is not a command; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
cap_mkdb /etc/login.conf

# for i in $(awk -F: '($3>=1000)&&($1!="nobody"){print $1}' /etc/passwd); do pw usermod -n $i -p +365d; done
:
CIS_COMMANDS

setting 4.5.2.1 all review 'Ensure default group for the root account is GID 0 (Manual)' 'CIS marks it as Manual; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
pw usermod -g 0 root
:
CIS_COMMANDS

setting 4.5.2.3 all review 'Ensure system accounts are secured (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in; the next step depends on what the command shows; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
pw usermod -s $(command -v nologin) <user>

pw lock <user>
:
CIS_COMMANDS

setting 5.1.1.1 all review 'Ensure syslog is installed (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
service syslogd start
:
CIS_COMMANDS

setting 5.1.1.2 all review 'Ensure syslogd service is enabled (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
service syslogd enable
:
CIS_COMMANDS

setting 5.1.1.3 all review 'Ensure syslogd default file permissions are configured (Manual)' 'CIS marks it as Manual; a file has to be edited' <<'CIS_COMMANDS'
set -e
service syslogd restart
:
CIS_COMMANDS

setting 5.1.1.4 all review 'Ensure logging is configured (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; a file has to be edited' <<'CIS_COMMANDS'
set -e
*.err;kern.warning;auth.notice;mail.crit /dev/console *.notice;authpriv.none;kern.debug;lpr.info;mail.crit;news.err
        /var/log/messages
security.* /var/log/security auth.info;authpriv.info /var/log/auth.log mail.info /var/log/maillog
cron.*  /var/log/cron
!-devd
*.=debug /var/log/debug.log
*.emerg  *
daemon.info /var/log/daemon.log
uncomment this to log all writes to /dev/console to /var/log/console.log
touch /var/log/console.log and chmod it to mode 600 before it will work
#console.info  /var/log/console.log
uncomment this to enable logging of all log messages to /var/log/all.log
touch /var/log/all.log and chmod it to mode 600 before it will work
#*.* /var/log/all.log
uncomment this to enable logging to a remote loghost named loghost
#*.* @loghost
uncomment these if you're running inn
news.crit /var/log/news/news.crit
news.err /var/log/news/news.err
news.notice  /var/log/news/news.notice
# Uncomment this if you wish to see messages produced by devd
!devd
*.>=notice /var/log/devd.log
!*
include  /etc/syslog.d
include  /usr/local/etc/syslog.d

service syslogd restart
:
CIS_COMMANDS

setting 5.1.1.5 all review 'Ensure syslog is configured to send logs to a remote log host (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
service syslogd restart
:
CIS_COMMANDS

setting 5.1.1.6 all review 'Ensure rsyslog is not configured to receive logs from a remote client (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
sysrc syslogd_flags+=" -s"
:
CIS_COMMANDS

setting 5.1.3 all review 'Ensure all logfiles have appropriate access configured (Manual)' 'CIS marks it as Manual; a long script had wrapped lines' <<'CIS_COMMANDS'
#!/bin/sh
# Define the list of log files, their expected permissions, user, and group log_files="
/var/log/messages:640:root:wheel
/var/log/cron:640:root:wheel
/var/log/auth.log:640:root:wheel
/var/log/maillog:640:root:wheel
/var/log/xferlog:640:root:wheel
/var/log/debug.log:640:root:wheel
/var/log/console.log:640:root:wheel
/var/log/dmesg:640:root:wheel
/var/log/security:640:root:wheel
/var/log/all.log:640:root:wheel
"
# Iterate over each log file, its expected permissions, user, and group
echo "$log_files" | while IFS=: read -r file expected_perms expected_user expected_group; do
    if [ -f "$file" ]; then
        # Get current permissions, user, and group of the file
        current_perms=$(stat -f "%Lp" "$file")
        current_user=$(stat -f "%Su" "$file")
        current_group=$(stat -f "%Sg" "$file")
        # Check if permissions are correct
        if [ "$current_perms" -ne "$expected_perms" ]; then
            echo "Fixing permissions for $file from $current_perms to $expected_perms"
            chmod "$expected_perms" "$file"
        fi
        # Check if user ownership is correct
        if [ "$current_user" != "$expected_user" ]; then
            echo "Fixing user ownership for $file from $current_user to $expected_user"
            chown "$expected_user" "$file"
        fi
        # Check if group ownership is correct
        if [ "$current_group" != "$expected_group" ]; then
            echo "Fixing group ownership for $file from $current_group to $expected_group"
            chgrp "$expected_group" "$file"
        fi
    else
        echo "File $file does not exist."
    fi
done
echo "Log file permissions, user, and group ownership check and fix completed."
CIS_COMMANDS

setting 5.3.1 all review 'Ensure AIDE is installed (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
pkg install aide

aide --init
mv /var/lib/aide/aide.db.new.gz /var/lib/aide/aide.db.gz
:
CIS_COMMANDS

setting 5.3.2 all review 'Ensure filesystem integrity is regularly checked (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
crontab -u root -e
:
CIS_COMMANDS

setting 6.1.1 all review 'Ensure permissions on /etc/passwd are configured (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
chmod u-x,go-wx /etc/passwd
chown root:root /etc/passwd
:
CIS_COMMANDS

setting 6.1.2 all review 'Ensure permissions on /etc/group are configured (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
chmod u-x,go-wx /etc/group
chown root:wheel /etc/group
:
CIS_COMMANDS

setting 6.1.3 all review 'Ensure permissions on /etc/master.passwd are configured (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
chown root:wheel /etc/master.passwd
chmod 0000 /etc/master.passwd
:
CIS_COMMANDS

setting 6.1.4 all review 'Ensure permissions on /etc/shells are configured (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
chmod u-x,go-wx /etc/shells
chown root:wheel /etc/shells
:
CIS_COMMANDS

setting 6.1.5 all review 'Ensure world writable files and directories are secured (Automated)' 'a long script had wrapped lines' <<'CIS_COMMANDS'
#!/bin/sh
# Define paths to exclude (space-separated)
a_path_exclusions="! -path '/tmp/*' ! -path '/proc/*'"
# Fix world-writable files by removing the write permission for "others" find / \( $a_path_exclusions \) -type f -perm -o=w -print -exec chmod o-w {} \;
# Fix world-writable directories without the sticky bit
find / \( $a_path_exclusions \) -type d -perm -o=w ! -perm -1000 -print -exec chmod +t,o-w {} \;
CIS_COMMANDS

setting 6.2.2 all review 'Ensure /etc/master.passwd password fields are not empty (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
pw lock <username>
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
