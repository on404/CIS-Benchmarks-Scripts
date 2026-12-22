# CIS F5 Networks Benchmark v1.0.0 (archived)

Working files for the CIS F5 Networks Benchmark v1.0.0 (archived).

## Files

| File | What it is |
| --- | --- |
| `CIS_F5_Networks_Benchmark_v1.0.0_ARCHIVE.xlsx` | All 29 recommendations with their audit and remediation details |
| `CIS_F5_Networks_Benchmark_v1.0.0_ARCHIVE.json` | The same recommendations as JSON |
| `l1_f5_networks_v1.cfg` | Device commands: 3 settings to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| L1 | 25 |
| L2 | 4 |

## Usage

```bash
python3 ../../tools/cis_commands.py l1_f5_networks_v1.cfg                 # list the settings
python3 ../../tools/cis_commands.py l1_f5_networks_v1.cfg --only 3.2,3.3   # print the commands to paste
```

Every setting is marked **review**, so nothing runs by itself: read it, replace the example names and `<...>` values, and test it on a test system. There is no undo, so save the current configuration first.
3 of the 29 recommendations have commands. The others are done in a console or need a decision: see `remediation.md`.

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
