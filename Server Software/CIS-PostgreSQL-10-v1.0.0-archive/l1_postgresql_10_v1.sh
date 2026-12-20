#!/usr/bin/env bash
# CIS PostgreSQL 10 Benchmark v1.0.0 (archived) - Level 1
# Made by cis_repo_builder.py from the commands in the benchmark.
#
#   ./l1_postgresql_10_v1.sh                          list the settings, change nothing
#   ./l1_postgresql_10_v1.sh --show                   list them with their commands
#   sudo ./l1_postgresql_10_v1.sh --apply             run every "ready" setting
#   sudo ./l1_postgresql_10_v1.sh --apply --only ID   run one setting, also a "review" one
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
        echo "This script is for PostgreSQL 10, but this computer runs $system $id $version."
        echo "Use the right script, or --force to run it anyway."
        exit 1
    fi
    LOG="$PWD/l1_postgresql_10_v1-$(date +%Y%m%d-%H%M%S).log"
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
whoami
root
rpm -ivh https://download.postgresql.org/pub/repos/yum/10/redhat/rhel-7-x86_64/pgdg-centos10-10-2.noarch.rpm
Retrieving https://download.postgresql.org/pub/repos/yum/10/redhat/rhel-7-x86_64/pgdg-centos10-10-2.noarch.rpm
warning: /var/tmp/rpm-tmp.xU8FK1: Header V4 DSA/SHA1 Signature, key ID
442df0f8: NOKEY
Preparing...                ########################################### [100%]
   1:pgdg-centos10          ########################################### [100%]

whoami
root
yum repolist all | grep enabled:
base                        CentOS-6 - Base                    enabled: 6,713 extras                      CentOS-6 - Extras                  enabled:    31 pgdg10                      PostgreSQL 10.7 - x86_64           enabled:   536 updates                     CentOS-6 - Updates                 enabled:    96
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
yum -y install https://download.postgresql.org/pub/repos/yum/10/redhat/rhel-7-x86_64/pgdg-centos10-10-2.noarch.rpm

whoami
root
yum -y groupinstall "PostgreSQL Database Server 10 PGDG"
Loaded plugins: fastestmirror
Setting up Group Process
Loading mirror speeds from cached hostfile
 * base: mirror.us.oneandone.net
 * extras: centos.mirrors.tds.net
 * updates: mirror.cisp.com
base                                                     | 3.7 kB     00:00 extras                                                   | 3.4 kB     00:00 updates                                                  | 3.4 kB     00:00 base/group_gz                                            | 242 kB     00:00 pgdg10/group_gz                                          |  249 B     00:00 Resolving Dependencies
--> Running transaction check
---> Package postgresql10.x86_64 0:10.7-1PGDG.rhel7 will be installed
---> Package postgresql10-contrib.x86_64 0:10.7-1PGDG.rhel7 will be installed
--> Processing Dependency: libxslt.so.1(LIBXML2_1.0.22)(64bit) for package: postgresql10-contrib-10.7-1PGDG.rhel7.x86_64
--> Processing Dependency: libxslt.so.1(LIBXML2_1.0.18)(64bit) for package: postgresql10-contrib-10.7-1PGDG.rhel7.x86_64
--> Processing Dependency: libxslt.so.1(LIBXML2_1.0.11)(64bit) for package: postgresql10-contrib-10.7-1PGDG.rhel7.x86_64
--> Processing Dependency: libxslt.so.1()(64bit) for package: postgresql10-contrib-10.7-1PGDG.rhel7.x86_64
---> Package postgresql10-libs.x86_64 0:10.7-1PGDG.rhel7 will be installed
---> Package postgresql10-server.x86_64 0:10.7-1PGDG.rhel7 will be installed
--> Running transaction check
---> Package libxslt.x86_64 0:1.1.26-2.el7_3.1 will be installed
--> Finished Dependency Resolution
Dependencies Resolved ================================================================================
 Package                  Arch       Version                   Repository Size ================================================================================
Installing:
 postgresql10             x86_64     10.7-1PGDG.rhel7          pgdg10     1.4 M
 postgresql10-contrib     x86_64     10.7-1PGDG.rhel7          pgdg10     492 k
 postgresql10-libs        x86_64     10.7-1PGDG.rhel7          pgdg10     289 k
 postgresql10-server      x86_64     10.7-1PGDG.rhel7          pgdg10     5.0 M
