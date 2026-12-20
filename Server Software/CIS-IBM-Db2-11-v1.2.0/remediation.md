# Remediation steps - CIS IBM Db2 11 Benchmark v1.2.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1.1 Install Available Updates (Manual)

Level: L1

Apply the latest fix pack as offered from IBM.

## 2.1 Prevent Database Users from Logging into the Operating System (Manual)

Level: L1

The steps to accomplish this differ per OS and even the level of OS.
RHEL 7
Run the following commands as root:
1. Modify the file /etc/security/access.conf
2. Add users who are allowed to log into the OS with a +

```text
+ : <user1> <user2>
```

Add a deny all rule as the last rule to prevent other users not explicitly allowed to
log in, which would apply to database users:

```text
- : ALL : ALL
```

3. Modify the file /etc/sysconfig/authconfig
4. Ensure the following line is set to yes

```text
USEPAMACCESS=yes
```

5. Run this command to update the auth configuration:

```text
$ authconfig --updateall
```

Using these steps will ensure that account required pam_access.so is placed into
the file /etc/pam.d/system-auth and the access list will be enforced for OS login.
RHEL 8
Run the following commands as root:
1. Modify the file /etc/security/access.conf
2. Add users who are allowed to log into the OS with a +

```text
+ : <user1> <user2>
```

Add a deny all rule as the last rule to prevent other users not explicitly allowed to
log in, which would apply to database users:

```text
- : ALL : ALL
```

3. Run this command to update the auth configuration:

```text
$ authselect enable-feature with-pamaccess
```

Using these steps will ensure that account required pam_access.so is placed into
the file /etc/pam.d/system-auth and the access list will be enforced for OS login.
AIX
1. Ensure appropriate users are explicitly listed as being allowed to log into the
system. It is important that you have users listed with privilege to rlogin so that
you do not lock yourself out of the system. Modify the file /etc/security/user,
and for each user allowed to log in, find their stanza and add the following line:

```text
rlogin = true
```

2. Modify the default stanza to indicate the default value is that users are not able to
login

```text
rlogin = false
```

3. Ensure the DB2LOGINRESTRICTIONS registry variable is set to a value of LOCAL
(the default if not specified) or NONE. Setting a value of NETWORK will return an
error during Db2 authentication for any user with rlogin set to false. You can
check this value as the instance owner by issuing the command:

```text
$ db2set | grep DB2LOGINRESTRICTIONS
```

4. To change the value, use the command:

```text
db2set DB2LOGINRESTRICTIONS=LOCAL
```

Windows
The remediation should only be followed for these scenarios:
1. You are using Db2 11.5 or later
2. You are using Db2 11.1 or prior and do not have local accounts that are
members of the Administrator group. Following these changes will prevent local
accounts that are members of the Administrator group from connecting to the
database.
Follow these steps:
To establish the recommended configuration via Group Policy, configure the following
UI path:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Access this computer from the network
```

Ensure these two values are present in the setting, and if not follow the remediation:
1. Guests
2. Local account and member of Administrators group.
For Db2 11.5 and later, set the DB2_WINDOWS_LOGON_TYPE to DEFINITION. This setting
controls how Db2 authenticates users when they connect. Local users must hold the
right "Allow log on locally" and not be part of the "Deny log on locally". Domain users
must hold the right "Access this computer from the network" and not be part of "Deny
access to this computer from the network". This setting will ensure that local users are
authenticated when connecting to Db2 according to their ability to log on locally, and not
through the default value of accessing this computer from the network.
Issue the following command

```text
db2set DB2_WINDOW_LOGON_TYPE=DEFINITION
```

## 3.1.1 Require Explicit Authorization for Cataloging (CATALOG_NOAUTH) (Automated)

Level: L1

Perform the following to require explicit authorization to catalog and uncatalog
databases and nodes.
1. Attach to the Db2 instance

```text
db2 => attach to <db2instance>
```

2. Run the following command:

```text
db2 => update database manager configuration using catalog_noauth no
```

## 3.1.2 Secure Permissions for Default Database File Path (DFTDBPATH) (Automated)

Level: L1

For Windows and Linux:
1. Attach to the Db2 instance.

```text
db2 => attach to <db2instance>
```

2. Run the following command to change the default file path, if necessary:

```text
db2 => update database manager configuration using dftdbpath <valid
directory>
```

Additional steps for Windows:
1. Connect to the Db2 host
2. Right-click over the directory used as the default file path
3. Choose Properties
4. Select the Security tab
5. Assign ownership of the directory to the Db2 Administrator
6. Grant all Db2 administrator accounts the Full Control authority
7. Grant only read and execute privileges to all other users (revoke all other
privileges)
Additional steps for Linux:
1. Connect to the Db2 host
2. Change to the directory used as the default file path
3. Assign the Db2 Administrator to be the owner of the directory using the chown
command
4. Change the permissions for the directory

```text
$ chmod -R 755
```

## 3.1.3 Set Diagnostic Logging to Capture Errors and Warnings (DIAGLEVEL) (Automated)

Level: L1

1. Attach to the Db2 instance

```text
db2 => attach to <db2instance>
```

2. Run the following command:

```text
db2 => update database manager configuration using diaglevel 3
```

## 3.1.4 Secure Permissions for All Diagnostic Logs (DIAGPATH) (Automated)

Level: L1

For Windows and Linux
To change the directory for the diagnostic logs:
1. Attach to the Db2 instance

```text
db2 => attach to <db2instance>
```

2. Run the following command:

```text
db2 => update database manager configuration using diagpath <valid
directory>
```

Additional steps for Windows:
1. Connect to the Db2 host
2. Right-click over the diagnostic log directory
3. Choose Properties
4. Select the Security tab
5. Grant the Full Control authority to all Db2 administrator accounts
6. Grant only read and execute privileges to all other accounts (revoke any other
privileges)
Additional steps for Linux:
1. Connect to the Db2 host
2. Change to the diagnostic log directory
3. Change the permissions of the directory

```text
$ chmod -R 3777 .
```

## 3.1.5 Secure Permissions for Alternate Diagnostic Log Path (ALT_DIAGPATH) (Automated)

Level: L1

For Windows and Linux
To change the directory for the diagnostic logs:
1. Attach to the Db2 instance

```text
db2 => attach to <db2instance>
```

2. Run the following command:

```text
db2 => update database manager configuration using ALT_DIAGPATH <valid
directory>
```

Additional steps for Windows:
1. Connect to the Db2 host
2. Right-click over the diagnostic log directory
3. Choose Properties
4. Select the Security tab
5. Grant the Full Control authority to all Db2 administrator accounts
6. Grant only read and execute privileges to all other accounts (revoke any other
privileges)
Additional steps for Linux:
1. Connect to the Db2 host
2. Change to the diagnostic log directory
3. Change the permissions of the directory

```text
$ chmod -R 3777 .
```

## 3.1.6 Disable Client Discovery Requests (DISCOVER) (Automated)

Level: L1

1. Run the following command:

```text
db2 => update database manager configuration using discover disable
```

## 3.1.7 Disable Instance Discoverability (DISCOVER_INST) (Automated)

Level: L1

1. Attach to the Db2 instance:

```text
db2 => attach to <db2instance>
```

2. Run the following command:

```text
db2 => update database manager configuration using discover_inst disable
```

## 3.1.8 Set Maximum Connection Limits (MAX_CONNECTIONS and MAX_COORDAGENTS) (Automated)

Level: L1

The default value for MAX_COORDAGENTS is AUTOMATIC(200). Allowable range is 1 to
64,000. The recommended value is 200, without the AUTOMATIC setting. The value of
200 is used as an example and is dependent on workload as discussed in the
Description.
The default value for MAX_CONNECTIONS is set to AUTOMATIC(-1). Allowable range is 1
to 64,000, or -1 for matching the value of MAX_COORDAGENTS. The recommended value
is -1 without AUTOMATIC. It is also acceptable to have a value for MAX_CONNECTIONS
that is greater than MAX_COORDAGENTS, such as 300, in order to turn on the Concentrator
feature.
Generally, both MAX_COORDAGENTS and MAX_CONNECTIONS should be configured within
the same statement, otherwise the error SQL6112N may be encountered. The following
command will set the MAX_COORDAGENTS to 200, as well as set the MAX_CONNECTIONS to
-1.
1. Attach to the Db2 instance

```text
db2 => attach to <db2instance>
```

2. Run the following command:

```text
db2 => update database manager configuration using max_coordagents 200 max_connections -1
```

## 3.1.9 Set Administrative Notification Level (NOTIFYLEVEL) (Automated)

Level: L1

1. Attach to the Db2 instance

```text
db2 => attach to <db2instance>
```

2. Run the following command:

```text
db2 => update database manager configuration using notifylevel 3
```

## 3.1.10 Secure the Java Development Kit Installation Path (JDK_PATH) (Automated)

Level: L1

For Windows and Linux:
1. Attach to the Db2 instance.

```text
db2 => attach to <db2instance>
```

2. Run the following command to change the JDK path, if necessary:

```text
db2 => update database manager configuration using
       jdk_path <valid directory>
```

Additional steps for Windows:
1. Connect to the Db2 host
2. Right-click over the directory used as the JDK path
3. Choose Properties
4. Select the Security tab
5. Assign ownership of the directory to the Db2 Administrator
6. Grant all Db2 administrator accounts the Full Control authority
7. Grant only read and execute privileges to all other users (revoke all other
privileges)
Additional steps for Linux:
1. Connect to the Db2 host as root
2. Change to the directory used as the JDK path
3. Assign bin to be the owner of the directory using the chown command
4. Change the permissions for the directory

```text
$ chmod -R 755
```

## 3.1.11 Secure the Python Runtime Path (PYTHON_PATH) (Automated)

Level: L1

For Windows and Linux:
1. Attach to the Db2 instance.

```text
db2 => attach to <db2instance>
```

2. Run the following command to change the Python path, if necessary:

```text
db2 => update database manager configuration using
       python_path <valid directory>
```

Additional steps for Windows:
1. Connect to the Db2 host
2. Right-click over the directory used as the Python path
3. Choose Properties
4. Select the Security tab
5. Assign ownership of the directory to the Db2 Administrator
6. Grant all Db2 administrator accounts the Full Control authority
7. Grant only read and execute privileges to all other users (revoke all other
privileges)
Additional steps for Linux:
1. Connect to the Db2 host as root
2. Change to the directory used as the Python path
3. Assign bin to be the owner of the directory using the chown command
4. Change the permissions for the directory

```text
$ chmod -R 755
```

## 3.1.12 Secure the R Runtime Path (R_PATH) (Automated)

Level: L1

For Windows and Linux:
1. Attach to the Db2 instance.

```text
db2 => attach to <db2instance>
```

2. Run the following command to change the R path, if necessary:

```text
db2 => update database manager configuration using
       r_path <valid directory>
