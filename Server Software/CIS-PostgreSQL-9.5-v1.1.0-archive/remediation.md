# Remediation steps - CIS PostgreSQL 9.5 Benchmark v1.1.0 (archived)

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 Ensure packages are obtained from authorized repositories (Not Scored)

Level: L1

Alter the configured repositories so they only include valid and authorized sources of
packages.
Here is an example of adding an authorized repository:
1. Install the PGDG repository RPM from yum.postgresql.org

```text
$ rpm -ivh https://download.postgresql.org/pub/repos/yum/9.5/redhat/rhel-6-x86_64/pgdg-centos95-9.5-3.noarch.rpm
Retrieving https://download.postgresql.org/pub/repos/yum/9.5/redhat/rhel-6-x86_64/pgdg-centos95-9.5-3.noarch.rpm
warning: /var/tmp/rpm-tmp.DAPqyf: Header V4 DSA/SHA1 Signature, key ID
442df0f8: NOKEY
Preparing...         ########################################### [100%]
   1:pgdg-centos95   ########################################### [100%]
```

2. Verify the repository has been added and is enabled.

```text
$ yum repolist all | grep enabled:
base                    CentOS-6 - Base                 enabled: 6,696 extras                  CentOS-6 - Extras               enabled:    62 updates                 CentOS-6 - Updates              enabled:   581 pgdg                    PostgreSQL 9.5 6 - x86_64       enabled:   406
```

## 1.2 Ensure Installation of Binary Packages (Not Scored)

Level: L1

If the version of PostgreSQL installed is not 9.5.x, the packages may be uninstalled using
this command:

```text
$ whoami
root
$ yum remove $(rpm -qa|grep postgres)
```

The next recommendation "1.3 Ensure Installation of Community Packages" describes how
to explicitly choose which version of PostgreSQL to install, regardless of Linux distribution
association.

## 1.3 Ensure Installation of Community Packages (Not Scored)

Level: L1

The following example blocks the outdated distro packages, adds the PGDG repository RPM
for PostgreSQL version 9.6, and installs the client-server-contributions rpms to the host
where you want to install the RDBMS:

```text
$ whoami
root
$ vi /etc/yum.repos.d/CentOS-Base.repo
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
```

Using a web browser, go to http://yum.postgresql.org and navigate to the repo download
link for your OS and version:

```text
$ whoami
root
$ yum -y install https://download.postgresql.org/pub/repos/yum/9.6/redhat/rhel-6-x86_64/pgdg-centos96-9.6-3.noarch.rpm
```

Finally, install the PostgreSQL packages:

```text
$ whoami
root
$ yum -y groupinstall "PostgreSQL Database Server 9.6 PGDG"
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
```

Note: The above-mentioned example is referenced as an illustration only. Package names
and versions may differ.

## 1.4 Ensure Service Runlevel Is Registered And Set Correctly (Scored)

Level: L1

Irrespective of package source, PostgreSQL services can be identified because it typically
includes the text string "postgresql". Correct installs automatically register the service
although it may still be off. Multiple instances of PostgreSQL services often distinguish
themselves using a version number. Unregistered services must be added before its
runlevel can be administrated.

```text
$ whoami
root
$ chkconfig --add postgresql-9.5 <-- registers if not already
$ chkconfig --level 3 postgresql-9.5 on
$ chkconfig --list | grep postgres
postgresql-9.5  0:off 1:off 2:off 3:on 4:off 5:off 6:off
```

## 1.5 Ensure Data Cluster Initialized Successfully (Scored)

Level: L1

Attempting to instantiate a data cluster to an existing non-empty directory will fail:

```text
$ whoami
root
$ service postgresql-9.5 initdb
Data directory is not empty!
[root@pg1_centos ~]#                                       [FAILED]
```

In the case of a cluster instantiation failure, one must delete/remove the entire data cluster
directory and repeat the initdb command:

```text
$ whoami
root
$ rm -rf ~postgres/9.5
$ service postgresql-9.5 initdb
Initializing database:                                     [  OK  ]
```

## 2.1 Ensure the file permissions mask is correct (Scored)

Level: L1

Depending upon the postgres user's environment, the umask is typically set in the
initialization file .bash_profile, but may also be set in .profile or .bashrc. To set the
umask, add the following to the appropriate profile file:

```text
$ whoami
postgres
$ cd ~
$ ls -ld .{bash_profile,profile,bashrc}
ls: cannot access .profile: No such file or directory
ls: cannot access .bashrc: No such file or directory
-rwx------. 1 postgres postgres 267 Aug 14 12:59 .bash_profile
$ echo "umask 077" >> .bash_profile
$ source .bash_profile
$ umask
077
```

## 2.2 Ensure the PostgreSQL pg_wheel group membership is correct (Scored)

Level: L1

If the pg_wheel group does not exist, use the following command to create it:

```text
$ whoami
root
$ groupadd pg_wheel && getent group pg_wheel
pg_wheel:x:502:
```

Note: that your system's group number may not be 502. That's OK.
Adding the postgres user to the newly created group is done by issuing:

```text
$ whoami
root
$ gpasswd -a postgres pg_wheel
Adding user postgres to group pg_wheel
$ # verify membership
$ awk -F':' '/pg_wheel/{print $4}' /etc/group
postgres
```

Removing a user account from the 'pg_wheel' group is achieved by executing the following
command:

```text
$ whoami
root
$ gpasswd -d pg_wheel postgres
Removing user postgres from group pg_wheel
$ # verify the user was removed
$ awk -F':' '/pg_wheel/{print $4}' /etc/group
$
```

## 3.1.2 Ensure the log destinations are set correctly (Scored)

Level: L1

Execute the following SQL statement(s) to remediate this setting (in this example, setting
the log destination to csvlog):

