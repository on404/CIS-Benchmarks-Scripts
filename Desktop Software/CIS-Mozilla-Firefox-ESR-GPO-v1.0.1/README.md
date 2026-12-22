# CIS Mozilla Firefox ESR GPO Benchmark v1.0.1

Working files for the CIS Mozilla Firefox ESR GPO Benchmark v1.0.1.

## Files

| File | What it is |
| --- | --- |
| `CIS_Mozilla_Firefox_ESR_GPO_Benchmark_v1.0.1.xlsx` | All 55 recommendations with their audit and remediation details |
| `CIS_Mozilla_Firefox_ESR_GPO_Benchmark_v1.0.1.json` | The same recommendations as JSON |
| `l1_mozilla_firefox_esr_gpo_v1.ps1` | PowerShell script with 50 recommendations |
| `l2_mozilla_firefox_esr_gpo_v1.ps1` | PowerShell script with 4 recommendations |
| `remediation.md` | Remediation steps for every recommendation, also those the scripts leave out |

## Recommendations by level

| Level | Count |
| --- | --- |
| L1 | 51 |
| L2 | 4 |

## Features

- One script per level, applied through the registry
- Machine settings (HKLM) and settings for each loaded user profile (HKU)
- `-WhatIf` preview that changes nothing, and `-Only` to run settings by number

## Requirements

- Mozilla Firefox ESR GPO
- PowerShell 5.1 or higher
- Administrator rights

## Usage

Test on a virtual machine or take a backup first. Some settings can block remote access or sign-in.

```powershell
.\l1_mozilla_firefox_esr_gpo_v1.ps1 -WhatIf   # preview
.\l1_mozilla_firefox_esr_gpo_v1.ps1
.\l1_mozilla_firefox_esr_gpo_v1.ps1 -Audit   # compare with the benchmark, write a CSV report, change nothing
.\l1_mozilla_firefox_esr_gpo_v1.ps1 -Undo .\l1_mozilla_firefox_esr_gpo_v1-backup-DATE.json   # put back the old values
```

Each script holds only its own level, so for Level 2 run the Level 1 script as well.
Users who are signed out are not changed until the script runs while their profile is loaded.
Where CIS does not state the registry type, the script uses DWORD, the normal type for a number in Group Policy.
Where the benchmark accepts a range, a value already in the range is kept; otherwise the script sets the first value it names. The comment above each rule quotes the range.

## Not covered by the scripts (1)

Set these by hand or with Group Policy.

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.1.2.1 | Ensure 'NTLM' is set to 'Disabled' (Automated) | the benchmark does not state the value |

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