```

Additional steps for Windows:
1. Connect to the Db2 host
2. Right-click over the directory used as the R path
3. Choose Properties
4. Select the Security tab
5. Assign ownership of the directory to the Db2 Administrator
6. Grant all Db2 administrator accounts the Full Control authority
7. Grant only read and execute privileges to all other users (revoke all other
privileges)
Additional steps for Linux:
1. Connect to the Db2 host as root
2. Change to the directory used as the R path
3. Assign bin to be the owner of the directory using the chown command
4. Change the permissions for the directory

```text
$ chmod -R 755
```

## 3.1.13 Secure the Communication Buffer Exit Library (COMM_EXIT_LIST) (Automated)

Level: L1

To change permissions of a file on Linux:

```text
chmod 755 <file>
```

To change permissions of a file on Windows:
1. Right-click on the file
2. Choose properties
3. Select the Security tab
4. Grant the Full Control authority to all Db2 administrator accounts
5. Grant only read and execute privileges to all other accounts (revoke any other
privileges)

## 3.2.1 Specify Secure Remote Shell Command (DB2RSHCMD) (Automated)

Level: L1

1. Follow the guidance on this page to create public and private keys for ssh:
2. https://www.ibm.com/docs/en/db2/11.5?topic=installation-enabling-execution-
remote-commands
3. Run the following command to set the DB2_RSHCMD registry variable to ssh:

```text
db2set DB2RSHCMD=ssh
```

## 3.2.2 Turn Off Remote Command Legacy Mode (DB2RCMD_LEGACY_MODE) (Automated)

Level: L1

Run the following command to set the DB2RCMD_LEGACY_MODE registry variable to OFF:

```text
db2set DB2RCMD_LEGACY_MODE=OFF
```

## 3.2.3 Disable Grants During Restore (DB2_RESTORE_GRANT_ADMIN_AUTHORITIES) (Automated)

Level: L1

Run the following command to set the DB2_RESTORE_GRANT_ADMIN_AUTHORITIES
registry variable to OFF:

```text
db2set DB2_RESTORE_GRANT_ADMIN_AUTHORITIES=OFF
```

## 3.2.4 Enable Extended Security (DB2_EXTSECURITY) (Automated)

Level: L1

Run the following command to enable extended security (consult documentation for
additional options as appropriate):

```text
db2extsec
```

## 3.2.5 Limit OS Privileges of Fenced Mode Process (DB2_LIMIT_FENCED_GROUP) (Automated)

Level: L1

Run the following command to set the DB2_LIMIT_FENCED_GROUP registry variable to
ON:

```text
db2set DB2_LIMIT_FENCED_GROUP=ON
```

## 3.3.1 Secure Db2 Runtime Library (Manual)

Level: L1

For Windows:
1. Connect to the Db2 host
2. Right-click on the NODE000x\sqldbdir directory
3. Choose Properties
4. Select the Security tab
5. Select all DB administrator accounts and grant them the Full Control authority
6. Select all other accounts and revoke all privileges other than Read and Execute
For Linux:
1. Connect to the Db2 host
2. Change to the /NODE000x/sqldbdir directory
3. Change the permission level of the directory to this recommended value

```text
$ chmod -R 755
```

## 3.3.2 Secure the Database Container Directory (Manual)

Level: L1

On Linux and AIX, set the privileges for the directory of the containers so that only the
instance owner has full access, and all other users have no access.
On Windows, set the privileges for the directory of the containers and the container files
so that only administrators, and if extended security is enabled members of the
DB2ADMINS group, have full access, and all other users have no access.

## 3.3.3 Set umask Value in the Db2 Instance Owner’s .profile (Automated)

Level: L1

Add umask 022 to the .profile file.

## 4.1.1 Creating the Database Without PUBLIC Grants (RESTRICTIVE) (Automated)

Level: L2+L1

There is no remediation for this parameter due to the fact that the placement of the
RESTRICTIVE clause happens within the CREATE DATABASE statement. Unless your
backup strategies allow for a complete overhaul of your environment where you are
able to recreate the database with the RESTRICTIVE clause, we do not recommend
changing this parameter. However, if you would like to align your database configuration
to that which the RESTRICTIVE clause would provide, please ensure the following:
1. SYSCAT.DBAUTH – Ensure PUBLIC is NOT granted the following authorities:
o CREATETAB
o BINDADD
o CONNECT
o IMPLICIT_SCHEMA
2. SYSCAT.TABAUTH – Ensure PUBLIC is NOT granted the following privileges:
o SELECT on all SYSCAT and SYSIBM tables
o SELECT and UPDATE on all SYSSTAT tables
o SELECT on the following views in schema SYSIBMADM:
▪ ALL_*
▪ USER_*
▪ ROLE_*
▪ SESSION_*
▪ DICTIONARY
▪ TAB
3. SYSCAT.ROUTINEAUTH – Ensure PUBLIC is NOT granted the following privileges:
o EXECUTE with GRANT on all procedures in schema SQLJ
o EXECUTE with GRANT on all functions and procedures in schema SYSFUN
o EXECUTE with GRANT on all functions and procedures in schema SYSPROC
o EXECUTE on all table functions in schema SYSIBM
o EXECUTE on all other procedures in schema SYSIBM
4. SYSCAT.MODULEAUTH – Ensure PUBLIC is NOT granted the following privileges:
o EXECUTE on the following modules in schema SYSIBMADM:
▪ DBMS_DDL
▪ DBMS_JOB
▪ DBMS_LOB
▪ DBMS_OUTPUT
▪ DBMS_SQL
▪ DBMS_STANDARD
▪ DBMS_UTILITY
5. SYSCAT.PACKAGEAUTH – Ensure PUBLIC is NOT granted the following privileges:
o BIND on all packages created in the NULLID schema
o EXECUTE on all packages created in the NULLID schema
6. SYSCAT.SCHEMAAUTH – Ensure PUBLIC` is NOT granted the following
privileges:
o CREATEIN on schema SQLJ
o CREATEIN on schema NULLID
7. SYSCAT.TBSPACEAUTH – Ensure PUBLIC is NOT granted the USE privilege on
table space USERSPACE1.
8. SYSCAT.WORKLOADAUTH – Ensure PUBLIC is NOT granted the USAGE privilege on
SYSDEFAULTUSERWORKLOAD.
9. SYSCAT.VARIABLEAUTH – Ensure PUBLIC is NOT granted the READ privilege on
schema global variables in the SYSIBM schema.

## 4.1.2 Set Failed Archive Retry Delay (ARCHRETRYDELAY) (Automated)

Level: L1

1. Connect to the Db2 database

```text
db2 => connect to <dbname>
```

2. To successfully set the ARCHRETRYDELAY within the 10-30 range, run the
following command:

```text
db2 => update database configuration using archretrydelay *nn* (where *nn* is a range between 10-30)
```

## 4.1.3 Auto-restart After Abnormal Termination (AUTORESTART) (Automated)

Level: L1

1. Connect to the Db2 database

```text
db2 => connect to <dbname>
```

2. Run the following command:

```text
db2 => update database configuration using autorestart on
```

## 4.1.4 Disable Database Discovery (DISCOVER_DB) (Automated)

Level: L1

1. Connect to the Db2 database

```text
db2 => connect to <dbname>
```

2. Run the following command:

```text
db2 => update database configuration using discover_db disable
```

## 4.1.5 Secure Permissions for the Primary Archive Log Location (LOGARCHMETH1) (Automated)

Level: L1

For Windows and Linux:
1. Attach to the Db2 instance.
2. Run the following command to change the primary archive log directory, if
necessary:

```text
db2 => update database configuration using
       logarchmeth1 <valid directory>
```

Additional steps for Windows (assuming that the logarchmeth1 parameter
includes DISK):
1. Connect to the Db2 host
2. Right-click on the primary archive log directory
3. Choose Properties
4. Select the Security tab
5. Grant all Db2 administrator accounts the Full Control authority
6. Grant all other accounts read and execute privileges only (revoke all other
privileges)
Additional steps for Linux (assuming that the logarchmeth1 parameter includes
DISK):
1. Connect to the Db2 host
2. Change to the primary archive log directory
3. Change the permissions for the directory

```text
$ chmod -R 755
```

## 4.1.6 Secure Permissions for the Secondary Archive Log Location (LOGARCHMETH2) (Automated)

Level: L1

For Windows and Linux:
1. Attach to the Db2 instance.
2. Run the following command to change the secondary archive log directory, if
necessary:

```text
db2 => update database configuration using
       logarchmeth2 <valid directory>
```

Additional steps for Windows (assuming that the logarchmeth2 parameter
includes DISK):
1. Connect to the Db2 host
2. Right-click on the secondary archive log directory
3. Choose Properties
4. Select the Security tab
5. Grant all Db2 administrator accounts the Full Control authority
6. Grant all other accounts read and execute privileges only (revoke all other
privileges)
Additional steps for Linux (assuming that the logarchmeth2 parameter includes
DISK):
1. Connect to the Db2 host
2. Change to the secondary archive log directory
3. Change the permissions for the directory

```text
$ chmod -R 755
```

## 4.1.7 Secure Permissions for the Tertiary Archive Log Location (FAILARCHPATH) (Automated)

Level: L1

For Windows and Linux:
1. Attach to the Db2 instance.
2. Run the following command to change the tertiary archive log directory, if
necessary:

```text
db2 => update database configuration using failarchpath
```

Additional steps for Windows (assuming that the failarchpath parameter
includes DISK):
1. Connect to the Db2 host
2. Right-click on the tertiary archive log directory
3. Choose Properties
4. Select the Security tab
5. Grant all Db2 administrator accounts the Full Control authority
6. Grant all other accounts read and execute privileges only (revoke all other
privileges)
For Linux (assuming that the failarchpath parameter includes DISK):
1. Connect to the Db2 host
2. Change to the tertiary archive log directory
3. Change the permissions for the directory

```text
$ chmod -R 755
```

## 4.1.8 Secure Permissions for the Log Mirror Location (MIRRORLOGPATH) (Automated)

Level: L1

For Windows and Linux:
1. Connect to the Db2 database

```text
db2 => connect to <dbname>
```

2. Run the following command to change the mirror log directory, if necessary:

```text
db2 => update database configuration using mirrorlogpath <valid
directory>
```

Additional steps for Windows:
1. Connect to the Db2 host
2. Right-click on the mirror log directory
3. Choose Properties
4. Select the Security tab
5. Grant all Db2 administrator accounts the Full Control authority
6. Grant all other accounts read and execute privileges only (revoke all other
privileges)
Additional steps for Linux:
1. Connect to the Db2 host
2. Change to the mirror log directory
3. Change the permissions for the directory

```text
$ chmod -R 755
```

## 4.1.9 Secure Permissions for the Log Overflow Location (OVERFLOWLOGPATH) (Manual)

Level: L1

For Windows and Linux:
1. Connect to the Db2 database

```text
db2 => connect to <dbname>
```

2. Run the following command to change the mirror log directory, if necessary:

```text
db2 => update database configuration using overflowlogpath <valid
directory>
```

Additional steps for Windows:
1. Connect to the Db2 host
2. Right-click on the overflow archive log directory
3. Choose Properties
4. Select the Security tab
5. Grant all Db2 administrator accounts the Full Control authority
6. Grant all other accounts read and execute privileges only (revoke all other
privileges)
Additional steps for Linux:
1. Connect to the Db2 host
2. Change to the overflow log directory
3. Change the permissions for the directory

```text
$ chmod -R 755
```

## 4.1.10 Establish Retention Set Size for Backups (NUM_DB_BACKUPS) (Manual)

Level: L1

1. Connect to the Db2 database

```text
db2 => connect to <dbname>
```

2. Run the following command:

```text
db2 => update database configuration using num_db_backups 12
```

## 4.1.11 Set Archive Log Failover Retry Limit (NUMARCHRETRY) (Automated)

Level: L1

1. Connect to the Db2 database

```text
db2 => connect to <dbname>
```

2. Run the following command:

