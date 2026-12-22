# CIS Google Chrome Benchmark v3.0.0

Working files for the CIS Google Chrome Benchmark v3.0.0.

## Files

| File | What it is |
| --- | --- |
| `CIS_Google_Chrome_Benchmark_v3.0.0.xlsx` | All 118 recommendations with their audit and remediation details |
| `CIS_Google_Chrome_Benchmark_v3.0.0.json` | The same recommendations as JSON |
| `l1_google_chrome_v3.ps1` | PowerShell script with 58 recommendations |
| `l2_google_chrome_v3.ps1` | PowerShell script with 16 recommendations |
| `remediation.md` | Remediation steps for every recommendation, also those the scripts leave out |

## Recommendations by level

| Level | Count |
| --- | --- |
| L1 | 88 |
| L2 | 30 |

## Features

- One script per level, applied through the registry
- Machine settings (HKLM) and settings for each loaded user profile (HKU)
- `-WhatIf` preview that changes nothing, and `-Only` to run settings by number

## Requirements

- Google Chrome
- PowerShell 5.1 or higher
- Administrator rights

## Usage

Test on a virtual machine or take a backup first. Some settings can block remote access or sign-in.

```powershell
.\l1_google_chrome_v3.ps1 -WhatIf   # preview
.\l1_google_chrome_v3.ps1
.\l1_google_chrome_v3.ps1 -Audit   # compare with the benchmark, write a CSV report, change nothing
.\l1_google_chrome_v3.ps1 -Undo .\l1_google_chrome_v3-backup-DATE.json   # put back the old values
```

Each script holds only its own level, so for Level 2 run the Level 1 script as well.
Users who are signed out are not changed until the script runs while their profile is loaded.
Where CIS does not state the registry type, the script uses DWORD, the normal type for a number in Group Policy.
Where the benchmark accepts a range, a value already in the range is kept; otherwise the script sets the first value it names. The comment above each rule quotes the range.

## Not covered by the scripts (44)

