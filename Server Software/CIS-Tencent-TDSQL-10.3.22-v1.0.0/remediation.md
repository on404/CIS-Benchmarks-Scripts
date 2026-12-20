# Remediation steps - CIS Tencent TDSQL 10.3.22 Benchmark v1.0.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 Ensure the TDSQL Database Is Placed on a Non-System Partition (Automated)

Level: L1

```text
# Create a dedicated partition
mkfs.xfs /dev/sdX1
mkdir -p /data/tdsql
mount /dev/sdX1 /data/tdsql
echo '/dev/sdX1 /data/tdsql xfs defaults,nodev 0 2' >> /etc/fstab
```

Configure the TDSQL data/log directories to use the dedicated partition via ZooKeeper
set_hostdir or scheduler.xml:

```text
<instance_dir data="/data/tdsql/data" log="/data/tdsql/log" install="/data/tdsql/install"/>
```

## 1.2 Ensure a Dedicated Least-Privilege Account Is Used for TDSQL Processes (Automated)

Level: L1

```text
# Create a dedicated system user
groupadd -r tdsql
useradd -r -g tdsql -s /sbin/nologin -d /data/tdsql tdsql
# Set ownership
chown -R tdsql:tdsql /data/tdsql/
chown -R tdsql:tdsql /path/to/tdsql_install/
# Update scheduler.xml to use the dedicated user instead of root
# <oc_tool ... user="tdsql" ... />
```

## 1.3 Ensure Interactive Login Is Disabled for TDSQL Service Accounts (Automated)

Level: L1

```text
usermod -s /sbin/nologin tdsql
usermod -s /sbin/nologin mysql
```

## 1.4 Ensure MYSQL_PWD and Sensitive Environment Variables Are Not Used (Automated)

Level: L1

```text
# Remove from shell profiles
sed -i '/MYSQL_PWD/d' /etc/profile /etc/bashrc ~/.bashrc ~/.bash_profile
2>/dev/null
unset MYSQL_PWD
# Ensure any temporary key scripts used for installation/build exist only on the installation
# media and not on production runtime nodes
```

## 1.5 Ensure Passwords Are Not Passed via the Command Line (Automated)

Level: L1

Use a MySQL option file or the TDSQL encrypted credential system:

```text
# Use an option file
cat > ~/.my.cnf << 'EOF'
[client]
user=admin
password=secure_password
EOF
chmod 600 ~/.my.cnf
```

## 1.6 Ensure Operating System Patches Are Up to Date (Automated)

Level: L1

```text
# RHEL/CentOS
yum update --security -y
# Ubuntu/Debian
apt update && apt upgrade -y
```

## 1.7 Ensure Appropriate Core Dump Limits Are Set (Manual)

Level: L2

```text
# Create a restricted core dump directory
mkdir -p /var/core/tdsql
chmod 700 /var/core/tdsql
chown tdsql:tdsql /var/core/tdsql
echo 'kernel.core_pattern = /var/core/tdsql/core.%e.%p.%t' >> /etc/sysctl.conf sysctl -p
# Modify start.sh for production:
# From: ulimit -c unlimited
# To:   ulimit -c 0   (or a reasonable limit)
```

## 1.8 Ensure Unnecessary System Services Are Disabled on TDSQL Hosts (Manual)

Level: L2

```text
# Disable unnecessary services
systemctl disable --now cups avahi-daemon bluetooth telnet.socket
```

## 1.9 Ensure Appropriate System Resource Limits Are Configured (Automated)

Level: L1

Add to /etc/security/limits.conf:

```text
tdsql    soft    nofile    65535
tdsql    hard    nofile    65535
tdsql    soft    nproc     65535
tdsql    hard    nproc     65535
tdsql    soft    memlock   unlimited
tdsql    hard    memlock   unlimited
```

## 2.1 Ensure Dedicated Hosts Are Used for TDSQL Components (Manual)

Level: L1

Deploy TDSQL on dedicated hosts. Remove unnecessary software packages. Use
TDSQL's set/group architecture to achieve component isolation.

## 2.2 Ensure TDSQL Is Installed from a Trusted Source (Manual)

Level: L1

Download TDSQL only from official repositories. When building from source:

```text
cd /path/to/TDSQL_OSS/build
./build.sh -j
```

Maintain a checksum record of deployed binaries.

## 2.3 Ensure a Backup and Recovery Strategy Is Configured (Manual)

Level: L1

Enable physical backup with incremental support in scheduler.xml:

```text
<backup increment_flag="1" increment_interval_day="1" mydumper="0" xtrabackup="1" />
```

Configure the ZK backup retention policy in backupConf.xml:

```text
<backup backupfile_save_dir="/data/home/zkback" resv_capacity="800" resv_days="30">
```

Configure off-site backups (COS/S3/HDFS) for disaster recovery. Test recovery
regularly.

## 2.4 Ensure Backup Data Is Encrypted (Manual)

Level: L2

TDSQL provides AES + cluster-key based backup encryption at the backup layer (--
aesencrypt and --cluster_identify command-line arguments). To enable it:
1. Modify the cluster backup policy in the OSS management platform to enable
backup encryption:

```text
<!-- scheduler.xml backup section -->
<backup increment_flag="1" increment_interval_day="1" mydumper="0" xtrabackup="1" aesencrypt="1" />
```

2. Once enabled, the Agent automatically appends the encryption arguments when
running xtrabackup / mydumper; backup files are encrypted with the cluster
encryption key.
3. Credential encryption: when backups are uploaded to COS/S3/OBS/DBS, the
AK/SK are stored in encrypted form in ZooKeeper.
4. For local storage, layer on filesystem encryption (LUKS):

