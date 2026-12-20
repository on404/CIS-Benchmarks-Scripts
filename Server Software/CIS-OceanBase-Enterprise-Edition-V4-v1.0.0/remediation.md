# Remediation steps - CIS OceanBase Enterprise Edition V4 Benchmark v1.0.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 Place Databases on Non-System Partitions (Manual)

Level: L1

Perform the following steps to remediate this setting for the datadir:
1. Backup the database.
2. Choose a non-system partition new location for OceanBase data files.
3. Stop observer using a command like: pkill -9 observer.
4. Copy the data using a command like: cp -rp \<datadir\> \<new location\>.
5. Delete datadir and create a symlink instead to point to the new location using a
command like: ln -s \<new location\> \<datadir\>
6. Restart observer.

## 1.2 Ensure the Partition Size for Log Files is Large Enough (Manual)

Level: L1

Assume the disk used for the log partition is large enough. Then perform the following
steps to remediate this setting for the log directory:
1. Backup the database.
2. Stop observer using a command like: pkill -9 observer.
3. Dismount the log partition usming command like: umount /data/log1.
4. Resize the log partition and the filesystem.
5. Mount the log partition to the original directory: mount \<partition\>
/data/log1.
6. Restart observer.
7. Connect to the OceanBase database as an administrative user and increase the
log_disk_size parameter to satisfy the 3-4 times memory requirement. For
example, if the observer's available memory is 20G and the new partition size is
sufficient (e.g., \> 60G), set the log_disk_size to 60G (3 times the memory).

```text
ALTER SYSTEM SET log_disk_size = '60G';
```

## 1.3 Ensure 'data_dir' Has Appropriate Permissions (Manual)

Level: L1

To remediate incorrect permissions or ownership on the OceanBase data directory:
1. Confirm the current permissions and ownership:

```text
ls -ld /data/1
```

2. Set the correct ownership to the admin user and group:

```text
sudo chown admin:admin /data/1
```

3. Restrict permissions to owner read/write/execute and group read/execute only:

```text
sudo chmod 750 /data/1
```

4. Verify the change:

```text
ls -ld /data/1
```

Expected output:

```text
drwxr-x--- 10 admin admin 4096 Jan 1 10:00 /data/1
```

## 1.4 Use Dedicated Least Privileged Account for OceanBase Daemon/Service (Manual)

Level: L1

To ensure OceanBase runs under a dedicated service account:
1. Create a dedicated user (skip this step if using the default admin user, provided it
is not shared):

```text
sudo useradd -r /sbin/nologin -c "OceanBase Service Account" obuser
```

2. Identify all OceanBase-related paths, including:
• Installation directory (e.g., /home/admin/oceanbase)
• Data directory (data_dir, e.g., /data/1)
• Log directories (e.g., /data/log1)
3. Stop observer using a command like:

```text
pkill -9 observer.
```

4. Copy the OceanBase installation directory to the dedicated user's home
directory:

```text
sudo cp -a /home/admin/oceanbase /home/obuser/
```

5. Change ownership of all relevant directories to the dedicated user:

```text
sudo chown -R obuser:obuser /data/1 /data/log1 /home/obuser/oceanbase
```

6. Restart observer.
7. Verify:

```text
ps -eo user,comm | grep observer
```

Confirm the process runs as obuser (or admin) and not root.
8. Test database connectivity and basic operations to ensure functionality is
unaffected.

## 2.1 Ensure the Appropriate Version for OceanBase Software Is Installed (Manual)

Level: L1

Perform the following steps for remediation:
1. Identify the target version:
• Check the Release Notes to find the latest LTS (Long Term Support) version or
the latest compatible patch version.
2. Download and apply the upgrade:
• Download the installation package for the target version.
• Upgrade the observer using the OceanBase Control Platform (OCP) or your
standard upgrade procedure.

## 2.2 Use OceanBase Official Signed Installation Packages (Manual)

Level: L1