```text
db2 => update database configuration using numarchretry 5
```

## 4.1.12 Set Maximum Number of Applications (MAXAPPLS) (Automated)

Level: L1

1. Connect to the Db2 database

```text
db2 => connect to <dbname>
```

2. If a single database is used in the instance, run the following command:

```text
db2 => update database configuration using maxappls AUTOMATIC
```

3. If multiple databases are used in the instance, determine appropriate values for
each database such that the sum of MAXAPPLS values equals the
MAX_CONNECTIONS database manager configuration parameter value (for
example 100 for each of 2 databases when MAX_CONNECTIONS is 200), and run
the following command:

```text
db2 => update database configuration using maxappls 200
```

## 4.1.13 Ensure a Secure Connect Procedure is Used (CONNECT_PROC) (Manual)

Level: L1

To turn off the connect proc, perform the following commands:
1. Connect to the Db2 database

```text
db2 => connect to <dbname>
```

2. Run the following command:

```text
db2 => update database configuration using
       connect_proc NULL IMMEDIATE
```

## 4.1.14 Specify a Secure Location for External Tables (EXTBL_LOCATION) (Manual)

Level: L1

To specify an external table location, perform the following commands:
1. Connect to the Db2 database

```text
db2 => connect to <dbname>
```

2. Run the following command:

```text
db2 => update database configuration using extbl_location <paths>
```

## 4.2.1 Restrict Access to SYSCAT.AUDITPOLICIES (Automated)

Level: L1

Perform the following to revoke access from PUBLIC.
1. Connect to the Db2 database.

```text
db2 => connect to <dbname>
```

2. Run the following command:

```text
db2 => REVOKE SELECT ON SYSCAT.AUDITPOLICIES FROM PUBLIC
```

## 4.2.2 Restrict Access to SYSCAT.AUDITUSE (Automated)

Level: L1

Revoke access from PUBLIC.
1. Connect to the Db2 database.

```text
db2 => connect to <dbname>
```

2. Run the following command:

```text
db2 => REVOKE SELECT ON SYSCAT.AUDITUSE FROM PUBLIC
```

## 4.2.3 Restrict Access to SYSCAT.COLAUTH (Automated)

Level: L1

Perform the following to revoke access from PUBLIC.
1. Connect to the Db2 database.

```text
db2 => connect to <dbname>
```

2. Run the following command:

```text
db2 => REVOKE SELECT ON SYSCAT.COLAUTH FROM PUBLIC
```

## 4.2.4 Restrict Access to SYSCAT.COLDIST (Automated)

Level: L1

Perform the following to revoke access from PUBLIC.
1. Connect to the Db2 database.

```text
db2 => connect to <dbname>
```

2. Run the following command:

```text
db2 => REVOKE SELECT ON SYSCAT.COLDIST FROM PUBLIC
```

## 4.2.5 Restrict Access to SYSCAT.COLGROUPDIST (Automated)

Level: L1

Perform the following to revoke access from PUBLIC.
1. Connect to the Db2 database.

```text
db2 => connect to <dbname>
```

2. Run the following command:

```text
db2 => REVOKE SELECT ON SYSCAT.COLGROUPDIST FROM PUBLIC
```

## 4.2.6 Restrict Access to SYSCAT.COLUMNS (Automated)

Level: L1

Perform the following to revoke access from PUBLIC.
1. Connect to the Db2 database.

```text
db2 => connect to <dbname>
```

2. Run the following command:

```text
db2 => REVOKE SELECT ON SYSCAT.COLUMNS FROM PUBLIC
```

## 4.2.7 Restrict Access to SYSCAT.CONTEXTATTRIBUTES (Automated)

Level: L1

Perform the following to revoke access from PUBLIC.
1. Connect to the Db2 database.

```text
db2 => connect to <dbname>
```

2. Run the following command:

```text
db2 => REVOKE SELECT ON SYSCAT.CONTEXTATTRIBUTES FROM PUBLIC
```

## 4.2.8 Restrict Access to SYSCAT.CONTEXTS (Automated)

Level: L1

Perform the following to revoke access from PUBLIC.
1. Connect to the Db2 database.

```text
db2 => connect to <dbname>
```

2. Run the following command:

```text
db2 => REVOKE SELECT ON SYSCAT.CONTEXTS FROM PUBLIC
```

## 4.2.9 Restrict Access to SYSCAT.CONTROLDEP (Automated)

Level: L1

Perform the following to revoke access from PUBLIC.
1. Connect to the Db2 database.

```text
db2 => connect to <dbname>
```

2. Run the following command:

```text
db2 => REVOKE SELECT ON SYSCAT.CONTROLDEP FROM PUBLIC
```

## 4.2.10 Restrict Access to SYSCAT.CONTROLS (Automated)

Level: L1

Perform the following to revoke access from PUBLIC.
1. Connect to the Db2 database.

```text
db2 => connect to <dbname>
```

2. Run the following command:

```text
db2 => REVOKE SELECT ON SYSCAT.CONTROLS FROM PUBLIC
```

## 4.2.11 Restrict Access to SYSCAT.DBAUTH (Automated)

Level: L1

Perform the following to revoke access from PUBLIC.
1. Connect to the Db2 database.

```text
db2 => connect to <dbname>
```

2. Run the following command:

```text
db2 => REVOKE SELECT ON SYSCAT.DBAUTH FROM PUBLIC
```

## 4.2.12 Restrict Access to SYSCAT.EVENTS (Automated)

Level: L1

Perform the following to revoke access from PUBLIC.
1. Connect to the Db2 database.

```text
db2 => connect to <dbname>
```

2. Run the following command:

```text
db2 => REVOKE SELECT ON SYSCAT.EVENTS FROM PUBLIC
```

## 4.2.13 Restrict Access to SYSCAT.EVENTTABLES (Automated)

Level: L1

Perform the following to revoke access from PUBLIC.
1. Connect to the Db2 database.

```text
db2 => connect to <dbname>
```

2. Run the following command:

```text
db2 => REVOKE SELECT ON SYSCAT.EVENTTABLES FROM PUBLIC
```

## 4.2.14 Restrict Access to SYSCAT.EXTERNALTABLEOPTIONS (Automated)

Level: L1

Perform the following to revoke access from PUBLIC.
1. Connect to the Db2 database.

```text
db2 => connect to <dbname>
```

2. Run the following command:

```text
db2 => REVOKE SELECT ON SYSCAT.EXTERNALTABLEOPTIONS FROM PUBLIC
```

## 4.2.15 Restrict Access to SYSCAT.INDEXAUTH (Automated)

Level: L1

Revoke access from PUBLIC.
1. Connect to the Db2 database.

```text
db2 => connect to <dbname>
```

2. Run the following command:

```text
db2 => REVOKE SELECT ON SYSCAT.INDEXAUTH FROM PUBLIC
```

## 4.2.16 Restrict Access to SYSCAT.MODULEAUTH (Automated)

Level: L1

Perform the following to revoke access from PUBLIC.
1. Connect to the Db2 database.

```text
db2 => connect to <dbname>
```

2. Run the following command:

```text
db2 => REVOKE SELECT ON SYSCAT.MODULEAUTH FROM PUBLIC
```

## 4.2.17 Restrict Access to SYSCAT.PACKAGEAUTH (Automated)

Level: L1

Perform the following to revoke access from PUBLIC.
1. Connect to the Db2 database.

```text
db2 => connect to <dbname>
```

2. Run the following command:

```text
db2 => REVOKE SELECT ON SYSCAT.PACKAGEAUTH FROM PUBLIC
```

## 4.2.18 Restrict Access to SYSCAT.PACKAGES (Automated)

Level: L1

Perform the following to revoke access from PUBLIC.
1. Connect to the Db2 database.

```text
db2 => connect to <dbname>
```

2. Run the following command:

```text
db2 => REVOKE SELECT ON SYSCAT.PACKAGES FROM PUBLIC
```

## 4.2.19 Restrict Access to SYSCAT.PASSTHRUAUTH (Automated)

Level: L1

Perform the following to revoke access from PUBLIC.
1. Connect to the Db2 database.

```text
db2 => connect to <dbname>
```

2. Run the following command:

```text
db2 => REVOKE SELECT ON SYSCAT.PASSTHRUAUTH FROM PUBLIC
```

## 4.2.20 Restrict Access to SYSCAT.ROLEAUTH (Automated)

Level: L1

Perform the following to revoke access from PUBLIC.
1. Connect to the Db2 database.

```text
db2 => connect to <dbname>
```

2. Run the following command:

```text
db2 => REVOKE SELECT ON SYSCAT.ROLEAUTH FROM PUBLIC
```

## 4.2.21 Restrict Access to SYSCAT.ROLES (Automated)

Level: L1

Perform the following to revoke access from PUBLIC.
1. Connect to the Db2 database.

```text
db2 => connect to <dbname>
```

2. Run the following command:

```text
db2 => REVOKE SELECT ON SYSCAT.ROLES FROM PUBLIC
```

## 4.2.22 Restrict Access to SYSCAT.ROUTINEAUTH (Automated)

Level: L1

Perform the following to revoke access from PUBLIC.
1. Connect to the Db2 database.

```text
db2 => connect to <dbname>
```

2. Run the following command:

```text
db2 => REVOKE SELECT ON SYSCAT.ROUTINEAUTH FROM PUBLIC
```

## 4.2.23 Restrict Access to SYSCAT.ROUTINES (Automated)

Level: L1

Perform the following to revoke access from PUBLIC.
1. Connect to the Db2 database.

```text
db2 => connect to <dbname>
```

2. Run the following command:

```text
db2 => REVOKE SELECT ON SYSCAT.ROUTINES FROM PUBLIC
```

## 4.2.24 Restrict Access to SYSCAT.SECURITYLABELACCESS (Automated)

Level: L1

Perform the following to revoke access from PUBLIC.
1. Connect to the Db2 database.

```text
db2 => connect to <dbname>
```

2. Run the following command:

```text
db2 => REVOKE SELECT ON SYSCAT.SECURITYLABELACCESS FROM PUBLIC
```

## 4.2.25 Restrict Access to SYSCAT.SECURITYLABELCOMPONENTELEMENTS (Automated)

Level: L1

Perform the following to revoke access from PUBLIC.
1. Connect to the Db2 database.

```text
db2 => connect to <dbname>
```

2. Run the following command:

```text
db2 => REVOKE SELECT ON SYSCAT.SECURITYLABELCOMPONENTELEMENTS
       FROM PUBLIC
```

## 4.2.26 Restrict Access to SYSCAT.SECURITYLABELCOMPONENTS (Automated)

Level: L1

Perform the following to revoke access from PUBLIC.
1. Connect to the Db2 database.

```text
db2 => connect to <dbname>
```

2. Run the following command:

```text
db2 => REVOKE SELECT ON SYSCAT.SECURITYLABELCOMPONENTS
       FROM PUBLIC
```

## 4.2.27 Restrict Access to SYSCAT.SECURITYLABELS (Automated)

Level: L1

Perform the following to revoke access from PUBLIC.
1. Connect to the Db2 database.

```text
db2 => connect to <dbname>
```

2. Run the following command:

```text
db2 => REVOKE SELECT ON SYSCAT.SECURITYLABELS FROM PUBLIC
```

## 4.2.28 Restrict Access to SYSCAT.SECURITYPOLICIES (Automated)

Level: L1

Perform the following to revoke access from PUBLIC.
1. Connect to the Db2 database.

