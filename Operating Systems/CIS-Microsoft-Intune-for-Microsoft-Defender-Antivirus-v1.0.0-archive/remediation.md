# Remediation steps - CIS Microsoft Intune for Microsoft Defender Antivirus Benchmark v1.0.0 (archived)

The scripts in this folder set registry values. This file has the steps for every recommendation, including password policy, user rights, audit policy and the other settings the scripts leave out.

## 1.3.1 Ensure 'Configure local setting override for reporting to Microsoft MAPS' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Disabled.
Administrative Templates\Windows Components\Microsoft Defender
Antivirus\MAPS\Configure local setting override for reporting to Microsoft
MAPS

## 1.3.2 Ensure 'Configure the 'Block at First Sight' feature' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled:
Administrative Templates\Microsoft Defender Antivirus\MAPS\Configure the
'Block at First Sight' feature

## 1.8.1 Ensure 'Turn on process scanning whenever real-time protection is enabled' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled:
Administrative Templates\Microsoft Defender Antivirus\Real-Time
Protection\Turn on process scanning whenever real-time protection is enabled

## 1.10.1 Ensure 'Configure Watson events' is set to 'Disabled' (Automated)

Level: L2

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Disabled.
Administrative Templates\Windows Components\Microsoft Defender
Antivirus\Reporting\Configure Watson events

## 1.14 Ensure 'Turn off routine remediation' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Disabled:
Administrative Templates\Windows Components\Microsoft Defender Antivirus\Turn
off routine remediation

## 2.1 Ensure 'Allow Archive Scanning' is set to 'Allowed' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Allowed. Scans the archive files.:
Defender\Allow Archive Scanning
To establish the recommended configuration via Endpoint Security Blade:
1. Navigate to Endpoint Security
2. Click Antivirus
3. Click Create Profile
4. Select Windows for the Platform and Microsoft Defender Antivirus for
Profile
5. Name the profile
6. Configure Allow Archive Scanning to Allowed

## 2.2 Ensure 'Allow Behavior Monitoring' is set to 'Allowed' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Allowed. Turns on real-time behavior monitoring..
Defender\Allow Behavior Monitoring
To establish the recommended configuration via Endpoint Security Blade:
1. Navigate to Endpoint Security
2. Click Antivirus
3. Click Create Profile
4. Select Windows for the Platform and Microsoft Defender Antivirus for
Profile
5. Name the profile
6. Configure Allow Behavior Monitoring to Allowed. Turns on real-time
behavior monitoring.

## 2.3 Ensure 'Allow Cloud Protection' is set to 'Allowed' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Allowed. Turns on Cloud Protection..
Defender\Allow Cloud Protection
To establish the recommended configuration via Endpoint Security Blade:
1. Navigate to Endpoint Security
2. Click Antivirus
3. Click Create Profile
4. Select Windows for the Platform and Microsoft Defender Antivirus for
Profile
5. Name the profile
6. Configure Allow Cloud Protection to Allowed. Turns on Cloud
Protection.

## 2.4 Ensure 'Allow Email Scanning' is set to 'Allowed' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Allowed. Turns on email scanning..
Defender\Allow Email Scanning
To establish the recommended configuration via Endpoint Security Blade:
1. Navigate to Endpoint Security
2. Click Antivirus
3. Click Create Profile
4. Select Windows for the Platform and Microsoft Defender Antivirus for
Profile
5. Name the profile
6. Configure Allow Email Scanning to Allowed. Turns on email scanning.

## 2.5 Ensure 'Allow Full Scan Removable Drive Scanning' is set to 'Allowed' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Allowed. Scans removable drives..
Defender Antivirus\Allow Full Scan Removable Drive Scanning
To establish the recommended configuration via Endpoint Security Blade:
1. Navigate to Endpoint Security
2. Click Antivirus
3. Click Create Profile
4. Select Windows for the Platform and Microsoft Defender Antivirus for
Profile
5. Name the profile
6. Configure Allow Full Scan Removable Drive Scanning to Allowed. Scans
removable drives.

## 2.6 Ensure 'Allow On Access Protection' is set to 'Allow' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Allow:
Defender\Allow On Access Protection
To establish the recommended configuration via Endpoint Security Blade:
1. Navigate to Endpoint Security
2. Click Antivirus
3. Click Create Profile
4. Select Windows for the Platform and Microsoft Defender Antivirus for
Profile
5. Name the profile
6. Configure Allow On Access Protection to Allow

