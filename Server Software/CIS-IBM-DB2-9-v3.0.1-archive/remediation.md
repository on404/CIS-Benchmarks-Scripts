# Remediation steps - CIS IBM DB2 9 Benchmark v3.0.1 (archived)

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 Install the latest fix packs (Scored)

Level: L1 RDBMS , L2 RDBMS

Apply the latest fix pack as offered from IBM.

## 1.2 Use IP address rather than hostname (Scored)

Level: L1

To reconfigure the connection string, launch the DB2 Configuration Assistant and change
the connection's Hostname value from a text name to an IP address.

## 1.3 Leverage the least privilege principle (Not Scored)

Level: L1

Ensure that all accounts have the absolute minimal privilege granted to perform their tasks.

## 1.4 Use non-default account names (Scored)

Level: L1

For Windows:
1. Right-click over the %DB2PATH% and select Properties from the menu.
2. Go to the Security tab and re-assign all the user accounts with well-known default
names to use non-default names.
For Linux, perform the following command:

```text
chown –R <new user name>:<new group name> $DB2PATH
```

Notes:
Review the impact of changing the usernames before performing this global change.
2 DB2 Directory and File Permissions
This section provides guidance on securing all operating system specific objects for DB2.

## 2.1 Secure the DB2 Runtime Library (Scored)

Level: L1

For Windows:
1. Connect to the DB2 host
2. Right-click on the %DB2PATH%\sqllib directory
3. Choose Properties
4. Select the Security tab
5. Select all DB administrator accounts and grant them the Full Control authority
6. Select all non-administrator accounts and revoke all privileges other than Read and
Execute
For Linux:
1. Connect to the DB2 host
2. Change to the $DB2PATH/sqllib directory
3. Change the permission level of the directory to this recommended value:

```text
OS => chmod –R 750
```

## 2.2 Secure the database container directory (Scored)

Level: L1

Set the privileges for the directory of the containers. The recommended values are that
only DB2 administrators have full access, and all other users have read-only access.

## 2.3 Set umask value for DB2 admin user .profile file (Scored)

Level: L1

Add umask 022 to the .profile profile.
3 DB2 Configurations
3.1 DB2 Instance Parameter Settings
This section provides guidance on how DB2 will control the data in the databases and the
system resources that are allocated to the instance.

## 3.1.1 Enable audit buffer (Scored)

Level: L1 RDBMS , L2 RDBMS

Perform the following to establish an audit buffer:
1. Attach to the DB2 instance:

```text
db2 => attach to $DB2INSTANCE
```

2. Run the following command from the DB2 command window:

```text
db2 => update database manager configuration using audit_buf_sz 1000
```

## 3.1.2 Encrypt user data across the network (Scored)

Level: L1 RDBMS , L2 RDBMS

The suggested value is DATA_ENCRYPT so that authentication occurs at the server. To set
this:
1. Attach to the DB2 instance:

```text
db2 => attach to $DB2INSTANCE
```

2. Run the following command from the DB2 command window:

```text
db2 => update database manager configuration using authentication
data_encrypt
```

## 3.1.3 Require explicit authorization for cataloging (Scored)

Level: L1 RDBMS , L2 RDBMS

Perform the following to require explicit authorization to catalog and uncatalog databases
and nodes.
1. Attach to the DB2 instance:

```text
db2 => attach to $DB2INSTANCE
```

2. Run the following command from the DB2 command window:

```text
db2 => update database manager configuration using catalog_noauth no
```

## 3.1.4 Disable data links support (Scored)

Level: L1 RDBMS , L2 RDBMS

1. Attach to the DB2 instance.

```text
db2 => attach to $DB2INSTANCE
```

2. Run the following command from the DB2 command window:

```text
db2 => update database manager configuration using datalinks no
```

## 3.1.5 Secure default database location (Scored)

Level: L1 RDBMS , L2 RDBMS

1. Attach to the DB2 instance.

```text
db2 => attach to $DB2INSTANCE
```

2. Run the following command from the DB2 command window:

```text
db2 => update database manager configuration using dftdbpath
```

## 3.1.6 Secure permissions for default database file path (Scored)

Level: L1 RDBMS , L2 RDBMS , L1 Windows Host OS , L1 Linux Host OS

For Windows and Linux:
1. Attach to the DB2 instance.
2. Run the following command from the DB2 command window to change the default
file path, if necessary:
Additional steps for Windows:
1. Connect to the DB2 host
2. Right-click over the directory used as the default file path
3. Choose Properties
4. Select the Security tab
5. Assign ownership of the directory to the DB2 Administrator
6. Grant all DB administrator accounts the Full Control authority
7. Grant only read and execute privileges to all other users (revoke all other privileges)
Additional steps for Linux:
1. Connect to the DB2 host
2. Change to the directory used as the default file path
3. Assign the DB2 Administrator to be the owner of the directory using the chown
command
4. Change the permissions for the directory

```text
OS => chmod -R 755
```

## 3.1.7 Set diagnostic logging to capture errors and warnings (Scored)

Level: L1 RDBMS , L2 RDBMS

1. Attach to the DB2 instance.

```text
db2 => attach to $DB2INSTANCE
```

2. Run the following command from the DB2 command window:

```text
db2 => update database manager configuration using diaglevel 3
```

## 3.1.8 Secure all diagnostic logs (Scored)

Level: L1 RDBMS , L2 RDBMS

For Windows and Linux, to change the directory for the diagnostic logs:
1. Attach to the DB2 instance.

```text
db2 => attach to $DB2INSTANCE
```

2. Run the following command from the DB2 command window:

```text
db2 => update database manager configuration using diagpath
```

Additional steps for Windows:
1. Connect to the DB2 host
2. Right-click over the diagnostic log directory
3. Choose Properties
4. Select the Security tab
5. Grant the Full Control authority to all DB2 administrator accounts
6. Grant only read and execute privileges to all other accounts (revoke any other
privileges)
Additional steps for Linux:
1. Connect to the DB2 host
2. Change to the diagnostic log directory
3. Change the permissions of the directory

```text
OS => chmod -R 755
```

## 3.1.9 Require instance name for discovery requests (Scored)

Level: L1 RDBMS , L2 RDBMS

The recommended value is KNOWN. Note: this requires a DB2 restart.
1. Attach to the DB2 instance.

```text
db2 => attach to $DB2INSTANCE
```

2. Run the following command from the DB2 command window:

```text
db2 => update database manager configuration using discover known
```

3. Restart the DB2 instance.

```text
db2 => db2stop
db2 => db2start
```

## 3.1.10 Disable instance discoverability (Scored)

Level: L1 RDBMS , L2 RDBMS

1. Attach to the DB2 instance.

```text
db2 => attach to $DB2INSTANCE
```

2. Run the following command from the DB2 command window:

```text
db2 => update database manager configuration using discover_inst
disable
```

## 3.1.11 Authenticate federated users at the instance level (Scored)

Level: L1 RDBMS , L2 RDBMS

1. Attach to the DB2 instance.

```text
db2 => attach to $DB2INSTANCE
```

2. Run the following command from the DB2 command window:

```text
db2 => update database manager configuration using fed_noauth no
```

