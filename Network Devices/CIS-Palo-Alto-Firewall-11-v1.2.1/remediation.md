# Remediation steps - CIS Palo Alto Firewall 11 Benchmark v1.2.1

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1.1.1 Syslog logging should be configured (Automated)

Level: L1

Navigate to Device \> Server Profiles \> Syslog Choose Add Assign a Name
to the Profile. Choose Add, and assign a server name in the Name field, add an IP
address or FQDN in the Syslog Server field. Edit other fields as appropriate for your
server. Repeat if multiple Syslog destinations are required.
Navigate to Device \> Log Settings Under System, add an entry. Define a Name
and a Filter setting. Under Forward Methods, add a Syslog Profile in the
Syslog section. Ensure that at least one of the Log Settings Configuration entries has
it's Filter setting at All Logs
Under Configuration, add an entry. Define a Name and a Filter setting. Under
Forward Methods, add a Syslog Profile in the Syslog section. Ensure that at
FINAL UPDATEleast one of the Log Settings Configuration entries has it's Filter setting at All Logs
Under User-ID, add an entry. Define a Name and a Filter setting. Under
Forward Methods, add a Syslog Profile in the Syslog section. Ensure that at
least one of the Log Settings Configuration entries has it's Filter setting at All Logs
Under HIP Match (Host Information Profile), add an entry. Define a Name and a
Filter setting. Under Forward Methods, add a Syslog Profile in the
Syslog section. Ensure that at least one of the Log Settings Configuration entries has
it's Filter setting at All Logs
Under IP-Tag, add an entry. Define a Name and a Filter setting. Under Forward
Methods, add a Syslog Profile in the Syslog section. Ensure that at least one of
the Log Settings Configuration entries has it's Filter setting at All Logs

## 1.1.1.2 SNMPv3 traps should be configured (Automated)

Level: L2

Navigate to Device \> Server Profiles \> SNMP Trap Choose Add Assign a
Name to the Profile, and specify version V3. Choose Add, and assign a server name
in the Name field, add an IP address or FQDN in the SNMP Manager field. Edit the
Password fields as appropriate for your server. Repeat if multiple Syslog destinations
are required.
Navigate to Device \> Log Settings Under System, add an entry. Define a Name
and a Filter setting. Under Forward Methods, add a SNMP Profile in the
SNMP section. Ensure that at least one of the Log Settings Configuration entries has its
Filter setting at All Logs
FINAL UPDATE
Under Configuration, add an entry. Define a Name and a Filter setting. Under
Forward Methods, add a SNMP Profile in the SNMP section. Ensure that at least
one of the Log Settings Configuration entries has its Filter setting at All Logs
Under User-ID, add an entry. Define a Name and a Filter setting. Under
Forward Methods, add a SNMP Profile in the SNMP section. Ensure that at least
one of the Log Settings Configuration entries has its Filter setting at All Logs
Under HIP Match (Host Information Profile), add an entry. Define a Name and a
Filter setting. Under Forward Methods, add a SNMP Profile in the SNMP
section. Ensure that at least one of the Log Settings Configuration entries has its
Filter setting at All Logs
Under IP-Tag, add an entry. Define a Name and a Filter setting. Under Forward
Methods, add a SNMP Profile in the SNMP section. Ensure that at least one of the
Log Settings Configuration entries has its Filter setting at All Logs

## 1.1.2 Ensure 'Login Banner' is set (Automated)

Level: L1

Navigate to Device \> Setup \> Management \> General Settings.
Set Login Banner as appropriate for your organization.

## 1.1.3 Ensure 'Enable Log on High DP Load' is enabled (Automated)

Level: L1

FINAL UPDATE
Navigate to Device \> Setup \> Management \> Logging and Reporting
Settings \> Log Export and Reporting.
Set the Enable Log on High DP Load box to checked.

## 1.2.1 Ensure 'Permitted IP Addresses' is set to those necessary for device management (Manual)

Level: L1

Navigate to Device \> Setup \> Interfaces \> Management.
Set Permitted IP Addresses to only those necessary for device management for
the SSH and HTTPS protocols. If no profile exists, create one that has these addresses
set.

## 1.2.2 Ensure 'Permitted IP Addresses' is set for all management profiles where SSH, HTTPS, or SNMP is enabled (Manual)

Level: L1

Navigate to Network \> Network Profiles \> Interface Management.
In each profile, for each of the target protocols (SNMP, HTTPS, SSH), set Permitted
IP Addresses to only include those necessary for device management. If no profile
exists, create one that has these options set.
FINAL UPDATE

## 1.2.3 Ensure HTTP and Telnet options are disabled for the management interface (Automated)

Level: L1

Navigate to Device \> Setup \> Interfaces \> Management.
Set the HTTP and Telnet boxes to unchecked.

## 1.2.4 Ensure HTTP and Telnet options are disabled for all management profiles (Manual)

Level: L1

