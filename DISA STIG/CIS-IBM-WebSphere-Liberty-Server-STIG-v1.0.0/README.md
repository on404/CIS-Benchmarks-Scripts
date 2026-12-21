# CIS IBM WebSphere Liberty Server STIG Benchmark v1.0.0

Working files for the CIS IBM WebSphere Liberty Server STIG Benchmark v1.0.0.

## Files

| File | What it is |
| --- | --- |
| `CIS_IBM_WebSphere_Liberty_Server_STIG_Benchmark_v1.0.0.xlsx` | All 29 recommendations with their audit and remediation details |
| `CIS_IBM_WebSphere_Liberty_Server_STIG_Benchmark_v1.0.0.json` | The same recommendations as JSON |
| `cat1_ibm_websphere_liberty_server_stig_v1.sh` | Shell script: 0 ready to run, 1 to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| CAT I | 6 |
| CAT II | 23 |

## Requirements

- Run it on the computer where IBM WebSphere Liberty Server STIG is installed
- Bash and sudo rights

## Usage

Test on a virtual machine or take a backup first. Without `--apply` nothing is changed.

```bash
./cat1_ibm_websphere_liberty_server_stig_v1.sh --show                 # list the settings and their commands
sudo ./cat1_ibm_websphere_liberty_server_stig_v1.sh --apply           # run the ready settings
sudo ./cat1_ibm_websphere_liberty_server_stig_v1.sh --apply --only ID # run one setting, also a review one
./cat1_ibm_websphere_liberty_server_stig_v1.sh --check                 # audit: what passes and fails, nothing changed
sudo ./cat1_ibm_websphere_liberty_server_stig_v1.sh --undo BACKUP --apply # undo a run from its backup folder
```

Each script holds only its own level.
`remediation.md` has the full steps, including those done in a console or a settings file.

`--apply` saves a copy of `/etc` first and prints the `--undo` command. `--check` tests the settings that have a check and lists the rest to check by hand. **Ready** settings run with `--apply`. **Review** settings need a decision or could lock you out, so they only run when you name them with `--only`.

## Review first (1)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.18 | IBMW-LS-000520 The WebSphere Liberty Server must use FIPS 140-2 approved encryption modules when authenticating users and processes. (Manual) | CIS marks it as Manual; a file has to be edited; FIPS mode can stop software and remote connections from working |

## Not in the scripts (28)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.1 | IBMW-LS-000010 Maximum in-memory session count must be set according to application requirements. (Manual) | the benchmark gives no command |
| 1.2 | IBMW-LS-000020 The WebSphere Liberty Server Quality of Protection (QoP) must be set to use TLSv1.2 or higher. (Manual) | the benchmark gives no command |
| 1.3 | IBMW-LS-000030 Security cookies must be set to HTTPOnly. (Manual) | the benchmark gives no command |
| 1.4 | IBMW-LS-000040 The WebSphere Liberty Server must log remote session and security activity. (Manual) | the benchmark gives no command |
| 1.5 | IBMW-LS-000050 Users in the REST API admin role must be authorized. (Manual) | the benchmark gives no command |
| 1.6 | IBMW-LS-000230 The WebSphere Liberty Server must be configured to offload logs to a centralized system. (Manual) | the benchmark gives no command |
| 1.7 | IBMW-LS-000260 The WebSphere Liberty Server must protect log information from unauthorized access or changes. (Manual) | the benchmark gives no command |
| 1.8 | IBMW-LS-000280 The WebSphere Liberty Server must protect log tools from unauthorized access. (Manual) | the benchmark gives no command |
| 1.9 | IBMW-LS-000320 The WebSphere Liberty Server must be configured to encrypt log information. (Manual) | the benchmark gives no command |
| 1.10 | IBMW-LS-000340 The WebSphere Liberty Server must protect software libraries from unauthorized access. (Manual) | the benchmark gives no command |
| 1.11 | IBMW-LS-000370 The WebSphere Liberty Server must prohibit or restrict the use of nonsecure ports, protocols, modules, and/or services as defined in the PPSM CAL and vulnerability assessments. (Manual) | the benchmark gives no command |
| 1.12 | IBMW-LS-000380 The WebSphere Liberty Server must use an LDAP user registry. (Manual) | the benchmark gives no command |
| 1.13 | IBMW-LS-000381 Basic Authentication must be disabled. (Manual) | the benchmark gives no command |
| 1.14 | IBMW-LS-000390 Multifactor authentication for network access to privileged accounts must be used. (Manual) | the benchmark gives no command |
| 1.15 | IBMW-LS-000440 The WebSphere Liberty Server must store only encrypted representations of user passwords. (Manual) | the benchmark gives no command |
| 1.16 | IBMW-LS-000450 The WebSphere Liberty Server must use TLS-enabled LDAP. (Manual) | the benchmark gives no command |
| 1.17 | IBMW-LS-000500 The WebSphere Liberty Server must use DoD-issued/signed certificates. (Manual) | the benchmark gives no command |
| 1.19 | IBMW-LS-000720 HTTP session timeout must be configured. (Manual) | the benchmark gives no command |
| 1.20 | IBMW-LS-000770 Application security must be enabled on the WebSphere Liberty Server. (Manual) | the benchmark gives no command |
| 1.21 | IBMW-LS-000790 Users in a reader-role must be authorized. (Manual) | the benchmark gives no command |
| 1.22 | IBMW-LS-000830 The WebSphere Liberty Server must allocate JVM log record storage capacity in accordance with organization-defined log record storage requirements. (Manual) | the benchmark gives no command |
| 1.23 | IBMW-LS-000910 The server.xml file must be protected from unauthorized modification. (Manual) | the benchmark gives no command |
| 1.24 | IBMW-LS-000970 The WebSphere Liberty Server must prohibit the use of cached authenticators after an organization-defined time period. (Manual) | the benchmark gives no command |
| 1.25 | IBMW-LS-001050 The WebSphere Liberty Server LTPA keys password must be changed. (Manual) | the benchmark gives no command |
| 1.26 | IBMW-LS-001110 The WebSphere Liberty Server must remove all export ciphers to protect the confidentiality and integrity of transmitted information. (Manual) | the benchmark gives no command |
| 1.27 | IBMW-LS-001120 The WebSphere Liberty Server must be configured to use HTTPS only. (Manual) | the benchmark gives no command |
| 1.28 | IBMW-LS-001170 The WebSphere Liberty Server must install security-relevant software updates within the time period directed by an authoritative source. (Manual) | the benchmark gives no command |
| 1.29 | IBMW-LS-001190 The WebSphere Liberty Server must generate log records for authentication and authorization events. (Manual) | the benchmark gives no command |

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