## 3.1.12 Enable instance health monitoring (Scored)

Level: L1 RDBMS , L2 RDBMS

1. Attach to the DB2 instance.

```text
db2 => attach to $DB2INSTANCE
```

2. Run the following command from the DB2 command window:

```text
db2 => update database manager configuration using health_mon on
```

## 3.1.13 Retain fenced model processes (Scored)

Level: L1 RDBMS , L2 RDBMS

Note: this procedure will require a DB2 restart.
1. Attach to the DB2 instance.

```text
db2 => attach to $DB2INSTANCE
```

2. Run the following command from the DB2 command window:

```text
db2 => update database manager configuration using keepfenced no
```

3. Restart the DB2 instance.

```text
db2 => db2stop
db2 => db2start
```

## 3.1.14 Set maximum connection limits (Scored)

Level: L1 RDBMS , L2 RDBMS

The default value for max_coordagents is AUTOMATIC. Allowable range is 1 to 64,000, or -1
for unlimited. The recommended value is 100. The following command will set
max_coordagents to 100, as well as set max_connections to AUTOMATIC which is also
recommended.
1. Attach to the DB2 instance

```text
db2 => attach to $DB2INSTANCE
```

2. Run the following command from the DB2 command window:

```text
db2 => update database manager configuration using max_coordagents 100 AUTOMATIC
```

3. If maxappls is NOT less than max_coordagents, then adjust the value of maxappls
accordingly:

```text
db2 => update database configuration using maxappls <a number less then
max_coordagents>
```

## 3.1.15 Set administrative notification level (Scored)

Level: L1 RDBMS , L2 RDBMS

1. Attach to the DB2 instance.

```text
db2 => attach to $DB2INSTANCE
```

2. Run the following command from the DB2 command window:

```text
db2 => update database manager configuration using notifylevel 3
```

## 3.1.16 Enable server-based authentication (Scored)

Level: L1 RDBMS , L2 RDBMS

The recommended value is SERVER. Note: this will require a DB2 restart.
1. Attach to the DB2 instance.

```text
db2 => attach to $DB2INSTANCE
```

2. Run the following command from the DB2 command window:

```text
db2 => update database manager configuration using srvcon_auth server
```

3. Restart the DB2 instance.

```text
db2 => db2stop
db2 => db2start
```

## 3.1.17 Reserve the desired port number or name for incoming connection requests (Scored)

Level: L2

Run the following command to set the svcename parameter value.

```text
db2 => update dbm cfg using svcename <value> immediate or deferred
```

## 3.1.18 Reserve the desired port number or name for incoming SSL connections (Scored)

Level: L2

Run the following command to set the ssl_svcename parameter value.

```text
db2 => update dbm cfg using ssl_svcename <value> immediate or deferred
```

## 3.2.1 Set failed archive retry delay (Scored)

Level: L2

1. Connect to the DB2 database.

```text
db2 => connect to $DB2INSTANCE user $USERNAME using $PASSWORD
```

2. Run the following command from the DB2 command window:

```text
db2 => update database configuration using archretrydelay 20
```

## 3.2.2 Set the database instance to auto-restart after abnormal termination (Scored)

Level: L2

1. Connect to the DB2 database.

```text
db2 => connect to $DB2INSTANCE user $USERNAME using $PASSWORD
```

2. Run the following command from the DB2 command window:

```text
db2 => update database configuration using autorestart on
```

## 3.2.3 Disable database discovery (Scored)

Level: L2

1. Connect to the DB2 database.

```text
db2 => connect to $DB2INSTANCE user $USERNAME using $PASSWORD
```

2. Run the following command from the DB2 command window:

```text
db2 => update database configuration using discover_db disable
```

## 3.2.4 Secure permissions for the primary archive log location (Scored)

Level: L1

For Windows and Linux:
1. Attach to the DB2 instance.
2. Run the following command from the DB2 command window to change the primary
archive log directory, if necessary:

```text
db2 => update database configuration using logarchmeth1 <valid
directory>
```

Additional steps for Windows (assuming that the logarchmeth1 parameter includes DISK):
1. Connect to the DB2 host
2. Right-click on the primary archive log directory
3. Choose Properties
4. Select the Security tab
5. Grant all DB2 administrator accounts the Full Control authority
6. Grant all other accounts read and execute privileges only (revoke all other
privileges)
Additional steps for Linux (assuming that the logarchmeth1 parameter includes DISK):
1. Connect to the DB2 host
2. Change to the primary archive log directory
3. Change the permissions for the directory

```text
OS => chmod -R 755
```

## 3.2.5 Secure permissions for the secondary archive log location (Scored)

Level: L1

For Windows and Linux:
1. Attach to the DB2 instance.
2. Run the following command from the DB2 command window to change the
secondary archive log directory, if necessary:

```text
db2 => update database configuration using logarchmeth2
```

Additional steps for Windows (assuming that the logarchmeth2 parameter includes DISK):
1. Connect to the DB2 host
2. Right-click on the secondary archive log directory
3. Choose Properties
4. Select the Security tab
5. Grant all DB2 administrator accounts the Full Control authority
6. Grant all other accounts read and execute privileges only (revoke all other
privileges)
Additional steps for Linux (assuming that the logarchmeth2 parameter includes DISK):
1. Connect to the DB2 host
2. Change to the secondary archive log directory
3. Change the permissions for the directory

```text
OS => chmod –R 755
```

## 3.2.6 Secure permissions for the tertiary archive log location (Scored)

Level: L1

For Windows and Linux:
1. Attach to the DB2 instance.
2. Run the following command from the DB2 command window to change the tertiary
archive log directory, if necessary:

```text
db2 => update database configuration using failarchpath
```

Additional steps for Windows (assuming that the failarchpath parameter includes DISK):
1. Connect to the DB2 host
2. Right-click on the tertiary archive log directory
3. Choose Properties
4. Select the Security tab
5. Grant all DB2 administrator accounts the Full Control authority
6. Grant all other accounts read and execute privileges only (revoke all other
privileges)
Additional steps for Linux (assuming that the failarchpath parameter includes DISK):
1. Connect to the DB2 host
2. Change to the tertiary archive log directory
3. Change the permissions for the directory

```text
OS => chmod –R 755
```

## 3.2.7 Secure permissions for the log mirror location (Scored)

Level: L1

For Windows and Linux:
1. Connect to the DB2 database.

```text
db2 => connect to $DB2INSTANCE user $USERNAME using $PASSWORD
```

2. Run the following command from the DB2 command window to change the mirror
log directory, if necessary:

```text
db2 => update database configuration using mirrorlogpath
```

Additional steps for Windows:
1. Connect to the DB2 host
2. Right-click on the primary archive log directory
3. Choose Properties
4. Select the Security tab
5. Grant all DB2 administrator accounts the Full Control authority
6. Grant all other accounts read and execute privileges only (revoke all other
privileges)
Additional steps for Linux:
1. Connect to the DB2 host
2. Change to the mirror log directory
3. Change the permissions for the directory

```text
OS => chmod -R 755
```

## 3.2.8 Establish retention set size for backups (Scored)

Level: L2

