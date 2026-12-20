#!/usr/bin/env bash
# CIS Solaris 11 SPARC STIG Benchmark v1.0.0 - STIG category III
# Made by cis_repo_builder.py from the commands in the benchmark.
#
#   ./cat3_solaris_11_sparc_stig_v1.sh                          list the settings, change nothing
#   ./cat3_solaris_11_sparc_stig_v1.sh --show                   list them with their commands
#   sudo ./cat3_solaris_11_sparc_stig_v1.sh --apply             run every "ready" setting
#   sudo ./cat3_solaris_11_sparc_stig_v1.sh --apply --only ID   run one setting, also a "review" one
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
        echo "This script is for Solaris 11 SPARC STIG, but this computer runs $system $id $version."
        echo "Use the right script, or --force to run it anyway."
        exit 1
    fi
    LOG="$PWD/cat3_solaris_11_sparc_stig_v1-$(date +%Y%m%d-%H%M%S).log"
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

TOTAL=43; seen=0; LIVE=0; CLEAR=""; COLS=80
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

setting 1.20 all review 'SOL-11.1-010310 The audit system must be configured to audit login, logout, and session initiation. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
zonename

pfexec auditconfig -setflags cusa,-ps,fd,-fa,fm
pfexec auditconfig -setnaflags lo,na

pfexec auditconfig -setflags cusa,-fa,-ex,-ps,fd,fm
pfexec auditconfig -setnaflags lo,na

pfexec auditconfig -setpolicy +argv
:
CIS_COMMANDS

setting 1.23 all review 'SOL-11.1-010340 The audit system must be configured to audit failed attempts to access files and programs. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
zonename

pfexec auditconfig -setflags cusa,-ps,fd,-fa,fm

pfexec auditconfig -setflags cusa,-fa,-ex,-ps,fd,fm

pfexec auditconfig -setpolicy +argv
:
CIS_COMMANDS

setting 1.25 all review 'SOL-11.1-010360 The auditing system must not define a different auditing level for specific users. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in; the next step depends on what the command shows; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
zonename

usermod -K audit_flags= [username]
:
CIS_COMMANDS

setting 1.38 all review 'SOL-11.1-020090 The finger daemon package must not be installed. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
pfexec pkg uninstall service/network/finger
:
CIS_COMMANDS

setting 1.42 all review 'SOL-11.1-020120 The pidgin IM client package must not be installed. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
pfexec pkg uninstall communication/im/pidgin
:
CIS_COMMANDS

setting 1.46 all review 'SOL-11.1-020160 The UUCP service daemon must not be installed unless required. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
pfexec pkg uninstall /service/network/uucp
:
CIS_COMMANDS

setting 1.69 all review 'SOL-11.1-030030 Generic Security Services (GSS) must be disabled. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
pfexec svcadm disable svc:/network/rpc/gss
:
CIS_COMMANDS

setting 1.70 all review 'SOL-11.1-030040 Systems services that are not required must be disabled. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
pfexec svcadm disable [service name]
:
CIS_COMMANDS

setting 1.74 all review 'SOL-11.1-040020 The operating system must automatically terminate temporary accounts within 72 hours. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
pfexec usermod -e "[date]" [username]
:
CIS_COMMANDS

setting 1.82 all review 'SOL-11.1-040110 The system must require passwords to contain no more than three consecutive repeating characters. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
pfedit /etc/default/passwd
:
CIS_COMMANDS

setting 1.93 all review 'SOL-11.1-040260 The default umask for FTP users must be 077. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
pkg list service/network/ftp

pkg list: no packages matching 'service/network/ftp' installed

pfedit /etc/proftpd.conf
:
CIS_COMMANDS

setting 1.94 all review 'SOL-11.1-040270 The value mesg n must be configured as the default setting for all users. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited; the next step depends on what the command shows' <<'CIS_COMMANDS'
set -e
pfedit /etc/profile
pfedit /etc/.login

mesg n
:
CIS_COMMANDS

setting 1.102 all review 'SOL-11.1-040340 Consecutive login attempts for SSH must be limited to 3. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
pfedit /etc/ssh/sshd_config

svcadm restart svc:/network/ssh
:
CIS_COMMANDS

setting 1.106 all review 'SOL-11.1-040380 The operating system must terminate the network connection associated with a communications session at the end of the session or after 10 minutes of inactivity. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
pfedit /etc/ssh/sshd_config

svcadm restart svc:/network/ssh
:
CIS_COMMANDS

setting 1.112 all review 'SOL-11.1-040450 The operating system, upon successful logon, must display to the user the date and time of the last logon (access). (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
pfedit /etc/ssh/sshd_config

PrintLastLog no

pfexec svcadm restart svc:/network/ssh
:
CIS_COMMANDS

