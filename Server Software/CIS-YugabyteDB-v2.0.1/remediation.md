# Remediation steps - CIS YugabyteDB Benchmark v2.0.1

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 Ensure packages are obtained from authorized repositories (Manual)

Level: L1

Alter the configured repositories so they only include valid and authorized sources of
packages.

```text
#!/bin/bash
# URL of the file to download FILE_URL="https://software.yugabyte.com/releases/2025.2.4.0/yugabyte-2025.2.4.0-b122-linux-x86_64.tar.gz"
# Download the file
wget $FILE_URL
```

## 1.2 Ensure systemd Service Files Are Enabled (Manual)

Level: L1

Irrespective of package source, YugabyteDB services can be identified because it
typically includes the text string "yugabyted". PGDG installs do not automatically
register the service as a "want" of the default systemd target. Multiple instances of
YugabyteDB services often distinguish themselves using a version number.

```text
# whoami root
# systemctl enable yugabyted
Created symlink /etc/systemd/system/multi-user.target.wants/yugabyted.service → /usr/lib/systemd/system/yugabyted.service.
# systemctl list-dependencies multi-user.target | grep -i yugabyted ├─yugabyted.service
```

## 1.3 Ensure Data Cluster Initialized Successfully (Automated)

Level: L1

In the case of a cluster initialization failure, please visit YugabyteDB Troubleshooting
guide: https://docs.yugabyte.com/preview/troubleshoot/

## 1.4 Ensure a separate user and group exist for YugabyteDB (Manual)

Level: L2

Create a group for YugabyteDB (if it does not already exist)

```text
sudo groupadd yugabyte
```

Create a user which is only used for running YugabyteDB and its related processes

```text
sudo useradd -m -d /home/yugabyte -s /bin/bash -g yugabyte -u <USERID_NUMBER> yugabyte
```

Replacing \<USERID_NUMBER\> with a number not already used on the server

## 1.5 Ensure latest version of YugabyteDB is installed (Automated)

Level: L2

Upgrade to the latest stable version of the YugabyteDB software:
Upgrade YB-Master
Use the following procedure to upgrade a YB-Master:
1. Stop the older version of the YB-Master process, as follows:
pkill yb-master
2. Verify that you are on the directory of the new version, as follows:
cd /home/yugabyte/softwareyb-$VER/
3. Start the newer version of the YB-Master process. For more information, see
Start YB-Masters.
4. Verify in http://\<any-yb-master\>:7000/ that all YB-Masters are alive.
5. Pause for approximately 60 seconds before upgrading the next YB-Master.
Upgrade YB-TServer
Use the following procedure to upgrade a YB-TServer:
1. Stop the older version of the yb-tserver process, as follows: pkill yb-
tserver
2. Verify that you're on the directory of the new version, as follows: cd
/home/yugabyte/softwareyb-$VER/
3. Start the newer version of the YB-TServer process.
4. Verify in http://\<any-yb-master\>:7000/tablet-servers to see if the
new YB-TServer is alive and heart beating.
5. Pause for approximately 60 seconds before upgrading the next YB-TServer.
Promote AutoFlags
Use the yb-admin utility to promote the new AutoFlags, as follows:

```text
./bin/yb-admin \
    -master_addresses <master-addresses> \
    promote_auto_flags
```

Upgrade the YSQL system catalog
After completing the YugabyteDB upgrade process, use the yb-admin utility to upgrade
the YSQL system catalog, as follows:

```text
./bin/yb-admin \
    -master_addresses <master-addresses> \
    upgrade_ysql
```

Expect to see the following output:

```text
YSQL successfully upgraded to the latest version
```

In certain scenarios, a YSQL upgrade can take longer than 60 seconds, which is the
default timeout value for yb-admin. If this happens, run the following command with a
greater timeout value:

```text
./bin/yb-admin \
    -master_addresses ip1:7100,ip2:7100,ip3:7100 \
    -timeout_ms 180000 \
    upgrade_ysql
```

## 1.6 Ensure the YugabyteDB service is run as a non-root user (Automated)

Level: L2

Create a group for yugabyte (if it does not already exist)

```text
sudo groupadd yugabyte
```

Create a user which is only used for running YugabyteDB and its related processes.

```text
sudo groupadd -m -d <DIRECTORY_WHERE_YUGABYTEDB_INSTALLED> -s /bin/bash -g yugabyte -u <USERID_NUMBER> yugabyte
```

