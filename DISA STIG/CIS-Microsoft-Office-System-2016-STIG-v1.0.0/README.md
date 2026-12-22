# CIS Microsoft Office System 2016 STIG Benchmark v1.0.0

Working files for the CIS Microsoft Office System 2016 STIG Benchmark v1.0.0.

## Files

| File | What it is |
| --- | --- |
| `CIS_Microsoft_Office_System_2016_STIG_Benchmark_v1.0.0.xlsx` | All 20 recommendations with their audit and remediation details |
| `CIS_Microsoft_Office_System_2016_STIG_Benchmark_v1.0.0.json` | The same recommendations as JSON |
| `cat2_office_system_2016_stig_v1.ps1` | PowerShell script with 16 recommendations |
| `remediation.md` | Remediation steps for every recommendation, also those the scripts leave out |

## Recommendations by level

| Level | Count |
| --- | --- |
| CAT II | 20 |

## Features

- One script per level, applied through the registry
- Machine settings (HKLM) and settings for each loaded user profile (HKU)
- `-WhatIf` preview that changes nothing, and `-Only` to run settings by number

## Requirements

- Microsoft Office System 2016 STIG
- PowerShell 5.1 or higher
- Administrator rights

## Usage

Test on a virtual machine or take a backup first. Some settings can block remote access or sign-in.

```powershell
.\cat2_office_system_2016_stig_v1.ps1 -WhatIf   # preview
.\cat2_office_system_2016_stig_v1.ps1
.\cat2_office_system_2016_stig_v1.ps1 -Audit   # compare with the benchmark, write a CSV report, change nothing
.\cat2_office_system_2016_stig_v1.ps1 -Undo .\cat2_office_system_2016_stig_v1-backup-DATE.json   # put back the old values
```

Each script holds only its own level.
Users who are signed out are not changed until the script runs while their profile is loaded.
Where CIS does not state the registry type, the script uses DWORD, the normal type for a number in Group Policy.
Where the benchmark accepts a range, a value already in the range is kept; otherwise the script sets the first value it names. The comment above each rule quotes the range.

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
