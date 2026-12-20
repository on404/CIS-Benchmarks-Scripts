#!/usr/bin/env bash
# CIS PostgreSQL 9.5 Benchmark v1.1.0 (archived) - Level 1
# Made by cis_repo_builder.py from the commands in the benchmark.
#
#   ./l1_postgresql_9_5_v1.sh                          list the settings, change nothing
#   ./l1_postgresql_9_5_v1.sh --show                   list them with their commands
#   sudo ./l1_postgresql_9_5_v1.sh --apply             run every "ready" setting
#   sudo ./l1_postgresql_9_5_v1.sh --apply --only ID   run one setting, also a "review" one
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
        echo "This script is for PostgreSQL 9.5, but this computer runs $system $id $version."
        echo "Use the right script, or --force to run it anyway."
        exit 1
    fi
    LOG="$PWD/l1_postgresql_9_5_v1-$(date +%Y%m%d-%H%M%S).log"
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

setting 1.1 all review 'Ensure packages are obtained from authorized repositories (Not Scored)' 'CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines' <<'CIS_COMMANDS'
set -e
rpm -ivh https://download.postgresql.org/pub/repos/yum/9.5/redhat/rhel-6-x86_64/pgdg-centos95-9.5-3.noarch.rpm
Retrieving https://download.postgresql.org/pub/repos/yum/9.5/redhat/rhel-6-x86_64/pgdg-centos95-9.5-3.noarch.rpm
warning: /var/tmp/rpm-tmp.DAPqyf: Header V4 DSA/SHA1 Signature, key ID
442df0f8: NOKEY
Preparing...         ########################################### [100%]
   1:pgdg-centos95   ########################################### [100%]

yum repolist all | grep enabled:
base                    CentOS-6 - Base                 enabled: 6,696 extras                  CentOS-6 - Extras               enabled:    62 updates                 CentOS-6 - Updates              enabled:   581 pgdg                    PostgreSQL 9.5 6 - x86_64       enabled:   406
:
CIS_COMMANDS

setting 1.2 all review 'Ensure Installation of Binary Packages (Not Scored)' 'CIS marks it as Manual; part of it is file content or output, not a command; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
whoami
root
yum remove $(rpm -qa|grep postgres)
:
CIS_COMMANDS

setting 1.3 all review 'Ensure Installation of Community Packages (Not Scored)' 'CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in; it uses a value that you have to set first' <<'CIS_COMMANDS'
set -e
whoami
root
vi /etc/yum.repos.d/CentOS-Base.repo
[base]
name=CentOS-$releasever - Base mirrorlist=http://mirrorlist.centos.org/?release=$releasever&arch=$basearch&repo
=os&infra=$infra
#baseurl=http://mirror.centos.org/centos/$releasever/os/$basearch/ gpgcheck=1
gpgkey=file:///etc/pki/rpm-gpg/RPM-GPG-KEY-CentOS-6
exclude=postgresql*  <-- add this line
#released updates
[updates]
name=CentOS-$releasever - Updates mirrorlist=http://mirrorlist.centos.org/?release=$releasever&arch=$basearch&repo
=updates&infra=$infra
#baseurl=http://mirror.centos.org/centos/$releasever/updates/$basearch/ gpgcheck=1
gpgkey=file:///etc/pki/rpm-gpg/RPM-GPG-KEY-CentOS-6
exclude=postgresql*  <-- add this line

whoami
root
yum -y install https://download.postgresql.org/pub/repos/yum/9.6/redhat/rhel-6-x86_64/pgdg-centos96-9.6-3.noarch.rpm

whoami
root
yum -y groupinstall "PostgreSQL Database Server 9.6 PGDG"
Loaded plugins: fastestmirror
Setting up Group Process
Loading mirror speeds from cached hostfile
 * base: mirror.us.oneandone.net
 * extras: centos.mirrors.tds.net
 * updates: mirror.cisp.com
base                                                     | 3.7 kB     00:00 extras                                                   | 3.4 kB     00:00 updates                                                  | 3.4 kB     00:00 base/group_gz                                            | 242 kB     00:00 pgdg96/group_gz                                          |  249 B     00:00 Resolving Dependencies
--> Running transaction check
---> Package postgresql96.x86_64 0:9.6.10-1PGDG.rhel6 will be installed
---> Package postgresql96-contrib.x86_64 0:9.6.10-1PGDG.rhel6 will be installed
--> Processing Dependency: libxslt.so.1(LIBXML2_1.0.22)(64bit) for package: postgresql96-contrib-9.6.10-1PGDG.rhel6.x86_64
--> Processing Dependency: libxslt.so.1(LIBXML2_1.0.18)(64bit) for package: postgresql96-contrib-9.6.10-1PGDG.rhel6.x86_64
--> Processing Dependency: libxslt.so.1(LIBXML2_1.0.11)(64bit) for package: postgresql96-contrib-9.6.10-1PGDG.rhel6.x86_64
--> Processing Dependency: libxslt.so.1()(64bit) for package: postgresql96-contrib-9.6.10-1PGDG.rhel6.x86_64
---> Package postgresql96-libs.x86_64 0:9.6.10-1PGDG.rhel6 will be installed
---> Package postgresql96-server.x86_64 0:9.6.10-1PGDG.rhel6 will be installed
--> Running transaction check
---> Package libxslt.x86_64 0:1.1.26-2.el6_3.1 will be installed
--> Finished Dependency Resolution
Dependencies Resolved ================================================================================
 Package                  Arch       Version                   Repository Size ================================================================================