Replacing \<DIRECTORY_WHERE_YUGABYTEDB_INSTALLED with the full path of where
YugabyteDB binaries are installed. Replacing \<USERID_NUMBER\> with a number not
already used on the server

## 1.7 Ensure clocks are synchronized on all nodes (Manual)

Level: L2

Install and start the time protocol on every node in the YugabyteDB cluster.

## 2.1 Ensure the file permissions mask is correct (Manual)

Level: L1

Depending upon the yugabyte user's environment, the umask is typically set in the
initialization file .bash_profile, but may also be set in .profile or .bashrc. To set the
umask, add the following to the appropriate profile file:

```text
# whoami yugabyte
# cd ~
# ls -ld .{bash_profile,profile,bashrc}
ls: cannot access '.bash_profile': No such file or directory
ls: cannot access '.profile': No such file or directory
ls: cannot access '.bashrc': No such file or directory
# echo "umask 077" >> .bash_profile
# source .bash_profile
# umask 0077
```

## 3.1.1 Ensure the log destinations are set correctly (Automated)

Level: L1

Use the yb-tserver binary and its flags to configure the YB-TServer server. Add the
following GFLAG to YB-TServer:

```text
./bin/yb-tserver --ysql_pg_conf_csv=“log_destination='stderr'”
```

## 3.1.2 Ensure the filename pattern for log files is set correctly (Automated)

Level: L1

Use the yb-tserver binary and its flags to configure the YB-TServer server. Add the
following GFLAG to YB-TServer:

```text
./bin/yb-tserver --ysql_pg_conf_csv=“log_filename='postgresql-%a.log'”
```

## 3.1.3 Ensure the log file permissions are set correctly (Automated)

Level: L1

Use the yb-tserver binary and its flags to configure the YB-TServer server (in this
example, setting it to 0660). Add the following GFLAG to YB-TServer:

```text
./bin/yb-tserver --ysql_pg_conf_csv=“log_file_mode='0660'”
```

## 3.1.4 Ensure 'log_truncate_on_rotation' is enabled (Automated)

Level: L1

Use the yb-tserver binary and its flags to configure the YB-TServer server. Add the
following GFLAG to YB-TServer:

```text
./bin/yb-tserver --ysql_pg_conf_csv=“log_truncate_on_rotation='on'”
```

## 3.1.5 Ensure the maximum log file lifetime is set correctly (Automated)

Level: L1

Use the yb-tserver binary and its flags to configure the YB-TServer server (in this
example, setting it to 10d). Add the following GFLAG to YB-TServer:

```text
./bin/yb-tserver --ysql_pg_conf_csv=“log_rotation_age='10d'”
```

## 3.1.6 Ensure the maximum log file size is set correctly (Automated)

Level: L1

Use the yb-tserver binary and its flags to configure the YB-TServer server (in this
example, setting it to 1GB). Add the following GFLAG to YB-TServer:

```text
./bin/yb-tserver --ysql_pg_conf_csv=“log_rotation_size='1GB'”
```

## 3.1.7 Ensure the correct syslog facility is selected (Manual)

Level: L1

Use the yb-tserver binary and its flags to configure the YB-TServer server (in this
example, setting it to the LOCAL1 facility). Add the following GFLAG to YB-TServer:

```text
./bin/yb-tserver --ysql_pg_conf_csv=“syslog_facility='local1'”
```

## 3.1.8 Ensure syslog messages are not suppressed (Manual)

Level: L1

Use the yb-tserver binary and its flags to configure the YB-TServer server. Add the
following GFLAG to YB-TServer:

```text
./bin/yb-tserver --ysql_pg_conf_csv=“syslog_sequence_numbers='off'”
```

## 3.1.9 Ensure syslog messages are not lost due to size (Manual)

Level: L1

Use the yb-tserver binary and its flags to configure the YB-TServer server. Add the
following GFLAG to YB-TServer:

```text
./bin/yb-tserver --ysql_pg_conf_csv=“syslog_split_messages='on'”
```

## 3.1.10 Ensure the program name for YugabyteDB syslog messages is correct (Automated)

Level: L1

Use the yb-tserver binary and its flags to configure the YB-TServer server (in this
example, assuming a program name of yugabyte). Add the following GFLAG to YB-
TServer:

```text
./bin/yb-tserver --ysql_pg_conf_csv="syslog_ident='yugabyte'"
```

## 3.1.11 Ensure the correct messages are written to the server log (Automated)

Level: L1

