# Remediation steps - CIS Microsoft Windows 11 STIG Benchmark v1.2.0

The scripts in this folder set registry values. This file has the steps for every recommendation, including password policy, user rights, audit policy and the other settings the scripts leave out.

## 1.1 WN11-00-000005 Domain-joined systems must use Windows 11 Enterprise Edition 64-bit version. (Manual)

Level: CAT II

Use Windows 11 Enterprise 64-bit version for domain-joined systems.

## 1.2 WN11-00-000010 Windows 11 domain-joined systems must have a Trusted Platform Module (TPM) enabled. (Manual)

Level: CAT II

For standalone systems, this is NA.
Virtualization-based security, including Credential Guard, currently cannot be
implemented in virtual desktop implementations (VDI) due to specific supporting
requirements including a TPM, UEFI with Secure Boot, and the capability to run the
Hyper-V feature within the virtual desktop.
For VDIs where the virtual desktop instance is deleted or refreshed upon logoff, this is
NA.
Ensure domain-joined systems must have a TPM that is configured for use. (Versions
2.0 support Credential Guard.)
The TPM must be enabled in the firmware. Run "tpm.msc" for configuration options in
Windows.

## 1.3 WN11-00-000015 Windows 11 systems must have Unified Extensible Firmware Interface (UEFI) firmware and be configured to run in UEFI mode, not Legacy BIOS. (Manual)

Level: CAT II

Configure UEFI firmware to run in UEFI mode, not Legacy BIOS mode.

## 1.4 WN11-00-000020 Secure Boot must be enabled on Windows 11 systems. (Manual)

Level: CAT II

Enable Secure Boot in the system firmware.

## 1.5 WN11-00-000025 Windows 11 must employ automated mechanisms to determine the state of system components with regard to flaw remediation using the following frequency (Manual)

Level: CAT II

Install DOD-approved ESS software and ensure it is operating continuously.

## 1.6 WN11-00-000030 Windows 11 information systems must use BitLocker to encrypt all disks to protect the confidentiality and integrity of all information at rest. (Manual)

Level: CAT I

Enable full disk encryption on all information systems (including SIPRNet) using
BitLocker.
BitLocker, included in Windows, can be enabled in the Control Panel under "BitLocker
Drive Encryption" as well as other management tools.
Note: An alternate encryption application may be used in lieu of BitLocker providing it is
configured for full disk encryption and satisfies the pre-boot authentication requirements
(WN11-00-000031 and WN11-00-000032).

## 1.7 WN11-00-000031 Windows 11 systems must use a BitLocker PIN for pre-boot authentication. (Automated)

Level: CAT I

Configure the policy value for
Computer Configuration >> Administrative Templates >> Windows Components >>
BitLocker Drive Encryption >> Operating System Drives "Require additional
authentication at startup"
to "Enabled" with "Configure TPM Startup PIN:" set to "Require startup PIN with TPM"
or with "Configure TPM startup key and PIN:" set to "Require startup key and PIN with
TPM".

## 1.8 WN11-00-000032 Windows 11 systems must use a BitLocker PIN with a minimum length of six digits for pre-boot authentication. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Administrative Templates >> Windows Components >>
BitLocker Drive Encryption >> Operating System Drives "Configure minimum PIN
length for startup"
to "Enabled" with "Minimum characters:" set to "6" or greater.

## 1.9 WN11-00-000035 The operating system must employ a deny-all, permit-by-exception policy to allow the execution of authorized software programs. (Manual)

Level: CAT II

Configure an application allowlisting program to employ a deny-all, permit-by-exception
policy to allow the execution of authorized software programs.
Configuration of allowlisting applications will vary by the program. AppLocker is an
allowlisting application built into Windows 11 Enterprise.
If AppLocker is used, it is configured through group policy in
Computer Configuration >> Windows Settings >> Security Settings >>
Application Control Policies >> AppLocker.
Implementation guidance for AppLocker is available in the NSA paper "Application
allowlisting using Microsoft AppLocker" at the following link:
https://docs.microsoft.com/en-us/windows/security/threat-protection/windows-defender-
application-control/applocker/applocker-policies-deployment-guide

## 1.10 WN11-00-000040 Windows 11 systems must be maintained at a supported servicing level. (Manual)

Level: CAT I

Update systems on the Semi-Annual Channel to "Microsoft Windows 11 Version 22H2
(OS Build 22621.380)" or greater.

## 1.11 WN11-00-000045 The Windows 11 system must use an antivirus program. (Manual)

Level: CAT I

Install Microsoft Defender Antivirus or a third-party antivirus solution.

## 1.12 WN11-00-000050 Local volumes must be formatted using NTFS. (Manual)

Level: CAT I

Format all local volumes to use NTFS.

## 1.13 WN11-00-000055 Alternate operating systems must not be permitted on the same system. (Manual)

Level: CAT II

Ensure Windows 11 is the only operating system on a device. Remove alternate
operating systems.

## 1.14 WN11-00-000060 Non-system-created file shares on a system must limit access to groups that require it. (Manual)

Level: CAT II

If a non-system-created share is required on a system, configure the share and NTFS
permissions to limit access to the specific groups or accounts that require it.
Remove any unnecessary non-system-created shares.

## 1.15 WN11-00-000065 Unused accounts must be disabled or removed from the system after 35 days of inactivity. (Manual)

Level: CAT III

Review local accounts and verify their necessity. Disable or delete any active accounts
that have not been used in the last 35 days.

## 1.16 WN11-00-000070 Only accounts responsible for the administration of a system must have Administrator rights on the system. (Manual)

Level: CAT I

Configure the system to include only administrator groups or accounts that are
responsible for the system in the local Administrators group.
For domain-joined workstations, the Domain Admins group must be replaced by a
domain workstation administrator group.
Remove any standard user accounts.

## 1.17 WN11-00-000075 Only accounts responsible for the backup operations must be members of the Backup Operators group. (Manual)

Level: CAT II

Create separate accounts for backup operations for users with this privilege.

## 1.18 WN11-00-000080 Only authorized user accounts must be allowed to create or run virtual machines on Windows 11 systems. (Manual)

Level: CAT II

For Hyper-V, remove any unauthorized groups or user accounts from the "Hyper-V
Administrators" group.
For hosted hypervisors other than Hyper-V, restrict access to create or run virtual
machines to authorized user accounts only.

## 1.19 WN11-00-000085 Standard local user accounts must not exist on a system in a domain. (Manual)

Level: CAT III

Limit local user accounts on domain-joined systems. Remove any unauthorized local
accounts.

## 1.20 WN11-00-000090 Accounts must be configured to require password expiration. (Manual)

Level: CAT II

Configure all passwords to expire. Run "Computer Management". Navigate to System
Tools >> Local Users and Groups >> Users. Double-click each active account. Ensure
"Password never expires" is not checked on all active accounts.

## 1.21 WN11-00-000095 Permissions for system files and directories must conform to minimum requirements. (Manual)

Level: CAT II

Maintain the default file system permissions and configure the Security Option:
"Network access: Let everyone permissions apply to anonymous users" to "Disabled"
(WN11-SO-000160).

## 1.22 WN11-00-000100 Internet Information System (IIS) or its subcomponents must not be installed on a workstation. (Manual)

Level: CAT I

Uninstall "Internet Information Services" or "Internet Information Services Hostable Web
Core" from the system.

## 1.23 WN11-00-000105 Simple Network Management Protocol (SNMP) must not be installed on the system. (Manual)

Level: CAT II

Uninstall "Simple Network Management Protocol (SNMP)" from the system.
Run "Programs and Features". Select "Turn Windows Features on or off". De-select
"Simple Network Management Protocol (SNMP)".

## 1.24 WN11-00-000110 Simple TCP/IP Services must not be installed on the system. (Automated)

Level: CAT II

Uninstall "Simple TCPIP Services (i.e. echo, daytime etc.)" from the system.
Run "Programs and Features". Select "Turn Windows Features on or off". De-select
"Simple TCPIP Services (i.e. echo, daytime etc.)".

## 1.25 WN11-00-000115 The Telnet Client must not be installed on the system. (Manual)

Level: CAT II

Uninstall "Telnet Client" from the system.
Run "Programs and Features". Select "Turn Windows Features on or off".
De-select "Telnet Client".

## 1.26 WN11-00-000120 The TFTP Client must not be installed on the system. (Manual)

Level: CAT II

Uninstall "TFTP Client" from the system.
Run "Programs and Features". Select "Turn Windows Features on or off". De-select
"TFTP Client".

## 1.27 WN11-00-000125 Copilot must be disabled for Windows 11. (Manual)

Level: CAT II

Open PowerShell as an administrator. Run the following command:
Get-AppxPackage -AllUsers CoPilot | Remove-AppxPackage -AllUsers

## 1.28 WN11-00-000126 Windows 11 systems must block consumer account user authentication. (Automated)

Level: CAT II

Configure the following Group Policy:
Computer Configuration >> Administrative Templates >> Windows Components >>
Microsoft Account "block all consumer Microsoft account user authentication"
to "Enabled".
For systems managed by Intune, apply the DOD Windows 11 STIG Settings Catalog (or
equivalent Intune policy) found in the Intune policy package available on cyber.mil.
Steps to create an Intune policy:
1. Sign in to the Intune admin center >> Devices >> Configuration >> Create >>
New Policy.
2. Platform: Windows 10 and later. Profile type: Settings Catalog, then click
"Create".
3. Basics: Provide a Name and Description of the profile, then click "Next".
4. Configuration settings: Click "+ Add settings" and search for consumer under the
Settings picker. Under the Administrative Templates\Windows
Components\Microsoft account category, check the box next to "Block all
consumer Microsoft account user authentication". Click the Enabled radio button,
then click "Next".
5. Scope tags: (optional), then click "Next".
6. Assignments: Assign the policy to Entra security groups that contain the target
users or devices, then click "Next".
7. Review + create: Review the deployment summary, then click "Create".

## 1.29 WN11-00-000130 Software certificate installation files must be removed from Windows 11. (Manual)

Level: CAT II

Remove any certificate installation files (*.p12 and *.pfx) found on a system.
Note: This does not apply to server-based applications that have a requirement for .p12
certificate files (e.g., Oracle Wallet Manager) or Adobe PreFlight certificate files.

## 1.30 WN11-00-000135 A host-based firewall must be installed and enabled on the system. (Manual)

Level: CAT II

Install and enable a host-based firewall on the system.

## 1.31 WN11-00-000140 Inbound exceptions to the firewall on Windows 11 domain workstations must only allow authorized remote management hosts. (Manual)

Level: CAT II

