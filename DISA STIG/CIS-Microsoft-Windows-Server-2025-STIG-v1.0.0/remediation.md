# Remediation steps - CIS Microsoft Windows Server 2025 STIG Benchmark v1.0.0

The scripts in this folder set registry values. This file has the steps for every recommendation, including password policy, user rights, audit policy and the other settings the scripts leave out.

## 1.1 WN25-00-000001 Windows Server 2025 must install security-relevant software updates within 30 days unless the time period is directed by an authoritative source (e.g., IAVM, CTOs, DTMs, STIGs). (Manual)

Level: DC CAT II MS CAT II

Configure the operating system to use a patch management system to ensure security-
relevant updates are installed within the time period directed by the authoritative source.

## 1.2 WN25-00-000002 Windows Server 2025 must prohibit the use or connection of unauthorized hardware components. (Manual)

Level: DC CAT II MS CAT II

Configure the operating system to prohibit the use or connection of unauthorized
hardware components. Remove any hardware that is not documented or not approved
by the information system security officer (ISSO) or information system security
manager (ISSM).

## 1.3 WN25-00-000010 Windows Server 2025 users with administrative privileges must have separate accounts for administrative duties and normal operational tasks. (Manual)

Level: DC CAT II MS CAT II

Ensure each user with administrative privileges has a separate account for user duties
and one for privileged duties.

## 1.4 WN25-00-000020 Windows Server 2025 passwords for the built-in Administrator account must be changed at least every 60 days. (Manual)

Level: DC CAT II MS CAT II

Change the built-in Administrator account password at least every 60 days.
It is highly recommended to use Microsoft's LAPS, which may be used on domain-
joined member servers to accomplish this. The AO still has the overall authority to use
another equivalent capability to accomplish the check.

## 1.5 WN25-00-000030 Windows Server 2025 administrative accounts must not be used with applications that access the internet, such as web browsers, or with potential internet sources, such as email. (Manual)

Level: DC CAT I MS CAT I

Establish a policy, at minimum, to prohibit administrative accounts from using
applications that access public-facing networks or the internet, such as web browsers,
or applications with potential internet sources, such as email.
Ensure the policy is enforced by technical means, such as allow listing via AppLocker or
Software Restriction Policies (SRPs).
Document any exceptions to technical enforcement with the information system security
officer (ISSO).

## 1.6 WN25-00-000040 Windows Server 2025 members of the Backup Operators group must have separate accounts for backup duties and normal operational tasks. (Manual)

Level: DC CAT II MS CAT II

Ensure each member of the Backup Operators group has separate accounts for backup
functions and standard user functions.

## 1.7 WN25-00-000050 Windows Server 2025 manually managed application account passwords must be at least 15 characters in length. (Manual)

Level: DC CAT II MS CAT II

Establish a policy that requires application/service account passwords that are manually
managed to be at least 15 characters in length. Ensure the policy is enforced.

## 1.8 WN25-00-000060 Windows Server 2025 manually managed application account passwords must be changed at least annually or when a system administrator with knowledge of the password leaves the organization. (Manual)

Level: DC CAT II MS CAT II

Change passwords for manually managed application/service accounts at least
annually or when an administrator with knowledge of the password leaves the
organization.
It is recommended that system-managed service accounts be used whenever possible.

## 1.9 WN25-00-000070 Windows Server 2025 shared user accounts must not be permitted. (Manual)

Level: DC CAT II MS CAT II

Remove unapproved shared accounts from the system.
Document required shared accounts with the ISSO. Documentation must include the
reason for the account, who has access to the account, and how the risk of using the
shared account is mitigated to include monitoring account activity.

## 1.10 WN25-00-000080 Windows Server 2025 must employ a deny-all, permit-by-exception policy to allow the execution of authorized software programs. (Manual)

Level: DC CAT II MS CAT II

Configure an application allowlisting program to employ a deny-all, permit-by-exception
policy to allow the execution of authorized software programs.
Configuration of allowlisting applications will vary by the program. AppLocker is a
allowlisting application built in to Windows Server.
If AppLocker is used, it is configured through group policy in
Computer Configuration >> Windows Settings >> Security Settings >> Application
Control Policies >> AppLocker.
Implementation guidance for AppLocker is available in the NSA paper "Application
Whitelisting using Microsoft AppLocker" at the following link:
https://www.iad.gov/iad/library/ia-guidance/tech-briefs/application-whitelisting-using-
microsoft-applocker.cfm

## 1.11 WN25-00-000090 Windows Server 2025 systems must have a Trusted Platform Module (TPM) enabled and ready for use. (Manual)

Level: DC CAT II MS CAT II

Ensure systems have a TPM that is configured for use. (Version 2.0 supports Credential
Guard.)
The TPM must be enabled in the firmware.
Run "tpm.msc" for configuration options in Windows.

## 1.12 WN25-00-000110 Windows Server 2025 must use an antivirus program. (Manual)

Level: DC CAT II MS CAT II

If no antivirus software is in use, install Microsoft Defender or third-party antivirus.
Open PowerShell.
Enter
"Install-WindowsFeature -Name Windows-Defender".
For third-party antivirus, install per antivirus instructions and disable Windows Defender.
Open PowerShell.
Enter
"Uninstall-WindowsFeature -Name Windows-Defender".

## 1.13 WN25-00-000120 Windows Server 2025 must have a host-based intrusion detection and prevention service (IDPS) installed. (Manual)

Level: DC CAT II MS CAT II

Install a host-based IDPS on each server.

## 1.14 WN25-00-000130 Windows Server 2025 local volumes must use a format that supports New Technology File System (NTFS) attributes. (Manual)

Level: DC CAT I MS CAT I

Format volumes to use NTFS, ReFS, or CSVFS.

## 1.15 WN25-00-000140 Windows Server 2025 permissions for the system drive root directory (usually C:) must conform to minimum requirements. (Manual)

Level: DC CAT II MS CAT II

Maintain the default permissions for the system drive's root directory and configure the
Security Option "Network access: Let Everyone permissions apply to anonymous users"
to "Disabled" (WN25-SO-000240).
Default Permissions C:
Type - "Allow" for all Inherited from - "None" for all
Principal - Access - Applies to
SYSTEM - Full control - This folder, subfolders, and files Administrators - Full control -
This folder, subfolders, and files Users - Read & execute - This folder, subfolders, and
files Users - Create folders/append data - This folder and subfolders Users - Create
files/write data - Subfolders only CREATOR OWNER - Full Control - Subfolders and
files only

## 1.16 WN25-00-000150 Windows Server 2025 permissions for program file directories must conform to minimum requirements. (Manual)

Level: DC CAT II MS CAT II

Maintain the default permissions for the program file directories and configure the
Security Option "Network access: Let Everyone permissions apply to anonymous users"
to "Disabled" (WN25-SO-000240).
Default permissions: \Program Files and \Program Files (x86) Type - "Allow" for all
Inherited from - "None" for all
Principal - Access - Applies to
TrustedInstaller - Full control - This folder and subfolders SYSTEM - Modify - This folder
only SYSTEM - Full control - Subfolders and files only Administrators - Modify - This
folder only Administrators - Full control - Subfolders and files only Users - Read &
execute - This folder, subfolders, and files CREATOR OWNER - Full control -
Subfolders and files only ALL APPLICATION PACKAGES - Read & execute - This
folder, subfolders, and files ALL RESTRICTED APPLICATION PACKAGES - Read &
execute - This folder, subfolders, and files

## 1.17 WN25-00-000160 Windows Server 2025 permissions for the Windows installation directory must conform to minimum requirements. (Manual)

Level: DC CAT II MS CAT II

Maintain the default file ACLs and configure the Security Option "Network access: Let
Everyone permissions apply to anonymous users" to "Disabled" (WN25-SO-000240).
Default permissions: Type - "Allow" for all Inherited from - "None" for all
Principal - Access - Applies to
TrustedInstaller - Full control - This folder and subfolders SYSTEM - Modify - This folder
only SYSTEM - Full control - Subfolders and files only Administrators - Modify - This
folder only Administrators - Full control - Subfolders and files only Users - Read &
execute - This folder, subfolders, and files CREATOR OWNER - Full control -
Subfolders and files only ALL APPLICATION PACKAGES - Read & execute - This
folder, subfolders, and files ALL RESTRICTED APPLICATION PACKAGES - Read &
execute - This folder, subfolders, and files

## 1.18 WN25-00-000170 Windows Server 2025 default permissions for the HKEY_LOCAL_MACHINE registry hive must be maintained. (Manual)

Level: DC CAT II MS CAT II

Maintain the default permissions for the HKEY_LOCAL_MACHINE registry hive.
The default permissions of the higher-level keys are noted below:
Note: “Authenticated Users” is default on Domain Controllers, and “Users” is default on
member servers and stand-alone servers. Revise expected response based on system
context.
HKEY_LOCAL_MACHINE\SECURITY
Type - "Allow" for all Inherited from - "None" for all Principal - Access - Applies to
SYSTEM - Full Control - This key and subkeys Administrators - Special - This key and
subkeys
HKEY_LOCAL_MACHINE\SOFTWARE
Type - "Allow" for all Inherited from - "None" for all Principal - Access - Applies to Users
- Read - This key and subkeys Administrators - Full Control - This key and subkeys
SYSTEM - Full Control - This key and subkeys CREATOR OWNER - Full Control - This
key and subkeys ALL APPLICATION PACKAGES - Read - This key and subkeys
HKEY_LOCAL_MACHINE\SYSTEM
Type - "Allow" for all Inherited from - "None" for all Principal - Access - Applies to
Authenticated Users - Read - This key and subkeys Administrators - Full Control - This
key and subkeys SYSTEM - Full Control - This key and subkeys CREATOR OWNER -
Full Control - This key and subkeys ALL APPLICATION PACKAGES - Read - This key
and subkeys Server Operators - Read - This Key and subkeys (Domain controllers only)
Microsoft has given Read permission to the SOFTWARE and SYSTEM registry keys in
Windows Server 2025 to the following SID:
S-1-15-3-1024-1065365936-1281604716-3511738428-1654721687-432734479-
3232135806-4053264122-3456934681

## 1.19 WN25-00-000180 Windows Server 2025 nonadministrative accounts or groups must only have print permissions on printer shares. (Manual)

Level: DC CAT III MS CAT III

Configure the permissions on shared printers to restrict standard users to only have
Print permissions.

## 1.20 WN25-00-000190 Outdated or unused accounts on Windows Server 2025 must be removed or disabled. (Manual)

Level: DC CAT II MS CAT II

Regularly review accounts to determine if they are still active. Remove or disable
accounts that have not been used in the last 35 days.

## 1.21 WN25-00-000200 Windows Server 2025 accounts must require passwords. (Manual)

Level: DC CAT II MS CAT II

Configure all enabled accounts to require passwords.
The password required flag can be set by entering the following on a command line:
"Net user [username] /passwordreq:yes", substituting [username] with the name of the
user account.

## 1.22 WN25-00-000210 Windows Server 2025 passwords must be configured to expire. (Manual)

Level: DC CAT II MS CAT II

Configure all enabled user account passwords to expire.
Uncheck "Password never expires" for all enabled user accounts in Active Directory
Users and Computers for domain accounts and Users in Computer Management for
member servers and stand-alone or nondomain-joined systems. Document any
exceptions with the information system security officer (ISSO).

## 1.23 WN25-00-000220 Windows Server 2025 system files must be monitored for unauthorized changes. (Manual)

Level: DC CAT II MS CAT II

Monitor the system for unauthorized changes to system files (e.g., *.exe, *.bat, *.com,
*.cmd, and *.dll) against a baseline on a weekly basis. This can be done with the use of
various monitoring tools.

## 1.24 WN25-00-000230 Windows Server 2025 nonsystem-created file shares must limit access to groups that require it. (Manual)

Level: DC CAT II MS CAT II

If a nonsystem-created share is required on a system, configure the share and NTFS
permissions to limit access to the specific groups or accounts that require it.
Remove any unnecessary nonsystem-created shares.

## 1.25 WN25-00-000240 Windows Server 2025 must have software certificate installation files removed. (Manual)

Level: DC CAT II MS CAT II

Remove any certificate installation files (*.p12 and *.pfx) found on a system.
Note: This does not apply to server-based applications that have a requirement for .p12
or .pfx certificate files.

## 1.26 WN25-00-000250 Windows Server 2025 systems requiring data-at-rest protections must employ cryptographic mechanisms to prevent unauthorized disclosure and modification of the information at rest. (Manual)

Level: DC CAT I MS CAT I

Configure systems that require data-at-rest protections to employ encryption to protect
the confidentiality and integrity of all persistent user-generated data and operating
system-specific configuration data.
The encryption method implemented must use FIPS-compliant algorithms.

## 1.27 WN25-00-000260 Windows Server 2025 must implement protection methods such as TLS, encrypted VPNs, or IPsec if the data owner has a strict requirement for ensuring data integrity and confidentiality is maintained at ... (Manual)

Level: DC CAT II MS CAT II

Configure protection methods such as TLS, encrypted VPNs, or IPsec when the data
owner has a strict requirement for ensuring data integrity and confidentiality is
maintained at every step of the data transfer and handling process.

## 1.28 WN25-00-000270 Windows Server 2025 must have the roles and features required by the system documented. (Manual)

Level: DC CAT II MS CAT II

Document the roles and features required for the system to operate. Uninstall any that
are not required.

## 1.29 WN25-00-000280 Windows Server 2025 must have a host-based firewall installed and enabled. (Manual)

Level: DC CAT II MS CAT II

Install and enable a host-based firewall on the system.

## 1.30 WN25-00-000300 Windows Server 2025 must automatically remove or disable temporary user accounts after 72 hours. (Manual)

Level: DC CAT II MS CAT II

Configure temporary user accounts to automatically expire within 72 hours.
Domain accounts can be configured with an account expiration date, under "Account"
properties.
Local accounts can be configured to expire with the command "Net user [username]
/expires:[mm/dd/yyyy]", where [username] is the name of the temporary user account.
Delete any temporary user accounts that are no longer necessary.

