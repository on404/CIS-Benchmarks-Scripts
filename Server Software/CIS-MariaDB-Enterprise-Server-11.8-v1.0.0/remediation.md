# Remediation steps - CIS MariaDB Enterprise Server 11.8 Benchmark v1.0.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 Place Databases on Non-System Partitions (Manual)

Level: L1

Perform the following steps to remediate this setting for the datadir:
1. Back up the database.
2. Choose a non-system partition new location for MariaDB data.
3. Stop mariadb using a command like: systemctl stop mariadb
4. Copy the data using a command like: cp -rp \<datadir Value\> \<new
location\>.
5. Set the datadir location to the new location in the MariaDB configuration file.
6. Start mariadb using a command like:

```text
systemctl start mariadb
```

Note: On some Linux distributions you may need to additionally modify apparmor
settings. For example, on an Ubuntu system edit the file
/etc/apparmor.d/usr.sbin.mariadbd so that the datadir access is
appropriate. The original might look like this:

```text
# Allow data dir access
/var/lib/mysql/ r,
/var/lib/mysql/** rwk,
```

Alter those two paths to be the new location you chose above. For example, if
that new location were /media/mysql, then the
/etc/apparmor.d/usr.sbin.mariadbd file should include something like
this:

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
Shell access can be removed using the following commands at a terminal prompt:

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
Create .mysql_history as a symbolic link to /dev/null.

```text
ln -s /dev/null $HOME/.mysql_history
```

## 1.4 Verify That the MYSQL_PWD Environment Variable is Not in Use (Automated)

Level: L1

Check which users and/or scripts are setting MYSQL_PWD and change them to use a
more secure method.
For unattended logins, you should consider different authentication methods (e.g., X509
certificate verification)
Recommended alternatives include:
TLS/X509 authentication
PAM/LDAP integration (Enterprise)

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
more secure method. Consider storing credentials in a user-specific option file (e.g.,
~/.my.cnf) readable only by its owner, prompting for the password interactively, or
using an authentication plugin that does not require a password, such as
unix_socket.

## 1.7 Ensure MariaDB is Run Under a Sandbox Environment (Manual)

Level: L2

Perform one of the following steps to remediate this setting:
Configure MariaDB to use chroot:
1. Choose a non-system partition \<chroot_location\> for MariaDB.
2. Add chroot=\<chroot_location\> to the my.cnf option file.
Configure MariaDB to run under systemd:
1. Ensure MariaDB runs as a dedicated, non-root account (see recommendation
1.2).
2. Create a drop-in override for the MariaDB service:

```text
sudo systemctl edit <mariadb>.service
```

3. Add the following entries, if not already present:

```text
[Service]
ProtectSystem=full
ProtectHome=true
PrivateTmp=true
NoNewPrivileges=true
```

4. Restart the MariaDB server:

```text
sudo systemctl restart <mariadb>.service
```

5. If you would like MariaDB to automatically run at startup, execute this command:

```text
sudo systemctl enable <mariadb>.service
```

Configure MariaDB to run in a Docker container:
Follow documentation in the references for standing up MariaDB in a Docker container.
During setup, follow the special notes below.
Do not set MARIADB_ALLOW_EMPTY_ROOT_PASSWORD or
MYSQL_ALLOW_EMPTY_PASSWORD to a non-empty value.
Ensure that passwords are not set as values of any environment variables being
passed to the Docker container. For example, do not orchestrate your container
by passing MARIADB_ROOT_PASSWORD= as an environment attribute. Instead,
store the password in a file or Docker secret and pass its path using
MARIADB_ROOT_PASSWORD_FILE.

## 1.8 Ensure MariaDB Enterprise Server is Installed and Supported (Manual)

Level: L1

Upgrade to a currently supported MariaDB Enterprise Server release. If Community
Server is installed, migrate to MariaDB Enterprise Server. Ensure the installed
Enterprise version is within MariaDB's supported lifecycle before applying the remaining
benchmark recommendations.

## 2.1.1 Backup Policy in Place (Manual)

Level: L1

Create a backup policy and backup schedule. Enterprise deployments should consider:
MariaDB Enterprise Backup
replica-based backups
immutable/offsite backup storage

## 2.1.2 Verify Backups are Good (Manual)

Level: L1

