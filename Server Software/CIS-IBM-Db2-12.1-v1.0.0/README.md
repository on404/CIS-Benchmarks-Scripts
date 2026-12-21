# CIS IBM Db2 12.1 Benchmark v1.0.0

Working files for the CIS IBM Db2 12.1 Benchmark v1.0.0.

## Files

| File | What it is |
| --- | --- |
| `CIS_IBM_Db2_12.1_Benchmark_v1.0.0.xlsx` | All 214 recommendations with their audit and remediation details |
| `CIS_IBM_Db2_12.1_Benchmark_v1.0.0.json` | The same recommendations as JSON |
| `l1_ibm_db2_12_1_v1.sh` | Shell script: 2 ready to run, 19 to review first |
| `l2_ibm_db2_12_1_v1.sh` | Shell script: 1 ready to run, 4 to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| L1 | 198 |
| L2+L1 | 16 |

## Requirements

- Run it on the computer where IBM Db2 12.1 is installed
- Bash and sudo rights

## Usage

Test on a virtual machine or take a backup first. Without `--apply` nothing is changed.

```bash
./l1_ibm_db2_12_1_v1.sh --show                 # list the settings and their commands
sudo ./l1_ibm_db2_12_1_v1.sh --apply           # run the ready settings
sudo ./l1_ibm_db2_12_1_v1.sh --apply --only ID # run one setting, also a review one
./l1_ibm_db2_12_1_v1.sh --check                 # audit: what passes and fails, nothing changed
sudo ./l1_ibm_db2_12_1_v1.sh --undo BACKUP --apply # undo a run from its backup folder
```

Each script holds only its own level, so for Level 2 run the Level 1 script as well.
`remediation.md` has the full steps, including those done in a console or a settings file.

`--apply` saves a copy of `/etc` first and prints the `--undo` command. `--check` tests the settings that have a check and lists the rest to check by hand. **Ready** settings run with `--apply`. **Review** settings need a decision or could lock you out, so they only run when you name them with `--only`.

## Review first (19)