## 1.31 WN25-00-000310 Windows Server 2025 must automatically remove or disable emergency accounts after the crisis is resolved or within 72 hours. (Manual)

Level: DC CAT II MS CAT II

Remove emergency administrator accounts after a crisis has been resolved or configure
the accounts to automatically expire within 72 hours.
Domain accounts can be configured with an account expiration date, under "Account"
properties.
Local accounts can be configured to expire with the command "Net user [username]
/expires:[mm/dd/yyyy]", where [username] is the name of the temporary user account.

## 1.32 WN25-00-000320 Windows Server 2025 must not have the Fax Server role installed. (Manual)

Level: DC CAT II MS CAT II

Uninstall the "Fax Server" role.
Start Server Manager.
Select the server with the role.
Scroll down to "ROLES AND FEATURES" in the right pane.
Select "Remove Roles and Features" from the drop-down "TASKS" list.
Select the appropriate server on the "Server Selection" page and click "Next".
Deselect "Fax Server" on the "Roles" page.
Click "Next" and "Remove" as prompted.

## 1.33 WN25-00-000330 Windows Server 2025 must not have the Microsoft FTP service installed unless required by the organization. (Manual)

Level: DC CAT II MS CAT II

Uninstall the "FTP Server" role.
Start Server Manager.
Select the server with the role.
Scroll down to "ROLES AND FEATURES" in the right pane.
Select "Remove Roles and Features" from the drop-down "TASKS" list.
Select the appropriate server on the "Server Selection" page and click "Next".
Deselect "FTP Server" under "Web Server (IIS)" on the "Roles" page.
Click "Next" and "Remove" as prompted.

## 1.34 WN25-00-000332 Windows Server 2025 must not have Wi-Fi enabled unless required by the organization. (Manual)

Level: DC CAT II MS CAT II

Validate the site documentation to ensure the approval of use for Wi-Fi server
connections.
If the connection (s) have not been approved, go to "Settings" then "Network and
Internet" and remove/disable the Wi-Fi adapter. Any Wi-Fi connections listed or in use
must be documented and approved by the information system security officer (ISSO) or
authorizing official (AO).

## 1.35 WN25-00-000333 Windows Server 2025 must not have Bluetooth enabled unless required by the organization. (Automated)

Level: DC CAT II MS CAT II

Validate the site documentation to ensure the approval of use for Wi-Fi server
connections. If the connection has not been approved, type "Services" in the Windows
search bar. In the Services "Name " column, look for the "Bluetooth Support Service"
and set this to "Disabled". Any Bluetooth devices listed or in use must be documented
and approved by the information system security officer (ISSO) or authorizing official
(AO).

## 1.36 WN25-00-000340 Windows Server 2025 must not have the Peer Name Resolution Protocol installed. (Manual)

Level: DC CAT II MS CAT II

Uninstall the "Peer Name Resolution Protocol" feature.
Start Server Manager.
Select the server with the feature.
Scroll down to "ROLES AND FEATURES" in the right pane.
Select "Remove Roles and Features" from the drop-down "TASKS" list.
Select the appropriate server on the "Server Selection" page and click "Next".
Deselect "Peer Name Resolution Protocol" on the "Features" page.
Click "Next" and "Remove" as prompted.

## 1.37 WN25-00-000350 Windows Server 2025 must not have Simple TCP/IP Services installed. (Manual)

Level: DC CAT II MS CAT II

Uninstall the "Simple TCP/IP Services" feature.
Start Server Manager.
Select the server with the feature.
Scroll down to "ROLES AND FEATURES" in the right pane.
Select "Remove Roles and Features" from the drop-down "TASKS" list.
Select the appropriate server on the "Server Selection" page and click "Next".
Deselect "Simple TCP/IP Services" on the "Features" page.
Click "Next" and "Remove" as prompted.

## 1.38 WN25-00-000360 Windows Server 2025 must not have the Telnet Client installed. (Manual)

Level: DC CAT II MS CAT II

Uninstall the "Telnet Client" feature.
Start Server Manager.
Select the server with the feature.
Scroll down to "ROLES AND FEATURES" in the right pane.
Select "Remove Roles and Features" from the drop-down "TASKS" list.
Select the appropriate server on the "Server Selection" page and click "Next".
Deselect "Telnet Client" on the "Features" page.
Click "Next" and "Remove" as prompted.

## 1.39 WN25-00-000370 Windows Server 2025 must not have the TFTP Client installed. (Manual)

Level: DC CAT II MS CAT II

Uninstall the "TFTP Client" feature.
Start Server Manager.
Select the server with the feature.
Scroll down to "ROLES AND FEATURES" in the right pane.
Select "Remove Roles and Features" from the drop-down "TASKS" list.
Select the appropriate server on the "Server Selection" page and click "Next".
Deselect "TFTP Client" on the "Features" page.
Click "Next" and "Remove" as prompted.

## 1.40 WN25-00-000380 Windows Server 2025 must not have the Server Message Block (SMB) v1 protocol installed. (Manual)

Level: DC CAT II MS CAT II

Uninstall the SMBv1 protocol.
Open Windows PowerShell with elevated privileges (run as administrator).
Enter
"Uninstall-WindowsFeature -Name FS-SMB1 -Restart".
(Omit the Restart parameter if an immediate restart of the system cannot be done.)
Alternately:
Start Server Manager.
Select the server with the feature.
Scroll down to "ROLES AND FEATURES" in the right pane.
Select "Remove Roles and Features" from the drop-down "TASKS" list.
Select the appropriate server on the "Server Selection" page and click "Next".
Deselect "SMB 1.0/CIFS File Sharing Support" on the "Features" page.
Click "Next" and "Remove" as prompted.

## 1.41 WN25-00-000390 Windows Server 2025 must have the Server Message Block (SMB) v1 protocol disabled on the SMB server. (Automated)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Administrative Templates >> MS Security Guide >>
Configure SMBv1 Server to "Disabled"
.
Restart the system for the change to take effect.
This policy setting requires the installation of the SecGuide custom templates included
with the STIG package. "SecGuide.admx" and "SecGuide.adml" must be copied to the
\Windows\PolicyDefinitions and \Windows\PolicyDefinitions\en-US directories
respectively.

## 1.42 WN25-00-000400 Windows Server 2025 must have the Server Message Block (SMB) v1 protocol disabled on the SMB client. (Automated)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Administrative Templates >> MS Security Guide >>
Configure SMBv1 client driver to "Enabled"
with "Disable driver (recommended)" selected for "Configure MrxSmb10 driver".
Restart the system for the changes to take effect.
This policy setting requires the installation of the SecGuide custom templates included
with the STIG package. "SecGuide.admx" and "SecGuide.adml" must be copied to the
\Windows\PolicyDefinitions and \Windows\PolicyDefinitions\en-US directories
respectively.

## 1.43 WN25-00-000410 Windows Server 2025 must not have Windows PowerShell 2.0 installed. (Manual)

Level: DC CAT II MS CAT II

Uninstall the Windows PowerShell 2.0 Engine.
Start Server Manager.
Select the server with the feature.
Scroll down to "ROLES AND FEATURES" in the right pane.
Select "Remove Roles and Features" from the drop-down "TASKS" list.
Select the appropriate server on the "Server Selection" page and click "Next".
Deselect "Windows PowerShell 2.0 Engine" under "Windows PowerShell" on the
"Features" page.
Click "Next" and "Remove" as prompted.

## 1.44 WN25-00-000420 Windows Server 2025 FTP servers must be configured to prevent anonymous logons. (Manual)

Level: DC CAT II MS CAT II

Configure the FTP service to prevent anonymous logons.
Open IIS Manager.
Select the server.
Double-click "FTP Authentication".
Select "Anonymous Authentication".
Select "Disabled" under "Actions".

## 1.45 WN25-00-000430 Windows Server 2025 FTP servers must be configured to prevent access to the system drive. (Manual)

Level: DC CAT II MS CAT II

Configure the FTP sites to allow access only to specific FTP shared resources. Do not
allow access to other areas of the system.

## 1.46 WN25-00-000440 The Windows Server 2025 time service must synchronize with an appropriate DoW time source. (Manual)

Level: DC CAT III MS CAT III

Configure the system to synchronize time with an appropriate DoW time source.
Domain-joined systems use NT5DS to synchronize time from other systems in the
domain by default.
If needed, configure the system to point to an authorized time server by setting the
policy value for
Computer Configuration >> Administrative Templates >> System >> Windows Time
Service >> Time Providers. Change "Configure Windows NTP Client"
to "Enabled" and configure the "NtpServer" field to point to an appropriate DoW time
server.
The US Naval Observatory operates stratum one-time servers, identified at
https://www.usno.navy.mil/USNO/time/ntp/DOD-customers. Time synchronization will
occur through a hierarchy of time servers down to the local level. Clients and lower-level
servers will synchronize with an authorized time server in the hierarchy.

## 1.47 WN25-00-000450 Windows Server 2025 must have orphaned security identifiers (SIDs) removed from user rights. (Manual)

Level: DC CAT II MS CAT II

Remove any unresolved SIDs found in User Rights assignments that are determined to
not be for currently valid accounts or groups by removing the accounts or groups from
the appropriate group policy.

## 1.48 WN25-00-000460 Windows Server 2025 systems must have Unified Extensible Firmware Interface (UEFI) firmware and be configured to run in UEFI mode, not Legacy BIOS. (Manual)

Level: DC CAT II MS CAT II

Configure UEFI firmware to run in UEFI mode, not Legacy BIOS mode.

## 1.49 WN25-00-000470 Windows Server 2025 must have Secure Boot enabled. (Manual)

Level: DC CAT II MS CAT II

Enable Secure Boot in the system firmware.

## 1.50 WN25-AC-000010 Windows Server 2025 account lockout duration must be configured to 15 minutes or greater. (Automated)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Account
Policies >> Account Lockout Policy. Set "Account lockout duration"
to "15" minutes or greater.
A value of "0" is also acceptable, requiring an administrator to unlock the account.

## 1.51 WN25-AC-000020 Windows Server 2025 must have the number of allowed bad logon attempts configured to three or less. (Automated)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Account
Policies >> Account Lockout Policy. Set "Account lockout threshold"
to "3" or fewer invalid logon attempts (excluding "0", which is unacceptable).

## 1.52 WN25-AC-000030 Windows Server 2025 must have the period of time before the bad logon counter is reset configured to 15 minutes or greater. (Automated)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Account
Policies >> Account Lockout Policy. Set "Reset account lockout counter after"
to at least "15" minutes.

## 1.53 WN25-AC-000040 Windows Server 2025 password history must be configured to 24 passwords remembered. (Automated)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Account
Policies >> Password Policy. Set "Enforce password history"
to "24" passwords remembered.

## 1.54 WN25-AC-000050 Windows Server 2025 maximum password age must be configured to 60 days or less. (Automated)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Account
Policies >> Password Policy. Set "Maximum password age"
to "60" days or less (excluding "0", which is unacceptable).

## 1.55 WN25-AC-000060 Windows Server 2025 minimum password age must be configured to at least one day. (Automated)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Account
Policies >> Password Policy. Set "Minimum password age"
to at least "1" day.

## 1.56 WN25-AC-000080 Windows Server 2025 must have the built-in Windows password complexity policy enabled. (Automated)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Account
Policies >> Password Policy. Set the value for "Password must meet complexity
requirements"
to "Enabled".

## 1.57 WN25-AC-000090 Windows Server 2025 reversible password encryption must be disabled. (Automated)

Level: DC CAT I MS CAT I

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Account
Policies >> Password Policy. Set "Store passwords using reversible encryption"
to "Disabled".

## 1.58 WN25-AU-000010 Windows Server 2025 audit records must be backed up to a different system or media than the system being audited. (Manual)

Level: DC CAT II MS CAT II

Establish and implement a process for backing up log data to another system or media
other than the system being audited.

## 1.59 WN25-AU-000020 Windows Server 2025 must, at a minimum, off-load audit records of interconnected systems in real time and off-load stand-alone or nondomain-joined systems weekly. (Manual)

Level: DC CAT II MS CAT II

Configure the system to, at a minimum, off-load audit records of interconnected systems
in real time and off-load stand-alone or nondomain-joined systems weekly.

## 1.60 WN25-AU-000030 Windows Server 2025 permissions for the Application event log must prevent access by nonprivileged accounts. (Manual)

Level: DC CAT II MS CAT II

Configure the permissions on the Application event log file (Application.evtx) to prevent
access by nonprivileged accounts. The default permissions listed below satisfy this
requirement:
Eventlog - Full Control SYSTEM - Full Control Administrators - Full Control
The default location is the "%SystemRoot%\System32\winevt\Logs" folder.
If the location of the logs has been changed, when adding Eventlog to the permissions,
it must be entered as "NT Service\Eventlog".

## 1.61 WN25-AU-000040 Windows Server 2025 permissions for the Security event log must prevent access by nonprivileged accounts. (Manual)

Level: DC CAT II MS CAT II

Configure the permissions on the Security event log file (Security.evtx) to prevent
access by nonprivileged accounts. The default permissions listed below satisfy this
requirement:
Eventlog - Full Control SYSTEM - Full Control Administrators - Full Control
The default location is the "%SystemRoot%\System32\winevt\Logs" folder.
If the location of the logs has been changed, when adding Eventlog to the permissions,
it must be entered as "NT Service\Eventlog".

## 1.62 WN25-AU-000050 Windows Server 2025 permissions for the System event log must prevent access by nonprivileged accounts. (Manual)

Level: DC CAT II MS CAT II

Configure the permissions on the System event log file (System.evtx) to prevent access
by nonprivileged accounts. The default permissions listed below satisfy this
requirement:
Eventlog - Full Control SYSTEM - Full Control Administrators - Full Control
The default location is the "%SystemRoot%\System32\winevt\Logs" folder.
If the location of the logs has been changed, when adding Eventlog to the permissions,
it must be entered as "NT Service\Eventlog".

## 1.63 WN25-AU-000060 Windows Server 2025 Event Viewer must be protected from unauthorized modification and deletion. (Manual)

Level: DC CAT II MS CAT II

