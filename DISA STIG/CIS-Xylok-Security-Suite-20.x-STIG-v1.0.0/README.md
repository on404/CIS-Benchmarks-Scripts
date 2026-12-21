# CIS Xylok Security Suite 20.x STIG Benchmark v1.0.0

Working files for the CIS Xylok Security Suite 20.x STIG Benchmark v1.0.0.

## Files

| File | What it is |
| --- | --- |
| `CIS_Xylok_Security_Suite_20.x_STIG_Benchmark_v1.0.0.xlsx` | All 19 recommendations with their audit and remediation details |
| `CIS_Xylok_Security_Suite_20.x_STIG_Benchmark_v1.0.0.json` | The same recommendations as JSON |
| `cat2_xylok_security_suite_20_x_stig_v1.sh` | Shell script: 0 ready to run, 2 to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| CAT I | 6 |
| CAT II | 13 |

## Requirements

- Run it on the computer where Xylok Security Suite 20.x STIG is installed
- Bash and sudo rights

## Usage

Test on a virtual machine or take a backup first. Without `--apply` nothing is changed.

```bash
./cat2_xylok_security_suite_20_x_stig_v1.sh --show                 # list the settings and their commands
sudo ./cat2_xylok_security_suite_20_x_stig_v1.sh --apply           # run the ready settings
sudo ./cat2_xylok_security_suite_20_x_stig_v1.sh --apply --only ID # run one setting, also a review one
./cat2_xylok_security_suite_20_x_stig_v1.sh --check                 # audit: what passes and fails, nothing changed
sudo ./cat2_xylok_security_suite_20_x_stig_v1.sh --undo BACKUP --apply # undo a run from its backup folder
```

Each script holds only its own level.
`remediation.md` has the full steps, including those done in a console or a settings file.

`--apply` saves a copy of `/etc` first and prints the `--undo` command. `--check` tests the settings that have a check and lists the rest to check by hand. **Ready** settings run with `--apply`. **Review** settings need a decision or could lock you out, so they only run when you name them with `--only`.

## Review first (2)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.13 | XYLK-20-000161 The Xylok Security Suite configuration file must be protected. (Manual) | CIS marks it as Manual |
| 1.19 | XYLK-20-000334 Xylok Security Suite must protect application-specific data. (Manual) | CIS marks it as Manual |

## Not in the scripts (17)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.1 | XYLK-20-000001 Xylok Security Suite must limit system resources consumed by the application. (Manual) | the benchmark gives no command |
| 1.2 | XYLK-20-000003 Xylok Security Suite must initiate a session lock after a 15-minute period of inactivity. (Manual) | the benchmark gives no command |
| 1.3 | XYLK-20-000005 Xylok Security Suite must expire a session upon browser closing. (Manual) | the benchmark gives no command |
| 1.4 | XYLK-20-000006 Xylok Security Suite must prevent access except through HTTPS. (Manual) | the benchmark gives no command |
| 1.5 | XYLK-20-000009 Xylok Security Suite must use a centralized user management solution. (Manual) | the benchmark gives no command |
| 1.6 | XYLK-20-000020 Xylok Security Suite must display the Standard Mandatory DOD Notice and Consent Banner before granting access. (Manual) | the benchmark gives no command |
| 1.7 | XYLK-20-000043 Xylok Security Suite must protect audit information from any type of unauthorized access. (Manual) | the benchmark gives no command |
| 1.8 | XYLK-20-000051 Xylok Security Suite must be running a supported version. (Manual) | the benchmark gives no command |
| 1.9 | XYLK-20-000052 The Xylok Security Suite READONLY configuration must be True. (Manual) | the benchmark gives no command |
| 1.10 | XYLK-20-000053 Xylok Security Suite must disable nonessential capabilities. (Manual) | the benchmark gives no command |
| 1.11 | XYLK-20-000109 The Xylok Security Suite configuration for DEBUG must be False. (Manual) | the benchmark gives no command |
| 1.12 | XYLK-20-000137 Xylok Security Suite must not allow local user or groups. (Manual) | the benchmark gives no command |
| 1.14 | XYLK-20-000162 Xylok Security Suite must audit the enforcement actions used to restrict access associated with changes to it. (Manual) | the benchmark gives no command |
| 1.15 | XYLK-20-000191 Xylok Security Suite must only allow the use of DOD Public Key Infrastructure (PKI) established certificate authorities (CAs) for verification of the establishment of protected sessions. (Manual) | the benchmark gives no command |
| 1.16 | XYLK-20-000199 Xylok Security Suite must maintain the confidentiality and disable the use of SMTP. (Manual) | the benchmark gives no command |
| 1.17 | XYLK-20-000244 Xylok Security Suite must use a valid DOD-issued certification. (Manual) | the benchmark gives no command |
| 1.18 | XYLK-20-000291 Xylok Security Suite must use a central log server for auditing records. (Manual) | the benchmark gives no command |

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
