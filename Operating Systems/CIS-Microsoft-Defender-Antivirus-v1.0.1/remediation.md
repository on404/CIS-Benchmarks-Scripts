# Remediation steps - CIS Microsoft Defender Antivirus Benchmark v1.0.1

The scripts in this folder set registry values. This file has the steps for every recommendation, including password policy, user rights, audit policy and the other settings the scripts leave out.

## 1.4.1 Ensure 'Enable EDR in block mode' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:
Computer Configuration\Policies\Administrative Templates\Windows
Components\Microsoft Defender Antivirus\Features\Enable EDR in block mode
Note: This Group Policy path is provided by the Group Policy template
WindowsDefender.admx/adml that is included with the Microsoft Windows 11
Release 24H2 Administrative Templates (or newer).

## 1.5.1 Ensure 'Configure local setting override for reporting to Microsoft MAPS' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:
Computer Configuration\Policies\Administrative Templates\Windows
Components\Microsoft Defender Antivirus\MAPS\Configure local setting override for
reporting to Microsoft MAPS
Note: This Group Policy path is provided by the Group Policy template
WindowsDefender.admx/adml that is included with the Microsoft Windows 8.1 &
Server 2012 R2 Administrative Templates (or newer).

## 1.5.2 Ensure 'Configure the 'Block at First Sight' feature' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:
Computer Configuration\Policies\Administrative Templates\Windows
Components\Microsoft Defender Antivirus\MAPS\Configure the 'Block at First Sight'
feature
Note: This Group Policy path is provided by the Group Policy template
WindowsDefender.admx/adml that is included with the Microsoft Windows 8.1 &
Server 2012 R2 Administrative Templates (or newer).

## 1.5.3 Ensure 'Join Microsoft MAPS' is set to 'Enabled: Advanced' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: Advanced:
Computer Configuration\Policies\Administrative Templates\Windows
Components\Microsoft Defender Antivirus\MAPS\Join Microsoft MAPS
Note: This Group Policy path is provided by the Group Policy template
WindowsDefender.admx/adml that is included with the Microsoft Windows 8.1 &
Server 2012 R2 Administrative Templates (or newer).

## 1.5.4 Ensure 'Send file samples when further analysis is required' is set to 'Enabled: Send safe samples automatically' or higher (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: Send safe samples or Enabled: Send all samples:
Computer Configuration\Policies\Administrative Templates\Windows
Components\Microsoft Defender Antivirus\MAPS\Send file samples when further
analysis is required
Note: This Group Policy path is provided by the Group Policy template
WindowsDefender.admx/adml that is included with the Microsoft Windows 8.1 &
Server 2012 R2 Administrative Templates (or newer).

## 1.6.1.1 Ensure 'Configure Attack Surface Reduction rules' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:
Computer Configuration\Policies\Administrative Templates\Windows
Components\Microsoft Defender Antivirus\Microsoft Defender Exploit Guard\Attack
Surface Reduction\Configure Attack Surface Reduction rules
Note: This Group Policy path is provided by the Group Policy template
WindowsDefender.admx/adml that is included with the Microsoft Windows 10
Release 1709 Administrative Templates (or newer).

## 1.6.1.2 Ensure 'Configure Attack Surface Reduction rules: Set the state for each ASR rule' is set to '56a863a9-875e-4185-98a7- b882c64b5ce5:1' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
56a863a9-875e-4185-98a7-b882c64b5ce5 with a value of 1:
Computer Configuration\Policies\Administrative Templates\Windows
Components\Microsoft Defender Antivirus\Microsoft Defender Exploit Guard\Attack
Surface Reduction\Configure Attack Surface Reduction rules: Set the state for each
ASR rule
Note: This Group Policy path is provided by the Group Policy template
WindowsDefender.admx/adml that is included with the Microsoft Windows 10
Release 1709 Administrative Templates (or newer).

