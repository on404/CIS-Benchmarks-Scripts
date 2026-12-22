# CIS Fortigate 7.0.x Benchmark v1.4.0 (archived)

Working files for the CIS Fortigate 7.0.x Benchmark v1.4.0 (archived).

## Files

| File | What it is |
| --- | --- |
| `CIS_FortiGate_7.0.x_Benchmark_v1.4.0_ARCHIVE.xlsx` | All 56 recommendations with their audit and remediation details |
| `CIS_FortiGate_7.0.x_Benchmark_v1.4.0_ARCHIVE.json` | The same recommendations as JSON |
| `l1_fortigate_7_0_x_v1.cfg` | Device commands: 26 settings to review first |
| `l2_fortigate_7_0_x_v1.cfg` | Device commands: 13 settings to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| L1 | 34 |
| L2 | 22 |

## Usage

```bash
python3 ../../tools/cis_commands.py l1_fortigate_7_0_x_v1.cfg                 # list the settings
python3 ../../tools/cis_commands.py l1_fortigate_7_0_x_v1.cfg --only 1.1,1.2   # print the commands to paste
```

Every setting is marked **review**, so nothing runs by itself: read it, replace the example names and `<...>` values, and test it on a test system. There is no undo, so save the current configuration first.
39 of the 56 recommendations have commands. The others are done in a console or need a decision: see `remediation.md`.

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