Installing:
 postgresql96             x86_64     9.6.10-1PGDG.rhel6        pgdg96     1.4 M
 postgresql96-contrib     x86_64     9.6.10-1PGDG.rhel6        pgdg96     492 k
 postgresql96-libs        x86_64     9.6.10-1PGDG.rhel6        pgdg96     289 k
 postgresql96-server      x86_64     9.6.10-1PGDG.rhel6        pgdg96     5.0 M
Installing for dependencies:
 libxslt                  x86_64     1.1.26-2.el6_3.1          base       452 k
Transaction Summary ================================================================================
Install       5 Package(s)
Total download size: 7.7 M
Installed size: 31 M
Downloading Packages:
(1/5): libxslt-1.1.26-2.el6_3.1.x86_64.rpm               | 452 kB     00:00 (2/5): postgresql96-9.6.10-1PGDG.rhel6.x86_64.rpm        | 1.4 MB     00:01 (3/5): postgresql96-contrib-9.6.10-1PGDG.rhel6.x86_64.rp | 492 kB     00:00 (4/5): postgresql96-libs-9.6.10-1PGDG.rhel6.x86_64.rpm   | 289 kB     00:00 (5/5): postgresql96-server-9.6.10-1PGDG.rhel6.x86_64.rpm | 5.0 MB     00:00 --------------------------------------------------------------------------------
Total                                           2.5 MB/s | 7.7 MB     00:03 Running rpm_check_debug
Running Transaction Test
Transaction Test Succeeded
Running Transaction
  Installing : postgresql96-libs-9.6.10-1PGDG.rhel6.x86_64
1/5
  Installing : postgresql96-9.6.10-1PGDG.rhel6.x86_64
2/5
  Installing : libxslt-1.1.26-2.el6_3.1.x86_64
3/5
  Installing : postgresql96-contrib-9.6.10-1PGDG.rhel6.x86_64
4/5
  Installing : postgresql96-server-9.6.10-1PGDG.rhel6.x86_64
5/5
  Verifying  : libxslt-1.1.26-2.el6_3.1.x86_64
1/5
  Verifying  : postgresql96-9.6.10-1PGDG.rhel6.x86_64
2/5
  Verifying  : postgresql96-libs-9.6.10-1PGDG.rhel6.x86_64
3/5
  Verifying  : postgresql96-server-9.6.10-1PGDG.rhel6.x86_64
4/5
  Verifying  : postgresql96-contrib-9.6.10-1PGDG.rhel6.x86_64
5/5
Installed:
  postgresql96.x86_64 0:9.6.10-1PGDG.rhel6
  postgresql96-contrib.x86_64 0:9.6.10-1PGDG.rhel6
  postgresql96-libs.x86_64 0:9.6.10-1PGDG.rhel6
  postgresql96-server.x86_64 0:9.6.10-1PGDG.rhel6
Dependency Installed:
  libxslt.x86_64 0:1.1.26-2.el6_3.1
Complete!
:
CIS_COMMANDS

setting 1.4 all review 'Ensure Service Runlevel Is Registered And Set Correctly (Scored)' 'part of it is file content or output, not a command' <<'CIS_COMMANDS'
set -e
whoami
root
chkconfig --add postgresql-9.5 <-- registers if not already
chkconfig --level 3 postgresql-9.5 on
chkconfig --list | grep postgres
postgresql-9.5  0:off 1:off 2:off 3:on 4:off 5:off 6:off
:
CIS_COMMANDS

setting 1.5 all review 'Ensure Data Cluster Initialized Successfully (Scored)' 'part of it is file content or output, not a command; it has a placeholder to fill in; it restarts the computer or removes data' <<'CIS_COMMANDS'
set -e
whoami
root
service postgresql-9.5 initdb
Data directory is not empty!
[root@pg1_centos ~]#                                       [FAILED]

whoami
root
rm -rf ~postgres/9.5
service postgresql-9.5 initdb
Initializing database:                                     [  OK  ]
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
077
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

setting 3.1.3 all review 'Ensure the logging collector is enabled (Scored)' 'part of it is file content or output, not a command; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
service postgresql-9.5 restart
Stopping postgresql-9.5 service:                           [  OK  ]
Starting postgresql-9.5 service:                           [  OK  ]
:
CIS_COMMANDS