```text
postgres=# alter system set log_destination = 'csvlog';
ALTER SYSTEM
postgres=# select pg_reload_conf();
 pg_reload_conf
----------------
 t
(1 row)
```

Note: If more than one log destination is to be used, set this parameter to a list of desired
log destinations separated by commas (e.g. 'csvlog, stderr').

## 3.1.3 Ensure the logging collector is enabled (Scored)

Level: L1

Execute the following SQL statement(s) to remediate this setting:

```text
postgres=# alter system set logging_collector = 'on';
ALTER SYSTEM
```

Unfortunately, this setting can only be changed at server (re)start. As root, restart the
PostgreSQL service for this change to take effect:

```text
$ service postgresql-9.5 restart
Stopping postgresql-9.5 service:                           [  OK  ]
Starting postgresql-9.5 service:                           [  OK  ]
```

## 3.1.4 Ensure the log file destination directory is set correctly (Scored)

Level: L1

Execute the following SQL statement(s) to remediate this setting:

```text
postgres=# alter system set log_directory='pg_log';
ALTER SYSTEM
postgres=# select pg_reload_conf();
 pg_reload_conf
----------------
 t
(1 row)
postgres=# show log_directory;
 log_directory
---------------
 logs
(1 row)
```

Note: The use of logs, above, is an example. This should be set to an appropriate path as
defined by your organization's logging requirements.

## 3.1.5 Ensure the filename pattern for log files is set correctly (Scored)

Level: L1

Execute the following SQL statement(s) to remediate this setting:

```text
postgres=# alter system set log_filename='postgresql-%Y%m%d.log';
ALTER SYSTEM
postgres=# select pg_reload_conf();
 pg_reload_conf
----------------
 t
(1 row)
postgres=# show log_filename;
   log_filename
-------------------
 postgresql-%Y%m%d.log
(1 row)
```

Note: In this example, a new logfile will be created for each day (e.g. postgresql-
20180901.log)

## 3.1.6 Ensure the log file permissions are set correctly (Scored)

Level: L1

Execute the following SQL statement(s) to remediate this setting (with the example
assuming a desired value of 0600):

```text
postgres=# alter system set log_file_mode = '0600';
ALTER SYSTEM
postgres=# select pg_reload_conf();
 pg_reload_conf
----------------
 t
(1 row)
postgres=# show log_file_mode;
 log_file_mode
---------------
 0600
(1 row)
```

## 3.1.7 Ensure 'log_truncate_on_rotation' is enabled (Scored)

Level: L1

Execute the following SQL statement(s) to remediate this setting:

```text
postgres=# alter system set log_truncate_on_rotation = 'off';
ALTER SYSTEM
postgres=# select pg_reload_conf();
 pg_reload_conf
----------------
 t
(1 row)
postgres=# show log_truncate_on_rotation;
 log_truncate_on_rotation
--------------------------
 off
(1 row)
```

## 3.1.8 Ensure the maximum log file lifetime is set correctly (Scored)

Level: L1

Execute the following SQL statement(s) to remediate this setting (in this example, setting it
to one hour):

```text
postgres=# alter system set log_rotation_age='1h';
ALTER SYSTEM
postgres=# select pg_reload_conf();
 pg_reload_conf
----------------
 t
(1 row)
```

## 3.1.9 Ensure the maximum log file size is set correctly (Scored)

Level: L1

Execute the following SQL statement(s) to remediate this setting (in this example, setting it
to 1GB):

```text
postgres=# alter system set log_rotation_size = '1GB';
ALTER SYSTEM
postgres=# select pg_reload_conf();
 pg_reload_conf
----------------
 t
(1 row)
```

## 3.1.10 Ensure the correct syslog facility is selected (Scored)

Level: L1

Execute the following SQL statement(s) to remediate this setting (in this example, setting it
to the LOCAL1 facility):

```text
postgres=# alter system set syslog_facility = 'LOCAL1';
ALTER SYSTEM
postgres=# select pg_reload_conf();
 pg_reload_conf
----------------
 t
(1 row)
```

## 3.1.11 Ensure the program name for PostgreSQL syslog messages is correct (Scored)

Level: L1

Execute the following SQL statement(s) to remediate this setting (in this example,
assuming a program name of "pg95"):

````text
postgres=# alter system set syslog_ident = 'pg95';
ALTER SYSTEM
postgres=# select pg_reload_conf();
 pg_reload_conf
----------------
 t
(1 row)
postgres=# show syslog_ident;
 syslog_ident
--------------
 pg95
(1 row)```
````

## 3.1.12 Ensure the correct messages are sent to the database client (Not Scored)

Level: L1

Execute the following SQL statement(s) to remediate the setting (in this example, to
notice):

```text
postgres=# alter system set client_min_messages = 'notice';
ALTER SYSTEM
postgres=# select pg_reload_conf();
 pg_reload_conf
----------------
 t
(1 row)
```

## 3.1.13 Ensure the correct messages are written to the server log (Not Scored)

Level: L1

Execute the following SQL statement(s) as superuser to remediate this setting (in this
example, to set it to warning):

```text
postgres=# alter system set log_min_messages = 'warning';
ALTER SYSTEM
postgres=# select pg_reload_conf();
 pg_reload_conf
----------------
 t
(1 row)
```

## 3.1.14 Ensure the correct SQL statements generating errors are recorded (Not Scored)

Level: L1

Execute the following SQL statement(s) as superuser to remediate this setting (in the
example, to error):

```text
postgres=# alter system set log_min_error_statement = 'error';
ALTER SYSTEM
postgres=# select pg_reload_conf();
 pg_reload_conf
----------------
 t
(1 row)
```

## 3.1.15 Ensure 'log_min_duration_statement' is disabled (Scored)

Level: L1

Execute the following SQL statement(s) as superuser to remediate this setting (in this
example, to -1):

```text
postgres=# alter system set log_min_duration_statement = -1;
ALTER SYSTEM
postgres=# select pg_reload_conf();
 pg_reload_conf