## 1.6.1.3 Ensure 'Configure Attack Surface Reduction rules: Set the state for each ASR rule' is set to '7674ba52-37eb-4a4f-a9a1- f0f9a1619a2c:1' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
7674ba52-37eb-4a4f-a9a1-f0f9a1619a2c with a value of 1:
Computer Configuration\Policies\Administrative Templates\Windows
Components\Microsoft Defender Antivirus\Microsoft Defender Exploit Guard\Attack
Surface Reduction\Configure Attack Surface Reduction rules: Set the state for each
ASR rule
Note: This Group Policy path is provided by the Group Policy template
WindowsDefender.admx/adml that is included with the Microsoft Windows 10
Release 1709 Administrative Templates (or newer).

## 1.6.1.4 Ensure 'Configure Attack Surface Reduction rules: Set the state for each ASR rule' is set to 'd4f940ab-401b-4efc-aadc- ad5f3c50688a:2' or higher (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
d4f940ab-401b-4efc-aadc-ad5f3c50688a with a value of 2 or 1:
Computer Configuration\Policies\Administrative Templates\Windows
Components\Microsoft Defender Antivirus\Microsoft Defender Exploit Guard\Attack
Surface Reduction\Configure Attack Surface Reduction rules: Set the state for each
ASR rule
Note: This Group Policy path is provided by the Group Policy template
WindowsDefender.admx/adml that is included with the Microsoft Windows 10
Release 1709 Administrative Templates (or newer).

## 1.6.1.5 Ensure 'Configure Attack Surface Reduction rules: Set the state for each ASR rule' is set to '9e6c4e1f-7d60-472f-ba1a- a39ef669e4b2:1' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
9e6c4e1f-7d60-472f-ba1a-a39ef669e4b2 with a value of 1:
Computer Configuration\Policies\Administrative Templates\Windows
Components\Microsoft Defender Antivirus\Microsoft Defender Exploit Guard\Attack
Surface Reduction\Configure Attack Surface Reduction rules: Set the state for each
ASR rule
Note: This Group Policy path is provided by the Group Policy template
WindowsDefender.admx/adml that is included with the Microsoft Windows 10
Release 1709 Administrative Templates (or newer).

## 1.6.1.6 Ensure 'Configure Attack Surface Reduction rules: Set the state for each ASR rule' is set to 'be9ba2d9-53ea-4cdc-84e5- 9b1eeee46550:1' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
be9ba2d9-53ea-4cdc-84e5-9b1eeee46550 with a value of 1:
Computer Configuration\Policies\Administrative Templates\Windows
Components\Microsoft Defender Antivirus\Microsoft Defender Exploit Guard\Attack
Surface Reduction\Configure Attack Surface Reduction rules: Set the state for each
ASR rule
Note: This Group Policy path is provided by the Group Policy template
WindowsDefender.admx/adml that is included with the Microsoft Windows 10
Release 1709 Administrative Templates (or newer).

## 1.6.1.7 Ensure 'Configure Attack Surface Reduction rules: Set the state for each ASR rule' is set to '01443614-cd74-433a-b99e- 2ecdc07bfc25:2' or higher (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
01443614-cd74-433a-b99e-2ecdc07bfc25 with a value of 2 or 1:
Computer Configuration\Policies\Administrative Templates\Windows
Components\Microsoft Defender Antivirus\Microsoft Defender Exploit Guard\Attack
Surface Reduction\Configure Attack Surface Reduction rules: Set the state for each
ASR rule
Note: This Group Policy path is provided by the Group Policy template
WindowsDefender.admx/adml that is included with the Microsoft Windows 10
Release 1709 Administrative Templates (or newer).

## 1.6.1.8 Ensure 'Configure Attack Surface Reduction rules: Set the state for each ASR rule' is set to '5beb7efe-fd9a-4556-801d- 275e5ffc04cc:2' or higher (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
5beb7efe-fd9a-4556-801d-275e5ffc04cc with a value of 2 or 1:
Computer Configuration\Policies\Administrative Templates\Windows
Components\Microsoft Defender Antivirus\Microsoft Defender Exploit Guard\Attack
Surface Reduction\Configure Attack Surface Reduction rules: Set the state for each
ASR rule
Note: This Group Policy path is provided by the Group Policy template
WindowsDefender.admx/adml that is included with the Microsoft Windows 10
Release 1709 Administrative Templates (or newer).

