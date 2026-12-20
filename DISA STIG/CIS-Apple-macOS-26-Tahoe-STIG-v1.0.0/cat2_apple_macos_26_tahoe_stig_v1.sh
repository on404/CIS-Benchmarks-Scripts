#!/usr/bin/env bash
# CIS Apple macOS 26 Tahoe STIG Benchmark v1.0.0 - STIG category II
# Made by cis_repo_builder.py from the commands in the benchmark.
#
#   ./cat2_apple_macos_26_tahoe_stig_v1.sh                          list the settings, change nothing
#   ./cat2_apple_macos_26_tahoe_stig_v1.sh --show                   list them with their commands
#   sudo ./cat2_apple_macos_26_tahoe_stig_v1.sh --apply             run every "ready" setting
#   sudo ./cat2_apple_macos_26_tahoe_stig_v1.sh --apply --only ID   run one setting, also a "review" one
#
# Other options: --profile server|workstation|master|worker|edge, --skip ID, --force (ignore the system check)
# Read the commands and test on a virtual machine first.

APPLY=0; SHOW=0; FORCE=0; PROFILE=""; ONLY=" "; SKIP=" "
NEED_ROOT=1; WANT_SYSTEM='Darwin'; WANT_ID='macos'; WANT_VERSION='26'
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
        echo "This script is for Apple macOS 26 Tahoe STIG, but this computer runs $system $id $version."
        echo "Use the right script, or --force to run it anyway."
        exit 1
    fi
    LOG="$PWD/cat2_apple_macos_26_tahoe_stig_v1-$(date +%Y%m%d-%H%M%S).log"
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

TOTAL=38; seen=0; LIVE=0; CLEAR=""; COLS=80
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

setting 1.12 all review 'APPL-26-000024 The macOS system must enforce SSH to display a policy banner. (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
include_dir=$(/usr/bin/awk '/^Include/ {print $2}' /etc/ssh/sshd_config | /usr/bin/tr -d '*')
if [[ -z $include_dir ]]; then
/usr/bin/sed -i.bk "1s/.*/Include \/etc\/ssh\/sshd_config.d\/\*/" /etc/ssh/sshd_config
fi
/usr/bin/grep -qxF 'banner /etc/banner' "${include_dir}01-mscp-sshd.conf" || true
2>/dev/null || echo "banner /etc/banner" >> "${include_dir}01-mscp-sshd.conf" for file in $(ls ${include_dir}); do
if [[ "$file" == "100-macos.conf" ]]; then
continue
fi
if [[ "$file" == "01-mscp-sshd.conf" ]]; then
break
fi
/bin/mv ${include_dir}${file} ${include_dir}20-${file}
done
:
CIS_COMMANDS

setting 1.13 all ready 'APPL-26-000030 The macOS system must configure audit log files to not contain access control lists (ACLs). (Automated)' '' <<'CIS_COMMANDS'
set -e
/bin/chmod -RN /var/audit
:
CIS_COMMANDS

setting 1.14 all ready 'APPL-26-000031 The macOS system must configure the audit log folder to not contain access control lists (ACLs). (Automated)' '' <<'CIS_COMMANDS'
set -e
/bin/chmod -N /var/audit
:
CIS_COMMANDS

setting 1.16 all review 'APPL-26-000051 The macOS system must configure SSHD ClientAliveInterval to 900. (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
include_dir=$(/usr/bin/awk '/^Include/ {print $2}' /etc/ssh/sshd_config | /usr/bin/tr -d '*')
if [[ -z $include_dir ]]; then
/usr/bin/sed -i.bk "1s/.*/Include \/etc\/ssh\/sshd_config.d\/\*/" /etc/ssh/sshd_config
fi
/usr/bin/grep -qxF 'clientaliveinterval 900' "${include_dir}01-mscp-sshd.conf" 2>/dev/null || echo "clientaliveinterval 900" >> "${include_dir}01-mscp-sshd.conf" || true
for file in $(ls ${include_dir}); do
if [[ "$file" == "100-macos.conf" ]]; then
continue
fi
if [[ "$file" == "01-mscp-sshd.conf" ]]; then
break
fi
/bin/mv ${include_dir}${file} ${include_dir}20-${file}
done
:
CIS_COMMANDS

