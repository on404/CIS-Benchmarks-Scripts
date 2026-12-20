# Remediation steps - CIS MariaDB 10.11 Benchmark v1.0.1

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 Place Databases on Non-System Partitions (Manual)

Level: L1

Perform the following steps to remediate this setting for the datadir:
1. Backup the database.
2. Choose a non-system partition new location for MariaDB data.
3. Stop mariadbd using a command like: service mariadb stop.
4. Copy the data using a command like: cp -rp\<datadir Value\> \<new
location\>.
5. Set the datadir location to the new location in the MariaDB configuration
file.
6. Start mariadbd using a command like:

```text
service mariadb start
```

Note: On some Linux distributions you may need to additionally modify
apparmor settings. For example, on a Ubuntu 14.04.1 system edit the file
/etc/apparmor.d/usr.sbin.mariadbd so that the datadir access is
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

## 1.2 Use Dedicated Least Privileged Account for MariaDB Daemon/Service (Automated)

Level: L1

Create a user which is only used for running MariaDB and directly related processes.
This user must not have administrative rights to the system. Additionally, it's best to
avoid providing shell access to such an account.
Shell access can be removed using the following command at a terminal prompt:

```text
/usr/sbin/groupadd -g 27 -o -r mysql >/dev/null 2>&1 || :
/usr/sbin/useradd -M -N -g mysql -o -r -d /var/lib/mysql -s /bin/false \
    -c "MariaDB Server" -u 27 mysql >/dev/null 2>&1 || :
```

## 1.3 Disable MariaDB Command History (Automated)

Level: L2

For MariaDB Client perform the following steps to remediate this setting:
1. Remove .mysql_history if it exists.
2. Use either of the techniques below to prevent it from being created again:
Set the MYSQL_HISTFILE environment variable to /dev/null. This will
need to be placed in the shell's startup script.
Create .mysql_history as a symbolic to /dev/null.

```text
> ln -s /dev/null $HOME/.mysql_history
```

## 1.4 Verify That the MYSQL_PWD Environment Variable is Not in Use (Automated)

Level: L1

Check which users and/or scripts are setting MYSQL_PWD and change them to use a
more secure method.
For unattended logins, you should consider 2) Different authentication methods (e.g.,
X509 certificate verification)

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

## 1.7 Ensure MariaDB is Run Under a Sandbox Environment (Manual)

Level: L2

Perform one of the following steps to remediate this setting:
Configure MariaDB to use chroot:
1. Choose a non-system partition \<chroot location\> for MariaDB
2. Add chroot=\<chroot_location\> to the my.cnf option file
Configure MariaDB to run under systemd:
1. If MariaDB is managed by systemd and running, stop the service:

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

4. Create or modify the \<mysqld\>.service file in
/lib/systemd/system to include the following entries, if not already
present:

```text
[Unit]
Description=MariaDB Server
[Install]
WantedBy=multi-user.target
[Service]
User=mysql
Group=mysql
```

5. If MariaDB was not already already managed by systemd execute this
command:

```text
$ sudo systemctl daemon-reload
```

6. Start the MariaDB server:

```text
$ sudo systemctl start <mariadb>.service
```

7. If you would like MariaDB to automatically run at startup execute this
command:

```text
$ sudo systemctl enable <mariadb>.service
```

Follow documentation in the references for standing up MariaDB in a Docker
container. During setup, follow the special notes below.
Do not set MARIADB_ALLOW_EMPTY_ROOT_PASSWORD or
MYSQL_ALLOW_EMPTY_PASSWORD to a non-empty value.
Ensure that passwords are not set as values of any environment variables
being passed to the Docker container. For example, do not orchestrate
your container by passing MARIADB_ROOT_PASSWORD=\<your mariadb
root password\> as an environment attribute. Instead, securely set
MARIADB_ROOT_PASSWORD within your environment, then simply tell
Docker to pass MARIADB_ROOT_PASSWORD (without setting the value)
to the container.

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

```text
$ mariabackup --defaults-file=/home/dbadmin/my.cnf --backup --stream=xbstream \
  | openssl  enc -aes-256-cbc -k mypass > backup.xb.enc
```