----------------
 t
(1 row)
```

## 3.1.16 Ensure 'debug_print_parse' is disabled (Scored)

Level: L1

Execute the following SQL statement(s) to remediate this setting:

```text
postgres=# alter system set debug_print_parse='off';
ALTER SYSTEM
postgres=# select pg_reload_conf();
 pg_reload_conf
----------------
 t
(1 row)
```

## 3.1.17 Ensure 'debug_print_rewritten' is disabled (Scored)

Level: L1

Execute the following SQL statement(s) to disable this setting:

```text
postgres=# alter system set debug_print_rewritten = 'off';
ALTER SYSTEM
postgres=# select pg_reload_conf();
 pg_reload_conf
----------------
 t
(1 row)
```

## 3.1.18 Ensure 'debug_print_plan' is disabled (Scored)

Level: L1

Execute the following SQL statement(s) to disable this setting:

```text
postgres=# alter system set debug_print_plan = 'off';
ALTER SYSTEM
postgres=# select pg_reload_conf();
 pg_reload_conf
----------------
 t
(1 row)
```

## 3.1.19 Ensure 'debug_pretty_print' is enabled (Scored)

Level: L1

Execute the following SQL statement(s) to enable this setting:

```text
postgres=# alter system set debug_pretty_print = 'on';
ALTER SYSTEM
postgres=# select pg_reload_conf();
 pg_reload_conf
----------------
 t
(1 row)
```

## 3.1.20 Ensure 'log_checkpoints' is enabled (Scored)

Level: L1

Execute the following SQL statement(s) to enable this setting:

```text
postgres=# alter system set log_checkpoints = 'on';
ALTER SYSTEM
postgres=# select pg_reload_conf();
 pg_reload_conf
----------------
 t
(1 row)
```

## 3.1.21 Ensure 'log_connections' is enabled (Scored)

Level: L1

Execute the following SQL statement(s) to enable this setting:

```text
postgres=# alter system set log_connections = 'on';
ALTER SYSTEM
postgres=# select pg_reload_conf();
 pg_reload_conf
----------------
 t
(1 row)
```

## 3.1.22 Ensure 'log_disconnections' is enabled (Scored)

Level: L1

Execute the following SQL statement(s) to enable this setting:

```text
postgres=# alter system set log_disconnections = 'on';
ALTER SYSTEM
postgres=# select pg_reload_conf();
 pg_reload_conf
----------------
 t
(1 row)
```

## 3.1.23 Ensure 'log_duration' is enabled (Scored)

Level: L1

Execute the following SQL statement(s) as superuser to remediate this setting:

```text
postgres=# alter system set log_duration = `on`;
ALTER SYSTEM
postgres=# select pg_reload_conf();
 pg_reload_conf
----------------
 t
(1 row)
```

## 3.1.24 Ensure 'log_error_verbosity' is set correctly (Not Scored)

Level: L1

Execute the following SQL statement(s) as superuser to remediate this setting (in this
example, to verbose):

```text
postgres=# alter system set log_error_verbosity = 'verbose';
ALTER SYSTEM
postgres=# select pg_reload_conf();
 pg_reload_conf
----------------
 t
(1 row)
```

## 3.1.25 Ensure 'log_hostname' is set correctly (Scored)

Level: L1

Execute the following SQL statement(s) to remediate this setting (in this example, to off):

```text
postgres=# alter system set log_hostname='off';
ALTER SYSTEM
postgres=# select pg_reload_conf();
 pg_reload_conf
----------------
 t
(1 row)
```

## 3.1.26 Ensure 'log_line_prefix' is set correctly (Not Scored)

Level: L1

Execute the following SQL statement(s) to remediate this setting:

```text
postgres=# alter system set log_line_prefix = '%t [%p]: [%l-1] db=%d,user=%u,app=%a,client=%h';
ALTER SYSTEM
postgres=# select pg_reload_conf();
 pg_reload_conf
----------------
 t
(1 row)
```

## 3.1.27 Ensure 'log_lock_waits' is enabled (Scored)

Level: L1

Execute the following SQL statement(s) to remediate this setting:

```text
postgres=# alter system set log_lock_waits = 'on';
ALTER SYSTEM
postgres=# select pg_reload_conf();
 pg_reload_conf
----------------
 t
(1 row)
```

## 3.1.28 Ensure 'log_statement' is set correctly (Scored)

Level: L1

Execute the following SQL statement(s) as superuser to remediate this setting:

```text
postgres=# alter system set log_statement='ddl';
ALTER SYSTEM
postgres=# select pg_reload_conf();
 pg_reload_conf
----------------
 t
(1 row)
```

## 3.1.29 Ensure all temporary files are logged (Scored)

Level: L1

Execute the following SQL statement(s) as superuser to remediate this setting:

```text
postgres=# alter system set log_temp_files = 0;
ALTER SYSTEM
postgres=# select pg_reload_conf();
 pg_reload_conf
----------------
 t
(1 row)
```

## 3.1.30 Ensure 'log_timezone' is set correctly (Scored)

Level: L1

Execute the following SQL statement(s) to remediate this setting:

```text
postgres=# alter system set log_timezone = 'GMT';
ALTER SYSTEM
postgres=# select pg_reload_conf();
 pg_reload_conf
----------------
 t
(1 row)
```

## 3.1.31 Ensure 'log_parser_stats' is disabled (Scored)

Level: L1

Execute the following SQL statement(s) as superuser to remediate this setting:

```text
postgres=# alter system set log_parser_stats = 'off';
ALTER SYSTEM
postgres=# select pg_reload_conf();
 pg_reload_conf
----------------
 t