## 1.6.1.9 Ensure 'Configure Attack Surface Reduction rules: Set the state for each ASR rule' is set to 'd3e037e1-3eb8-44c8-a917- 57927947596d:1' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
d3e037e1-3eb8-44c8-a917-57927947596d with a value of 1:
Computer Configuration\Policies\Administrative Templates\Windows
Components\Microsoft Defender Antivirus\Microsoft Defender Exploit Guard\Attack
Surface Reduction\Configure Attack Surface Reduction rules: Set the state for each
ASR rule
Note: This Group Policy path is provided by the Group Policy template
WindowsDefender.admx/adml that is included with the Microsoft Windows 10
Release 1709 Administrative Templates (or newer).

## 1.6.1.10 Ensure 'Configure Attack Surface Reduction rules: Set the state for each ASR rule' is set to '3b576869-a4ec-4529-8536- b80a7769e899:1' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
3b576869-a4ec-4529-8536-b80a7769e899 with a value of 1:
Computer Configuration\Policies\Administrative Templates\Windows
Components\Microsoft Defender Antivirus\Microsoft Defender Exploit Guard\Attack
Surface Reduction\Configure Attack Surface Reduction rules: Set the state for each
ASR rule
Note: This Group Policy path is provided by the Group Policy template
WindowsDefender.admx/adml that is included with the Microsoft Windows 10
Release 1709 Administrative Templates (or newer).

## 1.6.1.11 Ensure 'Configure Attack Surface Reduction rules: Set the state for each ASR rule' is set to '75668c1f-73b5-4cf0-bb93- 3ecf5cb7cc84:1' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
75668c1f-73b5-4cf0-bb93-3ecf5cb7cc84 with a value of 1:
Computer Configuration\Policies\Administrative Templates\Windows
Components\Microsoft Defender Antivirus\Microsoft Defender Exploit Guard\Attack
Surface Reduction\Configure Attack Surface Reduction rules: Set the state for each
ASR rule
Note: This Group Policy path is provided by the Group Policy template
WindowsDefender.admx/adml that is included with the Microsoft Windows 10
Release 1709 Administrative Templates (or newer).

## 1.6.1.12 Ensure 'Configure Attack Surface Reduction rules: Set the state for each ASR rule' is set to '26190899-1602-49e8-8b27- eb1d0a1ce869:2' or higher (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
26190899-1602-49e8-8b27-eb1d0a1ce869 with a value of 2 or 1:
Computer Configuration\Policies\Administrative Templates\Windows
Components\Microsoft Defender Antivirus\Microsoft Defender Exploit Guard\Attack
Surface Reduction\Configure Attack Surface Reduction rules: Set the state for each
ASR rule
Note: This Group Policy path is provided by the Group Policy template
WindowsDefender.admx/adml that is included with the Microsoft Windows 10
Release 1709 Administrative Templates (or newer).

## 1.6.1.13 Ensure 'Configure Attack Surface Reduction rules: Set the state for each ASR rule' is set to 'e6db77e5-3df2-4cf1-b95a- 636979351e5b:1' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
e6db77e5-3df2-4cf1-b95a-636979351e5b with a value of 1:
Computer Configuration\Policies\Administrative Templates\Windows
Components\Microsoft Defender Antivirus\Microsoft Defender Exploit Guard\Attack
Surface Reduction\Configure Attack Surface Reduction rules: Set the state for each
ASR rule
Note: This Group Policy path is provided by the Group Policy template
WindowsDefender.admx/adml that is included with the Microsoft Windows 10
Release 1709 Administrative Templates (or newer).