| Number | Recommendation | Why |
| --- | --- | --- |
| 2.1 | Prevent Database Users from Logging into the Operating System (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited; the next step depends on what the command shows; a mistake can block sign-in or start-up |
| 3.1.2 | Secure Permissions for Default Database File Path (DFTDBPATH) (Automated) | it also needs file content or a setting that is not a command |
| 3.1.4 | Secure Permissions for All Diagnostic Logs (DIAGPATH) (Automated) | it also needs file content or a setting that is not a command |
| 3.1.5 | Secure Permissions for Alternate Diagnostic Log Path (ALT_DIAGPATH) (Automated) | it also needs file content or a setting that is not a command |
| 3.1.8 | Secure the Java Development Kit Installation Path (JDK_PATH) (Automated) | it also needs file content or a setting that is not a command |
| 3.1.9 | Secure the Python Runtime Path (PYTHON_PATH) (Automated) | it also needs file content or a setting that is not a command |
| 3.1.10 | Secure the R Runtime Path (R_PATH) (Automated) | it also needs file content or a setting that is not a command |
| 3.1.11 | Secure the Communication Buffer Exit Library (COMM_EXIT_LIST) (Automated) | it has a placeholder to fill in |
| 3.3.1 | Secure Db2 Runtime Library (Manual) | CIS marks it as Manual |
| 4.1.4 | Secure Permissions for the Primary Archive Log Location (LOGARCHMETH1) (Automated) | it also needs file content or a setting that is not a command |
| 4.1.5 | Secure Permissions for the Secondary Archive Log Location (LOGARCHMETH2) (Automated) | it also needs file content or a setting that is not a command |
| 4.1.6 | Secure Permissions for the Tertiary Archive Log Location (FAILARCHPATH) (Automated) | it also needs file content or a setting that is not a command |
| 4.1.7 | Secure Permissions for the Log Mirror Location (MIRRORLOGPATH) (Automated) | it also needs file content or a setting that is not a command |
| 4.1.8 | Secure Permissions for the Log Overflow Location (OVERFLOWLOGPATH) (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command |
| 5.6 | Secure Permissions for All Authentication Plugins (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 8.2.4 | Secure the Stash File (Manual) | CIS marks it as Manual |
| 8.2.6 | Create a Strong Password (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; it has a placeholder to fill in |
| 8.2.9 | Rotate the Master Key (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; it also needs file content or a setting that is not a command |
| 8.2.10 | Turn Off ALLOW_KEY_INSERT_WITHOUT_KEYSTORE_BACKUP (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it uses an example user name |

## Not in the scripts (193)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.1.1 | Install Available Updates (Manual) | the benchmark gives no command |
| 3.1.1 | Require Explicit Authorization for Cataloging (CATALOG_NOAUTH) (Automated) | the benchmark gives no command |
| 3.1.3 | Set Diagnostic Logging to Capture Errors and Warnings (DIAGLEVEL) (Automated) | the benchmark gives no command |
| 3.1.6 | Set Maximum Connection Limits (MAX_CONNECTIONS and MAX_COORDAGENTS) (Automated) | the benchmark gives no command |
| 3.1.7 | Set Administrative Notification Level (NOTIFYLEVEL) (Automated) | the benchmark gives no command |
| 3.2.1 | Specify Secure Remote Shell Command (DB2RSHCMD) (Automated) | the benchmark gives no command |
| 3.2.2 | Turn Off Remote Command Legacy Mode (DB2RCMD_LEGACY_MODE) (Automated) | the benchmark gives no command |
| 3.2.3 | Disable Grants During Restore (DB2_RESTORE_GRANT_ADMIN_AUTHORITIES) (Automated) | the benchmark gives no command |
| 3.2.4 | Enable Extended Security (DB2_EXTSECURITY) (Automated) | the benchmark gives no command |
| 3.2.5 | Limit OS Privileges of Fenced Mode Process (DB2_LIMIT_FENCED_GROUP) (Automated) | the benchmark gives no command |
| 3.3.2 | Secure the Database Container Directory (Manual) | the benchmark gives no command |
| 3.3.3 | Set umask Value in the Db2 Instance Owner’s .profile (Automated) | the benchmark gives no command |
| 4.1.1 | Creating the Database Without PUBLIC Grants (RESTRICTIVE) (Automated) | the benchmark gives no command |
| 4.1.2 | Set Failed Archive Retry Delay (ARCHRETRYDELAY) (Automated) | the benchmark gives no command |
| 4.1.3 | Auto-restart After Abnormal Termination (AUTORESTART) (Automated) | the benchmark gives no command |
| 4.1.9 | Establish Retention Set Size for Backups (NUM_DB_BACKUPS) (Manual) | the benchmark gives no command |
| 4.1.10 | Set Archive Log Failover Retry Limit (NUMARCHRETRY) (Automated) | the benchmark gives no command |
| 4.1.11 | Set Maximum Number of Applications (MAXAPPLS) (Automated) | the benchmark gives no command |
| 4.1.12 | Ensure a Secure Connect Procedure is Used (CONNECT_PROC) (Manual) | the benchmark gives no command |
| 4.1.13 | Specify a Secure Location for External Tables (EXTBL_LOCATION) (Manual) | the benchmark gives no command |
| 4.2.1 | Restrict Access to SYSCAT.AUDITPOLICIES (Automated) | the benchmark gives no command |
| 4.2.2 | Restrict Access to SYSCAT.AUDITUSE (Automated) | the benchmark gives no command |
| 4.2.3 | Restrict Access to SYSCAT.COLAUTH (Automated) | the benchmark gives no command |
| 4.2.4 | Restrict Access to SYSCAT.COLDIST (Automated) | the benchmark gives no command |
| 4.2.5 | Restrict Access to SYSCAT.COLGROUPDIST (Automated) | the benchmark gives no command |
| 4.2.6 | Restrict Access to SYSCAT.COLUMNS (Automated) | the benchmark gives no command |
| 4.2.7 | Restrict Access to SYSCAT.CONTEXTATTRIBUTES (Automated) | the benchmark gives no command |
| 4.2.8 | Restrict Access to SYSCAT.CONTEXTS (Automated) | the benchmark gives no command |
| 4.2.9 | Restrict Access to SYSCAT.CONTROLDEP (Automated) | the benchmark gives no command |
| 4.2.10 | Restrict Access to SYSCAT.CONTROLS (Automated) | the benchmark gives no command |
| 4.2.11 | Restrict Access to SYSCAT.DBAUTH (Automated) | the benchmark gives no command |
| 4.2.12 | Restrict Access to SYSCAT.EVENTS (Automated) | the benchmark gives no command |
| 4.2.13 | Restrict Access to SYSCAT.EVENTTABLES (Automated) | the benchmark gives no command |
| 4.2.14 | Restrict Access to SYSCAT.EXTERNALTABLEOPTIONS (Automated) | the benchmark gives no command |
| 4.2.15 | Restrict Access to SYSCAT.INDEXAUTH (Automated) | the benchmark gives no command |
| 4.2.16 | Restrict Access to SYSCAT.MODULEAUTH (Automated) | the benchmark gives no command |
| 4.2.17 | Restrict Access to SYSCAT.PACKAGEAUTH (Automated) | the benchmark gives no command |
| 4.2.18 | Restrict Access to SYSCAT.PACKAGES (Automated) | the benchmark gives no command |
| 4.2.19 | Restrict Access to SYSCAT.PASSTHRUAUTH (Automated) | the benchmark gives no command |
| 4.2.20 | Restrict Access to SYSCAT.ROLEAUTH (Automated) | the benchmark gives no command |
| 4.2.21 | Restrict Access to SYSCAT.ROLES (Automated) | the benchmark gives no command |
| 4.2.22 | Restrict Access to SYSCAT.ROUTINEAUTH (Automated) | the benchmark gives no command |
| 4.2.23 | Restrict Access to SYSCAT.ROUTINES (Automated) | the benchmark gives no command |
| 4.2.24 | Restrict Access to SYSCAT.SECURITYLABELACCESS (Automated) | the benchmark gives no command |
| 4.2.25 | Restrict Access to SYSCAT.SECURITYLABELCOMPONENTELEMENTS (Automated) | the benchmark gives no command |
| 4.2.26 | Restrict Access to SYSCAT.SECURITYLABELCOMPONENTS (Automated) | the benchmark gives no command |
| 4.2.27 | Restrict Access to SYSCAT.SECURITYLABELS (Automated) | the benchmark gives no command |
| 4.2.28 | Restrict Access to SYSCAT.SECURITYPOLICIES (Automated) | the benchmark gives no command |
| 4.2.29 | Restrict Access to SYSCAT.SECURITYPOLICYCOMPONENTRULES (Automated) | the benchmark gives no command |
| 4.2.30 | Restrict Access to SYSCAT.SECURITYPOLICYEXEMPTIONS (Automated) | the benchmark gives no command |
| 4.2.31 | Restrict Access to SYSCAT.SERVEROPTIONS (Automated) | the benchmark gives no command |
| 4.2.32 | Restrict Access to SYSCAT.SCHEMAAUTH (Automated) | the benchmark gives no command |
| 4.2.33 | Restrict Access to SYSCAT.SCHEMATA (Automated) | the benchmark gives no command |
| 4.2.34 | Restrict Access to SYSCAT.SEQUENCEAUTH (Automated) | the benchmark gives no command |
| 4.2.35 | Restrict Access to SYSCAT.STATEMENTS (Automated) | the benchmark gives no command |
| 4.2.36 | Restrict Access to SYSCAT.STATEMENTTEXTS (Automated) | the benchmark gives no command |
| 4.2.37 | Restrict Access to SYSCAT.SURROGATEAUTHIDS (Automated) | the benchmark gives no command |
| 4.2.38 | Restrict Access to SYSCAT.TABAUTH (Automated) | the benchmark gives no command |
| 4.2.39 | Restrict Access to SYSCAT.TBSPACEAUTH (Automated) | the benchmark gives no command |
| 4.2.40 | Restrict Access to SYSCAT.USEROPTIONS (Automated) | the benchmark gives no command |
| 4.2.41 | Restrict Access to SYSCAT.VARIABLEAUTH (Automated) | the benchmark gives no command |
| 4.2.42 | Restrict Access to SYSCAT.VARIABLES (Automated) | the benchmark gives no command |
| 4.2.43 | Restrict Access to SYSCAT.WORKLOADAUTH (Automated) | the benchmark gives no command |
| 4.2.44 | Restrict Access to SYSCAT.WRAPOPTIONS (Automated) | the benchmark gives no command |
| 4.2.45 | Restrict Access to SYSCAT.XSROBJECTAUTH (Automated) | the benchmark gives no command |
| 4.2.46 | Restrict Access to SYSSTAT.COLDIST (Automated) | the benchmark gives no command |
| 4.2.47 | Restrict Access to SYSSTAT.COLGROUPDIST (Automated) | the benchmark gives no command |
| 4.2.48 | Restrict Access to SYSSTAT.COLUMNS (Automated) | the benchmark gives no command |
| 4.2.49 | Restrict Access to SYSCAT.AUDITEXCEPTIONS (Manual) | the benchmark gives no command |
| 4.2.50 | Restrict Access to SYSCAT.BUFFERPOOLAUTH (Automated) | the benchmark gives no command |
| 4.3.1 | Restrict Access to SYSIBM.SYSAUDITPOLICIES (Automated) | the benchmark gives no command |
| 4.3.2 | Restrict Access to SYSIBM.SYSAUDITUSE (Automated) | the benchmark gives no command |
| 4.3.3 | Restrict Access to SYSIBM.SYSCOLAUTH (Automated) | the benchmark gives no command |
| 4.3.4 | Restrict Access to SYSIBM.SYSCOLDIST (Automated) | the benchmark gives no command |
| 4.3.5 | Restrict Access to SYSIBM.SYSCOLGROUPDIST (Automated) | the benchmark gives no command |
| 4.3.6 | Restrict Access to SYSIBM.SYSCOLUMNS (Automated) | the benchmark gives no command |
| 4.3.7 | Restrict Access to SYSIBM.SYSCONTEXTATTRIBUTES (Automated) | the benchmark gives no command |
| 4.3.8 | Restrict Access to SYSIBM.SYSCONTEXTS (Automated) | the benchmark gives no command |
| 4.3.9 | Restrict Access to SYSIBM.SYSDEPENDENCIES (Automated) | the benchmark gives no command |
| 4.3.10 | Restrict Access to SYSIBM.SYSCONTROLS (Automated) | the benchmark gives no command |
| 4.3.11 | Restrict Access to SYSIBM.SYSDBAUTH (Automated) | the benchmark gives no command |
| 4.3.12 | Restrict Access to SYSIBM.SYSEVENTS (Automated) | the benchmark gives no command |
| 4.3.13 | Restrict Access to SYSIBM.SYSEVENTTABLES (Automated) | the benchmark gives no command |
| 4.3.14 | Restrict Access to SYSIBM.SYSEXTTAB (Automated) | the benchmark gives no command |
| 4.3.15 | Restrict Access to SYSIBM.SYSINDEXAUTH (Automated) | the benchmark gives no command |
| 4.3.16 | Restrict Access to SYSIBM.SYSMODULEAUTH (Automated) | the benchmark gives no command |
| 4.3.17 | Restrict Access to SYSIBM.SYSPASSTHRUAUTH (Automated) | the benchmark gives no command |
| 4.3.18 | Restrict Access to SYSIBM.SYSPLANAUTH (Automated) | the benchmark gives no command |
| 4.3.19 | Restrict Access to SYSIBM.SYSPLAN (Automated) | the benchmark gives no command |
| 4.3.20 | Restrict Access to SYSIBM.SYSROLEAUTH (Automated) | the benchmark gives no command |
| 4.3.21 | Restrict Access to SYSIBM.SYSROLES (Automated) | the benchmark gives no command |
| 4.3.22 | Restrict Access to SYSIBM.SYSROUTINEAUTH (Automated) | the benchmark gives no command |
| 4.3.23 | Restrict Access to SYSIBM.SYSROUTINES (Automated) | the benchmark gives no command |
| 4.3.24 | Restrict Access to SYSIBM.ROUTINES_S (Automated) | the benchmark gives no command |
| 4.3.25 | Restrict Access to SYSIBM.SYSSCHEMAAUTH (Automated) | the benchmark gives no command |
| 4.3.26 | Restrict Access to SYSIBM.SYSSCHEMATA (Automated) | the benchmark gives no command |
| 4.3.27 | Restrict Access to SYSIBM.SYSSECURITYLABELACCESS (Automated) | the benchmark gives no command |
| 4.3.28 | Restrict Access to SYSIBM.SYSSECURITYLABELCOMPONENTELEMENTS (Automated) | the benchmark gives no command |
| 4.3.29 | Restrict Access to SYSIBM.SYSSECURITYLABELCOMPONENTS (Automated) | the benchmark gives no command |
| 4.3.30 | Restrict Access to SYSIBM.SYSSECURITYLABELS (Automated) | the benchmark gives no command |
| 4.3.31 | Restrict Access to SYSIBM.SYSSECURITYPOLICIES (Automated) | the benchmark gives no command |
| 4.3.32 | Restrict Access to SYSIBM.SYSSECURITYPOLICYCOMPONENTRULES (Automated) | the benchmark gives no command |
| 4.3.33 | Restrict Access to SYSIBM.SYSSECURITYPOLICYEXEMPTIONS (Automated) | the benchmark gives no command |
| 4.3.34 | Restrict Access to SYSIBM.SYSSERVEROPTIONS (Automated) | the benchmark gives no command |
| 4.3.35 | Restrict Access to SYSIBM.SYSSEQUENCEAUTH (Automated) | the benchmark gives no command |
| 4.3.36 | Restrict Access to SYSIBM.SYSSTATEMENTTEXTS (Automated) | the benchmark gives no command |
| 4.3.37 | Restrict Access to SYSIBM.SYSSTMT (Automated) | the benchmark gives no command |
| 4.3.38 | Restrict Access to SYSIBM.SYSSURROGATEAUTHIDS (Automated) | the benchmark gives no command |
| 4.3.39 | Restrict Access to SYSIBM.SYSTABAUTH (Automated) | the benchmark gives no command |
| 4.3.40 | Restrict Access to SYSIBM.SYSTBSPACEAUTH (Automated) | the benchmark gives no command |
| 4.3.41 | Restrict Access to SYSIBM.SYSUSEROPTIONS (Automated) | the benchmark gives no command |
| 4.3.42 | Restrict Access to SYSIBM.SYSVARIABLEAUTH (Automated) | the benchmark gives no command |
| 4.3.43 | Restrict Access to SYSIBM.SYSVARIABLES (Automated) | the benchmark gives no command |
| 4.3.44 | Restrict Access to SYSIBM.SYSWORKLOADAUTH (Automated) | the benchmark gives no command |
| 4.3.45 | Restrict Access to SYSIBM.SYSWRAPOPTIONS (Automated) | the benchmark gives no command |
| 4.3.46 | Restrict Access to SYSIBM.SYSXSROBJECTAUTH (Automated) | the benchmark gives no command |
| 4.3.47 | Restrict Access to SYSIBM.SYSAUDITEXCEPTIONS (Automated) | the benchmark gives no command |
| 4.3.48 | Restrict Access to SYSIBM.SYSBUFFERPOOLAUTH (Automated) | the benchmark gives no command |
| 4.4.1 | Restrict Access to SYSIBMADM.AUTHORIZATIONIDS (Automated) | the benchmark gives no command |
| 4.4.2 | Restrict Access to SYSIBMADM.OBJECTOWNERS (Automated) | the benchmark gives no command |
| 4.4.3 | Restrict Access to SYSIBMADM.PRIVILEGES (Automated) | the benchmark gives no command |
| 4.4.4 | Restrict Access to SYSPROC.AUTH_LIST_AUTHORITIES_FOR_AUTHID (Automated) | the benchmark gives no command |
| 4.4.5 | Restrict Access to SYSPROC.AUTH_LIST_ROLES_FOR_AUTHID (Automated) | the benchmark gives no command |
| 4.4.6 | Restrict Access to SYSPROC.AUTH_LIST_GROUPS_FOR_AUTHID (Automated) | the benchmark gives no command |
| 4.5.1 | Restrict Access to Tablespaces (Automated) | the benchmark gives no command |
| 4.5.2 | Remove Unused Schemas (Automated) | the benchmark gives no command |
| 4.5.3 | Review System Tablespaces (Automated) | the benchmark gives no command |
| 5.1 | Specify a Secure Connection Authentication Type (SRVCON_AUTH) (Manual) | the benchmark gives no command |
| 5.2 | Specify a Secure Authentication Type (AUTHENTICATION) (Manual) | the benchmark gives no command |
| 5.3 | Database Manager Configuration Parameter: ALTERNATE_AUTH_ENC (Manual) | the benchmark gives no command |
| 5.4 | Database Manager Configuration Parameter: TRUST_ALLCLNTS (Manual) | the benchmark gives no command |
| 5.5 | Database Manager Configuration Parameter: TRUST_CLNTAUTH (Automated) | the benchmark gives no command |
| 5.7 | DB2_GRP_LOOKUP Registry Variable (Windows only) (Manual) | the benchmark gives no command |
| 5.8 | DB2DOMAINLIST Registry Variable (Windows only) (Manual) | the benchmark gives no command |
| 5.9 | DB2AUTH Registry Variable (Manual) | the benchmark gives no command |
| 5.10 | DB2CHGPWD_EEE Registry Variable (Manual) | the benchmark gives no command |
| 6.1.1 | Secure SYSADM Authority (Manual) | the benchmark gives no command |
| 6.1.2 | Secure SYSCTRL Authority (Manual) | the benchmark gives no command |
| 6.1.3 | Secure SYSMAINT Authority (Manual) | the benchmark gives no command |
| 6.1.4 | Secure SYSMON Authority (Manual) | the benchmark gives no command |
| 6.1.5 | Secure SECADM Authority (Manual) | the benchmark gives no command |
| 6.1.6 | Secure DBADM Authority (Manual) | the benchmark gives no command |
| 6.1.7 | Secure SQLADM Authority (Manual) | the benchmark gives no command |
| 6.1.8 | Secure DATAACCESS Authority (Manual) | the benchmark gives no command |
| 6.1.9 | Secure ACCESSCTRL Authority (Manual) | the benchmark gives no command |
| 6.1.10 | Secure WLMADM Authority (Manual) | the benchmark gives no command |
| 6.1.11 | Secure CREATETAB Authority (Manual) | the benchmark gives no command |
| 6.1.12 | Secure BINDADD Authority (Manual) | the benchmark gives no command |
| 6.1.13 | Secure CONNECT Authority (Manual) | the benchmark gives no command |
| 6.1.14 | Secure LOAD Authority (Manual) | the benchmark gives no command |
| 6.1.15 | Secure EXTERNALROUTINE Authority (Manual) | the benchmark gives no command |
| 6.1.16 | Secure QUIESCECONNECT Authority (Manual) | the benchmark gives no command |
| 6.1.17 | Secure SETSESSIONUSER Privilege (Manual) | the benchmark gives no command |
| 6.1.18 | Secure SCHEMAADM Authority (Manual) | the benchmark gives no command |
| 6.1.19 | Secure Schema ACCESSCTRL Authority (Manual) | the benchmark gives no command |
| 6.1.20 | Secure Schema DATAACCESS Authority (Manual) | the benchmark gives no command |
| 6.2.1 | Review Users, Groups, and Roles (Manual) | the benchmark gives no command |
| 6.2.2 | Review Roles (Manual) | the benchmark gives no command |
| 6.2.3 | Review Role Members (Manual) | the benchmark gives no command |
| 6.2.4 | Nested Roles (Manual) | the benchmark gives no command |
| 6.2.5 | Review Roles Granted to PUBLIC (Manual) | the benchmark gives no command |
| 6.2.6 | Review Role Grantees with WITH ADMIN OPTION (Manual) | the benchmark gives no command |
| 6.3.1 | Review Organization's Policies Against Db2 RCAC Policies (Manual) | the benchmark gives no command |
| 6.3.2 | Review Row Permission Logic According to Policy (Manual) | the benchmark gives no command |
| 6.3.3 | Review Column Mask Logic According to Policy (Manual) | the benchmark gives no command |
| 6.4.1 | Ensure Trusted Contexts are Enabled (Manual) | the benchmark gives no command |
| 6.4.2 | Do Not Allow Trusted Context to Switch Users Without Authentication (Manual) | the benchmark gives no command |
| 7.1.1 | Disable the Audit Buffer (Automated) | the benchmark gives no command |
| 7.1.2 | Disable Limited Audit of Applications (DB2_LIMIT_AUDIT_APPS) (Manual) | the benchmark gives no command |
| 7.1.3 | Ensure Audit Policies are Enabled Within the Database (Manual) | the benchmark gives no command |
| 8.1.1 | Configure a Server-side Key Store for TLS (SSL_SVR_KEYDB) (Manual) | the benchmark gives no command |
| 8.1.2 | Configure a Server-side Stash File for TLS (SSL_SVR_STASH) (Manual) | the benchmark gives no command |
| 8.1.3 | Configure an Endpoint Certificate (SSL_SVR_LABEL) (Manual) | the benchmark gives no command |
| 8.1.4 | Configure the Service Name for TLS (SSL_SVCENAME) (Manual) | the benchmark gives no command |
| 8.1.5 | Configure a Secure TLS Version (SSL_VERSIONS) (Manual) | the benchmark gives no command |
| 8.1.6 | Configure Secure TLS Cipher Suites (SSL_CIPHERSPECS) (Manual) | the benchmark gives no command |
| 8.1.7 | Unset the Service Name for Plaintext Communication (SVCENAME) (Manual) | the benchmark gives no command |
| 8.1.8 | Configure a Client-side Key Store for TLS (SSL_CLNT_KEYDB) (Manual) | the benchmark gives no command |
| 8.1.9 | Configure a Client-side Stash File for TLS (SSL_CLNT_STASH) (Manual) | the benchmark gives no command |
| 8.1.10 | Enable TLS Communication Between HADR Primary and Standby Instances (HADR_SSL_LABEL) (Manual) | the benchmark gives no command |
| 8.1.11 | Enable Remote TLS Connections to Db2 (DB2COMM) (Manual) | the benchmark gives no command |
| 8.2.1 | Encrypt the Database (Manual) | the benchmark gives no command |
| 8.2.2 | Do Not Use Encryption Algorithms that are Not Secure (Manual) | the benchmark gives no command |
| 8.2.5 | Backup the Stash File (Manual) | the benchmark gives no command |
| 8.2.7 | Backup Your Keystore (Manual) | the benchmark gives no command |
| 8.2.8 | Backup Your Password In Case Stash File is Inaccessible or Corrupted (Manual) | the benchmark gives no command |
| 8.2.11 | Keep Master Key Labels Unique (Manual) | the benchmark gives no command |
| 8.2.12 | Retain All Master Keys (Manual) | the benchmark gives no command |
| 8.2.13 | Set CFG Values in a Single Command (Manual) | the benchmark gives no command |
| 8.2.14 | Key Rotation in HADR Environment (Manual) | the benchmark gives no command |
| 9.1 | Leverage the Least Privilege Principle (Manual) | the benchmark gives no command |
| 9.2 | Enable Backup Redundancy (Manual) | the benchmark gives no command |
| 9.3 | Protecting Backups (Manual) | the benchmark gives no command |

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
