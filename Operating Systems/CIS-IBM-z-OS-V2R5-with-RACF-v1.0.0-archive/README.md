# CIS IBM z OS V2R5 with RACF Benchmark v1.0.0 (archived)

Working files for the CIS IBM z OS V2R5 with RACF Benchmark v1.0.0 (archived).

## Files

| File | What it is |
| --- | --- |
| `CIS_IBM_z_OS_V2R5_with_RACF_Benchmark_v1.0.0_ARCHIVE.xlsx` | All 219 recommendations with their audit and remediation details |
| `CIS_IBM_z_OS_V2R5_with_RACF_Benchmark_v1.0.0_ARCHIVE.json` | The same recommendations as JSON |
| `l1_ibm_z_os_v2r5_with_racf_v1.txt` | System commands: 84 settings to review first |
| `l2_ibm_z_os_v2r5_with_racf_v1.txt` | System commands: 1 settings to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| L1 | 215 |
| L1 , L2 | 3 |
| L2 | 1 |

## Usage

```bash
python3 ../../tools/cis_commands.py l1_ibm_z_os_v2r5_with_racf_v1.txt                 # list the settings
python3 ../../tools/cis_commands.py l1_ibm_z_os_v2r5_with_racf_v1.txt --only 1.1.1,1.1.2   # print the commands to paste
```

Every setting is marked **review**, so nothing runs by itself: read it, replace the example names and `<...>` values, and test it on a test system. There is no undo, so save the current configuration first.
85 of the 219 recommendations have commands. The others are done in a console or need a decision: see `remediation.md`.

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