setting 1.25 all review 'APPL-26-000110 The macOS system must configure the SSH ServerAliveInterval to 900. (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines' <<'CIS_COMMANDS'
set -e
include_dir=$(/usr/bin/awk '/^Include/ {print $2}' /etc/ssh/ssh_config | /usr/bin/tr -d '*')
ssh_config_string=("ServerAliveInterval 900")
for ssh_config in $ssh_config_string; do
ssh_setting=$(echo $ssh_config | /usr/bin/cut -d " " -f1)
/usr/bin/grep -qEi "^$ssh_setting" "${include_dir}01-mscp-ssh.conf" && /usr/bin/sed -i "" "s/^$ssh_setting.*/${ssh_config}/" "${include_dir}01-mscp-ssh.conf" || echo "$ssh_config" >> "${include_dir}01-mscp-ssh.conf" || true
for u in $(/usr/bin/dscl . list /users shell | /usr/bin/egrep -v '(^_)|(root)|(/usr/bin/false)' | /usr/bin/awk '{print $1}'); do config=$(/usr/bin/sudo -u $u /usr/bin/ssh -Gv . 2>&1)
configfiles=$(echo "$config" | /usr/bin/awk '/Reading configuration data/ {print $NF}'| /usr/bin/tr -d '\r')
configarray=( ${(f)configfiles} )
if ! echo $config | /usr/bin/grep -q -i "$ssh_config" ; then
for c in $configarray; do
if [[ "$c" == "/etc/ssh/crypto.conf" ]]; then
continue
fi
/usr/bin/sudo -u $u /usr/bin/grep -qEi "^$ssh_setting" "$c" && /usr/bin/sed -i "" "s/^$ssh_setting.*/${ssh_config}/I" "$c"
if [[ "$c" =~ ".ssh/config" ]]; then
if /usr/bin/grep -qEi "$ssh_setting" "$c" 2> /dev/null; then
old_file=$(cat ~$u/.ssh/config)
echo "$ssh_config" > ~$u/.ssh/config
echo "$old_file" >> ~$u/.ssh/config
fi
fi
done
fi
done
done
:
CIS_COMMANDS

setting 1.28 all review 'APPL-26-000140 The macOS system must set SSH Active Server Alive Maximum to 0. (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines' <<'CIS_COMMANDS'
set -e
include_dir=$(/usr/bin/awk '/^Include/ {print $2}' /etc/ssh/ssh_config | /usr/bin/tr -d '*')
ssh_config=("ServerAliveCountMax 0")
ssh_setting=$(echo $ssh_config | /usr/bin/cut -d " " -f1)
/usr/bin/grep -qEi "^$ssh_setting" "${include_dir}01-mscp-ssh.conf" && /usr/bin/sed -i "" "s/^$ssh_setting.*/${ssh_config}/" "${include_dir}01-mscp-ssh.conf" || echo "$ssh_config" >> "${include_dir}01-mscp-ssh.conf" || true
for u in $(/usr/bin/dscl . list /users shell | /usr/bin/egrep -v '(^_)|(root)|(/usr/bin/false)' | /usr/bin/awk '{print $1}'); do config=$(/usr/bin/sudo -u $u /usr/bin/ssh -Gv . 2>&1)
configfiles=$(echo "$config" | /usr/bin/awk '/Reading configuration data/ {print $NF}'| /usr/bin/tr -d '\r')
configarray=( ${(f)configfiles} )
if ! echo $config | /usr/bin/grep -q -i "$ssh_config" ; then
for c in $configarray; do
if [[ "$c" == "/etc/ssh/crypto.conf" ]]; then
continue
fi
/usr/bin/sudo -u $u /usr/bin/grep -qEi "^$ssh_setting" "$c" && /usr/bin/sed -i "" "s/^$ssh_setting.*/${ssh_config}/I" "$c"
if [[ "$c" =~ ".ssh/config" ]]; then
if /usr/bin/grep -qEi "$ssh_setting" "$c" 2> /dev/null; then
old_file=$(cat ~$u/.ssh/config)
echo "$ssh_config" > ~$u/.ssh/config
echo "$old_file" >> ~$u/.ssh/config
fi
fi
done
fi
done
:
CIS_COMMANDS

