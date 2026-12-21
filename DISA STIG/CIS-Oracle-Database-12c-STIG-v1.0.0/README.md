# CIS Oracle Database 12c STIG Benchmark v1.0.0

Working files for the CIS Oracle Database 12c STIG Benchmark v1.0.0.

## Files

| File | What it is |
| --- | --- |
| `CIS_Oracle_Database_12c_STIG_Benchmark_v1.0.0.xlsx` | All 136 recommendations with their audit and remediation details |
| `CIS_Oracle_Database_12c_STIG_Benchmark_v1.0.0.json` | The same recommendations as JSON |
| `cat1_oracle_database_12c_stig_v1.sh` | Shell script: 0 ready to run, 2 to review first |
| `cat2_oracle_database_12c_stig_v1.sh` | Shell script: 0 ready to run, 2 to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| CAT I | 20 |
| CAT II | 114 |
| CAT III | 2 |

## Requirements

- Run it on the computer where Oracle Database 12c STIG is installed
- Bash and sudo rights

## Usage

Test on a virtual machine or take a backup first. Without `--apply` nothing is changed.

```bash
./cat1_oracle_database_12c_stig_v1.sh --show                 # list the settings and their commands
sudo ./cat1_oracle_database_12c_stig_v1.sh --apply           # run the ready settings
sudo ./cat1_oracle_database_12c_stig_v1.sh --apply --only ID # run one setting, also a review one
./cat1_oracle_database_12c_stig_v1.sh --check                 # audit: what passes and fails, nothing changed
sudo ./cat1_oracle_database_12c_stig_v1.sh --undo BACKUP --apply # undo a run from its backup folder
```

Each script holds only its own level.
`remediation.md` has the full steps, including those done in a console or a settings file.

`--apply` saves a copy of `/etc` first and prints the `--undo` command. `--check` tests the settings that have a check and lists the rest to check by hand. **Ready** settings run with `--apply`. **Review** settings need a decision or could lock you out, so they only run when you name them with `--only`.

## Review first (4)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.41 | O121-C1-011100 Oracle software must be evaluated and patched against newly found vulnerabilities. (Manual) | CIS marks it as Manual; it uses a value that you have to set first |
| 1.88 | O121-C2-011900 The DBMS must support the organizational requirements to specifically prohibit or restrict the use of unauthorized functions, ports, protocols, and/or services. (Manual) | CIS marks it as Manual |
| 1.102 | O121-C2-014600 The DBMS must support organizational requirements to enforce password encryption for storage. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command |
| 1.113 | O121-C2-018200 The DBMS must preserve any organization-defined system state information in the event of a system failure. (Manual) | CIS marks it as Manual; it restarts the computer or removes data |

