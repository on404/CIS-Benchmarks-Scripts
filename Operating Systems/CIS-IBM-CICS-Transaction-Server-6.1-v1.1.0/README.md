# CIS IBM CICS Transaction Server 6.1 Benchmark v1.1.0

Working files for the CIS IBM CICS Transaction Server 6.1 Benchmark v1.1.0.

## Files

| File | What it is |
| --- | --- |
| `CIS_IBM_CICS_Transaction_Server_6.1_Benchmark_v1.1.0.xlsx` | All 8 recommendations with their audit and remediation details |
| `CIS_IBM_CICS_Transaction_Server_6.1_Benchmark_v1.1.0.json` | The same recommendations as JSON |
| `l1_ibm_cics_transaction_server_6_1_v1.txt` | System commands: 4 settings to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| L1 | 8 |

## Usage

```bash
python3 ../../tools/cis_commands.py l1_ibm_cics_transaction_server_6_1_v1.txt                 # list the settings
python3 ../../tools/cis_commands.py l1_ibm_cics_transaction_server_6_1_v1.txt --only 1.2.1,1.2.2   # print the commands to paste
```

Every setting is marked **review**, so nothing runs by itself: read it, replace the example names and `<...>` values, and test it on a test system. There is no undo, so save the current configuration first.
4 of the 8 recommendations have commands. The others are done in a console or need a decision: see `remediation.md`.

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