```text
db2 => connect to <dbname>
```

2. Run the following command:

```text
db2 => REVOKE SELECT ON SYSCAT.SECURITYPOLICIES FROM PUBLIC
```

## 4.2.29 Restrict Access to SYSCAT.SECURITYPOLICYCOMPONENTRULES (Automated)

Level: L1

Perform the following to revoke access from PUBLIC.
1. Connect to the Db2 database.

```text
db2 => connect to <dbname>
```

2. Run the following command:

```text
db2 => REVOKE SELECT ON SYSCAT.SECURITYPOLICYCOMPONENTRULES
       FROM PUBLIC
```

## 4.2.30 Restrict Access to SYSCAT.SECURITYPOLICYEXEMPTIONS (Automated)

Level: L1

Perform the following to revoke access from PUBLIC.
1. Connect to the Db2 database.

```text
db2 => connect to <dbname>
```

2. Run the following command:

```text
db2 => REVOKE SELECT ON SYSCAT.SECURITYPOLICYEXEMPTIONS
       FROM PUBLIC
```

## 4.2.31 Restrict Access to SYSCAT.SERVEROPTIONS (Automated)

Level: L1

Perform the following to revoke access from PUBLIC.
1. Connect to the Db2 database.

```text
db2 => connect to <dbname>
```

2. Run the following command:

```text
db2 => REVOKE SELECT ON SYSCAT.SERVEROPTIONS FROM PUBLIC
```

## 4.2.32 Restrict Access to SYSCAT.SCHEMAAUTH (Automated)

Level: L1

Perform the following to revoke access from PUBLIC.
1. Connect to the Db2 database.

```text
db2 => connect to <dbname>
```

2. Run the following command:

```text
db2 => REVOKE SELECT ON SYSCAT.SCHEMAAUTH FROM PUBLIC
```

## 4.2.33 Restrict Access to SYSCAT.SCHEMATA (Automated)

Level: L1

Perform the following to revoke access from PUBLIC.
1. Connect to the Db2 database.

```text
db2 => connect to <dbname>
```

2. Run the following command:

```text
db2 => REVOKE SELECT ON SYSCAT.SCHEMATA FROM PUBLIC
```

## 4.2.34 Restrict Access to SYSCAT.SEQUENCEAUTH (Automated)

Level: L1

Perform the following to revoke access from PUBLIC.
1. Connect to the Db2 database.

```text
db2 => connect to <dbname>
```

2. Run the following command:

```text
db2 => REVOKE SELECT ON SYSCAT.SEQUENCEAUTH FROM PUBLIC
```

## 4.2.35 Restrict Access to SYSCAT.STATEMENTS (Automated)

Level: L1

Perform the following to revoke access from PUBLIC.
1. Connect to the Db2 database.

```text
db2 => connect to <dbname>
```

2. Run the following command:

```text
db2 => REVOKE SELECT ON SYSCAT.STATEMENTS FROM PUBLIC
```

## 4.2.36 Restrict Access to SYSCAT.STATEMENTTEXTS (Automated)

Level: L1

Perform the following to revoke access from PUBLIC.
1. Connect to the Db2 database.

```text
db2 => connect to <dbname>
```

2. Run the following command:

```text
db2 => REVOKE SELECT ON SYSCAT.STATEMENTTEXTS FROM PUBLIC
```

## 4.2.37 Restrict Access to SYSCAT.SURROGATEAUTHIDS (Automated)

Level: L1

Perform the following to revoke access from PUBLIC.
1. Connect to the Db2 database.

```text
db2 => connect to <dbname>
```

2. Run the following command:

```text
db2 => REVOKE SELECT ON SYSCAT.SURROGATEAUTHIDS FROM PUBLIC
```

## 4.2.38 Restrict Access to SYSCAT.TABAUTH (Automated)

Level: L1

Perform the following to revoke access from PUBLIC.
1. Connect to the Db2 database.

```text
db2 => connect to <dbname>
```

2. Run the following command:

```text
db2 => REVOKE SELECT ON SYSCAT.TABAUTH FROM PUBLIC
```

## 4.2.39 Restrict Access to SYSCAT.TBSPACEAUTH (Automated)

Level: L1

Perform the following to revoke access from PUBLIC.
1. Connect to the Db2 database.

```text
db2 => connect to <dbname>
```

2. Run the following command:

```text
db2 => REVOKE SELECT ON SYSCAT.TBSPACEAUTH FROM PUBLIC
```

## 4.2.40 Restrict Access to SYSCAT.USEROPTIONS (Automated)

Level: L1

Perform the following to revoke access from PUBLIC.
1. Connect to the Db2 database.

```text
db2 => connect to <dbname>
```

2. Run the following command:

```text
db2 => REVOKE SELECT ON SYSCAT.USEROPTIONS FROM PUBLIC
```

## 4.2.41 Restrict Access to SYSCAT.VARIABLEAUTH (Automated)

Level: L1

Perform the following to revoke access from PUBLIC.
1. Connect to the Db2 database.

```text
db2 => connect to <dbname>
```

2. Run the following command:

```text
db2 => REVOKE SELECT ON SYSCAT.VARIABLEAUTH FROM PUBLIC
```

## 4.2.42 Restrict Access to SYSCAT.VARIABLES (Automated)

Level: L1

Perform the following to revoke access from PUBLIC.
1. Connect to the Db2 database.

```text
db2 => connect to <dbname>
```

2. Run the following command:

```text
db2 => REVOKE SELECT ON SYSCAT.VARIABLES FROM PUBLIC
```

## 4.2.43 Restrict Access to SYSCAT.WORKLOADAUTH (Automated)

Level: L1

Perform the following to revoke access from PUBLIC.
1. Connect to the Db2 database.

```text
db2 => connect to <dbname>
```

2. Run the following command:

```text
db2 => REVOKE SELECT ON SYSCAT.WORKLOADAUTH FROM PUBLIC
```

## 4.2.44 Restrict Access to SYSCAT.WRAPOPTIONS (Automated)

Level: L1

Perform the following to revoke access from PUBLIC.
1. Connect to the Db2 database.

```text
db2 => connect to <dbname>
```

2. Run the following command:

```text
db2 => REVOKE SELECT ON SYSCAT.WRAPOPTIONS FROM PUBLIC
```

## 4.2.45 Restrict Access to SYSCAT.XSROBJECTAUTH (Automated)

Level: L1

Perform the following to revoke access from PUBLIC.
1. Connect to the Db2 database.

```text
db2 => connect to <dbname>
```

2. Run the following command:

```text
db2 => REVOKE SELECT ON SYSCAT.XSROBJECTAUTH FROM PUBLIC
```

## 4.2.46 Restrict Access to SYSSTAT.COLDIST (Automated)

Level: L1

Perform the following to revoke access from PUBLIC.
1. Connect to the Db2 database.

```text
db2 => connect to <dbname>
```

2. Run the following command:

```text
db2 => REVOKE SELECT ON SYSSTAT.COLDIST FROM PUBLIC
```

## 4.2.47 Restrict Access to SYSSTAT.COLGROUPDIST (Automated)

Level: L1

Perform the following to revoke access from PUBLIC.
1. Connect to the Db2 database.

```text
db2 => connect to <dbname>
```

2. Run the following command:

```text
db2 => REVOKE SELECT ON SYSSTAT.COLGROUPDIST FROM PUBLIC
```

## 4.2.48 Restrict Access to SYSSTAT.COLUMNS (Automated)

Level: L1

Perform the following to revoke access from PUBLIC.
1. Connect to the Db2 database.

```text
db2 => connect to <dbname>
```

2. Run the following command:

```text
db2 => REVOKE SELECT ON SYSSTAT.COLUMNS FROM PUBLIC
```

## 4.3.1 Restrict Access to SYSIBM.SYSAUDITPOLICIES (Automated)

Level: L1

Perform the following to revoke access from PUBLIC.
1. Connect to the Db2 database.

```text
db2 => connect to <dbname>
```

2. Run the following command:

```text
db2 => REVOKE SELECT ON SYSIBM.SYSAUDITPOLICIES FROM PUBLIC
```

## 4.3.2 Restrict Access to SYSIBM.SYSAUDITUSE (Automated)

Level: L1

Revoke access from PUBLIC.
1. Connect to the Db2 database.

```text
db2 => connect to <dbname>
```

2. Run the following command:

```text
db2 => REVOKE SELECT ON SYSIBM.SYSAUDITUSE FROM PUBLIC
```

## 4.3.3 Restrict Access to SYSIBM.SYSCOLAUTH (Automated)

Level: L1

Perform the following to revoke access from PUBLIC.
1. Connect to the Db2 database.

```text
db2 => connect to <dbname>
```

2. Run the following command:

```text
db2 => REVOKE SELECT ON SYSIBM.SYSCOLAUTH FROM PUBLIC
```

## 4.3.4 Restrict Access to SYSIBM.SYSCOLDIST (Automated)

Level: L1

Perform the following to revoke access from PUBLIC.
1. Connect to the Db2 database.

```text
db2 => connect to <dbname>
```

2. Run the following command:

```text
db2 => REVOKE SELECT ON SYSIBM.SYSCOLDIST FROM PUBLIC
```

## 4.3.5 Restrict Access to SYSIBM.SYSCOLGROUPDIST (Automated)

Level: L1

Perform the following to revoke access from PUBLIC.
1. Connect to the Db2 database.

```text
db2 => connect to <dbname>
```

2. Run the following command:

```text
db2 => REVOKE SELECT ON SYSIBM.SYSCOLGROUPDIST FROM PUBLIC
```

## 4.3.6 Restrict Access to SYSIBM.SYSCOLUMNS (Automated)

Level: L1

Perform the following to revoke access from PUBLIC.
1. Connect to the Db2 database.

```text
db2 => connect to <dbname>
```

2. Run the following command:

```text
db2 => REVOKE SELECT ON SYSIBM.SYSCOLUMNS FROM PUBLIC
```

## 4.3.7 Restrict Access to SYSIBM.SYSCONTEXTATTRIBUTES (Automated)

Level: L1

Perform the following to revoke access from PUBLIC.
1. Connect to the Db2 database.

```text
db2 => connect to <dbname>
```

2. Run the following command:

```text
db2 => REVOKE SELECT ON SYSIBM.SYSCONTEXTATTRIBUTES FROM PUBLIC
```

## 4.3.8 Restrict Access to SYSIBM.SYSCONTEXTS (Automated)

Level: L1

Perform the following to revoke access from PUBLIC.
1. Connect to the Db2 database.

```text
db2 => connect to <dbname>
```

2. Run the following command:

```text
db2 => REVOKE SELECT ON SYSIBM.SYSCONTEXTS FROM PUBLIC
```

## 4.3.9 Restrict Access to SYSIBM.SYSDEPENDENCIES (Automated)

Level: L1

Perform the following to revoke access from PUBLIC.
1. Connect to the Db2 database.

```text
db2 => connect to <dbname>
```

2. Run the following command:

```text
db2 => REVOKE SELECT ON SYSIBM.SYSDEPENDENCIES FROM PUBLIC
```

## 4.3.10 Restrict Access to SYSIBM.SYSCONTROLS (Automated)

Level: L1

Perform the following to revoke access from PUBLIC.
1. Connect to the Db2 database.

```text
db2 => connect to <dbname>
```

2. Run the following command:

```text
db2 => REVOKE SELECT ON SYSIBM.SYSCONTROLS FROM PUBLIC
```

