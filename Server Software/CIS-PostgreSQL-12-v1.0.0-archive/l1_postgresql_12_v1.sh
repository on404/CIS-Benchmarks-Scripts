#!/usr/bin/env bash
# CIS PostgreSQL 12 Benchmark v1.0.0 (archived) - Level 1
# Made by cis_repo_builder.py from the commands in the benchmark.
#
#   ./l1_postgresql_12_v1.sh                          list the settings, change nothing
#   ./l1_postgresql_12_v1.sh --show                   list them with their commands
#   sudo ./l1_postgresql_12_v1.sh --apply             run every "ready" setting
#   sudo ./l1_postgresql_12_v1.sh --apply --only ID   run one setting, also a "review" one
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
        echo "This script is for PostgreSQL 12, but this computer runs $system $id $version."
        echo "Use the right script, or --force to run it anyway."
        exit 1
    fi
    LOG="$PWD/l1_postgresql_12_v1-$(date +%Y%m%d-%H%M%S).log"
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

TOTAL=21; seen=0; LIVE=0; CLEAR=""; COLS=80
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

setting 1.1 all review 'Ensure packages are obtained from authorized repositories (Not Scored)' 'CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
whoami
root
dnf install -y https://download.postgresql.org/pub/repos/yum/reporpms/EL-8-x86_64/pgdg-redhat-repo-latest.noarch.rpm
Last metadata expiration check: 0:01:35 ago on Fri 04 Oct 2019 01:19:37 PM EDT.
[snip]
Installed:
  pgdg-redhat-repo-42.0-5.noarch
Complete!
dnf -qy module disable postgresql
#

whoami
root
dnf repolist all | grep enabled:
AppStream                     CentOS-8 - AppStream                enabled: 4,928
BaseOS                        CentOS-8 - Base                     enabled: 2,713
extras                        CentOS-8 - Extras                   enabled:
3
pgdg10                        PostgreSQL 10 for RHEL/CentOS 8 - x enabled: 504
pgdg11                        PostgreSQL 11 for RHEL/CentOS 8 - x enabled: 526
pgdg12                        PostgreSQL 12 for RHEL/CentOS 8 - x enabled: 377
pgdg94                        PostgreSQL 9.4 for RHEL/CentOS 8 -  enabled: 184
pgdg95                        PostgreSQL 9.5 for RHEL/CentOS 8 -  enabled: 322
pgdg96                        PostgreSQL 9.6 for RHEL/CentOS 8 -  enabled: 482
:
CIS_COMMANDS

setting 1.2 all review 'Ensure Installation of Binary Packages (Not Scored)' 'CIS marks it as Manual; part of it is file content or output, not a command; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
whoami
root
dnf remove $(rpm -qa|grep postgres)
:
CIS_COMMANDS

setting 1.3 all review 'Ensure Installation of Community Packages (Not Scored)' 'CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
whoami
root
dnf install -y https://download.postgresql.org/pub/repos/yum/reporpms/EL-8-x86_64/pgdg-redhat-repo-latest.noarch.rpm
Last metadata expiration check: 0:01:35 ago on Fri 04 Oct 2019 01:19:37 PM EDT.
[snip]
Installed:
  pgdg-redhat-repo-42.0-5.noarch
Complete!
dnf -qy module disable postgresql
#

cd /etc/yum.repos.d
for i in AppStream Base Extras
do
echo 'exclude=postgresql*' >> CentOS-$i.repo
done

whoami
root
dnf -y groupinstall 'PostgreSQL Database Server 12 PGDG'
Dependencies resolved.
[snip]
Installed:
  postgresql12-12.0-1PGDG.rhel8.x86_64
  postgresql12-contrib-12.0-1PGDG.rhel8.x86_64
  postgresql12-libs-12.0-1PGDG.rhel8.x86_64
  postgresql12-server-12.0-1PGDG.rhel8.x86_64
  python2-2.7.15-22.module_el8.0.0+32+017b2cba.x86_64
  python2-libs-2.7.15-22.module_el8.0.0+32+017b2cba.x86_64
  python2-pip-9.0.3-13.module_el8.0.0+32+017b2cba.noarch
  python2-setuptools-39.0.1-11.module_el8.0.0+32+017b2cba.noarch
  libicu-60.2-7.el8.x86_64
  libxslt-1.1.32-3.el8.x86_64
Complete!
:
CIS_COMMANDS

