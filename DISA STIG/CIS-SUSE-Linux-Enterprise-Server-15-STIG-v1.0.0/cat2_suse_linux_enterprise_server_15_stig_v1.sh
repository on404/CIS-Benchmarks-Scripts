#!/usr/bin/env bash
# CIS SUSE Linux Enterprise Server 15 STIG Benchmark v1.0.0 - STIG category II
# Made by cis_repo_builder.py from the commands in the benchmark.
#
#   ./cat2_suse_linux_enterprise_server_15_stig_v1.sh                          list the settings, change nothing
#   ./cat2_suse_linux_enterprise_server_15_stig_v1.sh --show                   list them with their commands
#   sudo ./cat2_suse_linux_enterprise_server_15_stig_v1.sh --apply             run every "ready" setting
#   sudo ./cat2_suse_linux_enterprise_server_15_stig_v1.sh --apply --only ID   run one setting, also a "review" one
#
# Other options: --profile server|workstation|master|worker|edge, --skip ID, --force (ignore the system check)
# Read the commands and test on a virtual machine first.

APPLY=0; SHOW=0; FORCE=0; PROFILE=""; ONLY=" "; SKIP=" "
NEED_ROOT=1; WANT_SYSTEM='Linux'; WANT_ID='sles'; WANT_VERSION='15'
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
        echo "This script is for SUSE Linux Enterprise Server 15 STIG, but this computer runs $system $id $version."
        echo "Use the right script, or --force to run it anyway."
        exit 1
    fi
    LOG="$PWD/cat2_suse_linux_enterprise_server_15_stig_v1-$(date +%Y%m%d-%H%M%S).log"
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

TOTAL=102; seen=0; LIVE=0; CLEAR=""; COLS=80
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

setting 1.2 all review 'SLES-15-010010 Vendor-packaged SUSE operating system security patches and updates must be installed and up to date. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
sudo zypper patch
:
CIS_COMMANDS

setting 1.5 all review 'SLES-15-010040 The SUSE operating system must display the Standard Mandatory DOD Notice and Consent Banner before granting access via SSH. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo systemctl restart sshd.service
:
CIS_COMMANDS

setting 1.7 all review 'SLES-15-010080 The SUSE operating system must display a banner before granting local or remote access to the system via a graphical user logon. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo mkdir -p /etc/dconf/db/gdm.d
sudo touch /etc/dconf/db/gdm.d/01-banner-message
:
CIS_COMMANDS

setting 1.8 all review 'SLES-15-010090 The SUSE operating system must display the approved Standard Mandatory DoD Notice before granting local or remote access to the system via a graphical user logon. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo touch /etc/dconf/db/gdm.d/01-banner-message
:
CIS_COMMANDS

setting 1.13 all review 'SLES-15-010130 The SUSE operating system must initiate a session lock after a 10-minute period of inactivity. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo chmod +x /etc/profile.d/autologout.sh
:
CIS_COMMANDS

setting 1.16 all review 'SLES-15-010160 The SUSE operating system must implement DOD-approved encryption to protect the confidentiality of SSH remote connections. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo systemctl restart sshd.service
:
CIS_COMMANDS

setting 1.21 all review 'SLES-15-010220 The SUSE operating system must be configured to prohibit or restrict the use of functions, ports, protocols, and/or services as defined in the Ports, Protocols, and Services Management (PPSM) Category Assignments List (CAL) and vulnerability assessments. (Manual)' 'CIS marks it as Manual; a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
sudo systemctl enable firewalld.service

sudo systemctl start firewalld.service
:
CIS_COMMANDS

setting 1.23 all review 'SLES-15-010240 The SUSE operating system must disable the file system automounter unless required. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
systemctl stop autofs
systemctl disable autofs
:
CIS_COMMANDS

setting 1.27 all review 'SLES-15-010300 The sticky bit must be set on all SUSE operating system world-writable directories. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
sudo chmod 1777 /tmp
:
CIS_COMMANDS