## 4.3.11 Restrict Access to SYSIBM.SYSDBAUTH (Automated)

Level: L1

Perform the following to revoke access from PUBLIC.
1. Connect to the Db2 database.

```text
db2 => connect to <dbname>
```

2. Run the following command:

```text
db2 => REVOKE SELECT ON SYSIBM.SYSDBAUTH FROM PUBLIC
```

## 4.3.12 Restrict Access to SYSIBM.SYSEVENTS (Automated)

Level: L1

Perform the following to revoke access from PUBLIC.
1. Connect to the Db2 database.

```text
db2 => connect to <dbname>
```

2. Run the following command:

```text
db2 => REVOKE SELECT ON SYSIBM.SYSEVENTS FROM PUBLIC
```

## 4.3.13 Restrict Access to SYSIBM.SYSEVENTTABLES (Automated)

Level: L1

Perform the following to revoke access from PUBLIC.
1. Connect to the Db2 database.

```text
db2 => connect to <dbname>
```

2. Run the following command:

```text
db2 => REVOKE SELECT ON SYSIBM.SYSEVENTTABLES FROM PUBLIC
```

## 4.3.14 Restrict Access to SYSIBM.SYSEXTTAB (Automated)

Level: L1

Perform the following to revoke access from PUBLIC.
1. Connect to the Db2 database.

```text
db2 => connect to <dbname>
```

2. Run the following command:

```text
db2 => REVOKE SELECT ON SYSIBM.SYSEXTTAB FROM PUBLIC
```

## 4.3.15 Restrict Access to SYSIBM.SYSINDEXAUTH (Automated)

Level: L1

Revoke access from PUBLIC.
1. Connect to the Db2 database.

```text
db2 => connect to <dbname>
```

2. Run the following command:

```text
db2 => REVOKE SELECT ON SYSIBM.SYSINDEXAUTH FROM PUBLIC
```

## 4.3.16 Restrict Access to SYSIBM.SYSMODULEAUTH (Automated)

Level: L1

Perform the following to revoke access from PUBLIC.
1. Connect to the Db2 database.

```text
db2 => connect to <dbname>
```

2. Run the following command:

```text
db2 => REVOKE SELECT ON SYSIBM.SYSMODULEAUTH FROM PUBLIC
```

## 4.3.17 Restrict Access to SYSIBM.SYSPASSTHRUAUTH (Automated)

Level: L1

Perform the following to revoke access from PUBLIC.
1. Connect to the Db2 database.

```text
db2 => connect to <dbname>
```

2. Run the following command:

```text
db2 => REVOKE SELECT ON SYSIBM.SYSPASSTHRUAUTH FROM PUBLIC
```

## 4.3.18 Restrict Access to SYSIBM.SYSPLANAUTH (Automated)

Level: L1

Perform the following to revoke access from PUBLIC.
1. Connect to the Db2 database.

```text
db2 => connect to <dbname>
```

2. Run the following command:

```text
db2 => REVOKE SELECT ON SYSIBM.SYSPLANAUTH FROM PUBLIC
```

## 4.3.19 Restrict Access to SYSIBM.SYSPLAN (Automated)

Level: L1

Perform the following to revoke access from PUBLIC.
1. Connect to the Db2 database.

```text
db2 => connect to <dbname>
```

2. Run the following command:

```text
db2 => REVOKE SELECT ON SYSIBM.SYSPLAN FROM PUBLIC
```

## 4.3.20 Restrict Access to SYSIBM.SYSROLEAUTH (Automated)

Level: L1

Perform the following to revoke access from PUBLIC.
1. Connect to the Db2 database.

```text
db2 => connect to <dbname>
```

2. Run the following command:

```text
db2 => REVOKE SELECT ON SYSIBM.SYSROLEAUTH FROM PUBLIC
```

## 4.3.21 Restrict Access to SYSIBM.SYSROLES (Automated)

Level: L1

erform the following to revoke access from PUBLIC.
1. Connect to the Db2 database.

```text
db2 => connect to <dbname>
```

2. Run the following command:

```text
db2 => REVOKE SELECT ON SYSIBM.SYSROLES FROM PUBLIC
```

## 4.3.22 Restrict Access to SYSIBM.SYSROUTINEAUTH (Automated)

Level: L1

Perform the following to revoke access from PUBLIC.
1. Connect to the Db2 database.

```text
db2 => connect to <dbname>
```

2. Run the following command:

```text
db2 => REVOKE SELECT ON SYSIBM.SYSROUTINEAUTH FROM PUBLIC
```

## 4.3.23 Restrict Access to SYSIBM.SYSROUTINES (Automated)

Level: L1

Perform the following to revoke access from PUBLIC.
1. Connect to the Db2 database.

```text
db2 => connect to <dbname>
```

2. Run the following command:

```text
db2 => REVOKE SELECT ON SYSIBM.SYSROUTINES FROM PUBLIC
```

## 4.3.24 Restrict Access to SYSIBM.ROUTINES_S (Automated)

Level: L1

Perform the following to revoke access from PUBLIC.
1. Connect to the Db2 database.

```text
db2 => connect to <dbname>
```

2. Run the following command:

```text
db2 => REVOKE SELECT ON SYSIBM.ROUTINES_S FROM PUBLIC
```

## 4.3.25 Restrict Access to SYSIBM.SYSSCHEMAAUTH (Automated)

Level: L1

Perform the following to revoke access from PUBLIC.
1. Connect to the Db2 database.

```text
db2 => connect to <dbname>
```

2. Run the following command:

```text
db2 => REVOKE SELECT ON SYSIBM.SYSSCHEMAAUTH FROM PUBLIC
```

## 4.3.26 Restrict Access to SYSIBM.SYSSCHEMATA (Automated)

Level: L1

Perform the following to revoke access from PUBLIC.
1. Connect to the Db2 database.

```text
db2 => connect to <dbname>
```

2. Run the following command:

```text
db2 => REVOKE SELECT ON SYSIBM.SYSSCHEMATA FROM PUBLIC
```

## 4.3.27 Restrict Access to SYSIBM.SYSSECURITYLABELACCESS (Automated)

Level: L1

Perform the following to revoke access from PUBLIC.
1. Connect to the Db2 database.

```text
db2 => connect to <dbname>
```

2. Run the following command:

```text
db2 => REVOKE SELECT ON SYSIBM.SYSSECURITYLABELACCESS FROM PUBLIC
```

## 4.3.28 Restrict Access to SYSIBM.SYSSECURITYLABELCOMPONENTELEMENTS (Automated)

Level: L1

Perform the following to revoke access from PUBLIC.
1. Connect to the Db2 database.

```text
db2 => connect to <dbname>
```

2. Run the following command:

```text
db2 => REVOKE SELECT ON SYSIBM.SYSSECURITYLABELCOMPONENTELEMENTS
       FROM PUBLIC
```

## 4.3.29 Restrict Access to SYSIBM.SYSSECURITYLABELCOMPONENTS (Automated)

Level: L1

Perform the following to revoke access from PUBLIC.
1. Connect to the Db2 database.

```text
db2 => connect to <dbname>
```

2. Run the following command:

```text
db2 => REVOKE SELECT ON SYSIBM.SYSSECURITYLABELCOMPONENTS FROM PUBLIC
```

## 4.3.30 Restrict Access to SYSIBM.SYSSECURITYLABELS (Automated)

Level: L1

Perform the following to revoke access from PUBLIC.
1. Connect to the Db2 database.

```text
db2 => connect to <dbname>
```

2. Run the following command:

```text
db2 => REVOKE SELECT ON SYSIBM.SYSSECURITYLABELS FROM PUBLIC
```

## 4.3.31 Restrict Access to SYSIBM.SYSSECURITYPOLICIES (Automated)

Level: L1

Perform the following to revoke access from PUBLIC.
1. Connect to the Db2 database.

```text
db2 => connect to <dbname>
```

2. Run the following command:

```text
db2 => REVOKE SELECT ON SYSIBM.SYSSECURITYPOLICIES FROM PUBLIC
```

## 4.3.32 Restrict Access to SYSIBM.SYSSECURITYPOLICYCOMPONENTRULES (Automated)

Level: L1

Perform the following to revoke access from PUBLIC.
1. Connect to the Db2 database.

```text
db2 => connect to <dbname>
```

2. Run the following command:

```text
db2 => REVOKE SELECT ON SYSIBM.SYSSECURITYPOLICYCOMPONENTRULES
       FROM PUBLIC
```

## 4.3.33 Restrict Access to SYSIBM.SYSSECURITYPOLICYEXEMPTIONS (Automated)

Level: L1

Perform the following to revoke access from PUBLIC.
1. Connect to the Db2 database.

```text
db2 => connect to <dbname>
```

2. Run the following command:

```text
db2 => REVOKE SELECT ON SYSIBM.SYSSECURITYPOLICYEXEMPTIONS
       FROM PUBLIC
```

## 4.3.34 Restrict Access to SYSIBM.SYSSERVEROPTIONS (Automated)

Level: L1

Perform the following to revoke access from PUBLIC.
1. Connect to the Db2 database.

```text
db2 => connect to <dbname>
```

2. Run the following command:

```text
db2 => REVOKE SELECT ON SYSIBM.SYSSERVEROPTIONS FROM PUBLIC
```

## 4.3.35 Restrict Access to SYSIBM.SYSSEQUENCEAUTH (Automated)

Level: L1

Perform the following to revoke access from PUBLIC.
1. Connect to the Db2 database.

```text
db2 => connect to <dbname>
```

2. Run the following command:

```text
db2 => REVOKE SELECT ON SYSIBM.SYSSEQUENCEAUTH FROM PUBLIC
```

## 4.3.36 Restrict Access to SYSIBM.SYSSTATEMENTTEXTS (Automated)

Level: L1

Perform the following to revoke access from PUBLIC.
1. Connect to the Db2 database.

```text
db2 => connect to <dbname>
```

2. Run the following command:

```text
db2 => REVOKE SELECT ON SYSIBM.SYSSTATEMENTTEXTS FROM PUBLIC
```

## 4.3.37 Restrict Access to SYSIBM.SYSSTMT (Automated)

Level: L1

Perform the following to revoke access from PUBLIC.
1. Connect to the Db2 database.

```text
db2 => connect to <dbname>
```

2. Run the following command:

```text
db2 => REVOKE SELECT ON SYSIBM.SYSSTMT FROM PUBLIC
```

## 4.3.38 Restrict Access to SYSIBM.SYSSURROGATEAUTHIDS (Automated)

Level: L1

Perform the following to revoke access from PUBLIC.
1. Connect to the Db2 database.

```text
db2 => connect to <dbname>
```

2. Run the following command:

```text
db2 => REVOKE SELECT ON SYSIBM.SYSSURROGATEAUTHIDS FROM PUBLIC
```

## 4.3.39 Restrict Access to SYSIBM.SYSTABAUTH (Automated)

Level: L1

Perform the following to revoke access from PUBLIC.
1. Connect to the Db2 database.

```text
db2 => connect to <dbname>
```

2. Run the following command:

```text
db2 => REVOKE SELECT ON SYSIBM.SYSTABAUTH FROM PUBLIC
```

## 4.3.40 Restrict Access to SYSIBM.SYSTBSPACEAUTH (Automated)

Level: L1

Perform the following to revoke access from PUBLIC.
1. Connect to the Db2 database.

```text
db2 => connect to <dbname>
```

2. Run the following command:

```text
db2 => REVOKE SELECT ON SYSIBM.SYSTBSPACEAUTH FROM PUBLIC
```

## 4.3.41 Restrict Access to SYSIBM.SYSUSEROPTIONS (Automated)

Level: L1

Perform the following to revoke access from PUBLIC.
1. Connect to the Db2 database.

```text
db2 => connect to <dbname>
```

2. Run the following command:

```text
db2 => REVOKE SELECT ON SYSIBM.SYSUSEROPTIONS FROM PUBLIC
```

## 4.3.42 Restrict Access to SYSIBM.SYSVARIABLEAUTH (Automated)

Level: L1

Perform the following to revoke access from PUBLIC.
1. Connect to the Db2 database.

```text
db2 => connect to <dbname>
```

2. Run the following command:

```text
db2 => REVOKE SELECT ON SYSIBM.SYSVARIABLEAUTH FROM PUBLIC
```

## 4.3.43 Restrict Access to SYSIBM.SYSVARIABLES (Automated)

Level: L1

Perform the following to revoke access from PUBLIC.
1. Connect to the Db2 database.

```text
db2 => connect to <dbname>
```

2. Run the following command:

```text
db2 => REVOKE SELECT ON SYSIBM.SYSVARIABLES FROM PUBLIC
```

## 4.3.44 Restrict Access to SYSIBM.SYSWORKLOADAUTH (Automated)

Level: L1

Perform the following to revoke access from PUBLIC.
1. Connect to the Db2 database.

```text
db2 => connect to <dbname>
```

2. Run the following command:

```text
db2 => REVOKE SELECT ON SYSIBM.SYSWORKLOADAUTH FROM PUBLIC
```

## 4.3.45 Restrict Access to SYSIBM.SYSWRAPOPTIONS (Automated)

Level: L1

Perform the following to revoke access from PUBLIC.
1. Connect to the Db2 database.

```text
db2 => connect to <dbname>
```

2. Run the following command:

```text
db2 => REVOKE SELECT ON SYSIBM.SYSWRAPOPTIONS FROM PUBLIC
```

## 4.3.46 Restrict Access to SYSIBM.SYSXSROBJECTAUTH (Automated)

Level: L1

Perform the following to revoke access from PUBLIC.
1. Connect to the Db2 database.

```text
db2 => connect to <dbname>
```

2. Run the following command:

```text
db2 => REVOKE SELECT ON SYSIBMADM.AUTHORIZATIONIDS FROM PUBLIC
```

## 4.4.1 Restrict Access to SYSIBMADM.AUTHORIZATIONIDS (Automated)

Level: L1

Perform the following to revoke access from PUBLIC.
1. Connect to the Db2 database.

```text
db2 => connect to <dbname>
```

2. Run the following command:

```text
db2 => REVOKE SELECT ON SYSIBMADM.AUTHORIZATIONIDS FROM PUBLIC
```

## 4.4.2 Restrict Access to SYSIBMADM.OBJECTOWNERS (Automated)

Level: L1

Perform the following to revoke access from PUBLIC.
1. Connect to the Db2 database.

```text
db2 => connect to <dbname>
```

2. Run the following command:

```text
db2 => revoke select on SYSIBMADM.OBJECTOWNERS from public
```

## 4.4.3 Restrict Access to SYSIBMADM.PRIVILEGES (Automated)

Level: L1

Perform the following to revoke access from PUBLIC.
1. Connect to the Db2 database.

```text
db2 => connect to <dbname>
```

2. Run the following command:

```text
db2 => revoke select on SYSIBMADM.PRIVILEGES from public
```

## 4.4.4 Restrict Access to SYSPROC.AUTH_LIST_AUTHORITIES_FOR_AUTHID (Automated)

Level: L1

Perform the following to revoke access from PUBLIC.
1. Connect to the Db2 database.

```text
db2 => connect to <dbname>
```

2. Run the following command:

```text
db2 => revoke EXECUTE on function
       SYSPROC.AUTH_LIST_AUTHORITIES_FOR_AUTHID
       from public RESTRICT
```

## 4.4.5 Restrict Access to SYSPROC.AUTH_LIST_ROLES_FOR_AUTHID (Automated)

Level: L1

Perform the following to revoke access from PUBLIC.
1. Connect to the Db2 database.

```text
db2 => connect to <dbname>
```

2. Run the following command:

```text
db2 => revoke EXECUTE on function
       SYSPROC.AUTH_LIST_ROLES_FOR_AUTHID from public RESTRICT
```

## 4.4.6 Restrict Access to SYSPROC.AUTH_LIST_GROUPS_FOR_AUTHID (Automated)

Level: L1

Perform the following to revoke access from PUBLIC.
1. Connect to the Db2 database.

```text
db2 => connect to <dbname>
```

2. Run the following command:

```text
db2 => revoke EXECUTE on function
       SYSPROC.AUTH_GROUPS_FOR_AUTHID from public RESTRICT
```

## 4.5.1 Restrict Access to Tablespaces (Automated)

Level: L1

Perform the following to revoke access from PUBLIC.
1. Connect to the Db2 database.

```text
db2 => connect to <dbname>
```

2. Run the following command:

```text
db2 => REVOKE USE OF TABLESPACE [$tablespace_name\] FROM PUBLIC
```

## 4.5.2 Remove Unused Schemas (Automated)

Level: L1

Remove unnecessary schemas.
1. Connect to the Db2 database.

```text
db2 => connect to <dbname>
```

2. Run the following command:

```text
db2 => drop schema <schema name> restrict
```

## 4.5.3 Review System Tablespaces (Automated)

Level: L1

1. Connect to the Db2 database.

```text
db2 => connect to <dbname>
```

2. Review the system tablespaces to identify any user data objects within them.
3. Drop, migrate, or otherwise remove all user data objects (tables, schemas, etc.)
from within the system tablespaces.
4. Revoke write access for the system tablespaces from all users.
5 Authentication Considerations

## 5.1 Specify a Secure Connection Authentication Type (SRVCON_AUTH) (Manual)

Level: L1

1. Attach to the Db2 instance

```text
db2 => attach to <db2instance>
```

2. Run the following command:

```text
db2 => update database manager configuration parameter
       using srvcon_auth <authentication type>
```

3. Restart the Db2 instance.

```text
db2 => db2stop
db2 => db2start
```

Refer to the 'encryption of data in motion' section for more information about using SSL
for client-server communication.

## 5.2 Specify a Secure Authentication Type (AUTHENTICATION) (Manual)

Level: L1

1. Attach to the Db2 instance.

```text
db2 => attach to <db2instance>
```

2. Run the following command:

```text
db2 => update database manager configuration parameter
       using authentication <authentication type>
```

3. Restart the Db2 instance.

```text
db2 => db2stop
db2 => db2start
```

Refer to the 'encryption of data in motion' section for more information about using SSL
for client-server communication.

## 5.3 Database Manager Configuration Parameter: ALTERNATE_AUTH_ENC (Manual)

Level: L1

1. Attach to the Db2 instance

```text
db2 => attach to <db2instance>
```

2. Run the following command:

```text
db2 => update database manager configuration parameter
       using alternate_auth_enc aes_only
```

3. Restart the Db2 instance.

```text
db2 => db2stop
db2 => db2start
```

## 5.4 Database Manager Configuration Parameter: TRUST_ALLCLNTS (Manual)

Level: L1

1. Attach to the Db2 instance.

```text
db2 => attach to <db2instance>
```

2. Run the following command:

```text
db2 => update database manager configuration parameter
       using trust_allclnts no
```

3. Restart the Db2 instance.

```text
db2 => db2stop
db2 => db2start
```

## 5.5 Database Manager Configuration Parameter: TRUST_CLNTAUTH (Automated)

Level: L1

1. Attach to the Db2 instance.

```text
db2 => attach to <db2instance>
```

2. Run the following command:

```text
db2 => update database manager configuration parameter
       using trust_clntauth SERVER
```

3. Restart the Db2 instance.

```text
db2 => db2stop
db2 => db2start
```

## 5.6 Database Manager Configuration Parameter: FED_NOAUTH (Manual)

Level: L1

1. Attach to the Db2 instance

```text
db2 => attach to <db2instance>
```

2. Run the following command:

```text
db2 => update database manager configuration using fed_auth no
```

3. Restart the Db2 instance.

```text
db2 => db2stop
db2 => db2start
```

## 5.7 Secure Permissions for All Authentication Plugins (Manual)

Level: L1

To change permissions of a file on Linux:

```text
chmod 755 <file>
```

To change permissions of a file on Windows:
1. Right-click on the file
2. Choose properties
3. Select the Security tab
4. Grant the Full Control authority to all Db2 administrator accounts
5. Grant only read and execute privileges to all other accounts (revoke any other
privileges)

## 5.8 DB2_GRP_LOOKUP Registry Variable (Windows only) (Manual)

Level: L1

Run the following command to set the DB2_GRP_LOOKUP registry variable to the
appropriate location for group lookup:

```text
db2set DB2_GRP_LOOKUP=<location for group lookup>
```

## 5.9 DB2DOMAINLIST Registry Variable (Windows only) (Manual)

Level: L1

Run the following command to set the DB2DOMAINLIST registry variable to the
appropriate domains:

```text
db2set DB2DOMAINLIST=<ordered list of domains separated by comma>
```

## 5.10 DB2AUTH Registry Variable (Manual)

Level: L1

Run the following command to set the DB2AUTH registry variable to the appropriate
values:

```text
db2set DB2AUTH=<comma separated values>
```

## 5.11 DB2CHGPWD_EEE Registry Variable (Manual)

Level: L1

Run the following command to set the DB2CHGPWD_EEE registry variable to NO:

```text
db2set DB2CHGPWD_EEE=NO
```

## 6.1.1 Secure SYSADM Authority (Manual)

Level: L1

Define a valid group name for the SYSADM group.
1. Attach to the Db2 instance.

```text
db2 => attach to <db2instance>
```

2. Run the following command:

```text
db2 => update database manager configuration
       using sysadm_group <sys adm group name>
```

## 6.1.2 Secure SYSCTRL Authority (Manual)

Level: L1

Define a valid group name for the SYSCTRL group.
1. Attach to the Db2 instance.

```text
db2 => attach to <db2instance>
```

2. Run the following command:

```text
db2 => update dbm cfg using sysctrl_group <sys control group name>
```

## 6.1.3 Secure SYSMAINT Authority (Manual)

Level: L1

Define a valid group name for the SYSMAINT group.
1. Attach to the Db2 instance.

```text
db2 => attach to <db2instance>
```

2. Run the following command:

```text
db2 => update database manager configuration
       using sysmaint_group <sys maintenance group name>
```

## 6.1.4 Secure SYSMON Authority (Manual)

Level: L1

Define a valid group name for the SYSMON group.
1. Attach to the Db2 instance.

```text
db2 => attach to <db2instance>
```

2. Run the following command:

```text
db2 => update database manager configuration
       using sysmon_group <sys monitor group name>
```

## 6.1.5 Secure SECADM Authority (Manual)

Level: L1

Revoke this permission from any unauthorized users.
1. Connect to the Db2 database.

```text
db2 => connect to <dbname>
```

2. Run the following command:

```text
db2 => REVOKE SECADM ON DATABASE FROM USER <username>
```

## 6.1.6 Secure DBADM Authority (Manual)

Level: L1

Revoke this permission from any unauthorized users.
1. Connect to the Db2 database.

