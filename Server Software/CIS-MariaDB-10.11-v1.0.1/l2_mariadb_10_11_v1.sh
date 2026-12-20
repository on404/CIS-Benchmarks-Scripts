#!/usr/bin/env bash
# CIS MariaDB 10.11 Benchmark v1.0.1 - Level 2
# Made by cis_repo_builder.py from the commands in the benchmark.
#
#   ./l2_mariadb_10_11_v1.sh                          list the settings, change nothing
#   ./l2_mariadb_10_11_v1.sh --show                   list them with their commands
#   sudo ./l2_mariadb_10_11_v1.sh --apply             run every "ready" setting
#   sudo ./l2_mariadb_10_11_v1.sh --apply --only ID   run one setting, also a "review" one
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
        echo "This script is for MariaDB 10.11, but this computer runs $system $id $version."
        echo "Use the right script, or --force to run it anyway."
        exit 1
    fi
    LOG="$PWD/l2_mariadb_10_11_v1-$(date +%Y%m%d-%H%M%S).log"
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

TOTAL=6; seen=0; LIVE=0; CLEAR=""; COLS=80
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

setting 1.5 all review 'Ensure Interactive Login is Disabled (Automated)' 'it has alternatives or conditions; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
usermod -s /bin/false mysql

usermod -s /sbin/nologin mysql
:
CIS_COMMANDS

setting 1.7 all review 'Ensure MariaDB is Run Under a Sandbox Environment (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; it has a placeholder to fill in; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
sudo systemctl stop <mysqld>.service

sudo groupadd mysql
sudo useradd -r -g mysql -s /bin/false mysql

sudo chown -R mysql:mysql /usr/local/mysql/

sudo systemctl daemon-reload

sudo systemctl start <mariadb>.service

sudo systemctl enable <mariadb>.service
:
CIS_COMMANDS

setting 2.8 all review 'Ensure Socket Peer-Credential Authentication is Used Appropriately (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; it has a placeholder to fill in; a file has to be edited' <<'CIS_COMMANDS'
set -e
mysql -u <user>
:
CIS_COMMANDS

setting 2.11 all review 'Require Client-Side Certificates (X.509) (Automated)' 'it also needs file content or a setting that is not a command; it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
mysql --ssl-ca=ca.pem \
      --ssl-cert=client-cert.pem \
      --ssl-key=client-key.pem
:
CIS_COMMANDS

setting 4.9 all review 'Enable data-at-rest encryption in MariaDB (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
sudo mkdir -p /etc/mysql/encryption && (echo -n "1;" ; openssl rand -hex 32 ) | sudo tee -a  /etc/mysql/encryption/keyfile

sudo openssl rand -hex 128 | sudo tee -a /etc/mysql/encryption/keyfile.key

sudo openssl enc -aes-256-cbc -md sha1 \
   -pass file: /etc/mysql/encryption/keyfile.key \
   -in /etc/mysql/encryption/keyfile \
   -out /etc/mysql/encryption/keyfile.enc

sudo rm /etc/mysql/encryption/keyfile

sudo chown mysql:mysql -R /etc/mysql/encryption
sudo chmod 640 /etc/mysql/encryption/keyfile*

[mariadb]
...
plugin_load_add = file_key_management
file_key_management_filename = /etc/mysql/encryption/keyfile.enc file_key_management_filekey = FILE: /etc/mysql/encryption/keyfile.key
Binary Log Encryption
encrypt_binlog = ON
Redo Log Encryption
innodb_encrypt_log = ON
Encrypting Temporary Files
encrypt_tmp_files = ON
Encrypt Temporary Tables
innodb_encrypt_temporary_tables = ON
# You can configure InnoDB encryption to automatically have all new InnoDB tables automatically encrypted, or specify encrypt per table.
innodb_encrypt_tables = ON
# Uncomment the line below if utilizing MariaDB built with OpenSSL
file_key_management_encryption_algorithm = AES_CTR

sudo systemctl restart mariadb.service
:
CIS_COMMANDS

setting 6.6 all review 'Ensure Binary and Relay Logs are Encrypted (Automated)' 'part of it is file content or output, not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
[mariadb]
...
Binary Log Encryption
encrypt_binlog=ON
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
