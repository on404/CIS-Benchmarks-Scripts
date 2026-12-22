# CIS IBM i V7R3M0 Benchmark v1.0.0 (archived)

Working files for the CIS IBM i V7R3M0 Benchmark v1.0.0 (archived).

## Files

| File | What it is |
| --- | --- |
| `CIS_IBM_i_V7R3M0_Benchmark_v1.0.0_ARCHIVE.xlsx` | All 106 recommendations with their audit and remediation details |
| `CIS_IBM_i_V7R3M0_Benchmark_v1.0.0_ARCHIVE.json` | The same recommendations as JSON |
| `l1_ibm_i_v7r3m0_v1.txt` | System commands: 52 settings to review first |
| `l2_ibm_i_v7r3m0_v1.txt` | System commands: 25 settings to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| L1 | 79 |
| L2 | 27 |

## Usage

```bash
python3 ../../tools/cis_commands.py l1_ibm_i_v7r3m0_v1.txt                 # list the settings
python3 ../../tools/cis_commands.py l1_ibm_i_v7r3m0_v1.txt --only 3.1,3.2   # print the commands to paste
```

Every setting is marked **review**, so nothing runs by itself: read it, replace the example names and `<...>` values, and test it on a test system. There is no undo, so save the current configuration first.
77 of the 106 recommendations have commands. The others are done in a console or need a decision: see `remediation.md`.

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