Implement regular backup checks and document each check.

## 2.1.3 Secure Backup Credentials (Manual)

Level: L1

Change file permissions.

```text
chmod 600 ~/.my.cnf
```

## 2.1.4 The Backups Should be Properly Secured (Manual)

Level: L1

Implement encryption, properly restrict filesystem permissions, and protect and back up
encryption keys.
When encrypting backup files, do not use hardcoded, guessable, or command-line
passphrases. Avoid examples such as passing a password directly with openssl using
-k, because the passphrase may be exposed through shell history, process listings,
scripts, or operational documentation.
Use an enterprise-approved encryption method with protected key material, such as an
operating-system protected key file, external key management system, or approved
backup encryption workflow. Encryption keys or passphrases must be stored separately
from the backup files, protected with restrictive filesystem permissions, and included in
the organization’s key backup and recovery process.
Example using a protected passphrase file:

```text
mariabackup --defaults-file=/home/dbadmin/my.cnf --backup --stream=xbstream \
| openssl enc -aes-256-cbc -salt -pbkdf2 -pass file: /secure/key/path/backup-passphrase.key > backup.xb.enc
```

The passphrase file should be readable only by the authorized backup process or
administrative account, for example:

```text
chown root:mysql /secure/key/path/backup-passphrase.key
chmod 640 /secure/key/path/backup-passphrase.key
```

Do not store the passphrase file in the same location as the encrypted backup.

## 2.1.5 Point-in-Time Recovery (Manual)

Level: L2

Enable binary logging and set a log expiration period longer than the interval between
full backups in the [mariadbd] section of the MariaDB option file, then restart
MariaDB. Copy binary logs to separate media, and document a point-in-time recovery
procedure.

```text
log_bin=<path>/mariadb-bin
binlog_expire_logs_seconds=604800
```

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

## 2.3 Do Not Specify Passwords on the Command Line (Manual)

Level: L1

MariaDB Client:
Use -p without a password and then enter the password when prompted, or store the
password in a user-specific option file (e.g., ~/.my.cnf) that is readable only by its
owner. For example:

```text
chmod 600 ~/.my.cnf
```

MariaDB Shell:
Save the password in the MariaDB Shell credential store, using a credential helper that
stores passwords in an operating system keychain where available. On Linux, the
default store is ~/.mylogin.cnf, which is obfuscated rather than encrypted, so the
file must be readable only by its owner. For example:

```text
chmod 600 ~/.mylogin.cnf
```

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
ALTER USER '<username>'@'<host>' PASSWORD EXPIRE INTERVAL 365 DAY;
```

## 2.7 Lock Out Accounts if Not Currently in Use (Manual)

Level: L2

To lock accounts - example:

```text
ALTER USER 'jeffrey'@'localhost' ACCOUNT LOCK;
```

To unlock accounts - example:

```text
ALTER USER 'jeffrey'@'localhost' ACCOUNT UNLOCK;
```

Note: Works for CREATE as well. It is good practice to LOCK an account if created
ahead of time.

## 2.8 Ensure Socket Peer-Credential Authentication is Used Appropriately (Manual)

Level: L2

If the plugin is active and you need to disable it in your environment, add the following
option under the [server] or [mariadbd] option group in the MariaDB option file,
then restart MariaDB:

```text
unix_socket=OFF
```

If the plugin is disabled but you need to use it, add the following option under the
[server] or [mariadbd] option group in the MariaDB option file, then restart
MariaDB:

```text
unix_socket=ON
```

On Unix-like systems, MariaDB option files are typically named my.cnf, but the exact file
location can vary by installation, distribution, and package layout.
To enable an operating system user to log in to MariaDB using unix_socket, include
unix_socket as an authentication plugin in the IDENTIFIED VIA clause of the
CREATE USER statement.
For example:

```text
CREATE USER '<user>'@'localhost' IDENTIFIED VIA unix_socket;
```

The user can then log in locally using:

```text
mariadb -u <user>
```

## 2.9 Ensure MariaDB is Bound to One or More Specific IP Addresses (Automated)

Level: L2

For example, to have the MariaDB server only accept connections on a specific IPv4
address, add an entry similar to this under the [server] or [mariadbd] option group
in the appropriate MariaDB option file:

```text
bind_address=192.0.2.24
```

This setting should be configured in the appropriate MariaDB option file for the Linux
distribution and installation method.
In the case above, clients can connect to the server using --host=192.0.2.24.
Connections on other server host addresses are not permitted.
To listen on multiple IP addresses, use a comma-separated list for this option. For
example:

```text
bind_address=192.0.2.24,10.1.3.100
```

This configures MariaDB to listen on both 192.0.2.24 and 10.1.3.100.

## 2.10 Limit Accepted Transport Layer Security (TLS) Versions (Automated)

Level: L2

Set the version(s) of TLS you wish to accept by setting the tls_version option to a
comma-separated (no whitespace) string in MariaDB configuration files.
For example, to only accept TLS 1.2 or 1.3 connections, set tls_version like so:

```text
tls_version=TLSv1.2,TLSv1.3
```

Note: with this setting, only clients that support the specified TLS version(s) are able to
establish an encrypted connection to the server.

## 2.11 Require Client-Side Certificates (X.509) (Automated)

Level: L2

Create or alter users using the REQUIRE X509 clause.
For example:

```text
CREATE USER 'newuser2'@'%' IDENTIFIED BY '<password>' require x509;
```

For accounts created with a REQUIRE X509 clause, clients must specify at least --
ssl-cert and --ssl-key. In addition, --ssl-ca (or --ssl-capath) is
recommended so that the certificate provided by the server can be verified, and --ssl-
verify-server-cert so that the server’s hostname is checked against that
certificate.
For example:

```text
mariadb -h <db.example.com> -u appuser \
      --ssl-ca=ca.pem \
      --ssl-cert=client-cert.pem \
      --ssl-key=client-key.pem \
      --ssl-verify-server-cert