setting 1.28 all review 'SLES-15-010310 The SUSE operating system must be configured to use TCP syncookies. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo sysctl -w net.ipv4.tcp_syncookies=1
:
CIS_COMMANDS

setting 1.29 all review 'SLES-15-010320 The SUSE operating system for all network connections associated with SSH traffic must immediately terminate at the end of the session or after 10 minutes of inactivity. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo systemctl restart sshd.service
:
CIS_COMMANDS

setting 1.31 all review 'SLES-15-010340 The SUSE operating system must generate error messages that provide information necessary for corrective actions without revealing information that could be exploited by adversaries. (Manual)' 'CIS marks it as Manual; a command was rejoined from several lines' <<'CIS_COMMANDS'
set -e
sudo find /var/log -perm /137 ! -name '*[bw]tmp' ! -name '*lastlog' -type f -exec chmod 640 '{}' \;
:
CIS_COMMANDS

setting 1.33 all review 'SLES-15-010351 The SUSE operating system library files must have mode 0755 or less permissive. (Manual)' 'CIS marks it as Manual; a command was rejoined from several lines' <<'CIS_COMMANDS'
set -e
sudo find /lib /lib64 /usr/lib /usr/lib64 -perm /022 -type f -exec chmod 755 '{}' \;
:
CIS_COMMANDS

setting 1.34 all review 'SLES-15-010352 The SUSE operating system library directories must have mode 0755 or less permissive. (Manual)' 'CIS marks it as Manual; a command was rejoined from several lines' <<'CIS_COMMANDS'
set -e
sudo find /lib /lib64 /usr/lib /usr/lib64 -perm /022 -type d -exec chmod 755 '{}' \;
:
CIS_COMMANDS

setting 1.35 all review 'SLES-15-010353 The SUSE operating system library files must be owned by root. (Manual)' 'CIS marks it as Manual; a command was rejoined from several lines' <<'CIS_COMMANDS'
set -e
sudo find /lib /lib64 /usr/lib /usr/lib64 ! -user root -type f -exec chown root '{}' \;
:
CIS_COMMANDS

setting 1.36 all review 'SLES-15-010354 The SUSE operating system library directories must be owned by root. (Manual)' 'CIS marks it as Manual; a command was rejoined from several lines' <<'CIS_COMMANDS'
set -e
sudo find /lib /lib64 /usr/lib /usr/lib64 ! -user root -type d -exec chown root '{}' \;
:
CIS_COMMANDS

setting 1.37 all review 'SLES-15-010355 The SUSE operating system library files must be group-owned by root. (Manual)' 'CIS marks it as Manual; a command was rejoined from several lines' <<'CIS_COMMANDS'
set -e
sudo find /lib /lib64 /usr/lib /usr/lib64 ! -group root -type f -exec chgrp root '{}' \;
:
CIS_COMMANDS

setting 1.38 all review 'SLES-15-010356 The SUSE operating system library directories must be group-owned by root. (Manual)' 'CIS marks it as Manual; a command was rejoined from several lines' <<'CIS_COMMANDS'
set -e
sudo find /lib /lib64 /usr/lib /usr/lib64 ! -group root -type d -exec chgrp root '{}' \;
:
CIS_COMMANDS

setting 1.39 all review 'SLES-15-010357 The SUSE operating system must have system commands set to a mode of 0755 or less permissive. (Manual)' 'CIS marks it as Manual; a command was rejoined from several lines' <<'CIS_COMMANDS'
set -e
sudo find -L /bin /sbin /usr/bin /usr/sbin /usr/local/bin /usr/local/sbin -perm /022 -type f -exec chmod 755 '{}' \;
:
CIS_COMMANDS

