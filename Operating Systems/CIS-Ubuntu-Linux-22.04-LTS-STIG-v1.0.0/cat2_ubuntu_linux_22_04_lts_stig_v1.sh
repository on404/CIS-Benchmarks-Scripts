#!/usr/bin/env bash
# CIS Ubuntu Linux 22.04 LTS STIG Benchmark v1.0.0 - STIG category II
# Made by cis_repo_builder.py from the commands in the benchmark.
#
#   ./cat2_ubuntu_linux_22_04_lts_stig_v1.sh                          list the settings, change nothing
#   ./cat2_ubuntu_linux_22_04_lts_stig_v1.sh --show                   list them with their commands
#   sudo ./cat2_ubuntu_linux_22_04_lts_stig_v1.sh --apply             run every "ready" setting
#   sudo ./cat2_ubuntu_linux_22_04_lts_stig_v1.sh --apply --only ID   run one setting, also a "review" one
#
# Other options: --profile server|workstation|master|worker|edge, --skip ID, --force (ignore the system check)
# Read the commands and test on a virtual machine first.

APPLY=0; SHOW=0; FORCE=0; PROFILE=""; ONLY=" "; SKIP=" "
NEED_ROOT=1; WANT_SYSTEM='Linux'; WANT_ID='ubuntu'; WANT_VERSION='22.04'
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
        echo "This script is for Ubuntu Linux 22.04 LTS STIG, but this computer runs $system $id $version."
        echo "Use the right script, or --force to run it anyway."
        exit 1
    fi
    LOG="$PWD/cat2_ubuntu_linux_22_04_lts_stig_v1-$(date +%Y%m%d-%H%M%S).log"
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

TOTAL=118; seen=0; LIVE=0; CLEAR=""; COLS=80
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

setting 1.3 all review 'UBTU-22-212015 The operating system must initiate session audits at system startup. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sudo update-grub
:
CIS_COMMANDS

setting 1.5 all ready 'UBTU-22-213015 The operating system must disable kernel core dumps so that it can fail to a secure state if system initialization fails, shutdown fails or aborts fail. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo systemctl mask kdump-tools --now
:
CIS_COMMANDS

setting 1.6 all ready 'UBTU-22-213020 The operating system must implement address space layout randomization to protect its memory from unauthorized code execution. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo sysctl --system
:
CIS_COMMANDS

setting 1.10 all ready 'UBTU-22-215010 The operating system must have the "libpam-pwquality" package installed. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo apt-get install libpam-pwquality
:
CIS_COMMANDS

setting 1.17 all ready 'UBTU-22-232010 The operating system must have directories that contain system commands set to a mode of "755" or less permissive. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo find /bin /sbin /usr/bin /usr/sbin /usr/local/bin /usr/local/sbin -perm /022 -type d -exec chmod -R 755 '{}' \;
:
CIS_COMMANDS

setting 1.18 all ready 'UBTU-22-232015 The operating system must have system commands set to a mode of "755" or less permissive. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo find /bin /sbin /usr/bin /usr/sbin /usr/local/bin /usr/local/sbin -perm /022 -type f -exec chmod 755 '{}' \;
:
CIS_COMMANDS

setting 1.19 all ready 'UBTU-22-232020 The operating system library files must have mode "755" or less permissive. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo find /lib /lib64 /usr/lib -perm /022 -type f -exec chmod 755 '{}' \;
:
CIS_COMMANDS

setting 1.20 all ready 'UBTU-22-232025 (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo chmod 0755 /var/log
:
CIS_COMMANDS

setting 1.21 all ready 'UBTU-22-232026 The operating system must generate error messages that provide information necessary for corrective actions without revealing information that could be exploited by adversaries. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo find /var/log -perm /137 ! -name '*[bw]tmp' ! -name '*lastlog' -type f -exec chmod 640 '{}' \;
:
CIS_COMMANDS

setting 1.23 all ready 'UBTU-22-232030 The operating system must configure "/var/log/syslog" file with mode "640" or less permissive. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo chmod 0640 /var/log/syslog
:
CIS_COMMANDS