```text
cryptsetup luksFormat /dev/sdY1
cryptsetup luksOpen /dev/sdY1 tdsql_backup
mkfs.xfs /dev/mapper/tdsql_backup
mount /dev/mapper/tdsql_backup /tdsqlbackup
```

5. For cloud storage backends (COS, S3, OBS), also enable server-side encryption
(SSE) on the object store.

## 2.5 Ensure Backup Recovery Is Tested Regularly (Manual)

Level: L2

1. Establish a quarterly backup recovery test schedule.
2. Document recovery procedures for each backup type.
3. Test in an isolated environment.
4. Record and review recovery results.

## 2.6 Ensure Default Configuration Passwords Have Been Changed (Manual)

Level: L1

Change all default passwords and use TDSQL's encrypted storage capability:

```text
<!-- Use a strong, encrypted password -->
<oc_tool location="/data/oc_agent/bin" port="8966" user="tdsql" password=" <encrypted_strong_password>" />
```

TDSQL provides a password encryption utility for offline password encryption.
Depending on the version, one of the following tools is used:

```text
# Option A: crypt_tool (older versions, based on the installation key)
cd /path/to/tdsql/bin
# Encrypt: pass the cluster encryption key + plaintext password
./crypt_tool -e "<encrypt_key>" "<plain_password>"
# Decrypt to verify
./crypt_tool -d "<cipher_text>" "<encrypt_key>"
# Option B: tdsql_encrypt (newer versions, based on EncryptUtil / cluster_identify)
./tdsql_encrypt -e "<cluster_identify_key>" "<plain_password>"
# Decrypt to verify
./tdsql_encrypt -d "<cipher_text>" "<cluster_identify_key>"
```

The cluster_identify_key is stored in the ZooKeeper node
$ZK_ROOT/conf/cluster_identify.
Important: The cluster master key used for encryption should be generated
independently for each cluster via the deployment-side key injection
process, and must not use the sample key bundled with the installation
media. Integrating with a KMS (see 7.5) is recommended for centralized key
management and rotation.
Implement a password rotation schedule, ideally every 90 days.

## 2.7 Ensure Sensitive Configuration Data Is Encrypted (Manual)

Level: L1

Encrypt all passwords using TDSQL's encryption tools. Ensure the master key used for
encryption is stored separately from the encrypted data and managed by an
independent key management process. Integrating with a KMS is strongly
recommended.
Encryption process overview:
1. Encrypt configuration-file passwords:

```text
# Use crypt_tool or tdsql_encrypt (see section 2.6 for details) /path/to/tdsql/bin/crypt_tool -e "<cluster_master_key>" "<plain_password>"
# Or newer versions:
/path/to/tdsql/bin/tdsql_encrypt -e "<cluster_identify_key>" "<plain_password>"
# Put the resulting ciphertext into the password field of scheduler.xml/oss.json
```

2. Runtime decryption: OSS / Manager automatically decrypt via the internal
encryption client at startup, transparently to the business.
3. Cluster master key: should be fetched dynamically from ZK / KMS to avoid
distributing a plaintext key to all hosts.
4. Strongly recommended: use a KMS (see 7.5) to manage keys so that
encryption keys can be rotated and audited independently.

## 2.8 Ensure the TDSQL Installation Directory Structure Is Well- Organized (Manual)

Level: L1

Install using the standard TDSQL installation procedure via install.sh, which creates
the canonical directory structure.

## 2.9 Ensure a DDL Change Management Process Is Established (Manual)

Level: L2

Establish a DDL change management policy:
Submit all changes as SQL files in the
V[version]_[batch]__[description].sql format
Changes must be idempotent
Require review and approval before deployment
Test in a non-production environment first

## 2.10 Ensure TDSQL Component Versions Are Consistent Across the Cluster (Manual)

Level: L1

Plan and execute a rolling upgrade to ensure version consistency. Follow the TDSQL
upgrade documentation.

## 2.11 Ensure Adequate Disk Space Monitoring Is Configured (Manual)

Level: L1

1. Configure disk alerts at 80% and 90% thresholds.
2. Verify that TDSQL log cleanup is enabled:

```text
<log_clean enable="1" max_save_days="30" max_size="100000000000" hz="12"/> <clear_log enable="on" resv_capacity="20" distance_time="3" />
```

3. Deploy external monitoring (Prometheus, Zabbix) covering all TDSQL partitions.

## 3.1 Ensure Correct Permissions on TDSQL Data Directories (Manual)

Level: L1

```text
chmod 750 /path/to/tdsql/data/
chown tdsql:tdsql /path/to/tdsql/data/
find /data/tdsql/data/ -type d -exec chmod 750 {} \;
find /data/tdsql/data/ -type f -exec chmod 640 {} \;
```

## 3.2 Ensure Correct Permissions on TDSQL Log Directories (Manual)

Level: L1

```text
chmod 750 /path/to/tdsql/log/
chown -R tdsql:tdsql /path/to/tdsql/log/
find /path/to/tdsql/log/ -type f -exec chmod 640 {} \;
find /path/to/tdsql/log/ -type d -exec chmod 750 {} \;
```

## 3.3 Ensure Correct Permissions on TDSQL Configuration Files (Manual)

Level: L1

```text
chmod 750 /path/to/tdsql/conf/
chown tdsql:tdsql /path/to/tdsql/conf/
chmod 640 /path/to/tdsql/conf/*.xml
chmod 640 /path/to/tdsql/conf/*.json
chown tdsql:tdsql /path/to/tdsql/conf/*
```

## 3.4 Ensure Correct Permissions on SSL/TLS Certificate Files (Manual)

Level: L1