(1 row)
```

## 3.1.32 Ensure 'log_planner_stats' is disabled (Scored)

Level: L1

Execute the following SQL statement(s) as superuser to remediate this setting:

```text
postgres=# alter system set log_planner_stats = 'off';
ALTER SYSTEM
postgres=# select pg_reload_conf();
 pg_reload_conf
----------------
 t
(1 row)
```

## 3.1.33 Ensure 'log_executor_stats' is disabled (Scored)

Level: L1

Execute the following SQL statement(s) as superuser to remediate this setting:

```text
postgres=# alter system set log_executor_stats = 'off';
ALTER SYSTEM
postgres=# select pg_reload_conf();
 pg_reload_conf
----------------
 t
(1 row)
```

## 3.1.34 Ensure 'log_statement_stats' is disabled (Scored)

Level: L1

Execute the following SQL statement(s) as superuser to remediate this setting:

```text
postgres=# alter system set log_statement_stats = 'off';
ALTER SYSTEM
postgres=# select pg_reload_conf();
 pg_reload_conf
----------------
 t
(1 row)
```

## 3.2 Ensure the PostgreSQL Audit Extension (pgAudit) is enabled (Scored)

Level: L1

To install and enable pgAudit, simply install the appropriate rpm from the PGDG repo:

```text
$ yum -y install pgaudit_95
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
```

pgAudit is now installed and ready to be configured. Next, we need to alter the
postgresql.conf configuration file to:
• enable pgAudit as an extension in the shared_preload_libraries parameter
• indicate which classes of statements we want to log via the pgaudit.log parameter
and, finally, restart the PostgreSQL service:

```text
$ vi ${PGDATA}/postgresql.conf
```

Find the shared_preload_libraries entry, and add 'pgaudit' to it (preserving any existing
entries):

```text
shared_preload_libraries = 'pgaudit'
OR
shared_preload_libraries = 'pgaudit,somethingelse'
```

Now, add a new pgaudit-specific entry:

```text
# for this example we are logging the ddl and write operations pgaudit.log='ddl,write'
```

Restart the PostgreSQL server for changes to take affect:

```text
$ whoami
root
$ service postgresql-9.5 restart
Stopping postgresql-9.5 service:                           [  OK  ]
Starting postgresql-9.5 service:                           [  OK  ]
```

## 4.1 Ensure sudo is configured correctly (Scored)

Level: L1

As superuser root, execute the command visudo to edit the /etc/sudoers file so the
following line is present:

```text
%pg_wheel ALL= /bin/su - postgres
```

This grants any Operating System user that is a member of the pg_wheel group to use sudo
to become the postgres user.
Ensure that all Operating System user's that need such access are members of the group as
detailed earlier in this benchmark.

## 4.2 Ensure valid public keys are installed (Scored)

Level: L1

For demonstration purposes, the following example highlights the various issues one must
consider and is just one of many methods that can be used to install and use a public SSH
key. It is recommended that a configuration management tool, such as Puppet, be used as
part of a larger, and automated, provisioning process where there are many DBAs
authorized to administrate multiple servers.
After creating your SSH public/private key pair, login as root on the PostgreSQL server and
assign a temporary password to the postgres user account.
Copy the SSH public key from your key pair to the PostgreSQL server. This step will prompt
you for the temporary password you set above:

```text
ssh -copy -id -i $HOME/.ssh/id_rsa.pub postgres@<remote host>
```

Now that your SSH public key is in place, test that you can SSH to the PostgreSQL server
without being prompted for a password:

```text
ssh postgres@<remote host>
```

Upon successful login without being prompted for a password, one can now lock the
postgres account to prevent future logins via password:

```text
passwd -l postgres
```

New public keys can be added by editing the postgres account's authorization file directly:

```text
ssh postgres@<remote host>
vim $HOME/.ssh/authorized_keys
```

Alternatively, another implementation would be to add the public key to one's own
personal account on the remote host and then sudo into postgres. Added security is
implied because you would need to supply your account password:

```text
ssh -copy -id -i $HOME/.ssh/id_rsa.pub <remote host>
ssh <remote host>
sudo su - postgres
```

## 4.3 Ensure excessive administrative privileges are revoked (Scored)

Level: L1

If any regular or application users have been granted excessive administrative rights, those
privileges should be removed immediately via the PostgreSQL ALTER ROLE SQL command.
Using the same example above, the following SQL statements revoke all unnecessary
elevated administrative privileges from the regular user appuser:

```text
$ whoami
postgres
$ psql -c "ALTER ROLE appuser NOSUPERUSER;"
ALTER ROLE
$ psql -c "ALTER ROLE appuser NOCREATEROLE;"
ALTER ROLE
$ psql -c "ALTER ROLE appuser NOCREATEDB;"
ALTER ROLE
$ psql -c "ALTER ROLE appuser NOREPLICATION;"
ALTER ROLE
$ psql -c "ALTER ROLE appuser NOBYPASSRLS;"
ALTER ROLE
$ psql -c "ALTER ROLE appuser NOINHERIT;"
ALTER ROLE
```

Verify the appuser now passes your check by having no defined Attributes:

```text
$ whoami
postgres
$ psql -c "\du appuser"
          List of roles
Role name | Attributes | Member of
----------+------------+-----------
appuser   |            | {}
```

## 4.4 Ensure excessive function privileges are revoked (Scored)

Level: L1

Where possible, revoke SECURITY DEFINER on PostgreSQL functions. To change a SECURITY
DEFINER function to SECURITY INVOKER, run the following SQL:

```text
$ whoami
root
$ sudo su - postgres
$ psql -c "ALTER FUNCTION [functionname] SECURITY INVOKER;"
```

If it is not possible to revoke SECURITY DEFINER, ensure the function can be executed by
only the accounts that absolutely need such functionality:

```text
REVOKE EXECUTE ON FUNCTION delete_customer(integer,boolean) FROM appreader; REVOKE
```

Confirm that the appreader user may no longer execute the function:

```text
SELECT proname, proacl FROM pg_proc WHERE proname = 'delete_customer';
     proname     |                         proacl
