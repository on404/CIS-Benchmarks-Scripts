# Remediation steps - CIS Oracle MySQL Enterprise Edition 5.7 Benchmark v2.0.0 (archived)

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 Place Databases on Non-System Partitions (Manual)

Level: L1

Perform the following steps to remediate this setting for the datadir:
1. Backup the database.
2. Choose a non-system partition new location for MySQL data.
3. Stop mysqld using a command like: service mysql stop.
4. Copy the data using a command like: cp -rp \<datadir Value\> \<new location\>.
5. Set the datadir location to the new location in the MySQL configuration file.
6. Start mysqld using a command like:

```text
service mysql start
```

Note: On some Linux distributions you may need to additionally modify apparmor
settings. For example, on a Ubuntu 14.04.1 system edit the file
/etc/apparmor.d/usr.sbin.mysqld so that the datadir access is appropriate.
The original might look like this:

```text
# Allow data dir access
/var/lib/mysql/ r,
/var/lib/mysql/** rwk,
```

Alter those two paths to be the new location you chose above. For example, if
that new location were /media/mysql, then the
/etc/apparmor.d/usr.sbin.mysqld file should include something like this:

```text
# Allow data dir access
/media/mysql/ r,
/media/mysql/** rwk,
```

## 1.2 Use Dedicated Least Privileged Account for MySQL Daemon/Service (Automated)

Level: L1

Create a user which is only used for running MySQL and directly related processes.
This user must not have administrative rights to the system. Additionally, it's best to
avoid providing shell access to such an account.
Shell access can be removed using the following command at a terminal prompt:

```text
/usr/sbin/groupadd -g 27 -o -r mysql >/dev/null 2>&1 || :
/usr/sbin/useradd -M -N -g mysql -o -r -d /var/lib/mysql -s /bin/false \
    -c "MySQL Server" -u 27 mysql >/dev/null 2>&1 || :
```

## 1.3 Disable MySQL Command History (Automated)

Level: L2

Perform the following steps to remediate this setting:
1. Remove .mysql_history if it exists.
2. Use either of the techniques below to prevent it from being created again:
o Set the MYSQL_HISTFILE environment variable to /dev/null. This will need
to be placed in the shell's startup script.
o Create $HOME/.mysql_history as a symbolic to /dev/null.

```text
> ln -s /dev/null $HOME/.mysql_history
```

Another way to prevent history from being recorded is to use --batch option.

## 1.4 Verify That the MYSQL_PWD Environment Variable Is Not In Use (Automated)

Level: L1

Check which users and/or scripts are setting MYSQL_PWD and change them to use a more
secure method.
For unattended logins you should consider:
1. MySQL Configuration Editor
2. Different authentication methods (e.g., X509 certificate verification)
3. Use MySQL Enterprise LDAP plugin with Kerberos or SASL tokens.

## 1.5 Ensure Interactive Login is Disabled (Automated)

Level: L2

Execute one of the following commands in a terminal:

```text
usermod -s /bin/false mysql
```

Or

```text
usermod -s /sbin/nologin mysql
```

## 1.6 Verify That 'MYSQL_PWD' is Not Set in Users' Profiles (Automated)

Level: L1

Check which users and/or scripts are setting MYSQL_PWD and change them to use a more
secure method.

## 2.1.1 Backup Policy in Place (Manual)

Level: L1

Create a backup policy and backup schedule.

## 2.1.2 Verify Backups are Good (Manual)

Level: L1

Implement regular backup checks and document each check.

## 2.1.3 Secure Backup Credentials (Manual)

Level: L1

Change file permissions.

## 2.1.4 The Backups Should be Properly Secured (Manual)

Level: L1

Implement encryption, properly restrict filesystem permissions, protect and backup
encryption keys.
For example, if you run MySQL Enterprise Backup include --encrypt-password