```text
db2 => connect to <dbname>
```

2. Run the following command:

```text
db2 => REVOKE DBADM ON DATABASE FROM USER <username>
```

## 6.1.7 Secure SQLADM Authority (Manual)

Level: L1

Revoke SQLADM authority from any unauthorized users.

```text
db2 => REVOKE SQLADM ON DATABASE FROM USER fac
```

## 6.1.8 Secure DATAACCESS Authority (Manual)

Level: L1

Revoke DATAACCESS authority from any unauthorized users.

```text
db2 => REVOKE DATAACCESS ON DATABASE FROM USER <username>
```

## 6.1.9 Secure ACCESSCTRL Authority (Manual)

Level: L1

Revoke ACCESSCTRL authority from any unauthorized users.

```text
db2 => REVOKE ACCESSCTRL ON DATABASE FROM USER <username>
```

## 6.1.10 Secure WLMADM Authority (Manual)

Level: L1

Revoke any user who should NOT have WLMADM authority:

```text
db2 => REVOKE WLMADM ON DATABASE FROM USER <username>
```

## 6.1.11 Secure CREATAB Authority (Manual)

Level: L1

Revoke this permission from any unauthorized users.
1. Connect to the Db2 database.

```text
db2 => connect to <dbname>
```

2. Run the following command:

```text
db2 => REVOKE CREATAB ON DATABASE FROM USER <username>
```

## 6.1.12 Secure BINDADD Authority (Manual)

Level: L1

Revoke this permission from any unauthorized users.
1. Connect to the Db2 database.

```text
db2 => connect to <dbname>
```

2. Run the following command:

```text
db2 => REVOKE BINDADD ON DATABASE FROM USER <username>
```

## 6.1.13 Secure CONNECT Authority (Manual)

Level: L1

Revoke this permission from any unauthorized users.
1. Connect to the Db2 database.

```text
db2 => connect to <dbname>
```

2. Run the following command:

```text
db2 => REVOKE CONNECT ON DATABASE FROM USER <username>
```

## 6.1.14 Secure LOAD Authority (Manual)

Level: L1

Revoke this permission from any unauthorized users.
1. Connect to the Db2 database.

```text
db2 => connect to <dbname>
```

2. Run the following command:

```text
db2 => REVOKE LOAD ON DATABASE FROM USER <username>
```

## 6.1.15 Secure EXTERNALROUTINE Authority (Manual)

Level: L1

Revoke this permission from any unauthorized users.
1. Connect to the Db2 database.

```text
db2 => connect to <dbname>
```

2. Run the following command:

```text
db2 => REVOKE CREATE_EXTERNAL_ROUTINE ON DATABASE
       FROM USER <username>
```

## 6.1.16 Secure QUIESCECONNECT Authority (Manual)

Level: L1

1. Connect to the Db2 database.

```text
db2 => connect to <dbname>
```

2. Run the following command:

```text
db2 => REVOKE QUIESCE_CONNECT ON DATABASE FROM USER <username>
```

## 6.1.17 Secure SETSESSIONUSER Privilege (Manual)

Level: L1

Revoke this permission from any unauthorized users.
1. Connect to the Db2 database.

```text
db2 => connect to <dbname>
```

2. Run the following command:

```text
db2 => REVOKE SETSESSIONUSER ON <authid> FROM <authid>
```

## 6.1.18 Secure SCHEMAADM Authority (Manual)

Level: L1

Revoke this permission from any unauthorized users.
1. Connect to the Db2 database.

```text
db2 => connect to <dbname>
```

2. Run the following command:

```text
db2 => REVOKE SCHEMAADM ON SCHEMA <schema> FROM USER <username>
```

## 6.1.19 Secure Schema ACCESSCTRL Authority (Manual)

Level: L1

Revoke this permission from any unauthorized users.
1. Connect to the Db2 database.

```text
db2 => connect to <dbname>
```

2. Run the following command:

```text
db2 => REVOKE ACCESSCTRL ON SCHEMA <schema> FROM USER <username>
```

## 6.1.20 Secure Schema DATAACCESS Authority (Manual)

Level: L1

Revoke this permission from any unauthorized users.
1. Connect to the Db2 database.

```text
db2 => connect to <dbname>
```

2. Run the following command:

```text
db2 => REVOKE DATAACCESSAUTH ON SCHEMA <schema> FROM USER <username>
```

## 6.2.1 Review Users, Groups, and Roles (Manual)

Level: L1

1. To remove users from your database environment:
o Linux:

```text
userdel -r <user name>
```

o Windows:
1. Run compmgmt.msc
2. Click 'Local Users and Groups'
3. Double click 'Users'
4. Right-click on
5. Select 'Delete'
2. To remove groups from your database environment:
o Linux:

```text
groupdel -r <group name>
```

o Windows:
1. Run compmgmt.msc
2. Click 'Local Users and Groups'
3. Double click 'Groups'
4. Right-click on
5. Select 'Delete'
3. To remove roles or role members from your database environment:
1. Connect to Db2 database:

```text
db2 => connect to <dbname>
```

2. To remove role members from roles:

```text
db2 => revoke role <role name> from <userroup/role member>
```

3. To remove roles:

```text
db2 => drop role <role name>
```

## 6.2.2 Review Roles (Manual)

Level: L1

To remove a role from the database:
1. Connect to Db2 database:

```text
db2 => connect to <dbname>
```

2. Run the following:

```text
db2 => drop role <role name>
```

## 6.2.3 Review Role Members (Manual)

Level: L1

To remove a role member from a particular role:
1. Connect to Db2 database:

```text
db2 => connect to <dbname>
```

2. Run the following:

```text
db2 => revoke role <role name> from <role member>
```

## 6.2.4 Nested Roles (Manual)

Level: L1

To remove a nested role, perform the following:
1. Connect to Db2 database:

```text
db2 => connect to <dbname>
```

2. Run the following:

```text
db2 => revoke role <role name> from role <role>
```

## 6.2.5 Review Roles Granted to PUBLIC (Manual)

Level: L1

To remove a role member from a particular role:
1. Connect to Db2 database:

```text
db2 => connect to <dbname>
```

2. Run the following:

```text
db2 => revoke role <role name> from PUBLIC
```

## 6.2.6 Review Role Grantees with WITH ADMIN OPTION (Manual)

Level: L1

1. Connect to Db2 database:

```text
db2 => connect to <dbname>
```

2. Perform the following query:

```text
db2 => revoke admin option for role <role name> from user <user name>
```

## 6.3.1 Review Organization's Policies Against Db2 RCAC Policies (Manual)

Level: L1

1. Create RCAC policies for each 'gap' listed from the Audit procedure.
2. Review the newly created Db2 RCAC policy against the organization's written
policies.

## 6.3.2 Review Row Permission Logic According to Policy (Manual)

Level: L1

1. Create RCAC Policies for each 'gap' listed from the Audit procedure.
2. Review the newly created Db2 RCAC policy against the organization's policy.

## 6.3.3 Review Column Mask Logic According to Policy (Manual)

Level: L1

1. Create RCAC Policies for each 'gap' listed from the Audit procedure.
2. Review the newly created Db2 RCAC policy against the organization's written
policy.

## 6.4.1 Ensure Trusted Contexts are Enabled (Manual)

Level: L2+L1

If there is no enabled Trusted Context object, create a Trusted Context object if needed
and enable it.

## 6.4.2 Do Not Allow Trusted Context to Switch Users Without Authentication (Manual)

Level: L1

1. Connect to the Db2 database.

```text
db2 => connect to <dbname>
```

2. Disable any trusted context identified above until it can be determined why such
trusted context where created with the following command

```text
db2 => alter trusted context <contextname> alter disable
```

## 7.1.1 Disable the Audit Buffer (Automated)

Level: L1

Perform the following to disable the audit buffer:
1. Attach to the Db2 instance

```text
db2 => attach to <db2instance>
```

2. Run the following command:

```text
db2 => update database manager configuration using audit_buf_sz 0
```

## 7.1.2 Disable Limited Audit of Applications (DB2_LIMIT_AUDIT_APPS) (Manual)

Level: L1

Perform the following command to remove any applications from the list:

```text
db2set DB2_LIMIT_AUDIT_APPS=
```

## 7.1.3 Ensure Audit Policies are Enabled Within the Database (Manual)

Level: L1

1. Connect to the Db2 database.

```text
db2 => connect to <dbname>
```

2. Issue the following command to create an audit policy. This policy audits all
categories. An analysis should be performed to determine which categories are
required to meet business needs.

```text
db2 => create audit policy AUDITDB CATEGORIES ALL STATUS BOTH ERROR TYPE AUDIT
```

3. Audit the database using the policy just created with the following command:

```text
db2 => audit database using policy AUDITDB
```

## 7.1.4 Ensure Audit is Enabled Within the Instance (Automated)

Level: L1

Issue the following command to activate instance level auditing:

```text
$ db2audit start
```

## 8.1.1 Configure a Server-side Key Store for TLS (SSL_SVR_KEYDB) (Manual)

Level: L1

Perform the following to set SSL_SVR_KEYDB:
1. Attach to the Db2 instance.

```text
db2 => attach to <db2instance>
```

2. Run the following command, where \<path\> is the fully qualified path to the
keystore file:

```text
db2 => update dbm cfg using SSL_SVR_KEYDB <path>
```

3. (Optional) To use the Microsoft certificate store on Windows, set SSL_SVR_KEYDB
to GSK_MS_CERTIFICATE_STORE:

```text
db2 => update dbm cfg using SSL_SVR_KEYDB GSK_MS_CERTIFICATE_STORE
```

If a keystore file is being used, ensure only the instance owner and administrators have
access to the file. Do not grant world readable or world writable permissions on the
keystore file.

## 8.1.2 Configure a Server-side Stash File for TLS (SSL_SVR_STASH) (Manual)

Level: L1

Perform the following to set SSL_SVR_STASH:
1. Attach to the Db2 instance.

```text
db2 => attach to <db2instance>
```

2. Run the following command, where \<path\> is the fully qualified path to the
keystore file:

```text
db2 => update dbm cfg using SSL_SVR_STASH <path>
```

If a stash file is being used, ensure only the instance owner and administrators have
access to the file.
Do not grant world readable or world writable permissions on the stash file.
If the Microsoft certificate store is being used on Windows, it is not necessary to set
SSL_SVR_STASH.

## 8.1.3 Configure an Endpoint Certificate (SSL_SVR_LABEL) (Manual)

Level: L1

Perform the following to set SSL_SVR_LABEL:
1. Attach to the Db2 instance.

```text
db2 => attach to <db2instance>
```

2. Run the following command, where \<label\> is the name of a certificate present
in the server-side key store.

```text
db2 => update dbm cfg using SSL_SVR_LABEL <label>
```

In Db2 11.5.4 and later, or Db2 11.1.4.5 and later with the DB2_DYNAMIC_SSL_LABEL
registry variable set to ON, updating the value of SSL_SVR_LABEL while attached to the
instance will cause the certificate served by Db2 to change while instance is running,
with no effect on existing connections.
Prior releases of Db2 require an instance recycle (db2stop/db2start) for the change to
take effect.

## 8.1.4 Configure the Service Name for TLS (SSL_SVCENAME) (Manual)

Level: L1

Perform the following to set SSL_SVCENAME:
1. Attach to the Db2 instance.

```text
db2 => attach to <db2instance>
```

2. Run the following command, where \<service\> is a port number or named
service.

