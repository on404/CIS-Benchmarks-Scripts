#!/usr/bin/env bash
# CIS Ubuntu Linux 20.04 LTS STIG Benchmark v2.0.0 - STIG
# Made by cis_repo_builder.py from the commands in the benchmark.
#
#   ./stig_ubuntu_linux_20_04_lts_stig_v2.sh                          list the settings, change nothing
#   ./stig_ubuntu_linux_20_04_lts_stig_v2.sh --show                   list them with their commands
#   sudo ./stig_ubuntu_linux_20_04_lts_stig_v2.sh --apply             run every "ready" setting
#   sudo ./stig_ubuntu_linux_20_04_lts_stig_v2.sh --apply --only ID   run one setting, also a "review" one
#
# Other options: --profile server|workstation|master|worker|edge, --skip ID, --force (ignore the system check)
# Read the commands and test on a virtual machine first.

APPLY=0; SHOW=0; FORCE=0; PROFILE=""; ONLY=" "; SKIP=" "
NEED_ROOT=1; WANT_SYSTEM='Linux'; WANT_ID='ubuntu'; WANT_VERSION='20.04'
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
        echo "This script is for Ubuntu Linux 20.04 LTS STIG, but this computer runs $system $id $version."
        echo "Use the right script, or --force to run it anyway."
        exit 1
    fi
    LOG="$PWD/stig_ubuntu_linux_20_04_lts_stig_v2-$(date +%Y%m%d-%H%M%S).log"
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

TOTAL=72; seen=0; LIVE=0; CLEAR=""; COLS=80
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

setting 1.4.7 all ready 'Ensure kdump service is not enabled (Automated)' '' <<'CIS_COMMANDS'
set -e
systemctl disable kdump.service
:
CIS_COMMANDS

setting 1.4.9 all ready 'Ensure the Ctrl-Alt-Delete key sequence is disabled (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo systemctl mask ctrl-alt-del.target

sudo systemctl daemon-reload
:
CIS_COMMANDS

setting 1.4.10 all ready 'Ensure dmesg_restrict is enabled (Automated)' '' <<'CIS_COMMANDS'
set -e
printf '\n%s' "kernel.dmesg_restrict = 1" >> /etc/sysctl.d/60-kernel_sysctl.conf

sysctl -w  kernel.dmesg_restrict=1
:
CIS_COMMANDS

setting 1.5.1.3 all review 'Ensure AppArmor is installed, enabled, and active (Automated)' 'it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
apt-get install apparmor
systemctl enable apparmor.service

systemctl start apparmor.service
:
CIS_COMMANDS

setting 1.7.7 all ready 'Ensure user'\''s session lock is enabled (Automated)' '' <<'CIS_COMMANDS'
set -e
gsettings set org.gnome.desktop.screensaver lock-enabled true
:
CIS_COMMANDS

setting 1.7.12 all review 'Ensure Standard Mandatory DoD Notice and Consent Banner displayed via a graphical user logon (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
dconf update
systemctl restart gdm3
:
CIS_COMMANDS

setting 1.7.13 all review 'Ensure the graphical user Ctrl-Alt-Delete key sequence is disabled (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
dconf update
:
CIS_COMMANDS

setting 1.8.1 all review 'Ensure vlock is installed (Automated)' 'it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
apt install vlock
:
CIS_COMMANDS

setting 1.8.2 all review 'Ensure Endpoint Security for Linux Threat Prevention is installed (Automated)' 'it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
apt-get install mcafeetp
:
CIS_COMMANDS

setting 2.1.5 all review 'Ensure system clocks are synchronize to the authoritative time source when the time difference is greater than one second (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
systemctl restart chrony.service
:
CIS_COMMANDS

setting 2.1.6 all review 'Ensure system clocks are synchronized with a time server designated for the appropriate DoD network (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
systemctl restart chrony.service
:
CIS_COMMANDS

setting 2.1.7 all review 'Ensure system timezone is set to UTC or GMT (Automated)' 'it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
timedatectl set-timezone [ZONE]
:
CIS_COMMANDS

setting 2.2.17 all review 'Ensure telnetd is not installed (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
apt-get remove telnetd
:
CIS_COMMANDS

setting 2.2.19 all review 'Ensure rsh-server is not installed (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
apt-get remove rsh-server
:
CIS_COMMANDS

setting 3.4.1.8 all review 'Ensure UFW rate-limits impacted network interfaces (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; it has a placeholder to fill in; a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
ss -l46ut
Netid State Recv-Q Send-Q Local Address:Port Peer Address:Port Process
tcp LISTEN 0 128 [::]:ssh [::]:*