```text
$ mysqlbackup --defaults-file=/home/dbadmin/my.cnf --backup-image=/home/admin/backups/my.mbi \
  --backup-dir=/home/admin/backup-tmp --encrypt-password backup-to-image
```

Mysqlbackup includes not just the database data, but also provides for secure backup of
keys, and support for secured archival storage.

## 2.1.5 Point-in-Time Recovery (Manual)

Level: L2

Enable binlogs and create and test a restore procedure.

## 2.1.6 Disaster Recovery (DR) Plan (Manual)

Level: L1

Create a disaster recovery plan

## 2.1.7 Backup of Configuration and Related Files (Manual)

Level: L1

Add any omitted files to the backup.

## 2.2 Dedicate the Machine Running MySQL (Manual)

Level: L1

Remove excess applications or services and/or remove unnecessary roles from the
underlying operating system.

## 2.3 Do Not Specify Passwords in the Command Line (Manual)

Level: L1

Use -p without password and then enter the password when prompted, use a properly
secured .my.cnf file, or store authentication information in encrypted format in
.mylogin.cnf.

## 2.4 Do Not Reuse Usernames (Manual)

Level: L1

Add/Remove users so that each user is only used for one specific purpose.

## 2.5 Ensure Non-Default, Unique Cryptographic Material is in Use (Manual)

Level: L1

Generate new certificates, keys, and other cryptographic material as needed for each
affected MySQL instance.

## 2.6 Ensure 'password_lifetime' is Less Than or Equal to '365' (Automated)

Level: L1

To configure the global password lifetime to 365 by executing the following command:

```text
set global default_password_lifetime = 365;
```

Alternatively, configure the password lifetime for each user returned by the audit
procedure by executing the following command:

```text
ALTER USER '<username>'@'<localhost>' PASSWORD EXPIRE INTERVAL 365 DAY;
```

## 2.7 Ensure Password Complexity is Configured (Automated)

Level: L1

If not already present in the my.cnf, add this line:

```text
plugin-load=validate_password.so
```

Set password policies in accordance with the organizationally defined policy and
security best practices:

```text
set global validate_password_check_user_name='ON';
set global validate_password_dictionary_file='<FILENAME OF DICTIONARY FILE>'; set global validate_password_length=14;
set global validate_password_policy='STRONG';
```

Use with care. Passwords that are too complex in nature make it harder for users to
remember, leading to bad practices.

```text
set global validate_password_mixed_case_count=1;
set global validate_password_special_char_count=1;
set global validate_password_number_count=1;
```

## 2.8 Lock Out Accounts if Not Currently in Use (Manual)

Level: L2

To lock accounts - example:

```text
ALTER USER 'jeffrey'@'localhost' ACCOUNT LOCK;
```

To unlock accounts - example

```text
ALTER USER 'jeffrey'@'localhost' ACCOUNT UNLOCK;
```

Note: Works for CREATE as well. It is good practice to LOCK an account if created ahead
of time.

## 2.9 Ensure AES Encryption Mode for AES_ENCRYPT/AES_DECRYPT is Configured Correctly (Automated)

Level: L2

Add the following lines to the MySQL server's /etc/my.cnf:
For example, if Block Encryption Mode for aes-256 CBC

```text
block_encryption_mode=aes-256-cbc
```

## 2.10 Ensure Socket Peer-Credential Authentication is Used Appropriately (Manual)

Level: L2

Add these options under the [mysqld] option group in the MySQL /etc/my.cnf:

```text
plugin-load-add=auth_socket.so
auth_socket=FORCE_PLUS_PERMANENT
```

For example:
For an OS user which can login to MySQL using auth_socket:

```text
CREATE USER '<user>'@'localhost' IDENTIFIED WITH auth_socket;
```

The user can then login using:

```text
mysql -u <user>
```

## 2.11 Ensure MySQL is Bound to an IP Address (Automated)

Level: L2

For example, to have the MySQL server only accept connections on a specific IPv4
address, add an entry similar to this under the [mysqld] option group in the MySQL
/etc/my.cnf:

```text
bind_address=192.0.2.24
```

In this case, clients can connect to the server using --host=192.0.2.24. Connections on
other server host addresses are not permitted.

## 2.12 Limit Accepted Transport Layer Security (TLS) Versions (Automated)

Level: L2

Set the version(s) of TLS you wish to accept in mysql.conf specify TLS and Ciphers.
For example to only accept TLS 1.3 set tls_version in my.conf:

```text
tls_version=TLSv1.3
```

If TLS 1.3 is not supported on the Operating System then set to TLS 1.2:

```text
tls_version=TLSv1.2
```

Note: with this setting, only clients that support the specified TLS version(s) are able to
establish an encrypted connection to the server.

## 2.13 Require Client-Side Certificates (X.509) (Automated)

Level: L2

Create or Alter users using the REQUIRE X509.
For example:

```text
CREATE USER 'newuser2'@'%' IDENTIFIED BY <password> require x509;
```

For accounts created with a REQUIRE X509 clause, clients must specify at least --ssl-
cert and --ssl-key. In addition, --ssl-ca (or --ssl-capath) is recommended so that
the public certificate provided by the server can be verified.
For example:

```text
mysql --ssl-ca=ca.pem \
      --ssl-cert=client-cert.pem \
      --ssl-key=client-key.pem
```

## 2.14 Ensure Only Approved Ciphers are Used (Automated)

Level: L2

Set ssl_cipher in the my.cnf to an approved cipher suite:

```text
ssl_cipher='ECDHE-ECDSA-AES128-GCM-SHA256'
```

## 2.15 Implement Connection Delays to Limit Failed Login Attempts (Automated)

Level: L1

Add the following lines to my.cnf:

```text
[mysqld]
plugin-load-add=connection_control.so
connection-control=FORCE_PLUS_PERMANENT
connection-control-failed-login-attempts=FORCE_PLUS_PERMANENT connection_control_failed_connections_threshold=5 connection_control_min_connection_delay=60000 connection_control_max_connection_delay=1920000
```

Delays are in milliseconds for server response to failed connection attempt.
• 60000 (ms - 1 minute)
• 1920000 (ms, 32 minutes)
For each user set

```text
ALTER USER <user> FAILED_LOGIN_ATTEMPTS 12;
```

## 3.1 Ensure 'datadir' Has Appropriate Permissions (Automated)

Level: L1

Execute the following commands at a terminal prompt:

```text
chmod 750 <datadir>
chown mysql:mysql <datadir>
```

## 3.2 Ensure 'log_bin_basename' Files Have Appropriate Permissions (Automated)

Level: L1

Execute the following command for each log file location requiring corrected
permissions and ownership:

```text
chmod 660 <log file>
chown mysql:mysql <log file>
```

## 3.3 Ensure 'log_error' Has Appropriate Permissions (Automated)

Level: L1

Execute the following command for each log file location requiring corrected
permissions and ownership:

```text
chmod 600 <log file>
chown mysql:mysql <log file>
```

## 3.4 Ensure 'slow_query_log' Has Appropriate Permissions (Automated)

Level: L1

Set slow query log to OFF (instead use SYS schema views or query
Performance_Schema)

```text
SET @@GLOBAL.slow_query_log = OFF;
```

If slow query is enabled, execute the following command to correct permissions and
ownership:

```text
chmod 660 <log file>
chown mysql:mysql <log file>
```

## 3.5 Ensure 'relay_log_basename' Files Have Appropriate Permissions (Automated)

Level: L1

Execute the following command for each log file location requiring corrected
permissions and ownership:

```text
chmod 660 <log file>
chown mysql:mysql <log file>
```

## 3.6 Ensure 'general_log_file' Has Appropriate Permissions (Automated)

Level: L1