```

## 2.12 Ensure Only Approved Ciphers are Used (Automated)

Level: L2

Set ssl_cipher to one or more approved cipher suites in your MariaDB configuration
file, then restart MariaDB.
For example, set:

```text
ssl_cipher='ECDHE-ECDSA-AES128-GCM-SHA256'
```

## 2.13 Ensure Backup Media is Encrypted and Encryption Keys are Protected (Automated)

Level: L2

Enable backup encryption and implement secure key management procedures.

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

Set slow query log to 0 (instead use SYS schema views or query
PERFORMANCE_SCHEMA):
1. Execute the following statement:

```text
SET GLOBAL slow_query_log = 0;
```

2. To ensure this persists following a restart, add the following line to the
[mariadb] section in the MariaDB option file (e.g., my.cnf):

```text
slow_query_log = 0
```

3. Remove any old slow query log files.
If the slow query log is enabled, execute the following commands to correct permissions
and ownership:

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

Where possible, use the sys schema views, performance_schema, or the MariaDB
Audit Plugin instead, as these are more secure options. Disabling the general log is the
most secure configuration.
1. Disable the general log:

```text
SET GLOBAL general_log = 0;
```

2. To ensure this persists after a restart, add the following line to the [mariadb]
section of the MariaDB option file (e.g., my.cnf):

```text
general_log = 0
```

3. Remove the old general log file identified in the audit procedure.
If the general log must remain enabled, execute the following commands to correct
permissions and ownership:

```text
chmod 600 <general_log_file>
chown mysql:mysql <general_log_file>
```

## 3.7 Ensure SSL/TLS Key and Certificate Files Have Appropriate Permissions (Automated)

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

## 3.10 Ensure File Key Management Encryption Plugin Files Have Appropriate Permissions (Automated)

Level: L2

If the File Key Management plugin is not configured, first implement recommendation
4.9 from this benchmark.
Execute the following command for each file location requiring corrected permissions:

```text
chmod 600 <file>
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
1. Remove --allow-suspicious-udfs from the mariadbd start up command
line.
2. Remove allow-suspicious-udfs from the MariaDB option file.
3. Restart MariaDB for the change to take effect.

## 4.4 Ensure 'local_infile' Is Disabled or Restricted (Automated)

Level: L1

If LOAD DATA LOCAL INFILE is not required, add the following line to the [server]
or [mariadbd] section of the MariaDB option file and restart the MariaDB service:

```text
local_infile=OFF
```