The example above creates an AES-encrypted backup, protected with the password
"mypass" and stores it in a file "backup.xb.enc":

## 2.1.5 Point-in-Time Recovery (Automated)

Level: L2

Enable binlogs, then create and test a restore procedure.

## 2.1.6 Disaster Recovery (DR) Plan (Manual)

Level: L1

Create a disaster recovery plan.

## 2.1.7 Backup of Configuration and Related Files (Manual)

Level: L1

Add any omitted files to the backup.

## 2.2 Dedicate the Machine Running MariaDB (Manual)

Level: L1

Remove excess applications or services and/or remove unnecessary roles from the
underlying operating system.

## 2.3 Do Not Specify Passwords in the Command Line (Manual)

Level: L1

MariaDB Client:
Use -p without password and then enter the password when prompted, use a properly
secured .mariadb.cnf file, or store authentication information in encrypted format in
.mylogin.cnf.

## 2.4 Do Not Reuse Usernames (Manual)

Level: L1

Add/Remove users so that each user is only used for one specific purpose.

## 2.5 Ensure Non-Default, Unique Cryptographic Material is in Use (Manual)

Level: L1

Generate new certificates, keys, and other cryptographic material as needed for each
affected MariaDB instance.

## 2.6 Ensure 'password_lifetime' is Less Than or Equal to '365' (Automated)

Level: L1

To configure the global password lifetime to 365 by executing the following command:

```text
SET GLOBAL default_password_lifetime=365;
```

Alternatively, configure the password lifetime for each user returned by the audit
procedure by executing the following command:

```text
ALTER USER '<username>'@'<localhost>' PASSWORD EXPIRE INTERVAL 365 DAY;
```

## 2.7 Lock Out Accounts if Not Currently in Use (Manual)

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

## 2.8 Ensure Socket Peer-Credential Authentication is Used Appropriately (Manual)

Level: L2

If the plugin is active and you need to disable it in your environment, add the following
option under the [mysqld] option group in your MariaDB configuration file, then restart
MariaDB:

```text
unix_socket=OFF
```

If the plugin is disabled but you seek to use it, ensure the following option is set under
the [mysqld] option group in your MariaDB configuration file, then restart MariaDB:

```text
unix_socket=ON
```

To enable an OS user to login to MariaDB using unix_socket, include 'unix_socket'
as an authentication plugin in your IDENTIFIED VIA clause of CREATE USER
commands. For example, run:

```text
CREATE USER '<user>'@'localhost' IDENTIFIED VIA unix_socket;
```

The user can then login using:

```text
mysql -u <user>
```

## 2.9 Ensure MariaDB is Bound to One or More Specific IP Addresses (Automated)

Level: L2

For example, to have the MariaDB server only accept connections on a specific IPv4
address, add an entry similar to this under the [mysqld] option group in MariaDB
configuration files:

```text
bind_address=192.0.2.24
```

This setting typically appears in /etc/mysql/mariadb.conf.d/50-server.cnf. In the case
above, clients can connect to the server using --host=192.0.2.24. Connections on
other server host addresses are not permitted.
To listen on multiple IP addresses, use a comma separated list for this option. For
example:

```text
bind_address=192.0.2.24,10.1.3.100
```

configures MariaDB to listen on both 192.0.2.24 and 10.1.3.100.

## 2.10 Limit Accepted Transport Layer Security (TLS) Versions (Automated)

Level: L2

Set the version(s) of TLS you wish to accept by setting the tls_version option to a
comma-separated (no whitespace) string in MariaDB configuration files.
For example, to only accept TLS 1.2 or 1.3 connections, set tls_version likeso:

```text
tls_version=TLSv1.2,TLSv1.3
```

Note: with this setting, only clients that support the specified TLS version(s) are able to
establish an encrypted connection to the server.

## 2.11 Require Client-Side Certificates (X.509) (Automated)

Level: L2

Create or Alter users using the REQUIRE X509.
For example:

```text
CREATE USER 'newuser2'@'%' IDENTIFIED BY <password> require x509;
```

For accounts created with a REQUIRE X509 clause, clients must specify at least --
ssl-cert and --ssl-key. In addition, --ssl-ca (or --ssl-capath) is
recommended so that the public certificate provided by the server can be verified.
For example:

```text
mysql --ssl-ca=ca.pem \
      --ssl-cert=client-cert.pem \
      --ssl-key=client-key.pem
```

## 2.12 Ensure Only Approved Ciphers are Used (Automated)

Level: L2

Set ssl_cipher to one or more approved cipher suites in your MariaDB configuration
file, then restart MariaDB.
For example, set:

```text
ssl_cipher='ECDHE-ECDSA-AES128-GCM-SHA256'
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

If you can, use MariaDB SYS, PERFORMANCE_SCHEMA, or MariaDBL Auditing as these
are more secure options.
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
using the plugin_dir Value from the audit procedure. MariaDB server must not be
allowed to write to this location.

```text
chmod 550 <plugin_dir Value> #(or use 554)
chown mysql:mysql <plugin_dir Value>
```

## 3.9 Ensure 'server_audit_file_path' Has Appropriate Permissions (Automated)

Level: L1

Execute the following commands for the server_audit_file_path discovered in
the audit procedure:

```text
chmod 660 <server_audit_file_path>
chown mysql:mysql <server_audit_file_path>
```

## 3.10 Ensure File Key Management Encryption Plugin files have appropriate permissions (Automated)

Level: L1

If the File Key Management plugin is not configured, first implement recommendation
4.10 from this benchmark.
Execute the following command for each file location requiring corrected permissions:

```text
chmod 750 <file>
chown mysql:mysql <file>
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
Remove --allow-suspicious-udfs from the mariadbd start up command
line.
Remove allow-suspicious-udfs from the MariaDB option file.

## 4.4 Harden Usage for 'local_infile' on MariaDB Clients (Automated)

Level: L1

Upgrade all MariaDB clients and connectors to 10.2.0 or higher.
In the case where using local_infile is needed, the following changes further
harden security:
On client side, secure by:
Limiting the location from where data can be read using --load-data-local-dir.

```text
mariadb --local-infile=0 --load-data-local-dir=/my/local/data
```

Adding TLS connection to assure server identity by requiring verification.

```text
mariadb --local-infile=0 --load-data-local-dir=/my/local/data --ssl-mode=VERIFY_IDENTITY
```

If local_infile is not in use or if clients are not upgraded - add the following line to
the [mariadbd] section of the MySQL configuration file and restart the MariaDB
service:

```text
local-infile=0
```

## 4.5 Ensure mariadb is Not Started With 'skip-grant-tables' (Automated)

Level: L1

Perform the following to establish the recommended state:
Open the MariaDB configuration (e.g., mariadb.cnf) file and set:

```text
skip-grant-tables = FALSE
```

If there are any occurrences of skip_grant_tables, also set that to FALSE or
remove it.

## 4.6 Ensure Symbolic Links are Disabled (Automated)

Level: L1

Perform the following actions to remediate this setting:
Open the MariaDB configuration file (mariadb.cnf)
Locate skip-symbolic-links in the configuration
Set the skip-symbolic-links to YES
Note: If skip-symbolic-links does not exist, add it to the configuration file in the
mariadbd section.

## 4.7 Ensure the 'secure_file_priv' is Configured Correctly (Automated)

Level: L1

If you are not going to use this feature, remove secure_file_priv from the
[mariadbd] section of the MariaDB configuration file and restart the MariaDB service.
If you need this feature add the following line to the [mariadbd] section of the
MariaDB configuration file and restart the MariaDB service:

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

## 4.9 Enable data-at-rest encryption in MariaDB (Automated)

Level: L2

MariaDB's data-at-rest encryption requires the use of a key management and
encryption plugin.
Create the key file:

```text
$ sudo mkdir -p /etc/mysql/encryption && (echo -n "1;" ; openssl rand -hex 32 ) | sudo tee -a  /etc/mysql/encryption/keyfile
```

Generate a random encryption password:

```text
$ sudo openssl rand -hex 128 | sudo tee -a /etc/mysql/encryption/keyfile.key
```

Encrypt the key file:

```text
$ sudo openssl enc -aes-256-cbc -md sha1 \
   -pass file: /etc/mysql/encryption/keyfile.key \
   -in /etc/mysql/encryption/keyfile \
   -out /etc/mysql/encryption/keyfile.enc
```

Delete the unencrypted key file:

```text
$ sudo rm /etc/mysql/encryption/keyfile
```

Set permissions and ownership on the keyfile and key:

```text
$ sudo chown mysql:mysql -R /etc/mysql/encryption
$ sudo chmod 640 /etc/mysql/encryption/keyfile*
```

Edit mariadb.cnf to resemble the following block, optionally uncommenting
file_key_management_encryption_algorithm = AES_CTR:

```text
[mariadb]
...
plugin_load_add = file_key_management
file_key_management_filename = /etc/mysql/encryption/keyfile.enc file_key_management_filekey = FILE: /etc/mysql/encryption/keyfile.key
# Binary Log Encryption
encrypt_binlog = ON
# Redo Log Encryption
innodb_encrypt_log = ON
# Encrypting Temporary Files
encrypt_tmp_files = ON
# Encrypt Temporary Tables
innodb_encrypt_temporary_tables = ON
# You can configure InnoDB encryption to automatically have all new InnoDB tables automatically encrypted, or specify encrypt per table.
innodb_encrypt_tables = ON
# Uncomment the line below if utilizing MariaDB built with OpenSSL
# file_key_management_encryption_algorithm = AES_CTR
```

If needed, see References for information about
file_key_management_encryption_algorithm and OpenSSL usage.
Restart MariaDB:

```text
$ sudo systemctl restart mariadb.service
```

Run ALTER to enable encryption (Note: This will lock the table as table is encrypted).

```text
ALTER TABLE tab1
   ENCRYPTED=YES ENCRYPTION_KEY_ID=1;
```

Revisit recommendation 3.10 after completing remediation.

## 5.1 Ensure Only Administrative Users Have Full Database Access (Manual)

Level: L1

Perform the following actions to remediate this setting:
1. Enumerate non-administrative users resulting from the audit procedure.
2. For each non-administrative user, use the REVOKE statement to remove
privileges as appropriate.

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

Next minimize administrator rights
1. Assess the minimal set of Dynamic Permissions needed by a user to
perform their duties.
2. For each user assign the appropriate Dynamic Permission and then
revoke that \<user\> SUPER capability.
For example, if administrator 'u1'@'localhost' requires SUPER for
binary log purging and system variable modification, these statements
make the required changes to the account thus limiting rights to what is
needed:

```text
GRANT BINLOG_ADMIN, SYSTEM_VARIABLES_ADMIN ON *.* TO 'u1'@'localhost'; REVOKE SUPER ON *.* FROM 'u1'@'localhost';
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

## 6.1 Ensure 'log_error' is configured correctly (Automated)

Level: L1

Perform the following actions to remediate this setting:
1. Open the MariaDB configuration file (mariadb.cnf).
2. Set the log_error option to the path for the error log.

## 6.2 Ensure Log Files are Stored on a Non-System Partition (Automated)

Level: L1

Perform the following actions to remediate this setting:
1. Open the MariaDB configuration file (mariadb.cnf)
2. Locate the log_bin entry and set it to a file not on root (/), /var, or /usr

## 6.3 Ensure 'log_warnings' is Set to '2' (Automated)

Level: L2

Perform the following actions to remediate this setting:
Open the MySQL configuration file (mariadb.cnf)
Ensure the following line is found in the mariadbd section

```text
log_warnings = 2
```

## 6.4 Ensure Audit Logging Is Enabled (Automated)

Level: L2

Although the plugin's shared library is distributed with MariaDB, the plugin is not actually
installed by default. Add the following to MariaDB’s config file.

```text
[mariadb]
...
#MariaDB plugin
plugin_load_add = server_audit
server_audit_logging=ON
server_audit_events=CONNECT
```

Reboot the instance.

## 6.5 Ensure the Audit Plugin Can't be Unloaded (Automated)

Level: L1

To remediate this setting, follow these steps:
1. Open the MariaDB configuration file (mariadb.cnf)
2. Ensure the following line is found in the mariadbd section

```text
server_audit=FORCE_PLUS_PERMANENT
```

## 6.6 Ensure Binary and Relay Logs are Encrypted (Automated)

Level: L2

Encryption of binary logs is configured by the encrypt_binlog system variable.
To remediate misconfiguration, add encrypt_binlog and restart MariaDB.

```text
[mariadb]
...
# Binary Log Encryption
encrypt_binlog=ON
```

## 7.1 Disable use of the mysql_old_password plugin (Automated)

Level: L1

If old_passwords was ON, add the following line to the [mariadbd] section in
mariadb.cnf:

```text
old_passwords=0
```

If 'secure_authwasOFF, add the following line to the [mariadbd]section
inmariadb.cnf`:

```text
secure_auth=ON
```

Restart MariaDB.

## 7.2 Ensure Passwords are Not Stored in the Global Configuration (Automated)

Level: L1

Use the user-specific options file, .mariadb.cnf., and restricting file access
permissions to the user identity.

## 7.3 Ensure strong authentication is utilized for all accounts (Automated)

Level: L1

If the root user is returned in the audit procedure results, set that account to utilize only
the unix_socket plugin by running the following mariadb command:

```text
alter user 'root'@'localhost' identified via 'unix_socket';
```

If the mysql user is returned in the audit procedure results, set that account to use an
invalid password by running the following mariadb command:

```text
set password for 'mysql'@'localhost' = 'invalid';
```

If the mariadb.sys user is returned in the audit procedure results, set that account to
use an invalid password by running the following mariadb command:

```text
set password for 'mariadb.sys'@'localhost' = 'invalid';
```

For every other user identified by the audit procedure, use the ALTER USER command
to configure the account to utilize one of the following authentication plugins as
appropriate:
ed25519
gssapi
pam
unix_socket
Notes: Some of these plugins will require installation if not already in use. Changing a
user to utilize the ed25519 plugin but without providing a password will make the
account inaccessible. For service accounts, set a new password in MariaDB and where
the service account is used. For human user accounts, set a temporary password and
notify the user to change the password immediately.
If password validation plugins are already implemented,
strict_password_validation may need to be temporarily disabled to reset mysql
and mariadb.sys accounts to use invalid passwords. To do so, run set global
strict_password_validation=0; before and set global
strict_password_validation=1; after the set password commands.

## 7.4 Ensure Password Complexity Policies are in Place (Automated)

Level: L1

Install the password check plugins:

```text
INSTALL SONAME 'simple_password_check';
INSTALL SONAME 'cracklib_password_check';
```

Note A supporting linux distribution package may need to be installed before installing
the cracklib plugin. Follow installation guidance on the Cracklib Password Check Plugin
page in the References section.
Add the following lines to MariaDB configuration files:

```text
plugin_load_add = simple_password_check
simple_password_check = FORCE_PLUS_PERMANENT
simple_password_check_minimal_length = 14
plugin_load_add = cracklib_password_check
cracklib_password_check = FORCE_PLUS_PERMANENT
strict_password_validation = ON
```

Consider customizing the password dictionary to include usernames of all MariaDB
users and any other risky passwords patterns noted in the Audit Procedure. Set
cracklib_password_check_dictionary if using a customized password
dictionary.

## 7.5 Ensure No Users Have Wildcard Hostnames (Automated)

Level: L1

Perform the following actions to remediate this setting:
1. Enumerate all users returned after running the audit procedure.
2. Either ALTER the user's host to be specific or DROP the user.

## 7.6 Ensure No Anonymous Accounts Exist (Automated)

Level: L1

Perform the following actions to remediate this setting:
1. Enumerate the anonymous users returned from executing the audit procedure.
2. For each anonymous user, DROP or assign them a name.
Note: As an alternative, you may execute the mariadb-secure-installation
utility.

## 7.7 Prevent Password Reuse (Manual)

Level: L1

Ensure the following entries are present in your MariaDB configuration file, adding them
and then restarting MariaDB if necessary.

```text
plugin_load_add = password_reuse_check
password_reuse_check = FORCE_PLUS_PERMANENT
strict_password_validation = ON
```

## 8.1 Ensure 'require_secure_transport' is Set to 'ON' and 'have_ssl' is Set to 'YES' (Automated)