```text
# Private keys
chmod 600 /path/to/tdsql/boot/ca.key
chmod 600 /path/to/tdsql/boot/ca-key.pem
chown tdsql:tdsql /path/to/tdsql/boot/ca.key /path/to/tdsql/boot/ca-key.pem
# Certificate files
chmod 644 /path/to/tdsql/boot/ca.crt
chmod 644 /path/to/tdsql/boot/ca-cert.pem
# Instance certificates
find /data/tdsql/ -name '*-key.pem' -exec chmod 600 {} \;
find /data/tdsql/ -name '*-cert.pem' -exec chmod 644 {} \;
```

## 3.5 Ensure Correct Permissions on the TDSQL Binary Directory (Manual)

Level: L1

```text
chmod 750 /path/to/tdsql/bin/
chown root:tdsql /path/to/tdsql/bin/
chmod 750 /path/to/tdsql/bin/*
chown root:tdsql /path/to/tdsql/bin/*
```

## 3.6 Ensure Correct Permissions on the TDSQL Boot Directory (Manual)

Level: L1

```text
chmod 750 /path/to/tdsql/boot/
chown -R tdsql:tdsql /path/to/tdsql/boot/
chmod 600 /path/to/tdsql/boot/ca.key
chmod 600 /path/to/tdsql/boot/ca-key.pem
find /path/to/tdsql/boot/ -name '*.py' -exec chmod 640 {} \;
find /path/to/tdsql/boot/ -name '*.pyc' -exec chmod 640 {} \;
```

## 3.7 Ensure Correct Permissions on Backup Directories (Automated)

Level: L1

```text
chmod 750 /tdsqlbackup/
chown tdsql:tdsql /tdsqlbackup/
chmod 750 /data/home/zkback/
chown tdsql:tdsql /data/home/zkback/
find /tdsqlbackup/ -type f -exec chmod 640 {} \;
find /tdsqlbackup/ -type d -exec chmod 750 {} \;
```

## 3.8 Ensure Correct Permissions on MySQL Tablespace Files (Automated)

Level: L1

```text
find /data/tdsql/data/ -name '*.ibd' -exec chmod 640 {} \;
find /data/tdsql/data/ -name 'ibdata*' -exec chmod 640 {} \;
find /data/tdsql/data/ -name 'ib_logfile*' -exec chmod 640 {} \;
find /data/tdsql/data/ -name '*.ibd' -exec chown mysql:mysql {} \;
```

## 3.9 Ensure Correct Permissions on MySQL Binary Log Files (Automated)

Level: L1

```text
find /data/tdsql/ -name 'binlog.*' -exec chmod 640 {} \;
find /data/tdsql/ -name 'mysql-bin.*' -exec chmod 640 {} \;
find /data/tdsql/ -name 'relay-log.*' -exec chmod 640 {} \;
```

## 3.10 Ensure Correct Permissions on MySQL Slow Query Log Files (Automated)

Level: L1

```text
find /data/tdsql/ -name '*slow*' -exec chmod 640 {} \;
find /data/tdsql/ -name '*slow*' -exec chown mysql:mysql {} \;
```

## 3.11 Ensure Correct Permissions on MySQL Error Log Files (Automated)

Level: L1

```text
find /data/tdsql/ -name '*error*' -name '*.log' -exec chmod 640 {} \;
find /data/tdsql/ -name '*error*' -name '*.log' -exec chown mysql:mysql {} \;
```

## 3.12 Ensure Correct Permissions on Audit Log Files (Automated)

Level: L2

```text
find /data/tdsql/ -name '*audit*' -exec chmod 640 {} \;
find /data/tdsql/ -name '*audit*' -exec chown mysql:mysql {} \;
```

## 3.13 Ensure Build and Deployment Artifacts Are Removed from Production (Manual)

Level: L1

```text
rm -rf /path/to/tdsql/build/
rm -rf /path/to/tdsql/src/
rm -rf /path/to/tdsql/.git/
rm -f /path/to/tdsql/CMakeLists.txt
rm -f /path/to/tdsql/Makefile
```

## 3.14 Ensure Correct Permissions on the Temporary File Directory (Automated)

Level: L1

Create a dedicated directory on an approved filesystem:

```text
install -d -m 0700 -o tdsql -g users /data/tdsql_tmp
```

Set tmpdir through the TDSQL custom parameter template or the instance's persistent
MySQL configuration:

```text
[mysqld]
tmpdir=/data/tdsql_tmp
```

Apply the configuration using the TDSQL management platform's controlled rolling-
restart procedure. Verify the effective value after restart.

## 4.1 Ensure `local_infile` Is Disabled (Automated)

Level: L1

Modify the parameter in the TDSQL management platform (OSS):
1. Set the instance parameter local_infile = OFF via the OSS interface.
2. This parameter takes effect without a restart (need_restart=0).
Or directly on the MySQL instance:

```text
SET GLOBAL local_infile = OFF;
```

## 4.2 Ensure `sql_mode` Contains `STRICT_ALL_TABLES` (Automated)

Level: L2

Modify the sql_mode parameter via the OSS management platform, adding
STRICT_ALL_TABLES to the existing value:

```text
SET GLOBAL sql_mode = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION,STRICT_ALL_TABLES';
```

## 4.3 Ensure `secure_file_priv` Is Correctly Configured (Automated)

Level: L1

This parameter must be configured in my.cnf and takes effect after a restart:

```text
[mysqld]
secure_file_priv = /data/tdsql/secure/
```

If file import/export is not needed, set it to NULL to disable it entirely:

```text
[mysqld]
secure_file_priv = NULL
```

## 4.4 Ensure `skip-grant-tables` Is Disabled (Automated)

Level: L1

Remove the skip-grant-tables configuration from my.cnf and restart the MySQL
instance.