-----------------+--------------------------------------------------------
 delete_customer | {=X/postgres,postgres=X/postgres,appwriter=X/postgres}
(1 row)
```

Based on output above, appreader=X/postgres no longer exists in the proacl column
results returned from query and confirms appreader is no longer granted execute privilege
on the function.

## 4.5 Ensure excessive DML privileges are revoked (Scored)

Level: L1

If a given database user has been granted excessive DML privileges for a given database
table, those privileges should be revoked immediately using the revoke SQL command.
Continuing with the example above, remove unauthorized grants for appreader user using
the revoke statement and verify the Boolean values are now false.

```text
postgres=# REVOKE INSERT, UPDATE, DELETE ON TABLE customer FROM appreader; REVOKE
postgres=# select t.tablename, u.usename,
       has_table_privilege(u.usename, t.tablename, 'select') as select,
       has_table_privilege(u.usename, t.tablename, 'insert') as insert,
       has_table_privilege(u.usename, t.tablename, 'update') as update,
       has_table_privilege(u.usename, t.tablename, 'delete') as delete
from   pg_tables t, pg_user u
where  t.tablename = 'customer'
and    u.usename in ('appwriter','appreader');
tablename |  usename  | select | insert | update | delete
----------+-----------+--------+--------+--------+--------
customer  | appwriter | t      | t      | t      | t
customer  | appreader | t      | f      | f      | f
(2 rows)
```

With the publication of CVE-2018-1058, it is also recommended that all privileges be
revoked from the public schema for all users on all databases:

```text
postgres=# REVOKE CREATE ON SCHEMA public FROM PUBLIC;
REVOKE
```

## 4.6 Ensure Row Level Security (RLS) is configured correctly (Not Scored)

Level: L1

Again, we are using the example from the PostgreSQL documentation using the example
passwd table. We will create three database roles to illustrate the workings of RLS:

```text
postgres=# CREATE ROLE admin;
CREATE ROLE
postgres=# CREATE ROLE bob;
CREATE ROLE
postgres=# CREATE ROLE alice;
CREATE ROLE
```

Now, we will insert known data into the passwd table:

```text
postgres=# INSERT INTO passwd VALUES
  ('admin','xxx',0,0,'Admin','111-222-3333',null,'/root','/bin/dash'); INSERT 0 1
postgres=# INSERT INTO passwd VALUES
  ('bob','xxx',1,1,'Bob','123-456-7890',null,'/home/bob','/bin/zsh');
INSERT 0 1
postgres=# INSERT INTO passwd VALUES
  ('alice','xxx',2,1,'Alice','098-765-4321',null,'/home/alice','/bin/zsh'); INSERT 0 1
```

And we will enable RLS on the table:

```text
postgres=# ALTER TABLE passwd ENABLE ROW LEVEL SECURITY;
ALTER TABLE
```

Now that RLS is enabled, we need to define one or more policies. Create the administrator
policy and allow it access to all rows:

```text
postgres=# CREATE POLICY admin_all ON passwd TO admin USING (true) WITH CHECK (true);
CREATE POLICY
```

Create a policy for normal users to view all rows:

```text
postgres=# CREATE POLICY all_view ON passwd FOR SELECT USING (true);
CREATE POLICY
```

Create a policy for normal users that allows them to update only their own rows and to
limit what values can be set for their login shell:

```text
postgres=# CREATE POLICY user_mod ON passwd FOR UPDATE
  USING (current_user = user_name)
  WITH CHECK (
    current_user = user_name AND
    shell IN ('/bin/bash','/bin/sh','/bin/dash','/bin/zsh','/bin/tcsh')
  );
CREATE POLICY
```

Grant all the normal rights on the table to the admin user:

```text
postgres=# GRANT SELECT, INSERT, UPDATE, DELETE ON passwd TO admin;
GRANT
```

Grant only select access on non-sensitive columns to everyone:

```text
postgres=# GRANT SELECT
  (user_name, uid, gid, real_name, home_phone, extra_info, home_dir, shell)
  ON passwd TO public;
GRANT
```

Grant update to only the sensitive columns:

```text
postgres=# GRANT UPDATE
  (pwhash, real_name, home_phone, extra_info, shell)
  ON passwd TO public;
GRANT
```

Ensure that no one has been granted Bypass RLS inadvertantly, by running the psql
display command \du+. If unauthorized users do have Bypass RLS granted then resolve this
using the ALTER ROLE\<user\>NOBYPASSRLS; command.
You can now verify that 'admin', 'bob', and 'alice' are properly restricted by querying the
passwd table as each of these roles.

## 4.7 Ensure the set_user extension is installed (Not Scored)

Level: L1

At the time this benchmark is being written, set_user is not available as a package in the
PGDG repository. As such, we will build it from source:

```text
$ whoami
root
$ yum -y install postgresql95-devel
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
$ curl https://codeload.github.com/pgaudit/set_user/tar.gz/REL1_6_1 > set_user-1.6.1.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time Current
                                 Dload  Upload   Total   Spent    Left  Speed 100 14916    0 14916    0     0  57215      0 --:--:-- --:--:-- --:--:-- 184k
$
$ tar xf set_user-1.6.1tgz
$ cd set_user-REL1_6_1
$ export PATH=/usr/pgsql-9.5/bin:$PATH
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
```

Now that set_user is installed, we need to tell PostgreSQL to load its library:

```text
$ whoami
root
$ vi ~postgres/9.5/data/postgresql.conf
# load set_user libs before anything else
shared_preload_libraries = 'set_user, other_libs'
$ service postgresql-9.5 restart
Stopping postgresql-9.5 service:                           [  OK  ]
Starting postgresql-9.5 service:                           [  OK  ]
```

And now, we can install the extension from with SQL:

```text
postgres=# select * from pg_available_extensions where name = 'set_user';
   name   | default_version | installed_version |                  comment ----------+-----------------+-------------------+--------------------------------------------
 set_user | 1.6             |                   | similar to SET ROLE but with added logging