setting 1.24 all review 'UBTU-22-232035 The operating system must configure audit tools with a mode of "755" or less permissive. (Automated)' 'it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
sudo chmod 755 <audit_tool_name>
:
CIS_COMMANDS

setting 1.25 all ready 'UBTU-22-232040 The operating system must have directories that contain system commands owned by "root". (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo find /bin /sbin /usr/bin /usr/sbin /usr/local/bin /usr/local/sbin ! -user root -type d -exec chown root '{}' \;
:
CIS_COMMANDS

setting 1.26 all ready 'UBTU-22-232045 The operating system must have directories that contain system commands group-owned by "root". (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo find /bin /sbin /usr/bin /usr/sbin /usr/local/bin /usr/local/sbin ! -group root -type d -exec chgrp root '{}' \;
:
CIS_COMMANDS

setting 1.27 all review 'UBTU-22-232050 The operating system must have system commands owned by "root" or a system account. (Automated)' 'it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
sudo chown root <command_name>
:
CIS_COMMANDS

setting 1.28 all review 'UBTU-22-232055 The operating system must have system commands group-owned by "root" or a system account. (Automated)' 'it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
sudo chgrp root <command_name>
:
CIS_COMMANDS

setting 1.29 all ready 'UBTU-22-232060 The operating system library directories must be owned by "root". (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo find /lib /usr/lib /lib64 ! -user root -type d -exec chown root '{}' \;
:
CIS_COMMANDS

setting 1.30 all ready 'UBTU-22-232065 The operating system library directories must be group-owned by "root". (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo find /lib /usr/lib /lib64 ! -group root -type d -exec chgrp root '{}' \;
:
CIS_COMMANDS

setting 1.31 all ready 'UBTU-22-232070 The operating system library files must be owned by "root". (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo find /lib /usr/lib /lib64 ! -user root -type f -exec chown root '{}' \;
:
CIS_COMMANDS

setting 1.32 all review 'UBTU-22-232075 The operating system library files must be group-owned by "root". (Automated)' 'it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
sudo chgrp root <command_name>
:
CIS_COMMANDS

setting 1.37 all ready 'UBTU-22-232100 The operating system must be configured so that the "journalctl" command is owned by "root". (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo chown root /usr/bin/journalctl
:
CIS_COMMANDS

setting 1.38 all ready 'UBTU-22-232105 The operating system must be configured so that the "journalctl" command is group-owned by "root". (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo chown :root /usr/bin/journalctl
:
CIS_COMMANDS

setting 1.39 all review 'UBTU-22-232110 The operating system must configure audit tools to be owned by "root". (Automated)' 'it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
sudo chown root <audit_tool_name>
:
CIS_COMMANDS

setting 1.40 all ready 'UBTU-22-232120 The operating system must configure the "/var/log" directory to be owned by "root". (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo chown root /var/log
:
CIS_COMMANDS

setting 1.41 all ready 'UBTU-22-232125 The operating system must configure the "/var/log" directory to be group-owned by "syslog". (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo chgrp syslog /var/log
:
CIS_COMMANDS

setting 1.42 all ready 'UBTU-22-232130 The operating system must configure "/var/log/syslog" file to be owned by "syslog". (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo chown syslog /var/log/syslog
:
CIS_COMMANDS

setting 1.43 all ready 'UBTU-22-232135 The operating system must configure the "/var/log/syslog" file to be group-owned by "adm". (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo chgrp adm /var/log/syslog
:
CIS_COMMANDS

setting 1.44 all ready 'UBTU-22-232140 The operating system must be configured so that the "journalctl" command is not accessible by unauthorized users. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo chmod 740 /usr/bin/journalctl
:
CIS_COMMANDS

setting 1.45 all review 'UBTU-22-232145 The operating system must set a sticky bit on all public directories to prevent unauthorized and unintended information transferred via shared system resources. (Automated)' 'it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
sudo chmod +t  <public_directory_name>
:
CIS_COMMANDS

setting 1.46 all ready 'UBTU-22-251010 The operating system must have an application firewall installed in order to control remote access methods. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo apt-get install ufw
:
CIS_COMMANDS

setting 1.47 all review 'UBTU-22-251015 The operating system must enable and run the Uncomplicated Firewall (ufw). (Automated)' 'a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
sudo ufw enable
:
CIS_COMMANDS

