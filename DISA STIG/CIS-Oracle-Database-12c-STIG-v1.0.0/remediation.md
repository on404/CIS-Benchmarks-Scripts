# Remediation steps - CIS Oracle Database 12c STIG Benchmark v1.0.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 O121-BP-021200 Access to default accounts used to support replication must be restricted to authorized DBAs. (Manual)

Level: CAT II

Change the password for default and custom replication accounts and provide the
password to ISSO-authorized users only.

## 1.2 O121-BP-021300 Oracle instance names must not contain Oracle version numbers. (Manual)

Level: CAT II

Follow the instructions in Oracle MetaLink Note 15390.1 (and related documents) to
change the SID for the database without re-creating the database to a value that does
not identify the Oracle version.

## 1.3 O121-BP-021400 Fixed user and public database links must be authorized for use. (Manual)

Level: CAT II

Document all authorized connections from the database to remote databases in the
System Security Plan.
Remove all unauthorized remote database connection definitions from the database.
From SQL*Plus:
drop database link [link name];
OR
drop public database link [link name];
Review remote database connection definitions periodically and confirm their use is still
required and authorized.

## 1.4 O121-BP-021500 A minimum of two Oracle control files must be defined and configured to be stored on separate, archived disks (physical or virtual) or archived partitions on a RAID device. (Manual)

Level: CAT III

To prevent loss of service during disk failure, multiple copies of Oracle control files must
be maintained on separate disks in archived directories or on separate, archived
directories within one or more RAID devices.
Adding or moving a control file requires careful planning and execution.
Consult and follow the instructions for creating control files in the Oracle Database
Administrator's Guide, under Steps for Creating New Control Files.

## 1.5 O121-BP-021600 A minimum of two Oracle redo log groups/files must be defined and configured to be stored on separate, archived physical disks or archived directories on a RAID device. (Manual)

Level: CAT II

To define additional redo log file groups:
From SQL*Plus (Example):
alter database add logfile group 2
('diska:log2.log' ,
'diskb:log2.log') size 50K;
To add additional redo log file [members] to an existing redo log file group:
From SQL*Plus (Example):
alter database add logfile member 'diskc:log2.log'
to group 2;
Replace diska, diskb, diskc with valid, different disk drive specifications.
Replace log#.log file with valid or custom names for the log files.

## 1.6 O121-BP-021700 The Oracle WITH GRANT OPTION privilege must not be granted to non-DBA or non-Application administrator user accounts. (Manual)

Level: CAT II

Revoke privileges granted the WITH GRANT OPTION from non-DBA and accounts that
do not own application objects.
Re-grant privileges without specifying WITH GRANT OPTION.
Note: Do not revoke the system-generated grants such as those found on The
SYS_PLSQL_% objects. They are system generated object types (a.k.a ShadowTypes)
which are created internally by Oracle when you use the Pipelined Table Functions.
This can result in (incorrect) compilation failures and/or invalidations when the users
who are supposed to have access to the shadow types find themselves without access.

## 1.7 O121-BP-021900 The Oracle REMOTE_OS_AUTHENT parameter must be set to FALSE. (Manual)

Level: CAT I

Document remote OS authentication in the System Security Plan.
If not required or not mitigated to an acceptable level, disable remote OS authentication.
From SQL*Plus:
alter system set remote_os_authent = FALSE scope = spfile;
The above SQL*Plus command will set the parameter to take effect at next system
startup.

## 1.8 O121-BP-022000 The Oracle REMOTE_OS_ROLES parameter must be set to FALSE. (Manual)

Level: CAT I

Document remote OS roles in the System Security Plan.
If not required, disable use of remote OS roles.
From SQL*Plus:
alter system set remote_os_roles = FALSE scope = spfile;
The above SQL*Plus command will set the parameter to take effect at next system
startup.

## 1.9 O121-BP-022100 The Oracle SQL92_SECURITY parameter must be set to TRUE. (Manual)

Level: CAT II

Enable SQL92 security.
From SQL*Plus:
alter system set sql92_security = TRUE scope = spfile;
The above SQL*Plus command will set the parameter to take effect at next system
startup.

## 1.10 O121-BP-022200 The Oracle password file ownership and permissions should be limited and the REMOTE_LOGIN_PASSWORDFILE parameter must be set to EXCLUSIVE or NONE. (Manual)

Level: CAT II

Disable use of the REMOTE_LOGIN_PASSWORDFILE where remote administration is
not authorized by specifying a value of NONE.
If authorized, restrict use of a password file to exclusive use by each database by
specifying a value of EXCLUSIVE.
From SQL*Plus:
alter system set REMOTE_LOGIN_PASSWORDFILE = 'EXCLUSIVE' scope = spfile;
OR
alter system set REMOTE_LOGIN_PASSWORDFILE = 'NONE' scope = spfile;
The above SQL*Plus command will set the parameter to take effect at next system
startup.
Restrict ownership and permissions on the Oracle password file to exclude world (Unix)
or everyone (Windows).
More information regarding the ORAPWD file and the
REMOTE_LOGIN_PASSWORDFILE parameter, can be found here:
https://docs.oracle.com/database/121/ADMIN/dba.htm#ADMIN12478

## 1.11 O121-BP-022300 System privileges granted using the WITH ADMIN OPTION must not be granted to unauthorized user accounts. (Manual)

Level: CAT II

Revoke assignment of privileges with the WITH ADMIN OPTION from unauthorized
users and re-grant them without the option.
From SQL*Plus:
revoke [privilege name] from user [username];
Replace [privilege name] with the named privilege and [username] with the named user.
Restrict use of the WITH ADMIN OPTION to authorized administrators.
Document authorized privilege assignments with the WITH ADMIN OPTION in the
System Security Plan.

## 1.12 O121-BP-022400 System Privileges must not be granted to PUBLIC. (Manual)

Level: CAT II

Revoke any system privileges assigned to PUBLIC:
From SQL*Plus:
revoke [system privilege] from PUBLIC;
Replace [system privilege] with the named system privilege.
Note: System privileges are not granted to PUBLIC by default and would indicate a
custom action.

## 1.13 O121-BP-022500 Oracle roles granted using the WITH ADMIN OPTION must not be granted to unauthorized accounts. (Manual)

Level: CAT II

Revoke assignment of roles with the WITH ADMIN OPTION from unauthorized
grantees and re-grant them without the option if required.
SQL statements to remove the admin option from an unauthorized grantee:
revoke from ;
grant to ;
Restrict use of the WITH ADMIN OPTION to authorized administrators.
Document authorized role assignments with the WITH ADMIN OPTION in the System
Security Plan.

## 1.14 O121-BP-022600 Object permissions granted to PUBLIC must be restricted. (Manual)

Level: CAT II

Revoke any privileges granted to PUBLIC for objects that are not owned by Oracle
product accounts.
From SQL*Plus:
revoke [privilege name] from [user name] on [object name];
Assign permissions to custom application user roles based on job functions:
From SQL*Plus:
grant [privilege name] to [user role] on [object name];

## 1.15 O121-BP-022700 The Oracle Listener must be configured to require administration authentication. (Manual)

Level: CAT I

By default, Oracle Net Listener permits only local administration for security reasons. As
a policy, the listener can be administered only by the user who started it. This is
enforced through local operating system authentication. For example, if user1 starts the
listener, then only user1 can administer it. Any other user trying to administer the
listener gets an error. The super user is the only exception.
Remote administration of the listener must not be permitted. If listener administration
from a remote system is required, granting secure remote access to the Oracle DBMS
server and performing local administration is preferred. Authorize and document this
requirement in the System Security Plan.
Note: In Oracle Database 12c Release 1 (12.1), the listener password feature is no
longer supported. This does not cause a loss of security because authentication is
enforced through local operating system authentication. Refer to Oracle Database Net
Services Reference for additional information.

## 1.16 O121-BP-022800 Application role permissions must not be assigned to the Oracle PUBLIC role. (Manual)

Level: CAT II

Revoke role grants from PUBLIC.
Do not assign role privileges to PUBLIC.
From SQL*Plus:
revoke [role name] from PUBLIC;

## 1.17 O121-BP-022900 Oracle application administration roles must be disabled if not required and authorized. (Manual)

Level: CAT II

For each role assignment returned, issue:
From SQL*Plus:
alter user [username] default role all except [role];
If the user has more than one application administration role assigned, then remove
assigned roles from default assignment and assign individually the appropriate default
roles.

## 1.18 O121-BP-023000 Connections by mid-tier web and application systems to the Oracle DBMS from a DMZ or external network must be encrypted. (Manual)

Level: CAT II

Configure communications between the DBMS and remote applications/application
servers to use DoD-approved encryption.

## 1.19 O121-BP-023100 Database job/batch queues must be reviewed regularly to detect unauthorized database job submissions. (Manual)

Level: CAT II

Develop, document and implement procedures to monitor the database job queues for
unauthorized job submissions.
Develop, document and implement a formal migration plan to convert jobs using
DBMS_JOB to use DBMS_SCHEDULER instead for Oracle versions 10.1 and higher.
(This does not apply to DBMS_JOB jobs generated by Oracle itself, such as those for
refreshing materialized views.)
Set the value of the job_queue_processes parameter to a low value to restrict
concurrent DBMS_JOB executions.
Use auditing to capture use of the DBMS_JOB package in the audit trail. Review the
audit trail for unauthorized use of the DBMS_JOB package.

## 1.20 O121-BP-023200 Unauthorized database links must not be defined and active. (Manual)

Level: CAT II

Document all remote or external interfaces used by the DBMS to connect to or allow
connections from remote or external sources.
Include with the documentation as appropriate, any network ports or protocols, security
accounts, and the sensitivity of any data exchanged.
Do not define or configure database links between production databases and test or
development databases.
Note: Oracle Database Advanced Replication is deprecated in Oracle Database 12c.
Use Oracle GoldenGate to replace all features of Advanced Replication, including
multimaster replication, updatable materialized views, hierarchical materialized views,
and deployment templates.

## 1.21 O121-BP-023300 Sensitive information from production database exports must be modified before import to a development database. (Manual)

Level: CAT II

Develop, document and implement policy, procedures and restrictions for production
data import.
Require any users assigned privileges that allow the export of production data from the
database to acknowledge understanding of import policies, procedures and restrictions.
Restrict permissions of development personnel requiring use or access to production
data imported into development databases containing sensitive information to
authorized users.
Implement policy and procedures to modify or remove sensitive information in
production exports prior to import into development databases.

## 1.22 O121-BP-023600 Only authorized system accounts must have the SYSTEM tablespace specified as the default tablespace. (Manual)

Level: CAT II

Create and dedicate tablespaces to support only one application.
Do not share tablespaces between applications.
Do not grant quotas to application object owners on tablespaces not dedicated to their
associated application.
Run the queries:
alter database default tablespace \<tablespace_name\>;
alter database default temporary tablespace \<temporary_tablespace_name\>;
alter user default tablespace \<tablespace_name\> temporary tablespace
\<temporary_tablespace_name\>;
Replace with the named user account.
Replace \<tablespace_name\> with the new default tablespace name.
Replace \<temporary_tablespace_name\> with the new default temporary tablespace
name (typically TEMP).
Repeat the "alter user" for each affected user account.

## 1.23 O121-BP-023700 Application owner accounts must have a dedicated application tablespace. (Manual)

Level: CAT II

Create and assign dedicated tablespaces for the storage of data by each application
using the CREATE TABLESPACE command.

## 1.24 O121-BP-023800 The directories assigned to the LOG_ARCHIVE_DEST* parameters must be protected from unauthorized access. (Manual)

Level: CAT II

Specify a valid and protected directory for archive log files.
Restrict access to the Oracle process and software owner accounts, DBAs, and backup
operator accounts.

## 1.25 O121-BP-023900 The Oracle _TRACE_FILES_PUBLIC parameter if present must be set to FALSE. (Manual)

Level: CAT II

From SQL*Plus (shutdown database instance):
shutdown immediate
From SQL*Plus (create a pfile from spfile):
create pfile='[PATH]init[SID].ora' from spfile;
Edit the init[SID].ora file and remove the following line:
*._trace_files_public=TRUE
From SQL*Plus (update the spfile using the pfile):
create spfile from pfile='[PATH]init[SID].ora';
From SQL*Plus (start the database instance):
startup
Note: [PATH] depends on the platform (Windows or UNIX).
Ensure the file is directed to a writable location.
[SID] is equal to the oracle SID or database instance ID.

## 1.26 O121-BP-024100 DBMS production application and data directories must be protected from developers on shared production/development DBMS host systems. (Manual)

Level: CAT II

Create separate DBMS host OS groups for developer and production DBAs.
Do not assign production DBA OS group membership to accounts used for
development.
Remove development accounts from production DBA OS group membership.
Recommend establishing a dedicated DBMS host for production DBMS installations. A
dedicated host system in this case refers to an instance of the operating system at a
minimum. The operating system may reside on a virtual host machine where supported
by the DBMS vendor.

## 1.27 O121-BP-024200 Use of the DBMS installation account must be logged. (Manual)

Level: CAT II

Develop, document and implement a logging procedure for use of the DBMS software
installation account that provides accountability to individuals for any actions taken by
the account.
Host system audit logs should be included in the DBMS account usage log along with
an indication of the person who accessed the account and an explanation for the
access.
Ensure all accounts with administrator privileges are monitored for DBMS host on
Windows OS platforms.

## 1.28 O121-BP-024750 Oracle database products must be a version supported by the vendor. (Manual)

Level: CAT I

Remove or decommission all unsupported software products.
Upgrade unsupported DBMS or unsupported components to a supported version of the
product.

## 1.29 O121-BP-025100 The DBMS data files, transaction logs and audit files must be stored in dedicated directories or disk partitions separate from software or other application files. (Manual)

Level: CAT II

