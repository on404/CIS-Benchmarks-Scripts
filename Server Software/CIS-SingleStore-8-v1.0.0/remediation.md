# Remediation steps - CIS SingleStore 8 Benchmark v1.0.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 Perform a binary signature check on the SingleStore packages (Manual)

Level: L1

Download the SingleStore packages from the linked SingleStore reference page onto a
device with access to the main deployment host. Then verify the authenticity of the
packages again following the steps above.

## 1.2 Ensure the appropriate SingleStore software version/patches are installed (Manual)

Level: L1

Upgrade to the latest version of the SingleStore software:
1. Take a backup of your database cluster
2. Upgrade to the latest version of Toolbox
3. Upgrade your database cluster

## 2.1 Configure secure root password (Automated)

Level: L1

Once your cluster is deployed, you can change the password for the root user with the
sdb-admin change-root-password command. This command configures the root
password for a single SingleStore node. To configure the password on all nodes in a
SingleStore cluster, run:

```text
sdb-admin change-root-password --all --yes --password <secure_password>
```

Changing the root password is an online operation for both aggregators and leaves and
you do not have to perform any additional operations; however, you must ensure your
nodes are running before calling the change-root-password command.
Warning
Setting the root password via a command-line argument is often not secure and
SingleStore recommends safer, alternative methods to configure passwords.
While it is convenient to set the root password using a command-line argument, it is
often recommended against this practice for security reasons. The command-line
argument accepts passwords entered as plain text, which makes them vulnerable to
being discovered in the list of processes running on the system during application
runtime. The plain text passwords could also be saved and accessed in the history file if
your command-line interpreter maintains a history. For example, in Bash, the command
history including password inputs is logged at ~/.bash_history. In addition, the root
password supplied as a command-line argument is displayed on-screen and is visible to
anyone who is reading the user’s screen.
Some of the more secure, alternative methods to set SingleStore root password are as
follows.
• Set the root password using the MEMSQL_PASSWORD environment variable. This
option is best suited for automated applications.
• As of SingleStore Toolbox 1.6.4, Toolbox commands can solicit the root
password interactively from users. The passwords entered in an interactive
prompt are not displayed on-screen and are effectively secured from anyone
reading the user’s screen. The interactive prompt is invoked if neither the --
password flag nor the MEMSQL_PASSWORD environment variable has been used to
set the root password.
• In zsh, start subshell, unset HISTFILE, exit
• In bash, set +o history

## 2.2 Configure user authentication (Automated)

Level: L1

If using local authentication, set a password policy according to your organization’s
policies. SingleStore recommends following NIST’s guidelines on password and
passphrase security and allows you to set password expiration, and complexity and
restrict reuse.

```text
SET GLOBAL password_min_length = 12;
SET GLOBAL password_min_numeric_chars = 1;
SET GLOBAL password_min_special_chars = 1;
SET GLOBAL password_min_lowercase_chars = 1;
SET GLOBAL password_min_uppercase_chars = 1;
SET GLOBAL password_max_consec_sequential_chars = 2;
SET GLOBAL password_max_consec_repeat_chars = 3;
SET GLOBAL password_expiration_seconds = 0;
```

You can set the user’s password using the SET PASSWORD command.

```text
SET PASSWORD FOR ‘<username>’@’localhost’ = PASSWORD(‘<secure_password>’);
```

Alternatively, you can configure one of the available authentication options in the
references section.
Once your users and roles have been created or during creation, enable the lockout
policy for users and roles by setting FAILED_LOGIN_ATTEMPTS and
PASSWORD_LOCK_TIME according to your organization’s policy.
Notes:
• SingleStore recommends setting this policy on roles and not on individual users.
You can then have users associated with the role to facilitate policy
management;
• If a user is associated with more than one role with different password lock times,
the larger PASSWORD_LOCK_TIME value is applied.
• If a user and a role the user is tied to have conflicting FAILED_LOGIN_ATTEMPTS
settings, the lower value is applied.

## 2.3 Generate TLS Certificates for SingleStore node authentication (Automated)

Level: L2

Follow the example steps from the referenced documentation for generating certificates
and keys.

## 2.4 Configure secure client and intra-cluster connections (Automated) (Automated)

Level: L2

1. Place server-cert.pem, server-key.pem, and ca-cert.pem files in the certs
directory on each SingleStore node in the cluster. You can copy the files from the
Generating SSL Certificates section of the linked documentation to all nodes.
Note that the certs directory and its contents must be owned by the memsql user and
group (e.g., chown -R memsql:memsql \<directory\> after copying the certificates to
directory).
2. Update the SingleStore configuration for all nodes to set the ssl_cert, ssl_key,
and ssl_ca settings to the paths to the server-cert.pem, server-key.pem,
and ca-cert.pem files, respectively. These can be absolute paths, or relative to
the SingleStore installation directory. You can do this by using sdb-admin
update-config. For example:

```text
sdb-admin update-config --all --key ssl_cert --value ./certs/server-cert.pem sdb-admin update-config --all --key ssl_key --value ./certs/server-key.pem sdb-admin update-config --all --key ssl_ca --value ./certs/ca-cert.pem
```

3. Alternatively, edit the memsql.cnf file on all aggregators to add the certificate
paths in the [server] section. For example:

```text
ssl_ca                     = ./certs/ca-cert.pem
ssl_cert                   = ./certs/server-cert.pem
ssl_key                    = ./certs/server-key.pem
```

4. Restart all nodes.

```text
sdb-admin restart-node --all
```

It is also recommended to add REQUIRE SSL, as described in the linked documentation,
to the GRANT statement of all SingleStore accounts used to connect to aggregator and
leaf nodes in ADD AGGREGATOR and ADD LEAF statements (by default, root).
Additionally, ensure node_replication_ssl_only is set to OFF to ensure intra-
cluster and cross-cluster communication is done through SSL/TLS.

## 2.5 Enable Wire Encryption and Kerberos on HDFS Pipelines (Manual)

Level: L2

Follow the example steps from the referenced documentation for configuring wire
encryption.

## 3.1 Ensure least privilege for database accounts (Manual)

Level: L1

Review users with Database Administrator and Cluster Administrator access. Remove
any users who should not have this level of access.

## 3.2 Ensure that role-based access control is enabled and configured appropriately (Manual)

Level: L1

1. Establish roles for SingleStore.
2. Assign the appropriate privileges to each role.
3. Establish a group for each role.
4. Assign the appropriate users to each group.
5. Remove any individual privileges assigned to users that are now addressed by
the roles.
6. See the reference below for more information.

## 3.3 Ensure that SingleStore is run using a non-privileged, dedicated service account (Manual)

Level: L1

1. Create a dedicated user for performing SingleStore database activity.
2. Set the Database data files, the keyfile, and the SSL private key files to only be
readable by the SingleStore user.
3. Set the log files to only be writable by the SingleStore user and readable only by
root.

## 3.4 Ensure that each role for each SingleStore database is needed and grants only the necessary privileges (Manual)

Level: L1

To revoke a role use the DROP command.
To change privileges for a user-defined role use the GRANT command.

```text
DROP ROLE ‘role_name’;
GRANT CLUSTER on *.* to ROLE 'cluster_role';
```

## 3.5 Review Superuser/Admin Roles (Manual)

Level: L2

Remove a user from a group with a superuser role on the current database.

```text
REVOKE GROUP ‘group_name’ FROM user;
```

## 3.6 Delete Unnecessary Default Users (Manual)

Level: L2

To delete these users, use the DROP USER command. On each SingleStore node
(including both aggregators and leaves), log in as the root user or another user with
sufficient permissions, and run:

```text
DROP USER ''@'localhost';
DROP USER ''@'127.0.0.1';
DROP USER 'root'@'localhost';
DROP USER 'dashboard'@'%';
DROP USER 'dashboard'@'localhost';
```

## 3.7 Synchronize Permissions Across Your Cluster (Manual)

Level: L2

Connect to the master aggregator as root and drop all non-root users, if present. Any
groups or roles you have created will be removed after you enable sync_permissions.
Set the sync_permissions variable:

```text
SET GLOBAL sync_permissions = ON;
```

Notes:
• This is a permanent change. Once sync_permissions is enabled, you cannot
turn it off and you can no longer create any local non-root users, groups, or roles;
once you set this value, it will be set on all child aggregators in your cluster;
• If there are or you expect the cluster to have \> 100 users, setting this flag might
result in a performance hit on the system (may not be recommended depending
on your setup and context).

## 3.8 Implement Row-Level Security (RLS) (Manual)

Level: L2

For a given role, the ACCESS_ROLES field will be used to specify which roles have
access to that row. The DATA_1 through DATA_3 columns are data stored in a table.
It is important that each role name in ACCESS_ROLES be surrounded by a preceding and
trailing comma.
In addition to applying RLS using an access-control list field, you can also restrict
access based on the data in the rows of a table. For example, grant access based on
an owner id or restrict access to only rows for a specific year, 2022.
To create a new table with a roles column use an appropriate version of the following
command:

```text
CREATE TABLE <table>(ACCESS_ROLES VARBINARY(<SIZE>) DEFAULT ",", …);
```

It is important that the default value for ACCESS_ROLES be a comma: "," for row-level
security to work correctly.
The \<SIZE\> of the ACCESS_ROLES column should be set to match the expected number
of roles.

## 4.1 Ensure legacy TLS protocols are disabled (Automated)

Level: L2

The following command updates the TLS version to TLSv1.2 on all nodes in the cluster.

```text
sdb-admin update-config --key tls_version --value TLSv1.2 --all
```

The following command restarts all nodes in the cluster for the new tls_version value to
take effect.

```text
sdb-admin stop-node --all
sdb-admin start-node --all
```

Confirm the new tls_version.

```text
SELECT @@tls_version;
+---------------+
| @@tls_version |
+---------------+
| TLSv1.2       |
+---------------+
1 row in set (0.01 sec)
```

Additionally, review the list of SSL/TLS ciphers enumerated in ssl_cipher - note that you
can further restrict the ciphersuites to be used by modifying this variable.

## 4.2 Ensure Encryption of Data in Transit TLS (Transport Encryption) (Automated)

Level: L1

To make the server restrict access to clients over TLS only, add the REQUIRE SSL
clause to the user’s GRANT statement, for example:

```text
GRANT all ON *.* TO 'user'@'%' REQUIRE SSL;
```

Set the default_user_require_ssl engine variable to set REQUIRE SSL for all newly
created users.

```text
SET GLOBAL default_user_require_ssl = 1;
```

## 4.3 Ensure Federal Information Processing Standard (FIPS) is enabled (Automated)

Level: L2

The ssl_fips_mode engine variable is only settable at startup. This variable can only
be set while the node is offline and any changes made to this variable will take effect on
the next start of the node.
You may enable and configure FIPS mode using the following two methods.
Method 1: Use SingleStore Tools (Preferred Method)
1. Update the FIPS mode configuration variables using the sdb-admin update-
config command. Use the --all flag to update the variable settings on all
nodes. For example, execute the following commands:

```text
sdb-admin update-config --all --key "ssl-fips-mode" --value "ON"
```

2. Restart the nodes

```text
sdb-admin restart-node --all
```

3. Ensure that SingleStore starts successfully. Once started, validate that your
settings have been loaded successfully by executing the following SQL
command in a SQL client.

```text
SELECT @@ssl_fips_mode;
+-----------------+
| @@ssl_fips_mode |
+-----------------+
|               1 |
+-----------------+
```

Method 2: Modify the memsql.cnf File
Note: Always ensure that each node in your cluster has been stopped before making
FIPS mode configuration changes in the memsql.cnf file.
1. Open a new console window with access to the node you want to configure.
2. Stop any SingleStore processes on the node.

```text
sdb-admin stop-node --all
```

3. After a node has been stopped, navigate to the memsql.cnf path for the node and
open the file with a text editor. Add the FIPS mode variable.

```text
ssl_fips_mode              = ON
```

4. When your configuration is complete, save the memsql.cnf file and exit the text
editor.
Warning: Repeat the configuration update process for each node in your cluster before
continuing.
5. Start the node.

```text
sdb-admin start-node --all
```

6. Ensure that SingleStore starts successfully. Once started, validate that your
settings have been loaded successfully by executing the following SQL
command in a SQL client.

```text
SELECT @@ssl_fips_mode;
+-----------------+
| @@ssl_fips_mode |
+-----------------+
|               1 |
+-----------------+
```

## 4.4 Ensure Encryption of Data at Rest (Manual)

Level: L2

SingleStore is compatible with at-rest disk-based encryption via LUKS (Linux Unified
Key Setup). Configure your block device to be encrypted with LUKS and then install
SingleStore on the encrypted volume. Specific steps for different versions of Linux are
available in our documentation.
Example Setup Process
• Prepare block device
• Encrypt block device with LUKS
• Create filesystem (i.e., mkfs.ext4 /dev/mapper/myencryptedvolume)
• Mount filesystem (i.e., mount /dev/mapper/myencryptedvolume /data)
• Install SingleStore normally to encrypted location using the SingleStore
management tools
SingleStore also has partner integrations available (IBM Guardium Data Encryption and
CipherTrust Transparent Encryption) should you prefer an alternative to LUKS
encryption.

## 4.5 Configure Encryption Mode (Automated)

Level: L2

Set the variable to the mode you require.

```text
sdb-admin update-config --all --key "aes_default_encryption_mode" --value "aes-128-ecb"
```

## 5.1 Ensure that system activity is audited (Automated)