## 2.7 Ensure 'Allow Realtime Monitoring' is set to 'Allowed' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Allowed. Turns on and runs the real-time monitoring
service..
Defender\Allow Realtime Monitoring
To establish the recommended configuration via Endpoint Security Blade:
1. Navigate to Endpoint Security
2. Click Antivirus
3. Click Create Profile
4. Select Windows for the Platform and Microsoft Defender Antivirus for
Profile
5. Name the profile
6. Configure Allow Realtime Monitoring to Allowed. Turns on and runs
the real-time monitoring service.

## 2.8 Ensure 'Allow scanning of all downloaded files and attachments' is set to 'Allowed' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Allowed.
Defender\Allow scanning of all downloaded files and attachments
To establish the recommended configuration via Endpoint Security Blade:
1. Navigate to Endpoint Security
2. Click Antivirus
3. Click Create Profile
4. Select Windows for the Platform and Microsoft Defender Antivirus for
Profile
5. Name the profile
6. Configure Allow scanning of all downloaded files and attachments to
Allowed

## 2.9 Ensure 'Allow Script Scanning' is set to 'Allowed' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Allowed.
Defender\Allow Script Scanning
To establish the recommended configuration via Endpoint Security Blade:
1. Navigate to Endpoint Security
2. Click Antivirus
3. Click Create Profile
4. Select Windows for the Platform and Microsoft Defender Antivirus for
Profile
5. Name the profile
6. Configure Allow Script Scanning to Allowed

## 2.10 Ensure 'ASR: Block abuse of exploited vulnerable signed drivers' is set to 'Block' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Block.
Defender\Block abuse of exploited vulnerable signed drivers (Device)

## 2.11 Ensure 'ASR: Block Adobe Reader from creating child processes' is set to 'Block' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Block.
Defender\Block Adobe Reader from creating child processes

## 2.12 Ensure 'ASR: Block all Office applications from creating child processes' is set to 'Audit' or higher (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Audit or Block.
Defender\Block all Office applications from creating child processes

## 2.13 Ensure 'ASR: Block credential stealing from the Windows local security authority subsystem' is set to 'Block' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Block.
Defender\Block credential stealing from the Windows local security authority
subsystem

## 2.14 Ensure 'ASR: Block executable content from email client and webmail' is set to 'Block' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Block.
Defender\Block executable content from email client and webmail

## 2.15 Ensure 'ASR: Block executable files from running unless they meet a prevalence, age, or trusted list criterion' is set to 'Audit' or higher (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Audit or Block.
Defender\Block executable files from running unless they meet a prevalence,
age, or trusted list criterion

## 2.16 Ensure 'ASR: Block execution of potentially obfuscated scripts' is set to 'Audit' or higher (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Audit or Block.
Defender\Block execution of potentially obfuscated scripts

## 2.17 Ensure 'ASR: Block JavaScript or VBScript from launching downloaded executable content' is set to 'Block' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Block.
Defender\Block JavaScript or VBScript from launching downloaded executable
content

## 2.18 Ensure 'ASR: Block Office applications from creating executable content' is set to 'Block' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Block.
Defender\Block Office applications from creating executable content

## 2.19 Ensure 'ASR: Block Office applications from injecting code into other processes' is set to 'Block' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Block.
Defender\Block Office applications from injecting code into other processes

## 2.20 Ensure 'ASR: Block Office communication application from creating child processes' is set to 'Audit' or higher (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Audit or Block.
Defender\Block Office communication application from creating child processes

## 2.21 Ensure 'ASR: Block persistence through WMI event subscription' is set to 'Block' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Block.
Defender\Block persistence through WMI event subscription

## 2.22 Ensure 'ASR: Block process creations originating from PSExec and WMI commands' is set to 'Audit' or higher (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Audit or Block.
Defender\Block process creations originating from PSExec and WMI commands

## 2.23 Ensure 'ASR: Block rebooting machine in Safe Mode' is set to 'Block' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Block.
Defender\Block rebooting machine in Safe Mode

## 2.24 Ensure 'ASR: Block untrusted and unsigned processes that run from USB' is set to 'Block' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Block.
Defender\Block untrusted and unsigned processes that run from USB

## 2.25 Ensure 'ASR: Block Win32 API calls from Office macros' is set to 'Block' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Block.
Defender\Block Win32 API calls from Office macros

## 2.26 Ensure 'ASR: Use advanced protection against ransomware' is set to 'Audit' or higher (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Audit or Block.
Defender\Use advanced protection against ransomware

## 2.27 Ensure 'Check For Signatures Before Running Scan' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled:
Defender\Check For Signatures Before Running Scan
To establish the recommended configuration via Endpoint Security Blade:
1. Navigate to Endpoint Security
2. Click Antivirus
3. Click Create Profile
4. Select Windows for the Platform and Microsoft Defender Antivirus for
Profile
5. Name the profile
6. Configure Check For Signatures Before Running Scan to Enabled