Configure firewall exceptions to inbound connections on domain workstations to include
only authorized remote management hosts.
Configure only inbound connection exceptions for authorized remote management
hosts.
Computer Configuration >> Windows Settings >> Security Settings >> Windows
Defender Firewall with Advanced Security >> Windows Defender Firewall with
Advanced Security >> Inbound Rules (this link will be in the right pane)
For any inbound rules that allow connections, configure the Scope for Remote IP
address to those of authorized remote management hosts. This may be defined as an
IP address, subnet or range. Apply the rule to all firewall profiles.
If a third-party firewall is used, configure inbound exceptions to only include authorized
remote management hosts.

## 1.32 WN11-00-000150 Structured Exception Handling Overwrite Protection (SEHOP) must be enabled. (Automated)

Level: CAT I

Configure the policy value for
Computer Configuration >> Administrative Templates >> MS Security Guide >>
"Enable Structured Exception Handling Overwrite Protection (SEHOP)"
to "Enabled".
This policy setting requires the installation of the SecGuide custom templates included
with the STIG package. "SecGuide.admx" and "SecGuide.adml" must be copied to the
\Windows\PolicyDefinitions and \Windows\PolicyDefinitions\en-US directories
respectively.

## 1.33 WN11-00-000155 The Windows PowerShell 2.0 feature must be disabled on the system. (Manual)

Level: CAT II

Disable "Windows PowerShell 2.0" on the system.
Run "Windows PowerShell" with elevated privileges (run as administrator). Enter the
following: Disable-WindowsOptionalFeature -Online -FeatureName
MicrosoftWindowsPowerShellV2Root
This command must disable both "MicrosoftWindowsPowerShellV2Root" and
"MicrosoftWindowsPowerShellV2", which correspond to "Windows PowerShell 2.0" and
"Windows PowerShell 2.0 Engine" respectively in "Turn Windows features on or off".
Alternately: Search for "Features". Select "Turn Windows features on or off". De-select
"Windows PowerShell 2.0".

## 1.34 WN11-00-000160 The Server Message Block (SMB) v1 protocol must be disabled on the system. (Manual)

Level: CAT II

Disable the SMBv1 protocol.
Run "Windows PowerShell" with elevated privileges (run as administrator).
Enter the following: Disable-WindowsOptionalFeature -Online -FeatureName
SMB1Protocol
Alternately: Search for "Features".
Select "Turn Windows features on or off".
De-select "SMB 1.0/CIFS File Sharing Support".

## 1.35 WN11-00-000165 The Server Message Block (SMB) v1 protocol must be disabled on the SMB server. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Administrative Templates >> MS Security Guide >>
"Configure SMBv1 Server"
to "Disabled".
This policy setting requires the installation of the SecGuide custom templates included
with the STIG package. "SecGuide.admx" and "SecGuide.adml" must be copied to the
\Windows\PolicyDefinitions and \Windows\PolicyDefinitions\en-US directories,
respectively.
The system must be restarted for the change to take effect.

## 1.36 WN11-00-000170 The Server Message Block (SMB) v1 protocol must be disabled on the SMB client. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Administrative Templates >> MS Security Guide >>
"Configure SMBv1 client driver"
to "Enabled" with "Disable driver (recommended)" selected for "Configure MrxSmb10
driver".
This policy setting requires the installation of the SecGuide custom templates included
with the STIG package. "SecGuide.admx" and "SecGuide.adml" must be copied to the
\Windows\PolicyDefinitions and \Windows\PolicyDefinitions\en-US directories,
respectively.
The system must be restarted for the changes to take effect.

## 1.37 WN11-00-000175 The Secondary Logon service must be disabled on Windows 11. (Manual)

Level: CAT II

Configure the "Secondary Logon" service "Startup Type" to "Disabled".

## 1.38 WN11-00-000190 Orphaned security identifiers (SIDs) must be removed from user rights on Windows 11. (Manual)

Level: CAT II

Remove any unresolved SIDs found in User Rights assignments and determined to not
be for currently valid accounts or groups by removing the accounts or groups from the
appropriate group policy.

## 1.39 WN11-00-000210 Bluetooth must be turned off unless approved by the organization. (Manual)

Level: CAT II

Turn off Bluetooth radios not organizationally approved.
For systems managed by Intune, apply the DOD Windows 11 STIG Settings Catalog (or
equivalent Intune policy) found in the Intune policy package available on cyber.mil.
Steps to create an Intune policy:
1. Sign in to the Intune admin center >> Devices >> Configuration >> Create >>
New Policy.
2. Platform: Windows 10 and later. Profile type: Settings Catalog, then click
"Create".
3. Basics: Provide a Name and Description of the profile, then click "Next".
4. Configuration settings: Click "+ Add settings" and search for connectivity under
the Settings picker. Under the Connectivity category, check the box next to Allow
Bluetooth setting. Choose the first option, "Disallow Bluetooth", then click "Next".
5. Scope tags: (optional), then click "Next".
6. Assignments: Assign the policy to Entra security groups that contain the target
users or devices, then click "Next".
7. Review + create: Review the deployment summary, then click "Create".

## 1.40 WN11-00-000230 The system must notify the user when a Bluetooth device attempts to connect. (Manual)

Level: CAT II

Configure Bluetooth to notify users if devices attempt to connect. View Bluetooth
Settings. Ensure "Alert me when a new Bluetooth device wants to connect" is checked.

## 1.41 WN11-00-000240 Administrative accounts must not be used with applications that access the internet, such as web browsers, or with potential internet sources, such as email. (Manual)

Level: CAT I

Establish and enforce a policy that prohibits administrative accounts from using
applications that access the internet, such as web browsers, or with potential internet
sources, such as email. Define specific exceptions for local service administration.
These exceptions may include HTTP(S)-based tools that are used for the administration
of the local system, services, or attached devices.
Implement technical measures where feasible such as removal of applications or use of
application allowlisting to restrict the use of applications that can access the internet.

## 1.42 WN11-00-000250 Windows 11 nonpersistent VM sessions must not exceed 24 hours. (Manual)

Level: CAT II

Set nonpersistent VM sessions to not exceed 24 hours.

## 1.43 WN11-00-000260 The Windows 11 time service must synchronize with an appropriate DOD time source. (Manual)

Level: CAT III

Configure the system to synchronize time with an appropriate DOD time source.
Domain-joined systems use NT5DS to synchronize time from other systems in the
domain by default.
If the system needs to be configured to an NTP server, configure the system to point to
an authorized time server by setting the policy value for
Computer Configuration >> Administrative Templates >> System >> Windows Time
Service >> Time Providers >> "Configure Windows NTP Client"
to "Enabled", and configure the "NtpServer" field to point to an appropriate DOD time
server.
The US Naval Observatory operates stratum 1 time servers, identified at
https://www.cnmoc.usff.navy.mil/Our-Commands/United-States-Naval-
Observatory/Precise-Time-Department/Network-Time-Protocol-NTP/. Time
synchronization will occur through a hierarchy of time servers down to the local level.
Clients and lower-level servers will synchronize with an authorized time server in the
hierarchy.

## 1.44 WN11-00-000395 Windows 11 must not have portproxy enabled or in use. (Manual)

Level: CAT II

Contact the Administrator to run "netsh interface portproxy delete" with elevation.
Remove any enabled portproxies that may be configured.

## 1.45 WN11-AC-000005 Windows 11 account lockout duration must be configured to 15 minutes or greater. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Account
Policies >> Account Lockout Policy >> "Account lockout duration"
to "15" minutes or greater.
A value of "0" is also acceptable, requiring an administrator to unlock the account.

## 1.46 WN11-AC-000010 The number of allowed bad logon attempts must be configured to three or less. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Account
Policies >> Account Lockout Policy >> "Account lockout threshold"
to "3" or less invalid logon attempts (excluding "0" which is unacceptable).

## 1.47 WN11-AC-000015 The period of time before the bad logon counter is reset must be configured to 15 minutes. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Account
Policies >> Account Lockout Policy >> "Reset account lockout counter after"
to "15" minutes.

## 1.48 WN11-AC-000020 The password history must be configured to 24 passwords remembered. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Account
Policies >> Password Policy >> "Enforce password history"
to "24" passwords remembered.

## 1.49 WN11-AC-000025 The maximum password age must be configured to 60 days or less. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Account
Policies >> Password Policy >> "Maximum Password Age"
to "60" days or less (excluding "0" which is unacceptable).

## 1.50 WN11-AC-000030 The minimum password age must be configured to at least 1 day. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Account
Policies >> Password Policy >> "Minimum Password Age"
to at least "1" day.

## 1.51 WN11-AC-000035 Passwords must, at a minimum, be 14 characters. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Account
Policies >> Password Policy >> "Minimum password length"
to "14" characters.

## 1.52 WN11-AC-000040 The built-in Microsoft password complexity filter must be enabled. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Account
Policies >> Password Policy >> "Password must meet complexity requirements"
to "Enabled".

## 1.53 WN11-AC-000045 Reversible password encryption must be disabled. (Automated)

Level: CAT I

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Account
Policies >> Password Policy >> "Store passwords using reversible encryption"
to "Disabled".

## 1.54 WN11-AU-000005 The system must be configured to audit Account Logon - Credential Validation failures. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Advanced
Audit Policy Configuration >> System Audit Policies >> Account Logon >>
"Audit Credential Validation"
with "Failure" selected.

## 1.55 WN11-AU-000010 The system must be configured to audit Account Logon - Credential Validation successes. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Advanced
Audit Policy Configuration >> System Audit Policies >> Account Logon >>
"Audit Credential Validation"
with "Success" selected.

## 1.56 WN11-AU-000030 The system must be configured to audit Account Management - Security Group Management successes. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Advanced
Audit Policy Configuration >> System Audit Policies >> Account Management >>
"Audit Security Group Management"
with "Success" selected.

## 1.57 WN11-AU-000035 The system must be configured to audit Account Management - User Account Management failures. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Advanced
Audit Policy Configuration >> System Audit Policies >> Account Management >>
"Audit User Account Management"
with "Failure" selected.

## 1.58 WN11-AU-000040 The system must be configured to audit Account Management - User Account Management successes. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Advanced
Audit Policy Configuration >> System Audit Policies >> Account Management >>
"Audit User Account Management"
with "Success" selected.

## 1.59 WN11-AU-000045 The system must be configured to audit Detailed Tracking - PNP Activity successes. (Automated)

Level: CAT II

Computer Configuration >> Windows Settings >> Advanced Audit Policy
Configuration >> System Audit Policies >> Detailed Tracking >> "Audit PNP
Activity"
with "Success" selected.

## 1.60 WN11-AU-000050 The system must be configured to audit Detailed Tracking - Process Creation successes. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Advanced
Audit Policy Configuration >> System Audit Policies >> Detailed Tracking >>
"Audit Process Creation"
with "Success" selected.

## 1.61 WN11-AU-000054 The system must be configured to audit Logon/Logoff - Account Lockout failures. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Advanced
Audit Policy Configuration >> System Audit Policies >> Logon/Logoff >> "Audit
Account Lockout"
with "Failure" selected.