Ensure that all OceanBase installation packages used in production environments are
obtained directly from official OceanBase distribution channels and bear valid digital
signatures issued by OceanBase. Coordinate with authorized OceanBase support or
delivery personnel to confirm the authenticity and integrity of software packages prior to
deployment. Under no circumstances should unsigned, modified, or third-party
redistributed packages be deployed in production systems.

## 3.1.1 Backup Strategy in Place (Manual)

Level: L1

Establish a formal backup strategy aligned with business continuity requirements:
• Define backup scope (which tenants/databases), frequency, retention period, and
storage location.
• If using OCP, configure automated backup policies through the platform’s backup
management interface.
• If not using OCP, implement and document a repeatable backup procedure using
supported OceanBase tools, and schedule it via cron or orchestration systems.
• Regularly test backup restoration in a non-production environment to validate
recoverability.
Note: Backups should be stored securely, preferably on separate storage systems or
offsite, to protect against site-wide failures.

## 3.1.2 Enable Automatic Major Compaction before Backup (Manual)

Level: L1

Ensure that automatic major compaction is enabled for all tenants that are configured
for backup:
• When using OceanBase Cloud Platform (OCP), update the tenant’s backup
policy to include automatic major compaction as a prerequisite step.
• In environments managed without OCP, work with database administrators to
configure the system to trigger major compaction automatically prior to backup
execution, in accordance with OceanBase best practices.
• Document this configuration in the organization’s operational procedures and
validate that subsequent backup jobs complete successfully.

## 3.1.3 Configure Alert Threshold for Unexpected Backup Events (Manual)

Level: L1

Configure or adjust backup alert thresholds to ensure timely notification of failures:
• In OceanBase Cloud Platform (OCP), update the tenant’s backup strategy to
define appropriate alert thresholds based on observed backup behavior and
business requirements.
o For Data Backup Timeout, set the threshold to a value greater than the
typical completion time of recent successful backups (e.g., 1.5× average
duration).
o For Log Backup Delay, consider log generation rate and network/storage
performance when setting the threshold.
o For Consecutive Days Without Successful Backup, ensure the alert period
is no longer than the backup scheduling interval (e.g., if backups run daily,
the alert should trigger within 1–2 days of failure).
• Document the rationale for selected thresholds in operational runbooks or
change records.
• Validate that alerts are delivered to the appropriate monitoring or incident
management system.

## 3.1.4 Point-in-Time Recovery (Manual)

Level: L1

Enable clog backup and establish a recovery validation process:
• In OceanBase Cloud Platform (OCP), modify the tenant’s backup policy to
enable the Log Backup feature. Ensure the log backup destination is reliable and
monitored.
• Develop a formal point-in-time recovery procedure that outlines how to restore
from a full backup and replay clogs to a specified timestamp.
• Conduct periodic recovery drills (e.g., quarterly or annually) to validate that PITR
works as expected and meets business continuity requirements.
• Document the procedure, test results, and any lessons learned in the
organization’s operational knowledge base.

## 3.1.5 Verify Backups are Good (Manual)

Level: L1

Establish a formal backup validation program:
• Implement regular recovery sampling tasks via OceanBase Cloud Platform
(OCP), scheduled at intervals aligned with business risk (e.g., quarterly for critical
systems).
• Ensure each test includes:
o Restoration of a representative tenant or dataset;
o Verification of data completeness and consistency;
o Validation that applications can operate correctly on the restored data.
• Document test results, including success/failure status, issues encountered, and
remediation actions.
• Retain validation records for audit and continuous improvement purposes.

## 3.2.1 Limit Accepted Transport Layer Security (TLS) Versions (Manual)

Level: L1

Set the system parameter to require TLSv1.2 or higher:

```text
ALTER SYSTEM SET sql_protocol_min_tls_version = 'TLSv1.2';
```

## 3.2.2 Only Approved Servers can Access (Manual)

Level: L1

Configure a restrictive allowlist of approved clients:
1. Identify all legitimate hosts that require SSL/TLS connectivity to the OceanBase
cluster (e.g., application servers, OCP nodes, backup servers).
2. Set the parameter using the following SQL statement, replacing
\<approved_ips\> with a comma-separated list of trusted IPs:

```text
ALTER SYSTEM SET _ob_ssl_invited_nodes='<ips_list_in_cluster>';
```

3. Verify the change by re-running the audit query and confirming that only intended
IPs are listed.
4. Test connectivity from approved and unapproved hosts to validate enforcement.

## 3.2.3 Limit Accepted TLS Versions (Automated)

Level: L2

Currently, OceanBase supports TLSv1.2 and TLSv1.3. After specifying the TLS version,
if a connection uses SSL encryption, it will use the specified version or a higher
supported version. Example setting the minimum version to TLSv1.2:

```text
ALTER SYSTEM SET sql_protocol_min_tls_version = 'TLSv1.2';
```

## 3.3 Ensure Replication Traffic is Secured (Manual)

Level: L1

Secure the replication traffic by enabling TLS-based confidentiality, integrity, and mutual
authentication between servers.
Perform the following steps to remediate this setting:
1. Specify the minimum SSL/TLS protocol version to ensure strong encryption:

```text
ALTER SYSTEM SET sql_protocol_min_tls_version = 'TLSv1.2';
```

2. Enable SSL client authentication to require cryptographic verification of
connecting nodes:

```text
ALTER SYSTEM SET ssl_client_authentication = True;
```

3. Set the server authentication method to enforce SSL-based identity validation:

```text
ALTER SYSTEM SET rpc_server_authentication_method = 'SSL_NO_ENCRYPT';
```

Note: Although setting the server authentication method to ALL (e.g., ALTER SYSTEM
SET rpc_server_authentication_method = 'ALL';) permits multiple authentication
mechanisms, it allows unauthenticated plaintext connections, which introduces
significant security risks. This configuration is not recommended in production
environments.

## 4.1.1 Ensure Passwords are Set for All OceanBase Accounts (Automated)

Level: L1

Database administrators can use the following statement to set a password for a
password-less account:

```text
SET PASSWORD FOR u0 = PASSWORD('auth_string');
```

## 4.1.2 Disable creating accounts via the GRANT statement (Automated)

Level: L1

Use an administrator account with SUPER privilege to execute the following SQL:

```text
SET @@global.sql_mode=CONCAT(@@global.sql_mode, ',NO_AUTO_CREATE_USER');
```

## 4.1.3 Ensure Password Complexity Policies are in Place (Automated)

Level: L2

1. List text hereEnable and configure the password complexity policy for the tenant
(execute as a privileged user within the tenant):

```text
SET GLOBAL validate_password_length = 14;
SET GLOBAL validate_password_check_user_name = ON;
SET GLOBAL validate_password_policy = MEDIUM;
SET GLOBAL validate_password_mixed_case_count = 1;
SET GLOBAL validate_password_number_count = 1;
SET GLOBAL validate_password_special_char_count = 1;
```

2. Verify the configuration:

```text
SHOW GLOBAL VARIABLES LIKE 'validate_password%';
```

3. List text hereUpdate non-compliant passwords, for example, passwords that are
the same as the username. reset affected accounts to a compliant password, for
example:

```text
ALTER USER 'some_user' IDENTIFIED BY 'New_Compliant_Password_Here';
```

## 4.1.4 Do Not Reuse Usernames (Manual)

Level: L2

1. List text hereCreate dedicated accounts for each application/user:

```text
CREATE USER 'app1_user'@'10.%' IDENTIFIED BY 'Strong_Password_Here';
CREATE USER 'app2_user'@'10.%' IDENTIFIED BY 'Strong_Password_Here';
```

2. List text hereGrant only the required privileges (examples; adjust to your schema
and least-privilege requirements):

```text
GRANT SELECT, INSERT, UPDATE, DELETE ON app1_db.* TO 'app1_user'@'10.%'; GRANT SELECT ON app2_db.* TO 'app2_user'@'10.%';
```

3. Migrate applications to the new dedicated accounts, then disable or remove the
shared account.
• Disable (lock) the shared account (preferred first step if supported):

