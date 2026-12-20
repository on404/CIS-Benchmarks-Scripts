# Remediation steps - CIS IBM DB2 10 Benchmark v1.1.0 (archived)

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 Install the latest fix packs (Not Scored)

Level: L1 RDBMS , L2 , L1 Windows Host OS , L2 Windows Host OS , L1 Linux Host OS , L2 Linux Host OS

Apply the latest fix pack as offered from IBM.

## 1.2 Use IP address rather than hostname (Scored)

Level: L1 Windows Host OS , L2 Windows Host OS , L1 Linux Host OS , L2 Linux Host OS

1. Drop all existing nodes
2. Recreate node directory using IP addresses and not hostnames

## 1.3 Leverage the least privilege principle (Not Scored)

Level: L1 RDBMS , L2 , L1 Windows Host OS , L2 Windows Host OS , L1 Linux Host OS , L2 Linux Host OS

Ensure that all accounts have the absolute minimal privilege granted to perform their tasks.

## 1.4 Use non-default account names (Scored)

Level: L1 Windows Host OS , L2 Windows Host OS , L1 Linux Host OS , L2 Linux Host OS

For each account with a default name, either change the name to a name that is not well-
known or delete the account if it is not needed.

## 1.5 Configure DB2 to use non-standard ports (Not Scored)

Level: L1 Windows Host OS , L2 Windows Host OS , L1 Linux Host OS , L2 Linux Host OS

Assign a non-default port (a value other than 50000) to the default DB2 instance.

## 1.6 Creating the database with the RESTERICTIVE clause (Not Scored)

Level: L1 RDBMS , L2 RDBMS , L1 Windows Host OS , L2 Windows Host OS , L1 Linux Host OS , L2 Linux Host OS

There is no remediation for this parameter due to the fact that the placement of the
RESTRICTIVE clause happens within the CREATE DATABASE statement.  Unless your backup
strategies allow for a complete overhaul of your environment where you are able to recreate the
database with the RESTRICTIVE clause, we do not recommend changing this parameter.
However, if you would like to align your database configuration to that which
the RESTRICTIVE clause would provide, please ensure the following:
1. SYSCAT.DBAUTH – Ensure PUBLIC is NOT granted the following authorities:
• CREATETAB
• BINDADD
• CONNECT
• IMPLICIT_SCHEMA
2. SYSCAT.TABAUTH – Ensure PUBLIC is NOT granted the following privileges:
• SELECT on all SYSCAT and SYSIBM tables
• SELECT and UPDATE on all SYSSTAT tables
• SELECT on the following views in schema SYSIBMADM:
o ALL_*
o USER_*
o ROLE_*
o SESSION_*
o DICTIONARY
o TAB
3. SYSCAT.ROUTINEAUTH – Ensure PUBLIC is NOT granted the following privileges:
• EXECUTE with GRANT on all procedures in schema SQLJ
• EXECUTE with GRANT on all functions and procedures in schema SYSFUN
• EXECUTE with GRANT on all functions and procedures in schema SYSPROC
• EXECUTE on all table functions in schema SYSIBM
• EXECUTE on all other procedures in schema SYSIBM
4. SYSCAT.MODULEAUTH – Ensure PUBLIC is NOT granted the following privileges:
• EXECUTE on the following modules in schema SYSIBMADM:
o DBMS_DDL
o DBMS_JOB
o DBMS_LOB
o DBMS_OUTPUT
o DBMS_SQL
o DBMS_STANDARD
o DBMS_UTILITY
5. SYSCAT.PACKAGEAUTH – Ensure PUBLIC is NOT granted the following privileges:
• BIND on all packages created in the NULLID schema
• EXECUTE on all packages created in the NULLID schema
6. SYSCAT.SCHEMAAUTH – Ensure PUBLIC is NOT granted the following privileges:
• CREATEIN on schema SQLJ
• CREATEIN on schema NULLID
7. SYSCAT.TBSPACEAUTH – Ensure PUBLIC is NOT granted the USE privilege on table
space USERSPACE1.
8. SYSCAT.WORKLOADAUTH – Ensure PUBLIC is NOT granted the USAGE privilege on
SYSDEFAULTUSERWORKLOAD.
9. SYSCAT.VARIABLEAUTH – Ensure PUBLIC is NOT granted the READ privilege on schema
global variables in the SYSIBM schema.

## 2.1 Secure DB2 Runtime Library (Scored)

Level: L1 Windows Host OS , L2 Windows Host OS , L1 Linux Host OS , L2 Linux Host OS

For Windows:
1. Connect to the DB2 host
2. Right-click on the \NODE000x\sqldbdir directory
3. Choose Properties
4. Select the Security tab
5. Select all DB administrator accounts and grant them the Full Control authority
6. Select all other accounts and revoke all privileges other than Read and Execute
For Linux:
1. Connect to the DB2 host
2. Change to the /NODE000x/sqldbdir directory
3. Change the permission level of the directory to this recommended value

```text
OS => chmod -R 755
```

## 2.2 Secure the database container directory (Scored)

Level: L1 RDBMS , L2 RDBMS , L1 Windows Host OS , L2 Windows Host OS , L1 Linux Host OS , L2 Linux Host OS

Set the privileges for the directory of the containers so that only DB2 administrators have
full access, and all other users have read-only access.

## 2.3 Set umask value for DB2 admin user .profile file (Scored)

Level: L1 Linux Host OS , L2 Linux Host OS

Add umask 022 to the .profile file.

## 2.4 Verify the groups within the DB2_GRP_LOOKUP environment variable are appropriate (Windows only) (Not Scored)

Level: L1 Windows Host OS , L2 Windows Host OS

Alter the value of the DB2_GRP_LOOKUP environment variable so that it includes only the
appropriate groups listed within the local machine/domain.

## 2.5 Verify the domains within the DB2DOMAINLIST environment variable are appropriate (Windows only) (Not Scored)

Level: L1 Windows Host OS , L2 Windows Host OS

Alter the value of the DB2DOMAINLIST environment variable so that it includes only the
appropriate domains.

## 3.1.1 Enable audit buffer (Scored)

Level: L1 RDBMS , L2 RDBMS , L1 Windows Host OS , L2 Windows Host OS , L1 Linux Host OS , L2 Linux Host OS

Perform the following to establish an audit buffer:
1. Attach to the DB2 instance

```text
db2 => attach to $DB2INSTANCE
```

2. Run the following command from the DB2 command window:

```text
db2 => update database manager configuration using audit_buf_sz 1000
```

## 3.1.2 Encrypt user data across the network (Scored)