Use the yb-tserver binary and its flags to configure the YB-TServer server (in this
example, to set it to warning). Add the following GFLAG to YB-TServer:

```text
./bin/yb-tserver --ysql_pg_conf_csv="log_min_messages='warning'"
```

## 3.1.12 Ensure the correct YSQL statements generating errors are recorded (Automated)

Level: L1

Use the yb-tserver binary and its flags to configure the YB-TServer server (in the
example, to warning). Add the following GFLAG to YB-TServer:

```text
./bin/yb-tserver --ysql_pg_conf_csv="log_min_error_statement='warning'"
```

## 3.1.13 Ensure 'debug_print_parse' is disabled (Automated)

Level: L1

Use the yb-tserver binary and its flags to configure the YB-TServer server. Add the
following GFLAG to YB-TServer:

```text
./bin/yb-tserver --ysql_pg_conf_csv="debug_print_parse='off'"
```

## 3.1.14 Ensure 'debug_print_rewritten' is disabled (Automated)

Level: L1

Use the yb-tserver binary and its flags to configure the YB-TServer server. Add the
following GFLAG to YB-TServer:

```text
./bin/yb-tserver --ysql_pg_conf_csv="debug_print_rewritten='off'"
```

## 3.1.15 Ensure 'debug_print_plan' is disabled (Automated)

Level: L1

Use the yb-tserver binary and its flags to configure the YB-TServer server. Add the
following GFLAG to YB-TServer:

```text
./bin/yb-tserver --ysql_pg_conf_csv="debug_print_plan='off'"
```

## 3.1.16 Ensure 'debug_pretty_print' is enabled (Automated)

Level: L1

Use the yb-tserver binary and its flags to configure the YB-TServer server. Add the
following GFLAG to YB-TServer:

```text
./bin/yb-tserver --ysql_pg_conf_csv="debug_pretty_print='on'"
```

## 3.1.17 Ensure 'log_connections' is enabled (Automated)

Level: L1

Use the yb-tserver binary and its flags to configure the YB-TServer server. Add the
following GFLAG to YB-TServer:

```text
./bin/yb-tserver --ysql_pg_conf_csv="log_connections='on'"
```

## 3.1.18 Ensure 'log_disconnections' is enabled (Automated)

Level: L1

Use the yb-tserver binary and its flags to configure the YB-TServer server. Add the
following GFLAG to YB-TServer:

```text
./bin/yb-tserver --ysql_pg_conf_csv="log_disconnections='on'"
```

## 3.1.19 Ensure 'log_error_verbosity' is set correctly (Automated)

Level: L1

Use the yb-tserver binary and its flags to configure the YB-TServer server (in this
example, to verbose). Add the following GFLAG to YB-TServer:.

```text
./bin/yb-tserver --ysql_pg_conf_csv="log_error_verbosity=’verbose'"
```

## 3.1.20 Ensure 'log_hostname' is set correctly (Automated)

Level: L1

Use the yb-tserver binary and its flags to configure the YB-TServer server (in this
example, to off). Add the following GFLAG to YB-TServer:

```text
./bin/yb-tserver --ysql_pg_conf_csv="log_hostname='off'"
```

## 3.1.21 Ensure 'log_line_prefix' is set correctly (Automated)

Level: L1

Use the yb-tserver binary and its flags to configure the YB-TServer server. Add the
following GFLAG to YB-TServer:

```text
./bin/yb-tserver --ysql_pg_conf_csv="\"log_line_prefix='%m [%p]: [%l-1] db=%d,user=%u,app=%a,client=%h '\""
```

## 3.1.22 Ensure 'log_statement' is set correctly (Automated)

Level: L1

Use the yb-tserver binary and its flags to configure the YB-TServer server. Add the
following GFLAG to YB-TServer:

```text
./bin/yb-tserver --ysql_pg_conf_csv="log_statement='ddl'"
```

## 3.1.23 Ensure 'log_timezone' is set correctly (Automated)

Level: L1

Use the yb-tserver binary and its flags to configure the YB-TServer server (in this
example, setting it to UTC). Add the following GFLAG to YB-TServer:

```text
./bin/yb-tserver --ysql_pg_conf_csv=“log_timezone='UTC'”
```

## 3.2 Ensure the YugabyteDB Audit Extension (pgAudit) is enabled (Automated)

Level: L1

After configuring the YB-TServer and starting the cluster, create the pgAudit extension
by executing the following YSQL statement:

```text
yugabyte=# CREATE EXTENSION IF NOT EXISTS pgaudit;
CREATE EXTENSION
```