Installing for dependencies:
 libxslt                  x86_64     1.1.26-2.el7_3.1          base       452 k
Transaction Summary ================================================================================
Install       5 Package(s)
Total download size: 7.7 M
Installed size: 31 M
Downloading Packages:
(1/5): libxslt-1.1.26-2.el7_3.1.x86_64.rpm               | 452 kB     00:00 (2/5): postgresql10-10.7-1PGDG.rhel7.x86_64.rpm          | 1.4 MB     00:01 (3/5): postgresql10-contrib-10.7-1PGDG.rhel7.x86_64.rpm  | 492 kB     00:00 (4/5): postgresql10-libs-10.7-1PGDG.rhel7.x86_64.rpm     | 289 kB     00:00 (5/5): postgresql10-server-10.7-1PGDG.rhel7.x86_64.rpm   | 5.0 MB     00:00 --------------------------------------------------------------------------------
Total                                           2.5 MB/s | 7.7 MB     00:03 Running rpm_check_debug
Running Transaction Test
Transaction Test Succeeded
Running Transaction
  Installing : postgresql10-libs-10.7-1PGDG.rhel7.x86_64
1/5
  Installing : postgresql10-10.7-1PGDG.rhel7.x86_64
2/5
  Installing : libxslt-1.1.26-2.el7_3.1.x86_64
3/5
  Installing : postgresql10-contrib-10.7-1PGDG.rhel6.x86_64
4/5
  Installing : postgresql10-server-10.7-1PGDG.rhel6.x86_64
5/5
  Verifying  : libxslt-1.1.26-2.el7_3.1.x86_64
1/5
  Verifying  : postgresql10-10.7-1PGDG.rhel7.x86_64
2/5
  Verifying  : postgresql10-libs-10.7-1PGDG.rhel7.x86_64
3/5
  Verifying  : postgresql10-server-10.7-1PGDG.rhel7.x86_64
4/5
  Verifying  : postgresql10-contrib-10.7-1PGDG.rhel7.x86_64
5/5
Installed:
  postgresql10.x86_64 0:10.7-1PGDG.rhel7
  postgresql10-contrib.x86_64 0:10.7-1PGDG.rhel7
  postgresql10-libs.x86_64 0:10,7-1PGDG.rhel7
  postgresql10-server.x86_64 0:10,7-1PGDG.rhel7
Dependency Installed:
  libxslt.x86_64 0:1.1.26-2.el7_3.1
Complete!
:
CIS_COMMANDS

setting 1.4 all review 'Ensure systemd Service Files Are Enabled (Scored)' 'part of it is file content or output, not a command; a command was rejoined from several lines; it turns off the graphical desktop' <<'CIS_COMMANDS'
set -e
whoami
root
systemctl enable postgresql-10
Created symlink from /etc/systemd/system/multi-user.target.wants/postgresql-10.service to /usr/lib/systemd/system/postgresql-10.service.
systemctl list-dependencies multi-user.target | grep -i postgres
● ├─postgresql-10.service
:
CIS_COMMANDS

setting 1.5 all review 'Ensure Data Cluster Initialized Successfully (Scored)' 'part of it is file content or output, not a command; it restarts the computer or removes data' <<'CIS_COMMANDS'
set -e
whoami
root
/usr/pgsql-10/bin/postgresql-10-setup initdb
Data directory is not empty!

whoami
root
rm -rf ~postgres/10
/usr/pgsql-10/bin/postgresql-10-setup initdb
Initializing database ... OK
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

setting 3.1.3 all review 'Ensure the logging collector is enabled (Scored)' 'part of it is file content or output, not a command; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
service postgresql-9.6 restart
Stopping postgresql-9.6 service:                           [  OK  ]
Starting postgresql-9.6 service:                           [  OK  ]
:
CIS_COMMANDS

setting 3.2 all review 'Ensure the PostgreSQL Audit Extension (pgAudit) is enabled (Scored)' 'part of it is file content or output, not a command; a command was rejoined from several lines; it also needs file content or a setting that is not a command; it uses a value that you have to set first' <<'CIS_COMMANDS'
set -e
yum -y install pgaudit12_10
Loaded plugins: fastestmirror
Setting up Install Process
Loading mirror speeds from cached hostfile
 * base: mirror.vtti.vt.edu
 * extras: mirror.cogentco.com
 * updates: bay.uchicago.edu