1. Connect to the DB2 database

```text
db2 => connect to $DB2INSTANCE user $USERNAME using $PASSWORD
```

2. Run the following command from the DB2 command window:

```text
db2 => update database configuration using num_db_backups 12
```

## 3.2.9 Set archive log failover retry limit (Scored)

Level: L2

1. Connect to the DB2 database

```text
db2 => connect to $DB2INSTANCE user $USERNAME using $PASSWORD
```

2. Run the following command from the DB2 command window:

```text
db2 => update database configuration using numarchretry 5
```

## 3.3.1 Establish DAS administrative group (Scored)

Level: L1

1. Attach to the DB2 instance.

```text
db2 => attach to $DB2INSTANCE
```

2. Run the following command from the DB2 command window:

```text
db2 => update database configuration using dasadm_group <valid system
group>
```

## 3.3.2 Set a generic system name (Scored)

Level: L2

1. Attach to the DB2 instance.

```text
db2 => attach to $DB2INSTANCE
```

3. Run the following command from the DB2 command window:

```text
db2 => update database configuration using db2system <valid system
group>
```

## 3.3.3 Disable DAS discoverability (Scored)

Level: L2

1. Attach to the DB2 instance.

```text
db2 => attach to $DB2INSTANCE
```

2. Run the following command from the DB2 command window:

```text
db2 => update admin configuration using discover disable
```

## 3.3.4 Prevent execution of expired tasks (Scored)

Level: L2

1. Attach to the DB2 instance.

```text
db2 => attach to $DB2INSTANCE
```

2. Run the following command from the DB2 command window:

```text
db2 => update database manager configuration using exec_exp_task no
```

## 3.3.5 Secure the JDK 32-bit runtime library (Scored)

Level: L2

1. Attach to the DB2 instance.

```text
db2 => attach to $DB2INSTANCE
```

2. Run the following command from the DB2 command window:

```text
db2 => update database manager configuration using jdk_path <valid
path>
```

## 3.3.6 Secure the JDK 64-bit runtime library (Scored)

Level: L2

1. Attach to the DB2 instance.

```text
db2 => attach to $DB2INSTANCE
```

2. Run the following command from the DB2 command window:

```text
db2 => update database manager configuration using jdk_64_path <valid
path>
```

## 3.3.7 Disable unused task scheduler (Scored)

Level: L2

1. Attach to the DB2 instance.

```text
db2 => attach to $DB2INSTANCE
```

2. Run the following command from the DB2 command window:

```text
db2 => update admin configuration using sched_enable off
```

## 4.1 Enforce label-based access controls implementation (Not Scored)

Level: L2

Impose LBAC capability on tables and rows with sensitive data.

## 4.2 Review security rule exemptions (Not Scored)

Level: L1

Review all users that have LBAC rule exemptions for qualification according to needs of the
business.

## 4.3 Review security label components (Not Scored)

Level: L1

Review all users and ensure those security label components are defined properly.

## 4.4 Review security label policies (Not Scored)

Level: L1

Review all security label policies and ensure that they are set up properly.

## 4.5 Review security labels (Not Scored)

Level: L1

Review all security labels and ensure that they are set up properly.
5 Database Maintenance
This section provides guidance on protecting and maintaining the database instance.

## 5.1 Enable backup redundancy (Not Scored)

Level: L1 RDBMS , L2 RDBMS

Define a process to replicate your backups onto multiple locations.

## 5.2 Protect backups (Not Scored)

Level: L1

Define a security policy for all backups that specifies the privileges they should be assigned.

## 5.3 Enable automatic database maintenance (Scored)

Level: L1 RDBMS , L2 RDBMS

1. Connect to the DB2 database.

```text
db2 => connect to $DB2INSTANCE user $USERNAME using $PASSWORD
```

2. Run the following command from the DB2 command window:

```text
db2 => update database configuration using auto_maint on
```

## 5.4 Schedule Runstat and Reorg (Not Scored)

Level: L1

Run the runstat and/or the reorg utility whenever a maintenance window permits such
action.
6 Database Objects
Note: SYSCAT views have underlying SYSIBM tables that are also granted access by the
PUBLIC group by default. Ensure that permissions applied to these tables revoke access
from unnecessary users. If the database was created using the RESTRICTIVE option, then
grants to PUBLIC are voided.

## 6.1 Restrict Access to SYSCAT.AUDITPOLICIES (Scored)

Level: L1 RDBMS , L2 RDBMS

Perform the following to revoke access from PUBLIC.
1. Connect to the DB2 database.

```text
db2 => connect to $DB2INSTANCE user $USERNAME using $PASSWORD
```

2. Run the following command from the DB2 command window:

```text
db2 => REVOKE SELECT ON SYSCAT.AUDITPOLICIES FROM PUBLIC
```

## 6.2 Restrict Access to SYSCAT.AUDITUSE (Scored)

Level: L1 RDBMS , L2 RDBMS

Revoke access from PUBLIC.
1. Connect to the DB2 database.

```text
db2 => connect to $DB2INSTANCE user $USERNAME using $PASSWORD
```

2. Run the following command from the DB2 command window:

```text
db2 => REVOKE SELECT ON SYSCAT.AUDITUSE FROM PUBLIC
```

## 6.3 Restrict Access to SYSCAT.DBAUTH (Scored)

Level: L1 RDBMS , L2 RDBMS

Perform the following to revoke access from PUBLIC.
1. Connect to the DB2 database.

```text
db2 => connect to $DB2INSTANCE user $USERNAME using $PASSWORD
```

2. Run the following command from the DB2 command window:

```text
db2 => REVOKE SELECT ON SYSCAT.DBAUTH FROM PUBLIC
```

## 6.4 Restrict Access to SYSCAT.COLAUTH (Scored)

Level: L1 RDBMS , L2 RDBMS

Perform the following to revoke access from PUBLIC.
1. Connect to the DB2 database.

```text
db2 => connect to $DB2INSTANCE user $USERNAME using $PASSWORD
```

2. Run the following command from the DB2 command window:

```text
db2 => REVOKE SELECT ON SYSCAT.COLAUTH FROM PUBLIC
```

## 6.5 Restrict Access to SYSCAT.EVENTS (Scored)

Level: L1 RDBMS , L2 RDBMS

Perform the following to revoke access from PUBLIC.
1. Connect to the DB2 database.

```text
db2 => connect to $DB2INSTANCE user $USERNAME using $PASSWORD
```

2. Run the following command from the DB2 command window:

```text
db2 => REVOKE SELECT ON SYSCAT.EVENTS FROM PUBLIC
```

## 6.6 Restrict Access to SYSCAT.EVENTTABLES (Scored)

Level: L1 RDBMS , L2 RDBMS

Perform the following to revoke access from PUBLIC.
1. Connect to the DB2 database.

```text
db2 => connect to $DB2INSTANCE user $USERNAME using $PASSWORD
```

2. Run the following command from the DB2 command window:

```text
db2 => REVOKE SELECT ON SYSCAT.EVENTTABLES FROM PUBLIC
```

## 6.7 Restrict Access to SYSCAT.ROUTINES (Scored)

Level: L1 RDBMS , L2 RDBMS