setting 1.31 all ready 'APPL-26-000180 The macOS system must enable the time synchronization daemon. (Automated)' '' <<'CIS_COMMANDS'
set -e
/bin/launchctl load -w /System/Library/LaunchDaemons/com.apple.timed.plist
:
CIS_COMMANDS

setting 1.32 all review 'APPL-26-000190 The macOS system must configure sudo to log events. (Automated)' 'a command was rejoined from several lines; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
/usr/bin/find /etc/sudoers* -type f -exec sed -i '' '/^Defaults[[:blank:]]*\!log_allowed/s/^/# /' '{}' \;
/bin/echo "Defaults log_allowed" >> /etc/sudoers.d/mscp
:
CIS_COMMANDS

setting 1.35 all review 'APPL-26-001003 The macOS system must enable security auditing. (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines' <<'CIS_COMMANDS'
set -e
if [[ ! -e /etc/security/audit_control ]] && [[ -e /etc/security/audit_control.example ]];then
  /bin/cp /etc/security/audit_control.example /etc/security/audit_control
fi
/bin/launchctl enable system/com.apple.auditd
/bin/launchctl bootstrap system /System/Library/LaunchDaemons/com.apple.auditd.plist
/usr/sbin/audit -i
:
CIS_COMMANDS

setting 1.36 all ready 'APPL-26-001012 The macOS system must configure audit log files to be owned by root. (Automated)' '' <<'CIS_COMMANDS'
set -e
/usr/sbin/chown -R root /var/audit/*
:
CIS_COMMANDS

setting 1.37 all ready 'APPL-26-001013 The macOS system must configure audit log folders to be owned by root. (Automated)' '' <<'CIS_COMMANDS'
set -e
/usr/sbin/chown root /var/audit
:
CIS_COMMANDS

setting 1.38 all ready 'APPL-26-001014 The macOS system must configure the audit log files group to wheel. (Automated)' '' <<'CIS_COMMANDS'
set -e
/usr/bin/chgrp -R wheel /var/audit/*
:
CIS_COMMANDS

setting 1.39 all ready 'APPL-26-001015 The macOS system must configure the audit log folders group to wheel. (Automated)' '' <<'CIS_COMMANDS'
set -e
/usr/bin/chgrp wheel /var/audit
:
CIS_COMMANDS

setting 1.40 all ready 'APPL-26-001017 The macOS system must configure audit log folders to mode 700 or less permissive. (Automated)' '' <<'CIS_COMMANDS'
set -e
/bin/chmod 700 /var/audit
:
CIS_COMMANDS

setting 1.41 all ready 'APPL-26-001016 The macOS system must configure audit log files to mode 440 or less permissive. (Automated)' '' <<'CIS_COMMANDS'
set -e
/bin/chmod 440 /var/audit/*
:
CIS_COMMANDS

setting 1.46 all ready 'APPL-26-001024 The macOS system must be configured to audit all failed program execution on the system. (Automated)' '' <<'CIS_COMMANDS'
set -e
/usr/bin/grep -qE "^flags.*-ex" /etc/security/audit_control || /usr/bin/sed -i.bak '/^flags/ s/$/,-ex/' /etc/security/audit_control; /usr/sbin/audit -s || true
:
CIS_COMMANDS

setting 1.48 all review 'APPL-26-001030 The macOS system must configure audit capacity warning. (Automated)' 'a command was rejoined from several lines' <<'CIS_COMMANDS'
set -e
/usr/bin/sed -i.bak 's/.*minfree.*/minfree:25/' /etc/security/audit_control; /usr/sbin/audit -s
:
CIS_COMMANDS

setting 1.49 all review 'APPL-26-001031 The macOS system must configure audit failure notification. (Automated)' 'a command was rejoined from several lines' <<'CIS_COMMANDS'
set -e
/usr/bin/sed -i.bak 's/logger -p/logger -s -p/' /etc/security/audit_warn; /usr/sbin/audit -s
:
CIS_COMMANDS

setting 1.53 all ready 'APPL-26-001110 The macOS system must configure audit_control group to wheel. (Automated)' '' <<'CIS_COMMANDS'
set -e
/usr/bin/chgrp wheel /etc/security/audit_control
:
CIS_COMMANDS

setting 1.54 all ready 'APPL-26-001120 The macOS system must configure audit_control owner to root. (Automated)' '' <<'CIS_COMMANDS'
set -e
/usr/sbin/chown root /etc/security/audit_control
:
CIS_COMMANDS