setting 3.2 all review 'Ensure the PostgreSQL Audit Extension (pgAudit) is enabled (Scored)' 'part of it is file content or output, not a command; a command was rejoined from several lines; it also needs file content or a setting that is not a command; it uses a value that you have to set first' <<'CIS_COMMANDS'
set -e
yum -y install pgaudit_95
Loaded plugins: fastestmirror
Setting up Install Process
Loading mirror speeds from cached hostfile
 * base: mirror.vtti.vt.edu
 * extras: mirror.cogentco.com
 * updates: bay.uchicago.edu
Resolving Dependencies
--> Running transaction check
---> Package pgaudit_95.x86_64 0:1.0.4-1.rhel6 will be installed
--> Finished Dependency Resolution
Dependencies Resolved ================================================================================
 Package            Arch           Version                 Repository
Size ================================================================================
Installing:
 pgaudit_95         x86_64         1.0.4-1.rhel6           pgdg95          18 k
Transaction Summary ================================================================================
Install       1 Package(s)
Total download size: 18 k
Installed size: 41 k
Downloading Packages:
pgaudit_95-1.0.4-1.rhel6.x86_64.rpm                      |  18 kB     00:00 Running rpm_check_debug
Running Transaction Test
Transaction Test Succeeded
Running Transaction
  Installing : pgaudit_95-1.0.4-1.rhel6.x86_64
1/1
  Verifying  : pgaudit_95-1.0.4-1.rhel6.x86_64
1/1
Installed:
  pgaudit_95.x86_64 0:1.0.4-1.rhel6
Complete!

vi ${PGDATA}/postgresql.conf

for this example we are logging the ddl and write operations pgaudit.log='ddl,write'

whoami
root
service postgresql-9.5 restart
Stopping postgresql-9.5 service:                           [  OK  ]
Starting postgresql-9.5 service:                           [  OK  ]
:
CIS_COMMANDS

setting 4.3 all review 'Ensure excessive administrative privileges are revoked (Scored)' 'part of it is file content or output, not a command' <<'CIS_COMMANDS'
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

setting 4.4 all review 'Ensure excessive function privileges are revoked (Scored)' 'part of it is file content or output, not a command; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
whoami
root
sudo su - postgres
psql -c "ALTER FUNCTION [functionname] SECURITY INVOKER;"
:
CIS_COMMANDS

setting 4.7 all review 'Ensure the set_user extension is installed (Not Scored)' 'CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
whoami
root
yum -y install postgresql95-devel
Loaded plugins: fastestmirror
Setting up Install Process
Loading mirror speeds from cached hostfile
 * base: mirror.cisp.com
 * extras: packages.oit.ncsu.edu
 * updates: mirror.cisp.com
Resolving Dependencies
--> Running transaction check
---> Package postgresql95-devel.x86_64 0:9.5.15-1PGDG.rhel6 will be installed
--> Finished Dependency Resolution
Dependencies Resolved ===========================================================================================================
 Package                        Arch               Version
Repository          Size ===========================================================================================================
Installing:
 postgresql95-devel             x86_64             9.5.15-1PGDG.rhel6
pgdg95             1.7 M
Transaction Summary ===========================================================================================================
Install       1 Package(s)
Total download size: 1.7 M
Installed size: 7.9 M
Downloading Packages:
postgresql95-devel-9.5.15-1PGDG.rhel6.x86_64.rpm
| 1.7 MB     00:01
Running rpm_check_debug
Running Transaction Test
Transaction Test Succeeded
Running Transaction
Warning: RPMDB altered outside of yum.
  Installing : postgresql95-devel-9.5.15-1PGDG.rhel6.x86_64
1/1
  Verifying  : postgresql95-devel-9.5.15-1PGDG.rhel6.x86_64
1/1
Installed:
  postgresql95-devel.x86_64 0:9.5.15-1PGDG.rhel6
Complete!
$
curl https://codeload.github.com/pgaudit/set_user/tar.gz/REL1_6_1 > set_user-1.6.1.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time Current
                                 Dload  Upload   Total   Spent    Left  Speed 100 14916    0 14916    0     0  57215      0 --:--:-- --:--:-- --:--:-- 184k