Perform the following to revoke access from PUBLIC.
1. Connect to the DB2 database.

```text
db2 => connect to $DB2INSTANCE user $USERNAME using $PASSWORD
```

2. Run the following command from the DB2 command window:

```text
db2 => REVOKE SELECT ON SYSCAT.ROUTINES FROM PUBLIC
```

## 6.8 Restrict Access to SYSCAT.INDEXAUTH (Scored)

Level: L1 RDBMS , L2 RDBMS

Revoke access from PUBLIC.
1. Connect to the DB2 database.

```text
db2 => connect to $DB2INSTANCE user $USERNAME using $PASSWORD
```

2. Run the following command from the DB2 command window:

```text
db2 => REVOKE SELECT ON SYSCAT.INDEXAUTH FROM PUBLIC
```

## 6.9 Restrict Access to SYSCAT.PACKAGEAUTH (Scored)

Level: L1 RDBMS , L2 RDBMS

Perform the following to revoke access from PUBLIC.
1. Connect to the DB2 database.

```text
db2 => connect to $DB2INSTANCE user $USERNAME using $PASSWORD
```

2. Run the following command from the DB2 command window:

```text
db2 => REVOKE SELECT ON SYSCAT.PACKAGEAUTH FROM PUBLIC
```

## 6.10 Restrict Access to SYSCAT.PACKAGES (Scored)

Level: L1 RDBMS , L2 RDBMS

Perform the following to revoke access from PUBLIC.
1. Connect to the DB2 database.

```text
db2 => connect to $DB2INSTANCE user $USERNAME using $PASSWORD
```

2. Run the following command from the DB2 command window:

```text
db2 => REVOKE SELECT ON SYSCAT.PACKAGES FROM PUBLIC
```

## 6.11 Restrict Access to SYSCAT.PASSTHRUAUTH (Scored)

Level: L1 RDBMS , L2 RDBMS

Perform the following to revoke access from PUBLIC.
1. Connect to the DB2 database.

```text
db2 => connect to $DB2INSTANCE user $USERNAME using $PASSWORD
```

2. Run the following command from the DB2 command window:

```text
db2 => REVOKE SELECT ON SYSCAT.PASSTHRUAUTH FROM PUBLIC
```

## 6.12 Restrict Access to SYSCAT.SECURITYLABELACCESS (Scored)

Level: L1 RDBMS , L2 RDBMS

Perform the following to revoke access from PUBLIC.
1. Connect to the DB2 database.

```text
db2 => connect to $DB2INSTANCE user $USERNAME using $PASSWORD
```

2. Run the following command from the DB2 command window:

```text
db2 => REVOKE SELECT ON SYSCAT.SECURITYLABELACCESS FROM PUBLIC
```

## 6.13 Restrict Access to SYSCAT.SECURITYLABELCOMPONENTELEMENTS (Scored)

Level: L1 RDBMS , L2 RDBMS

Perform the following to revoke access from PUBLIC.
1. Connect to the DB2 database.

```text
db2 => connect to $DB2INSTANCE user $USERNAME using $PASSWORD
```

2. Run the following command from the DB2 command window:

```text
db2 => REVOKE SELECT ON SYSCAT.SECURITYLABELCOMPONENTELEMENTS FROM
PUBLIC
```

## 6.14 Restrict Access to SYSCAT.SECURITYLABELCOMPONENTS (Scored)

Level: L1 RDBMS , L2 RDBMS

Perform the following to revoke access from PUBLIC.
1. Connect to the DB2 database.

```text
db2 => connect to $DB2INSTANCE user $USERNAME using $PASSWORD
```

2. Run the following command from the DB2 command window:

```text
db2 => REVOKE SELECT ON SYSCAT.SECURITYLABELCOMPONENTS FROM PUBLIC
```

## 6.15 Restrict Access to SYSCAT.SECURITYLABELS (Scored)

Level: L1 RDBMS , L2 RDBMS

Perform the following to revoke access from PUBLIC.
1. Connect to the DB2 database.

```text
db2 => connect to $DB2INSTANCE user $USERNAME using $PASSWORD
```

2. Run the following command from the DB2 command window:

```text
db2 => REVOKE SELECT ON SYSCAT SYSCAT.SECURITYLABELS FROM PUBLIC
```

## 6.16 Restrict Access to SYSCAT.SECURITYPOLICIES (Scored)

Level: L1 RDBMS , L2 RDBMS

Perform the following to revoke access from PUBLIC.
1. Connect to the DB2 database.

```text
db2 => connect to $DB2INSTANCE user $USERNAME using $PASSWORD
```

2. Run the following command from the DB2 command window:

```text
db2 => REVOKE SELECT ON SYSCAT SYSCAT.SECURITYPOLICIES FROM PUBLIC
```

## 6.17 Restrict Access to SYSCAT.SECURITYPOLICYCOMPONENTRULES (Scored)

Level: L1 RDBMS , L2 RDBMS

Perform the following to revoke access from PUBLIC.
1. Connect to the DB2 database.

```text
db2 => connect to $DB2INSTANCE user $USERNAME using $PASSWORD
```

2. Run the following command from the DB2 command window:

```text
db2 => REVOKE SELECT ON SYSCAT.SECURITYPOLICYCOMPONENTRULES FROM PUBLIC
```

## 6.18 Restrict Access to SYSCAT.SECURITYPOLICYEXEMPTIONS (Scored)

Level: L1 RDBMS , L2 RDBMS

Perform the following to revoke access from PUBLIC.
1. Connect to the DB2 database.

```text
db2 => connect to $DB2INSTANCE user $USERNAME using $PASSWORD
```

2. Run the following command from the DB2 command window:

```text
db2 => REVOKE SELECT ON SYSCAT.SECURITYPOLICYEXEMPTIONS FROM PUBLIC
```

## 6.19 Restrict Access to SYSCAT.SURROGATEAUTHIDS (Scored)

Level: L1 RDBMS , L2 RDBMS

Perform the following to revoke access from PUBLIC.
1. Connect to the DB2 database.

```text
db2 => connect to $DB2INSTANCE user $USERNAME using $PASSWORD
```

2. Run the following command from the DB2 command window:

```text
db2 => REVOKE SELECT ON SYSCAT.SURROGATEAUTHIDS FROM PUBLIC
```

## 6.20 Restrict Access to SYSCAT.ROLEAUTH (Scored)

Level: L1 RDBMS , L2 RDBMS

Perform the following to revoke access from PUBLIC.
1. Connect to the DB2 database.

```text
db2 => connect to $DB2INSTANCE user $USERNAME using $PASSWORD
```

2. Run the following command from the DB2 command window:

```text
db2 => REVOKE SELECT ON SYSCAT.ROLEAUTH FROM PUBLIC
```

## 6.21 Restrict Access to SYSCAT.ROLES (Scored)

Level: L1 RDBMS , L2 RDBMS

Perform the following to revoke access from PUBLIC.
1. Connect to the DB2 database.

```text
db2 => connect to $DB2INSTANCE user $USERNAME using $PASSWORD
```

2. Run the following command from the DB2 command window:

