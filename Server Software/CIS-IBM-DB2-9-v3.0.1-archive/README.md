# CIS IBM DB2 9 Benchmark v3.0.1 (archived)

Working files for the CIS IBM DB2 9 Benchmark v3.0.1 (archived).

## Files

| File | What it is |
| --- | --- |
| `CIS_IBM_DB2_9_Benchmark_v3.0.1_ARCHIVE.xlsx` | All 121 recommendations with their audit and remediation details |
| `CIS_IBM_DB2_9_Benchmark_v3.0.1_ARCHIVE.json` | The same recommendations as JSON |
| `l1_ibm_db2_9_v3.sh` | Shell script: 0 ready to run, 1 to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| L1 | 43 |
| L1 RDBMS , L2 RDBMS | 58 |
| L1 RDBMS , L2 RDBMS , L1 Windows Host OS , L1 Linux Host OS | 1 |
| L2 | 19 |

## Requirements

- Run it on the computer where IBM DB2 9 is installed
- Bash and sudo rights

## Usage

Test on a virtual machine or take a backup first. Without `--apply` nothing is changed.

```bash
./l1_ibm_db2_9_v3.sh --show                 # list the settings and their commands
sudo ./l1_ibm_db2_9_v3.sh --apply           # run the ready settings
sudo ./l1_ibm_db2_9_v3.sh --apply --only ID # run one setting, also a review one
./l1_ibm_db2_9_v3.sh --check                 # audit: what passes and fails, nothing changed
sudo ./l1_ibm_db2_9_v3.sh --undo BACKUP --apply # undo a run from its backup folder
```

Each script holds only its own level, so for Level 2 run the Level 1 script as well.
`remediation.md` has the full steps, including those done in a console or a settings file.

`--apply` saves a copy of `/etc` first and prints the `--undo` command. `--check` tests the settings that have a check and lists the rest to check by hand. **Ready** settings run with `--apply`. **Review** settings need a decision or could lock you out, so they only run when you name them with `--only`.

## Review first (1)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.4 | Use non-default account names (Scored) | it has a placeholder to fill in; the next step depends on what the command shows; it uses a value that you have to set first |