(1 row)
postgres=# create extension set_user;
CREATE EXTENSION
postgres=# select * from pg_available_extensions where name = 'set_user';
   name   | default_version | installed_version |                  comment ----------+-----------------+-------------------+--------------------------------------------
 set_user | 1.6             | 1.6               | similar to SET ROLE but with added logging
(1 row)
```

Now, we use GRANT to configure each DBA role to allow it to use the set_user functions. In
the example below, we will configure my db user doug. (You would do this for each DBA's
normal user role.)

```text
postgres=# grant execute on function set_user(text) to doug;
GRANT
postgres=# grant execute on function set_user_u(text) to doug;
GRANT
```

Connect to PostgreSQL as yourself and verify it works as expected:

```text
$ whoami
psql
$ psql -U doug -d postgres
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
```

Once all DBA's normal user accounts have been GRANTed permission, revoke the ability to
login as the postgres (superuser) user:

```text
postgres=# alter user postgres NOLOGIN;
ALTER ROLE
```

Which results in:

```text
$ psql
psql: FATAL:  role "postgres" is not permitted to log in
$ psql -U doug -d postgres
psql (9.5.15)
```

Make sure there are no other roles that are superuser's and can still login:

```text
postgres=# SELECT rolname FROM pg_authid WHERE rolsuper and rolcanlogin;
 rolname
---------
(0 rows)
```

Verify there are no unprivileged roles that can login directly that are granted a superuser
role even if it is multiple layers removed:

```text
postgres=# DROP VIEW IF EXISTS roletree;
NOTICE:  view "roletree" does not exist, skipping
DROP VIEW
postgres=# CREATE OR REPLACE VIEW roletree AS
postgres-# WITH RECURSIVE
postgres-# roltree AS (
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
postgres-# SELECT
postgres-#   r.rolname,
postgres-#   r.roloid,
postgres-#   r.rolcanlogin,
postgres-#   r.rolsuper,
postgres-#   r.rolparents
postgres-# FROM roltree r
postgres-# ORDER BY 1;
CREATE VIEW
postgres=# SELECT
postgres-#   ro.rolname,
postgres-#   ro.roloid,
postgres-#   ro.rolcanlogin,
postgres-#   ro.rolsuper,
postgres-#   ro.rolparents
postgres-# FROM roletree ro
postgres-# WHERE (ro.rolcanlogin AND ro.rolsuper)
postgres-# OR
postgres-# (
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
```

If any roles are identified by this query, use REVOKE to correct.

## 5.1 Ensure login via "local" UNIX Domain Socket is configured correctly (Not Scored)

Level: L1

Creation of a database account that matches the local account allows PEER authentication:

```text
$ psql -c "CREATE ROLE user1 WITH LOGIN;"
CREATE ROLE
```

Execute the following as the UNIX user account, the default authentication rules should
now permit the login:

```text
$ su - user1
$ whoami
user1
$ psql -d postgres
psql (9.5.15)
Type "help" for help.
postgres=>
```

As per the host-based authentication rules in $PGDATA/pg_hba.conf, all login attempts via
UNIX DOMAIN SOCKETS are processed on the line beginning with local.
This is the minimal rule that must be in place allowing PEER connections:

```text
# TYPE  DATABASE        USER            ADDRESS                 METHOD
local   all             postgres                                peer
```

More traditionally, a rule like the following would be used to allow any local PEER
connection:

```text
# TYPE  DATABASE        USER            ADDRESS                 METHOD
local   all             all                                     peer
```

Once edited, the server process must reload the authentication file before it can take effect.
Improperly configured rules cannot update i.e. the old rules remain in place. The
PostgreSQL logs will report the outcome of the SIGHUP:

```text
postgres=# select pg_reload_conf();
 pg_reload_conf
----------------
 t
