# CIS Microsoft Intune for Windows 11 Benchmark v5.0.1

Working files for the CIS Microsoft Intune for Windows 11 Benchmark v5.0.1.

## Files

| File | What it is |
| --- | --- |
| `CIS_Microsoft_Intune_for_Windows_11_Benchmark_v5.0.1.xlsx` | All 419 recommendations with their audit and remediation details |
| `CIS_Microsoft_Intune_for_Windows_11_Benchmark_v5.0.1.json` | The same recommendations as JSON |
| `l1_intune_for_windows_11_v5.ps1` | PowerShell script with 14 recommendations |
| `l2_intune_for_windows_11_v5.ps1` | PowerShell script with 1 recommendations |
| `remediation.md` | Remediation steps for every recommendation, also those the scripts leave out |

## Recommendations by level

| Level | Count |
| --- | --- |
| BL | 29 |
| L1 | 307 |
| L2 | 83 |

## Features

- One script per level, applied through the registry
- Machine settings (HKLM) and settings for each loaded user profile (HKU)
- `-WhatIf` preview that changes nothing, and `-Only` to run settings by number

## Requirements

- Microsoft Intune for Windows 11
- PowerShell 5.1 or higher
- Administrator rights

## Usage

Test on a virtual machine or take a backup first. Some settings can block remote access or sign-in.

```powershell
.\l1_intune_for_windows_11_v5.ps1 -WhatIf   # preview
.\l1_intune_for_windows_11_v5.ps1
.\l1_intune_for_windows_11_v5.ps1 -Audit   # compare with the benchmark, write a CSV report, change nothing
.\l1_intune_for_windows_11_v5.ps1 -Undo .\l1_intune_for_windows_11_v5-backup-DATE.json   # put back the old values
```

Each script holds only its own level, so for Level 2 run the Level 1 script as well.
Users who are signed out are not changed until the script runs while their profile is loaded.
Where CIS does not state the registry type, the script uses DWORD, the normal type for a number in Group Policy.
Where the benchmark accepts a range, a value already in the range is kept; otherwise the script sets the first value it names. The comment above each rule quotes the range.

## Not covered by the scripts (36)

Set these by hand or with Group Policy.

