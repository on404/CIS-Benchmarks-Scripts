# Remediation steps - CIS PostgreSQL 12 Benchmark v1.0.0 (archived)

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 Ensure packages are obtained from authorized repositories (Not Scored)

Level: L1

Alter the configured repositories so they only include valid and authorized sources of
packages.
As an example of adding an authorized repository, we will install the PGDG repository RPM
from 'yum.postgresql.org' (note that because of a change in the way packaging is handled in
RHEL 8, we also need to disable the PostgreSQL module):

```text
# whoami
root
# dnf install -y https://download.postgresql.org/pub/repos/yum/reporpms/EL-8-x86_64/pgdg-redhat-repo-latest.noarch.rpm
Last metadata expiration check: 0:01:35 ago on Fri 04 Oct 2019 01:19:37 PM EDT.
[snip]
Installed:
  pgdg-redhat-repo-42.0-5.noarch
Complete!
# dnf -qy module disable postgresql
#
```

Verify the repository has been added and is enabled:

```text
# whoami
root
# dnf repolist all | grep enabled:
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
```

## 1.2 Ensure Installation of Binary Packages (Not Scored)

Level: L1

If the version of PostgreSQL installed is not 12.x, the packages may be uninstalled using this
command:

```text
$ whoami
root
$ dnf remove $(rpm -qa|grep postgres)
```

The next recommendation "1.3 Ensure Installation of Community Packages" describes how
to explicitly choose which version of PostgreSQL to install, regardless of Linux distribution
association.

## 1.3 Ensure Installation of Community Packages (Not Scored)

Level: L1

The following example adds the PGDG repository RPM for PostgreSQL, configures dnf to
prefer the PGDG packages for version 12, and installs the client-server-contributions rpms
to the host where you want to install the RDBMS.
Using a web browser, go to http://yum.postgresql.org and navigate to the repo download
link for your OS and version. Copy the URL to the repo file, and then tell dnf to install it:

```text
# whoami
root
# dnf install -y https://download.postgresql.org/pub/repos/yum/reporpms/EL-8-x86_64/pgdg-redhat-repo-latest.noarch.rpm
Last metadata expiration check: 0:01:35 ago on Fri 04 Oct 2019 01:19:37 PM EDT.
[snip]
Installed:
  pgdg-redhat-repo-42.0-5.noarch
Complete!
# dnf -qy module disable postgresql
#
```

Now, configure dnf to prefer the PGDG packages for version 12:

```text
# cd /etc/yum.repos.d
# for i in AppStream Base Extras
do
echo 'exclude=postgresql*' >> CentOS-$i.repo
done
```

Finally, install the PostgreSQL packages:

```text
# whoami
root
# dnf -y groupinstall 'PostgreSQL Database Server 12 PGDG'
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
```

Note: The above-mentioned example is referenced as an illustration only. Package names
and versions may differ.

## 1.4 Ensure systemd Service Files Are Enabled (Scored)

Level: L1

Irrespective of package source, PostgreSQL services can be identified because it typically
includes the text string "postgresql". PGDG installs do not automatically register the service
as a "want" of the default systemd target. Multiple instances of PostgreSQL services often
distinguish themselves using a version number.

```text
# whoami
root
# systemctl enable postgresql-12
Created symlink /etc/systemd/system/multi-user.target.wants/postgresql-12.service → /usr/lib/systemd/system/postgresql-12.service.
# systemctl list-dependencies multi-user.target | grep -i postgres
● ├─postgresql-12.service
#
```

## 1.5 Ensure Data Cluster Initialized Successfully (Scored)

Level: L1

Attempting to instantiate a data cluster to an existing non-empty directory will fail:

```text
# whoami
root
# PGSETUP_INITDB_OPTIONS="-k" /usr/pgsql-12/bin/postgresql-12-setup initdb Data directory is not empty!
```

In the case of a cluster instantiation failure, one must delete/remove the entire data cluster
directory and repeat the initdb command:

```text
# whoami
root
# rm -rf ~postgres/12
# PGSETUP_INITDB_OPTIONS="-k" /usr/pgsql-12/bin/postgresql-12-setup initdb Initializing database ... OK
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
0077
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

Execute the following SQL statements to remediate this setting (in this example, setting the
log destination to csvlog):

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
# whoami
root
# systemctl restart postgresql-12
# systemctl status postgresql-12|grep 'ago$'
   Active: active (running) since <date>; 1s ago
```

