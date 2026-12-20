# CIS Tanium 7.x STIG Benchmark v1.0.0

Working files for the CIS Tanium 7.x STIG Benchmark v1.0.0.

## Files

| File | What it is |
| --- | --- |
| `CIS_Tanium_7.x_STIG_Benchmark_v1.0.0.xlsx` | All 99 recommendations with their audit and remediation details |
| `CIS_Tanium_7.x_STIG_Benchmark_v1.0.0.json` | The same recommendations as JSON |
| `cat2_tanium_7_x_stig_v1.sh` | Shell script: 0 ready to run, 1 to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| CAT I | 4 |
| CAT II | 95 |

## Requirements

- Run it on the computer where Tanium 7.x STIG is installed
- Bash and sudo rights

## Usage

Test on a virtual machine or take a backup first. Without `--apply` nothing is changed.

```bash
./cat2_tanium_7_x_stig_v1.sh --show                 # list the settings and their commands
sudo ./cat2_tanium_7_x_stig_v1.sh --apply           # run the ready settings
sudo ./cat2_tanium_7_x_stig_v1.sh --apply --only ID # run one setting, also a review one
```

Each script holds only its own level.
`remediation.md` has the full steps, including those done in a console or a settings file.

**Ready** settings run with `--apply`. **Review** settings need a decision or could lock you out, so they only run when you name them with `--only`.

## Review first (1)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.57 | TANS-DB-000004 The Tanium Server installer's account database permissions must be reduced to an appropriate level. (Manual) | CIS marks it as Manual; it has a placeholder to fill in |