ufw limit [service]

ufw limit in on eth0
:
CIS_COMMANDS

setting 4.2.1 all ready 'Ensure SSH is installed and active (Automated)' '' <<'CIS_COMMANDS'
set -e
apt install ssh

systemctl enable sshd.service

systemctl start sshd.service
:
CIS_COMMANDS

setting 4.2.24 all review 'Ensure network connections associated with SSH traffic are terminated after a period of inactivity (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
systemctl restart sshd.service
:
CIS_COMMANDS

setting 4.2.25 all review 'Ensure network connections associated with SSH traffic are terminated at the end of the session or 10 minutes of inactivity (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
systemctl restart sshd.service
:
CIS_COMMANDS

setting 4.2.26 all review 'Ensure Standard Mandatory DoD Notice and Consent Banner displayed before granting any local or remote connection to the system (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sed -i '/^Banner/d' /etc/ssh/sshd_config
sed -i '$aBanner /etc/issue.net' /etc/ssh/sshd_config

systemctl -s SIGHUP kill sshd
:
CIS_COMMANDS

setting 4.2.27 all review 'Ensure only FIPS validated MAC algorithms are used (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
systemctl reload sshd.service
:
CIS_COMMANDS

setting 4.2.28 all review 'Ensure only FIPS validated Ciphers are used (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
systemctl restart sshd.service
:
CIS_COMMANDS

setting 4.2.30 all review 'Ensure X11UseLocalhost is enabled (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
systemctl restart sshd.service
:
CIS_COMMANDS

setting 4.3.4 all review 'Ensure only users who need access to security functions are part of sudo group (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
sudo gpasswd -d <username> sudo
:
CIS_COMMANDS

setting 4.4.1.1 all review 'Ensure new and changed passwords use pwquality (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
apt-get install libpam-pwquality -y
:
CIS_COMMANDS

setting 4.4.3.2 all review 'Ensure lockout for three or more failed password attempts is configured (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines; it also needs file content or a setting that is not a command; a file has to be edited; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
here are the per-package modules (the "Primary" block)
auth    required                        pam_faillock.so preauth # Added to enable faillock
auth    [success=1 default=ignore]      pam_unix.so
auth    [default=die]                   pam_faillock.so authfail # Added to enable faillock
auth    sufficient                      pam_faillock.so authsucc # Added to enable faillock
here's the fallback if no module succeeds
auth    requisite                       pam_deny.so
prime the stack with a positive return value if there isn't one already;
this avoids us returning an error just because nothing sets a success code
since the modules above will each just jump around
auth    required                        pam_permit.so
:
CIS_COMMANDS

setting 4.4.6.1 all ready 'Ensure the libpam-pkcs11 package is installed (Automated)' '' <<'CIS_COMMANDS'
set -e
apt install libpam-pkcs11
:
CIS_COMMANDS

setting 4.4.6.2 all ready 'Ensure the opensc-pcks11 is installed (Automated)' '' <<'CIS_COMMANDS'
set -e
apt-get install opensc-pkcs11
:
CIS_COMMANDS

setting 4.5.1.7 all review 'Ensure temporary accounts expiration time of 72 hours or less (Manual)' 'CIS marks it as Manual; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
chage -E $(date -d "+3 days" +%F) system_account_name
:
CIS_COMMANDS

setting 4.5.1.8 all review 'Ensure root account is locked (Automated)' 'a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
passwd -l root
:
CIS_COMMANDS

setting 4.5.1.9 all review 'Ensure password expiration is 60 days or less (Automated)' 'it also needs file content or a setting that is not a command; it has a placeholder to fill in; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
chage --maxdays 60 <user>
:
CIS_COMMANDS

setting 4.5.1.10 all review 'Ensure emergency accounts are removed or disabled after 72 hours (Manual)' 'CIS marks it as Manual; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
chage -E $(date -d "+3 days" +%F) account_name
:
CIS_COMMANDS

setting 4.5.1.11 all review 'Ensure immediate change to a permanent password (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in; it has alternatives or conditions; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sudo chage -d 0 [UserName]

sudo passwd -e [UserName]
:
CIS_COMMANDS

setting 4.6 all ready 'Ensure /etc/ssl/certs only contains certificate files whose sha256 fingerprint match the fingerprint of DoD PKI-established certificate authorities (Automated)' '' <<'CIS_COMMANDS'
set -e
sed -iE 's/^([^!#]+)/!\1/' /etc/ca-certificates.conf