Where LOAD DATA LOCAL INFILE is required, further harden its usage:
1. Enable the LOCAL capability only in the specific clients and connectors that
require it, and disable it everywhere else. For example:
mariadb client: omit the --local-infile option, or specify --local-
infile=0
Connector/C: unset the MYSQL_OPT_LOCAL_INFILE option
Connector/J: set allowLocalInfile=false
Connector/Node.js: set permitLocalInfile: false
Connector/Python: set local_infile=False
2. Use encrypted connections with server identity verification to prevent a rogue
server or an interception attack from requesting files from the client. For example:

```text
mariadb --ssl-verify-server-cert --ssl-ca=/path/to/ca.pem
```

## 4.5 Ensure MariaDB is Not Started With 'skip-grant-tables' (Automated)

Level: L1

Perform the following to establish the recommended state:
Open the MariaDB configuration file (e.g., mariadb.cnf) and set:

```text
skip-grant-tables = FALSE
```

If there are any occurrences of skip_grant_tables, also set that to FALSE or
remove it.

## 4.6 Ensure Symbolic Links are Disabled (Automated)

Level: L1

Perform the following actions to remediate this setting:
1. Open the MariaDB configuration file (mariadb.cnf).
2. Locate skip-symbolic-links in the configuration.
3. Set the skip-symbolic-links to YES.
Note: If skip-symbolic-links does not exist, add it to the configuration file in the
[mariadbd] section.

## 4.7 Ensure the 'secure_file_priv' is Configured Correctly (Automated)

Level: L1

Add the following line to the [mariadbd] section of the MariaDB configuration file and
restart the MariaDB service:

```text
secure_file_priv=<path_to_load_directory>
```

If file import and export functionality is not required, set \<path_to_load_directory\>
to an empty directory that is owned by and accessible only to the MariaDB service
account.

## 4.8 Ensure 'sql_mode' Contains 'STRICT_ALL_TABLES' (Automated)

Level: L2

Add STRICT_ALL_TABLES to the existing sql_mode value.
1. Execute the following statement:

```text
SET GLOBAL sql_mode = CONCAT(@@GLOBAL.sql_mode, ',STRICT_ALL_TABLES');
```

2. To ensure this persists after a restart, set sql_mode in the [mariadb] section
of the MariaDB option file, including STRICT_ALL_TABLES and any other modes
currently in use. For example:

```text
sql_mode = STRICT_ALL_TABLES,STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION
```

## 4.9 Enable Data-At-Rest Encryption in MariaDB (Automated)

Level: L2

MariaDB data-at-rest encryption requires the use of a key management and encryption
plugin.
Create the key file, where 1 is the encryption key ID referenced when encrypting tables:

```text
sudo mkdir -p /etc/mysql/encryption
(echo -n "1;" ; openssl rand -hex 32) | sudo tee /etc/mysql/encryption/keyfile
```

Generate a random encryption password:

```text
sudo openssl rand -hex 128 | sudo tee /etc/mysql/encryption/keyfile.key
```

Encrypt the key file:

```text
sudo openssl enc -aes-256-cbc -md sha1 \
   -pass file: /etc/mysql/encryption/keyfile.key \
   -in /etc/mysql/encryption/keyfile \
   -out /etc/mysql/encryption/keyfile.enc
```

Delete the unencrypted key file:

```text
sudo rm /etc/mysql/encryption/keyfile
```

Set permissions and ownership on the key file and key:

```text
sudo chown -R mysql:mysql /etc/mysql/encryption
sudo chmod 600 /etc/mysql/encryption/keyfile.enc /etc/mysql/encryption/keyfile.key
```

Edit the appropriate MariaDB option file and add the following under the [mariadbd]
or [server] option group:

```text
plugin_load_add = file_key_management
file_key_management_filename = /etc/mysql/encryption/keyfile.enc file_key_management_filekey = FILE: /etc/mysql/encryption/keyfile.key
# Encrypt new InnoDB tables by default
innodb_encrypt_tables = ON
# Redo Log Encryption
innodb_encrypt_log = ON
# Encrypt Temporary Tables
innodb_encrypt_temporary_tables = ON
# Encrypting Temporary Files
encrypt_tmp_files = ON
# Binary Log Encryption
encrypt_binlog = ON
# Uncomment the line below if required for the encryption plugin and cryptographic library in use
# file_key_management_encryption_algorithm = AES_CTR
```