Level: L1 RDBMS , L2 RDBMS , L1 Windows Host OS , L2 Windows Host OS , L1 Linux Host OS , L2 Linux Host OS

Suggested value is DATA_ENCRYPT so that authentication occurs at the server.
1. Attach to the DB2 instance

```text
db2 => attach to $DB2INSTANCE
```

2. Run the following command from the DB2 command window:

```text
db2 => update database manager configuration using authentication data_encrypt
```

## 3.1.3 Require explicit authorization for cataloging (Scored)

Level: L1 RDBMS , L2 RDBMS , L1 Windows Host OS , L2 Windows Host OS , L1 Linux Host OS , L2 Linux Host OS

Perform the following to require explicit authorization to catalog and uncatalog databases
and nodes.
1. Attach to the DB2 instance

```text
db2 => attach to $DB2INSTANCE
```

2. Run the following command from the DB2 command window:

```text
db2 => update database manager configuration using catalog_noauth no
```

## 3.1.4 Disable datalinks support (Scored)

Level: L1 RDBMS , L2 RDBMS , L1 Windows Host OS , L2 Windows Host OS , L1 Linux Host OS , L2 Linux Host OS

1. Attach to the DB2 instance

```text
db2 => attach to $DB2INSTANCE
```

2. Run the following command from the DB2 command window:

```text
db2 => update database manager configuration using datalinks no
```

## 3.1.5 Secure permissions for default database file path (Scored)

Level: L1 RDBMS , L2 RDBMS , L1 Windows Host OS , L2 Windows Host OS , L1 Linux Host OS , L2 Linux Host OS

For Windows and Linux:
1. Attach to the DB2 instance.

```text
db2 => attach to $DB2INSTANCE
```

2. Run the following command from the DB2 command window to change the default
file path, if necessary:

```text
db2 => update database manager configuration using dftdbpath <valid directory>
```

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

## 3.1.6 Set diagnostic logging to capture errors and warnings (Scored)

Level: L1 RDBMS , L2 RDBMS , L1 Windows Host OS , L2 Windows Host OS , L1 Linux Host OS , L2 Linux Host OS

1. Attach to the DB2 instance

```text
db2 => attach to $DB2INSTANCE
```

2. Run the following command from the DB2 command window:

```text
db2 => update database manager configuration using diaglevel 3
```

## 3.1.7 Secure permissions for all diagnostic logs (Scored)

Level: L1 RDBMS , L2 RDBMS , L1 Windows Host OS , L2 Windows Host OS , L1 Linux Host OS , L2 Linux Host OS

For Windows and Linux, to change the directory for the diagnostic logs:
1. Attach to the DB2 instance

```text
db2 => attach to $DB2INSTANCE
```

2. Run the following command from the DB2 command window:

```text
db2 => update database manager configuration using diagpath <valid directory>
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

## 3.1.8 Require instance name for discovery requests (Scored)

Level: L1 RDBMS , L2 RDBMS , L1 Windows Host OS , L2 Windows Host OS , L1 Linux Host OS , L2 Linux Host OS

The recommended value is KNOWN. Note: this requires a DB2 restart.
1. Attach to the DB2 instance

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

## 3.1.9 Disable instance discoverability (Scored)

Level: L1 RDBMS , L2 RDBMS , L1 Windows Host OS , L2 Windows Host OS , L1 Linux Host OS , L2 Linux Host OS

1. Attach to the DB2 instance

```text
db2 => attach to $DB2INSTANCE
```

2. Run the following command from the DB2 command window:

```text
db2 => update database manager configuration using discover_inst disable
```

## 3.1.10 Authenticate federated users at the instance level (Scored)

Level: L1 RDBMS , L2 RDBMS , L1 Windows Host OS , L2 Windows Host OS , L1 Linux Host OS , L2 Linux Host OS

1. Attach to the DB2 instance

```text
db2 => attach to $DB2INSTANCE
```

2. Run the following command from the DB2 command window:

```text
db2 => update database manager configuration using fed_noauth no
```

## 3.1.11 Set maximum connection limits (Scored)

Level: L1 RDBMS , L2 RDBMS , L1 Windows Host OS , L2 Windows Host OS , L1 Linux Host OS , L2 Linux Host OS

The default value for max_coordagents is set to AUTOMATIC. Allowable range is 1 to 64,000,
or -1 for unlimited. The recommended value is 100.  The following command will set the
max_coordagents to 100, as well as set the max_connections to AUTOMATIC which is also
recommended.
1. Attach to the DB2 instance

```text
db2 => attach to $DB2INSTANCE
```

2. Run the following command from the DB2 command window:

```text
db2 => update database manager configuration using max_coordagents 100 AUTOMATIC
```

If maxappls is NOT less than the value for max_coordagents, then adjust the value of
maxappls accordingly:

```text
 db2 => update database configuration using maxappls <a number less then
max_coordagents>
```

## 3.1.12 Set administrative notification level (Scored)

Level: L1 RDBMS , L2 RDBMS , L1 Windows Host OS , L2 Windows Host OS , L1 Linux Host OS , L2 Linux Host OS

1. Attach to the DB2 instance

```text
db2 => attach to $DB2INSTANCE
```

2. Run the following command from the DB2 command window:

```text
db2 => update database manager configuration using notifylevel 3
```

## 3.1.13 Enable server-based authentication (Scored)

Level: L1 RDBMS , L2 RDBMS , L1 Windows Host OS , L2 Windows Host OS , L1 Linux Host OS , L2 Linux Host OS

The recommended value is SERVER. Note: this will require a DB2 restart.
1. Attach to the DB2 instance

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

## 3.1.14 Set failed archive retry delay (Scored)

Level: L1 RDBMS , L2 RDBMS , L1 Windows Host OS , L2 Windows Host OS , L1 Linux Host OS , L2 Linux Host OS

1. Connect to the DB2 database

```text
db2 => connect to $DB2DATABASE user $USERNAME using $PASSWORD
```

2. To successfully set the archretrydelay within the 10-30 range, run the following
command from the DB2 command window:

```text
db2 => update database configuration using archretrydelay nn  (where nn is a range between 10-30)
```

## 3.1.15 Auto-restart after abnormal termination (Scored)

Level: L1 RDBMS , L2 RDBMS , L1 Windows Host OS , L2 Windows Host OS , L1 Linux Host OS , L2 Linux Host OS

1. Connect to the DB2 database

```text
db2 => connect to $DB2DATABASE user $USERNAME using $PASSWORD
```

2. Run the following command from the DB2 command window:

```text
db2 => update database configuration using autorestart on
```

## 3.1.16 Disable database discovery (Scored)

Level: L1 RDBMS , L2 RDBMS , L1 Windows Host OS , L2 Windows Host OS , L1 Linux Host OS , L2 Linux Host OS

1. Connect to the DB2 database

```text
db2 => connect to $DB2DATABASE user $USERNAME using $PASSWORD
```

2. Run the following command from the DB2 command window:

```text
db2 => update database configuration using discover_db disable
```

## 3.1.17 Secure permissions for the primary archive log location (Scored)

Level: L1 RDBMS , L2 RDBMS , L1 Windows Host OS , L2 Windows Host OS , L1 Linux Host OS , L2 Linux Host OS

For Windows and Linux:
1. Attach to the DB2 instance.
2. Run the following command from the DB2 command window to change the primary
archive log directory, if necessary:

```text
db2 => update database configuration using logarchmeth1 <valid directory>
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