Set these by hand or with Group Policy.

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.2.1 | Ensure 'Configure the list of domains on which Safe Browsing will not trigger warnings' is set to 'Disabled' (Automated) | the registry value name could not be read |
| 1.10 | Ensure 'Disable Certificate Transparency enforcement for a list of Legacy Certificate Authorities' is set to 'Disabled' (Automated) | the registry value name could not be read |
| 1.11 | Ensure 'Disable Certificate Transparency enforcement for a list of subjectPublicKeyInfo hashes' is set to 'Disabled' (Automated) | the registry value name could not be read |
| 1.12 | Ensure 'Disable Certificate Transparency enforcement for a list of URLs' is set to 'Disabled' (Automated) | the registry value name could not be read |
| 1.17 | Ensure 'Enable online OCSP/CRL checks' is set to 'Disabled' (Automated) | the value is text or a choice: set it with Group Policy |
| 1.25 | Ensure 'List of names that will bypass the HSTS policy check' is set to 'Disabled' (Automated) | the registry value name could not be read |
| 1.26 | Ensure 'Origins or hostname patterns for which restrictions on insecure origins should not apply' is set to 'Disabled' (Automated) | the registry value name could not be read |
| 1.27 | Ensure 'Suppress lookalike domain warnings on domains' is set to 'Disabled' (Automated) | the registry value name could not be read |
| 1.29 | Ensure 'URLs for which local IPs are exposed in WebRTC ICE candidates' is set to 'Disabled' (Automated) | the registry value name could not be read |
| 2.1.2 | Ensure 'Auto-update check period override' is set to any value except '0' (Automated) | the value is text or a choice: set it with Group Policy |
| 2.2.1 | Ensure 'Control use of insecure content exceptions' is set to 'Enabled: Do not allow any site to load mixed content' (Automated) | the value is text or a choice: set it with Group Policy |
| 2.2.2 | Ensure 'Control use of the Web Bluetooth API' is set to 'Enabled: Do not allow any site to request access to Bluetooth devices via the Web Bluetooth API' (Automated) | the value is text or a choice: set it with Group Policy |
| 2.2.3 | Ensure 'Control use of the WebUSB API' is set to 'Enabled: Do not allow any site to request access to USB devices via the WebUSB API' (Automated) | the value is text or a choice: set it with Group Policy |
| 2.2.4 | Ensure 'Default notification setting' is set to 'Enabled: Do not allow any site to show desktop notifications' (Automated) | the value is text or a choice: set it with Group Policy |
| 2.2.5 | Ensure 'Allow local file access to file: // URLs on these sites in the PDF Viewer' Is Disabled (Automated) | the registry value name could not be read |
| 2.3.2 | Ensure 'Configure allowed app/extension types' is set to 'Enabled: extension, hosted_app, platform_app, theme' (Automated) | the registry value name could not be read |
| 2.3.3 | Ensure 'Configure extension installation blocklist' is set to 'Enabled: *' (Automated) | the value is text or a choice: set it with Group Policy |
| 2.3.4 | Ensure 'Default third-party storage partitioning setting' Is Enabled and Blocked (Automated) | your organization has to choose this value |
| 2.3.5 | Ensure 'Block third-party storage partitioning for these origins' Is Configured (Manual) | the registry value name could not be read |
| 2.3.6 | Ensure 'Control Manifest v2 extension availability' Is Set to Forced Only (Automated) | the value is text or a choice: set it with Group Policy |
| 2.3.7 | Ensure 'Control availability of extensions unpublished on the Chrome Web Store' Is Disabled (Automated) | the value is text or a choice: set it with Group Policy |
| 2.4.1 | Ensure 'Supported authentication schemes' is set to 'Enabled: ntlm, negotiate' (Automated) | the value is text or a choice: set it with Group Policy |
| 2.5.1 | Ensure 'Configure native messaging blocklist' is set to 'Enabled: *' (Automated) | the value is text or a choice: set it with Group Policy |
| 2.6.1 | Ensure 'Enable saving passwords to the password manager' is Explicitly Configured (Manual) | your organization has to choose this value |
| 2.8.3 | Ensure 'Configure the required domain names for remote access clients' is set to 'Enabled' with a domain defined (Manual) | the registry value name could not be read |
| 2.17 | Ensure 'Proxy settings' is set to 'Enabled' and does not contain "ProxyMode": "auto_detect" (Automated) | the value is text or a choice: set it with Group Policy |
| 2.22 | Ensure 'Enable TLS Encrypted ClientHello' Is Enabled (Automated) | the value is text or a choice: set it with Group Policy |
| 2.24 | Ensure 'Keep browsing data when creating enterprise profile by default' Is Enabled (Automated) | the value is text or a choice: set it with Group Policy |
| 2.25 | Ensure 'Allow file or directory picker APIs to be called without prior user gesture' Is Disabled (Automated) | the registry value name could not be read |
| 2.27 | Ensure 'Http Allowlist' Is Properly Configured (Manual) | the registry value name could not be read |
| 2.31 | Ensure 'Enable strict MIME type checking for worker scripts' Is Enabled (Automated) | the value is text or a choice: set it with Group Policy |
| 3.1.1 | Ensure 'Default cookies setting' is set to 'Enabled: Keep cookies for the duration of the session' (Automated) | the value is text or a choice: set it with Group Policy |
| 3.5 | Ensure 'Browser sign in settings' is set to 'Enabled: Disabled browser sign-in' (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 3.6 | Ensure 'Control how Chrome Cleanup reports data to Google' is set to 'Disabled' (Automated) | the value is text or a choice: set it with Group Policy |
| 4.2.3 | Ensure 'Allow clipboard for these sites' Is Configured (Manual) | the registry value name could not be read |
| 4.2.4 | Ensure 'Block clipboard on these sites' Is Configured (Manual) | the registry value name could not be read |
| 4.2.5 | Ensure 'Default clipboard setting' Is 'Enabled' to 'Deny Permissions' (Automated) | the value is text or a choice: set it with Group Policy |
| 4.2.6 | Ensure 'Default Window Management permissions setting' Is 'Enabled' to 'Deny Permission' (Automated) | the value is text or a choice: set it with Group Policy |
| 4.2.7 | Ensure 'Allow Window Management permission on these sites' Is Configured (Manual) | the registry value name could not be read |
| 4.2.8 | Ensure 'Block Window Management permission on these sites' Is Configured (Manual) | the registry value name could not be read |
| 4.7 | Ensure 'Controls the mode of DNS-over-HTTPS' is set to 'Enabled: DNS-over-HTTPS without insecure fallback' (Automated) | the value is text or a choice: set it with Group Policy |
| 4.11 | Ensure 'List of types that should be excluded from synchronization' is set to 'Enabled: passwords' (Automated) | the value is text or a choice: set it with Group Policy |
| 5.2 | Ensure 'Incognito mode availability' is set to 'Enabled: Incognito mode disabled' (Automated) | the value is text or a choice: set it with Group Policy |
| 5.3 | Ensure 'Set disk cache size, in bytes' is set to 'Enabled: 250609664' (Automated) | the value is text or a choice: set it with Group Policy |

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