```text
ALTER USER 'shared_user'@'%' ACCOUNT LOCK;
```

• Optionally expire credentials to force reset (if supported):

```text
ALTER USER 'shared_user'@'%' PASSWORD EXPIRE;
```

• After confirming it is no longer used, drop the shared account:

```text
DROP USER 'shared_user'@'%';
```

4. Verify:

```text
SELECT User, Host
FROM mysql.user
WHERE User IN ('shared_user','app1_user','app2_user');
```

## 4.1.5 Configure account locking after consecutive authentication failures (Manual)

Level: L2

1. Configure login failure controls by setting the threshold to 5 (or fewer) failed
attempts and appropriate delays (delay units are milliseconds, adjust values to
organizational policy):

```text
ALTER SYSTEM SET connection_control_failed_connections_threshold = 5;
ALTER SYSTEM SET connection_control_min_connection_delay = 86400000;
ALTER SYSTEM SET connection_control_max_connection_delay = 86400001;
```

2. Verify:

```text
SHOW PARAMETERS LIKE 'connection_control%';
```

## 4.1.6 Set 'default_password_lifetime' to Require a Yearly Password Change (Manual)

Level: L2

1. Set the password expiration period to the approved standard:

```text
SET GLOBAL default_password_lifetime = 365;
```

2. Verify:

```text
SELECT @@default_password_lifetime;
```

## 4.1.7 Ensure No Users Have Wildcard Hostnames (Automated)

Level: L2

For each user found in the audit step using the '%' host, immediate remediation should
be performed. Use the RENAME USER command (or ALTER USER, depending on the
specific operation) to change the user's host from '%' to the specific IP or hostname
identified in the previous step.

```text
RENAME USER 'app_user'@'%' TO 'app_user'@'10.1.2.3';
```

## 4.2.1 Ensure 'CREATE USER' is Not Granted to Non- Administrative Users (Manual)

Level: L1

Use the REVOKE command to revoke the CREATE USER privilege from a regular
user:

```text
REVOKE CREATE USER ON *.* FROM '<user>';
```

## 4.2.2 Ensure 'PROCESS' is Not Granted to Non-Administrative Users (Manual)

Level: L1

Use the REVOKE command to remove the PROCESS privilege from a regular user:

```text
REVOKE PROCESS ON *.* FROM '<user>';
```

## 4.2.3 Ensure 'SUPER' is Not Granted to Non-Administrative Users (Manual)

Level: L1

Use the REVOKE command to remove the SUPER privilege from a regular user:

```text
REVOKE SUPER ON *.* FROM '<user>';
```

## 4.3.1 Use TDE for At-Rest Data Encryption (Manual)

Level: L1

Execute the following statement to enable transparent encryption using the internal
method:

```text
ALTER SYSTEM SET tde_method='internal';
```

Execute the following statement to confirm that the parameter tde_method is set to
internal on all OBServer nodes in the tenant:

```text
SHOW PARAMETERS LIKE 'tde_method';
```

After confirmation, execute the following statement to generate the master key:

```text
ALTER INSTANCE ROTATE INNODB MASTER KEY;
```

Create a tablespace and specify the encryption algorithm.
Supported encryption algorithms include: aes-256, aes-128, aes-192, sm4-cbc, aes-
128-gcm, aes-192-gcm, aes-256-gcm, sm4-gcm. Use 'y' to specify the default algorithm
aes-256.

```text
CREATE TABLESPACE sectest_ts1 encryption = 'y';
```

When creating a new table, specify the encrypted tablespace to enable encryption. For
example, create a new table t1:

```text
CREATE TABLE t1 (id1 int, id2 int) TABLESPACE sectest_ts1;
```

## 4.3.2 Ensure AES Encryption Mode is Configured Correctly (Manual)

Level: L2

To change the instance-level default encryption mode, use:

```text
SET GLOBAL block_encryption_mode = 'aes-256-cbc';
```