## 1.62 WN11-AU-000060 The system must be configured to audit Logon/Logoff - Group Membership successes. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Advanced Audit Policy
Configuration >> System Audit Policies >> Logon/Logoff >> "Audit Group
Membership"
with "Success" selected.

## 1.63 WN11-AU-000065 The system must be configured to audit Logon/Logoff - Logoff successes. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Advanced
Audit Policy Configuration >> System Audit Policies >> Logon/Logoff >> "Audit
Logoff"
with "Success" selected.

## 1.64 WN11-AU-000070 The system must be configured to audit Logon/Logoff - Logon failures. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Advanced
Audit Policy Configuration >> System Audit Policies >> Logon/Logoff >> "Audit
Logon"
with "Failure" selected.

## 1.65 WN11-AU-000075 The system must be configured to audit Logon/Logoff - Logon successes. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Advanced
Audit Policy Configuration >> System Audit Policies >> Logon/Logoff >> "Audit
Logon"
with "Success" selected.

## 1.66 WN11-AU-000080 The system must be configured to audit Logon/Logoff - Special Logon successes. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Advanced
Audit Policy Configuration >> System Audit Policies >> Logon/Logoff >> "Audit
Special Logon"
with "Success" selected.

## 1.67 WN11-AU-000081 Windows 11 must be configured to audit Object Access - File Share failures. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Advanced
Audit Policy Configuration >> System Audit Policies >> Object Access >>
"Audit File Share"
with "Failure" selected.

## 1.68 WN11-AU-000082 Windows 11 must be configured to audit Object Access - File Share successes. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Advanced
Audit Policy Configuration >> System Audit Policies >> Object Access >>
"Audit File Share"
with "Success" selected.

## 1.69 WN11-AU-000083 Windows 11 must be configured to audit Object Access - Other Object Access Events successes. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Advanced
Audit Policy Configuration >> System Audit Policies >> Object Access >>
"Audit Other Object Access Events"
with "Success" selected.

## 1.70 WN11-AU-000084 Windows 11 must be configured to audit Object Access - Other Object Access Events failures. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Advanced
Audit Policy Configuration >> System Audit Policies >> Object Access >>
"Audit Other Object Access Events"
with "Failure" selected.

## 1.71 WN11-AU-000085 The system must be configured to audit Object Access - Removable Storage failures. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Advanced
Audit Policy Configuration >> System Audit Policies >> Object Access >>
"Audit Removable Storage"
with "Failure" selected.

## 1.72 WN11-AU-000090 The system must be configured to audit Object Access - Removable Storage successes. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Advanced
Audit Policy Configuration >> System Audit Policies >> Object Access >>
"Audit Removable Storage"
with "Success" selected.

## 1.73 WN11-AU-000100 The system must be configured to audit Policy Change - Audit Policy Change successes. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Advanced
Audit Policy Configuration >> System Audit Policies >> Policy Change >>
"Audit Policy Change"
with "Success" selected.

## 1.74 WN11-AU-000105 The system must be configured to audit Policy Change - Authentication Policy Change successes. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Advanced
Audit Policy Configuration >> System Audit Policies >> Policy Change >>
"Audit Authentication Policy Change"
with "Success" selected.

## 1.75 WN11-AU-000107 The system must be configured to audit Policy Change - Authorization Policy Change successes. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Advanced
Audit Policy Configuration >> System Audit Policies >> Policy Change >>
"Audit Authorization Policy Change"
with "Success" selected.

## 1.76 WN11-AU-000110 The system must be configured to audit Privilege Use - Sensitive Privilege Use failures. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Advanced
Audit Policy Configuration >> System Audit Policies >> Privilege Use >>
"Audit Sensitive Privilege Use"
with "Failure" selected.

## 1.77 WN11-AU-000115 The system must be configured to audit Privilege Use - Sensitive Privilege Use successes. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Advanced
Audit Policy Configuration >> System Audit Policies >> Privilege Use >>
"Audit Sensitive Privilege Use"
with "Success" selected.

## 1.78 WN11-AU-000120 The system must be configured to audit System - IPsec Driver failures. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Advanced
Audit Policy Configuration >> System Audit Policies >> System >> "Audit IPsec
Driver"
with "Failure" selected.

## 1.79 WN11-AU-000130 The system must be configured to audit System - Other System Events successes. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Advanced
Audit Policy Configuration >> System Audit Policies >> System >> "Audit Other
System Events"
with "Success" selected.

## 1.80 WN11-AU-000135 The system must be configured to audit System - Other System Events failures. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Advanced
Audit Policy Configuration >> System Audit Policies >> System >> "Audit Other
System Events"
with "Failure" selected.

## 1.81 WN11-AU-000140 The system must be configured to audit System - Security State Change successes. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Advanced
Audit Policy Configuration >> System Audit Policies >> System >> "Audit
Security State Change"
with "Success" selected.

## 1.82 WN11-AU-000150 The system must be configured to audit System - Security System Extension successes. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Advanced
Audit Policy Configuration >> System Audit Policies >> System >> "Audit
Security System Extension"
with "Success" selected.

## 1.83 WN11-AU-000155 The system must be configured to audit System - System Integrity failures. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Advanced
Audit Policy Configuration >> System Audit Policies >> System >> "Audit
System Integrity"
with "Failure" selected.

## 1.84 WN11-AU-000160 The system must be configured to audit System - System Integrity successes. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Advanced
Audit Policy Configuration >> System Audit Policies >> System >> "Audit
System Integrity"
with "Success" selected.

## 1.85 WN11-AU-000500 The Application event log size must be configured to 32768 KB or greater. (Automated)

Level: CAT II

If the system is configured to send audit records directly to an audit server, this is NA.
This must be documented with the ISSO.
Configure the policy value for
Computer Configuration >> Administrative Templates >> Windows Components >>
Event Log Service >> Application >> "Specify the maximum log file size (KB)"
to "Enabled" with a "Maximum Log Size (KB)" of "32768" or greater.

## 1.86 WN11-AU-000505 The Security event log size must be configured to 1024000 KB or greater. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Administrative Templates >> Windows Components >>
Event Log Service >> Security >> "Specify the maximum log file size (KB)"
to "Enabled" with a "Maximum Log Size (KB)" of "1024000" or greater.
If the system is configured to send audit records directly to an audit server, this must be
documented with the ISSO.

## 1.87 WN11-AU-000510 The System event log size must be configured to 32768 KB or greater. (Automated)

Level: CAT II

If the system is configured to send audit records directly to an audit server, this is NA.
This must be documented with the ISSO.
Configure the policy value for
Computer Configuration >> Administrative Templates >> Windows Components >>
Event Log Service >> System >> "Specify the maximum log file size (KB)"
to "Enabled" with a "Maximum Log Size (KB)" of "32768" or greater.

## 1.88 WN11-AU-000515 Windows 11 permissions for the Application event log must prevent access by non-privileged accounts. (Manual)

Level: CAT II

Ensure the permissions on the Application event log (Application.evtx) are configured to
prevent standard user accounts or groups from having access. The default permissions
listed below satisfy this requirement.
Eventlog - Full Control SYSTEM - Full Control Administrators - Full Control
The default location is the "%SystemRoot%\SYSTEM32\WINEVT\LOGS" directory.
If the location of the logs has been changed, when adding Eventlog to the permissions,
it must be entered as "NT Service\Eventlog".

## 1.89 WN11-AU-000520 Windows 11 permissions for the Security event log must prevent access by non-privileged accounts. (Manual)

Level: CAT II

Ensure the permissions on the Security event log (Security.evtx) are configured to
prevent standard user accounts or groups from having access. The default permissions
listed below satisfy this requirement.
Eventlog - Full Control SYSTEM - Full Control Administrators - Full Control
The default location is the "%SystemRoot%\SYSTEM32\WINEVT\LOGS" directory.
If the location of the logs has been changed, when adding Eventlog to the permissions,
it must be entered as "NT Service\Eventlog".

## 1.90 WN11-AU-000525 Windows 11 permissions for the System event log must prevent access by non-privileged accounts. (Manual)

Level: CAT II

Ensure the permissions on the System event log (System.evtx) are configured to
prevent standard user accounts or groups from having access. The default permissions
listed below satisfy this requirement.
Eventlog - Full Control SYSTEM - Full Control Administrators - Full Control
The default location is the "%SystemRoot%\SYSTEM32\WINEVT\LOGS" directory.
If the location of the logs has been changed, when adding Eventlog to the permissions,
it must be entered as "NT Service\Eventlog".

## 1.91 WN11-AU-000555 Windows 11 must be configured to audit Other Policy Change Events Failures. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Advanced
Audit Policy Configuration >> System Audit Policies >> Policy Change>> "Audit
Other Policy Change Events"
with "Failure" selected.

## 1.92 WN11-AU-000560 Windows 11 must be configured to audit other Logon/Logoff Events Successes. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Advanced
Audit Policy Configuration >> System Audit Policies >> Logon/Logoff >> "Audit
Other Logon/Logoff Events"
with "Success" selected.

## 1.93 WN11-AU-000565 Windows 11 must be configured to audit other Logon/Logoff Events Failures. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Advanced
Audit Policy Configuration >> System Audit Policies >> Logon/Logoff >> "Audit
Other Logon/Logoff Events"
with "Failure" selected.

## 1.94 WN11-AU-000570 Windows 11 must be configured to audit Detailed File Share Failures. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Advanced
Audit Policy Configuration >> System Audit Policies >> Object Access >> Audit
Detailed File Share" with "
Failure" selected.

## 1.95 WN11-AU-000575 Windows 11 must be configured to audit MPSSVC Rule-Level Policy Change Successes. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Advanced
Audit Policy Configuration >> System Audit Policies >> Policy Change >> Audit
MPSSVC Rule-Level Policy Change" with "
Success" selected.

## 1.96 WN11-AU-000580 Windows 11 must be configured to audit MPSSVC Rule-Level Policy Change Failures. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Advanced
Audit Policy Configuration >> System Audit Policies >> Policy Change >> Audit
MPSSVC Rule-Level Policy Change" with "
Failure" selected.

## 1.97 WN11-AU-000581 Windows 11 must be configured to audit file system failures. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Advanced
Audit Policy Configuration >> System Audit Policies >> Object Access >>
"Audit File System"
with "Failure" selected.

## 1.98 WN11-AU-000582 Windows 11 must be configured to audit file system successes. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Advanced
Audit Policy Configuration >> System Audit Policies >> Object Access >>
"Audit File System"
with "Success" selected.

## 1.99 WN11-AU-000583 Windows 11 must be configured to audit handle manipulation failures. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Advanced
Audit Policy Configuration >> System Audit Policies >> Object Access >>
"Audit Handle Manipulation"
with "Failure" selected.

## 1.100 WN11-AU-000584 Windows 11 must be configured to audit handle manipulation successes. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Advanced
Audit Policy Configuration >> System Audit Policies >> Object Access >>
"Audit Handle Manipulation"
with "Success" selected.