If you can, use MySQL SYS, PERFORMANCE_SCHEMA, or MySQL Auditing as these are more
secure options.
By default the general_log is disabled (0 or OFF). It's most secure to disable the
general_log.
To disable the general_log_file:

```text
SET @@GLOBAL.GENERAL_LOG=OFF;
```

If you must use general_log then assure the permissions are correct. Execute the
following command for each log file location requiring corrected permissions and
ownership:

```text
chmod 600 <general_log_file>
chown mysql:mysql <general_log_file>
```

## 3.7 Ensure SSL Key Files Have Appropriate Permissions (Automated)

Level: L1

Execute the following commands at a terminal prompt to remediate these settings using
the Value from the audit procedure:

```text
chown mysql:mysql <ssl_file>
chmod 400 <ssl_file>
```

## 3.8 Ensure Plugin Directory Has Appropriate Permissions (Automated)

Level: L1

To remediate these settings, execute the following commands at a terminal prompt
using the plugin_dir Value from the audit procedure. MySQL server must not be
allowed to write to this location.

```text
chmod 550 <plugin_dir Value> #(or use 554)
chown mysql:mysql <plugin_dir Value>
```

## 3.9 Ensure 'audit_log_file' Has Appropriate Permissions (Automated)

Level: L1

Execute the following commands for the audit_log_file discovered in the audit
procedure:

```text
chmod 660 <audit_log_file>
chown mysql:mysql <audit_log_file>
```

## 3.10 Secure MySQL Keyring (Automated)

Level: L1

If no keyring plugin or keyring file plugin is configured, instructions for configuring a
keyring plugin or keyring file plugin may found at:
• KMIP - https://dev.mysql.com/doc/refman/5.7/en/keyring-okv-
plugin.html#keyring-okv-configuration
• AWS - https://dev.mysql.com/doc/refman/5.7/en/keyring-aws-
plugin.html#keyring-aws-plugin-configuration
Execute the following command for each Keyring file location requiring corrected
permissions:

```text
chmod 750 <keyring file>
chown mysql:mysql <keyring file>
```

## 4.1 Ensure the Latest Security Patches are Applied (Manual)

Level: L1

Install the latest patches for your version or upgrade to the latest version.

## 4.2 Ensure Example or Test Databases are Not Installed on Production Servers (Automated)

Level: L1

Execute the following SQL statement to drop an example database:

```text
DROP DATABASE <database name>;
```

## 4.3 Ensure 'allow-suspicious-udfs' Is Set to 'OFF' (Manual)

Level: L2

Perform the following to establish the recommended state:
• Remove --allow-suspicious-udfs from the mysqld start up command line.
• Remove allow-suspicious-udfs from the MySQL option file.

## 4.4 Harden Usage for 'local_infile' on MySQL Clients (Automated)

Level: L1

Add the following line to the [mysqld] section of the MySQL configuration file and restart
the MySQL service:

```text
local-infile=OFF
```

## 4.5 Ensure 'mysqld' is Not Started With '--skip-grant-tables' (Manual)

Level: L1

Perform the following to establish the recommended state:
• Open the MySQL configuration (e.g., my.cnf) file and set:

```text
skip-grant-tables = FALSE
```

## 4.6 Ensure Symbolic Links are Disabled (Automated)

Level: L1

Perform the following actions to remediate this setting:
• Open the MySQL configuration file (my.cnf)
• Locate skip_symbolic_links in the configuration
• Set the skip_symbolic_links to YES
Note: If skip_symbolic_links does not exist, add it to the configuration file in the mysqld
section.

## 4.7 Ensure the 'daemon_memcached' Plugin is Disabled (Automated)

Level: L1

To remediate this setting, issue the following command in the MySQL command-line
client:

```text
uninstall plugin daemon_memcached;
```

This uninstalls the memcached plugin from the MySQL server.

## 4.8 Ensure the 'secure_file_priv' is Configured Correctly (Automated)

Level: L1

