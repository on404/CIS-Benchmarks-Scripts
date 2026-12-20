#!/usr/bin/env bash
# CIS Versa OS Ubuntu 18.04 LTS Benchmark v1.0.0 - Level 1
# Made by cis_repo_builder.py from the commands in the benchmark.
#
#   ./l1_versa_os_ubuntu_18_04_lts_v1.sh                          list the settings, change nothing
#   ./l1_versa_os_ubuntu_18_04_lts_v1.sh --show                   list them with their commands
#   sudo ./l1_versa_os_ubuntu_18_04_lts_v1.sh --apply             run every "ready" setting
#   sudo ./l1_versa_os_ubuntu_18_04_lts_v1.sh --apply --only ID   run one setting, also a "review" one
#
# Other options: --profile server|workstation|master|worker|edge, --skip ID, --force (ignore the system check)
# Read the commands and test on a virtual machine first.

APPLY=0; SHOW=0; FORCE=0; PROFILE=""; ONLY=" "; SKIP=" "
NEED_ROOT=1; WANT_SYSTEM='Linux'; WANT_ID='ubuntu'; WANT_VERSION='18.04'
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
        echo "This script is for Versa OS Ubuntu 18.04 LTS, but this computer runs $system $id $version."
        echo "Use the right script, or --force to run it anyway."
        exit 1
    fi
    LOG="$PWD/l1_versa_os_ubuntu_18_04_lts_v1-$(date +%Y%m%d-%H%M%S).log"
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

TOTAL=91; seen=0; LIVE=0; CLEAR=""; COLS=80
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

setting 1.1.1 all ready 'Ensure AIDE is installed (Automated)' '' <<'CIS_COMMANDS'
set -e
apt install aide aide-common

aideinit
mv /var/lib/aide/aide.db.new /var/lib/aide/aide.db
:
CIS_COMMANDS

setting 1.1.2 all review 'Ensure filesystem integrity is regularly checked (Automated)' 'it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited' <<'CIS_COMMANDS'
set -e
crontab -u root -e

chown root:root /etc/systemd/system/aidecheck.*
chmod 0644 /etc/systemd/system/aidecheck.*
systemctl daemon-reload
systemctl enable aidecheck.service
systemctl --now enable aidecheck.timer
:
CIS_COMMANDS

setting 1.2.1 all review 'Ensure updates, patches, and additional security software are installed (Manual)' 'CIS marks it as Manual; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
apt upgrade

apt dist-upgrade
:
CIS_COMMANDS

setting 1.3.1 all ready 'Ensure permissions on bootloader config are configured (Automated)' '' <<'CIS_COMMANDS'
set -e
chown root:root /boot/grub/grub.cfg
chmod u-x,go-rwx /boot/grub/grub.cfg
:
CIS_COMMANDS

setting 1.3.2 all review 'Ensure authentication required for single user mode (Automated)' 'a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
passwd root
:
CIS_COMMANDS

setting 1.4.1 all ready 'Ensure ptrace_scope is restricted (Automated)' '' <<'CIS_COMMANDS'
set -e
printf '%s\n' "kernel.yama.ptrace_scope = 1" >> /etc/sysctl.d/60-kernel_sysctl.conf

sysctl -w kernel.yama.ptrace_scope=1
:
CIS_COMMANDS

setting 1.4.2 all ready 'Ensure address space layout randomization (ASLR) is enabled (Automated)' '' <<'CIS_COMMANDS'
set -e
printf '%s\n' "kernel.randomize_va_space = 2" >> /etc/sysctl.d/60-kernel_sysctl.conf

sysctl -w kernel.randomize_va_space=2
:
CIS_COMMANDS

setting 1.4.3 all review 'Ensure prelink is not installed (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
prelink -ua

apt purge prelink
:
CIS_COMMANDS

setting 1.4.4 all review 'Ensure Automatic Error Reporting is not enabled (Automated)' 'it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
systemctl stop apport.service
systemctl --now disable apport.service

apt purge apport
:
CIS_COMMANDS

setting 1.5.1.1 all ready 'Ensure AppArmor is installed (Automated)' '' <<'CIS_COMMANDS'
set -e
apt install apparmor apparmor-utils
:
CIS_COMMANDS

