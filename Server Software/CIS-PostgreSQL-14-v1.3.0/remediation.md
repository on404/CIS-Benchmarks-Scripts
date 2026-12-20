# Remediation steps - CIS PostgreSQL 14 Benchmark v1.3.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 Ensure packages are obtained from authorized repositories (Manual)

Level: L1

Alter the configured repositories so they only include valid and authorized sources of
packages.
As an example of adding an authorized repository, we will install the PGDG repository
RPM from 'yum.postgresql.org':

```text
# whoami
root
# dnf install -y https://download.postgresql.org/pub/repos/yum/reporpms/EL-9-x86_64/pgdg-redhat-repo-latest.noarch.rpm
Last metadata expiration check: 0:01:35 ago on Sun 07 Dec 2025 01:19:37 PM EDT.
[snip]
Installed:
  pgdg-redhat-repo-42.0-63.rhel9PGDG.noarch
Complete!
# whoami
root
# dnf repolist all | egrep 'enabled$'
pgdg-common                                        PostgreSQL common  enabled pgdg13                                             PostgreSQL 13 for  enabled pgdg14                                             PostgreSQL 14 for  enabled pgdg15                                             PostgreSQL 15 for  enabled pgdg16                                             PostgreSQL 16 for  enabled pgdg17                                             PostgreSQL 17 for  enabled pgdg18                                             PostgreSQL 18 for  enabled rhel-9-for-x86_64-appstream-rpms                   Red Hat Enterprise enabled rhel-9-for-x86_64-baseos-rpms                      Red Hat Enterprise enabled
```

If the version of PostgreSQL installed is not 14.x or they did not come from a valid
repository, the packages may be uninstalled using this command:

```text
# whoami
root
# dnf remove $(rpm -qa|grep postgres)
```

To install the PGDG RPMs for PostgreSQL 14.x, run:

```text
# whoami
root
# dnf install -y postgresql14-{server,contrib}
<snip>
Installed:
<snip>
  postgresql14-14.20-1PGDG.rhel9.x86_64        postgresql14-contrib-14.20-1PGDG.rhel9.x86_64
  postgresql14-libs-14.20-1PGDG.rhel9.x86_64   postgresql14-server-14.20-1PGDG.rhel9.x86_64
Complete!
```

## 1.2 Install only required packages (Manual)

Level: L1

Examine the installed packages:
Debian:

```text
dpkg -l $(apt-cache search postgresql --names-only| awk '{print $1}') 2>&1 | grep -v 'no packages found'
```

RHEL:

```text
rpm -q $(dnf search postgresql | cut -d: -f1 | cut -d. -f1) 2>&1 | grep -Ev 'package.*is not installed'
```

Remove any identified packages that are undesired:
Debian:

```text
apt purge <pkg>
```

RHEL:

```text
dnf erase <pkg>
```

## 1.3 Ensure systemd Service Files Are Enabled (Automated)

Level: L1

Irrespective of package source, PostgreSQL services can be identified because it
typically includes the text string "postgresql". PGDG installs do not automatically
register the service as a "want" of the default systemd target. Multiple instances of
PostgreSQL services often distinguish themselves using a version number.

```text
# whoami
root
# systemctl enable postgresql-14
Created symlink /etc/systemd/system/multi-user.target.wants/postgresql-14.service → /usr/lib/systemd/system/postgresql-14.service.
# systemctl is-enabled postgresql-14.service
enabled
```

## 1.4 Ensure Data Cluster Initialized Successfully (Automated)

Level: L1

Attempting to instantiate a data cluster to an existing non-empty directory will fail:

```text
# whoami
root
# PGSETUP_INITDB_OPTIONS="-k" /usr/pgsql-14/bin/postgresql-14-setup initdb Data directory is not empty!
```

In the case of a cluster instantiation failure, one must delete/remove the entire data
cluster directory and repeat the initdb command:

```text
# whoami
root
# rm -rf ~postgres/14
# PGSETUP_INITDB_OPTIONS="-k" /usr/pgsql-14/bin/postgresql-14-setup initdb Initializing database ... OK
```

## 1.5 Ensure the Latest Security Patches are Applied (Manual)

Level: L1

Install the latest patches available for your version:
RHEL:

```text
sudo dnf update $(rpm -qa | grep '^postgresql')
```

Debian:

```text
sudo apt-get install --only-upgrade $(dpkg-query -W -f '${db:Status-Status} ${Package}\n' 'postgresql*' | awk '$1 != "not-installed" {print $NF}')
```

## 1.6 Verify That 'PGPASSWORD' is Not Set in Users' Profiles (Automated)

Level: L1

Check which users and/or scripts are setting PGPASSWORD and change them to use a
more secure method.

## 1.7 Verify That the 'PGPASSWORD' Environment Variable is Not in Use (Automated)

Level: L1

Check which users and/or scripts are setting PGPASSWORD and change them to use a
more secure method.