Resolving Dependencies
--> Running transaction check
---> Package pgaudit12_10.x86_64 0:1.2.0-1.rhel6 will be installed
--> Finished Dependency Resolution
Dependencies Resolved ================================================================================
 Package            Arch           Version                 Repository
Size ================================================================================
Installing:
 pgaudit12_10         x86_64         1.2.0-1.rhel6           pgdg10        20 k
Transaction Summary ================================================================================
Install       1 Package(s)
Total download size: 18 k
Installed size: 41 k
Downloading Packages:
pgaudit12_10-1.2.0-1.rhel6.x86_64.rpm                    |  20 kB     00:00 Running rpm_check_debug
Running Transaction Test
Transaction Test Succeeded
Running Transaction
  Installing : pgaudit12_10-1.2.0-1.rhel6.x86_64
1/1
  Verifying  : pgaudit12_10-1.2.0-1.rhel6.x86_64
1/1
Installed:
  pgaudit12_10.x86_64 0:1.2.0-1.rhel6
Complete!

vi ${PGDATA}/postgresql.conf

for this example we are logging the ddl and write operations pgaudit.log='ddl,write'

whoami
root
systemctl restart postgresql-10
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
[root@instance-1 ~]# whoami
root
[root@instance-1 ~]# yum -y install postgresql10-devel
[snip]
Running transaction
  Installing : libicu-devel-50.1.2-17.el7.x86_64
1/2
  Installing : postgresql10-devel-10.7-1PGDG.rhel7.x86_64
2/2
  Verifying  : postgresql10-devel-10.7-1PGDG.rhel7.x86_64
1/2
  Verifying  : libicu-devel-50.1.2-17.el7.x86_64
2/2
Installed:
  postgresql10-devel.x86_64 0:10.7-1PGDG.rhel7
Dependency Installed:
  libicu-devel.x86_64 0:50.1.2-17.el7
[root@instance-1 ~]# curl -L -o pg_permission_1.1.tgz https://github.com/cybertec-postgresql/pg_permission/archive/REL_1_1.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time Current
                                 Dload  Upload   Total   Spent    Left  Speed 100   142    0   142    0     0    581      0 --:--:-- --:--:-- --:--:--
579
  0     0    0  9437    0     0  24799      0 --:--:-- --:--:-- --:--:--24799
[root@instance-1 ~]# tar xf pg_permission_1.1.tgz
[root@instance-1 ~]# cd pg_permission-REL_1_1/
[root@instance-1 ~]# which pg_config
/usr/bin/which: no pg_config in (/usr/local/bin:/bin:/usr/bin:/usr/local/sbin:/usr/sbin)
[root@instance-1 ~]# export PATH=/usr/pgsql-10/bin:$PATH
[root@instance-1 ~]# which pg_config
/usr/pgsql-10/bin/pg_config
[root@instance-1 ~]# make install
/usr/bin/mkdir -p '/usr/pgsql-10/share/extension'
/usr/bin/mkdir -p '/usr/pgsql-10/share/extension'
/usr/bin/mkdir -p '/usr/pgsql-10/doc/extension'
/usr/bin/install -c -m 644 .//pg_permissions.control '/usr/pgsql-10/share/extension/'
/usr/bin/install -c -m 644 .//pg_permissions--*.sql  '/usr/pgsql-10/share/extension/'
/usr/bin/install -c -m 644 .//README.pg_permissions '/usr/pgsql-10/doc/extension/'
[root@instance-1 ~]# su - postgres
whoami
postgres
psql -c "create extension pg_permissions;"
CREATE EXTENSION
:
CIS_COMMANDS

setting 4.7 all review 'Ensure the set_user extension is installed (Not Scored)' 'CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
whoami
root
yum -y install postgresql10-devel
Loaded plugins: fastestmirror
Setting up Install Process
Loading mirror speeds from cached hostfile
 * base: mirror.cisp.com
 * extras: packages.oit.ncsu.edu
 * updates: mirror.cisp.com
Resolving Dependencies
--> Running transaction check
---> Package postgresql10-devel.x86_64 0:10.6-1PGDG.rhel6 will be installed
--> Finished Dependency Resolution
Dependencies Resolved ===========================================================================================================
 Package                        Arch               Version
