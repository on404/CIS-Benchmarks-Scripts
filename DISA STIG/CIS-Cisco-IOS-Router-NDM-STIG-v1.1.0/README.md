# CIS Cisco IOS Router NDM STIG Benchmark v1.1.0

Working files for the CIS Cisco IOS Router NDM STIG Benchmark v1.1.0.

## Files

| File | What it is |
| --- | --- |
| `CIS_Cisco_IOS_Router_NDM_STIG_Benchmark_v1.1.0.xlsx` | All 43 recommendations with their audit and remediation details |
| `CIS_Cisco_IOS_Router_NDM_STIG_Benchmark_v1.1.0.json` | The same recommendations as JSON |
| `cat1_cisco_ios_router_ndm_stig_v1.cfg` | Device commands: 7 settings to review first |
| `cat2_cisco_ios_router_ndm_stig_v1.cfg` | Device commands: 35 settings to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| CAT I | 8 |
| CAT II | 35 |

## Usage

```bash
python3 ../../tools/cis_commands.py cat1_cisco_ios_router_ndm_stig_v1.cfg                 # list the settings
python3 ../../tools/cis_commands.py cat1_cisco_ios_router_ndm_stig_v1.cfg --only 1.16,1.24   # print the commands to paste
```

Every setting is marked **review**, so nothing runs by itself: read it, replace the example names and `<...>` values, and test it on a test system. There is no undo, so save the current configuration first.
42 of the 43 recommendations have commands. The others are done in a console or need a decision: see `remediation.md`.

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