setting 1.48 all review 'UBTU-22-251020 The operating system must have an application firewall enabled. (Automated)' 'a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
sudo systemctl enable ufw.service --now
:
CIS_COMMANDS

setting 1.49 all review 'UBTU-22-251025 The operating system must configure the Uncomplicated Firewall (ufw) to rate-limit impacted network interfaces. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in; a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
sudo ufw limit <service_name>

sudo ufw limit in on ens160
:
CIS_COMMANDS

setting 1.50 all review 'UBTU-22-251030 The operating system must be configured to prohibit or restrict the use of functions, ports, protocols, and/or services, as defined in the PPSM CAL and vulnerability assessments. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in; a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
sudo ufw allow <direction> <port/protocol/service>

sudo ufw deny <direction> <port/protocol/service>
:
CIS_COMMANDS

setting 1.54 all review 'UBTU-22-253010 The operating system must be configured to use TCP syncookies. (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo sysctl -w net.ipv4.tcp_syncookies=1
:
CIS_COMMANDS

setting 1.57 all review 'UBTU-22-255020 The operating system must display the Standard Mandatory DOD Notice and Consent Banner before granting any local or remote connection to the system. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sudo sed -i '/^Banner/d' /etc/ssh/sshd_config
sudo sed -i '$aBanner /etc/issue.net' /etc/ssh/sshd_config

sudo systemctl -s SIGHUP kill sshd
:
CIS_COMMANDS

setting 1.59 all review 'UBTU-22-255030 The operating system must be configured so that all network connections associated with SSH traffic terminate after becoming unresponsive. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo systemctl restart sshd.service
:
CIS_COMMANDS

setting 1.60 all review 'UBTU-22-255035 The operating system must be configured so that all network connections associated with SSH traffic are terminated after 10 minutes of becoming unresponsive. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo systemctl restart sshd.service
:
CIS_COMMANDS

setting 1.62 all review 'UBTU-22-255045 The operating system SSH daemon must prevent remote hosts from connecting to the proxy display. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo systemctl restart sshd.service
:
CIS_COMMANDS

setting 1.63 all review 'UBTU-22-255050 The operating system must configure the SSH daemon to use FIPS 140-3-approved ciphers to prevent the unauthorized disclosure of information and/or detect changes to information during transmission. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo systemctl restart sshd.service
:
CIS_COMMANDS

setting 1.64 all review 'UBTU-22-255055 The operating system must configure the SSH daemon to use Message Authentication Codes (MACs) employing FIPS 140-3-approved cryptographic hashes to prevent the unauthorized disclosure of information and/or detect changes to information during transmission. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo systemctl reload sshd.service
:
CIS_COMMANDS

setting 1.65 all review 'UBTU-22-255060 The operating system SSH server must be configured to use only FIPS-validated key exchange algorithms. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo systemctl restart sshd.service
:
CIS_COMMANDS

setting 1.66 all review 'UBTU-22-255065 The operating system must use strong authenticators in establishing nonlocal maintenance and diagnostic sessions. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo systemctl restart sshd.service
:
CIS_COMMANDS

setting 1.67 all review 'UBTU-22-271010 The operating system must enable the graphical user logon banner to display the Standard Mandatory DOD Notice and Consent Banner before granting local access to the system via a graphical user logon. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo dconf update
sudo systemctl restart gdm3
:
CIS_COMMANDS

setting 1.68 all review 'UBTU-22-271015 The operating system must display the Standard Mandatory DOD Notice and Consent Banner before granting local access to the system via a graphical user logon. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo dconf update
sudo systemctl restart gdm3
:
CIS_COMMANDS

setting 1.72 all review 'UBTU-22-291010 The operating system must disable automatic mounting of Universal Serial Bus (USB) mass storage driver. (Automated)' 'USB drives stop working' <<'CIS_COMMANDS'
set -e
sudo su -c "echo install usb-storage /bin/false >> /etc/modprobe.d/stig.conf"

sudo su -c "echo blacklist usb-storage >> /etc/modprobe.d/stig.conf"
:
CIS_COMMANDS