setting 1.40 all review 'SLES-15-010358 The SUSE operating system must have directories that contain system commands set to a mode of 0755 or less permissive. (Manual)' 'CIS marks it as Manual; a command was rejoined from several lines' <<'CIS_COMMANDS'
set -e
sudo find -L /bin /sbin /usr/bin /usr/sbin /usr/local/bin /usr/local/sbin -perm /022 -type d -exec chmod -R 755 '{}' \;
:
CIS_COMMANDS

setting 1.41 all review 'SLES-15-010359 The SUSE operating system must have system commands owned by root. (Manual)' 'CIS marks it as Manual; a command was rejoined from several lines' <<'CIS_COMMANDS'
set -e
sudo find -L /bin /sbin /usr/bin /usr/sbin /usr/local/bin /usr/local/sbin ! -user root -type f -exec chown root '{}' \;
:
CIS_COMMANDS

setting 1.42 all review 'SLES-15-010360 The SUSE operating system must have directories that contain system commands owned by root. (Manual)' 'CIS marks it as Manual; a command was rejoined from several lines' <<'CIS_COMMANDS'
set -e
sudo find -L /bin /sbin /usr/bin /usr/sbin /usr/local/bin /usr/local/sbin ! -user root -type d -exec chown root '{}' \;
:
CIS_COMMANDS

setting 1.43 all review 'SLES-15-010361 The SUSE operating system must have system commands group-owned by root or a system account. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
sudo chgrp root [FILE]
:
CIS_COMMANDS

setting 1.44 all review 'SLES-15-010362 The SUSE operating system must have directories that contain system commands group-owned by root. (Manual)' 'CIS marks it as Manual; a command was rejoined from several lines' <<'CIS_COMMANDS'
set -e
sudo find -L /bin /sbin /usr/bin /usr/sbin /usr/local/bin /usr/local/sbin ! -group root -type d -exec chgrp root '{}' \;
:
CIS_COMMANDS

setting 1.45 all review 'SLES-15-010370 The SUSE operating system must have a firewall system installed to immediately disconnect or disable remote access to the whole operating system. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
sudo systemctl enable firewalld.service

sudo systemctl start firewalld.service
:
CIS_COMMANDS

setting 1.48 all review 'SLES-15-010390 SUSE operating system AppArmor tool must be configured to control whitelisted applications and user home directory access control. (Manual)' 'CIS marks it as Manual; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
sudo zypper in pam_apparmor

sudo systemctl enable apparmor.service

sudo systemctl start apparmor.service
:
CIS_COMMANDS

setting 1.51 all review 'SLES-15-010418 The SUSE operating system must be configured to allow sending email notifications of unauthorized configuration changes to designated personnel. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
sudo zypper install mailx
:
CIS_COMMANDS

setting 1.52 all review 'SLES-15-010419 The SUSE operating system must use a file integrity tool to verify correct operation of all security functions. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo zipper in aide

sudo aide -i

sudo mv /var/lib/aide/aide.db.new /var/lib/aide/aide.db

sudo aide --check
:
CIS_COMMANDS

setting 1.53 all review 'SLES-15-010420 Advanced Intrusion Detection Environment (AIDE) must verify the baseline SUSE operating system configuration at least weekly. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo zypper in aide
:
CIS_COMMANDS

setting 1.56 all review 'SLES-15-010460 The SUSE operating system must have the packages required for multifactor authentication to be installed. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
zypper install pam_pkcs11
zypper install mozilla-nss
zypper install mozilla-nss-tools
zypper install pcsc-ccid
zypper install pcsc-lite
zypper install pcsc-tools
zypper install opensc
zypper install coolkey
:
CIS_COMMANDS

setting 1.63 all review 'SLES-15-010540 The SUSE operating system must implement kptr-restrict to prevent the leaking of internal kernel addresses. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo sysctl -w kernel.kptr_restrict=1
:
CIS_COMMANDS

setting 1.64 all review 'SLES-15-010550 Address space layout randomization (ASLR) must be implemented by the SUSE operating system to protect memory from unauthorized code execution. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo sysctl -w kernel.randomize_va_space=2
:
CIS_COMMANDS