```text
db2 => REVOKE SELECT ON SYSCAT.ROLES FROM PUBLIC
```

## 6.22 Restrict Access to SYSCAT.ROUTINEAUTH (Scored)

Level: L1 RDBMS , L2 RDBMS

Perform the following to revoke access from PUBLIC.
1. Connect to the DB2 database.

```text
db2 => connect to $DB2INSTANCE user $USERNAME using $PASSWORD
```

2. Run the following command from the DB2 command window:

```text
db2 => REVOKE SELECT ON SYSCAT.ROUTINEAUTH FROM PUBLIC
```

## 6.23 Restrict Access to SYSCAT.SCHEMAAUTH (Scored)

Level: L1 RDBMS , L2 RDBMS

Perform the following to revoke access from PUBLIC.
1. Connect to the DB2 database.

```text
db2 => connect to $DB2INSTANCE user $USERNAME using $PASSWORD
```

2. Run the following command from the DB2 command window:

```text
db2 => REVOKE SELECT ON SYSCAT.SCHEMAAUTH FROM PUBLIC
```

## 6.24 Restrict Access to SYSCAT.SCHEMATA (Scored)

Level: L1 RDBMS , L2 RDBMS

Perform the following to revoke access from PUBLIC.
1. Connect to the DB2 database.

```text
db2 => connect to $DB2INSTANCE user $USERNAME using $PASSWORD
```

2. Run the following command from the DB2 command window:

```text
db2 => REVOKE SELECT ON SYSCAT.SCHEMATA FROM PUBLIC
```

## 6.25 Restrict Access to SYSCAT.SEQUENCEAUTH (Scored)

Level: L1 RDBMS , L2 RDBMS

Perform the following to revoke access from PUBLIC.
1. Connect to the DB2 database.

```text
db2 => connect to $DB2INSTANCE user $USERNAME using $PASSWORD
```

2. Run the following command from the DB2 command window:

```text
db2 => REVOKE SELECT ON SYSCAT.SEQUENCEAUTH FROM PUBLIC
```

## 6.26 Restrict Access to SYSCAT.STATEMENTS (Scored)

Level: L1 RDBMS , L2 RDBMS

Perform the following to revoke access from PUBLIC.
1. Connect to the DB2 database.

```text
db2 => connect to $DB2INSTANCE user $USERNAME using $PASSWORD
```

2. Run the following command from the DB2 command window:

```text
db2 => REVOKE SELECT ON SYSCAT.STATEMENTS FROM PUBLIC
```

## 6.27 Restrict Access to SYSCAT.PROCEDURES (Scored)

Level: L1 RDBMS , L2 RDBMS

Perform the following to revoke access from PUBLIC.
1. Connect to the DB2 database.

```text
db2 => connect to $DB2INSTANCE user $USERNAME using $PASSWORD
```

2. Run the following command from the DB2 command window:

```text
db2 => REVOKE SELECT ON SYSCAT.PROCEDURES FROM PUBLIC
```

## 6.28 Restrict Access to SYSCAT.TABAUTH (Scored)

Level: L1 RDBMS , L2 RDBMS

Perform the following to revoke access from PUBLIC.
1. Connect to the DB2 database.

```text
db2 => connect to $DB2INSTANCE user $USERNAME using $PASSWORD
```

2. Run the following command from the DB2 command window:

```text
db2 => REVOKE SELECT ON SYSCAT.TABAUTH FROM PUBLIC
```

## 6.29 Restrict Access to SYSCAT.TBSPACEAUTH (Scored)

Level: L1 RDBMS , L2 RDBMS

Perform the following to revoke access from PUBLIC.
1. Connect to the DB2 database.

```text
db2 => connect to $DB2INSTANCE user $USERNAME using $PASSWORD
```

2. Run the following command from the DB2 command window:

```text
db2 => REVOKE SELECT ON SYSCAT.TBSPACEAUTH FROM PUBLIC
```

## 6.30 Restrict Access to Tablespaces (Scored)

Level: L1 RDBMS , L2 RDBMS

Perform the following to revoke access from PUBLIC.
1. Connect to the DB2 database.

```text
db2 => connect to $DB2INSTANCE user $USERNAME using $PASSWORD
```

2. Run the following command from the DB2 command window:

```text
db2 => REVOKE USE OF TABLESPACE [$tablespace_name] FROM PUBLIC
```

## 6.31 Restrict Access to SYSCAT.MODULEAUTH (Scored)

Level: L1 RDBMS , L2 RDBMS

Perform the following to revoke access from PUBLIC.
1. Connect to the DB2 database.

```text
db2 => connect to $DB2DATABASE user $USERNAME using $PASSWORD
```

2. Run the following command from the DB2 command window:

```text
db2 => revoke select on syscat.moduleauth from public
```

## 6.32 Restrict Access to SYSCAT.VARIABLEAUTH (Scored)

Level: L1 RDBMS , L2 RDBMS

Perform the following to revoke access from PUBLIC.
1. Connect to the DB2 database.

```text
db2 => connect to $DB2DATABASE user $USERNAME using $PASSWORD
```

2. Run the following command from the DB2 command window:

```text
db2 => revoke select on syscat.variableauth from public
```

## 6.33 Restrict Access to SYSCAT.WORKLOADAUTH (Scored)

Level: L1 RDBMS , L2 RDBMS

Perform the following to revoke access from PUBLIC.
1. Connect to the DB2 database.

```text
db2 => connect to $DB2DATABASE user $USERNAME using $PASSWORD
```

2. Run the following command from the DB2 command window:

```text
db2 => db2 => revoke select on syscat.workloadauth from public
```

## 6.34 Restrict Access to SYSCAT.XSROBJECTAUTH (Scored)

Level: L1 RDBMS , L2 RDBMS

Perform the following to revoke access from PUBLIC.
1. Connect to the DB2 database.

```text
db2 => connect to $DB2DATABASE user $USERNAME using $PASSWORD
```

2. Run the following command from the DB2 command window:

```text
db2 => revoke select on syscat.xsrmoduleauth from public
```

## 6.35 Restrict Access to SYSIBMADM.OBJECTOWNERS (Scored)

Level: L1 RDBMS , L2 RDBMS

Perform the following to revoke access from PUBLIC.
1. Connect to the DB2 database.

```text
db2 => connect to $DB2DATABASE user $USERNAME using $PASSWORD
```

2. Run the following command from the DB2 command window:

```text
db2 => revoke select on SYSIBMADM.OBJECTOWNERS from public
```

## 6.36 Restrict Access to SYSIBMADM.PRIVILEGES (Scored)

Level: L1 RDBMS , L2 RDBMS

Perform the following to revoke access from PUBLIC.
1. Connect to the DB2 database.

```text
db2 => connect to $DB2DATABASE user $USERNAME using $PASSWORD
```

2. Run the following command from the DB2 command window:

```text
db2 => revoke select on SYSIBMADM.PRIVILEGES from public
```

## 7.1 Establish an administrator group (Scored)

Level: L2

Define a valid group name for the SYSADM group.
1. Attach to the DB2 database.

```text
db2 => attach to $DB2INSTANCE
```

2. Run the following command from the DB2 command window:

```text
db2 => update database manager configuration using sysadm_group <sys
admin group name>
```

## 7.2 Establish a system control group (Scored)

Level: L2

Define a valid group name for the SYSCTRL group. Note: This parameter does not apply to
Windows platforms.
1. Attach to the DB2 database.

```text
db2 => attach to $DB2INSTANCE
```

2. Run the following command from the DB2 command window:

```text
db2 => update database manager configuration using sysctrl_group <sys
control group name>
```

## 7.3 Establish a system maintenance group (Scored)

Level: L1

Define a valid group name for the SYSMAINT group. Note: This parameter does not apply to
Windows platforms.
1. Attach to the DB2 database.

```text
db2 => attach to $DB2INSTANCE
```

2. Run the following command from the DB2 command window:

```text
db2 => update database manager configuration using sysmaint_group <sys maintenance group name>
```

## 7.4 Establish a system monitoring group (Scored)

Level: L1

Define a valid group name for the SYSMON group.
1. Attach to the DB2 database.

```text
db2 => attach to $DB2INSTANCE
```

2. Run the following command from the DB2 command window:

```text
db2 => update database manager configuration using sysmon_group <sys
monintor group name>
```

## 7.5 Secure the security administrator role (Scored)

Level: L1

Revoke this permission from any unauthorized users.
1. Connect to the DB2 database.

```text
db2 => connect to $DB2INSTANCE user $USERNAME using $PASSWORD
```

2. Run the following command from the DB2 command window:

```text
db2 => REVOKE SECADM ON DATABASE FROM USER <username>
```

## 7.6 Secure the database administration role (Scored)

Level: L1

Revoke this permission from any unauthorized users.
1. Connect to the DB2 database.

```text
db2 => connect to $DB2INSTANCE user $USERNAME using $PASSWORD
```

2. Run the following command from the DB2 command window:

```text
db2 db2 => REVOKE SECADM ON DATABASE FROM USER <username>
```

## 7.7 Secure the create table role (Scored)

Level: L1

Revoke this permission from any unauthorized users.
1. Connect to the DB2 database.

```text
db2 => connect to $DB2INSTANCE user $USERNAME using $PASSWORD
```

2. Run the following command from the DB2 command window:

```text
db2 => REVOKE CREATETAB ON DATABASE FROM USER <username>
```

## 7.8 Secure the bind application role (Scored)

Level: L1

Revoke this permission from any unauthorized users.
1. Connect to the DB2 database.

```text
db2 => connect to $DB2INSTANCE user $USERNAME using $PASSWORD
```

2. Run the following command from the DB2 command window:

```text
db2 => REVOKE BINDADD ON DATABASE FROM USER <username>
```

## 7.9 Secure the connect role (Scored)

Level: L1

Revoke this permission from any unauthorized users.
1. Connect to the DB2 database.

```text
db2 => connect to $DB2INSTANCE user $USERNAME using $PASSWORD
```

2. Run the following command from the DB2 command window:

```text
db2 => REVOKE CONNECT ON DATABASE FROM USER <username>
```

## 7.10 Secure the NOFENCE role (Scored)

Level: L1

Revoke this permission from any unauthorized users.
1. Connect to the DB2 database.

```text
db2 => connect to $DB2INSTANCE user $USERNAME using $PASSWORD
```

2. Run the following command from the DB2 command window:

```text
db2 => REVOKE CREATE_NOT_FENCED_ROUTINE ON DATABASE FROM USER
<username>
```

## 7.11 Secure the implicit schema role (Scored)

Level: L1

Revoke this permission from any unauthorized users.
1. Connect to the DB2 database.

```text
db2 => connect to $DB2INSTANCE user $USERNAME using $PASSWORD
```

2. Run the following command from the DB2 command window:

```text
db2 => REVOKE IMPLICIT_SCHEMA ON DATABASE FROM USER <username>
```

## 7.12 Secure the load role (Scored)

Level: L1

Revoke this permission from any unauthorized users.
1. Connect to the DB2 database.

```text
db2 => connect to $DB2INSTANCE user $USERNAME using $PASSWORD
```

2. Run the following command from the DB2 command window:

## 7.13 Secure the external routine role (Scored)

Level: L1

Revoke this permission from any unauthorized users.
1. Connect to the DB2 database.

```text
db2 => connect to $DB2INSTANCE user $USERNAME using $PASSWORD
```

2. Run the following command from the DB2 command window:

```text
db2 => REVOKE CREATE_EXTERNAL_ROUTINE ON DATABASE FROM USER <username>
```

## 7.14 Secure the QUIESCECONNECT role (Scored)

Level: L1

Revoke this permission from any unauthorized users.
1. Connect to the DB2 database.

```text
db2 => connect to $DB2INSTANCE user $USERNAME using $PASSWORD
```

2. Run the following command from the DB2 command window:

```text
db2 => REVOKE QUIESCE_CONNECT ON DATABASE FROM USER <username>
```

## 7.15 Secure the SQLADM authority (Scored)

Level: L1

Revoke SQLADM authority from any unauthorized users.

```text
REVOKE SQLADM ON DATABASE FROM USER <username>
```

## 7.16 Secure the DATAACCESS authority (Scored)

Level: L1

Revoke DATAACCESS authority from any unauthorized users.

```text
REVOKE DATAACCESS ON DATABASE FROM USER <username>
```

## 7.17 Secure the ACCESSCTRL authority (Scored)

Level: L1

Revoke ACCESSCTRL authority from any unauthorized users.

```text
REVOKE ACCESSCTRL ON DATABASE FROM USER <username>
```

## 7.18 Secure the WLMADM authority (Scored)

Level: L1

Revoke any user who should NOT have WLMADM authority:

```text
REVOKE WLMADM ON DATABASE FROM USER <username>
```

## 8.1 Restrict access to starting and stopping DB2 instances (Not Scored)

Level: L1

1. Connect to the host
2. Review users and groups that have access to start and stop the DB2 instance
3. Revoke access from any unnecessary users.

## 8.2 Restrict access to starting and stopping the DB2 administration server (Not Scored)

Level: L2

1. Connect to the host
2. Review users and groups that have access to start and stop the DB2 instance
3. Revoke access from any unnecessary users.

## 8.3 Remove unused schemas (Not Scored)

Level: L1

Perform the following commands to remove unused schemas:
1. Connect to the DB2 instance.

```text
db2 => connect to $DB2DATABASE user $USERNAME using $PASSWORD
```

2. Run the following command from the DB2 command window:

```text
db2 => drop scheme  restrict
```

3. Remove the unused schemas.

## 8.4 Review system tablespaces for user data (Not Scored)

Level: L1

Drop, migrate, or otherwise remove all user data objects (tables, schemas, etc.) from within
the system tablespaces. Also, revoke write access for the system tablespaces for all users.
Note that these actions may cause loss of data and functionality for users.
1. Connect to the DB2 database.

```text
db2 => connect to $DB2DATABASE user $USERNAME using $PASSWORD
```

2. Review unused users and user objects that are stored in the system tablespaces.
Perform the appropriate actions to remediate the identified issues.

## 8.5 Remove default databases (Scored)