## Not in the scripts (132)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.1 | O121-BP-021200 Access to default accounts used to support replication must be restricted to authorized DBAs. (Manual) | the benchmark gives no command |
| 1.2 | O121-BP-021300 Oracle instance names must not contain Oracle version numbers. (Manual) | the benchmark gives no command |
| 1.3 | O121-BP-021400 Fixed user and public database links must be authorized for use. (Manual) | the benchmark gives no command |
| 1.4 | O121-BP-021500 A minimum of two Oracle control files must be defined and configured to be stored on separate, archived disks (physical or virtual) or archived partitions on a RAID device. (Manual) | the benchmark gives no command |
| 1.5 | O121-BP-021600 A minimum of two Oracle redo log groups/files must be defined and configured to be stored on separate, archived physical disks or archived directories on a RAID device. (Manual) | the benchmark gives no command |
| 1.6 | O121-BP-021700 The Oracle WITH GRANT OPTION privilege must not be granted to non-DBA or non-Application administrator user accounts. (Manual) | the benchmark gives no command |
| 1.7 | O121-BP-021900 The Oracle REMOTE_OS_AUTHENT parameter must be set to FALSE. (Manual) | the benchmark gives no command |
| 1.8 | O121-BP-022000 The Oracle REMOTE_OS_ROLES parameter must be set to FALSE. (Manual) | the benchmark gives no command |
| 1.9 | O121-BP-022100 The Oracle SQL92_SECURITY parameter must be set to TRUE. (Manual) | the benchmark gives no command |
| 1.10 | O121-BP-022200 The Oracle password file ownership and permissions should be limited and the REMOTE_LOGIN_PASSWORDFILE parameter must be set to EXCLUSIVE or NONE. (Manual) | the benchmark gives no command |
| 1.11 | O121-BP-022300 System privileges granted using the WITH ADMIN OPTION must not be granted to unauthorized user accounts. (Manual) | the benchmark gives no command |
| 1.12 | O121-BP-022400 System Privileges must not be granted to PUBLIC. (Manual) | the benchmark gives no command |
| 1.13 | O121-BP-022500 Oracle roles granted using the WITH ADMIN OPTION must not be granted to unauthorized accounts. (Manual) | the benchmark gives no command |
| 1.14 | O121-BP-022600 Object permissions granted to PUBLIC must be restricted. (Manual) | the benchmark gives no command |
| 1.15 | O121-BP-022700 The Oracle Listener must be configured to require administration authentication. (Manual) | the benchmark gives no command |
| 1.16 | O121-BP-022800 Application role permissions must not be assigned to the Oracle PUBLIC role. (Manual) | the benchmark gives no command |
| 1.17 | O121-BP-022900 Oracle application administration roles must be disabled if not required and authorized. (Manual) | the benchmark gives no command |
| 1.18 | O121-BP-023000 Connections by mid-tier web and application systems to the Oracle DBMS from a DMZ or external network must be encrypted. (Manual) | the benchmark gives no command |
| 1.19 | O121-BP-023100 Database job/batch queues must be reviewed regularly to detect unauthorized database job submissions. (Manual) | the benchmark gives no command |
| 1.20 | O121-BP-023200 Unauthorized database links must not be defined and active. (Manual) | the benchmark gives no command |
| 1.21 | O121-BP-023300 Sensitive information from production database exports must be modified before import to a development database. (Manual) | the benchmark gives no command |
| 1.22 | O121-BP-023600 Only authorized system accounts must have the SYSTEM tablespace specified as the default tablespace. (Manual) | the benchmark gives no command |
| 1.23 | O121-BP-023700 Application owner accounts must have a dedicated application tablespace. (Manual) | the benchmark gives no command |
| 1.24 | O121-BP-023800 The directories assigned to the LOG_ARCHIVE_DEST* parameters must be protected from unauthorized access. (Manual) | the benchmark gives no command |
| 1.25 | O121-BP-023900 The Oracle _TRACE_FILES_PUBLIC parameter if present must be set to FALSE. (Manual) | the benchmark gives no command |
| 1.26 | O121-BP-024100 DBMS production application and data directories must be protected from developers on shared production/development DBMS host systems. (Manual) | the benchmark gives no command |
| 1.27 | O121-BP-024200 Use of the DBMS installation account must be logged. (Manual) | the benchmark gives no command |
| 1.28 | O121-BP-024750 Oracle database products must be a version supported by the vendor. (Manual) | the benchmark gives no command |
| 1.29 | O121-BP-025100 The DBMS data files, transaction logs and audit files must be stored in dedicated directories or disk partitions separate from software or other application files. (Manual) | the benchmark gives no command |
| 1.30 | O121-BP-025101 The directory assigned to the AUDIT_FILE_DEST parameter must be protected from unauthorized access and must be stored in a dedicated directory or disk partition separate from software or other ... (Manual) | the benchmark gives no command |
| 1.31 | O121-BP-025400 Access to DBMS software files and directories must not be granted to unauthorized users. (Manual) | the benchmark gives no command |
| 1.32 | O121-BP-025500 Replication accounts must not be granted DBA privileges. (Manual) | the benchmark gives no command |
| 1.33 | O121-BP-025600 Network access to the DBMS must be restricted to authorized personnel. (Manual) | the benchmark gives no command |
| 1.34 | O121-BP-025800 Changes to configuration options must be audited. (Manual) | the benchmark gives no command |
| 1.35 | O121-BP-026200 Changes to DBMS security labels must be audited. (Manual) | the benchmark gives no command |
| 1.36 | O121-BP-026300 Remote database or other external access must use fully-qualified names. (Manual) | the benchmark gives no command |
| 1.37 | O121-BP-026400 The /diag subdirectory under the directory assigned to the DIAGNOSTIC_DEST parameter must be protected from unauthorized access. (Manual) | the benchmark gives no command |
| 1.38 | O121-BP-026500 Remote administration must be disabled for the Oracle connection manager. (Manual) | the benchmark gives no command |
| 1.39 | O121-BP-026600 Network client connections must be restricted to supported versions. (Manual) | the benchmark gives no command |
| 1.40 | O121-C1-004500 DBA OS accounts must be granted only those host system privileges necessary for the administration of the DBMS. (Manual) | the benchmark gives no command |
| 1.42 | O121-C1-015000 DBMS default accounts must be assigned custom passwords. (Manual) | the benchmark gives no command |
| 1.43 | O121-C1-015400 The DBMS, when using PKI-based authentication, must enforce authorized access to the corresponding private key. (Manual) | the benchmark gives no command |
| 1.44 | O121-C1-019700 The DBMS must employ cryptographic mechanisms preventing the unauthorized disclosure of information during transmission unless the transmitted data is otherwise protected by alternative physical ... (Manual) | the benchmark gives no command |
| 1.45 | O121-C2-000100 The DBMS must limit the number of concurrent sessions for each system account to an organization-defined number of sessions. (Manual) | the benchmark gives no command |
| 1.46 | O121-C2-001700 The DBMS must support the disabling of network protocols deemed by the organization to be nonsecure. (Manual) | the benchmark gives no command |
| 1.47 | O121-C2-001800 The system must employ automated mechanisms for supporting Oracle user account management. (Manual) | the benchmark gives no command |
| 1.48 | O121-C2-001900 The DBMS must provide a mechanism to automatically identify accounts designated as temporary or emergency accounts. (Manual) | the benchmark gives no command |
| 1.49 | O121-C2-002000 The DBMS must provide a mechanism to automatically remove or disable temporary user accounts after 72 hours. (Manual) | the benchmark gives no command |
| 1.50 | O121-C2-002700 The DBMS must enforce approved authorizations for logical access to the system in accordance with applicable policy. (Manual) | the benchmark gives no command |
| 1.51 | O121-C2-003000 The DBMS must enforce Discretionary Access Control (DAC) policy allowing users to specify and control sharing by named individuals, groups of individuals, or by both, limiting propagation of access ... (Manual) | the benchmark gives no command |
| 1.52 | O121-C2-003600 A single database connection configuration file must not be used to configure all database clients. (Manual) | the benchmark gives no command |
| 1.53 | O121-C2-003700 The DBMS must be protected from unauthorized access by developers. (Manual) | the benchmark gives no command |
| 1.54 | O121-C2-003800 The DBMS must be protected from unauthorized access by developers on shared production/development host systems. (Manual) | the benchmark gives no command |
| 1.55 | O121-C2-003900 The DBMS must restrict access to system tables and other configuration information or metadata to DBAs or other authorized users. (Manual) | the benchmark gives no command |
| 1.56 | O121-C2-004000 Administrative privileges must be assigned to database accounts via database roles. (Manual) | the benchmark gives no command |
| 1.57 | O121-C2-004100 Administrators must utilize a separate, distinct administrative account when performing administrative activities, accessing database security functions, or accessing security-relevant information. (Manual) | the benchmark gives no command |
| 1.58 | O121-C2-004400 OS accounts utilized to run external procedures called by the DBMS must have limited privileges. (Manual) | the benchmark gives no command |
| 1.59 | O121-C2-004900 The DBMS must verify account lockouts persist until reset by an administrator. (Manual) | the benchmark gives no command |
| 1.60 | O121-C2-005000 The DBMS must set the maximum number of consecutive invalid logon attempts to three. (Manual) | the benchmark gives no command |
| 1.61 | O121-C2-006600 Databases utilizing Discretionary Access Control (DAC) must enforce a policy that limits propagation of access rights. (Manual) | the benchmark gives no command |
| 1.62 | O121-C2-006700 A DBMS utilizing Discretionary Access Control (DAC) must enforce a policy that includes or excludes access to the granularity of a single user. (Manual) | the benchmark gives no command |
| 1.63 | O121-C2-006800 The DBMS must provide audit record generation capability for organization-defined auditable events within the database. (Manual) | the benchmark gives no command |
| 1.64 | O121-C2-006900 The DBMS must allow designated organizational personnel to select which auditable events are to be audited by the database. (Manual) | the benchmark gives no command |
| 1.65 | O121-C2-007000 The DBMS must generate audit records for the DoD-selected list of auditable events, to the extent such information is available. (Manual) | the benchmark gives no command |
| 1.66 | O121-C2-007400 The DBMS must produce audit records containing sufficient information to establish what type of events occurred. (Manual) | the benchmark gives no command |
| 1.67 | O121-C2-007500 The DBMS must produce audit records containing sufficient information to establish when (date and time) the events occurred. (Manual) | the benchmark gives no command |
| 1.68 | O121-C2-007600 The DBMS must produce audit records containing sufficient information to establish where the events occurred. (Manual) | the benchmark gives no command |
| 1.69 | O121-C2-007700 The DBMS must produce audit records containing sufficient information to establish the sources (origins) of the events. (Manual) | the benchmark gives no command |
| 1.70 | O121-C2-007800 The DBMS must produce audit records containing sufficient information to establish the outcome (success or failure) of the events. (Manual) | the benchmark gives no command |
| 1.71 | O121-C2-007900 The DBMS must produce audit records containing sufficient information to establish the identity of any user/subject or process associated with the event. (Manual) | the benchmark gives no command |
| 1.72 | O121-C2-008000 The DBMS must include organization-defined additional, more detailed information in the audit records for audit events identified by type, location, or subject. (Manual) | the benchmark gives no command |
| 1.73 | O121-C2-008200 The DBMS itself, or the logging or alerting mechanism the application utilizes, must provide a warning when allocated audit record storage volume reaches an organization-defined percentage of maximum ... (Manual) | the benchmark gives no command |
| 1.74 | O121-C2-008300 The system must provide a real-time alert when organization-defined audit failure events occur. (Manual) | the benchmark gives no command |
| 1.75 | O121-C2-009300 The system must protect audit information from any type of unauthorized access. (Manual) | the benchmark gives no command |
| 1.76 | O121-C2-009400 The system must protect audit information from unauthorized modification. (Manual) | the benchmark gives no command |
| 1.77 | O121-C2-009500 The system must protect audit information from unauthorized deletion. (Manual) | the benchmark gives no command |
| 1.78 | O121-C2-009600 The system must protect audit tools from unauthorized access. (Manual) | the benchmark gives no command |
| 1.79 | O121-C2-009700 The system must protect audit tools from unauthorized modification. (Manual) | the benchmark gives no command |
| 1.80 | O121-C2-009800 The system must protect audit tools from unauthorized deletion. (Manual) | the benchmark gives no command |
| 1.81 | O121-C2-010300 The DBMS must support enforcement of logical access restrictions associated with changes to the DBMS configuration and to the database itself. (Manual) | the benchmark gives no command |
| 1.82 | O121-C2-011000 Database objects must be owned by accounts authorized for ownership. (Manual) | the benchmark gives no command |
| 1.83 | O121-C2-011500 Default demonstration and sample databases, database objects, and applications must be removed. (Manual) | the benchmark gives no command |
| 1.84 | O121-C2-011600 Unused database components, DBMS software, and database objects must be removed. (Manual) | the benchmark gives no command |
| 1.85 | O121-C2-011700 Unused database components that are integrated in the DBMS and cannot be uninstalled must be disabled. (Manual) | the benchmark gives no command |
| 1.86 | O121-C2-011800 Use of external executables must be authorized. (Manual) | the benchmark gives no command |
| 1.87 | O121-C2-011810 Access to external executables must be disabled or restricted. (Manual) | the benchmark gives no command |
| 1.89 | O121-C2-012300 Database backup procedures must be defined, documented, and implemented. (Manual) | the benchmark gives no command |
| 1.90 | O121-C2-012400 Database recovery procedures must be developed, documented, implemented, and periodically tested. (Manual) | the benchmark gives no command |
| 1.91 | O121-C2-012500 DBMS backup and restoration files must be protected from unauthorized access. (Manual) | the benchmark gives no command |
| 1.92 | O121-C2-012900 The DBMS must use multifactor authentication for access to user accounts. (Manual) | the benchmark gives no command |
| 1.93 | O121-C2-013300 The DBMS must ensure users are authenticated with an individual authenticator prior to using a shared authenticator. (Manual) | the benchmark gives no command |
| 1.94 | O121-C2-013800 The DBMS must disable user accounts after 35 days of inactivity. (Manual) | the benchmark gives no command |
| 1.95 | O121-C2-013900 The DBMS must support organizational requirements to enforce minimum password length. (Manual) | the benchmark gives no command |
| 1.96 | O121-C2-014000 The DBMS must support organizational requirements to prohibit password reuse for the organization-defined number of generations. (Manual) | the benchmark gives no command |
| 1.97 | O121-C2-014100 The DBMS must support organizational requirements to enforce password complexity by the number of uppercase characters used. (Manual) | the benchmark gives no command |
| 1.98 | O121-C2-014200 The DBMS must support organizational requirements to enforce password complexity by the number of lowercase characters used. (Manual) | the benchmark gives no command |
| 1.99 | O121-C2-014300 The DBMS must support organizational requirements to enforce password complexity by the number of numeric characters used. (Manual) | the benchmark gives no command |
| 1.100 | O121-C2-014400 The DBMS must support organizational requirements to enforce password complexity by the number of special characters used. (Manual) | the benchmark gives no command |
| 1.101 | O121-C2-014500 The DBMS must support organizational requirements to enforce the number of characters that get changed when passwords are changed. (Manual) | the benchmark gives no command |
| 1.103 | O121-C2-014900 Procedures for establishing temporary passwords that meet DOD password requirements for new accounts must be defined, documented, and implemented. (Manual) | the benchmark gives no command |
| 1.104 | O121-C2-015100 DBMS passwords must not be stored in compiled, encoded, or encrypted batch jobs or compiled, encoded, or encrypted application source code. (Manual) | the benchmark gives no command |
| 1.105 | O121-C2-015200 The DBMS must enforce password maximum lifetime restrictions. (Manual) | the benchmark gives no command |
| 1.106 | O121-C2-015300 The DBMS, when utilizing PKI-based authentication, must validate certificates by constructing a certification path with status information to an accepted trust anchor. (Manual) | the benchmark gives no command |
| 1.107 | O121-C2-015501 Oracle Database must map the PKI-authenticated identity to an associated user account. (Manual) | the benchmark gives no command |
| 1.108 | O121-C2-015700 The DBMS must use NIST-validated FIPS 140-2 or 140-3 compliant cryptography for authentication mechanisms. (Manual) | the benchmark gives no command |
| 1.109 | O121-C2-016500 The DBMS must terminate the network connection associated with a communications session at the end of the session or 15 minutes of inactivity. (Manual) | the benchmark gives no command |
| 1.110 | O121-C2-016600 The DBMS must implement required cryptographic protections using cryptographic modules complying with applicable federal laws, Executive Orders, directives, policies, regulations, standards, and ... (Manual) | the benchmark gives no command |
| 1.111 | O121-C2-016700 Database data files containing sensitive information must be encrypted. (Manual) | the benchmark gives no command |
| 1.112 | O121-C2-017600 The DBMS must terminate user sessions upon user logoff or any other organization or policy-defined session termination events, such as idle time limit exceeded. (Manual) | the benchmark gives no command |
| 1.114 | O121-C2-018300 The DBMS must take needed steps to protect data at rest and ensure confidentiality and integrity of application data. (Manual) | the benchmark gives no command |
| 1.115 | O121-C2-018500 The DBMS must isolate security functions from nonsecurity functions by means of separate security domains. (Manual) | the benchmark gives no command |
| 1.116 | O121-C2-018600 The DBMS must automatically terminate emergency accounts after an organization-defined time period for each type of account. (Manual) | the benchmark gives no command |
| 1.117 | O121-C2-018900 The DBMS must prevent unauthorized and unintended information transfer via shared system resources. (Manual) | the benchmark gives no command |
| 1.118 | O121-C2-019100 The DBMS must protect against or limit the effects of organization-defined types of Denial of Service (DoS) attacks. (Manual) | the benchmark gives no command |
| 1.119 | O121-C2-019500 The DBMS must check the validity of data inputs. (Manual) | the benchmark gives no command |
| 1.120 | O121-C2-019600 The system must verify there have not been unauthorized changes to the DBMS software and information. (Manual) | the benchmark gives no command |
| 1.121 | O121-C2-019900 The DBMS must only generate error messages that provide information necessary for corrective actions without revealing organization-defined sensitive or potentially harmful information in error logs ... (Manual) | the benchmark gives no command |
| 1.122 | O121-C2-020000 The DBMS must restrict error messages so only authorized personnel may view them. (Manual) | the benchmark gives no command |
| 1.123 | O121-N1-015601 Applications must obscure feedback of authentication information during the authentication process to protect the information from possible exploitation/use by unauthorized individuals. (Manual) | the benchmark gives no command |
| 1.124 | O121-N1-015602 When using command-line tools such as Oracle SQL*Plus, which can accept a plain-text password, users must use an alternative logon method that does not expose the password. (Manual) | the benchmark gives no command |
| 1.125 | O121-N2-008601 The DBMS must allocate audit record storage capacity in accordance with organization-defined audit record storage requirements. (Manual) | the benchmark gives no command |
| 1.126 | O121-OS-004600 Use of the DBMS software installation account must be restricted. (Manual) | the benchmark gives no command |
| 1.127 | O121-OS-010700 Database software, applications, and configuration files must be monitored to discover unauthorized changes. (Manual) | the benchmark gives no command |
| 1.128 | O121-OS-010710 Logic modules within the database (to include packages, procedures, functions and triggers) must be monitored to discover unauthorized changes. (Manual) | the benchmark gives no command |
| 1.129 | O121-OS-011200 The OS must limit privileges to change the DBMS software resident within software libraries (including privileged programs). (Manual) | the benchmark gives no command |
| 1.130 | O121-P2-008100 Oracle Database must off-load audit data to a separate log management facility (Manual) | the benchmark gives no command |
| 1.131 | O121-P2-010800 The DBMS software installation account must be restricted to authorized users. (Manual) | the benchmark gives no command |
| 1.132 | O121-P2-010900 Database software directories, including DBMS configuration files, must be stored in dedicated directories, or DASD pools, separate from the host OS and other applications. (Manual) | the benchmark gives no command |
| 1.133 | O121-P2-012800 The DBMS must uniquely identify and authenticate organizational users (or processes acting on behalf of organizational users). (Manual) | the benchmark gives no command |
| 1.134 | O121-P2-015800 The DBMS must uniquely identify and authenticate non-organizational users (or processes acting on behalf of non-organizational users). (Manual) | the benchmark gives no command |
| 1.135 | O121-P2-017300 The DBMS must separate user functionality (including user interface services) from database management functionality. (Manual) | the benchmark gives no command |
| 1.136 | O121-P3-006200 The DBMS must protect against an individual who uses a shared account falsely denying having performed a particular action. (Manual) | the benchmark gives no command |

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