## 3.1.4 Ensure the log file destination directory is set correctly (Scored)

Level: L1

Execute the following SQL statement(s) to remediate this setting:

```text
postgres=# alter system set log_directory='/var/log/postgres';
ALTER SYSTEM
postgres=# select pg_reload_conf();
 pg_reload_conf
----------------
 t
(1 row)
postgres=# show log_directory;
 log_directory
---------------
 /var/log/postgres
(1 row)
```

Note: The use of /var/log/postgres, above, is an example. This should be set to an
appropriate path as defined by your organization's logging requirements. Having said that,
it is a good idea to have the logs outside of your PGDATA directyory so that they are not
included by things like pg_basebackup or pgBackRest.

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
postgres=# alter system set log_truncate_on_rotation = 'on';
ALTER SYSTEM
postgres=# select pg_reload_conf();
 pg_reload_conf
----------------
 t
(1 row)
postgres=# show log_truncate_on_rotation;
 log_truncate_on_rotation
--------------------------
 on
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
assuming a program name of proddb):

```text
postgres=# alter system set syslog_ident = 'proddb';
ALTER SYSTEM
postgres=# select pg_reload_conf();
 pg_reload_conf
----------------
 t
(1 row)
postgres=# show syslog_ident;
 syslog_ident
--------------
 proddb
(1 row)
```

## 3.1.12 Ensure the correct messages are written to the server log (Not Scored)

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

## 3.1.13 Ensure the correct SQL statements generating errors are recorded (Not Scored)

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

## 3.1.14 Ensure 'debug_print_parse' is disabled (Scored)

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

## 3.1.15 Ensure 'debug_print_rewritten' is disabled (Scored)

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

## 3.1.16 Ensure 'debug_print_plan' is disabled (Scored)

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

## 3.1.17 Ensure 'debug_pretty_print' is enabled (Scored)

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

## 3.1.18 Ensure 'log_connections' is enabled (Scored)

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

## 3.1.19 Ensure 'log_disconnections' is enabled (Scored)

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

## 3.1.20 Ensure 'log_error_verbosity' is set correctly (Not Scored)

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

## 3.1.21 Ensure 'log_hostname' is set correctly (Scored)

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

## 3.1.22 Ensure 'log_line_prefix' is set correctly (Not Scored)

Level: L1

Execute the following SQL statement(s) to remediate this setting:

```text
postgres=# alter system set log_line_prefix = '%m [%p]: [%l-1] db=%d,user=%u,app=%a,client=%h ';
ALTER SYSTEM
postgres=# select pg_reload_conf();
 pg_reload_conf
----------------
 t
(1 row)
```

## 3.1.23 Ensure 'log_statement' is set correctly (Scored)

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

## 3.1.24 Ensure 'log_timezone' is set correctly (Scored)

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

## 3.2 Ensure the PostgreSQL Audit Extension (pgAudit) is enabled (Scored)

Level: L1

To install and enable pgAudit, simply install the appropriate rpm from the PGDG repo:

```text
# whoami
root
[root@centos7 ~]# dnf -y install pgaudit14_12
Last metadata expiration check: 0:09:08 ago on Mon 28 Oct 2019 11:23:30 AM EDT.
Dependencies resolved.
[snip]
Installed:
  pgaudit14_12-1.4.0-1.rhel8.x86_64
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
# whoami
root
# systemctl restart postgresql-12
# systemctl status postgresql-12|grep 'ago$'
   Active: active (running) since [date] 10s ago
#
```

## 4.1 Ensure sudo is configured correctly (Scored)

Level: L1

As superuser root, execute the following commands:

```text
# echo '%pg_wheel ALL= /bin/su - postgres' > /etc/sudoers.d/postgres
# chmod 600 /etc/sudoers.d/postgres
```

This grants any Operating System user that is a member of the pg_wheel group to use sudo
su - postgres to become the postgres user.
Ensure that all Operating System user's that need such access are members of the group as
detailed earlier in this benchmark.

## 4.2 Ensure excessive administrative privileges are revoked (Scored)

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

## 4.3 Ensure excessive function privileges are revoked (Scored)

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
postgres=# SELECT proname, proacl FROM pg_proc WHERE proname = 'delete_customer';
     proname     |                         proacl