## 1.6.1.14 Ensure 'Configure Attack Surface Reduction rules: Set the state for each ASR rule' is set to '33ddedf1-c6e0-47cb-833e- de6133960387:1' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
33ddedf1-c6e0-47cb-833e-de6133960387 with a value of 1:
Computer Configuration\Policies\Administrative Templates\Windows
Components\Microsoft Defender Antivirus\Microsoft Defender Exploit Guard\Attack
Surface Reduction\Configure Attack Surface Reduction rules: Set the state for each
ASR rule
Note: This Group Policy path is provided by the Group Policy template
WindowsDefender.admx/adml that is included with the Microsoft Windows 10
Release 1709 Administrative Templates (or newer).

## 1.6.1.15 Ensure 'Configure Attack Surface Reduction rules: Set the state for each ASR rule' is set to 'b2b3f03d-6a65-4f7b-a9c7- 1c7ef74a9ba4:1' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
b2b3f03d-6a65-4f7b-a9c7-1c7ef74a9ba4 with a value of 1:
Computer Configuration\Policies\Administrative Templates\Windows
Components\Microsoft Defender Antivirus\Microsoft Defender Exploit Guard\Attack
Surface Reduction\Configure Attack Surface Reduction rules: Set the state for each
ASR rule
Note: This Group Policy path is provided by the Group Policy template
WindowsDefender.admx/adml that is included with the Microsoft Windows 10
Release 1709 Administrative Templates (or newer).

## 1.6.1.16 Ensure 'Configure Attack Surface Reduction rules: Set the state for each ASR rule' is set to '92e97fa1-2edf-4476-bdd6- 9dd0b4dddc7b:1' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
92e97fa1-2edf-4476-bdd6-9dd0b4dddc7b with a value of 1:
Computer Configuration\Policies\Administrative Templates\Windows
Components\Microsoft Defender Antivirus\Microsoft Defender Exploit Guard\Attack
Surface Reduction\Configure Attack Surface Reduction rules: Set the state for each
ASR rule
Note: This Group Policy path is provided by the Group Policy template
WindowsDefender.admx/adml that is included with the Microsoft Windows 10
Release 1709 Administrative Templates (or newer).

## 1.6.1.17 Ensure 'Configure Attack Surface Reduction rules: Set the state for each ASR rule' is set to 'c1db55ab-c21a-4637-bb3f- a12568109d35:2' or higher (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
c1db55ab-c21a-4637-bb3f-a12568109d35 with a value of 2 or 1:
Computer Configuration\Policies\Administrative Templates\Windows
Components\Microsoft Defender Antivirus\Microsoft Defender Exploit Guard\Attack
Surface Reduction\Configure Attack Surface Reduction rules: Set the state for each
ASR rule
Note: This Group Policy path is provided by the Group Policy template
WindowsDefender.admx/adml that is included with the Microsoft Windows 10
Release 1709 Administrative Templates (or newer).

## 1.6.3.1 Ensure 'Prevent users and apps from accessing dangerous websites' is set to 'Enabled: Block' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: Block:
Computer Configuration\Policies\Administrative Templates\Windows Components\Windows
Defender Antivirus\Windows Defender Exploit Guard\Network Protection\Prevent users
and apps from accessing dangerous websites
Note: This Group Policy path is provided by the Group Policy template
WindowsDefender.admx/adml that is included with the Microsoft Windows 10
Release 1709 Administrative Templates (or newer).

## 1.7.1 Ensure 'Enable file hash computation feature' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:
Computer Configuration\Policies\Administrative Templates\Windows
Components\Microsoft Defender Antivirus\MpEngine\Enable file hash computation
feature
Note: This Group Policy path is provided by the Group Policy template
WindowsDefender.admx/adml that is included with the Microsoft Windows 10
Release 1709 Administrative Templates (or newer).

## 1.7.2 Ensure 'Select cloud protection level' is set to Enabled: Moderate blocking level' or higher (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: Moderate blocking level, High blocking level, High+
blocking level, or Zero tolerance blocking level:
Computer Configuration\Policies\Administrative Templates\Windows
Components\Microsoft Defender Antivirus\MpEngine\Select cloud protection level
Note: This Group Policy path is provided by the Group Policy template
WindowsDefender.admx/adml that is included with the Microsoft Windows 11
Release 24H2 Administrative Templates (or newer).