$
tar xf set_user-1.6.1tgz
cd set_user-REL1_6_1
export PATH=/usr/pgsql-9.5/bin:$PATH
[root@centos6 set_user-REL1_6_1]# make USE_PGXS=1
gcc -Wall -Wmissing-prototypes -Wpointer-arith -Wdeclaration-after-statement -Wendif-labels -Wmissing-format-attribute -Wformat-security -fno-strict-aliasing -fwrapv -O2 -g -pipe -Wall -Wp,-D_FORTIFY_SOURCE=2 -fexceptions -fstack-protector --param=ssp-buffer-size=4 -m64 -mtune=generic -fPIC -I. -I./ -I/usr/pgsql-9.5/include/server -I/usr/pgsql-9.5/include/internal -D_GNU_SOURCE -I/usr/include/libxml2  -I/usr/include  -c -o set_user.o set_user.c
gcc -Wall -Wmissing-prototypes -Wpointer-arith -Wdeclaration-after-statement -Wendif-labels -Wmissing-format-attribute -Wformat-security -fno-strict-aliasing -fwrapv -O2 -g -pipe -Wall -Wp,-D_FORTIFY_SOURCE=2 -fexceptions -fstack-protector --param=ssp-buffer-size=4 -m64 -mtune=generic -fPIC -L/usr/pgsql-9.5/lib -Wl,--as-needed  -L/usr/lib64 -Wl,--as-needed -Wl,-rpath,'/usr/pgsql-9.5/lib',--enable-new-dtags -lm  -shared -o set_user.so set_user.o
[root@centos6 set_user-REL1_6_1]# make USE_PGXS=1 install
/bin/mkdir -p '/usr/pgsql-9.5/share/extension'
/bin/mkdir -p '/usr/pgsql-9.5/share/extension'
/bin/mkdir -p '/usr/pgsql-9.5/lib'
/usr/bin/install -c -m 644 "set_user.h" /usr/pgsql-9.5/include /usr/bin/install -c -m 644 .//set_user.control '/usr/pgsql-9.5/share/extension/'
/usr/bin/install -c -m 644 .//set_user--1.6.sql .//set_user--1.5--1.6.sql .//set_user--1.4--1.5.sql .//set_user--1.1--1.4.sql .//set_user--1.0--1.1.sql '/usr/pgsql-9.5/share/extension/'
/usr/bin/install -c -m 755  set_user.so '/usr/pgsql-9.5/lib/'

whoami
root
vi ~postgres/9.5/data/postgresql.conf
load set_user libs before anything else
shared_preload_libraries = 'set_user, other_libs'
service postgresql-9.5 restart
Stopping postgresql-9.5 service:                           [  OK  ]
Starting postgresql-9.5 service:                           [  OK  ]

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
psql (9.5.15)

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
psql (9.5.15)
Type "help" for help.
postgres=>

TYPE  DATABASE        USER            ADDRESS                 METHOD
local   all             postgres                                peer

TYPE  DATABASE        USER            ADDRESS                 METHOD
local   all             all                                     peer

allow postgres user logins
TYPE  DATABASE        USER            ADDRESS                 METHOD
local   all             postgres                                peer
allow all local users
TYPE  DATABASE        USER            ADDRESS                 METHOD
local   all             all                                     peer
allow all local users only if they are connecting to a db named the same as their username
e.g. if user 'bob' is connecting to a db named 'bob'
TYPE  DATABASE        USER                                    METHOD
local   samerole        all                                     peer
allow only local users who are members of the 'rw' role in the db
TYPE  DATABASE        USER            ADDRESS                 METHOD
local   all             +rw                                     peer
:
CIS_COMMANDS

setting 5.2 all review 'Ensure login via "host" TCP/IP Socket is configured correctly (Scored)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
TYPE    DATABASE           USER            ADDRESS                 METHOD hostssl    all             postgres         0.0.0.0/0                 md5 hostnossl  all             postgres         0.0.0.0/0                 reject

allow `postgres` user only from 'localhost/loopback' connections
and only if you know the password
TYPE    DATABASE        USER            ADDRESS                 METHOD host      all             postgres        127.0.0.1/32            md5
allow users to connect remotely only to the database named after them,
with the correct user password:
(accepts both SSL and non-SSL connections)
TYPE    DATABASE        USER            ADDRESS                 METHOD host      samerole        all             0.0.0.0/0               md5
allow only those users who are a member of the 'rw' role to connect
only to the database named after them, with the correct user password:
(accepts both SSL and non-SSL connections)
TYPE    DATABASE        USER            ADDRESS                 METHOD host      samerole        +rw             0.0.0.0/0               md5
:
CIS_COMMANDS

setting 6.7 all review 'Ensure FIPS 140-2 OpenSSL Cryptography Is Used (Scored)' 'part of it is file content or output, not a command; a command was rejoined from several lines' <<'CIS_COMMANDS'
set -e
yum -y install dracut-fips
Loaded plugins: fastestmirror
Setting up Install Process
Loading mirror speeds from cached hostfile
 * base: mirror.cisp.com
 * extras: mirror.den1.denvercolo.net
 * updates: mirror.math.princeton.edu
Resolving Dependencies
--> Running transaction check
---> Package dracut-fips.noarch 0:004-411.el6 will be installed
--> Processing Dependency: hmaccalc for package: dracut-fips-004-411.el6.noarch
--> Running transaction check
---> Package hmaccalc.x86_64 0:0.9.12-2.el6 will be installed
--> Finished Dependency Resolution
Dependencies Resolved ================================================================================
 Package              Arch            Version               Repository Size ================================================================================
Installing:
 dracut-fips          noarch          004-411.el6           base
38 k
Installing for dependencies:
 hmaccalc             x86_64          0.9.12-2.el6          base