## 4.5 Ensure Symbolic Links Are Disabled (Automated)

Level: L1

Ensure the following is configured in my.cnf:

```text
[mysqld]
skip-symbolic-links = 1
```

## 4.6 Ensure the `daemon_memcached` Plugin Is Disabled (Automated)

Level: L1

Uninstall the plugin:

```text
UNINSTALL PLUGIN daemon_memcached;
```

## 4.7 Ensure `default_password_lifetime` Is Reasonably Set (Automated)

Level: L1

```text
SET GLOBAL default_password_lifetime = 90;
```

Or modify the instance parameter via the OSS management platform.
The TDSQL Manager layer supports setting an independent password expiration when
creating users (PASSWORD EXPIRE INTERVAL N DAY), allowing per-user control.

## 4.8 Ensure High-Risk Parameters Cannot Be Arbitrarily Modified via `SET GLOBAL` (Manual)

Level: L2

1. Allow only TDSQL system accounts (tdsqlsys_*) to hold the SUPER privilege.
2. Have business accounts modify parameters uniformly through the OSS
management interface.
3. Enable audit logging of SET GLOBAL operations.

## 4.9 Ensure Gateway-Layer Secure SQL Protection Is Enabled (Automated)

Level: L1

Modify the Gateway parameters via the OSS management platform:
Parameter Recomm Description
ended
1 Reject DELETE/UPDATE without
gateway.security.reject.
WHERE
nowhere
1 Reject CREATE TABLE without a
gateway.security.reject.
primary key
nopk
1 Restrict object names to
gateway.security.name.re
alphanumerics and underscore
strict
1 Intercept unsafe system functions
gateway.security.unsafe_
sysfunc.openflag
\>0 Set a reasonable connection limit
gateway.security.conn.co
nn_limit

## 4.10 Ensure `binlog_format` Is Set to `ROW` (Automated)

Level: L1

Modify the parameter via the OSS management platform (no restart required):

```text
SET GLOBAL binlog_format = 'ROW';
```

Note: TDSQL DDL operations (func_ddljobs.cpp) temporarily switch
binlog_format to STATEMENT for DDL synchronization; this is internal
system behavior and is restored after the operation completes.

## 4.11 Ensure the TXSQL SQL Firewall Is Enabled (Manual)

Level: L2

Configuring rules through the OSS management interface is recommended (OSS
validates rule legality before pushing). If executing SQL directly as an administrator, the
rule syntax of the txsql_sql_filter variable is:

```text
-- Enable the SQL firewall
SET GLOBAL txsql_sql_filter_enable = ON;
-- Add a rule: '+<SQL type>,<expire time>,<max concurrent connections>,<keywords>' --   SQL type  ∈ {SELECT,UPDATE,DELETE,INSERT,REPLACE}
--   max concurrent connections = -1 means pure interception (DENY, no throttling); > 0 means throttle threshold (THROTTLE)
-- Example: intercept DELETE against sensitive_table (pure DENY)
SET GLOBAL txsql_sql_filter = '+DELETE,0,-1,sensitive_table';
-- Example: limit SELECT concurrency against big_table to 10 (THROTTLE)
SET GLOBAL txsql_sql_filter = '+SELECT,0,10,big_table';
-- Delete a specific rule (by item_id)
SET GLOBAL txsql_sql_filter = '-<item_id>';
-- Reset all rules
SET GLOBAL txsql_sql_filter = 'reset_all';
```

Rule fields are comma-separated. The item_id is assigned by the kernel at
creation time and can be viewed in the ITEM_ID field of
information_schema.txsql_sql_filter_info before being used for
deletion.

## 4.12 Ensure Connection-Control Failed-Login Delay Is Enabled (Automated)

Level: L1

```text
-- Install the plugin (if not enabled)
INSTALL PLUGIN CONNECTION_CONTROL SONAME 'connection_control.so';
INSTALL PLUGIN CONNECTION_CONTROL_FAILED_LOGIN_ATTEMPTS SONAME 'connection_control.so';
-- Configure the threshold: start delaying after 5 consecutive failures, up to a 5-minute delay
SET GLOBAL connection_control_failed_connections_threshold = 5;
SET GLOBAL connection_control_min_connection_delay = 1000;       -- 1s
SET GLOBAL connection_control_max_connection_delay = 300000;     -- 5min
```

## 4.13 Ensure the TXSQL Recycle Bin Is Enabled (Automated)

Level: L2

```text
-- Enable the recycle bin, retaining for 7 days (default 604800 seconds), with the scheduler checking every minute
SET GLOBAL txsql_recycle_bin_enabled = ON;
SET GLOBAL txsql_recycle_bin_retention = 604800;
SET GLOBAL txsql_recycle_scheduler_interval = 60;
```

To recover an accidentally dropped table: within the retention period, dropped tables are
moved into the internal recycle bin schema __txsql_recycle_bin__ (where the soft-
deleted objects can be viewed), and can then be restored to the original schema
following the recovery procedure provided by the TXSQL kernel. Refer to the official
documentation of the deployed TXSQL kernel version for the exact view/restore
commands.

## 4.14 Ensure Primary Keys Are Enforced and MyISAM Engine Is Prohibited (Automated)

Level: L1

```text
SET GLOBAL sql_require_primary_key = ON;
SET GLOBAL reject_table_no_pk = ON;
SET GLOBAL reject_create_table_myisam = ON;
-- Add an implicit primary key to existing tables without one
ALTER TABLE missing_pk_table ADD COLUMN id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY FIRST;
-- Migrate existing MyISAM tables to InnoDB
ALTER TABLE myisam_table ENGINE = InnoDB;
```

## 5.1 Ensure No Anonymous Accounts Exist (Automated)

Level: L1