## 3.1.18 Secure permissions for the secondary archive log location (Scored)

Level: L1 Windows Host OS , L2 Windows Host OS , L1 Linux Host OS , L2 Linux Host OS

For Windows and Linux:
1. Attach to the DB2 instance.
2. Run the following command from the DB2 command window to change the
secondary archive log directory, if necessary:

```text
db2 => update database configuration using logarchmeth2 <valid directory>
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
OS => chmod -R 755
```

## 3.1.19 Secure permissions for the tertiary archive log location (Scored)

Level: L1 RDBMS , L2 RDBMS , L1 Windows Host OS , L2 Windows Host OS , L1 Linux Host OS , L2 Linux Host OS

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
For Linux (assuming that the failarchpath parameter includes DISK):
1. Connect to the DB2 host
2. Change to the tertiary archive log directory
3. Change the permissions for the directory

```text
OS => chmod -R 755
```

## 3.1.20 Secure permissions for the log mirror location (Scored)

Level: L1 RDBMS , L2 RDBMS , L1 Windows Host OS , L2 Windows Host OS , L1 Linux Host OS , L2 Linux Host OS

For Windows and Linux:
1. Connect to the DB2 database

```text
db2 => connect to $DB2DATABASE user $USERNAME using $PASSWORD
```

2. Run the following command from the DB2 command window to change the mirror
log directory, if necessary:

```text
db2 => update database configuration using mirrorlogpath <valid path>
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

## 3.1.21 Establish retention set size for backups (Scored)

Level: L1 RDBMS , L2 RDBMS , L1 Windows Host OS , L2 Windows Host OS , L1 Linux Host OS , L2 Linux Host OS

1. Connect to the DB2 database

```text
db2 => connect to $DB2DATABASE user $USERNAME using $PASSWORD
```

2. Run the following command from the DB2 command window:

```text
db2 => update database configuration using num_db_backups 12
```

## 3.1.22 Set archive log failover retry limit (Scored)

Level: L1 RDBMS , L2 RDBMS , L1 Windows Host OS , L2 Windows Host OS , L1 Linux Host OS , L2 Linux Host OS

1. Connect to the DB2 database

```text
db2 => connect to $DB2DATABASE user $USERNAME using $PASSWORD
```

2. Run the following command from the DB2 command window:

```text
db2 => update database configuration using numarchretry 5
```

3.2 Database Manager Configuration parameters
Database Configuration Parameters set several resource limits [values] to be allocated to a
database. Many database configuration parameters can be modified to optimize
performance and capacity.

## 3.2.1 TCP/IP service name - svcename (Scored)

Level: L2

Run the following command to set the svcename parameter value.

```text
update dbm cfg using svcename <value> immediate or deferred
```

## 3.2.2 SSL service name - ssl_svcename (Scored)

Level: L2

Run the following command to set the ssl_svcename parameter value.

```text
update dbm cfg using ssl_svcename <value> immediate or deferred
```

## 3.2.3 Authentication type for incoming connections at the server - srvcon_auth (Scored)

Level: L2

Run the following command to update the current value of the srvcon_auth database
configuration parameter to the correct value:

```text
db2 => update dbm cfg using srvcon_auth <any supported authentication>
```

## 3.2.4 Database Manager Configuration parameter: trust_allclnts (Not Scored)

Level: L1 Windows Host OS , L2 Windows Host OS , L1 Linux Host OS , L2 Linux Host OS

To specify client-side authentication, issue the following command to set the parameter to
'YES':

```text
db2=> update dbm cfg using trust_allclnts YES
```

To specify server-side authentication, issue the following command to set the parameter to
'NO':

```text
db2=> update dbm cfg using trust_allclnts NO
```

## 3.2.5 Database Manager Configuration parameter: trust_clntauth (Not Scored)

Level: L1 Windows Host OS , L2 Windows Host OS , L1 Linux Host OS , L2 Linux Host OS

Issue the following command to set the parameter to 'CLIENT' or 'SERVER':

```text
db2=> update dbm cfg using trust_clntauth <CLIENT/SERVER>
```

## 4.1 Review Organization's Policies against DB2 RCAC Policies (Not Scored)

Level: L2

1. Create RCAC policies for each 'gap' listed from the Audit procedure.
2. Review the newly created DB2 RCAC policy against the organization's written
policies.

## 4.2 Secure SECADM Authority (Not Scored)

Level: L1 RDBMS , L2 RDBMS , L1 Windows Host OS , L2 Windows Host OS , L1 Linux Host OS , L2 Linux Host OS

It is important to consider reviewing the members of the SECADM authority when
implementing this recommendation. Such consideration of this review is addressed in
Section 7.5 of this document.

## 4.3 Review Users, Groups, and Roles (Not Scored)

Level: L1 Windows Host OS , L2 Windows Host OS , L1 Linux Host OS , L2 Linux Host OS

1. To remove users from your database environment:
Linux:

```text
userdel -r <user name>
```

Windows:
1. Run compmgmt.msc
2. Click 'Local Users and Groups'
3. Double click 'Users'
4. Right-click on \<user name\>
5. Select 'Delete'
2. To remove groups from your database environment:
Linux:

```text
groupdel <group name>
```

Windows:
1. Run compmgmt.msc
2. Click 'Local Users and Groups'
3. Double click 'Groups'
4. Right-click on \<group name\>
5. Select 'Delete'
3. To remove roles or role members from your database environment
a. Attach to DB2 Instance:

```text
db2 => attach to $DB2INSTANCE
```

b. Connect to DB2 database:

```text
db2 => connect to $DBNAME
```

c. To remove role members from roles:

```text
db2 => revoke role <role name> from <user/group/role member>
```

d. To remove roles:

```text
db2 => drop role <role name>
```

## 4.4 Review Row Permission logic according to policy (Not Scored)

Level: L2

1. Create RCAC Policies for each 'gap' listed from the Audit procedure.
2. Review the newly created DB2 RCAC policy against the organization's policy

## 4.5 Review Column Mask logic according to policy (Not Scored)

Level: L2

1. Create RCAC Policies for each 'gap' listed from the Audit procedure.
2. Review the newly created DB2 RCAC policy against the organization's written policy.

## 5.1 Enable Backup Redundancy (Not Scored)

Level: L1 RDBMS , L2 RDBMS , L1 Windows Host OS , L2 Windows Host OS , L1 Linux Host OS , L2 Linux Host OS

Define and implement a process to replicate your backups onto multiple locations.

## 5.2 Protecting Backups (Not Scored)

Level: L1 RDBMS , L2 RDBMS , L1 Windows Host OS , L2 Windows Host OS , L1 Linux Host OS , L2 Linux Host OS

Define a security policy for all backups that specifies the privileges they should be assigned.

## 5.3 Enable Automatic Database Maintenance (Scored)

Level: L1 RDBMS , L2 RDBMS , L1 Windows Host OS , L2 Windows Host OS , L1 Linux Host OS , L2 Linux Host OS

1. Connect to the DB2 database:

```text
db2 => connect to $DB2DATABASE user $USERNAME using $PASSWORD
```

2. Run the following command from the DB2 command window:

```text
db2 => update database configuration using auto_maint on
```

6 Securing Database Objects
Note: SYSCAT views have underlying SYSIBM tables that are also granted access by the
PUBLIC group by default. Ensure that permissions applied to these tables revoke access
from unnecessary users. If the database was created using the RESTRICTIVE option, then
grants to PUBLIC are voided.

## 6.1 Restrict Access to SYSCAT.AUDITPOLICIES (Scored)

Level: L1 RDBMS , L2 RDBMS , L1 Windows Host OS , L2 Windows Host OS , L1 Linux Host OS , L2 Linux Host OS

Perform the following to revoke access from PUBLIC.
1. Connect to the DB2 database.

```text
db2 => connect to $DB2DATABASE user $USERNAME using $PASSWORD
```

2. Run the following command from the DB2 command window:

```text
db2 => REVOKE SELECT ON SYSCAT.AUDITPOLICIES FROM PUBLIC
```

## 6.2 Restrict Access to SYSCAT.AUDITUSE (Scored)

Level: L1 RDBMS , L2 RDBMS , L1 Windows Host OS , L2 Windows Host OS , L1 Linux Host OS , L2 Linux Host OS

Revoke access from PUBLIC.
1. Connect to the DB2 database.

```text
db2 => connect to $DB2DATABASE user $USERNAME using $PASSWORD
```

2. Run the following command from the DB2 command window:

```text
db2 => REVOKE SELECT ON SYSCAT.AUDITUSE FROM PUBLIC
```

## 6.3 Restrict Access to SYSCAT.DBAUTH (Scored)

Level: L1 RDBMS , L2 RDBMS , L1 Windows Host OS , L2 Windows Host OS , L1 Linux Host OS , L2 Linux Host OS

Perform the following to revoke access from PUBLIC.
1. Connect to the DB2 database.

```text
db2 => connect to $DB2DATABASE user $USERNAME using $PASSWORD
```

2. Run the following command from the DB2 command window:

```text
db2 => REVOKE SELECT ON SYSCAT.DBAUTH FROM PUBLIC
```

## 6.4 Restrict Access to SYSCAT.COLAUTH (Scored)

Level: L1 RDBMS , L2 RDBMS , L1 Windows Host OS , L2 Windows Host OS , L1 Linux Host OS , L2 Linux Host OS

Perform the following to revoke access from PUBLIC.
1. Connect to the DB2 database.

```text
db2 => connect to $DB2DATABASE user $USERNAME using $PASSWORD
```

2. Run the following command from the DB2 command window:

```text
db2 => REVOKE SELECT ON SYSCAT.COLAUTH FROM PUBLIC
```

## 6.5 Restrict Access to SYSCAT.EVENTS (Scored)

Level: L2

Perform the following to revoke access from PUBLIC.
1. Connect to the DB2 database.

```text
db2 => connect to $DB2DATABASE user $USERNAME using $PASSWORD
```

2. Run the following command from the DB2 command window:

```text
db2 => REVOKE SELECT ON SYSCAT.EVENTS FROM PUBLIC
```

## 6.6 Restrict Access to SYSCAT.EVENTTABLES (Scored)

Level: L2

Perform the following to revoke access from PUBLIC.
1. Connect to the DB2 database.

```text
db2 => connect to $DB2DATABASE user $USERNAME using $PASSWORD
```

2. Run the following command from the DB2 command window:

```text
db2 => REVOKE SELECT ON SYSCAT.EVENTTABLES FROM PUBLIC
```

## 6.7 Restrict Access to SYSCAT.ROUTINES (Scored)

Level: L1 RDBMS , L2 RDBMS , L1 Windows Host OS , L2 Windows Host OS , L1 Linux Host OS , L2 Linux Host OS

Perform the following to revoke access from PUBLIC.
1. Connect to the DB2 database.

```text
db2 => connect to $DB2DATABASE user $USERNAME using $PASSWORD
```

2. Run the following command from the DB2 command window:

```text
db2 => REVOKE SELECT ON SYSCAT.ROUTINES FROM PUBLIC
```

## 6.8 Restrict Access to SYSCAT.INDEXAUTH (Scored)

Level: L2

Revoke access from PUBLIC.
1. Connect to the DB2 database.

```text
db2 => connect to $DB2DATABASE user $USERNAME using $PASSWORD
```

2. Run the following command from the DB2 command window:

```text
db2 => REVOKE SELECT ON SYSCAT.INDEXAUTH FROM PUBLIC
```

## 6.9 Restrict Access to SYSCAT.PACKAGEAUTH (Scored)

Level: L1 RDBMS , L2 RDBMS , L1 Windows Host OS , L2 Windows Host OS , L1 Linux Host OS , L2 Linux Host OS

Perform the following to revoke access from PUBLIC.
1. Connect to the DB2 database.

```text
db2 => connect to $DB2DATABASE user $USERNAME using $PASSWORD
```

2. Run the following command from the DB2 command window:

```text
db2 => REVOKE SELECT ON SYSCAT.PACKAGEAUTH FROM PUBLIC
```

## 6.10 Restrict Access to SYSCAT.PACKAGES (Scored)

Level: L1 RDBMS , L2 RDBMS , L1 Windows Host OS , L2 Windows Host OS , L1 Linux Host OS , L2 Linux Host OS

Perform the following to revoke access from PUBLIC.
1. Connect to the DB2 database.

```text
db2 => connect to $DB2DATABASE user $USERNAME using $PASSWORD
```

2. Run the following command from the DB2 command window:

```text
db2 => REVOKE SELECT ON SYSCAT.PACKAGES FROM PUBLIC
```

## 6.11 Restrict Access to SYSCAT.PASSTHRUAUTH (Scored)

Level: L1 RDBMS , L2 RDBMS , L1 Windows Host OS , L2 Windows Host OS , L1 Linux Host OS , L2 Linux Host OS

Perform the following to revoke access from PUBLIC.
1. Connect to the DB2 database.

```text
db2 => connect to $DB2DATABASE user $USERNAME using $PASSWORD
```

2. Run the following command from the DB2 command window:

```text
db2 => REVOKE SELECT ON SYSCAT.PASSTHRUAUTH FROM PUBLIC
```

## 6.12 Restrict Access to SYSCAT.SECURITYPOLICIES (Scored)

Level: L1 RDBMS , L2 RDBMS , L1 Windows Host OS , L2 Windows Host OS , L1 Linux Host OS , L2 Linux Host OS

Perform the following to revoke access from PUBLIC.
1. Connect to the DB2 database.

```text
db2 => connect to $DB2DATABASE user $USERNAME using $PASSWORD
```

2. Run the following command from the DB2 command window:

```text
db2 => REVOKE SELECT ON SYSCAT SYSCAT.SECURITYPOLICIES FROM PUBLIC
```

## 6.13 Restrict Access to SYSCAT.SECURITYPOLICYEXEMPTIONS (Scored)

Level: L1 RDBMS , L2 RDBMS , L1 Windows Host OS , L2 Windows Host OS , L1 Linux Host OS , L2 Linux Host OS

Perform the following to revoke access from PUBLIC.
1. Connect to the DB2 database.

```text
db2 => connect to $DB2DATABASE user $USERNAME using $PASSWORD
```

2. Run the following command from the DB2 command window:

```text
db2 => REVOKE SELECT ON SYSCAT.SECURITYPOLICYEXEMPTIONS FROM PUBLIC
```

## 6.14 Restrict Access to SYSCAT.SURROGATEAUTHIDS (Scored)

Level: L1 RDBMS , L2 RDBMS , L1 Windows Host OS , L2 Windows Host OS , L1 Linux Host OS , L2 Linux Host OS

Perform the following to revoke access from PUBLIC.
1. Connect to the DB2 database.

```text
db2 => connect to $DB2DATABASE user $USERNAME using $PASSWORD
```

2. Run the following command from the DB2 command window:

```text
db2 => REVOKE SELECT ON SYSCAT.SURROGATEAUTHIDS FROM PUBLIC
```

## 6.15 Restrict Access to SYSCAT.ROLEAUTH (Scored)

Level: L1 RDBMS , L2 RDBMS , L1 Windows Host OS , L2 Windows Host OS , L1 Linux Host OS , L2 Linux Host OS

Perform the following to revoke access from PUBLIC.
1. Connect to the DB2 database.

```text
db2 => connect to $DB2DATABASE user $USERNAME using $PASSWORD
```

2. Run the following command from the DB2 command window:

```text
db2 => REVOKE SELECT ON SYSCAT.ROLEAUTH FROM PUBLIC
```

## 6.16 Restrict Access to SYSCAT.ROLES (Scored)

Level: L1 RDBMS , L2 RDBMS , L1 Windows Host OS , L2 Windows Host OS , L1 Linux Host OS , L2 Linux Host OS

Perform the following to revoke access from PUBLIC.
1. Connect to the DB2 database.

```text
db2 => connect to $DB2DATABASE user $USERNAME using $PASSWORD
```

2. Run the following command from the DB2 command window:

```text
db2 => REVOKE SELECT ON SYSCAT.ROLES FROM PUBLIC
```

## 6.17 Restrict Access to SYSCAT.ROUTINEAUTH (Scored)

Level: L1 RDBMS , L2 RDBMS , L1 Windows Host OS , L2 Windows Host OS , L1 Linux Host OS , L2 Linux Host OS

Perform the following to revoke access from PUBLIC.
1. Connect to the DB2 database.

```text
db2 => connect to $DB2DATABASE user $USERNAME using $PASSWORD
```

2. Run the following command from the DB2 command window:

```text
db2 => REVOKE SELECT ON SYSCAT.ROUTINEAUTH FROM PUBLIC
```

## 6.18 Restrict Access to SYSCAT.SCHEMAAUTH (Scored)

Level: L1 RDBMS , L2 RDBMS , L1 Windows Host OS , L2 Windows Host OS , L1 Linux Host OS , L2 Linux Host OS

Perform the following to revoke access from PUBLIC.
1. Connect to the DB2 database.

```text
db2 => connect to $DB2DATABASE user $USERNAME using $PASSWORD
```

2. Run the following command from the DB2 command window:

```text
db2 => REVOKE SELECT ON SYSCAT.SCHEMAAUTH FROM PUBLIC
```

## 6.19 Restrict Access to SYSCAT.SCHEMATA (Scored)

Level: L1 RDBMS , L2 RDBMS , L1 Windows Host OS , L2 Windows Host OS , L1 Linux Host OS , L2 Linux Host OS

Perform the following to revoke access from PUBLIC.
1. Connect to the DB2 database.

```text
db2 => connect to $DB2DATABASE user $USERNAME using $PASSWORD
```

2. Run the following command from the DB2 command window:

```text
db2 => REVOKE SELECT ON SYSCAT.SCHEMATA FROM PUBLIC
```

## 6.20 Restrict Access to SYSCAT.SEQUENCEAUTH (Scored)

Level: L1 RDBMS , L2 RDBMS , L1 Windows Host OS , L2 Windows Host OS , L1 Linux Host OS , L2 Linux Host OS

Perform the following to revoke access from PUBLIC.
1. Connect to the DB2 database.

```text
db2 => connect to $DB2DATABASE user $USERNAME using $PASSWORD
```

2. Run the following command from the DB2 command window:

```text
db2 => REVOKE SELECT ON SYSCAT.SEQUENCEAUTH FROM PUBLIC
```

## 6.21 Restrict Access to SYSCAT.STATEMENTS (Scored)

Level: L1 RDBMS , L2 RDBMS , L1 Windows Host OS , L2 Windows Host OS , L1 Linux Host OS , L2 Linux Host OS

Perform the following to revoke access from PUBLIC.
1. Connect to the DB2 database.

```text
db2 => connect to $DB2DATABASE user $USERNAME using $PASSWORD
```

2. Run the following command from the DB2 command window:

```text
db2 => REVOKE SELECT ON SYSCAT.STATEMENTS FROM PUBLIC
```

## 6.22 Restrict Access to SYSCAT.TABAUTH (Scored)

Level: L1 RDBMS , L2 RDBMS , L1 Windows Host OS , L2 Windows Host OS , L1 Linux Host OS , L2 Linux Host OS

Perform the following to revoke access from PUBLIC.
1. Connect to the DB2 database.

```text
db2 => connect to $DB2DATABASE user $USERNAME using $PASSWORD
```

2. Run the following command from the DB2 command window:

```text
db2 => REVOKE SELECT ON SYSCAT.TABAUTH FROM PUBLIC
```

## 6.23 Restrict Access to SYSCAT.TBSPACEAUTH (Scored)

Level: L1 RDBMS , L2 RDBMS , L1 Windows Host OS , L2 Windows Host OS , L1 Linux Host OS , L2 Linux Host OS

Perform the following to revoke access from PUBLIC.
1. Connect to the DB2 database.

```text
db2 => connect to $DB2DATABASE user $USERNAME using $PASSWORD
```

2. Run the following command from the DB2 command window:

```text
db2 => REVOKE SELECT ON SYSCAT.TBSPACEAUTH FROM PUBLIC
```

## 6.24 Restrict Access to Tablespaces (Scored)

Level: L1 RDBMS , L2 RDBMS , L1 Windows Host OS , L2 Windows Host OS , L1 Linux Host OS , L2 Linux Host OS

Perform the following to revoke access from PUBLIC.
1. Connect to the DB2 database.

```text
db2 => connect to $DB2DATABASE user $USERNAME using $PASSWORD
```

2. Run the following command from the DB2 command window:

```text
db2 => REVOKE USE OF TABLESPACE [$tablespace_name] FROM PUBLIC
```

## 6.25 Restrict Access to SYSCAT.MODULEAUTH (Scored)

Level: L2

Perform the following to revoke access from PUBLIC.
1. Connect to the DB2 database.

```text
db2 => connect to $DB2DATABASE user $USERNAME using $PASSWORD
```

2. Run the following command from the DB2 command window:

```text
db2 => revoke select on syscat.moduleauth from public
```

## 6.26 Restrict Access to SYSCAT.VARIABLEAUTH (Scored)

Level: L2

Perform the following to revoke access from PUBLIC.
1. Connect to the DB2 database.

```text
db2 => connect to $DB2DATABASE user $USERNAME using $PASSWORD
```

2. Run the following command from the DB2 command window:

```text
db2 => revoke select on syscat.variableauth from public
```

## 6.27 Restrict Access to SYSCAT.WORKLOADAUTH (Scored)

Level: L2

Perform the following to revoke access from PUBLIC.
1. Connect to the DB2 database.

```text
db2 => connect to $DB2DATABASE user $USERNAME using $PASSWORD
```

2. Run the following command from the DB2 command window:

```text
db2 => db2 => revoke select on syscat.workloadauth from public
```

## 6.28 Restrict Access to SYSCAT.XSROBJECTAUTH (Scored)

Level: L2

Perform the following to revoke access from PUBLIC.
1. Connect to the DB2 database.

```text
db2 => connect to $DB2DATABASE user $USERNAME using $PASSWORD
```

2. Run the following command from the DB2 command window:

```text
db2 => revoke select on syscat.xsrmoduleauth from public
```

## 6.29 Restrict Access to SYSCAT.AUTHORIZATIONIDS (Scored)

Level: L1 , L2 , L1 Windows Host OS , L2 Windows Host OS , L1 Linux Host OS , L2 Linux Host OS

Perform the following to revoke access from PUBLIC.
1. Connect to the DB2 database.

```text
db2 => connect to $DB2DATABASE user $USERNAME using $PASSWORD
```

2. Run the following command from the DB2 command window:

```text
db2 => revoke select on syscat.AUTHORIZATIONIDS from public
```

## 6.30 Restrict Access to SYSIBMADM.OBJECTOWNERS (Scored)

Level: L1 RDBMS , L2 , L1 Windows Host OS , L2 Windows Host OS , L1 Linux Host OS , L2 Linux Host OS

Perform the following to revoke access from PUBLIC.
1. Connect to the DB2 database.

```text
db2 => connect to $DB2DATABASE user $USERNAME using $PASSWORD
```

2. Run the following command from the DB2 command window:

```text
db2 => revoke select on SYSIBMADM.OBJECTOWNERS from public
```

## 6.31 Restrict Access to SYSIBMADM.PRIVILEGES (Scored)

Level: L1 RDBMS , L2 , L1 Windows Host OS , L2 Windows Host OS , L1 Linux Host OS , L2 Linux Host OS

Perform the following to revoke access from PUBLIC.
1. Connect to the DB2 database.

```text
db2 => connect to $DB2DATABASE user $USERNAME using $PASSWORD
```

2. Run the following command from the DB2 command window:

```text
db2 => revoke select on SYSIBMADM.PRIVILEGES from public
```

## 7.1 Secure SYSADM authority (Scored)

Level: L2

Define a valid group name for the SYSADM group.
1. Attach to the DB2 instance.

```text
db2 => attach to $DB2INSTANCE
```

2. Run the following command from the DB2 command window:

```text
db2 => update database manager configuration using sysadm_group <sys adm group
name>
```

## 7.2 Secure SYSCTRL authority (Scored)

Level: L2

Define a valid group name for the SYSCTRL group.
1. Attach to the DB2 instance.

```text
db2 => attach to $DB2INSTANCE
```

2. Run the following command from the DB2 command window:

```text
db2 => update database manager configuration using sysctrl_group <sys control group name>
```

## 7.3 Secure SYSMAINT Authority (Scored)

Level: L1 RDBMS , L2 , L1 Windows Host OS , L2 Windows Host OS , L1 Linux Host OS , L2 Linux Host OS

Define a valid group name for the SYSMAINT group.
1. Attach to the DB2 instance.

```text
db2 => attach to $DB2INSTANCE
```

2. Run the following command from the DB2 command window:

```text
db2 => update database manager configuration using sysmaint_group <sys maintenance group name>
```

## 7.4 Secure SYSMON Authority (Scored)

Level: L1 RDBMS , L2 , L1 Windows Host OS , L2 Windows Host OS , L1 Linux Host OS , L2 Linux Host OS

Define a valid group name for the SYSMON group.
1. Attach to the DB2 instance.

```text
db2 => attach to $DB2INSTANCE
```

2. Run the following command from the DB2 command window:

```text
db2 => update database manager configuration using sysmon_group <sys monitor group name>
```

## 7.5 Secure SECADM Authority (Scored)

Level: L1 RDBMS , L2 , L1 Windows Host OS , L2 Windows Host OS , L1 Linux Host OS , L2 Linux Host OS

Revoke this permission from any unauthorized users.
1. Connect to the DB2 database.

```text
db2 => connect to $DB2DATABASE user $USERNAME using $PASSWORD
```

2. Run the following command from the DB2 command window:

```text
db2 => REVOKE SECADM ON DATABASE FROM USER <username>
```

## 7.6 Secure DBADM Authority (Scored)

Level: L1 RDBMS , L2 , L1 Windows Host OS , L2 Windows Host OS , L1 Linux Host OS , L2 Linux Host OS

Revoke this permission from any unauthorized users.
1. Connect to the DB2 database.

```text
db2 => connect to $DB2DATABASE user $USERNAME using $PASSWORD
```

2. Run the following command from the DB2 command window:

```text
db2 => REVOKE DBADM ON DATABASE FROM USER <username>
```

## 7.7 Secure SQLADM Authority (Scored)

Level: L1 RDBMS , L2 RDBMS , L1 Windows Host OS , L2 Windows Host OS , L1 Linux Host OS , L2 Linux Host OS

Revoke SQLADM authority from any unauthorized users.

```text
REVOKE SQLADM ON DATABASE FROM USER <username>
```

## 7.8 Secure DATAACCESS Authority (Scored)

Level: L1 RDBMS , L2 RDBMS , L1 Windows Host OS , L2 Windows Host OS , L1 Linux Host OS , L2 Linux Host OS

Revoke DATAACCESS authority from any unauthorized users.

```text
REVOKE DATAACCESS ON DATABASE FROM USER <username>
```

## 7.9 Secure ACCESSCTRL Authority (Scored)

Level: L1 RDBMS , L2 RDBMS , L1 Windows Host OS , L2 Windows Host OS , L1 Linux Host OS , L2 Linux Host OS

Revoke ACCESSCTRL authority from any unauthorized users.

```text
REVOKE ACCESSCTRL ON DATABASE FROM USER <username>
```

## 7.10 Secure WLMADM authority (Scored)

Level: L1 RDBMS , L2 RDBMS , L1 Windows Host OS , L2 Windows Host OS , L1 Linux Host OS , L2 Linux Host OS

Revoke any user who should NOT have WLMADM authority:

```text
REVOKE WLMADM ON DATABASE FROM USER <username>
```

## 7.11 Secure CREATAB Authority (Scored)

Level: L1 RDBMS , L2 RDBMS , L1 Windows Host OS , L2 Windows Host OS , L1 Linux Host OS , L2 Linux Host OS

Revoke this permission from any unauthorized users.
1. Connect to the DB2 database.

```text
db2 => connect to $DB2DATABASE user $USERNAME using $PASSWORD
```

2. Run the following command from the DB2 command window:

```text
db2 => REVOKE CREATAB ON DATABASE FROM USER <username>
```

## 7.12 Secure BINDADD Authority (Scored)

Level: L1 RDBMS , L2 RDBMS , L1 Windows Host OS , L2 Windows Host OS , L1 Linux Host OS , L2 Linux Host OS

Revoke this permission from any unauthorized users.
1. Connect to the DB2 database.

```text
db2 => connect to $DB2DATABASE user $USERNAME using $PASSWORD
```

2. Run the following command from the DB2 command window:

```text
db2 => REVOKE BINDADD ON DATABASE FROM USER <username>
```

## 7.13 Secure CONNECT Authority (Scored)

Level: L1 RDBMS , L2 RDBMS , L1 Windows Host OS , L2 Windows Host OS , L1 Linux Host OS , L2 Linux Host OS

Revoke this permission from any unauthorized users.
1. Connect to the DB2 database.

```text
db2 => connect to $DB2DATABASE user $USERNAME using $PASSWORD
```

2. Run the following command from the DB2 command window:

```text
db2 => REVOKE CONNECT ON DATABASE FROM USER <username>
```

## 7.14 Secure LOAD Authority (Scored)

Level: L1 RDBMS , L2 RDBMS , L1 Windows Host OS , L2 Windows Host OS , L1 Linux Host OS , L2 Linux Host OS

Revoke this permission from any unauthorized users.
1. Connect to the DB2 database.

```text
db2 => connect to $DB2DATABASE user $USERNAME using $PASSWORD
```

2. Run the following command from the DB2 command window:

```text
db2 => REVOKE LOAD ON DATABASE FROM USER <username>
```

## 7.15 Secure EXTERNALROUTINE Authority (Scored)

Level: L1 RDBMS , L2 RDBMS , L1 Windows Host OS , L2 Windows Host OS , L1 Linux Host OS , L2 Linux Host OS

Revoke this permission from any unauthorized users.
1. Connect to the DB2 database.

```text
db2 => connect to $DB2DATABASE user $USERNAME using $PASSWORD
```

2. Run the following command from the DB2 command window:

```text
db2 => REVOKE CREATE_EXTERNAL_ROUTINE ON DATABASE FROM USER <username>
```

## 7.16 Secure QUIESCECONNECT Authority (Scored)

Level: L1 RDBMS , L2 RDBMS , L1 Windows Host OS , L2 Windows Host OS , L1 Linux Host OS , L2 Linux Host OS

Revoke this permission from any unauthorized users.
1. Connect to the DB2 database.

```text
db2 => connect to $DB2DATABASE user $USERNAME using $PASSWORD
```

2. Run the following command from the DB2 command window:

```text
db2 => REVOKE QUIESCE_CONNECT ON DATABASE FROM USER <username>
```

## 8.1 Review Roles (Scored)

Level: L1 RDBMS , L2 RDBMS , L1 Windows Host OS , L2 Windows Host OS , L1 Linux Host OS , L2 Linux Host OS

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

## 8.2 Review Role Members (Scored)

Level: L1 RDBMS , L2 RDBMS , L1 Windows Host OS , L2 Windows Host OS , L1 Linux Host OS , L2 Linux Host OS

To remove a role member from a particular role:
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

## 8.3 Nested Roles (Scored)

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

## 8.4 Review Roles granted to PUBLIC (Scored)

Level: L1 RDBMS , L2 RDBMS , L1 Windows Host OS , L2 Windows Host OS , L1 Linux Host OS , L2 Linux Host OS

To remove a role member from a particular role:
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

## 8.5 Review Role Grantees with WITH ADMIN OPTION (Scored)

Level: L2

1. Attach to DB2 Instance:

```text
db2 => attach to $DB2INSTANCE
```

2. Connect to DB2 database:

```text
db2 => connect to $DBNAME
```

3. Perform the following query:

```text
db2=> revoke admin option for role <role name> from user <user name>
```

9 General Policy and Procedures
[This space intentionally left blank]

## 9.1 Start and Stop DB2 Instance (Not Scored)

Level: L1 Windows Host OS , L1 Linux Host OS , L2 Windows Host OS , L2 Linux Host OS

Revoke access from any unnecessary users.
1. Connect to the host
2. Review users and groups that have access to start and stop the DB2 instance.
3. Remove start and stop privileges from all users and groups that should not have
them.

## 9.2 Remove Unused Schemas (Not Scored)

Level: L1 RDBMS , L2 RDBMS , L1 Windows Host OS , L2 Windows Host OS , L1 Linux Host OS , L2 Linux Host OS

Remote unnecessary schemas.
1. Connect to the DB2 database.

```text
db2 => connect to $DB2DATABASE user $USERNAME using $PASSWORD
```

2. Run the following command from the DB2 command window:

```text
db2 => drop scheme <scheme name> restrict
```

3. Review unused schemas and remove if necessary

## 9.3 Review System Tablespaces (Scored)

Level: L1 RDBMS , L2 RDBMS , L1 Windows Host OS , L2 Windows Host OS , L1 Linux Host OS , L2 Linux Host OS

1. Connect to the DB2 database.

```text
db2 => connect to $DB2DATABASE user $USERNAME using $PASSWORD
```

2. Review the system tablespaces to identify any user data objects within them.
3. Drop, migrate, or otherwise remove all user data objects (tables, schemas, etc.) from
within the system tablespaces.
4. Revoke write access for the system tablespaces from all users.

## 9.4 Remove Default Databases (Scored)

Level: L1 RDBMS , L2 RDBMS , L1 Windows Host OS , L2 Windows Host OS , L1 Linux Host OS , L2 Linux Host OS

Drop unused sample databases:
1. Connect to the DB2 instance.
2. Run the following command from the DB2 command window:

```text
db2 => drop database sample
```

## 9.5 Enable SSL communication with LDAP server (Scored)

Level: L1 Windows Host OS , L2 Windows Host OS , L1 Linux Host OS , L2 Linux Host OS

Verify the parameter:
1. Connect to the DB2 host
2. Edit the IBMLDAPSecurity.ini file
3. Add or modify the file to include the following parameter:

```text
ENABLE_SSL = TRUE
```

## 9.6 Secure the permission of the IBMLDAPSecurity.ini file (Scored)

Level: L1 Windows Host OS , L2 Windows Host OS , L1 Linux Host OS , L2 Linux Host OS

For Windows:
1. Connect to the DB2 host
2. Right-click over the file directory
3. Choose Properties
4. Select the Security tab
5. Select all administrator accounts and grant them Read and Write authority only
(revoke all others).
6. Select all non-administrator accounts and grant them Read authority only (revoke
all others).
For Linux:
1. Connect to the DB2 host
2. Change to the file directory
3. Change the permission level of the directory

```text
OS => chmod -R 664
```

## 9.7 Secure the permission of the SSLconfig.ini file (Scored)

Level: L1 Windows Host OS , L2 Windows Host OS , L1 Linux Host OS , L2 Linux Host OS

For Windows:
1. Connect to the DB2 host
2. Right-click over the file directory
3. Choose Properties
4. Select the Security tab
5. Select all administrator accounts and grant them the Full Control authority
6. Select the SYSADM group and grant it Read and Write authority only (revoke all
others)
7. Select all other accounts and revoke all privileges to the directory
For Unix:
1. Connect to the DB2 host
2. Change to the file directory
3. Change the permission level of the directory

```text
OS => chmod -R 760
```

## 9.8 Ensure Trusted Contexts are enabled (Not Scored)

Level: L1 Windows Host OS , L2 Windows Host OS , L1 Linux Host OS , L2 Linux Host OS

If there is no enabled Trusted Context object, create a Trusted Context object if needed and
enable it.

## 9.9 Secure plug-in library locations (Not Scored)

Level: L1 Windows Host OS , L2 Windows Host OS , L1 Linux Host OS , L2 Linux Host OS

Change the privileges for all plug-in directories so they are set to 755.
On a Linux system, perform the following for each directory needing its privileges changed:

```text
[db2inst1@tgt-db2-101-abc123 IBM]$ chmod 755 <directory>
```

## 9.10 Ensure that security plug-in support for two-part user IDs is enabled (Not Scored)

Level: L1 Windows Host OS , L2 Windows Host OS , L1 Linux Host OS , L2 Linux Host OS

To enable server authentication that maps two-part user IDs to two-part authorization IDs,
you must set:
• srvcon_pw_plugin to IBMOSauthserverTwoPart
• clnt_pw_plugin to IBMOSauthclientTwoPart
To enable client authentication that maps two-part user IDs to two-part authorization IDs,
you must set:
• srvcon_pw_plugin to IBMOSauthserverTwoPart
• clnt_pw_plugin to IBMOSauthclientTwoPart
To enable Kerberos authentication that maps two-part user IDs to two-part authorization
IDs, you must set:
• srvcon_gssplugin_list to IBMOSkrb5TwoPart
• clnt_krb_plugin to IBMkrb5TwoPart
For example:

```text
db2=> update dbm cfg using srvcon_pw_plugin IBMOSauthserverTwoPart
```

## 9.11 Ensure permissions on communication exit library locations (Not Scored)

Level: L1 Windows Host OS , L2 Windows Host OS , L1 Linux Host OS , L2 Linux Host OS

The database manager looks for communication exit libraries in the following directories:
• Linux 32-bit: $DB2PATH/security32/plugin/commexit
• Linux 64-bit: $DB2PATH/security64/plugin/commexit
• Windows 32-bit and 64-bit: $DB2PATH\security\plugin\commexit\instance_name
After locating the directory, update its permissions. The following is an example for a Linux
64-bit system:

```text
[db2inst1@tgt-db2-101-abcd plugin]$ pwd
/opt/ibm/db2/V10.5/security64/plugin
[db2inst1@tgt-db2-101-abcd IBM]$ chmod -R 750 commexit
```

## 9.12 Ensure audit policies are enabled within the database (Not Scored)

Level: L1 Windows Host OS , L2 Windows Host OS , L1 Linux Host OS , L2 Linux Host OS

Issue the following command to create an audit policy:

```text
db2=> create audit policy AUDIT_TEST CATEGORIES ALL STATUS BOTH
```