setting 1.73 all review 'SLES-15-020050 The SUSE operating system must disable account identifiers (individuals, groups, roles, and devices) after 35 days of inactivity after password expiration. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
sudo useradd -D -f 35
:
CIS_COMMANDS

setting 1.78 all review 'SLES-15-020091 The SUSE operating system must not have unnecessary account capabilities. (Manual)' 'CIS marks it as Manual; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sudo usermod --shell /sbin/nologin nobody
:
CIS_COMMANDS

setting 1.84 all review 'SLES-15-020104 The SUSE operating system must not be configured to bypass password requirements for privilege escalation. (Manual)' 'CIS marks it as Manual; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sudo vi /etc/pam.d/sudo
:
CIS_COMMANDS

setting 1.103 all review 'SLES-15-030000 The SUSE operating system must generate audit records for all account creations, modifications, disabling, and termination events that affect /etc/passwd. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo systemctl restart auditd.service
:
CIS_COMMANDS

setting 1.104 all review 'SLES-15-030010 The SUSE operating system must generate audit records for all account creations, modifications, disabling, and termination events that affect /etc/group. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo systemctl restart auditd.service
:
CIS_COMMANDS

setting 1.105 all review 'SLES-15-030020 The SUSE operating system must generate audit records for all account creations, modifications, disabling, and termination events that affect /etc/shadow. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo systemctl restart auditd.service
:
CIS_COMMANDS

setting 1.106 all review 'SLES-15-030030 The SUSE operating system must generate audit records for all account creations, modifications, disabling, and termination events that affect /etc/security/opasswd. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo systemctl restart auditd.service
:
CIS_COMMANDS

setting 1.107 all review 'SLES-15-030040 The SUSE operating system must generate audit records for all account creations, modifications, disabling, and termination events that affect /etc/gshadow. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo systemctl restart auditd.service
:
CIS_COMMANDS

setting 1.108 all review 'SLES-15-030050 SUSE operating system audit records must contain information to establish what type of events occurred, the source of events, where events occurred, and the outcome of events. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
sudo systemctl enable auditd.service
sudo systemctl start auditd.service
:
CIS_COMMANDS

setting 1.110 all review 'SLES-15-030070 The SUSE operating system must generate audit records for all uses of the passwd command. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo systemctl restart auditd.service
:
CIS_COMMANDS

setting 1.114 all review 'SLES-15-030110 The SUSE operating system must generate audit records for all uses of the unix_chkpwd or unix2_chkpwd commands. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo systemctl restart auditd.service
:
CIS_COMMANDS

setting 1.115 all review 'SLES-15-030120 The SUSE operating system must generate audit records for all uses of the chage command. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo systemctl restart auditd.service
:
CIS_COMMANDS

setting 1.116 all review 'SLES-15-030130 The SUSE operating system must generate audit records for all uses of the crontab command. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo systemctl restart auditd.service
:
CIS_COMMANDS

setting 1.117 all review 'SLES-15-030140 The SUSE operating system must audit all uses of the sudoers file and all files in the /etc/sudoers.d/ directory. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo systemctl restart auditd.service
:
CIS_COMMANDS

setting 1.118 all review 'SLES-15-030150 The SUSE operating system must generate audit records for all uses of the creat, open, openat, open_by_handle_at, truncate, and ftruncate system calls. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo systemctl restart auditd.service
:
CIS_COMMANDS

setting 1.119 all review 'SLES-15-030190 The SUSE operating system must generate audit records for all uses of the setxattr, fsetxattr, lsetxattr, removexattr, fremovexattr, and lremovexattr system calls. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo systemctl restart auditd.service
:
CIS_COMMANDS

setting 1.120 all review 'SLES-15-030250 The SUSE operating system must generate audit records for all uses of the chown, fchown, fchownat, and lchown system calls. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo systemctl restart auditd.service
:
CIS_COMMANDS