## 2.1 Ensure the file permissions mask is correct (Manual)

Level: L1

Depending upon the postgres user's environment, the umask is typically set in the
initialization file .bash_profile, but may also be set in .profile or .bashrc. To set
the umask, add the following to the appropriate profile file:

```text
# whoami
postgres
# cd ~
# ls -ld .{bash_profile,profile,bashrc}
ls: cannot access .profile: No such file or directory
ls: cannot access .bashrc: No such file or directory
-rwx------. 1 postgres postgres 267 Aug 14 12:59 .bash_profile
# echo "umask 077" >> .bash_profile
# source .bash_profile
# umask
0077
```

## 2.2 Ensure extension directory has appropriate ownership and permissions (Automated)

Level: L1

If needed, correct the permissions on the extension dir by eecuting:

```text
sudo chown root:root $ext_dir
sudo chmod 0755 $ext_dir
```

If the permissions needed correct, it is imperative that all extensions found in $ext_dir
are evaluated to ensure they have not been modified!

## 2.3 Disable PostgreSQL Command History (Automated)

Level: L1

For each OS user on the PostgreSQL server, perform the following steps to implement
this setting:
1. Remove .psql_history if it exists.

```text
rm -f ~<user>/.psql_history || true
```

2. Use either of the techniques below to prevent it from being created again:
1. Set the HISTFILE variable to /dev/null in ~\<user\>/.psqlrc

```text
cat << EOF >> ~<user>/.psqlrc
\set HISTFILE /dev/null
EOF
```

2. Create ~\<user\>/.psql_history as a symbolic to /dev/null.

```text
ln -s /dev/null $HOME/.psql_history
```

3. Set the PSQL_HISTORY variable for all users:

```text
sudo echo 'PSQL_HISTORY=/dev/null' >> /etc/environment
```

## 2.4 Ensure Passwords are Not Stored in the service file (Manual)

Level: L1

Delete every password entry in the file(s) previously identified.

## 3.1.2 Ensure the log destinations are set correctly (Automated)

Level: L1