| Number | Recommendation | Why |
| --- | --- | --- |
| 82.1 | Ensure 'Bluetooth Audio Gateway Service (BTAGService)' is set to 'Disabled' (Automated) | the benchmark does not state the value |
| 82.2 | Ensure 'Bluetooth Support Service (bthserv)' is set to 'Disabled' (Automated) | the benchmark does not state the value |
| 82.3 | Ensure 'Computer Browser (Browser)' is set to 'Disabled' or 'Not Installed' (Automated) | the benchmark does not state the value |
| 82.4 | Ensure 'Downloaded Maps Manager (MapsBroker)' is set to 'Disabled' (Automated) | the benchmark does not state the value |
| 82.5 | Ensure 'GameInput Service (GameInputSvc)' is set to 'Disabled' (Automated) | the benchmark does not state the value |
| 82.6 | Ensure 'Geolocation Service (lfsvc)' is set to 'Disabled' (Automated) | the benchmark does not state the value |
| 82.7 | Ensure 'IIS Admin Service (IISADMIN)' is set to 'Disabled' or 'Not Installed' (Automated) | the benchmark does not state the value |
| 82.8 | Ensure 'Infrared monitor service (irmon)' is set to 'Disabled' or 'Not Installed' (Automated) | the benchmark does not state the value |
| 82.9 | Ensure 'Link-Layer Topology Discovery Mapper (lltdsvc)' is set to 'Disabled' (Automated) | the benchmark does not state the value |
| 82.10 | Ensure 'LxssManager (LxssManager)' is set to 'Disabled' or 'Not Installed' (Automated) | the benchmark does not state the value |
| 82.11 | Ensure 'Microsoft FTP Service (FTPSVC)' is set to 'Disabled' or 'Not Installed' (Automated) | the benchmark does not state the value |
| 82.12 | Ensure 'Microsoft iSCSI Initiator Service (MSiSCSI)' is set to 'Disabled' (Automated) | the benchmark does not state the value |
| 82.13 | Ensure 'OpenSSH SSH Server (sshd)' is set to 'Disabled' or 'Not Installed' (Automated) | the benchmark does not state the value |
| 82.14 | Ensure 'Print Spooler (Spooler)' is set to 'Disabled' (Automated) | the benchmark does not state the value |
| 82.15 | Ensure 'Problem Reports and Solutions Control Panel Support (wercplsupport)' is set to 'Disabled' (Automated) | the benchmark does not state the value |
| 82.16 | Ensure 'Remote Access Auto Connection Manager (RasAuto)' is set to 'Disabled' (Automated) | the benchmark does not state the value |
| 82.17 | Ensure 'Remote Desktop Configuration (SessionEnv)' is set to 'Disabled' (Automated) | the benchmark does not state the value |
| 82.18 | Ensure 'Remote Desktop Services (TermService)' is set to 'Disabled' (Automated) | the benchmark does not state the value |
| 82.19 | Ensure 'Remote Desktop Services UserMode Port Redirector (UmRdpService)' is set to 'Disabled' (Automated) | the benchmark does not state the value |
| 82.20 | Ensure 'Remote Procedure Call (RPC) Locator (RpcLocator)' is set to 'Disabled' (Automated) | the benchmark does not state the value |
| 82.21 | Ensure 'Remote Registry (RemoteRegistry)' is set to 'Disabled' (Automated) | the benchmark does not state the value |
| 82.22 | Ensure 'Routing and Remote Access (RemoteAccess)' is set to 'Disabled' (Automated) | the benchmark does not state the value |
| 82.23 | Ensure 'Server (LanmanServer)' is set to 'Disabled' (Automated) | the benchmark does not state the value |
| 82.24 | Ensure 'Simple TCP/IP Services (simptcp)' is set to 'Disabled' or 'Not Installed' (Automated) | the benchmark does not state the value |
| 82.25 | Ensure 'SNMP Service (SNMP)' is set to 'Disabled' or 'Not Installed' (Automated) | the benchmark does not state the value |
| 82.26 | Ensure 'Special Administration Console Helper (sacsvr)' is set to 'Disabled' or 'Not Installed' (Automated) | the benchmark does not state the value |
| 82.27 | Ensure 'SSDP Discovery (SSDPSRV)' is set to 'Disabled' (Automated) | the benchmark does not state the value |
| 82.28 | Ensure 'UPnP Device Host (upnphost)' is set to 'Disabled' (Automated) | the benchmark does not state the value |
| 82.29 | Ensure 'Web Management Service (WMSvc)' is set to 'Disabled' or 'Not Installed' (Automated) | the benchmark does not state the value |
| 82.30 | Ensure 'Windows Error Reporting Service (WerSvc)' is set to 'Disabled' (Automated) | the benchmark does not state the value |
| 82.31 | Ensure 'Windows Event Collector (Wecsvc)' is set to 'Disabled' (Automated) | the benchmark does not state the value |
| 82.32 | Ensure 'Windows Media Player Network Sharing Service (WMPNetworkSvc)' is set to 'Disabled' or 'Not Installed' (Automated) | the benchmark does not state the value |
| 82.33 | Ensure 'Windows Mobile Hotspot Service (icssvc)' is set to 'Disabled' (Automated) | the benchmark does not state the value |
| 82.34 | Ensure 'Windows PushToInstall Service (PushToInstall)' is set to 'Disabled' (Automated) | the benchmark does not state the value |
| 82.35 | Ensure 'Windows Remote Management (WS-Management) (WinRM)' is set to 'Disabled' (Automated) | the benchmark does not state the value |
| 82.36 | Ensure 'World Wide Web Publishing Service (W3SVC)' is set to 'Disabled' or 'Not Installed' (Automated) | the benchmark does not state the value |

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