Restart MariaDB:

```text
sudo systemctl restart mariadb.service
```

Run ALTER TABLE for existing tables that require encryption and are not already
encrypted, specifying the key ID defined in the key file:

```text
ALTER TABLE tab1 ENCRYPTED=YES ENCRYPTION_KEY_ID=1;
```

Note: The file key management plugin stores the key file password on the same host as
the encrypted key file. This protects the keys from being read out of backups or copies
of the key file alone, but not from an attacker who gains read access as root or mysql
on the database host. Where stronger key separation is required, use a plugin that
retrieves keys from an external key management service.
Revisit recommendation 3.10 after completing remediation to verify permissions on key
management files.

## 4.10 Ensure Encryption Keys are Managed Through an Approved Key Management Solution (Automated)

Level: L2

Implement and document use of an approved key management system for MariaDB
encryption keys.

## 5.1 Ensure Only Administrative Users Have Full Database Access (Manual)

Level: L1

Perform the following actions to remediate this setting:
1. Enumerate the non-administrative users returned by the audit procedure.
2. For each non-administrative user, revoke the unauthorized privileges at the
scope shown. For example, replace \<privilege\>, \<user\>, and \<host\> with
the applicable values:

```text
REVOKE <privilege> ON *.* FROM '<user>'@'<host>';
REVOKE <privilege> ON mysql.* FROM '<user>'@'<host>';
```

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
procedure.
2. For each user, issue the following SQL statement (replace \<user\> with the non-
administrative user):

```text
REVOKE PROCESS ON *.* FROM '<user>';
```

## 5.4 Ensure 'SUPER' is Not Granted to Non-Administrative Users (Manual)

Level: L1

Perform the following steps to remediate this setting:
1. Enumerate the non-administrative users found in the result set of the audit
procedure.
2. For each user, issue the following SQL statement (replace \<user\> with the non-
administrative user):

```text
REVOKE SUPER ON *.* FROM '<user>';
```

Next, minimize administrator privileges:
1. Assess the minimal set of privileges needed by each administrator to
perform their duties.
2. For each administrator, grant the appropriate privileges and then revoke
SUPER from that user.
For example, if administrator 'u1'@'localhost' requires SUPER for
binary log purging and terminating other users' sessions, these statements
limit the account to the privileges needed:

```text
GRANT BINLOG ADMIN, CONNECTION ADMIN ON *.* TO 'u1'@'localhost'; REVOKE SUPER ON *.* FROM 'u1'@'localhost';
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
procedure.
2. For each user, issue the following SQL statement (replace \<user\> with the non-
administrative user):

```text
REVOKE CREATE USER ON *.* FROM '<user>';
```

## 5.7 Ensure 'GRANT OPTION' is Not Granted to Non- Administrative Users (Manual)

Level: L1

Perform the following steps to remediate this setting:
1. Enumerate the non-administrative users found in the result set of the audit
procedure.
2. For each user, revoke GRANT OPTION at the level shown in the LEVEL column
(replace \<user\>, \<host\>, \<database\>, and \<table\> with the applicable
values):

```text
REVOKE GRANT OPTION ON *.* FROM '<user>'@'<host>';
REVOKE GRANT OPTION ON <database>.* FROM '<user>'@'<host>';
REVOKE GRANT OPTION ON <database>.<table> FROM '<user>'@'<host>';
```

## 5.8 Ensure 'REPLICATION SLAVE' is Not Granted to Non- Replication Users (Manual)

Level: L1

Perform the following steps to remediate this setting:
1. Enumerate the non-replica users found in the result set of the audit procedure
2. Use the REVOKE statement to remove the REPLICATION SLAVE privilege from
users who shouldn't have it (replace \<user\> with the non-replica user):

```text
REVOKE REPLICATION SLAVE ON *.* FROM '<user>';
```

## 5.9 Ensure DML/DDL Grants are Limited to Specific Databases and Users (Manual)

Level: L1

Perform the following steps to remediate this setting:
1. Enumerate the unauthorized users, hosts, and databases returned in the result
sets of the audit procedure.
2. For each user, revoke unauthorized privileges using statements appropriate for
the privilege and scope. For example, replace \<user\>, \<host\>, and
\<database\> with the applicable values:

```text
REVOKE SELECT, INSERT, UPDATE, DELETE, CREATE, ALTER, DROP ON *.* FROM '<user>'@'<host>';
REVOKE SELECT, INSERT, UPDATE, DELETE, CREATE, ALTER, DROP ON <database>.* FROM '<user>'@'<host>';
```

Revoke only the privileges that are not authorized, and grant any required
privileges back at the database level.

## 5.10 Securely Define Stored Procedures and Functions DEFINER and INVOKER (Manual)

Level: L1

Drop and recreate stored procedures and functions using proper DEFINER and
INVOKER settings, or other code changes.

## 5.11 Ensure Privileges are Assigned Through Roles Where Practical (Manual)

Level: L1

Create roles for common access patterns and grant roles to users instead of assigning
privileges directly.

## 6.1 Ensure 'log_error' is Configured Correctly (Automated)

Level: L1

Perform the following actions to remediate this setting:
1. Open the appropriate MariaDB option file.
2. Set the log_error option to an approved file path for the error log under the
[server] or [mariadbd] option group. For example:

```text
log_error=<log_location>/mariadb.err
```

3. Restart MariaDB if required for the configuration change to take effect.

## 6.2 Ensure Log Files are Stored on a Non-System Partition (Automated)

Level: L1

Perform the following actions to remediate this setting:
1. Open the appropriate MariaDB option file.
2. Under the [mariadbd] or [server] option group, set each log file location in
use to a path on a dedicated non-system partition (not on root (/), /var, or
/usr). For example:

```text
log_bin = <log_location>/mariadb-bin
relay_log = <log_location>/relay-bin
log_error = <log_location>/mariadb.err
slow_query_log_file = <log_location>/mariadb-slow.log
general_log_file = <log_location>/mariadb.log
server_audit_file_path = <log_location>/server_audit.log
```

Set only the variables for logs that are enabled. relay_log applies to replicas,
and server_audit_file_path applies when the MariaDB Audit Plugin is in
use.
3. Ensure the MariaDB service account can write to \<log_location\>, then restart
MariaDB.

## 6.3 Ensure 'log_warnings' is Set to '2' (Automated)

Level: L2

Perform the following actions to remediate this setting:
Open the MariaDB configuration file (mariadb.cnf).
Ensure the following line is found in the [mariadbd] section:

```text
log_warnings = 2
```

## 6.4 Ensure Audit Logging is Enabled (Automated)

Level: L1

Although the plugin's shared library is distributed with MariaDB, the plugin is not
installed by default.
Add the following entries to the MariaDB option file under the [server] or
[mariadbd] option group:

```text
# MariaDB Audit Plugin
plugin_load_add = server_audit
server_audit_logging = ON
server_audit_events = CONNECT, QUERY, TABLE
```

The QUERY and TABLE events may be omitted if not required by organizational auditing
requirements.
Restart MariaDB for the configuration changes to take effect.

## 6.5 Ensure server_audit is Configured With FORCE_PLUS_PERMANENT (Automated)

Level: L1

To remediate this setting, perform the following steps:
1. Open the appropriate MariaDB option file.
2. Under the [server] or [mariadbd] option group, ensure the following line is
present:

```text
server_audit=FORCE_PLUS_PERMANENT
```

3. Restart MariaDB if required for the configuration change to take effect.

## 6.6 Ensure Binary and Relay Logs are Encrypted (Automated)

Level: L2

Binary and relay log encryption requires a key management and encryption plugin. If
one is not configured, first implement recommendation 4.9.
Add the following line under the [mariadbd] or [server] option group of the
MariaDB option file, then restart MariaDB:

```text
encrypt_binlog = ON
```

## 6.7 Ensure Audit Log Rotation Retains Records for the Required Period (Automated)

Level: L1

Increase server_audit_file_rotate_size, server_audit_file_rotations,
or both so that the retained files cover the required retention period. Add the following
lines under the [mariadbd] or [server] option group of the MariaDB option file, then
restart MariaDB:

```text
server_audit_file_rotate_size = <size_in_bytes>
server_audit_file_rotations = <number_of_files>
```

Alternatively, forward audit records to a centralized logging platform that retains them for
the required period (see recommendation 6.8).

## 6.8 Ensure Audit Logs are Forwarded to a Centralized Logging Platform (Automated)

Level: L2

Configure audit records to be forwarded to an approved centralized logging platform
using one of the following methods.
To send audit records to syslog, add the following lines under the [mariadbd] or
[server] option group of the MariaDB option file, then restart MariaDB:

```text
server_audit_output_type = syslog
server_audit_syslog_ident = mariadb-audit
```

Then configure the system's syslog service to forward these messages to the
centralized logging platform.
Alternatively, if audit records are written to a file, configure a log forwarding agent to
send the audit log file to the centralized logging platform.

## 7.1 Disable Use of the 'mysql_old_password' Plugin (Automated)

Level: L1

If old_passwords is enabled, add the following line to the [server] or [mariadbd] option
group in the MariaDB option file:

```text
old_passwords=0
```

If secure_auth is disabled, add the following line to the [server] or [mariadbd]
option group in the MariaDB option file:

```text
secure_auth=ON
```

Restart MariaDB for the configuration changes to take effect.

## 7.2 Ensure Passwords are Not Stored in the Global Configuration (Automated)

Level: L1

Do not store passwords in global MariaDB configuration files.
Use a user-specific option file with restrictive file permissions, prompt for credentials
interactively, or use an approved authentication mechanism such as certificate-based
authentication where appropriate.

## 7.3 Ensure Strong Authentication is Utilized for All Accounts (Automated)

Level: L1

If the root user is returned in the audit procedure results, set that account to utilize only
the unix_socket plugin by running the following mariadb command:

```text
ALTER USER 'root'@'localhost' IDENTIFIED VIA unix_socket;
```

If the mysql user is returned in the audit procedure results, set that account to use an
invalid password by running the following mariadb command:

```text
SET PASSWORD FOR 'mysql'@'localhost' = 'invalid';
```

If the mariadb.sys user is returned in the audit procedure results, set that account to
use an invalid password by running the following mariadb command:

```text
SET PASSWORD FOR 'mariadb.sys'@'localhost' = 'invalid';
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