If you are not going to use this feature, remove secure_file_priv from the [mysqld]
section of the MySQL configuration file and restart the MySQL service.
If you need this feature add the following line to the [mysqld] section of the MySQL
configuration file and restart the MySQL service:

```text
secure_file_priv=<path_to_load_directory>
```

## 4.9 Ensure 'sql_mode' Contains 'STRICT_ALL_TABLES' (Automated)

Level: L2

Set STRICT_ALL_TABLES to the sql_mode in the server's global configuration, for example:

```text
SET GLOBAL sql_mode ='STRICT_ALL_TABLES,ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION';
```

## 4.10 Use MySQL TDE for At-Rest Data Encryption (Automated)

Level: L2

Edit my.cnf:

```text
# AUDIT LOG
sudo vi /etc/my.cnf
[mysqld]
audit-log=FORCE_PLUS_PERMANENT
audit-log-format=JSON
audit-log-encryption=AES
```

Execute this command:

```text
# DO NOT USE GENERAL LOG OR SLOW LOGS - USE AUDIT AND PERFORMANCE_SCHEMA. >SET general_log = 'OFF';
```

Run ALTER to enable encryption (Note: This will lock the table as table is encrypted).

```text
# TABLES
ALTER TABLE <tablename> ENCRYPTION = 'Y';
```

Run MySQL Enterprise Backup with encryption.
For example:

```text
$ mysqlbackup --defaults-file=/home/dbadmin/my.cnf --backup-image=/home/admin/backups/my.mbi \
  --backup-dir=/home/admin/backup-tmp --encrypt-password backup-to-image
```

## 5.1 Ensure Only Administrative Users Have Full Database Access (Manual)

Level: L1

Perform the following actions to remediate this setting:
1. Enumerate non-administrative users resulting from the audit procedure.
2. For each non-administrative user, use the REVOKE statement to remove privileges
as appropriate.

## 5.2 Ensure 'FILE' is Not Granted to Non-Administrative Users (Manual)

Level: L1

Perform the following steps to remediate this setting:
1. Enumerate the non-administrative users found in the result set of the audit
procedure.
2. For each user, issue the following SQL statement (replace \<user\> with the non-
administrative user):

```text
REVOKE FILE ON *.* FROM '<user>';
```

## 5.3 Ensure 'PROCESS' is Not Granted to Non-Administrative Users (Manual)

Level: L2

Perform the following steps to remediate this setting:
1. Enumerate the non-administrative users found in the result set of the audit
procedure
2. For each user, issue the following SQL statement (replace \<user\> with the non-
administrative user):

```text
REVOKE PROCESS ON *.* FROM '<user>';
```

## 5.4 Ensure 'SUPER' is Not Granted to Non-Administrative Users (Manual)

Level: L1

Perform the following steps to remediate this setting:
2. Enumerate the non-administrative users found in the result set of the audit
procedure
3. For each user, issue the following SQL statement (replace \<user\> with the non-
administrative user):

```text
REVOKE SUPER ON *.* FROM '<user>';
```

Next minimize administrator rights
1. Assess the minimal set of Dynamic Permissions needed by a user to
perform their duties.
2. For each user assign the appropriate Dynamic Permission and then
revoke that \<user\> SUPER capability.
For example, if administrator 'u1'@'localhost' requires SUPER for binary
log purging and system variable modification, these statements make the
required changes to the account thus limiting rights to what is needed:

```text
GRANT BINLOG_ADMIN, SYSTEM_VARIABLES_ADMIN ON *.* TO 'u1'@'localhost';
REVOKE SUPER ON *.* FROM 'u1'@'localhost';
```

## 5.5 Ensure 'SHUTDOWN' is Not Granted to Non-Administrative Users (Manual)

Level: L1

Perform the following steps to remediate this setting:
1. Enumerate the non-administrative users found in the result set of the audit
procedure.
2. For each user, issue the following SQL statement (replace \<user\> with the non-
administrative user):