You only need to run this statement on a single node, and it will apply across your
cluster.
Use the yb-tserver binary to configure the required audit scope. Add the following
GFlag to YB-TServer:

```text
./bin/yb-tserver --ysql_pg_conf_csv="pgaudit.log='WRITE, DDL, ROLE, MISC',pgaudit.log_level=notice,pgaudit.log_client=ON"
```

This sets the minimum recommended audit scope: WRITE
(INSERT/UPDATE/DELETE/TRUNCATE), DDL (CREATE/ALTER/DROP), ROLE
(GRANT/REVOKE), and MISC (DISCARD/FETCH/CHECKPOINT/VACUUM).

## 3.3 Ensure that auditing is enabled for YCQL (Manual)

Level: L2

Use the yb-tserver binary and its flags to configure the YB-TServer server. Add the
following GFLAG to YB-TServer:

```text
./bin/yb-tserver <options> --ycql_enable_audit_log=true
```

## 4.1 Ensure sudo is configured correctly (Manual)

Level: L1

As superuser root, execute the following commands:

```text
# echo '%dba ALL= /bin/su - yugabyte' > /etc/sudoers.d/yugabyte
# chmod 600 /etc/sudoers.d/yugabyte
```

This grants any Operating System user that is a member of the dba group to use sudo
su - yugabyte to become the yugabyte user. Ensure that all Operating System
user's that need such access are members of the group.

## 4.2 Ensure excessive administrative privileges are revoked (Manual)

Level: L1

If any regular or application users have been granted excessive administrative rights,
those privileges should be removed immediately via the Yugabyte ALTER ROLE YSQL
command. Using the same example above, the following YSQL statements revoke all
unnecessary elevated administrative privileges from the regular user appuser:

```text
# whoami
yugabyte
# ysqlsh -c "ALTER ROLE appuser NOSUPERUSER;" ALTER ROLE
# ysqlsh -c "ALTER ROLE appuser NOCREATEROLE;" ALTER ROLE
# ysqlsh -c "ALTER ROLE appuser NOCREATEDB;" ALTER ROLE
# ysqlsh -c "ALTER ROLE appuser NOREPLICATION;" ALTER ROLE
# ysqlsh -c "ALTER ROLE appuser NOBYPASSRLS;" ALTER ROLE
# ysqlsh -c "ALTER ROLE appuser NOINHERIT;" ALTER ROLE
```

Verify the appuser now passes your check by having no defined Attributes:

```text
# whoami
yugabyte
# ysqlsh -c "\du appuser"
List of roles
Role name | Attributes | Member of
        + +  appuser | | {}
```

## 4.3 Ensure excessive function privileges are revoked (Automated)

Level: L1

Where possible, revoke SECURITY DEFINER on YugabyteDB functions. To change a
SECURITY DEFINER function to SECURITY INVOKER, run the following YSQL:

```text
# whoami root
# sudo su - yugabyte
# ysqlsh -c "ALTER FUNCTION [functionname] SECURITY INVOKER;"
```

If it is not possible to revoke SECURITY DEFINER, ensure the function can be executed
by only the accounts that absolutely need such functionality:

```text
yugabyte=# SELECT proname, proacl FROM pg_proc WHERE proname = 'delete_customer'; proname | proacl
        +  delete_customer | {=X/postgres,postgres=X/postgres,appwriter=X/postgres}
(1 row)
yugabyte=# REVOKE EXECUTE ON FUNCTION delete_customer(integer,boolean) FROM appreader;
REVOKE
yugabyte=# SELECT proname, proacl FROM pg_proc WHERE proname = 'delete_customer'; proname | proacl
        +  delete_customer | {=X/postgres,postgres=X/postgres}
(1 row)
```

Based on the output above, appreader=X/postgres no longer exists in the proacl
column results returned from the query and confirms appreader is no longer granted
execute privilege on the function.

## 4.4 Ensure excessive DML privileges are revoked (Manual)

Level: L1

If a given database user has been granted excessive DML privileges for a given
database table, those privileges should be revoked immediately using the REVOKE
YSQL command.
Continuing with the example above, remove unauthorized grants for appreader user
using the REVOKE statement and verify the Boolean values are now false.