## 2.28 Ensure 'Cloud Block Level' is set to Enabled: High blocking level' or higher (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: High blocking level, High+ blocking level, or Zero tolerance
blocking level:
Computer Configuration\Policies\Administrative Templates\Windows
Components\Microsoft Defender Antivirus\MpEngine\Select cloud protection
level
Note: This Group Policy path is provided by the Group Policy template
WindowsDefender.admx/adml that is included with the Microsoft Windows 11 version
24H2 Administrative Templates (or newer).

## 2.29 Ensure ‘Cloud Extended Timeout’ is set to '1 or higher, but not 0' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to 1 or higher, but not 0:
Defender\Cloud Extended Timeout
To establish the recommended configuration via Endpoint Security Blade:
1. Navigate to Endpoint Security
2. Click Antivirus
3. Click Create Profile
4. Select Windows for the Platform and Microsoft Defender Antivirus for
Profile
5. Name the profile
6. Configure Cloud Extended Timeout to 1 or higher, but not 0

## 2.30 Ensure 'Days Until Aggressive Catchup Quick Scan' is set to '7' days (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to 7 days.
Defender\Days Until Aggressive Catchup Quick Scan

## 2.31 Ensure 'Enable Convert Warn To Block' is set to 'Warn verdicts are converted to block' (Automated)

Level: L2

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Warn verdicts are converted to block.
Defender\Enable Convert Warn To Block

## 2.32 Ensure 'Enable Dynamic Signature Dropped Event Reporting' is set to 'Dynamic Security intelligence update events will be reported.' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Dynamic Security intelligence update events will be
reported.:
Defender\Enable Dynamic Signature Dropped Event Reporting

## 2.33 Ensure 'Enable File Hash Computation' is set to 'Enable' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enable.
Defender\Enable File Hash Computation

## 2.34 Ensure 'Enable Network Protection' is set to 'Enabled (block mode)' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled (block mode):
Defender\Enable Network Protection
To establish the recommended configuration via Endpoint Security Blade:
1. Navigate to Endpoint Security
2. Click Antivirus
3. Click Create Profile
4. Select Windows for the Platform and Microsoft Defender Antivirus for
Profile
5. Name the profile
6. Configure Enable Network Protection to Enabled (block mode)

## 2.35 Ensure 'Hide Exclusions From Local Users' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to If you enable this setting, local users will no
longer be able to see the exclusion list in Windows Security App or
via PowerShell..
Defender\Hide Exclusions From Local Users

## 2.36 Ensure 'Oobe Enable Rtp And Sig Update' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to If you enable this setting, real-time protection
and Security Intelligence Updates are enabled during OOBE..
Defender\Oobe Enable Rtp And Sig Update

## 2.37 Ensure 'PUA Protection' is set to 'PUA Protection on' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to PUA Protection on. Detected items are blocked. They
will show in history along with other threats.:
Defender\PUA Protection
To establish the recommended configuration via Endpoint Security Blade:
1. Navigate to Endpoint Security
2. Click Antivirus
3. Click Create Profile
4. Select Windows for the Platform and Microsoft Defender Antivirus for
Profile
5. Name the profile
6. Configure PUA Protection to PUA Protection on. Detected items are
blocked. They will show in history along with other threats.

## 2.38 Ensure 'Quick Scan Include Exclusions' is set to '1' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to If you set this setting to 1, all files and
directories that are excluded from real-time protection using
contextual exclusions are scanned during a quick scan.
Defender\Quick Scan Include Exclusions

## 2.39 Ensure 'Real Time Scan Direction' is set to 'Monitor all files bi-directional' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Monitor all files bi-directional:
Defender/Real Time Scan Direction
To establish the recommended configuration via Endpoint Security Blade:
1. Navigate to Endpoint Security
2. Click Antivirus
3. Click Create Profile
4. Select Windows for the Platform and Microsoft Defender Antivirus for
Profile
5. Name the profile
6. Configure Real Time Scan Direction to Monitor all files bi-
directional

## 2.40 Ensure 'Remote Encryption Protection Aggressiveness' is set to 'Medium' or higher (Automated)

Level: L2

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Medium: Use cloud aggregation and block when
confidence level is above 99% or High: Use cloud intel and context, and
block when confidence level is above 90%.
Defender\Remote Encryption Protection Aggressiveness

## 2.41 Ensure 'Remote Encryption Protection Configured State' is set to 'Audit: Generate EDR detections without blocking' or higher (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Audit: Generate EDR detections without blocking or
Block: Prevent suspicious and malicious behaviors.
Defender\Remote Encryption Protection Configured State