## 1.101 WN11-AU-000585 Windows 11 must have command line process auditing events enabled for failures. (Automated)

Level: CAT II

Go to
Computer Configuration >> Windows Settings >>Security Settings>> Advanced
Audit Policy Configuration >> System Audit Policies >> Detailed Tracking >>
Set "Audit Process Creation"
to "Failure".

## 1.102 WN11-AU-000586 Windows 11 must be configured to audit registry successes. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Advanced
Audit Policy Configuration >> System Audit Policies >> Object Access >>
"Audit Registry"
with "Success" selected.

## 1.103 WN11-AU-000587 Windows 11 must be configured to audit sensitive privilege use successes. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Advanced
Audit Policy Configuration >> System Audit Policies >> Privilege Use >> Audit
Sensitive Privilege Use with "Success"
selected.

## 1.104 WN11-AU-000588 Windows 11 must be configured to audit sensitive privilege use failures. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Advanced
Audit Policy Configuration >> System Audit Policies >> Privilege Use >> Audit
Sensitive Privilege Use with "Failure"
selected.

## 1.105 WN11-AU-000589 Windows 11 must be configured to audit registry failures. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Advanced
Audit Policy Configuration >> System Audit Policies >> Object Access >>
"Audit Registry"
with "Failure" selected.

## 1.106 WN11-CC-000005 Camera access from the lock screen must be disabled. (Automated)

Level: CAT II

If the device does not have a camera, this is NA.
Configure the policy value for
Computer Configuration >> Administrative Templates >> Control Panel >>
Personalization >> "Prevent enabling lock screen camera"
to "Enabled".

## 1.107 WN11-CC-000007 Windows 11 must cover or disable the built-in or attached camera when not in use. (Manual)

Level: CAT II

If the camera is not disconnected or covered, the following registry entry is required.
Registry Hive: HKEY_LOCAL_MACHINE
RegistryPath\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManage
r\ConsentStore\webcam
Value Name: Value
Value Data: Deny

## 1.108 WN11-CC-000010 The display of slide shows on the lock screen must be disabled. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Administrative Templates >> Control Panel >>
Personalization >> "Prevent enabling lock screen slide show"
to "Enabled".

## 1.109 WN11-CC-000020 IPv6 source routing must be configured to highest protection. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Administrative Templates >> MSS (Legacy) >> "MSS:
(DisableIPSourceRouting IPv6) IP source routing protection level (protects
against packet spoofing)"
to "Highest protection, source routing is completely disabled".
This policy setting requires the installation of the MSS-Legacy custom templates
included with the STIG package. "MSS-Legacy.admx" and "MSS-Legacy.adml" must be
copied to the \Windows\PolicyDefinitions and \Windows\PolicyDefinitions\en-US
directories respectively.

## 1.110 WN11-CC-000025 The system must be configured to prevent IP source routing. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Administrative Templates >> MSS (Legacy) >> "MSS:
(DisableIPSourceRouting) IP source routing protection level (protects against
packet spoofing)"
to "Highest protection, source routing is completely disabled".
This policy setting requires the installation of the MSS-Legacy custom templates
included with the STIG package. "MSS-Legacy.admx" and "MSS-Legacy.adml" must be
copied to the \Windows\PolicyDefinitions and \Windows\PolicyDefinitions\en-US
directories respectively.

## 1.111 WN11-CC-000030 The system must be configured to prevent Internet Control Message Protocol (ICMP) redirects from overriding Open Shortest Path First (OSPF) generated routes. (Automated)

Level: CAT III

Configure the policy value for
Computer Configuration >> Administrative Templates >> MSS (Legacy) >> "MSS:
(EnableICMPRedirect) Allow ICMP redirects to override OSPF generated routes"
to "Disabled".
This policy setting requires the installation of the MSS-Legacy custom templates
included with the STIG package. "MSS-Legacy.admx" and "MSS-Legacy.adml" must be
copied to the \Windows\PolicyDefinitions and \Windows\PolicyDefinitions\en-US
directories respectively.

## 1.112 WN11-CC-000035 The system must be configured to ignore NetBIOS name release requests except from WINS servers. (Automated)

Level: CAT III

Configure the policy value for
Computer Configuration >> Administrative Templates >> MSS (Legacy) >> "MSS:
(NoNameReleaseOnDemand) Allow the computer to ignore NetBIOS name release
requests except from WINS servers"
to "Enabled".
This policy setting requires the installation of the MSS-Legacy custom templates
included with the STIG package. "MSS-Legacy.admx" and "MSS-Legacy.adml" must be
copied to the \Windows\PolicyDefinitions and \Windows\PolicyDefinitions\en-US
directories respectively.

## 1.113 WN11-CC-000037 Local administrator accounts must have their privileged token filtered to prevent elevated privileges from being used over the network on domain systems. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Administrative Templates >> MS Security Guide >>
"Apply UAC restrictions to local accounts on network logons"
to "Enabled".
This policy setting requires the installation of the SecGuide custom templates included
with the STIG package. "SecGuide.admx" and "SecGuide.adml" must be copied to the
\Windows\PolicyDefinitions and \Windows\PolicyDefinitions\en-US directories
respectively.

## 1.114 WN11-CC-000038 WDigest Authentication must be disabled. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Administrative Templates >> MS Security Guide >>
"WDigest Authentication (disabling may require KB2871997)"
to "Disabled".
The patch referenced in the policy title is not required for Windows 11.
This policy setting requires the installation of the SecGuide custom templates included
with the STIG package. "SecGuide.admx" and "SecGuide.adml" must be copied to the
\Windows\PolicyDefinitions and \Windows\PolicyDefinitions\en-US directories
respectively.

## 1.115 WN11-CC-000039 Run as different user must be removed from context menus. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Administrative Templates >> MS Security Guide >>
"Remove "
Run as Different User" from context menus" to "Enabled".
This policy setting requires the installation of the SecGuide custom templates included
with the STIG package. "SecGuide.admx" and "SecGuide.adml" must be copied to the
\Windows\PolicyDefinitions and \Windows\PolicyDefinitions\en-US directories
respectively.

## 1.116 WN11-CC-000040 Insecure logons to an SMB server must be disabled. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Administrative Templates >> Network >> Lanman
Workstation >> "Enable insecure guest logons"
to "Disabled".

## 1.117 WN11-CC-000044 Internet connection sharing must be disabled. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Administrative Templates >> Network >> Network
Connections >> "Prohibit use of Internet Connection Sharing on your DNS
domain network"
to "Enabled".

## 1.118 WN11-CC-000050 Hardened UNC Paths must be defined to require mutual authentication and integrity for at least the \\SYSVOL and \\NETLOGON shares. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Administrative Templates >> Network >> Network
Provider >> "Hardened UNC Paths"
to "Enabled" with at least the following configured in "Hardened UNC Paths:" (click the
"Show" button to display).
Value Name: \*\SYSVOL Value: RequireMutualAuthentication=1, RequireIntegrity=1
Value Name: \*\NETLOGON Value: RequireMutualAuthentication=1, RequireIntegrity=1

## 1.119 WN11-CC-000052 Windows 11 must be configured to prioritize ECC Curves with longer key lengths first. (Manual)

Level: CAT II

Configure the policy value for
Computer Configuration >> Administrative Templates >> Network >> SSL
Configuration Settings >> "ECC Curve Order"
to "Enabled" with "ECC Curve Order:" including the following in the order listed:
NistP384 NistP256

## 1.120 WN11-CC-000055 Simultaneous connections to the internet or a Windows domain must be limited. (Automated)

Level: CAT II

The default behavior for "Minimize the number of simultaneous connections to the
Internet or a Windows Domain" is "Enabled".
If this needs to be corrected, configure the policy value for
Computer Configuration >> Administrative Templates >> Network >> Windows
Connection Manager >> "Minimize the number of simultaneous connections to the
Internet or a Windows Domain"
to "Enabled". Under "Options", set "Minimize Policy Options" to "3 = Prevent Wi-Fi
When on Ethernet".

## 1.121 WN11-CC-000060 Connections to non-domain networks when connected to a domain authenticated network must be blocked. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Administrative Templates >> Network >> Windows
Connection Manager >> "Prohibit connection to non-domain networks when
connected to domain authenticated network"
to "Enabled".

## 1.122 WN11-CC-000063 Windows 11 systems must use either Group Policy or an approved Mobile Device Management (MDM) product to enforce STIG compliance. (Manual)

Level: CAT II

Configure the Windows 11 system to use either Group Policy or an approved MDM
product to enforce STIG compliance.

## 1.123 WN11-CC-000065 Wi-Fi Sense must be disabled. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Administrative Templates >> Network >> WLAN Service
>> WLAN Settings>> "Allow Windows to automatically connect to suggested open
hotspots, to networks shared by contacts, and to hotspots offering paid
services"
to "Disabled".

## 1.124 WN11-CC-000066 Command line data must be included in process creation events. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Administrative Templates >> System >> Audit Process
Creation >> "Include command line in process creation events"
to "Enabled".

## 1.125 WN11-CC-000068 Windows 11 must be configured to enable Remote host allows delegation of non-exportable credentials. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Administrative Templates >> System >> Credentials
Delegation >> "Remote host allows delegation of non-exportable credentials"
to "Enabled".

## 1.126 WN11-CC-000070 Virtualization-based Security must be enabled on Windows 11 with the platform security level configured to Secure Boot or Secure Boot with DMA Protection. (Automated)

Level: CAT II

Virtualization-based security, including Credential Guard, currently cannot be
implemented in virtual desktop implementations (VDI) due to specific supporting
requirements including a TPM, UEFI with Secure Boot, and the capability to run the
Hyper-V feature within the virtual desktop.
For VDIs where the virtual desktop instance is deleted or refreshed upon logoff, this is
NA.
Configure the policy value for
Computer Configuration >> Administrative Templates >> System >> Device Guard
>> "Turn On virtualization-based Security"
to "Enabled" with "Secure Boot" or "Secure Boot and DMA Protection" selected for
"Select Platform Security Level:".
A Microsoft article on Credential Guard system requirement can be found at the
following link. https://technet.microsoft.com/en-us/itpro/windows/keep-secure/credential-
guard-requirements

## 1.127 WN11-CC-000075 Credential Guard must be running on Windows 11 domain-joined systems. (Automated)

Level: CAT I

Virtualization-based security, including Credential Guard, currently cannot be
implemented in virtual desktop implementations (VDI) due to specific supporting
requirements including a TPM, UEFI with Secure Boot, and the capability to run the
Hyper-V feature within the virtual desktop.
For VDIs where the virtual desktop instance is deleted or refreshed upon logoff, this is
NA.
For VDIs with persistent desktops, this may be downgraded to a CAT II only where
administrators have specific tokens for the VDI. Administrator accounts on virtual
desktops must only be used on systems in the VDI; they may not have administrative
privileges on any other systems such as servers and physical workstations.
Configure the policy value for
Computer Configuration >> Administrative Templates >> System >> Device Guard
>> "Turn On virtualization-based Security"
to "Enabled" with "Enabled with UEFI lock" selected for "Credential Guard
Configuration:".
A Microsoft TechNet article on Credential Guard, including system requirement details,
can be found at the following link:
https://docs.microsoft.com/en-us/windows/access-protection/credential-
guard/credential-guard