```text
yugabyte=# REVOKE INSERT, UPDATE, DELETE ON TABLE customer FROM appreader; REVOKE yugabyte=# select t.tablename, u.usename, has_table_privilege(u.usename, t.tablename, 'select') as select, has_table_privilege(u.usename, t.tablename, 'insert') as insert, has_table_privilege(u.usename, t.tablename, 'update') as update, has_table_privilege(u.usename, t.tablename, 'delete') as delete
from pg_tables t, pg_user u where t.tablename = 'customer'
and u.usename in ('appwriter','appreader');
tablename | usename | select | insert | update | delete
        + + + + +
```

## 4.5 Ensure Row Level Security (RLS) is configured correctly (Manual)

Level: L1

In this example, we are using the using the example passwd table. We will create three
database roles to illustrate the workings of RLS:

```text
yugabyte=# CREATE ROLE admin; CREATE ROLE
yugabyte=# CREATE ROLE bob; CREATE ROLE
yugabyte=# CREATE ROLE alice; CREATE ROLE
```

Now, we will insert known data into the passwd table:

```text
yugabyte=# INSERT INTO passwd VALUES
('admin','xxx',0,0,'Admin','111-222-3333',null,'/root','/bin/dash');
INSERT 0 1
yugabyte=# INSERT INTO passwd VALUES
('bob','xxx',1,1,'Bob','123-456-7890',null,'/home/bob','/bin/zsh');
INSERT 0 1
yugabyte=# INSERT INTO passwd VALUES
('alice','xxx',2,1,'Alice','098-765-4321',null,'/home/alice','/bin/zsh'); INSERT 0 1
```

And we will enable RLS on the table:

```text
yugabyte=# ALTER TABLE passwd ENABLE ROW LEVEL SECURITY; ALTER TABLE
```

Now that RLS is enabled, we need to define one or more policies. Create the
administrator policy and allow it access to all rows:

```text
yugabyte=# CREATE POLICY admin_all ON passwd TO admin USING (true) WITH CHECK (true);
CREATE POLICY
```

Create a policy for normal users to view all rows:

```text
yugabyte=# CREATE POLICY all_view ON passwd FOR SELECT USING (true); CREATE POLICY
```

Create a policy for normal users that allows them to update only their own rows and to
limit what values can be set for their login shell:

```text
yugabyte=# CREATE POLICY user_mod ON passwd FOR UPDATE USING (current_user = user_name)
WITH CHECK (
current_user = user_name AND
shell IN ('/bin/bash','/bin/sh','/bin/dash','/bin/zsh','/bin/tcsh')
);
CREATE POLICY
```

Grant all the normal rights on the table to the admin user:

```text
yugabyte=# GRANT SELECT, INSERT, UPDATE, DELETE ON passwd TO admin; GRANT
```

Grant only select access on non-sensitive columns to everyone:

```text
yugabyte=# GRANT SELECT
(user_name, uid, gid, real_name, home_phone, extra_info, home_dir, shell) ON passwd TO public;
GRANT
```

Grant update to only the sensitive columns:

```text
yugabyte=# GRANT UPDATE
(pwhash, real_name, home_phone, extra_info, shell) ON passwd TO public;
GRANT
```

Ensure that no one has been granted Bypass RLS inadvertently, by running the psql
display command \du+. If unauthorized users do have Bypass RLS granted then
resolve this using the ALTER ROLE \<user\> NOBYPASSRLS; command. You can now
verify that 'admin', 'bob', and 'alice' are properly restricted by querying the passwd table
as each of these roles.

## 5.1 Ensure that authentication is enabled for YCQL interface of the YugabyteDB (Automated)

Level: L2

Use the yb-tserver binary and its flags to configure the YB-TServer server. Add the
following GFLAG to YB-TServer:

```text
./bin/yb-tserver --use_cassandra_authentication=true
```

## 5.2 Ensure that the default password changed for the cassandra role (Manual)

Level: L2

Change the password for the cassandra role by issuing the following command:

```text
cassandra@ycqlsh> ALTER ROLE cassandra WITH PASSWORD = 'new_password';
```

Where 'new_password' is replaced with the password of your choosing.
Verify the default password no longer works:

```text
./bin/ycqlsh -u cassandra -p cassandra
Connection error:
  ... Provided username 'cassandra' and/or password are incorrect ...
```

You can now connect to the cluster using the new password:

```text
./bin/ycqlsh -u cassandra -p new_password
```

## 5.3 Ensure the cassandra and superuser roles are separate (Manual)

Level: L2

To remediate a misconfiguration, perform the following steps:
1. Execute the following command:

```text
create role '<NEW_ROLE_HERE>' with password='<NEW_PASSWORD_HERE>' and login=TRUE and superuser=TRUE ;
grant all permissions on all keyspaces to <NEW_ROLE_HERE>;
```