22 k
Transaction Summary ================================================================================
Install       2 Package(s)
Total download size: 60 k
Installed size: 108 k
Downloading Packages:
(1/2): dracut-fips-004-411.el6.noarch.rpm                |  38 kB 00:00
(2/2): hmaccalc-0.9.12-2.el6.x86_64.rpm                  |  22 kB 00:00 --------------------------------------------------------------------------------
Total                                           334 kB/s |  60 kB 00:00
Running rpm_check_debug
Running Transaction Test
Transaction Test Succeeded
Running Transaction
  Installing : hmaccalc-0.9.12-2.el6.x86_64
1/2
  Installing : dracut-fips-004-411.el6.noarch
2/2
  Verifying  : hmaccalc-0.9.12-2.el6.x86_64
1/2
  Verifying  : dracut-fips-004-411.el6.noarch
2/2
Installed:
  dracut-fips.noarch 0:004-411.el6
Dependency Installed:
  hmaccalc.x86_64 0:0.9.12-2.el6
Complete!

dracut -f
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
password_encryption = on
:
CIS_COMMANDS

setting 7.1 all review 'Ensure SSL Certificates are Configured For Replication (Scored)' 'it uses example details, such as a company name or email, to replace with your own' <<'CIS_COMMANDS'
#!/bin/bash
set -e
state='Washington'
city='Seattle'
organization='My Company'
org_unit='My department'
cn=$(hostname -f)
email='you@company.com'
SUBJ="/C=US/ST=$state/L=$city/O=$organization/
      OU=$org_unit/CN=$cn/emailAddress=$email"
# Expire in 10 yrs
DAYS=3650
if [ -e "$PGDATA" ]; then
  KEY="$PGDATA/server.key"
  CRT="$PGDATA/server.crt"
else
  KEY="server.key"
  CRT="server.crt"
fi
openssl  req \
        -nodes \
        -x509 \
        -newkey rsa:2048 \
        -keyout $KEY \
        -out $CRT \
        -days $DAYS \
        -subj "$SUBJ"
chmod 600 $KEY
chmod 664 $CRT
echo "DONE"
CIS_COMMANDS

setting 7.2 all review 'Ensure a replication-only user is created and used for streaming replication (Not Scored)' 'CIS marks it as Manual; part of it is file content or output, not a command; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
note that 'replication' in the 2nd column is required and is a special
keyword, not a real database
hostssl replication     replication_user       0.0.0.0/0               md5
:
CIS_COMMANDS

setting 7.3 all review 'Ensure base backups are configured and functional (Not Scored)' 'CIS marks it as Manual; part of it is file content or output, not a command; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
whoami
postgres
pg_basebackup -h name_or_IP_of_master \
-p 5432 \
-U replication_user \
-D ~postgres/9.6/data \
-P -v -R -XS \
:
CIS_COMMANDS

setting 8.3 all review 'Ensure the backup and restore tool, '\''pgBackRest'\'', is installed and configured (Not Scored)' 'CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines' <<'CIS_COMMANDS'
set -e
whoami
root
yum -y install pgbackrest.x86_64
Loaded plugins: fastestmirror
Setting up Install Process
Loading mirror speeds from cached hostfile
 * base: centos.mirrors.tds.net
 * extras: mirror.cs.vt.edu
 * updates: mirror.cs.pitt.edu