update-ca-certificates
:
CIS_COMMANDS

setting 5.1.2.7 all review 'Ensure remote access methods are monitored (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
systemctl restart rsyslog.service
:
CIS_COMMANDS

setting 5.1.3.1 all ready 'Ensure /var/log is owned by root (Automated)' '' <<'CIS_COMMANDS'
set -e
chown root /var/log
:
CIS_COMMANDS

setting 5.1.3.2 all ready 'Ensure /var/log is group-owned by syslog (Automated)' '' <<'CIS_COMMANDS'
set -e
chgrp syslog /var/log
:
CIS_COMMANDS

setting 5.1.3.5 all ready 'Ensure /var/log/syslog is owned by syslog (Automated)' '' <<'CIS_COMMANDS'
set -e
chown syslog /var/log/syslog
:
CIS_COMMANDS

setting 5.1.3.6 all ready 'Ensure /var/log/syslog is group-owned by adm (Automated)' '' <<'CIS_COMMANDS'
set -e
chgrp adm /var/log/syslog
:
CIS_COMMANDS

setting 5.1.3.7 all ready 'Ensure /var/log/syslog is 0640 or more restrictive (Automated)' '' <<'CIS_COMMANDS'
set -e
chmod 0640 /var/log/syslog
:
CIS_COMMANDS

setting 5.2.2.5 all review 'Ensure shut down by default upon audit failure (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
systemctl restart auditd.service
:
CIS_COMMANDS

setting 5.2.2.7 all review 'Ensure sufficient storage capacity to store at least one week worth of audit records (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
sed -i -E 's@^(log_file\s*=\s*).*@\1 <log mountpoint>/audit.log@' /etc/audit/auditd.conf
:
CIS_COMMANDS

setting 5.2.2.8 all review 'Ensure audit event multiplexor is configured to off-load audit logs onto a different system or storage media from the system being audited (Automated)' 'it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
apt-get install audispd-plugins -y

sed -i -E 's/active\s*=\s*no/active = yes/' /etc/audisp/plugins.d/au-remote.conf

sed -i -E 's/(remote_server\s*=).*/\1 <remote addr>/' /etc/audisp/audisp-remote.conf

systemctl restart auditd.service
:
CIS_COMMANDS

setting 5.2.3.20 all ready 'Ensure successful and unsuccessful uses of the su command are collected (Automated)' '' <<'CIS_COMMANDS'
set -e
printf '\n%s' "-a always,exit -F path=/bin/su -F perm=x -F auid>=1000 -F auid!=4294967295 -k privileged-priv_change" >> "/etc/audit/rules.d/50-stig.rules"

augenrules --load
:
CIS_COMMANDS

setting 5.2.3.21 all ready 'Ensure successful and unsuccessful uses of the chfn command are collected (Automated)' '' <<'CIS_COMMANDS'
set -e
printf '\n%s' "-a always,exit -F path=/usr/bin/chfn -F perm=x -F auid>=1000 -F auid!=4294967295 -k privileged-chfn" >> /etc/audit/rules.d/50-stig.rules

augenrules --load
:
CIS_COMMANDS

setting 5.2.3.22 all review 'Ensure successful and unsuccessful uses of the ssh- agent command are collected (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines' <<'CIS_COMMANDS'
set -e
printf '\n%s' "-a always,exit -F path=/usr/bin/ssh-agent -F perm=x -F
auid>=1000 -F auid!=4294967295 -k privileged-ssh" >> /etc/audit/rules.d/50-stig.rules

augenrules --load
:
CIS_COMMANDS

setting 5.2.3.23 all review 'Ensure successful and unsuccessful uses of the ssh- keysign command are collected (Automated)' 'it can cut off remote access' <<'CIS_COMMANDS'
set -e
printf '\n%s' "-a always,exit -F path=/usr/lib/openssh/ssh-keysign -F perm=x -F auid>=1000 -F auid!=4294967295 -k privileged-ssh" >> /etc/audit/rules.d/50-stig.rules

augenrules --load
:
CIS_COMMANDS

setting 5.2.3.24 all review 'Ensure successful and unsuccessful attempts to use the fdisk command are recorded (Automated)' 'it restarts the computer or removes data' <<'CIS_COMMANDS'
set -e
printf '\n%s' "-w /bin/fdisk -p x -k fdisk" >> /etc/audit/rules.d/50-stig.rules

augenrules --load
:
CIS_COMMANDS