Note:
• This change applies to new sessions. Existing sessions may continue to use their
current session value until they reconnect or explicitly set the session variable.
• Before making this change, verify application compatibility and ensure that any
required initialization vector (IV) handling is implemented correctly for CBC
mode.
Example:

```text
SET SESSION block_encryption_mode = 'aes-256-cbc';
SET @crypt_str = AES_ENCRYPT('text', @key_str, @init_vector);
SELECT AES_DECRYPT(@crypt_str, @key_str, @init_vector);
```

## 4.4.1 Ensure ALL Events are Audited (Manual)

Level: L2

For OceanBase 4.2.4 and later, create and apply an audit filter:

```text
SELECT AUDIT_LOG_FILTER_SET_FILTER('log_all', '{ "filter": { "log": true } }');
SELECT AUDIT_LOG_FILTER_SET_USER('%', 'log_all');
```

For versions earlier than 4.2.4, these functions are not supported. Use the auditing
configuration method available in the target release.

## 4.4.2 Ensure Audit Filters Capture Connection Attempts (Manual) (Manual)

Level: L1

For OceanBase 4.2.4 and later:

```text
SELECT AUDIT_LOG_FILTER_SET_FILTER(
  'conn_attempt_filter',
  '{
    "filter": {
      "log": true,
      "class": [
        { "name": "connection" }
      ]
    }
  }'
);
SELECT AUDIT_LOG_FILTER_SET_USER('test_user', 'conn_attempt_filter');
```

For versions earlier than 4.2.4: The above functions are not supported. Use the auditing
features available in that version to capture successful and failed connection attempts.

## 5.1.1 Ensure 'FAILED_LOGIN_ATTEMPTS' Is Less than or Equal to '5' (Manual)

Level: L1

Remediate this setting by executing the following SQL statement for each PROFILE
returned by the audit procedure.

```text
ALTER PROFILE &lt;profile_name&gt; LIMIT FAILED_LOGIN_ATTEMPTS 5;
```

## 5.1.2 Ensure 'PASSWORD_LOCK_TIME' Is Greater than or Equal to '1' (Manual)

Level: L1

Remediate this setting by executing the following SQL statement for each PROFILE
returned by the audit procedure.

```text
ALTER PROFILE &lt;profile_name&gt; LIMIT PASSWORD_LOCK_TIME 1;
```

## 5.1.3 Ensure 'PASSWORD_LIFE_TIME' Is LESS than or Equal to '365' (Manual)

Level: L1

Remediate this setting by executing the following SQL statement for each PROFILE
returned by the audit procedure.

```text
ALTER PROFILE &lt;profile_name&gt; LIMIT PASSWORD_LIFE_TIME 365;
```

## 5.1.4 Ensure 'PASSWORD_GRACE_TIME' Is LESS than or Equal to '5' (Manual)

Level: L1

Remediate this setting by executing the following SQL statement for each PROFILE
returned by the audit procedure.

```text
ALTER PROFILE &lt;profile_name&gt; LIMIT PASSWORD_GRACE_TIME 5;
```

## 5.1.5 Ensure 'PASSWORD_VERIFY_FUNCTION' Is Set for All Profiles (Manual)

Level: L1

Create a custom password verification function which fulfills the password requirements
of the organization.

```text
ALTER PROFILE &lt;profile_name&gt; LIMIT PASSWORD_VERIFY_FUNCTION &lt;password_verify_func&gt;;
```