(1 row)
```

The following examples illustrate other possible configurations. The resultant "rule" of
success/failure depends upon the first matching line:

```text
# allow postgres user logins
# TYPE  DATABASE        USER            ADDRESS                 METHOD
local   all             postgres                                peer
# allow all local users
# TYPE  DATABASE        USER            ADDRESS                 METHOD
local   all             all                                     peer
# allow all local users only if they are connecting to a db named the same as their username
# e.g. if user 'bob' is connecting to a db named 'bob'
# TYPE  DATABASE        USER                                    METHOD
local   samerole        all                                     peer
# allow only local users who are members of the 'rw' role in the db
# TYPE  DATABASE        USER            ADDRESS                 METHOD
local   all             +rw                                     peer
```

## 5.2 Ensure login via "host" TCP/IP Socket is configured correctly (Scored)

Level: L1

Confirm a login attempt has been made by looking for a logged error message detailing the
nature of the authenticating failure. In the case of failed login attempts, whether encrypted
or unencrypted, check the following:
• The server should be sitting on a port exposed to the remote connecting host i.e.
NOT ip address 127.0.0.1

```text
listen_addresses = '*'
```

• An authenticating rule must exist in the file pg_hba.conf
This example permits only encrypted sessions for the postgres role and denies all
unencrypted session for the postgres role:

```text
# TYPE    DATABASE           USER            ADDRESS                 METHOD hostssl    all             postgres         0.0.0.0/0                 md5 hostnossl  all             postgres         0.0.0.0/0                 reject
```

The following examples illustrate other possible configurations. The resultant "rule" of
success/failure depends upon the first matching line.

```text
# allow `postgres` user only from 'localhost/loopback' connections
# and only if you know the password
# TYPE    DATABASE        USER            ADDRESS                 METHOD host      all             postgres        127.0.0.1/32            md5
# allow users to connect remotely only to the database named after them,
# with the correct user password:
# (accepts both SSL and non-SSL connections)
# TYPE    DATABASE        USER            ADDRESS                 METHOD host      samerole        all             0.0.0.0/0               md5
# allow only those users who are a member of the 'rw' role to connect
# only to the database named after them, with the correct user password:
# (accepts both SSL and non-SSL connections)
# TYPE    DATABASE        USER            ADDRESS                 METHOD host      samerole        +rw             0.0.0.0/0               md5
```

## 6.1 Ensure 'Attack Vectors' Runtime Parameters are Configured (Not Scored)

Level: L1

In the case of a changed parameter, the value is returned back to its default value. In the
case of a successful exploit of an already set runtime parameter then an analysis must be
carried out determining the best approach mitigating the risk.

## 6.2 Ensure 'backend' runtime parameters are configured correctly (Scored)

Level: L1

Once detected, the unauthorized/undesired change can be corrected by altering the
configuration file and executing a server restart. In the case where the parameter has been
on the command line invocation of pg_ctl the restart invocation is insufficient and an
explicit stop and start must instead be made.
1. Query the view pg_settings and compare with previous query outputs for any
changes.
2. Review configuration files postgresql.conf and postgresql.auto.conf and
compare them with previously archived file copies for any changes.
3. Examine the process output and look for parameters that were used at server
startup:

```text
ps aux | grep -E '[p]ostgres|[p]ostmaster'
```

## 6.3 Ensure 'Postmaster' Runtime Parameters are Configured (Not Scored)

Level: L1

Once detected, the unauthorized/undesired change can be corrected by editing the altered
configuration file and executing a server restart. In the case where the parameter has been
on the command line invocation of pg_ctl the restart invocation is insufficient and an
explicit stop and start must instead be made.
Detecting a change is possible by one of the following methods:
1. Query the view pg_settings and compare with previous query outputs for any
changes
2. Review the configuration files postgresql.conf and postgresql.auto.conf and
compare with previously archived file copies for any changes
3. Examine the process output and look for parameters that were used at server
startup:

```text
ps aux | grep -E '[p]ostgres|[p]ostmaster'
```

## 6.4 Ensure 'SIGHUP' Runtime Parameters are Configured (Not Scored)

Level: L1

Restore all values in the PostgreSQL configuration files and invoke the server to reload the
configuration files.

## 6.5 Ensure 'Superuser' Runtime Parameters are Configured (Not Scored)

Level: L1

The exploit is made in the configuration files. These changes are effected upon server
restart. Once detected, the unauthorized/undesired change can be made by editing the
altered configuration file and executing a server restart. In the case where the parameter
has been set on the command line invocation of pg_ctl the restart invocation is
insufficient and an explicit stop and start must instead be made.
Detecting a change is possible by one of the following methods:
1. Query the view pg_settings and compare with previous query outputs for any
changes.
2. Review the configuration files postgreql.conf and postgreql.auto.conf and
compare with previously archived file copies for any changes
3. Examine the process output and look for parameters that were used at server
startup:

```text
ps aux | grep -E '[p]ostgres|[p]ostmaster'
```

## 6.6 Ensure 'User' Runtime Parameters are Configured (Not Scored)

Level: L1

In the matter of a user session, the login sessions must be validated that it is not executing
undesired parameter changes. In the matter of attributes that have been changed in
entities, they must be manually reverted to its default value(s).

## 6.7 Ensure FIPS 140-2 OpenSSL Cryptography Is Used (Scored)

Level: L1

Configure OpenSSL to be FIPS compliant. PostgreSQL uses OpenSSL for cryptographic
modules. To configure OpenSSL to be FIPS 140-2 compliant, see the official RHEL
Documentation. Below is a general summary of the steps required:
• Install the dracut-fips package

```text
$ yum -y install dracut-fips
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
```

• Recreate the initramfs file

```text
$ dracut -f
```

• Modify the kernel command line of the current kernel in the /boot/grub/grub.conf
file by adding the following option: fips=1
• Reboot the system for changes to take effect.
• Verify fips_enabled according to Audit Procedure above.

## 6.8 Ensure SSL is enabled and configured correctly (Scored)

Level: L1

For this example, and ease of illustration, we will be using a self-signed certificate for the
server generated via openssl, and the PostgreSQL defaults for file naming and location in
the PostgreSQL $PGDATA directory.

```text
$ whoami
postgres
$ # create new certificate and enter details at prompts
$ openssl req -new -text -out server.req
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
$ # remove passphrase (required for automatic server start up)
$ openssl rsa -in privkey.pem -out server.key && rm privkey.pem
Enter pass phrase for privkey.pem:
writing RSA key
$ # modify certificate to self signed, generate .key and .crt files
$ openssl req -x509 -in server.req -text -key server.key -out server.crt
$ # copy .key and .crt files to appropriate location, here default $PGDATA
$ cp server.key server.crt $PGDATA
$ # restrict file mode for server.key
$ chmod og-rwx server.key
```

Edit the PostgreSQL configuration file postgresql.conf to ensure the following items are
set. Again, we are using defaults. Note that altering these parameters will require restarting
the cluster.

```text
# (change requires restart)
ssl = on
# allowed SSL ciphers
ssl_ciphers = 'HIGH:MEDIUM:+3DES:!aNULL'
# (change requires restart)
ssl_cert_file = 'server.crt'
# (change requires restart)
ssl_key_file = 'server.key'
password_encryption = on
```

Finally, restart PostgreSQL and confirm ssl using commands outlined in Audit Procedures:

```text
postgres=# show ssl;
 ssl
-----
 on
