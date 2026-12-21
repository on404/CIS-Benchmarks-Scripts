# CIS MariaDB Enterprise 10.x STIG Benchmark v1.1.0

Working files for the CIS MariaDB Enterprise 10.x STIG Benchmark v1.1.0.

## Files

| File | What it is |
| --- | --- |
| `CIS_MariaDB_Enterprise_10.x_STIG_Benchmark_v1.1.0.xlsx` | All 107 recommendations with their audit and remediation details |
| `CIS_MariaDB_Enterprise_10.x_STIG_Benchmark_v1.1.0.json` | The same recommendations as JSON |
| `cat1_mariadb_enterprise_10_x_stig_v1.sh` | Shell script: 0 ready to run, 5 to review first |
| `cat2_mariadb_enterprise_10_x_stig_v1.sh` | Shell script: 0 ready to run, 10 to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| CAT I | 14 |
| CAT II | 92 |
| CAT III | 1 |

## Requirements

- Run it on the computer where MariaDB Enterprise 10.x STIG is installed
- Bash and sudo rights

## Usage

Test on a virtual machine or take a backup first. Without `--apply` nothing is changed.

```bash
./cat1_mariadb_enterprise_10_x_stig_v1.sh --show                 # list the settings and their commands
sudo ./cat1_mariadb_enterprise_10_x_stig_v1.sh --apply           # run the ready settings
sudo ./cat1_mariadb_enterprise_10_x_stig_v1.sh --apply --only ID # run one setting, also a review one
./cat1_mariadb_enterprise_10_x_stig_v1.sh --check                 # audit: what passes and fails, nothing changed
sudo ./cat1_mariadb_enterprise_10_x_stig_v1.sh --undo BACKUP --apply # undo a run from its backup folder
```

Each script holds only its own level.
`remediation.md` has the full steps, including those done in a console or a settings file.

`--apply` saves a copy of `/etc` first and prints the `--undo` command. `--check` tests the settings that have a check and lists the rest to check by hand. **Ready** settings run with `--apply`. **Review** settings need a decision or could lock you out, so they only run when you name them with `--only`.

