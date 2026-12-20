#!/usr/bin/env bash
# CIS Oracle Solaris 11.4 Benchmark v1.1.0 - Level 1
# Made by cis_repo_builder.py from the commands in the benchmark.
#
#   ./l1_oracle_solaris_11_4_v1.sh                          list the settings, change nothing
#   ./l1_oracle_solaris_11_4_v1.sh --show                   list them with their commands
#   sudo ./l1_oracle_solaris_11_4_v1.sh --apply             run every "ready" setting
#   sudo ./l1_oracle_solaris_11_4_v1.sh --apply --only ID   run one setting, also a "review" one
#
# Other options: --profile server|workstation|master|worker|edge, --skip ID, --force (ignore the system check)
# Read the commands and test on a virtual machine first.

APPLY=0; SHOW=0; FORCE=0; PROFILE=""; ONLY=" "; SKIP=" "
NEED_ROOT=1; WANT_SYSTEM='SunOS'; WANT_ID=''; WANT_VERSION=''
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
        echo "This script is for Oracle Solaris 11.4, but this computer runs $system $id $version."
        echo "Use the right script, or --force to run it anyway."
        exit 1
    fi
    LOG="$PWD/l1_oracle_solaris_11_4_v1-$(date +%Y%m%d-%H%M%S).log"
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

TOTAL=65; seen=0; LIVE=0; CLEAR=""; COLS=80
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

setting 1.1 all review 'Use the Latest Package Updates (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
pkg update
:
CIS_COMMANDS

setting 2.1 all review 'Configure TCP Wrappers (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
echo "ALL: <net>/<mask>, <net/<mask>, …" > /etc/hosts.allow

echo "ALL: ALL" >/etc/hosts.deny

inetadm -M tcp_wrappers=TRUE

inetadm -m [FMRI] tcp_wrappers=TRUE

svccfg -s rpc/bind setprop config/enable_tcpwrappers=true
svcadm refresh rpc/bind
:
CIS_COMMANDS

setting 2.2 all ready 'Disable Local-only Graphical Login Environment (Automated)' '' <<'CIS_COMMANDS'
set -e
svcadm disable svc:/application/graphical-login/gdm:default
:
CIS_COMMANDS

setting 2.3 all ready 'Configure sendmail Service for Local-Only Mode (Automated)' '' <<'CIS_COMMANDS'
set -e
svccfg -v -s svc:/network/smtp:sendmail setprop config/local_only=true
svcadm refresh sendmail
svcadm restart sendmail
:
CIS_COMMANDS

setting 2.4 all ready 'Disable RPC Encryption Key (Automated)' '' <<'CIS_COMMANDS'
set -e
svcadm disable svc:/network/rpc/keyserv
:
CIS_COMMANDS

setting 2.5 all ready 'Disable Generic Security Services (GSS) (Automated)' '' <<'CIS_COMMANDS'
set -e
svcadm disable svc:/network/rpc/gss
:
CIS_COMMANDS

setting 2.6 all ready 'Disable Apache Service (Automated)' '' <<'CIS_COMMANDS'
set -e
svcadm disable svc:/network/http:apache24
:
CIS_COMMANDS

setting 2.7 all ready 'Disable Kerberos TGT Expiration Warning (Automated)' '' <<'CIS_COMMANDS'
set -e
svcadm disable svc:/network/security/ktkt_warn
:
CIS_COMMANDS

setting 2.8 all review 'Disable NIS Client Services (Automated)' 'it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
svcadm disable svc:/network/nis/client

svcs -a | grep ldap | awk -F" " '{if ($1 ~ /disabled/ && $3 ~ /client/) print "LDAP Client is disabled - svc:/network/nfs/domain can be disabled.";}'

svcadm disable svc:/network/nis/domain
:
CIS_COMMANDS

setting 2.9 all review 'Disable NIS Server Services (Automated)' 'it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
svcadm disable svc:/network/nis/server

svcs -a | grep ldap | awk -F" " '{if ($1 ~ /disabled/ && $3 ~ /client/) print "LDAP Client is disabled - svc:/network/nfs/domain can be disabled.";}'

svcadm disable svc:/network/nis/domain
:
CIS_COMMANDS

