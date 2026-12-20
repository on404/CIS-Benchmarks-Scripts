#!/usr/bin/env bash
# CIS PostgreSQL 14 Benchmark v1.3.0 - Level 1
# Made by cis_repo_builder.py from the commands in the benchmark.
#
#   ./l1_postgresql_14_v1.sh                          list the settings, change nothing
#   ./l1_postgresql_14_v1.sh --show                   list them with their commands
#   sudo ./l1_postgresql_14_v1.sh --apply             run every "ready" setting
#   sudo ./l1_postgresql_14_v1.sh --apply --only ID   run one setting, also a "review" one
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
        echo "This script is for PostgreSQL 14, but this computer runs $system $id $version."
        echo "Use the right script, or --force to run it anyway."
        exit 1
    fi
    LOG="$PWD/l1_postgresql_14_v1-$(date +%Y%m%d-%H%M%S).log"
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

TOTAL=23; seen=0; LIVE=0; CLEAR=""; COLS=80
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

setting 1.1 all review 'Ensure packages are obtained from authorized repositories (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
whoami
root
dnf install -y https://download.postgresql.org/pub/repos/yum/reporpms/EL-9-x86_64/pgdg-redhat-repo-latest.noarch.rpm
Last metadata expiration check: 0:01:35 ago on Sun 07 Dec 2025 01:19:37 PM EDT.
[snip]
Installed:
  pgdg-redhat-repo-42.0-63.rhel9PGDG.noarch
Complete!
whoami
root
dnf repolist all | egrep 'enabled$'
pgdg-common                                        PostgreSQL common  enabled pgdg13                                             PostgreSQL 13 for  enabled pgdg14                                             PostgreSQL 14 for  enabled pgdg15                                             PostgreSQL 15 for  enabled pgdg16                                             PostgreSQL 16 for  enabled pgdg17                                             PostgreSQL 17 for  enabled pgdg18                                             PostgreSQL 18 for  enabled rhel-9-for-x86_64-appstream-rpms                   Red Hat Enterprise enabled rhel-9-for-x86_64-baseos-rpms                      Red Hat Enterprise enabled

whoami
root
dnf remove $(rpm -qa|grep postgres)

whoami
root
dnf install -y postgresql14-{server,contrib}
<snip>
Installed:
<snip>
  postgresql14-14.20-1PGDG.rhel9.x86_64        postgresql14-contrib-14.20-1PGDG.rhel9.x86_64
  postgresql14-libs-14.20-1PGDG.rhel9.x86_64   postgresql14-server-14.20-1PGDG.rhel9.x86_64
Complete!
:
CIS_COMMANDS

setting 1.2 all review 'Install only required packages (Manual)' 'CIS marks it as Manual; a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
rpm -q $(dnf search postgresql | cut -d: -f1 | cut -d. -f1) 2>&1 | grep -Ev 'package.*is not installed'

apt purge <pkg>

dnf erase <pkg>
:
CIS_COMMANDS

setting 1.3 all review 'Ensure systemd Service Files Are Enabled (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines; it turns off the graphical desktop' <<'CIS_COMMANDS'
set -e
whoami
root
systemctl enable postgresql-14
Created symlink /etc/systemd/system/multi-user.target.wants/postgresql-14.service → /usr/lib/systemd/system/postgresql-14.service.
systemctl is-enabled postgresql-14.service
enabled
:
CIS_COMMANDS

setting 1.4 all review 'Ensure Data Cluster Initialized Successfully (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines; it restarts the computer or removes data' <<'CIS_COMMANDS'
set -e
whoami
root
PGSETUP_INITDB_OPTIONS="-k" /usr/pgsql-14/bin/postgresql-14-setup initdb Data directory is not empty!

whoami
root
rm -rf ~postgres/14
PGSETUP_INITDB_OPTIONS="-k" /usr/pgsql-14/bin/postgresql-14-setup initdb Initializing database ... OK
:
CIS_COMMANDS

setting 1.5 all review 'Ensure the Latest Security Patches are Applied (Manual)' 'CIS marks it as Manual; a command was rejoined from several lines' <<'CIS_COMMANDS'
set -e
sudo dnf update $(rpm -qa | grep '^postgresql')