Resolving Dependencies
--> Running transaction check
---> Package pgbackrest.x86_64 0:2.05-1.rhel6 will be installed
--> Processing Dependency: perl-parent for package: pgbackrest-2.05-1.rhel6.x86_64
--> Processing Dependency: perl-XML-LibXML for package: pgbackrest-2.05-1.rhel6.x86_64
--> Processing Dependency: perl-Time-HiRes for package: pgbackrest-2.05-1.rhel6.x86_64
--> Processing Dependency: perl-JSON for package: pgbackrest-2.05-1.rhel6.x86_64
--> Processing Dependency: perl-IO-Socket-SSL for package: pgbackrest-2.05-1.rhel6.x86_64
--> Processing Dependency: perl-Digest-SHA for package: pgbackrest-2.05-1.rhel6.x86_64
--> Processing Dependency: perl-DBD-Pg for package: pgbackrest-2.05-1.rhel6.x86_64
--> Running transaction check
---> Package perl-DBD-Pg.x86_64 0:2.15.1-4.el6_3 will be installed
--> Processing Dependency: perl(DBI) for package: perl-DBD-Pg-2.15.1-4.el6_3.x86_64
---> Package perl-Digest-SHA.x86_64 1:5.47-144.el6 will be installed
---> Package perl-IO-Socket-SSL.noarch 0:1.31-3.el6_8.2 will be installed
--> Processing Dependency: perl-Net-SSLeay >= 1.35-10.el6_8.1 for package: perl-IO-Socket-SSL-1.31-3.el6_8.2.noarch
--> Processing Dependency: perl(Net::LibIDN) for package: perl-IO-Socket-SSL-1.31-3.el6_8.2.noarch
---> Package perl-JSON.noarch 0:2.15-5.el6 will be installed
--> Processing Dependency: perl(LWP::UserAgent) for package: perl-JSON-2.15-5.el6.noarch
--> Processing Dependency: perl(HTTP::Daemon) for package: perl-JSON-2.15-5.el6.noarch
---> Package perl-Time-HiRes.x86_64 4:1.9721-144.el6 will be installed
---> Package perl-XML-LibXML.x86_64 1:1.70-5.el6 will be installed
--> Processing Dependency: perl(XML::SAX::Exception) for package: 1:perl-XML-LibXML-1.70-5.el6.x86_64
--> Processing Dependency: perl(XML::SAX::DocumentLocator) for package: 1:perl-XML-LibXML-1.70-5.el6.x86_64
--> Processing Dependency: perl(XML::SAX::Base) for package: 1:perl-XML-LibXML-1.70-5.el6.x86_64
--> Processing Dependency: perl(XML::NamespaceSupport) for package: 1:perl-XML-LibXML-1.70-5.el6.x86_64
---> Package perl-parent.x86_64 1:0.221-144.el6 will be installed
--> Running transaction check
---> Package perl-DBI.x86_64 0:1.609-4.el6 will be installed
---> Package perl-Net-LibIDN.x86_64 0:0.12-3.el6 will be installed
---> Package perl-Net-SSLeay.x86_64 0:1.35-10.el6_8.1 will be installed
---> Package perl-XML-NamespaceSupport.noarch 0:1.10-3.el6 will be installed
---> Package perl-XML-SAX.noarch 0:0.96-7.el6 will be installed
---> Package perl-libwww-perl.noarch 0:5.833-5.el6 will be installed
--> Processing Dependency: perl-HTML-Parser >= 3.33 for package: perl-libwww-perl-5.833-5.el6.noarch
--> Processing Dependency: perl(URI::URL) for package: perl-libwww-perl-5.833-5.el6.noarch
--> Processing Dependency: perl(URI::Heuristic) for package: perl-libwww-perl-5.833-5.el6.noarch
--> Processing Dependency: perl(URI) for package: perl-libwww-perl-5.833-5.el6.noarch
--> Processing Dependency: perl(HTML::Entities) for package: perl-libwww-perl-5.833-5.el6.noarch
--> Processing Dependency: perl(Compress::Zlib) for package: perl-libwww-perl-5.833-5.el6.noarch
--> Processing Dependency: mailcap for package: perl-libwww-perl-5.833-5.el6.noarch
--> Running transaction check
---> Package mailcap.noarch 0:2.1.31-2.el6 will be installed
---> Package perl-Compress-Zlib.x86_64 0:2.021-144.el6 will be installed
--> Processing Dependency: perl(IO::Uncompress::Gunzip) >= 2.021 for package: perl-Compress-Zlib-2.021-144.el6.x86_64
--> Processing Dependency: perl(IO::Compress::Gzip::Constants) >= 2.021 for
package: perl-Compress-Zlib-2.021-144.el6.x86_64
--> Processing Dependency: perl(IO::Compress::Gzip) >= 2.021 for package: perl-Compress-Zlib-2.021-144.el6.x86_64
--> Processing Dependency: perl(IO::Compress::Base::Common) >= 2.021 for
package: perl-Compress-Zlib-2.021-144.el6.x86_64
--> Processing Dependency: perl(Compress::Raw::Zlib) >= 2.021 for package: perl-Compress-Zlib-2.021-144.el6.x86_64
---> Package perl-HTML-Parser.x86_64 0:3.64-2.el6 will be installed
--> Processing Dependency: perl(HTML::Tagset) >= 3.03 for package: perl-HTML-Parser-3.64-2.el6.x86_64
--> Processing Dependency: perl(HTML::Tagset) for package: perl-HTML-Parser-3.64-2.el6.x86_64
---> Package perl-URI.noarch 0:1.40-2.el6 will be installed
--> Running transaction check
---> Package perl-Compress-Raw-Zlib.x86_64 1:2.021-144.el6 will be installed
---> Package perl-HTML-Tagset.noarch 0:3.20-4.el6 will be installed
---> Package perl-IO-Compress-Base.x86_64 0:2.021-144.el6 will be installed
---> Package perl-IO-Compress-Zlib.x86_64 0:2.021-144.el6 will be installed
--> Finished Dependency Resolution
Dependencies Resolved ===========================================================================================================
 Package                             Arch             Version
Repository        Size ===========================================================================================================
Installing:
 pgbackrest                          x86_64           2.05-1.rhel6
pgdg96           203 k
Installing for dependencies:
 mailcap                             noarch           2.1.31-2.el6
base              27 k
 perl-Compress-Raw-Zlib              x86_64           1:2.021-144.el6
base              70 k
 perl-Compress-Zlib                  x86_64           2.021-144.el6
