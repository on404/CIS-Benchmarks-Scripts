# Remediation steps - CIS IBM Db2 13 for z OS Benchmark v1.0.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1.1 Ensure that Db2 system data sets are protected (Manual)

Level: L1

1. Create a protection profile for each of the data set in the list above.
2. Specify UACC(NONE) or no ID(*) to prevent universal access.
3. Permit READ, ALTER, CONTROL access based on roles and responsibilities
and conform to least access needed.
For example, issue the following RACF commands to create generic profiles for active
log data sets and assign access control to Db2 started tasks.

```text
ADDSD  'DSNC000.LOGCOPY*' UACC(NONE)
PERMIT 'DSNC000.LOGCOPY*' ID(SYSDSP) ACCESS(ALTER)
```

## 1.1.2 Ensure that Db2 USS file system is protected (Manual)

Level: L1

Issue the chmod command to change the access permission as needed.

## 1.1.3 Secure installation process (Manual)

Level: L1

1. Edit the DSNTIJUZ job and modify the values for the SYSTEM OPERATOR 1 or
SYSTEM OPERATOR 2 subsystem parameter as needed.
2. Submit DSNTIJUZ to assemble the subsystem parameter.
3. Issue the -SET SYSPARM command or stop and restart Db2 for the change to take
effect.

## 1.2.1 Ensure that RACF changes are accepted immediately (Manual)

Level: L1

1. Edit the DSNTIJUZ job and set the DSN6SPRM.AUTHEXIT_CACHEREFRESH parameter
to ALL.
2. Submit DSNTIJUZ to assemble the subsystem parameter.
3. Stop and restart Db2 for the change to take effect.

## 1.2.2 Ensure that authorization is enabled (Manual)

Level: L1

1. Edit the DSNTIJUZ job and set the DSN6SPRM.AUTH parameter to YES.
2. Submit DSNTIJUZ to assemble the subsystem parameter.
3. Issue the -SET SYSPARM command or stop and restart Db2 to activate the change.

## 1.2.3 Ensure that the default authorization IDs are changed from the installation defined (Manual)

Level: L1

1. Edit the DSNTIJUZ job and set the default values for SYSTEM ADMIN 1, SYSTEM
ADMIN 2, SYSTEM OPERATOR 1, SYSTEM OPERATOR 2, SECURITY ADMIN 1, SECURITY
ADMIN 2, and UNKNOWN AUTHID subsystem parameters.
2. Submit DSNTIJUZ to assemble the subsystem parameters.
3. Issue the -SET SYSPARM command or stop and restart Db2 to activate the
changes.

## 1.2.4 Ensure that generic error codes are returned for remote security errors (Manual)

Level: L1

1. Edit the DSNTIJUZ job and set the DSN6SYSP.EXTSEC parameter to NO.
2. Submit DSNTIJUZ to assemble the subsystem parameter.
3. Issue the -SET SYSPARM command or stop and restart Db2 to activate the change.

## 1.2.5 Separate security administration from system administration (Manual)

Level: L1

1. Ensure that the current SQLID is one of the authorization IDs of the process for
applications that use SYSADM authority to set current SQLID.
2. Ensure that the binder has BINDAGENT privilege from the owner for the bind
and rebind processes that use SYSADM, SYSCTRL, or system DBADM authority
to specify the OWNER keyword.
3. Edit the DSNTIJUZ job and set the DSN6SPRM.SEPARATE_SECURITY parameter to
YES.
4. Submit DSNTIJUZ to assemble the subsystem parameter.
5. Either issue the -SET SYSPARM command or stop and restart Db2 to activate the
changes.

## 2.1.1 Ensure subsystem access is protected (Manual)

Level: L1

Permit users access to the corresponding profile for subsystem access based on the
rules of your organization.

## 2.1.2 Ensure secure authentication is enabled for remote access (Manual)

Level: L1