## 1.8.1 Ensure 'Convert warn verdict to block' is set to 'Enabled' (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to
Enabled:
Computer Configuration\Administrative Templates\Windows Components\Microsoft
Defender Antivirus\Network Inspection System\Convert warn verdict to block
Note: This Group Policy path is provided by the Group Policy template
WindowsDefender.admx/adml that is included with the Microsoft Windows 11
Release 24H2 Administrative Templates (or newer).

## 1.10.1 Ensure 'Configure monitoring for incoming and outgoing file and program activity' is set to 'Enabled: bi-directional (full on access)' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: bi-directional (full on access):
Computer Configuration\Policies\Administrative Templates\Windows
Components\Microsoft Defender Antivirus\Real-Time Protection\Configure monitoring
for incoming and outgoing file and program activity
Note: This Group Policy path is provided by the Group Policy template
WindowsDefender.admx/adml that is included with the Microsoft Windows 11
Release 24H2 Administrative Templates (or newer).

## 1.10.2 Ensure 'Configure real-time protection and Security Intelligence Updates during OOBE' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:
Computer Configuration\Policies\Administrative Templates\Windows
Components\Microsoft Defender Antivirus\Real-Time Protection\Configure real-time
protection and Security Intelligence Updates during OOBE
Note: This Group Policy path is provided by the Group Policy template
WindowsDefender.admx/adml that is included with the Microsoft Windows 11
Release 24H2 Administrative Templates (or newer).

## 1.10.3 Ensure 'Monitor file and program activity on your computer' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:
Computer Configuration\Policies\Administrative Templates\Windows
Components\Microsoft Defender Antivirus\Real-Time Protection\Monitor file and
program activity on your computer
Note: This Group Policy path is provided by the Group Policy template
WindowsDefender.admx/adml that is included with the Microsoft Windows 8.1 &
Server 2012 R2 Administrative Templates (or newer).

## 1.10.4 Ensure 'Scan all downloaded files and attachments' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:
Computer Configuration\Policies\Administrative Templates\Windows
Components\Microsoft Defender Antivirus\Real-Time Protection\Scan all downloaded
files and attachments
Note: This Group Policy path is provided by the Group Policy template
WindowsDefender.admx/adml that is included with the Microsoft Windows 8.1 &
Server 2012 R2 Administrative Templates (or newer).

## 1.10.5 Ensure 'Turn off real-time protection' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:
Computer Configuration\Policies\Administrative Templates\Windows
Components\Microsoft Defender Antivirus\Real-Time Protection\Turn off real-time
protection
Note: This Group Policy path is provided by the Group Policy template
WindowsDefender.admx/adml that is included with the Microsoft Windows 8.1 &
Server 2012 R2 Administrative Templates (or newer).

## 1.10.6 Ensure 'Turn on behavior monitoring' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:
Computer Configuration\Policies\Administrative Templates\Windows
Components\Microsoft Defender Antivirus\Real-Time Protection\Turn on behavior
monitoring
Note: This Group Policy path is provided by the Group Policy template
WindowsDefender.admx/adml that is included with the Microsoft Windows 8.1 &
Server 2012 R2 Administrative Templates (or newer).

## 1.10.7 Ensure 'Turn on process scanning whenever real-time protection is enabled' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:
Computer Configuration\Policies\Administrative Templates\Windows
Components\Microsoft Defender Antivirus\Real-Time Protection\Turn on process
scanning whenever real-time protection is enabled
Note: This Group Policy path is provided by the Group Policy template
WindowsDefender.admx/adml that is included with the Microsoft Windows 11
Release 24H2 Administrative Templates (or newer).

## 1.10.8 Ensure 'Turn on script scanning' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:
Computer Configuration\Policies\Administrative Templates\Windows
Components\Microsoft Defender Antivirus\Real-Time Protection\Turn on script
scanning
Note: This Group Policy path is provided by the Group Policy template
WindowsDefender.admx/adml that is included with the Microsoft Windows 11
Release 21H2 Administrative Templates (or newer).