setting 1.4 all review 'Ensure systemd Service Files Are Enabled (Scored)' 'part of it is file content or output, not a command; a command was rejoined from several lines; it turns off the graphical desktop' <<'CIS_COMMANDS'
set -e
whoami
root
systemctl enable postgresql-12
Created symlink /etc/systemd/system/multi-user.target.wants/postgresql-12.service → /usr/lib/systemd/system/postgresql-12.service.
systemctl list-dependencies multi-user.target | grep -i postgres
● ├─postgresql-12.service
#
:
CIS_COMMANDS

setting 1.5 all review 'Ensure Data Cluster Initialized Successfully (Scored)' 'part of it is file content or output, not a command; a command was rejoined from several lines; it restarts the computer or removes data' <<'CIS_COMMANDS'
set -e
whoami
root
PGSETUP_INITDB_OPTIONS="-k" /usr/pgsql-12/bin/postgresql-12-setup initdb Data directory is not empty!

whoami
root
rm -rf ~postgres/12
PGSETUP_INITDB_OPTIONS="-k" /usr/pgsql-12/bin/postgresql-12-setup initdb Initializing database ... OK
:
CIS_COMMANDS

setting 2.1 all review 'Ensure the file permissions mask is correct (Scored)' 'part of it is file content or output, not a command; a file has to be edited' <<'CIS_COMMANDS'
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

setting 2.2 all review 'Ensure the PostgreSQL pg_wheel group membership is correct (Scored)' 'part of it is file content or output, not a command' <<'CIS_COMMANDS'
set -e
whoami
root
groupadd pg_wheel && getent group pg_wheel
pg_wheel:x:502:

whoami
root
gpasswd -a postgres pg_wheel
Adding user postgres to group pg_wheel
# verify membership
awk -F':' '/pg_wheel/{print $4}' /etc/group
postgres

whoami
root
gpasswd -d pg_wheel postgres
Removing user postgres from group pg_wheel
# verify the user was removed
awk -F':' '/pg_wheel/{print $4}' /etc/group
$
:
CIS_COMMANDS

setting 3.1.3 all review 'Ensure the logging collector is enabled (Scored)' 'part of it is file content or output, not a command; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
whoami
root
systemctl restart postgresql-12
systemctl status postgresql-12|grep 'ago$'
   Active: active (running) since <date>; 1s ago
:
CIS_COMMANDS

setting 3.2 all review 'Ensure the PostgreSQL Audit Extension (pgAudit) is enabled (Scored)' 'part of it is file content or output, not a command; a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in; it uses a value that you have to set first' <<'CIS_COMMANDS'
set -e
whoami
root
[root@centos7 ~]# dnf -y install pgaudit14_12
Last metadata expiration check: 0:09:08 ago on Mon 28 Oct 2019 11:23:30 AM EDT.
Dependencies resolved.
[snip]
Installed:
  pgaudit14_12-1.4.0-1.rhel8.x86_64
Complete!

vi ${PGDATA}/postgresql.conf

for this example we are logging the ddl and write operations pgaudit.log='ddl,write'

whoami
root
systemctl restart postgresql-12
systemctl status postgresql-12|grep 'ago$'
   Active: active (running) since [date] 10s ago
#
:
CIS_COMMANDS

setting 4.1 all review 'Ensure sudo is configured correctly (Scored)' 'a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
echo '%pg_wheel ALL= /bin/su - postgres' > /etc/sudoers.d/postgres
chmod 600 /etc/sudoers.d/postgres
:
CIS_COMMANDS

setting 4.2 all review 'Ensure excessive administrative privileges are revoked (Scored)' 'part of it is file content or output, not a command' <<'CIS_COMMANDS'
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
psql -c "\du appuser"
          List of roles
Role name | Attributes | Member of
----------+------------+-----------
appuser   |            | {}
:
CIS_COMMANDS

setting 4.3 all review 'Ensure excessive function privileges are revoked (Scored)' 'part of it is file content or output, not a command; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
whoami
root
sudo su - postgres
psql -c "ALTER FUNCTION [functionname] SECURITY INVOKER;"
:
CIS_COMMANDS

setting 4.5 all review 'Use pg_permission extension to audit object permissions (Not Scored)' 'CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in; the next step depends on what the command shows' <<'CIS_COMMANDS'
set -e
whoami
root
dnf -y install postgresql11-devel
Last metadata expiration check: 1:28:07 ago on Mon 28 Oct 2019 11:23:30 AM EDT.
Dependencies resolved.
[snip]
Installed:
  postgresql12-devel-12.0-1PGDG.rhel8.x86_64                     libicu-devel-60.2-7.el8.x86_64