Level: L1

To enable audit logging, set auditlog_level to a value other than OFF. For example,
the ALL-RESULTS-INCLUDING-PARSE-FAILS level is inclusive of ALL-RESULTS but also
logs invalid statements that fail to parse. See the Audit Logging Levels documentation
referenced below for more information about logging levels.
Consider enabling synchronous audit log record persistence by enabling
auditlog_disk_sync if required by your organization’s security needs. By default, this
value is set to OFF and audit log disk syncs are delayed.
You may enable and configure audit logging using the following two methods. With each
method, you can set the variables that are described in the previous section. Note that
you can only set these variables to take effect when a node starts, as opposed to taking
effect while a node is running.
Toolbox preserves the node's base directory (or “basedir”) during an upgrade. By
default, Toolbox sets the auditlogsdir relative to the node’s base directory, and the value
for auditlogsdir to auditlogs. For the tarball-based deployments, a node’s default base
directory is ~/memsql/nodes/\<hash\>, however, the base directory can be anywhere on
the filesystem.
When changing the value of auditlogsdir, SingleStore suggests using either:
• A relative path
• An absolute path outside of the memsql directory (i.e., outside of
/var/lib/memsql).
For example, /var/log/memsql or /var/log/singlestore are suitable provided that
the memsql:memsql permissions are also set on this directory.
Set auditlogsdir to a trusted and secured local or network directory where audit logs
will be written.
Notes:
• User credentials and PII information contained in all valid statements and queries
is obfuscated in audit logs. When invalid statements cannot be parsed, the literal
query text is included in the log entry. This text may contain sensitive information;
• Always ensure that the log file location is secured appropriately and that extra
precaution is taken when processing the logs (particularly when selecting logging
levels that include INCLUDING-PARSE-FAILS);
Method 1: Use SingleStore Tools (Preferred Method)
1. Update the audit logging configuration variables using the sdb-admin update-
config command. Use the --all flag to update the variable settings on all
nodes. For example, execute the following commands:

```text
sdb-admin update-config --all --key "auditlog_level" --value "ADMIN-ONLY" sdb-admin update-config --all --key "auditlog_disk_sync" --value "OFF"
sdb-admin update-config --all --key "auditlog_rotation_size" --value "134217728"
sdb-admin update-config --all --key "auditlog_rotation_time" --value "3600" sdb-admin update-config --all --key "auditlogsdir" --value "auditlogs"
```

2. Restart the nodes

```text
sdb-admin restart-node --all
```

3. Ensure that SingleStore starts successfully. Once started, validate that your
settings have been loaded successfully by executing the following SQL
command in a SQL client.

```text
SHOW GLOBAL VARIABLES LIKE 'audit%';
+---------------------------+------------------------+
| Variable_name             | Value                  |
+---------------------------+------------------------+
| auditlog_disk_sync        | OFF                    |
| auditlog_level            | ADMIN-ONLY             |
| auditlog_retention_period | 0                      |
| auditlog_rotation_size    | 134217728              |
| auditlog_rotation_time    | 3600                   |
| auditlogsdir              | auditlogs              |
+---------------------------+------------------------+
```

Method 2: Modify the memsql.cnf File
Note: Always ensure that each node in your cluster has been stopped before making
audit logging configuration changes in the memsql.cnf file.
1. Open a new console window with access to the node you want to configure.
2. Stop any SingleStore processes on the node.

```text
sdb-admin stop-node --all
```

3. After a node has been stopped, navigate to the memsql.cnf path for the node
and open the file with a text editor. Add the required audit logging variables.
For example:

```text
auditlog_level = ADMIN-ONLY
auditlog_disk_sync = OFF
auditlog_rotation_size = 134217728
auditlog_rotation_time = 3600
auditlogsdir = auditlogs
```

4. When your configuration is complete, save the memsql.cnf file and exit the text
editor.
Warning: Repeat the configuration update process for each node in your cluster before
continuing.
5. Start the node.

```text
sdb-admin start-node --all
```

6. Ensure that SingleStore starts successfully. Once started, validate that your
settings have been loaded successfully by executing the following SQL
command in a SQL client.

```text
SHOW GLOBAL VARIABLES LIKE 'audit%';
+---------------------------+------------------------+
| Variable_name             | Value                  |
+---------------------------+------------------------+
| auditlog_disk_sync        | OFF                    |
| auditlog_level            | ADMIN-ONLY             |
| auditlog_retention_period | 0                      |
| auditlog_rotation_size    | 134217728              |
| auditlog_rotation_time    | 3600                   |
| auditlogsdir              | auditlogs              |
+---------------------------+------------------------+
```