Repository          Size ===========================================================================================================
Installing:
 postgresql10-devel             x86_64             10.6-1PGDG.rhel6
pgdg10             1.7 M
Transaction Summary ===========================================================================================================
Install       1 Package(s)
Total download size: 1.9 M
Installed size: 8.8 M
Downloading Packages:
postgresql10-devel-10.6-1PGDG.rhel6.x86_64.rpm
| 1.9 MB     00:01
Running rpm_check_debug
Running Transaction Test
Transaction Test Succeeded
Running Transaction
Warning: RPMDB altered outside of yum.
  Installing : postgresql10-devel-10.6-1PGDG.rhel6.x86_64
1/1
  Verifying  : postgresql10-devel-10.6-1PGDG.rhel6.x86_64
1/1
Installed:
  postgresql10-devel.x86_64 0:10.6-1PGDG.rhel6
Complete!
$
curl https://codeload.github.com/pgaudit/set_user/tar.gz/REL1_6_1 > set_user-1.6.1.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time Current
                                 Dload  Upload   Total   Spent    Left  Speed 100 14916    0 14916    0     0  57215      0 --:--:-- --:--:-- --:--:-- 184k
$
tar xf set_user-1.6.1.tgz
cd set_user-REL1_6_1
export PATH=/usr/pgsql-10/bin:$PATH
[root@centos6 set_user-REL1_6_1]# make USE_PGXS=1
gcc -Wall -Wmissing-prototypes -Wpointer-arith -Wdeclaration-after-statement -Wendif-labels -Wmissing-format-attribute -Wformat-security -fno-strict-aliasing -fwrapv -O2 -g -pipe -Wall -Wp,-D_FORTIFY_SOURCE=2 -fexceptions -fstack-protector --param=ssp-buffer-size=4 -m64 -mtune=generic -fPIC -I. -I./ -I/usr/pgsql-10/include/server -I/usr/pgsql-10/include/internal -D_GNU_SOURCE -I/usr/include/libxml2  -I/usr/include  -c -o set_user.o set_user.c
gcc -Wall -Wmissing-prototypes -Wpointer-arith -Wdeclaration-after-statement -Wendif-labels -Wmissing-format-attribute -Wformat-security -fno-strict-aliasing -fwrapv -O2 -g -pipe -Wall -Wp,-D_FORTIFY_SOURCE=2 -fexceptions -fstack-protector --param=ssp-buffer-size=4 -m64 -mtune=generic -fPIC -L/usr/pgsql-10/lib -Wl,--as-needed  -L/usr/lib64 -Wl,--as-needed -Wl,-rpath,'/usr/pgsql-10/lib',--enable-new-dtags -lm  -shared -o set_user.so set_user.o
[root@centos6 set_user-REL1_6_1]# make USE_PGXS=1 install
/bin/mkdir -p '/usr/pgsql-10/share/extension'
/bin/mkdir -p '/usr/pgsql-10/share/extension'
/bin/mkdir -p '/usr/pgsql-10/lib'
/usr/bin/install -c -m 644 "set_user.h" /usr/pgsql-10/include /usr/bin/install -c -m 644 .//set_user.control '/usr/pgsql-10/share/extension/'
/usr/bin/install -c -m 644 .//set_user--1.6.sql .//set_user--1.5--1.6.sql .//set_user--1.4--1.5.sql .//set_user--1.1--1.4.sql .//set_user--1.0--1.1.sql '/usr/pgsql-10/share/extension/'
/usr/bin/install -c -m 755  set_user.so '/usr/pgsql-10/lib/'

whoami
root
vi ~postgres/10/data/postgresql.conf
load set_user libs before anything else
shared_preload_libraries = 'set_user, other_libs'
systemctl restart postgresql-10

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
psql (10.7)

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
psql (10.6)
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

setting 6.7 all review 'Ensure FIPS 140-2 OpenSSL Cryptography Is Used (Scored)' 'part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
yum -y install dracut-fips
Loaded plugins: fastestmirror
Loading mirror speeds from cached hostfile
[snip]
Resolving Dependencies
--> Running transaction check
---> Package dracut-fips.x86_64 0:033-554.el7 will be installed
--> Processing Dependency: hmaccalc for package: dracut-fips-033-554.el7.x86_64
--> Running transaction check
---> Package hmaccalc.x86_64 0:0.9.13-4.el7 will be installed
--> Finished Dependency Resolution
Dependencies Resolved
 Package                      Arch                    Version Repository             Size