## 2.42 Ensure 'Scan Parameter' is set to 'Quick Scan' or higher (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Quick Scan or Full Scan:
Defender\Scan Parameter
To establish the recommended configuration via Endpoint Security Blade:
1. Navigate to Endpoint Security
2. Click Antivirus
3. Click Create Profile
4. Select Windows for the Platform and Microsoft Defender Antivirus for
Profile
5. Name the profile
6. Configure Scan Parameter to Quick Scan or Full Scan

## 2.43 Ensure 'Schedule Quick Scan Time' is set to '1' or higher (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to 1 or higher:
Defender\Schedule Quick Scan Time
To establish the recommended configuration via Endpoint Security Blade:
1. Navigate to Endpoint Security
2. Click Antivirus
3. Click Create Profile
4. Select Windows for the Platform and Microsoft Defender Antivirus for
Profile
5. Name the profile
6. Configure Schedule Quick Scan Time to 1 or higher

## 2.44 Ensure 'Schedule Scan Time' is set to '1' or higher (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to 1 or higher:
Defender\Schedule Scan Time
To establish the recommended configuration via Endpoint Security Blade:
1. Navigate to Endpoint Security
2. Click Antivirus
3. Click Create Profile
4. Select Windows for the Platform and Microsoft Defender Antivirus for
Profile
5. Name the profile
6. Configure Schedule Scan Time to 1 or higher

## 2.45 Ensure 'Schedule Scan Day' is set to 'Enabled: 0' or higher, but not '8' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled: 0 or higher, but not 8:
Defender\Schedule Scan Day
To establish the recommended configuration via Endpoint Security Blade:
1. Navigate to Endpoint Security
2. Click Antivirus
3. Click Create Profile
4. Select Windows for the Platform and Microsoft Defender Antivirus for
Profile
5. Name the profile
6. Configure Schedule Scan Day to Enabled: 0 or higher, but not 8

## 2.46 Ensure 'Signature Update Interval' is set to '4' or fewer, but not '0' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to 4 or fewer, but not 0:
Defender\Signature Update Interval
To establish the recommended configuration via Endpoint Security Blade:
1. Navigate to Endpoint Security
2. Click Antivirus
3. Click Create Profile
4. Select Windows for the Platform and Microsoft Defender Antivirus for
Profile
5. Name the profile
6. Configure Signature Update Interval to 4 or fewer, but not 0

## 2.47 Ensure 'Submit Samples Consent' is set to 'Enabled: Send safe samples automatically' or higher (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled: Send safe samples automatically or Enabled:
Send all samples automatically:
Defender\Submit Samples Consent
To establish the recommended configuration via Endpoint Security Blade:
1. Navigate to Endpoint Security
2. Click Antivirus
3. Click Create Profile
4. Select Windows for the Platform and Microsoft Defender Antivirus for
Profile
5. Name the profile
6. Configure Submit Samples Consent to Enabled: Send safe samples
automaticallyorEnabled: Send all samples automatically`

## 2.48 Ensure 'Remediation action for Moderate severity threats' is set to 'Quarantine or Remove' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Quarantine. Moves files to quarantine. or Remove.
Removes files from system.:
Defender\Remediation action for Moderate severity threats
To establish the recommended configuration via Endpoint Security Blade:
1. Navigate to Endpoint Security
2. Click Antivirus
3. Click Create Profile
4. Select Windows for the Platform and Microsoft Defender Antivirus for
Profile
5. Name the profile
6. Configure Remediation action for Moderate severity threats to
Quarantine. Moves files to quarantine or Remove. Removes files
from system.

## 2.49 Ensure 'Remediation action for High severity threats' is set to 'Quarantine or Remove' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Quarantine. Moves files to quarantine. or Remove.
Removes files from system.:
Defender\Remediation action for High severity threats
To establish the recommended configuration via Endpoint Security Blade:
1. Navigate to Endpoint Security
2. Click Antivirus
3. Click Create Profile
4. Select Windows for the Platform and Microsoft Defender Antivirus for
Profile
5. Name the profile
6. Configure Remediation action for High severity threats to
Quarantine. Moves files to quarantine or Remove. Removes files
from system.

## 2.50 Ensure 'Remediation action for Severe threats' is set to 'Quarantine or Remove' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Quarantine. Moves files to quarantine. or Remove.
Removes files from system.:
Defender\Remediation action for Severe threats
To establish the recommended configuration via Endpoint Security Blade:
1. Navigate to Endpoint Security
2. Click Antivirus
3. Click Create Profile
4. Select Windows for the Platform and Microsoft Defender Antivirus for
Profile
5. Name the profile
6. Configure Remediation action for Severe threats to Quarantine. Moves
files to quarantine or Remove. Removes files from system.