1. Configure your remote systems and clients to use secure credentials.
2. Turn on IFCID 365 trace to audit authentication information for remote
connections.
3. Edit the DSNTIJUZ job and set DSN6FAC.TCPALVER=SERVER_ENCRYPT.
4. Submit DSNTIJUZ to assemble the zparm.
5. Issue the -SET SYSPARM command or stop and restart Db2 for the change to take
effect.

## 2.1.3 Secure access by using Multi-Factor Authentication (MFA) (Manual)

Level: L1

1. Follow the instructions in IBM Z Multi-Factor Authentication Installation and
Customization to install and customize MFA.
2. For user IDs that are provisioned for MFA, provide MFA login instructions.

## 2.1.4 Secure all remote connections by using SSL (Manual)

Level: L1

Update the port values by using either the DSNJ003 utility (DDF statement) or the MODIFY
DDF command.

## 2.1.5 Secure remote connections by using TCP/IP Network Access control with the RACF SERVAUTH class (Manual)

Level: L1

1. Configure the TCP/IP network access control by using the NETACCESS statement
in your TCP/IP profile.
2. Permit users access to the corresponding profile for the TCP network security
zone access in the RACF SERVAUTH class based on the rules of your
organization.

## 2.1.6 Secure connections by using trusted contexts (Manual)

Level: L1

Create and enable trusted contexts based on the rules of your organization.

## 2.1.7 Secure object ownership by using Db2 roles (Manual)

Level: L1

1. Create roles and trusted contexts and assign roles as object owners based on
the rules of your organization.
2. Issue the SQL TRANSFER OWNERSHIP statement to transfer the ownership of
existing database and system objects to roles.

## 2.1.8 Secure application access by using package controls (Manual)

Level: L1

Issue the BIND PACKAGE / BIND PLAN / REBIND PACKAGE / REBIND PLAN command with the
ENABLE and DISABLE option to specify an approved connection type based on the
rules of your organization.

## 2.1.9 Ensure that grant authorization IDs are defined in RACF (Manual)

Level: L1

Issue the RACF ADDUSER and ADDGROUP commands to define the authorization IDs in
RACF.

## 2.2.1 Ensure that access to the catalog tables in the communications database (CDB) is restricted (Manual)

Level: L1

For Db2 internal security users:
Issue the SQL REVOKE statement to revoke access from PUBLIC.
For external security users:
 Issue the RACF RALTER command to update the profiles and change the UACC
setting to NONE.
 Issue the RACF PERMIT command to remove the ID(*) and specify users or
groups.

## 2.2.2 Ensure that access to SYSIBM.SYSAUDITPOLICIES is restricted (Manual)

Level: L1

For Db2 internal security users:
Issue the following SQL statement to revoke access from PUBLIC:

```text
REVOKE ALL ON SYSIBM.SYSAUDITPOLICIES FROM PUBLIC;
```

For external security users:
 Issue the RACF RALTER command to update the profile and change the UACC
setting to NONE.
 Issue the RACF PERMIT command to remove the ID(*) and specify users or
groups.

## 2.2.3 Ensure that access to SYSIBM.SYSCOLAUTH is restricted (Manual)

Level: L1

For Db2 internal security users:
Issue the following SQL statement to revoke access from PUBLIC:

```text
REVOKE ALL ON SYSIBM.SYSCOLAUTH FROM PUBLIC;
```

For external security users:
 Issue the RACF RALTER command to update the profile and change the UACC
setting to NONE.
 Issue the RACF PERMIT command to remove the ID(*) and specify users or
groups.

## 2.2.4 Ensure that access to SYSIBM.SYSCOLUMNS is restricted (Manual)

Level: L1

For Db2 internal security users:
Issue the following SQL statement to revoke access from PUBLIC:

```text
REVOKE ALL ON SYSIBM.SYSCOLUMNS FROM PUBLIC;
```

For external security users:
 Issue the RACF RALTER command to update the profile and change the UACC
setting to NONE.
 Issue the RACF PERMIT command to remove the ID(*) and specify users or
groups.

## 2.2.5 Ensure that access to trusted context tables is restricted (Manual)

Level: L1