Installing:
 dracut-fips                  x86_64                  033-554.el7
base                   61 k
Installing for dependencies:
 hmaccalc                     x86_64                  0.9.13-4.el7 base                   26 k
Transaction Summary
Install  1 Package (+1 Dependent package)
Total download size: 87 k
Installed size: 107 k
Downloading packages:
[snip]
Running transaction check
Running transaction test
Transaction test succeeded
Running transaction
  Installing : hmaccalc-0.9.13-4.el7.x86_64
1/2
  Installing : dracut-fips-033-554.el7.x86_64
2/2
  Verifying  : hmaccalc-0.9.13-4.el7.x86_64
1/2
  Verifying  : dracut-fips-033-554.el7.x86_64
2/2
Installed:
  dracut-fips.x86_64 0:033-554.el7
Dependency Installed:
  hmaccalc.x86_64 0:0.9.13-4.el7
Complete!

dracut -f

# If booting from BIOS
grub2-mkconfig -o /boot/grub2/grub.cfg
# If booting from EFI
grub2-mkconfig -o /boot/efi/EFI/centos/grub.cfg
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
 password_encryption = scram-sha-256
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
-D ~postgres/10/data \
-P -v -R -Xs \
:
CIS_COMMANDS

setting 8.3 all review 'Ensure the backup and restore tool, '\''pgBackRest'\'', is installed and configured (Not Scored)' 'CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
whoami
root
# Loaded plugins: fastestmirror
Loading mirror speeds from cached hostfile
 * base: mirror.cc.columbia.edu
 * epel: mirror.us.leaseweb.net
 * extras: mirror.es.its.nyu.edu
 * updates: mirror.cogentco.com
Resolving Dependencies
[snip]
Dependencies Resolved =================================================================================================================
 Package                               Arch               Version
Repository          Size =================================================================================================================
Installing:
 pgbackrest                            x86_64             2.10-1.rhel7 pgdg10             241 k
Installing for dependencies:
 mailcap                               noarch             2.1.41-2.el7
base                31 k
 perl-Business-ISBN                    noarch             2.06-2.el7
base                25 k
 perl-Business-ISBN-Data               noarch             20120719.001-2.el7 base                24 k
 perl-Compress-Raw-Bzip2               x86_64             2.061-3.el7
base                32 k
 perl-Compress-Raw-Zlib                x86_64             1:2.061-4.el7
base                57 k
 perl-DBD-Pg                           x86_64             2.19.3-4.el7
base               195 k
 perl-DBI                              x86_64             1.627-4.el7
base               802 k
 perl-Data-Dumper                      x86_64             2.145-3.el7
base                47 k
 perl-Digest                           noarch             1.17-245.el7
base                23 k
 perl-Digest-MD5                       x86_64             2.52-3.el7
base                30 k
 perl-Digest-SHA                       x86_64             1:5.85-4.el7
base                58 k
 perl-Encode-Locale                    noarch             1.03-5.el7
base                16 k
 perl-File-Listing                     noarch             6.04-7.el7
base                13 k
 perl-HTML-Parser                      x86_64             3.71-4.el7
base               115 k
 perl-HTML-Tagset                      noarch             3.20-15.el7
base                18 k
 perl-HTTP-Cookies                     noarch             6.01-5.el7
base                26 k
 perl-HTTP-Daemon                      noarch             6.01-8.el7
base                21 k
 perl-HTTP-Date                        noarch             6.02-8.el7
base                14 k
 perl-HTTP-Message                     noarch             6.06-6.el7
base                82 k
 perl-HTTP-Negotiate                   noarch             6.01-5.el7
base                17 k
 perl-IO-Compress                      noarch             2.061-2.el7
base               260 k
 perl-IO-HTML                          noarch             1.00-2.el7
base                23 k
 perl-IO-Socket-IP                     noarch             0.21-5.el7
base                36 k
 perl-IO-Socket-SSL                    noarch             1.94-7.el7
base               115 k
 perl-JSON-PP                          noarch             2.27202-2.el7
base                55 k
 perl-LWP-MediaTypes                   noarch             6.02-2.el7
base                24 k
 perl-Mozilla-CA                       noarch             20130114-5.el7 base                11 k
 perl-Net-Daemon                       noarch             0.48-5.el7