setting 1.121 all review 'SLES-15-030290 The SUSE operating system must generate audit records for all uses of the chmod, fchmod, and fchmodat system calls. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo systemctl restart auditd.service
:
CIS_COMMANDS

setting 1.122 all review 'SLES-15-030330 The SUSE operating system must generate audit records for all uses of the sudoedit command. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo systemctl restart auditd.service
:
CIS_COMMANDS

setting 1.127 all review 'SLES-15-030380 The SUSE operating system must generate audit records for all uses of the insmod command. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo systemctl restart auditd.service
:
CIS_COMMANDS

setting 1.128 all review 'SLES-15-030390 The SUSE operating system must generate audit records for all uses of the rmmod command. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo systemctl restart auditd.service
:
CIS_COMMANDS

setting 1.129 all review 'SLES-15-030400 The SUSE operating system must generate audit records for all uses of the modprobe command. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo systemctl restart auditd.service
:
CIS_COMMANDS

setting 1.130 all review 'SLES-15-030410 The SUSE operating system must generate audit records for all uses of the kmod command. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo systemctl restart auditd.service
:
CIS_COMMANDS

setting 1.131 all review 'SLES-15-030420 The SUSE operating system must generate audit records for all uses of the chmod command. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo systemctl restart auditd.service
:
CIS_COMMANDS

setting 1.132 all review 'SLES-15-030430 The SUSE operating system must generate audit records for all uses of the setfacl command. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo systemctl restart auditd.service
:
CIS_COMMANDS

setting 1.133 all review 'SLES-15-030440 The SUSE operating system must generate audit records for all uses of the chacl command. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo systemctl restart auditd.service
:
CIS_COMMANDS

setting 1.134 all review 'SLES-15-030450 The SUSE operating system must generate audit records for all uses of the chcon command. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo systemctl restart auditd.service
:
CIS_COMMANDS

setting 1.135 all review 'SLES-15-030460 The SUSE operating system must generate audit records for all uses of the rm command. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo systemctl restart auditd.service
:
CIS_COMMANDS

setting 1.136 all review 'SLES-15-030470 The SUSE operating system must generate audit records for all modifications to the tallylog file must generate an audit record. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo systemctl restart auditd.service
:
CIS_COMMANDS

setting 1.137 all review 'SLES-15-030480 The SUSE operating system must generate audit records for all modifications to the lastlog file. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo systemctl restart auditd.service
:
CIS_COMMANDS

setting 1.138 all review 'SLES-15-030490 The SUSE operating system must generate audit records for all uses of the passmass command. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo systemctl restart auditd.service
:
CIS_COMMANDS

setting 1.139 all review 'SLES-15-030500 The SUSE operating system must generate audit records for all uses of the usermod command. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo systemctl restart auditd.service
:
CIS_COMMANDS

setting 1.140 all review 'SLES-15-030510 The SUSE operating system must generate audit records for all uses of the pam_timestamp_check command. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo systemctl restart auditd.service
:
CIS_COMMANDS

setting 1.141 all review 'SLES-15-030520 The SUSE operating system must generate audit records for all uses of the delete_module system call. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo systemctl restart auditd.service
:
CIS_COMMANDS

setting 1.142 all review 'SLES-15-030530 The SUSE operating system must generate audit records for all uses of the init_module and finit_module system calls. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo systemctl restart auditd.service
:
CIS_COMMANDS

setting 1.143 all review 'SLES-15-030550 The SUSE operating system must generate audit records for all uses of the su command. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo systemctl restart auditd.service
:
CIS_COMMANDS

