# CIS Google Chrome Enterprise Core Browser Benchmark v1.0.0 (archived)

Working files for the CIS Google Chrome Enterprise Core Browser Benchmark v1.0.0 (archived).

## Files

| File | What it is |
| --- | --- |
| `CIS_Google_Chrome_Enterprise_Core_Browser_Benchmark_v1.0.0_ARCHIVE.xlsx` | All 111 recommendations with their audit and remediation details |
| `CIS_Google_Chrome_Enterprise_Core_Browser_Benchmark_v1.0.0_ARCHIVE.json` | The same recommendations as JSON |
| `l1_google_chrome_enterprise_core_browser_v1.ps1` | PowerShell script with 1 recommendations |
| `remediation.md` | Remediation steps for every recommendation, also those the scripts leave out |

## Recommendations by level

| Level | Count |
| --- | --- |
| L1 | 85 |
| L2 | 26 |

## Features

- One script per level, applied through the registry
- Machine settings (HKLM) and settings for each loaded user profile (HKU)
- `-WhatIf` preview that changes nothing, and `-Only` to run settings by number

## Requirements

- Google Chrome Enterprise Core Browser
- PowerShell 5.1 or higher
- Administrator rights

## Usage

Test on a virtual machine or take a backup first. Some settings can block remote access or sign-in.

```powershell
.\l1_google_chrome_enterprise_core_browser_v1.ps1 -WhatIf   # preview
.\l1_google_chrome_enterprise_core_browser_v1.ps1
.\l1_google_chrome_enterprise_core_browser_v1.ps1 -Audit   # compare with the benchmark, write a CSV report, change nothing
.\l1_google_chrome_enterprise_core_browser_v1.ps1 -Undo .\l1_google_chrome_enterprise_core_browser_v1-backup-DATE.json   # put back the old values
```

Each script holds only its own level, so for Level 2 run the Level 1 script as well.
Users who are signed out are not changed until the script runs while their profile is loaded.
Where CIS does not state the registry type, the script uses DWORD, the normal type for a number in Group Policy.
Where the benchmark accepts a range, a value already in the range is kept; otherwise the script sets the first value it names. The comment above each rule quotes the range.

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