Remove all anonymous accounts:

```text
DROP USER ''@'localhost';
DROP USER ''@'%';
```

## 5.2 Ensure the `root` Account Is Disabled or Hardened (Manual)

Level: L1

1. Ensure the OSS configuration db_user_root.forbidden = true (the
TDSQL default).
2. If a root account exists, lock it:

```text
ALTER USER 'root'@'localhost' ACCOUNT LOCK;
```

3. Or change the root password to a strong random value and store it only in a
secure password management system.

## 5.3 Ensure System Account Privileges Are Minimized (Manual)

Level: L1

Adjust system account privileges through the TDSQL Manager to ensure each account
holds only the necessary privileges.
Note: Modifying system account privileges may affect normal operation of
TDSQL components; test thoroughly before making changes.

## 5.4 Ensure No High-Privilege Accounts Use Wildcard Hostnames (Automated)

Level: L1

Specify a concrete IP address or subnet for high-privilege accounts:

```text
RENAME USER 'admin'@'%' TO 'admin'@'10.0.0.%';
```

## 5.5 Ensure No Excessive `SUPER` Privilege Grants (Manual)

Level: L1

Revoke the SUPER privilege from unnecessary users:

```text
REVOKE SUPER ON *.* FROM 'username'@'host';
```

In MySQL 8.0, use fine-grained dynamic privileges (such as
SYSTEM_VARIABLES_ADMIN, CONNECTION_ADMIN) instead of SUPER.

## 5.6 Ensure No Excessive `FILE` Privilege Grants (Manual)

Level: L1

```text
REVOKE FILE ON *.* FROM 'username'@'host';
```

## 5.7 Ensure No Excessive `PROCESS` Privilege Grants (Manual)

Level: L2

```text
REVOKE PROCESS ON *.* FROM 'username'@'host';
```

## 5.8 Ensure Authentication Is Enabled on the OSS Management Platform (Automated)

Level: L1

Modify the oss_auth configuration in scheduler.xml:

```text
<oss_auth enable="1" ... pwd_strength="2" expire_hours="24" enable_token_renewal="1" />
```

## 5.9 Ensure the OSS Super User Password Has Been Changed (Manual)

Level: L1

1. Change the super user password to a strong random value (16+ characters
including uppercase, lowercase, digits, and special characters) and store it
encrypted with the cluster master key.
2. Enable automatic password rotation (rotation="1").
3. Restrict the super user's source IP (set the host field to a specific IP range,
avoiding %).

## 5.10 Ensure the OSS API Allowlist Is Configured (Manual)

Level: L2

Configure the allowlist IP list (allowing only the management/operations subnets):

```text
<whitelist ip="10.0.1.0/24;10.0.2.100" .../>
```

## 5.11 Ensure TXSQL System User Hiding and Anti-Forgery Is Enabled (Manual)

Level: L1

These protections are enabled by default out of the box in TDSQL. If system users are
visible or can be created, the cluster is not running the TXSQL kernel or has been
replaced with stock MySQL, and must be upgraded to the TXSQL kernel.
tdsql_system_user_prefix is a SET-type variable with values tdsqlsys (TDSQL
2.0 prefix) and tdsql3_sys (TDSQL 3.0 prefix), which can be selected individually or
combined:

```text
-- Protect both the 2.0 and 3.0 system user prefixes
SET GLOBAL tdsql_system_user_prefix = 'tdsqlsys,tdsql3_sys';
```

## 5.12 Ensure the Callable Scope of OSS Sensitive Interfaces Is Restricted (Manual)

Level: L1

Extend the sensitive interface list in oss.json:

```text
{
    "name": "interface_mask",
    "value": "TDSQL.AddUser,TDSQL.ListUser,TDSQL.AddMultiUser,TDSQL.RegisterOssUser,TDSQL.ModifyOssUser,TDSQL.ResetPwd,TDSQL.GetKmsConfig,TDSQL.CreateKmsConfig,TDSQL.ReplaceIp,TDSQL.ForceSwitchInstance,TDSQL.DeleteInstance"
}
```

Add denylist interfaces in scheduler.xml (callable by no one):

```text
<deny_interfacename name="TDSQL.ReplaceIp"/>
<deny_interfacename name="TDSQL.ForceDelInstance"/>
```

## 6.1 Ensure TXSQL Auditing Is Enabled on All Data Nodes (Manual)

Level: L1

Use a TDSQL custom parameter template to set the following value and associate the
template with every target instance:

```text
SET GLOBAL audit_txsql_audit_mode = 'ALL';
SET GLOBAL audit_txsql_filter_db = '';
SET GLOBAL audit_txsql_filter_ip = '';
SET GLOBAL audit_txsql_filter_user = '';
```

Verify the runtime value and generated audit file on every shard after the configuration
is applied. The TDSQL management platform can distribute the parameter template to
all primary and replica data nodes.

## 6.2 Ensure Audit and Gateway Log Limits Preserve Complete Statements (Manual)

Level: L2

Set the data-node limit through the instance parameter configuration:

```text
SET GLOBAL audit_txsql_truncate_length = 4096;
```

Set gateway.log.interface.sql_size to the same or a larger value through the
compute-node settings, then validate the complete record at the configured Kafka,
Elasticsearch, DBbrain, or SIEM destination.

## 6.3 Ensure `log_error_verbosity` Is Reasonably Set (Automated)

Level: L1

```text
SET GLOBAL log_error_verbosity = 3;
```

For TDSQL SQLEngine (the proxy layer), the default is already 3
(conf/sqlengine.xml).

## 6.4 Ensure `log_raw` Is Disabled (Automated)

Level: L1

Ensure the following in my.cnf:

```text
[mysqld]
log_raw = OFF
```