setting 1.55 all ready 'APPL-26-001130 The macOS system must configure audit_control owner to mode 440 or less permissive. (Automated)' '' <<'CIS_COMMANDS'
set -e
/bin/chmod 440 /etc/security/audit_control
:
CIS_COMMANDS

setting 1.56 all ready 'APPL-26-001140 The macOS system must configure audit_control to not contain access control lists (ACLs). (Automated)' '' <<'CIS_COMMANDS'
set -e
/bin/chmod -N /etc/security/audit_control
:
CIS_COMMANDS

setting 1.58 all ready 'APPL-26-002001 The macOS system must disable Server Message Block (SMB) sharing. (Automated)' '' <<'CIS_COMMANDS'
set -e
/bin/launchctl disable system/com.apple.smbd
:
CIS_COMMANDS

setting 1.59 all review 'APPL-26-002003 The macOS system must disable Network File System (NFS) service. (Automated)' 'part of it is file content or output, not a command; it restarts the computer or removes data' <<'CIS_COMMANDS'
set -e
/bin/launchctl disable system/com.apple.nfsd
/bin/rm -rf /etc/exports
:
CIS_COMMANDS

setting 1.62 all ready 'APPL-26-002006 The macOS system must disable Unix-to-Unix Copy Protocol (UUCP) service. (Automated)' '' <<'CIS_COMMANDS'
set -e
/bin/launchctl bootout system/com.apple.uucp || true
/bin/launchctl disable system/com.apple.uucp
:
CIS_COMMANDS

setting 1.64 all ready 'APPL-26-002008 The macOS system must disable the built-in web server. (Automated)' '' <<'CIS_COMMANDS'
set -e
/usr/sbin/apachectl stop 2>/dev/null || true
/bin/launchctl disable system/org.apache.httpd
:
CIS_COMMANDS

setting 1.75 all review 'APPL-26-002022 The macOS system must disable Remote Apple Events. (Automated)' 'part of it is file content or output, not a command' <<'CIS_COMMANDS'
set -e
/usr/sbin/systemsetup -setremoteappleevents off
/bin/launchctl disable system/com.apple.AEServer
:
CIS_COMMANDS

setting 1.87 all review 'APPL-26-002050 The macOS system must disable Screen Sharing and Apple Remote Desktop. (Automated)' 'it can cut off remote access' <<'CIS_COMMANDS'
set -e
/bin/launchctl bootout system/com.apple.screensharing || true
/bin/launchctl disable system/com.apple.screensharing
:
CIS_COMMANDS