## 1.128 WN11-CC-000080 Virtualization-based protection of code integrity must be enabled. (Automated)

Level: CAT II

Virtualization-based security currently cannot be implemented in virtual desktop
implementations (VDI) due to specific supporting requirements including a TPM, UEFI
with Secure Boot, and the capability to run the Hyper-V feature within the virtual
desktop.
For VDIs where the virtual desktop instance is deleted or refreshed upon logoff, this is
NA.
Configure the policy value for
Computer Configuration >> Administrative Templates >> System >> Device Guard
>> "Turn On virtualization-based Security"
to "Enabled" with "Enabled with UEFI lock" or "Enabled without lock" selected for
"virtualization-based Protection of Code Integrity:".
"Enabled with UEFI lock" is preferred as more secure, however it cannot be turned off
remotely through a group policy change if there is an issue.
"Enabled without lock" will allow this to be turned off remotely while testing for issues.

## 1.129 WN11-CC-000085 Early Launch Antimalware, Boot-Start Driver Initialization Policy must prevent boot drivers. (Automated)

Level: CAT II

Ensure that Early Launch Antimalware - Boot-Start Driver Initialization policy is set to
enforce "Good, unknown and bad but critical" (preventing "bad").
To correct this, configure the policy value for
Computer Configuration >> Administrative Templates >> System >> Early Launch
Antimalware >> "Boot-Start Driver Initialization Policy"
to "Enabled with "Good, unknown and bad but critical" selected.

## 1.130 WN11-CC-000090 Group Policy objects must be reprocessed even if they have not changed. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Administrative Templates >> System >> Group Policy
>> "Configure registry policy processing"
to "Enabled" and select the option "Process even if the Group Policy objects have not
changed".

## 1.131 WN11-CC-000100 Downloading print driver packages over HTTP must be prevented. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Administrative Templates >> System >> Internet
Communication Management >> Internet Communication settings >> "Turn off
downloading of print drivers over HTTP"
to "Enabled".

## 1.132 WN11-CC-000105 Web publishing and online ordering wizards must be prevented from downloading a list of providers. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Administrative Templates >> System >> Internet
Communication Management >> Internet Communication settings >> "Turn off
Internet download for Web publishing and online ordering wizards"
to "Enabled".

## 1.133 WN11-CC-000110 Printing over HTTP must be prevented. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Administrative Templates >> System >> Internet
Communication Management >> Internet Communication settings >> "Turn off
printing over HTTP"
to "Enabled".

## 1.134 WN11-CC-000115 Systems must at least attempt device authentication using certificates. (Automated)

Level: CAT II

This requirement is applicable to domain-joined systems, for standalone systems this is
NA.
The default behavior for "Support device authentication using certificate" is "Automatic".
To correct this, configured the policy value for
Computer Configuration >> Administrative Templates >> System >> Kerberos >>
"Support device authentication using certificate"
to "Not Configured or "Enabled" with either option selected in "Device authentication
behavior using certificate:".

## 1.135 WN11-CC-000120 The network selection user interface (UI) must not be displayed on the logon screen. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Administrative Templates >> System >> Logon >> "Do
not display network selection UI"
to "Enabled".

## 1.136 WN11-CC-000130 Local users on domain-joined computers must not be enumerated. (Automated)

Level: CAT II

This requirement is applicable to domain-joined systems, for standalone systems this is
NA.
Configure the policy value for
Computer Configuration >> Administrative Templates >> System >> Logon >>
"Enumerate local users on domain-joined computers"
to "Disabled".

## 1.137 WN11-CC-000145 Users must be prompted for a password on resume from sleep (on battery). (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Administrative Templates >> System >> Power
Management >> Sleep Settings >> "Require a password when a computer wakes (on
battery)"
to "Enabled".

## 1.138 WN11-CC-000150 The user must be prompted for a password on resume from sleep (plugged in). (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Administrative Templates >> System >> Power
Management >> Sleep Settings >> "Require a password when a computer wakes
(plugged in)"
to "Enabled".

## 1.139 WN11-CC-000155 Solicited Remote Assistance must not be allowed. (Automated)

Level: CAT I

Configure the policy value for
Computer Configuration >> Administrative Templates >> System >> Remote
Assistance >> "Configure Solicited Remote Assistance"
to "Disabled".

## 1.140 WN11-CC-000165 Unauthenticated RPC clients must be restricted from connecting to the RPC server. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Administrative Templates >> System >> Remote
Procedure Call >> "Restrict Unauthenticated RPC clients"
to "Enabled" and "Authenticated".

## 1.141 WN11-CC-000170 The setting to allow Microsoft accounts to be optional for modern style apps must be enabled. (Automated)

Level: CAT III

Configure the policy value for
Computer Configuration >> Administrative Templates >> Windows Components >>
App Runtime >> "Allow Microsoft accounts to be optional"
to "Enabled".

## 1.142 WN11-CC-000175 The Application Compatibility Program Inventory must be prevented from collecting data and sending the information to Microsoft. (Automated)

Level: CAT III

Configure the policy value for
Computer Configuration >> Administrative Templates >> Windows Components >>
Application Compatibility >> "Turn off Inventory Collector"
to "Enabled".

## 1.143 WN11-CC-000180 Autoplay must be turned off for non-volume devices. (Automated)

Level: CAT I

Configure the policy value for
Computer Configuration >> Administrative Templates >> Windows Components >>
AutoPlay Policies >> "Disallow Autoplay for non-volume devices"
to "Enabled".

## 1.144 WN11-CC-000185 The default autorun behavior must be configured to prevent autorun commands. (Automated)

Level: CAT I

Configure the policy value for
Computer Configuration >> Administrative Templates >> Windows Components >>
AutoPlay Policies >> "Set the default behavior for AutoRun"
to "Enabled:Do not execute any autorun commands".

## 1.145 WN11-CC-000190 Autoplay must be disabled for all drives. (Automated)

Level: CAT I

Configure the policy value for
Computer Configuration >> Administrative Templates >> Windows Components >>
AutoPlay Policies >> "Turn off AutoPlay"
to "Enabled:All Drives".

## 1.146 WN11-CC-000195 Enhanced anti-spoofing for facial recognition must be enabled on Windows 11. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Administrative Templates >> Windows Components >>
Biometrics >> Facial Features >> "Configure enhanced anti-spoofing"
to "Enabled".

## 1.147 WN11-CC-000197 Microsoft consumer experiences must be turned off. (Automated)

Level: CAT III

Configure the policy value for
Computer Configuration >> Administrative Templates >> Windows Components >>
Cloud Content >> "Turn off Microsoft consumer experiences"
to "Enabled".

## 1.148 WN11-CC-000200 Administrator accounts must not be enumerated during elevation. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Administrative Templates >> Windows Components >>
Credential User Interface >> "Enumerate administrator accounts on elevation"
to "Disabled".

## 1.149 WN11-CC-000204 Enhanced diagnostic data must be limited to the minimum required to support Windows Analytics. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Administrative Templates >> Windows Components >>
Data Collection and Preview Builds >> "Limit optional diagnostic data for
Windows Analytics"
to "Enabled" with "Enable Desktop Analytics collection" selected in "Options:".

## 1.150 WN11-CC-000205 Windows Telemetry must not be configured to Full. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Administrative Templates >> Windows Components >>
Data Collection and Preview Builds >> "Allow Diagnostic Data"
to "Enabled" with "Send required diagnostic data" selected in "Options:".

## 1.151 WN11-CC-000206 Windows Update must not obtain updates from other PCs on the internet. (Automated)

Level: CAT III

Configure the policy value for
Computer Configuration >> Administrative Templates >> Windows Components >>
Delivery Optimization >> "Download Mode"
to "Enabled" with any option except "Internet" selected.
Acceptable selections include: Bypass (100) Group (2) HTTP only (0) LAN (1) Simple
(99)
.

## 1.152 WN11-CC-000210 The Microsoft Defender SmartScreen for Explorer must be enabled. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Administrative Templates >> Windows Components >>
File Explorer >> "Configure Windows Defender SmartScreen"
to "Enabled" with "Warn and prevent bypass" selected.
Windows 11 includes duplicate policies for this setting. It can also be configured under
Computer Configuration >> Administrative Templates >> Windows Components >>
Windows Defender SmartScreen >> Explorer.

## 1.153 WN11-CC-000215 Explorer Data Execution Prevention must be enabled. (Automated)

Level: CAT II

The default behavior is for data execution prevention to be turned on for file explorer.
To correct this, configure the policy value for
Computer Configuration >> Administrative Templates >> Windows Components >>
File Explorer >> "Turn off Data Execution Prevention for Explorer"
to "Not Configured" or "Disabled".

## 1.154 WN11-CC-000220 File Explorer heap termination on corruption must be disabled. (Automated)

Level: CAT III

The default behavior is for File Explorer heap termination on corruption to be enabled.
To correct this, configure the policy value for
Computer Configuration >> Administrative Templates >> Windows Components >>
File Explorer >> "Turn off heap termination on corruption"
to "Not Configured" or "Disabled".

## 1.155 WN11-CC-000225 File Explorer shell protocol must run in protected mode. (Automated)

Level: CAT II

The default behavior is for shell protected mode to be turned on for file explorer.
To correct this, configure the policy value for
Computer Configuration >> Administrative Templates >> Windows Components >>
File Explorer >> "Turn off shell protocol protected mode"
to "Not Configured" or "Disabled".

## 1.156 WN11-CC-000252 Windows 11 must be configured to disable Windows Game Recording and Broadcasting. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Administrative Templates >> Windows Components >>
Windows Game Recording and Broadcasting >> "Enables or disables Windows Game
Recording and Broadcasting"
to "Disabled".

## 1.157 WN11-CC-000255 The use of a hardware security device with Windows Hello for Business must be enabled. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Administrative Templates >> Windows Components >>
Windows Hello for Business >> "Use a hardware security device"
to "Enabled".

## 1.158 WN11-CC-000260 Windows 11 must be configured to require a minimum pin length of six characters or greater. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Administrative Templates >> System >> PIN
Complexity >> "Minimum PIN length"
to "6" or greater.

## 1.159 WN11-CC-000270 Passwords must not be saved in the Remote Desktop Client. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Administrative Templates >> Windows Components >>
Remote Desktop Services >> Remote Desktop Connection Client >> "Do not allow
passwords to be saved"
to "Enabled".

## 1.160 WN11-CC-000275 Local drives must be prevented from sharing with Remote Desktop Session Hosts. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Administrative Templates >> Windows Components >>
Remote Desktop Services >> Remote Desktop Session Host >> Device and Resource
Redirection >> "Do not allow drive redirection"
to "Enabled".