## Review first (15)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.3 | MADB-10-000300 MariaDB must enforce approved authorizations for logical access to information and system resources in accordance with applicable access control policies. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; the next step depends on what the command shows |
| 1.14 | MADB-10-002000 The audit information produced by MariaDB must be protected from unauthorized read access. (Manual) | CIS marks it as Manual; it has a placeholder to fill in; it comes with an example to adapt |
| 1.15 | MADB-10-002100 The audit information produced by MariaDB must be protected from unauthorized modification. (Manual) | CIS marks it as Manual; it has a placeholder to fill in; it comes with an example to adapt |
| 1.16 | MADB-10-002200 The audit information produced by MariaDB must be protected from unauthorized deletion. (Manual) | CIS marks it as Manual; it has a placeholder to fill in; it comes with an example to adapt |
| 1.17 | MADB-10-002300 MariaDB must protect its audit features from unauthorized access. (Manual) | CIS marks it as Manual; it has a placeholder to fill in; it comes with an example to adapt |
| 1.18 | MADB-10-002400 MariaDB must protect its audit configuration from unauthorized modification. (Manual) | CIS marks it as Manual; it has a placeholder to fill in; it comes with an example to adapt |
| 1.19 | MADB-10-002500 MariaDB must protect its audit features from unauthorized removal. (Manual) | CIS marks it as Manual; it has a placeholder to fill in; it comes with an example to adapt |
| 1.25 | MADB-10-003100 Default demonstration and sample databases, database objects, and applications must be removed. (Automated) | it also needs file content or a setting that is not a command; it has alternatives or conditions |
| 1.35 | MADB-10-004100 MariaDB must enforce authorized access to all PKI private keys stored/used by the DBMS. (Automated) | it has a placeholder to fill in; it comes with an example to adapt |
| 1.38 | MADB-10-004400 MariaDB must use NIST FIPS 140-2/140-3 validated cryptographic modules for cryptographic operations. (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; it also needs file content or a setting that is not a command; a mistake can block sign-in or start-up |
| 1.45 | MADB-10-005200 MariaDB must protect the confidentiality and integrity of all information at rest. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command |
| 1.66 | MADB-10-008000 MariaDB must produce audit records of its enforcement of access restrictions associated with changes to the configuration of the DBMS or database(s). (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; it comes with an example to adapt |
| 1.67 | MADB-10-008100 MariaDB must disable network functions, ports, protocols, and services deemed by the organization to be nonsecure, in accord with the Ports, Protocols, and Services Management (PPSM) guidance. (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; it also needs file content or a setting that is not a command |
| 1.73 | MADB-10-008700 MariaDB must implement cryptographic mechanisms preventing the unauthorized disclosure of organization-defined information at rest on organization-defined information system components. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; it comes with an example to adapt |
| 1.77 | MADB-10-009200 When updates are applied to the MariaDB software, any software components that have been replaced or made unnecessary must be removed. (Manual) | CIS marks it as Manual; it has alternatives or conditions; it comes with an example to adapt; it removes software, so check that nothing needs it |

## Not in the scripts (92)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.1 | MADB-10-000100 MariaDB must limit the number of concurrent sessions to an organization-defined number per user for all accounts and/or account types. (Manual) | the benchmark gives no command |
| 1.2 | MADB-10-000200 MariaDB must integrate with an organization-level authentication/access mechanism providing account management and automation for all users, groups, roles, and any other principals. (Manual) | the benchmark gives no command |
| 1.4 | MADB-10-000400 MariaDB must protect against a user falsely repudiating having performed organization-defined actions. (Manual) | the benchmark gives no command |
| 1.5 | MADB-10-000500 MariaDB must provide audit record generation capability for DoD-defined auditable events within all DBMS/database components. (Manual) | the benchmark gives no command |
| 1.6 | MADB-10-000600 MariaDB must allow only the ISSM (or individuals or roles appointed by the ISSM) to select which auditable events are to be audited. (Manual) | the benchmark gives no command |
| 1.7 | MADB-10-000700 MariaDB must be able to generate audit records when privileges/permissions are retrieved. (Manual) | the benchmark gives no command |
| 1.8 | MADB-10-000800 MariaDB must be able to generate audit records when unsuccessful attempts to retrieve privileges/permissions occur. (Manual) | the benchmark gives no command |
| 1.9 | MADB-10-000900 MariaDB must initiate session auditing upon startup. (Manual) | the benchmark gives no command |
| 1.10 | MADB-10-001000 MariaDB must produce audit records containing sufficient information to establish what type of events occurred. (Manual) | the benchmark gives no command |
| 1.11 | MADB-10-001600 MariaDB must include additional, more detailed, organization-defined information in the audit records for audit events identified by type, location, or subject. (Manual) | the benchmark gives no command |
| 1.12 | MADB-10-001700 MariaDB must by default shut down upon audit failure, to include the unavailability of space for more audit log records; or must be configurable to shut down upon audit failure. (Manual) | the benchmark gives no command |
| 1.13 | MADB-10-001800 MariaDB must be configurable to overwrite audit log records, oldest first (First-In-First-Out - FIFO), in the event of unavailability of space for more audit log records. (Manual) | the benchmark gives no command |
| 1.20 | MADB-10-002600 MariaDB must limit privileges to change software modules, to include stored procedures, functions and triggers, and links to software external to the DBMS. (Manual) | the benchmark gives no command |
| 1.21 | MADB-10-002700 The MariaDB software installation account must be restricted to authorized users. (Manual) | the benchmark gives no command |
| 1.22 | MADB-10-002800 Database software, including MariaDB configuration files, must be stored in dedicated directories, separate from the host OS and other applications. (Manual) | the benchmark gives no command |
| 1.23 | MADB-10-002900 Database objects (including but not limited to tables, indexes, storage, stored procedures, functions, triggers, links to software external to MariaDB, etc.) must be owned by database/MariaDB ... (Manual) | the benchmark gives no command |
| 1.24 | MADB-10-003000 The role(s)/group(s) used to modify database structure (including but not necessarily limited to tables, indexes, storage, etc.) and logic modules (stored procedures, functions, triggers, links to ... (Manual) | the benchmark gives no command |
| 1.26 | MADB-10-003200 Unused database components, DBMS software, and database objects must be removed. (Manual) | the benchmark gives no command |
| 1.27 | MADB-10-003400 Access to external executables must be disabled or restricted. (Manual) | the benchmark gives no command |
| 1.28 | MADB-10-003500 MariaDB must be configured to prohibit or restrict the use of organization-defined functions, ports, protocols, and/or services, as defined in the PPSM CAL and vulnerability assessments. (Manual) | the benchmark gives no command |
| 1.29 | MADB-10-003600 MariaDB must uniquely identify and authenticate organizational users (or processes acting on behalf of organizational users). (Manual) | the benchmark gives no command |
| 1.30 | MADB-10-003700 If MariaDB authentication, using passwords, is employed, then MariaDB must enforce the DOD standards for password complexity. (Manual) | the benchmark gives no command |
| 1.31 | MADB-10-003750 If MariaDB authentication using passwords is employed, MariaDB must enforce the DOD standards for password lifetime. (Automated) | the benchmark gives no command |
| 1.32 | MADB-10-003800 If passwords are used for authentication, MariaDB must store only hashed, salted representations of passwords. (Manual) | the benchmark gives no command |
| 1.33 | MADB-10-003900 If passwords are used for authentication, MariaDB must transmit only encrypted representations of passwords. (Automated) | the benchmark gives no command |
| 1.34 | MADB-10-004000 MariaDB, when utilizing PKI-based authentication, must validate certificates by performing RFC 5280-compliant certification path validation. (Automated) | the benchmark gives no command |
| 1.36 | MADB-10-004200 MariaDB must map PKI ID to an associated user account. (Manual) | the benchmark gives no command |
| 1.37 | MADB-10-004300 MariaDB must obscure feedback of authentication information during the authentication process to protect the information from possible exploitation/use by unauthorized individuals. (Manual) | the benchmark gives no command |
| 1.39 | MADB-10-004500 The MariaDB must uniquely identify and authenticate nonorganizational users (or processes acting on behalf of nonorganizational users). (Manual) | the benchmark gives no command |
| 1.40 | MADB-10-004600 MariaDB must separate user functionality (including user interface services) from database management functionality. (Automated) | the benchmark gives no command |
| 1.41 | MADB-10-004700 MariaDB must invalidate session identifiers upon user logout or other session termination. (Automated) | the benchmark gives no command |
| 1.42 | MADB-10-004900 MariaDB must maintain the authenticity of communications sessions by guarding against man-in-the-middle attacks that guess at Session ID values. (Automated) | the benchmark gives no command |
| 1.43 | MADB-10-005000 MariaDB must fail to a secure state if system initialization fails, shutdown fails, or aborts fail. (Automated) | the benchmark gives no command |
| 1.44 | MADB-10-005100 In the event of a system failure, MariaDB must preserve any information necessary to determine cause of failure and any information necessary to return to operations with least disruption to mission ... (Automated) | the benchmark gives no command |
| 1.46 | MADB-10-005400 Database contents must be protected from unauthorized and unintended information transfer by enforcement of a data-transfer policy. (Manual) | the benchmark gives no command |
| 1.47 | MADB-10-005500 MariaDB must prevent unauthorized and unintended information transfer via shared system resources. (Manual) | the benchmark gives no command |
| 1.48 | MADB-10-005600 Access to database files must be limited to relevant processes and to authorized, administrative users. (Manual) | the benchmark gives no command |
| 1.49 | MADB-10-005700 MariaDB must check the validity of all data inputs except those specifically identified by the organization. (Manual) | the benchmark gives no command |
| 1.50 | MADB-10-005800 MariaDB and associated applications must reserve the use of dynamic code execution for situations that require it. (Manual) | the benchmark gives no command |
| 1.51 | MADB-10-005900 MariaDB and associated applications, when making use of dynamic code execution, must scan input data for invalid values that may indicate a code injection attack. (Manual) | the benchmark gives no command |
| 1.52 | MADB-10-006200 MariaDB must automatically terminate a user's session after organization-defined conditions or trigger events requiring session disconnect. (Manual) | the benchmark gives no command |
| 1.53 | MADB-10-006300 MariaDB must provide logout functionality to allow the user to manually terminate a session initiated by that user. (Manual) | the benchmark gives no command |
| 1.54 | MADB-10-006400 MariaDB must associate organization-defined types of security labels having organization-defined security label values with information in storage. (Manual) | the benchmark gives no command |
| 1.55 | MADB-10-006500 MariaDB must associate organization-defined types of security labels having organization-defined security label values with information in process. (Manual) | the benchmark gives no command |
| 1.56 | MADB-10-006600 MariaDB must associate organization-defined types of security labels having organization-defined security label values with information in transmission. (Manual) | the benchmark gives no command |
| 1.57 | MADB-10-006700 MariaDB must enforce discretionary access control policies, as defined by the data owner, over defined subjects, and objects. (Manual) | the benchmark gives no command |
| 1.58 | MADB-10-006800 MariaDB must prevent nonprivileged users from executing privileged functions, to include disabling, circumventing, or altering implemented security safeguards/countermeasures. (Manual) | the benchmark gives no command |
| 1.59 | MADB-10-006900 Execution of software modules (to include stored procedures, functions, and triggers) with elevated privileges must be restricted to necessary cases only. (Manual) | the benchmark gives no command |
| 1.60 | MADB-10-007300 MariaDB must allocate audit record storage capacity in accordance with organization-defined audit record storage requirements. (Manual) | the benchmark gives no command |
| 1.61 | MADB-10-007400 MariaDB must provide a warning to appropriate support staff when allocated audit record storage volume reaches 75 percent of maximum audit record storage capacity. (Manual) | the benchmark gives no command |
| 1.62 | MADB-10-007500 MariaDB must provide an immediate real-time alert to appropriate support staff of all audit failure events requiring real-time alerts. (Manual) | the benchmark gives no command |
| 1.63 | MADB-10-007600 MariaDB must record time stamps, in audit records and application data, that can be mapped to Coordinated Universal Time (UTC, formerly GMT). (Manual) | the benchmark gives no command |
| 1.64 | MADB-10-007800 MariaDB must prohibit user installation of logic modules (stored procedures, functions, triggers, views, etc.) without explicit privileged status. (Manual) | the benchmark gives no command |
| 1.65 | MADB-10-007900 MariaDB must enforce access restrictions associated with changes to the configuration of MariaDB or database(s). (Manual) | the benchmark gives no command |
| 1.68 | MADB-10-008200 MariaDB must require users to reauthenticate when organization-defined circumstances or situations require reauthentication. (Manual) | the benchmark gives no command |
| 1.69 | MADB-10-008300 MariaDB must prohibit the use of cached authenticators after an organization-defined time period. (Automated) | the benchmark gives no command |
| 1.70 | MADB-10-008400 MariaDB must use NSA-approved cryptography to protect classified information in accordance with the data owner's requirements. (Manual) | the benchmark gives no command |
| 1.71 | MADB-10-008500 MariaDB must only accept end entity certificates issued by DoD PKI or DoD-approved PKI Certification Authorities (CAs) for the establishment of all encrypted sessions. (Manual) | the benchmark gives no command |
| 1.72 | MADB-10-008600 MariaDB must implement cryptographic mechanisms to prevent unauthorized modification of organization-defined information at rest (to include, at a minimum, PII and classified information) on ... (Manual) | the benchmark gives no command |
| 1.74 | MADB-10-008900 MariaDB must maintain the confidentiality and integrity of information during preparation for transmission. (Manual) | the benchmark gives no command |
| 1.75 | MADB-10-009000 MariaDB must maintain the confidentiality and integrity of information during reception. (Manual) | the benchmark gives no command |
| 1.76 | MADB-10-009100 When invalid inputs are received, MariaDB must behave in a predictable and documented manner that reflects organizational and system objectives. (Manual) | the benchmark gives no command |
| 1.78 | MADB-10-009300 Security-relevant software updates to MariaDB must be installed within the time period directed by an authoritative source (e.g., IAVM, CTOs, DTMs, and STIGs). (Manual) | the benchmark gives no command |
| 1.79 | MADB-10-009400 MariaDB must be able to generate audit records when security objects are accessed. (Automated) | the benchmark gives no command |
| 1.80 | MADB-10-009500 MariaDB must generate audit records when unsuccessful attempts to access security objects occur. (Automated) | the benchmark gives no command |
| 1.81 | MADB-10-009600 MariaDB must generate audit records when categories of information (e.g., classification levels/security levels) are accessed. (Automated) | the benchmark gives no command |
| 1.82 | MADB-10-009700 MariaDB must generate audit records when unsuccessful attempts to access categories of information (e.g., classification levels/security levels) occur. (Manual) | the benchmark gives no command |
| 1.83 | MADB-10-009800 MariaDB must generate audit records when privileges/permissions are added. (Manual) | the benchmark gives no command |
| 1.84 | MADB-10-009900 MariaDB must generate audit records when unsuccessful attempts to add privileges/permissions occur. (Manual) | the benchmark gives no command |
| 1.85 | MADB-10-010000 MariaDB must generate audit records when privileges/permissions are modified. (Manual) | the benchmark gives no command |
| 1.86 | MADB-10-010100 MariaDB must generate audit records when unsuccessful attempts to modify privileges/permissions occur. (Manual) | the benchmark gives no command |
| 1.87 | MADB-10-010200 MariaDB must generate audit records when security objects are modified. (Automated) | the benchmark gives no command |
| 1.88 | MADB-10-010300 MariaDB must generate audit records when unsuccessful attempts to modify security objects occur. (Automated) | the benchmark gives no command |
| 1.89 | MADB-10-010400 MariaDB must generate audit records when categories of information (e.g., classification levels/security levels) are modified. (Manual) | the benchmark gives no command |
| 1.90 | MADB-10-010500 MariaDB must generate audit records when unsuccessful attempts to modify categories of information (e.g., classification levels/security levels) occur. (Manual) | the benchmark gives no command |
| 1.91 | MADB-10-010600 MariaDB must generate audit records when privileges/permissions are deleted. (Manual) | the benchmark gives no command |
| 1.92 | MADB-10-010700 MariaDB must generate audit records when unsuccessful attempts to delete privileges/permissions occur. (Manual) | the benchmark gives no command |
| 1.93 | MADB-10-010800 MariaDB must generate audit records when security objects are deleted. (Manual) | the benchmark gives no command |
| 1.94 | MADB-10-010900 MariaDB must generate audit records when unsuccessful attempts to delete security objects occur. (Manual) | the benchmark gives no command |
| 1.95 | MADB-10-011000 MariaDB must generate audit records when categories of information (e.g., classification levels/security levels) are deleted. (Manual) | the benchmark gives no command |
| 1.96 | MADB-10-011100 MariaDB must generate audit records when unsuccessful attempts to delete categories of information (e.g., classification levels/security levels) occur. (Manual) | the benchmark gives no command |
| 1.97 | MADB-10-011200 MariaDB must generate audit records when successful logons or connections occur. (Manual) | the benchmark gives no command |
| 1.98 | MADB-10-011300 MariaDB must generate audit records when unsuccessful logons or connection attempts occur. (Manual) | the benchmark gives no command |
| 1.99 | MADB-10-011400 MariaDB must generate audit records for all privileged activities or other system-level access. (Manual) | the benchmark gives no command |
| 1.100 | MADB-10-011500 MariaDB must generate audit records when unsuccessful attempts to execute privileged activities or other system-level access occur. (Manual) | the benchmark gives no command |
| 1.101 | MADB-10-011600 MariaDB must generate audit records showing starting and ending time for user access to the database(s). (Manual) | the benchmark gives no command |
| 1.102 | MADB-10-011700 MariaDB must generate audit records when concurrent logons/connections by the same user from different workstations occur. (Automated) | the benchmark gives no command |
| 1.103 | MADB-10-011800 MariaDB must be able to generate audit records when successful accesses to objects occur. (Manual) | the benchmark gives no command |
| 1.104 | MADB-10-011900 MariaDB must generate audit records when unsuccessful accesses to objects occur. (Manual) | the benchmark gives no command |
| 1.105 | MADB-10-012000 MariaDB must generate audit records for all direct access to the database(s). (Automated) | the benchmark gives no command |
| 1.106 | MADB-10-012400 MariaDB must off-load audit data to a separate log management facility (Manual) | the benchmark gives no command |
| 1.107 | MADB-10-012600 MariaDB products must be an enterprise version supported by the vendor. (Manual) | the benchmark gives no command |

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