setting 2.10 all ready 'Disable Removable Volume Manager (Automated)' '' <<'CIS_COMMANDS'
set -e
svcadm disable svc:/system/filesystem/rmvolmgr
svcadm disable svc:/network/rpc/smserver
:
CIS_COMMANDS

setting 2.11 all ready 'Disable automount Service (Automated)' '' <<'CIS_COMMANDS'
set -e
svcadm disable svc:/system/filesystem/autofs
:
CIS_COMMANDS

setting 2.12 all ready 'Disable Telnet Service (Automated)' '' <<'CIS_COMMANDS'
set -e
svcadm disable svc:/network/telnet
:
CIS_COMMANDS

setting 3.1 all ready 'Disable Response to Broadcast ICMPv4 Echo Request (Automated)' '' <<'CIS_COMMANDS'
set -e
ipadm set-prop -p _respond_to_echo_broadcast=0 ip
:
CIS_COMMANDS

setting 3.2 all ready 'Disable Response to ICMP Broadcast Netmask Requests (Automated)' '' <<'CIS_COMMANDS'
set -e
ipadm set-prop -p _respond_to_address_mask_broadcast=0 ip
:
CIS_COMMANDS

setting 3.3 all ready 'Enable Strong TCP Sequence Number Generation (Automated)' '' <<'CIS_COMMANDS'
set -e
cd /etc/default
awk '/TCP_STRONG_ISS=/ { $1 = "TCP_STRONG_ISS=2" }; { print }' inetinit > inetinit.CIS
mv inetinit.CIS inetinit

ipadm set-prop -p _strong_iss=2 tcp
:
CIS_COMMANDS

setting 3.4 all ready 'Disable Response to ICMP Broadcast Timestamp Requests (Automated)' '' <<'CIS_COMMANDS'
set -e
ipadm set-prop -p _respond_to_timestamp_broadcast=0 ip
:
CIS_COMMANDS

setting 3.5 all ready 'Disable Source Packet Forwarding (Automated)' '' <<'CIS_COMMANDS'
set -e
ipadm set-prop -p _forward_src_routed=0 ipv4

ipadm set-prop -p _forward_src_routed=0 ipv6
:
CIS_COMMANDS

setting 3.6 all ready 'Disable Directed Broadcast Packet Forwarding (Automated)' '' <<'CIS_COMMANDS'
set -e
ipadm set-prop -p _forward_directed_broadcasts=0 ip
:
CIS_COMMANDS

setting 3.7 all ready 'Enable Stack Protection (Automated)' '' <<'CIS_COMMANDS'
set -e
sxadm delcust nxheap
sxadm delcust nxstack
:
CIS_COMMANDS

setting 3.8 all ready 'Restrict Core Dumps to Protected Directory (Automated)' '' <<'CIS_COMMANDS'
set -e
chmod 700 /var/share/cores
coreadm -g /var/share/cores/core_%n_%f_%u_%g_%t_%p \
        -e log -e global -e global-setid \
        -d process -d proc-setid

coreadm -d global -d global-setid -d process -d proc-setid
:
CIS_COMMANDS

setting 3.9 all ready 'Disable Response to ICMP Timestamp Requests (Automated)' '' <<'CIS_COMMANDS'
set -e
ipadm set-prop -p _respond_to_timestamp=0 ip
:
CIS_COMMANDS

setting 3.10 all ready 'Disable Response to Multicast Echo Request (Automated)' '' <<'CIS_COMMANDS'
set -e
ipadm set-prop -p _respond_to_echo_multicast=0 ipv4

ipadm set-prop -p _respond_to_echo_multicast=0 ipv6
:
CIS_COMMANDS

setting 3.11 all ready 'Ignore ICMP Redirect Messages (Automated)' '' <<'CIS_COMMANDS'
set -e
ipadm set-prop -p _ignore_redirect=1 ipv4

ipadm set-prop -p _ignore_redirect=1 ipv6
:
CIS_COMMANDS

setting 3.12 all ready 'Set Strict Multihoming (Automated)' '' <<'CIS_COMMANDS'
set -e
ipadm set-prop -p _strict_dst_multihoming=1 ipv4

ipadm set-prop -p _strict_dst_multihoming=1 ipv6
:
CIS_COMMANDS

setting 3.13 all ready 'Disable ICMP Redirect Messages (Automated)' '' <<'CIS_COMMANDS'
set -e
ipadm set-prop -p send_redirects=off ipv4

