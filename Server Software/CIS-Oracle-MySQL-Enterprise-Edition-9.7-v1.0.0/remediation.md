# Remediation steps - CIS Oracle MySQL Enterprise Edition 9.7 Benchmark v1.0.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 Place Databases on Non-System Partitions (Manual)

Level: L1

Perform the following steps to remediate this setting for the datadir:
1. Backup the database.
2. Choose a non-system partition new location for MySQL data.
3. Stop mysqld using a command like: service mysql stop.
4. Copy the data using a command like: cp -rp\<datadir Value\> \<new
location\>.
5. Set the datadir location to the new location in the MySQL configuration file.
6. Start mysqld using a command like:

```text
service mysql start
```

Note: On some Linux distributions you may need to additionally modify
apparmor settings. For example, on an Ubuntu 14.04.1 system edit the file
/etc/apparmor.d/usr.sbin.mysqld so that the datadir access is
appropriate. The original might look like this:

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

For MySQL Client perform the following steps to remediate this setting:
1. Remove .mysql_history if it exists.
2. Use either of the techniques below to prevent it from being created again:
o Set the MYSQL_HISTFILE environment variable to /dev/null. This will
need to be placed in the shell's startup script.
o Create $HOME/.mysql_history as a symbolic link to /dev/null.

```text
> ln -s /dev/null $HOME/.mysql_history
```

Another way to prevent history from being recorded is to use the --batch option.
For MySQL Shell perform the following steps to remediate this setting:
1. Remove $HOME/.mysqlsh/history.* if files exist.
2. Use either of the techniques below to prevent it from being created again:
o Start shell and list show options using \option -l
o Set to no history using the command \option --persist
history.autoSave=1

## 1.4 Verify That the MYSQL_PWD Environment Variable is Not in Use (Automated)

Level: L1

Check which users and/or scripts are setting MYSQL_PWD and change them to use a
more secure method.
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

Check which users and/or scripts are setting MYSQL_PWD and change them to use a
more secure method.

## 1.7 Ensure MySQL is Run Under a Sandbox Environment (Manual)

Level: L2

Perform one of the following steps to remediate this setting:
• Configure MySQL to use chroot:
1. Choose a non-system partition \<chroot location\> for MySQL
2. Add chroot=\<chroot_location\> to the my.cnf option file
• Configure MySQL to run under systemd:
1. If mysql is managed by systemd and running, stop the service:

```text
$ sudo systemctl stop <mysqld>.service
```

2. If a mysql user and group do not already exist, create them:

```text
$ sudo groupadd mysql
$ sudo useradd -r -g mysql -s /bin/false mysql
```

3. Set the ownership of the base directory:

```text
$ sudo chown -R mysql:mysql /usr/local/mysql/
```

4. Create or modify the \<mysqld\>.service file in /lib/systemd/system to
include the following entries, if not already present:

```text
[Unit]
Description=MySQL Server
[Install]
WantedBy=multi-user.target
[Service]
User=mysql
Group=mysql
```

5. If mysql was not already managed by systemd execute this command:

```text
$ sudo systemctl daemon-reload
```

6. Start the MySQL server:

```text
$ sudo systemctl start <mysqld>.service
```

7. If you would like mysql to automatically run at startup execute this
command:

```text
$ sudo systemctl enable <mysqld>.service
```

• Follow documentation in the references for standing up MySQL in a Docker
container.

## 2.1.1 Backup Policy in Place (Manual)

Level: L1

Create a backup policy and backup schedule.

## 2.1.2 Verify Backups are Good (Manual)

Level: L1

Implement regular backup checks and document each check.

## 2.1.3 Secure Backup Credentials (Manual)

Level: L1

Change file permissions.

## 2.1.4 The Backups Should Be Properly Secured (Manual)

Level: L1

Implement encryption, properly restrict file system permissions, protect and backup
encryption keys.
For example, if you run MySQL Enterprise Backup, include --encrypt-password

```text
$ mysqlbackup --defaults-file=/home/dbadmin/my.cnf --backup-image=/home/admin/backups/my.mbi \
  --backup-dir=/home/admin/backup-tmp --encrypt-password backup-to-image
```

Mysqlbackup includes not just the database data, but also provides for secure backup
of keys, and support for secured archival storage.