For Db2 internal security users:
Issue the SQL REVOKE statement to revoke access from PUBLIC.
For external security users:
 Issue the RACF RALTER command to update the profiles and change the UACC
setting to NONE.
 Issue the RACF PERMIT command to remove the ID(*) and specify users or
groups.

## 2.2.6 Ensure that access to SYSIBM.SYSCONTROLS is restricted (Manual)

Level: L1

For Db2 internal security users:
Issue the following SQL statement to revoke access from PUBLIC:

```text
REVOKE ALL ON SYSIBM.SYSCONTROLS FROM PUBLIC;
```

For external security users:
 Issue the RACF RALTER command to update the profile and change the UACC
setting to NONE.
 Issue the RACF PERMIT command to remove the ID(*) and specify users or
groups.

## 2.2.7 Ensure that access to SYSIBM.SYSDATABASE is restricted (Manual)

Level: L1

For Db2 internal security users:
Issue the following SQL statement to revoke access from PUBLIC:

```text
REVOKE ALL ON SYSIBM.SYSDATABASE FROM PUBLIC;
```

For external security users:
 Issue the RACF RALTER command to update the profile and change the UACC
setting to NONE.
 Issue the RACF PERMIT command to remove the ID(*) and specify users or
groups.

## 2.2.8 Ensure that access to SYSIBM.SYSDBAUTH is restricted (Manual)

Level: L1

For Db2 internal security users:
Issue the following SQL statement to revoke access from PUBLIC:

```text
REVOKE ALL ON SYSIBM.SYSDBAUTH FROM PUBLIC;
```

For external security users:
 Issue the RACF RALTER command to update the profile and change the UACC
setting to NONE.
 Issue the RACF PERMIT command to remove the ID(*) and specify users or
groups.

## 2.2.9 Ensure that access to dynamic query-related tables is restricted (Manual)

Level: L1

For Db2 internal security users:
Issue the SQL REVOKE statement to revoke access from PUBLIC.
For external security users:
 Issue the RACF RALTER command to update the profiles and change the UACC
setting to NONE.
 Issue the RACF PERMIT command to remove the ID(*) and specify users or
groups.

## 2.2.10 Ensure that access to SYSIBM.SYSINDEXES is restricted (Manual)

Level: L1

For Db2 internal security users:
Issue the following SQL statement to revoke access from PUBLIC:

```text
REVOKE ALL ON SYSIBM.SYSINDEXES FROM PUBLIC;
```

For external security users:
 Issue the RACF RALTER command to update the profile and change the UACC
setting to NONE.
 Issue the RACF PERMIT command to remove the ID(*) and specify users or
groups.

## 2.2.11 Ensure that access to SYSIBM.SYSOBJROLEDEP is restricted (Manual)

Level: L1

For Db2 internal security users:
Issue the following SQL statement to revoke access from PUBLIC:

```text
REVOKE ALL ON SYSIBM.SYSOBJROLEDEP FROM PUBLIC;
```

For external security users:
 Issue the RACF RALTER command to update the profile and change the UACC
setting to NONE.
 Issue the RACF PERMIT command to remove the ID(*) and specify users or
groups.

## 2.2.12 Ensure that access to package-related tables is restricted (Manual)

Level: L1

For Db2 internal security users:
Issue the SQL REVOKE statement to revoke access from PUBLIC:
For external security users:
 Issue the RACF RALTER command to update the profiles and change the UACC
setting to NONE.
 Issue the RACF PERMIT command to remove the ID(*) and specify users or
groups.

## 2.2.13 Ensure that access to SYSIBM.SYSPACKAUTH is restricted (Manual)

Level: L1

For Db2 internal security users:
Issue the following SQL statement to revoke access from PUBLIC:

```text
REVOKE ALL ON SYSIBM.SYSPACKAUTH FROM PUBLIC;
```

For external security users:
 Issue the RACF RALTER command to update the profile and change the UACC
setting to NONE.
 Issue the RACF PERMIT command to remove the ID(*) and specify users or
groups.

## 2.2.14 Ensure that access to SYSIBM.SYSPARMS is restricted (Manual)