## 1.11.1.1.1 Ensure 'Configure Brute-Force Protection aggressiveness' is set to 'Enabled: Medium' or higher (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to
Enabled: Medium or Enabled: High:
Computer Configuration\Policies\Administrative Templates\Windows
Components\Microsoft Defender Antivirus\Remediation\Behavioral Network
Blocks\Brute-Force Protection\Configure Brute-Force Protection aggressiveness
Note: This Group Policy path is provided by the Group Policy template
WindowsDefender.admx/adml that is included with the Microsoft Windows 11
Release 24H2 Administrative Templates (or newer).

## 1.11.1.1.2 Ensure 'Configure Remote Encryption Protection Mode' is set to 'Enabled: Audit' or higher (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: Audit or Enabled: Block:
Computer Configuration\Policies\Administrative Templates\Windows
Components\Microsoft Defender Antivirus\Remediation\Behavioral Network
Blocks\Brute-Force Protection\Configure Remote Encryption Protection Mode
Note: This Group Policy path is provided by the Group Policy template
WindowsDefender.admx/adml that is included with the Microsoft Windows 11
Release 24H2 Administrative Templates (or newer).

## 1.11.1.2.1 Ensure 'Configure how aggressively Remote Encryption Protection blocks threats' is set to 'Enabled: Medium' or higher (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to
Enabled: Medium or Enabled: High:
Computer Configuration\Policies\Administrative Templates\Windows
Components\Microsoft Defender Antivirus\Remediation\Behavioral Network
Blocks\Remote Encryption Protection\Configure how aggressively Remote Encryption
Protection blocks threats
Note: This Group Policy path is provided by the Group Policy template
WindowsDefender.admx/adml that is included with the Microsoft Windows 11
Release 24H2 Administrative Templates (or newer).

## 1.11.1.2.2 Ensure 'Configure Remote Encryption Protection Mode' is set to 'Enabled: Audit' or higher (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: Audit or Enabled: Block:
Computer Configuration\Policies\Administrative Templates\Windows
Components\Microsoft Defender Antivirus\Remediation\Behavioral Network
Blocks\Remote Encryption Protection\Configure Remote Encryption Protection Mode
Note: This Group Policy path is provided by the Group Policy template
WindowsDefender.admx/adml that is included with the Microsoft Windows 11
Release 24H2 Administrative Templates (or newer).

## 1.12.1 Ensure 'Configure Watson events' is set to 'Disabled' (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to
Disabled:
Computer Configuration\Policies\Administrative Templates\Windows
Components\Microsoft Defender Antivirus\Reporting\Configure Watson events
Note: This Group Policy path is provided by the Group Policy template
WindowsDefender.admx/adml that is included with the Microsoft Windows 8.1 &
Server 2012 R2 Administrative Templates (or newer).

## 1.12.2 Ensure 'Configure whether to report Dynamic Signature dropped events' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:
Computer Configuration\Policies\Administrative Templates\Windows
Components\Microsoft Defender Antivirus\Reporting\Configure whether to report
Dynamic Signature dropped events
Note: This Group Policy path is provided by the Group Policy template
WindowsDefender.admx/adml that is included with the Microsoft Windows 8.1 &
Server 2012 R2 Administrative Templates (or newer).

## 1.13.1 Ensure 'Check for the latest virus and spyware security intelligence before running a scheduled scan' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:
Computer Configuration\Policies\Administrative Templates\Windows
Components\Microsoft Defender Antivirus\Scan\Check for the latest virus and spyware
security intelligence before running a scheduled scan
Note: This Group Policy path is provided by the Group Policy template
WindowsDefender.admx/adml that is included with the Microsoft Windows 11
Release 24H2 Administrative Templates (or newer).

## 1.13.2 Ensure 'Scan archive files' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:
Computer Configuration\Policies\Administrative Templates\Windows
Components\Microsoft Defender Antivirus\Scan\Scan archive files
Note: This Group Policy path is provided by the Group Policy template
WindowsDefender.admx/adml that is included with the Microsoft Windows 11
Release 24H2 Administrative Templates (or newer).