setting 1.117 all review 'SOL-11.1-040500 The operating system must limit the number of concurrent sessions for each account to an organization-defined number of sessions. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in; the next step depends on what the command shows' <<'CIS_COMMANDS'
set -e
pfexec projadd -K 'project.max-tasks=(privileged,[MAX],deny)' user.[username]

projects [username]

pfedit /etc/user_attr

pfedit /etc/project
:
CIS_COMMANDS

setting 1.118 all review 'SOL-11.1-050010 The system must disable directed broadcast packet forwarding. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
pfexec ipadm set-prop -p _forward_directed_broadcasts=0 ip
:
CIS_COMMANDS

setting 1.119 all review 'SOL-11.1-050020 The system must not respond to ICMP timestamp requests. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
pfexec ipadm set-prop -p _respond_to_timestamp=0 ip
:
CIS_COMMANDS

setting 1.120 all review 'SOL-11.1-050030 The system must not respond to ICMP broadcast timestamp requests. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
pfexec ipadm set-prop -p _respond_to_timestamp_broadcast=0 ip
:
CIS_COMMANDS

setting 1.121 all review 'SOL-11.1-050040 The system must not respond to ICMP broadcast netmask requests. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
pfexec ipadm set-prop -p _respond_to_address_mask_broadcast=0 ip
:
CIS_COMMANDS

setting 1.123 all review 'SOL-11.1-050060 The system must not respond to multicast echo requests. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
pfexec ipadm set-prop -p _respond_to_echo_multicast=0 ipv4
pfexec ipadm set-prop -p _respond_to_echo_multicast=0 ipv6
:
CIS_COMMANDS

setting 1.124 all review 'SOL-11.1-050070 The system must ignore ICMP redirect messages. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
pfexec ipadm set-prop -p _ignore_redirect=1 ipv4
pfexec ipadm set-prop -p _ignore_redirect=1 ipv6
:
CIS_COMMANDS

setting 1.126 all review 'SOL-11.1-050090 The system must disable ICMP redirect messages. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
pfexec ipadm set-prop -p _send_redirects=0 ipv4
pfexec ipadm set-prop -p _send_redirects=0 ipv6

pfexec ipadm set-prop -p send_redirects=off ipv4
pfexec ipadm set-prop -p send_redirects=off ipv6
:
CIS_COMMANDS

setting 1.127 all review 'SOL-11.1-050100 The system must disable TCP reverse IP source routing. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
pfexec ipadm set-prop -p _rev_src_routes=0 tcp
:
CIS_COMMANDS

setting 1.129 all review 'SOL-11.1-050120 The system must set maximum number of incoming connections to 1024. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
pfexec ipadm set-prop -p _conn_req_max_q=1024 tcp
:
CIS_COMMANDS

setting 1.131 all review 'SOL-11.1-050140 The system must implement TCP Wrappers. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
echo "ALL: [net]/[mask] , [net]/[mask], ..." > /etc/hosts.allow

echo "ALL: ALL" >/etc/hosts.deny

inetadm -M tcp_wrappers=TRUE
:
CIS_COMMANDS

setting 1.133 all review 'SOL-11.1-050370 The system must prevent local applications from generating source-routed packets. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
pfedit /etc/ipf/ipf.conf

ipf -Fa -A -f /etc/ipf/ipf.conf

svcadm refresh firewall:default
:
CIS_COMMANDS

setting 1.134 all review 'SOL-11.1-050380 The operating system must display the DoD approved system use notification message or banner before granting access to the system for general system logons. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
pfedit /etc/motd
pfedit /etc/issue
:
CIS_COMMANDS

setting 1.135 all review 'SOL-11.1-050390 The operating system must display the DoD approved system use notification message or banner for SSH connections. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
pfedit /etc/ssh/sshd_config

pfedit /etc/issue

svcadm restart svc:/network/ssh
:
CIS_COMMANDS

setting 1.136 all review 'SOL-11.1-050410 The GNOME service must display the DoD approved system use notification message or banner before granting access to the system. (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
pfedit /etc/issue

"You are accessing a U.S. Government (USG) Information System (IS) that is provided for USG-authorized use only. By using this IS (which includes any device attached to this IS), you consent to the following conditions:
-The USG routinely intercepts and monitors communications on this IS for purposes including, but not limited to, penetration testing, COMSEC monitoring, network operations and defense, personnel misconduct (PM), law enforcement (LE), and counterintelligence (CI) investigations.
-At any time, the USG may inspect and seize data stored on this IS. -Communications using, or data stored on, this IS are not private, are subject to routine monitoring, interception, and search, and may be disclosed or used for any USG-authorized purpose.
-This IS includes security measures (e.g., authentication and access controls) to protect USG interests -- not for your personal benefit or privacy. -Notwithstanding the above, using this IS does not constitute consent to PM, LE or CI investigative searching or monitoring of the content of privileged communications, or work product, related to personal representation or services by attorneys, psychotherapists, or clergy, and their assistants. Such communications and work product are private and confidential. See User Agreement for details."
pfedit /etc/gdm/Init/Default
:
CIS_COMMANDS