## 6.5 Ensure the Slow Query Log Is Enabled (Automated)

Level: L1

```text
SET GLOBAL slow_query_log = ON;
SET GLOBAL long_query_time = 2;
```

## 6.6 Ensure OSS Management Operations Are Audited (Manual)

Level: L1

Configure or repair the OSS audit database through the supported TDSQL management
procedure. Verify that write-type operations generate records, protect the audit-
database credentials as described in 2.7, and include OSS records in the centralized
collection defined in 6.8.

## 6.7 Ensure a Reasonable Log Retention Policy (Manual)

Level: L1

Adjust the retention parameters according to compliance requirements (typically at least
90 days; the finance industry may require 180 days or more). Recommendations:
1. Increase max_save_days to meet compliance requirements.
2. Forward logs to a centralized log platform (SIEM), keeping only recent logs
locally.
3. Ensure sufficient disk space to support the retention requirement.

## 6.8 Ensure Centralized Audit Log Collection Is Configured (Manual)

Level: L1

In the TDSQL management platform, open the instance's Filebeat audit-log settings and
enable the required compute-node, data-node, and Agent log inputs. Configure an
approved Kafka or Elasticsearch destination and use consistent topics and partition
rules for equivalent logs across instances.
Where DBbrain high-level analysis is licensed, Kafka output may be connected to
DBbrain for full-link analysis. DBbrain is optional; an equivalent centralized SIEM
satisfies this recommendation.
After configuration, generate controlled test events for each source and verify their
receipt before relying on local log cleanup.

## 6.9 Ensure Audit Logs Are Written in Append Mode and Protected from Overwrite (Manual)

Level: L1

Configure append mode on all data nodes:

```text
SET GLOBAL audit_txsql_rotate_write_log = OFF;
```

Persist the value through the TDSQL parameter template. Configure disk-capacity
alerts, centralized forwarding, and a retention process that deletes local files only after
successful delivery and retention of the authoritative central copy.

## 6.10 Ensure Sensitive OSS Query Interfaces Are Audited (Manual)

Level: L2

Enable full query auditing or configure the reviewed sensitive-interface set through the
supported OSS configuration mechanism. Representative interfaces include
TDSQL.ListUser, TDSQL.GetSetInfo, TDSQL.GetKmsConfig,
TDSQL.GetClusterName, and TDSQL.GetOssUsers; derive the authoritative list
from the deployed version and data-classification requirements.

## 7.1 Ensure the Default Authentication Plugin Is `caching_sha2_password` (Automated)

Level: L1

Modify the authentication plugin configuration in manager.json:

```text
{
    "name": "user_auth_plugin",
    "value": "caching_sha2_password"
}
```

Note: Switching the authentication plugin requires that client drivers support
caching_sha2_password. Older MySQL clients and drivers may not.

## 7.2 Ensure the TDSQL Password Complexity Policy Is Enabled (Manual)

Level: L1

Configure the required password strength in the TDSQL management platform and use
the platform to rotate non-compliant credentials. Do not install or rely on the upstream
validate_password component unless Tencent confirms support for the exact
TXSQL version and deployment mode.

## 7.3 Ensure a Password Expiration Policy Is Configured (Automated)

Level: L1

Set the global password expiration (in days):

```text
SET GLOBAL default_password_lifetime = 90;
```

Or for a specific user:

```text
ALTER USER 'username'@'host' PASSWORD EXPIRE INTERVAL 90 DAY;
```

The TDSQL Manager supports setting the password expiration via the m_expiretime
parameter when creating users.

## 7.4 Ensure an Account Locking Policy Is Configured (Automated)

Level: L1

Set a locking policy when creating or modifying a user:

```text
ALTER USER 'username'@'host'
  FAILED_LOGIN_ATTEMPTS 5
  PASSWORD_LOCK_TIME 1;
```

Enable SQLEngine's per-IP locking:

```text
SET GLOBAL tdsql_user_lock_by_ip = ON;
```

SQLEngine's tdsql_user_lock_by_ip feature tracks failed login counts
and locks per source IP, providing finer control than MySQL's native per-
account locking.

## 7.5 Ensure Credentials Are Stored Encrypted (Manual)

Level: L1

1. TDSQL provides an AES encryption tool that encrypts all passwords with the
cluster master key:
Passwords are stored in encrypted form in ZooKeeper.
Password fields in configuration files should be filled in after processing
with the encryption tool.
2. The cluster master key should be generated independently for each cluster via
the deployment-side key injection process and provided at runtime via an
environment variable or KMS; the sample key from the installation media
must not be used.
3. Integrating with a KMS (see 7.5) is recommended for key rotation, access
auditing, and least privilege.

## 7.6 Ensure Password Reuse Restrictions Are Configured (Automated)

Level: L2

```text
SET GLOBAL password_history = 5;
SET GLOBAL password_reuse_interval = 365;
```

Or for a specific user:

```text
ALTER USER 'username'@'host' PASSWORD HISTORY 5 PASSWORD REUSE INTERVAL 365 DAY;
```

## 8.1 Ensure KMS Is Deployed and Instance Data Encryption Is Enabled (Manual)

Level: L2

1. Deploy KMS with the TDSQL one-click package and supported
playbooks/tdsql_kms.yml procedure.
2. Create a dedicated KMS business account and obtain its SecretId and
SecretKey.
3. Add the KMS endpoint and credentials in Cluster Management → KMS
Configuration; use an HA VIP in production.
4. Enable Data Encryption in the target instance's basic information.
5. Validate encrypted-table creation as described in 8.2.

## 8.2 Ensure InnoDB Tablespace Encryption Is Enabled for Sensitive Tables (Manual)

Level: L2