## 1.13.3 Ensure 'Scan excluded files and directories during quick scans' is set to 'Enabled: 1' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: 1:
Computer Configuration\Policies\Administrative Templates\Windows
Components\Microsoft Defender Antivirus\Scan\Scan excluded files and directories
during quick scans
Note: This Group Policy path is provided by the Group Policy template
WindowsDefender.admx/adml that is included with the Microsoft Windows 11
Release 24H2 Administrative Templates (or newer).

## 1.13.4 Ensure 'Scan packed executables' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:
Computer Configuration\Policies\Administrative Templates\Windows
Components\Microsoft Defender Antivirus\Scan\Scan packed executables
Note: This Group Policy path is provided by the Group Policy template
WindowsDefender.admx/adml that is included with the Microsoft Windows 8.1 and
Server 2012 R2 Administrative Templates (or newer).

## 1.13.5 Ensure 'Scan removable drives' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:
Computer Configuration\Policies\Administrative Templates\Windows
Components\Microsoft Defender Antivirus\Scan\Scan removable drives
Note: This Group Policy path is provided by the Group Policy template
WindowsDefender.admx/adml that is included with the Microsoft Windows 8.1 &
Server 2012 R2 Administrative Templates (or newer).

## 1.13.6 Ensure 'Specify the day of the week to run a scheduled scan' is set to 'Enabled: 0' or higher, but not '8' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: 0 or higher, but not 8:
Computer Configuration\Policies\Administrative Templates\Windows
Components\Microsoft Defender Antivirus\Scan\Specify the day of the week to run a
scheduled scan
Note: This Group Policy path is provided by the Group Policy template
WindowsDefender.admx/adml that is included with the Microsoft Windows 8.1 and
Server 2012 R2 Administrative Templates (or newer).

## 1.13.7 Ensure 'Specify the scan type to use for a scheduled scan' is set to 'Enabled: Quick Scan (default)' or higher (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: 1:
Computer Configuration\Policies\Administrative Templates\Windows
Components\Microsoft Defender Antivirus\Scan\Specify the scan type to use for a
scheduled scan
Note: This Group Policy path is provided by the Group Policy template
WindowsDefender.admx/adml that is included with all versions of the Microsoft
Windows Administrative Templates.

## 1.13.8 Ensure 'Specify the time for a daily quick scan' is set to 'Enabled: 1' or higher (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: 1 or higher:
Computer Configuration\Policies\Administrative Templates\Windows
Components\Microsoft Defender Antivirus\Scan\Specify the time for a daily quick
scan
Note: This Group Policy path is provided by the Group Policy template
WindowsDefender.admx/adml that is included with the Microsoft Windows 8.1 and
Server 2012 R2 Administrative Templates (or newer).

## 1.13.9 Ensure 'Specify the time of day to run a scheduled scan' is set to 'Enabled: 1' or higher (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: 1 or higher:
Computer Configuration\Policies\Administrative Templates\Windows
Components\Microsoft Defender Antivirus\Scan\Specify the time of day to run a
scheduled scan
Note: This Group Policy path is provided by the Group Policy template
WindowsDefender.admx/adml that is included with the Microsoft Windows 8.1 and
Server 2012 R2 Administrative Templates (or newer).

## 1.13.10 Ensure 'Trigger a quick scan after X days without any scans' is set to 'Enabled: 7' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: 7 days:
Computer Configuration\Policies\Administrative Templates\Windows
Components\Microsoft Defender Antivirus\Scan\Trigger a quick scan after X days
without any scans
Note: This Group Policy path is provided by the Group Policy template
WindowsDefender.admx/adml that is included with the Microsoft Windows 11
Release 24H2 Administrative Templates (or newer).

## 1.13.11 Ensure 'Turn on e-mail scanning' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:
Computer Configuration\Policies\Administrative Templates\Windows
Components\Microsoft Defender Antivirus\Scan\Turn on e-mail scanning
Note: This Group Policy path is provided by the Group Policy template
WindowsDefender.admx/adml that is included with the Microsoft Windows 8.1 &
Server 2012 R2 Administrative Templates (or newer).