Complete!
curl -L -o pg_permission_1.1.tgz https://github.com/cybertec-postgresql/pg_permission/archive/REL_1_1.tar.gz
tar xf pg_permission_1.1.tgz
cd pg_permission-REL_1_1/
which pg_config
/usr/bin/which: no pg_config in (various paths here)
export PATH=/usr/pgsql-12/bin:$PATH
which pg_config
/usr/pgsql-12/bin/pg_config
make install
/usr/bin/mkdir -p '/usr/pgsql-12/share/extension'
/usr/bin/mkdir -p '/usr/pgsql-12/share/extension'
/usr/bin/mkdir -p '/usr/pgsql-12/doc/extension'
/usr/bin/install -c -m 644 .//pg_permissions.control '/usr/pgsql-12/share/extension/'
/usr/bin/install -c -m 644 .//pg_permissions--*.sql  '/usr/pgsql-12/share/extension/'
/usr/bin/install -c -m 644 .//README.pg_permissions '/usr/pgsql-12/doc/extension/'
su - postgres
whoami
postgres
psql -c "create extension pg_permissions;"
CREATE EXTENSION
:
CIS_COMMANDS

setting 4.7 all review 'Ensure the set_user extension is installed (Not Scored)' 'CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
whoami
root
dnf -y install postgresql12-devel
Last metadata expiration check: 1:28:07 ago on Mon 28 Oct 2019 11:23:30 AM EDT.
Dependencies resolved.
[snip]
Installed:
  postgresql12-devel-12.0-1PGDG.rhel8.x86_64                     libicu-devel-60.2-7.el8.x86_64
Complete!
dnf -y install epel-release && dnf --enablerepo=* --disablerepo=base-debuginfo --disablerepo=c8-media-* --disablerepo=pgdg13* install -y llvm-devel clang-devel ccache
Last metadata expiration check: 0:00:32 ago on Tue 29 Oct 2019 09:29:18 AM EDT.
Dependencies resolved.
[snip]
Installed:
  epel-release-8-5.el8.noarch
Complete!
Last metadata expiration check: 0:00:37 ago on Tue 29 Oct 2019 09:29:18 AM EDT.
Dependencies resolved.
[snip]
Installed:
  clang-devel-7.0.1-1.module_el8.0.0+12+30b38a9a.x86_64 llvm-devel-7.0.1-3.module_el8.0.0+176+9dc62ab1.x86_64
  ccache-3.7.4-1.epel8.playground.x86_64                compiler-rt-7.0.1-1.module_el8.0.0+12+30b38a9a.x86_64
  libomp-7.0.1-1.module_el8.0.0+12+30b38a9a.x86_64      clang-7.0.1-1.module_el8.0.0+12+30b38a9a.x86_64
  clang-libs-7.0.1-1.module_el8.0.0+12+30b38a9a.x86_64  clang-tools-extra-7.0.1-1.module_el8.0.0+12+30b38a9a.x86_64
  cmake-filesystem-3.11.4-3.el8.x86_64                  gcc-c++-8.2.1-3.5.el8.x86_64
  libstdc++-devel-8.2.1-3.5.el8.x86_64                  llvm-7.0.1-3.module_el8.0.0+176+9dc62ab1.x86_64
  llvm-libs-7.0.1-3.module_el8.0.0+176+9dc62ab1.x86_64  libatomic-8.2.1-3.5.el8.x86_64