sudo apt-get install --only-upgrade $(dpkg-query -W -f '${db:Status-Status} ${Package}\n' 'postgresql*' | awk '$1 != "not-installed" {print $NF}')
:
CIS_COMMANDS

setting 2.1 all review 'Ensure the file permissions mask is correct (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
whoami
postgres
cd ~
ls -ld .{bash_profile,profile,bashrc}
ls: cannot access .profile: No such file or directory
ls: cannot access .bashrc: No such file or directory
-rwx------. 1 postgres postgres 267 Aug 14 12:59 .bash_profile
echo "umask 077" >> .bash_profile
source .bash_profile
umask
0077
:
CIS_COMMANDS

setting 2.2 all review 'Ensure extension directory has appropriate ownership and permissions (Automated)' 'it uses a value that you have to set first' <<'CIS_COMMANDS'
set -e
sudo chown root:root $ext_dir
sudo chmod 0755 $ext_dir
:
CIS_COMMANDS

setting 2.3 all review 'Disable PostgreSQL Command History (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
ln -s /dev/null $HOME/.psql_history

sudo echo 'PSQL_HISTORY=/dev/null' >> /etc/environment
:
CIS_COMMANDS

setting 3.1.3 all review 'Ensure the logging collector is enabled (Automated)' 'part of it is file content or output, not a command; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
whoami
root
systemctl restart postgresql-14
systemctl status postgresql-14|grep 'ago$'
   Active: active (running) since <date>; <count>s ago
:
CIS_COMMANDS

setting 3.2 all review 'Ensure the PostgreSQL Audit Extension (pgAudit) is enabled (Automated)' 'part of it is file content or output, not a command; it also needs file content or a setting that is not a command; it has a placeholder to fill in; it uses a value that you have to set first' <<'CIS_COMMANDS'
set -e
whoami
root
dnf -y install pgaudit16_14
[snip]
Installed:
  pgaudit16_14-1.6.3-1PGDG.rhel9.x86_64
Complete!

vi ${PGDATA}/postgresql.conf

for this example we are logging the ddl and write operations pgaudit.log='ddl,write'

whoami
root
systemctl restart postgresql-14
systemctl status postgresql-14|grep 'ago$'
   Active: active (running) since [date] 10s ago
:
CIS_COMMANDS

setting 4.2 all review 'Ensure sudo is configured correctly (Manual)' 'CIS marks it as Manual; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
echo '%dba ALL=(postgres) PASSWD: ALL' > /etc/sudoers.d/postgres
chmod 600 /etc/sudoers.d/postgres
:
CIS_COMMANDS

setting 4.3 all review 'Ensure excessive administrative privileges are revoked (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command' <<'CIS_COMMANDS'
set -e
whoami
postgres
psql -c "ALTER ROLE appuser NOSUPERUSER;"
ALTER ROLE
psql -c "ALTER ROLE appuser NOCREATEROLE;"
ALTER ROLE
psql -c "ALTER ROLE appuser NOCREATEDB;"
ALTER ROLE
psql -c "ALTER ROLE appuser NOREPLICATION;"
ALTER ROLE
psql -c "ALTER ROLE appuser NOBYPASSRLS;"
ALTER ROLE
psql -c "ALTER ROLE appuser NOINHERIT;"
ALTER ROLE

whoami
postgres
psql -c "\du+ appuser"
          List of roles
Role name |   Attributes   | Description
----------+----------------+-----------
appuser   | No inheritance |
:
CIS_COMMANDS

setting 4.5 all review 'Ensure excessive function privileges are revoked (Automated)' 'part of it is file content or output, not a command; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
whoami
root
sudo -iu postgres
psql -c "ALTER FUNCTION [functionname] SECURITY INVOKER;"
:
CIS_COMMANDS

setting 4.8 all review 'Ensure the set_user extension is installed (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
whoami
root
dnf -y install set_user_14
[snip]
Installed:
  set_user_14-4.1.0-1PGDG.rhel9.x86_64
Complete!