Navigate to Network \> Network Profiles \> Interface Management. For
each Profile, set the HTTP and Telnet boxes to unchecked.

## 1.2.5 Ensure valid certificate is set for browser-based administrator interface (Manual)

Level: L2

Create or acquire a certificate that meets the stated criteria and set it:
Navigate to Device \> Certificate Management \> Certificates
Import an appropriate Certificate for your administrative session, from a trusted
Certificate Authority.
Navigate to Device \> Certificate Management \> SSL/TLS Service
Profile
Choose or import the certificate you want to use for the web based administrative
session.
Navigate to Device \> Setup \> Management \> General Settings \> SSL/TLS
Service Profile
Choose the Service Profile that you have configured

## 1.3.1 Ensure 'Minimum Password Complexity' is enabled (Automated)

Level: L1

Navigate to Device \> Setup \> Management \> Minimum Password
Complexity.
Set Enabled to be checked
Set that the various password settings to values that are appropriate to your
organization. It is suggested that there at least be some special characters enforced,
and that a minimum length be set. Ensure that non-zero values are set for Minimum
Uppercase, Lowercase and Special Characters. "Block Username Inclusion" should be
enabled.
Operationally, dictionary words should be avoided for all passwords - passphrases are a
much better alternative.

## 1.3.2 Ensure 'Minimum Length' is greater than or equal to 12 (Automated)

Level: L1

Navigate to Device \> Setup \> Management \> Minimum Password
Complexity.
Set Minimum Length to greater than or equal to 12

## 1.3.3 Ensure 'Minimum Uppercase Letters' is greater than or equal to 1 (Automated)

Level: L1

Navigate to Device \> Setup \> Management \> Minimum Password
Complexity
Set Minimum Uppercase Letters to greater than or equal to 1

## 1.3.4 Ensure 'Minimum Lowercase Letters' is greater than or equal to 1 (Automated)

Level: L1

Navigate to Device \> Setup \> Management \> Minimum Password
Complexity
Set Minimum Lowercase Letters to greater than or equal to 1

## 1.3.5 Ensure 'Minimum Numeric Letters' is greater than or equal to 1 (Automated)

Level: L1

Navigate to Device \> Setup \> Management \> Minimum Password
Complexity
Set Minimum Numeric Letters to greater than or equal to 1

## 1.3.6 Ensure 'Minimum Special Characters' is greater than or equal to 1 (Automated)

Level: L1

Navigate to Device \> Setup \> Management \> Minimum Password
Complexity
Set Minimum Special Characters to greater than or equal to 1

## 1.3.7 Ensure 'Required Password Change Period' is less than or equal to 90 days (Automated)

Level: L1

FINAL UPDATE
Navigate to Device \> Setup \> Management \> Minimum Password
Complexity.
Set Required Password Change Period (days) to less than or equal to 90

## 1.3.8 Ensure 'New Password Differs By Characters' is greater than or equal to 3 (Automated)

Level: L1

Navigate to Device \> Setup \> Management \> Minimum Password
Complexity
Set New Password Differs By Characters to 3 or more
FINAL UPDATE

## 1.3.9 Ensure 'Prevent Password Reuse Limit' is set to 24 or more passwords (Automated)

Level: L1

Navigate to Device \> Setup \> Management \> Minimum Password
Complexity.
FINAL UPDATE
Set Prevent Password Reuse Limit to greater than or equal to 24

## 1.3.10 Ensure 'Password Profiles' do not exist (Automated)

Level: L1

Navigate to Device \> Password Profiles.
Ensure Password Profiles weaker than the recommended minimum password
complexity settings do not exist.

## 1.4.1 Ensure 'Idle timeout' is less than or equal to 10 minutes for device management (Automated)

Level: L1

Navigate to Device \> Setup \> Management \> Authentication Settings.
Set Idle Timeout to less than or equal to 10.

## 1.4.2 Ensure 'Failed Attempts' and 'Lockout Time' for Authentication Profile are properly configured (Automated)

Level: L1

Navigate to Device \> Authentication Profile.
FINAL UPDATE
Set Failed Attempts to the non-zero organization-defined value.
Set Lockout Time to the non-zero organization-defined value.

## 1.5.1 Ensure 'V3' is selected for SNMP polling (Automated)

Level: L1

Navigate to Device \> Setup \> Operations \> Miscellaneous \> SNMP Setup
Select V3.
In order to be usable, the User and View sections of this dialog should also be
completed. These settings need to match the settings in the organization's NMS
(Network Management System)
FINAL UPDATE

## 1.6.1 Ensure 'Verify Update Server Identity' is enabled (Automated)

Level: L1

Navigate to Device \> Setup \> Services \> Services.
FINAL UPDATESet the Verify Update Server Identity box to checked.

## 1.6.2 Ensure redundant NTP servers are configured appropriately (Automated)

Level: L1

Navigate to Device \> Setup \> Services \> Services.
Set Primary NTP Server Address appropriately.
Set Secondary NTP Server Address appropriately.

