#!/usr/bin/env bash
# CIS Tencent TDSQL 10.3.22 Benchmark v1.0.0 - Level 1
# Made by cis_repo_builder.py from the commands in the benchmark.
#
#   ./l1_tencent_tdsql_10_3_22_v1.sh                          list the settings, change nothing
#   ./l1_tencent_tdsql_10_3_22_v1.sh --show                   list them with their commands
#   sudo ./l1_tencent_tdsql_10_3_22_v1.sh --apply             run every "ready" setting
#   sudo ./l1_tencent_tdsql_10_3_22_v1.sh --apply --only ID   run one setting, also a "review" one
#
# Other options: --profile server|workstation|master|worker|edge, --skip ID, --force (ignore the system check)
# Read the commands and test on a virtual machine first.

APPLY=0; SHOW=0; FORCE=0; PROFILE=""; ONLY=" "; SKIP=" "
NEED_ROOT=1; WANT_SYSTEM=''; WANT_ID=''; WANT_VERSION=''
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
        echo "This script is for Tencent TDSQL 10.3.22, but this computer runs $system $id $version."
        echo "Use the right script, or --force to run it anyway."
        exit 1
    fi
    LOG="$PWD/l1_tencent_tdsql_10_3_22_v1-$(date +%Y%m%d-%H%M%S).log"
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

TOTAL=20; seen=0; LIVE=0; CLEAR=""; COLS=80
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

setting 1.1 all review 'Ensure the TDSQL Database Is Placed on a Non-System Partition (Automated)' 'part of it is file content or output, not a command; it also needs file content or a setting that is not a command; it restarts the computer or removes data; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
# Create a dedicated partition
mkfs.xfs /dev/sdX1
mkdir -p /data/tdsql
mount /dev/sdX1 /data/tdsql
echo '/dev/sdX1 /data/tdsql xfs defaults,nodev 0 2' >> /etc/fstab
:
CIS_COMMANDS

setting 1.2 all review 'Ensure a Dedicated Least-Privilege Account Is Used for TDSQL Processes (Automated)' 'it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
# Create a dedicated system user
groupadd -r tdsql
useradd -r -g tdsql -s /sbin/nologin -d /data/tdsql tdsql
# Set ownership
chown -R tdsql:tdsql /data/tdsql/
chown -R tdsql:tdsql /path/to/tdsql_install/
# Update scheduler.xml to use the dedicated user instead of root
<oc_tool ... user="tdsql" ... />
:
CIS_COMMANDS

setting 1.3 all review 'Ensure Interactive Login Is Disabled for TDSQL Service Accounts (Automated)' 'a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
usermod -s /sbin/nologin tdsql
usermod -s /sbin/nologin mysql
:
CIS_COMMANDS

setting 1.4 all review 'Ensure MYSQL_PWD and Sensitive Environment Variables Are Not Used (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines' <<'CIS_COMMANDS'
set -e
# Remove from shell profiles
sed -i '/MYSQL_PWD/d' /etc/profile /etc/bashrc ~/.bashrc ~/.bash_profile
2>/dev/null || true
unset MYSQL_PWD
# Ensure any temporary key scripts used for installation/build exist only on the installation
media and not on production runtime nodes
:
CIS_COMMANDS

setting 1.5 all review 'Ensure Passwords Are Not Passed via the Command Line (Automated)' 'part of it is file content or output, not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
# Use an option file
cat > ~/.my.cnf << 'EOF'
[client]
user=admin
password=secure_password
EOF
chmod 600 ~/.my.cnf
:
CIS_COMMANDS

setting 1.6 all ready 'Ensure Operating System Patches Are Up to Date (Automated)' '' <<'CIS_COMMANDS'
set -e
RHEL/CentOS
yum update --security -y
Ubuntu/Debian
apt update && apt upgrade -y
:
CIS_COMMANDS

setting 2.6 all review 'Ensure Default Configuration Passwords Have Been Changed (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
Option A: crypt_tool (older versions, based on the installation key)
cd /path/to/tdsql/bin
Encrypt: pass the cluster encryption key + plaintext password
./crypt_tool -e "<encrypt_key>" "<plain_password>"
# Decrypt to verify
./crypt_tool -d "<cipher_text>" "<encrypt_key>"
Option B: tdsql_encrypt (newer versions, based on EncryptUtil / cluster_identify)
./tdsql_encrypt -e "<cluster_identify_key>" "<plain_password>"
# Decrypt to verify
./tdsql_encrypt -d "<cipher_text>" "<cluster_identify_key>"
:
CIS_COMMANDS

setting 2.7 all review 'Ensure Sensitive Configuration Data Is Encrypted (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
# Use crypt_tool or tdsql_encrypt (see section 2.6 for details) /path/to/tdsql/bin/crypt_tool -e "<cluster_master_key>" "<plain_password>"
# Or newer versions:
/path/to/tdsql/bin/tdsql_encrypt -e "<cluster_identify_key>" "<plain_password>"
# Put the resulting ciphertext into the password field of scheduler.xml/oss.json
:
CIS_COMMANDS

setting 3.1 all review 'Ensure Correct Permissions on TDSQL Data Directories (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
chmod 750 /path/to/tdsql/data/
chown tdsql:tdsql /path/to/tdsql/data/
find /data/tdsql/data/ -type d -exec chmod 750 {} \;
find /data/tdsql/data/ -type f -exec chmod 640 {} \;
:
CIS_COMMANDS