setting 5.2.3.25 all ready 'Ensure successful and unsuccessful uses of the sudo command are recorded (Automated)' '' <<'CIS_COMMANDS'
set -e
printf '\n%s' "-a always,exit -F path=/usr/bin/sudo -F perm=x -F auid>=1000 -F auid!=4294967295 -k priv_cmd" >> /etc/audit/rules.d/50-stig.rules

augenrules --load
:
CIS_COMMANDS

setting 5.2.3.26 all ready 'Ensure successful and unsuccessful attempts to use the pam_timestamp_check command are recorded (Automated)' '' <<'CIS_COMMANDS'
set -e
printf '\n%s' "-a always,exit -F path=/usr/sbin/pam_timestamp_check -F perm=x -F auid>=1000 -F auid!=4294967295 -k privileged-pam_timestamp_check" >> /etc/audit/rules.d/50-stig.rules

augenrules --load
:
CIS_COMMANDS

setting 5.2.3.27 all review 'Ensure successful and unsuccessful attempts to use the sudoedit command are recorded (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines' <<'CIS_COMMANDS'
set -e
printf '\n%s' "-a always,exit -F path=/usr/bin/sudoedit -F perm=x -F
auid>=1000 -F auid!=4294967295 -k priv_cmd" >> /etc/audit/rules.d/50-stig.rules

augenrules --load
:
CIS_COMMANDS

setting 5.2.3.28 all review 'Ensure successful and unsuccessful attempts to use the crontab command are recorded (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines' <<'CIS_COMMANDS'
set -e
printf '\n%s' "-a always,exit -F path=/usr/bin/crontab -F perm=x -F
auid>=1000 -F auid!=4294967295 -k privileged-crontab" >> /etc/audit/rules.d/50-stig.rules

augenrules --load
:
CIS_COMMANDS

setting 5.2.3.29 all ready 'Ensure successful and unsuccessful attempts to use the chsh command are recorded (Automated)' '' <<'CIS_COMMANDS'
set -e
printf '\n%s' "-a always,exit -F path=/usr/bin/chsh -F perm=x -F auid>=1000 -F auid!=4294967295 -k priv_cmd" >> /etc/audit/rules.d/50-stig.rules

augenrules --load
:
CIS_COMMANDS

setting 5.2.3.30 all review 'Ensure successful and unsuccessful attempts to use the chage command are recorded (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
printf '\n%s' "-a always,exit -F path=/usr/bin/chage -F perm=x -F
auid>=1000 -F auid!=4294967295 -k privileged-chage" >> /etc/audit/rules.d/50-stig.rules

augenrules --load
:
CIS_COMMANDS

setting 5.2.3.31 all review 'Ensure successful and unsuccessful attempts to use the newgrp command are recorded (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines' <<'CIS_COMMANDS'
set -e
printf '\n%s' "-a always,exit -F path=/usr/bin/newgrp -F perm=x -F
auid>=1000 -F auid!=4294967295 -k priv_cmd" >> /etc/audit/rules.d/50-stig.rules

augenrules --load
:
CIS_COMMANDS

setting 5.2.3.32 all review 'Ensure successful and unsuccessful attempts to use the gpasswd command are recorded (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines' <<'CIS_COMMANDS'
set -e
printf '\n%s' "-a always,exit -F path=/usr/bin/gpasswd -F perm=x -F
auid>=1000 -F auid!=4294967295 -k privileged-gpasswd" >> /etc/audit/rules.d/50-stig.rules

augenrules --load
:
CIS_COMMANDS

setting 5.2.3.33 all review 'Ensure successful and unsuccessful attempts to use the unix_update command are recorded (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines' <<'CIS_COMMANDS'
set -e
printf '\n%s' "-a always,exit -F path=/sbin/unix_update -F perm=x -F
auid>=1000 -F auid!=4294967295 -k privileged-unix-update" >> /etc/audit/rules.d/50-stig.rules

augenrules --load
:
CIS_COMMANDS

setting 5.2.3.34 all review 'Ensure successful and unsuccessful attempts to use the apparmor_parser command are recorded (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines' <<'CIS_COMMANDS'
set -e
printf '\n%s' "-a always,exit -F path=/sbin/apparmor_parser -F perm=x -F
auid>=1000 -F auid!=4294967295 -k perm_chng" >> /etc/audit/rules.d/50-stig.rules

augenrules --load
:
CIS_COMMANDS

setting 5.2.3.35 all review 'Ensure successful and unsuccessful attempts to use the passwd command are recorded (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
printf '\n%s' "-a always,exit -F path=/usr/bin/passwd -F perm=x -F
auid>=1000 -F auid!=4294967295 -k privileged-passwd" >> /etc/audit/rules.d/50-stig.rules