```text
db2 => update dbm cfg using SSL_SVCENAME <service>
```

Db2 must be recycled (db2stop/db2start) for changes to SSL_SVCENAME to take effect.

## 8.1.5 Configure a Secure TLS Version (SSL_VERSIONS) (Manual)

Level: L1

Perform the following to set SSL_VERSIONS:
1. Attach to the Db2 instance.

```text
db2 => attach to <db2instance>
```

2. Run the following command to enable TLS 1.2 within the Db2 server.

```text
db2 => update dbm cfg using SSL_VERSIONS TLSV12
```

Db2 must be recycled (db2stop/db2start) for changes to SSL_VERSIONS to take effect.

## 8.1.6 Configure Secure TLS Cipher Suites (SSL_CIPHERSPECS) (Manual)

Level: L1

Perform the following to set SSL_CIPHERSPECS:
1. Attach to the Db2 instance.

```text
db2 => attach to <db2instance>
```

2. Run the following command to enable a specific set of ciphers within
3. the Db2 server.

```text
db2 => update dbm cfg using SSL_CIPHERSPECS <LIST>
```

Replace \<LIST\> with one or multiple of the following cipher suites. If multiple
items are specified, separate them with a single comma and no spaces.
o TLS_RSA_WITH_AES_256_GCM_SHA384
o TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
o TLS_ECDHE_ECDSA_WITH_AES_256_GCM_SHA384
o TLS_ECDHE_RSA_WITH_AES_256_CBC_SHA384
o TLS_ECDHE_ECDSA_WITH_AES_256_CBC_SHA384
o TLS_RSA_WITH_AES_256_CBC_SHA256
o TLS_RSA_WITH_AES_128_GCM_SHA256
o TLS_RSA_WITH_AES_128_CBC_SHA256
o TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256
o TLS_ECDHE_ECDSA_WITH_AES_128_GCM_SHA256
o TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA256
o TLS_ECDHE_ECDSA_WITH_AES_128_CBC_SHA256

## 8.1.7 Unset the Service Name for Plaintext Communication (SVCENAME) (Manual)

Level: L1

Perform the following to unset SVCENAME:
1. Attach to the Db2 instance.

```text
db2 => attach to <db2instance>
```

2. Run the following command, where \<service\> is a port number or named
service.

```text
db2 => update dbm cfg using SVCENAME NULL
```

Db2 must be recycled (db2stop/db2start) for changes to SSL_SVCENAME to take effect.

## 8.1.8 Configure a Client-side Key Store for TLS (SSL_CLNT_KEYDB) (Manual)

Level: L1

Perform the following to set SSL_CLNT_KEYDB:
1. Run the following command, where \<path\> is the fully qualified path to the
keystore file:

```text
db2 => update dbm cfg using SSL_CLNT_KEYDB <path>
```

2. (Optional) To use the Microsoft certificate store on Windows, set
SSL_CLNT_KEYDB to GSK_MS_CERTIFICATE_STORE:

```text
db2 => update dbm cfg using SSL_CLNT_KEYDB GSK_MS_CERTIFICATE_STORE
```

3. Restart the client application. If the CLP is being used, run the following
command to terminate the background process

```text
db2 => terminate
```

If a client-side keystore file is being used, ensure that any users running client
applications, and administrators have access to the file. Do not grant world readable or
world writable permissions on the stash file.

## 8.1.9 Configure a Client-side Stash File for TLS (SSL_CLNT_STASH) (Manual)

Level: L1

Perform the following to set SSL_CLNT_STASH:
1. Run the following command, where is the fully qualified path to the keystore file:

```text
db2 => update dbm cfg using SSL_CLNT_KEYDB <path>
```

2. Restart the client application.
3. If the CLP is being used, run the following command to terminate the background
process

```text
db2 => terminate
```

If a stash file is being used, ensure that any users running client applications, and
administrators have access to the file. Do not grant world readable or world writable
permissions on the stash file.
If the Microsoft certificate store is being used on Windows, it is not necessary to set
SSL_CLNT_STASH.

## 8.1.10 Enable TLS Communication Between HADR Primary and Standby Instances (HADR_SSL_LABEL) (Manual)

Level: L1

Perform the following steps on both the primary and any standby databases to enable
TLS encrypted HADR. A server side keystore and stash file
(SSL_SVR_KEYDB/SSL_SVR_STASH) must be configured to enable TLS encrypted HADR
communication:
• Run the following command as the instance owner.

```text
db2 => update db cfg for <database> using HADR_SSL_LABEL <label>
```

Replace \<label\> with the name of a certificate present in the server-side keystore
(SSL_SVR_KEYDB).
If it is active, HADR must be recycled for changes to the HADR_SSL_LABEL registry
variable to take effect.

## 8.1.11 Enable Remote TLS Connections to Db2 (DB2COMM) (Manual)

Level: L1

Perform the following to set DB2COMM and enable TLS:
1. Run the following command as the instance owner.

```text
db2set DB2COMM=SSL
```

Db2 must be recycled (db2stop/db2start) for changes to the DB2COMM registry variable
to take effect.

## 8.2.1 Encrypt the Database (Manual)

Level: L2+L1

To determine if a database is encrypted you should check the Encrypted database
database configuration parameter:

```text
db2 => get db cfg | grep -i encrypt
Encryption Library for Backup (ENCRLIB) = libdb2encr.so
Encryption Options for Backup (ENCROPTS) = CIPHER=AES:MODE=CBC:KEY LENGTH=256 Encrypted database = YES
```

You should see that the encrypted database is set to YES.
You should check the type of key manger used by checking dbm configuration:

```text
db2 => get dbm cfg | grep -i keystore
Keystore type (KEYSTORE_TYPE) = KMIP
Keystore location (KEYSTORE_LOCATION) = /path/ekeystore.cfg
```

You can also check the current database encryption settings:

```text
db2 => SELECT * FROM TABLE(SYSPROC.ADMIN_GET_ENCRYPTION_INFO())
```

You must be connected to the database to run this command. The following information
will be shown for the connected database:
• OBJECT_NAME
• OBJECT_TYPE
• ALGORITHM
• ALGORITHM_MODE
• KEY_LENGTH
• MASTER_KEY_LABEL KEYSTORE_NAME KEYSTORE_TYPE
• KEYSTORE_HOST KEYSTORE_IP
• KEYSTORE_IP_TYPE
• PREVIOUS_MASTER_KEY_LABEL AUTH_ID
• APPL_ID
• ROTATION_TIME
This information should be filled in for an encrypted database.

## 8.2.2 Do Not Use Encryption Algorithms that are Not Secure (Manual)

Level: L2+L1

To determine what encryption options used to encrypt the database you can run the
following command:

```text
db2 => get db cfg | grep -i encrypt
Encryption Library for Backup (ENCRLIB) = libdb2encr.so
Encryption Options for Backup (ENCROPTS) = CIPHER=AES:MODE=CBC:KEY LENGTH=256 Encrypted database = YES
```

ENCROPTS should not contain CIPHER=3DES algorithm, because 3DES is not secure.
CIPHER=AES is secure.
You can also check the current database encryption settings:

```text
db2 => SELECT * FROM TABLE(SYSPROC.ADMIN_GET_ENCRYPTION_INFO())
```

You must be connected to the database to run this command. From the information
retrieved, the ALGORITHM should not be 3DES.

## 8.2.3 Secure the Configuration File (Automated)

Level: L2+L1

Change the permissions for the file:

```text
$ chmod 600 ekeystore.cfg
```

## 8.2.4 Secure the Stash File (Manual)

Level: L2+L1

Change the permissions for the file:

```text
$ chmod 600 keystore.sth
```

## 8.2.5 Backup the Stash File (Manual)

Level: L2+L1

Backup the stash file to a safe location.

## 8.2.6 Create a Strong Password (Manual)

Level: L2+L1

Use the -strong parameter on the gsk8capicmd_64 command:

```text
$ gsk8capicmd_64 -keydb -create -dbmykeystore.p12
     -pw <yourpasswordhere> -strong -stash
```

## 8.2.7 Backup Your Keystore (Manual)

Level: L2+L1

Regularly backup your keystore and stash files, using mechanisms outside of Db2.

## 8.2.8 Backup Your Password In Case Stash File is Inaccessible or Corrupted (Manual)

Level: L2+L1

You may use a password manager to store the password in a secure manner.

## 8.2.9 Rotate the Master Key (Manual)

Level: L2+L1

The SYSPROC.ADMIN_ROTATE_MASTER_KEY procedure can be used to change the
database key to comply with key rotation requirement. You must be connected to the
database to run this command.

```text
db2 => CALL SYSPROC.ADMIN_ROTATE_MASTER_KEY('newMasterKeyLabel')
```

Db2 will automatically generate the new MK and label unless you provide a MK label for
an existing MK. Key rotation is logged in the db2diag.log file:

```text
$ grep –A 3 "Key Rotation" ~/sqllib/db2dump/db2diag.log
Key Rotation successful using label:
DATA #2 : String, 46 bytes
DB2_SYSGEN_db2inst1_SECRET_2021-04-29-11.22.01
```

The DEK is not externalized and does not need to be rotated. However, if you wish to
rotate the DEK you can take an offline backup and restore to a new encrypted
database, thus generating a new DEK.

## 8.2.10 Turn Off ALLOW_KEY_INSERT_WITHOUT_KEYSTORE_BACKUP (Manual)

Level: L2+L1

```text
$ cat ekeystore.cfg
VERSION=1
PRODUCT_NAME=Luna
ALLOW_KEY_INSERT_WITHOUT_KEYSTORE_BACKUP=false LIBRARY=/usr/safenet/lunaclient/luna6.1/lib/libCryptoki2_64.so SLOT_LABEL=DB2Partition
NEW_OBJECT_TYPE=PRIVATE KEYSTORE_STASH=/home/db2inst1/sqllib/security/pkcs11.sth
```

For maximum security, turn the setting off and create the keys outside of Db2. This way
you will also be able to manage the labeling scheme across the Db2 instances and
prevent name collision between different databases.

## 8.2.11 Keep Master Key Labels Unique (Manual)

Level: L2+L1

Update the SOP to provide guidance found missing during the audit.

## 8.2.12 Retain All Master Keys (Manual)

Level: L2+L1

Update the SOP to provide guidance found missing during the audit.

## 8.2.13 Set CFG Values in a Single Command (Manual)

Level: L2+L1

You can execute the following command to change the values in one line:

```text
db2 => update dbm cfg using keystore_type pkcs12
       keystore_location /path/to/file.p12;
DB20000I The UPDATE DATABASE MANAGER CONFIGURATION command completed successfully.
```

## 8.2.14 Key Rotation in HADR Environment (Manual)

Level: L2+L1

Retain all Master Keys until you are certain they are not use on any of the hosts in an
HADR environment.
The same DEK and master key is used on all members in a DPF or pureScale
deployment and each member requires access to the keystore to access master keys,
which can be a shared file.
9 Additional Considerations
This section provides additional considerations on protecting and maintaining the
database instance.

## 9.1 Leverage the Least Privilege Principle (Manual)

Level: L1

Ensure that all accounts have the absolute minimal privilege granted to perform their
tasks.

## 9.2 Enable Backup Redundancy (Manual)

Level: L1

Define and implement a process to replicate your backups onto multiple locations.

## 9.3 Protecting Backups (Manual)

Level: L1

Define a security policy for all backups that specifies the privileges they should be
assigned.