Level: L1 RDBMS , L2 RDBMS

To drop sample databases:
1. Connect to the DB2 database.
2. Run the following command from the DB2 command window:

```text
db2 => drop database sample
```

## 8.6 Enable SSL communication with LDAP server (Scored)

Level: L1

Update the parameter value:
1. Connect to the DB2 host.
2. Edit the IBMLDAPSecurity.ini file
3. Add or modify the file to include the following parameter:

```text
ENABLE_SSL = TRUE
```

Notes:
The file is located under INSTANCE_HOME/sqllib/cfg/, for Unix; and %DB2PATH%\cfg\, for
MS Windows.

## 8.7 Secure the permissions of the IBMLDAPSecurity.ini file (Scored)

Level: L1

For Windows:
1. Connect to the DB2 host
2. Right-click over the file directory
3. Choose Properties
4. Select the Security tab
5. Select all non-administrator accounts and revoke the Full Control authority
For Linux:
1. Connect to the DB2 host
2. Change to the file directory
3. Change the permission level of the directory

```text
OS => chmod –R 740
```

## 8.8 Secure the permissions of the SSLconfig.ini file (Scored)

Level: L1

For Windows:
1. Connect to the DB2 host
2. Right-click over the file directory
3. Choose Properties
4. Select the Security tab
5. Select all non-administrator accounts and revoke the Full Control authority
For Linux:
1. Connect to the DB2 host
2. Change to the file directory
3. Change the permission level of the directory

```text
OS => chmod –R 740
```

## 9.1 Review the roles (Scored)

Level: L1 RDBMS , L2 RDBMS

To remove a role from the database:
1. Attach to a DB2 Instance:

```text
db2 => attach to $DB2INSTANCE
```

2. Connect to DB2 database:

```text
db2 => connect to $DBNAME
```

3. Run the following:

```text
db2 => drop role <role name>
```

## 9.2 Review the role members (Scored)

Level: L1 RDBMS , L2 RDBMS

To remove a member from a particular role:
1. Attach to a DB2 Instance:

```text
db2 => attach to $DB2INSTANCE
```

2. Connect to DB2 database:

```text
db2 => connect to $DBNAME
```

3. Run the following:

```text
db2 => revoke role <role name> from <role member>
```

## 9.3 Review nested roles (Scored)

Level: L2

To remove a nested role, perform the following:
1. Attach to DB2 Instance:

```text
db2 => attach to $DB2INSTANCE
```

2. Connect to DB2 database:

```text
db2 => connect to $DBNAME
```

3. Run the following:

```text
db2 => revoke role <role name> from role <role>
```

## 9.4 Review roles granted to PUBLIC (Scored)

Level: L1 RDBMS , L2 RDBMS

To remove PUBLIC from a particular role:
1. Attach to a DB2 Instance:

```text
db2 => attach to $DB2INSTANCE
```

2. Connect to DB2 database:

```text
db2 => connect to $DBNAME
```

3. Run the following:

```text
db2 => revoke role <role name> from PUBLIC
```

## 9.5 Review role grantees with the WITH ADMIN OPTION clause (Scored)

Level: L2

1. Attach to DB2 Instance:

```text
db2 => attach to $DB2INSTANCE
```

2. Connect to DB2 database:

```text
db2 => connect to $DBNAME
```

3. Perform the following command:

```text
db2=> revoke admin option for role <role name> from user <user name>
```

10 DB2 Utilities and Tools

## 10.1 Restrict access to the DB2 Control Center (Not Scored)

Level: L1

To revoke access to the DB2 Control Center:
1. Connect to the host
2. Review users and groups that have access to start the DB2 Control Center
3. Revoke access from any unnecessary users.

## 10.2 Restrict access to the DB2 Configuration Assistant utility (Not Scored)

Level: L1

To revoke access to the DB2 Configuration Assistant from unnecessary users and groups:
1. Connect to the host
2. Review users and groups that have access to start the DB2 Configuration Assistant.
3. Revoke access from unnecessary users and groups.

## 10.3 Restrict access to the DB2 Health Monitor utility (Not Scored)

Level: L1

To revoke access to the DB2 Health Monitor from any unnecessary users and groups:
1. Connect to the host
2. Review users and groups that have access to start the DB2 Health Center
3. Revoke access from any unnecessary users and groups.

## 10.4 Restrict access to the DB2 Activity Monitor utility (Not Scored)

Level: L1

To revoke access to the DB2 Activity Monitor from any unnecessary users and groups:
1. Connect to the host
2. Review users and groups that have access to start the DB2 Activity Monitor
3. Revoke access from all unnecessary users and groups.
Appendix: Summary Table
Control Set
Correctly
Yes No
1 Installation and Patches
1.1 Install the latest fix packs (Scored)  
1.2 Use IP address rather than hostname (Scored)  
1.3 Leverage the least privilege principle (Not Scored)  
1.4 Use non-default account names (Scored)  
2 DB2 Directory and File Permissions
2.1 Secure the DB2 Runtime Library (Scored)  
2.2 Secure the database container directory (Scored)  
2.3 Set umask value for DB2 admin user .profile file (Scored)  
3 DB2 Configurations
3.1 DB2 Instance Parameter Settings
3.1.1 Enable audit buffer (Scored)  
3.1.2 Encrypt user data across the network (Scored)  
3.1.3 Require explicit authorization for cataloging (Scored)  
3.1.4 Disable data links support (Scored)  
3.1.5 Secure default database location (Scored)  
3.1.6 Secure permissions for default database file path (Scored)  
3.1.7 Set diagnostic logging to capture errors and warnings
 
(Scored)
3.1.8 Secure all diagnostic logs (Scored)  
3.1.9 Require instance name for discovery requests (Scored)  
3.1.10 Disable instance discoverability (Scored)  
3.1.11  Authenticate federated users at the instance level (Scored)  
3.1.12 Enable instance health monitoring (Scored)  
3.1.13 Retain fenced model processes (Scored)  
3.1.14 Set maximum connection limits (Scored)  
3.1.15 Set administrative notification level (Scored)  
3.1.16 Enable server-based authentication (Scored)  
3.1.17 Reserve the desired port number or name for incoming
 
connection requests (Scored)
3.1.18 Reserve the desired port number or name for incoming SSL
 
connections (Scored)
3.2 DB2 Database Configuration Parameters
3.2.1 Set failed archive retry delay (Scored)  
3.2.2 Set the database instance to auto-restart after abnormal
 
termination (Scored)
3.2.3 Disable database discovery (Scored)  
3.2.4 Secure permissions for the primary archive log location
 
(Scored)
3.2.5 Secure permissions for the secondary archive log location
 
(Scored)
3.2.6 Secure permissions for the tertiary archive log location
 
