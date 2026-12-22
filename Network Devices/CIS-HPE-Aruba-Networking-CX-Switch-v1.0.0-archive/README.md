# CIS HPE Aruba Networking CX Switch Benchmark v1.0.0 (archived)

Working files for the CIS HPE Aruba Networking CX Switch Benchmark v1.0.0 (archived).

## Files

| File | What it is |
| --- | --- |
| `CIS_HPE_Aruba_Networking_CX_Switch_Benchmark_v1.0.0_ARCHIVE.xlsx` | All 79 recommendations with their audit and remediation details |
| `CIS_HPE_Aruba_Networking_CX_Switch_Benchmark_v1.0.0_ARCHIVE.json` | The same recommendations as JSON |
| `all_hpe_aruba_networking_cx_switch_v1.cfg` | Device commands: 34 settings to review first |
| `l1_hpe_aruba_networking_cx_switch_v1.cfg` | Device commands: 22 settings to review first |
| `l2_hpe_aruba_networking_cx_switch_v1.cfg` | Device commands: 16 settings to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| L1 | 27 |
| L2 | 17 |
| Optional Security Recommendations | 35 |

## Usage

```bash
python3 ../../tools/cis_commands.py all_hpe_aruba_networking_cx_switch_v1.cfg                 # list the settings
python3 ../../tools/cis_commands.py all_hpe_aruba_networking_cx_switch_v1.cfg --only 1.1.5,1.1.10   # print the commands to paste
```

Every setting is marked **review**, so nothing runs by itself: read it, replace the example names and `<...>` values, and test it on a test system. There is no undo, so save the current configuration first.
72 of the 79 recommendations have commands. The others are done in a console or need a decision: see `remediation.md`.

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