## 1.6.3 Ensure that the Certificate Securing Remote Access VPNs is Valid (Manual)

Level: L2

Create a CSR and install a certificate from a public CA (Certificate Authority) here:
Navigate to Device \> Certificate Management \> Certificates
Apply a valid certificate to the HTTPS portal:
Navigate to Network \> GlobalProtect \> Portals \> Portal Configuration
\> Authentication \> SSL/TLS Profile
Apply a valid certificate to the GlobalProtect Gateway:
Navigate to Network \> GlobalProtect \> Gateways \> Authentication \>
SSL/TLS Service Profile Configure the Service Profile to use the correct
certificate
Ensure that the Minimum TLS version is set to 1.1 or 1.2 (1.2 is recommended).
Default Value:FINAL UPDATE
Not configured

## 1.7.1 Enabling Post-Quantum (PQ) on IKEv2 VPNs (Manual)

Level: L2

Navigate to Network \> Network Profiles \> IKE Gateways.
On gateways that has IKEv2 enabled, click into it and navigate to Advanced Options.
On IKEv2 section, navigate to PQ PPK section.
Check Enable Post-Quantum Pre-Shared Key (PPK) option.
Negotiation mode should be set to Mandatory if both sides of VPN supports PQ.
Negotiation mode should be set to Preferred if you don't know or don't have control
over whether the peer supports RFC 8784. Preferred mode preserves backward
compatibility to ensure connections fall back instead of dropping.
If both sides of VPN supports more than 1 PPK key ID, then multiple PPK key ID should
be configured. Configuring multiple PQ PPKs is most secure because it adds a random
element to PQ PPK selection.

## 2.1 Ensure that IP addresses are mapped to usernames (Automated)

Level: L2