## 1.14.1 Ensure 'Specify the interval to check for security intelligence updates' is set to 'Enabled: 4' or fewer, but not '0' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: 4 or fewer, but not 0:
Computer Configuration\Policies\Administrative Templates\Windows
Components\Microsoft Defender Antivirus\Security Intelligence Updates\Specify the
interval to check for security intelligence updates
Note: This Group Policy path is provided by the Group Policy template
WindowsDefender.admx/adml that is included with the Microsoft Windows 8.1 and
Server 2012 R2 Administrative Templates (or newer).

## 1.15.1 Ensure 'Specify threat alert levels at which default action should not be taken when detected' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:
Computer Configuration\Policies\Administrative Templates\Windows
Components\Microsoft Defender Antivirus\Threats\Specify threat alert levels at
which default action should not be taken when detected
Note: This Group Policy section is provided by the Group Policy template
WindowsDefender.admx/adml that is included with all versions of the Microsoft
Windows Administrative Templates.

## 1.15.2 Ensure 'Specify threat alert levels at which default action should not be taken when detected' is set to 'Enabled: Medium: 2 or 3' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled with (value name) 2 and (value) 2 or Enabled with (value name) 2 and
(value) 3:
Computer Configuration\Policies\Administrative Templates\Windows
Components\Microsoft Defender Antivirus\Threats\Specify threat alert levels at
which default action should not be taken when detected
Note: This Group Policy section is provided by the Group Policy template
WindowsDefender.admx/adml that is included with all versions of the Microsoft
Windows Administrative Templates.

## 1.15.3 Ensure 'Specify threat alert levels at which default action should not be taken when detected' is set to 'Enabled: High: 2 or 3' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled with (value name) 4 and (value) 2 or Enabled with (value name) 4 and
(value) 3:
Computer Configuration\Policies\Administrative Templates\Windows
Components\Microsoft Defender Antivirus\Threats\Specify threat alert levels at
which default action should not be taken when detected
Note: This Group Policy section is provided by the Group Policy template
WindowsDefender.admx/adml that is included with all versions of the Microsoft
Windows Administrative Templates.

## 1.15.4 Ensure 'Specify threat alert levels at which default action should not be taken when detected' is set to 'Enabled: Severe: 2 or 3' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled with (value name) 5 and (value) 2 or Enabled with (value name) 5 and
(value) 3:
Computer Configuration\Policies\Administrative Templates\Windows
Components\Microsoft Defender Antivirus\Threats\Specify threat alert levels at
which default action should not be taken when detected
Note: This Group Policy section is provided by the Group Policy template
WindowsDefender.admx/adml that is included with all versions of the Microsoft
Windows Administrative Templates.

## 1.16 Ensure 'Configure detection for potentially unwanted applications' is set to 'Enabled: Block' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: Block:
Computer Configuration\Policies\Administrative Templates\Windows
Components\Microsoft Defender Antivirus\Configure detection for potentially
unwanted applications
Note: This Group Policy path is provided by the Group Policy template
WindowsDefender.admx/adml that is included with the Microsoft Windows 10
Release 1809 & Server 2019 Administrative Templates (or newer).

## 1.17 Ensure 'Control whether exclusions are visible to local users' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:
Computer Configuration\Policies\Administrative Templates\Windows
Components\Microsoft Defender Antivirus\Control whether exclusions are visible to
local users
Note: This Group Policy path is provided by the Group Policy template
WindowsDefender.admx/adml that is included with the Microsoft Windows 11
Release 24H2 Administrative Templates (or newer).

## 1.18 Ensure 'Turn off routine remediation' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:
Computer Configuration\Policies\Administrative Templates\Windows
Components\Microsoft Defender Antivirus\Turn off routine remediation
Note: This Group Policy path is provided by the Group Policy template
WindowsDefender.admx/adml that is included with all versions of the Microsoft
Windows Administrative Templates.