```text
REVOKE SHUTDOWN ON *.* FROM '<user>';
```

## 5.6 Ensure 'CREATE USER' is Not Granted to Non-Administrative Users (Manual)

Level: L1

Perform the following steps to remediate this setting:
1. Enumerate the non-administrative users found in the result set of the audit
procedure
2. For each user, issue the following SQL statement (replace \<user\> with the non-
administrative user):

```text
REVOKE CREATE USER ON *.* FROM '<user>';
```

## 5.7 Ensure 'GRANT OPTION' is Not Granted to Non- Administrative Users (Manual)

Level: L1

Perform the following steps to remediate this setting:
1. Enumerate the non-administrative users found in the result sets of the audit
procedure
2. For each user, issue the following SQL statement (replace \<user\> with the non-
administrative user):

```text
REVOKE GRANT OPTION ON *.* FROM <user>;
```

## 5.8 Ensure 'REPLICATION SLAVE' is Not Granted to Non- Administrative Users (Manual)

Level: L1

Perform the following steps to remediate this setting:
1. Enumerate the non-replica users found in the result set of the audit procedure
2. For each user, issue the following SQL statement (replace \<user\> with the non-
replica user):

```text
REVOKE REPLICATION SLAVE ON *.* FROM <user>;
```

Use the REVOKE statement to remove the REPLICATION SLAVE privilege from users
who shouldn't have it.

## 5.9 Ensure DML/DDL Grants are Limited to Specific Databases and Users (Manual)

Level: L1

Perform the following steps to remediate this setting:
1. Enumerate the unauthorized users, hosts, and databases returned in the result
set of the audit procedure
2. For each user, issue the following SQL statement (replace \<user\> with the
unauthorized user, \<host\> with host name, and \<database\> with the database
name):

```text
REVOKE SELECT ON <host>.<database> FROM <user>;
REVOKE INSERT ON <host>.<database> FROM <user>;
REVOKE UPDATE ON <host>.<database> FROM <user>;
REVOKE DELETE ON <host>.<database> FROM <user>;
REVOKE CREATE ON <host>.<database> FROM <user>;
REVOKE DROP ON <host>.<database> FROM <user>;
REVOKE ALTER ON <host>.<database> FROM <user>;
```

## 5.10 Securely Define Stored Procedures and Functions DEFINER and INVOKER (Manual)

Level: L1

Drop and recreate stored procedures and functions using proper DEFINER and
INVOKER settings, or other code changes.

## 6.1 Ensure 'log_error' is configured correctly (Automated)

Level: L1

Perform the following actions to remediate this setting:
1. Open the MySQL configuration file (my.cnf or my.ini).
2. Set the log-error option to the path for the error log.

## 6.2 Ensure Log Files are Stored on a Non-System Partition (Automated)

Level: L1

Perform the following actions to remediate this setting:
1. Open the MySQL configuration file (my.cnf)
2. Locate the log-bin entry and set it to a file not on root (/), /var, or /usr

## 6.3 Ensure 'log_error_verbosity' is Set to '2' (Automated)

Level: L2

Perform the following actions to remediate this setting:
• Open the MySQL configuration file (my.cnf)
• Ensure the following line is found in the mysqld section

```text
log_error_verbosity = 2
```

## 6.4 Ensure 'log-raw' is Set to 'OFF' (Automated)

Level: L1

Perform the following actions to remediate this setting:
• Open the MySQL configuration file (my.cnf)
• Find the log-raw entry and set it as follows

```text
log-raw = OFF
```

## 6.5 Ensure Audit Filters Capture Connection Attempts (Manual)

Level: L1

To remediate this configuration setting, execute one of the following SQL statements:
Log All connections – Successful and Failed:

```text
SET @f = '{ "filter": { "class": { "name": "connection" } } }';
SELECT audit_log_filter_set_filter('log__all_conn_events', @f);
SELECT audit_log_filter_set_user('%', 'log_all_conn_events');
```