Note: A supporting Linux distribution package may need to be installed before installing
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
users and any other risky password patterns noted in the Audit Procedure.
Set cracklib_password_check_dictionary if using a customized password
dictionary.

## 7.5 Ensure No Users Have Wildcard Hostnames (Automated)

Level: L1

Perform the following actions to remediate this setting:
1. Enumerate all users returned after running the audit procedure.
2. Either ALTER the user's host to be specific or DROP the user.

## 7.6 Ensure No Anonymous Accounts Exist (Automated)

Level: L1

Perform the following actions to remediate this setting:
1. Enumerate the anonymous accounts returned by the audit procedure.
2. For each anonymous account, either remove it or rename it to an identified user:

```text
DROP USER ''@'<host>';
```

or

```text
RENAME USER ''@'<host>' TO '<username>'@'<host>';
```

Note: As an alternative, you may execute the mariadb-secure-installation
utility to review and remove anonymous accounts.

## 7.7 Prevent Password Reuse (Manual)

Level: L1

Ensure the following entries are present in the MariaDB option file, adding them and
restarting MariaDB if necessary.

```text
plugin_load_add = password_reuse_check
password_reuse_check = FORCE_PLUS_PERMANENT
strict_password_validation = ON
```

## 7.8 Ensure Failed Login Protection and Account Lockout Policies are Configured (Manual)

Level: L1

Add the following to the [mariadb] section of the MariaDB configuration file and
restart the server:

```text
max_password_errors = 5
```

## 7.9 Ensure Password Expiration Policies are Configured for Interactive Accounts (Manual)

Level: L1

For each account returned, either revert it to the global policy:

```text
ALTER USER '<username>'@'<host>' PASSWORD EXPIRE DEFAULT;
```

or set a compliant per-account interval:

```text
ALTER USER '<username>'@'<host>' PASSWORD EXPIRE INTERVAL 365 DAY;
```

## 8.1 Ensure 'require_secure_transport' is Set to 'ON' and 'have_ssl' is Set to 'YES' (Automated)

Level: L1

Follow the procedures documented by MariaDB to configure TLS certificates and
secure client/server communications.
In the MariaDB option file under the [server] or [mariadbd] option group, enable
secure transport:

```text
require_secure_transport=ON
```