Configure the permissions on the "Eventvwr.exe" file to prevent modification by any
groups or accounts other than TrustedInstaller. The default permissions listed below
satisfy this requirement:
TrustedInstaller - Full Control Administrators, SYSTEM, Users, ALL APPLICATION
PACKAGES, ALL RESTRICTED APPLICATION PACKAGES - Read & Execute
The default location is the "%SystemRoot%\System32" folder.

## 1.64 WN25-AU-000070 Windows Server 2025 must be configured to audit Account Logon - Credential Validation successes. (Automated)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Advanced Audit
Policy Configuration >> System Audit Policies >> Account Logon >> Audit Credential
Validation with "Success"
selected.

## 1.65 WN25-AU-000080 Windows Server 2025 must be configured to audit Account Logon - Credential Validation failures. (Automated)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Advanced Audit
Policy Configuration >> System Audit Policies >> Account Logon >> Audit Credential
Validation with "Failure"
selected.

## 1.66 WN25-AU-000090 Windows Server 2025 must be configured to audit Account Management - Other Account Management Events successes. (Automated)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Advanced Audit
Policy Configuration >> System Audit Policies >> Account Management >> Audit Other
Account Management Events with "Success"
selected.

## 1.67 WN25-AU-000100 Windows Server 2025 must be configured to audit Account Management - Security Group Management successes. (Automated)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Advanced Audit
Policy Configuration >> System Audit Policies >> Account Management >> Audit
Security Group Management with "Success"
selected.

## 1.68 WN25-AU-000110 Windows Server 2025 must be configured to audit Account Management - User Account Management successes. (Automated)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Advanced Audit
Policy Configuration >> System Audit Policies >> Account Management >> Audit User
Account Management with "Success"
selected.

## 1.69 WN25-AU-000120 Windows Server 2025 must be configured to audit Account Management - User Account Management failures. (Automated)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Advanced Audit
Policy Configuration >> System Audit Policies >> Account Management >> Audit User
Account Management with "Failure"
selected.

## 1.70 WN25-AU-000130 Windows Server 2025 must be configured to audit Detailed Tracking - Plug and Play Events successes. (Automated)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Advanced Audit Policy
Configuration >> System Audit Policies >> Detailed Tracking >> Audit PNP Activity
with "Success"
selected.

## 1.71 WN25-AU-000140 Windows Server 2025 must be configured to audit Detailed Tracking - Process Creation successes. (Automated)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Advanced Audit
Policy Configuration >> System Audit Policies >> Detailed Tracking >> Audit Process
Creation with "Success"
selected.

## 1.72 WN25-AU-000150 Windows Server 2025 must be configured to audit Logon/Logoff - Account Lockout successes. (Automated)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Advanced Audit
Policy Configuration >> System Audit Policies >> Logon/Logoff >> Audit Account
Lockout with "Success"
selected.

## 1.73 WN25-AU-000160 Windows Server 2025 must be configured to audit Logon/Logoff - Account Lockout failures. (Automated)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Advanced Audit
Policy Configuration >> System Audit Policies >> Logon/Logoff >> Audit Account
Lockout with "Failure"
selected.

## 1.74 WN25-AU-000170 Windows Server 2025 must be configured to audit Logon/Logoff - Group Membership successes. (Automated)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Advanced Audit Policy
Configuration >> System Audit Policies >> Logon/Logoff >> Audit Group Membership
with "Success"
selected.

## 1.75 WN25-AU-000180 Windows Server 2025 must be configured to audit logoff successes. (Automated)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Advanced Audit
Policy Configuration >> System Audit Policies >> Logon/Logoff >> Audit Logoff with
"Success"
selected.

## 1.76 WN25-AU-000190 Windows Server 2025 must be configured to audit logon successes. (Automated)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Advanced Audit
Policy Configuration >> System Audit Policies >> Logon/Logoff >> Audit Logon with
"Success"
selected.

## 1.77 WN25-AU-000200 Windows Server 2025 must be configured to audit logon failures. (Automated)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Advanced Audit
Policy Configuration >> System Audit Policies >> Logon/Logoff >> Audit Logon with
"Failure"
selected.

## 1.78 WN25-AU-000210 Windows Server 2025 must be configured to audit Logon/Logoff - Special Logon successes. (Automated)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Advanced Audit
Policy Configuration >> System Audit Policies >> Logon/Logoff >> Audit Special
Logon with "Success"
selected.

## 1.79 WN25-AU-000220 Windows Server 2025 must be configured to audit Object Access - Other Object Access Events successes. (Automated)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Advanced Audit
Policy Configuration >> System Audit Policies >> Object Access >> Audit Other
Object Access Events with "Success"
selected.

## 1.80 WN25-AU-000230 Windows Server 2025 must be configured to audit Object Access - Other Object Access Events failures. (Automated)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Advanced Audit
Policy Configuration >> System Audit Policies >> Object Access >> Audit Other
Object Access Events with "Failure"
selected.

## 1.81 WN25-AU-000240 Windows Server 2025 must be configured to audit Object Access - Removable Storage successes. (Automated)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Advanced Audit
Policy Configuration >> System Audit Policies >> Object Access >> Audit Removable
Storage with "Success"
selected.

## 1.82 WN25-AU-000250 Windows Server 2025 must be configured to audit Object Access - Removable Storage failures. (Automated)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Advanced Audit
Policy Configuration >> System Audit Policies >> Object Access >> Audit Removable
Storage with "Failure"
selected.

## 1.83 WN25-AU-000260 Windows Server 2025 must be configured to audit Policy Change - Audit Policy Change successes. (Manual)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Advanced Audit
Policy Configuration >> System Audit Policies >> Policy Change >> Audit Audit
Policy Change with "Success"
selected.

## 1.84 WN25-AU-000270 Windows Server 2025 must be configured to audit Policy Change - Audit Policy Change failures. (Automated)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Advanced Audit
Policy Configuration >> System Audit Policies >> Policy Change >> Audit Audit
Policy Change with "Failure"
selected.

## 1.85 WN25-AU-000280 Windows Server 2025 must be configured to audit Policy Change - Authentication Policy Change successes. (Automated)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Advanced Audit
Policy Configuration >> System Audit Policies >> Policy Change >> Audit
Authentication Policy Change with "Success"
selected.

## 1.86 WN25-AU-000281 Windows Server 2025 must be configured to audit Policy Change - Authorization Policy Change successes. (Automated)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Advanced Audit
Policy Configuration >> System Audit Policies >> Policy Change >> Audit
Authorization Policy Change with "Success"
selected.

## 1.87 WN25-AU-000300 Windows Server 2025 must be configured to audit Privilege Use - Sensitive Privilege Use successes. (Automated)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Advanced Audit
Policy Configuration >> System Audit Policies >> Privilege Use >> Audit Sensitive
Privilege Use with "Success"
selected.

## 1.88 WN25-AU-000310 Windows Server 2025 must be configured to audit Privilege Use - Sensitive Privilege Use failures. (Automated)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Advanced Audit
Policy Configuration >> System Audit Policies >> Privilege Use >> Audit Sensitive
Privilege Use with "Failure"
selected.

## 1.89 WN25-AU-000320 Windows Server 2025 must be configured to audit System - IPsec Driver successes. (Automated)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Advanced Audit
Policy Configuration >> System Audit Policies >> System >> Audit IPsec Driver with
"Success"
selected.

## 1.90 WN25-AU-000330 Windows Server 2025 must be configured to audit System - IPsec Driver failures. (Automated)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Advanced Audit
Policy Configuration >> System Audit Policies >> System >> Audit IPsec Driver with
"Failure"
selected.

## 1.91 WN25-AU-000340 Windows Server 2025 must be configured to audit System - Other System Events successes. (Automated)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Advanced Audit
Policy Configuration >> System Audit Policies >> System >> Audit Other System
Events with "Success"
selected.

## 1.92 WN25-AU-000350 Windows Server 2025 must be configured to audit System - Other System Events failures. (Automated)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Advanced Audit
Policy Configuration >> System Audit Policies >> System >> Audit Other System
Events with "Failure"
selected.

## 1.93 WN25-AU-000360 Windows Server 2025 must be configured to audit System - Security State Change successes. (Automated)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Advanced Audit
Policy Configuration >> System Audit Policies >> System >> Audit Security State
Change with "Success"
selected.

## 1.94 WN25-AU-000370 Windows Server 2025 must be configured to audit System - Security System Extension successes. (Automated)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Advanced Audit
Policy Configuration >> System Audit Policies >> System >> Audit Security System
Extension with "Success"
selected.

## 1.95 WN25-AU-000380 Windows Server 2025 must be configured to audit System - System Integrity successes. (Automated)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Advanced Audit
Policy Configuration >> System Audit Policies >> System >> Audit System Integrity
with "Success"
selected.

## 1.96 WN25-AU-000390 Windows Server 2025 must be configured to audit System - System Integrity failures. (Automated)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Advanced Audit
Policy Configuration >> System Audit Policies >> System >> Audit System Integrity
with "Failure"
selected.

## 1.97 WN25-AU-000583 Windows Server 2025 must be configured to audit handle manipulation failures. (Automated)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Advanced Audit
Policy Configuration >> System Audit Policies >> Object Access >> "Audit Handle
Manipulation"
with "Failure" selected.

## 1.98 WN25-AU-000585 Windows Server 2025 must be configured to audit registry failures. (Automated)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Advanced Audit
Policy Configuration >> System Audit Policies >> Object Access >> "Audit Registry"
with "Failure" selected.

## 1.99 WN25-AU-000586 Windows Server 2025 must be configured to audit registry successes. (Automated)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Advanced Audit
Policy Configuration >> System Audit Policies >> Object Access >> "Audit Registry"
with "Success" selected.

## 1.100 WN25-AU-000587 Windows Server 2025 must be configured to audit sensitive privilege use successes. (Manual)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Advanced Audit
Policy Configuration >> System Audit Policies >> Privilege Use >> Audit Sensitive
Privilege Use with "Success"
selected.

## 1.101 WN25-AU-000588 Windows Server 2025 must be configured to audit sensitive privilege use failures. (Manual)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Advanced Audit
Policy Configuration >> System Audit Policies >> Privilege Use >> Audit Sensitive
Privilege Use with "Failure"
selected.

## 1.102 WN25-CC-000010 Windows Server 2025 must prevent the display of slide shows on the lock screen. (Automated)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Administrative Templates >> Control Panel >>
Personalization >> Prevent enabling lock screen slide show to "Enabled"
.

## 1.103 WN25-CC-000030 Windows Server 2025 Internet Protocol version 6 (IPv6) source routing must be configured to the highest protection level to prevent IP source routing. (Automated)

Level: DC CAT III MS CAT III

Configure the policy value for
Computer Configuration >> Administrative Templates >> MSS (Legacy) >> MSS:
(DisableIPSourceRouting IPv6) IP source routing protection level (protects against
packet spoofing) to "Enabled"
with "Highest protection, source routing is completely disabled" selected.
This policy setting requires the installation of the MSS-Legacy custom templates
included with the STIG package. "MSS-Legacy.admx" and "MSS-Legacy.adml" must be
copied to the \Windows\PolicyDefinitions and \Windows\PolicyDefinitions\en-US
directories respectively.

## 1.104 WN25-CC-000040 Windows Server 2025 source routing must be configured to the highest protection level to prevent Internet Protocol (IP) source routing. (Automated)

Level: DC CAT III MS CAT III

Configure the policy value for
Computer Configuration >> Administrative Templates >> MSS (Legacy) >> MSS:
(DisableIPSourceRouting) IP source routing protection level (protects against
packet spoofing) to "Enabled"
with "Highest protection, source routing is completely disabled" selected.
This policy setting requires the installation of the MSS-Legacy custom templates
included with the STIG package. "MSS-Legacy.admx" and "MSS-Legacy.adml" must be
copied to the \Windows\PolicyDefinitions and \Windows\PolicyDefinitions\en-US
directories respectively.

## 1.105 WN25-CC-000050 Windows Server 2025 must be configured to prevent Internet Control Message Protocol (ICMP) redirects from overriding Open Shortest Path First (OSPF)-generated routes. (Automated)

Level: DC CAT III MS CAT III

Configure the policy value for
Computer Configuration >> Administrative Templates >> MSS (Legacy) >> MSS:
(EnableICMPRedirect) Allow ICMP redirects to override OSPF generated routes to
"Disabled"
.
This policy setting requires the installation of the MSS-Legacy custom templates
included with the STIG package. "MSS-Legacy.admx" and "MSS-Legacy.adml" must be
copied to the \Windows\PolicyDefinitions and \Windows\PolicyDefinitions\en-US
directories respectively.

## 1.106 WN25-CC-000060 Windows Server 2025 must be configured to ignore NetBIOS name release requests except from WINS servers. (Manual)

Level: DC CAT III MS CAT III

Configure the policy value for
Computer Configuration >> Administrative Templates >> MSS (Legacy) >> MSS:
(NoNameReleaseOnDemand) Allow the computer to ignore NetBIOS name release requests
except from WINS servers to "Enabled"
.
This policy setting requires the installation of the MSS-Legacy custom templates
included with the STIG package. "MSS-Legacy.admx" and "MSS-Legacy.adml" must be
copied to the \Windows\PolicyDefinitions and \Windows\PolicyDefinitions\en-US
directories respectively.

## 1.107 WN25-CC-000070 Windows Server 2025 insecure logons to an SMB server must be disabled. (Automated)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Administrative Templates >> Network >> Lanman
Workstation >> Enable insecure guest logons to "Disabled"
.

## 1.108 WN25-CC-000080 Windows Server 2025 hardened Universal Naming Convention (UNC) paths must be defined to require mutual authentication and integrity for at least the \\SYSVOL and \\NETLOGON shares. (Automated)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Administrative Templates >> Network >> Network
Provider >> Hardened UNC Paths" to "
Enabled" with at least the following configured in "Hardened UNC Paths" (click "Show"
to display):
Value Name: \*\SYSVOL Value: RequireMutualAuthentication=1, RequireIntegrity=1
Value Name: \*\NETLOGON Value: RequireMutualAuthentication=1, RequireIntegrity=1