(1 row)
```

## 6.9 Ensure the pgcrypto extension is installed and configured correctly (Not Scored)

Level: L1

The pgcrypto extension is included with the PostgreSQL 'contrib' package. Although
included, it needs to be created in the database.
As the database administrator, run the following:

```text
postgres=# CREATE EXTENSION pgcrypto;
CREATE EXTENSION
```

Verify pgcrypto is installed:

```text
postgres=# SELECT * FROM pg_available_extensions WHERE name='pgcrypto';
   name   | default_version | installed_version |         comment ----------+-----------------+-------------------+-------------------------
 pgcrypto | 1.2             | 1.2               | cryptographic functions
(1 row)
```

## 7.1 Ensure SSL Certificates are Configured For Replication (Scored)

Level: L1

Running a server with ssl=on is not possible until both a server certificate and key have
been created, installed in the correct location, and are set with the correct permissions.
Although generating certificates signed by a Certificate Authority, CA is ideal, one can use
self-signed certificates too.
Use the following example as a starting point to generate a self-signed certificate, the script
is executed on the server in question. Note that the value of the SUBJ variable contains a
carriage return to allow for formatting - the entire value should appear on a single line in
the script.

```text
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
```

## 7.2 Ensure a replication-only user is created and used for streaming replication (Not Scored)

Level: L1

It will be necessary to create a new role for replication purposes:

```text
postgres=# create user replication_user REPLICATION encrypted password 'XXX'; CREATE ROLE
postgres=# select rolname from pg_roles where rolreplication is true;
     rolname
------------------
 postgres
 replication_user
(2 rows)
```

When using pg_basebackup (or other replication tools) and when configuring
recovery.conf on your standby server, you would use the replication_user (and its
password).
Ensure you allow the new user via your pg_hba.conf file:

```text
# note that 'replication' in the 2nd column is required and is a special
# keyword, not a real database
hostssl replication     replication_user       0.0.0.0/0               md5
```

## 7.3 Ensure base backups are configured and functional (Not Scored)

Level: L1

There are two methods of creating base backups; manual and simple. The "manual" method
explicitly first signals that a backup is about to start, then copies both the data cluster and
WALs, using the appropriate tools/utilities, and finally signaling the PRIMARY host the
copy process has finished and the backup has finished.

```text
postgres=# SELECT pg_start_backup('my base backup');
 pg_start_backup
-----------------
 0/2000028
(1 row)
  # copy both the data cluster and
  # all WALs generated during the process
  # ex:
  $ scp -rp $PGDATA user@dest:/path
postgres=# SELECT pg_stop_backup();
 pg_start_backup
-----------------
 0/2000030
(1 row)
```

Executing base backups using pg_basebackup requires the following steps on the standby
server:

```text
$ whoami
postgres
$ pg_basebackup -h name_or_IP_of_master \
-p 5432 \
-U replication_user \
-D ~postgres/9.6/data \
-P -v -R -XS \
```

## 7.4 Ensure WAL archiving is configured and functional (Scored)

Level: L1

Change parameters and restart the server as required.
Note: SSH public keys must be generated and installed as per industry standards.

## 7.5 Ensure streaming replication parameters are configured correctly (Not Scored)

Level: L1

Review prior sections in this benchmark regarding SSL certificates, replication user, and
WAL archiving.
Confirm the file recovery.conf is present on the STANDBY host and contains lines similar
to the following:

```text
standby_mode=on
primary_conninfo = 'user=replication_user password=mypassword host=mySrcHost port=5432 sslmode=require sslcompression=1'
```

## 8.1 Ensure PostgreSQL configuration files are outside the data cluster (Not Scored)

Level: L1

Follow these steps to remediate the configuration file locations and permissions:
• Determine appropriate locations for relocatable configuration files based on your
organization's security policies. If necessary, relocate and/or rename configuration
files outside of the data cluster.
• Ensure their file permissions are restricted as much as possible, i.e. only superuser
read access.
• Change the settings accordingly in the postgresql.conf configuration file.
• Restart the database cluster for the changes to take effect.

## 8.2 Ensure PostgreSQL subdirectory locations are outside the data cluster (Not Scored)

Level: L1

Perform the following steps to remediate the subdirectory locations and permissions:
• Determine appropriate data, log, and tablespace directories and locations based on
your organization's security policies. If necessary, relocate all listed directories
outside the data cluster.
• Ensure file permissions are restricted as much as possible, i.e. only superuser read
access.
• When directories are relocated to other partitions, ensure that they are of sufficient
size to mitigate against excessive space utilization.
• Lastly, change the settings accordingly in the postgresql.conf configuration file
and restart the database cluster for changes to take effect.

## 8.3 Ensure the backup and restore tool, 'pgBackRest', is installed and configured (Not Scored)

Level: L1

pgBackRest is not installed nor configured for PostgreSQL by default, but instead is
maintained as a GitHub project. Fortunately, it is a part of the PGDG repository and can be
easily installed:

```text
$ whoami
root
$ yum -y install pgbackrest.x86_64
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
```

Once installed, pgBackRest must be configured for things like stanza name, backup
location, retention policy, logging, etc. Please consult the configuration guide.
If employing pgBackRest for your backup/recovery solution, ensure the repository, base
backups, and WAL archives are stored on a reliable file system separate from the database
server. Further, the external storage system where backups resided should have limited
access to only those system administrators as necessary. Finally, as with any
backup/recovery solution, stringent testing must be conducted. A backup is only good if it
can be restored successfully.

## 8.4 Ensure miscellaneous configuration settings are correct (Not Scored)

Level: L1

Follow these steps to remediate the configuration:
• Determine permissions based on your organization's security policies.
• Relocate all files and ensure their permissions are restricted as much as possible, i.e.
only superuser read access.
• Ensure all directories where these files are located have restricted permissions such
that the superuser can read but not write.
• Lastly, change the settings accordingly in the postgresql.conf configuration file
and restart the database cluster for changes to take effect.