To Set User-ID Agents:
Navigate to Device \> User Identification \> User-ID Agents
Set the Name, IP Address and Port of the User-ID Agent`
Enable User Identification for each monitored zone that will have user accounts:
Navigate to Network \> Zone, for each relevant zone enable User
Identification
To Set Terminal Services Agents:
Navigate to Device \> Terminal Services Agents Set the Name, IP Address and
Port of the Terminal Services Agent
Enable User Identification for each monitored zone that will have Terminal Servers:
Navigate to Network \> Zone, enable User Identification

## 2.2 Ensure that WMI probing is disabled (Automated)

Level: L2

FINAL UPDATE
Navigate to Device \> User Identification \> User Mapping \> Palo Alto
Networks User ID Agent Setup.
Set Enable Probing so it is unchecked.

## 2.3 Ensure that User-ID is only enabled for internal trusted interfaces (Automated)

Level: L1

Navigate to Network \> Network Profiles \> Interface Management.
FINAL UPDATESet User-ID to be checked only for interfaces that are both internal and trusted;
uncheck it for all other interfaces.

## 2.4 Ensure that 'Include/Exclude Networks' is used if User-ID is enabled (Automated)

Level: L1

Navigate to Device \> User Identification \> User Mapping \>
Include/Exclude Networks.
Set all trusted internal networks to have a Discovery value of Include.
Set all untrusted external networks to have a Discovery value of Exclude. Note that
any value in the trusted networks list implies that all other networks are untrusted.

## 2.5 Ensure that the User-ID Agent has minimal permissions if User-ID is enabled (Manual)

Level: L1

Navigate to Active Directory Users and Computers.
Set the service account for the User-ID agent so that it is only a member of the Event
Log Readers, Distributed COM Users, and Domain Users (for the integrated, on-device
User-ID agent) or the Event Log Readers, Server Operators, and Domain Users groups
(for the Windows User-ID agent.)

## 2.6 Ensure that the User-ID service account does not have interactive logon rights (Automated)

Level: L1

Navigate to Active Directory Group Policies.
FINAL UPDATESet Group Policies to restrict the interactive logon privilege for the User-ID service
account.
or
Navigate to Active Directory Managed Service Accounts.
Set Managed Service Accounts to restrict the interactive logon privilege for the User-ID
service account.

## 2.7 Ensure remote access capabilities for the User-ID service account are forbidden. (Manual)

Level: L1

Remove this account from all groups that might grant remote access to the network, or
to any network services or hosts. Remediation is operating-system dependent. For
instance, in Windows Active Directory, this account should be removed from any group
that grants the account access to VPN or Wireless access. In addition, domain
administrative accounts by default have remote desktop (RDP) access to all domain
FINAL UPDATEmember workstations - this should be explicitly denied for this account.

## 2.8 Ensure that security policies restrict User-ID Agent traffic from crossing into untrusted zones (Automated)

Level: L1

Navigate to Device \> Setup \> Services \> Services Features \> Service
Route Configuration \> Customize.
Click on the protocol in use (IPv4 and/or IPv6).
Click UID Agent.
Click on the address object for the UID Agent's IP address.
Set SOURCE/NAME to 'Deny msrpc to untrusted'.
Set SOURCE/ZONE to 'INSIDE'.
Set SOURCE/Address to the Address object for the UID Agent.
Set DESTINATION/ZONE to 'GUEST' and 'OUTSIDE'.
Set DESTINATION/Address to 'any'.
Set DESTINATION/Application to 'msrpc'.
Set DESTINATION/Service to 'application-default'.
Set DESTINATION/Action to 'Block' (red circle with diagonal line).

## 3.1 Ensure a fully-synchronized High Availability peer is configured (Automated)

Level: L1

Navigate to Device \> High Availability \> HA Communications.
FINAL UPDATE
Click HA Communications. Click Data Link (HA2). Select the correct interface.
Select the desired protocol (IPv4 or IPv6). Select the correct Transport. Set the
Enable Session Synchronization box to be checked.
Choose Save Configuration.

## 3.2 Ensure 'High Availability' requires Link Monitoring and/or Path Monitoring (Automated)

Level: L1

To set Link Monitoring from GUI:
Navigate to Device \> High Availability \> Link and Path Monitoring.
Click Link Monitoring. Set the correct interfaces to the Link Group and Group
Failure Conditions. Click Link Monitoring. Set Failure Condition to Any.
Check Enabled button.
To set Path Monitoring from GUI:
Navigate to Device \> High Availability \> Link and Path Monitoring.
Click Path Monitoring. Set Option correctly. Set Failure Condition to Any.
Set Name, IP Address, Failure Condition correctly. Set Default setting
to Any. Check Enabled button.

## 3.3 Ensure 'Passive Link State' and 'Preemptive' are configured appropriately (Automated)

Level: L1

To set Active/Passive Settings correctly:
Navigate to Device \> High Availability \> General \> Active/Passive
Settings.
Set Passive Link State to auto.
To set Election Settings correctly:
Navigate to Device \> High Availability \> Election Settings.
Set Preemptive to be disabled.

## 4.1 Ensure 'Antivirus Update Schedule' is set to download and install updates hourly (Automated)

Level: L1

Navigate to Device \> Dynamic Updates \> Antivirus Update Schedule.
Set Action to Download and Install.
Set Recurrence to Hourly.

## 4.2 Ensure 'Applications and Threats Update Schedule' is set to download and install updates at daily or shorter intervals (Automated)

Level: L1

FINAL UPDATENavigate to Device \> Dynamic Updates \> Application and Threats
Update Schedule.
Set Action to Download and Install.
Set Recurrence to Daily, Hourly or Every 30 Minutes

## 5.1 Ensure that WildFire file size upload limits are maximized (Automated)

Level: L1

Navigate to Device \> Setup \> WildFire.
Click the General Settings edit icon.
Set the maximum size for each file type are larger than the defaults, to a size that is as
large enough to account for "large" files, but not large enough to affect performance of
the hardware.
In PAN-OS 9.x and higher, the default file sizes for WildFire are:
pe (Portable Executable) - 16MB
apk (Android Application)- 10MB
pdf (Portable Document Format) - 3072KB
ms-office (Microsoft Office) — 16384KB
jar (Packaged Java class file) — 5MB
flash (Adobe Flash) — 5MB
MacOSX (DMG/MAC-APP/MACH-O PKG files) — 10MB
archive (RAR and 7z files) — 50MB
linux (ELF files) — 50MB
script (JScript, VBScript, PowerShell, and Shell Script)- 20KB
In PAN-OS 9.x and higher, the maximum file sizes for Wildfire are:
pe (Portable Executable) - 50MB
apk (Android Application)- 50MB
pdf (Portable Document Format) - 51200KB
ms-office (Microsoft Office) — 51200KB
jar (Packaged Java class file) — 20MB
flash (Adobe Flash) — 10MB
MacOSX (DMG/MAC-APP/MACH-O PKG files) — 50MB
archive (RAR and 7z files) — 50MB
FINAL UPDATE
linux (ELF files) — 50MB
script (JScript, VBScript, PowerShell, and Shell Script)- 4096KB

## 5.2 Ensure a WildFire Analysis profile is enabled for all security policies (Automated)

Level: L1

To Set File Blocking Profile:
Navigate to Objects \> Security Profiles \> WildFire Analysis
Profile.
Create a WildFire profile that has 'Application Any', 'File Types Any', and
'Direction Both'
To Set WildFire Analysis Rules:
Navigate to Policies \> Security.
For each Security Policy Rule where the action is "Allow", Navigate to Actions
\> Profile Setting \> WildFire Analysis and set a WildFire Analysis
profile.
Group Profiles can also be used. To take this approach:
Navigate to Objects \> Security Profile Groups. Create a Security
Profile Group, and ensure that (among other settings) the Wildfire Analysis
Profile is set to the created profile.
Navigate to Policies \> Security. For each Security Policy Rule where the
action is "Allow", Navigate to Actions \> Profile Setting. Modify the
Profile Type to Group, and set the Group Profile to the created Security
Profile Group.

## 5.3 Ensure forwarding of decrypted content to WildFire is enabled (Automated)

Level: L1

Navigate to Device \> Setup \> Content-ID \> Content-ID Settings.
Set Allow forwarding of decrypted content to be checked. Note that SSL
Forward Proxy must be configured for this setting to be effective.

## 5.4 Ensure all WildFire session information settings are enabled (Automated)

Level: L1

Navigate to Device \> Setup \> WildFire \> Session Information
Settings.
Set every option to be enabled.
FINAL UPDATE

## 5.5 Ensure alerts are enabled for malicious files detected by WildFire (Automated)

Level: L1

FINAL UPDATE
From GUI, configure some combination of the following Server Profiles:
Configure the Email Server: Select Device \> Server Profiles \> Email Click
Add Enter a name for the Profile. Select the virtual system from the Location drop down
menu (if applicable) Click Add
Configure the Syslog Server: Select Device \> Server Profiles \> Syslog \>
Add Enter Name, Display Name, Syslog Server, Transport, Port,
Format, Facility Click OK Click Commit to save the configuration
Configure the SMTP Server: Select Device \> Server Profiles \> Email Select
Add, Name, Display Name, From, To, Additional Recipients,
Gateway IP or Hostname Click OK Click Commit to save the configuration
Navigate to Objects, Log Forwarding Choose Add, set the log type to "wildfire",
add the filter "(verdict neq benign)", then add log destinations for SNMP, Syslog, Email
or HTTP as required.

## 5.6 Ensure 'WildFire Update Schedule' is set to download and install updates in real-time (Automated)

Level: L1

Navigate to Device \> Dynamic Updates \> WildFire Update Schedule.
Set Recurrence is set to Real-time.

## 5.7 Choosing Wildfire public cloud region (Manual)

Level: L2

Navigate to Device \> Setup \> WildFire.
FINAL UPDATE
Navigate to the General Settings sections.
Click the General Settings edit icon.
Change the WildFire Public Cloud to your appropriate region.

## 5.8 Ensure that 'Inline Cloud Analysis' on Wildfire profiles is enabled (Manual)

Level: L1

Navigate to Objects \> Security Profiles \> Wildfire
On relevant Wildfire profile, checked Enable cloud inline analysis box.
On Inline cloud analysis tab, configure a rule to forward files with the following
settings:
Application set to Any
File Type set to PE
Direction set to Both
Action set to Block

## 6.1 Ensure that antivirus profiles are set to reset-both on all decoders except 'imap' and 'pop3' (Automated)

Level: L1

Navigate to Objects \> Security Profiles \> Antivirus.
FINAL UPDATE
Set antivirus profiles to have all decoders set to reset-both for both Action and
Wildfire Action. If imap and pop3 are required in the organization, set the imap
and pop3 decoders to alert for both Action and Wildfire Action.

## 6.2 Ensure a secure antivirus profile is applied to all relevant security policies (Manual)

Level: L1

FINAL UPDATE
Navigate to Policies \> Security . For each policy, navigate to [Policy Name]
\> Actions
Set an Antivirus profile or a Profile Group containing an AV profile for each
security policy passing traffic - regardless of protocol.

## 6.3 Ensure an anti-spyware profile is configured to block on specified spyware severity levels, categories, and threats (Automated)

Level: L1

Navigate to Objects \> Security Profiles \> Anti-Spyware. Click on existing
profile in used or create a new profile.
Navigate to Signature Policies tab. Add new policy by giving it a name Policy
Name.
Set a Policy Name exists within the anti-spyware profile that is configured to perform
the reset-both on Critical, High, and Medium Severity level, any
Category, and any Threat Name.

## 6.4 Ensure DNS sinkholing is configured on all anti-spyware profiles in use (Automated)

Level: L1

Navigate to Objects \> Security Profiles \> Anti-Spyware.
Within the each anti-spyware profile, under its DNS Policies tab, set the Signature
Source List: default-paloalto-dns should have as its Policy Action set to
sinkhole If licensed, the DNS Security should have as its Policy Action set to
sinkhole
Verify the 'Sinkhole IPv4' IP address is correct. This should be set to
sinkhole.paloaltnetworks.com, or if an internal host is set then that host IP or
FQDN should be in that field
Verify the 'Sinkhole IPv6' IP address is correct. This should be set to IPv6
Loopback IP (::1), or if an internal DNS Sinkhole host is set then that host IP or
FQDN should be in that field
Navigate to Policies \> Security Policies For each outbound security Policy, in
the Actions tab, set the Anti-Spyware setting to include the Spyware Profile
created, either explicitly or as a Group Profile

## 6.5 Ensure a secure anti-spyware profile is applied to all security policies permitting traffic to the Internet (Automated)

Level: L1

Navigate to Objects \> Security Profiles \> Anti-Spyware.
FINAL UPDATE
Also navigate to Policies \> Security.
Set one or more anti-spyware profiles to collectively apply to all inside to outside traffic
from any address to any address and any application and service.

## 6.6 Ensure a Vulnerability Protection Profile is set to block attacks against critical and high vulnerabilities, and set to default on medium, low, and informational vulnerabilities (Automated)

Level: L1

FINAL UPDATE
Navigate to Objects \> Security Profiles \> Vulnerability Protection.
Set a Vulnerability Protection Profile to block attacks against any critical or high
vulnerabilities (minimum), and to default on attacks against any medium, low, or
informational vulnerabilities.

## 6.7 Ensure a secure Vulnerability Protection Profile is applied to all security rules allowing traffic (Automated)

Level: L1

Navigate to Policies \> Security.
For each Policy, under the Actions tab, select Vulnerability Protection.
Set it to use either the 'Strict' or the 'Default' profile, or a custom profile that complies
with the organization's policies, legal and regulatory requirements.

## 6.8 Ensure that PAN-DB URL Filtering is used (Automated)

Level: L1

Navigate to Device \> Licenses.
FINAL UPDATE
Click on PAN-DB URL Filtering.
Set Active to Yes.

## 6.9 Ensure that URL Filtering uses the action of “block” or “override” on the <enterprise approved value> URL categories (Automated)

Level: L1

Navigate to Objects \> Security Profiles \> URL Filtering.
Set a URL filter so that all URL categories designated by the organization are listed.
Navigate to the Actions tab.
Set the action to Block.

## 6.10 Ensure that access to every URL is logged (Automated)

Level: L1

Navigate to Objects \> Security Profiles \> URL Filtering.
For each permitted category, set the Site Access actioun to alert

## 6.11 Ensure all HTTP Header Logging options are enabled (Automated)

Level: L1

Navigate to Objects \> Security Profiles \> URL Filtering \> URL
Filtering Profile \> URL Filtering Settings.
Set the following four settings:
a. Log container page only box is un-checked
b. Check the User-Agent box
c. Check the Referer box
d. Check the X-Forwarded-For box

## 6.12 Ensure secure URL filtering is enabled for all security policies allowing traffic to the Internet (Automated)

Level: L1

To Set URL Filtering: For each Security Profile that transits traffic to the internet,
navigate to Policies \> Security \> Security Profiles \> [Policy Name]
\> Actions.
Set a URL Filtering profile that complies with the policies of the organization is applied
to all Security Policies that transit traffic to the public internet.

## 6.13 Ensure alerting after a threshold of credit card or Social Security numbers is detected is enabled (Automated)

Level: L1

Navigate to Objects \> Custom Objects \> Data Patterns.
Create an appropriate Data Pattern that accounts for sensitive information within
your organization. In most cases this will include Credit Card Numbers, and your
jurisdiction's equivalent of Social Insurance Numbers. In many cases these can simply
be picked from the list of Predefined Patterns.
Navigate to Objects \> Security Profiles \> Data Filtering.
Create appropriate Data Filtering Profile, using the created Data Patterns.
Ensure that an Alert Threshold is set that generates alerts appropriately. A typical
starting value for Alert Threshold is 20, but this should be adjusted after
appropriate testing.

## 6.14 Ensure a secure Data Filtering profile is applied to all security policies allowing traffic to or from the Internet (Automated)

Level: L1

Navigate to Objects \> Custom Objects \> Data Patterns. Add patterns to
match the various data that you wish to monitor or make blocking decisions on.
Navigate to Objects \> Security Profiles \> Data Filtering Add a
Filtering Profile that matches the data you wish to monitor, with appropriate
values for Alert Threshold (typically 20), Block Threshold (typically 0) and Log
Serverity
Finally, apply the Filtering Profile to a Security Profile. Navigate to Policies \>
Security. Edit all appropriate policies, and for each Policy choose the Actions tab,
and add the appropriate Data Filtering Policy (either as an individual Profile
or as part of a Group Profile)

## 6.15 Ensure that a Zone Protection Profile with an enabled SYN Flood Action of SYN Cookies is attached to all untrusted zones (Automated)

Level: L1

From GUI:
Navigate to Network \> Network Profiles \> Zone Protection \> Zone
Protection Profile \> Flood Protection tab.
Check the SYN box. Set the Action dropdown to SYN Cookies Set Alert to 20000 (or
appropriate for org). Set Activate to 25000 (50% of maximum for firewall model). Set
Maximum to 1000000 (or appropriate for org)
Navigate to Network \> Zones. Open the zone facing any untrusted network, if one
does not exist create it. Set Zone Protection to the Zone Protection Profile
created.
FINAL UPDATE

## 6.16 Ensure that a Zone Protection Profile with tuned Flood Protection settings enabled for all flood types is attached to all untrusted zones (Automated)

Level: L2

In the GUI:
Navigate to Network \> Network Profiles \> Zone Protection \> Flood
Protection.
Set all settings to "enabled" with at least the default values.
Navigate to Network \> Zones, select each untrusted zone in turn, and set the Zone
Protection Profile.

## 6.17 Ensure that all zones have Zone Protection Profiles with all Reconnaissance Protection settings enabled, tuned, and set to appropriate actions (Automated)

Level: L1

Navigate to Network \> Network Profiles \> Zone Protection \> Zone
Protection Profile \> Reconnaissance Protection.
Set TCP Port Scan to enabled, its Action to block-ip, its Interval to 5, and its
Threshold to 20. For block-ip, set the "Track By" is set to source and "Duration" is
set to 600 seconds.
Set Host Sweep to enabled, its Action to block, its Interval to 10, and its Threshold
to 30.
Set UDP Port Scan to enabled, its Action to alert, its Interval to 10, and its
Threshold to 20.

## 6.18 Ensure all zones have Zone Protection Profiles that drop specially crafted packets (Automated)

Level: L1

Navigate to Network \> Network Profiles \> Zone Protection \> Zone
Protection Profile \> Packet Based Attack Protection \> TCP/IP
Drop.
Set Spoofed IP address to be checked.
Set Mismatched overlapping TCP segment to be checked.
Under IP Option Drop, set Strict Source Routing, Loose Source
Routing, and Malformed to all be checked. Additional options may also be set if
desired.

## 6.19 Ensure that User Credential Submission uses the action of “block” or “continue” on the URL categories (Automated)

Level: L1

Navigate to Objects \> Security Profiles \> URL Filtering.
Choose the Categories tab. Set the User Credential Submitting action on all
enabled URL categories is either block or continue, as appropriate to your
organization and the category.
Under the User Credential Detection tab set the User Credential
Detection value to a setting appropriate to your organization, any value except
Disabled. Set the Log Severity to a value appropriate to your organization and
your logging or SIEM solution.

## 6.20 Ensure that 'Wildfire Inline ML Action' on antivirus profiles are set to reset-both on all decoders except 'imap' and 'pop3' (Manual)

Level: L1

Navigate to Objects \> Security Profiles \> Antivirus
Set antivirus profiles to have all decoders set to reset-both for Wildfire Inline
ML Action. If imap and pop3 are required in the organization, set the imap and pop3
decoders are set to alert for Wildfire Inline ML Action.

## 6.21 Ensure that 'Wildfire Inline ML' on antivirus profiles are set to enable for all file types (Automated)

Level: L1

Navigate to Objects \> Security Profiles \> Antivirus
Go to Wildfire Inline ML tab. Set enable (inherit per-protocol
actions) for all Model on Action Setting.

## 6.22 Ensure that 'Inline Cloud Analysis' on Vulnerability Protection profiles are enabled if 'Advanced Threat Prevention' is available (Automated)

Level: L1

Navigate to Objects \> Security Profiles \> Vulnerability ProtectionFINAL UPDATE
Go to Inline Cloud Analysis tab. Tick the checkbox for Enable cloud inline
analysis. Verify that all Model action is set as alert.
Note that, firewall device certificate is used to authenticate to the Advanced Threat
Prevention inline cloud analysis service. This step is required before 'Inline Cloud
Analysis' can be used. Refer to reference for detailed guide.

## 6.23 Ensure that 'Cloud Inline Categorization' on URL Filtering profiles are enabled if 'Advanced Threat Prevention' is available (Automated)

Level: L1

Navigate to Objects \> Security Profiles \> URL Filtering
Go to Inline Categorization tab. Tick the checkbox for both Enable local
inline categorization and Enable cloud inline categorization.
FINAL UPDATE
Note that:
1. Firewall device certificate is used to authenticate to the Advanced Threat
Prevention inline cloud analysis service. This step is required before 'Inline Cloud
Analysis' can be used. Refer to reference for detailed guide.
2. 'Local Inline Categorization' can be enabled with just the URL Filtering license
(no Advanced Threat Prevention is needed).

## 6.24 Ensure that 'Inline Cloud Analysis' on Anti-Spyware profiles are enabled if 'Advanced Threat Prevention' is available (Manual)

Level: L1

FINAL UPDATE
Navigate to Objects \> Security Profiles \> Anti-Spyware
Go to Inline Cloud Analysis tab. Tick the checkbox for Enable cloud inline
analysis. Verify that all Model action is set as reset-both.
Note that, firewall device certificate is used to authenticate to the Advanced Threat
Prevention inline cloud analysis service. This step is required before Inline Cloud
Analysis can be used. Refer to reference for detailed guide.

## 6.25 Ensure that 'DNS Policies' is configured on Anti-Spyware profiles if 'DNS Security' license is available (Manual)

Level: L1

Navigate to Objects \> Security Profiles \> Anti-Spyware
Go to DNS Policies tab. Configure policy action to sinkhole for all DNS Security
categories.
On Command and control Domains category, set the packet capture option to
extended-capture.

## 7.1 Ensure application security policies exist when allowing traffic from an untrusted zone to a more trusted zone (Automated)

Level: L2

Navigate to Policies \> Security.
For all Security Policies that transit from a less trusted to a more trusted interface,
set the Application and Service values to match the exposed application. For
instance, for a web server exposed to the internet from a DMZ: Source tab: Zone set to
OUTSIDE / Address set to Any Destination tab: Zone set to DMZ / Address set to
[DMZ Host Object] Application tab: set to web-browsing Service/URL
Category tab: set Service to ether:
application-default
or:
service-http and/or service-https
FINAL UPDATE**Enhanced Security Recommendation: **
Set these values for Policies on all Interfaces, for traffic in all directions. For each
Security Policy, set the Application and Service values to match the exposed
application.

## 7.2 Ensure 'Service setting of ANY' in a security policy allowing traffic does not exist (Automated)

Level: L1

Navigate to Policies \> Security.
For each exposed host, set a Security Policy exists with:
Source tab: Zone set to OUTSIDE Address set to any
Destination tab: Zone set to DMZ / Address set to \<DMZ Host Object\>
Application tab: Application set to web-browsing (or appropriate
application)
Service tab: Service set to application-default. The value of any
should never be used

## 7.3 Ensure 'Security Policy' denying any/all traffic to/from IP addresses on Trusted Threat Intelligence Sources Exists (Automated)

Level: L1

Navigate to Policies \> Security
Create a Security Policy similar to:
General tab: Name set to Deny to Malicious IP
Source tab: Source Zone set to Any,
Destination tab: Destination Zone set to Any, Destination Address
set to Palo Alto Networks - Known malicious IP addresses,Palo
Alto Networks - High risk IP addresses, Palo Alto Networks -
Tor exit IP addresses, Palo Alto Networks - Bulletproof IP
addresses
Application tab: Application set to Any
Service/URL Category tab: Service set to Any
Actions tab: Action set to Block, Profile Type set to None
Create a Security Policy similar to:
General tab: Name set to Deny from Malicious IP
Source tab: Source Zone set to Any, Source Address set to Palo Alto
Networks - Known malicious IP addresses,Palo Alto Networks -
High risk IP addresses, Palo Alto Networks - Tor exit IP
addresses, Palo Alto Networks - Bulletproof IP addresses
Destination tab: Destination Zone set to Any
Application tab: Application set to Any
Service/URL Category tab: Service set to Any
Actions tab: Action set to Block, Profile Type set to None
Note: This recommendation requires a Palo Alto Networks "Threat Prevention License"

## 7.4 Ensure that logging is enabled on built-in default security policies (Manual)

Level: L1

Navigate to Policies \> Security
Go to default policies intrazone-default and interzone-default. On Actions
tab, enable Log at Session End on log setting.

## 8.1 Ensure 'SSL Forward Proxy Policy' for traffic destined to the Internet is configured (Automated)

Level: L1

Navigate to Policies \> Decryption. Create a Policy for all traffic destined to the
Internet. This Policy should include:
Source tab: The Source Zone and/or Source Address should include all
target internal networks. Source User should include all target internal users
Destination tab: The Destination Zone should include the untrusted
target zone (usually the internet). Destination Address is typically Any
for an internet destination.
Service/URL Category tab: all URL Category entries should be included
except financial-services, government and health-and-medicine
(this list may vary depending on your organization and its policies).
Options tab: Type set to SSL Forward Proxy

## 8.2 Ensure 'SSL Inbound Inspection' is required for all untrusted traffic destined for servers using SSL or TLS (Manual)

Level: L1

Navigate to Policies \> Decryption.
Set SSL Inbound Inspection appropriately for all untrusted traffic destined for
servers using SSL or TLS.
Navigate to Policies \> Decryption. For each service published to the internet (or
other untrusted zones), create a Policy and set the following options:
General tab: Name set to a descriptive name
Source: Source Zone set to the target zone (Internet in many cases). Source
Address set to the target address space (Any for internet traffic)
Destination tab: Destination Zone should be set to the appropriate zone,
or Any. Destination Address set to the target host address
Options tab: Type set to SSL Inbound Inspection
Note:
1. Private key of the either the Root CA cert or Intermediate Root CA should be
imported into the firewall in order for it to perform SSL decryption.
2. This private key is the same one used by the internal application (behind the
firewall).

## 8.3 Ensure that the Certificate used for Decryption is Trusted (Manual)

Level: L2

Set the CA Certificate(s):
Navigate to Device \> Certificate Management \> Certificates. Import the
appropriate CA Certificates from any internal Certificate Authorities.
Alternatively, generate a self-signed certificate for an internal CA on the firewall, and
then import the root certificate for that CA into the trusted CA list of target clients. In an
Active Directory environment this can be facilitated using a Group Policy.
Set the Certificate Profile needed for the SSL Forward Proxy:
Navigate to Device \> Certificate Management \> Certificate
Profile.
Set the decryption profile to include the settings described in the SSL Forward Proxy
guidance in this document