setting 1.150 all review 'SLES-15-030630 The SUSE operating system file integrity tool must be configured to protect the integrity of the audit tools. (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines' <<'CIS_COMMANDS'
set -e
audit tools
/usr/sbin/auditctl p+i+n+u+g+s+b+acl+selinux+xattrs+sha512
/usr/sbin/auditd p+i+n+u+g+s+b+acl+selinux+xattrs+sha512
/usr/sbin/ausearch p+i+n+u+g+s+b+acl+selinux+xattrs+sha512 /usr/sbin/aureport p+i+n+u+g+s+b+acl+selinux+xattrs+sha512
/usr/sbin/autrace p+i+n+u+g+s+b+acl+selinux+xattrs+sha512
/usr/sbin/audispd p+i+n+u+g+s+b+acl+selinux+xattrs+sha512 /usr/sbin/augenrules p+i+n+u+g+s+b+acl+selinux+xattrs+sha512
:
CIS_COMMANDS

setting 1.152 all review 'SLES-15-030650 The SUSE operating system must have the auditing package installed. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
sudo zypper in audit
:
CIS_COMMANDS

setting 1.153 all review 'SLES-15-030670 The audit-audispd-plugins must be installed on the SUSE operating system. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
sudo zypper install audit-audispd-plugins
:
CIS_COMMANDS

setting 1.158 all review 'SLES-15-030760 The SUSE operating system must generate audit records for the /run/utmp file. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo systemctl restart auditd.service
:
CIS_COMMANDS

setting 1.159 all review 'SLES-15-030740 The SUSE operating system must generate audit records for all uses of the unlink, unlinkat, rename, renameat, and rmdir system calls. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo systemctl restart auditd.service
:
CIS_COMMANDS

setting 1.160 all review 'SLES-15-030770 The SUSE operating system must generate audit records for the /var/log/wtmp file. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo systemctl restart auditd.service
:
CIS_COMMANDS

setting 1.161 all review 'SLES-15-030780 The SUSE operating system must generate audit records for the /var/log/btmp file. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo systemctl restart auditd.service
:
CIS_COMMANDS

setting 1.165 all review 'SLES-15-030820 The SUSE operating system must not disable syscall auditing. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
sudo systemctl restart auditd.service
:
CIS_COMMANDS

setting 1.175 all review 'SLES-15-040070 All SUSE operating system local interactive users must have a home directory assigned in the /etc/passwd file. (Manual)' 'CIS marks it as Manual; it uses an example user name; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sudo usermod -d /home/smithj smithj
:
CIS_COMMANDS

setting 1.176 all review 'SLES-15-040080 All SUSE operating system local interactive user home directories defined in the /etc/passwd file must exist. (Manual)' 'CIS marks it as Manual; it uses an example user name' <<'CIS_COMMANDS'
set -e
sudo mkdir /home/smithj
sudo chown smithj /home/smithj
sudo chgrp users /home/smithj
sudo chmod 0750 /home/smithj
:
CIS_COMMANDS

setting 1.177 all review 'SLES-15-040090 All SUSE operating system local interactive user home directories must have mode 0750 or less permissive. (Manual)' 'CIS marks it as Manual; it uses an example user name; it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
sudo chmod 0750 /home/smithj
:
CIS_COMMANDS

setting 1.178 all review 'SLES-15-040100 All SUSE operating system local interactive user home directories must be group-owned by the home directory owner'\''s primary group. (Manual)' 'CIS marks it as Manual; it uses an example user name' <<'CIS_COMMANDS'
set -e
sudo chgrp users /home/smithj
:
CIS_COMMANDS

setting 1.179 all review 'SLES-15-040110 All SUSE operating system local initialization files must have mode 0740 or less permissive. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in; it uses an example user name' <<'CIS_COMMANDS'
set -e
sudo chmod 0740 /home/smithj/.<INIT_FILE>
:
CIS_COMMANDS

setting 1.181 all review 'SLES-15-040130 All SUSE operating system local initialization files must not execute world-writable programs. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
sudo chmod 0755 <file>
:
CIS_COMMANDS

setting 1.186 all review 'SLES-15-040180 All SUSE operating system world-writable directories must be group-owned by root, sys, bin, or an application group. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
sudo chgrp root <directory>
:
CIS_COMMANDS