Restart MariaDB if required by the deployment method.

## 8.2 Ensure 'ssl_type' is Set to 'ANY', 'X509', or 'SPECIFIED' for All Remote Users (Automated)

Level: L1

Ensure SSL/TLS is configured on the server before proceeding; otherwise, the affected
accounts will be unable to connect.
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

Additionally, connection limits can be set distinctly for each user using CREATE or
ALTER commands.
For example:

```text
ALTER USER 'fred'@'localhost'
  WITH MAX_CONNECTIONS_PER_HOUR 5
  MAX_USER_CONNECTIONS 2;
```

## 9.1 Ensure Replication Traffic is Secured (Manual)

Level: L1

Protect replication traffic using one or more technologies that provide confidentiality,
integrity, and mutual authentication.
If TLS is used, complete the following steps. The primary and replica servers must
already have TLS configured with certificates issued by a certificate authority (CA) that
both servers trust.
1. On the primary, require the replication account to present a valid client certificate:

```text
ALTER USER '<replication_user>'@'<replica_host>' REQUIRE X509;
```

2. On the replica, stop replication, configure the connection to present the replica's
certificate and verify the primary's certificate, then restart replication:

```text
STOP REPLICA;
CHANGE MASTER TO
  MASTER_SSL=1,
  MASTER_SSL_CA='/path/to/ca.pem',
  MASTER_SSL_CERT='/path/to/replica-cert.pem',
  MASTER_SSL_KEY='/path/to/replica-key.pem',
  MASTER_SSL_VERIFY_SERVER_CERT=1;
START REPLICA;
```

Note: MASTER_SSL_VERIFY_SERVER_CERT is enabled by default in MariaDB 11.4
and later. It is set explicitly here so that remediation also corrects replicas where it was
disabled. The primary's certificate must match the host name used for MASTER_HOST,
or verification fails. To restrict the replication account to a specific certificate, use
REQUIRE SUBJECT and/or REQUIRE ISSUER instead of REQUIRE X509.
If another secure transport mechanism is used, implement controls that provide
equivalent protection.

## 9.2 Ensure 'MASTER_SSL_VERIFY_SERVER_CERT' is Enabled (Automated)

Level: L1

To remediate this setting, you must use the CHANGE MASTER TO command.

```text
STOP REPLICA; -- required if replication was already running
CHANGE MASTER TO MASTER_SSL_VERIFY_SERVER_CERT=1;
START REPLICA; -- required if you want to restart replication
```

## 9.3 Ensure 'super_priv' is Not Set to 'Y' for Replication Users (Automated)

Level: L1

Execute the following steps:
1. Identify replication accounts with the SUPER privilege.
2. Revoke SUPER from each replication account:

```text
REVOKE SUPER ON *.* FROM 'repl'@'<replica_host>';
```

Review all remaining privileges assigned to replication accounts and remove any
privileges that are not required for replication operations.
Replication accounts should be granted only the minimum privileges necessary
to support the organization's replication topology and operational requirements.

## 9.4 Ensure Only Approved Ciphers are Used for Replication (Manual)

Level: L2

Configure replication to use only organization-approved TLS cipher suites.
For example:

```text
STOP REPLICA;
CHANGE MASTER TO
MASTER_SSL_CIPHER='<organization-approved-cipher-suite>';
START REPLICA;
```

Ensure the selected cipher suites comply with organizational cryptographic standards
and are supported by both replication endpoints.

## 9.5 Ensure Mutual TLS is Enabled (Manual)

Level: L1

To enable mutual TLS, configure the replica to present a client certificate and private
key when connecting to the primary.
For example:

```text
STOP REPLICA;
CHANGE MASTER TO
MASTER_SSL_CERT='<path-to-replica-certificate>',
MASTER_SSL_KEY='<path-to-replica-private-key>';
START REPLICA;
```

On the primary, require X.509 certificates for replication users.
For example:

```text
ALTER USER '<replication_user>'@'<host>' REQUIRE X509;
```

Organizations may optionally strengthen validation using REQUIRE SUBJECT and
REQUIRE ISSUER.

## 9.6 Ensure Replication Accounts Possess Only Required Replication Privileges (Manual)

Level: L1

Remove unnecessary privileges and grant only those required for replication
functionality.