(Scored)
3.2.7 Secure permissions for the log mirror location (Scored)  
3.2.8 Establish retention set size for backups (Scored)  
3.2.9 Set archive log failover retry limit (Scored)  
3.3 Database Administration Server Settings
3.3.1 Establish DAS administrative group (Scored)  
3.3.2 Set a generic system name (Scored)  
3.3.3 Disable DAS discoverability (Scored)  
3.3.4 Prevent execution of expired tasks (Scored)  
3.3.5 Secure the JDK 32-bit runtime library (Scored)  
3.3.6 Secure the JDK 64-bit runtime library (Scored)  
3.3.7 Disable unused task scheduler (Scored)  
4 Label-Based Access Controls (LBAC)
4.1 Enforce label-based access controls implementation (Not
 
Scored)
4.2 Review security rule exemptions (Not Scored)  
4.3 Review security label components (Not Scored)  
4.4 Review security label policies (Not Scored)  
4.5 Review security labels (Not Scored)  
5 Database Maintenance
5.1 Enable backup redundancy (Not Scored)  
5.2 Protect backups (Not Scored)  
5.3 Enable automatic database maintenance (Scored)  
5.4 Schedule Runstat and Reorg (Not Scored)  
6 Database Objects
6.1 Restrict Access to SYSCAT.AUDITPOLICIES (Scored)  
6.2 Restrict Access to SYSCAT.AUDITUSE (Scored)  
6.3 Restrict Access to SYSCAT.DBAUTH (Scored)  
6.4 Restrict Access to SYSCAT.COLAUTH (Scored)  
6.5 Restrict Access to SYSCAT.EVENTS (Scored)  
 6.6 Restrict Access to SYSCAT.EVENTTABLES (Scored)
 6.7 Restrict Access to SYSCAT.ROUTINES (Scored)
6.8 Restrict Access to SYSCAT.INDEXAUTH (Scored)  
6.9 Restrict Access to SYSCAT.PACKAGEAUTH (Scored)  
6.10 Restrict Access to SYSCAT.PACKAGES (Scored)  
6.11 Restrict Access to SYSCAT.PASSTHRUAUTH (Scored)  
6.12 Restrict Access to SYSCAT.SECURITYLABELACCESS (Scored)  
6.13 Restrict Access to  
SYSCAT.SECURITYLABELCOMPONENTELEMENTS (Scored)
6.14 Restrict Access to SYSCAT.SECURITYLABELCOMPONENTS
 
(Scored)
6.15 Restrict Access to SYSCAT.SECURITYLABELS (Scored)  
6.16 Restrict Access to SYSCAT.SECURITYPOLICIES (Scored)  
6.17 Restrict Access to
 
SYSCAT.SECURITYPOLICYCOMPONENTRULES (Scored)
6.18 Restrict Access to SYSCAT.SECURITYPOLICYEXEMPTIONS
 
(Scored)
6.19 Restrict Access to SYSCAT.SURROGATEAUTHIDS (Scored)  
6.20 Restrict Access to SYSCAT.ROLEAUTH (Scored)  
6.21 Restrict Access to SYSCAT.ROLES (Scored)  
6.22 Restrict Access to SYSCAT.ROUTINEAUTH (Scored)  
6.23 Restrict Access to SYSCAT.SCHEMAAUTH (Scored)  
6.24 Restrict Access to SYSCAT.SCHEMATA (Scored)  
6.25 Restrict Access to SYSCAT.SEQUENCEAUTH (Scored)  
6.26 Restrict Access to SYSCAT.STATEMENTS (Scored)  
6.27 Restrict Access to SYSCAT.PROCEDURES (Scored)  
6.28 Restrict Access to SYSCAT.TABAUTH (Scored)  
6.29 Restrict Access to SYSCAT.TBSPACEAUTH (Scored)  
6.30      Restrict Access to Tablespaces (Scored)  
 6.31 Restrict Access to SYSCAT.MODULEAUTH (Scored)
6.32 Restrict Access to SYSCAT.VARIABLEAUTH (Scored)  
6.33 Restrict Access to SYSCAT.WORKLOADAUTH (Scored)  
6.34 Restrict Access to SYSCAT.XSROBJECTAUTH (Scored)  
6.35 Restrict Access to SYSIBMADM.OBJECTOWNERS (Scored)  
6.36 Restrict Access to SYSIBMADM.PRIVILEGES (Scored)  
7 Entitlements
7.1 Establish an administrator group (Scored)  
7.2 Establish a system control group (Scored)  
7.3 Establish a system maintenance group (Scored)  
7.4 Establish a system monitoring group (Scored)  
7.5 Secure the security administrator role (Scored)  
7.6 Secure the database administration role (Scored)  
7.7 Secure the create table role (Scored)  
7.8 Secure the bind application role (Scored)  
7.9 Secure the connect role (Scored)  
7.10 Secure the NOFENCE role (Scored)  
7.11 Secure the implicit schema role (Scored)  
7.12 Secure the load role (Scored)  
7.13 Secure the external routine role (Scored)  
7.14 Secure the QUIESCECONNECT role (Scored)  
7.15 Secure the SQLADM authority (Scored)  
7.16 Secure the DATAACCESS authority (Scored)  
7.17 Secure the ACCESSCTRL authority (Scored)  
7.18 Secure the WLMADM authority (Scored)  
8 General Policy and Procedures
8.1 Restrict access to starting and stopping DB2 instances (Not
 
Scored)
8.2 Restrict access to starting and stopping the DB2
 
administration server (Not Scored)
8.3 Remove unused schemas (Not Scored)  
8.4 Review system tablespaces for user data (Not Scored)  
 8.5 Remove default databases (Scored)
8.6 Enable SSL communication with LDAP server (Scored)  
8.7 Secure the permissions of the IBMLDAPSecurity.ini file
 
(Scored)
8.8 Secure the permissions of the SSLconfig.ini file (Scored)  
9 DB2 Roles
9.1 Review the roles (Scored)  
9.2 Review the role members (Scored)  
9.3 Review nested roles (Scored)  
9.4 Review roles granted to PUBLIC (Scored)  
9.5 Review role grantees with the WITH ADMIN OPTION clause
 
(Scored)
10 DB2 Utilities and Tools
10.1 Restrict access to the DB2 Control Center (Not Scored)  
10.2 Restrict access to the DB2 Configuration Assistant utility (Not
 
Scored)
10.3 Restrict access to the DB2 Health Monitor utility (Not Scored)  
10.4 Restrict access to the DB2 Activity Monitor utility (Not
 
Scored)
Appendix: Change History
Date Version Changes for this version
11-05-2009 1.0.0 Initial Public Release
12-31-2009 1.1.0 - Section 1.0.2: Updated Rationale -
Section 1.0.3: Updated Description -
Section 1.0.4: Added a warning note
before the Remediation step - Section
2.0.1: Changed remediation section,
step #3 from 744 to 740 - Section
2.0.2: Updated Rationale - Section 3.
12-31-2011 1.2.0 Resolved technical and grammatical
issues throughout document. Ticket
details available here.
04-04-2016 2.0.0 Initial release.
12-15-2016 3.0.0 Merged sections/recommendations
from v1.2.0 with those from v2.0.0.
12-30-2016 3.0.0 Planned Update
01-17-2017 3.0.1 Corrected typo in audit procedure for
6.15, changed ‘SECURITYLABELS’ to
‘SECURITYLABELCOMPONENTS’
01-17-2017 3.0.1 Corrected type in 7.7, changed all
instance of ‘creatab’ to ‘createtab’