Level: L1

For Db2 internal security users:
Issue the following SQL statement to revoke access from PUBLIC:

```text
REVOKE ALL ON SYSIBM.SYSPARMS FROM PUBLIC;
```

For external security users:
 Issue the RACF RALTER command to update the profile and change the UACC
setting to NONE.
 Issue the RACF PERMIT command to remove the ID(*) and specify users or
groups.

## 2.2.15 Ensure that access to SYSIBM.SYSPLAN is restricted (Manual)

Level: L1

For Db2 internal security users:
Issue the following SQL statement to revoke access from PUBLIC:

```text
REVOKE ALL ON SYSIBM.SYSPLAN FROM PUBLIC;
```

For external security users:
 Issue the RACF RALTER command to update the profile and change the UACC
setting to NONE.
 Issue the RACF PERMIT command to remove the ID(*) and specify users or
groups.

## 2.2.16 Ensure that access to SYSIBM.SYSPLANAUTH is restricted (Manual)

Level: L1

For Db2 internal security users:
Issue the following SQL statement to revoke access from PUBLIC:

```text
REVOKE ALL ON SYSIBM.SYSPLANAUTH FROM PUBLIC;
```

For external security users:
 Issue the RACF RALTER command to update the profile and change the UACC
setting to NONE.
 Issue the RACF PERMIT command to remove the ID(*) and specify users or
groups.

## 2.2.17 Ensure that access to SYSIBM.SYSQUERY is restricted (Manual)

Level: L1

For Db2 internal security users:
Issue the following SQL statement to revoke access from PUBLIC:

```text
REVOKE ALL ON SYSIBM.SYSQUERY FROM PUBLIC;
```

For external security users:
 Issue the RACF RALTER command to update the profile and change the UACC
setting to NONE.
 Issue the RACF PERMIT command to remove the ID(*) and specify users or
groups.

## 2.2.18 Ensure that access to SYSIBM.SYSRESAUTH is restricted (Manual)

Level: L1

For Db2 internal security users:
Issue the following SQL statement to revoke access from PUBLIC:

```text
REVOKE ALL ON SYSIBM.SYSRESAUTH FROM PUBLIC;
```

For external security users:
 Issue the RACF RALTER command to update the profile and change the UACC
setting to NONE.
 Issue the RACF PERMIT command to remove the ID(*) and specify users or
groups.

## 2.2.19 Ensure that access to SYSIBM.SYSROLES is restricted (Manual)

Level: L1

For Db2 internal security users:
Issue the following SQL statement to revoke access from PUBLIC:

```text
REVOKE ALL ON SYSIBM.SYSROLES FROM PUBLIC;
```

For external security users:
 Issue the RACF RALTER command to update the profile and change the UACC
setting to NONE.
 Issue the RACF PERMIT command to remove the ID(*) and specify users or
groups.

## 2.2.20 Ensure that access to SYSIBM.SYSROUTINEAUTH is restricted (Manual)

Level: L1

For Db2 internal security users:
Issue the following SQL statement to revoke access from PUBLIC:

```text
REVOKE ALL ON SYSIBM.SYSROUTINEAUTH FROM PUBLIC;
```

For external security users:
 Issue the RACF RALTER command to update the profile and change the UACC
setting to NONE.
 Issue the RACF PERMIT command to remove the ID(*) and specify users or
groups.

## 2.2.21 Ensure that access to SYSIBM.SYSROUTINES is restricted (Manual)

Level: L1

For Db2 internal security users:
Issue the following SQL statement to revoke access from PUBLIC:

```text
REVOKE ALL ON SYSIBM.SYSROUTINES FROM PUBLIC;
```

For external security users:
 Issue the RACF RALTER command to update the profile and change the UACC
setting to NONE.
 Issue the RACF PERMIT command to remove the ID(*) and specify users or
groups.

## 2.2.22 Ensure that access to SYSIBM.SYSROUTINESTEXT is restricted (Manual)

Level: L1

For Db2 internal security users:
Issue the following SQL statement to revoke access from PUBLIC:

```text
REVOKE ALL ON SYSIBM.SYSROUTINESTEXT FROM PUBLIC;
```

For external security users:
 Issue the RACF RALTER command to update the profile and change the UACC
setting to NONE.
 Issue the RACF PERMIT command to remove the ID(*) and specify users or
groups.

## 2.2.23 Ensure that access to SYSIBM.SYSSCHEMAAUTH is restricted (Manual)

Level: L1

For Db2 internal security users:
Issue the following SQL statement to revoke access from PUBLIC:

```text
REVOKE ALL ON SYSIBM.SYSSCHEMAAUTH FROM PUBLIC;
```

For external security users:
 Issue the RACF RALTER command to update the profile and change the UACC
setting to NONE.
 Issue the RACF PERMIT command to remove the ID(*) and specify users or
groups.

## 2.2.24 Ensure that access to SYSIBM.SYSSEQUENCEAUTH is restricted (Manual)

Level: L1

For Db2 internal security users:
Issue the following SQL statement to revoke access from PUBLIC:

```text
REVOKE ALL ON SYSIBM.SYSSEQUENCEAUTH FROM PUBLIC;
```

For external security users:
 Issue the RACF RALTER command to update the profile and change the UACC
setting to NONE.
 Issue the RACF PERMIT command to remove the ID(*) and specify users or
groups.

## 2.2.25 Ensure that access to SYSIBM.SYSSEQUENCES is restricted (Manual)

Level: L1

For Db2 internal security users:
Issue the following SQL statement to revoke access from PUBLIC:

```text
REVOKE ALL ON SYSIBM.SYSSEQUENCES FROM PUBLIC;
```

For external security users:
 Issue the RACF RALTER command to update the profile and change the UACC
setting to NONE.
 Issue the RACF PERMIT command to remove the ID(*) and specify users or
groups.

## 2.2.26 Ensure that access to SYSIBM.SYSSTMT is restricted (Manual)

Level: L1

For Db2 internal security users:
Issue the following SQL statement to revoke access from PUBLIC:

```text
REVOKE ALL ON SYSIBM.SYSSTMT FROM PUBLIC;
```

For external security users:
 Issue the RACF RALTER command to update the profile and change the UACC
setting to NONE.
 Issue the RACF PERMIT command to remove the ID(*) and specify users or
groups.

## 2.2.27 Ensure that access to SYSIBM.SYSSTOGROUP is restricted (Manual)

Level: L1

For Db2 internal security users:
Issue the following SQL statement to revoke access from PUBLIC:

```text
REVOKE ALL ON SYSIBM.SYSSTOGROUP FROM PUBLIC;
```

For external security users:
 Issue the RACF RALTER command to update the profile and change the UACC
setting to NONE.
 Issue the RACF PERMIT command to remove the ID(*) and specify users or
groups.

## 2.2.28 Ensure that access to SYSIBM.SYSTABAUTH is restricted (Manual)

Level: L1

For Db2 internal security users:
Issue the following SQL statement to revoke access from PUBLIC:

```text
REVOKE ALL ON SYSIBM.SYSTABAUTH FROM PUBLIC;
```

For external security users:
 Issue the RACF RALTER command to update the profile and change the UACC
setting to NONE.
 Issue the RACF PERMIT command to remove the ID(*) and specify users or
groups.

## 2.2.29 Ensure that access to SYSIBM.SYSTABLES is restricted (Manual)

Level: L1

For Db2 internal security users:
Issue the following SQL statement to revoke access from PUBLIC:

```text
REVOKE ALL ON SYSIBM.SYSTABLES FROM PUBLIC;
```

For external security users:
 Issue the RACF RALTER command to update the profile and change the UACC
setting to NONE.
 Issue the RACF PERMIT command to remove the ID(*) and specify users or
groups.

## 2.2.30 Ensure that access to SYSIBM.SYSTABLESPACE is restricted (Manual)

Level: L1

For Db2 internal security users:
Issue the following SQL statement to revoke access from PUBLIC:

```text
REVOKE ALL ON SYSIBM.SYSTABLESPACE FROM PUBLIC;
```

For external security users:
 Issue the RACF RALTER command to update the profile and change the UACC
setting to NONE.
 Issue the RACF PERMIT command to remove the ID(*) and specify users or
groups.

## 2.2.31 Ensure that access to SYSIBM.SYSTRIGGERS is restricted (Manual)

Level: L1

For Db2 internal security users:
Issue the following SQL statement to revoke access from PUBLIC:

```text
REVOKE ALL ON SYSIBM.SYSTRIGGERS FROM PUBLIC;
```

For external security users:
 Issue the RACF RALTER command to update the profile and change the UACC
setting to NONE.
 Issue the RACF PERMIT command to remove the ID(*) and specify users or
groups.

## 2.2.32 Ensure that access to SYSIBM.SYSUSERAUTH is restricted (Manual)

Level: L1

For Db2 internal security users:
Issue the following SQL statement to revoke access from PUBLIC:

```text
REVOKE ALL ON SYSIBM.SYSUSERAUTH FROM PUBLIC;
```

For external security users:
 Issue the RACF RALTER command to update the profile and change the UACC
setting to NONE.
 Issue the RACF PERMIT command to remove the ID(*) and specify users or
groups.

## 2.2.33 Ensure that access to variable-related tables is restricted (Manual)

Level: L1

For Db2 internal security users:
Issue the SQL REVOKE statement to revoke access from PUBLIC:
For external security users:
 Issue the RACF RALTER command to update the profiles and change the UACC
setting to NONE.
 Issue the RACF PERMIT command to remove the ID(*) and specify users or
groups.

## 2.2.34 Ensure that access to SYSIBM.SYSVARIABLEAUTH is restricted (Manual)

Level: L1

For Db2 internal security users:
Issue the following SQL statement to revoke access from PUBLIC.

```text
REVOKE ALL ON SYSIBM.SYSVARIABLEAUTH FROM PUBLIC;
```

For external security users:
 Issue the RACF RALTER command to update the profile and change the UACC
setting to NONE.
 Issue the RACF PERMIT command to remove the ID(*) and specify users or
groups.

## 2.2.35 Ensure that access to SYSIBM.SYSVIEWS is restricted (Manual)

Level: L1

For Db2 internal security users:
Issue the following SQL statement to revoke access from PUBLIC:

```text
REVOKE ALL ON SYSIBM.SYSVIEWS FROM PUBLIC;
```

For external security users:
 Issue the RACF RALTER command to update the profile and change the UACC
setting to NONE.
 Issue the RACF PERMIT command to remove the ID(*) and specify users or
groups.

## 2.3.1 Ensure that access to the program authorization table is restricted (Manual)

Level: L1

For Db2 internal security users:
Issue the SQL REVOKE statement to revoke access from PUBLIC.
For external security users:
 Issue the RACF RALTER command to update the profile and change the UACC
setting to NONE.
 Issue the RACF PERMIT command to remove the ID(*) and specify users or
groups.

## 2.3.2 Ensure that access to the REST services definition table is restricted (Manual)

Level: L1

For Db2 internal security users:
Issue the SQL REVOKE statement to revoke access from PUBLIC.
For external security users:
 Issue the RACF RALTER command to update the profile and change the UACC
setting to NONE.
 Issue the RACF PERMIT command to remove the ID(*) and specify users or
groups.

## 2.3.3 Ensure that access to the query accelerator tables is restricted (Manual)

Level: L1

For Db2 internal security users:
Issue the SQL REVOKE statement to revoke access from PUBLIC.
For external security users:
 Issue the RACF RALTER command to update the profiles and change the UACC
setting to NONE.
 Issue the RACF PERMIT command to remove the ID(*) and specify users or
groups.

## 2.3.4 Ensure that access to profile tables is restricted (Manual)

Level: L1

For Db2 internal security users:
Issue the SQL REVOKE statement to revoke access from PUBLIC.
For external security users:
 Issue the RACF RALTER command to update the profiles and change the UACC