## 2.1.5 Point-in-Time Recovery (Automated)

Level: L2

Enable binlogs, then create and test a restore procedure.

## 2.1.6 Disaster Recovery (DR) Plan (Manual)

Level: L1

Create a disaster recovery plan.

## 2.1.7 Backup of Configuration and Related Files (Manual)

Level: L1

Add any omitted files to the backup.

## 2.2.1 Ensure Binary and Relay Logs are Encrypted (Automated)

Level: L2

To remediate misconfiguration, run this command:

```text
SET GLOBAL binlog_encryption=ON;
```

If you receive the error message below, you need to install keyring. For instructions see
Section 8.4.4, “The MySQL Keyring” in the MySQL documentation.

```text
ERROR 3794 (HY000): Unable to recover binlog encryption master key, please check if keyring plugin is loaded.
```

## 2.3 Dedicate the Machine Running MySQL (Manual)

Level: L1

Remove excess applications or services and/or remove unnecessary roles from the
underlying operating system.

## 2.4 Do Not Specify Passwords in the Command Line (Manual)

Level: L1

MySQL Client:
Use -p without password and then enter the password when prompted, use a properly
secured .my.cnf file, or store authentication information in encrypted format in
.mylogin.cnf.
MySQL Shell:
Use without password and then enter the password when prompted, store
authentication information in encrypted format in .mylogin.cnf, enter shell, then
authenticate using \connect command (Note: this also ensures the username is not
exposed on the command), or use mysqlsh pluggable password store, e.g., a keychain.

## 2.5 Do Not Reuse Usernames (Manual)

Level: L1

Add/Remove users so that each user is only used for one specific purpose.

## 2.6 Ensure Non-Default, Unique Cryptographic Material is in Use (Manual)

Level: L1

Generate new certificates, keys, and other cryptographic material as needed for each
affected MySQL instance.

## 2.7 Ensure 'password_lifetime' is Less Than or Equal to '365' (Automated)

Level: L1

To configure the global password lifetime to 365, execute the following command:

```text
set persist default_password_lifetime = 365;
```

Alternatively, configure the password lifetime for each user returned by the audit
procedure by executing the following command:

```text
ALTER USER '<username>'@'<localhost>' PASSWORD EXPIRE INTERVAL 365 DAY;
```

## 2.8 Ensure Password Resets Require Strong Passwords (Automated)

Level: L1

Set a global policy that passwords may not be reused for a minimum of five password
changes:

```text
SET PERSIST password_history = 5;
```

Set a global policy that passwords have a lifetime of approximately one year (in days)

```text
SET PERSIST password_reuse_interval = 365;
```

## 2.9 Require Current Password for Password Reset (Automated)

Level: L2

Set the value to ON

```text
SET PERSIST password_require_current=ON;
```

## 2.10 Use Dual Passwords to Enable Higher Frequency Password Rotation (Manual)

Level: L2

To set dual passwords execute the following ALTER command:

```text
ALTER USER '<user>'@'<hostname>'
  IDENTIFIED BY '<new_password>'
  RETAIN CURRENT PASSWORD;
```

Once the new password has been distributed DISCARD the old password using ALTER:

```text
ALTER USER '<user>'@'<hostname>'
  DISCARD OLD PASSWORD;
```

## 2.11 Lock Out Accounts if Not Currently in Use (Manual)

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

## 2.12 Ensure AES Encryption Mode for AES_ENCRYPT/AES_DECRYPT is Configured Correctly (Automated)

Level: L2

Add the following lines to the MySQL server's /etc/my.cnf:
For example, if Block Encryption Mode for aes-256 CBC

```text
block_encryption_mode=aes-256-cbc
```

Or, run the following command:

```text
set persist block_encryption_mode='aes-256-cbc';
```

Restart the server for this change to take effect.

## 2.13 Ensure Socket Peer-Credential Authentication is Used Appropriately (Manual)

Level: L2

Add these options under the [mysqld] option group in the MySQL /etc/my.cnf:

```text
plugin-load-add=auth_socket.so
auth_socket=FORCE_PLUS_PERMANENT
```

For example:
For an OS user which can log into MySQL using auth_socket:

```text
CREATE USER '<user>'@'<localhost>' IDENTIFIED WITH auth_socket;
```

The user can then log in using:

```text
mysql -u <user>
```

## 2.14 Ensure MySQL is Bound to an IP Address (Automated)

Level: L2

For example, to have the MySQL server only accept connections on a specific IPv4
address, add an entry similar to this under the [mysqld] option group in the MySQL
/etc/my.cnf:

```text
bind_address=192.0.2.24
```

In this case, clients can connect to the server using --host=192.0.2.24. Connections
on other server host addresses are not permitted.

## 2.15 Limit Accepted Transport Layer Security (TLS) Versions (Automated)

Level: L2

Set the version(s) of TLS you wish to accept in mysql.conf to specify TLS and Ciphers.
For example to accept only TLS 1.3, set tls_version in my.conf:

```text
tls_version=TLSv1.3
```

If TLS 1.3 is not supported on the operating system then set to TLS 1.2:

```text
tls_version=TLSv1.2
```

Note: with this setting, only clients that support the specified TLS version(s) are able to
establish an encrypted connection to the server.

## 2.16 Require Client-Side Certificates (X.509) (Automated)

Level: L2

Create or Alter users using the REQUIRE X509.
For example:

```text
CREATE USER 'newuser2'@'%' IDENTIFIED BY <password> require x509;
```

For accounts created with a REQUIRE X509 clause, clients must specify at least --ssl-
cert and --ssl-key. In addition, --ssl-ca (or --ssl-capath) is recommended so
that the public certificate provided by the server can be verified.
For example:

```text
mysql --ssl-ca=ca.pem \
      --ssl-cert=client-cert.pem \
      --ssl-key=client-key.pem
```

## 2.17 Ensure Only Approved Ciphers are Used (Automated)

Level: L2

Set ssl_cipher and tls_ciphersuites in the mysql.conf to an approved cipher
suite:

```text
tls_ciphersuites='TLS_AES_256_GCM_SHA384'
ssl_cipher='ECDHE-ECDSA-AES128-GCM-SHA256'
```

Or
Execute the following commands:

```text
set persist ssl_cipher='ECDHE-ECDSA-AES128-GCM-SHA256';
set persist tls_ciphersuites='TLS_AES_256_GCM_SHA384';
```

## 2.18 Implement Connection Delays to Limit Failed Login Attempts (Automated)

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

## 2.19 Ensure FIPS 140-3 OpenSSL Cryptography Is Used (Manual)

Level: L1

Configure OpenSSL to be FIPS compliant as MySQL uses OpenSSL for cryptographic
modules. To configure OpenSSL to be FIPS 140-3 compliant, see the official
documentation for your operating system.
Below is a general summary of the steps required: To switch the system to FIPS mode
in Oracle Linux 9 or RHEL 9:

```text
# fips-mode-setup -enable
You must reboot the system for the setting to take effect.
FIPS mode will be enabled.
Please reboot the system for the setting to take effect.
```

Before you reboot, be sure that sshd is configured for FIPS mode and that any SSH
keys are FIPS mode compatible and have a password.
After the reboot, you should re-check the current state of FIPS mode:

```text
# fips-mode-setup --check
```

FIPS mode is enabled.
For MySQL running OpenSSL prior to version 3.0, in the mysql configuration file add

```text
[mysqld]
ssl_fips_mode=ON  # or STRICT
```

For MySQL running OpenSSL 3.0 and higher
In addition to setting the operating system to FIPS mode, configure the openssl
configuration for FIPS mode.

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
SET PERSIST slow_query_log = OFF;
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

If you can, use MySQL SYS, PERFORMANCE_SCHEMA, or MySQL Auditing as these are
more secure options.
By default the general_log is disabled (0 or OFF). It's most secure to disable the
general_log.
To disable the general_log_file:

```text
SET PERSIST @@GENERAL_LOG=OFF;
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

MySQL Keyring Remediation Procedures
If no keyring component or plugin is configured, one must be installed and configured.
Components are the recommended long-term approach and should be used where
possible. Configuration instructions for each component can be found at:
Components:
• Keyring File — https://dev.mysql.com/doc/refman/9.7/en/keyring-file-
component.html
• Keyring Encrypted File — https://dev.mysql.com/doc/refman/9.7/en/keyring-
encrypted-file-component.html
• Keyring AWS — https://dev.mysql.com/doc/refman/9.7/en/keyring-aws-
component.html
• Keyring HashiCorp Vault — https://dev.mysql.com/doc/refman/9.7/en/keyring-
hashicorp-component.html
• Keyring OCI Vault — https://dev.mysql.com/doc/refman/9.7/en/keyring-oci-
component.html
• Keyring KMIP — https://dev.mysql.com/doc/refman/9.7/en/keyring-kmip-
component.html
If a legacy plugin must be used, see the MySQL 9.7 Keyring documentation for plugin
configuration, noting that all plugins are superseded or deprecated and should be
migrated to their component equivalents.
To correct file permissions on any keyring file:

```text
chmod 750 <keyring_file>
chown mysql:mysql <keyring_file>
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

## 4.3 Ensure 'allow-suspicious-udfs' is Set to 'OFF' (Automated)

Level: L2

Perform the following to establish the recommended state:
• Remove --allow-suspicious-udfs from the mysqld startup command line.
• Remove allow-suspicious-udfs from the MySQL option file.

## 4.4 Harden Usage for 'local_infile' on MySQL Clients (Automated)

Level: L1

In the case where using local_infile is needed, the following changes further harden
security:
On the client side, secure by:
Limiting the location from where data can be read using --load-data-local-dir.

```text
mysql --local-infile=0 --load-data-local-dir=/my/local/data
```

Adding TLS connection to assure server identity by requiring verification.

```text
mysql --local-infile=0 --load-data-local-dir=/my/local/data --ssl-mode=VERIFY_IDENTITY
```

If local_infile is not in use or if clients are not upgraded, add the following line to the
[mysqld] section of the MySQL configuration file and restart the MySQL service:

```text
local-infile=0
```

## 4.5 Ensure 'mysqld' is Not Started With '--skip-grant-tables' (Automated)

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
• Locate skip-symbolic-links in the configuration
• Set the skip-symbolic-links to YES
Note: If skip-symbolic-links does not exist, add it to the configuration file in the
mysqld section.

## 4.7 Ensure the 'secure_file_priv' is Configured Correctly (Automated)

Level: L1

If you are not going to use this feature, remove secure_file_priv from the [mysqld]
section of the MySQL configuration file and restart the MySQL service.
If you need this feature, add the following line to the [mysqld] section of the MySQL
configuration file and restart the MySQL service:

```text
secure_file_priv=<path_to_load_directory>
```

## 4.8 Ensure 'sql_mode' Contains 'STRICT_ALL_TABLES' (Automated)

Level: L2

Set STRICT_ALL_TABLES to the sql_mode in the server's global configuration, for
example:

```text
SET GLOBAL sql_mode ='STRICT_ALL_TABLES,ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';
```

## 4.9 Use MySQL TDE for at rest data encryption (Automated)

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

Execute these commands:

```text
#### Table Encryption
>set persist table_encryption_privilege_check=ON;
#### BINLOG
>set persist binlog_encryption=ON;
##### REDO and UNDO
>set persist innodb_redo_log_encrypt=ON;
>set persist innodb_undo_log_encrypt=ON;
# DO NOT USE GENERAL LOG OR SLOW LOGS - USE AUDIT AND PERFORMANCE_SCHEMA. >SET PERSIST general_log = 'OFF';
```

Run ALTER to enable encryption (Note: This will lock the table as the table is
encrypted).

```text
# TABLESPACES, TABLES
ALTER TABLESPACE <tablespacename> ENCRYPTION = 'Y';
// if innodb file per table (indicated by schemaname/tablename in report) ALTER TABLE <tablename> ENCRYPTION = 'Y';
#Encrypt the system tablespace
ALTER TABLESPACE mysql ENCRYPTION = 'Y';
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
1. Enumerate the non-administrative users found in the result set of the audit
procedure
2. For each user, issue the following SQL statement (replace \<user\> with the non-
administrative user):

```text
REVOKE SUPER ON *.* FROM '<user>';
```

Next, minimize administrator rights
1. Assess the minimal set of Dynamic Permissions needed by a user to
perform their duties.
2. For each user assign the appropriate Dynamic Permission and then
revoke the \<user\>'s SUPER capability.
For example, if administrator 'u1'@'localhost' requires SUPER for
binary log purging and system variable modification, these statements
make the required changes to the account thus limiting rights to what is
needed:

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
REVOKE GRANT OPTION ON *.* FROM '<user>';
```