setting 1.73 all review 'UBTU-22-291015 The operating system must disable all wireless network adapters. (Automated)' 'it has a placeholder to fill in; it turns off Wi-Fi' <<'CIS_COMMANDS'
set -e
sudo ifdown <wireless_interface_name>

basename $(readlink -f /sys/class/net/<wireless_interface_name>/device/driver

sudo su -c "echo install <module_name> /bin/false >> /etc/modprobe.d/stig.conf"

sudo modprobe -r <module_name>
:
CIS_COMMANDS

setting 1.74 all review 'UBTU-22-411010 The operating system must prevent direct login into the root account. (Automated)' 'a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sudo passwd -l root
:
CIS_COMMANDS

setting 1.78 all ready 'UBTU-22-411035 The operating system must disable account identifiers (individuals, groups, roles, and devices) after 35 days of inactivity. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo useradd -D -f 35
:
CIS_COMMANDS

setting 1.79 all review 'UBTU-22-411040 The operating system must automatically expire temporary accounts within 72 hours. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sudo chage -E $(date -d +3days +%Y-%m-%d) <temporary_account_name>
:
CIS_COMMANDS

setting 1.83 all ready 'UBTU-22-412025 The operating system must allow users to directly initiate a session lock for all connection types. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo apt-get install vlock
:
CIS_COMMANDS

setting 1.84 all ready 'UBTU-22-412030 The operating system must automatically exit interactive command shell user sessions after 15 minutes of inactivity. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo su -c "echo TMOUT=900 >> /etc/profile.d/99-terminal_tmout.sh"

export TMOUT=900
:
CIS_COMMANDS

setting 1.86 all ready 'UBTU-22-431010 The operating system must have the "apparmor" package installed. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo apt-get install apparmor
:
CIS_COMMANDS

setting 1.87 all ready 'UBTU-22-431015 The operating system must be configured to use AppArmor. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo systemctl enable apparmor.service --now
:
CIS_COMMANDS

setting 1.102 all ready 'UBTU-22-612010 The operating system must implement multifactor authentication for remote access to privileged accounts in such a way that one of the factors is provided by a device separate from the system gaining access. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo apt-get install libpam-pkcs11
:
CIS_COMMANDS

setting 1.103 all ready 'UBTU-22-612015 The operating system must accept personal identity verification (PIV) credentials. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo apt-get install opensc-pkcs11
:
CIS_COMMANDS

setting 1.109 all ready 'UBTU-22-631010 The operating system must use DOD PKI-established certificate authorities for verification of the establishment of protected sessions. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo dpkg-reconfigure ca-certificates
:
CIS_COMMANDS

setting 1.111 all ready 'UBTU-22-651010 The operating system must use a file integrity tool to verify correct operation of all security functions. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo apt install aide
:
CIS_COMMANDS

setting 1.112 all review 'UBTU-22-651015 The operating system must configure AIDE to perform file integrity checking on the file system. (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo aideinit
Running aide --init..
:
CIS_COMMANDS

setting 1.114 all review 'UBTU-22-651025 The operating system must be configured so that the script that runs each 30 days or less to check file integrity is the default. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
dpkg-deb --fsys-tarfile /tmp/aide-common_*.deb | sudo tar -x ./usr/share/aide/config/cron.daily/aide -C /

sudo cp -f /usr/share/aide/config/cron.daily/aide /etc/cron.daily/aide
:
CIS_COMMANDS

setting 1.115 all review 'UBTU-22-651030 The operating system must use cryptographic mechanisms to protect the integrity of audit tools. (Automated)' 'part of it is file content or output, not a command; a file has to be edited' <<'CIS_COMMANDS'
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

setting 1.117 all ready 'UBTU-22-652010 The operating system must be configured to preserve log records from failure events. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo apt-get install rsyslog

sudo systemctl enable rsyslog.service --now
:
CIS_COMMANDS

setting 1.118 all review 'UBTU-22-652015 The operating system must monitor remote access methods. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo systemctl restart rsyslog.service
:
CIS_COMMANDS

setting 1.119 all ready 'UBTU-22-653010 The operating system must have the "auditd" package installed. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo apt-get install auditd
:
CIS_COMMANDS

setting 1.120 all review 'UBTU-22-653015 The operating system must produce audit records and reports containing information to establish when, where, what type, the source, and the outcome for all DOD-defined auditable events and actions in near real time. (Automated)' 'part of it is file content or output, not a command' <<'CIS_COMMANDS'
set -e
systemctl is-enabled auditd.service
enabled
systemctl is-active auditd.service
active

sudo systemctl enable auditd.service --now
:
CIS_COMMANDS

setting 1.123 all review 'UBTU-22-653030 The operating system must shut down by default upon audit failure. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo systemctl restart auditd.service
:
CIS_COMMANDS

setting 1.126 all ready 'UBTU-22-653045 The operating system must be configured so that audit log files are not read- or write-accessible by unauthorized users. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo chmod 600 /var/log/audit/*
:
CIS_COMMANDS

setting 1.127 all ready 'UBTU-22-653050 The operating system must be configured to permit only authorized users ownership of the audit log files. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo chown root /var/log/audit/*
:
CIS_COMMANDS

setting 1.128 all review 'UBTU-22-653055 The operating system must permit only authorized groups ownership of the audit log files. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo systemctl kill auditd -s SIGHUP
:
CIS_COMMANDS

setting 1.129 all ready 'UBTU-22-653060 The operating system must be configured so that the audit log directory is not write-accessible by unauthorized users. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo chmod -R  g-w,o-rwx /var/log/audit
:
CIS_COMMANDS

setting 1.130 all ready 'UBTU-22-653065 The operating system must be configured so that audit configuration files are not write-accessible by unauthorized users. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo chmod -R 640 /etc/audit/audit.rules /etc/audit/auditd.conf /etc/audit/rules.d/*
:
CIS_COMMANDS

setting 1.131 all ready 'UBTU-22-653070 The operating system must permit only authorized accounts to own the audit configuration files. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo chown -R root /etc/audit/audit.rules /etc/audit/auditd.conf /etc/audit/rules.d/*
:
CIS_COMMANDS

setting 1.132 all ready 'UBTU-22-653075 The operating system must permit only authorized groups to own the audit configuration files. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo chown -R :root /etc/audit/audit.rules /etc/audit/auditd.conf /etc/audit/rules.d/*
:
CIS_COMMANDS

setting 1.133 all review 'UBTU-22-654010 The operating system must generate audit records for successful/unsuccessful uses of the apparmor_parser command. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.134 all review 'UBTU-22-654015 The operating system must generate audit records for successful/unsuccessful uses of the chacl command. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.135 all review 'UBTU-22-654020 The operating system must generate audit records for successful/unsuccessful uses of the chage command. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.136 all review 'UBTU-22-654025 The operating system must generate audit records for successful/unsuccessful uses of the chcon command. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.137 all review 'UBTU-22-654030 The operating system must generate audit records for successful/unsuccessful uses of the chfn command. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.138 all review 'UBTU-22-654035 The operating system must generate audit records for successful/unsuccessful uses of the chsh command. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.139 all review 'UBTU-22-654040 The operating system must generate audit records for successful/unsuccessful uses of the crontab command. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.140 all review 'UBTU-22-654045 The operating system must generate audit records for successful/unsuccessful attempts to use the fdisk command. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.141 all review 'UBTU-22-654050 The operating system must generate audit records for successful/unsuccessful uses of the gpasswd command. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.142 all review 'UBTU-22-654055 The operating system must generate audit records for successful/unsuccessful attempts to use the kmod command. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.143 all review 'UBTU-22-654060 The operating system must generate audit records for successful/unsuccessful attempts to use modprobe command. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.144 all review 'UBTU-22-654065 The operating system must generate audit records for successful/unsuccessful uses of the mount command. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.145 all review 'UBTU-22-654070 The operating system must generate audit records for successful/unsuccessful uses of the newgrp command. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.146 all review 'UBTU-22-654075 The operating system must generate audit records for successful/unsuccessful uses of the pam_timestamp_check command. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.147 all review 'UBTU-22-654080 The operating system must generate audit records for successful/unsuccessful uses of the passwd command. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.148 all review 'UBTU-22-654085 The operating system must generate audit records for successful/unsuccessful uses of the setfacl command. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.149 all review 'UBTU-22-654090 The operating system must generate audit records for successful/unsuccessful uses of the ssh-agent command. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.150 all review 'UBTU-22-654095 The operating system must generate audit records for successful/unsuccessful uses of the ssh-keysign command. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.151 all review 'UBTU-22-654100 The operating system must generate audit records for successful/unsuccessful uses of the su command. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.152 all review 'UBTU-22-654105 The operating system LTS must generate audit records for successful/unsuccessful uses of the sudo command. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.153 all review 'UBTU-22-654110 The operating system must generate audit records for successful/unsuccessful uses of the sudoedit command. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.154 all review 'UBTU-22-654115 The operating system must generate audit records for successful/unsuccessful uses of the umount command. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.155 all review 'UBTU-22-654120 The operating system must generate audit records for successful/unsuccessful uses of the unix_update command. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.156 all review 'UBTU-22-654125 The operating system must generate audit records for successful/unsuccessful uses of the usermod command. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.157 all review 'UBTU-22-654130 The operating system must generate audit records for all account creations, modifications, disabling, and termination events that affect /etc/group. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.158 all review 'UBTU-22-654135 The operating system must generate audit records for all account creations, modifications, disabling, and termination events that affect /etc/gshadow. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.159 all review 'UBTU-22-654140 The operating system must generate audit records for all account creations, modifications, disabling, and termination events that affect /etc/opasswd. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.160 all review 'UBTU-22-654145 The operating system must generate audit records for all account creations, modifications, disabling, and termination events that affect /etc/passwd. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.161 all review 'UBTU-22-654150 The operating system must generate audit records for all account creations, modifications, disabling, and termination events that affect /etc/shadow. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.162 all review 'UBTU-22-654155 The operating system must generate audit records for successful/unsuccessful uses of the chmod, fchmod, and fchmodat system calls. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.163 all review 'UBTU-22-654160 The operating system must generate audit records for successful/unsuccessful uses of the chown, fchown, fchownat, and lchown system calls. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.164 all review 'UBTU-22-654165 The operating system must generate audit records for successful/unsuccessful uses of the creat, open, openat, open_by_handle_at, truncate, and ftruncate system calls. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.165 all review 'UBTU-22-654170 The operating system must generate audit records for successful/unsuccessful uses of the delete_module system call. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.166 all review 'UBTU-22-654175 The operating system must generate audit records for successful/unsuccessful uses of the init_module and finit_module system calls. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.167 all review 'UBTU-22-654180 The operating system must generate audit records for any use of the setxattr, fsetxattr, lsetxattr, removexattr, fremovexattr, and lremovexattr system calls. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.168 all review 'UBTU-22-654185 The operating system must generate audit records for any successful/unsuccessful use of unlink, unlinkat, rename, renameat, and rmdir system calls. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.169 all review 'UBTU-22-654190 The operating system must generate audit records for all events that affect the systemd journal files. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.170 all review 'UBTU-22-654195 The operating system must generate audit records for the /var/log/btmp file. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.171 all review 'UBTU-22-654200 The operating system must generate audit records for the /var/log/wtmp file. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.172 all review 'UBTU-22-654205 The operating system must generate audit records for the /var/run/utmp file. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.173 all review 'UBTU-22-654210 The operating system must generate audit records for the use and modification of faillog file. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.174 all review 'UBTU-22-654215 The operating system must generate audit records for the use and modification of the lastlog file. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.175 all review 'UBTU-22-654220 The operating system must generate audit records when successful/unsuccessful attempts to modify the /etc/sudoers file occur. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.176 all review 'UBTU-22-654225 The operating system must generate audit records when successful/unsuccessful attempts to modify the /etc/sudoers.d directory occur. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.177 all review 'UBTU-22-654230 The operating system must prevent all software from executing at higher privilege levels than users executing the software and the audit system must be configured to audit the execution of privileged functions. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.178 all review 'UBTU-22-654235 The operating system must generate audit records for privileged activities, nonlocal maintenance, diagnostic sessions and other system-level access. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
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