ipadm set-prop -p send_redirects=off ipv6
:
CIS_COMMANDS

setting 3.14 all ready 'Disable TCP Reverse IP Source Routing (Automated)' '' <<'CIS_COMMANDS'
set -e
ipadm set-prop -p _rev_src_routes=0 tcp
:
CIS_COMMANDS

setting 3.15 all ready 'Set Maximum Number of Half-open TCP Connections (Automated)' '' <<'CIS_COMMANDS'
set -e
ipadm set-prop -p _conn_req_max_q0=4096 tcp
:
CIS_COMMANDS

setting 3.16 all ready 'Set Maximum Number of Incoming Connections (Automated)' '' <<'CIS_COMMANDS'
set -e
ipadm set-prop -p _conn_req_max_q=1024 tcp
:
CIS_COMMANDS

setting 3.17 all review 'Disable Network Routing (Automated)' 'it stops this computer from passing on network traffic, which Docker and virtual machines need' <<'CIS_COMMANDS'
set -e
routeadm -d ipv4-forwarding -d ipv4-routing

routeadm -d ipv6-forwarding -d ipv6-routing

routeadm -u
:
CIS_COMMANDS

setting 4.2 all ready 'Enable Auditing of Incoming Network Connections (Automated)' '' <<'CIS_COMMANDS'
set -e
cp /etc/security/audit_event /etc/security/audit_event.orig
awk 'BEGIN{FS=":"; OFS=":"} {if ($2 ~ /AUE_ACCEPT|AUE_CONNECT|AUE_SOCKACCEPT|AUE_SOCKCONNECT|AUE_inetd_connect/) $4=$4",cis";} {print} ' /etc/security/audit_event > /etc/security/audit_event.out
cp /etc/security/audit_event.out /etc/security/audit_event
:
CIS_COMMANDS

setting 4.3 all ready 'Enable Auditing of File Metadata Modification Events (Automated)' '' <<'CIS_COMMANDS'
set -e
awk 'BEGIN{FS=":"; OFS=":"} {if ($2 ~ /AUE_CHMOD|AUE_CHOWN|AUE_FCHOWN|AUE_FCHMOD|AUE_LCHOWN|AUE_ACLSET|AUE_FACLSET/) $4=$4",cis";} {print} ' /etc/security/audit_event > /etc/security/audit_event.CIS
cp /etc/security/audit_event.CIS /etc/security/audit_event
:
CIS_COMMANDS

setting 4.4 all ready 'Enable Auditing of Process and Privilege Events (Automated)' '' <<'CIS_COMMANDS'
set -e
awk 'BEGIN{FS=":"; OFS=":"} {if ($2 ~ /AUE_CHROOT|AUE_SETREUID|AUE_SETREGID|AUE_FCHROOT|AUE_PFEXEC|AUE_SETUID|AUE_NICE|AUE_SETGID|AUE_PRIOCNTLSYS|AUE_SETEGID|AUE_SETEUID|AUE_SETPPRIV|AUE_SETSID|AUE_SETPGID/) $4=$4",cis";} {print} ' /etc/security/audit_event > /etc/security/audit_event.CIS
cp /etc/security/audit_event.CIS /etc/security/audit_event
:
CIS_COMMANDS

setting 4.5 all review 'Configure Solaris Auditing (Automated)' 'part of it is file content or output, not a command' <<'CIS_COMMANDS'
set -e
auditconfig -conf
auditconfig -setflags lo,ad,ft,ex,cis
auditconfig -setnaflags lo
auditconfig -setpolicy cnt,argv,zonename
auditconfig -setplugin audit_binfile active p_minfree=1
audit -s
rolemod -K audit_flags=lo,ad,ft,ex,cis:no root
EDITOR=ed crontab -e root << END_CRON
$
a
0 0 * * * /usr/sbin/audit -n
.
w
q
END_CRON
chown root:root /var/share/audit
chmod 750 /var/share/audit
:
CIS_COMMANDS

setting 5.1 all review 'Set Sticky Bit on World Writable Directories (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
chmod +t [directory name]
:
CIS_COMMANDS

setting 6.1 all ready 'Disable login: Services on Serial Ports (Automated)' '' <<'CIS_COMMANDS'
set -e
svcadm disable svc:/system/console-login:terma
svcadm disable svc:/system/console-login:termb
:
CIS_COMMANDS