Ensure 8.1 is satisfied, then create or alter each sensitive table through the approved
change process:

```text
CREATE TABLE schema_name.sensitive_table (...) ENCRYPTION='Y';
ALTER TABLE schema_name.existing_sensitive_table ENCRYPTION='Y';
```

Set innodb_encryption_algorithm to AES through Instance Management →
Parameter Configuration → Parameter Settings when required.

## 8.3 Ensure Binary Log Encryption Is Enabled (Automated)

Level: L2

1. Ensure KMS is deployed, configured, and instance Data Encryption is enabled
as described in 8.1.
2. Enable binlog encryption:

```text
SET GLOBAL binlog_encryption = ON;
```

3. Persist in configuration:

```text
[mysqld]
binlog_encryption = ON
```

4. Verify:

```text
SHOW BINARY LOGS;
-- New binlog files should show Encrypted = Yes
```

## 8.4 Ensure Encryption Key Rotation Is Configured (Automated)

Level: L2

1. Perform immediate key rotation:

```text
ALTER INSTANCE ROTATE INNODB MASTER KEY;
```

2. Verify rotation success:

```text
SHOW GLOBAL STATUS LIKE 'Innodb_encryption_master_key_id';
-- The key ID should increment after rotation
```

3. Establish a periodic rotation schedule (recommended: every 90-365 days) via
operational procedures or automation.

## 9.1 Ensure SSL/TLS Is Enabled on MySQL Instances (Automated)

Level: L1

1. Ensure SSL certificate files are correctly deployed (see section 3.4).
2. Configure MySQL to enable SSL:

```text
[mysqld]
ssl-ca = /data/tdsql/etc/ca-cert.pem
ssl-cert = /data/tdsql/etc/server-cert.pem
ssl-key = /data/tdsql/etc/server-key.pem
require_secure_transport = ON
```

## 9.2 Ensure SQLEngine-to-Data-Node Communication Is Encrypted (Automated)

Level: L1

Enable three-tier SSL linkage via the OSS SSL centralized-enablement interface:
1. Client → SQLEngine (CN): tdsql_enable_ssl = ON
2. SQLEngine → DataNode (DN): tdsql_conn_datanode_ssl_mode =
VERIFY_CA
3. DN → DN (replication link): configure SSL via CHANGE MASTER
Note: TDSQL's SSL modification task links automatically—enabling
CN→DN SSL automatically enables Client→CN SSL.

## 9.3 Ensure the Gateway Has SSL Enabled (Automated)

Level: L1

Modify the Gateway parameter via the OSS management platform:

```text
{
    "Name": "gateway.mode.ssl.open",
    "value": "2"
}
```

## 9.4 Ensure Connection Timeout Parameters Are Reasonable (Automated)

Level: L1

```text
SET GLOBAL wait_timeout = 600;
SET GLOBAL interactive_timeout = 600;
```

## 9.5 Ensure `max_connections` Is Capacity-Planned and Monitored (Manual)

Level: L1

Calculate the approved limit from workload and memory evidence, coordinate
application pool limits, and persist it through a TDSQL custom parameter template. Do
not apply a generic value such as 2048 without capacity testing.

## 9.6 Ensure `max_connect_errors` Is Reasonably Set (Automated)

Level: L2

```text
SET GLOBAL max_connect_errors = 100;
```

Unblock a host that has already been blocked:

```text
FLUSH HOSTS;
```

## 10.1 Ensure SSL Is Enabled on the Replication Link (Automated)

Level: L1

Configure replication SSL uniformly via the TDSQL management platform (see the inter-
component SSL configuration in section 9.2).
Manual configuration:

```text
STOP REPLICA;
CHANGE REPLICATION SOURCE TO
  SOURCE_SSL = 1,
  SOURCE_SSL_CA = '/data/tdsql/etc/ca-cert.pem',
  SOURCE_SSL_CERT = '/data/tdsql/etc/client-cert.pem',
  SOURCE_SSL_KEY = '/data/tdsql/etc/client-key.pem';
START REPLICA;
```

## 10.2 Ensure the Replication User Has Minimal Privileges (Automated)

Level: L1

```text
REVOKE ALL PRIVILEGES ON *.* FROM 'tdsqlsys_repl'@'%';
GRANT REPLICATION SLAVE, REPLICATION CLIENT ON *.* TO 'tdsqlsys_repl'@'%';
FLUSH PRIVILEGES;
```

Note: Evaluate the impact on TDSQL management operations before
modifying system account privileges.

## 10.3 Ensure Strong Synchronous Replication Is Used (Automated)

Level: L1

Modify the parameter via the OSS management platform:

```text
SET GLOBAL sqlasyn = ON;
```

## 11.1 Ensure ZooKeeper ACLs Are Enabled (Automated)

Level: L1

1. Modify scheduler.xml to enable secure ACLs:

```text
<zookeeper ... safeacl="1" .../>
```

2. TDSQL uses digest authentication; the ACL ID consists of a strong random
credential generated by the deployment side (see Recommendation 10.2).
3. All components authenticate via a unified digest mechanism when connecting
to ZooKeeper.
Note: Enabling ACLs requires migrating the ACLs of existing ZK nodes;
perform this during a maintenance window.

## 11.2 Ensure ZooKeeper Authentication Credentials Have Been Changed (Manual)

Level: L1

1. Generate a new strong random password (≥ 16 characters including uppercase,
lowercase, digits, and special characters).
2. Batch-update the ZK authentication configuration of all TDSQL components
(OSS, Manager, Scheduler, Keeper, Agent, Proxy) via the deployment tool.
3. Re-setAcl existing ZNodes to apply the new credentials.
4. Enable ACL mode (see Recommendation 10.1).
Note: This operation requires updating all components simultaneously; use
the batch operation capability of the TDSQL management platform during a
maintenance window.

