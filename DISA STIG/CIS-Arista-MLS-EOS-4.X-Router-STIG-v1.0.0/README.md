# CIS Arista MLS EOS 4.X Router STIG Benchmark v1.0.0

Working files for the CIS Arista MLS EOS 4.X Router STIG Benchmark v1.0.0.

## Files

| File | What it is |
| --- | --- |
| `CIS_Arista_MLS_EOS_4.X_Router_STIG_Benchmark_v1.0.0.xlsx` | All 75 recommendations with their audit and remediation details |
| `CIS_Arista_MLS_EOS_4.X_Router_STIG_Benchmark_v1.0.0.json` | The same recommendations as JSON |
| `cat1_arista_mls_eos_4_x_router_stig_v1.cfg` | Device commands: 9 settings to review first |
| `cat2_arista_mls_eos_4_x_router_stig_v1.cfg` | Device commands: 41 settings to review first |
| `cat3_arista_mls_eos_4_x_router_stig_v1.cfg` | Device commands: 22 settings to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| CAT I | 9 |
| CAT II | 42 |
| CAT III | 24 |

## Usage

```bash
python3 ../../tools/cis_commands.py cat1_arista_mls_eos_4_x_router_stig_v1.cfg                 # list the settings
python3 ../../tools/cis_commands.py cat1_arista_mls_eos_4_x_router_stig_v1.cfg --only 1.16,1.17   # print the commands to paste
```

Every setting is marked **review**, so nothing runs by itself: read it, replace the example names and `<...>` values, and test it on a test system. There is no undo, so save the current configuration first.
72 of the 75 recommendations have commands. The others are done in a console or need a decision: see `remediation.md`.

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