setting 1.137 all review 'SOL-11.1-050430 The FTP service must display the DoD approved system use notification message or banner before granting access to the system. (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
pfedit /etc/issue

"You are accessing a U.S. Government (USG) Information System (IS) that is provided for USG-authorized use only. By using this IS (which includes any device attached to this IS), you consent to the following conditions:
-The USG routinely intercepts and monitors communications on this IS for purposes including, but not limited to, penetration testing, COMSEC monitoring, network operations and defense, personnel misconduct (PM), law enforcement (LE), and counterintelligence (CI) investigations.
-At any time, the USG may inspect and seize data stored on this IS. -Communications using, or data stored on, this IS are not private, are subject to routine monitoring, interception, and search, and may be disclosed or used for any USG-authorized purpose.
-This IS includes security measures (e.g., authentication and access controls) to protect USG interests -- not for your personal benefit or privacy. -Notwithstanding the above, using this IS does not constitute consent to PM, LE or CI investigative searching or monitoring of the content of privileged communications, or work product, related to personal representation or services by attorneys, psychotherapists, or clergy, and their assistants. Such communications and work product are private and confidential. See User Agreement for details."
echo "DisplayConnect /etc/issue" >> /etc/proftpd.conf
svcadm restart ftp
:
CIS_COMMANDS

setting 1.151 all review 'SOL-11.1-060150 The operating system must employ cryptographic mechanisms to protect information in storage. (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
umount [file system name]
zfs destroy [file system name]

pfexec zfs create -o encryption=on [file system name]
Enter passphrase for '[file system name]': xxxxxxx
Enter again: xxxxxxx
:
CIS_COMMANDS

setting 1.152 all review 'SOL-11.1-060160 The operating system must protect the confidentiality and integrity of information at rest. (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
umount [file system name]
zfs destroy [file system name]

pfexec zfs create -o encryption=on [file system name]
Enter passphrase for '[file system name]': xxxxxxx
Enter again: xxxxxxx
:
CIS_COMMANDS

setting 1.153 all review 'SOL-11.1-060170 The operating system must employ cryptographic mechanisms to prevent unauthorized disclosure of information at rest unless otherwise protected by alternative physical measures. (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
umount [file system name]
zfs destroy [file system name]

pfexec zfs create -o encryption=on [file system name]
Enter passphrase for '[file system name]': xxxxxxx
Enter again: xxxxxxx
:
CIS_COMMANDS

setting 1.154 all review 'SOL-11.1-060180 The operating system must use cryptographic mechanisms to protect the integrity of audit information. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
zonename

pfexec zpool create auditp mirror [device] [device]

pktool genkey keystore=file outkey=/[filename] keytype=aes keylen=256

pfexec zfs create -o encryption=aes-256-ccm -o keysource=raw,file:///[filename] -o compression=on -o mountpoint=/audit auditp/auditf

pfexec auditconfig -setplugin audit_binfile p_dir=/audit/

pfexec audit -s
:
CIS_COMMANDS

setting 1.178 all review 'SOL-11.1-070240 The operating system must reveal error messages only to authorized personnel. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
chmod 640 /var/adm/messages
chown root /var/adm/messages
chgrp root /var/adm/messages

chmod 750 /var/adm
chown root /var/adm
chgrp sys /var/adm
:
CIS_COMMANDS

setting 1.183 all review 'SOL-11.1-080030 Address Space Layout Randomization (ASLR) must be enabled. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
zonename

sxadm delcust aslr
:
CIS_COMMANDS

setting 1.193 all review 'SOL-11.1-080130 The system must require passwords to change the boot device settings. (SPARC) (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
zonename

eeprom security-mode=command
:
CIS_COMMANDS

setting 1.199 all review 'SOL-11.1-090040 The system must not have any unnecessary accounts. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in; it restarts the computer or removes data; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
getent passwd

userdel [username]
:
CIS_COMMANDS

setting 1.212 all review 'SOL-11.1-100010 The /etc/zones directory, and its contents, must have the vendor default owner, group, and permissions. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
zonename

pkg fix system/zones
:
CIS_COMMANDS

setting 1.213 all review 'SOL-11.1-100020 The limitpriv zone option must be set to the vendor default or less permissive. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
zonename

pfexec zonecfg -z [zone] set limitpriv=default
:
CIS_COMMANDS

setting 1.215 all review 'SOL-11.1-100040 The audit system must identify in which zone an event occurred. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
zonename

zoneadm list -vi | grep -v global

pfexec auditconfig -setpolicy +zonename
:
CIS_COMMANDS

setting 1.216 all review 'SOL-11.1-100050 The audit system must maintain a central audit trail for all zones. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
zonename

zoneadm list -vi | grep -v global

pfexec auditconfig -setpolicy -perzone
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