setting 6.2 all review 'Set EEPROM Security Mode and Log Failed Access (SPARC) (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
eeprom security-mode=command
eeprom security-#badlogins=0

eeprom security-mode=none

eeprom security-mode=command
:
CIS_COMMANDS

setting 6.3 all ready 'Restrict at/cron to Authorized Users (Automated)' '' <<'CIS_COMMANDS'
set -e
mv /etc/cron.deny /etc/cron.deny.cis
mv /etc/at.deny /etc/at.deny.cis
echo root > /etc/cron.allow
cp /dev/null at.allow
chown root:root cron.allow at.allow
chmod 400 cron.allow at.allow
:
CIS_COMMANDS

setting 6.4 all ready 'Set Default Screen Lock for GNOME Users (Automated)' '' <<'CIS_COMMANDS'
set -e
cd /usr/share/X11/app-defaults
cp XScreenSaver XScreenSaver.orig
awk '/^\*timeout:/ { $2 = "0:10:00" } /^\*lockTimeout:/ { $2 = "0:00:00" } /^\*lock:/ { $2 = "True" } { print }' xScreenSaver > xScreenSaver.CIS
mv xScreenSaver.CIS xScreenSaver
:
CIS_COMMANDS

setting 6.5 all review 'Remove Autologin Capabilities from the GNOME desktop (Automated)' 'a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
cp /etc/pam.d/gdm-autologin /etc/pam.d/gdm-autologin.orig
awk '{ if ( $1 ~ /auth/ || $1 ~ /account/) $1 = "#"$1 } { print };' /etc/pam.d/gdm-autologin > /etc/pam.d/gdm-autologin.CIS
cp /etc/pam.d/gdm-autologin.CIS /etc/pam.d/gdm-autologin
:
CIS_COMMANDS

setting 6.6 all ready 'Set Delay between Failed Login Attempts to 4 (Automated)' '' <<'CIS_COMMANDS'
set -e
cd /etc/default
cp login login.orig
awk '/SLEEPTIME=/ { $1 = "SLEEPTIME=4" } { print }' login > login.CIS
mv login.CIS login
:
CIS_COMMANDS

setting 6.7 all review 'Disable Rhost-based Authentication for SSH (Automated)' 'a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
awk '/^IgnoreRhosts/ { $2 = "yes" } { print }' /etc/ssh/sshd_config > /etc/ssh/sshd_config.CIS
mv /etc/ssh/sshd_config.CIS /etc/ssh/sshd_config
svcadm restart svc:/network/ssh
:
CIS_COMMANDS

setting 6.8 all review 'Restrict FTP Use (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
cd /etc/ftpd
cp ftpusers ftpusers.orig
for user in `logins -s | awk '{ print $1 }'` aiuser noaccess nobody nobody4; do
$(echo $user >> ftpusers)
done
sort -u ftpusers > ftpusers.CIS
mv ftpusers.CIS ftpusers

getent passwd | cut -f1 -d":" > /etc/ftpd/ftpusers
:
CIS_COMMANDS

setting 6.9 all review 'Disable root login for SSH (Automated)' 'a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
awk '/^PermitRootLogin/ { $2 = "no" } { print }' /etc/ssh/sshd_config > /etc/ssh/sshd_config.CIS
mv /etc/ssh/sshd_config.CIS /etc/ssh/sshd_config
svcadm restart svc:/network/ssh
:
CIS_COMMANDS

setting 6.11 all review 'Blocking Authentication Using Empty/Null Passwords for SSH (Automated)' 'a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
awk '/^.PermitEmptyPasswords/ { $1 = “PermitEmptyPasswords” ; $2 = "no" } { print }' /etc/ssh/sshd_config > /etc/ssh/sshd_config.CIS
mv /etc/ssh/sshd_config.CIS /etc/ssh/sshd_config
svcadm restart svc:/network/ssh
:
CIS_COMMANDS

setting 6.12 all review 'Limit Consecutive Login Attempts for SSH (Automated)' 'a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
awk '/MaxAuthTries/ { $1 = "MaxAuthTries"; $2 = "6" } { print }' /etc/ssh/sshd_config > /etc/ssh/sshd_config.CIS
mv /etc/ssh/sshd_config.CIS /etc/ssh/sshd_config
svcadm restart svc:/network/ssh
:
CIS_COMMANDS