## Not in the scripts (120)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.1 | Install the latest fix packs (Scored) | the benchmark gives no command |
| 1.2 | Use IP address rather than hostname (Scored) | the benchmark gives no command |
| 1.3 | Leverage the least privilege principle (Not Scored) | the benchmark gives no command |
| 2.1 | Secure the DB2 Runtime Library (Scored) | the benchmark gives no command |
| 2.2 | Secure the database container directory (Scored) | the benchmark gives no command |
| 2.3 | Set umask value for DB2 admin user .profile file (Scored) | the benchmark gives no command |
| 3.1.1 | Enable audit buffer (Scored) | the benchmark gives no command |
| 3.1.2 | Encrypt user data across the network (Scored) | the benchmark gives no command |
| 3.1.3 | Require explicit authorization for cataloging (Scored) | the benchmark gives no command |
| 3.1.4 | Disable data links support (Scored) | the benchmark gives no command |
| 3.1.5 | Secure default database location (Scored) | the benchmark gives no command |
| 3.1.6 | Secure permissions for default database file path (Scored) | the benchmark gives no command |
| 3.1.7 | Set diagnostic logging to capture errors and warnings (Scored) | the benchmark gives no command |
| 3.1.8 | Secure all diagnostic logs (Scored) | the benchmark gives no command |
| 3.1.9 | Require instance name for discovery requests (Scored) | the benchmark gives no command |
| 3.1.10 | Disable instance discoverability (Scored) | the benchmark gives no command |
| 3.1.11 | Authenticate federated users at the instance level (Scored) | the benchmark gives no command |
| 3.1.12 | Enable instance health monitoring (Scored) | the benchmark gives no command |
| 3.1.13 | Retain fenced model processes (Scored) | the benchmark gives no command |
| 3.1.14 | Set maximum connection limits (Scored) | the benchmark gives no command |
| 3.1.15 | Set administrative notification level (Scored) | the benchmark gives no command |
| 3.1.16 | Enable server-based authentication (Scored) | the benchmark gives no command |
| 3.1.17 | Reserve the desired port number or name for incoming connection requests (Scored) | the benchmark gives no command |
| 3.1.18 | Reserve the desired port number or name for incoming SSL connections (Scored) | the benchmark gives no command |
| 3.2.1 | Set failed archive retry delay (Scored) | the benchmark gives no command |
| 3.2.2 | Set the database instance to auto-restart after abnormal termination (Scored) | the benchmark gives no command |
| 3.2.3 | Disable database discovery (Scored) | the benchmark gives no command |
| 3.2.4 | Secure permissions for the primary archive log location (Scored) | the benchmark gives no command |
| 3.2.5 | Secure permissions for the secondary archive log location (Scored) | the benchmark gives no command |
| 3.2.6 | Secure permissions for the tertiary archive log location (Scored) | the benchmark gives no command |
| 3.2.7 | Secure permissions for the log mirror location (Scored) | the benchmark gives no command |
| 3.2.8 | Establish retention set size for backups (Scored) | the benchmark gives no command |
| 3.2.9 | Set archive log failover retry limit (Scored) | the benchmark gives no command |
| 3.3.1 | Establish DAS administrative group (Scored) | the benchmark gives no command |
| 3.3.2 | Set a generic system name (Scored) | the benchmark gives no command |
| 3.3.3 | Disable DAS discoverability (Scored) | the benchmark gives no command |
| 3.3.4 | Prevent execution of expired tasks (Scored) | the benchmark gives no command |
| 3.3.5 | Secure the JDK 32-bit runtime library (Scored) | the benchmark gives no command |
| 3.3.6 | Secure the JDK 64-bit runtime library (Scored) | the benchmark gives no command |
| 3.3.7 | Disable unused task scheduler (Scored) | the benchmark gives no command |
| 4.1 | Enforce label-based access controls implementation (Not Scored) | the benchmark gives no command |
| 4.2 | Review security rule exemptions (Not Scored) | the benchmark gives no command |
| 4.3 | Review security label components (Not Scored) | the benchmark gives no command |
| 4.4 | Review security label policies (Not Scored) | the benchmark gives no command |
| 4.5 | Review security labels (Not Scored) | the benchmark gives no command |
| 5.1 | Enable backup redundancy (Not Scored) | the benchmark gives no command |
| 5.2 | Protect backups (Not Scored) | the benchmark gives no command |
| 5.3 | Enable automatic database maintenance (Scored) | the benchmark gives no command |
| 5.4 | Schedule Runstat and Reorg (Not Scored) | the benchmark gives no command |
| 6.1 | Restrict Access to SYSCAT.AUDITPOLICIES (Scored) | the benchmark gives no command |
| 6.2 | Restrict Access to SYSCAT.AUDITUSE (Scored) | the benchmark gives no command |
| 6.3 | Restrict Access to SYSCAT.DBAUTH (Scored) | the benchmark gives no command |
| 6.4 | Restrict Access to SYSCAT.COLAUTH (Scored) | the benchmark gives no command |
| 6.5 | Restrict Access to SYSCAT.EVENTS (Scored) | the benchmark gives no command |
| 6.6 | Restrict Access to SYSCAT.EVENTTABLES (Scored) | the benchmark gives no command |
| 6.7 | Restrict Access to SYSCAT.ROUTINES (Scored) | the benchmark gives no command |
| 6.8 | Restrict Access to SYSCAT.INDEXAUTH (Scored) | the benchmark gives no command |
| 6.9 | Restrict Access to SYSCAT.PACKAGEAUTH (Scored) | the benchmark gives no command |
| 6.10 | Restrict Access to SYSCAT.PACKAGES (Scored) | the benchmark gives no command |
| 6.11 | Restrict Access to SYSCAT.PASSTHRUAUTH (Scored) | the benchmark gives no command |
| 6.12 | Restrict Access to SYSCAT.SECURITYLABELACCESS (Scored) | the benchmark gives no command |
| 6.13 | Restrict Access to SYSCAT.SECURITYLABELCOMPONENTELEMENTS (Scored) | the benchmark gives no command |
| 6.14 | Restrict Access to SYSCAT.SECURITYLABELCOMPONENTS (Scored) | the benchmark gives no command |
| 6.15 | Restrict Access to SYSCAT.SECURITYLABELS (Scored) | the benchmark gives no command |
| 6.16 | Restrict Access to SYSCAT.SECURITYPOLICIES (Scored) | the benchmark gives no command |
| 6.17 | Restrict Access to SYSCAT.SECURITYPOLICYCOMPONENTRULES (Scored) | the benchmark gives no command |
| 6.18 | Restrict Access to SYSCAT.SECURITYPOLICYEXEMPTIONS (Scored) | the benchmark gives no command |
| 6.19 | Restrict Access to SYSCAT.SURROGATEAUTHIDS (Scored) | the benchmark gives no command |
| 6.20 | Restrict Access to SYSCAT.ROLEAUTH (Scored) | the benchmark gives no command |
| 6.21 | Restrict Access to SYSCAT.ROLES (Scored) | the benchmark gives no command |
| 6.22 | Restrict Access to SYSCAT.ROUTINEAUTH (Scored) | the benchmark gives no command |
| 6.23 | Restrict Access to SYSCAT.SCHEMAAUTH (Scored) | the benchmark gives no command |
| 6.24 | Restrict Access to SYSCAT.SCHEMATA (Scored) | the benchmark gives no command |
| 6.25 | Restrict Access to SYSCAT.SEQUENCEAUTH (Scored) | the benchmark gives no command |
| 6.26 | Restrict Access to SYSCAT.STATEMENTS (Scored) | the benchmark gives no command |
| 6.27 | Restrict Access to SYSCAT.PROCEDURES (Scored) | the benchmark gives no command |
| 6.28 | Restrict Access to SYSCAT.TABAUTH (Scored) | the benchmark gives no command |
| 6.29 | Restrict Access to SYSCAT.TBSPACEAUTH (Scored) | the benchmark gives no command |
| 6.30 | Restrict Access to Tablespaces (Scored) | the benchmark gives no command |
| 6.31 | Restrict Access to SYSCAT.MODULEAUTH (Scored) | the benchmark gives no command |
| 6.32 | Restrict Access to SYSCAT.VARIABLEAUTH (Scored) | the benchmark gives no command |
| 6.33 | Restrict Access to SYSCAT.WORKLOADAUTH (Scored) | the benchmark gives no command |
| 6.34 | Restrict Access to SYSCAT.XSROBJECTAUTH (Scored) | the benchmark gives no command |
| 6.35 | Restrict Access to SYSIBMADM.OBJECTOWNERS (Scored) | the benchmark gives no command |
| 6.36 | Restrict Access to SYSIBMADM.PRIVILEGES (Scored) | the benchmark gives no command |
| 7.1 | Establish an administrator group (Scored) | the benchmark gives no command |
| 7.2 | Establish a system control group (Scored) | the benchmark gives no command |
| 7.3 | Establish a system maintenance group (Scored) | the benchmark gives no command |
| 7.4 | Establish a system monitoring group (Scored) | the benchmark gives no command |
| 7.5 | Secure the security administrator role (Scored) | the benchmark gives no command |
| 7.6 | Secure the database administration role (Scored) | the benchmark gives no command |
| 7.7 | Secure the create table role (Scored) | the benchmark gives no command |
| 7.8 | Secure the bind application role (Scored) | the benchmark gives no command |
| 7.9 | Secure the connect role (Scored) | the benchmark gives no command |
| 7.10 | Secure the NOFENCE role (Scored) | the benchmark gives no command |
| 7.11 | Secure the implicit schema role (Scored) | the benchmark gives no command |
| 7.12 | Secure the load role (Scored) | the benchmark gives no command |
| 7.13 | Secure the external routine role (Scored) | the benchmark gives no command |
| 7.14 | Secure the QUIESCECONNECT role (Scored) | the benchmark gives no command |
| 7.15 | Secure the SQLADM authority (Scored) | the benchmark gives no command |
| 7.16 | Secure the DATAACCESS authority (Scored) | the benchmark gives no command |
| 7.17 | Secure the ACCESSCTRL authority (Scored) | the benchmark gives no command |
| 7.18 | Secure the WLMADM authority (Scored) | the benchmark gives no command |
| 8.1 | Restrict access to starting and stopping DB2 instances (Not Scored) | the benchmark gives no command |
| 8.2 | Restrict access to starting and stopping the DB2 administration server (Not Scored) | the benchmark gives no command |
| 8.3 | Remove unused schemas (Not Scored) | the benchmark gives no command |
| 8.4 | Review system tablespaces for user data (Not Scored) | the benchmark gives no command |
| 8.5 | Remove default databases (Scored) | the benchmark gives no command |
| 8.6 | Enable SSL communication with LDAP server (Scored) | the benchmark gives no command |
| 8.7 | Secure the permissions of the IBMLDAPSecurity.ini file (Scored) | the benchmark gives no command |
| 8.8 | Secure the permissions of the SSLconfig.ini file (Scored) | the benchmark gives no command |
| 9.1 | Review the roles (Scored) | the benchmark gives no command |
| 9.2 | Review the role members (Scored) | the benchmark gives no command |
| 9.3 | Review nested roles (Scored) | the benchmark gives no command |
| 9.4 | Review roles granted to PUBLIC (Scored) | the benchmark gives no command |
| 9.5 | Review role grantees with the WITH ADMIN OPTION clause (Scored) | the benchmark gives no command |
| 10.1 | Restrict access to the DB2 Control Center (Not Scored) | the benchmark gives no command |
| 10.2 | Restrict access to the DB2 Configuration Assistant utility (Not Scored) | the benchmark gives no command |
| 10.3 | Restrict access to the DB2 Health Monitor utility (Not Scored) | the benchmark gives no command |
| 10.4 | Restrict access to the DB2 Activity Monitor utility (Not Scored) | the benchmark gives no command |

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