## 5.8 Ensure 'REPLICATION SLAVE' is Not Granted to Non- Administrative Users (Manual)

Level: L1

Perform the following steps to remediate this setting:
1. Enumerate the non-replica users found in the result set of the audit procedure
2. For each user, issue the following SQL statement (replace \<user\> with the non-
replica user):

```text
REVOKE REPLICATION SLAVE ON *.* FROM '<user>';
```

Use the REVOKE statement to remove the REPLICATION SLAVE privilege from
users who shouldn't have it.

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

## 5.11 Ensure Proper Use Of 'SET_ANY_DEFINER' (Manual)

Level: L1

Perform the following steps to remediate this setting:
1. Enumerate the non-administrative users found in the result set of the audit
procedure
2. For each user, issue the following SQL statement (replace \<user\> with the non-
administrative user):

```text
REVOKE SET_ANY_DEFINER ON *.* FROM '<user>';
```

## 5.12 Ensure Proper Use Of 'ALLOW_NONEXISTENT_DEFINER' (Manual)

Level: L1

Perform the following steps to remediate this setting:
1. Enumerate the non-administrative users found in the result set of the audit
procedure
2. For each user, issue the following SQL statement (replace \<user\> with the non-
administrative user):

```text
REVOKE ALLOW_NONEXISTENT_DEFINER ON *.* FROM '<user>';
```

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

Or
Log Only Failed Connections:

```text
SET @f='
{
  "filter": {
    "log": false,
    "class": {
        "name": "connection",
        "event": [
          { "name": "connect", "log" : { "not": { "field": { "name": "status", "value": 0 } } } },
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

## 6.7 Set audit_log_strategy to SYNCHRONOUS or SEMISYNCHRONOUS (Automated)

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

## 7.1 Ensure your 'authentication_policy' is Set to a Secure Option (Automated)

Level: L1

Assess the value of authentication_policy and set it to the organization's approved
factor and plugin pattern. If users still rely on deprecated or nonapproved methods,
migrate them to an approved method such as caching_sha2_password or another
approved enterprise authentication mechanism.
Example assessment:

```text
SHOW VARIABLES WHERE Variable_name = 'authentication_policy';
SELECT host, user, plugin FROM mysql.user;
```

If WebAuthn is required for designated accounts, configure those accounts accordingly
and restrict passwordless-account creation and authentication-policy changes to
authorized administrators only.

## 7.2 Ensure Passwords are Not Stored in the Global Configuration (Automated)

Level: L1

Use the mysql_config_editor to store authentication credentials in .mylogin.cnf in
encrypted form.
If not possible, use the user-specific options file, .my.cnf, and restrict file access
permissions to the user identity.

## 7.3 Ensure Passwords are Set for All MySQL Accounts (Automated)

Level: L1

For each row returned from the audit procedure, reset the password for the given user
using the following statement (as an example):

```text
ALTER USER <user>@<host>
    IDENTIFIED BY RANDOM PASSWORD
    PASSWORD EXPIRE;