whoami
root
vi ~postgres/14/data/postgresql.conf

systemctl restart postgresql-14
systemctl status postgresql-14|grep 'ago$'
   Active: active (running) since [timestamp]; 1s ago

su - postgres
psql
postgres=# select * from pg_available_extensions where name = 'set_user';
  name   | default_version | installed_version |                  comment ---------+-----------------+-------------------+-----------------------------set_user | 4.1.0           |                   | similar to SET ROLE but with
         |                 |                   | added logging
(1 row)
postgres=# create extension set_user;
CREATE EXTENSION
postgres=# select * from pg_available_extensions where name = 'set_user';
  name   | default_version | installed_version |                  comment ---------+-----------------+-------------------+-----------------------------set_user | 4.1.0           | 4.1.0             | similar to SET ROLE but with
         |                 |                   | added logging
(1 row)

whoami
psql
psql -U doug -d postgres -h 127.0.0.1
postgres=> select set_user('postgres');
ERROR:  switching to superuser not allowed
HINT:  Use 'set_user_u' to escalate.
postgres=> select set_user_u('postgres');
 set_user_u
------------
 OK
(1 row)
postgres=# select current_user, session_user;
 current_user | session_user
--------------+--------------
 postgres     | doug
(1 row)
postgres=# select reset_user();
 reset_user
------------
 OK
(1 row)
postgres=> select current_user, session_user;
 current_user | session_user
--------------+--------------
 doug         | doug
(1 row)

psql
psql: FATAL:  role "postgres" is not permitted to log in
psql -U doug -d postgres -h 127.0.0.1
psql (14.20)
:
CIS_COMMANDS

setting 5.1 all review 'Do Not Specify Passwords in the Command Line (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
psql -u <user> --password
:
CIS_COMMANDS

setting 5.3 all review 'Ensure login via "local" UNIX Domain Socket is configured correctly (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
psql -c "CREATE ROLE user1 WITH LOGIN;"
CREATE ROLE

su - user1
whoami
user1
psql -u user1 -d postgres
postgres=>

TYPE  DATABASE        USER            ADDRESS                 METHOD
local   all             all                                     peer

allow only postgres user logins locally via UNIX socket
TYPE  DATABASE        USER            ADDRESS                 METHOD
local   all             postgres                                peer
allow all local users via UNIX socket
TYPE  DATABASE        USER            ADDRESS                 METHOD
local   all             all                                     peer
allow all local users, via UNIX socket, only if they are connecting to a db named the same as their username
e.g. if user 'bob' is connecting to a db named 'bob'
TYPE  DATABASE        USER                                    METHOD
local   samerole        all                                     peer
allow only local users, via UNIX socket, who are members of the 'rw' role in the db
TYPE  DATABASE        USER            ADDRESS                 METHOD
local   all             +rw                                     peer
:
CIS_COMMANDS

setting 5.4 all review 'Ensure login via "host" TCP/IP Socket is configured correctly (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
TYPE    DATABASE           USER            ADDRESS           METHOD hostssl    all             postgres         0.0.0.0/0          scram-sha-256 hostnossl  all             postgres         0.0.0.0/0          reject

allow 'postgres' user only from 'localhost/loopback' connections
and only if you know the password
(accepts both SSL and non-SSL connections)
TYPE    DATABASE        USER            ADDRESS                 METHOD host      all             postgres        127.0.0.1/32            scram-sha-256
allow users to connect remotely only to the database named after them,
with the correct user password:
(accepts both SSL and non-SSL connections)
TYPE    DATABASE        USER            ADDRESS                 METHOD host      samerole        all             0.0.0.0/0               scram-sha-256
allow only those users who are a member of the 'rw' role to connect
only to the database named after them, with the correct user password:
(accepts both SSL and non-SSL connections)
TYPE    DATABASE        USER            ADDRESS                 METHOD host      samerole        +rw             0.0.0.0/0               scram-sha-256
:
CIS_COMMANDS

setting 5.6 all review 'Ensure Password Complexity is configured (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; it also needs file content or a setting that is not a command; it has a placeholder to fill in; it has alternatives or conditions; it uses a value that you have to set first' <<'CIS_COMMANDS'
set -e
vi ${PGDATA}/postgresql.conf