## 1.109 WN25-CC-000090 Windows Server 2025 command line data must be included in process creation events. (Automated)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Administrative Templates >> System >> Audit Process
Creation >> Include command line in process creation events to "Enabled"
.

## 1.110 WN25-CC-000100 Windows Server 2025 must be configured to enable Remote host allows delegation of nonexportable credentials. (Automated)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Administrative Templates >> System >> Credentials
Delegation >> Remote host allows delegation of nonexportable credentials to
"Enabled"
.

## 1.111 WN25-CC-000110 Windows Server 2025 virtualization-based security must be enabled with the platform security level configured to Secure Boot or Secure Boot with DMA Protection. (Automated)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Administrative Templates >> System >> Device Guard >>
Turn On Virtualization Based Security to "Enabled"
with Platform Security Level set to "Secure Boot" or "Secure Boot and DMA Protection"
selected.
A Microsoft TechNet article on Credential Guard, including system requirement details,
can be found at the following link: https://technet.microsoft.com/itpro/windows/keep-
secure/credential-guard

## 1.112 WN25-CC-000130 Windows Server 2025 Early Launch Antimalware, Boot-Start Driver Initialization Policy must prevent boot drivers identified as bad. (Automated)

Level: DC CAT II MS CAT II

The default behavior is for Early Launch Antimalware - Boot-Start Driver Initialization
policy to enforce "Good, unknown and bad but critical" (preventing "bad").
To correct this, or if a more secure setting is desired, configure the policy value for
Computer Configuration >> Administrative Templates >> System >> Early Launch
Antimalware >> Boot-Start Driver Initialization Policy to "Not Configured"
or "Enabled" with any option other than "All" selected.

## 1.113 WN25-CC-000140 Windows Server 2025 group policy objects must be reprocessed even if they have not changed. (Automated)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Administrative Templates >> System >> Group Policy >>
Configure registry policy processing to "Enabled"
with the option "Process even if the Group Policy objects have not changed" selected.

## 1.114 WN25-CC-000150 Windows Server 2025 downloading print driver packages over HTTP must be turned off. (Automated)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Administrative Templates >> System >> Internet
Communication Management >> Internet Communication settings >> Turn off downloading
of print drivers over HTTP to "Enabled"
.

## 1.115 WN25-CC-000160 Windows Server 2025 printing over HTTP must be turned off. (Automated)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Administrative Templates >> System >> Internet
Communication Management >> Internet Communication settings >> Turn off printing
over HTTP to "Enabled"
.

## 1.116 WN25-CC-000170 Windows Server 2025 network selection user interface (UI) must not be displayed on the logon screen. (Automated)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Administrative Templates >> System >> Logon >> Do not
display network selection UI to "Enabled"
.

## 1.117 WN25-CC-000180 Windows Server 2025 users must be prompted to authenticate when the system wakes from sleep (on battery). (Automated)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Administrative Templates >> System >> Power Management >>
Sleep Settings >> Require a password when a computer wakes (on battery) to
"Enabled"
.

## 1.118 WN25-CC-000190 Windows Server 2025 users must be prompted to authenticate when the system wakes from sleep (plugged in). (Automated)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Administrative Templates >> System >> Power Management >>
Sleep Settings >> Require a password when a computer wakes (plugged in) to
"Enabled"
.

## 1.119 WN25-CC-000200 Windows Server 2025 Application Compatibility Program Inventory must be prevented from collecting data and sending the information to Microsoft. (Automated)

Level: DC CAT III MS CAT III

Configure the policy value for
Computer Configuration >> Administrative Templates >> Windows Components >>
Application Compatibility >> Turn off Inventory Collector to "Enabled"
.

## 1.120 WN25-CC-000210 Windows Server 2025 AutoPlay must be turned off for nonvolume devices. (Automated)

Level: DC CAT I MS CAT I

Configure the policy value for
Computer Configuration >> Administrative Templates >> Windows Components >>
AutoPlay Policies >> Disallow Autoplay for nonvolume devices to "Enabled"
.

## 1.121 WN25-CC-000220 Windows Server 2025 default AutoRun behavior must be configured to prevent AutoRun commands. (Automated)

Level: DC CAT I MS CAT I

Configure the policy value for
Computer Configuration >> Administrative Templates >> Windows Components >>
AutoPlay Policies >> Set the default behavior for AutoRun to "Enabled"
with "Do not execute any autorun commands" selected.

## 1.122 WN25-CC-000230 Windows Server 2025 AutoPlay must be disabled for all drives. (Automated)

Level: DC CAT I MS CAT I

Configure the policy value for
Computer Configuration >> Administrative Templates >> Windows Components >>
AutoPlay Policies >> Turn off AutoPlay to "Enabled"
with "All Drives" selected.

## 1.123 WN25-CC-000240 Windows Server 2025 administrator accounts must not be enumerated during elevation. (Automated)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Administrative Templates >> Windows Components >>
Credential User Interface >> Enumerate administrator accounts on elevation to
"Disabled"
.

## 1.124 WN25-CC-000250 Windows Server 2025 Telemetry must be configured to limit diagnostic data sent to Microsoft. (Automated)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Administrative Templates >> Windows Components >> Data
Collection and Preview Build >> Allow Diagnostic Data to "Enabled"
with "Send required diagnostic data" selected or "Diagnostic data off (not
recommended)".

## 1.125 WN25-CC-000260 Windows Server 2025 Windows Update must not obtain updates from other PCs on the internet. (Automated)

Level: DC CAT III MS CAT III

Configure the policy value for
Computer Configuration >> Administrative Templates >> Windows Components >>
Delivery Optimization >> Download Mode to "Enabled"
with any option except "Internet" selected.
Acceptable selections include:
Bypass (100) Group (2) HTTP only (0) LAN (1) Simple (99)

## 1.126 WN25-CC-000270 Windows Server 2025 Application event log size must be configured to 32768 KB or greater. (Automated)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Administrative Templates >> Windows Components >> Event
Log Service >> Application >> Specify the maximum log file size (KB) to "Enabled"
with a "Maximum Log Size (KB)" of "32768" or greater.

## 1.127 WN25-CC-000280 Windows Server 2025 Security event log size must be configured to a value that holds at least one week of audit records. (Automated)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Administrative Templates >> Windows Components >> Event
Log Service >> Security >> Specify the maximum log file size (KB) to "Enabled"
with a "Maximum Log Size (KB)" of a value that will contain one week of audit records
or greater.
Note: The registry entry value in the Check is an example; the value must equal at least
one week's worth of records in the environment.

## 1.128 WN25-CC-000290 Windows Server 2025 System event log size must be configured to 32768 KB or greater. (Automated)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Administrative Templates >> Windows Components >> Event
Log Service >> System >> Specify the maximum log file size (KB) to "Enabled"
with a "Maximum Log Size (KB)" of "32768" or greater.

## 1.129 WN25-CC-000300 Windows Server 2025 Microsoft Defender antivirus SmartScreen must be enabled. (Automated)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Administrative Templates >> Windows Components >> File
Explorer >> Configure Windows Defender SmartScreen to "Enabled"
with either option "Warn" or "Warn and prevent bypass" selected.
Windows Server 2025 includes duplicate policies for this setting. It can also be
configured under
Computer Configuration >> Administrative Templates >> Windows Components >> Windows
Defender SmartScreen >> Explorer.

## 1.130 WN25-CC-000310 Windows Server 2025 Explorer Data Execution Prevention must be enabled. (Automated)

Level: DC CAT II MS CAT II

The default behavior is for data execution prevention to be turned on for File Explorer.
To correct this, configure the policy value for
Computer Configuration >> Administrative Templates >> Windows Components >> File
Explorer >> Turn off Data Execution Prevention for Explorer to "Not Configured"
or "Disabled".

## 1.131 WN25-CC-000320 Windows Server 2025 Turning off File Explorer heap termination on corruption must be disabled. (Automated)

Level: DC CAT III MS CAT III

The default behavior is for File Explorer heap termination on corruption to be disabled.
To correct this, configure the policy value for
Computer Configuration >> Administrative Templates >> Windows Components >> File
Explorer >> Turn off heap termination on corruption to "Not Configured"
or "Disabled".

## 1.132 WN25-CC-000330 Windows Server 2025 File Explorer shell protocol must run in protected mode. (Automated)

Level: DC CAT II MS CAT II

The default behavior is for shell protected mode to be turned on for File Explorer.
To correct this, configure the policy value for
Computer Configuration >> Administrative Templates >> Windows Components >> File
Explorer >> Turn off shell protocol protected mode to "Not Configured"
or "Disabled".

## 1.133 WN25-CC-000340 Windows Server 2025 must not save passwords in the Remote Desktop Client. (Automated)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Administrative Templates >> Windows Components >> Remote
Desktop Services >> Remote Desktop Connection Client >> Do not allow passwords to
be saved to "Enabled"
.

## 1.134 WN25-CC-000350 Windows Server 2025 Remote Desktop Services must prevent drive redirection. (Automated)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Administrative Templates >> Windows Components >> Remote
Desktop Services >> Remote Desktop Session Host >> Device and Resource
Redirection >> Do not allow drive redirection to "Enabled"
.

## 1.135 WN25-CC-000360 Windows Server 2025 Remote Desktop Services must always prompt a client for passwords upon connection. (Automated)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Administrative Templates >> Windows Components >> Remote
Desktop Services >> Remote Desktop Session Host >> Security >> Always prompt for
password upon connection to "Enabled"
.

## 1.136 WN25-CC-000370 Windows Server 2025 Remote Desktop Services must require secure Remote Procedure Call (RPC) communications. (Automated)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Administrative Templates >> Windows Components >> Remote
Desktop Services >> Remote Desktop Session Host >> Security >> Require secure RPC
communication to "Enabled"
.

## 1.137 WN25-CC-000380 Windows Server 2025 Remote Desktop Services must be configured with the client connection encryption set to High Level. (Automated)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Administrative Templates >> Windows Components >> Remote
Desktop Services >> Remote Desktop Session Host >> Security >> Set client
connection encryption level to "Enabled"
with "High Level" selected.

## 1.138 WN25-CC-000390 Windows Server 2025 must prevent attachments from being downloaded from RSS feeds. (Automated)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Administrative Templates >> Windows Components >> RSS
Feeds >> Prevent downloading of enclosures to "Enabled"
.

## 1.139 WN25-CC-000400 Windows Server 2025 must disable Basic authentication for RSS feeds over HTTP. (Automated)

Level: DC CAT II MS CAT II

The default behavior is for the Windows RSS platform to not use Basic authentication
over HTTP connections.
To correct this, configure the policy value for
Computer Configuration >> Administrative Templates >> Windows Components >> RSS
Feeds >> Turn on Basic feed authentication over HTTP to "Not Configured"
or "Disabled".

## 1.140 WN25-CC-000410 Windows Server 2025 must prevent Indexing of encrypted files. (Automated)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Administrative Templates >> Windows Components >>
Search >> Allow indexing of encrypted files to "Disabled"
.

## 1.141 WN25-CC-000420 Windows Server 2025 must prevent users from changing installation options. (Automated)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Administrative Templates >> Windows Components >> Windows
Installer >> Allow user control over installs to "Disabled"
.

## 1.142 WN25-CC-000430 Windows Server 2025 must disable the Windows Installer Always install with elevated privileges option. (Automated)

Level: DC CAT I MS CAT I

Configure the policy value for
Computer Configuration >> Administrative Templates >> Windows Components >> Windows
Installer >> Always install with elevated privileges to "Disabled"
.

## 1.143 WN25-CC-000440 Windows Server 2025 users must be notified if a web-based program attempts to install software. (Automated)

Level: DC CAT II MS CAT II

The default behavior is for Internet Explorer to warn users and select whether to allow
or refuse installation when a web-based program attempts to install software on the
system.
To correct this, configure the policy value for
Computer Configuration >> Administrative Templates >> Windows Components >> Windows
Installer >> Prevent Internet Explorer security prompt for Windows Installer
scripts to "Not Configured"
or "Disabled".

## 1.144 WN25-CC-000450 Windows Server 2025 must disable automatically signing in the last interactive user after a system-initiated restart. (Automated)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Administrative Templates >> Windows Components >> Windows
Logon Options >> Sign-in and lock last interactive user automatically after a
restart to "Disabled"
.

## 1.145 WN25-CC-000460 Windows Server 2025 PowerShell script block logging must be enabled. (Automated)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Administrative Templates >> Windows Components >> Windows
PowerShell >> Turn on PowerShell Script Block Logging to "Enabled"
.

## 1.146 WN25-CC-000470 Windows Server 2025 Windows Remote Management (WinRM) client must not use Basic authentication. (Automated)

Level: DC CAT I MS CAT I

Configure the policy value for
Computer Configuration >> Administrative Templates >> Windows Components >> Windows
Remote Management (WinRM) >> WinRM Client >> Allow Basic authentication to
"Disabled"
.

## 1.147 WN25-CC-000480 Windows Server 2025 Windows Remote Management (WinRM) client must not allow unencrypted traffic. (Automated)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Administrative Templates >> Windows Components >> Windows
Remote Management (WinRM) >> WinRM Client >> Allow unencrypted traffic to
"Disabled"
.

## 1.148 WN25-CC-000490 Windows Server 2025 Windows Remote Management (WinRM) client must not use Digest authentication. (Automated)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Administrative Templates >> Windows Components >> Windows
Remote Management (WinRM) >> WinRM Client >> Disallow Digest authentication to
"Enabled"
.

## 1.149 WN25-CC-000500 Windows Server 2025 Windows Remote Management (WinRM) service must not use Basic authentication. (Automated)

Level: DC CAT I MS CAT I

Configure the policy value for
Computer Configuration >> Administrative Templates >> Windows Components >> Windows
Remote Management (WinRM) >> WinRM Service >> Allow Basic authentication to
"Disabled"
.

## 1.150 WN25-CC-000510 Windows Server 2025 Windows Remote Management (WinRM) service must not allow unencrypted traffic. (Automated)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Administrative Templates >> Windows Components >> Windows
Remote Management (WinRM) >> WinRM Service >> Allow unencrypted traffic to
"Disabled"
.