setting 6.13 all review 'Disable X11 Forwarding for SSH (Automated)' 'a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
cp /etc/ssh/sshd_config /etc/ssh/sshd_config.orig
awk '/^X11Forwarding / { $2 = "no" } { print }' /etc/ssh/sshd_config > /etc/ssh/sshd_config.CIS
mv /etc/ssh/sshd_config.CIS /etc/ssh/sshd_config
svcadm restart svc:/network/ssh
:
CIS_COMMANDS

setting 6.14 all ready 'Disable "nobody" Access for RPC Encryption Key Storage Service (Automated)' '' <<'CIS_COMMANDS'
set -e
cd /etc/default
cp keyserv keyserv.orig
awk '/ENABLE_NOBODY_KEYS=/ { $1 = "ENABLE_NOBODY_KEYS=NO" } { print }' keyserv > keyserv.CIS
mv keyserv.CIS keyserv
:
CIS_COMMANDS

setting 6.15 all review 'Secure the GRUB Menu (Intel) (Automated)' 'part of it is file content or output, not a command; it has a placeholder to fill in; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
/usr/lib/grub2/bios/bin/grub-mkpasswd-pbkdf2
Enter password:
Reenter password:
PBKDF2 hash of your password is <em><password_hash></em>

#!/bin/sh
/usr/bin/cat > /rpool/boot/grub/password.cfg<<EOF
#
# GRUB password
#
set superusers="root"
password_pbkdf2 root <em><password_hash></em>
EOF
/usr/bin/chmod 600 /rpool/boot/grub/password.cfg
/usr/bin/echo 'source /@/boot/grub/password.cfg'

/usr/bin/chmod 700 /usr/lib/grub2/bios/etc/grub.d/01_password
/usr/sbin/bootadm set-menu timeout=30
:
CIS_COMMANDS

setting 6.16 all ready 'Restrict root Login to System Console (Automated)' '' <<'CIS_COMMANDS'
set -e
cd /etc/default
awk '/CONSOLE=/ { print "CONSOLE=/dev/console"; next }; { print }' login > login.CIS
mv login.CIS login
:
CIS_COMMANDS

setting 6.17 all review 'Set Retry Limit for Account Lockout (Automated)' 'a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
cd /etc/default
awk '/RETRIES=/ { $1 = "RETRIES=3" } { print }' login >login.CIS
mv login.CIS login
cd /etc/security
awk '/LOCK_AFTER_RETRIES=/ { $1 = "LOCK_AFTER_RETRIES=YES" } { print }' policy.conf > policy.conf.CIS
mv policy.conf.CIS policy.conf
svcadm restart svc:/system/name-service/cache

usermod -K lock_after_retries=no oracle
:
CIS_COMMANDS

setting 7.1 all review 'Set Password Expiration Parameters on Active Accounts (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
logins -ox | awk -F: '($1 == "root" || $8 == "LK" || $8 == "NL") { next } ; { cmd = "passwd" } ; ($11 < 91) { cmd = cmd " -x 91" } ($10 < 7) { cmd = cmd " -n 7" } ($12 < 28) { cmd = cmd " -w 28" } (cmd != "passwd") { print cmd " " $1 }' > /etc/CISupd_accounts
/sbin/sh /etc/CISupd_accounts
rm -f /etc/CISupd_accounts
cd /etc/default
cp passwd passwd.orig
grep -v WEEKS passwd > passwd.CIS || true
cat <<EODefaults >> passwd.CIS
MAXWEEKS=13
MINWEEKS=1
WARNWEEKS=1
EODefaults
mv passwd.CIS passwd
:
CIS_COMMANDS

