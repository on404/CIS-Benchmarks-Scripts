#!/usr/bin/env bash
# CIS Oracle MySQL Enterprise Edition 8.4 Benchmark v1.1.0 - Level 1
# Made by cis_repo_builder.py from the commands in the benchmark.
#
#   ./l1_oracle_mysql_enterprise_edition_8_4_v1.sh                          list the settings, change nothing
#   ./l1_oracle_mysql_enterprise_edition_8_4_v1.sh --show                   list them with their commands
#   sudo ./l1_oracle_mysql_enterprise_edition_8_4_v1.sh --apply             run every "ready" setting
#   sudo ./l1_oracle_mysql_enterprise_edition_8_4_v1.sh --apply --only ID   run one setting, also a "review" one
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
        echo "This script is for Oracle MySQL Enterprise Edition 8.4, but this computer runs $system $id $version."
        echo "Use the right script, or --force to run it anyway."
        exit 1
    fi
    LOG="$PWD/l1_oracle_mysql_enterprise_edition_8_4_v1-$(date +%Y%m%d-%H%M%S).log"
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

TOTAL=15; seen=0; LIVE=0; CLEAR=""; COLS=80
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

setting 1.1 all review 'Place Databases on Non-System Partitions (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
service mysql start

# Allow data dir access
/var/lib/mysql/ r,
/var/lib/mysql/** rwk,

# Allow data dir access
/media/mysql/ r,
/media/mysql/** rwk,
:
CIS_COMMANDS

setting 1.2 all ready 'Use Dedicated Least Privileged Account for MySQL Daemon/Service (Automated)' '' <<'CIS_COMMANDS'
set -e
/usr/sbin/groupadd -g 27 -o -r mysql >/dev/null 2>&1 || :
/usr/sbin/useradd -M -N -g mysql -o -r -d /var/lib/mysql -s /bin/false \
    -c "MySQL Server" -u 27 mysql >/dev/null 2>&1 || :
:
CIS_COMMANDS

setting 2.1.4 all review 'The Backups Should be Properly Secured (Manual)' 'CIS marks it as Manual; a command was rejoined from several lines; it uses an example user name; it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
mysqlbackup --defaults-file=/home/dbadmin/my.cnf --backup-image=/home/admin/backups/my.mbi \
  --backup-dir=/home/admin/backup-tmp --encrypt-password backup-to-image
:
CIS_COMMANDS

setting 2.19 all review 'Ensure FIPS 140-2 OpenSSL Cryptography Is Used (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; it also needs file content or a setting that is not a command; it restarts the computer or removes data; FIPS mode can stop software and remote connections from working' <<'CIS_COMMANDS'
set -e
fips-mode-setup –enable
You must reboot the system for the setting to take effect.
FIPS mode will be enabled.
Please reboot the system for the setting to take effect.

fips-mode-setup --check
FIPS mode is enabled.
:
CIS_COMMANDS

setting 3.1 all review 'Ensure '\''datadir'\'' Has Appropriate Permissions (Automated)' 'it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
chmod 750 <datadir>
chown mysql:mysql <datadir>
:
CIS_COMMANDS

setting 3.2 all review 'Ensure '\''log_bin_basename'\'' Files Have Appropriate Permissions (Automated)' 'it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
chmod 660 <log file>
chown mysql:mysql <log file>
:
CIS_COMMANDS

setting 3.3 all review 'Ensure '\''log_error'\'' Has Appropriate Permissions (Automated)' 'it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
chmod 600 <log file>
chown mysql:mysql <log file>
:
CIS_COMMANDS

setting 3.4 all review 'Ensure '\''slow_query_log'\'' Has Appropriate Permissions (Automated)' 'it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
chmod 660 <log file>
chown mysql:mysql <log file>
:
CIS_COMMANDS

setting 3.5 all review 'Ensure '\''relay_log_basename'\'' Files Have Appropriate Permissions (Automated)' 'it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
chmod 660 <log file>
chown mysql:mysql <log file>
:
CIS_COMMANDS

setting 3.6 all review 'Ensure '\''general_log_file'\'' Has Appropriate Permissions (Automated)' 'it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
chmod 600 <general_log_file>
chown mysql:mysql <general_log_file>
:
CIS_COMMANDS

setting 3.7 all review 'Ensure SSL Key Files Have Appropriate Permissions (Automated)' 'it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
chown mysql:mysql <ssl_file>
chmod 400 <ssl_file>
:
CIS_COMMANDS

setting 3.8 all review 'Ensure Plugin Directory Has Appropriate Permissions (Automated)' 'it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
chmod 550 <plugin_dir Value> #(or use 554)
chown mysql:mysql <plugin_dir Value>
:
CIS_COMMANDS

setting 3.9 all review 'Ensure '\''audit_log_file'\'' Has Appropriate Permissions (Automated)' 'it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
chmod 660 <audit_log_file>
chown mysql:mysql <audit_log_file>
:
CIS_COMMANDS

setting 3.10 all review 'Secure MySQL Keyring (Automated)' 'it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
chmod 750 <keyring file>
chown mysql:mysql <keyring file>
:
CIS_COMMANDS

setting 4.4 all review 'Harden Usage for '\''local_infile'\'' on MySQL Clients (Automated)' 'a command was rejoined from several lines; it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
mysql --local-infile=0 --load-data-local-dir=/my/local/data

mysql --local-infile=0 --load-data-local-dir=/my/local/data --ssl-mode=VERIFY_IDENTITY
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