setting 3.2 all review 'Ensure Correct Permissions on TDSQL Log Directories (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
chmod 750 /path/to/tdsql/log/
chown -R tdsql:tdsql /path/to/tdsql/log/
find /path/to/tdsql/log/ -type f -exec chmod 640 {} \;
find /path/to/tdsql/log/ -type d -exec chmod 750 {} \;
:
CIS_COMMANDS

setting 3.3 all review 'Ensure Correct Permissions on TDSQL Configuration Files (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
chmod 750 /path/to/tdsql/conf/
chown tdsql:tdsql /path/to/tdsql/conf/
chmod 640 /path/to/tdsql/conf/*.xml
chmod 640 /path/to/tdsql/conf/*.json
chown tdsql:tdsql /path/to/tdsql/conf/*
:
CIS_COMMANDS

setting 3.4 all review 'Ensure Correct Permissions on SSL/TLS Certificate Files (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
# Private keys
chmod 600 /path/to/tdsql/boot/ca.key
chmod 600 /path/to/tdsql/boot/ca-key.pem
chown tdsql:tdsql /path/to/tdsql/boot/ca.key /path/to/tdsql/boot/ca-key.pem
# Certificate files
chmod 644 /path/to/tdsql/boot/ca.crt
chmod 644 /path/to/tdsql/boot/ca-cert.pem
# Instance certificates
find /data/tdsql/ -name '*-key.pem' -exec chmod 600 {} \;
find /data/tdsql/ -name '*-cert.pem' -exec chmod 644 {} \;
:
CIS_COMMANDS

setting 3.5 all review 'Ensure Correct Permissions on the TDSQL Binary Directory (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
chmod 750 /path/to/tdsql/bin/
chown root:tdsql /path/to/tdsql/bin/
chmod 750 /path/to/tdsql/bin/*
chown root:tdsql /path/to/tdsql/bin/*
:
CIS_COMMANDS

setting 3.6 all review 'Ensure Correct Permissions on the TDSQL Boot Directory (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
chmod 750 /path/to/tdsql/boot/
chown -R tdsql:tdsql /path/to/tdsql/boot/
chmod 600 /path/to/tdsql/boot/ca.key
chmod 600 /path/to/tdsql/boot/ca-key.pem
find /path/to/tdsql/boot/ -name '*.py' -exec chmod 640 {} \;
find /path/to/tdsql/boot/ -name '*.pyc' -exec chmod 640 {} \;
:
CIS_COMMANDS

setting 3.7 all review 'Ensure Correct Permissions on Backup Directories (Automated)' 'it uses an example user name' <<'CIS_COMMANDS'
set -e
chmod 750 /tdsqlbackup/
chown tdsql:tdsql /tdsqlbackup/
chmod 750 /data/home/zkback/
chown tdsql:tdsql /data/home/zkback/
find /tdsqlbackup/ -type f -exec chmod 640 {} \;
find /tdsqlbackup/ -type d -exec chmod 750 {} \;
:
CIS_COMMANDS

setting 3.8 all ready 'Ensure Correct Permissions on MySQL Tablespace Files (Automated)' '' <<'CIS_COMMANDS'
set -e
find /data/tdsql/data/ -name '*.ibd' -exec chmod 640 {} \;
find /data/tdsql/data/ -name 'ibdata*' -exec chmod 640 {} \;
find /data/tdsql/data/ -name 'ib_logfile*' -exec chmod 640 {} \;
find /data/tdsql/data/ -name '*.ibd' -exec chown mysql:mysql {} \;
:
CIS_COMMANDS

setting 3.9 all ready 'Ensure Correct Permissions on MySQL Binary Log Files (Automated)' '' <<'CIS_COMMANDS'
set -e
find /data/tdsql/ -name 'binlog.*' -exec chmod 640 {} \;
find /data/tdsql/ -name 'mysql-bin.*' -exec chmod 640 {} \;
find /data/tdsql/ -name 'relay-log.*' -exec chmod 640 {} \;
:
CIS_COMMANDS

setting 3.10 all ready 'Ensure Correct Permissions on MySQL Slow Query Log Files (Automated)' '' <<'CIS_COMMANDS'
set -e
find /data/tdsql/ -name '*slow*' -exec chmod 640 {} \;
find /data/tdsql/ -name '*slow*' -exec chown mysql:mysql {} \;
:
CIS_COMMANDS

setting 3.11 all ready 'Ensure Correct Permissions on MySQL Error Log Files (Automated)' '' <<'CIS_COMMANDS'
set -e
find /data/tdsql/ -name '*error*' -name '*.log' -exec chmod 640 {} \;
find /data/tdsql/ -name '*error*' -name '*.log' -exec chown mysql:mysql {} \;
:
CIS_COMMANDS

setting 12.2 all review 'Ensure Manager Database Credentials Are Encrypted (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
# Encrypt with the cluster master key (see section 2.6 for tool details) /path/to/tdsql/bin/crypt_tool -e "<cluster_master_key>" "<plain_password>"
# Put the resulting ciphertext into the manager_db.password field of scheduler.xml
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