setting 7.2 all review 'Set Strong Password Creation Policies (Automated)' 'part of it is file content or output, not a command; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
cd /etc/default
awk '/PASSLENGTH=/ { $1 = "PASSLENGTH=14" };
/NAMECHECK=/ { $1 = "NAMECHECK=YES" };
/HISTORY=/ { $1 = "HISTORY=10" };
/MINDIFF=/ { $1 = "MINDIFF=3" };
/MINUPPER=/ { $1 = "MINUPPER=1" };
/MINLOWER=/ { $1 = "MINLOWER=1" };
/MINSPECIAL=/ { $1 = "MINSPECIAL=1" };
/MINDIGIT=/ { $1 = "MINDIGIT=1" };
/MAXREPEATS=/ { $1 = "MAXREPEATS=1" };
/WHITESPACE=/ { $1 = "WHITESPACE=YES" };
/DICTIONDBDIR=/ { $1 = "DICTIONDBDIR=/var/passwd" };
/DICTIONLIST=/ { $1 = "DICTIONLIST=/usr/share/lib/dict/words" };
{ print }' passwd > passwd.CIS
mv passwd.CIS passwd
:
CIS_COMMANDS

setting 7.3 all ready 'Set Default umask for users (Automated)' '' <<'CIS_COMMANDS'
set -e
cd /etc/default
awk '/#UMASK=/ { $1 = "UMASK=027" } { print }' login > login.CIS
mv login.CIS login
:
CIS_COMMANDS

setting 7.4 all review 'Set Default File Creation Mask for FTP Users (Automated)' 'part of it is file content or output, not a command' <<'CIS_COMMANDS'
set -e
cd /etc
if [ "`grep '^Umask' proftpd.conf`" ]; then
     awk '/^Umask/ { $2 = "027" } { print }' proftpd.conf > proftpd.conf.CIS
     mv proftpd.conf.CIS proftpd.conf
  else
     echo "Umask 027" >> proftpd.conf
  fi
:
CIS_COMMANDS

setting 7.5 all review 'Set "mesg n" as Default for All Users (Automated)' 'part of it is file content or output, not a command' <<'CIS_COMMANDS'
set -e
cd /etc
for file in profile .login ; do
     if [ "`grep mesg $file`" ]; then
        awk '$1 == "mesg" { $2 = "n" } { print }' $file > $file.CIS
        mv $file.CIS $file
     else
        echo mesg n >> $file
     fi
   done
:
CIS_COMMANDS

setting 7.6 all review 'Lock Inactive User Accounts (Automated)' 'it has a placeholder to fill in; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
useradd -D -f 35

usermod -f 35 [name]

rolemod -f 35 [name]
:
CIS_COMMANDS

setting 8.1 all ready 'Create Warnings for Standard Login Services (Automated)' '' <<'CIS_COMMANDS'
set -e
echo "Authorized users only. All activity may be monitored and reported." > /etc/motd
echo "Authorized users only. All activity may be monitored and reported." > /etc/issue
chown root:root /etc/issue
chmod 644 /etc/issue
:
CIS_COMMANDS

setting 8.2 all ready 'Enable a Warning Banner for the FTP service (Automated)' '' <<'CIS_COMMANDS'
set -e
echo "DisplayConnect /etc/issue" >> /etc/proftpd.conf
svcadm restart ftp
:
CIS_COMMANDS

setting 8.3 all review 'Enable a Warning Banner for the SSH Service (Automated)' 'a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
awk '/^#Banner/ { $1 = "Banner" } { print }' /etc/ssh/sshd_config > /etc/ssh/sshd_config.CIS
mv /etc/ssh/sshd_config.CIS /etc/ssh/sshd_config
svcadm restart svc:/network/ssh
:
CIS_COMMANDS

setting 8.5 all ready 'Check that the Banner Setting for telnet is Null (Automated)' '' <<'CIS_COMMANDS'
set -e
cd /etc/default
awk '/^BANNER=/ { $1 = "BANNER=" }; { print }' telnetd > telnetd.CIS
mv telnetd.CIS telnetd
:
CIS_COMMANDS

setting 9.1 all ready 'Check for Remote Consoles (Automated)' '' <<'CIS_COMMANDS'
set -e
/usr/sbin/consadm [-d device...]
:
CIS_COMMANDS

setting 9.4 all review 'Verify System Account Default Passwords (Automated)' 'it has a placeholder to fill in; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
passwd -d [username]
passwd -l <em>[username]

passwd -d [username]
passwd -N <em>[username]
:
CIS_COMMANDS

setting 9.5 all review 'Verify System File Permissions (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
pkg fix
:
CIS_COMMANDS

setting 9.22 all review 'Find SUID/SGID System Executables (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
elfsign verify -e /usr/bin/su
elfsign: verification of /usr/bin/su passed.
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