setting to NONE.
 Issue the RACF PERMIT command to remove the ID(*) and specify users or
groups.

## 2.3.5 Ensure that access to SQL Data Insights tables is restricted (Manual)

Level: L1

For Db2 internal security users:
Issue the SQL REVOKE statement to revoke access from PUBLIC.
For external security users:
 Issue the RACF RALTER command to update the profiles and change the UACC
setting to NONE.
 Issue the RACF PERMIT command to remove the ID(*) and specify users or
groups.

## 2.4.1 Secure SYSADM authority access (Manual)

Level: L1

For Db2 internal security users:
Issue the following SQL statement to revoke SYSADM authority from PUBLIC:

```text
REVOKE SYSADM FROM PUBLIC;
```

For external security users:
 Issue the RACF RALTER command to update the UACC setting to NONE.
 Issue the RACF PERMIT command to remove the ID(*) and specify users or
groups.

## 2.4.2 Secure SYSCTRL authority access (Manual)

Level: L1

For Db2 internal security users:
Issue the following SQL statement to revoke SYSCTRL access from PUBLIC:

```text
REVOKE SYSCTRL FROM PUBLIC;
```

For external security users:
 Issue the RACF RALTER command to update the UACC setting to NONE.
 Issue the RACF PERMIT command to remove the ID(*) and specify users or
groups.

## 2.4.3 Secure SYSOPR authority access (Manual)

Level: L1

For Db2 internal security users:
Issue the following SQL statement to revoke SYSOPR access from PUBLIC:

```text
REVOKE SYSOPR FROM PUBLIC;
```

For external security users:
 Issue the RACF RALTER command to update the UACC setting to NONE.
 Issue the RACF PERMIT command to remove the ID(*) and specify users or
groups.

## 2.4.4 Secure system DBADM authority access (Manual)

Level: L1

For Db2 internal security users:
Issue the SQL REVOKE statement to revoke system DBADM access from any
unauthorized ID or role.
For external security users:
 Issue the RACF RALTER command to update the UACC setting to NONE.
 Issue the RACF PERMIT command to remove the ID(*) and specify users or
groups.

## 2.4.5 Secure DATAACCESS authority access (Manual)

Level: L1

For Db2 internal security users:
Issue the SQL REVOKE statement to revoke DATAACCESS access from any
unauthorized ID or role.
For external security users:
 Issue the RACF RALTER command to update the UACC setting to NONE.
 Issue the RACF PERMIT command to remove the ID(*) and specify users or
groups.

## 2.4.6 Secure ACCESSCTRL authority access (Manual)

Level: L1

For Db2 internal security users:
Issue the SQL REVOKE statement to revoke ACCESSCTRL access from any
unauthorized ID or role.
For external security users:
 Issue the RACF RALTER command to update the UACC setting to NONE.
 Issue the RACF PERMIT command to remove the ID(*) and specify users or
groups.

## 2.4.7 Secure PACKADM authority access (Manual)

Level: L1

For Db2 internal security users:
Issue the following SQL statement to revoke PACKADM access from PUBLIC:

```text
REVOKE PACKADM FROM PUBLIC;
```

For external security users:
 Issue the RACF RALTER command to update the UACC setting to NONE.
 Issue the RACF PERMIT command to remove the ID(*) and specify users or
groups.

## 2.4.8 Secure SQLADM authority access (Manual)

Level: L1

For Db2 internal security users:
Issue the following SQL statement to revoke SQLADM access from PUBLIC:

```text
REVOKE SQLADM FROM PUBLIC;
```

For external security users:
 Issue the RACF RALTER command to update the UACC setting to NONE.
 Issue the RACF PERMIT command to remove the ID(*) and specify users or
groups.

## 2.4.9 Secure database DBADM authority access (Manual)

Level: L1

For Db2 internal security users:
Issue the following SQL statement to revoke DBADM access from PUBLIC:

```text
REVOKE DBADM FROM PUBLIC;
```