```

This resets the password temporarily to a RANDOM string and returns that temporary
password as a result.
The user can then use this temporary password to log in and is forced to set the
password to one of their choosing upon logging in.
Note: Replace \<user\>, \<host\> with appropriate values.
Additionally, install the password policy component and define your password policy.

```text
INSTALL COMPONENT 'file://component_validate_password';
```

Edit the my.cnf file to define and enforce a password policy.

```text
[mysqld]
validate_password.dictionary_file=/usr/share/dict/words validate_password.length=10
validate_password.number_count=2
```

## 7.4 Set 'default_password_lifetime' to Require a Yearly Password Change (Automated)

Level: L1

To remediate this recommendation, execute the following command:

```text
SET GLOBAL default_password_lifetime=365;
```

## 7.5 Ensure Password Complexity Policies are in Place (Automated)

Level: L1

Install the password validation component if not already present:

```text
INSTALL COMPONENT 'file://component_validate_password';
```

Persist the following configuration:

```text
SET PERSIST validate_password.length=14;
SET PERSIST validate_password.check_user_name=ON;
SET PERSIST validate_password.dictionary_file=<path to dictionary file>;
SET PERSIST validate_password.policy=STRONG;
```

Optionally set one or more of these if required by policy:

```text
SET PERSIST validate_password.mixed_case_count=1;
SET PERSIST validate_password.number_count=1;
SET PERSIST validate_password.special_char_count=1;
```

Migrate from the deprecated validate password plugin to the component if legacy
deployments remain.

## 7.6 Ensure No Users Have Wildcard Hostnames (Automated)

Level: L1

Perform the following actions to remediate this setting:
1. Enumerate all users returned after running the audit procedure.
2. Either ALTER the user's host to be specific or DROP the user.

## 7.7 Ensure No Anonymous Accounts Exist (Automated)

Level: L1

Perform the following actions to remediate this setting:
1. Enumerate the anonymous users returned from executing the audit procedure.
2. For each anonymous user, DROP or assign them a name.
Note: As an alternative, you may execute the mysql_secure_installation utility.

## 7.8 Ensure 'caching_sha2_password' uses and enforces 'PBKDF2-SHA512' password storage (Manual)

Level: L1

Set the preferred password storage format to PBKDF2-SHA512:

```text
SET PERSIST caching_sha2_password_storage_format = 'PBKDF2_SHA512';
```

Enable enforcement of the preferred storage format:

```text
SET PERSIST caching_sha2_password_enforce_storage_format = ON;
```

Alternatively, configure the settings in the MySQL server option file:

```text
[mysqld]
caching_sha2_password_storage_format=PBKDF2_SHA512 caching_sha2_password_enforce_storage_format=ON
```

If a site-approved value is required for digest rounds, set it explicitly:

```text
SET PERSIST caching_sha2_password_digest_rounds = <approved_value>;
```

Existing accounts using the older format must change passwords before their stored
password format is updated. For interactive users, expire the password:

```text
ALTER USER '<user_name>'@'<host_name>' PASSWORD EXPIRE;
```

For application or service accounts, rotate the password in a planned maintenance
window:

```text
ALTER USER '<user_name>'@'<host_name>' IDENTIFIED BY '<new_password>';
```

After password rotation, re-run the audit query to confirm that the account’s stored
password format is now PBKDF2_SHA512.
In replicated environments, apply the same configuration on all nodes. Upgrade replicas
before the primary when introducing the new storage format, and confirm that all nodes
use the same values for:

```text
caching_sha2_password_storage_format caching_sha2_password_enforce_storage_format
```

## 7.9 Ensure 'activate_all_roles_on_login' is disabled and mandatory role activation is explicitly controlled (Manual)

Level: L1

Disable automatic activation of all granted roles:

```text
SET PERSIST activate_all_roles_on_login = OFF;
```

Enable activation of mandatory roles when mandatory baseline roles are intentionally
used:

```text
SET PERSIST activate_mandatory_roles = ON;
```

If mandatory roles are not intended, clear the mandatory role list:

```text
SET PERSIST mandatory_roles = '';
```

After remediation, re-run the audit query to confirm the active global values. SET
PERSIST applies the value to the running instance and persists it across restarts.
Changing mandatory_roles requires ROLE_ADMIN plus SYSTEM_VARIABLES_ADMIN, or
the deprecated SUPER privilege.

## 7.10 Ensure Dynamic Data Masking is configured for sensitive columns (Manual)

Level: L2

Create a role for users who are explicitly authorized to view unmasked sensitive data:

```text
CREATE ROLE IF NOT EXISTS 'pii_unmasked_reader'@'%';
```

Grant the role only to approved users or service accounts:

```text
GRANT 'pii_unmasked_reader'@'%' TO '<user_name>'@'<host_name>';
```

Create an appropriate masking policy. For example, to mask SSNs for all users except
sessions with the approved active role:

```text
CREATE MASKING POLICY mask_ssn_policy(ssn_col)
  CASE
    WHEN CURRENT_ROLE_IN('pii_unmasked_reader')
      THEN ssn_col
    ELSE mask_ssn(ssn_col)
  END;