Or Log Only Failed Connections:

```text
SET @f='
{
  "filter": {
    "log": false,
    "class": {
        "name": "connection",
        "event": [          { "name": "connect", "log" : { "not": { "field": { "name": "status", "value": 0 } } } },
          { "name": "disconnect", "log": false }
        ]
    }
 }
 }';
select @f;
SELECT audit_log_filter_set_filter('log_conn_events', @f);
SELECT audit_log_filter_set_user('%', 'log_conn_events');
```

## 6.6 Ensure ALL Events are Audited (Automated)

Level: L2

Create Log All Filter:

```text
SELECT audit_log_filter_set_filter('log_all', '{ "filter": { "log": true } }');
```

Apply to all logins:

```text
SELECT audit_log_filter_set_user('%', 'log_all');
```

## 6.7 Set audit_log_strategy to SYNCHRONOUS or SEMISYNCRONOUS (Automated)

Level: L2

To remediate this configuration:
1. Open the MySQL configuration file (my.cnf)
2. Navigate to the mysqld section of the configuration file
3. Set audit_log_strategy='SEMISYNCHRONOUS' (or SYNCHRONOUS)

## 6.8 Ensure the Audit Plugin Can't be Unloaded (Automated)

Level: L1

To remediate this setting, follow these steps:
1. Open the MySQL configuration file (my.cnf)
2. Ensure the following line is found in the mysqld section

```text
audit_log = 'FORCE_PLUS_PERMANENT'
```

## 7.1 Ensure default_authentication_plugin is Set to a Secure Option (Automated)

Level: L1

Configure mysql to default to the sha256_password plugin.
Require sha256_password plugin to be used by default for new accounts.
Edit my.cnf, in the section [mysqld] add:

```text
default_authentication_plugin= sha256_password
```

Determine if any users are using mysql_native_password.

```text
select host, user, plugin from mysql.user;
```

Migrate these users from mysql_native_password.

```text
ALTER USER user
  IDENTIFIED WITH sha256_password IDENTIFIED BY RANDOM PASSWORD PASSWORD EXPIRE;
```

Provide users the random password value through a secure mechanism - on next login
they will be forced to change the password.

## 7.2 Ensure Passwords are Not Stored in the Global Configuration (Automated)

Level: L1

Use the mysql_config_editor to store authentication credentials in .mylogin.cnf in
encrypted form.
If not possible, use the user-specific options file, .my.cnf., and restricting file access
permissions to the user identity.

## 7.3 Ensure 'sql_mode' Contains 'NO_AUTO_CREATE_USER' (Automated)

Level: L1

Perform the following actions to remediate this setting:
1. Open the MySQL configuration file (my.cnf)
2. Find the sql_mode setting in the [mysqld] area
3. Add the NO_AUTO_CREATE_USER to the sql_mode setting

## 7.4 Ensure Passwords are Set for All MySQL Accounts (Automated)

Level: L1

For each row returned from the audit procedure, reset the password for the given user
using the following statement (as an example):

```text
ALTER USER
       <user>@<host> IDENTIFIED BY RANDOM PASSWORD PASSWORD EXPIRE;
```

This resets the password temporarily to a RANDOM string and returns that temporary
password as a result.
The user can then use this temporary password to login and is forced to set the
password to one of their choosing upon login.
Note: Replace \<user\>, \<host\> with appropriate values.

## 7.5 Set 'default_password_lifetime' to Require a Yearly Password Change (Automated)

Level: L1

To remediate this recommendation, execute the following command:

```text
SET GLOBAL default_password_lifetime=365;
```

## 7.6 Ensure Password Complexity Policies are in Place (Automated)

Level: L1

Add to the global configuration:

```text
plugin-load=validate_password.so
validate-password=FORCE_PLUS_PERMANENT
validate_password_length=14
validate_password_check_user_name=ON
validate_password_dictionary_file=<path to dictionary file> validate_password_policy=STRONG
```