## 1.161 WN11-CC-000280 Remote Desktop Services must always prompt a client for passwords upon connection. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Administrative Templates >> Windows Components >>
Remote Desktop Services >> Remote Desktop Session Host >> Security >> "Always
prompt for password upon connection"
to "Enabled".

## 1.162 WN11-CC-000285 The Remote Desktop Session Host must require secure RPC communications. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Administrative Templates >> Windows Components >>
Remote Desktop Services >> Remote Desktop Session Host >> Security "Require
secure RPC communication"
to "Enabled".

## 1.163 WN11-CC-000290 Remote Desktop Services must be configured with the client connection encryption set to the required level. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Administrative Templates >> Windows Components >>
Remote Desktop Services >> Remote Desktop Session Host >> Security >> "Set
client connection encryption level"
to "Enabled" and "High Level".

## 1.164 WN11-CC-000295 Attachments must be prevented from being downloaded from RSS feeds. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Administrative Templates >> Windows Components >>
RSS Feeds >> "Prevent downloading of enclosures"
to "Enabled".

## 1.165 WN11-CC-000300 Basic authentication for RSS feeds over HTTP must not be used. (Automated)

Level: CAT II

The default behavior is for the Windows RSS platform to not use Basic authentication
over HTTP connections.
To correct this, configure the policy value for
Computer Configuration >> Administrative Templates >> Windows Components >>
RSS Feeds >> "Turn on Basic feed authentication over HTTP"
to "Not Configured" or "Disabled".

## 1.166 WN11-CC-000305 Indexing of encrypted files must be turned off. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Administrative Templates >> Windows Components >>
Search >> "Allow indexing of encrypted files"
to "Disabled".

## 1.167 WN11-CC-000310 Users must be prevented from changing installation options. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Administrative Templates >> Windows Components >>
Windows Installer >> "Allow user control over installs"
to "Disabled".

## 1.168 WN11-CC-000315 The Windows Installer feature "Always install with elevated privileges" must be disabled. (Automated)

Level: CAT I

Configure the policy value for
Computer Configuration >> Administrative Templates >> Windows Components >>
Windows Installer >> "Always install with elevated privileges"
to "Disabled".

## 1.169 WN11-CC-000320 Users must be notified if a web-based program attempts to install software. (Automated)

Level: CAT II

The default behavior is for Internet Explorer to warn users and select whether to allow
or refuse installation when a web-based program attempts to install software on the
system.
To correct this, configure the policy value for
Computer Configuration >> Administrative Templates >> Windows Components >>
Windows Installer >> "Prevent Internet Explorer security prompt for Windows
Installer scripts"
to "Not Configured" or "Disabled".

## 1.170 WN11-CC-000325 Automatically signing in the last interactive user after a system-initiated restart must be disabled. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Administrative Templates >> Windows Components >>
Windows Logon Options >> "Sign-in last interactive user automatically after a
system-initiated restart"
to "Disabled".

## 1.171 WN11-CC-000326 PowerShell script block logging must be enabled on Windows 11. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Administrative Templates >> Windows Components >>
Windows PowerShell >> "Turn on PowerShell Script Block Logging"
to "Enabled".

## 1.172 WN11-CC-000327 PowerShell Transcription must be enabled on Windows 11. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Administrative Templates >> Windows Components >>
Windows PowerShell >> "Turn on PowerShell Transcription"
to "Enabled".
Specify the Transcript output directory to point to a Central Log Server or another
secure location to prevent user access.

## 1.173 WN11-CC-000330 The Windows Remote Management (WinRM) client must not use Basic authentication. (Automated)

Level: CAT I

Configure the policy value for
Computer Configuration >> Administrative Templates >> Windows Components >>
Windows Remote Management (WinRM) >> WinRM Client >> "Allow Basic
authentication"
to "Disabled".

## 1.174 WN11-CC-000335 The Windows Remote Management (WinRM) client must not allow unencrypted traffic. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Administrative Templates >> Windows Components >>
Windows Remote Management (WinRM) >> WinRM Client >> "Allow unencrypted
traffic"
to "Disabled".

## 1.175 WN11-CC-000345 The Windows Remote Management (WinRM) service must not use Basic authentication. (Automated)

Level: CAT I

Configure the policy value for
Computer Configuration >> Administrative Templates >> Windows Components >>
Windows Remote Management (WinRM) >> WinRM Service >> "Allow Basic
authentication"
to "Disabled".
Severity Override Guidance: The AO can allow the severity override if they have
reviewed the overall protection. This would only be allowed temporarily for
implementation as documented and approved. .... Allowing Basic authentication to be
used for the sole creation of Office 365 DoD tenants. .... A documented mechanism and
or script that can disable Basic authentication once administration completes. .... Use of
a Privileged Access Workstation (PAW) and adherence to the Clean Source principle
for administration.

## 1.176 WN11-CC-000350 The Windows Remote Management (WinRM) service must not allow unencrypted traffic. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Administrative Templates >> Windows Components >>
Windows Remote Management (WinRM) >> WinRM Service >> "Allow unencrypted
traffic"
to "Disabled".

## 1.177 WN11-CC-000355 The Windows Remote Management (WinRM) service must not store RunAs credentials. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Administrative Templates >> Windows Components >>
Windows Remote Management (WinRM) >> WinRM Service >> "Disallow WinRM from
storing RunAs credentials"
to "Enabled".

## 1.178 WN11-CC-000360 The Windows Remote Management (WinRM) client must not use Digest authentication. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Administrative Templates >> Windows Components >>
Windows Remote Management (WinRM) >> WinRM Client >> "Disallow Digest
authentication"
to "Enabled".

## 1.179 WN11-CC-000365 Windows 11 must be configured to prevent Windows apps from being activated by voice while the system is locked. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Administrative Templates >> Windows Components >>
App Privacy >> "Let Windows apps activate with voice while the system is
locked"
to "Enabled" with Default for all Apps: set to Force Deny.
The requirement is NA if the policy value for
Computer Configuration >> Administrative Templates >> Windows Components >>
App Privacy >> "Let Windows apps activate with voice"
is configured to "Enabled" with Default for all Apps: set to Force Deny.

## 1.180 WN11-CC-000370 The convenience PIN for Windows 11 must be disabled. (Automated)

Level: CAT II

Disable the convenience PIN sign-in.
To correct this, configure the policy value for
Computer Configuration >> Administrative Templates >> System >> Logon >> Set
"Turn on convenience PIN sign-in"
to "Disabled".

## 1.181 WN11-CC-000385 Windows Ink Workspace must be configured to disallow access above the lock. (Automated)

Level: CAT II

Disable the convenience PIN sign-in.
To correct this, configure the policy value for
Computer Configuration >> Administrative Templates >> Windows Components >>
Windows Ink Workspace >> Set "Allow Windows Ink Workspace"
to "Enabled and set Options "On, but disallow access above lock".

## 1.182 WN11-CC-000390 Windows 11 must be configured to prevent users from receiving suggestions for third-party or additional applications. (Automated)

Level: CAT III

Configure the policy value for User Configuration >> Administrative Templates. >>
Windows Components >> Cloud Content >> "Do not suggest third-party content in
Windows spotlight" to "Enabled".

## 1.183 WN11-CC-000391 Internet Explorer must be disabled for Windows 11. (Automated)

Level: CAT II

For Windows 11 semi-annual channel, remove or disable the IE11 application.
To disable IE11 as a standalone browser:
Set the policy value for "Computer Configuration/Administrative Templates/Windows
Components/Internet Explorer/Disable Internet Explorer 11 as a standalone browser" to
"Enabled" with the option value set to "Never".

## 1.184 WN11-EP-000310 Windows 11 Kernel (Direct Memory Access) DMA Protection must be enabled. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Administrative Templates >> System >> Kernel DMA
Protection >> "Enumeration policy for external devices incompatible with
Kernel DMA Protection"
to "Enabled" with "Enumeration Policy" set to "Block All".

## 1.185 WN11-PK-000005 The DoD Root CA certificates must be installed in the Trusted Root Store. (Manual)

Level: CAT II

Install the DoD Root CA certificates. DoD Root CA 3 DoD Root CA 4 DoD Root CA 5
DoD Root CA 6
The InstallRoot tool is available on Cyber Exchange at https://cyber.mil/pki-pke/tools-
configuration-files. PKI can be found at https://crl.gds.disa.mil/.

## 1.186 WN11-PK-000010 The External Root CA certificates must be installed in the Trusted Root Store on unclassified systems. (Manual)

Level: CAT II

Install the ECA Root CA certificates on unclassified systems.
ECA Root CA 4
The InstallRoot tool is available on Cyber Exchange at https://cyber.mil/pki-pke/tools-
configuration-files. PKI can be found at https://crl.gds.disa.mil/.

## 1.187 WN11-PK-000015 The DoD Interoperability Root CA cross-certificates must be installed in the Untrusted Certificates Store on unclassified systems. (Manual)

Level: CAT II

Install the DoD Interoperability Root CA cross-certificates on unclassified systems.
Issued To - Issued By - Thumbprint DoD Root CA 3 - DoD Interoperability Root CA 2 -
49CBE933151872E17C8EAE7F0ABA97FB610F6477
The certificates can be installed using the InstallRoot tool. The tool and user guide are
available on Cyber Exchange at https://cyber.mil/pki-pke/tools-configuration-files.
Certificate bundles published by the PKI can be found at https://crl.gds.disa.mil/.

## 1.188 WN11-PK-000020 The US DOD CCEB Interoperability Root CA cross-certificates must be installed in the Untrusted Certificates Store on unclassified systems. (Manual)

Level: CAT II

Install the US DOD CCEB Interoperability Root CA cross-certificate on unclassified
systems.
Issued To - Issued By - Thumbprint
9B74964506C7ED9138070D08D5F8B969866560C8 NotAfter: 7/18/2025 9:56:22 AM
Issued To: DOD Root CA 6 Issued By: US DOD CCEB Interoperability Root CA 2
Thumbprint: D471CA32F7A692CE6CBB6196BD3377FE4DBCD106 NotAfter:
7/18/2026
The certificates can be installed using the InstallRoot tool. The tool and user guide are
available on Cyber Exchange at https://cyber.mil/pki-pke/tools-configuration-files.
Certificate bundles published by the PKI can be found at https://crl.gds.disa.mil/.

## 1.189 WN11-RG-000005 Default permissions for the HKEY_LOCAL_MACHINE registry hive must be maintained. (Manual)

Level: CAT II

