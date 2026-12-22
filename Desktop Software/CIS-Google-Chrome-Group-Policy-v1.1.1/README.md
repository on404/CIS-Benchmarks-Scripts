# CIS Google Chrome Group Policy Benchmark v1.1.1

Working files for the CIS Google Chrome Group Policy Benchmark v1.1.1.

## Files

| File | What it is |
| --- | --- |
| `CIS_Google_Chrome_Group_Policy_Benchmark_v1.1.1.xlsx` | All 140 recommendations with their audit and remediation details |
| `CIS_Google_Chrome_Group_Policy_Benchmark_v1.1.1.json` | The same recommendations as JSON |
| `l1_google_chrome_group_policy_v1.ps1` | PowerShell script with 79 recommendations |
| `l2_google_chrome_group_policy_v1.ps1` | PowerShell script with 30 recommendations |
| `remediation.md` | Remediation steps for every recommendation, also those the scripts leave out |

## Recommendations by level

| Level | Count |
| --- | --- |
| L1 | 102 |
| L2 | 38 |

## Features

- One script per level, applied through the registry
- Machine settings (HKLM) and settings for each loaded user profile (HKU)
- `-WhatIf` preview that changes nothing, and `-Only` to run settings by number

## Requirements

- Google Chrome Group Policy
- PowerShell 5.1 or higher
- Administrator rights

## Usage

Test on a virtual machine or take a backup first. Some settings can block remote access or sign-in.

```powershell
.\l1_google_chrome_group_policy_v1.ps1 -WhatIf   # preview
.\l1_google_chrome_group_policy_v1.ps1
.\l1_google_chrome_group_policy_v1.ps1 -Audit   # compare with the benchmark, write a CSV report, change nothing
.\l1_google_chrome_group_policy_v1.ps1 -Undo .\l1_google_chrome_group_policy_v1-backup-DATE.json   # put back the old values
```

Each script holds only its own level, so for Level 2 run the Level 1 script as well.
Users who are signed out are not changed until the script runs while their profile is loaded.
Where CIS does not state the registry type, the script uses DWORD, the normal type for a number in Group Policy.
Where the benchmark accepts a range, a value already in the range is kept; otherwise the script sets the first value it names. The comment above each rule quotes the range.

## Not covered by the scripts (31)

Set these by hand or with Group Policy.

| Number | Recommendation | Why |
| --- | --- | --- |
| 2.3.1 | Ensure 'Allow clipboard for these sites' Is Configured (Manual) | the registry value name could not be read |
| 2.3.2 | Ensure 'Block clipboard on these sites' Is Configured (Manual) | the registry value name could not be read |
| 2.3.8 | Ensure 'Control use of JavaScript JIT' is set to 'Enabled: Do not allow any site to run JavaScript JIT' (Automated) | the benchmark does not state the value |
| 2.3.16 | Ensure 'Allow read access via the File System API on these sites' is set to 'Disabled' (Automated) | the benchmark does not state the value |
| 2.3.17 | Ensure 'Allow local file access to file: // URLs on these sites in the PDF Viewer' Is Disabled (Automated) | the registry value name could not be read |
| 2.3.18 | Ensure 'Block Window Management permission on these sites' Is Configured (Manual) | the registry value name could not be read |
| 2.3.19 | Ensure 'Allow Window Management permission on these sites' Is Configured (Manual) | the registry value name could not be read |
| 2.3.20 | Ensure 'Allow write access via the File System API on these sites' is set to 'Disabled' (Automated) | the benchmark does not state the value |
| 2.4.2 | Ensure 'Configure allowed app/extension types' is set to 'Enabled: extension, hosted_app, platform_app, theme' (Automated) | the registry value name could not be read |
| 2.4.3 | Ensure 'Configure extension installation blocklist' is set to 'Enabled: *' (Automated) | the value is text or a choice: set it with Group Policy |
| 2.7.2 | Ensure 'Allow Basic authentication for HTTP' is set to 'Disabled' (Automated) | the registry value name could not be read |
| 2.7.3 | Ensure 'Supported authentication schemes' is set to 'Enabled: ntlm, negotiate' (Automated) | the value is text or a choice: set it with Group Policy |
| 2.10.1 | Ensure 'Configure native messaging blocklist' is set to 'Enabled: *' (Automated) | the value is text or a choice: set it with Group Policy |
| 2.11.2 | Ensure 'Enable saving passwords to the password manager' is Explicitly Configured (Manual) | your organization has to choose this value |
| 2.11.3 | Ensure 'Enable saving passkeys to the password manager' is Explicitly Configured (Manual) | your organization has to choose this value |
| 2.14.5 | Ensure 'Configure the required domain names for remote access clients' is set to 'Enabled' with a domain defined (Manual) | the registry value name could not be read |
| 2.15.1 | Ensure 'Configure the list of domains on which Safe Browsing will not trigger warnings' is set to 'Disabled' (Automated) | the registry value name could not be read |
| 2.32 | Ensure 'Disable Certificate Transparency enforcement for a list of subjectPublicKeyInfo hashes' is set to 'Disabled' (Automated) | the registry value name could not be read |
| 2.33 | Ensure 'Disable Certificate Transparency enforcement for a list of URLs' is set to 'Disabled' (Automated) | the registry value name could not be read |
| 2.35 | Ensure 'Clear Browsing Data on Exit' is set to 'Disabled' (Automated) | the benchmark does not state the value |
| 2.39 | Ensure 'Set disk cache size, in bytes' is set to 'Enabled: 250609664' (Automated) | the value is text or a choice: set it with Group Policy |
| 2.40 | Ensure 'Controls the mode of DNS-over-HTTPS' is set to 'Enabled: DNS-over-HTTPS without insecure fallback' (Automated) | the value is text or a choice: set it with Group Policy |
| 2.48 | Ensure 'Allow file or directory picker APIs to be called without prior user gesture' Is Disabled (Automated) | the registry value name could not be read |
| 2.53 | Ensure 'List of names that will bypass the HSTS policy check' is set to 'Disabled' (Automated) | the registry value name could not be read |
| 2.54 | Ensure 'Http Allowlist' Is Properly Configured (Manual) | the registry value name could not be read |
| 2.61 | Ensure 'Suppress lookalike domain warnings on domains' is set to 'Disabled' (Automated) | the registry value name could not be read |
| 2.64 | Ensure 'Origins or hostname patterns for which restrictions on insecure origins should not apply' is set to 'Disabled' (Automated) | the registry value name could not be read |
| 2.66 | Ensure 'Proxy settings' is set to 'Enabled' and does not contain "ProxyMode": "auto_detect" (Automated) | the benchmark does not state the value |
| 2.83 | Ensure 'List of types that should be excluded from synchronization' is set to 'Enabled: passwords' (Automated) | the value is text or a choice: set it with Group Policy |
| 2.87 | Ensure 'URLs for which local IPs are exposed in WebRTC ICE candidates' is set to 'Disabled' (Automated) | the registry value name could not be read |
| 4.1 | Ensure 'Auto-update check period override' is set to any value except `0` (Automated) | the value is text or a choice: set it with Group Policy |

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