## 11.3 Ensure the Distributed Transaction Mode Is Securely Configured (Automated)

Level: L1

Modify the SQLEngine parameter via the OSS management platform:

```text
{
    "Name": "tdsql_transaction_mode",
    "value": "XA_TRANSACTION"
}
```

## 11.4 Ensure Cross-Shard Operations Are Appropriately Controlled (Manual)

Level: L2

Configure the allowed operation types according to business needs, minimizing cross-
shard write operations:
If the business does not require cross-shard writes, set it to READ.
If cross-shard writes are required, keep the default READ,WRITE.

## 11.5 Ensure Gateway Connection Limits Are Configured (Automated)

Level: L1

Set a reasonable connection limit according to the instance specification and business
needs:

```text
{
    "Name": "gateway.security.conn.conn_limit",
    "value": "5000"
}
```

## 11.6 Ensure the Gateway Unsafe-Function Denylist Is Configured (Manual)

Level: L2

Ensure unsafe function interception is enabled and extend the denylist as needed:

```text
{
    "Name": "gateway.security.unsafe_sysfunc.openflag",
    "value": "1"
}
```

## 12.1 Ensure OC Tool Credentials Are Changed and Use a Least- Privilege Account (Manual)

Level: L1

1. Create a dedicated least-privilege operations account (non-root) on all TDSQL
nodes.
2. Configure sudoers to grant only the necessary privileged commands.
3. Set a strong random password and store it encrypted.
4. Update the scheduler.xml configuration:

```text
<oc_tool ... user="tdsql_oc" password="<encrypted_strong_password>" .../>
```

## 12.2 Ensure Manager Database Credentials Are Encrypted (Manual)

Level: L1

Encrypt the password using the TDSQL encryption tool:

```text
# Encrypt with the cluster master key (see section 2.6 for tool details) /path/to/tdsql/bin/crypt_tool -e "<cluster_master_key>" "<plain_password>"
# Put the resulting ciphertext into the manager_db.password field of scheduler.xml
```

## 12.3 Ensure OSS Sensitive Information Masking Is Enabled (Automated)

Level: L1

Ensure the property_mask list in oss.json includes all sensitive fields. Extend the
list as needed:

```text
{
    "name": "property_mask",
    "value": "pwd,password,secretid,secretkey,token,secret_id,secret_key,ca_cert,server_cert,server_key,client_cert,client_key,keyring_kms_config"
}
```

## 12.4 Ensure the Alerting Mechanism Is Enabled and Configured (Manual)

Level: L1

1. Configure alert recipients and channels.
2. Ensure all Critical-level alerts are enabled.
3. Configure alert aggregation and escalation policies.

## 12.5 Ensure the Health Check Interval Is Reasonable (Automated)

Level: L1

Adjust the health check interval according to SLA requirements:
Parameter Defau Recommend Description
lt ed
300s 60-120s Lower the interval to speed up fault
check_interv
detection
al
150s 60-120s Lower the Proxy hang determination
proxy_hang_t
time
ime
200s 60-120s Lower the OC hang determination
oc_hang_time
time

## 12.6 Ensure Temporary System Account Passwords Are Cleaned Up (Automated)

Level: L1

1. Delete any leftover temporary accounts:

```text
DROP USER IF EXISTS 'tdsqlsys_auth_tmp'@'%';
```

2. Perform periodic temporary-account cleanup inspections.

## 12.7 Ensure ZooKeeper Orphan Node Cleanup Is Configured (Manual)

Level: L1

```text
<!-- Enable orphan node cleanup (retain 15 days) -->
<clear_zknode value="15"/>
<!-- Enable alert node cleanup (24-hour expiration, checked hourly) --> <alarm_zknode open_clear="1" expire_time="86400" check_interval="3600"/>
```

## 12.8 Ensure OSS Super User Password Auto-Rotation Is Enabled (Manual)

Level: L2

```text
<super_user username="osssuper" pwd="<encrypted_strong_password>" host="10.0.0.0/8" rotation="1"/>
```

## 12.9 Ensure Access to KMS Configuration Interfaces Is Restricted (Manual)

Level: L1

```text
{
    "name": "interface_mask",
    "value": "...,TDSQL.GetKmsConfig,TDSQL.CreateKmsConfig"
},
{
    "name": "property_mask",
    "value": "pwd,password,secretid,secretkey,token,secret_id,secret_key,ca_cert,server_cert,server_key,client_cert,client_key,keyring_kms_config"
}
```

## 12.10 Ensure OSS Interface Signature Authentication Is Hardened (Manual)

Level: L1

```text
<whitelist
  ip="10.0.1.0/24;10.0.2.100"
  user_password="cam_gw,<encrypted_token>;monitor_svc,<encrypted_token>;@osssuper,<encrypted_token>"
/>
```

For each upstream system:
Must have an independent caller.
The password is encrypted via crypt_tool -e or tdsql_encrypt -e (see
section 2.6).
An IP allowlist restricts source addresses.
Credentials are rotated periodically (consistent with the 11.8 OSS super user
rotation policy).

## 12.11 Ensure Manager Resource Monitoring Thresholds Are Configured (Manual)

Level: L2

```text
<monitor>
  <myisam open="1" interval="3600"/>
  <long_trx open="1" interval="60"/>
  <no_primarykey open="1" interval="3600"/>
  <checkdisk open="1" interval="10"/>
  <checklog open="1" interval="60"/>
</monitor>
<HeartBeat>
  <Other switch="1" interval="3">
    <binlog_checksum open="1" err_count="-1" err_time="10"/>
  </Other>
</HeartBeat>
```