## 1.151 WN25-CC-000520 Windows Server 2025 Windows Remote Management (WinRM) service must not store RunAs credentials. (Automated)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Administrative Templates >> Windows Components >> Windows
Remote Management (WinRM) >> WinRM Service >> Disallow WinRM from storing RunAs
credentials to "Enabled"
.

## 1.152 WN25-CC-000530 Windows Server 2025 must have PowerShell Transcription enabled. (Automated)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Administrative Templates >> Windows Components >> Windows
PowerShell >> "Turn on PowerShell Transcription"
to "Enabled".
Specify the Transcript output directory to point to a Central Log Server or another
secure location to prevent user access.

## 1.153 WN25-DC-000010 Windows Server 2025 must only allow administrators responsible for the domain controller to have Administrator rights on the system. (Manual)

Level: DC CAT I

Configure the Administrators group to include only administrator groups or accounts that
are responsible for the system.
Remove any standard user accounts.

## 1.154 WN25-DC-000020 Windows Server 2025 Kerberos user logon restrictions must be enforced. (Manual)

Level: DC CAT II

Configure the policy value in the Default Domain Policy for
Computer Configuration >> Policies >> Windows Settings >> Security Settings >>
Account Policies >> Kerberos Policy >> Enforce user logon restrictions to "Enabled"
.

## 1.155 WN25-DC-000030 Windows Server 2025 Kerberos service ticket maximum lifetime must be limited to 600 minutes or less. (Manual)

Level: DC CAT II

Configure the policy value in the Default Domain Policy for
Computer Configuration >> Policies >> Windows Settings >> Security Settings >>
Account Policies >> Kerberos Policy >> Maximum lifetime for service ticket to a
maximum of "600"
minutes, but not "0", which equates to "Ticket doesn't expire".

## 1.156 WN25-DC-000040 Windows Server 2025 Kerberos user ticket lifetime must be limited to 10 hours or less. (Manual)

Level: DC CAT II

Configure the policy value in the Default Domain Policy for
Computer Configuration >> Policies >> Windows Settings >> Security Settings >>
Account Policies >> Kerberos Policy >> Maximum lifetime for user ticket to a
maximum of "10"
hours but not "0", which equates to "Ticket doesn't expire".

## 1.157 WN25-DC-000050 Windows Server 2025 Kerberos policy user ticket renewal maximum lifetime must be limited to seven days or less. (Manual)

Level: DC CAT II

Configure the policy value in the Default Domain Policy for
Computer Configuration >> Policies >> Windows Settings >> Security Settings >>
Account Policies >> Kerberos Policy >> Maximum lifetime for user ticket renewal to
a maximum of "7"
days or less.

## 1.158 WN25-DC-000060 Windows Server 2025 computer clock synchronization tolerance must be limited to five minutes or less. (Manual)

Level: DC CAT II

Configure the policy value in the Default Domain Policy for
Computer Configuration >> Windows Settings >> Security Settings >> Account
Policies >> Kerberos Policy >> Maximum tolerance for computer clock synchronization
to a maximum of "5"
minutes or less.

## 1.159 WN25-DC-000070 Windows Server 2025 permissions on the Active Directory data files must only allow system administrators (SAs) access. (Manual)

Level: DC CAT I

Maintain the permissions on NTDS database and log files as follows:
NT AUTHORITY\SYSTEM:(I)(F) BUILTIN\Administrators:(I)(F)
(I) - permission inherited from parent container (F) - full access

## 1.160 WN25-DC-000080 Windows Server 2025 Active Directory SYSVOL directory must have the proper access control permissions. (Manual)

Level: DC CAT I

Maintain the permissions on the SYSVOL directory. Do not allow greater than "Read &
execute" permissions for standard user accounts or groups. The defaults below meet
this requirement:
C:\Windows\SYSVOL Type - "Allow" for all Inherited from - "None" for all
Principal - Access - Applies to
Authenticated Users - Read & execute - This folder, subfolder, and files Server
Operators - Read & execute- This folder, subfolder, and files Administrators - Special -
This folder only (Special = Basic Permissions: all selected except Full control)
CREATOR OWNER - Full control - Subfolders and files only Administrators - Full
control - Subfolders and files only SYSTEM - Full control - This folder, subfolders, and
files

## 1.161 WN25-DC-000090 Windows Server 2025 Active Directory (AD) Group Policy Objects (GPOs) must have proper access control permissions. (Manual)

Level: DC CAT I

Maintain the permissions on GPOs to not allow greater than "Read" and "Apply group
policy" for standard user accounts or groups. The default permissions below meet this
requirement:
Authenticated Users - Read, Apply group policy, Special permissions
The special permissions for Authenticated Users are for Read-type Properties.
CREATOR OWNER - Special permissions SYSTEM - Read, Write, Create all child
objects, Delete all child objects, Special permissions Domain Admins - Read, Write,
Create all child objects, Delete all child objects, Special permissions Enterprise Admins
- Read, Write, Create all child objects, Delete all child objects, Special permissions
ENTERPRISE DOMAIN CONTROLLERS - Read, Special permissions
Document any other access permissions that allow the objects to be updated with the
ISSO.
The Domain Admins and Enterprise Admins will not have the "Delete all child objects"
permission on the two default Group Policy objects: Default Domain Policy and Default
Domain Controllers Policy. They will have this permission on created GPOs.

## 1.162 WN25-DC-000100 Windows Server 2025 Active Directory Domain Controllers Organizational Unit (OU) object must have the proper access control permissions. (Manual)

Level: DC CAT I

Limit the permissions on the Domain Controllers OU to restrict changes to System,
Domain Admins, Enterprise Admins, and Administrators.
The default permissions listed below satisfy this requirement.
Domains supporting Microsoft Exchange will have additional Exchange-related
permissions on the Domain Controllers OU. These may include some change-related
permissions.
CREATOR OWNER - Special permissions
SELF - Special permissions
Authenticated Users - Read, Special permissions
The special permissions for Authenticated Users are Read types.
SYSTEM - Full Control
Domain Admins - Read, Write, Create all child objects, Generate resultant set of policy
(logging), Generate resultant set of policy (planning), Special permissions
Enterprise Admins - Full Control
Key Admins - Special permissions
Enterprise Key Admins - Special permissions
Administrators - Read, Write, Create all child objects, Generate resultant set of policy
(logging), Generate resultant set of policy (planning), Special permissions
Pre-Windows 2000 Compatible Access - Special permissions
The special permissions for Pre-Windows 2000 Compatible Access are Read types.
ENTERPRISE DOMAIN CONTROLLERS - Read, Special permissions

## 1.163 WN25-DC-000110 Windows Server 2025 organization created Active Directory Organizational Unit (OU) objects must have proper access control permissions. (Manual)

Level: DC CAT I

Maintain the Allow type permissions on domain-defined OUs to be at least as restrictive
as the defaults below.
Document any additional permissions above Read with the ISSO if an approved
distributed administration model (help desk or other user support staff) is implemented.
CREATOR OWNER - Special permissions
Self - Special permissions
Authenticated Users - Read, Special permissions
The special permissions for Authenticated Users are Read type.
SYSTEM - Full Control
Domain Admins - Full Control
Enterprise Admins - Full Control
Key Admins - Special permissions
Enterprise Key Admins - Special permissions
Administrators - Read, Write, Create all child objects, Generate resultant set of policy
(logging), Generate resultant set of policy (planning), Special permissions
Pre-Windows 2000 Compatible Access - Special permissions
The special permissions for Pre-Windows 2000 Compatible Access are for Read types.
ENTERPRISE DOMAIN CONTROLLERS - Read, Special permissions

## 1.164 WN25-DC-000120 Windows Server 2025 data files owned by users must be on a different logical partition from the directory server data files. (Manual)

Level: DC CAT II

Move shares used to store files owned by users to a different logical partition than the
directory server data files.

## 1.165 WN25-DC-000130 Windows Server 2025 domain controllers must run on a machine dedicated to that function. (Manual)

Level: DC CAT II

Remove additional roles or applications such as web, database, and email from the
domain controller.

## 1.166 WN25-DC-000140 Windows Server 2025 must use separate, NSA-approved (Type 1) cryptography to protect the directory data in transit for directory service implementations at a classified confidentiality level when ... (Manual)

Level: DC CAT II

Configure NSA-approved (Type 1) cryptography to protect the directory data in transit
for directory service implementations at a classified confidentiality level that transfer
replication data through a network cleared to a lower level than the data.

## 1.167 WN25-DC-000150 Windows Server 2025 directory data (outside the root DSE) of a nonpublic directory must be configured to prevent anonymous access. (Manual)

Level: DC CAT I

Configure directory data (outside the root DSE) of a nonpublic directory to prevent
anonymous access.
For AD, there are multiple configuration items that could enable anonymous access.
Changing the access permissions on the domain naming context object (from the
secure defaults) could enable anonymous access. If the check procedures indicate this
is the cause, the process that was used to change the permissions must be reversed.
This could have been through the Windows Support Tools ADSI Edit console
(adsiedit.msc).
The dsHeuristics option is used. This is addressed in the check for AD.0230 in the AD
Forest STIG.

## 1.168 WN25-DC-000160 Windows Server 2025 directory service must be configured to terminate LDAP-based network connections to the directory server after five minutes of inactivity. (Manual)

Level: DC CAT III

Configure the directory service to terminate LDAP-based network connections to the
directory server after 5 minutes of inactivity.
Open an elevated command prompt (run as administrator).
Enter
"ntdsutil".
At the "ntdsutil:" prompt, enter "LDAP policies".
At the "ldap policy:" prompt, enter "connections".
At the "server connections:" prompt, enter "connect to server [host-name]" (where [host-
name] is the computer name of the domain controller).
At the "server connections:" prompt, enter "q".
At the "ldap policy:" prompt, enter "Set MaxConnIdleTime to 300".
Enter
"Commit Changes" to save.
Enter
"Show values" to verify changes.
Enter
"q" at the "ldap policy:" and "ntdsutil:" prompts to exit.

## 1.169 WN25-DC-000170 Windows Server 2025 Active Directory Group Policy Objects (GPOs) must be configured with proper audit settings. (Manual)

Level: DC CAT II

Configure the audit settings for GPOs to include the following:
This can be done at the Policy level in AD to apply to all group policies.
Open "Active Directory Users and Computers" (available from various menus or run
"dsa.msc").
Select "Advanced Features" from the "View" menu.
Navigate to [Domain] >> System >> Policies in the left panel.
Right-click "Policies", and then select "Properties".
Select the "Security" tab.
Select "Advanced".
Select the "Auditing" tab.
Type - Fail Principal - Everyone Access - Full Control Applies to - This object and all
descendant objects or Descendant groupPolicyContainer objects
The three Success types listed below are defaults inherited from the Parent Object.
Where Special is listed in the summary screens for Access, detailed Permissions are
provided for reference.
Type - Success Principal - Everyone Access - Special (Permissions: Write all
properties, Modify permissions; Properties: all "Write" type selected) Inherited from -
Parent Object Applies to - Descendant groupPolicyContainer objects
Two instances with the following summary information will be listed:
Type - Success Principal - Everyone Access - blank (Permissions: none selected;
Properties: one instance - Write gPLink, one instance - Write gPOptions) Inherited from
- Parent Object Applies to - Descendant Organization Unit Objects

## 1.170 WN25-DC-000180 Windows Server 2025 Active Directory (AD) Domain object must be configured with proper audit settings. (Manual)

Level: DC CAT II

Open "Active Directory Users and Computers" (available from various menus or run
"dsa.msc").
Select "Advanced Features" in the "View" menu.
Select the domain being reviewed in the left pane.
Right-click the domain name and select "Properties".
Select the "Security" tab.
Select "Advanced", and then select the "Auditing" tab.
Configure the audit settings for Domain object to include the following:
Type - Fail Principal - Everyone Access - Full Control Inherited from - None Applies to -
This object only
The success types listed below are defaults. Where Special is listed in the summary
screens for Access, detailed Permissions are provided for reference. Various Properties
selections may also exist by default.
Two instances with the following summary information will be listed:
Type - Success Principal - Everyone Access - (blank) Inherited from - None Applies to -
Special
Type - Success Principal - Domain Users Access - All extended rights Inherited from -
None Applies to - This object only
Type - Success Principal - Administrators Access - All extended rights Inherited from -
None Applies to - This object only
Type - Success Principal - Everyone Access - Special Inherited from - None Applies to -
This object only (Access - Special = Permissions: Write all properties, Modify
permissions, Modify owner.)

## 1.171 WN25-DC-000190 Windows Server 2025 Active Directory (AD) Infrastructure object must be configured with proper audit settings. (Manual)

Level: DC CAT II

Open "Active Directory Users and Computers" (available from various menus or run
"dsa.msc").
Select "Advanced Features" in the "View" menu.
Select the domain being reviewed in the left pane.
Right-click the "Infrastructure" object in the right pane and select "Properties".
Select the "Security" tab.
Select "Advanced", and then select the "Auditing" tab.
Configure the audit settings for the Infrastructure object to include the following:
Type - Fail Principal - Everyone Access - Full Control Inherited from - None
The success types listed below are defaults. Where Special is listed in the summary
screens for Access, detailed Permissions are provided for reference. Various Properties
selections may also exist by default.
Type - Success Principal - Everyone Access - Special Inherited from - None (Access -
Special = Permissions: Write all properties, All extended rights, Change infrastructure
master)
Two instances with the following summary information will be listed:
Type - Success Principal - Everyone Access - (blank) Inherited from - (CN of domain)
Note: If only one success instance is listed (matching the values above), enter a second
(identical) audit entry for the object.

## 1.172 WN25-DC-000200 Windows Server 2025 Active Directory (AD) Domain Controllers Organizational Unit (OU) object must be configured with proper audit settings. (Manual)

Level: DC CAT II