For external security users:
 Issue the RACF RALTER command to update the UACC setting to NONE.
 Issue the RACF PERMIT command to remove the ID(*) and specify users or
groups.

## 2.4.10 Secure database DBCTRL authority access (Manual)

Level: L1

For Db2 internal security users:
Issue the following SQL statement to revoke DBCTRL access from PUBLIC:

```text
REVOKE DBCTRL FROM PUBLIC;
```

For external security users:
 Issue the RACF RALTER command to update the UACC setting to NONE.
 Issue the RACF PERMIT command to remove the ID(*) and specify users or
groups.

## 2.4.11 Secure database DBMAINT authority access (Manual)

Level: L1

For Db2 internal security users:
Issue the following SQL statement to revoke DBMAINT access from PUBLIC:

```text
REVOKE DBMAINT FROM PUBLIC;
```

For external security users:
 Issue the RACF RALTER command to update the UACC setting to NONE.
 Issue the RACF PERMIT command to remove the ID(*) and specify users or
groups.

## 2.5.1 Ensure that data is encrypted at rest and in-flight (Manual)

Level: L1

Use the instructions in Encrypting data with z/OS data set encryption to encrypt the
various types of data sets.

## 2.5.2 Secure sensitive data in memory (Manual)

Level: L1

Use the ENCRYPT_DATAKEY and DECRYPT_DATAKEY_datatype built-in functions to encrypt
and decrypt the columns that contain sensitive data.

## 2.6.1 Secure row access using row permission (Manual)

Level: L1

Issue the SQL CREATE PERMISSION statement to create a row permission for row access
control according to your organization's policy. Issue the SQL ALTER TABLE statement
with the ACTIVATE ROW ACCESS CONTROL option to activate the row permissions.

## 2.6.2 Secure column values using column mask (Manual)

Level: L1

Issue the SQL CREATE MASK statement to create a column mask for column access
control according to your organization's policy. Issue the SQL ALTER TABLE statement
with the ACTIVATE COLUMN ACCESS CONTROL option to activate the column masks.

## 3.1.1 Ensure that audit tracing is enabled during Db2 start up (Manual)

Level: L1

1. Edit the DSNTIJUZ job and set the DSN6SYSP.AUDITST subsystem parameter to
the required list of classes. Submit DSNTIJUZ to assemble the subsystem
parameter. The specified list of classes will be automatically started during Db2
restart.
2. Define new audit policies or update existing audit policies to start automatically
during Db2 start up by specifying the DB2START column value of ‘Y’, ‘S’, or ‘T’.

## 3.1.2 Ensure that critical audit traces are always enabled (Manual)

Level: L1

According to your organization's policies, define new audit policies or update existing
audit policies to be defined as secure or tamper-proof by specifying the DB2START
column value of ‘S’, or ‘T’. For tamper-proof audit policies, perform additional steps in
RACF, as required.

## 3.1.3 Ensure that authorization failures are audited (Manual)

Level: L1

Enable IFCID140 trace either by issuing the START TRACE command or through the audit
policy CHECKING category.

## 3.1.4 Enable audit policies to audit installation system administrator and system operator access (Manual)

Level: L1

Enable AUDITPOLICIES with the SYSADMIN category to audit installation SYSADM and
installation SYSOPR authorities.

## 3.1.5 Enable auditing of system administrator access (Manual)

Level: L1

For Db2 internal security users:
Enable AUDITPOLICIES with the SYSADMIN category to audit SYSADM, SYSCTRL, and
SYSOPR authorities.
For external security users:
Specify AUDIT(ALL) for the Db2 administrator profiles in RACF and start SMF 80 trace.

## 3.1.6 Enable auditing of database administrator access (Manual)

Level: L1

For Db2 internal security users:
Enable AUDITPOLICIES with the DBADMIN category to audit system DBADM,
DATAACCESS, ACCESSCTRL, SECADM, database DBADM, DBCTRL, and
DBMAINT authorities.
For external security users:
Specify AUDIT(ALL) for the Db2 administrator profiles in RACF and start SMF 80 trace.
