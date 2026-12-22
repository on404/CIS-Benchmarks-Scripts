# CIS ExtremeNetworks SLX-OS-20.X.X Benchmark v1.0.1

Working files for the CIS ExtremeNetworks SLX-OS-20.X.X Benchmark v1.0.1.

## Files

| File | What it is |
| --- | --- |
| `CIS_ExtremeNetworks_SLX-OS-20.X.X_Benchmark_v1.0.1.xlsx` | All 19 recommendations with their audit and remediation details |
| `CIS_ExtremeNetworks_SLX-OS-20.X.X_Benchmark_v1.0.1.json` | The same recommendations as JSON |
| `all_extremenetworks_slx_os_20_x_x_v1.cfg` | Device commands: 2 settings to review first |
| `l1_extremenetworks_slx_os_20_x_x_v1.cfg` | Device commands: 14 settings to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| BGP Enabled | 2 |
| L1 | 17 |

## Usage

```bash
python3 ../../tools/cis_commands.py all_extremenetworks_slx_os_20_x_x_v1.cfg                 # list the settings
python3 ../../tools/cis_commands.py all_extremenetworks_slx_os_20_x_x_v1.cfg --only 4.1.1,4.1.2   # print the commands to paste
```

Every setting is marked **review**, so nothing runs by itself: read it, replace the example names and `<...>` values, and test it on a test system. There is no undo, so save the current configuration first.
16 of the 19 recommendations have commands. The others are done in a console or need a decision: see `remediation.md`.

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