-----------------+--------------------------------------------------------
 delete_customer | {=X/postgres,postgres=X/postgres,appwriter=X/postgres}
(1 row)
postgres=# REVOKE EXECUTE ON FUNCTION delete_customer(integer,boolean) FROM appreader;
REVOKE
postgres=# SELECT proname, proacl FROM pg_proc WHERE proname = 'delete_customer';
     proname     |                         proacl
-----------------+--------------------------------------------------------
 delete_customer | {=X/postgres,postgres=X/postgres}
(1 row)
```

Based on output above, appreader=X/postgres no longer exists in the proacl column
results returned from query and confirms appreader is no longer granted execute privilege
on the function.

## 4.4 Ensure excessive DML privileges are revoked (Scored)

Level: L1

If a given database user has been granted excessive DML privileges for a given database
table, those privileges should be revoked immediately using the REVOKE SQL command.
Continuing with the example above, remove unauthorized grants for appreader user using
the REVOKE statement and verify the Boolean values are now false.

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

## 4.5 Use pg_permission extension to audit object permissions (Not Scored)

Level: L1

At this time, pg_permission is not packaged by the PGDG packaging team. As such,
download the latest from the extension's site, compile it, and then install it:

```text
# whoami
root
# dnf -y install postgresql11-devel
Last metadata expiration check: 1:28:07 ago on Mon 28 Oct 2019 11:23:30 AM EDT.
Dependencies resolved.
[snip]
Installed:
  postgresql12-devel-12.0-1PGDG.rhel8.x86_64                     libicu-devel-60.2-7.el8.x86_64
Complete!
# curl -L -o pg_permission_1.1.tgz https://github.com/cybertec-postgresql/pg_permission/archive/REL_1_1.tar.gz
# tar xf pg_permission_1.1.tgz
# cd pg_permission-REL_1_1/
# which pg_config
/usr/bin/which: no pg_config in (various paths here)
# export PATH=/usr/pgsql-12/bin:$PATH
# which pg_config
/usr/pgsql-12/bin/pg_config
# make install
/usr/bin/mkdir -p '/usr/pgsql-12/share/extension'
/usr/bin/mkdir -p '/usr/pgsql-12/share/extension'
/usr/bin/mkdir -p '/usr/pgsql-12/doc/extension'
/usr/bin/install -c -m 644 .//pg_permissions.control '/usr/pgsql-12/share/extension/'
/usr/bin/install -c -m 644 .//pg_permissions--*.sql  '/usr/pgsql-12/share/extension/'
/usr/bin/install -c -m 644 .//README.pg_permissions '/usr/pgsql-12/doc/extension/'
# su - postgres
bash-4.2$ whoami
postgres
bash-4.2$ psql -c "create extension pg_permissions;"
CREATE EXTENSION
```

Now you need to add entries to permission_target that correspond to your desired
permissions.
Let's assume we have a schema appschema, and appuser should have SELECT, UPDATE,
DELETE, and INSERT permissions on all tables and views in that schema:

```text
postgres=# INSERT INTO public.permission_target
postgres=#   (id, role_name, permissions,
postgres=#    object_type, schema_name)
postgres=# VALUES
postgres=#   (1, 'appuser', '{SELECT,INSERT,UPDATE,DELETE}',
postgres=#    'TABLE', 'appschema');
INSERT 0 1
postgres=# INSERT INTO public.permission_target
postgres=#   (id, role_name, permissions,
postgres=#    object_type, schema_name)
postgres=# VALUES
postgres=#   (2, 'appuser', '{SELECT,INSERT,UPDATE,DELETE}',
postgres=#    'VIEW', 'appschema');
INSERT 0 1
```

Of course, the user will need the USAGE privilege on the schema:

```text
postgres=# INSERT INTO public.permission_target
postgres=#   (id, role_name, permissions,i
postgres=#    object_type, schema_name)
postgres=# VALUES
postgres=#   (3, 'appuser', '{USAGE}',
postgres=#    'SCHEMA', 'appschema');
INSERT 0 1
```

The user also needs USAGE privileges on the appseq sequence in that schema:

```text
postgres=# INSERT INTO public.permission_target
postgres=#   (id, role_name, permissions,
postgres=#    object_type, schema_name, object_name)
postgres=# VALUES
postgres=#   (4, 'appuser', '{USAGE}',
postgres=#    'SEQUENCE', 'appschema', 'appseq');
INSERT 0 1
```

Now we can review which permissions are missing and which additional permissions are
granted:

```text
postgres=# SELECT * FROM public.permission_diffs();
 missing | role_name | object_type | schema_name | object_name | column_name | permission
