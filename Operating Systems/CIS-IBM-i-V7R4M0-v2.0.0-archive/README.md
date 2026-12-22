# CIS IBM i V7R4M0 Benchmark v2.0.0 (archived)

Working files for the CIS IBM i V7R4M0 Benchmark v2.0.0 (archived).

## Files

| File | What it is |
| --- | --- |
| `CIS_IBM_i_V7R4M0_Benchmark_v2.0.0_ARCHIVE.xlsx` | All 118 recommendations with their audit and remediation details |
| `CIS_IBM_i_V7R4M0_Benchmark_v2.0.0_ARCHIVE.json` | The same recommendations as JSON |
| `l1_ibm_i_v7r4m0_v2.txt` | System commands: 57 settings to review first |
| `l2_ibm_i_v7r4m0_v2.txt` | System commands: 27 settings to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| L1 | 88 |
| L2 | 30 |

## Usage

```bash
python3 ../../tools/cis_commands.py l1_ibm_i_v7r4m0_v2.txt                 # list the settings
python3 ../../tools/cis_commands.py l1_ibm_i_v7r4m0_v2.txt --only 4.1,4.2   # print the commands to paste
```

Every setting is marked **review**, so nothing runs by itself: read it, replace the example names and `<...>` values, and test it on a test system. There is no undo, so save the current configuration first.
84 of the 118 recommendations have commands. The others are done in a console or need a decision: see `remediation.md`.

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