Complete!
curl -L https://codeload.github.com/pgaudit/set_user/tar.gz/REL1_6_2 > set_user-1.6.2.tgz
tar xf set_user-1.6.2.tgz
cd set_user-REL1_6_2
export PATH=/usr/pgsql-12/bin:$PATH
make USE_PGXS=1 install
/usr/lib64/ccache/clang -Wno-ignored-attributes -fno-strict-aliasing -fwrapv -O2  -I. -I./ -I/usr/pgsql-12/include/server -I/usr/pgsql-12/include/internal -D_GNU_SOURCE -I/usr/include/libxml2  -I/usr/include -flto=thin -emit-llvm -c -o set_user.bc set_user.c
/usr/bin/mkdir -p '/usr/pgsql-12/share/extension'
/usr/bin/mkdir -p '/usr/pgsql-12/share/extension'
/usr/bin/mkdir -p '/usr/pgsql-12/lib'
/usr/bin/install -c -m 644 "set_user.h" /usr/pgsql-12/include /usr/bin/install -c -m 644 .//set_user.control '/usr/pgsql-12/share/extension/'
/usr/bin/install -c -m 644 .//set_user--1.6.sql .//set_user--1.5--1.6.sql .//set_user--1.4--1.5.sql .//set_user--1.1--1.4.sql .//set_user--1.0--1.1.sql '/usr/pgsql-12/share/extension/'
/usr/bin/install -c -m 755  set_user.so '/usr/pgsql-12/lib/'
/usr/bin/mkdir -p '/usr/pgsql-12/lib/bitcode/set_user'
/usr/bin/mkdir -p '/usr/pgsql-12/lib/bitcode'/set_user/
/usr/bin/install -c -m 644 set_user.bc '/usr/pgsql-12/lib/bitcode'/set_user/./
cd '/usr/pgsql-12/lib/bitcode' && /usr/bin/llvm-lto -thinlto -thinlto-action=thinlink -o set_user.index.bc set_user/set_user.bc
$

whoami
root
vi ~postgres/12/data/postgresql.conf
load set_user libs before anything else
shared_preload_libraries = 'set_user, other_libs'
systemctl restart postgresql-12
systemctl status postgresql-12|grep 'ago$'
   Active: active (running) since [timestamp]; 1s ago

whoami
psql
psql -U doug -d postgres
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
psql -U doug -d postgres
psql (11.3)

