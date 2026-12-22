# CIS Juniper SRX Services Gateway VPN STIG Benchmark v1.0.0

Working files for the CIS Juniper SRX Services Gateway VPN STIG Benchmark v1.0.0.

## Files

| File | What it is |
| --- | --- |
| `CIS_Juniper_SRX_Services_Gateway_VPN_STIG_Benchmark_v1.0.0.xlsx` | All 29 recommendations with their audit and remediation details |
| `CIS_Juniper_SRX_Services_Gateway_VPN_STIG_Benchmark_v1.0.0.json` | The same recommendations as JSON |
| `cat1_juniper_srx_services_gateway_vpn_stig_v1.cfg` | Device commands: 6 settings to review first |
| `cat2_juniper_srx_services_gateway_vpn_stig_v1.cfg` | Device commands: 17 settings to review first |
| `cat3_juniper_srx_services_gateway_vpn_stig_v1.cfg` | Device commands: 1 settings to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| CAT I | 7 |
| CAT II | 21 |
| CAT III | 1 |

## Usage

```bash
python3 ../../tools/cis_commands.py cat1_juniper_srx_services_gateway_vpn_stig_v1.cfg                 # list the settings
python3 ../../tools/cis_commands.py cat1_juniper_srx_services_gateway_vpn_stig_v1.cfg --only 1.5,1.6   # print the commands to paste
```

Every setting is marked **review**, so nothing runs by itself: read it, replace the example names and `<...>` values, and test it on a test system. There is no undo, so save the current configuration first.
24 of the 29 recommendations have commands. The others are done in a console or need a decision: see `remediation.md`.

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