setting 1.187 all review 'SLES-15-040190 SUSE operating system kernel core dumps must be disabled unless needed. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
sudo systemctl disable kdump.service
:
CIS_COMMANDS

setting 1.192 all review 'SLES-15-040240 The SUSE operating system SSH daemon public host key files must have mode 0644 or less permissive. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
sudo chmod 0644 /etc/ssh/ssh_host*key.pub
:
CIS_COMMANDS

setting 1.193 all review 'SLES-15-040250 The SUSE operating system SSH daemon private host key files must have mode 0640 or less permissive. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
sudo chmod 0640 /etc/ssh/ssh_host*key
:
CIS_COMMANDS

setting 1.196 all review 'SLES-15-040300 The SUSE operating system must not forward Internet Protocol version 4 (IPv4) source-routed packets. (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines' <<'CIS_COMMANDS'
set -e
sudo sysctl -w net.ipv4.conf.all.accept_source_route=0

sudo sh -c 'echo "net.ipv4.conf.all.accept_source_route=0" >> /etc/sysctl.d/99-stig.conf'
sudo sysctl --system
:
CIS_COMMANDS

setting 1.197 all review 'SLES-15-040310 The SUSE operating system must not forward Internet Protocol version 6 (IPv6) source-routed packets. (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines' <<'CIS_COMMANDS'
set -e
sudo sysctl -w net.ipv6.conf.all.accept_source_route=0

sudo sh -c 'echo "net.ipv6.conf.all.accept_source_route=0" >> /etc/sysctl.d/99-stig.conf'
sudo sysctl --system
:
CIS_COMMANDS

setting 1.198 all review 'SLES-15-040320 The SUSE operating system must not forward Internet Protocol version 4 (IPv4) source-routed packets by default. (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines' <<'CIS_COMMANDS'
set -e
sudo sysctl -w net.ipv4.conf.default.accept_source_route=0

sudo sh -c 'echo "net.ipv4.conf.default.accept_source_route=0" >> /etc/sysctl.d/99-stig.conf'
sudo sysctl --system
:
CIS_COMMANDS

setting 1.199 all review 'SLES-15-040321 The SUSE operating system must not forward Internet Protocol version 6 (IPv6) source-routed packets by default. (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines' <<'CIS_COMMANDS'
set -e
sudo sysctl -w net.ipv6.conf.default.accept_source_route=0

sudo sh -c 'echo "net.ipv6.conf.default.accept_source_route=0" >> /etc/sysctl.d/99-stig.conf'
sudo sysctl --system
:
CIS_COMMANDS

setting 1.200 all review 'SLES-15-040330 The SUSE operating system must prevent Internet Protocol version 4 (IPv4) Internet Control Message Protocol (ICMP) redirect messages from being accepted. (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines' <<'CIS_COMMANDS'
set -e
sudo sysctl -w net.ipv4.conf.all.accept_redirects=0

sudo sh -c 'echo "net.ipv4.conf.all.accept_redirects=0" >> /etc/sysctl.d/99-stig.conf'
sudo sysctl --system
:
CIS_COMMANDS

setting 1.201 all review 'SLES-15-040340 The SUSE operating system must not allow interfaces to accept Internet Protocol version 4 (IPv4) Internet Control Message Protocol (ICMP) redirect messages by default. (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines' <<'CIS_COMMANDS'
set -e
sudo sysctl -w net.ipv4.conf.default.accept_redirects=0

sudo sh -c 'echo "net.ipv4.conf.default.accept_redirects=0" >> /etc/sysctl.d/99-stig.conf'
sudo sysctl --system
:
CIS_COMMANDS

setting 1.202 all review 'SLES-15-040341 The SUSE operating system must prevent Internet Protocol version 6 (IPv6) Internet Control Message Protocol (ICMP) redirect messages from being accepted. (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines' <<'CIS_COMMANDS'
set -e
sudo sysctl -w net.ipv6.conf.all.accept_redirects=0

