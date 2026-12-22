# CIS Solaris 11 X86 STIG Benchmark v1.0.0

Working files for the CIS Solaris 11 X86 STIG Benchmark v1.0.0.

## Files

| File | What it is |
| --- | --- |
| `CIS_Solaris_11_X86_STIG_Benchmark_v1.0.0.xlsx` | All 216 recommendations with their audit and remediation details |
| `CIS_Solaris_11_X86_STIG_Benchmark_v1.0.0.json` | The same recommendations as JSON |
| `cat1_solaris_11_x86_stig_v1.sh` | Shell script: 7 settings to review first |
| `cat2_solaris_11_x86_stig_v1.sh` | Shell script: 100 settings to review first |
| `cat3_solaris_11_x86_stig_v1.sh` | Shell script: 40 settings to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| CAT I | 14 |
| CAT II | 152 |
| CAT III | 50 |

## Usage

```bash
./cat1_solaris_11_x86_stig_v1.sh --show                    # list the settings and their commands
sudo ./cat1_solaris_11_x86_stig_v1.sh --apply --only 1.30   # run one setting
```

Every setting is marked **review**, so nothing runs by itself: read it, replace the example names and `<...>` values, and test it on a test system. There is no undo, so save the current configuration first.
147 of the 216 recommendations have commands. The others are done in a console or need a decision: see `remediation.md`.

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