postgres=# DROP VIEW IF EXISTS roletree;
NOTICE:  view "roletree" does not exist, skipping
DROP VIEW
postgres=# CREATE OR REPLACE VIEW roletree AS
WITH RECURSIVE
roltree AS (
postgres(#   SELECT u.rolname AS rolname,
postgres(#          u.oid AS roloid,
postgres(#          u.rolcanlogin,
postgres(#          u.rolsuper,
postgres(#          '{}'::name[] AS rolparents,
postgres(#          NULL::oid AS parent_roloid,
postgres(#          NULL::name AS parent_rolname
postgres(#   FROM pg_catalog.pg_authid u
postgres(#   LEFT JOIN pg_catalog.pg_auth_members m on u.oid = m.member postgres(#   LEFT JOIN pg_catalog.pg_authid g on m.roleid = g.oid
postgres(#   WHERE g.oid IS NULL
postgres(#   UNION ALL
postgres(#   SELECT u.rolname AS rolname,
postgres(#          u.oid AS roloid,
postgres(#          u.rolcanlogin,
postgres(#          u.rolsuper,
postgres(#          t.rolparents || g.rolname AS rolparents,
postgres(#          g.oid AS parent_roloid,
postgres(#          g.rolname AS parent_rolname
postgres(#   FROM pg_catalog.pg_authid u
postgres(#   JOIN pg_catalog.pg_auth_members m on u.oid = m.member postgres(#   JOIN pg_catalog.pg_authid g on m.roleid = g.oid
postgres(#   JOIN roltree t on t.roloid = g.oid
postgres(# )
SELECT
r.rolname,
r.roloid,
r.rolcanlogin,
r.rolsuper,
r.rolparents
FROM roltree r
ORDER BY 1;
CREATE VIEW
postgres=# SELECT
ro.rolname,
ro.roloid,
ro.rolcanlogin,
ro.rolsuper,
ro.rolparents
FROM roletree ro
WHERE (ro.rolcanlogin AND ro.rolsuper)
OR
(
postgres(#     ro.rolcanlogin AND EXISTS
postgres(#     (
postgres(#       SELECT TRUE FROM roletree ri
postgres(#       WHERE ri.rolname = ANY (ro.rolparents)
postgres(#       AND ri.rolsuper
postgres(#     )
postgres(# );
 rolname | roloid | rolcanlogin | rolsuper | rolparents
---------+--------+-------------+----------+------------
(0 rows)
:
CIS_COMMANDS

setting 5.1 all review 'Ensure login via "local" UNIX Domain Socket is configured correctly (Not Scored)' 'CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
psql -c "CREATE ROLE user1 WITH LOGIN;"
CREATE ROLE

su - user1
whoami
user1
psql -d postgres
postgres=>

TYPE  DATABASE        USER            ADDRESS                 METHOD
local   all             postgres                                peer

TYPE  DATABASE        USER            ADDRESS                 METHOD
local   all             all                                     peer

allow postgres user logins locally via UNIX socket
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

setting 5.2 all review 'Ensure login via "host" TCP/IP Socket is configured correctly (Scored)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
TYPE    DATABASE           USER            ADDRESS           METHOD hostssl    all             postgres         0.0.0.0/0          scram-sha-256 hostnossl  all             postgres         0.0.0.0/0          reject

allow 'postgres' user only from 'localhost/loopback' connections
and only if you know the password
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

setting 6.7 all review 'Ensure FIPS 140-2 OpenSSL Cryptography Is Used (Scored)' 'part of it is file content or output, not a command; it restarts the computer or removes data; FIPS mode can stop software and remote connections from working' <<'CIS_COMMANDS'
set -e
fips-mode-setup --enable
Setting system policy to FIPS
FIPS mode will be enabled.
Please reboot the system for the setting to take effect.

reboot

fips-mode-setup --check
FIPS mode is enabled.
:
CIS_COMMANDS

setting 6.8 all review 'Ensure SSL is enabled and configured correctly (Scored)' 'part of it is file content or output, not a command; a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in; a file has to be edited' <<'CIS_COMMANDS'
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
# remove passphrase (required for automatic server start up)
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
allowed SSL ciphers
ssl_ciphers = 'HIGH:MEDIUM:+3DES:!aNULL'
(change requires restart)
ssl_cert_file = 'server.crt'
(change requires restart)
ssl_key_file = 'server.key'
password_encryption =  scram-sha-256
:
CIS_COMMANDS

setting 7.1 all review 'Ensure a replication-only user is created and used for streaming replication (Not Scored)' 'CIS marks it as Manual; part of it is file content or output, not a command; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
note that 'replication' in the 2nd column is required and is a special
keyword, not a real database
hostssl replication     replication_user       0.0.0.0/0               md5
:
CIS_COMMANDS

setting 7.2 all review 'Ensure base backups are configured and functional (Not Scored)' 'CIS marks it as Manual; part of it is file content or output, not a command' <<'CIS_COMMANDS'
set -e
whoami
postgres
pg_basebackup -h name_or_IP_of_master \
-p 5432 \
-U replication_user \
-D ~postgres/11/data \
-P -v -R -Xs \
:
CIS_COMMANDS

setting 8.3 all review 'Ensure the backup and restore tool, '\''pgBackRest'\'', is installed and configured (Not Scored)' 'CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
whoami
root
dnf -y install pgbackrest
Last metadata expiration check: 0:00:19 ago on Tue 29 Oct 2019 12:30:51 PM EDT.
Dependencies resolved.
[snip]
Installed:
  pgbackrest-2.18-1.rhel8.x86_64                          perl-DBD-Pg-3.7.4-2.module_el8.0.0+74+7e750437.x86_64
  perl-DBI-1.641-2.module_el8.0.0+66+fe1eca09.x86_64      perl-Data-Dump-1.23-7.el8.noarch
  perl-Digest-HMAC-1.03-17.el8.noarch                     perl-File-Listing-6.04-17.el8.noarch
  perl-HTML-Parser-3.72-14.el8.x86_64                     perl-HTML-Tagset-3.20-33.el8.noarch
  perl-HTTP-Cookies-6.04-2.el8.noarch                     perl-HTTP-Date-6.02-18.el8.noarch
  perl-HTTP-Message-6.18-1.el8.noarch                     perl-HTTP-Negotiate-6.01-19.el8.noarch
  perl-IO-HTML-1.001-10.el8.noarch                        perl-LWP-MediaTypes-6.02-14.el8.noarch
  perl-NTLM-1.09-17.el8.noarch                            perl-Net-HTTP-6.17-2.el8.noarch
  perl-TimeDate-1:2.30-13.el8.noarch                      perl-Try-Tiny-0.30-2.el8.noarch
  perl-WWW-RobotRules-6.02-18.el8.noarch                  perl-XML-LibXML-1:2.0132-2.el8.x86_64
  perl-XML-NamespaceSupport-1.12-4.el8.noarch             perl-XML-SAX-1.00-1.el8.noarch
  perl-XML-SAX-Base-1.09-4.el8.noarch                     perl-libwww-perl-6.34-1.el8.noarch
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