base              46 k
 perl-DBD-Pg                         x86_64           2.15.1-4.el6_3
base             196 k
 perl-DBI                            x86_64           1.609-4.el6
base             705 k
 perl-Digest-SHA                     x86_64           1:5.47-144.el6
base              65 k
 perl-HTML-Parser                    x86_64           3.64-2.el6
base             109 k
 perl-HTML-Tagset                    noarch           3.20-4.el6
base              17 k
 perl-IO-Compress-Base               x86_64           2.021-144.el6
base              70 k
 perl-IO-Compress-Zlib               x86_64           2.021-144.el6
base             136 k
 perl-IO-Socket-SSL                  noarch           1.31-3.el6_8.2
base              70 k
 perl-JSON                           noarch           2.15-5.el6
base              97 k
 perl-Net-LibIDN                     x86_64           0.12-3.el6
base              35 k
 perl-Net-SSLeay                     x86_64           1.35-10.el6_8.1
base             174 k
 perl-Time-HiRes                     x86_64           4:1.9721-144.el6
base              49 k
 perl-URI                            noarch           1.40-2.el6
base             117 k
 perl-XML-LibXML                     x86_64           1:1.70-5.el6
base             364 k
 perl-XML-NamespaceSupport           noarch           1.10-3.el6
base              17 k
 perl-XML-SAX                        noarch           0.96-7.el6
base              78 k
 perl-libwww-perl                    noarch           5.833-5.el6
base             390 k
 perl-parent                         x86_64           1:0.221-144.el6
base              28 k
Transaction Summary ===========================================================================================================
Install      22 Package(s)
Total download size: 3.0 M
Installed size: 7.5 M
Downloading Packages:
(1/22): mailcap-2.1.31-2.el6.noarch.rpm
|  27 kB     00:00
(2/22): perl-Compress-Raw-Zlib-2.021-144.el6.x86_64.rpm
|  70 kB     00:00
(3/22): perl-Compress-Zlib-2.021-144.el6.x86_64.rpm
|  46 kB     00:00
(4/22): perl-DBD-Pg-2.15.1-4.el6_3.x86_64.rpm
| 196 kB     00:00
(5/22): perl-DBI-1.609-4.el6.x86_64.rpm
| 705 kB     00:00
(6/22): perl-Digest-SHA-5.47-144.el6.x86_64.rpm
|  65 kB     00:00
(7/22): perl-HTML-Parser-3.64-2.el6.x86_64.rpm
| 109 kB     00:00
(8/22): perl-HTML-Tagset-3.20-4.el6.noarch.rpm
|  17 kB     00:00
(9/22): perl-IO-Compress-Base-2.021-144.el6.x86_64.rpm
|  70 kB     00:00
(10/22): perl-IO-Compress-Zlib-2.021-144.el6.x86_64.rpm
| 136 kB     00:00
(11/22): perl-IO-Socket-SSL-1.31-3.el6_8.2.noarch.rpm
|  70 kB     00:00
(12/22): perl-JSON-2.15-5.el6.noarch.rpm
|  97 kB     00:00
(13/22): perl-Net-LibIDN-0.12-3.el6.x86_64.rpm
|  35 kB     00:00
(14/22): perl-Net-SSLeay-1.35-10.el6_8.1.x86_64.rpm
| 174 kB     00:00
(15/22): perl-Time-HiRes-1.9721-144.el6.x86_64.rpm
|  49 kB     00:00
(16/22): perl-URI-1.40-2.el6.noarch.rpm
| 117 kB     00:00
(17/22): perl-XML-LibXML-1.70-5.el6.x86_64.rpm
| 364 kB     00:00
(18/22): perl-XML-NamespaceSupport-1.10-3.el6.noarch.rpm
|  17 kB     00:00
(19/22): perl-XML-SAX-0.96-7.el6.noarch.rpm
|  78 kB     00:00
(20/22): perl-libwww-perl-5.833-5.el6.noarch.rpm
| 390 kB     00:00
(21/22): perl-parent-0.221-144.el6.x86_64.rpm
|  28 kB     00:00
(22/22): pgbackrest-2.05-1.rhel6.x86_64.rpm
| 203 kB     00:00 -----------------------------------------------------------------------------------------------------------
Total
1.1 MB/s | 3.0 MB     00:02
Running rpm_check_debug
Running Transaction Test
Transaction Test Succeeded
Running Transaction
  Installing : perl-IO-Compress-Base-2.021-144.el6.x86_64
1/22
  Installing : 1:perl-Compress-Raw-Zlib-2.021-144.el6.x86_64
2/22
  Installing : perl-XML-NamespaceSupport-1.10-3.el6.noarch
3/22
  Installing : 1:perl-XML-LibXML-1.70-5.el6.x86_64
4/22
  Installing : perl-XML-SAX-0.96-7.el6.noarch
5/22
  Installing : perl-IO-Compress-Zlib-2.021-144.el6.x86_64