Maintain the default permissions for the HKEY_LOCAL_MACHINE registry hive.
The default permissions of the higher level keys are noted below.
HKEY_LOCAL_MACHINE\SECURITY Type - "Allow" for all Inherited from - "None" for
all Principal - Access - Applies to SYSTEM - Full Control - This key and subkeys
Administrators - Special - This key and subkeys
HKEY_LOCAL_MACHINE\SOFTWARE Type - "Allow" for all Inherited from - "None" for
all Principal - Access - Applies to Users - Read - This key and subkeys Administrators -
Full Control - This key and subkeys SYSTEM - Full Control - This key and subkeys
CREATOR OWNER - Full Control - This key and subkeys ALL APPLICATION
PACKAGES - Read - This key and subkeys
HKEY_LOCAL_MACHINE\SYSTEM Type - "Allow" for all Inherited from - "None" for all
Principal - Access - Applies to Users - Read - This key and subkeys Administrators -
Full Control - This key and subkeys SYSTEM - Full Control - This key and subkeys
CREATOR OWNER - Full Control - This key and subkeys ALL APPLICATION
PACKAGES - Read - This key and subkeys
Microsoft has also given read permission to the SOFTWARE and SYSTEM registry
keys in later versions of Windows 11 to the following SID.
S-1-15-3-1024-1065365936-1281604716-3511738428-1654721687-432734479-
3232135806-4053264122-3456934681

## 1.190 WN11-SO-000010 The built-in guest account must be disabled. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> Security Options >> "Accounts: Guest account status"
to "Disabled".

## 1.191 WN11-SO-000015 Local accounts with blank passwords must be restricted to prevent access from the network. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> Security Options >> "Accounts: Limit local account use of blank
passwords to console logon only"
to "Enabled".

## 1.192 WN11-SO-000020 The built-in administrator account must be renamed. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> Security Options >> "Accounts: Rename administrator account"
to a name other than "Administrator".

## 1.193 WN11-SO-000025 The built-in guest account must be renamed. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> Security Options >> "Accounts: Rename guest account"
to a name other than "Guest".

## 1.194 WN11-SO-000030 Audit policy using subcategories must be enabled. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> Security Options >> "Audit: Force audit policy subcategory
settings (Windows Vista or later) to override audit policy category settings"
to "Enabled".

## 1.195 WN11-SO-000035 Outgoing secure channel traffic must be encrypted or signed. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> Security Options >> "Domain member: Digitally encrypt or sign
secure channel data (always)"
to "Enabled".

## 1.196 WN11-SO-000040 Outgoing secure channel traffic must be encrypted. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> Security Options >> "Domain member: Digitally encrypt secure
channel data (when possible)"
to "Enabled".

## 1.197 WN11-SO-000045 Outgoing secure channel traffic must be signed. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> Security Options >> "Domain member: Digitally sign secure channel
data (when possible)"
to "Enabled".

## 1.198 WN11-SO-000050 The computer account password must not be prevented from being reset. (Automated)

Level: CAT III

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> Security Options >> "Domain member: Disable machine account
password changes"
to "Disabled".

## 1.199 WN11-SO-000055 The maximum age for machine account passwords must be configured to 30 days or less. (Automated)

Level: CAT III

This is the default configuration for this setting (30 days).
Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> Security Options >> "Domain member: Maximum machine account
password age"
to "30" or less (excluding 0 which is unacceptable).

## 1.200 WN11-SO-000060 The system must be configured to require a strong session key. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> Security Options >> "Domain member: Require strong (Windows 2000
or Later) session key"
to "Enabled".

## 1.201 WN11-SO-000070 The machine inactivity limit must be set to 15 minutes, locking the system with the screensaver. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> Security Options >> "Interactive logon: Machine inactivity limit"
to "900" seconds" or less, excluding "0" which is effectively disabled.

## 1.202 WN11-SO-000075 The required legal notice must be configured to display before console logon. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> Security Options >> "Interactive logon: Message text for users
attempting to log on"
to the following.
You are accessing a U.S. Government (USG) Information System (IS) that is provided
for USG-authorized use only.
By using this IS (which includes any device attached to this IS), you consent to the
following conditions:
-The USG routinely intercepts and monitors communications on this IS for purposes
including, but not limited to, penetration testing, COMSEC monitoring, network
operations and defense, personnel misconduct (PM), law enforcement (LE), and
counterintelligence (CI) investigations.
-At any time, the USG may inspect and seize data stored on this IS.
-Communications using, or data stored on, this IS are not private, are subject to routine
monitoring, interception, and search, and may be disclosed or used for any USG-
authorized purpose.
-This IS includes security measures (e.g., authentication and access controls) to protect
USG interests--not for your personal benefit or privacy.
-Notwithstanding the above, using this IS does not constitute consent to PM, LE or CI
investigative searching or monitoring of the content of privileged communications, or
work product, related to personal representation or services by attorneys,
psychotherapists, or clergy, and their assistants. Such communications and work
product are private and confidential. See User Agreement for details.

## 1.203 WN11-SO-000080 The Windows message title for the legal notice must be configured. (Automated)

Level: CAT III

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> Security Options >> "Interactive logon: Message title for users
attempting to log on"
to "DoD Notice and Consent Banner", "US Department of Defense Warning Statement",
or a site-defined equivalent.
If a site-defined title is used, it can in no case contravene or modify the language of the
banner text required in WN11-SO-000075.

## 1.204 WN11-SO-000085 Caching of logon credentials must be limited. (Automated)

Level: CAT III

This is the default configuration for this setting (10 logons to cache).
Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> Security Options >> "Interactive logon: Number of previous logons
to cache (in case domain controller is not available)"
to "10" logons or less.
This setting only applies to domain-joined systems, however, it is configured by default
on all systems.

## 1.205 WN11-SO-000095 The Smart Card removal option must be configured to Force Logoff or Lock Workstation. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> Security Options >> "Interactive logon: Smart card removal
behavior"
to "Lock Workstation" or "Force Logoff".

## 1.206 WN11-SO-000100 The Windows SMB client must be configured to always perform SMB packet signing. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> Security Options >> "Microsoft network client: Digitally sign
communications (always)"
to "Enabled".

## 1.207 WN11-SO-000110 Unencrypted passwords must not be sent to third-party SMB Servers. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> Security Options >> "Microsoft network client: Send unencrypted
password to third-party SMB servers"
to "Disabled".

## 1.208 WN11-SO-000120 The Windows SMB server must be configured to always perform SMB packet signing. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> Security Options >> "Microsoft network server: Digitally sign
communications (always)"
to "Enabled".

## 1.209 WN11-SO-000140 Anonymous SID/Name translation must not be allowed. (Automated)

Level: CAT I

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> Security Options >> "Network access: Allow anonymous SID/Name
translation"
to "Disabled".

## 1.210 WN11-SO-000145 Anonymous enumeration of SAM accounts must not be allowed. (Automated)

Level: CAT I

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> Security Options >> "Network access: Do not allow anonymous
enumeration of SAM accounts"
to "Enabled".

## 1.211 WN11-SO-000150 Anonymous enumeration of shares must be restricted. (Automated)

Level: CAT I

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> Security Options >> "Network access: Do not allow anonymous
enumeration of SAM accounts and shares"
to "Enabled".

## 1.212 WN11-SO-000160 The system must be configured to prevent anonymous users from having the same rights as the Everyone group. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> Security Options >> "Network access: Let Everyone permissions
apply to anonymous users"
to "Disabled".

## 1.213 WN11-SO-000165 Anonymous access to Named Pipes and Shares must be restricted. (Automated)

Level: CAT I

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> Security Options >> "Network access: Restrict anonymous access to
Named Pipes and Shares"
to "Enabled".

## 1.214 WN11-SO-000167 Remote calls to the Security Account Manager (SAM) must be restricted to Administrators. (Automated)

Level: CAT II

Navigate to the policy
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> Security Options >> "Network access: Restrict clients allowed to
make remote calls to SAM"
.
Select "Edit Security" to configure the "Security descriptor:".
Add "Administrators" in "Group or user names:" if it is not already listed (this is the
default).
Select "Administrators" in "Group or user names:".
Select "Allow" for "Remote Access" in "Permissions for "Administrators".
Click "OK".
The "Security descriptor:" must be populated with "O:BAG:BAD:(A;;RC;;;BA) for the
policy to be enforced.

## 1.215 WN11-SO-000180 NTLM must be prevented from falling back to a Null session. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> Security Options >> "Network security: Allow LocalSystem NULL
session fallback"
to "Disabled".

## 1.216 WN11-SO-000185 PKU2U authentication using online identities must be prevented. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> Security Options >> "Network security: Allow PKU2U authentication
requests to this computer to use online identities"
to "Disabled".

## 1.217 WN11-SO-000190 Kerberos encryption types must be configured to prevent the use of DES and RC4 encryption suites. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> Security Options >> "Network security: Configure encryption types
allowed for Kerberos"
to "Enabled" with only the following selected:
AES128_HMAC_SHA1 AES256_HMAC_SHA1 Future encryption types

## 1.218 WN11-SO-000195 The system must be configured to prevent the storage of the LAN Manager hash of passwords. (Automated)

Level: CAT I

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> Security Options >> "Network security: Do not store LAN Manager
hash value on next password change"
to "Enabled".

## 1.219 WN11-SO-000205 The LanMan authentication level must be set to send NTLMv2 response only, and to refuse LM and NTLM. (Automated)

Level: CAT I

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> Security Options >> "Network security: LAN Manager authentication
level"
to "Send NTLMv2 response only. Refuse LM & NTLM".

## 1.220 WN11-SO-000210 The system must be configured to the required LDAP client signing level. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> Security Options >> "Network security: LDAP client signing
requirements"
to "Negotiate signing" at a minimum.

## 1.221 WN11-SO-000215 The system must be configured to meet the minimum session security requirement for NTLM SSP based clients. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> Security Options >> "Network security: Minimum session security
for NTLM SSP based (including secure RPC) clients"
to "Require NTLMv2 session security" and "Require 128-bit encryption" (all options
selected).

## 1.222 WN11-SO-000220 The system must be configured to meet the minimum session security requirement for NTLM SSP based servers. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> Security Options >> "Network security: Minimum session security
for NTLM SSP based (including secure RPC) servers"
to "Require NTLMv2 session security" and "Require 128-bit encryption" (all options
selected).

## 1.223 WN11-SO-000230 The system must be configured to use FIPS-compliant algorithms for encryption, hashing, and signing. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> Security Options >> "System cryptography: Use FIPS compliant
algorithms for encryption, hashing, and signing"
to "Enabled".

## 1.224 WN11-SO-000240 The default permissions of global system objects must be increased. (Automated)

Level: CAT III

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> Security Options >> "System objects: Strengthen default
permissions of internal system objects (e.g. Symbolic links)"
to "Enabled".

## 1.225 WN11-SO-000245 User Account Control approval mode for the built-in Administrator must be enabled. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> Security Options >> "User Account Control: Admin Approval Mode
for the Built-in Administrator account"
to "Enabled".

## 1.226 WN11-SO-000250 User Account Control must prompt administrators for consent on the secure desktop. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> Security Options >> "User Account Control: Behavior of the
elevation prompt for administrators in Admin Approval Mode"
to "Prompt for consent on the secure desktop".