Open "Active Directory Users and Computers" (available from various menus or run
"dsa.msc").
Select "Advanced Features" in the "View" menu.
Select the "Domain Controllers OU" under the domain being reviewed in the left pane.
Right-click the "Domain Controllers OU" object and select "Properties".
Select the "Security" tab.
Select "Advanced", and then select the "Auditing" tab.
Configure the audit settings for Domain Controllers OU object to include the following:
Type - Fail Principal - Everyone Access - Full Control Inherited from - None
The success types listed below are defaults. Where Special is listed in the summary
screens for Access, detailed Permissions are provided for reference. Various Properties
selections may also exist by default.
Type - Success Principal - Everyone Access - Special Inherited from - None Applies to -
This object only (Access - Special = Permissions: all create, delete and modify
permissions)
Type - Success Principal - Everyone Access - Write all properties Inherited from - None
Applies to - This object and all descendant objects
Two instances with the following summary information will be listed:
Type - Success Principal - Everyone Access - (blank) Inherited from - (CN of domain)
Applies to - Descendant Organizational Unit objects

## 1.173 WN25-DC-000210 Windows Server 2025 Active Directory (AD) AdminSDHolder object must be configured with proper audit settings. (Manual)

Level: DC CAT II

Open "Active Directory Users and Computers" (available from various menus or run
"dsa.msc").
Select "Advanced Features" in the "View" menu.
Select "System" under the domain being reviewed in the left pane.
Right-click the "AdminSDHolder" object in the right pane and select "Properties".
Select the "Security" tab.
Select "Advanced", and then select the "Auditing" tab.
Configure the audit settings for the AdminSDHolder object to include the following:
Type - Fail Principal - Everyone Access - Full Control Inherited from - None Applies to -
This object only
The success types listed below are defaults. Where Special is listed in the summary
screens for Access, detailed Permissions are provided for reference. Various Properties
selections may also exist by default.
Type - Success Principal - Everyone Access - Special Inherited from - None Applies to -
This object only (Access - Special = Write all properties, Modify permissions, Modify
owner)
Two instances with the following summary information will be listed:
Type - Success Principal - Everyone Access - (blank) Inherited from - (CN of domain)
Applies to - Descendant Organizational Unit objects
Note: If only one success instance is listed (matching the values above), enter a second
(identical) audit entry for the object.

## 1.174 WN25-DC-000220 Windows Server 2025 Active Directory (AD) RID Manager$ object must be configured with proper audit settings. (Manual)

Level: DC CAT II

Open "Active Directory Users and Computers" (available from various menus or run
"dsa.msc").
Select "Advanced Features" in the "View" menu.
Select "System" under the domain being reviewed in the left pane.
Right-click the "RID Manager$" object in the right pane and select "Properties".
Select the "Security" tab.
Select "Advanced", and then select the "Auditing" tab.
Configure the audit settings for RID Manager$ object to include the following:
Type - Fail Principal - Everyone Access - Full Control Inherited from - None
The success types listed below are defaults. Where Special is listed in the summary
screens for Access, detailed Permissions are provided for reference. Various Properties
selections may also exist by default.
Type - Success Principal - Everyone Access - Special Inherited from - None (Access -
Special = Write all properties, All extended rights, Change RID master)
Two instances with the following summary information will be listed:
Type - Success Principal - Everyone Access - (blank) Inherited from - (CN of domain)

## 1.175 WN25-DC-000230 Windows Server 2025 must be configured to audit Account Management - Computer Account Management successes. (Manual)

Level: DC CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Advanced Audit
Policy Configuration >> System Audit Policies >> Account Management >> Audit
Computer Account Management with Success selected.

## 1.176 WN25-DC-000240 Windows Server 2025 must be configured to audit DS Access - Directory Service Access successes. (Manual)

Level: DC CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Advanced Audit
Policy Configuration >> System Audit Policies >> DS Access >> Directory Service
Access with Success selected.

## 1.177 WN25-DC-000250 Windows Server 2025 must be configured to audit DS Access - Directory Service Access failures. (Manual)

Level: DC CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Advanced Audit
Policy Configuration >> System Audit Policies >> DS Access >> Directory Service
Access with "Failure"
selected.

## 1.178 WN25-DC-000260 Windows Server 2025 must be configured to audit DS Access - Directory Service Changes successes. (Manual)

Level: DC CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Advanced Audit
Policy Configuration >> System Audit Policies >> DS Access >> Directory Service
Changes with "Success"
selected.

## 1.179 WN25-DC-000270 Windows Server 2025 must be configured to audit DS Access - Directory Service Changes failures. (Manual)

Level: DC CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Advanced Audit
Policy Configuration >> System Audit Policies >> DS Access >> Directory Service
Changes with "Failure"
selected.

## 1.180 WN25-DC-000280 Windows Server 2025 domain controllers must have a PKI server certificate. (Manual)

Level: DC CAT II

Obtain a server certificate for the domain controller.

## 1.181 WN25-DC-000290 Windows Server 2025 domain Controller PKI certificates must be issued by the DoW PKI or an approved External Certificate Authority (ECA). (Manual)

Level: DC CAT I

Obtain a server certificate for the domain controller issued by the DoW PKI or an
approved ECA.

## 1.182 WN25-DC-000300 Windows Server 2025 PKI certificates associated with user accounts must be issued by a DoW PKI or an approved External Certificate Authority (ECA). (Manual)

Level: DC CAT I

Map user accounts to PKI certificates using the appropriate UPN for the network. Refer
to the PKE documentation for details.

## 1.183 WN25-DC-000310 Windows Server 2025 Active Directory (AD) user accounts, including administrators, must be configured to require the use of a common access card (CAC), Personal Identity Verification (PIV)-compliant ... (Manual)

Level: DC CAT II

Configure all user accounts, including administrator accounts, in AD to enable the
option "Smart card is required for interactive logon".
Run "Active Directory Users and Computers" (available from various menus or run
"dsa.msc").
Select the OU where the user accounts are located. (By default, this is the Users node;
however, accounts may be under other organization-defined OUs.)
Right-click the user account and select "Properties".
Select the "Account" tab.
Check "Smart card is required for interactive logon" in the "Account Options" area.

## 1.184 WN25-DC-000320 Windows Server 2025 domain controllers must require LDAP access signing. (Automated)

Level: DC CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> Security Options >> Domain controller: LDAP server signing requirements
Enforcement to "Not Configured"
or "Enabled".

## 1.185 WN25-DC-000330 Windows Server 2025 domain controllers must be configured to allow reset of machine account passwords. (Automated)

Level: DC CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> Security Options >> Domain controller: Refuse machine account password
changes to "Disabled"
.

## 1.186 WN25-DC-000340 The Windows Server 2025 "Access this computer from the network" user right must only be assigned to the Administrators, Authenticated Users, and Enterprise Domain Controllers groups on domain ... (Automated)

Level: DC CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> User Rights Assignment >> Access this computer from the network to
include only the following accounts or groups:
• Administrators.
• Authenticated Users.
• Enterprise Domain Controllers.

## 1.187 WN25-DC-000350 The Windows Server 2025 "Add workstations to domain" user right must only be assigned to the Administrators group on domain controllers. (Automated)

Level: DC CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> User Rights Assignment >> Add workstations to domain to include only
the following accounts or groups:
• Administrators.

## 1.188 WN25-DC-000360 The Windows Server 2025 "Allow log on through Remote Desktop Services" user right must only be assigned to the Administrators group on domain controllers. (Automated)

Level: DC CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> User Rights Assignment >> Allow log on through Remote Desktop Services
to include only the following accounts or groups:
• Administrators.

## 1.189 WN25-DC-000370 The Windows Server 2025 "Deny access to this computer from the network" user right on domain controllers must be configured to prevent unauthenticated access. (Automated)

Level: DC CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> User Rights Assignment >> Deny access to this computer from the network
to include the following:
• Guests Group.

## 1.190 WN25-DC-000380 The Windows Server 2025 "Deny log on as a batch job" user right on domain controllers must be configured to prevent unauthenticated access. (Automated)

Level: DC CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> User Rights Assignment >> Deny log on as a batch job to include the
following:
• Guests Group.

## 1.191 WN25-DC-000390 The Windows Server 2025 "Deny log on as a service" user right must be configured to include no accounts or groups (blank) on domain controllers. (Automated)

Level: DC CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> User Rights Assignment >> Deny log on as a service to include no
entries (blank).

## 1.192 WN25-DC-000400 The Windows Server 2025 "Deny log on locally" user right on domain controllers must be configured to prevent unauthenticated access. (Automated)

Level: DC CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> User Rights Assignment >> Deny log on locally to include the following:
• Guests Group.

## 1.193 WN25-DC-000406 Windows Server 2025 must be configured for name-based strong mappings for certificates. (Manual)

Level: DC CAT II

Configure the policy value for
Computer Configuration >> Administrative Template >> System >> KDC >> Allow name-
based strong mappings for certificates to "Enabled"
.
The policy must contain exactly one certificate thumbprint per rule, with each rule
represented as a tuple. Thumbprints must be unique and cannot be repeated in multiple
rules. The sections of each tuple that are separated by semi-colons must be in the
stated order, while the fields separated by commas can be in any order. The rules
themselves are separated by new lines.

## 1.194 WN25-DC-000410 The Windows Server 2025 "Deny log on through Remote Desktop Services" user right on domain controllers must be configured to prevent unauthenticated access. (Automated)

Level: DC CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> User Rights Assignment >> Deny log on through Remote Desktop Services
to include the following:
• Guests Group.

## 1.195 WN25-DC-000420 The Windows Server 2025 "Enable computer and user accounts to be trusted for delegation" user right must only be assigned to the Administrators group on domain controllers. (Automated)

Level: DC CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> User Rights Assignment >> Enable computer and user accounts to be
trusted for delegation to include only the following accounts or groups:
• Administrators.

## 1.196 WN25-DC-000430 The password for the krbtgt account on a domain must be reset at least every 180 days. (Manual)

Level: DC CAT II

Reset the password for the krbtgt account at least every 180 days. The password must
be changed twice to effectively remove the password history. Changing once, waiting
for replication to complete, and changing again reduces the risk of issues. Changing
twice in rapid succession forces clients to reauthenticate (including application services)
but is desired if a compromise is suspected.
PowerShell scripts are available to accomplish this such as at the following link:
https://gallery.technet.microsoft.com/Reset-the-krbtgt-account-581a9e51
Open "Active Directory Users and Computers" (available from various menus or run
"dsa.msc").
Select "Advanced Features" in the "View" menu if not previously selected.
Select the "Users" node.
Right-click on the krbtgt account and select "Reset password".
Enter a password that meets password complexity requirements.
Clear the "User must change password at next logon" check box.
The system will automatically change this to a system-generated complex password.

## 1.197 WN25-MS-000010 Windows Server 2025 must only allow administrators responsible for the member server or stand-alone or nondomain-joined system to have Administrator rights on the system. (Manual)

Level: MS CAT I

Configure the local "Administrators" group to include only administrator groups or
accounts responsible for administration of the system.
For domain-joined member servers, replace the Domain Admins group with a domain
member server administrator group.
Remove any standard user accounts.

## 1.198 WN25-MS-000020 Windows Server 2025 local administrator accounts must have their privileged token filtered to prevent elevated privileges from being used over the network on domain-joined member servers. (Automated)

Level: MS CAT II

Configure the policy value for
Computer Configuration >> Administrative Templates >> MS Security Guide >> Apply
UAC restrictions to local accounts on network logons to "Enabled"
.
This policy setting requires the installation of the SecGuide custom templates included
with the STIG package. "SecGuide.admx" and " SecGuide.adml" must be copied to the
\Windows\PolicyDefinitions and \Windows\PolicyDefinitions\en-US directories
respectively.

## 1.199 WN25-MS-000030 Windows Server 2025 local users on domain-joined member servers must not be enumerated. (Automated)

Level: MS CAT II

Configure the policy value for
Computer Configuration >> Administrative Templates >> System >> Logon >> Enumerate
local users on domain-joined computers to "Disabled"
.

## 1.200 WN25-MS-000040 Windows Server 2025 must restrict unauthenticated Remote Procedure Call (RPC) clients from connecting to the RPC server on domain-joined member servers and stand-alone or nondomain-joined systems. (Automated)

Level: MS CAT II

Configure the policy value for
Computer Configuration >> Administrative Templates >> System >> Remote Procedure
Call >> Restrict Unauthenticated RPC clients to "Enabled"
with "Authenticated" selected.

## 1.201 WN25-MS-000050 Windows Server 2025 must limit the caching of logon credentials to four or less on domain-joined member servers. (Automated)

Level: MS CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> Security Options >> Interactive Logon: Number of previous logons to
cache (in case Domain Controller is not available) to "4"
logons or less.

## 1.202 WN25-MS-000060 Windows Server 2025 must restrict remote calls to the Security Account Manager (SAM) to Administrators on domain-joined member servers and stand-alone or nondomain-joined systems. (Automated)

Level: MS CAT II

Navigate to the policy
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> Security Options >> Network access: Restrict clients allowed to make
remote calls to SAM.
Select "Edit Security" to configure the "Security descriptor:".
Add "Administrators" in "Group or user names:" if it is not already listed (this is the
default).
Select "Administrators" in "Group or user names:".
Select "Allow" for "Remote Access" in "Permissions for "Administrators".
Click "OK".
The "Security descriptor:" must be populated with "O:BAG:BAD:(A;;RC;;;BA) for the
policy to be enforced.

## 1.203 WN25-MS-000070 Windows Server 2025 "Access this computer from the network" user right must only be assigned to the Administrators and Authenticated Users groups on domain-joined member servers and stand-alone or ... (Automated)

Level: MS CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> User Rights Assignment >> Access this computer from the network to
include only the following accounts or groups:
• Administrators.
• Authenticated Users.

## 1.204 WN25-MS-000080 The Windows Server 2025 "Deny access to this computer from the network" user right on domain-joined member servers must be configured to prevent access from highly privileged domain accounts and ... (Manual)

Level: MS CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> User Rights Assignment >> Deny access to this computer from the network
to include the following:
Domain Systems Only:
• Enterprise Admins group.
• Domain Admins group.
• "Local account and member of Administrators group" or "Local account" (see
Note below).
All Systems:
• Guests group.
Note: These are built-in security groups. "Local account" is more restrictive but may
cause issues on servers such as systems that provide failover clustering.