6/22
  Installing : perl-Compress-Zlib-2.021-144.el6.x86_64
7/22
  Installing : 1:perl-Digest-SHA-5.47-144.el6.x86_64
8/22
  Installing : 1:perl-parent-0.221-144.el6.x86_64
9/22
  Installing : perl-DBI-1.609-4.el6.x86_64
10/22
  Installing : perl-DBD-Pg-2.15.1-4.el6_3.x86_64
11/22
  Installing : perl-HTML-Tagset-3.20-4.el6.noarch
12/22
  Installing : perl-HTML-Parser-3.64-2.el6.x86_64
13/22
  Installing : perl-URI-1.40-2.el6.noarch
14/22
  Installing : perl-Net-LibIDN-0.12-3.el6.x86_64
15/22
  Installing : mailcap-2.1.31-2.el6.noarch
16/22
  Installing : perl-libwww-perl-5.833-5.el6.noarch
17/22
  Installing : perl-JSON-2.15-5.el6.noarch
18/22
  Installing : 4:perl-Time-HiRes-1.9721-144.el6.x86_64
19/22
  Installing : perl-Net-SSLeay-1.35-10.el6_8.1.x86_64
20/22
  Installing : perl-IO-Socket-SSL-1.31-3.el6_8.2.noarch
21/22
  Installing : pgbackrest-2.05-1.rhel6.x86_64
22/22
  Verifying  : perl-Compress-Zlib-2.021-144.el6.x86_64
1/22
  Verifying  : perl-Net-SSLeay-1.35-10.el6_8.1.x86_64
2/22
  Verifying  : pgbackrest-2.05-1.rhel6.x86_64
3/22
  Verifying  : 4:perl-Time-HiRes-1.9721-144.el6.x86_64
4/22
  Verifying  : mailcap-2.1.31-2.el6.noarch
5/22
  Verifying  : perl-Net-LibIDN-0.12-3.el6.x86_64
6/22
  Verifying  : perl-libwww-perl-5.833-5.el6.noarch
7/22
  Verifying  : perl-XML-NamespaceSupport-1.10-3.el6.noarch
8/22
  Verifying  : perl-DBD-Pg-2.15.1-4.el6_3.x86_64
9/22
  Verifying  : perl-HTML-Parser-3.64-2.el6.x86_64
10/22
  Verifying  : 1:perl-XML-LibXML-1.70-5.el6.x86_64
11/22
  Verifying  : 1:perl-Compress-Raw-Zlib-2.021-144.el6.x86_64
12/22
  Verifying  : perl-IO-Socket-SSL-1.31-3.el6_8.2.noarch
13/22
  Verifying  : perl-URI-1.40-2.el6.noarch
14/22
  Verifying  : perl-IO-Compress-Base-2.021-144.el6.x86_64
15/22
  Verifying  : perl-HTML-Tagset-3.20-4.el6.noarch
16/22
  Verifying  : perl-DBI-1.609-4.el6.x86_64
17/22
  Verifying  : perl-XML-SAX-0.96-7.el6.noarch
18/22
  Verifying  : 1:perl-parent-0.221-144.el6.x86_64
19/22
  Verifying  : 1:perl-Digest-SHA-5.47-144.el6.x86_64
20/22
  Verifying  : perl-IO-Compress-Zlib-2.021-144.el6.x86_64
21/22
  Verifying  : perl-JSON-2.15-5.el6.noarch
22/22
Installed:
  pgbackrest.x86_64 0:2.05-1.rhel6
Dependency Installed:
  mailcap.noarch 0:2.1.31-2.el6                       perl-Compress-Raw-Zlib.x86_64 1:2.021-144.el6
  perl-Compress-Zlib.x86_64 0:2.021-144.el6           perl-DBD-Pg.x86_64 0:2.15.1-4.el6_3
  perl-DBI.x86_64 0:1.609-4.el6                       perl-Digest-SHA.x86_64 1:5.47-144.el6
  perl-HTML-Parser.x86_64 0:3.64-2.el6                perl-HTML-Tagset.noarch 0:3.20-4.el6
  perl-IO-Compress-Base.x86_64 0:2.021-144.el6        perl-IO-Compress-Zlib.x86_64 0:2.021-144.el6
  perl-IO-Socket-SSL.noarch 0:1.31-3.el6_8.2          perl-JSON.noarch 0:2.15-5.el6
  perl-Net-LibIDN.x86_64 0:0.12-3.el6                 perl-Net-SSLeay.x86_64 0:1.35-10.el6_8.1
  perl-Time-HiRes.x86_64 4:1.9721-144.el6             perl-URI.noarch 0:1.40-2.el6
  perl-XML-LibXML.x86_64 1:1.70-5.el6                 perl-XML-NamespaceSupport.noarch 0:1.10-3.el6
  perl-XML-SAX.noarch 0:0.96-7.el6                    perl-libwww-perl.noarch 0:5.833-5.el6
  perl-parent.x86_64 1:0.221-144.el6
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