Optionally set one or more of these - ensuring complexity is not overly onerous

```text
validate_password_mixed_case_count=1
validate_password_number_count=1
validate_password_special_char_count=1
```

And change passwords for users which have passwords which are identical to their
username.

## 7.7 Ensure No Users Have Wildcard Hostnames (Automated)

Level: L1

Perform the following actions to remediate this setting:
1. Enumerate all users returned after running the audit procedure.
2. Either ALTER the user's host to be specific or DROP the user.

## 7.8 Ensure No Anonymous Accounts Exist (Automated)

Level: L1

Perform the following actions to remediate this setting:
1. Enumerate the anonymous users returned from executing the audit procedure.
2. For each anonymous user, DROP or assign them a name.
Note: As an alternative, you may execute the mysql_secure_installation utility.

## 8.1 Ensure 'require_secure_transport' is Set to 'ON' and/or 'have_ssl' is Set to 'YES' (Automated)

Level: L1

Follow the procedures as documented in the MySQL 5.7 Reference Manual to setup
SSL.
Set global policy to force SSL for all connections:

```text
set require_secure_transport=ON;
```

## 8.2 Ensure 'ssl_type' is Set to 'ANY', 'X509', or 'SPECIFIED' for All Remote Users (Automated)

Level: L1

Use the ALTER USER statement to require the use of SSL:

```text
ALTER USER 'my_user'@'app1.example.com' REQUIRE X509;
```

Note: REQUIRE SSL only enforces SSL. There are additional options REQUIRE ISSUER,
REQUIRE SUBJECT which can be used to further restrict the connection.

## 8.3 Set Maximum Connection Limits for Server and per User (Manual)

Level: L1

Connect to the MySQL Database as an administrator.
For example, to set the global default per user to 50 run the command:

```text
SET PERSIST max_user_connections=50;
```

To control the maximum number of clients the server permits to connect simultaneously,
set the max_connections system variable:

```text
SET PERSIST max_connections=1000;
```

Additionally, this max user connections can be set per user as well as for a given period
of time period using CREATE or ALTER.
For example:

```text
ALTER USER 'fred'@'localhost'
WITH MAX_CONNECTIONS_PER_HOUR 5
MAX_USER_CONNECTIONS 2;
```

## 9.1 Ensure Replication Traffic Is Secured (Manual)

Level: L1

Secure the network traffic using one or more technologies to provide confidentiality and
integrity for the traffic, and mutual authentication for the servers.

## 9.2 Ensure 'MASTER_SSL_VERIFY_SERVER_CERT' Is Set to 'YES' or '1' (Automated)

Level: L1

To remediate this setting you must use the CHANGE MASTER to command.

```text
STOP SLAVE; -- required if replication was already running
CHANGE MASTER to MASTER_SSL_VERIFY_SERVER_CERT=1;
START SLAVE; -- required if you want to restart replication
```

## 9.3 Ensure 'master_info_repository' Is Set to 'TABLE' (Automated)

Level: L2

Perform the following actions to remediate this setting:
1. Open the MySQL configuration file (my.cnf)
2. Locate master_info_repository
3. Set the master_info_repository value to TABLE
Note: If master_info_repository does not exist, add it to the configuration file.

## 9.4 Ensure 'super_priv' is Not Set to 'Y' for Replication Users (Automated)

Level: L1

Execute the following steps to remediate this setting:
1. Enumerate the replication users found in the result set of the audit procedure
2. For each replication user, issue the following SQL statement (replace repl with
your replication user's name):

```text
REVOKE SUPER ON *.* FROM 'repl';
```

## 9.5 Ensure No Replication Users Have Wildcard Hostnames (Automated)

Level: L1

Perform the following actions to remediate this setting:
1. Enumerate all users returned after running the audit procedure
2. Either ALTER the user's host to be specific or DROP the user