```

Apply the masking policy to the sensitive column:

```text
ALTER TABLE protected.user_profiles
  ALTER COLUMN ssn
  SET MASKING POLICY mask_ssn_policy;
```

For other sensitive data types, use an appropriate masking function or expression.
MySQL Enterprise Data Masking provides general-purpose masking functions such as
mask_inner() and mask_outer(), and specialized masking functions such as
mask_ssn(), mask_pan(), mask_iban(), mask_uuid(), and others.
Verify behavior with both an unauthorized and authorized account:
• As a user without the approved role

```text
SELECT ssn FROM protected.user_profiles LIMIT 5;
```

• As an approved user

```text
SET ROLE 'pii_unmasked_reader'@'%';
SELECT ssn FROM protected.user_profiles LIMIT 5;
```

The unauthorized user should receive masked values. The authorized user should
receive unmasked values only when the approved role is active.

## 7.11 Ensure Multifactor Authentication is Required for Administrative and Other Designated Accounts (Manual)

Level: L2

Define an authentication policy that supports the required number of factors for
designated accounts. Configure those accounts to use approved multifactor
authentication methods and restrict the ability to alter MFA-related policy or create
passwordless accounts to authorized administrators only.

## 7.12 Ensure WebAuthn is Used for Phishing-Resistant Authentication Where Required (Manual)

Level: L2

Install and configure the MySQL Enterprise WebAuthn authentication support where
required. Assign WebAuthn as an approved factor for designated accounts and review
any passwordless deployments carefully before approval.

## 8.1 Ensure 'require_secure_transport' is Set to 'ON' (Automated)

Level: L1

Follow the procedures as documented in the MySQL 9.7 Reference Manual to set up
SSL.
Set global policy to force SSL for all connections:

```text
set persist require_secure_transport=ON;
```

## 8.2 Ensure 'ssl_type' is set to 'X509' or 'SPECIFIED' for all remote users (Automated)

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

Additionally, MAX_USER_CONNECTIONS can be set per user as well as for a given period
of time using CREATE or ALTER.
For example:

```text
ALTER USER 'fred'@'localhost'
WITH MAX_CONNECTIONS_PER_HOUR 5
MAX_USER_CONNECTIONS 2;
```

## 9.1 Ensure Replication Traffic is Secured (Manual)

Level: L1

Secure the network traffic using one or more technologies to provide confidentiality and
integrity for the traffic, and mutual authentication for the servers.

## 9.2 Ensure 'SOURCE_SSL_VERIFY_SERVER_CERT' is Set to 'YES' or '1' (Automated)

Level: L1

To remediate this setting, you must use the CHANGE SOURCE TO command.

```text
STOP REPLICA; -- required if replication was already running
CHANGE REPLICATION SOURCE TO SOURCE_SSL_VERIFY_SERVER_CERT=1;
START REPLICA; -- required if you want to restart replication
```

## 9.3 Ensure 'super_priv' is Not Set to 'Y' for Replication Users (Automated)

Level: L1

Execute the following steps to remediate this setting:
1. Enumerate the replication users found in the result set of the audit procedure
2. For each replication user, issue the following SQL statement (replace repl with
your replication user's name):

```text
REVOKE SUPER ON *.* FROM 'repl';
```

## 10.1 Ensure All Group Replication Traffic is Secured (Manual)

Level: L1

Edit my.cnf and set group_replication_ssl_mode, for example:

```text
group_replication_ssl_mode=REQUIRED
```

Acceptable values are:
• REQUIRED - Establish a secure connection if the server supports secure
connections.
• VERIFY_CA - Like REQUIRED, but additionally verify the server TLS certificate
against the configured Certificate Authority (CA) certificates.
• VERIFY_IDENTITY - Like VERIFY_CA, but additionally verify that the server
certificate matches the host to which the connection is being established.

## 10.2 Allowlist Approved Servers Belonging to a MySQL InnoDB Cluster (Manual)

Level: L2

For example, to configure a cluster to only accept connections from servers at
addresses 203.0.113.0/24 and 198.51.100.110. The allowlist can also include host
names, which are resolved only when a connection request is made by another server.

```text
mysql-js> cluster.addInstance("icadmin@ic-3:3306", {ipAllowlist: "203.0.113.0/24, 198.51.100.110"})
```