sudo sh -c 'echo "net.ipv6.conf.all.accept_redirects=0" >> /etc/sysctl.d/99-stig.conf'
sudo sysctl --system
:
CIS_COMMANDS

setting 1.203 all review 'SLES-15-040350 The SUSE operating system must not allow interfaces to accept Internet Protocol version 6 (IPv6) Internet Control Message Protocol (ICMP) redirect messages by default. (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines' <<'CIS_COMMANDS'
set -e
sudo sysctl -w net.ipv6.conf.default.accept_redirects=0

sudo sh -c 'echo "net.ipv6.conf.default.accept_redirects=0" >> /etc/sysctl.d/99-stig.conf'
sudo sysctl --system
:
CIS_COMMANDS

setting 1.204 all review 'SLES-15-040360 The SUSE operating system must not allow interfaces to send Internet Protocol version 4 (IPv4) Internet Control Message Protocol (ICMP) redirect messages by default. (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines' <<'CIS_COMMANDS'
set -e
sudo sysctl -w net.ipv4.conf.default.send_redirects=0

sudo sh -c 'echo "net.ipv4.conf.default.send_redirects=0" >> /etc/sysctl.d/99-stig.conf'
sudo sysctl --system
:
CIS_COMMANDS

setting 1.205 all review 'SLES-15-040370 The SUSE operating system must not send Internet Protocol version 4 (IPv4) Internet Control Message Protocol (ICMP) redirects. (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines' <<'CIS_COMMANDS'
set -e
sudo sysctl -w net.ipv4.conf.all.send_redirects=0

sudo sh -c 'echo "net.ipv4.conf.all.send_redirects=0" >> /etc/sysctl.d/99-stig.conf'
sudo sysctl --system
:
CIS_COMMANDS

setting 1.206 all review 'SLES-15-040380 The SUSE operating system must not be performing Internet Protocol version 4 (IPv4) packet forwarding unless the system is a router. (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; it stops this computer from passing on network traffic, which Docker and virtual machines need' <<'CIS_COMMANDS'
set -e
sudo sysctl -w net.ipv4.ip_forward=0

sudo sh -c 'echo "net.ipv4.ip_forward=0" >> /etc/sysctl.d/99-stig.conf'
sudo sysctl --system
:
CIS_COMMANDS

setting 1.207 all review 'SLES-15-040381 The SUSE operating system must not be performing Internet Protocol version 6 (IPv6) packet forwarding unless the system is a router. (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it stops this computer from passing on network traffic, which Docker and virtual machines need' <<'CIS_COMMANDS'
set -e
sudo sysctl -w net.ipv6.conf.all.forwarding=0

sudo sh -c 'echo "net.ipv6.conf.all.forwarding=0" >> /etc/sysctl.d/99-stig.conf'
sudo sysctl --system
:
CIS_COMMANDS

setting 1.208 all review 'SLES-15-040382 The SUSE operating system must not be performing Internet Protocol version 6 (IPv6) packet forwarding by default unless the system is a router. (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it stops this computer from passing on network traffic, which Docker and virtual machines need' <<'CIS_COMMANDS'
set -e
sudo sysctl -w net.ipv6.conf.default.forwarding=0

sudo sh -c 'echo "net.ipv6.conf.default.forwarding=0" >> /etc/sysctl.d/99-stig.conf'
sudo sysctl --system
:
CIS_COMMANDS

setting 1.210 all review 'SLES-15-040400 All SUSE operating system files and directories must have a valid owner. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
sudo chown <user> <file>
:
CIS_COMMANDS

setting 1.211 all review 'SLES-15-040410 All SUSE operating system files and directories must have a valid group owner. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
sudo chgrp <group> <file>
:
CIS_COMMANDS

setting 1.215 all review 'SLES-15-040450 The SUSE operating system SSH server must be configured to use only FIPS-validated key exchange algorithms. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sudo systemctl restart sshd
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
