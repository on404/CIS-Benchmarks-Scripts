# CIS Juniper SRX Services Gateway ALG STIG Benchmark v1.0.0

Working files for the CIS Juniper SRX Services Gateway ALG STIG Benchmark v1.0.0.

## Files

| File | What it is |
| --- | --- |
| `CIS_Juniper_SRX_Services_Gateway_ALG_STIG_Benchmark_v1.0.0.xlsx` | All 24 recommendations with their audit and remediation details |
| `CIS_Juniper_SRX_Services_Gateway_ALG_STIG_Benchmark_v1.0.0.json` | The same recommendations as JSON |
| `cat1_juniper_srx_services_gateway_alg_stig_v1.cfg` | Device commands: 4 settings to review first |
| `cat2_juniper_srx_services_gateway_alg_stig_v1.cfg` | Device commands: 15 settings to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| CAT I | 4 |
| CAT II | 20 |

## Usage

```bash
python3 ../../tools/cis_commands.py cat1_juniper_srx_services_gateway_alg_stig_v1.cfg                 # list the settings
python3 ../../tools/cis_commands.py cat1_juniper_srx_services_gateway_alg_stig_v1.cfg --only 1.11,1.14   # print the commands to paste
```

Every setting is marked **review**, so nothing runs by itself: read it, replace the example names and `<...>` values, and test it on a test system. There is no undo, so save the current configuration first.
19 of the 24 recommendations have commands. The others are done in a console or need a decision: see `remediation.md`.

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