## 1.227 WN11-SO-000251 Windows 11 must use multifactor authentication for local and network access to privileged and nonprivileged accounts. (Manual)

Level: CAT II

For nondomain joined systems, configuring Windows Hello for sign-on options would be
suggested based on the organization's needs and capabilities.

## 1.228 WN11-SO-000255 User Account Control must automatically deny elevation requests for standard users. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> Security Options >> "User Account Control: Behavior of the
elevation prompt for standard users"
to "Automatically deny elevation requests".

## 1.229 WN11-SO-000260 User Account Control must be configured to detect application installations and prompt for elevation. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> Security Options >> "User Account Control: Detect application
installations and prompt for elevation"
to "Enabled".

## 1.230 WN11-SO-000265 User Account Control must only elevate UIAccess applications that are installed in secure locations. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> Security Options >> "User Account Control: Only elevate UIAccess
applications that are installed in secure locations"
to "Enabled".

## 1.231 WN11-SO-000270 User Account Control must run all administrators in Admin Approval Mode, enabling UAC. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> Security Options >> "User Account Control: Run all administrators
in Admin Approval Mode"
to "Enabled".

## 1.232 WN11-SO-000275 User Account Control must virtualize file and registry write failures to per-user locations. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> Security Options >> "User Account Control: Virtualize file and
registry write failures to per-user locations"
to "Enabled".

## 1.233 WN11-SO-000280 Passwords for enabled local Administrator accounts must be changed at least every 60 days. (Automated)

Level: CAT II

Change the enabled local Administrator account password at least every 60 days.
Windows LAPS must be used to change the built-in Administrator account password.
Domain-joined and nondomain-joined systems can configure this to occur more
frequently. LAPS will change the password every 30 days by default.
More information is available at: https://techcommunity.microsoft.com/t5/windows-it-pro-
blog/by-popular-demand-windows-laps-available-now/ba-p/3788747
https://learn.microsoft.com/en-us/windows-server/identity/laps/laps-overview#windows-
laps-supported-platforms-and-azure-ad-laps-preview-status

## 1.234 WN11-UC-000015 Toast notifications to the lock screen must be turned off. (Automated)

Level: CAT III

Configure the policy value for User Configuration >> Administrative Templates >> Start
Menu and Taskbar >> Notifications >> "Turn off toast notifications on the lock screen" to
"Enabled".

## 1.235 WN11-UC-000020 Zone information must be preserved when saving attachments. (Automated)

Level: CAT II

The default behavior is for Windows to mark file attachments with their zone
information.
To correct this, configure the policy value for User Configuration >> Administrative
Templates >> Windows Components >> Attachment Manager >> "Do not preserve
zone information in file attachments" to "Not Configured" or "Disabled".

## 1.236 WN11-UR-000005 The "Access Credential Manager as a trusted caller" user right must not be assigned to any groups or accounts. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> User Rights Assignment >> "Access Credential Manager as a trusted
caller"
to be defined but containing no entries (blank).

## 1.237 WN11-UR-000010 The "Access this computer from the network" user right must only be assigned to the Administrators and Remote Desktop Users groups. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> User Rights Assignment >> "Access this computer from the network"
to only include the following groups or accounts:
Administrators
Remote Desktop Users

## 1.238 WN11-UR-000015 The "Act as part of the operating system" user right must not be assigned to any groups or accounts. (Automated)

Level: CAT I

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> User Rights Assignment >> "Act as part of the operating system"
to be defined but containing no entries (blank).

## 1.239 WN11-UR-000025 The "Allow log on locally" user right must only be assigned to the Administrators and Users groups. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> User Rights Assignment >> "Allow log on locally"
to only include the following groups or accounts:
Administrators Users

## 1.240 WN11-UR-000030 The "Back up files and directories" user right must only be assigned to the Administrators group. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> User Rights Assignment >> "Back up files and directories"
to only include the following groups or accounts:
Administrators

## 1.241 WN11-UR-000035 The "Change the system time" user right must only be assigned to Administrators and Local Service. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> User Rights Assignment >> "Change the system time"
to only include the following groups or accounts:
Administrators LOCAL SERVICE

## 1.242 WN11-UR-000040 The "Create a pagefile" user right must only be assigned to the Administrators group. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> User Rights Assignment >> "Create a pagefile"
to only include the following groups or accounts:
Administrators

## 1.243 WN11-UR-000045 The "Create a token object" user right must not be assigned to any groups or accounts. (Automated)

Level: CAT I

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> User Rights Assignment >> "Create a token object"
to be defined but containing no entries (blank).

## 1.244 WN11-UR-000050 The "Create global objects" user right must only be assigned to Administrators, Service, Local Service, and Network Service. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> User Rights Assignment >> "Create global objects"
to only include the following groups or accounts:
Administrators LOCAL SERVICE NETWORK SERVICE SERVICE

## 1.245 WN11-UR-000055 The "Create permanent shared objects" user right must not be assigned to any groups or accounts. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> User Rights Assignment >> "Create permanent shared objects"
to be defined but containing no entries (blank).

## 1.246 WN11-UR-000060 The "Create symbolic links" user right must only be assigned to the Administrators group. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> User Rights Assignment >> "Create symbolic links"
to only include the following groups or accounts:
Administrators

## 1.247 WN11-UR-000065 The "Debug programs" user right must only be assigned to the Administrators group. (Automated)

Level: CAT I

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> User Rights Assignment >> "Debug programs"
to only include the following groups or accounts:
Administrators

## 1.248 WN11-UR-000070 The "Deny access to this computer from the network" user right on workstations must be configured to prevent access from highly privileged domain accounts and local accounts on domain systems and ... (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> User Rights Assignment >> "Deny access to this computer from the
network"
to include the following:
Domain Systems Only: Enterprise Admins group Domain Admins group Local account
(see Note below)
All Systems: Guests group
Privileged Access Workstations (PAWs) dedicated to the management of Active
Directory are exempt from denying the Enterprise Admins and Domain Admins groups.
(See the Windows Privileged Access Workstation STIG for PAW requirements.)
Note: "Local account" is a built-in security group used to assign user rights and
permissions to all local accounts.

## 1.249 WN11-UR-000075 The "Deny log on as a batch job" user right on domain-joined workstations must be configured to prevent access from highly privileged domain accounts. (Automated)

Level: CAT II

This requirement is applicable to domain-joined systems, for standalone systems this is
NA.
Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> User Rights Assignment >> "Deny log on as a batch job"
to include the following:
Domain Systems Only: Enterprise Admin Group Domain Admin Group

## 1.250 WN11-UR-000080 The "Deny log on as a service" user right on Windows 11 domain-joined workstations must be configured to prevent access from highly privileged domain accounts. (Manual)

Level: CAT II

This requirement is applicable to domain-joined systems, for standalone systems this is
NA.
Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> User Rights Assignment >> "Deny log on as a service"
to include the following:
Domain Systems Only: Enterprise Admins Group Domain Admins Group

## 1.251 WN11-UR-000085 The "Deny log on locally" user right on workstations must be configured to prevent access from highly privileged domain accounts on domain systems and unauthenticated access on all systems. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> User Rights Assignment >> "Deny log on locally"
to include the following:
Domain Systems Only: Enterprise Admins Group Domain Admins Group
Privileged Access Workstations (PAWs) dedicated to the management of Active
Directory are exempt from denying the Enterprise Admins and Domain Admins groups.
(See the Windows Privileged Access Workstation STIG for PAW requirements.)
All Systems: Guests Group

## 1.252 WN11-UR-000090 The "Deny log on through Remote Desktop Services" user right on Windows 11 workstations must be configured to prevent access from highly privileged domain accounts and local accounts on domain ... (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> User Rights Assignment >> "Deny log on through Remote Desktop
Services"
to include the following:
If Remote Desktop Services is not used by the organization, assign the Everyone group
this right to prevent all access.
Domain Systems Only: Enterprise Admins group Domain Admins group Local account
(see Note below)
All Systems: Guests group
Privileged Access Workstations (PAWs) dedicated to the management of Active
Directory are exempt from denying the Enterprise Admins and Domain Admins groups.
(See the Windows Privileged Access Workstation STIG for PAW requirements.)
Note: "Local account" is a built-in security group used to assign user rights and
permissions to all local accounts.

## 1.253 WN11-UR-000095 The "Enable computer and user accounts to be trusted for delegation" user right must not be assigned to any groups or accounts. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> User Rights Assignment >> "Enable computer and user accounts to
be trusted for delegation"
to be defined but containing no entries (blank).

## 1.254 WN11-UR-000100 The "Force shutdown from a remote system" user right must only be assigned to the Administrators group. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> User Rights Assignment >> "Force shutdown from a remote system"
to only include the following groups or accounts:
Administrators

## 1.255 WN11-UR-000110 The "Impersonate a client after authentication" user right must only be assigned to Administrators, Service, Local Service, and Network Service. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> User Rights Assignment >> "Impersonate a client after
authentication"
to only include the following groups or accounts:
Administrators LOCAL SERVICE NETWORK SERVICE RESTRICTED
SERVICES\PrintSpoolerService SERVICE

## 1.256 WN11-UR-000120 The "Load and unload device drivers" user right must only be assigned to the Administrators group. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> User Rights Assignment >> "Load and unload device drivers"
to only include the following groups or accounts:
Administrators

## 1.257 WN11-UR-000125 The "Lock pages in memory" user right must not be assigned to any groups or accounts. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> User Rights Assignment >> "Lock pages in memory"
to be defined but containing no entries (blank).

## 1.258 WN11-UR-000130 The "Manage auditing and security log" user right must only be assigned to the Administrators group. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> User Rights Assignment >> "Manage auditing and security log"
to only include the following groups or accounts:
Administrators

## 1.259 WN11-UR-000140 The "Modify firmware environment values" user right must only be assigned to the Administrators group. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> User Rights Assignment >> "Modify firmware environment values"
to only include the following groups or accounts:
Administrators

## 1.260 WN11-UR-000145 The "Perform volume maintenance tasks" user right must only be assigned to the Administrators group. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> User Rights Assignment >> "Perform volume maintenance tasks"
to only include the following groups or accounts:
Administrators

## 1.261 WN11-UR-000150 The "Profile single process" user right must only be assigned to the Administrators group. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> User Rights Assignment >> "Profile single process"
to only include the following groups or accounts:
Administrators

## 1.262 WN11-UR-000160 The "Restore files and directories" user right must only be assigned to the Administrators group. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> User Rights Assignment >> "Restore files and directories"
to only include the following groups or accounts:
Administrators

## 1.263 WN11-UR-000165 The "Take ownership of files or other objects" user right must only be assigned to the Administrators group. (Automated)

Level: CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> User Rights Assignment >> "Take ownership of files or other
objects"
to only include the following groups or accounts:
Administrators