Execute the following SQL statements to remediate this setting (in this example, setting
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

Note: If more than one log destination is to be used, set this parameter to a list of
desired log destinations separated by commas (e.g. 'csvlog, stderr').

## 3.1.3 Ensure the logging collector is enabled (Automated)

Level: L1

Execute the following SQL statement(s) to remediate this setting:

```text
postgres=# alter system set logging_collector = 'on';
ALTER SYSTEM
```

Unfortunately, this setting can only be changed at the server (re)start. As root, restart
the PostgreSQL service for this change to take effect:

```text
# whoami
root
# systemctl restart postgresql-14
# systemctl status postgresql-14|grep 'ago$'
   Active: active (running) since <date>; <count>s ago
```

## 3.1.4 Ensure the log file destination directory is set correctly (Automated)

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
appropriate path as defined by your organization's logging requirements. The directory
will also need to exist and be owned by the postgres user. Having said that, it is a good
idea to have the logs outside of your PGDATA directory so that they are not included by
things like pg_basebackup or pgBackRest.

## 3.1.5 Ensure the filename pattern for log files is set correctly (Automated)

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

Note: In this example, a new log file will be created for each day (e.g. postgresql-
20200804.log)

## 3.1.6 Ensure the log file permissions are set correctly (Automated)

Level: L1

Execute the following SQL statement(s) to remediate this setting (with the example
assuming the desired value of 0600):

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

## 3.1.7 Ensure 'log_truncate_on_rotation' is enabled (Automated)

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

## 3.1.8 Ensure the maximum log file lifetime is set correctly (Automated)

Level: L1

Execute the following SQL statement(s) to remediate this setting (in this example,
setting it to one hour):

```text
postgres=# alter system set log_rotation_age='1h';
ALTER SYSTEM
postgres=# select pg_reload_conf();
 pg_reload_conf
----------------
 t
(1 row)
postgres=# show log_rotation_age;
 log_rotation_age
------------------
 1h
(1 row)
```

## 3.1.9 Ensure the maximum log file size is set correctly (Automated)

Level: L1

Execute the following SQL statement(s) to remediate this setting (in this example,
setting it to 1GB):

```text
postgres=# alter system set log_rotation_size = '1GB';
ALTER SYSTEM
postgres=# select pg_reload_conf();
 pg_reload_conf
----------------
 t
(1 row)
postgres=# show log_rotation_size;
 log_rotation_size
-------------------
 1GB
(1 row)
```

## 3.1.10 Ensure the correct syslog facility is selected (Manual)

Level: L1

Execute the following SQL statement(s) to remediate this setting (in this example,
setting it to the LOCAL1 facility):

```text
postgres=# alter system set syslog_facility = 'LOCAL1';
ALTER SYSTEM
postgres=# select pg_reload_conf();
 pg_reload_conf
----------------
 t
(1 row)
```

## 3.1.11 Ensure syslog messages are not suppressed (Automated)

Level: L1

Execute the following SQL statement(s) to remediate this setting:

```text
postgres=# alter system set syslog_sequence_numbers = 'on';
ALTER SYSTEM
postgres=# select pg_reload_conf();
 pg_reload_conf
----------------
 t
(1 row)
```

## 3.1.12 Ensure syslog messages are not lost due to size (Automated)

Level: L1

Execute the following SQL statement(s) to remediate this setting:

```text
postgres=# alter system set syslog_split_messages = 'on';
ALTER SYSTEM
postgres=# select pg_reload_conf();
 pg_reload_conf
----------------
 t
(1 row)
```

## 3.1.13 Ensure the program name for PostgreSQL syslog messages is correct (Automated)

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

## 3.1.14 Ensure the correct messages are written to the server log (Automated)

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

## 3.1.15 Ensure the correct SQL statements generating errors are recorded (Automated)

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

## 3.1.16 Ensure 'debug_print_parse' is disabled (Automated)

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

## 3.1.17 Ensure 'debug_print_rewritten' is disabled (Automated)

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

## 3.1.18 Ensure 'debug_print_plan' is disabled (Automated)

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

## 3.1.19 Ensure 'debug_pretty_print' is enabled (Automated)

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

## 3.1.20 Ensure 'log_connections' is enabled (Automated)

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

Then, in a new connection to the database, verify the change:

```text
postgres=# show log_connections;
 log_connections
-----------------
 on
(1 row)
```

Note that you cannot verify this change in the same connection in which it was changed;
a new connection is needed.

## 3.1.21 Ensure 'log_disconnections' is enabled (Automated)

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

Then, in a new connection to the database, verify the change:

```text
postgres=# show log_disconnections;
 log_disconnections
--------------------
 on
(1 row)
```

Note that you cannot verify this change in the same connection in which it was changed;
a new connection is needed.

## 3.1.22 Ensure 'log_error_verbosity' is set correctly (Automated)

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
postgres=# show log_error_verbosity;
 log_error_verbosity
---------------------
 verbose
(1 row)
```

## 3.1.23 Ensure 'log_hostname' is set correctly (Automated)

Level: L1

Execute the following SQL statement(s) to remediate this setting (in this example, to
off):

```text
postgres=# alter system set log_hostname='off';
ALTER SYSTEM
postgres=# select pg_reload_conf();
 pg_reload_conf
----------------
 t
(1 row)
```

## 3.1.24 Ensure 'log_line_prefix' is set correctly (Automated)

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
postgres=# show log_line_prefix;
                 log_line_prefix -------------------------------------------------
 %m [%p]: [%l-1] db=%d,user=%u,app=%a,client=%h
(1 row)
```

## 3.1.25 Ensure 'log_statement' is set correctly (Automated)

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
postgres=# show log_statement;
 log_statement
---------------
 ddl
(1 row)
```

## 3.1.26 Ensure 'log_timezone' is set correctly (Automated)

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
postgres=# show log_timezone;
 log_timezone
--------------
 GMT
(1 row)
```

## 3.2 Ensure the PostgreSQL Audit Extension (pgAudit) is enabled (Automated)

Level: L1

To install and enable pgAudit, simply install the appropriate rpm from the PGDG repo:

```text
# whoami
root
# dnf -y install pgaudit16_14
[snip]
Installed:
  pgaudit16_14-1.6.3-1PGDG.rhel9.x86_64
Complete!
```

pgAudit is now installed and ready to be configured. Next, we need to alter the
postgresql.conf configuration file to:
• enable pgAudit as an extension in the shared_preload_libraries parameter
• indicate which classes of statements we want to log via the pgaudit.log
parameter
and, finally, restart the PostgreSQL service:

```text
$ vi ${PGDATA}/postgresql.conf
```

Find the shared_preload_libraries entry, and add 'pgaudit' to it (preserving any
existing entries):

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
# systemctl restart postgresql-14
# systemctl status postgresql-14|grep 'ago$'
   Active: active (running) since [date] 10s ago
```

## 4.1 Ensure Interactive Login is Disabled (Manual)

Level: L1

Execute the following command:

```text
sudo passwd -l postgres
```

## 4.2 Ensure sudo is configured correctly (Manual)

Level: L1

As superuser root, execute the following commands:

```text
# echo '%dba ALL=(postgres) PASSWD: ALL' > /etc/sudoers.d/postgres
# chmod 600 /etc/sudoers.d/postgres
```

This grants any Operating System user that is a member of the dba group the ability to
use sudo -iu postgres to become the postgres user.
Ensure that all Operating System user's that need such access are members of the
group.

## 4.3 Ensure excessive administrative privileges are revoked (Manual)

Level: L1

If any regular or application users have been granted excessive administrative rights,
those privileges should be removed immediately via the PostgreSQL ALTER ROLE SQL
command. Using the same example above, the following SQL statements revoke all
unnecessary elevated administrative privileges from the regular user appuser:

```text
# whoami
postgres
# psql -c "ALTER ROLE appuser NOSUPERUSER;"
ALTER ROLE
# psql -c "ALTER ROLE appuser NOCREATEROLE;"
ALTER ROLE
# psql -c "ALTER ROLE appuser NOCREATEDB;"
ALTER ROLE
# psql -c "ALTER ROLE appuser NOREPLICATION;"
ALTER ROLE
# psql -c "ALTER ROLE appuser NOBYPASSRLS;"
ALTER ROLE
# psql -c "ALTER ROLE appuser NOINHERIT;"
ALTER ROLE
```

Verify the appuser now passes your check by having no defined Attributes other than
No inheritance:

```text
# whoami
postgres
# psql -c "\du+ appuser"
          List of roles
Role name |   Attributes   | Description
----------+----------------+-----------
appuser   | No inheritance |
```

## 4.4 Lock Out Accounts if Not Currently in Use (Manual)

Level: L1

To lock accounts, as a superuser, run:

```text
ALTER ROLE <account> NOLOGIN;
```

To unlock accounts, as a superuser, runL

```text
ALTER ROLE <account> LOGIN;
```

## 4.5 Ensure excessive function privileges are revoked (Automated)

Level: L1

Where possible, revoke SECURITY DEFINER on PostgreSQL functions. To change a
SECURITY DEFINER function to SECURITY INVOKER, run the following SQL:

```text
# whoami
root
# sudo -iu postgres
# psql -c "ALTER FUNCTION [functionname] SECURITY INVOKER;"
```

If it is not possible to revoke SECURITY DEFINER, ensure the function can be executed
by only the accounts that absolutely need such functionality:

```text
postgres=# SELECT proname, proacl FROM pg_proc WHERE proname = 'delete_customer';
     proname     |                         proacl
-----------------+--------------------------------------------------------
 delete_customer | {=X/postgres,postgres=X/postgres,appreader=X/postgres}
(1 row)
postgres=# REVOKE EXECUTE ON FUNCTION delete_customer(integer,boolean) FROM appreader;
REVOKE
postgres=# SELECT proname, proacl FROM pg_proc WHERE proname = 'delete_customer';
     proname     |                         proacl
-----------------+--------------------------------------------------------
 delete_customer | {=X/postgres,postgres=X/postgres}
(1 row)
```

Based on the output above, appreader=X/postgres no longer exists in the proacl
column results returned from the query and confirms appreader is no longer granted
execute privilege on the function.

## 4.6 Ensure excessive DML privileges are revoked (Manual)

Level: L1

If a given database user has been granted excessive DML privileges for a given
database table, those privileges should be revoked immediately using the REVOKE SQL
command.
Continuing with the example above, remove unauthorized grants for appreader user
using the REVOKE statement and verify the Boolean values are now false.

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

Note: For versions of PostgreSQL prior to version 15, CVE-2018-1058 is applicable and
it is recommended that all privileges be revoked from the public schema for all users
on all databases. If you have upgraded from one of these earlier releases, this CVE is
not fixed for you during an upgrade. You can correct this CVE by issuing:

```text
postgres=# REVOKE CREATE ON SCHEMA public FROM PUBLIC;
REVOKE
```

## 4.7 Ensure Row Level Security (RLS) is configured correctly (Manual)

Level: L1

Again, we are using the example from the PostgreSQL documentation using the
example passwd table. We will create three database roles to illustrate the workings of
RLS:

```text
postgres=# CREATE USER admin;
CREATE USER
postgres=# CREATE USER bob;
CREATE USER
postgres=# CREATE USER alice;
CREATE USER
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
postgres=# SELECT oid, relname, relrowsecurity FROM pg_class WHERE relname = 'passwd';
  oid  | relname | relrowsecurity
-------+---------+----------------
 24679 | passwd  | t
(1 row)
```

Now that RLS is enabled, we need to define one or more policies. Create the
administrator policy and allow it access to all rows:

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
display command \du+. If unauthorized users do have Bypass RLS granted then
resolve this using the ALTER ROLE \<user\> NOBYPASSRLS; command.
You can now verify that 'admin', 'bob', and 'alice' are properly restricted by querying the
passwd table as each of these roles.

```text
postgres=# set role admin;
SET
postgres=# table passwd;
 user_name | pwhash | uid | gid | real_name |  home_phone  | extra_info | home_dir    |   shell
-----------+--------+-----+-----+-----------+--------------+------------+-------------+-----------
 admin     | xxx    |   0 |   0 | Admin     | 111-222-3333 |            | /root       | /bin/dash
 bob       | xxx    |   1 |   1 | Bob       | 123-456-7890 |            | /home/bob   | /bin/zsh
 alice     | xxx    |   2 |   1 | Alice     | 098-765-4321 |            | /home/alice | /bin/zsh
(3 rows)
postgres=# set role alice;
SET
postgres=# table passwd;
ERROR:  permission denied for table passwd
postgres=# select user_name,real_name,home_phone,extra_info,home_dir,shell from passwd;
 user_name | real_name |  home_phone  | extra_info | home_dir    |   shell -----------+-----------+--------------+------------+-------------+-----------
 admin     | Admin     | 111-222-3333 |            | /root       | /bin/dash
 bob       | Bob       | 123-456-7890 |            | /home/bob   | /bin/zsh
 alice     | Alice     | 098-765-4321 |            | /home/alice | /bin/zsh (3 rows)
postgres=# update passwd set user_name = 'joe';
ERROR:  permission denied for table passwd
-- Alice is allowed to change her own real_name, but no others
postgres=# update passwd set real_name = 'Alice Doe';
UPDATE 1
postgres=# update passwd set real_name = 'John Doe' where user_name = 'admin';
UPDATE 0
postgres=# select user_name,real_name,home_phone,extra_info,home_dir,shell from passwd;
 user_name | real_name |  home_phone  | extra_info |  home_dir   |   shell -----------+-----------+--------------+------------+-------------+-----------
 admin     | Admin     | 111-222-3333 |            | /root       | /bin/dash
 bob       | Bob       | 123-456-7890 |            | /home/bob   | /bin/zsh
 alice     | Alice Doe | 098-765-4321 |            | /home/alice | /bin/zsh (3 rows)
postgres=# update passwd set shell = '/bin/xx';
ERROR:  new row violates WITH CHECK OPTION for "passwd"
postgres=# delete from passwd;
ERROR:  permission denied for table passwd
postgres=# insert into passwd (user_name) values ('xxx');
ERROR:  permission denied for table passwd
-- Alice can change her own password; RLS silently prevents updating other rows
postgres=# update passwd set pwhash = 'abc';
UPDATE 1
```

## 4.8 Ensure the set_user extension is installed (Automated)

Level: L1

We will install the set_user extension:

```text
# whoami
root
# dnf -y install set_user_14
[snip]
Installed:
  set_user_14-4.1.0-1PGDG.rhel9.x86_64
Complete!
```

Now that set_user is installed, we need to tell PostgreSQL to load its library:

```text
# whoami
root
# vi ~postgres/14/data/postgresql.conf
```

Find the shared_preload_libraries entry, and add 'set_user' to it (preserving any
existing entries):

```text
shared_preload_libraries = 'set_user'
OR
shared_preload_libraries = 'set_user,pgaudit,somethingelse'
```

Restart the PostgreSQL server for changes to take effect:

```text
# systemctl restart postgresql-14
# systemctl status postgresql-14|grep 'ago$'
   Active: active (running) since [timestamp]; 1s ago
```

And now, we can install the extension with SQL:

```text
# su - postgres
# psql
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
```

Now, we use GRANT to configure each DBA role to allow it to use the set_user
functions. In the example below, we will configure my db user doug. (You would do this
for each DBA's normal user role.)

```text
postgres=# grant execute on function set_user(text) to doug;
GRANT
postgres=# grant execute on function set_user_u(text) to doug;
GRANT
```

Connect to PostgreSQL as yourself and verify it works as expected:

```text
# whoami
psql
# psql -U doug -d postgres -h 127.0.0.1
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

Once all DBA's normal user accounts have been GRANTed permission, revoke the ability
to login as the postgres (superuser) user:

```text
postgres=# ALTER USER postgres NOLOGIN;
ALTER ROLE
```

Which results in:

```text
$ psql
psql: FATAL:  role "postgres" is not permitted to log in
$ psql -U doug -d postgres -h 127.0.0.1
psql (14.20)
```

Revoke SUPERUSER and/or LOGIN from any other roles that were previously
identified:

```text
postgres=# ALTER USER usera NOSUPERUSER; -- revoke superuser
ALTER ROLE
postgres=# ALTER USER usera NOLOGIN; -- revoke login
ALTER ROLE
postgres=# ALTER USER usera NOSUPERUSER NOLOGIN; -- revoke both at once ALTER ROLE
```

Note that we show dropping the privileges both individually and as one. Pick an
appropriate version based on your application/business needs.
Remove any escalated privileges on users granted indirectly that were previously
identified using the roletree view:

```text
postgres=# REVOKE name_of_granting_role FROM bob; -- an example only
REVOKE ROLE
```

## 4.9 Make use of predefined roles (Manual)

Level: L1

If you've determined that one or more of the predefined roles can be used, simply GRANT
it:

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

## 4.10 Ensure all accounts that can log in have passwords (Manual)

Level: L1

Set a valid password for any database user identified above.

```text
postgres=# \password user1
```

This shows setting the password for user1. You can user ALTER ROLE, but note that the
passwords will be emitted to the PostgreSQL logs.

## 5.1 Do Not Specify Passwords in the Command Line (Manual)

Level: L1

1. Use the --password or -W terminal parameter without directly specifying the
password and then enter the password when prompted.
Substitute \<user\> with your username, e.g., root:

```text
psql -u <user> --password
```

2. Do not use a Connection URI with password included, e.g. psql
postgresql://postgres:PASSWORD@host
3. If desired, configure a .pgpass file with the proper credentials and secure the file
appropriately.

## 5.2 Ensure PostgreSQL is Bound to an IP Address (Manual)

Level: L1

To have the PostgreSQL server only accept connections on a specific IP address, add
an entry similar to this in the PostgreSQL configuration file postgresql.conf:

```text
listen_addresses = '<your IP>'
```

To listen on multiple addresses, a comma-separated list may be used:

```text
listen_addresses = '<your first IP>, <your second IP>'
```

In this case, clients can connect to the server using --host=\<your IP\>, while
connections on other server host addresses are not possible.

## 5.3 Ensure login via "local" UNIX Domain Socket is configured correctly (Manual)

Level: L1

Creation of a database account that matches the local account allows PEER
authentication:

```text
# psql -c "CREATE ROLE user1 WITH LOGIN;"
CREATE ROLE
```

Execute the following as the UNIX user account, the default authentication rules should
now permit the login:

```text
# su - user1
# whoami
user1
# psql -u user1 -d postgres
postgres=>
```

As per the host-based authentication rules in $PGDATA/pg_hba.conf, all login attempts
via UNIX DOMAIN SOCKETS are processed on the line beginning with local.
This is the minimal rule that must be in place allowing PEER connections:

```text
# TYPE  DATABASE        USER            ADDRESS                 METHOD
local   all             all                                     peer
```

Once edited, the server process must reload the authentication file before it can take
effect. Improperly configured rules cannot update i.e. the old rules remain in place. The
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
# allow only postgres user logins locally via UNIX socket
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

## 5.4 Ensure login via "host" TCP/IP Socket is configured correctly (Manual)

Level: L1

Confirm a login attempt has been made by looking for a logged error message detailing
the nature of the authenticating failure. In the case of failed login attempts, whether
encrypted or unencrypted, check the following:
• The server should be sitting on a port exposed to the remote connecting host i.e.
NOT ip address 127.0.0.1

```text
listen_addresses = '*'
```

• An authenticating rule must exist in the file pg_hba.conf
This example permits encrypted sessions for the postgres role and denies all
unencrypted sessions for the postgres role:

```text
# TYPE    DATABASE           USER            ADDRESS           METHOD hostssl    all             postgres         0.0.0.0/0          scram-sha-256 hostnossl  all             postgres         0.0.0.0/0          reject
```

The following examples illustrate other possible configurations. The resultant "rule" of
success/failure depends upon the first matching line.

```text
# allow 'postgres' user only from 'localhost/loopback' connections
# and only if you know the password
# (accepts both SSL and non-SSL connections)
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

## 5.5 Ensure per-account connection limits are used (Automated)

Level: L1

Set a per-user connection limit by running:

```text
 ALTER USER <dbuser> CONNECTION LIMIT <reasonable concurrent connection
count>;
```

## 5.6 Ensure Password Complexity is configured (Manual)

Level: L1

Alter the postgresql.conf configuration file to enable passwordcheck as an extension
in the shared_preload_libraries parameter and restart the PostgreSQL service:

```text
$ vi ${PGDATA}/postgresql.conf
```

Find the shared_preload_libraries entry, and add passwordcheck to it (preserving
any existing entries):

```text
shared_preload_libraries = '$libdir/passwordcheck'
```

OR

```text
shared_preload_libraries = 'pgaudit,$libdir/passwordcheck,somethingelse'
```

Restart the PostgreSQL server for changes to take affect:

```text
# whoami
root
# systemctl restart postgresql-14
# systemctl status postgresql-14|grep 'ago$'
   Active: active (running) since [date] 10s ago
```

## 6.1 Understanding attack vectors and runtime parameters (Manual)

Level: L1

In the case of a changed parameter, the value is returned back to its default value. In
the case of a successful exploit of an already set runtime parameter then an analysis
must be carried out to determine the best approach in mitigating the risk to prevent
future exploitation.

## 6.2 Ensure 'backend' runtime parameters are configured correctly (Automated)

Level: L1

Once detected, the unauthorized/undesired change can be corrected by altering the
configuration file and executing a server restart. In the case where the parameter has
been specified on the command-line invocation of pg_ctl the restart invocation is
insufficient and an explicit stop and start must instead be made.
1. Query the view pg_settings and compare with previous query outputs for any
changes.
2. Review configuration files postgresql.conf and postgresql.auto.conf and
compare them with previously archived file copies for any changes.
3. Examine the process output and look for parameters that were used at server
startup:

```text
ps -few | grep -E -- '[p]ost.*-[D]'
```

4. Examine the contents of $PGDATA/postmaster.opts

## 6.3 Ensure 'Postmaster' Runtime Parameters are Configured (Manual)

Level: L1

Once detected, the unauthorized/undesired change can be corrected by editing the
altered configuration file and executing a server restart. In the case where the
parameter has been specified on the command-line invocation of pg_ctl the restart
invocation is insufficient and an explicit stop and start must instead be made.
Detecting a change is possible by one of the following methods:
1. Query the view pg_settings and compare with previous query outputs for any
changes
2. Review the configuration files postgresql.conf and postgresql.auto.conf
and compare with previously archived file copies for any changes
3. Examine the process output and look for parameters that were used at server
startup:

```text
ps -few | grep -E -- '[p]ost.*-[D]'
```

4. Examine the contents of $PGDATA/postmaster.opts

## 6.4 Ensure 'SIGHUP' Runtime Parameters are Configured (Manual)

Level: L1

Restore all values in the PostgreSQL configuration files and invoke the server to reload
the configuration files.

## 6.5 Ensure 'Superuser' Runtime Parameters are Configured (Manual)

Level: L1

The exploit is made in the configuration files. These changes are effected upon server
restart. Once detected, the unauthorized/undesired change can be made by editing the
altered configuration file and executing a server restart. In the case where the
parameter has been set on the command-line invocation of pg_ctl the restart
invocation is insufficient and an explicit stop and start must instead be made.
Detecting a change is possible by one of the following methods:
1. Query the view pg_settings and compare with previous query outputs for any
changes.
2. Review the configuration files postgreql.conf and postgreql.auto.conf and
compare with previously archived file copies for any changes
3. Examine the process output and look for parameters that were used at server
startup:

```text
ps aux | grep -E -- '[p]ost.*-[D]'
```

4. Examine the contents of $PGDATA/postmaster.opts

## 6.6 Ensure 'User' Runtime Parameters are Configured (Manual)

Level: L1

In the matter of a user session, the login sessions must be validated that it is not
executing undesired parameter changes. In the matter of attributes that have been
changed in entities, they must be manually reverted to their default value(s).

## 6.7 Ensure FIPS 140-2 OpenSSL Cryptography Is Used (Automated)

Level: L1

Configure OpenSSL to be FIPS compliant as PostgreSQL uses OpenSSL for
cryptographic modules. To configure OpenSSL to be FIPS 140-2 compliant, see the
official RHEL Documentation. Below is a general summary of the steps required:
To switch the system to FIPS mode in RHEL 9:

```text
# fips-mode-setup --enable
Kernel initramdisks are being regenerated. This might take some time. Setting system policy to FIPS
Note: System-wide crypto policies are applied on application start-up.
It is recommended to restart the system for the change of policies
to fully take place.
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

## 6.8 Ensure TLS is enabled and configured correctly (Automated)

Level: L1

For this example, and ease of illustration, we will be using a self-signed certificate
(generated via openssl) for the server, and the PostgreSQL defaults for file naming and
location in the PostgreSQL $PGDATA directory.

```text
# whoami
postgres
# # create new certificate and enter details at prompts
# openssl req -new -text -out server.req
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
# # remove passphrase (required for automatic server start up, if not using `ssl_passphrase_command`)
# openssl rsa -in privkey.pem -out server.key && rm privkey.pem
Enter pass phrase for privkey.pem:
writing RSA key
# # modify certificate to self signed, generate .key and .crt files
# openssl req -x509 -in server.req -text -key server.key -out server.crt
# # copy .key and .crt files to appropriate location, here default $PGDATA
$ cp server.key server.crt $PGDATA
# # restrict file mode for server.key
$ chmod og-rwx server.key
```

Edit the PostgreSQL configuration file postgresql.conf to ensure the following items
are set. Again, we are using defaults. Note that altering these parameters will require
restarting the cluster.

```text
# (change requires restart)
ssl = on
# force clients to use TLS v1.3 or newer
ssl_min_protocol_version = 'TLSv1.3'
# (change requires restart)
ssl_cert_file = 'server.crt'
# (change requires restart)
ssl_key_file = 'server.key'
```

Finally, restart PostgreSQL and confirm ssl using commands outlined in Audit
Procedures:

```text
postgres=# show ssl;
 ssl
-----
 on
(1 row)
```

## 6.9 Ensure the TLSv1.0 and TLSv1.1 Protocols are Disabled (Automated)

Level: L1

Adjust the ssl_min_protocol_version to at least TLSv1.2:

```text
ALTER SYSTEM SET ssl_min_protocol_version = 'TLSv1.2';
```

or (preferred):

```text
ALTER SYSTEM SET ssl_min_protocol_version = 'TLSv1.3';
```

In either case, make the change active:

```text
SELECT pg_reload_conf();
SHOW ssl_min_protocol_version;
```

## 6.10 Ensure Weak SSL/TLS Ciphers Are Disabled (Automated)

Level: L1

Add or modify the ssl_ciphers directive to the following value:

```text
postgres=# ALTER SYSTEM SET ssl_ciphers = 'TLS_AES_256_GCM_SHA384,TLS_AES_128_GCM_SHA256,TLS_AES_128_CCM_SHA256'; ALTER SYSTEM
postgres=# SELECT pg_reload_conf();
 pg_reload_conf
----------------
 t
(1 row)
```

## 6.11 Ensure the pgcrypto extension is installed and configured correctly (Manual)

Level: L1

The pgcrypto extension is included with the PostgreSQL contrib package. Although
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

## 7.1 Ensure a replication-only user is created and used for streaming replication (Manual)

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

When using pg_basebackup (or other replication tools) on your standby server, you
would use the replication_user (and its password).
Ensure you allow the new user via your pg_hba.conf file:

```text
# note that 'replication' in the 2nd column is required and is a special
# keyword, not a real database
hostssl replication     replication_user    0.0.0.0/0         scram-sha-256
```

## 7.2 Ensure logging of replication commands is configured (Manual)

Level: L1

To enable the logging of replication commands, execute the following:

```text
postgres=# ALTER SYSTEM SET log_replication_commands = 'on';
ALTER SYSTEM
postgres=# SELECT pg_reload_conf();
 pg_reload_conf
----------------
 t
(1 row)
postgres=# show log_replication_commands;
 log_replication_commands
--------------------------
 on
(1 row)
```

## 7.3 Ensure base backups are configured and functional (Manual)

Level: L1

Executing base backups using pg_basebackup requires the following steps on the
standby server:

```text
$ whoami
postgres
$ pg_basebackup --host=name_or_IP_of_master \
--port=5432 \
--username=replication_user \
--pgdata=~postgres/14/data \
--progress --verbose --write-recovery-conf --wal-method=stream
```

## 7.4 Ensure WAL archiving is configured and functional (Automated)

Level: L1

Change parameters and restart the server as required.

## 7.5 Ensure streaming replication parameters are configured correctly (Manual)

Level: L1

Review prior sections in this benchmark regarding TLS certificates, replication user, and
WAL archiving.
Confirm the file $PGDATA/standby.signal is present on the STANDBY host and
$PGDATA/postgresql.auto.conf contains lines similar to the following:

```text
primary_conninfo = 'user=replication_user password=mypassword host=mySrcHost port=5432 sslmode=require sslcompression=1'
```

## 8.1 Ensure PostgreSQL subdirectory locations are outside the data cluster (Manual)

Level: L1

Perform the following steps to remediate the subdirectory locations and permissions:
• Determine appropriate data, log, and tablespace directories and locations based
on your organization's security policies. If necessary, relocate all listed directories
outside the data cluster.
• If not relocating temp_tablespaces, the temp_file_limit parameter must be
changed from its default value.
• Ensure file permissions are restricted as much as possible, i.e. only superuser
read access.
• When directories are relocated to other partitions, ensure that they are of
sufficient size to mitigate against excessive space utilization.
• Lastly, change the settings accordingly in the postgresql.conf configuration file
and restart the database cluster for changes to take effect.
To relocate temp_tablespaces to an existing mount point outside the data cluster is
accomplished by:

```text
postgres=# CREATE TABLESPACE temp_tablespc LOCATION '/path/to/existing/desired/mount/point';
postgres=# ALTER SYSTEM SET temp_tablespaces = 'temp_tablespc';
postgres=# SELECT pg_reload_conf();
```

## 8.2 Ensure the backup and restore tool, 'pgBackRest', is installed and configured (Automated)

Level: L1

pgBackRest is not installed nor configured for PostgreSQL by default, but instead is
maintained as a GitHub project. Fortunately, it is a part of the PGDG repository and can
be easily installed:

```text
# whoami
root
# dnf -y install https://dl.fedoraproject.org/pub/epel/epel-release-latest-9.noarch.rpm
<snip>
Installed:
  epel-release-9-10.el9.noarch
Complete!
# dnf -y install pgbackrest
<snip>
Installed:
  libssh2-1.11.1-1.el9.x86_64                          pgbackrest-2.57.0-4PGDG.rhel9.x86_64
Complete!
```

Once installed, pgBackRest must be configured for things like stanza name, backup
location, retention policy, logging, etc. Please consult the configuration guide.
If employing pgBackRest for your backup/recovery solution, ensure the repository, base
backups, and WAL archives are stored on a reliable file system separate from the
database server. Further, the external storage system where backups reside should
have limited access to only those system administrators as necessary. Finally, as with
any backup/recovery solution, stringent testing must be conducted. A backup is only
good if it can be restored successfully.

## 8.3 Ensure miscellaneous configuration settings are correct (Manual)

Level: L1

Follow these steps to remediate the configuration:
• Determine permissions based on your organization's security policies.
• Relocate all files and ensure their permissions are restricted as much as
possible, i.e. only superuser read access.
• Ensure all directories where these files are located have restricted permissions
such that the superuser can read but not write.
• Lastly, change the settings accordingly in the postgresql.conf configuration file
and restart the database cluster for changes to take effect.
