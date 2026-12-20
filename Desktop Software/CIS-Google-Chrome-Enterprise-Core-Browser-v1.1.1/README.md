# CIS Google Chrome Enterprise Core Browser Benchmark v1.1.1

Working files for the CIS Google Chrome Enterprise Core Browser Benchmark v1.1.1.

## Files

| File | What it is |
| --- | --- |
| `CIS_Google_Chrome_Enterprise_Core_Browser_Benchmark_v1.1.1.xlsx` | All 120 recommendations with their audit and remediation details |
| `CIS_Google_Chrome_Enterprise_Core_Browser_Benchmark_v1.1.1.json` | The same recommendations as JSON |
| `l1_google_chrome_enterprise_core_browser_v1.ps1` | PowerShell script with 1 recommendations |

## Recommendations by level

| Level | Count |
| --- | --- |
| L1 | 93 |
| L2 | 27 |

## Features

- One script per level, applied through the registry
- Machine settings (HKLM) and settings for each loaded user profile (HKU)
- `-WhatIf` preview that changes nothing

## Requirements

- Google Chrome Enterprise Core Browser
- PowerShell 5.1 or higher
- Administrator rights

## Usage

Test on a virtual machine or take a backup first. Some settings can block remote access or sign-in.

```powershell
.\l1_google_chrome_enterprise_core_browser_v1.ps1 -WhatIf   # preview
.\l1_google_chrome_enterprise_core_browser_v1.ps1
```

Each script holds only its own level, so for Level 2 run the Level 1 script as well.
Users who are signed out are not changed until the script runs while their profile is loaded.
Where CIS does not state the registry type, the script uses DWORD, the normal type for a number in Group Policy.
Where the benchmark accepts a range, the script uses the first value it names; the comment above each rule quotes the range.

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