## 1.205 WN25-MS-000090 Windows Server 2025 Deny log on as a batch job user right on domain-joined member servers must be configured to prevent access from highly privileged domain accounts and from unauthenticated access ... (Automated)

Level: MS CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> User Rights Assignment >> Deny log on as a batch job to include the
following:
Domain Systems Only:
• Enterprise Admins Group.
• Domain Admins Group.
All Systems:
• Guests Group.

## 1.206 WN25-MS-000100 The Windows Server 2025 "Deny log on as a service" user right on domain-joined member servers must be configured to prevent access from highly privileged domain accounts (Automated)

Level: MS CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> User Rights Assignment >> Deny log on as a service to include the
following:
Domain systems:
• Enterprise Admins Group.
• Domain Admins Group.

## 1.207 WN25-MS-000110 The Windows Server 2025 "Deny log on locally" user right on domain-joined member servers must be configured to prevent access from highly privileged domain accounts and from unauthenticated access on ... (Automated)

Level: MS CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> User Rights Assignment >> Deny log on locally to include the following:
Domain Systems Only:
• Enterprise Admins Group.
• Domain Admins Group.
All Systems:
• Guests Group.

## 1.208 WN25-MS-000120 The Windows Server 2025 "Deny log on through Remote Desktop Services" user right on domain-joined member servers must be configured to prevent access from highly privileged domain accounts and all ... (Manual)

Level: MS CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> User Rights Assignment >> Deny log on through Remote Desktop Services
to include the following:
Domain Systems Only:
• Enterprise Admins group.
• Domain Admins group.
• Local account (see Note below).
All Systems:
• Guests group.
Note: "Local account" refers to the Windows built-in security group.

## 1.209 WN25-MS-000130 The Windows Server 2025 "Enable computer and user accounts to be trusted for delegation" user right must not be assigned to any groups or accounts on domain-joined member servers and stand-alone or ... (Automated)

Level: MS CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> User Rights Assignment >> Enable computer and user accounts to be
trusted for delegation to be defined but containing no entries (blank).

## 1.210 WN25-MS-000140 Windows Server 2025 must be running Credential Guard on domain-joined member servers. (Automated)

Level: MS CAT I

Configure the policy value for
Computer Configuration >> Administrative Templates >> System >> Device Guard >>
Turn On Virtualization Based Security to "Enabled"
with "Enabled with UEFI lock" selected for "Credential Guard Configuration".
A Microsoft article on Credential Guard system requirements can be found at the
following link:
https://docs.microsoft.com/en-us/windows/security/identity-protection/credential-
guard/credential-guard-requirements
Severity Override Guidance: The AO can allow the severity override if they have
reviewed the overall protection provided to the affected servers that are not capable of
complying with the Credential Guard requirement. Items that must be
reviewed/considered for compliance or mitigation for non-Credential Guard compliance
are:
• The use of Microsoft Local Administrator Password Solution (LAPS) or similar
products to control different local administrative passwords for all affected
servers. This is to include a strict password change requirement (60 days or
less).
• Strict separation of roles and duties. Server administrator credentials cannot be
used on Windows desktop to administer it. Documentation of all exceptions must
be supplied.
• Use of a Privileged Access Workstation (PAW) and adherence to the Clean
Source principle for administering affected servers.
• Boundary Protection that is currently in place to protect from vulnerabilities in the
network/servers.
• Windows Defender rule block credential stealing from LSASS.exe is applied. This
rule can only be applied if Windows Defender is in use.
• The overall number of vulnerabilities that are unmitigated on the network/servers.

## 1.211 WN25-PK-000010 Windows Server 2025 must have the DoW Root Certificate Authority (CA) certificates installed in the Trusted Root Store. (Manual)

Level: DC CAT II MS CAT II

Install valid and unexpired DoW Root CA certificates.
DOD Root CA 3 DOD Root CA 5 DOD Root CA 6
The InstallRoot tool is available on Cyber Exchange at https://cyber.mil/pki-pke/tools-
configuration-files. Certificate bundles published by the PKI can be found at
https://crl.gds.disa.mil/.

## 1.212 WN25-PK-000020 Windows Server 2025 must have the DoW Interoperability Root Certificate Authority (CA) cross-certificates installed in the Untrusted Certificates Store on unclassified systems. (Manual)

Level: DC CAT II MS CAT II

Install valid and unexpired DoW Interoperability Root CA cross-certificates on
unclassified systems.
The list below is not to be treated as exhaustive. The STIG should not be used as a
definitive resource for the organizationally approved certificates for the systems.
DoD Interoperability Root CA 2
Administrators must run the Federal Bridge Certification Authority (FBCA) Cross-
Certificate Removal Tool once as an administrator and once as the current user.
The FBCA Cross-Certificate Remover Tool and User Guide are available on Cyber
Exchange at https://cyber.mil/pki-pke/tools-configuration-files. Certificate bundles
published by the PKI can be found at https://crl.gds.disa.mil/.

## 1.213 WN25-PK-000030 Windows Server 2025 must have the US DoW CCEB Interoperability Root CA cross-certificates in the Untrusted Certificates Store on unclassified systems. (Manual)

Level: DC CAT II MS CAT II

Install valid and unexpired US DoW CCEB Interoperability Root CA cross-certificate on
unclassified systems.
The list below is not to be treated as exhaustive. The STIG should not be used as a
definitive resource for the organizationally approved certificates for the systems.
US DOD CCEB Interoperability Root CA 2
Administrators must run the Federal Bridge Certification Authority (FBCA) Cross-
Certificate Removal Tool once as an administrator and once as the current user.
The FBCA Cross-Certificate Remover Tool and User Guide are available on Cyber
Exchange at https://cyber.mil/pki-pke/tools-configuration-files. Certificate bundles
published by the PKI can be found at https://crl.gds.disa.mil/.

## 1.214 WN25-SH-000010 Windows Server 2025 networked systems must have and implement OpenSSH to protect the confidentiality and integrity of transmitted and received information, as well as information during preparation ... (Manual)

Level: DC CAT II MS CAT II

To install and start the OpenSSH service, run the following commands:
C:\ > Add-WindowsCapability -Online -Name OpenSSH.Server~~~~0.0.1.0
C:\ > Start-Service sshd
C:\ > Set-Service -Name sshd -StartupType 'Automatic'

## 1.215 WN25-SH-000020 Windows Server 2025 OpenSSH must display the Standard Mandatory DoW Notice and Consent Banner before granting remote access to the system via an OpenSSH logon. (Manual)

Level: DC CAT II MS CAT II

To configure the system, add or modify the following line in the
"$env:ProgramData/ssh/sshd_config" file.
An example configuration line is:
Banner C:\ProgramData\ssh\Banner.txt
Restart the OpenSSH service for the settings to take effect.

## 1.216 WN25-SH-000030 Windows Server 2025 OpenSSH must accept public key authentication. (Manual)

Level: DC CAT II MS CAT II

To configure the system, add or modify the following line in the
"$env:ProgramData/ssh/sshd_config" file:
PubkeyAuthentication yes
Restart the OpenSSH service for the settings to take effect.

## 1.217 WN25-SH-000040 Windows Server 2025 OpenSSH must not allow blank passwords. (Manual)

Level: DC CAT I MS CAT I

To configure the system, add or modify the following line in the
"$env:ProgramData/ssh/sshd_config" file:
PermitEmptyPasswords no
Restart the OpenSSH service for the settings to take effect.

## 1.218 WN25-SH-000050 Windows Server 2025 OpenSSH must force a frequent session key renegotiation for SSH connections to the server. (Manual)

Level: DC CAT II MS CAT II

To configure the system, add or modify the following line in the
"$env:ProgramData/ssh/sshd_config" file.
An example configuration line is:
RekeyLimit 1G 1h
Restart the OpenSSH service for the settings to take effect.

## 1.219 WN25-SH-000060 Windows Server 2025 OpenSSH must be configured so that all network connections associated with SSH traffic terminate after becoming unresponsive. (Manual)

Level: DC CAT II MS CAT II

To configure the system, add or modify the following line in the
"$env:ProgramData/ssh/sshd_config" file:
ClientAliveCountMax 1
Restart the OpenSSH service for the settings to take effect.

## 1.220 WN25-SH-000070 Windows Server 2025 OpenSSH must be configured so that all network connections associated with SSH traffic are terminated after 10 minutes of becoming unresponsive. (Manual)

Level: DC CAT II MS CAT II

To configure the system, add or modify the following line in the
"$env:ProgramData/ssh/sshd_config" file.
ClientAliveInterval 600
Restart the OpenSSH service for the settings to take effect.

## 1.221 WN25-SH-000080 The Windows Server 2025 OpenSSH configuration file must conform to minimum requirements. (Manual)

Level: DC CAT II MS CAT II

Maintain the permissions of the "$env:ProgramData/ssh/sshd_config" file as follows:
NT AUTHORITY\SYSTEM:(F) BUILTIN\Administrators:(F) NT
AUTHORITY\Authenticated Users:(RX)

## 1.222 WN25-SH-000090 Windows Server 2025 OpenSSH private host key files must conform to minimum requirements. (Manual)

Level: DC CAT II MS CAT II

Maintain the permissions of the private host key files as follows:
BUILTIN\Administrators:(F) NT AUTHORITY\SYSTEM:(F)

## 1.223 WN25-SH-000100 Windows Server 2025 OpenSSH public host key files must conform to minimum requirements. (Manual)

Level: DC CAT II MS CAT II

Maintain the permissions of the public host key files as follows:
BUILTIN\Administrators:(F) NT AUTHORITY\SYSTEM:(F)

## 1.224 WN25-SH-000110 Windows Server 2025 OpenSSH must not allow GSSAPI authentication. (Manual)

Level: DC CAT II MS CAT II

To configure the system, add or modify the following line in the
"$env:ProgramData/ssh/sshd_config" file:
GSSAPIAuthentication no
Restart the OpenSSH service for the settings to take effect.

## 1.225 WN25-SO-000010 Windows Server 2025 must have the built-in guest account disabled. (Manual)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> Security Options >> Accounts: Guest account status to "Disabled"
.

## 1.226 WN25-SO-000020 Windows Server 2025 must prevent local accounts with blank passwords from being used from the network. (Automated)

Level: DC CAT I MS CAT I

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> Security Options >> Accounts: Limit local account use of blank
passwords to console logon only to "Enabled"
.

## 1.227 WN25-SO-000030 The Windows Server 2025 built-in administrator account must be renamed. (Automated)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> Security Options >> Accounts: Rename administrator account to a name
other than "Administrator"
.

## 1.228 WN25-SO-000040 The Windows Server 2025 built-in guest account must be renamed. (Automated)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> Security Options >> Accounts: Rename guest account to a name other than
"Guest"
.

## 1.229 WN25-SO-000050 Windows Server 2025 must force audit policy subcategory settings to override audit policy category settings. (Automated)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> Security Options >> Audit: Force audit policy subcategory settings
(Windows 7 or later) to override audit policy category settings to "Enabled"
.

## 1.230 WN25-SO-000060 The Windows Server 2025 setting Domain member: Digitally encrypt or sign secure channel data (always) must be configured to Enabled. (Automated)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> Security Options >> Domain member: Digitally encrypt or sign secure
channel data (always) to "Enabled"
.

## 1.231 WN25-SO-000070 Windows Server 2025 setting Domain member: Digitally encrypt secure channel data (when possible) must be configured to Enabled. (Automated)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> Security Options >> Domain member: Digitally encrypt secure channel
data (when possible) to "Enabled"
.

## 1.232 WN25-SO-000080 The Windows Server 2025 setting Domain member: Digitally sign secure channel data (when possible) must be configured to Enabled. (Automated)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> Security Options >> Domain member: Digitally sign secure channel data
(when possible) to "Enabled"
.

## 1.233 WN25-SO-000090 Windows Server 2025 computer account password must not be prevented from being reset. (Automated)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> Security Options >> Domain member: Disable machine account password
changes to "Disabled"
.

## 1.234 WN25-SO-000100 Windows Server 2025 maximum age for machine account passwords must be configured to 30 days or less. (Automated)

Level: DC CAT II MS CAT II

This is the default configuration for this setting (30 days).
Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> Security Options >> Domain member: Maximum machine account password age
to "30"
or less (excluding "0", which is unacceptable).

## 1.235 WN25-SO-000110 Windows Server 2025 must be configured to require a strong session key. (Automated)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> Security Options >> Domain member: Require strong (Windows 2000 or
Later) session key to "Enabled"
.

## 1.236 WN25-SO-000120 Windows Server 2025 machine inactivity limit must be set to 15 minutes or less, locking the system with the screen saver. (Automated)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> Security Options >> Interactive logon: Machine inactivity limit to
"900"
seconds or less, excluding "0", which is effectively disabled.

## 1.237 WN25-SO-000130 The Windows Server 2025 required legal notice must be configured to display before console logon. (Automated)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> Security Options >> Interactive Logon: Message text for users
attempting to log on to the following:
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

## 1.238 WN25-SO-000140 Windows Server 2025 title for legal banner dialog box must be configured with the appropriate text. (Automated)

Level: DC CAT III MS CAT III

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> Security Options >> Interactive Logon: Message title for users
attempting to log on to "DOD Notice and Consent Banner"
, "US Department of Defense Warning Statement", or an organization-defined
equivalent.
If an organization-defined title is used, it can in no case contravene or modify the
language of the message text required in WN25-SO-000150.

## 1.239 WN25-SO-000150 The Windows Server 2025 Smart Card removal option must be configured to Force Logoff or Lock Workstation. (Automated)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> Security Options >> Interactive logon: Smart card removal behavior to
"Lock Workstation"
or "Force Logoff".

## 1.240 WN25-SO-000160 The Windows Server 2025 setting Microsoft network client: Digitally sign communications (always) must be configured to Enabled. (Automated)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> Security Options >> Microsoft network client: Digitally sign
communications (always) to "Enabled"
.