setting 1.5.1.2 all review 'Ensure all AppArmor Profiles are in enforce or complain mode (Automated)' 'it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
aa-enforce /etc/apparmor.d/*

aa-complain /etc/apparmor.d/*
:
CIS_COMMANDS

setting 2.1.1.1 all review 'Ensure a single time synchronization daemon is in use (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
apt install chrony

systemctl stop systemd-timesyncd.service
systemctl --now mask systemd-timesyncd.service

apt purge ntp

apt purge chrony

apt purge ntp

apt install ntp

systemctl stop systemd-timesyncd.service
systemctl --now mask systemd-timesyncd.service

apt purge chrony
:
CIS_COMMANDS

setting 2.1.2.1 all review 'Ensure chrony is configured with authorized timeserver (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
systemctl restart chronyd
- OR if sources are in a .sources file -
chronyc reload sources

apt purge chrony
:
CIS_COMMANDS

setting 2.1.2.2 all review 'Ensure chrony is running as user _chrony (Automated)' 'it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
apt purge chrony
:
CIS_COMMANDS

setting 2.1.2.3 all review 'Ensure chrony is enabled and running (Automated)' 'it has alternatives or conditions; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
systemctl unmask chrony.service

systemctl --now enable chrony.service

apt purge chrony
:
CIS_COMMANDS

setting 2.1.3.1 all review 'Ensure systemd-timesyncd is enabled and running (Manual)' 'CIS marks it as Manual; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
systemctl unmask systemd-timesyncd.service

systemctl --now enable systemd-timesyncd.service

systemctl --now mask systemd-timesyncd.service
:
CIS_COMMANDS

setting 2.2.2 all review 'Ensure Avahi Server is not installed (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
systemctl stop avahi-daaemon.service
systemctl stop avahi-daemon.socket
apt purge avahi-daemon
:
CIS_COMMANDS

setting 2.2.3 server review 'Ensure CUPS is not installed (Automated)' 'it has alternatives or conditions; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
apt purge cups
:
CIS_COMMANDS

setting 2.2.4 all review 'Ensure DHCP Server is not installed (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
apt purge isc-dhcp-server
:
CIS_COMMANDS

setting 2.2.5 all review 'Ensure LDAP server is not installed (Automated)' 'it has alternatives or conditions; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
apt purge slapd
:
CIS_COMMANDS

setting 2.2.6 all review 'Ensure NFS is not installed (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
apt purge nfs-kernel-server
:
CIS_COMMANDS

setting 2.2.7 all review 'Ensure DNS Server is not installed (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
apt purge bind9
:
CIS_COMMANDS

setting 2.2.8 all review 'Ensure FTP Server is not installed (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
apt purge vsftpd
:
CIS_COMMANDS

setting 2.2.9 all review 'Ensure HTTP server is not installed (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
apt purge apache2
:
CIS_COMMANDS

setting 2.2.10 all review 'Ensure IMAP and POP3 server are not installed (Automated)' 'it has alternatives or conditions; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
apt purge dovecot-imapd dovecot-pop3d
:
CIS_COMMANDS

setting 2.2.11 all review 'Ensure Samba is not installed (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
apt purge samba
:
CIS_COMMANDS

setting 2.2.12 all review 'Ensure HTTP Proxy Server is not installed (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
apt purge squid
:
CIS_COMMANDS

setting 2.2.13 all review 'Ensure SNMP Server is not installed (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
apt purge snmpd
:
CIS_COMMANDS

setting 2.2.14 all review 'Ensure NIS Server is not installed (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
apt purge nis
:
CIS_COMMANDS

setting 2.2.15 all review 'Ensure dnsmasq is not installed (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
apt purge dnsmasq
:
CIS_COMMANDS

setting 2.2.16 all review 'Ensure mail transfer agent is configured for local-only mode (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
systemctl restart postfix
:
CIS_COMMANDS

setting 2.3.1 all review 'Ensure NIS Client is not installed (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
apt purge nis
:
CIS_COMMANDS

setting 2.3.2 all review 'Ensure rsh client is not installed (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
apt purge rsh-client
:
CIS_COMMANDS

setting 2.3.3 all review 'Ensure talk client is not installed (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
apt purge talk
:
CIS_COMMANDS

setting 2.3.4 all review 'Ensure LDAP client is not installed (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
apt purge ldap-utils
:
CIS_COMMANDS

setting 2.3.5 all review 'Ensure RPC is not installed (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
apt purge rpcbind
:
CIS_COMMANDS

setting 3.1.2 server review 'Ensure wireless interfaces are disabled (Automated)' 'a long script had wrapped lines; it turns off Wi-Fi' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   module_fix()
   {
      if ! modprobe -n -v "$l_mname" | grep -P -- '^\h*install \/bin\/(true|false)'; then
         echo -e " - setting module: \"$l_mname\" to be un-loadable"
         echo -e "install $l_mname /bin/false" >> /etc/modprobe.d/"$l_mname".conf
      fi
      if lsmod | grep "$l_mname" > /dev/null 2>&1; then
         echo -e " - unloading module \"$l_mname\""
         modprobe -r "$l_mname"
      fi
      if ! grep -Pq -- "^\h*blacklist\h+$l_mname\b" /etc/modprobe.d/*; then
         echo -e " - deny listing \"$l_mname\""
         echo -e "blacklist $l_mname" >> /etc/modprobe.d/"$l_mname".conf
      fi
   }
   if [ -n "$(find /sys/class/net/*/ -type d -name wireless)" ]; then
      l_dname=$(for driverdir in $(find /sys/class/net/*/ -type d -name wireless | xargs -0 dirname); do basename "$(readlink -f "$driverdir"/device/driver/module)";done | sort -u)
      for l_mname in $l_dname; do
         module_fix
      done
   fi
}
CIS_COMMANDS

setting 3.1.3 server review 'Ensure bluetooth services are not in use (Automated)' 'it has alternatives or conditions; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
systemctl stop bluetooth.service
apt purge bluez
apt autoremove bluez

systemctl stop bluetooth.service
systemctl mask bluetooth.service
:
CIS_COMMANDS

setting 3.3.1 all review 'Ensure ip forwarding is disabled (Automated)' 'part of it is file content or output, not a command; it has alternatives or conditions; it stops this computer from passing on network traffic, which Docker and virtual machines need' <<'CIS_COMMANDS'
set -e
printf '%s\n' "net.ipv4.ip_forward = 0" >> /etc/sysctl.d/60-netipv4_sysctl.conf

{
   sysctl -w net.ipv4.ip_forward=0
   sysctl -w net.ipv4.route.flush=1
}

printf '%s\n' "net.ipv6.conf.all.forwarding = 0" >> /etc/sysctl.d/60-netipv6_sysctl.conf

{
   sysctl -w net.ipv6.conf.all.forwarding=0
   sysctl -w net.ipv6.route.flush=1
}
:
CIS_COMMANDS

setting 3.3.2 all review 'Ensure packet redirect sending is disabled (Automated)' 'part of it is file content or output, not a command' <<'CIS_COMMANDS'
set -e
printf '%s\n' "net.ipv4.conf.all.send_redirects = 0" "net.ipv4.conf.default.send_redirects = 0" >> /etc/sysctl.d/60-netipv4_sysctl.conf

{
   sysctl -w net.ipv4.conf.all.send_redirects=0
   sysctl -w net.ipv4.conf.default.send_redirects=0
   sysctl -w net.ipv4.route.flush=1
}
:
CIS_COMMANDS

setting 3.3.3 all review 'Ensure bogus icmp responses are ignored (Automated)' 'part of it is file content or output, not a command' <<'CIS_COMMANDS'
set -e
printf '%s\n' "net.ipv4.icmp_ignore_bogus_error_responses = 1" >> /etc/sysctl.d/60-netipv4_sysctl.conf

{
   sysctl -w net.ipv4.icmp_ignore_bogus_error_responses=1
   sysctl -w net.ipv4.route.flush=1
}
:
CIS_COMMANDS

setting 3.3.4 all review 'Ensure broadcast icmp requests are ignored (Automated)' 'part of it is file content or output, not a command' <<'CIS_COMMANDS'
set -e
printf '%s\n' "net.ipv4.icmp_echo_ignore_broadcasts = 1" >> /etc/sysctl.d/60-netipv4_sysctl.conf

{
   sysctl -w net.ipv4.icmp_echo_ignore_broadcasts=1
   sysctl -w net.ipv4.route.flush=1
}
:
CIS_COMMANDS

setting 3.3.5 all review 'Ensure icmp redirects are not accepted (Automated)' 'part of it is file content or output, not a command; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
printf '%s\n' "net.ipv4.conf.all.accept_redirects = 0" "net.ipv4.conf.default.accept_redirects = 0" >> /etc/sysctl.d/60-netipv4_sysctl.conf

{
   sysctl -w net.ipv4.conf.all.accept_redirects=0
   sysctl -w net.ipv4.conf.default.accept_redirects=0
   sysctl -w net.ipv4.route.flush=1
}

printf '%s\n' "net.ipv6.conf.all.accept_redirects = 0" "net.ipv6.conf.default.accept_redirects = 0" >> /etc/sysctl.d/60-netipv6_sysctl.conf

{
   sysctl -w net.ipv6.conf.all.accept_redirects=0
   sysctl -w net.ipv6.conf.default.accept_redirects=0
   sysctl -w net.ipv6.route.flush=1
}
:
CIS_COMMANDS

setting 3.3.6 all review 'Ensure secure icmp redirects are not accepted (Automated)' 'part of it is file content or output, not a command' <<'CIS_COMMANDS'
set -e
printf '%s\n' "net.ipv4.conf.all.secure_redirects = 0" "net.ipv4.conf.default.secure_redirects = 0" >> /etc/sysctl.d/60-netipv4_sysctl.conf

{
   sysctl -w net.ipv4.conf.all.secure_redirects=0
   sysctl -w net.ipv4.conf.default.secure_redirects=0
   sysctl -w net.ipv4.route.flush=1
}
:
CIS_COMMANDS

setting 3.3.7 all review 'Ensure source routed packets are not accepted (Automated)' 'part of it is file content or output, not a command; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
printf '%s\n' "net.ipv4.conf.all.accept_source_route = 0" "net.ipv4.conf.default.accept_source_route = 0" >> /etc/sysctl.d/60-netipv4_sysctl.conf

{
   sysctl -w net.ipv4.conf.all.accept_source_route=0
   sysctl -w net.ipv4.conf.default.accept_source_route=0
   sysctl -w net.ipv4.route.flush=1
}

printf '%s\n' "net.ipv6.conf.all.accept_source_route = 0" "net.ipv6.conf.default.accept_source_route = 0" >> /etc/sysctl.d/60-netipv6_sysctl.conf

{
   sysctl -w net.ipv6.conf.all.accept_source_route=0
   sysctl -w net.ipv6.conf.default.accept_source_route=0
   sysctl -w net.ipv6.route.flush=1
}
:
CIS_COMMANDS

setting 3.3.8 all review 'Ensure suspicious packets are logged (Automated)' 'part of it is file content or output, not a command' <<'CIS_COMMANDS'
set -e
printf '%s\n' "net.ipv4.conf.all.log_martians = 1" "net.ipv4.conf.default.log_martians = 1" >> /etc/sysctl.d/60-netipv4_sysctl.conf

{
   sysctl -w net.ipv4.conf.all.log_martians=1
   sysctl -w net.ipv4.conf.default.log_martians=1
   sysctl -w net.ipv4.route.flush=1
}
:
CIS_COMMANDS

setting 3.3.9 all review 'Ensure tcp syn cookies is enabled (Automated)' 'part of it is file content or output, not a command' <<'CIS_COMMANDS'
set -e
printf '%s\n' "net.ipv4.tcp_syncookies = 1" >> /etc/sysctl.d/60-netipv4_sysctl.conf

{
   sysctl -w net.ipv4.tcp_syncookies=1
   sysctl -w net.ipv4.route.flush=1
}
:
CIS_COMMANDS

setting 3.3.10 all review 'Ensure ipv6 router advertisements are not accepted (Automated)' 'part of it is file content or output, not a command; it has alternatives or conditions; computers that get their IPv6 address automatically can lose it' <<'CIS_COMMANDS'
set -e
printf '%s\n' "net.ipv6.conf.all.accept_ra = 0" "net.ipv6.conf.default.accept_ra = 0" >> /etc/sysctl.d/60-netipv6_sysctl.conf

{
   sysctl -w net.ipv6.conf.all.accept_ra=0
   sysctl -w net.ipv6.conf.default.accept_ra=0
   sysctl -w net.ipv6.route.flush=1
}
:
CIS_COMMANDS

setting 3.4.1.1 all ready 'Ensure ufw is installed (Automated)' '' <<'CIS_COMMANDS'
set -e
apt install ufw
:
CIS_COMMANDS

setting 3.4.1.2 all review 'Ensure iptables-persistent is not installed with ufw (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
apt purge iptables-persistent
:
CIS_COMMANDS

setting 3.4.2.1.1 all review 'Ensure iptables packages are installed (Automated)' 'a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
apt install iptables iptables-persistent
:
CIS_COMMANDS

setting 3.4.2.1.2 all review 'Ensure nftables is not installed with iptables (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
apt purge nftables
:
CIS_COMMANDS

setting 4.1.1 all ready 'Ensure cron daemon is enabled and active (Automated)' '' <<'CIS_COMMANDS'
set -e
systemctl unmask cron
systemctl --now enable cron
:
CIS_COMMANDS

setting 4.1.2 all ready 'Ensure permissions on /etc/crontab are configured (Automated)' '' <<'CIS_COMMANDS'
set -e
chown root:root /etc/crontab
chmod og-rwx /etc/crontab
:
CIS_COMMANDS

setting 4.1.3 all ready 'Ensure permissions on /etc/cron.hourly are configured (Automated)' '' <<'CIS_COMMANDS'
set -e
chown root:root /etc/cron.hourly/
chmod og-rwx /etc/cron.hourly/
:
CIS_COMMANDS

setting 4.1.4 all ready 'Ensure permissions on /etc/cron.daily are configured (Automated)' '' <<'CIS_COMMANDS'
set -e
chown root:root /etc/cron.daily/
chmod og-rwx /etc/cron.daily/
:
CIS_COMMANDS

setting 4.1.5 all ready 'Ensure permissions on /etc/cron.weekly are configured (Automated)' '' <<'CIS_COMMANDS'
set -e
chown root:root /etc/cron.weekly/
chmod og-rwx /etc/cron.weekly/
:
CIS_COMMANDS

setting 4.1.6 all ready 'Ensure permissions on /etc/cron.monthly are configured (Automated)' '' <<'CIS_COMMANDS'
set -e
chown root:root /etc/cron.monthly/
chmod og-rwx /etc/cron.monthly/
:
CIS_COMMANDS

setting 4.1.7 all ready 'Ensure permissions on /etc/cron.d are configured (Automated)' '' <<'CIS_COMMANDS'
set -e
chown root:root /etc/cron.d/
chmod og-rwx /etc/cron.d/
:
CIS_COMMANDS

setting 4.2.1 all review 'Ensure access to SSH key files is configured (Automated)' 'a long script had wrapped lines' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   l_output="" l_output2="" l_count="0"
   if command -v ssh-keygen &>/dev/null; then
      if [ -d /etc/ssh ]; then
         l_ssh_key_group_name="$(grep -Po -- '^(ssh_keys|_?ssh)\b' /etc/group)" # Group designated to own openSSH keys
         f_key_fix()
         {
            while IFS=: read -r l_mode l_owner l_group; do
               if [ "$l_key_type" = "public" ]; then
                  l_pmask="0133" && l_mode_fix="u-x,go-wx"
                  l_auth_group="root" && l_group_fix="root"
               else
                  if [ "$l_ssh_key_group_name" = "$l_group" ]; then
                     l_pmask="0137" && l_mode_fix="u-x,g-wx,o-rwx"
                  else
                     l_pmask="0177" && l_mode_fix="u-x,go-rwx"
                  fi
                  if [ -n "$l_ssh_key_group_name" ]; then
                     l_auth_group="(root|$l_ssh_key_group_name)" && l_group_fix="$l_ssh_key_group_name"
                  else
                     l_auth_group="root" && l_group_fix="root"
                  fi
               fi
               if [ "$l_owner" != "root" ]; then
                  echo -e "\n - $l_key_type key file: \"$l_file\"  - Owned by: \"$l_owner\" changing owner to: \"root\""
                  chown root "$l_file"
               fi
               if [[ ! "$l_group" =~ $l_auth_group ]]; then
                  echo -e "\n - $l_key_type key file: \"$l_file\"\n  - Owned by group \"$l_group\" changing group owner to: \"$l_group_fix\""
                  chgrp "$l_group_fix" "$l_file"
               fi
               l_maxperm="$( printf '%o' $(( 0777 & ~$l_pmask )) )"
               if [ $(( $l_mode & $l_pmask )) -gt 0 ]; then
                  echo -e "\n - $l_key_type key file: \"$l_file\"\n  - Mode: \"$l_mode\" removing excessive permissions"
                  chmod "$l_mode_fix" "$l_file"
               fi
            done < <(stat -Lc '%#a:%U:%G' "$l_file")
         }
         while IFS= read -r -d $'\0' l_file; do # Loop to populate array
            if ssh-keygen -l -f "$l_file" &>/dev/null; then
               (( l_count++ ))
               if grep -Pq -- '\.pub$' <<< "$l_file"; then
                  l_key_type="public"
               else
                  l_key_type="private"
               fi
               f_key_fix
            fi
         done < <(find /etc/ssh -xdev -type f -print0)
         [ "$l_count" = "0" ] && echo "  - No ssh keys found in \"/etc/ssh\""
      else
         echo "  - ssh directory: \"/etc/ssh\" not found on the system"
      fi
   else
      echo -e "  - ssh-keygen command not found\n  - manual remediation may be required"
   fi
}
CIS_COMMANDS

setting 4.2.2 all review 'Ensure sshd access is configured (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
systemctl reload-or-try-restart sshd.service
:
CIS_COMMANDS

setting 4.3.1 all review 'Ensure sudo is installed (Automated)' 'it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
apt install sudo
:
CIS_COMMANDS

setting 4.3.5 all review 'Ensure access to the su command is restricted (Automated)' 'it also needs file content or a setting that is not a command; it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
groupadd sugroup
:
CIS_COMMANDS

setting 4.4.1 all review 'Ensure system accounts are secured (Automated)' 'a long script had wrapped lines; it has a placeholder to fill in; it restarts the computer or removes data; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
usermod -s $(which nologin) <user>

usermod -L <user>

#!/usr/bin/env bash
{
   l_output="" l_output2=""
   l_valid_shells="^($( awk -F\/ '$NF != "nologin" {print}' /etc/shells | sed -rn '/^\//{s,/,\\\\/,g;p}' | paste -s -d '|' - ))$"
   a_users=(); a_ulock=() # initialize arrays
   while read -r l_user; do # change system accounts that have a valid login shell to nolog shell
      echo -e " - System account \"$l_user\" has a valid logon shell, changing shell to \"$(which nologin)\""
      usermod -s "$(which nologin)" "$l_user"
   done < <(awk -v pat="$l_valid_shells" -F: '($1!~/(root|sync|shutdown|halt|^\+)/ && $3<'"$(awk '/^\s*UID_MIN/{print $2}' /etc/login.defs)"' && $(NF) ~ pat) { print $1 }' /etc/passwd)
   while read -r l_ulock; do # Lock system accounts that aren't locked
      echo -e " - System account \"$l_ulock\" is not locked, locking account"
      usermod -L "$l_ulock"
   done < <(awk -v pat="$l_valid_shells" -F: '($1!~/(root|^\+)/ && $2!~/LK?/ && $3<'"$(awk '/^\s*UID_MIN/{print $2}' /etc/login.defs)"' && $(NF) ~ pat) { print $1 }' /etc/passwd)
}
:
CIS_COMMANDS

setting 4.4.2 all review 'Ensure default group for the root account is GID 0 (Automated)' 'a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
usermod -g 0 root
:
CIS_COMMANDS

setting 4.4.3 all review 'Ensure default user umask is 027 or more restrictive (Automated)' 'it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited; the next step depends on what the command shows' <<'CIS_COMMANDS'
set -e
grep -RPi '(^|^[^#]*)\s*umask\s+([0-7][0-7][01][0-7]\b|[0-7][0-7][0-7][0-6]\b| [0-7][01][0-7]\b|[0-7][0-7][0-6]\b|(u=[rwx]{0,3},)?(g=[rwx]{0,3},)?o=[rwx]+\b|(u=[rwx]{1,3},)?g=[^rx]{1,3}(,o=[rwx]{0,3})?\b)' /etc/login.defs /etc/profile* /etc/bash.bashrc* || true
:
CIS_COMMANDS

setting 5.1.1.1.1 all ready 'Ensure journald is not configured to receive logs from a remote client (Automated)' '' <<'CIS_COMMANDS'
set -e
systemctl --now disable systemd-journal-remote.socket
:
CIS_COMMANDS

setting 5.1.1.3 all review 'Ensure journald is configured to compress large log files (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
systemctl restart systemd-journald
:
CIS_COMMANDS

setting 5.1.1.4 all review 'Ensure journald is configured to write logfiles to persistent disk (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
systemctl restart systemd-journald
:
CIS_COMMANDS

setting 5.1.2.1 all ready 'Ensure rsyslog is installed (Automated)' '' <<'CIS_COMMANDS'
set -e
apt install rsyslog
:
CIS_COMMANDS

setting 5.1.2.2 all ready 'Ensure rsyslog service is enabled (Automated)' '' <<'CIS_COMMANDS'
set -e
systemctl --now enable rsyslog
:
CIS_COMMANDS

setting 5.1.2.3 all review 'Ensure journald is configured to send logs to rsyslog (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
systemctl restart rsyslog
:
CIS_COMMANDS

setting 5.1.2.4 all review 'Ensure rsyslog default file permissions are configured (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
systemctl restart rsyslog
:
CIS_COMMANDS

setting 5.1.2.5 all review 'Ensure logging is configured (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
systemctl restart rsyslog
:
CIS_COMMANDS

setting 5.1.2.6 all review 'Ensure rsyslog is not configured to receive logs from a remote client (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
systemctl restart rsyslog
:
CIS_COMMANDS

setting 5.2.4.11 all review 'Ensure cryptographic mechanisms are used to protect the integrity of audit tools (Automated)' 'part of it is file content or output, not a command' <<'CIS_COMMANDS'
set -e
Audit Tools
/sbin/auditctl p+i+n+u+g+s+b+acl+xattrs+sha512
/sbin/auditd p+i+n+u+g+s+b+acl+xattrs+sha512
/sbin/ausearch p+i+n+u+g+s+b+acl+xattrs+sha512
/sbin/aureport p+i+n+u+g+s+b+acl+xattrs+sha512
/sbin/autrace p+i+n+u+g+s+b+acl+xattrs+sha512
/sbin/augenrules p+i+n+u+g+s+b+acl+xattrs+sha512
:
CIS_COMMANDS

setting 6.1.1 all ready 'Ensure permissions on /etc/passwd are configured (Automated)' '' <<'CIS_COMMANDS'
set -e
chmod u-x,go-wx /etc/passwd
chown root:root /etc/passwd
:
CIS_COMMANDS

setting 6.1.2 all ready 'Ensure permissions on /etc/passwd- are configured (Automated)' '' <<'CIS_COMMANDS'
set -e
chmod u-x,go-wx /etc/passwd-
chown root:root /etc/passwd-
:
CIS_COMMANDS

setting 6.1.3 all ready 'Ensure permissions on /etc/group are configured (Automated)' '' <<'CIS_COMMANDS'
set -e
chmod u-x,go-wx /etc/group
chown root:root /etc/group
:
CIS_COMMANDS

setting 6.1.4 all ready 'Ensure permissions on /etc/group- are configured (Automated)' '' <<'CIS_COMMANDS'
set -e
chmod u-x,go-wx /etc/group-
chown root:root /etc/group-
:
CIS_COMMANDS

setting 6.1.5 all review 'Ensure access to /etc/gshadow is configured (Automated)' 'part of it is file content or output, not a command; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
grpconv

chown root:shadow /etc/gshadow
  -OR-
chown root:root /etc/gshadow

chmod u-x,g-wx,o-rwx /etc/gshadow
:
CIS_COMMANDS

setting 6.1.6 all review 'Ensure permissions on /etc/gshadow- are configured (Automated)' 'part of it is file content or output, not a command; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
chown root:shadow /etc/gshadow-
  -OR-
chown root:root /etc/gshadow-

chmod u-x,g-wx,o-rwx /etc/gshadow-
:
CIS_COMMANDS

setting 6.1.7 all ready 'Ensure permissions on /etc/security/opasswd are configured (Automated)' '' <<'CIS_COMMANDS'
set -e
[ -e "/etc/security/opasswd" ] && chmod u-x,go-rwx /etc/security/opasswd
[ -e "/etc/security/opasswd" ] && chown root:root /etc/security/opasswd
[ -e "/etc/security/opasswd.old" ] && chmod u-x,go-rwx /etc/security/opasswd.old
[ -e "/etc/security/opasswd.old" ] && chown root:root /etc/security/opasswd.old
:
CIS_COMMANDS

setting 6.1.9 all ready 'Ensure permissions on /etc/shells are configured (Automated)' '' <<'CIS_COMMANDS'
set -e
chmod u-x,go-wx /etc/shells
chown root:root /etc/shells
:
CIS_COMMANDS

setting 6.2.1 all review 'Ensure accounts in /etc/passwd use shadowed passwords (Automated)' 'it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
pwconv
:
CIS_COMMANDS

setting 6.2.2 all review 'Ensure /etc/shadow password fields are not empty (Automated)' 'it has a placeholder to fill in; it has alternatives or conditions; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
passwd -l <username>
:
CIS_COMMANDS

setting 6.2.3 all review 'Ensure shadow group is empty (Automated)' 'it has a placeholder to fill in; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sed -ri 's/(^shadow:[^:]*:[^:]*:)([^:]+$)/\1/' /etc/group

usermod -g <primary group> <user>
:
CIS_COMMANDS

setting 6.2.8 all review 'Ensure local interactive user home directories are configured (Automated)' 'a long script had wrapped lines; it has alternatives or conditions; a file has to be edited; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   l_output2=""
   l_valid_shells="^($( awk -F\/ '$NF != "nologin" {print}' /etc/shells | sed -rn '/^\//{s,/,\\\\/,g;p}' | paste -s -d '|' - ))$"
   unset a_uarr && a_uarr=() # Clear and initialize array
   while read -r l_epu l_eph; do # Populate array with users and user home location
      a_uarr+=("$l_epu $l_eph")
   done <<< "$(awk -v pat="$l_valid_shells" -F: '$(NF) ~ pat { print $1 " " $(NF-1) }' /etc/passwd)"
   l_asize="${#a_uarr[@]}" # Here if we want to look at number of users before proceeding
   [ "$l_asize " -gt "10000" ] && echo -e "\n  ** INFO **\n  - \"$l_asize\" Local interactive users found on the system\n  - This may be a long running process\n"
   while read -r l_user l_home; do
      if [ -d "$l_home" ]; then
         l_mask='0027'
         l_max="$( printf '%o' $(( 0777 & ~$l_mask)) )"
         while read -r l_own l_mode; do
            if [ "$l_user" != "$l_own" ]; then
               l_output2="$l_output2\n  - User: \"$l_user\" Home \"$l_home\" is owned by: \"$l_own\"\n  -  changing ownership to: \"$l_user\"\n"
               chown "$l_user" "$l_home"
            fi
            if [ $(( $l_mode & $l_mask )) -gt 0 ]; then
               l_output2="$l_output2\n  - User: \"$l_user\" Home \"$l_home\" is mode: \"$l_mode\" should be mode: \"$l_max\" or more restrictive\n  -  removing excess permissions\n"
               chmod g-w,o-rwx "$l_home"
            fi
         done <<< "$(stat -Lc '%U %#a' "$l_home")"
      else
         l_output2="$l_output2\n  - User: \"$l_user\" Home \"$l_home\" Doesn't exist\n  -  Please create a home in accordance with local site policy"
      fi
   done <<< "$(printf '%s\n' "${a_uarr[@]}")"
   if [ -z "$l_output2" ]; then # If l_output2 is empty, we pass
      echo -e " - No modification needed to local interactive users home directories"
   else
      echo -e "\n$l_output2"
   fi
}
CIS_COMMANDS

setting 6.2.9 all review 'Ensure local interactive user dot files access is configured (Automated)' 'a long script had wrapped lines; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   l_valid_shells="^($( awk -F\/ '$NF != "nologin" {print}' /etc/shells | sed -rn '/^\//{s,/,\\\\/,g;p}' | paste -s -d '|' - ))$"
   unset a_uarr && a_uarr=() # Clear and initialize array
   while read -r l_epu l_eph; do # Populate array with users and user home location
      [[ -n "$l_epu" && -n "$l_eph" ]] && a_uarr+=("$l_epu $l_eph")
   done <<< "$(awk -v pat="$l_valid_shells" -F: '$(NF) ~ pat { print $1 " " $(NF-1) }' /etc/passwd)"
   l_asize="${#a_uarr[@]}" # Here if we want to look at number of users before proceeding
   l_maxsize="1000" # Maximum number of local interactive users before warning (Default 1,000)
   [ "$l_asize " -gt "$l_maxsize" ] && echo -e "\n  ** INFO **\n  - \"$l_asize\" Local interactive users found on the system\n  - This may be a long running check\n"
   file_access_fix()
   {
      l_facout2=""
      l_max="$( printf '%o' $(( 0777 & ~$l_mask)) )"
      if [ $(( $l_mode & $l_mask )) -gt 0 ]; then
         echo -e "  - File: \"$l_hdfile\" is mode: \"$l_mode\" and should be mode: \"$l_max\" or more restrictive\n   - Changing to mode \"$l_max\""
         chmod "$l_chp" "$l_hdfile"
      fi
      if [[ ! "$l_owner" =~ ($l_user) ]]; then
         echo -e "  - File: \"$l_hdfile\" owned by: \"$l_owner\" and should be owned by \"${l_user//|/ or }\"\n   - Changing ownership to \"$l_user\""
         chown "$l_user" "$l_hdfile"
      fi
      if [[ ! "$l_gowner" =~ ($l_group) ]]; then
         echo -e "  - File: \"$l_hdfile\" group owned by: \"$l_gowner\" and should be group owned by \"${l_group//|/ or }\"\n   - Changing group ownership to \"$l_group\""
         chgrp "$l_group" "$l_hdfile"
      fi
   }
   while read -r l_user l_home; do
      if [ -d "$l_home" ]; then
         echo -e "\n - Checking user: \"$l_user\" home directory: \"$l_home\""
         l_group="$(id -gn "$l_user" | xargs)"
         l_group="${l_group// /|}"
         while IFS= read -r -d $'\0' l_hdfile; do
            while read -r l_mode l_owner l_gowner; do
               case "$(basename "$l_hdfile")" in
                  .forward | .rhost )
                     echo -e "  - File: \"$l_hdfile\" exists\n   - Please investigate and manually delete \"$l_hdfile\""
                  ;;
                  .netrc )
                     l_mask='0177'
                     l_chp="u-x,go-rwx"
                     file_access_fix ;;
                  .bash_history )
                     l_mask='0177'
                     l_chp="u-x,go-rwx"
                     file_access_fix ;;
                  * )
                     l_mask='0133'
                     l_chp="u-x,go-wx"
                     file_access_fix ;;
                  esac
            done <<< "$(stat -Lc '%#a %U %G' "$l_hdfile")"
         done < <(find "$l_home" -xdev -type f -name '.*' -print0)
      fi
   done <<< "$(printf '%s\n' "${a_uarr[@]}")"
   unset a_uarr # Remove array
}
CIS_COMMANDS

setting 7.6.1.5 server review 'Ensure a Local Password Policy Is Configured (Automated)' 'part of it is file content or output, not a command' <<'CIS_COMMANDS'
set -e
configure
set system password-policy ?
# Configure the approved supported values, then:
commit
:
CIS_COMMANDS

setting 7.6.1.6 server review 'Ensure Login Lockout and Brute-Force Protection Are Enabled (Automated)' 'part of it is file content or output, not a command' <<'CIS_COMMANDS'
set -e
configure
set system login ?
set system user-lockout ?
# Configure ban/lockout and the approved failed-attempt threshold.
commit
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
