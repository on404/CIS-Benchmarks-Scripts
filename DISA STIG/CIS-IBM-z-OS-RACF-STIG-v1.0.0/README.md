# CIS IBM z OS RACF STIG Benchmark v1.0.0

Working files for the CIS IBM z OS RACF STIG Benchmark v1.0.0.

## Files

| File | What it is |
| --- | --- |
| `CIS_IBM_z_OS_RACF_STIG_Benchmark_v1.0.0.xlsx` | All 224 recommendations with their audit and remediation details |
| `CIS_IBM_z_OS_RACF_STIG_Benchmark_v1.0.0.json` | The same recommendations as JSON |
| `cat1_ibm_z_os_racf_stig_v1.txt` | System commands: 3 settings to review first |
| `cat2_ibm_z_os_racf_stig_v1.txt` | System commands: 43 settings to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| CAT I | 27 |
| CAT II | 195 |
| CAT III | 2 |

## Usage

```bash
python3 ../../tools/cis_commands.py cat1_ibm_z_os_racf_stig_v1.txt                 # list the settings
python3 ../../tools/cis_commands.py cat1_ibm_z_os_racf_stig_v1.txt --only 1.23,1.40   # print the commands to paste
```

Every setting is marked **review**, so nothing runs by itself: read it, replace the example names and `<...>` values, and test it on a test system. There is no undo, so save the current configuration first.
46 of the 224 recommendations have commands. The others are done in a console or need a decision: see `remediation.md`.

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