## 1.241 WN25-SO-000170 The Windows Server 2025 setting Microsoft network client: Digitally sign communications (if server agrees) must be configured to Enabled. (Automated)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> Security Options >> Microsoft network client: Digitally sign
communications (if server agrees) to "Enabled"
.

## 1.242 WN25-SO-000180 Windows Server 2025 unencrypted passwords must not be sent to third-party Server Message Block (SMB) servers. (Automated)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> Security Options >> Microsoft Network Client: Send unencrypted password
to third-party SMB servers to "Disabled"
.

## 1.243 WN25-SO-000190 The Windows Server 2025 setting Microsoft network server: Digitally sign communications (always) must be configured to Enabled. (Automated)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> Security Options >> Microsoft network server: Digitally sign
communications (always) to "Enabled"
.

## 1.244 WN25-SO-000200 The Windows Server 2025 setting Microsoft network server: Digitally sign communications (if client agrees) must be configured to Enabled. (Automated)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> Security Options >> Microsoft network server: Digitally sign
communications (if client agrees) to "Enabled"
.

## 1.245 WN25-SO-000210 Windows Server 2025 must not allow anonymous SID/Name translation. (Automated)

Level: DC CAT I MS CAT I

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> Security Options >> Network access: Allow anonymous SID/Name
translation to "Disabled"
.

## 1.246 WN25-SO-000220 Windows Server 2025 must not allow anonymous enumeration of Security Account Manager (SAM) accounts. (Automated)

Level: DC CAT I MS CAT I

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> Security Options >> Network access: Do not allow anonymous enumeration
of SAM accounts to "Enabled"
.

## 1.247 WN25-SO-000230 Windows Server 2025 must not allow anonymous enumeration of shares. (Automated)

Level: DC CAT I MS CAT I

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> Security Options >> Network access: Do not allow anonymous enumeration
of SAM accounts and shares to "Enabled"
.

## 1.248 WN25-SO-000240 Windows Server 2025 must be configured to prevent anonymous users from having the same permissions as the Everyone group. (Automated)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> Security Options >> Network access: Let Everyone permissions apply to
anonymous users to "Disabled"
.

## 1.249 WN25-SO-000250 Windows Server 2025 must restrict anonymous access to Named Pipes and Shares. (Automated)

Level: DC CAT I MS CAT I

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> Security Options >> Network access: Restrict anonymous access to Named
Pipes and Shares to "Enabled"
.

## 1.250 WN25-SO-000260 Windows Server 2025 services using Local System that use Negotiate when reverting to NTLM authentication must use the computer identity instead of authenticating anonymously. (Automated)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> Security Options >> Network security: Allow Local System to use
computer identity for NTLM to "Enabled"
.

## 1.251 WN25-SO-000270 Windows Server 2025 must prevent NTLM from falling back to a Null session. (Automated)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> Security Options >> Network security: Allow LocalSystem NULL session
fallback to "Disabled"
.

## 1.252 WN25-SO-000280 Windows Server 2025 must prevent PKU2U authentication using online identities. (Automated)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> Security Options >> Network security: Allow PKU2U authentication
requests to this computer to use online identities to "Disabled"
.

## 1.253 WN25-SO-000290 Windows Server 2025 Kerberos encryption types must be configured to prevent the use of DES and RC4 encryption suites. (Automated)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> Security Options >> Network security: Configure encryption types
allowed for Kerberos to "Enabled"
with only the following selected:
AES128_HMAC_SHA1 AES256_HMAC_SHA1 Future encryption types
Note: Organizations with domain controllers running earlier versions of Windows where
RC4 encryption is enabled, which select "The other domain supports Kerberos AES
Encryption" on domain trusts, may be required to allow client communication across the
trust relationship.

## 1.254 WN25-SO-000310 Windows Server 2025 LAN Manager authentication level must be configured to send NTLMv2 response only and to refuse LM and NTLM. (Automated)

Level: DC CAT I MS CAT I

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> Security Options >> Network security: LAN Manager authentication level
to "Send NTLMv2 response only. Refuse LM & NTLM"
.

## 1.255 WN25-SO-000320 Windows Server 2025 must be configured to at least negotiate signing for LDAP client signing. (Automated)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> Security Options >> Network security: LDAP client signing requirements
to "Negotiate signing"
at a minimum.

## 1.256 WN25-SO-000330 Windows Server 2025 session security for NTLM SSP-based clients must be configured to require NTLMv2 session security and 128-bit encryption. (Automated)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> Security Options >> Network security: Minimum session security for NTLM
SSP based (including secure RPC) clients to "Require NTLMv2 session security"
and "Require 128-bit encryption" (all options selected).

## 1.257 WN25-SO-000340 Windows Server 2025 session security for NTLM SSP-based servers must be configured to require NTLMv2 session security and 128-bit encryption. (Automated)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> Security Options >> Network security: Minimum session security for NTLM
SSP based (including secure RPC) servers to "Require NTLMv2 session security"
and "Require 128-bit encryption" (all options selected).

## 1.258 WN25-SO-000350 Windows Server 2025 users must be required to enter a password to access private keys stored on the computer. (Automated)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> Security Options >> System cryptography: Force strong key protection
for user keys stored on the computer to "User must enter a password each time they
use a key"
.

## 1.259 WN25-SO-000360 Windows Server 2025 must be configured to use FIPS-compliant algorithms for encryption, hashing, and signing. (Automated)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> Security Options >> System cryptography: Use FIPS compliant algorithms
for encryption, hashing, and signing to "Enabled"
.

## 1.260 WN25-SO-000370 Windows Server 2025 default permissions of global system objects must be strengthened. (Automated)

Level: DC CAT III MS CAT III

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> Security Options >> System objects: Strengthen default permissions of
internal system objects (e.g., Symbolic Links) to "Enabled"
.

## 1.261 WN25-SO-000380 Windows Server 2025 User Account Control (UAC) approval mode for the built-in Administrator must be enabled. (Automated)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> Security Options >> User Account Control: Admin Approval Mode for the
Built-in Administrator account to "Enabled"
.

## 1.262 WN25-SO-000390 Windows Server 2025 UIAccess applications must not be allowed to prompt for elevation without using the secure desktop. (Automated)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> Security Options >> User Account Control: Allow UIAccess applications
to prompt for elevation without using the secure desktop to "Disabled"
.

## 1.263 WN25-SO-000400 Windows Server 2025 User Account Control (UAC) must, at a minimum, prompt administrators for consent on the secure desktop. (Automated)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> Security Options >> User Account Control: Behavior of the elevation
prompt for administrators in Admin Approval Mode to "Prompt for consent on the
secure desktop"
.
The more secure option for this setting, "Prompt for credentials on the secure desktop",
would also be acceptable.

## 1.264 WN25-SO-000410 Windows Server 2025 User Account Control (UAC) must automatically deny standard user requests for elevation. (Automated)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> Security Options >> User Account Control: Behavior of the elevation
prompt for standard users to "Automatically deny elevation requests"
.

## 1.265 WN25-SO-000420 Windows Server 2025 User Account Control (UAC) must be configured to detect application installations and prompt for elevation. (Automated)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> Security Options >> User Account Control: Detect application
installations and prompt for elevation to "Enabled"
.

## 1.266 WN25-SO-000430 Windows Server 2025 User Account Control (UAC) must only elevate UIAccess applications that are installed in secure locations. (Automated)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> Security Options >> User Account Control: Only elevate UIAccess
applications that are installed in secure locations to "Enabled"
.

## 1.267 WN25-SO-000440 Windows Server 2025 User Account Control (UAC) must run all administrators in Admin Approval Mode, enabling UAC. (Automated)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> Security Options >> User Account Control: Run all administrators in
Admin Approval Mode to "Enabled"
.

## 1.268 WN25-SO-000450 Windows Server 2025 User Account Control (UAC) must virtualize file and registry write failures to per-user locations. (Automated)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> Security Options >> User Account Control: Virtualize file and registry
write failures to per-user locations to "Enabled"
.

## 1.269 WN25-UC-000010 Windows Server 2025 must preserve zone information when saving attachments. (Automated)

Level: DC CAT II MS CAT II

The default behavior is for Windows to mark file attachments with their zone
information.
To correct this, configure the policy value for User Configuration >> Administrative
Templates >> Windows Components >> Attachment Manager >> Do not preserve zone
information in file attachments to "Not Configured" or "Disabled".

## 1.270 WN25-UR-000010 The Windows Server 2025 "Access Credential Manager as a trusted caller" user right must not be assigned to any groups or accounts. (Automated)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> User Rights Assignment >> Access Credential Manager as a trusted caller
to be defined but containing no entries (blank).

## 1.271 WN25-UR-000020 The Windows Server 2025 "Act as part of the operating system" user right must not be assigned to any groups or accounts. (Manual)

Level: DC CAT I MS CAT I

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> User Rights Assignment >> Act as part of the operating system to be
defined but containing no entries (blank).

## 1.272 WN25-UR-000030 The Windows Server 2025 "Allow log on locally" user right must only be assigned to the Administrators group. (Manual)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> User Rights Assignment >> Allow log on locally to include only the
following accounts or groups:
• Administrators.

## 1.273 WN25-UR-000040 The Windows Server 2025 "Back up files and directories" user right must only be assigned to the Administrators group. (Manual)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> User Rights Assignment >> Back up files and directories to include only
the following accounts or groups:
• Administrators.

## 1.274 WN25-UR-000050 The Windows Server 2025 "Create a pagefile" user right must only be assigned to the Administrators group. (Manual)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> User Rights Assignment >> Create a pagefile to include only the
following accounts or groups:
• Administrators.

## 1.275 WN25-UR-000060 The Windows Server 2025 "Create a token object" user right must not be assigned to any groups or accounts. (Manual)

Level: DC CAT I MS CAT I

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> User Rights Assignment >> Create a token object to be defined but
containing no entries (blank).

## 1.276 WN25-UR-000070 The Windows Server 2025 "Create global objects" user right must only be assigned to Administrators, Service, Local Service, and Network Service. (Manual)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> User Rights Assignment >> Create global objects to include only the
following accounts or groups:
• Administrators.
• Service.
• Local Service.
• Network Service.

## 1.277 WN25-UR-000080 The Windows Server 2025 "Create permanent shared objects" user right must not be assigned to any groups or accounts. (Manual)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> User Rights Assignment >> Create permanent shared objects to be defined
but containing no entries (blank).

## 1.278 WN25-UR-000090 The Windows Server 2025 "Create symbolic links" user right must only be assigned to the Administrators group. (Manual)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> User Rights Assignment >> Create symbolic links to include only the
following accounts or groups:
• Administrators.
Systems that have the Hyper-V role will also have "Virtual Machines" given this user
right. To add this manually, enter it as "NT Virtual Machine\Virtual Machines".

## 1.279 WN25-UR-000100 The Windows Server 2025 "Debug programs" user right must only be assigned to the Administrators group. (Manual)

Level: DC CAT I MS CAT I

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> User Rights Assignment >> Debug programs to include only the following
accounts or groups:
• Administrators.

## 1.280 WN25-UR-000110 The Windows Server 2025 "Force shutdown from a remote system" user right must only be assigned to the Administrators group. (Manual)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> User Rights Assignment >> Force shutdown from a remote system to
include only the following accounts or groups:
• Administrators.

## 1.281 WN25-UR-000120 The Windows Server 2025 "Generate security audits" user right must only be assigned to Local Service and Network Service. (Manual)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> User Rights Assignment >> Generate security audits to include only the
following accounts or groups:
• Local Service.
• Network Service.

## 1.282 WN25-UR-000130 The Windows Server 2025 "Impersonate a client after authentication" user right must only be assigned to Administrators, Service, Local Service, and Network Service. (Manual)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> User Rights Assignment >> Impersonate a client after authentication to
include only the following accounts or groups:
• Administrators.
• Service.
• Local Service.
• Network Service.

## 1.283 WN25-UR-000140 The Windows Server 2025 "Increase scheduling priority" user right must only be assigned to the Administrators group. (Manual)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> User Rights Assignment >> Increase scheduling priority to include only
the following accounts or groups:
• Administrators.

## 1.284 WN25-UR-000150 The Windows Server 2025 "Load and unload device drivers" user right must only be assigned to the Administrators group. (Manual)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> User Rights Assignment >> Load and unload device drivers to include
only the following accounts or groups:
• Administrators.

## 1.285 WN25-UR-000160 The Windows Server 2025 "Lock pages in memory" user right must not be assigned to any groups or accounts. (Manual)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> User Rights Assignment >> Lock pages in memory to be defined but
containing no entries (blank).

## 1.286 WN25-UR-000170 The Windows Server 2025 "Manage auditing and security log" user right must only be assigned to the Administrators group. (Manual)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> User Rights Assignment >> Manage auditing and security log to include
only the following accounts or groups:
• Administrators.

## 1.287 WN25-UR-000180 The Windows Server 2025 "Modify firmware environment values" user right must only be assigned to the Administrators group. (Manual)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> User Rights Assignment >> Modify firmware environment values to include
only the following accounts or groups:
• Administrators.

## 1.288 WN25-UR-000190 The Windows Server 2025 "Perform volume maintenance tasks" user right must only be assigned to the Administrators group. (Manual)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> User Rights Assignment >> Perform volume maintenance tasks to include
only the following accounts or groups:
• Administrators.

## 1.289 WN25-UR-000200 The Windows Server 2025 "Profile single process" user right must only be assigned to the Administrators group. (Manual)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> User Rights Assignment >> Profile single process to include only the
following accounts or groups:
• Administrators.

## 1.290 WN25-UR-000210 The Windows Server 2025 "Restore files and directories" user right must only be assigned to the Administrators group. (Manual)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> User Rights Assignment >> Restore files and directories to include only
the following accounts or groups:
• Administrators.

## 1.291 WN25-UR-000220 The Windows Server 2025 "Take ownership of files or other objects" user right must only be assigned to the Administrators group. (Manual)

Level: DC CAT II MS CAT II

Configure the policy value for
Computer Configuration >> Windows Settings >> Security Settings >> Local
Policies >> User Rights Assignment >> Take ownership of files or other objects to
include only the following accounts or groups:
• Administrators.