## 5.2 Ensure that audit filters are configured properly (Manual)

Level: L2

Set the audit logging level based on the organization’s requirements.

## 5.3 Ensure that log entries are preserved (Automated)

Level: L2

Setting this to 0 so that log files will be kept on the server indefinitely.

## 6.1 Ensure that SingleStore uses a non-default port (Automated)

Level: L1

Change the port for SingleStore server to a number other than 3306 and restart all
nodes.

```text
sdb-admin update-config --all --key "port" --value "3307"
sdb-admin restart-node --all
```

## 6.2 Ensure that operating system resource limits are set for SingleStore (Manual)

Level: L2

For optimal performance, SingleStore recommends setting ulimits to higher values
than the default Linux settings. The ulimit settings can be configured in the
/etc/security/limits.conf file, in the /etc/security/limits.d file, or directly via
shell commands.
A SingleStore cluster uses a substantial number of client and server connections
between aggregators and leaf nodes to run queries and cluster operations. SingleStore
recommends setting the Linux file descriptor and maximum process limits to the values
listed below to account for these connections. Failing to increase this limit can
significantly degrade performance and even cause connection limit errors. The ulimit
settings can be configured in the /etc/security/limits.conf file, or directly via shell
commands.
Permanently increase the open files limit and the max user processes limit for the
memsql user by editing the /etc/security/limits.conf file as the root user and
adding the following lines:

```text
memsql   soft   NOFILE   1024000
memsql   hard   NOFILE   1024000
memsql   soft   nproc    128000
memsql   hard   nproc    128000
```

Note: Each node must be restarted for the changed ulimit settings to take effect.
The file-max setting configures the maximum number of file handles (file descriptor
limit) for the entire system. On the contrary, ulimit settings are only enforced on a
process level. Hence, the file-max value must be higher than the NOFILE setting.
Increase the maximum number of file handles configured for the entire system in
/proc/sys/fs/file-max. To make the change permanent, append or modify the
fs.file-max line in the /etc/sysctl.conf file.

## 6.3 Configure Host-Based Security (Manual)

Level: L2

Set the bind-address variable to restrict connections to only a specific IP address.

```text
sdb-admin update-config --all --key "bind_address" --value "127.0.0.1"
```

Note:
• When allow_ipv6 is set to true, this variable can be set to an IPv6 address.
Changing this setting will require restarting all nodes.

```text
sdb-admin restart-node --all
```

## 6.4 Disable the Data API (Automated)

Level: L2

Set the data api variable to OFF on each aggregator and restart all nodes.

```text
sdb-admin update-config --all --key "http_api" --value "OFF"
sdb-admin restart-node --all
```

## 6.5 Disable Code Engine (Automated)

Level: L2

Set enable_wasm to OFF.

```text
sdb-admin update-config --all --key "enable_wasm" --value "OFF"
```

## 6.6 Configure Dedicated Admin Connections (Automated)

Level: L2

Specifies the number of connections reserved for admin users (users granted the SUPER
permission). This is the number of connections over and above the max_connections.
Its purpose is to allow admin users to login even if max_connections number of non-
admin users are already logged in. For example, if max_connections is set to 100 and
max_dedicated_admin_connections is set to 5, then even if 100 non-admin user
connections are active at any time, 5 admin users can still log in. This is to prevent
administrative users from being locked out of the system during heavy traffic.

```text
sdb-admin update-config --all --key "max_dedicated_admin_connections" --value "5"
```

## 6.7 Configure hiding license-related variables (Automated)

Level: L2

Configure this variable to your requirements.

```text
sdb-admin update-config --all --key "license_visibility" --value "1"
```

## 7.1 Ensure appropriate key file permissions are set (Manual)

Level: L1

Set the certificate and keyfile ownership to memsql.

```text
sudo chown memsql:memsql certificate
sudo chown memsql:memsql keyfile
```

Remove other permissions from the keyfile.

```text
chmod 600 keyfile
```

## 7.2 Ensure appropriate data dir permissions are set. (Manual)

Level: L1

Set ownership of the data directory to memsql and remove other permissions using the
following commands.

```text
chmod 750 datadir
chown memsql:memsql datadir
```

## 7.3 Ensure appropriate FILE READ and FILE WRITE privileges for users. (Manual)

Level: L1

Specifies the directory to which any import or export operations should be limited.

```text
sdb-admin update-config --all --key "secure_file_priv" --value "/home/singlestore"
```

Changing this setting will require restarting all nodes.

```text
sdb-admin restart-node --all
```