augenrules --load
:
CIS_COMMANDS

setting 5.2.4.3 all review 'Ensure audit log files are mode 0600 or more restrictive (Automated)' 'part of it is file content or output, not a command' <<'CIS_COMMANDS'
set -e
grep -iw log_file /etc/audit/auditd.conf || true
log_file = /var/log/audit/audit.log

chmod 0600 /var/log/audit/*
:
CIS_COMMANDS

setting 5.3.2 all review 'Ensure aide script to check file integrity is the default (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
cd /tmp; apt download aide-common

dpkg-deb --fsys-tarfile /tmp/aide-common_*.deb | sudo tar -x ./usr/share/aide/config/cron.daily/aide -C /

cp -f /usr/share/aide/config/cron.daily/aide /etc/cron.daily/aide
:
CIS_COMMANDS

setting 6.1.14 all ready 'Ensure system command files are group-owned by root (Automated)' '' <<'CIS_COMMANDS'
set -e
find /bin /sbin /usr/bin /usr/sbin /usr/local/bin /usr/local/sbin ! -group root -type f ! -perm /2000 -exec chgrp root '{}' \;
:
CIS_COMMANDS

setting 6.1.15 all ready 'Ensure system command files are owned by root (Automated)' '' <<'CIS_COMMANDS'
set -e
find /bin /sbin /usr/bin /usr/sbin /usr/local/bin /usr/local/sbin ! -user root -type f -exec chown root '{}' \;
:
CIS_COMMANDS

setting 6.1.16 all ready 'Ensure directories that contain system commands set to 0755 or more restrictive (Automated)' '' <<'CIS_COMMANDS'
set -e
find /bin /sbin /usr/bin /usr/sbin /usr/local/bin /usr/local/sbin -perm /022 -type d -exec chmod -R 755 '{}' \;
:
CIS_COMMANDS

setting 6.1.17 all ready 'Ensure system library directories are group-owned by root (Automated)' '' <<'CIS_COMMANDS'
set -e
find /lib /usr/lib /lib64 ! -group root -type d -exec chgrp root '{}' \;
:
CIS_COMMANDS

setting 6.1.18 all ready 'Ensure system library files are group-owned by root (Automated)' '' <<'CIS_COMMANDS'
set -e
find /lib /usr/lib /lib64 ! -group root -type f -exec chgrp root '{}' \;
:
CIS_COMMANDS

setting 6.1.19 all ready 'Ensure directories that contain system commands set to 0755 or more restrictive (Automated)' '' <<'CIS_COMMANDS'
set -e
find /bin /sbin /usr/bin /usr/sbin /usr/local/bin /usr/local/sbin -perm /022 -type d -exec chmod -R 755 '{}' \;
:
CIS_COMMANDS

setting 6.1.20 all ready 'Ensure system library directories are owned by root (Automated)' '' <<'CIS_COMMANDS'
set -e
find /lib /usr/lib /lib64 ! -user root -type d -exec chown root '{}' \;
:
CIS_COMMANDS

setting 6.1.21 all ready 'Ensure directories that contain system commands are owned by root (Automated)' '' <<'CIS_COMMANDS'
set -e
find /bin /sbin /usr/bin /usr/sbin /usr/local/bin /usr/local/sbin ! -user root -type d -exec chown root '{}' \;
:
CIS_COMMANDS

setting 6.1.22 all ready 'Ensure system library files are owned by root (Automated)' '' <<'CIS_COMMANDS'
set -e
find /lib /usr/lib /lib64 ! -user root -type f -exec chown root '{}' \;
:
CIS_COMMANDS

setting 6.1.23 all ready 'Ensure directories that contain system commands are group-owned by root (Automated)' '' <<'CIS_COMMANDS'
set -e
find /bin /sbin /usr/bin /usr/sbin /usr/local/bin /usr/local/sbin ! -group root -type d -exec chgrp root '{}' \;
:
CIS_COMMANDS

setting 6.1.24 all ready 'Ensure system library directories are 0755 or more restrictive (Automated)' '' <<'CIS_COMMANDS'
set -e
find /lib /lib64 /usr/lib -perm /022 -type d -exec chmod 755 '{}' \;
:
CIS_COMMANDS

setting 6.1.25 all ready 'Ensure system library files are 0755 or more restrictive (Automated)' '' <<'CIS_COMMANDS'
set -e
find /lib /lib64 /usr/lib -perm /022 -type f -exec chmod 755 '{}' \;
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