Note: Replace \<NEW_ROLE_HERE\> with the desired role and \<NEW_PASSWORD_HERE\>
with a password.
1. Verify the new role is working.
2. Remove the superuser role from the cassandra account by executing the
following command:

```text
ALTER ROLE cassandra WITH SUPERUSER=FALSE;
```

To enhance security further, disable login ability for this role by issuing the following
command:

```text
ALTER ROLE cassandra WITH LOGIN=FALSE;
```

## 5.4 Ensure there are no unnecessary roles or excessive privileges (Manual)

Level: L2

Remove any unnecessary roles and/or permissions in accordance with organizational
needs.
Drop unnecessary roles by issuing the following command:

```text
cassandra@ycqlsh> DROP ROLE IF EXISTS developer
```

Alternatively, you can revoke permissions. For example, you can revoke the
engineering role from the user john as follows:

```text
cassandra@ycqlsh> REVOKE engineering FROM john;
```

## 5.5 Ensure that YCQL only listens for network connections on authorized interfaces (Manual)

Level: L2

Use the yb-tserver binary and its flags to configure the YB-TServer server. Add the
following GFLAG to YB-TServer:

```text
./bin/yb-tserver --cql_proxy_bind_address <ip address>:<port>
```

## 5.6 Ensure ysql_enable_auth is set to true (Automated)

Level: L1

Add the --ysql_enable_auth=true GFlag to each YB-TServer service startup
configuration:

```text
./bin/yb-tserver --ysql_enable_auth=true [other flags...]
```

Restart the YB-TServer process for the change to take effect. Verify using the audit
procedure above.
Note: On YugabyteDB 2024.2 and 2025.1 (and clusters upgraded from those releases),
enabling ysql_enable_auth auto-generates md5-based HBA rules. Configure explicit
HBA rules per Recommendation 5.8 and set password_encryption per
Recommendation 5.9 to enforce SCRAM-SHA-256 end to end.

## 5.7 Ensure the default password is changed for the yugabyte superuser (Manual)

Level: L1

Change the default password for the yugabyte superuser:

```text
yugabyte=# ALTER ROLE yugabyte WITH PASSWORD '<new_strong_password>';
```

Use a strong password that meets your organization's password policy. Store the new
password securely in your organization's secrets management system.

## 5.8 Ensure HBA configuration prohibits weak authentication methods (Manual)

Level: L1

Update the --ysql_hba_conf_csv GFlag so that all reachable entries use strong
authentication, and terminate the list with a reject catch-all to neutralize any auto-
generated rules:

```text
./bin/yb-tserver \
  --ysql_hba_conf_csv='local all yugabyte trust,host all all 0.0.0.0/0 scram-sha-256,host all all ::0/0 scram-sha-256,host all all all reject'
```

Adjust based on your network topology. If using LDAP, replace scram-sha-256 with ldap
and the appropriate LDAP server parameters; per the flag's CSV format, enclose any
entry containing commas or double quotes in double quotes, doubling any inner double
quotes. Set password_encryption per Recommendation 5.9 before creating or altering
role passwords. Restart YB-TServer after changes.

## 5.9 Ensure password_encryption is set to scram-sha-256 (Automated)

Level: L1

Add the following GFlag to the YB-TServer startup configuration:

```text
./bin/yb-tserver --ysql_pg_conf_csv="password_encryption=scram-sha-256" [other flags...]
```

Restart YB-TServer for the change to take effect. Note: Existing MD5-hashed
passwords must be re-set using ALTER ROLE to take advantage of the new hashing
algorithm.

## 6.1 Ensure login via "local" UNIX Domain Socket is configured correctly (Manual)

Level: L1

Creation of a database account that matches the local account allows PEER
authentication:

```text
# ./bin/ysqlsh -c "CREATE ROLE user1 WITH LOGIN;" CREATE ROLE
```

Execute the following as the UNIX user account, the default authentication rules should
now permit the login:

```text
# su - user1
# whoami user1
# ./bin/ysqlsh -d yugabyte
yugabyte=#
```

As per the host-based authentication rules in $PGDATA/pg_hba.conf, all login attempts
via UNIX DOMAIN SOCKETS are processed on the line beginning with local.
Once edited, the server process must reload the authentication file before it can take
effect. Improperly configured rules cannot update i.e. the old rules remain in place. The
YugabyteDB logs will report the outcome of the SIGHUP:

```text
yugabyte=# select pg_reload_conf();
 pg_reload_conf
----------------
 t
(1 row)
```

Use the yb-tserver binary and its flags to configure the YB-TServer server. Add the
following GFLAG to YB-TServer:

```text
./bin/yb-tserver --ysql_hba_conf_csv
```

## 6.2 Ensure login via "host" TCP/IP Socket is configured correctly (Manual)

Level: L1

Confirm a login attempt has been made by looking for a logged error message detailing
the nature of the authenticating failure. In the case of failed login attempts, whether
encrypted or unencrypted, check the following:
The server should be sitting on a port exposed to the remote connecting host i.e.
NOT ip address 127.0.0.1

```text
listen_addresses = '*'
```

An authenticating rule must exist in the file ysql_hba.conf
This example permits only encrypted sessions for the yugabyte role and denies all
unencrypted sessions for the yugabyte role:

```text
# TYPE DATABASE
USER
ADDRESS
METHOD
hostssl all
yugabyte
0.0.0.0/0
scram-sha-256
hostnossl all
yugabyte
0.0.0.0/0
reject
```

The following examples illustrate other possible configurations. The resultant "rule" of
success/failure depends upon the first matching line.

```text
# allow 'yugabyte' user only from 'localhost/loopback' connections # and only if you know the password
# (accepts both SSL and non-SSL connections)
# TYPE DATABASE USER ADDRESS METHOD
host all yugabyte 127.0.0.1/32 scram-sha- 256
# allow users to connect remotely only to the database named after them, # with the correct user password:
# (accepts both SSL and non-SSL connections)
# TYPE DATABASE USER ADDRESS METHOD
host samerole all 0.0.0.0/0 scram-sha- 256
# allow only those users who are a member of the 'rw' role to connect
# only to the database named after them, with the correct user password:
# (accepts both SSL and non-SSL connections)
# TYPE
DATABASE
USER
ADDRESS
METHOD
host
samerole
+rw
0.0.0.0/0
scram-sha-
256
```

## 7.1 Ensure security-relevant runtime GFlags are configured correctly (Manual)

Level: L1

Set all required parameters in a single --ysql_pg_conf_csv GFlag on every YB-TServer.
The flag may be specified only once per process; if it is repeated, only the last
occurrence takes effect. Entries whose values contain commas (such as log_line_prefix)
must be enclosed in double quotes per the flag's CSV format.

```text
./bin/yb-tserver \
  --ysql_pg_conf_csv="log_connections=on,log_disconnections=on,password_encryption=scram-sha-256,log_statement=ddl,log_hostname=off,\"log_line_prefix='%m [%p]; [%l-1] db=%d,user=%u,app=%a,client=%h '\""
```

The remaining parameters in the audit table normally require no remediation:
ignore_system_indexes, jit_debugging_support, jit_profiling_support,
allow_system_table_mods, and log_error_verbosity already default to compliant
values; if they have been explicitly overridden, remove the overriding entries from
ysql_pg_conf_csv.
session_preload_libraries and local_preload_libraries are empty by default; if set,
remove them.
shared_preload_libraries includes pgaudit by default in YugabyteDB; if it has
been overridden, restore pgaudit to the list rather than constructing a new value
(see Recommendation 3.2).
logging_collector is enabled by default by the YB-TServer.
ssl is governed by the use_client_to_server_encryption flag; see
Recommendations 7.2 and 7.3.
After modifying GFlags, restart the YB-TServer process for the changes to take effect.
Verify with:

```text
SELECT name, setting FROM pg_settings WHERE name = '<parameter_name>';
```

## 7.2 Ensure TLS is enabled and configured correctly: server to server (Automated)

Level: L1

Before you can enable and use server-to-server encryption, you need to create and
configure server certificates for each node of your YugabyteDB cluster. For information,
see: https://docs.yugabyte.com/preview/secure/tls-encryption/server-certificates/
To enable server-to-server encryption using TLS, start your YB-Master and YB-TServer
nodes using the following flags.
--use_node_to_node_encryption Set to true to enable encryption
between YugabyteDB nodes. Default value is false.
--allow_insecure_connections Set to false to disallow any service with
unencrypted communication from joining this cluster. Default value is true. Note
that this flag requires --use_node_to_node_encryption to be enabled.
--certs_for_client_dir Optional. Directory containing the certificates
created for this node to perform encrypted communication with the other nodes.
Default for YB-Masters is \<data drive\>/yb-data/master/data/certs
and for YB-TServers is \<data drive\>/yb-data/tserver/data/certs
You can enable access control by starting the yb-master services with the --
use_node_to_node_encryption=true flag as described above.
Your command should look similar to this:

```text
./bin/yb-master                               \
    --fs_data_dirs=<data directories>       \
    --master_addresses=<master addresses>   \
    --certs_dir=/home/centos/tls/$NODE_IP   \
    --allow_insecure_connections=false      \
    --use_node_to_node_encryption=true
```

Next, you can enable access control by starting the yb-tserver services using the --
use_node_to_node_encryption=true flag described above.
Your command should look similar to this:

```text
./bin/yb-tserver                                  \
    --fs_data_dirs=<data directories>           \
    --tserver_master_addrs=<master addresses>   \
    --certs_dir /home/centos/tls/$NODE_IP       \
    --use_node_to_node_encryption=true &
```

Finally, restart YugabyteDB and confirm ssl using commands outlined in Audit
Procedures:

```text
yugabyte=# SHOW ssl;
 ssl
-----
 on
(1 row)
```

## 7.3 Ensure TLS is enabled and configured correctly: client to server (Automated)

Level: L1

To enable client-to-server encryption for YSQL and YCQL, start your YB-TServer
services with the required flags described below. Your YB-Master services do not
require additional configuration.
--use_client_to_server_encryption Set to true to enable encryption
between the various YugabyteDB clients and the database cluster. Default value
is false.
--allow_insecure_connections Set to false to disallow any client with
unencrypted communication from joining this cluster. Default value is true. Note
that this flag requires --use_client_to_server_encryption to be enabled.
--certs_for_client_dir Optional. Defaults to the same directory as the
server-to-server encryption. This directory should contain the configuration for the
client to perform TLS communication with the cluster. Default value for YB-
TServer is
\<data drive\>/yb-data/tserver/data/certs.
To enable access control, follow these steps, start the yb-tserver services with the
following flag (described above):

```text
--use_client_to_server_encryption=true
```

This flag enables both encrypted and unencrypted clients to connect to the cluster. To
prevent clients without the appropriate encryption from connecting, you must add the
following flag:

```text
--allow_insecure_connections=false
```

Your command should look similar to this:

```text
./bin/yb-tserver                                       \
    --fs_data_dirs=<data directories>                \
    --tserver_master_addrs=<master addresses>        \
    --certs_for_client_dir /home/centos/tls/$NODE_IP \
    --allow_insecure_connections=false               \
    --use_client_to_server_encryption=true &
```

## 7.4 Ensure the pgcrypto extension is installed and configured correctly (Manual)

Level: L1

The pgcrypto extension is included with the YugabyteDB 'contrib' package. Although
included, it needs to be created in the database.
As the database administrator, run the following:

```text
yugabyte=# CREATE EXTENSION pgcrypto;
```

Verify pgcrypto is installed:

```text
yugabyte=# SELECT * FROM pg_available_extensions WHERE name='pgcrypto';
   name   | default_version | installed_version |         comment
----------+-----------------+-------------------+-------------------------
 pgcrypto | 1.3             | 1.3               | cryptographic functions
(1 row)
```

## 8.1 Ensure base backups are configured and functional (Manual)

Level: L1

Using distributed snapshots allows you to back up a database and then restore it in
case of a software or operational error, with minimal recovery time objectives (RTO) and
overhead.
To back up a database, create a snapshot using the create_database_snapshot
command, as follows:

```text
./bin/yb-admin -master_addresses <ip1:7100,ip2:7100,ip3:7100> create_database_snapshot ysql.<database_name>
```

A unique ID for the snapshot is returned, as shown in the following sample output:

```text
Started snapshot creation: 0d4b4935-2c95-4523-95ab-9ead1e95e794
```

You can then use this ID to check the status of the snapshot, delete it, or use it to
restore the database.
The create_database_snapshot command exits immediately, but the snapshot
may take some time to complete. Before using the snapshot, verify its status by
executing the list_snapshots command, as follows:

```text
./bin/yb-admin -master_addresses <ip1:7100,ip2:7100,ip3:7100> list_snapshots
```

All the snapshots in the cluster are listed, along with their statuses. You can find the ID
of the new snapshot and make sure it has been completed, as shown in the following
sample output:

```text
Snapshot UUID                           State       Creation Time
0d4b4935-2c95-4523-95ab-9ead1e95e794    COMPLETE    2023-04-20 00:20:38.214201
```