Level: L1

Follow the procedures as documented in the MariaDB KnowledgeBase to setup TLS.
In your MariaDB configuration file, enable require_secure_transport:

```text
require_secure_transport=ON;
```

## 8.2 Ensure 'ssl_type' is Set to 'ANY', 'X509', or 'SPECIFIED' for All Remote Users (Automated)

Level: L1

Use the ALTER USER statement to require the use of SSL/TLS:

```text
ALTER USER 'my_user'@'app1.example.com' REQUIRE SSL;
```

Note: REQUIRE SSL only enforces TLS. There are additional options REQUIRE X509,
REQUIRE ISSUER, REQUIRE SUBJECT and REQUIRE CIPHER which can be used to
further restrict the connection.

## 8.3 Set Maximum Connection Limits for Server and per User (Manual)

Level: L1

To persist changes to global settings, you must set these variables within MariaDB
configuration files.
To set the global default per-user connection limit, set the max_user_connections
variable to a numeric value.
To set the maximum number of clients the server permits to simultaneously
connect, set the max_connections variable to a numeric value.
You may also set these variables dynamically (and only temporarily) for a running
instance of MariaDB by connecting as an administrator and utilizing the commands
below.

```text
SET GLOBAL max_user_connections=<desired numeric value>;
SET GLOBAL max_connections=<desired numeric value>;
```

Additionally, connections limits can be set distinctly for each user using CREATE or
ALTER commands.
For example:

```text
ALTER USER 'fred'@'localhost'
WITH MAX_CONNECTIONS_PER_HOUR 5
MAX_USER_CONNECTIONS 2;
```

## 9.1 Ensure Replication Traffic is Secured (Manual)

Level: L1

Secure the network traffic using one or more technologies to provide confidentiality and
integrity for the traffic and mutual authentication for the servers.
If using SSL/TLS, run the following commands on the REPLICA server(s):

```text
STOP REPLICA; -- required if replication was already running
CHANGE MASTER TO MASTER_SSL=1;
START REPLICA; -- required if you want to restart replication
```

Note: The PRIMARY and REPLICA servers must already have SSL/TLS enabled and
have each others' CA certificates in their trusted CA certificates files.
SSL/TLS mutual authentication procedures are provided in subsequent
recommendations. For other implementation options, remediate mutual authentication
issues as part of this recommendation.

## 9.2 Ensure 'MASTER_SSL_VERIFY_SERVER_CERT' is enabled (Automated)

Level: L1

To remediate this setting, you must use the CHANGE MASTER TO command.

```text
STOP REPLICA; -- required if replication was already running
CHANGE MASTER TO MASTER_SSL_VERIFY_SERVER_CERT=1;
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

## 9.4 Ensure only approved ciphers are used for Replication (Manual)

Level: L2

To remediate this setting, you must use the CHANGE MASTER TO command with
MASTER_SSL_CIPHER.
For example, run:

```text
STOP REPLICA; -- required if replication was already running
CHANGE MASTER TO
   MASTER_SSL_CIPHER='ECDHE-ECDSA-AES128-GCM-SHA256';
START REPLICA; -- required if you want to restart replication
```

## 9.5 Ensure mutual TLS is enabled (Manual)

Level: L1

To remediate this setting, you must run the CHANGE MASTER TO command on the
REPLICA with MASTER_SSL_CERT and MASTER_SSL_KEY set to the paths for the
REPLICA's certificate and private key files.
For example, run:

```text
STOP REPLICA; -- required if replication was already running
CHANGE MASTER TO
   MASTER_SSL_CERT='/etc/mysql/mariadb.conf.d/certificates/server-cert.pem',
   MASTER_SSL_KEY='/etc/mysql/mariadb.conf.d/certificates/server-key.pem';
START REPLICA; -- required if you want to restart replication
```

If the PRIMARY does not require your replication users to provide X.509 certificates, use
the ALTER USER command with REQUIRE X509 (and/or optionally REQUIRE
SUBJECT and/or REQUIRE ISSUER) for the user accounts needing remediation.
For example, run:

```text
ALTER USER <replication user> REQUIRE X509;
```