whoami
root
systemctl restart postgresql-14
systemctl status postgresql-14|grep 'ago$'
   Active: active (running) since [date] 10s ago
:
CIS_COMMANDS

setting 6.7 all review 'Ensure FIPS 140-2 OpenSSL Cryptography Is Used (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines; it restarts the computer or removes data; FIPS mode can stop software and remote connections from working' <<'CIS_COMMANDS'
set -e
fips-mode-setup --enable
Kernel initramdisks are being regenerated. This might take some time. Setting system policy to FIPS
Note: System-wide crypto policies are applied on application start-up.
It is recommended to restart the system for the change of policies
to fully take place.
FIPS mode will be enabled.
Please reboot the system for the setting to take effect.

reboot

fips-mode-setup --check
FIPS mode is enabled.
:
CIS_COMMANDS

setting 6.8 all review 'Ensure TLS is enabled and configured correctly (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in; a file has to be edited' <<'CIS_COMMANDS'
set -e
whoami
postgres
# create new certificate and enter details at prompts
openssl req -new -text -out server.req
Generating a 2048 bit RSA private key
.....................+++ ..................................................................+++ writing new private key to 'privkey.pem'
Enter PEM pass phrase:
Verifying - Enter PEM pass phrase:
-----
You are about to be asked to enter information that will be incorporated into your certificate request.
What you are about to enter is what is called a Distinguished Name or a DN. There are quite a few fields but you can leave some blank
For some fields there will be a default value,
If you enter '.', the field will be left blank.
-----
Country Name (2 letter code) [XX]:US
State or Province Name (full name) []:Ohio
Locality Name (eg, city) [Default City]:Columbus
Organization Name (eg, company) [Default Company Ltd]:Me Inc
Organizational Unit Name (eg, section) []:IT
Common Name (eg, your name or your server's hostname) []:my.me.inc
Email Address []:me@meinc.com
Please enter the following 'extra' attributes
to be sent with your certificate request
A challenge password []:
An optional company name []:
# remove passphrase (required for automatic server start up, if not using `ssl_passphrase_command`)
openssl rsa -in privkey.pem -out server.key && rm privkey.pem
Enter pass phrase for privkey.pem:
writing RSA key
# modify certificate to self signed, generate .key and .crt files
openssl req -x509 -in server.req -text -key server.key -out server.crt
# copy .key and .crt files to appropriate location, here default $PGDATA
cp server.key server.crt $PGDATA
# restrict file mode for server.key
chmod og-rwx server.key

(change requires restart)
ssl = on
force clients to use TLS v1.3 or newer
ssl_min_protocol_version = 'TLSv1.3'
(change requires restart)
ssl_cert_file = 'server.crt'
(change requires restart)
ssl_key_file = 'server.key'
:
CIS_COMMANDS

setting 7.1 all review 'Ensure a replication-only user is created and used for streaming replication (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
note that 'replication' in the 2nd column is required and is a special
keyword, not a real database
hostssl replication     replication_user    0.0.0.0/0         scram-sha-256
:
CIS_COMMANDS

setting 7.3 all review 'Ensure base backups are configured and functional (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command' <<'CIS_COMMANDS'
set -e
whoami
postgres
pg_basebackup --host=name_or_IP_of_master \
--port=5432 \
--username=replication_user \
--pgdata=~postgres/14/data \
--progress --verbose --write-recovery-conf --wal-method=stream
:
CIS_COMMANDS

setting 8.2 all review 'Ensure the backup and restore tool, '\''pgBackRest'\'', is installed and configured (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
whoami
root
dnf -y install https://dl.fedoraproject.org/pub/epel/epel-release-latest-9.noarch.rpm
<snip>
Installed:
  epel-release-9-10.el9.noarch
Complete!
dnf -y install pgbackrest
<snip>
Installed:
  libssh2-1.11.1-1.el9.x86_64                          pgbackrest-2.57.0-4PGDG.rhel9.x86_64
Complete!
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