setting 1.95 all review 'APPL-26-002068 The macOS system must secure users'\'' home folders. (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines; the next step depends on what the command shows' <<'CIS_COMMANDS'
set -e
IFS=$'\n'
for userDirs in $( /usr/bin/find /System/Volumes/Data/Users -mindepth 1 -maxdepth 1 -type d ! \( -perm 700 -o -perm 711 \) | /usr/bin/grep -v "Shared" | /usr/bin/grep -v "Guest" ); do
/bin/chmod og-rwx "$userDirs"
done
unset IFS
:
CIS_COMMANDS

setting 1.125 all review 'APPL-26-003050 The macOS system must enforce multifactor authentication for login. (Automated)' 'part of it is file content or output, not a command; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
/bin/cat > /etc/pam.d/login << LOGIN_END
login: auth account password session
auth        sufficient    pam_smartcard.so
auth        optional      pam_krb5.so use_kcminit
auth        optional      pam_ntlm.so try_first_pass
auth        optional      pam_mount.so try_first_pass
auth        required      pam_opendirectory.so try_first_pass
auth        required      pam_deny.so
account     required      pam_nologin.so
account     required      pam_opendirectory.so
password    required      pam_opendirectory.so
session     required      pam_launchd.so
session     required      pam_uwtmp.so
session     optional      pam_mount.so
LOGIN_END
/bin/chmod 644 /etc/pam.d/login
/usr/sbin/chown root:wheel /etc/pam.d/login
:
CIS_COMMANDS

setting 1.126 all review 'APPL-26-003051 The macOS system must enforce multifactor authentication for the su command. (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
/bin/cat > /etc/pam.d/su << SU_END
su: auth account password session
auth        sufficient    pam_smartcard.so
auth        required      pam_rootok.so
auth        required      pam_group.so no_warn group=admin,wheel ruser root_only fail_safe
account     required      pam_permit.so
account     required      pam_opendirectory.so no_check_shell
password    required      pam_opendirectory.so
session     required      pam_launchd.so
SU_END
# Fix new file ownership and permissions
/bin/chmod 644 /etc/pam.d/su
/usr/sbin/chown root:wheel /etc/pam.d/su
:
CIS_COMMANDS

setting 1.127 all review 'APPL-26-003052 The macOS system must enforce multifactor authentication for privilege escalation through the sudo command. (Automated)' 'part of it is file content or output, not a command; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
/bin/cat > /etc/pam.d/sudo << SUDO_END
sudo: auth account password session
auth        sufficient    pam_smartcard.so
auth        required      pam_opendirectory.so
auth        required      pam_deny.so
account     required      pam_permit.so
password    required      pam_deny.so
session     required      pam_permit.so
SUDO_END
/bin/chmod 444 /etc/pam.d/sudo
/usr/sbin/chown root:wheel /etc/pam.d/sudo
:
CIS_COMMANDS

setting 1.131 all review 'APPL-26-004001 The macOS system must configure Apple System Log (ASL) files owned by root and group to wheel. (Automated)' 'a command was rejoined from several lines' <<'CIS_COMMANDS'
set -e
/usr/sbin/chown root:wheel $(/usr/bin/stat -f '%Su:%Sg:%N' $(/usr/bin/grep -e '^>' /etc/asl.conf /etc/asl/* | /usr/bin/awk '{ print $2 }') 2> /dev/null | /usr/bin/awk '!/^root:wheel:/{print $1}' | /usr/bin/awk -F":" '!/^root:wheel:/{print $3}')
:
CIS_COMMANDS

setting 1.132 all review 'APPL-26-004002 The macOS system must configure Apple System Log (ASL) files to mode 640 or less permissive. (Automated)' 'a command was rejoined from several lines' <<'CIS_COMMANDS'
set -e
/bin/chmod 640 $(/usr/bin/stat -f '%A:%N' $(/usr/bin/grep -e '^>' /etc/asl.conf /etc/asl/* | /usr/bin/awk '{ print $2 }') 2> /dev/null | /usr/bin/awk -F":" '!/640/{print $2}')
:
CIS_COMMANDS

setting 1.133 all review 'APPL-26-004022 The macOS system must require users to reauthenticate for privilege escalation when using the "sudo" command. (Automated)' 'a command was rejoined from several lines; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
/usr/bin/find /etc/sudoers* -type f -exec sed -i '' '/timestamp_timeout/d' '{}' \;
/bin/echo "Defaults timestamp_timeout=0" >> /etc/sudoers.d/mscp
:
CIS_COMMANDS

setting 1.134 all review 'APPL-26-004030 The macOS system must configure system log files owned by root and group to wheel. (Automated)' 'a command was rejoined from several lines' <<'CIS_COMMANDS'
set -e
/usr/sbin/chown root:wheel $(/usr/bin/stat -f '%Su:%Sg:%N' $(/usr/bin/grep -v '^#' /etc/newsyslog.conf | /usr/bin/awk '{ print $1 }') 2> /dev/null | /usr/bin/awk -F":" '!/^root:wheel:/{print $3}')
:
CIS_COMMANDS

setting 1.135 all review 'APPL-26-004040 The macOS system must configure system log files to mode 640 or less permissive. (Automated)' 'a command was rejoined from several lines' <<'CIS_COMMANDS'
set -e
/bin/chmod 640 $(/usr/bin/stat -f '%A:%N' $(/usr/bin/grep -v '^#' /etc/newsyslog.conf | /usr/bin/awk '{ print $1 }') 2> /dev/null | /usr/bin/awk '!/640/{print $1}' | awk -F":" '!/640/{print $2}')
:
CIS_COMMANDS

setting 1.137 all review 'APPL-26-004060 The macOS system must configure sudoers timestamp type. (Automated)' 'a command was rejoined from several lines; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
/usr/bin/find /etc/sudoers* -type f -exec sed -i '' '/timestamp_type/d; /!tty_tickets/d' '{}' \;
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