## Not in the scripts (98)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.1 | TANS-00-000155 The Tanium application must be configured to send audit records from multiple components within the system to a central location for review and analysis. (Manual) | the benchmark gives no command |
| 1.2 | TANS-00-001025 The application must, at a minimum, offload interconnected systems in real time and offload standalone systems weekly. (Manual) | the benchmark gives no command |
| 1.3 | TANS-00-001055 Tanium Client processes must be excluded from On-Access scan. (Manual) | the benchmark gives no command |
| 1.4 | TANS-00-001065 The Tanium application must be configured for LDAP user/group synchronization to map the authenticated identity to the individual user or group account for PKI-based authentication. (Manual) | the benchmark gives no command |
| 1.5 | TANS-00-001075 The Tanium application must uniquely identify and authenticate nonorganizational users (or processes acting on behalf of nonorganizational users). (Manual) | the benchmark gives no command |
| 1.6 | TANS-00-001120 The Tanium application must separate user functionality (including user interface services) from information system management functionality. (Manual) | the benchmark gives no command |
| 1.7 | TANS-00-001155 The Tanium Server and Client applications must have logging enabled. (Manual) | the benchmark gives no command |
| 1.8 | TANS-00-001165 The Tanium application must restrict the ability of individuals to use information systems to launch organization-defined denial-of-service (DoS) attacks against other information systems. (Manual) | the benchmark gives no command |
| 1.9 | TANS-00-001170 The Tanium application must manage bandwidth throttles to limit the effects of information flooding types of denial-of-service (DoS) attacks. (Manual) | the benchmark gives no command |
| 1.10 | TANS-00-001185 The Tanium application must generate error messages that provide information necessary for corrective actions without revealing information that could be exploited by adversaries. (Manual) | the benchmark gives no command |
| 1.11 | TANS-00-001190 The Tanium application must reveal error messages only to the information system security officer (ISSO), information system security manager (ISSM), and system administrator (SA). (Manual) | the benchmark gives no command |
| 1.12 | TANS-00-001195 The Tanium application must employ automated mechanisms to determine the state of information system components with regard to flaw remediation using the following frequency: continuously, where HBSS is used; 30 days, for any additional internal network scans not covered by HBSS; and annually, for external scans by Computer Network Defense Service Provider (CNDSP). (Manual) | the benchmark gives no command |
| 1.13 | TANS-00-001305 The Tanium application must allocate audit record storage capacity in accordance with organization-defined audit record storage requirements. (Manual) | the benchmark gives no command |
| 1.14 | TANS-00-001310 The Tanium application must offload audit records onto a different system or media than the system being audited. (Manual) | the benchmark gives no command |
| 1.15 | TANS-00-001315 The Tanium application must provide an immediate warning to the system administrator and information system security officer (at a minimum) when allocated audit record storage volume reaches 75% of repository maximum audit record storage capacity. (Manual) | the benchmark gives no command |
| 1.16 | TANS-00-001320 The Tanium application must provide an immediate real-time alert to the system administrator and information system security officer, at a minimum, of all audit failure events requiring real-time alerts. (Manual) | the benchmark gives no command |
| 1.17 | TANS-00-001385 The Tanium application must prohibit user installation of software without explicit privileged status. (Manual) | the benchmark gives no command |
| 1.18 | TANS-00-001395 The application must enforce access restrictions associated with changes to application configuration. (Manual) | the benchmark gives no command |
| 1.19 | TANS-00-001405 The application must employ a deny-all, permit-by-exception (allowlist) policy to allow the execution of authorized software programs. (Manual) | the benchmark gives no command |
| 1.20 | TANS-00-001420 The Tanium application must accept Personal Identity Verification (PIV) credentials. (Manual) | the benchmark gives no command |
| 1.21 | TANS-00-001425 The Tanium application must electronically verify Personal Identity Verification (PIV) credentials. (Manual) | the benchmark gives no command |
| 1.22 | TANS-00-001455 The Tanium application must accept Personal Identity Verification (PIV) credentials from other federal agencies. (Manual) | the benchmark gives no command |
| 1.23 | TANS-00-001565 The Tanium application must install security-relevant software updates within the time period directed by an authoritative source (e.g., IAVM, CTOs, DTMs, and STIGs). (Manual) | the benchmark gives no command |
| 1.24 | TANS-00-001600 Tanium must alert the ISSO, ISSM, and other individuals designated by the local organization when the following Indicators of Compromise (IOCs) or potential compromise are detected: real-time intrusion detection; threats identified by authoritative sources (e.g., CTOs); and Category I, II, IV, and VII incidents in accordance with CJCSM 6510.01B. (Manual) | the benchmark gives no command |
| 1.25 | TANS-00-001750 Tanium Server processes must be excluded from On-Access scan. (Manual) | the benchmark gives no command |
| 1.26 | TANS-00-001780 The Tanium application must authenticate endpoint devices (servers) before establishing a local, remote, and/or network connection using bidirectional authentication that is cryptographically based. (Manual) | the benchmark gives no command |
| 1.27 | TANS-CL-000001 The Tanium endpoint must have the Tanium Server's pki.db in its installation. (Manual) | the benchmark gives no command |
| 1.28 | TANS-CL-000002 Access to Tanium logs on each endpoint must be restricted by permissions. (Manual) | the benchmark gives no command |
| 1.29 | TANS-CL-000003 The Tanium cryptographic signing capabilities must be enabled on the Tanium Clients to safeguard the authenticity of communications sessions when answering requests from the Tanium Server. (Manual) | the benchmark gives no command |
| 1.30 | TANS-CL-000004 Firewall rules must be configured on the Tanium endpoints for client-to-server communications. (Manual) | the benchmark gives no command |
| 1.31 | TANS-CL-000005 Control of the Tanium Client service must be restricted to SYSTEM access only for all managed clients. (Manual) | the benchmark gives no command |
| 1.32 | TANS-CL-000006 The ability to uninstall the Tanium Client service must be disabled on all managed clients. (Manual) | the benchmark gives no command |
| 1.33 | TANS-CL-000007 The permissions on the Tanium Client directory must be restricted to only the SYSTEM account on all managed clients. (Manual) | the benchmark gives no command |
| 1.34 | TANS-CL-000008 Tanium Client directory and subsequent files must be excluded from On-Access scan. (Manual) | the benchmark gives no command |
| 1.35 | TANS-CL-000014 Tanium endpoint files must be excluded from host-based intrusion prevention system (HIPS) intervention. (Manual) | the benchmark gives no command |
| 1.36 | TANS-CN-000001 The Tanium application must retain the session lock until the user reestablishes access using established identification and authentication procedures. (Manual) | the benchmark gives no command |
| 1.37 | TANS-CN-000002 The Tanium Application Server must be configured with a connector to sync to Microsoft Active Directory for account management functions. (Manual) | the benchmark gives no command |
| 1.38 | TANS-CN-000003 The Tanium Application Server must be configured to only use LDAP for account management functions. (Manual) | the benchmark gives no command |
| 1.39 | TANS-CN-000004 Tanium Computer Groups must be used to restrict console users from effecting changes to unauthorized computers. (Manual) | the benchmark gives no command |
| 1.40 | TANS-CN-000005 Documentation identifying Tanium console users, their respective User Groups, Computer Groups, and Roles must be maintained. (Manual) | the benchmark gives no command |
| 1.41 | TANS-CN-000006 The Tanium application must be configured to use Tanium User Groups in a manner consistent with the model outlined in the environment's system documentation. (Manual) | the benchmark gives no command |
| 1.42 | TANS-CN-000008 Documentation identifying Tanium console users and their respective Computer Group rights must be maintained. (Manual) | the benchmark gives no command |
| 1.43 | TANS-CN-000010 Multifactor authentication must be enabled on the Tanium Server for network access with privileged accounts. (Manual) | the benchmark gives no command |
| 1.44 | TANS-CN-000014 Firewall rules must be configured on the Tanium Server for Console-to-Server communications. (Manual) | the benchmark gives no command |
| 1.45 | TANS-CN-000015 The publicly accessible Tanium application must display the Standard Mandatory DoD Notice and Consent Banner before granting access to the application. (Manual) | the benchmark gives no command |
| 1.46 | TANS-CN-000016 The Tanium application must alert the information system security officer and system administrator (at a minimum) in the event of an audit processing failure. (Manual) | the benchmark gives no command |
| 1.47 | TANS-CN-000019 Tanium must notify system administrator and information system security officer (ISSO) when accounts are created. (Manual) | the benchmark gives no command |
| 1.48 | TANS-CN-000020 Tanium must notify system administrators and the information system security officer (ISSO) when accounts are modified. (Manual) | the benchmark gives no command |
| 1.49 | TANS-CN-000021 Tanium must notify the system administrator and information system security officer (ISSO) of account enabling actions. (Manual) | the benchmark gives no command |
| 1.50 | TANS-CN-000027 Multifactor authentication must be enabled and enforced on the Tanium Server for all access and all accounts. (Manual) | the benchmark gives no command |
| 1.51 | TANS-CN-000032 Tanium must notify system administrators and the information system security officer (ISSO) for account disabling actions. (Manual) | the benchmark gives no command |
| 1.52 | TANS-CN-000033 Tanium must notify system administrators and the information system security officer (ISSO) for account removal actions. (Manual) | the benchmark gives no command |
| 1.53 | TANS-CN-000036 The Tanium application must prohibit user installation, modification, or deletion of software without explicit privileged status. (Manual) | the benchmark gives no command |
| 1.54 | TANS-DB-000001 The Tanium database(s) must be installed on a separate system. (Manual) | the benchmark gives no command |
| 1.55 | TANS-DB-000002 The Tanium application database must be dedicated to only the Tanium application. (Manual) | the benchmark gives no command |
| 1.56 | TANS-DB-000003 The access to the Tanium SQL database must be restricted. Only the designated database administrator(s) can have elevated privileges to the Tanium SQL database. (Manual) | the benchmark gives no command |
| 1.58 | TANS-DB-000005 Firewall rules must be configured on the Tanium Server for server-to-database communications. (Manual) | the benchmark gives no command |
| 1.59 | TANS-SV-000002 The Tanium Application Server console must be configured to initiate a session lock after a 15-minute period of inactivity. (Manual) | the benchmark gives no command |
| 1.60 | TANS-SV-000003 Tanium Trusted Content providers must be documented. (Manual) | the benchmark gives no command |
| 1.61 | TANS-SV-000004 Content providers must provide their public key to the Tanium administrator to import for validating signed content. (Manual) | the benchmark gives no command |
| 1.62 | TANS-SV-000005 Tanium public keys of content providers must be validated against documented trusted content providers. (Manual) | the benchmark gives no command |
| 1.63 | TANS-SV-000006 The Tanium Action Approval feature must be enabled for two-person integrity when deploying actions to endpoints. (Manual) | the benchmark gives no command |
| 1.64 | TANS-SV-000007 The Tanium documentation identifying recognized and trusted indicator of compromise (IOC) streams must be maintained. (Manual) | the benchmark gives no command |
| 1.65 | TANS-SV-000008 Tanium Threat Response must be configured to receive IOC streams only from trusted sources. (Manual) | the benchmark gives no command |
| 1.66 | TANS-SV-000010 The Tanium applications must be configured to filter audit records for events of interest based on organization-defined criteria. (Manual) | the benchmark gives no command |
| 1.67 | TANS-SV-000014 The Tanium cryptographic signing capabilities must be enabled on the Tanium Server. (Manual) | the benchmark gives no command |
| 1.68 | TANS-SV-000015 The Tanium Server must be configured to allow only signed content to be imported. (Manual) | the benchmark gives no command |
| 1.69 | TANS-SV-000016 All installation files originally downloaded to the Tanium Server must be configured to download to a location other than the Tanium Server directory. (Manual) | the benchmark gives no command |
| 1.70 | TANS-SV-000017 Firewall rules must be configured on the Tanium Server for client-to-server communications. (Manual) | the benchmark gives no command |
| 1.71 | TANS-SV-000018 Firewall rules must be configured on the Tanium Zone Server for Client-to-Zone Server communications. (Manual) | the benchmark gives no command |
| 1.72 | TANS-SV-000019 The Tanium Application Server must be configured to prohibit or restrict the use of organization-defined functions, ports, protocols, and/or services, as defined in the PPSM Category Assurance List (CAL) and vulnerability assessments. (Manual) | the benchmark gives no command |
| 1.73 | TANS-SV-000020 The Tanium Server certificates must have Extended Key Usage entries for the serverAuth object TLS Web Server Authentication and the clientAuth object TLS Web Client Authentication. (Manual) | the benchmark gives no command |
| 1.74 | TANS-SV-000024 The Tanium Server directory must be restricted with appropriate permissions. (Manual) | the benchmark gives no command |
| 1.75 | TANS-SV-000025 The Tanium Server http directory and subdirectories must be restricted with appropriate permissions. (Manual) | the benchmark gives no command |
| 1.76 | TANS-SV-000026 The permissions on the Tanium Server registry keys must be restricted to only the Tanium service account and the [Tanium Admins] group. (Manual) | the benchmark gives no command |
| 1.77 | TANS-SV-000027 The Tanium Server Logs and TDL_Logs directories must be restricted with appropriate permissions. (Manual) | the benchmark gives no command |
| 1.78 | TANS-SV-000031 Firewall rules must be configured on the Tanium module server to allow Server-to-Module Server communications from the Tanium Server. (Manual) | the benchmark gives no command |
| 1.79 | TANS-SV-000032 Firewall rules must be configured on the Tanium Server for Server-to-Module Server communications. (Manual) | the benchmark gives no command |
| 1.80 | TANS-SV-000033 Firewall rules must be configured on the Tanium Server for Server-to-Zone Server communications. (Manual) | the benchmark gives no command |
| 1.81 | TANS-SV-000035 The SSLHonorCipherOrder must be configured to disable weak encryption algorithms on the Tanium Server. (Manual) | the benchmark gives no command |
| 1.82 | TANS-SV-000036 The Tanium Server certificate must be signed by a DoD certificate authority (CA). (Manual) | the benchmark gives no command |
| 1.83 | TANS-SV-000040 Tanium Server directory and subsequent files must be excluded from On-Access scan. (Manual) | the benchmark gives no command |
| 1.84 | TANS-SV-000044 The SSLCipherSuite must be configured to disable weak encryption algorithms on the Tanium Server. (Manual) | the benchmark gives no command |
| 1.85 | TANS-SV-000045 The Tanium "max_soap_sessions_total" setting must be explicitly enabled to limit the number of simultaneous sessions. (Manual) | the benchmark gives no command |
| 1.86 | TANS-SV-000046 The Tanium "max_soap_sessions_per_user" setting must be explicitly enabled to limit the number of simultaneous sessions. (Manual) | the benchmark gives no command |
| 1.87 | TANS-SV-000048 The Tanium documentation identifying recognized and trusted folders for Threat Response Local Directory Source must be maintained. (Manual) | the benchmark gives no command |
| 1.88 | TANS-SV-000049 The Tanium Threat Response Local Directory Source must be configured to restrict access to only authorized maintainers of threat intel. (Manual) | the benchmark gives no command |
| 1.89 | TANS-SV-000050 The Tanium documentation identifying recognized and trusted Security Content Automation Protocol (SCAP) sources must be maintained. (Manual) | the benchmark gives no command |
| 1.90 | TANS-SV-000051 The Tanium documentation identifying recognized and trusted Open Vulnerability and Assessment Language (OVAL) feeds must be maintained. (Manual) | the benchmark gives no command |
| 1.91 | TANS-SV-000052 Tanium Comply must be configured to receive Security Content Automation Protocol (SCAP) content only from trusted sources. (Manual) | the benchmark gives no command |
| 1.92 | TANS-SV-000053 Tanium Comply must be configured to receive Open Vulnerability and Assessment Language (OVAL) feeds only from trusted sources. (Manual) | the benchmark gives no command |
| 1.93 | TANS-SV-000062 The Tanium application must limit the bandwidth used in communicating with endpoints to prevent a denial-of-service (DoS) condition at the server. (Manual) | the benchmark gives no command |
| 1.94 | TANS-SV-000065 Tanium Server files must be excluded from host-based intrusion prevention intervention. (Manual) | the benchmark gives no command |
| 1.95 | TANS-SV-000067 The Tanium application must set an inactive timeout for sessions. (Manual) | the benchmark gives no command |
| 1.96 | TANS-SV-000068 The Tanium application service must be protected from being stopped by a nonprivileged user. (Manual) | the benchmark gives no command |
| 1.97 | TANS-SV-000070 The Tanium Application, SQL, and Module servers must all be configured to communicate using TLS 1.2 Strict Only. (Manual) | the benchmark gives no command |
| 1.98 | TANS-SV-000101 The SchUseStrongCrypto registry value must be set. (Manual) | the benchmark gives no command |
| 1.99 | TANS-SV-000107 The SSLCipherSuite registry value must be set. (Manual) | the benchmark gives no command |

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