It is recommended that the password verification feature implement the following
requirements to meet security standards:
• Passwords must be at least 14 characters long.
• Passwords must contain at least one uppercase letter, one lowercase letter, and
one special character (e.g., !@#$%^&*).
• Passwords must not be the same as the username, the reverse of the username,
or the database server name.
NOTE: Please review the reference below for an example
PASSWORD_VERIFY_FUNCTION.

```text
delimiter //
CREATE OR REPLACE FUNCTION complexity_check
(password varchar2,
    chars integer := NULL,
    letter integer := NULL,
    upper_c integer := NULL,
    lower_c integer := NULL,
    digit integer := NULL,
    special integer := NULL)
RETURN boolean IS
    digit_array varchar2(10) := '0123456789';
    alpha_array varchar2(26) := 'abcdefghijklmnopqrstuvwxyz';
    cnt_letter integer := 0;
    cnt_upper integer := 0;
    cnt_lower integer := 0;
    cnt_digit integer := 0;
    cnt_special integer := 0;
    flag boolean := FALSE;
    len INTEGER := NVL(length(password), 0);
    i integer ;
    ch CHAR(1);
BEGIN
    -- Check that the password length does not exceed 2 * (max DB pwd len)
    -- The maximum length of any DB User password is 128 bytes.
    -- This limit improves the performance of the Edit Distance calculation
    -- between old and new passwords.
IF len > 256 THEN
    raise_application_error(-20020, 'Password length more than 256');
END IF;
    -- Classify each character in the password.
    FOR i in 1..len LOOP
        ch := substr(password, i, 1);
        IF ch = '"' THEN
            flag := TRUE;
        ELSIF instr(digit_array, ch) > 0 THEN
            cnt_digit := cnt_digit + 1;
        ELSIF instr(alpha_array, LOWER(ch)) > 0 THEN
            cnt_letter := cnt_letter + 1;
            IF ch = LOWER(ch) THEN
                cnt_lower := cnt_lower + 1;
            ELSE
                cnt_upper := cnt_upper + 1;
            END IF;
        ELSE
            cnt_special := cnt_special + 1;
        END IF;
    END LOOP;
    IF flag = 1 THEN
        raise_application_error(-20012, 'password must NOT contain a '
                                                            || 'double-quote character, which is '
                                                            || 'reserved as a password delimiter');
    END IF;
    IF chars IS NOT NULL AND len < chars THEN
        raise_application_error(-20001, 'Password length less than ' ||
                                                            chars);
    END IF;
    IF letter IS NOT NULL AND cnt_letter < letter THEN
        raise_application_error(-20022, 'Password must contain at least ' ||
                                                            letter || ' letter(s)');
    END IF;
    IF upper_c IS NOT NULL AND cnt_upper < upper_c THEN
        raise_application_error(-20023, 'Password must contain at least ' ||
                                                            upper_c || ' uppercase character(s)');
    END IF;
    IF lower_c IS NOT NULL AND cnt_lower < lower_c THEN
        raise_application_error(-20024, 'Password must contain at least ' ||
                                                                lower_c || ' lowercase character(s)');
    END IF;
    IF digit IS NOT NULL AND cnt_digit < digit THEN
        raise_application_error(-20025, 'Password must contain at least ' ||
                                                                digit || ' digit(s)');
    END IF;
    IF special IS NOT NULL AND cnt_special < special THEN
        raise_application_error(-20026, 'Password must contain at least ' ||
                                                                special || ' special character(s)');
    END IF;
    RETURN(TRUE);
    END;
//
CREATE OR REPLACE FUNCTION verify_function
(username varchar2,
    password varchar2,
    old_password varchar2)
    -- In this example, three function parameters are defined: username, new password, and old password.
RETURN boolean IS
    differ integer;
    pw_lower varchar2(256);
    db_name varchar2(40);
    i integer;
    simple_password varchar2(10);
    reverse_user varchar2(32);
BEGIN
    IF NOT complexity_check(password, 14, NULL, 1, 1, NULL, 1) THEN
        RETURN(FALSE);
    END IF;
    -- Check if the password contains the username
    pw_lower := LOWER(password);
    IF instr(pw_lower, LOWER(username)) > 0 THEN
        raise_application_error(-20002, 'Password contains the username');
    END IF;
    -- Check if the password contains the username reversed
    reverse_user := '';
    FOR i in REVERSE 1..length(username) LOOP
        reverse_user := reverse_user || substr(username, i, 1);
    END LOOP;
    IF instr(pw_lower, LOWER(reverse_user)) > 0 THEN
        raise_application_error(-20003, 'Password contains the username ' || 'reversed');
    END IF;
    -- Check if the password contains the server name
    db_name := 'oceanbase';
    IF instr(pw_lower, LOWER(db_name)) > 0 THEN
        raise_application_error(-20004, 'Password contains the server name');
    END IF;
    -- Check if the password contains 'oracle'
    IF instr(pw_lower, 'oracle') > 0 THEN
        raise_application_error(-20006, 'Password too simple');
    END IF;
    RETURN(TRUE);
END;
//
delimiter ;
obclient> GRANT EXECUTE ON verify_function TO PUBLIC;
obclient> CREATE PUBLIC SYNONYM verify_function FOR sys.verify_function;
```

## 5.1.6 Ensure Passwords are Set for All Accounts (Automated)

Level: L1

For each user from the audit procedure which password is NULL, reset the password for
the given user using the following statement.

```text
ALTER USER &lt;username&gt; IDENTIFIED BY &lt;password&gt;;
```

## 5.2.1 Public Role Privileges (Automated)

Level: L1

Remediate this setting by executing the following SQL statement:

```text
REVOKE &lt;role&gt; FROM PUBLIC;
REVOKE &lt;system_privilege&gt; FROM PUBLIC;
REVOKE &lt;operation_privilege&gt; on &lt;object&gt; FROM PUBLIC;
```

## 5.2.2 Minimum Privileges (Manual)

Level: L1

Remediate this setting by executing the following SQL statement:

```text
REVOKE &lt;role&gt; FROM &lt;username&gt;;
REVOKE &lt;system_privilege&gt; FROM &lt;username&gt;;
REVOKE &lt;operation_privilege&gt; on &lt;object&gt; FROM &lt;username&gt;;
```

## 5.2.3 Only Allowed Client can Access to Cluster (Manual)

Level: L1

Remediate this setting by executing the following SQL statement:

```text
SET GLOBAL ob_tcp_invited_nodes='<all_ip_list>';
```

## 5.3.1 Use TDE for At-Rest Data Encryption (Manual)

Level: L1

Remediate this setting by executing the following SQL statements to enable TDE for
tables according to the organization requirements:
1. Create a tablespace and specify the encryption algorithm.

```text
CREATE TABLESPACE &lt;tablespace_name&gt; ENCRYPTION USING '&lt;encryption algorithm&gt;'
```

2. Move the unencrypted table to the tablespace.

```text
ALTER TALBE &lt;table_name&gt; TABLESPACE &lt;tablespace_name&gt;;
```

3. Perform a full compaction on the table.

```text
ALTER TABLE &lt;table_name&gt; set progressive_merge_num=1;
ALTER SYSTEM MAJOR FREEZE;
```

NOTE: OceanBase supports the following encryption algorithms: aes-256, aes-128,
aes-192, sm4-cbc, aes-128-gcm, aes-192-gcm, aes-256-gcm, and sm4-gcm.

## 5.4.1 Ensure 'AUDIT_TRAIL' is not set to NONE (Manual)

Level: L1

To remediate this setting, execute one of the following SQL statements.

```text
ALTER SYSTEM SET AUDIT_TRAIL = 'OS';
ALTER SYSTEM SET AUDIT_TRAIL = 'DB';
ALTER SYSTEM SET AUDIT_TRAIL = 'DB_EXTENDED';
ALTER SYSTEM SET AUDIT_TRAIL = 'DB,EXTENDED';
```

## 5.4.2 Ensure 'AUDIT_SYS_OPERATIONS' is set to TRUE (Manual)

Level: L1

To remediate this setting, execute one of the following SQL statements.

```text
ALTER SYSTEM SET AUDIT_SYS_OPERATIONS = TRUE;
```

## 5.4.3 Enable Audit Options According to Requirements (Manual)

Level: L1

To remediate this setting, execute one of the following SQL statements.
1. Audit specified statement operation:

```text
AUDIT &lt;statement_operation&gt; BY &lt;username&gt; WHENEVER [NOT] SUCCESSFUL;
```

2. Audit specified operations on a specififed database object:

```text
AUDIT &lt;object_operations&gt; ON &lt;obj_name&gt; | ON DEFAULT;
```