---------+-----------+-------------+-------------+-------------+-------------+------------
 f       | laurenz   | VIEW        | appschema   | appview     |
| SELECT
 t       | appuser   | TABLE       | appschema   | apptable    |
| DELETE
(2 rows)
```

That means that appuser is missing (missing is TRUE) the DELETE privilege on
appschema.apptable which should be GRANTed, while user laurenz has the additional
SELECT privilege on appschema.appview (missing is FALSE).
To review the actual permissions on an object, we can use the _permissions views:

```text
postgres=# SELECT * FROM schema_permissions
postgres=#   WHERE role_name = 'appuser' AND schema_name = 'appschema' AND granted IS TRUE;
 object_type | role_name | schema_name | object_name | column_name | permissions | granted
-------------+-----------+-------------+-------------+-------------+-------------+---------
 SCHEMA      | appuser   | appschema   |             |             | USAGE
| t
 (1 row)
```

For more details and examples, visit the online documentation.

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

Ensure that no one has been granted Bypass RLS inadvertently, by running the psql
display command \du+. If unauthorized users do have Bypass RLS granted then resolve this
using the ALTER ROLE \<user\> NOBYPASSRLS; command.
You can now verify that 'admin', 'bob', and 'alice' are properly restricted by querying the
passwd table as each of these roles.

## 4.7 Ensure the set_user extension is installed (Not Scored)

Level: L1

At the time this benchmark is being written, set_user is not available as a package in the
PGDG repository. As such, we will build it from source:

```text
# whoami
root
# dnf -y install postgresql12-devel
Last metadata expiration check: 1:28:07 ago on Mon 28 Oct 2019 11:23:30 AM EDT.
Dependencies resolved.
[snip]
Installed:
  postgresql12-devel-12.0-1PGDG.rhel8.x86_64                     libicu-devel-60.2-7.el8.x86_64
Complete!
# dnf -y install epel-release && dnf --enablerepo=* --disablerepo=base-debuginfo --disablerepo=c8-media-* --disablerepo=pgdg13* install -y llvm-devel clang-devel ccache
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
$ curl -L https://codeload.github.com/pgaudit/set_user/tar.gz/REL1_6_2 > set_user-1.6.2.tgz
$ tar xf set_user-1.6.2.tgz
$ cd set_user-REL1_6_2
$ export PATH=/usr/pgsql-12/bin:$PATH
$ make USE_PGXS=1 install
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
```

Now that set_user is installed, we need to tell PostgreSQL to load its library:

```text
$ whoami
root
$ vi ~postgres/12/data/postgresql.conf
$ load set_user libs before anything else
shared_preload_libraries = 'set_user, other_libs'
$ systemctl restart postgresql-12
$ systemctl status postgresql-12|grep 'ago$'
   Active: active (running) since [timestamp]; 1s ago
```

And now, we can install the extension with SQL:

```text
postgres=# select * from pg_available_extensions where name = 'set_user';
  name   | default_version | installed_version |                  comment ---------+-----------------+-------------------+-----------------------------set_user | 1.6             |                   | similar to SET ROLE but with
         |                 |                   | added logging
(1 row)
postgres=# create extension set_user;
CREATE EXTENSION
postgres=# select * from pg_available_extensions where name = 'set_user';
  name   | default_version | installed_version |                  comment ---------+-----------------+-------------------+-----------------------------set_user | 1.6             | 1.6               | similar to SET ROLE but with
         |                 |                   | added logging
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
psql (11.3)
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

## 4.8 Make use of default roles (Not Scored)

Level: L1

If you've determined that one or more of the default roles can be used, simply GRANT it:

```text
postgres=# GRANT pg_monitor TO doug;
GRANT ROLE
```

And then remove superuser from the account:

```text
postgres=# ALTER ROLE doug NOSUPERUSER;
ALTER ROLE
postgres=# select rolname from pg_roles where rolsuper is true;
 rolname
----------
 postgres
(1 row)
```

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
# allow postgres user logins locally via UNIX socket
# TYPE  DATABASE        USER            ADDRESS                 METHOD
local   all             postgres                                peer
# allow all local users via UNIX socket
# TYPE  DATABASE        USER            ADDRESS                 METHOD
local   all             all                                     peer
# allow all local users, via UNIX socket, only if they are connecting to a db named the same as their username
# e.g. if user 'bob' is connecting to a db named 'bob'
# TYPE  DATABASE        USER                                    METHOD
local   samerole        all                                     peer
# allow only local users, via UNIX socket, who are members of the 'rw' role in the db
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
# TYPE    DATABASE           USER            ADDRESS           METHOD hostssl    all             postgres         0.0.0.0/0          scram-sha-256 hostnossl  all             postgres         0.0.0.0/0          reject
```

The following examples illustrate other possible configurations. The resultant "rule" of
success/failure depends upon the first matching line.

```text
# allow 'postgres' user only from 'localhost/loopback' connections
# and only if you know the password
# TYPE    DATABASE        USER            ADDRESS                 METHOD host      all             postgres        127.0.0.1/32            scram-sha-256
# allow users to connect remotely only to the database named after them,
# with the correct user password:
# (accepts both SSL and non-SSL connections)
# TYPE    DATABASE        USER            ADDRESS                 METHOD host      samerole        all             0.0.0.0/0               scram-sha-256
# allow only those users who are a member of the 'rw' role to connect
# only to the database named after them, with the correct user password:
# (accepts both SSL and non-SSL connections)
# TYPE    DATABASE        USER            ADDRESS                 METHOD host      samerole        +rw             0.0.0.0/0               scram-sha-256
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
ps aux | grep -E '[p]ost' | grep -- '-[D]'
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
ps aux | grep -E 'postgres' | grep -- '-[D]'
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
ps aux | grep -E 'post' | grep -- '-[D]'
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
To switch the system to FIPS mode in RHEL 8:

```text
# fips-mode-setup --enable
Setting system policy to FIPS
FIPS mode will be enabled.
Please reboot the system for the setting to take effect.
```

Restart your system to allow the kernel to switch to FIPS mode:

```text
# reboot
```

After the restart, you can check the current state of FIPS mode:

```text
# fips-mode-setup --check
FIPS mode is enabled.
```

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
password_encryption =  scram-sha-256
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
 pgcrypto | 1.3             | 1.3               | cryptographic functions
(1 row)
```

## 7.1 Ensure a replication-only user is created and used for streaming replication (Not Scored)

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

When using pg_basebackup (or other replication tools) on your standby server, you would
use the replication_user (and its password).
Ensure you allow the new user via your pg_hba.conf file:

```text
# note that 'replication' in the 2nd column is required and is a special
# keyword, not a real database
hostssl replication     replication_user       0.0.0.0/0               md5
```

## 7.2 Ensure base backups are configured and functional (Not Scored)

Level: L1

Executing base backups using pg_basebackup requires the following steps on the standby
server:

```text
$ whoami
postgres
$ pg_basebackup -h name_or_IP_of_master \
-p 5432 \
-U replication_user \
-D ~postgres/11/data \
-P -v -R -Xs \
```

## 7.3 Ensure WAL archiving is configured and functional (Scored)

Level: L1

Change parameters and restart the server as required.
Note: SSH public keys must be generated and installed as per industry standards.

## 7.4 Ensure streaming replication parameters are configured correctly (Not Scored)

Level: L1

Review prior sections in this benchmark regarding SSL certificates, replication user, and
WAL archiving.
Confirm the file $PGDATA/standby.signal is present on the STANDBY host and
$PGDATA/postgresql.auto.conf contains lines similar to the following:

```text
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
$ dnf -y install pgbackrest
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
```

Once installed, pgBackRest must be configured for things like stanza name, backup
location, retention policy, logging, etc. Please consult the configuration guide.
If employing pgBackRest for your backup/recovery solution, ensure the repository, base
backups, and WAL archives are stored on a reliable file system separate from the database
server. Further, the external storage system where backups resided should have limited
access to only those system administrators as necessary. Finally, as with any
backup/recovery solution, stringent testing must be conducted. A backup is only good if
it can be restored successfully.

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