base                51 k
 perl-Net-HTTP                         noarch             6.06-2.el7
base                29 k
 perl-Net-LibIDN                       x86_64             0.12-15.el7
base                28 k
 perl-Net-SSLeay                       x86_64             1.55-6.el7
base               285 k
 perl-PlRPC                            noarch             0.2020-14.el7
base                36 k
 perl-TimeDate                         noarch             1:2.30-2.el7
base                52 k
 perl-URI                              noarch             1.60-9.el7
base               106 k
 perl-WWW-RobotRules                   noarch             6.02-5.el7
base                18 k
 perl-XML-LibXML                       x86_64             1:2.0018-5.el7 base               373 k
 perl-XML-NamespaceSupport             noarch             1.11-10.el7
base                18 k
 perl-XML-SAX                          noarch             0.99-9.el7
base                63 k
 perl-XML-SAX-Base                     noarch             1.08-7.el7
base                32 k
 perl-libwww-perl                      noarch             6.05-2.el7
base               205 k
 perl-version                          x86_64             3:0.99.07-3.el7 base                84 k
Transaction Summary ===================================================================================================================
Install  1 Package (+41 Dependent packages)
Total download size: 3.7 M
Installed size: 9.4 M
[snip]
Running transaction check
Running transaction test
Transaction test succeeded
Running transaction
[snip]
Installed:
  pgbackrest.x86_64 0:2.10-1.rhel7
Dependency Installed:
  mailcap.noarch 0:2.1.41-2.el7                               perl-Business-ISBN.noarch 0:2.06-2.el7
  perl-Business-ISBN-Data.noarch 0:20120719.001-2.el7         perl-Compress-Raw-Bzip2.x86_64 0:2.061-3.el7
  perl-Compress-Raw-Zlib.x86_64 1:2.061-4.el7                 perl-DBD-Pg.x86_64 0:2.19.3-4.el7
  perl-DBI.x86_64 0:1.627-4.el7                               perl-Data-Dumper.x86_64 0:2.145-3.el7
  perl-Digest.noarch 0:1.17-245.el7                           perl-Digest-MD5.x86_64 0:2.52-3.el7
  perl-Digest-SHA.x86_64 1:5.85-4.el7                         perl-Encode-Locale.noarch 0:1.03-5.el7
  perl-File-Listing.noarch 0:6.04-7.el7                       perl-HTML-Parser.x86_64 0:3.71-4.el7
  perl-HTML-Tagset.noarch 0:3.20-15.el7                       perl-HTTP-Cookies.noarch 0:6.01-5.el7
  perl-HTTP-Daemon.noarch 0:6.01-8.el7                        perl-HTTP-Date.noarch 0:6.02-8.el7
  perl-HTTP-Message.noarch 0:6.06-6.el7                       perl-HTTP-Negotiate.noarch 0:6.01-5.el7
  perl-IO-Compress.noarch 0:2.061-2.el7                       perl-IO-HTML.noarch 0:1.00-2.el7
  perl-IO-Socket-IP.noarch 0:0.21-5.el7                       perl-IO-Socket-SSL.noarch 0:1.94-7.el7
  perl-JSON-PP.noarch 0:2.27202-2.el7                         perl-LWP-MediaTypes.noarch 0:6.02-2.el7
  perl-Mozilla-CA.noarch 0:20130114-5.el7                     perl-Net-Daemon.noarch 0:0.48-5.el7
  perl-Net-HTTP.noarch 0:6.06-2.el7                           perl-Net-LibIDN.x86_64 0:0.12-15.el7
  perl-Net-SSLeay.x86_64 0:1.55-6.el7                         perl-PlRPC.noarch 0:0.2020-14.el7
  perl-TimeDate.noarch 1:2.30-2.el7                           perl-URI.noarch 0:1.60-9.el7
  perl-WWW-RobotRules.noarch 0:6.02-5.el7                     perl-XML-LibXML.x86_64 1:2.0018-5.el7
  perl-XML-NamespaceSupport.noarch 0:1.11-10.el7              perl-XML-SAX.noarch 0:0.99-9.el7
  perl-XML-SAX-Base.noarch 0:1.08-7.el7                       perl-libwww-perl.noarch 0:6.05-2.el7
  perl-version.x86_64 3:0.99.07-3.el7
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