Specify dedicated host system disk directories to store database data, transaction and
audit files.
Example directory structure:
//app/oracle/oradata/db_name
//app/oracle/admin/db_name/arch/*
//app/oracle/oradata/db_name/audit
//app/oracle/fast_recovery_area/db_name/
See Oracle Optimal Flexible Architecture:
https://docs.oracle.com/database/121/LADBI/appendix_ofa.htm#LADBI7921
When multiple applications are accessing a single database, configure DBMS default
file storage according to application to use dedicated disk directories.
/*/app/oracle/oradata/db_name/app_name
See Oracle Optimal Flexible Architecture:
https://docs.oracle.com/database/121/LADBI/appendix_ofa.htm#LADBI7921

## 1.30 O121-BP-025101 The directory assigned to the AUDIT_FILE_DEST parameter must be protected from unauthorized access and must be stored in a dedicated directory or disk partition separate from software or other application files. (Manual)

Level: CAT II

For file-based auditing, establish an audit file directory separate from the Oracle Home.
Alter host system permissions to the AUDIT_FILE_DEST directory to the Oracle
process and software owner accounts, DBAs, backup accounts, SAs (if required), and
auditors.
Authorize and document user access requirements to the directory outside of the
Oracle, DBA, and SA account list in the System Security Plan.

## 1.31 O121-BP-025400 Access to DBMS software files and directories must not be granted to unauthorized users. (Manual)

Level: CAT II

For UNIX Systems:
Set the umask of the Oracle software owner account to 022. Determine the shell being
used for the Oracle software owner account:
env | grep -i shell
Startup files for each shell are as follows (located in users $HOME directory):
C-Shell (CSH) = .cshrc
Bourne Shell (SH) = .profile
Korn Shell (KSH) = .kshrc
TC Shell (TCS) = .tcshrc
BASH Shell = .bash_profile or .bashrc
Edit the shell startup file for the account and add or modify the line:
umask 022
Log off and logon, then enter the umask command to confirm the setting.
Note: To effect this change for all Oracle processes, a reboot of the DBMS server may
be required.
For Windows Systems:
Restrict access to the DBMS software libraries to the fewest accounts that clearly
require access based on job function.
Document authorized access controls and justify any access grants that do not fall
under DBA, DBMS process, ownership, or SA accounts.

## 1.32 O121-BP-025500 Replication accounts must not be granted DBA privileges. (Manual)

Level: CAT II

Restrict privileges assigned to replication accounts to the fewest possible privileges.
Remove DBA roles from replication accounts.
Create and use custom replication accounts assigned least privileges for supporting
replication operations.

## 1.33 O121-BP-025600 Network access to the DBMS must be restricted to authorized personnel. (Manual)

Level: CAT II

Configure the database listener to restrict access by IP address or set up an external
device to restrict network access to the DBMS.

## 1.34 O121-BP-025800 Changes to configuration options must be audited. (Manual)

Level: CAT II

For Standard auditing, from SQL*Plus:
alter system set audit_sys_operations = TRUE scope = spfile;
The above SQL*Plus command will set the parameter to take effect at next system
startup.
If Unified Auditing is used:
To ensure auditable events are captured:
Link the oracle binary with uniaud_on, and then restart the database. Oracle Database
Upgrade Guide describes how to enable unified auditing.
For additional information on creating audit policies, refer to the Oracle Database
Security Guide
http://docs.oracle.com/database/121/DBSEG/audit_config.htm#CHDGBAAC

## 1.35 O121-BP-026200 Changes to DBMS security labels must be audited. (Manual)

Level: CAT II

Define the policy for auditing changes to security labels defined for the data.
Document the audit requirements in the System Security Plan and configure database
auditing in accordance with the policy.
If using Standard Auditing:
If there is no Unified Auditing policy deployed to audit changes to security labels, the
create one using the following syntax:
SA_AUDIT_ADMIN.AUDIT (
policy_name IN VARCHAR2,
users IN VARCHAR2 DEFAULT NULL,
audit_option IN VARCHAR2 DEFAULT NULL,
audit_type IN VARCHAR2 DEFAULT NULL,
success IN VARCHAR2 DEFAULT NULL);
For additional information on creating audit policies, refer to the Oracle Database
Security Guide
http://docs.oracle.com/database/121/OLSAG/packages.htm#i1011868
If Unified Auditing is used:
To ensure auditable events are captured:
Link the oracle binary with uniaud_on, and then restart the database. Oracle Database
Upgrade Guide describes how to enable unified auditing.
Reference V-61625 for information on how to configure a policy to audit changes to
security label assignments.
For additional information on creating audit policies, refer to the Oracle Database
Security Guide
http://docs.oracle.com/database/121/DBSEG/audit_config.htm#CHDGBAAC

## 1.36 O121-BP-026300 Remote database or other external access must use fully-qualified names. (Manual)

Level: CAT II

From SQL*Plus:
alter system set global_names = TRUE scope = spfile;
Note: This parameter, if changed, will affect all currently defined Oracle database links.
The above SQL*Plus command will set the parameter to take effect at next system
startup.

## 1.37 O121-BP-026400 The /diag subdirectory under the directory assigned to the DIAGNOSTIC_DEST parameter must be protected from unauthorized access. (Manual)

Level: CAT II

Alter host system permissions to the \<DIAGNOSTIC_DEST\>/diag directory to the
Oracle process and software owner accounts, DBAs, SAs (if required) and developers
or other users that may specifically require access for debugging or other purposes.
Authorize and document user access requirements to the directory outside of the
Oracle, DBA and SA account list.

## 1.38 O121-BP-026500 Remote administration must be disabled for the Oracle connection manager. (Manual)

Level: CAT II

View the cman.ora file in the ORACLE_HOME/network/admin directory of the
Connection Manager.
Include the following line in the file:
REMOTE_ADMIN = NO

## 1.39 O121-BP-026600 Network client connections must be restricted to supported versions. (Manual)

Level: CAT II

Edit the SQLNET.ORA file to add or edit the entries:
SQLNET.ALLOWED_LOGON_VERSION_SERVER = 12
SQLNET.ALLOWED_LOGON_VERSION_CLIENT = 12
Set the value to 12 or higher.
Valid values for SQLNET.ALLOWED_LOGON_VERSION_SERVER are: 12 and 12a
Valid values for SQLNET.ALLOWED_LOGON_VERSION_CLIENT are: 12 and 12a
For more information on sqlnet.ora parameters refer to the following document:

```text
"Database Net Services Reference"
```

http://docs.oracle.com/database/121/NETRF/sqlnet.htm#NETRF006
For more information on configuring authentication refer to the following document:

```text
"Oracle Database 12C Password Version Configuration Guidelines"
```

https://docs.oracle.com/database/121/DBSEG/authentication.htm#GUID-E6EE45DD-
1E3B-4028-B8DE-65D6AA373821

## 1.40 O121-C1-004500 DBA OS accounts must be granted only those host system privileges necessary for the administration of the DBMS. (Manual)

Level: CAT I

Revoke all host system privileges from the DBA group accounts and DBA user accounts
not required for DBMS administration.
Revoke all OS group memberships that assign excessive privileges to the DBA group
accounts and DBA user accounts.
Remove any directly applied permissions or user rights from the DBA group accounts
and DBA user accounts.
Document all DBA group accounts and individual DBA account-assigned privileges in
the System Security Plan.

## 1.41 O121-C1-011100 Oracle software must be evaluated and patched against newly found vulnerabilities. (Manual)

Level: CAT I

Follow the process below to apply the security patch.
Log on to My Oracle Support.
Select patches and download the specific patch number and corresponding MD5
checksum. Once the patch is downloaded to the server, check the MD5 checksum to
make sure the patch is valid.
To check the MD5 Checksum in Linux/UNIX, the command is:
$md5sum absolute_path_of_file_name - file_name is the complete location of the
downloaded file.
$md5sum /home/oracle/test.zip
a34d8cd98f00cf24e9800998ecf823e4 /home/oracle/test.zip
Once the checksum is validated, apply the patch:

```text
$ cd $ORACLE_HOME
$ opatch apply
```

Check that the patch was applied and the inventory was updated with the following
command (UNIX/Linux):

```text
$ opatch lsinventory -detail
```

Windows:
opatch lsinventory â€“detail

## 1.42 O121-C1-015000 DBMS default accounts must be assigned custom passwords. (Manual)

Level: CAT I

Change passwords for DBMS accounts to non-default values. Where necessary, unlock
or enable accounts to change the password, and then return the account to disabled or
locked status.

## 1.43 O121-C1-015400 The DBMS, when using PKI-based authentication, must enforce authorized access to the corresponding private key. (Manual)

Level: CAT I

Implement strong access and authentication controls to protect the database’s private
key.
Configure the database to support Transport Layer Security (TLS) protocols and the
Oracle Wallet to store authentication and signing credentials, including private keys.

## 1.44 O121-C1-019700 The DBMS must employ cryptographic mechanisms preventing the unauthorized disclosure of information during transmission unless the transmitted data is otherwise protected by alternative physical measures. (Manual)

Level: CAT I

Configure DBMS and/or operating system to use cryptographic mechanisms to prevent
unauthorized disclosure of information during transmission where physical measures
are not being utilized.

## 1.45 O121-C2-000100 The DBMS must limit the number of concurrent sessions for each system account to an organization-defined number of sessions. (Manual)

Level: CAT II

Limit concurrent connections for each system account to a number less than or equal to
the organization-defined number of sessions using the following SQL. Create profiles
that conform to the requirements. Assign users to the appropriate profile.
The user profile, ORA_STIG_PROFILE, has been provided (starting with Oracle
12.1.0.2) to satisfy the STIG requirements pertaining to the profile parameters. Oracle
recommends that this profile be customized with any site-specific requirements and
assigned to all users where applicable. Note: It remains necessary to create a
customized replacement for the password validation function,
ORA12C_STRONG_VERIFY_FUNCTION, if relying on this technique to verify
password complexity.
The defaults for ORA_STIG_PROFILE are set as follows:

```text
Resource Name                   Limit
-------------                   ------
COMPOSITE_LIMIT                 DEFAULT
SESSIONS_PER_USER               DEFAULT
CPU_PER_SESSION                 DEFAULT
CPU_PER_CALL                    DEFAULT
LOGICAL_READS_PER_SESSION       DEFAULT
LOGICAL_READS_PER_CALL          DEFAULT
IDLE_TIME                          15
CONNECT_TIME                    DEFAULT
PRIVATE_SGA                     DEFAULT
FAILED_LOGIN_ATTEMPTS               3
PASSWORD_LIFE_TIME                 60
PASSWORD_REUSE_TIME               365
PASSWORD_REUSE_MAX                 10
PASSWORD_VERIFY_FUNCTION    ORA12C_STRONG_VERIFY_FUNCTION
PASSWORD_LOCK_TIME              UNLIMITED
PASSWORD_GRACE_TIME                 5
```

Change the value of SESSIONS_PER_USER (along with the other parameters, where
relevant) from UNLIMITED to DoD-compliant, site-specific requirements and then
assign users to the profile.
ALTER PROFILE ORA_STIG_PROFILE LIMIT SESSIONS_PER_USER ;
To assign the user to the profile do the following:
ALTER USER PROFILE ORA_STIG_PROFILE;

## 1.46 O121-C2-001700 The DBMS must support the disabling of network protocols deemed by the organization to be nonsecure. (Manual)

Level: CAT II

Disable any network protocol listed as nonsecure in the PPSM documentation.
To disable the protocol deemed not secure, stop the listener by issuing the following
command as the Oracle Software owner, typically Oracle:
$ lsnrctl stop
This will stop the listener. Edit the LISTENER.ORA file and remove the protocols
deemed not secure and restart the listener.
For example, if TCP was deemed as not secure, the listener.ora would need to be
changed and the tcp entry would need to be removed. That would only allow the listener
to listen for an IPC connection.

```text
LISTENER=
  (DESCRIPTION=
    (ADDRESS_LIST=
      (ADDRESS=(PROTOCOL=tcp)(HOST=sale-server)(PORT=1521)) - remove this line and properly balance the parentheses -
      (ADDRESS=(PROTOCOL=ipc)(KEY=extproc))))
SID_LIST_LISTENER=
  (SID_LIST=
    (SID_DESC=
      (GLOBAL_DBNAME=sales.us.example.com)
      (ORACLE_HOME=/oracle12c)
      (SID_NAME=sales))
    (SID_DESC=
      (SID_NAME=plsextproc)
      (ORACLE_HOME=/oracle12c)
      (PROGRAM=extproc)))
```

Revise the client side TNSNAMES.ORA to align the PROTOCOL value in the
PROTOCOL portion of the connect string. For example, if TCP was deemed as not
secure and the listener.ora was changed to listen for an IPC connection the code below
would be required:

```text
net_service_name=
(DESCRIPTION=
(ADDRESS=(PROTOCOL=tcp)(HOST=sales1-svr)(PORT=1521)) (ADDRESS=(PROTOCOL=tcp)(HOST=sales2-svr)(PORT=1521))
(CONNECT_DATA=
(SERVICE_NAME=sales.us.example.com)))
```

## 1.47 O121-C2-001800 The system must employ automated mechanisms for supporting Oracle user account management. (Manual)

Level: CAT I

Utilize an Oracle feature/product, an OS feature, a third-party product, or custom code
to automate some or all account maintenance functionality.
Roles and Profiles are two Oracle features that should be employed in account
management. (Indeed, other requirements mandate the use of Roles.) The following are
notes from Oracle on the use of Profiles:
A profile is a named set of resource limits and password parameters that restrict
database usage and instance resources for a user. You can assign a profile to each
user, and a default profile to all others. Each user can have only one profile, and
creating a new one supersedes any earlier one.
Profile resource limits are enforced only when you enable resource limitation for the
associated database. Enabling such limitation can occur either before starting up the
database (the RESOURCE_LIMIT initialization parameter) or while it is open (using an
ALTER SYSTEM statement).
While password parameters reside in profiles, they are unaffected by
RESOURCE_LIMIT or ALTER SYSTEM and password management is always enabled.

## 1.48 O121-C2-001900 The DBMS must provide a mechanism to automatically identify accounts designated as temporary or emergency accounts. (Manual)

Level: CAT II

Use a profile with a distinctive name (for example, TEMPORARY_USERS), so that
temporary users can be easily identified. Whenever a temporary user account is
created, assign it to this profile.
To enable resource limiting via profiles, use the SQL statement:
ALTER SYSTEM SET RESOURCE_LIMIT = TRUE;
Set values in the profile as needed for temporary users - see below for further
information. The values here are examples; set them to values appropriate to the
situation:

```text
CREATE PROFILE TEMPORARY_USERS
LIMIT
SESSIONS_PER_USER <limit>
CPU_PER_SESSION <limit>
CPU_PER_CALL <limit>
CONNECT_TIME <limit>
LOGICAL_READS_PER_SESSION DEFAULT
LOGICAL_READS_PER_CALL <limit>
PRIVATE_SGA <limit>
COMPOSITE_LIMIT <limit>
FAILED_LOGIN_ATTEMPTS 3
PASSWORD_LIFE_TIME 7
PASSWORD_REUSE_TIME 60
PASSWORD_REUSE_MAX 5
PASSWORD_VERIFY_FUNCTION ORA12c_STRONG_VERIFY_FUNCTION
PASSWORD_LOCK_TIME UNLIMITED
PASSWORD_GRACE_TIME 3;
CREATE USER <username> IDENTIFIED BY <password> PROFILE TEMPORARY_USERS;
```

Resource Parameters:

```text
COMPOSITE_LIMIT - Specify the total resource cost for a session, expressed in service units. Oracle Database calculates the total service units as a weighted sum of CPU_PER_SESSION, CONNECT_TIME,
LOGICAL_READS_PER_SESSION, and PRIVATE_SGA.
SESSIONS_PER_USER - Specify the number of concurrent sessions to limit the user to.
CPU_PER_SESSION - Specify the CPU time limit for a session, expressed in hundredths of seconds.
CPU_PER_CALL - Specify the CPU time limit for a call (a parse, execute, or fetch), expressed in hundredths of seconds.
LOGICAL_READS_PER_SESSION - Specify the permitted number of data blocks read in a session, including blocks read from memory and disk. LOGICAL_READS_PER_CALL - Specify the permitted number of data blocks read for a call to process a SQL statement (a parse, execute, or fetch).
PRIVATE_SGA - Specify the amount of private space a session can allocate in the shared pool of the system global area (SGA). Refer to size_clause for information on that clause.
CONNECT_TIME - Specify the total elapsed time limit for a session, expressed in minutes.
IDLE_TIME - Specify the permitted periods of continuous inactive time during a session, expressed in minutes. Long-running queries and other operations are not subject to this limit.
COMPOSITE_LIMIT - See Oracle documentation for more details.
```

Password Parameters
Use the following clauses to set password parameters. Parameters that set lengths of
time are interpreted in number of days. For testing purposes, specify minutes (n/1440)
or even seconds (n/86400).
FAILED_LOGIN_ATTEMPTS - Specify the number of failed attempts to log on to the
user account before the account is locked. If omitting this clause, then the default is 10
times.
PASSWORD_LIFE_TIME - Specify the number of days the same password can be
used for authentication. If setting a value for PASSWORD_GRACE_TIME, then the
password expires if it is not changed within the grace period, and further connections
are rejected. If omitting this clause, then the default is 180 days.
PASSWORD_REUSE_TIME and PASSWORD_REUSE_MAX - These two parameters
must be set in conjunction with each other. PASSWORD_REUSE_TIME specifies the
number of days before which a password cannot be reused.
PASSWORD_REUSE_MAX specifies the number of password changes required before
the current password can be reused. For these parameters to have any effect, specify
an integer for both of them.
If specifying a value for both of these parameters, then the user cannot reuse a
password until the password has been changed the number of times specified for
PASSWORD_REUSE_MAX during the number of days specified for
PASSWORD_REUSE_TIME.
For example, if specifying PASSWORD_REUSE_TIME to 30 and
PASSWORD_REUSE_MAX to 10, then the user can reuse the password after 30 days
if the password has already been changed 10 times.
If specifying a value for either of these parameters and specify UNLIMITED for the
other, then the user can never reuse a password.
If specifying DEFAULT for either parameter, then Oracle Database uses the value
defined in the DEFAULT profile. By default, all parameters are set to UNLIMITED in the
DEFAULT profile. If the default setting of UNLIMITED in the DEFAULT profile has not
changed, then the database treats the value for that parameter as UNLIMITED.
If setting both of these parameters to UNLIMITED, then the database ignores both of
them. This is the default if omitting both parameters.
PASSWORD_LOCK_TIME - Specify the number of days an account will be locked after
the specified number of consecutive failed logon attempts. If omitting this clause, then
the default is 1 day.
PASSWORD_GRACE_TIME - Specify the number of days after the grace period begins
during which a warning is issued and logon is allowed. If omitting this clause, then the
default is 7 days.
PASSWORD_VERIFY_FUNCTION - The PASSWORD_VERIFY_FUNCTION clause
lets a PL/SQL password complexity verification script be passed as an argument to the
CREATE PROFILE statement. Oracle Database provides a default script, but can
create your own routine or use third-party software instead.

## 1.49 O121-C2-002000 The DBMS must provide a mechanism to automatically remove or disable temporary user accounts after 72 hours. (Manual)

Level: CAT II

If using database mechanisms to satisfy this requirement, use a profile with a distinctive
name (for example, TEMPORARY_USERS), so that temporary users can be easily
identified. Whenever a temporary user account is created, assign it to this profile.
Create a job to lock accounts under this profile that are more than 72 hours old.

## 1.50 O121-C2-002700 The DBMS must enforce approved authorizations for logical access to the system in accordance with applicable policy. (Manual)

Level: CAT I

If Oracle Database Vault is in use, use it to configure the correct access privileges for
each type of user.
If Oracle Database Vault is not in use, configure the correct access privileges for each
type of user using Roles and Profiles.
Do not assign privileges directly to users, except for those that Oracle does not permit
to be assigned via roles.
For more information on the configuration of Database Vault, refer to the Database
Vault Administrator's Guide:
https://docs.oracle.com/database/121/DVADM/toc.htm

## 1.51 O121-C2-003000 The DBMS must enforce Discretionary Access Control (DAC) policy allowing users to specify and control sharing by named individuals, groups of individuals, or by both, limiting propagation of access rights and including or excluding access to the granularity of a single user. (Manual)

Level: CAT II

Modify DBMS settings to allow users to assign or revoke access rights to objects and
information owned by the user. The ability to grant or revoke rights must include the
ability to grant or revoke those rights down to the granularity of a single user.
(Note: In most cases, no fix will be necessary. This is default functionality for Oracle.)

## 1.52 O121-C2-003600 A single database connection configuration file must not be used to configure all database clients. (Manual)

Level: CAT II

Implement procedures to supply database connection information to only those
databases authorized for the user.

## 1.53 O121-C2-003700 The DBMS must be protected from unauthorized access by developers. (Manual)

Level: CAT II

Restrict developer privileges to production objects to only objects and data where those
privileges are required and authorized. Document the approval and risk acceptance.
Consider using separate accounts for a person's developer duties and production
duties. At a minimum, use separate roles for developer privileges and production
privileges.
If developers need the ability to create and maintain tables (or other database objects)
as part of their development activities, provide dedicated tablespaces, and revoke any
rights that allowed them to use production tablespaces for this purpose.

## 1.54 O121-C2-003800 The DBMS must be protected from unauthorized access by developers on shared production/development host systems. (Manual)

Level: CAT II

Restrict developer privileges to production objects to only objects and data where those
privileges are required and authorized. Document the approval and risk acceptance.
Consider using separate accounts for a person's developer duties and production
duties. At a minimum, use separate roles for developer privileges and production
privileges.
If developers need the ability to create and maintain tables (or other database objects)
as part of their development activities, provide dedicated tablespaces, and revoke any
rights that allowed them to use production tablespaces for this purpose.

## 1.55 O121-C2-003900 The DBMS must restrict access to system tables and other configuration information or metadata to DBAs or other authorized users. (Manual)

Level: CAT II

Restrict accessibility of Oracle system tables and other configuration information or
metadata to DBAs or other authorized users.

## 1.56 O121-C2-004000 Administrative privileges must be assigned to database accounts via database roles. (Manual)

Level: CAT II

Create roles for administrative function assignments. Assign the necessary privileges
for the administrative functions to a role. Do not assign administrative privileges directly
to users, except for those that Oracle does not permit to be assigned via roles.

## 1.57 O121-C2-004100 Administrators must utilize a separate, distinct administrative account when performing administrative activities, accessing database security functions, or accessing security-relevant information. (Manual)

Level: CAT II

Revoke DBA privileges, and privileges to administer DBA-owned objects, from non-DBA
accounts.
Provide separate accounts to DBA for database administration.

## 1.58 O121-C2-004400 OS accounts utilized to run external procedures called by the DBMS must have limited privileges. (Manual)

Level: CAT II

Limit privileges to DBMS-related OS accounts to those required to perform their DBMS
specific functionality.

## 1.59 O121-C2-004900 The DBMS must verify account lockouts persist until reset by an administrator. (Manual)

Level: CAT II

Configure the DBMS settings to specify indefinite lockout duration:
ALTER PROFILE ORA_STIG_PROFILE LIMIT PASSWORD_LOCK_TIME
UNLIMITED;

## 1.60 O121-C2-005000 The DBMS must set the maximum number of consecutive invalid logon attempts to three. (Manual)

Level: CAT II

Configure the DBMS setting to specify the maximum number of consecutive failed logon
attempts to three (or less):
ALTER PROFILE {PROFILE_NAME} LIMIT FAILED_LOGIN_ATTEMPTS 3;
(ORA_STIG_PROFILE is available in DBA_PROFILES, starting with Oracle 12.1.0.2.
Note: It remains necessary to create a customized replacement for the password
validation function, ORA12C_STRONG_VERIFY_FUNCTION, if relying on this
technique to verify password complexity.)

## 1.61 O121-C2-006600 Databases utilizing Discretionary Access Control (DAC) must enforce a policy that limits propagation of access rights. (Manual)

Level: CAT II

Create and document an access propagation policy that limits the propagation of rights.
Configure the DBMS to enforce the access propagation policy.
When a user is granted access to an object, they have access to the object. When a
user is granted access to an object with the GRANT option, then they can provide
permissions to others. Without the GRANT option, a user cannot grant access to an
object. No configuration is required.

## 1.62 O121-C2-006700 A DBMS utilizing Discretionary Access Control (DAC) must enforce a policy that includes or excludes access to the granularity of a single user. (Manual)

Level: CAT II

Modify DBMS settings to allow users to assign or revoke access rights to objects and
information owned by the user. The ability to grant or revoke rights must include the
ability to grant or revoke those rights down to the granularity of a single user.
(This is default Oracle behavior.)

## 1.63 O121-C2-006800 The DBMS must provide audit record generation capability for organization-defined auditable events within the database. (Manual)

Level: CAT II

Configure the DBMS's auditing to audit organization-defined auditable events. If
preferred, use a third-party tool. The tool must provide the minimum capability to audit
the required events.
If using a third-party product, proceed in accordance with the product documentation. If
using Oracle's capabilities, proceed as follows.
If Standard Auditing is used:
Use this process to ensure auditable events are captured:
ALTER SYSTEM SET AUDIT_TRAIL= SCOPE=SPFILE;
Audit trail type can be 'OS', 'DB', 'DB,EXTENDED', 'XML' or 'XML,EXTENDED'.
After executing this statement, it may be necessary to shut down and restart the Oracle
database.
If the site-specific audit requirements are not covered by the default audit options,
deploy and configure Fine-Grained Auditing. For details, refer to Oracle documentation
at the locations below.
If Unified Auditing is used:
Use this process to ensure auditable events are captured:
Link the oracle binary with uniaud_on, and then restart the database. Oracle Database
Upgrade Guide describes how to enable unified auditing.
For more information on the configuration of auditing, refer to the following documents:
"Auditing Database Activity" in the Oracle Database 2 Day + Security Guide:
http://docs.oracle.com/database/121/TDPSG/tdpsg_auditing.htm#TDPSG50000
"Monitoring Database Activity with Auditing" in the Oracle Database Security Guide:
http://docs.oracle.com/database/121/DBSEG/part_6.htm#CCHEHCGI
"DBMS_AUDIT_MGMT" in the Oracle Database PL/SQL Packages and Types
Reference:
http://docs.oracle.com/database/121/ARPLS/d_audit_mgmt.htm#ARPLS241
Oracle Database Upgrade Guide:
http://docs.oracle.com/database/121/UPGRD/afterup.htm#UPGRD52810
If the site-specific audit requirements are not covered by the default audit options,
deploy and configure Fine-Grained Auditing. For details, refer to Oracle documentation
at the locations above.

## 1.64 O121-C2-006900 The DBMS must allow designated organizational personnel to select which auditable events are to be audited by the database. (Manual)

Level: CAT II

Configure the DBMS's settings to allow designated personnel to select which auditable
events are audited.
Note the following:
In Oracle, any user can configure auditing for the objects in his or her own schema by
using the AUDIT statement. To undo the audit configuration for an object, the user can
use the NOAUDIT statement. No additional privileges are needed to perform this task.
To audit objects in another schema, the user must have the AUDIT ANY system
privilege.
To audit system privileges, the user must have the AUDIT SYSTEM privilege.
For more information on the configuration of auditing, refer to the following documents:
"Auditing Database Activity" in the Oracle Database 2 Day + Security Guide:
http://docs.oracle.com/database/121/TDPSG/tdpsg_auditing.htm#TDPSG50000
"Monitoring Database Activity with Auditing" in the Oracle Database Security Guide:
http://docs.oracle.com/database/121/DBSEG/part_6.htm#CCHEHCGI
"DBMS_AUDIT_MGMT" in the Oracle Database PL/SQL Packages and Types
Reference:
http://docs.oracle.com/database/121/ARPLS/d_audit_mgmt.htm#ARPLS241

## 1.65 O121-C2-007000 The DBMS must generate audit records for the DoD-selected list of auditable events, to the extent such information is available. (Manual)

Level: CAT II

Configure the DBMS's auditing settings to include auditing of events on the DoD-
selected list of auditable events.
1. Successful and unsuccessful attempts to access, modify, or delete privileges,
security objects, security levels, or categories of information (e.g., classification
levels)
To audit granting and revocation of any privilege:
create audit policy policy1 actions grant;
create audit policy policy2 actions revoke;
To audit grants of object privileges on a specific object:
create audit policy policy3 actions grant on .;
If Oracle Label Security is enabled, this will audit all OLS administrative actions:
create audit policy policy4 actions component = OLS all;
2. Successful and unsuccessful logon attempts, privileged activities or other
system-level access
To audit all user logon attempts:
create audit policy policy5 actions logon;
To audit only logon attempts using administrative privileges (e.g. AS SYSDBA):
audit policy policy5 by SYS, SYSOPER, SYSBACKUP, SYSDG, SYSKM;
3. Starting and ending time for user access to the system, concurrent logons from
different workstations
This policy will audit all logon and logoff events. An individual session is identified in the
UNIFIED_AUDIT_TRAIL by the tuple (DBID, INSTANCE_ID, SESSIONID) and the start
and end time will be indicated by the EVENT_TIMESTAMP of the logon and logoff
events:
create audit policy policy6 actions logon, logoff;
4. Successful and unsuccessful accesses to objects
To audit all accesses to a specific table:
create audit policy policy7 actions select, insert, delete, alter on .;
Different actions are defined for other object types. To audit all supported actions on a
specific object:
create audit policy policy8 actions all on .;
5. All program initiations
To audit execution of any PL/SQL program unit:
create audit policy policy9 actions EXECUTE;
To audit execution of a specific function, procedure, or package:
create audit policy policy10 actions EXECUTE on .;
6. All direct access to the information system
[Not applicable to Database audit. Monitor using OS auditing.]
7. All account creations, modifications, disabling, and terminations
To audit all user administration actions:
create audit policy policy11 actions create user, alter user, drop user, change password;
8. All kernel module loads, unloads, and restarts
[Not applicable to Database audit. Monitor using OS auditing.]
9. All database parameter changes
To audit any database parameter changes, dynamic or static:
create audit policy policy12 actions alter database, alter system, create spfile;
Applying the Policy
The following command will enable the policy in all database sessions and audit both
successful and unsuccessful actions:
audit policy policy1;
To audit only unsuccessful actions, add the WHENEVER NOT SUCCESSFUL modifier:
audit policy policy1 whenever not successful;
Either command above can be limited to only database sessions started by a specific
user as follows:
audit policy policy1 by ;
audit policy policy1 by whenever not successful;

## 1.66 O121-C2-007400 The DBMS must produce audit records containing sufficient information to establish what type of events occurred. (Manual)

Level: CAT II

Configure the DBMS's auditing to audit standard and organization-defined auditable
events, the audit record to include what type of event occurred. If preferred, use a third-
party or custom tool.
If using a third-party product, proceed in accordance with the product documentation. If
using Oracle's capabilities, proceed as follows.
If Standard Auditing is used:
Use this process to ensure auditable events are captured:
ALTER SYSTEM SET AUDIT_TRAIL= SCOPE=SPFILE;
Audit trail type can be 'OS', 'DB', 'DB,EXTENDED', 'XML' or 'XML,EXTENDED'.
After executing this statement, it may be necessary to shut down and restart the Oracle
database.
If Unified Auditing is used:
To ensure auditable events are captured:
Link the oracle binary with uniaud_on, and then restart the database.
Oracle Database Upgrade Guide describes how to enable unified auditing.
For more information on the configuration of auditing, refer to the following documents:
"Auditing Database Activity" in the Oracle Database 2 Day + Security Guide:
http://docs.oracle.com/database/121/TDPSG/tdpsg_auditing.htm#TDPSG50000
"Monitoring Database Activity with Auditing" in the Oracle Database Security Guide:
http://docs.oracle.com/database/121/DBSEG/part_6.htm#CCHEHCGI
"DBMS_AUDIT_MGMT" in the Oracle Database PL/SQL Packages and Types
Reference:
http://docs.oracle.com/database/121/ARPLS/d_audit_mgmt.htm#ARPLS241
Oracle Database Upgrade Guide:
http://docs.oracle.com/database/121/UPGRD/afterup.htm#UPGRD52810

## 1.67 O121-C2-007500 The DBMS must produce audit records containing sufficient information to establish when (date and time) the events occurred. (Manual)

Level: CAT II

Configure the DBMS's auditing to audit standard and organization-defined auditable
events, the audit record to include the date and time of any user/subject or process
associated with the event. If preferred, use a third-party or custom tool.
If using a third-party product, proceed in accordance with the product documentation. If
using Oracle's capabilities, proceed as follows.
To ensure auditable events are captured:
Link the oracle binary with uniaud_on, and then restart the database.
Oracle Database Upgrade Guide describes how to enable unified auditing.
For more information on the configuration of auditing, refer to the following documents:
"Auditing Database Activity" in the Oracle Database 2 Day + Security Guide:
http://docs.oracle.com/database/121/TDPSG/tdpsg_auditing.htm#TDPSG50000
"Monitoring Database Activity with Auditing" in the Oracle Database Security Guide:
http://docs.oracle.com/database/121/DBSEG/part_6.htm#CCHEHCGI
"DBMS_AUDIT_MGMT" in the Oracle Database PL/SQL Packages and Types
Reference:
http://docs.oracle.com/database/121/ARPLS/d_audit_mgmt.htm#ARPLS241
Oracle Database Upgrade Guide:
http://docs.oracle.com/database/121/UPGRD

## 1.68 O121-C2-007600 The DBMS must produce audit records containing sufficient information to establish where the events occurred. (Manual)

Level: CAT II

Configure the DBMS's auditing to audit standard and organization-defined auditable
events, the audit record to include where the event occurred. If preferred, use a third-
party or custom tool.
If using a third-party product, proceed in accordance with the product documentation. If
using Oracle's capabilities, proceed as follows.
If Standard Auditing is used:
Use this process to ensure auditable events are captured:
ALTER SYSTEM SET AUDIT_TRAIL= SCOPE=SPFILE;
Audit trail type can be 'OS', 'DB', 'DB,EXTENDED', 'XML' or 'XML,EXTENDED'.
After executing this statement, it may be necessary to shut down and restart the Oracle
database.
If Unified Auditing is used:
To ensure auditable events are captured:
Link the oracle binary with uniaud_on, and then restart the database.
Oracle Database Upgrade Guide describes how to enable unified auditing.
For more information on the configuration of auditing, refer to the following documents:
"Auditing Database Activity" in the Oracle Database 2 Day + Security Guide:
http://docs.oracle.com/database/121/TDPSG/tdpsg_auditing.htm#TDPSG50000
"Monitoring Database Activity with Auditing" in the Oracle Database Security Guide:
http://docs.oracle.com/database/121/DBSEG/part_6.htm#CCHEHCGI
"DBMS_AUDIT_MGMT" in the Oracle Database PL/SQL Packages and Types
Reference:
http://docs.oracle.com/database/121/ARPLS/d_audit_mgmt.htm#ARPLS241
Oracle Database Upgrade Guide:
http://docs.oracle.com/database/121/UPGRD/afterup.htm#UPGRD52810

## 1.69 O121-C2-007700 The DBMS must produce audit records containing sufficient information to establish the sources (origins) of the events. (Manual)

Level: CAT II

Configure the DBMS's auditing to audit standard and organization-defined auditable
events, the audit record to include the source of the event. If preferred, use a third-party
or custom tool.
If using a third-party product, proceed in accordance with the product documentation. If
using Oracle's capabilities, proceed as follows.
If Standard Auditing is used:
Use this process to ensure auditable events are captured:
ALTER SYSTEM SET AUDIT_TRAIL= SCOPE=SPFILE;
Audit trail type can be 'OS', 'DB', 'DB,EXTENDED', 'XML' or 'XML,EXTENDED'.
After executing this statement, it may be necessary to shut down and restart the Oracle
database.
If Unified Auditing is used:
To ensure auditable events are captured:
Link the oracle binary with uniaud_on, and then restart the database.
Oracle Database Upgrade Guide describes how to enable unified auditing.
For more information on the configuration of auditing, refer to the following documents:
"Auditing Database Activity" in the Oracle Database 2 Day + Security Guide:
http://docs.oracle.com/database/121/TDPSG/tdpsg_auditing.htm#TDPSG50000
"Monitoring Database Activity with Auditing" in the Oracle Database Security Guide:
http://docs.oracle.com/database/121/DBSEG/part_6.htm#CCHEHCGI
"DBMS_AUDIT_MGMT" in the Oracle Database PL/SQL Packages and Types
Reference:
http://docs.oracle.com/database/121/ARPLS/d_audit_mgmt.htm#ARPLS241
Oracle Database Upgrade Guide:
http://docs.oracle.com/database/121/UPGRD/afterup.htm#UPGRD52810

## 1.70 O121-C2-007800 The DBMS must produce audit records containing sufficient information to establish the outcome (success or failure) of the events. (Manual)

Level: CAT II

Configure the DBMS's auditing to audit standard and organization-defined auditable
events, the audit record to include the outcome. If preferred, use a third-party or custom
tool.
If using a third-party product, proceed in accordance with the product documentation. If
using Oracle's capabilities, proceed as follows.
If Standard Auditing is used:
Use this process to ensure auditable events are captured:
ALTER SYSTEM SET AUDIT_TRAIL= SCOPE=SPFILE;
Audit trail type can be 'OS', 'DB', 'DB,EXTENDED', 'XML' or 'XML,EXTENDED'.
After executing this statement, it may be necessary to shut down and restart the Oracle
database.
If unified Auditing is used:
To ensure auditable events are captured:
Link the oracle binary with uniaud_on, and then restart the database.
Oracle Database Upgrade Guide describes how to enable unified auditing.
For more information on the configuration of auditing, refer to the following documents:
"Auditing Database Activity" in the Oracle Database 2 Day + Security Guide:
http://docs.oracle.com/database/121/TDPSG/tdpsg_auditing.htm#TDPSG50000
"Monitoring Database Activity with Auditing" in the Oracle Database Security Guide:
http://docs.oracle.com/database/121/DBSEG/part_6.htm#CCHEHCGI
"DBMS_AUDIT_MGMT" in the Oracle Database PL/SQL Packages and Types
Reference:
http://docs.oracle.com/database/121/ARPLS/d_audit_mgmt.htm#ARPLS241
Oracle Database Upgrade Guide:
http://docs.oracle.com/database/121/UPGRD/afterup.htm#UPGRD52810

## 1.71 O121-C2-007900 The DBMS must produce audit records containing sufficient information to establish the identity of any user/subject or process associated with the event. (Manual)

Level: CAT II

Configure the DBMS's auditing to audit standard and organization-defined auditable
events, the audit record to include the identity of any user/subject or process associated
with the event. If preferred, use a third-party or custom tool.
If using a third-party product, proceed in accordance with the product documentation. If
using Oracle's capabilities, proceed as follows.
If Standard Auditing is used:
Use this process to ensure auditable events are captured:
ALTER SYSTEM SET AUDIT_TRAIL= SCOPE=SPFILE;
Audit trail type can be 'OS', 'DB', 'DB,EXTENDED', 'XML' or 'XML,EXTENDED'.
After executing this statement, it may be necessary to shut down and restart the Oracle
database.
If unified Auditing is used:
To ensure auditable events are captured:
Link the oracle binary with uniaud_on, and then restart the database.
Oracle Database Upgrade Guide describes how to enable unified auditing.
For more information on the configuration of auditing, refer to the following documents:
"Auditing Database Activity" in the Oracle Database 2 Day + Security Guide:
http://docs.oracle.com/database/121/TDPSG/tdpsg_auditing.htm#TDPSG50000
"Monitoring Database Activity with Auditing" in the Oracle Database Security Guide:
http://docs.oracle.com/database/121/DBSEG/part_6.htm#CCHEHCGI
"DBMS_AUDIT_MGMT" in the Oracle Database PL/SQL Packages and Types
Reference:
http://docs.oracle.com/database/121/ARPLS/d_audit_mgmt.htm#ARPLS241
Oracle Database Upgrade Guide:
http://docs.oracle.com/database/121/UPGRD/afterup.htm#UPGRD52810
http://docs.oracle.com/database/121/UPGRD/afterup.htm#UPGRD52810

## 1.72 O121-C2-008000 The DBMS must include organization-defined additional, more detailed information in the audit records for audit events identified by type, location, or subject. (Manual)

Level: CAT II

Either configure the DBMS's auditing to audit organization-defined auditable events, or,
if preferred, use a third-party or custom tool. The tool must provide the minimum
capability to audit the required events.
If using a third-party product, proceed in accordance with the product documentation. If
using Oracle's capabilities, proceed as follows.
If Standard Auditing is used:
Use this process to ensure auditable events are captured:
ALTER SYSTEM SET AUDIT_TRAIL= SCOPE=SPFILE;
Audit trail type can be "OS", "DB", "DB,EXTENDED", "XML" or "XML,EXTENDED".
After executing this statement, it may be necessary to shut down and restart the Oracle
database.
If the organization-defined additional audit requirements are not covered by the default
audit options, deploy and configure Fine-Grained Auditing. For details, refer to Oracle
documentation at the location below.
If the site-specific audit requirements are not covered by the default audit options,
deploy and configure Fine-Grained Auditing. For details, refer to Oracle documentation,
at the location below.
If Unified Auditing is used:
Use this process to ensure auditable events are captured:
SELECT * FROM V$OPTION WHERE PARAMETER = 'Unified Auditing';
If Oracle returns the value "TRUE", this is not a finding.
Otherwise,
Link the oracle binary with uniaud_on, and then restart the database. Oracle Database
Upgrade Guide describes how to enable unified auditing.
If the organization-defined additional audit requirements are not covered by the default
audit options, deploy and configure Fine-Grained Auditing. For details, refer to Oracle
documentation at the location below.
If the site-specific audit requirements are not covered by the default audit options,
deploy and configure Fine-Grained Auditing. For details, refer to Oracle documentation,
at the location below.
For more information on the configuration of auditing, refer to the following documents:
"Auditing Database Activity" in the Oracle Database 2 Day + Security Guide:
http://docs.oracle.com/database/121/TDPSG/tdpsg_auditing.htm#TDPSG50000
"Monitoring Database Activity with Auditing" in the Oracle Database Security Guide:
http://docs.oracle.com/database/121/DBSEG/part_6.htm#CCHEHCGI
"DBMS_AUDIT_MGMT" in the Oracle Database PL/SQL Packages and Types
Reference:
http://docs.oracle.com/database/121/ARPLS/d_audit_mgmt.htm#ARPLS241
Oracle Database Upgrade Guide:
http://docs.oracle.com/database/121/UPGRD/afterup.htm#UPGRD52810

## 1.73 O121-C2-008200 The DBMS itself, or the logging or alerting mechanism the application utilizes, must provide a warning when allocated audit record storage volume reaches an organization-defined percentage of maximum audit record storage capacity. (Manual)

Level: CAT II

Modify DBMS, OS, or third-party logging application settings to alert appropriate
personnel when a specific percentage of log storage capacity is reached.
For ease of management, it is recommended that the audit tables be kept in a dedicated
tablespace.
If Oracle Enterprise Manager is in use, the capability to issue such an alert is built in
and configurable via the console so an email can be sent to a designated administrator.
If Enterprise Manager is unavailable, the following script can be used to monitor storage
space; this can be combined with additional code to email the appropriate administrator
so they can take action.
sqlplus connect as sysdba

```text
set pagesize 300
set linesize 120
column sumb format 9,999,999,999,999
column extents format 999999
column bytes format 9,999,999,999,999
column largest format 9,999,999,999,999
column Tot_Size format 9,999,999,999,999
column Tot_Free format 9,999,999,999,999
column Pct_Free format 9,999,999,999,999
column Chunks_Free format 9,999,999,999,999
column Max_Free format 9,999,999,999,999
set echo off
spool TSINFO.txt
PROMPT  SPACE AVAILABLE IN TABLESPACES
select a.tablespace_name,sum(a.tots) Tot_Size,
sum(a.sumb) Tot_Free,
sum(a.sumb)*100/sum(a.tots) Pct_Free,
sum(a.largest) Max_Free,sum(a.chunks) Chunks_Free
from
(
select tablespace_name,0 tots,sum(bytes) sumb,
max(bytes) largest,count(*) chunks
from dba_free_space a
group by tablespace_name
union
select tablespace_name,sum(bytes) tots,0,0,0 from
dba_data_files
group by tablespace_name) a
group by a.tablespace_name;
```

Sample Output

```text
SPACE AVAILABLE IN TABLESPACES
 TABLESPACE_NAME     TOT_SIZE     TOT_FREE     PCT_FREE     MAX_FREE CHUNKS_FREE
 ------------------------      ------------   ------------    ------------------------       ------------
DES2                                 41,943,040   30,935,040       74 30,935,040        1
DES2_I                              31,457,280   23,396,352       74 23,396,352        1
RBS                                    60,817,408   57,085,952       94 52,426,752       16
SYSTEM                            94,371,840     5,386,240          6 5,013,504        3
TEMP                                      563,200         561,152      100 133,120        5
TOOLS                             120,586,240   89,407,488       74 78,190,592       12
USERS                                   1,048,576          26,624          3 26,624        1
```

## 1.74 O121-C2-008300 The system must provide a real-time alert when organization-defined audit failure events occur. (Manual)

Level: CAT II

Configure logging software to send a real-time alert to appropriate personnel when
auditing fails for any reason.
(Oracle recommends the use of Oracle Enterprise Manager.)

## 1.75 O121-C2-009300 The system must protect audit information from any type of unauthorized access. (Manual)

Level: CAT II

Add controls and modify permissions to protect database audit log data from
unauthorized access, whether stored in the database itself or at the OS level.

## 1.76 O121-C2-009400 The system must protect audit information from unauthorized modification. (Manual)

Level: CAT II

Add controls and modify permissions to protect database audit log data from
unauthorized modification, whether stored in the database itself or at the OS level.
If Standard Auditing is used:
Revoke access to the AUD$ table to anyone who should not have access to it.
In the check we looked for all users who had access to the AUD$ table. To fix this, use
the REVOKE command to revoke access to users who should not have access to the
audit data.
REVOKE statement
Use the REVOKE statement to remove permissions from a specific user or from all
users to perform actions on database objects.
The following types of permissions can be revoked:

```text
Delete data from a specific table.
Insert data into a specific table.
Create a foreign key reference to the named table or to a subset of columns from a table.
Select data from a table, view, or a subset of columns in a table.
Create a trigger on a table.
Update data in a table or in a subset of columns in a table.
Run a specified routine (function or procedure).
```

If a user named FRED had access to the AUD$ table and wanting to revoke that
access, use the following command. The syntax that would be used for the REVOKE
statement for tables is as follows:
REVOKE privilege-type ON [ TABLE ] { table-Name | view-Name } FROM grantees
SQL\>REVOKE SELECT ON TABLE AUD$ FROM FRED;
Revoking a privilege without specifying a column list revokes the privilege for all of the
columns in the table.
Syntax for routines
table-privileges include
DELETE |
INSERT |
REFERENCES [column list] |
SELECT [column list] |
TRIGGER |
UPDATE [column list]
column list
( column-identifier {, column-identifier}* )
Use the ALL PRIVILEGES privilege type to revoke all of the permissions from the user
for the specified table. Can also revoke one or more table privileges by specifying a
privilege-list.
Use the DELETE privilege type to revoke permission to delete rows from the specified
table.
Use the INSERT privilege type to revoke permission to insert rows into the specified
table.
Use the REFERENCES privilege type to revoke permission to create a foreign key
reference to the specified table. If a column list is specified with the REFERENCES
privilege, the permission is revoked on only the foreign key reference to the specified
columns.
Use the SELECT privilege type to revoke permission to perform SELECT statements on
a table or view. If a column list is specified with the SELECT privilege, the permission is
revoked on only those columns. If no column list is specified, then the privilege is valid
on all of the columns in the table.
Use the TRIGGER privilege type to revoke permission to create a trigger on the
specified table.
Use the UPDATE privilege type to revoke permission to use the UPDATE statement on
the specified table. If a column list is specified, the permission is revoked only on the
specified columns.
grantees
{ authorization ID | PUBLIC } [,{ authorization ID | PUBLIC } ] *
Can revoke the privileges from specific users or from all users. Use the keyword
PUBLIC to specify all users. The privileges revoked from PUBLIC and from individual
users are independent privileges. For example, a SELECT privilege on table t is granted
to both PUBLIC and to the authorization ID harry. The SELECT privilege is later
revoked from the authorization ID 'Harry', but the authorization ID 'Harry' can access the
table through the PUBLIC privilege.
Restriction: Cannot revoke the privileges of the owner of an object.
routine-designator
{
qualified-name [ signature ]
}
Cascading object dependencies
For views, triggers, and constraints, if the privilege on which the object depends is
revoked, the object is automatically dropped. Derby does not try to determine if there
are other privileges that can replace the privileges that are being revoked. For more
information, see "SQL standard authorization" in the Java DB Developer's Guide.
Limitations
The following limitations apply to the REVOKE statement:
Table-level privileges:
All of the table-level privilege types for a specified grantee and table ID are stored in
one row in the SYSTABLEPERMS system table. For example, when user2 is granted
the SELECT and DELETE privileges on table user1.t1, a row is added to the
SYSTABLEPERMS table. The GRANTEE field contains user2 and the TABLEID
contains user1.t1. The SELECTPRIV and DELETEPRIV fields are set to Y. The
remaining privilege type fields are set to N.
When a grantee creates an object that relies on one of the privilege types, the Derby
engine tracks the dependency of the object on the specific row in the
SYSTABLEPERMS table. For example, user2 creates the view v1 by using the
statement SELECT * FROM user1.t1; the dependency manager tracks the dependency
of view v1 on the row in SYSTABLEPERMS for GRANTEE(user2), TABLEID(user1.t1).
The dependency manager knows only that the view is dependent on a privilege type in
that specific row but does not track exactly which privilege type the view is dependent
on.
When a REVOKE statement for a table-level privilege is issued for a grantee and table
ID, all of the objects that are dependent on the grantee and table ID are dropped. For
example, if user1 revokes the DELETE privilege on table t1 from user2, the row in
SYSTABLEPERMS for GRANTEE(user2), TABLEID(user1.t1) is modified by the
REVOKE statement. The dependency manager sends a revoke invalidation message to
the view user2.v1, and the view is dropped, even though the view is not dependent on
the DELETE privilege for GRANTEE(user2), TABLEID(user1.t1).
Column-level privileges:
Only one type of privilege for a specified grantee and table ID are stored in one row in
the SYSCOLPERMS system table. For example, when user2 is granted the SELECT
privilege on table user1.t1 for columns c12 and c13, a row is added to the
SYSCOLPERMS. The GRANTEE field contains user2, the TABLEID contains user1.t1,
the TYPE field contains S, and the COLUMNS field contains c12, c13.
When a grantee creates an object that relies on the privilege type and the subset of
columns in a table ID, the Derby engine tracks the dependency of the object on the
specific row in the SYSCOLPERMS table. For example, user2 creates the view v1 by
using the statement SELECT c11 FROM user1.t1; the dependency manager tracks the
dependency of view v1 on the row in SYSCOLPERMS for GRANTEE(user2),
TABLEID(user1.t1), TYPE(S). The dependency manager knows that the view is
dependent on the SELECT privilege type but does not track exactly which columns the
view is dependent on.
When a REVOKE statement for a column-level privilege is issued for a grantee, table
ID, and type, all of the objects that are dependent on the grantee, table ID, and type are
dropped. For example, if user1 revokes the SELECT privilege on column c12 on table
user1.t1 from user2, the row in SYSCOLPERMS for GRANTEE(user2),
TABLEID(user1.t1), TYPE(S) is modified by the REVOKE statement. The dependency
manager sends a revoke invalidation message to the view user2.v1, and the view is
dropped, even though the view is not dependent on the column c12 for
GRANTEE(user2), TABLEID(user1.t1), TYPE(S).
If Unified Auditing is used:
Apply the same process used in standard auditing to the tables with AUDSYS as the
owner.

## 1.77 O121-C2-009500 The system must protect audit information from unauthorized deletion. (Manual)

Level: CAT II

Add controls and modify permissions to protect database audit log data from
unauthorized deletion, whether stored in the database itself or at the OS-level.
If Standard Auditing is used:
Revoke access to the AUD$ table to anyone who should not have access to it.
In the check we looked for all users who had access to the AUD$ table. To fix this, use
the REVOKE command to revoke access to users who should not have access to the
audit data.
REVOKE statement
Use the REVOKE statement to remove permissions from a specific user or from all
users to perform actions on database objects.
The following types of permissions can be revoked:

```text
Delete data from a specific table.
Insert data into a specific table.
Create a foreign key reference to the named table or to a subset of columns from a table.
Select data from a table, view, or a subset of columns in a table.
Create a trigger on a table.
Update data in a table or in a subset of columns in a table.
Run a specified routine (function or procedure).
```

If a user named FRED had access to the AUD$ table and wanting to revoke that
access, use the following command. The syntax that would be used for the REVOKE
statement for tables is as follows:
REVOKE privilege-type ON [ TABLE ] { table-Name | view-Name } FROM grantees
SQL\>REVOKE SELECT ON TABLE AUD$ FROM FRED;
Revoking a privilege without specifying a column list revokes the privilege for all of the
columns in the table.
Syntax for routines
table-privileges include
DELETE |
INSERT |
REFERENCES [column list] |
SELECT [column list] |
TRIGGER |
UPDATE [column list]
column list
( column-identifier {, column-identifier}* )
Use the ALL PRIVILEGES privilege type to revoke all of the permissions from the user
for the specified table. Can also revoke one or more table privileges by specifying a
privilege-list.
Use the DELETE privilege type to revoke permission to delete rows from the specified
table.
Use the INSERT privilege type to revoke permission to insert rows into the specified
table.
Use the REFERENCES privilege type to revoke permission to create a foreign key
reference to the specified table. If a column list is specified with the REFERENCES
privilege, the permission is revoked on only the foreign key reference to the specified
columns.
Use the SELECT privilege type to revoke permission to perform SELECT statements on
a table or view. If a column list is specified with the SELECT privilege, the permission is
revoked on only those columns. If no column list is specified, then the privilege is valid
on all of the columns in the table.
Use the TRIGGER privilege type to revoke permission to create a trigger on the
specified table.
Use the UPDATE privilege type to revoke permission to use the UPDATE statement on
the specified table. If a column list is specified, the permission is revoked only on the
specified columns.
grantees
{ authorization ID | PUBLIC } [,{ authorization ID | PUBLIC } ] *
Can revoke the privileges from specific users or from all users. Use the keyword
PUBLIC to specify all users. The privileges revoked from PUBLIC and from individual
users are independent privileges. For example, a SELECT privilege on table t is granted
to both PUBLIC and to the authorization ID harry. The SELECT privilege is later
revoked from the authorization ID 'Harry', but the authorization ID 'Harry' can access the
table through the PUBLIC privilege.
Restriction: Cannot revoke the privileges of the owner of an object.
routine-designator
{
qualified-name [ signature ]
}
Cascading object dependencies
For views, triggers, and constraints, if the privilege on which the object depends is
revoked, the object is automatically dropped. Derby does not try to determine if there
are other privileges that can replace the privileges that are being revoked. For more
information, see "SQL standard authorization" in the Java DB Developer's Guide.
Limitations
The following limitations apply to the REVOKE statement:
Table-level privileges:
All of the table-level privilege types for a specified grantee and table ID are stored in
one row in the SYSTABLEPERMS system table. For example, when user2 is granted
the SELECT and DELETE privileges on table user1.t1, a row is added to the
SYSTABLEPERMS table. The GRANTEE field contains user2 and the TABLEID
contains user1.t1. The SELECTPRIV and DELETEPRIV fields are set to Y. The
remaining privilege type fields are set to N.
When a grantee creates an object that relies on one of the privilege types, the Derby
engine tracks the dependency of the object on the specific row in the
SYSTABLEPERMS table. For example, user2 creates the view v1 by using the
statement SELECT * FROM user1.t1; the dependency manager tracks the dependency
of view v1 on the row in SYSTABLEPERMS for GRANTEE(user2), TABLEID(user1.t1).
The dependency manager knows only that the view is dependent on a privilege type in
that specific row but does not track exactly which privilege type the view is dependent
on.
When a REVOKE statement for a table-level privilege is issued for a grantee and table
ID, all of the objects that are dependent on the grantee and table ID are dropped. For
example, if user1 revokes the DELETE privilege on table t1 from user2, the row in
SYSTABLEPERMS for GRANTEE(user2), TABLEID(user1.t1) is modified by the
REVOKE statement. The dependency manager sends a revoke invalidation message to
the view user2.v1, and the view is dropped, even though the view is not dependent on
the DELETE privilege for GRANTEE(user2), TABLEID(user1.t1).
Column-level privileges:
Only one type of privilege for a specified grantee and table ID are stored in one row in
the SYSCOLPERMS system table. For example, when user2 is granted the SELECT
privilege on table user1.t1 for columns c12 and c13, a row is added to the
SYSCOLPERMS. The GRANTEE field contains user2, the TABLEID contains user1.t1,
the TYPE field contains S, and the COLUMNS field contains c12, c13.
When a grantee creates an object that relies on the privilege type and the subset of
columns in a table ID, the Derby engine tracks the dependency of the object on the
specific row in the SYSCOLPERMS table. For example, user2 creates the view v1 by
using the statement SELECT c11 FROM user1.t1; the dependency manager tracks the
dependency of view v1 on the row in SYSCOLPERMS for GRANTEE(user2),
TABLEID(user1.t1), TYPE(S). The dependency manager knows that the view is
dependent on the SELECT privilege type but does not track exactly which columns the
view is dependent on.
When a REVOKE statement for a column-level privilege is issued for a grantee, table
ID, and type, all of the objects that are dependent on the grantee, table ID, and type are
dropped. For example, if user1 revokes the SELECT privilege on column c12 on table
user1.t1 from user2, the row in SYSCOLPERMS for GRANTEE(user2),
TABLEID(user1.t1), TYPE(S) is modified by the REVOKE statement. The dependency
manager sends a revoke invalidation message to the view user2.v1, and the view is
dropped, even though the view is not dependent on the column c12 for
GRANTEE(user2), TABLEID(user1.t1), TYPE(S).
If Unified Auditing is used:
Apply the same process used in standard auditing to the tables with AUDSYS as the
owner.

## 1.78 O121-C2-009600 The system must protect audit tools from unauthorized access. (Manual)

Level: CAT II

Add or modify access controls and permissions to tools used to view or modify audit log
data. Tools must be accessible by authorized personnel only.

## 1.79 O121-C2-009700 The system must protect audit tools from unauthorized modification. (Manual)

Level: CAT II

Add or modify access controls and permissions to tools used to view or modify audit log
data. Tools must be modifiable by authorized personnel only.

## 1.80 O121-C2-009800 The system must protect audit tools from unauthorized deletion. (Manual)

Level: CAT II

Add or modify access controls and permissions to tools used to view or modify audit log
data. Only authorized personnel must be able to delete these tools.

## 1.81 O121-C2-010300 The DBMS must support enforcement of logical access restrictions associated with changes to the DBMS configuration and to the database itself. (Manual)

Level: CAT II

Configure the DBMS to allow implementation of logical access restrictions aimed at
protecting the DBMS from unauthorized changes to its configuration and to the
database itself.
When the Oracle Database is installed on a Unix-like operating system, the required
umask is 022, and the file permissions are set so that any modifications to the startup
files can only be performed by the owner of the software, a member of the group DBA,
or the root user. Changing the umask has caused problems when patching the
environment. If changes are to be made, they should be reverted to the status they
were in before the modification for patching and upgrades.

## 1.82 O121-C2-011000 Database objects must be owned by accounts authorized for ownership. (Manual)

Level: CAT II

Update system documentation to include list of accounts authorized for object
ownership.
Re-assign ownership of authorized objects to authorized object owner accounts.

## 1.83 O121-C2-011500 Default demonstration and sample databases, database objects, and applications must be removed. (Manual)

Level: CAT II

Remove any demonstration and sample databases, database applications, objects, and
files from the DBMS.
To remove an account and all objects owned by that account (using BI as an example):
DROP USER BI CASCADE;
To remove objects without removing their owner, use the appropriate DROP statement
(DROP TABLE, DROP VIEW, etc.).

## 1.84 O121-C2-011600 Unused database components, DBMS software, and database objects must be removed. (Manual)

Level: CAT II

If any components are required for operation of applications that will be accessing the
DBMS, include them in the system documentation.
One cannot remove components, either via Database Configuration Assistant (DBCA)
or manually once the database has been created, either from a container or a non-
container database.
One can, however, use DBCA to create a non-container database and remove
components during the creation process, before the database is created.
When using DBCA to create a custom non-container database, select
creation mode = advanced
Database Template = Custom
Database Options..Database Component.
Components that can be selected or de-selected are:
Oracle JVM, Oracle Text, Oracle Multimedia, Oracle OLAP, Oracle Spatial, Oracle
Label Security, Oracle Application Express, Oracle Database Vault
For a container database (CDB), the CDB$ROOT must have all possible database
components available. This is because, when a pluggable database (PDB) is plugged
into the CDB, the CDB must have the same components installed as the PDB. Since we
do not know what components the PDBS may have, the CDB must be able to support
all possible PDB configurations.
Components installed in the CDB$ROOT do not need to be licensed. Components are
only considered to be used if they are installed in the PDB.
To configure a PDB to only use specific components, do the following:
1. Create a non-CDB 12.1 database and configure that database with the
components desired.
2. Plug the non-CDB database into a CDB database, creating a new PDB. If
wanted, can then create additional clones from the new PDB.

## 1.85 O121-C2-011700 Unused database components that are integrated in the DBMS and cannot be uninstalled must be disabled. (Manual)

Level: CAT II

In the system documentation list the integrated components required for operation of
applications that will be accessing the DBMS.
For Oracle Database 12.1, only the following components can be enabled/disabled:
Oracle Data Mining (dm)
Oracle Database Extensions for .NET (ode_net)
Oracle OLAP (olap)
Oracle Partitioning (partitioning)
Real Application Testing (rat)
Use the chopt utility (an Oracle-supplied operating system command that resides in the
\<Oracle Home path\>/bin directory) to disable each option that should not be available.
The command format is

```text
chopt <enable|disable> <option>
```

where is any of the abbreviations in parentheses in the list above. For example, to
disable Real Application Testing, issue the following command at an OS prompt:

```text
chopt disable rat
```

Restart the Oracle service.
(See My Oracle Support Document 948061.1 for more on the chopt command.)

## 1.86 O121-C2-011800 Use of external executables must be authorized. (Manual)

Level: CAT II

Disable use of or remove any external application executable object definitions that are
not authorized.
Revoke privileges granted to users that are not authorized access to external
applications.

## 1.87 O121-C2-011810 Access to external executables must be disabled or restricted. (Manual)

Level: CAT II

If use of the external procedure agent is required, then authorize and document the
requirement in the System Security Plan.
If the external procedure agent must be accessible to the Oracle listener, then specify
this and authorize it in the System Security Plan.
If use of the Oracle External Procedure agent is not required:
• Stop the Oracle Listener process
• Remove all references to extproc in the listener.ora and tnsnames.ora files
• Alter the permissions on the executable files:
UNIX - Remove read/write/execute permissions from owner, group and world
Windows - Remove Groups/Users from the executable (except groups SYSTEM
and ADMINISTRATORS) and allow READ [only] for SYSTEM and
ADMINISTRATORS groups
If required:
• Restrict extproc execution to only authorized applications.
• Specify EXTPROC_DLLS=ONLY: [list of authorized DLLS] in the extproc.ora and
the listener.ora files
• Create a separate, dedicated listener for use by the external procedure agent
See the Oracle Net Services Administrators Guides, External Procedures section for
detailed configuration information.

## 1.88 O121-C2-011900 The DBMS must support the organizational requirements to specifically prohibit or restrict the use of unauthorized functions, ports, protocols, and/or services. (Manual)

Level: CAT II

Disable functions, ports, protocols, and services that are not approved.
Change the SQLNET.ora, LISTENER.ora, and TNSNAMES.ora files to reflect the
proper use of ports, protocols, and services that are approved at the site.
If changes to the Listener are made, the files associated with the Listener must be
reloaded. Do that by issuing the following commands at the UNIX/Linux or Windows
prompt.
Issue the command to see what the current status is:

```text
$ lsnrctl stat
```

Load the new file that was corrected to reflect site-specific requirements.

```text
$ lsnrctl reload
```

Check the status again to see that the changes have taken place.

```text
$ lsnrctl stat
```

## 1.89 O121-C2-012300 Database backup procedures must be defined, documented, and implemented. (Manual)

Level: CAT II

Develop, document, and implement database backup procedures.

## 1.90 O121-C2-012400 Database recovery procedures must be developed, documented, implemented, and periodically tested. (Manual)

Level: CAT II

Develop, document, and implement testing and verification procedures for database
backup and recovery. Include requirements for documenting database backup and
recovery testing and verification activities in the procedures.

## 1.91 O121-C2-012500 DBMS backup and restoration files must be protected from unauthorized access. (Manual)

Level: CAT II

Implement protection for backup and restoration files. Document personnel and the
level of access authorized for each to the backup and restoration files in the system
documentation.

## 1.92 O121-C2-012900 The DBMS must use multifactor authentication for access to user accounts. (Manual)

Level: CAT I

Configure DBMS, OS and/or enterprise-level authentication/access mechanism to
require multifactor authentication for user accounts.
If appropriate, enable support for TLS protocols and multifactor authentication through
the use of smart cards (CAC/PIV). Oracle Database is capable of being configured to
integrate users with an enterprise-level authentication/access mechanism.
The directions are in the Oracle Database Security Guide, Section 6:
https://docs.oracle.com/en/database/oracle/oracle-database/19/dbseg/database-
security-guide.pdf
This section will give detailed step-by-step directions to configure authentication using
PKI certificates for centrally managed users by configuring SSL in the Oracle database
and integrating with LDAP.

## 1.93 O121-C2-013300 The DBMS must ensure users are authenticated with an individual authenticator prior to using a shared authenticator. (Manual)

Level: CAT II

Configure DBMS, OS and/or enterprise-level authentication/access mechanism to
require individual authentication prior to authentication for shared account access.
If appropriate, install Oracle Access Manager to provide multifactor authentication of
applications front-ending Oracle Databases and using shared accounts. After
installation, use x509 Authentication modules provided out of the box.

## 1.94 O121-C2-013800 The DBMS must disable user accounts after 35 days of inactivity. (Manual)

Level: CAT II

For accounts managed by Oracle, issue the statement:
ALTER PROFILE profile_name LIMIT inactive_account_time 35;
Or
Change the profile for the DBMS account to ORA_STIG_PROFILE (which has the
inactive_account_time parameter set to 35):
ALTER USER user_name PROFILE ora_stig_profile;
An alternate method is to create a script or store procedure that runs once a day.
Write a SQL statement to determine accounts that have not logged in within 35 days:
Example:
select username from dba_audit_trail where action_name = 'LOGON'
group by username having max(timestamp) \< sysdate - 36
And then disable all accounts that have not logged in within 35 days.

## 1.95 O121-C2-013900 The DBMS must support organizational requirements to enforce minimum password length. (Manual)

Level: CAT II

If all user accounts are authenticated by the OS or an enterprise-level
authentication/access mechanism, and not by Oracle, no fix to the DBMS is required.
If any user accounts are managed by Oracle, develop, test, and implement a password
verification function that enforces DOD requirements.
Oracle supplies a sample function called ORA12C_STRONG_VERIFY_FUNCTION.
This can be used as the starting point for a customized function. The script file is found
in the following location on the server depending on OS:
Windows:
%ORACLE_HOME%\RDBMS\ADMIN\catpvf.sql
UNIX/Linux:
$ORACLE_HOME/rdbms/admin/catpvf.sql

## 1.96 O121-C2-014000 The DBMS must support organizational requirements to prohibit password reuse for the organization-defined number of generations. (Manual)

Level: CAT II

If all user accounts are authenticated by the OS or an enterprise-level
authentication/access mechanism, and not by Oracle, no fix to the DBMS is required.
If any user accounts are managed by Oracle, for each profile, set the
PASSWORD_REUSE_MAX to enforce the DOD-defined minimum number of password
changes before a password may be repeated (five or greater).
PASSWORD_REUSE_MAX is effective if and only if PASSWORD_REUSE_TIME is
specified, so ensure also that it has a meaningful value. Since the minimum password
lifetime is one day, the smallest meaningful value is the same as the
PASSWORD_REUSE_MAX value.
Using PPPPPP as an example, the statement to do this is:
ALTER PROFILE PPPPPP LIMIT PASSWORD_REUSE_MAX 5
PASSWORD_REUSE_TIME 5;

## 1.97 O121-C2-014100 The DBMS must support organizational requirements to enforce password complexity by the number of uppercase characters used. (Manual)

Level: CAT II

If all user accounts are authenticated by the OS or an enterprise-level
authentication/access mechanism, and not by Oracle, no fix to the DBMS is required.
If any user accounts are managed by Oracle, develop, test, and implement a password
verification function that enforces DOD requirements.
Oracle supplies a sample function called ORA12C_STRONG_VERIFY_FUNCTION.
This can be used as the starting point for a customized function. The script file is found
in the following location on the server depending on OS:
Windows:
%ORACLE_HOME%\RDBMS\ADMIN\catpvf.sql
UNIX/Linux:
$ORACLE_HOME/rdbms/admin/catpvf.sql

## 1.98 O121-C2-014200 The DBMS must support organizational requirements to enforce password complexity by the number of lowercase characters used. (Manual)

Level: CAT II

If all user accounts are authenticated by the OS or an enterprise-level
authentication/access mechanism, and not by Oracle, no fix to the DBMS is required.
If any user accounts are managed by Oracle, develop, test, and implement a password
verification function that enforces DOD requirements.
Oracle supplies a sample function called ORA12C_STRONG_VERIFY_FUNCTION.
This can be used as the starting point for a customized function. The script file is found
in the following location on the server depending on OS:
Windows:
%ORACLE_HOME%\RDBMS\ADMIN\catpvf.sql
UNIX/Linux:
$ORACLE_HOME/rdbms/admin/catpvf.sql

## 1.99 O121-C2-014300 The DBMS must support organizational requirements to enforce password complexity by the number of numeric characters used. (Manual)

Level: CAT II

If all user accounts are authenticated by the OS or an enterprise-level
authentication/access mechanism, and not by Oracle, no fix to the DBMS is required.
If any user accounts are managed by Oracle, develop, test, and implement a password
verification function that enforces DOD requirements.
Oracle supplies a sample function called ORA12C_STRONG_VERIFY_FUNCTION.
This can be used as the starting point for a customized function. The script file is found
in the following location on the server depending on OS:
Windows:
%ORACLE_HOME%\RDBMS\ADMIN\catpvf.sql
UNIX/Linux:
$ORACLE_HOME/rdbms/admin/catpvf.sql

## 1.100 O121-C2-014400 The DBMS must support organizational requirements to enforce password complexity by the number of special characters used. (Manual)

Level: CAT II

If all user accounts are authenticated by the OS or an enterprise-level
authentication/access mechanism, and not by Oracle, no fix to the DBMS is required.
If any user accounts are managed by Oracle, develop, test, and implement a password
verification function that enforces DOD requirements.
Oracle supplies a sample function called ORA12C_STRONG_VERIFY_FUNCTION.
This can be used as the starting point for a customized function. The script file is found
in the following location on the server depending on OS:
Windows:
%ORACLE_HOME%\RDBMS\ADMIN\catpvf.sql
UNIX/Linux:
$ORACLE_HOME/rdbms/admin/catpvf.sql

## 1.101 O121-C2-014500 The DBMS must support organizational requirements to enforce the number of characters that get changed when passwords are changed. (Manual)

Level: CAT II

If any user accounts are managed by Oracle, develop, test, and implement a password
verification function that enforces DOD requirements.
Oracle supplies a sample function called ORA12C_STRONG_VERIFY_FUNCTION.
This can be used as the starting point for a customized function. The script file is found
in the following location on the server depending on OS:
Windows:
%ORACLE_HOME%\RDBMS\ADMIN\catpvf.sql
UNIX/Linux:
$ORACLE_HOME/rdbms/admin/catpvf.sql

## 1.102 O121-C2-014600 The DBMS must support organizational requirements to enforce password encryption for storage. (Manual)

Level: CAT I

Develop, document, and maintain a list of DBMS database objects, database
configuration files, associated scripts, and applications defined within, or external to, the
DBMS that access the database, and DBMS/user environment files/settings in the
System Security Plan (SSP).
Record whether they do or do not contain DBMS passwords. If passwords are present,
ensure they are encoded or encrypted and protected by host system security.
The following are notes on implementing a Secure External Password Store using
Oracle Wallet.
Oracle provides the capability to provide for a secure external password facility. Use the
Oracle mkstore to create a secure storage area for passwords for applications, batch
jobs, and scripts to use, or deploy a site-authorized facility to perform this function.
Check to see what has been stored in the Oracle External Password Store.
To view all contents of a client wallet external password store, check specific credentials
by viewing them. Listing the external password store contents provides information that
can be used to decide whether to add or delete credentials from the store. To list the
contents of the external password store, enter the following command at the command
line:

```text
$ mkstore -wrl wallet_location -listCredential
```

For example: $ mkstore -wrl c:\oracle\product\12.1.0\db_1\wallets -listCredential
The wallet_location specifies the path to the directory where the wallet, whose external
password store contents is to be viewed, is located. This command lists all of the
credential database service names (aliases) and the corresponding user name
(schema) for that database. Passwords are not listed.
Configuring Clients to Use the External Password Store:
If the client is already configured to use external authentication, such as Windows built-
in authentication or TLS, then Oracle Database uses that authentication method. The
same credentials used for this type of authentication are typically also used to log on to
the database.
For clients not using such authentication methods or wanting to override them for
database authentication, can set the SQLNET.WALLET_OVERRIDE parameter in
sqlnet.ora to TRUE. The default value for SQLNET.WALLET_OVERRIDE is FALSE,
allowing standard use of authentication credentials as before.
If wanting a client to use the secure external password store feature, then perform the
following configuration task:
1. Create a wallet on the client by using the following syntax at the command line:
mkstore -wrl wallet_location -create
For example: mkstore -wrl c:\oracle\product\12.1.0\db_1\wallets -create
Enter password: password
The wallet_location is the path to the directory where the wallet is to be created and
stored. This command creates an Oracle wallet with the autologon feature enabled at
the location specified. The autologon feature enables the client to access the wallet
contents without supplying a password.
The mkstore utility -create option uses password complexity verification.
2. Create database connection credentials in the wallet by using the following
syntax at the command line:
mkstore -wrl wallet_location -createCredential db_connect_string username
Enter password: password
For example: mkstore -wrl c:\oracle\product\12.1.0\db_1\wallets -createCredential
oracle system
Enter password: password
In this specification, the wallet_location is the path to the directory where the wallet was
created. The db_connect_string used in the CONNECT /@db_connect_string statement
must be identical to the db_connect_string specified in the -createCredential command.
The db_connect_string is the TNS alias used to specify the database in the
tnsnames.ora file or any service name used to identify the database on an Oracle
network. By default, tnsnames.ora is located in the $ORACLE_HOME/network/admin
directory on UNIX systems and in ORACLE_HOME\network\admin on Windows. The
username is the database logon credential. When prompted, enter the password for this
user.
3. In the client sqlnet.ora file, enter the WALLET_LOCATION parameter and set it
to the directory location of the wallet created in Step 1. For example, if the wallet
was created in $ORACLE_HOME/network/admin and Oracle home is set to
/private/ora12, then enter the following into client sqlnet.ora file:
WALLET_LOCATION =
(SOURCE =
(METHOD = FILE)
(METHOD_DATA =
(DIRECTORY = /private/ora12/network/admin)
)
)
4. In the client sqlnet.ora file, enter the SQLNET.WALLET_OVERRIDE parameter
and set it to TRUE as follows:
SQLNET.WALLET_OVERRIDE = TRUE
This setting causes all CONNECT /@db_connect_string statements to use the
information in the wallet at the specified location to authenticate to databases.
When external authentication is in use, an authenticated user with such a wallet can use
the CONNECT /@db_connect_string syntax to access the previously specified
databases without providing a user name and password. However, if a user fails that
external authentication, then these connect statements also fail.
Below is a sample sqlnet.ora file with the WALLET_LOCATION and the
SQLNET.WALLET_OVERRIDE parameters set as described in Steps 3 and 4.

```text
WALLET_LOCATION =
    (SOURCE =
      (METHOD = FILE)
      (METHOD_DATA =
    (DIRECTORY = /private/ora12/network/admin)
      )
     )
SQLNET.WALLET_OVERRIDE = TRUE
SSL_CLIENT_AUTHENTICATION = FALSE
SSL_VERSION = 1.2
```

Note: This assumes that a single sqlnet.ora file, in the default location, is in use. Refer
to the supplemental file "Non-default sqlnet.ora configurations.pdf" for how to find
multiple and/or differently located sqlnet.ora files.

## 1.103 O121-C2-014900 Procedures for establishing temporary passwords that meet DOD password requirements for new accounts must be defined, documented, and implemented. (Manual)

Level: CAT II

Implement procedures for assigning temporary passwords to user accounts.
Procedures should include instructions to meet current DOD password length and
complexity requirements and provide a secure method to relay the temporary password
to the user.

## 1.104 O121-C2-015100 DBMS passwords must not be stored in compiled, encoded, or encrypted batch jobs or compiled, encoded, or encrypted application source code. (Manual)

Level: CAT II

Design DBMS application code and batch job code that is compiled, encoded or
encrypted, to NOT contain passwords.
Oracle provides the capability to provide for a secure external password facility. Use the
Oracle mkstore to create a secure storage area for passwords for applications, batch
jobs, and scripts to use or deploy a site-authorized facility to perform this function.
Check to see what has been stored in the Oracle External Password Store
To view all contents of a client wallet external password store, check specific credentials
by viewing them. Listing the external password store contents provides information can
use to decide whether to add or delete credentials from the store. To list the contents of
the external password store, enter the following command at the command line:
$ mkstore -wrl wallet_location -listCredential
For example:
$ mkstore -wrl c:\oracle\product\12.1.0\db_1\wallets -listCredential
The wallet_location specifies the path to the directory where the wallet, whose external
password store contents is to be viewed, is located. This command lists all of the
credential database service names (aliases) and the corresponding user name
(schema) for that database. Passwords are not listed.
Configuring Clients to Use the External Password Store
If the client is already configured to use external authentication, such as Windows native
authentication or Transport Layer Security (TLS), then Oracle Database uses that
authentication method. The same credentials used for this type of authentication are
typically also used to log on to the database.
For clients not using such authentication methods or wanting to override them for
database authentication, can set the SQLNET.WALLET_OVERRIDE parameter in
sqlnet.ora to TRUE. The default value for SQLNET.WALLET_OVERRIDE is FALSE,
allowing standard use of authentication credentials as before.
If wanting a client to use the secure external password store feature, then perform the
following configuration task:
1. Create a wallet on the client by using the following syntax at the command line:
mkstore -wrl wallet_location -create

```text
For example:
mkstore -wrl c:\oracle\product\12.1.0\db_1\wallets -create
Enter password: password
```

The wallet_location is the path to the directory where the wallet is to be created and
stored. This command creates an Oracle wallet with the autologon feature enabled at
the location specified. The autologon feature enables the client to access the wallet
contents without supplying a password.
The mkstore utility -create option uses password complexity verification.
2. Create database connection credentials in the wallet by using the following
syntax at the command line:
mkstore -wrl wallet_location -createCredential db_connect_string username
Enter password: password
For example:
mkstore -wrl c:\oracle\product\12.1.0\db_1\wallets -createCredential oracle
system
Enter password: password
In this specification:
The wallet_location is the path to the directory where the wallet was created. The
db_connect_string used in the CONNECT /@db_connect_string statement must be
identical to the db_connect_string specified in the -createCredential command.
The db_connect_string is the TNS alias used to specify the database in the
tnsnames.ora file or any service name used to identify the database on an Oracle
network. By default, tnsnames.ora is located in the $ORACLE_HOME/network/admin
directory on UNIX systems and in ORACLE_HOME\network\admin on Windows.
The username is the database logon credential. When prompted, enter the password
for this user.
3. In the client sqlnet.ora file, enter the WALLET_LOCATION parameter and set it
to the directory location of the wallet created in Step 1. For example, if the wallet
was created in
$ORACLE_HOME/network/admin and Oracle home is set to /private/ora12, then
need to enter the following into your client sqlnet.ora file:
WALLET_LOCATION =
(SOURCE =
(METHOD = FILE)
(METHOD_DATA =
(DIRECTORY = /private/ora12/network/admin)
)
)
4. In the client sqlnet.ora file, enter the SQLNET.WALLET_OVERRIDE parameter
and set it to TRUE as follows:
SQLNET.WALLET_OVERRIDE = TRUE
setting causes all CONNECT /@db_connect_string statements to use the information in
the wallet at the specified location to authenticate to databases.
When external authentication is in use, an authenticated user with such a wallet can use
the CONNECT /@db_connect_string syntax to access the previously specified
databases without providing a user name and password. However, if a user fails that
external authentication, then these connect statements also fail.
Below is a sample sqlnet.ora file with the WALLET_LOCATION and the
SQLNET.WALLET_OVERRIDE parameters set as described in Steps 3 and 4.
Below is a sample SQLNET.ORA File with Wallet Parameters Set

```text
WALLET_LOCATION =
    (SOURCE =
      (METHOD = FILE)
      (METHOD_DATA =
    (DIRECTORY = /private/ora12/network/admin)
      )
     )
SQLNET.WALLET_OVERRIDE = TRUE
SSL_CLIENT_AUTHENTICATION = FALSE
SSL_VERSION = 1.2
```

(Note: this assumes that a single sqlnet.ora file, in the default location, is in use. Please
see the supplemental file, "Non-default sqlnet.ora configurations.pdf" for how to find
multiple and/or differently-located sqlnet.ora files.)

## 1.105 O121-C2-015200 The DBMS must enforce password maximum lifetime restrictions. (Manual)

Level: CAT II

For user accounts managed by Oracle, modify DBMS settings to force users to
periodically change their passwords. For example, using "PPPPPP" to stand for a
profile name:
ALTER PROFILE PPPPPP LIMIT PASSWORD_LIFE_TIME 35
PASSWORD_GRACE_TIME 0;
Do this for each profile applied to user accounts.
Note: Although the DOD requirement is for a password change every 60 days, using a
value of 35 facilitates the use of PASSWORD_LIFE_TIME as a means of locking
accounts inactive for 35 days. But if 35 is not a practical or acceptable limit for password
lifetime, set it to the standard DOD value of 60.
Where a password lifetime longer than 60 is needed, document the reasons and obtain
ISSO approval.

## 1.106 O121-C2-015300 The DBMS, when utilizing PKI-based authentication, must validate certificates by constructing a certification path with status information to an accepted trust anchor. (Manual)

Level: CAT II

Configure the DBMS to validate certificates by constructing a certification path with
status information to an accepted trust anchor.
Configure the database to support Transport Layer Security (TLS) protocols and the
Oracle Wallet to store authentication and signing credentials, including private keys.

## 1.107 O121-C2-015501 Oracle Database must map the PKI-authenticated identity to an associated user account. (Manual)

Level: CAT II

Configure the DBMS to map the authenticated identity directly to the DBMS user
account.

## 1.108 O121-C2-015700 The DBMS must use NIST-validated FIPS 140-2 or 140-3 compliant cryptography for authentication mechanisms. (Manual)

Level: CAT I

Utilize NIST-validated FIPS 140-2 or 140-3 compliant cryptography for all authentication
mechanisms.
Where not already in effect, upgrade the DBMS to version 12.1.0.2 or higher.
Where the operating system is Windows and the DBMS version is 12.1.0.2, install patch
"WINDOWS DB BUNDLE PATCH 12.1.0.2.7" if not already deployed.
Open the fips.ora file in an editor. (The default location for fips.ora is
$ORACLE_HOME/ldap/admin/ but alternate locations are possible. An alternate
location, if it is in use, is specified in the FIPS_HOME environment variable.)
Create or modify fips.ora to include the line "SSLFIPS_140=TRUE".
The strength requirements are dependent upon data classification.
For unclassified data, where cryptography is required:
AES 128 for encryption
SHA 256 for hashing
NSA has established the suite B encryption requirements for protecting National
Security Systems (NSS) as follows.
AES 128 for Secret
AES 256 for Top Secret
SHA 256 for Secret
SHA 384 for Top Secret
National Security System is defined as: (OMB Circular A-130) Any telecommunications
or information system operated by the United States Government, the function,
operation, or use of which (1) involves intelligence activities; (2) involves cryptologic
activities related to national security; (3) involves command and control of military
forces; (4) involves equipment that is an integral part of a weapon or weapons system;
or (5) is critical to the direct fulfillment of military or intelligence missions, but excluding
any system that is to be used for routine administrative and business applications
(including payroll, finance, logistics, and personnel management applications).
There is more information on this topic in the Oracle Database 12c Advanced Security
Administrator's Guide, located at
https://docs.oracle.com/database/121/DBSEG/E48135-11.pdf. (Note: Because of
changes in Oracle's licensing policy, it is no longer necessary to purchase Oracle
Advanced Security to use network encryption and advanced authentication.)
FIPS documentation can be downloaded from https://csrc.nist.gov/publications/fips

## 1.109 O121-C2-016500 The DBMS must terminate the network connection associated with a communications session at the end of the session or 15 minutes of inactivity. (Manual)

Level: CAT II

Configure DBMS and/or OS settings to disconnect network sessions when database
communication sessions have ended or after the DoD-defined period of inactivity.
To configure this in Oracle, modify each relevant profile. The resource name is
IDLE_TIME, which is expressed in minutes. Using PPPPPP as an example of a profile,
set the timeout to 15 minutes with:
ALTER PROFILE PPPPPP LIMIT IDLE_TIME 15;

## 1.110 O121-C2-016600 The DBMS must implement required cryptographic protections using cryptographic modules complying with applicable federal laws, Executive Orders, directives, policies, regulations, standards, and guidance. (Manual)

Level: CAT I

Implement required cryptographic protections using cryptographic modules complying
with applicable federal laws, Executive Orders, directives, policies, regulations,
standards, and guidance.
Where not already in effect, upgrade the DBMS to version 12.1.0.2 or higher.
Where the operating system is Windows and the DBMS version is 12.1.0.2, install patch
"WINDOWS DB BUNDLE PATCH 12.1.0.2.7" if not already deployed.
Open the fips.ora file in an editor. (The default location for fips.ora is
$ORACLE_HOME/ldap/admin/ but alternate locations are possible. An alternate
location, if it is in use, is specified in the FIPS_HOME environment variable.)
Create or modify fips.ora to include the line "SSLFIPS_140=TRUE".
The strength requirements are dependent upon data classification.
For unclassified data, where cryptography is required:
AES 128 for encryption
SHA 256 for hashing
NSA has established the suite B encryption requirements for protecting National
Security Systems (NSS) as follows:
AES 128 for Secret
AES 256 for Top Secret
SHA 256 for Secret
SHA 384 for Top Secret
National Security System is defined as:
(OMB Circular A-130) Any telecommunications or information system operated by the
United States Government, the function, operation, or use of which (1) involves
intelligence activities; (2) involves cryptologic activities related to national security; (3)
involves command and control of military forces; (4) involves equipment that is an
integral part of a weapon or weapons system; or (5) is critical to the direct fulfillment of
military or intelligence missions, but excluding any system that is to be used for routine
administrative and business applications (including payroll, finance, logistics, and
personnel management applications).

## 1.111 O121-C2-016700 Database data files containing sensitive information must be encrypted. (Manual)

Level: CAT II

Obtain and utilize native or third-party NIST-validated FIPS 140-2 or 140-3 compliant
cryptography solution for the DBMS. Configure cryptographic functions to use FIPS 140
compliant algorithms and hashing functions.
The strength requirements are dependent upon data classification.
For unclassified data, where cryptography is required:
AES 128 for encryption
SHA 256 for hashing
NSA has established the suite B encryption requirements for protecting National
Security Systems (NSS) as follows.
AES 128 for Secret
AES 256 for Top Secret
SHA 256 for Secret
SHA 384 for Top Secret
National Security System is defined as:
(OMB Circular A-130) Any telecommunications or information system operated by the
United States Government, the function, operation, or use of which (1) involves
intelligence activities; (2) involves cryptologic activities related to national security; (3)
involves command and control of military forces; (4) involves equipment that is an
integral part of a weapon or weapons system; or (5) is critical to the direct fulfillment of
military or intelligence missions, but excluding any system that is to be used for routine
administrative and business applications (including payroll, finance, logistics, and
personnel management applications).
There is more information on this topic in the Oracle Database 12c Advanced Security
Administrator's Guide, which may be found at
https://docs.oracle.com/database/121/ASOAG/toc.htm. (Note, however, that because of
changes in Oracle's licensing policy, it is no longer necessary to purchase Oracle
Advanced Security to use network encryption and advanced authentication.)
FIPS documentation can be downloaded from https://csrc.nist.gov/publications/fips

## 1.112 O121-C2-017600 The DBMS must terminate user sessions upon user logoff or any other organization or policy-defined session termination events, such as idle time limit exceeded. (Manual)

Level: CAT II

Configure DBMS settings to terminate sessions upon user logoff. Configure DBMS
settings to terminate sessions upon the occurrence of any organization or policy-defined
session termination event.
To configure specific session termination processes, we need to define the organization
or policy-defined session termination event. Below are some examples.
Oracle has several ways to disconnect idle sessions, both from within SQLPlus via
resources profiles (connect_time, idle_time) and with the SQLnet expire time parameter.
Can use profiles to set the connect time and idle time with "alter profile" statements:
alter profile senior_claim_analyst limit
connect_time 15
sessions_per_user 2
ldle_time 10;
Profiles comprise a named set of resource limits. By default, when users are created,
they are given the default profile, which provides unlimited use of all resources.
The syntax to create a profile follows:
CREATE PROFILE LIMIT resource_parameters|password_parameters;
Resource_parameters:
[SESSIONS_PER_USER n|UNLIMITED|DEFAULT]
[CPU_PER_SESSION n|UNLIMITED|DEFAULT]
[CPU_PER_CALL n|UNLIMITED|DEFAULT]
[CONNECT_TIME n|UNLIMITED|DEFAULT]
[IDLE_TIME n|UNLIMITED|DEFAULT]
By setting resource limits, can prevent users from performing operations that will tie up
the system and prevent other users from performing operations. Can use resource limits
for security, to ensure that users log off the system, so as not to leave the session
connected for long periods of time.
The system resource limits can be enforced at the session level, the call level, or both.
The session level is calculated from the time the user logs on to the database until the
user exits. The call level applies to each SQL command issued. Session-level limits are
enforced for each connection. When a session-level limit is exceeded, only the last SQL
command issued is rolled back; no further work can be performed until a commit,
rollback, or exit is performed.
Using SQLNET.EXPIRE_TIME
The sqlnet.expire_time parameter is used to set a time interval, in minutes, to determine
how often a probe should be sent verifying that client/server connections are active. If
there is a need to ensure that connections are not left open indefinitely (or up to the time
set by operating system-specific parameters), set a value that is greater than 0. This
protects the system from connections left open due to an abnormal client termination.
When the probe detects a terminated connection or a connection no longer in use, it
signals an error, causing the server process to exit. This setting is intended for use on
the database server side of the connection, which usually handles multiple connections
at any one time. Limitations on using this terminated (dead) connection detection
feature are:
sqlnet.expire_time cannot be used on bequeathed connections.
The SQL*Net expire_time probe packet will generate additional network traffic that may
downgrade the network's performance, depending on the number of connections.
Depending on the operating system that is in use, additional server processing may
need to be performed to distinguish the connection probe from other events that occur.
This overhead for detection of probe events can result in downgraded network
performance.
Turning-on expire_time
To set up these advanced features, simply edit the sqlnet.ora file. If a beginner, follow
this procedure:
Start the Oracle Network Manager GUI.
In the GUI navigator pane, expand the icons Local \>\> Profile.
From the list on the right-hand pane, select General.
Click on the Advanced tab.
Next, enter the values for the fields or options to set.
When finished, choose File \>\> Save Network Configuration to write the changes to the
sqlnet.ora file. (Note: This assumes that a single sqlnet.ora file, in the default location, is
in use. Please see the supplemental file "Non-default sqlnet.ora configurations.pdf" for
how to find multiple and/or differently located sqlnet.ora files.)
The sqlnet.ora inbound_connect_timeout parameter
The sqlnet.ora inbound_connect_timeout parameter is used to limit the time, set in
seconds, for a client to connect with the database server and provide the required
authentication information.
Also see sqlnet.inbound_connect_timeout tips.
To limit consumption of Oracle resources by unauthorized users and enable an audit
trail, should set time-limit values for the sqlnet.inbound_connect_timeout parameter in
wall-clock seconds. (This parameter does not have default values.) Failure resulting
from sqlnet.inbound_connect_timeout will throw an ORA-03136 inbound connection
timed out error.

## 1.113 O121-C2-018200 The DBMS must preserve any organization-defined system state information in the event of a system failure. (Manual)

Level: CAT II

Configure DBMS settings to preserve all required system state information in the event
of a system failure.
If the database is not in archive log mode, issue the following commands to put the
database in archive log mode. The database must be normally shutdown and restarted
before it can be placed in archive log mode.

```text
$ sqlplus connect as sysdba -- stop and dismount database and shutdown instance.
```

SQL\> shutdown immediate;
Database closed.
Database dismounted.
ORACLE instance shut down.
SQL\> startup mount; -- Restart instance.
ORACLE instance started.
Total System Global Area 1653518336 bytes
Fixed Size 2228904 bytes
Variable Size 1325403480 bytes
Database Buffers 318767104 bytes
Redo Buffers 7118848 bytes
Database mounted.
SQL\> alter database archivelog; -- Enable ArchiveLog
Database altered.
SQL\> alter database open; -- Re-open database
Database altered.
Issue the following command to see the new status:
SQL\> select log_mode from v$database;
LOG_MODE
ARCHIVELOG
SQL\> archive log list;
Database log mode Archive Mode
Automatic archival Enabled
Archive destination USE_DB_RECOVERY_FILE_DEST
Oldest online log sequence 294
Next log sequence to archive 296
Current log sequence 296
The database is now in archive log mode, and transactions are either being recorded to
transport to another database or being re-applied if the database becomes corrupt and
needs to be restored from the last backup. Use the redo logs to replay transactions not
captured in the backup.

## 1.114 O121-C2-018300 The DBMS must take needed steps to protect data at rest and ensure confidentiality and integrity of application data. (Manual)

Level: CAT I

Apply appropriate controls to protect the confidentiality and integrity of data at rest in the
database.
If no site-specific precautions are in place, use Oracle Advanced Security Option to
encrypt data at rest.
If ASO is not an option, use site-specific procedures to secure data at rest.

## 1.115 O121-C2-018500 The DBMS must isolate security functions from nonsecurity functions by means of separate security domains. (Manual)

Level: CAT II

Locate security-related database objects and code in a separate database, schema, or
other separate security domain from database objects and code implementing
application logic. (This is the default behavior for Oracle.) Review any site-specific
applications security modules built into the database: determine what schema they are
located in and take appropriate action.

## 1.116 O121-C2-018600 The DBMS must automatically terminate emergency accounts after an organization-defined time period for each type of account. (Manual)

Level: CAT II

Create a profile specifically for emergency or temporary accounts. When creating the
accounts, assign them to this profile. Configure DBMS, OS, and/or enterprise-level
authentication/access mechanisms, or implement custom code, to terminate accounts
with this profile after an organization-defined time period.

## 1.117 O121-C2-018900 The DBMS must prevent unauthorized and unintended information transfer via shared system resources. (Manual)

Level: CAT II

Create and document a process for moving data from production to development/test
systems, and follow the process.
Modify any code used for moving data from production to development/test systems to
ensure copies of production data are not left in nonsecured locations.
Moving data is only a part of the challenge of protecting the data. When the data is
moved, it should also be changed so sensitive information is not made available in
development environments.
With the Oracle Data Masking Pack for Oracle Enterprise Manager, organizations can
comply with data privacy and protection mandates that restrict the use of actual
customer data. With Oracle Data Masking Pack, sensitive information, such as credit
card or social security numbers, can be replaced with realistic values, allowing
production data to be safely used for development, testing, or sharing with out-source or
off-shore partners for other nonproduction purposes. When used in conjunction with
Oracle Enterprise Manager, it is easy to develop a secure process that is capable of
obfuscating the data during the movement process.
If the Oracle Data Masking Pack and Enterprise Manager are not available, develop
site-specific procedures to manage and obfuscate sensitive data.

## 1.118 O121-C2-019100 The DBMS must protect against or limit the effects of organization-defined types of Denial of Service (DoS) attacks. (Manual)

Level: CAT II

Implement measures to limit the effects of organization-defined types of Denial of
Service attacks.
Modify the $ORACLE_HOME/network/admin/listener.ora to establish a Rate Limit.

## 1.119 O121-C2-019500 The DBMS must check the validity of data inputs. (Manual)

Level: CAT II

Modify database code to properly validate data before it is put into the database or
acted upon by the database.
Modify database to contain field definitions for each field in the database.
Modify database to contain constraints on database columns and tables that require
them for data validity.
Review the application schemas implemented on the system. Check the DDL for the
tables that are created for the applications to see if constraints have been enabled.
Enabling Constraints Upon Definition
The following CREATE TABLE and ALTER TABLE statements both define and enable
integrity constraints:
CREATE TABLE emp (
empno NUMBER(5) CONSTRAINT emp.pk PRIMARY KEY, . . . ) ;
ALTER TABLE emp
ADD CONSTRAINT emp.pk PRIMARY KEY (empno);
An ALTER TABLE statement that defines and attempts to enable an integrity constraint
can fail because existing rows of the table violate the integrity constraint. In this case,
the statement is rolled back, and the constraint definition is not stored and not enabled.
When enabling a UNIQUE or PRIMARY KEY constraint, an associated index is created.

## 1.120 O121-C2-019600 The system must verify there have not been unauthorized changes to the DBMS software and information. (Manual)

Level: CAT II

Utilize the OS or a third-party product to perform file verification of DBMS system file
integrity.
(Using Oracle Configuration Manager with Enterprise Manager, configured to perform
this verification, is one possible way of satisfying this requirement.)

## 1.121 O121-C2-019900 The DBMS must only generate error messages that provide information necessary for corrective actions without revealing organization-defined sensitive or potentially harmful information in error logs and administrative messages that could be exploited. (Manual)

Level: CAT II

Configure DBMS and custom database and application code not to divulge sensitive
information or information useful for system identification in error information.

## 1.122 O121-C2-020000 The DBMS must restrict error messages so only authorized personnel may view them. (Manual)

Level: CAT II

i) For each end-user-facing application that displays DBMS-generated error messages,
configure or recode it to suppress these messages.
If the application is coded in Oracle PL/SQL, the EXCEPTION block can be used to
suppress or divert error messages. Most other programming languages provide
comparable facilities, such as TRY ... CATCH.
ii) For each unauthorized user of each tool, remove the ability to access it. For each tool
where access to DBMS error messages is not required and can be configured,
suppress the messages. For each role/user that needs access to the error messages,
or needs a tool where the messages cannot be suppressed, document the need in the
system security plan.

## 1.123 O121-N1-015601 Applications must obscure feedback of authentication information during the authentication process to protect the information from possible exploitation/use by unauthorized individuals. (Manual)

Level: CAT I

Configure or modify applications to prohibit display of passwords in clear text on the
command line.

## 1.124 O121-N1-015602 When using command-line tools such as Oracle SQL*Plus, which can accept a plain-text password, users must use an alternative logon method that does not expose the password. (Manual)

Level: CAT I

"For Oracle SQL*Plus, which cannot be configured not to accept a plain-text password,
and any other essential tool with the same limitation:
1. Document the need for it, who uses it, and any relevant mitigations, and obtain
AO approval.
2. Train all users of the tool in the importance of not using the plain-text password
option and in how to keep the password hidden.
Consider wrapping the startup command with a shell or wrapper and using an Oracle
external password store.
Oracle provides the capability to provide for a secure external password facility. Use the
Oracle mkstore to create a secure storage area for passwords for applications, batch
jobs, and scripts to use or deploy a site-authorized facility to perform this function.
Check to see what has been stored in the Oracle External Password Store.
To view all contents of a client wallet external password store, check specific credentials
by viewing them. Listing the external password store contents provides information used
to decide whether to add or delete credentials from the store. To list the contents of the
external password store, enter the following command at the command line:
$ mkstore -wrl wallet_location -listCredential
For example:
$ mkstore -wrl c:\oracle\product\12.1.0\db_1\wallets -listCredential
The wallet_location specifies the path to the directory where the wallet, whose external
password store contents is to be viewed, is located. This command lists all of the
credential database service names (aliases) and the corresponding user name
(schema) for that database. Passwords are not listed.
Configuring Clients to Use the External Password Store
If the client is already configured to use external authentication, such as Windows native
authentication or Transport Layer Security (TLS), then Oracle Database uses that
authentication method. The same credentials used for this type of authentication are
typically also used to log on to the database.
For clients not using such authentication methods or wanting to override them for
database authentication, set the SQLNET.WALLET_OVERRIDE parameter in
sqlnet.ora to TRUE. The default value for SQLNET.WALLET_OVERRIDE is FALSE,
allowing standard use of authentication credentials as before.
If wanting a client to use the secure external password store feature, then perform the
following configuration task:
1. Create a wallet on the client by using the following syntax at the command line:
orapki create -wallet wallet_location -auto_login_local
For example:
orapki wallet create -wallet c:\oracle\product\12.1.0\db_1\wallets -auto_login_local
Enter password: password
The wallet_location is the path to the directory where the wallet is to be created and
stored. This command creates an Oracle wallet with the autologon feature enabled at
the location specified. The autologon feature enables the client to access the wallet
contents without supplying a password.
The mkstore utility -create option uses password complexity verification.
2. Create database connection credentials in the wallet by using the following
syntax at the command line:
mkstore -wrl wallet_location -createCredential db_connect_string username
Enter password: password
For example:
mkstore -wrl c:\oracle\product\12.1.0\db_1\wallets -createCredential oracle system
Enter password: password
In this specification:
The wallet_location is the path to the directory where the wallet was created. The
db_connect_string used in the CONNECT /@db_connect_string statement must be
identical to the db_connect_string specified in the -createCredential command.
The db_connect_string is the TNS alias used to specify the database in the
tnsnames.ora file or any service name used to identify the database on an Oracle
network. By default, tnsnames.ora is located in the $ORACLE_HOME/network/admin
directory on UNIX systems and in ORACLE_HOME\network\admin on Windows.
The username is the database logon credential. When prompted, enter the password
for this user.
3. In the client sqlnet.ora file, enter the WALLET_LOCATION parameter and set it
to the directory location of the wallet created in Step 1. For example, if the wallet
was created in $ORACLE_HOME/network/admin and the Oracle home is set to
/private/ora12, then need to enter the following into the client sqlnet.ora file:
WALLET_LOCATION =
(SOURCE =
(METHOD = FILE)
(METHOD_DATA =
(DIRECTORY = /private/ora12/network/admin)
)
)
4. In the client sqlnet.ora file, enter the SQLNET.WALLET_OVERRIDE parameter
and set it to TRUE as follows:

```text
SQLNET.WALLET_OVERRIDE = TRUE
```

This setting causes all CONNECT /@db_connect_string statements to use the
information in the wallet at the specified location to authenticate to databases.
When external authentication is in use, an authenticated user with such a wallet can use
the CONNECT /@db_connect_string syntax to access the previously specified
databases without providing a user name and password. However, if a user fails that
external authentication, then these connect statements also fail.
Below is a sample sqlnet.ora file with the WALLET_LOCATION and the
SQLNET.WALLET_OVERRIDE parameters set as described in Steps 3 and 4.
Below is a sample SQLNET.ORA File with Wallet Parameters Set

```text
WALLET_LOCATION =
    (SOURCE =
      (METHOD = FILE)
      (METHOD_DATA =
    (DIRECTORY = /private/ora12/network/admin)
      )
     )
SQLNET.WALLET_OVERRIDE = TRUE
SSL_CLIENT_AUTHENTICATION = FALSE
SSL_VERSION =1.2
```

(Note: This assumes that a single sqlnet.ora file, in the default location, is in use. Please
see the supplemental file "Non-default sqlnet.ora configurations.pdf" for how to find
multiple and/or differently located sqlnet.ora files.)

## 1.125 O121-N2-008601 The DBMS must allocate audit record storage capacity in accordance with organization-defined audit record storage requirements. (Manual)

Level: CAT II

Allocate sufficient audit file/table space to support peak demand.
Ensure that audit tables are in their own tablespaces and that the tablespaces have
enough room for the volume of log data that will be produced.

## 1.126 O121-OS-004600 Use of the DBMS software installation account must be restricted. (Manual)

Level: CAT I

Restrict interactive use of the DBMS software installation account to DBMS software
installation, upgrade, and maintenance actions only.
If possible, disable installation accounts when authorized actions are not being
performed. Otherwise, disable the use of the account(s) for interactive activity.

## 1.127 O121-OS-010700 Database software, applications, and configuration files must be monitored to discover unauthorized changes. (Manual)

Level: CAT II

Implement procedures to monitor for unauthorized changes to DBMS software libraries,
related software application libraries, and configuration files. If a third-party automated
tool is not employed, an automated job that reports file information on the directories
and files of interest and compares them to the baseline report for the same will meet the
requirement.
File hashes or checksums should be used for comparisons since file dates may be
manipulated by malicious users.

## 1.128 O121-OS-010710 Logic modules within the database (to include packages, procedures, functions and triggers) must be monitored to discover unauthorized changes. (Manual)

Level: CAT II

Implement procedures to monitor for unauthorized changes to database logic modules.
If a third-party automated tool is not employed, an automated job that reports on the
objects of interest and compares them to the baseline report for the same will meet the
requirement.

## 1.129 O121-OS-011200 The OS must limit privileges to change the DBMS software resident within software libraries (including privileged programs). (Manual)

Level: CAT II

Restrict access to the DBMS software libraries to accounts that require access based
on job function.

## 1.130 O121-P2-008100 Oracle Database must off-load audit data to a separate log management facility; this must be continuous and in near-real-time for systems with a network connection to the storage facility, and weekly or more often for stand-alone systems. (Manual)

Level: CAT II

Configure the DBMS or deploy and configure software tools to transfer audit records to
a centralized log management system, continuously and in near-real-time where a
continuous network connection to the log management system exists, or at least weekly
in the absence of such a connection.
For more information on auditing, refer to the following documents:
https://docs.oracle.com/database/121/DBSEG/auditing.htm#DBSEG1024

## 1.131 O121-P2-010800 The DBMS software installation account must be restricted to authorized users. (Manual)

Level: CAT I

Develop, document, and implement procedures to restrict use of the DBMS software
installation account.

## 1.132 O121-P2-010900 Database software directories, including DBMS configuration files, must be stored in dedicated directories, or DASD pools, separate from the host OS and other applications. (Manual)

Level: CAT II

Install all applications on directories, or pools, separate from the DBMS software library
directory. Re-locate any directories or re-install other application software that currently
shares the DBMS software library directory to separate directories.
For mainframe-based databases, locate database software and configuration files in
separate DASD pools from other mainframe applications.

## 1.133 O121-P2-012800 The DBMS must uniquely identify and authenticate organizational users (or processes acting on behalf of organizational users). (Manual)

Level: CAT II

Configure DBMS, OS and/or enterprise-level authentication/access mechanism to
uniquely identify and authenticate all organizational users who log on to the system.
Ensure that each user has a separate account from all other users.

## 1.134 O121-P2-015800 The DBMS must uniquely identify and authenticate non-organizational users (or processes acting on behalf of non-organizational users). (Manual)

Level: CAT II

Configure DBMS settings to uniquely identify and authenticate all non-organizational
users who log onto the system.

## 1.135 O121-P2-017300 The DBMS must separate user functionality (including user interface services) from database management functionality. (Manual)

Level: CAT II

Configure DBMS settings to separate database administration and general user
functionality. Provide those who have both administrative and general-user
responsibilities with separate accounts for these separate functions.

## 1.136 O121-P3-006200 The DBMS must protect against an individual who uses a shared account falsely denying having performed a particular action. (Manual)

Level: CAT III

Use accounts assigned to individual users where feasible. Configure DBMS to provide
individual accountability at the DBMS level, and in audit logs, for actions performed
under a shared database account.
Modify applications and data tables that are not capturing individual user identity to do
so.
Create and enforce the use of individual user IDs for logging on to Oracle tools and
third-party products.
If Oracle auditing is not already enabled, enable it.
If Standard Auditing is used:
If Oracle (or third-party) auditing is not already enabled, enable it. For Oracle auditing,
use this query:
ALTER SYSTEM SET AUDIT_TRAIL= SCOPE=SPFILE;
Audit trail type can be 'OS', 'DB', 'DB,EXTENDED', 'XML' or 'XML,EXTENDED'.
After executing this statement, it may be necessary to shut down and restart the Oracle
database.
If Unified Auditing is used:
Link the oracle binary with uniaud_on, and then restart the database. Oracle Database
Upgrade Guide describes how to enable unified auditing.
For more information on the configuration of auditing, refer to the following documents:
"Auditing Database Activity" in the Oracle Database 2 Day + Security Guide:
http://docs.oracle.com/database/121/TDPSG/tdpsg_auditing.htm#TDPSG50000
"Monitoring Database Activity with Auditing" in the Oracle Database Security Guide:
http://docs.oracle.com/database/121/DBSEG/part_6.htm#CCHEHCGI
"DBMS_AUDIT_MGMT" in the Oracle Database PL/SQL Packages and Types
Reference:
http://docs.oracle.com/database/121/ARPLS/d_audit_mgmt.htm#ARPLS241
Oracle Database Upgrade Guide:
http://docs.oracle.com/database/121/UPGRD/afterup.htm#UPGRD52810
If the site-specific audit requirements are not covered by the default audit options,
deploy and configure Fine-Grained Auditing. For details, refer to Oracle documentation
at the locations above.
If this level of auditing does not meet site-specific requirements, consider deploying the
Oracle Audit Vault. The Audit Vault is a highly configurable option from Oracle made
specifically for performing the audit functions. It has reporting capabilities as well as
user-defined rules that provide additional flexibility for complex auditing requirements.
