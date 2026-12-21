# Remediation steps - CIS Microsoft Intune for Windows 11 Benchmark v5.0.1

The scripts in this folder set registry values. This file has the steps for every recommendation, including password policy, user rights, audit policy and the other settings the scripts leave out.

## 1.1 Ensure 'Allow Cortana Above Lock' is set to 'Block' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Block.
Above Lock\Allow Cortana Above Lock

## 1.2 Ensure 'Allow Toasts' is set to 'Block' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Block.
Above Lock\Allow Toast

## 4.1.3.1 Ensure 'Prevent enabling lock screen camera' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled.
Administrative Templates\Control Panel\Personalization\Prevent enabling lock screen
camera

## 4.1.3.2 Ensure 'Prevent enabling lock screen slide show' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled.
Administrative Templates\Control Panel\Personalization\Prevent enabling lock screen
slide show

## 4.4.1 Ensure 'Apply UAC restrictions to local accounts on network logons' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled.
Administrative Templates\MS Security Guide\Apply UAC restrictions to local accounts
on network logons

## 4.4.2 Ensure 'Configure SMB v1 client driver' is set to 'Enabled: Disable driver (recommended)' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled: Disable driver (recommended).
Administrative Templates\MS Security Guide\Configure SMB v1 client driver

## 4.4.3 Ensure 'Configure SMB v1 server' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Disabled.
Administrative Templates\MS Security Guide\Configure SMB v1 server

## 4.4.4 Ensure 'Enable Structured Exception Handling Overwrite Protection (SEHOP)' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled.
Administrative Templates\MS Security Guide\Enable Structured Exception Handling
Overwrite Protection (SEHOP)
More information is available at MSKB 956607: How to enable Structured Exception
Handling Overwrite Protection (SEHOP) in Windows operating systems

## 4.4.5 Ensure 'WDigest Authentication' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Disabled.
Administrative Templates\MS Security Guide\WDigest Authentication (disabling may
require KB2871997)

## 4.5.1 Ensure 'MSS: (AutoAdminLogon) Enable Automatic Logon (not recommended)' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to `Disabled.
Administrative Templates\MSS (Legacy)\MSS: (AutoAdminLogon) Enable Automatic Logon
(not recommended)

## 4.5.2 Ensure 'MSS: (DisableIPSourceRouting IPv6) IP source routing protection level (protects against packet spoofing)' is set to 'Enabled: Highest protection, source routing is completely disabled' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled: Highest protection, source routing is
completely disabled.
Administrative Templates\MSS (Legacy)\MSS: (DisableIPSourceRouting IPv6) IP source
routing protection level (protects against packet spoofing)

## 4.5.3 Ensure 'MSS: (DisableIPSourceRouting) IP source routing protection level (protects against packet spoofing)' is set to 'Enabled: Highest protection, source routing is completely disabled' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled: Highest protection, source routing is
completely disabled.
Administrative Templates\MSS (Legacy)\MSS: (DisableIPSourceRouting) IP source
routing protection level (protects against packet spoofing)

## 4.5.4 Ensure 'MSS: (DisableSavePassword) Prevent the dial-up password from being saved (recommended)' is set to 'Enabled' (Automated)

Level: L2

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled.
Administrative Templates\MSS (Legacy)\MSS:(DisableSavePassword) Prevent the dial-up
password from being saved (recommended)

## 4.5.5 Ensure 'MSS: (EnableICMPRedirect) Allow ICMP redirects to override OSPF generated routes' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Disabled.
Administrative Templates\MSS (Legacy)\MSS: (EnableICMPRedirect) Allow ICMP
redirects to override OSPF generated routes

## 4.5.6 Ensure 'MSS: (KeepAliveTime) How often keep-alive packets are sent in milliseconds' is set to 'Enabled: 300,000 or 5 minutes (recommended)' (Automated)

Level: L2

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled: 300,000 or 5 minutes (recommended).
Administrative Templates\MSS (Legacy)\MSS: (KeepAliveTime) How often keep-alive
packets are sent in milliseconds

## 4.5.7 Ensure 'MSS: (NoNameReleaseOnDemand) Allow the computer to ignore NetBIOS name release requests except from WINS servers' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled.
Administrative Templates\MSS (Legacy)\MSS: (NoNameReleaseOnDemand) Allow the
computer to ignore NetBIOS name release requests except from WINS servers

## 4.5.8 Ensure 'MSS: (PerformRouterDiscovery) Allow IRDP to detect and configure Default Gateway addresses (could lead to DoS)' is set to 'Disabled' (Automated)

Level: L2

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Disabled.
Administrative Templates\MSS (Legacy)\MSS: (PerformRouterDiscovery) Allow IRDP to
detect and configure Default Gateway addresses (could lead to DoS)

## 4.5.9 Ensure 'MSS: (SafeDllSearchMode) Enable Safe DLL search mode (recommended)' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled.
Administrative Templates\MSS (Legacy)\MSS: (SafeDllSearchMode) Enable Safe DLL
search mode (recommended)

## 4.5.10 Ensure 'MSS: (TcpMaxDataRetransmissions IPv6) How many times unacknowledged data is retransmitted' is set to 'Enabled: 3' (Automated)

Level: L2

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled: 3.
Administrative Templates\MSS (Legacy)\MSS:(TcpMaxDataRetransmissions IPv6) How many
times unacknowledged data is retransmitted

## 4.5.11 Ensure 'MSS: (TcpMaxDataRetransmissions) How many times unacknowledged data is retransmitted' is set to 'Enabled: 3' (Automated)

Level: L2

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled: 3.
Administrative Templates\MSS (Legacy)\MSS:(TcpMaxDataRetransmissions) How many
times unacknowledged data is retransmitted

## 4.5.12 Ensure 'MSS: (WarningLevel) Percentage threshold for the security event log at which the system will generate a warning' is set to 'Enabled: 90% or less' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled: 90% or less.
Administrative Templates\MSS (Legacy)\MSS: (WarningLevel) Percentage threshold for
the security event log at which the system will generate a warning

## 4.6.4.1 Ensure 'Turn off multicast name resolution' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled.
Administrative Templates\Network\DNS Client\Turn off multicast name resolution

## 4.6.8.1 Ensure 'Turn on Mapper I/O (LLTDIO) driver' is set to 'Disabled' (Automated)

Level: L2

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Disabled.
Administrative Templates\Network\Link-Layer Topology Discovery\Turn on Mapper I/O
(LLTDIO) driver

## 4.6.8.2 Ensure 'Turn on Responder (RSPNDR) driver' is set to 'Disabled' (Automated)

Level: L2

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Disabled.
Administrative Templates\Network\Link-Layer Topology Discovery\Turn on Responder

## 4.6.9.1 Ensure 'Prohibit installation and configuration of Network Bridge on your DNS domain network' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled.
Administrative Templates\Network\Network Connections\Prohibit installation and
configuration of Network Bridge on your DNS domain network

## 4.6.9.2 Ensure 'Prohibit use of Internet Connection Sharing on your DNS domain network' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled.
Administrative Templates\Network\Network Connections\Prohibit use of Internet
Connection Sharing on your DNS domain network

## 4.6.9.3 Ensure 'Require domain users to elevate when setting a network's location' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled.
Administrative Templates\Network\Network Connections\Require domain users to
elevate when setting a network's location

## 4.6.11.1 Ensure 'Hardened UNC Paths' is set to 'Enabled, with "Require Mutual Authentication", "Require Integrity", and “Require Privacy” set for all NETLOGON and SYSVOL shares' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled with the following paths configured, at a minimum:
\\*\NETLOGON RequireMutualAuthentication=1, RequireIntegrity=1,
RequirePrivacy=1
\\*\SYSVOL RequireMutualAuthentication=1, RequireIntegrity=1,
RequirePrivacy=1
Administrative Templates\Network\Network Provider\Hardened UNC Paths

## 4.6.17.1 Ensure 'Configuration of wireless settings using Windows Connect Now' is set to 'Disabled' (Automated)

Level: L2

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Disabled.
Administrative Templates\Network\Windows Connect Now\Configuration of wireless
settings using Windows Connect Now

## 4.6.17.2 Ensure 'Prohibit access of the Windows Connect Now wizards' is set to 'Enabled' (Automated)

Level: L2

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled.
Administrative Templates\Network\Windows Connect Now\Prohibit access of the Windows
Connect Now wizards

## 4.6.18.1 Ensure 'Minimize the number of simultaneous connections to the Internet or a Windows Domain' is set to 'Enabled: 3 = Prevent Wi-Fi when on Ethernet' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled: 3 = Prevent Wi-Fi when on Ethernet.
Administrative Templates\Network\Windows Connection Manager\Minimize the number of
simultaneous connections to the Internet or a Windows Domain

## 4.6.18.2 Ensure 'Prohibit connection to non-domain networks when connected to domain authenticated network' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled.
Administrative Templates\Network\Windows Connection Manager\Prohibit connection to
non-domain networks when connected to domain authenticated network

## 4.7.1 Ensure 'Allow Print Spooler to accept client connections' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Disabled.
Administrative Templates\Printers\Allow Print Spooler to accept client connections

## 4.7.2 Ensure 'Configure Redirection Guard: Redirection Guard Options' is set to 'Enabled: Redirection Guard Enabled' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled: Redirection Guard Enabled:
Administrative Templates\Printers\Configure Redirection Guard: Redirection Guard
Options

## 4.7.3 Ensure 'Configure RPC connection settings: Protocol to use for outgoing RPC connections' is set to 'Enabled: RPC over TCP' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled: RPC over TCP:
Administrative Templates\Printers\Configure RPC connection settings: Protocol to
use for outgoing RPC connections

## 4.7.4 Ensure 'Configure RPC connection settings: Use authentication for outgoing RPC connections' is set to 'Enabled: Default' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled: Default:
Administrative Templates\Printers\Configure RPC connection settings: Use
authentication for outgoing RPC connections

## 4.7.5 Ensure 'Configure RPC listener settings: Authentication protocol to use for incoming RPC connections:' is set to 'Enabled: Negotiate' or higher (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled: Negotiate or higher:
Administrative Templates\Printers\Configure RPC listener settings: Configure
protocol options for incoming RPC connections

## 4.7.6 Ensure 'Configure RPC listener settings: Protocols to allow for incoming RPC connections' is set to 'Enabled: RPC over TCP' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled: RCP over TCP:
Administrative Templates\Printers\Configure RPC listener settings: Configure
protocol options for incoming RPC connections

## 4.7.7 Ensure 'Configure RPC over TCP port: RPC over TCP port:' is set to 'Enabled: 0' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled: 0:
Administrative Templates\Printers\Configure RPC over TCP port: RPC over TCP port

## 4.7.8 Ensure 'Limits print driver installation to Administrators' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled.
Administrative Templates\Printers\Limits print driver installation to
Administrators

## 4.7.9 Ensure 'Manage processing of Queue-specific files: Manage processing of Queue-Specific files' is set to 'Enabled: Limit Queue-specific files to Color profiles' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled: Limit Queue-specific files to Color
profiles:
Administrative Templates\Printers\Manage processing of Queue-specific files: Manage
processing of Queue-specific files

## 4.7.10 Ensure 'Point and Print Restrictions: When installing drivers for a new connection' is set to 'Enabled: Show warning and elevation prompt' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled: Show warning and elevation prompt.
Administrative Templates\Printers\Point and Print Restrictions: When installing
drivers for a new connection

## 4.7.11 Ensure 'Point and Print Restrictions: When updating drivers for an existing connection' is set to 'Enabled: Show warning and elevation prompt' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled: Show warning and elevation prompt.
Administrative Templates\Printers\Point and Print Restrictions: When updating
drivers for an existing connection

## 4.10.4.1 Ensure 'Include command line in process creation events' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled.
Administrative Templates\System\Audit Process Creation\Include command line in
process creation events

## 4.10.5.1 Ensure 'Encryption Oracle Remediation' is set to 'Enabled: Force Updated Clients' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled: Force Updated Clients.
Administrative Templates\System\Credentials Delegation\Encryption Oracle
Remediation

## 4.10.5.2 Ensure 'Remote host allows delegation of non-exportable credentials' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled.
Administrative Templates\System\Credentials Delegation\Remote host allows
delegation of non-exportable credentials

## 4.10.9.1.1 Ensure 'Prevent installation of devices using drivers that match these device setup classes' is set to 'Enabled' (Automated)

Level: BL

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled.
Administrative Templates\System\Device Installation\Device Installation
Restrictions\Prevent installation of devices using drivers that match these device
setup classes

## 4.10.9.1.2 Ensure 'Prevent installation of devices using drivers that match these device setup classes: Also apply to matching devices that are already installed.' is set to 'True' (checked) (Automated)

Level: BL

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled, and check the Also apply to matching
devices that are already installed. button.
Administrative Templates\System\Device Installation\Device Installation
Restrictions\Prevent installation of devices using drivers that match these device
setup classes

## 4.10.9.1.3 Ensure 'Prevent installation of devices using drivers that match these device setup classes: Prevent installation of devices using drivers for these device setup' is set to 'IEEE 1394 device setup classes' (Automated)

Level: BL

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled, and add {d48179be-ec20-11d1-b6b8-
00c04fa372a7}, {7ebefbc0-3200-11d2-b4c2-00a0C9697d07}, {c06ff265-
ae09-48f0-812c-16753d7cba83}, and {6bdd1fc1-810f-11d0-bec7-
08002be2092f} to the device setup classes list.
Administrative Templates\System\Device Installation\Device Installation
Restrictions\Prevent installation of devices using drivers that match these device
setup classes

## 4.10.9.2 Ensure 'Prevent automatic download of applications associated with device metadata' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled.
Administrative Templates\System\Device Installation\Prevent device metadata
retrieval from the Internet

## 4.10.13.1 Ensure 'Boot-Start Driver Initialization Policy' is set to 'Enabled: Good, unknown and bad but critical' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled: `Good, unknown and bad but critical.
Administrative Templates\System\Early Launch Antimalware\Boot-Start Driver
Initialization Policy

## 4.10.19.1 Ensure 'Continue experiences on this device' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Disabled.
Administrative Templates\System\Group Policy\Continue experiences on this device

## 4.10.20.1.1 Ensure 'Turn off access to the Store' is set to 'Enabled' (Automated)

Level: L2

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled.
Administrative Templates\System\Internet Communication Management\Internet
Communication settings\Turn off access to the Store

## 4.10.20.1.2 Ensure 'Turn off downloading of print drivers over HTTP' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled.
Administrative Templates\System\Internet Communication Management\Internet
Communication settings\Turn off downloading of print drivers over HTTP

## 4.10.20.1.3 Ensure 'Turn off Help Experience Improvement Program (User)' is set to 'Enabled' (Automated)

Level: L2

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled.
Administrative Templates\System\Internet Communication Management\Internet
Communication Settings\Turn off Help Experience Improvement Program

## 4.10.20.1.4 Ensure 'Turn off Internet Connection Wizard if URL connection is referring to Microsoft.com' is set to 'Enabled' (Automated)

Level: L2

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled.
Administrative Templates\System\Internet Communication Management\Internet
Communication settings\Turn off Internet Connection Wizard if URL connection is
referring to Microsoft.com

## 4.10.20.1.5 Ensure 'Turn off Internet download for Web publishing and online ordering wizards' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled.
Administrative Templates\System\Internet Communication Management\Internet
Communication settings\Turn off Internet download for Web publishing and online
ordering wizards

## 4.10.20.1.6 Ensure 'Turn off printing over HTTP' is set to 'Enabled' (Automated)

Level: L2

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled.
Administrative Templates\System\Internet Communication Management\Internet
Communication settings\Turn off printing over HTTP

## 4.10.20.1.7 Ensure 'Turn off Registration if URL connection is referring to Microsoft.com' is set to 'Enabled' (Automated)

Level: L2

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled.
Administrative Templates\System\Internet Communication Management\Internet
Communication settings\Turn off Registration if URL connection is referring to
Microsoft.com

## 4.10.20.1.8 Ensure 'Turn off Search Companion content file updates' is set to 'Enabled' (Automated)

Level: L2

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled.
Administrative Templates\System\Internet Communication Management\Internet
Communication settings\Turn off Search Companion content file updates

## 4.10.20.1.9 Ensure 'Turn off the "Order Prints" picture task' is set to 'Enabled' (Automated)

Level: L2

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled.
Administrative Templates\System\Internet Communication Management\Internet
Communication settings\Turn off the "Order Prints" picture task

## 4.10.20.1.10 Ensure 'Turn off the "Publish to Web" task for files and folders' is set to 'Enabled' (Automated)

Level: L2

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled.
Administrative Templates\System\Internet Communication Management\Internet
Communication settings\Turn off the "Publish to Web" task for files and folders

## 4.10.20.1.11 Ensure 'Turn off the Windows Messenger Customer Experience Improvement Program' is set to 'Enabled' (Automated)

Level: L2

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled.
Administrative Templates\System\Internet Communication Management\Internet
Communication settings\Turn off the Windows Messenger Customer Experience
Improvement Program

## 4.10.20.1.12 Ensure 'Turn off Windows Customer Experience Improvement Program' is set to 'Enabled' (Automated)

Level: L2

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled.
Administrative Templates\System\Internet Communication Management\Internet
Communication settings\Turn off Windows Customer Experience Improvement Program

## 4.10.20.1.13 Ensure 'Turn off Windows Error Reporting' is set to 'Enabled' (Automated)

Level: L2

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled.
Administrative Templates\System\Internet Communication Management\Internet
Communication settings\Turn off Windows Error Reporting

## 4.10.23.1 Ensure 'Support device authentication using certificate' is set to 'Enabled: Automatic' (Automated)

Level: L2

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled: Automatic.
Administrative Templates\System\Kerberos\Support device authentication using
certificate

## 4.10.24.1 Ensure 'Allow Custom SSPs and APs to be loaded into LSASS' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Disabled:
System > Local Security Authority\Allow Custom SSPs and APs to be loaded into LSASS

## 4.10.25.1 Ensure 'Disallow copying of user input methods to the system account for sign-in' is set to 'Enabled' (Automated)

Level: L2

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled.
Administrative Templates\System\Locale Services\Disallow copying of user input
methods to the system account for sign-in

## 4.10.26.1 Ensure 'Block user from showing account details on sign-in' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled.
Administrative Templates\System\Logon\Block user from showing account details on
sign-in

## 4.10.26.2 Ensure 'Do not display network selection UI' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled.
Administrative Templates\System\Logon\Do not display network selection UI

## 4.10.26.3 Ensure 'Do not enumerate connected users on domain- joined computers' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled.
Administrative Templates\System\Logon\Do not enumerate connected users on domain-
joined computers

## 4.10.26.4 Ensure 'Enumerate local users on domain-joined computers' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Disabled.
Administrative Templates\System\Logon\Enumerate local users on domain-joined
computers

## 4.10.26.5 Ensure 'Turn off app notifications on the lock screen' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled.
Administrative Templates\System\Logon\Turn off app notifications on the lock screen

## 4.10.26.6 Ensure 'Turn off picture password sign-in' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled.
Administrative Templates\System\Logon\Turn off picture password sign-in

## 4.10.26.7 Ensure 'Turn on convenience PIN sign-in' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Disabled.
Administrative Templates\System\Logon\Turn on convenience PIN sign-in

## 4.10.29.5.1 Ensure 'Require a password when a computer wakes (on battery)' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled.
Administrative Templates\System\Power Management\Sleep Settings\Require a password
when a computer wakes (on battery)

## 4.10.29.5.2 Ensure 'Require a password when a computer wakes (plugged in)' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled.
Administrative Templates\System\Power Management\Sleep Settings\Require a password
when a computer wakes (plugged in)

## 4.10.30.1 Ensure 'Configure Offer Remote Assistance' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Disabled.
Administrative Templates\System\Remote Assistance\Configure Offer Remote Assistance

## 4.10.30.2 Ensure 'Configure Solicited Remote Assistance' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Disabled.
Administrative Templates\System\Remote Assistance\Configure Solicited Remote
Assistance

## 4.10.31.1 Ensure 'Enable RPC Endpoint Mapper Client Authentication' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled.
Administrative Templates\System\Remote Procedure Call\Enable RPC Endpoint Mapper
Client Authentication

## 4.10.31.2 Ensure 'Restrict Unauthenticated RPC clients' is set to 'Enabled: Authenticated' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled: Authenticated.
Administrative Templates\System\Remote Procedure Call\Restrict Unauthenticated RPC
clients

## 4.10.40.5.1 Ensure 'Microsoft Support Diagnostic Tool: Turn on MSDT interactive communication with support provider' is set to 'Disabled' (Automated)

Level: L2

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Disabled.
Administrative Templates\System\Troubleshooting and Diagnostics\Microsoft Support
Diagnostic Tool\Microsoft Support Diagnostic Tool: Turn on MSDT interactive
communication with support provider

## 4.10.44.1.1 Ensure 'Enable Windows NTP Client' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled.
Administrative Templates\System\Windows Time Service\Time Providers\Enable Windows
NTP Client

## 4.10.44.1.2 Ensure 'Enable Windows NTP Server' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Disabled.
Administrative Templates\System\Windows Time Service\Time Providers\Enable Windows
NTP Server

## 4.11.3.1 Ensure 'Allow Microsoft accounts to be optional' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled.
Administrative Templates\Windows Components\App runtime\Allow Microsoft accounts to
be optional

## 4.11.3.2 Ensure 'Block launching Universal Windows apps with Windows Runtime API access from hosted content.' is set to 'Enabled' (Automated)

Level: L2

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled.
Administrative Templates\Windows Components\App runtime\Block launching Universal
Windows apps with Windows Runtime API access from hosted content.
Note: A reboot may be required after the setting is applied.

## 4.11.5.1 Ensure 'Do not preserve zone information in file attachments (User)' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Disabled.
Administrative Templates\Windows Components\Attachment Manager\Do not preserve zone
information in file attachments (User)

## 4.11.5.2 Ensure 'Notify antivirus programs when opening attachments (User)' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled.
Administrative Templates\Windows Components\Attachment Manager\Notify antivirus
programs when opening attachments (User)

## 4.11.6.1 Ensure 'Disallow Autoplay for non-volume devices' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled.
Administrative Templates\Windows Components\AutoPlay Policies\Disallow Autoplay for
non-volume devices

## 4.11.6.2 Ensure 'Set the default behavior for AutoRun' is set to 'Enabled: Do not execute any autorun commands' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled: Do not execute any autorun commands.
Administrative Templates\Windows Components\AutoPlay Policies\Set the default
behavior for AutoRun

## 4.11.6.3 Ensure 'Turn off Autoplay' is set to 'Enabled: All drives' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled: All drives.
Administrative Templates\Windows Components\AutoPlay Policies\Turn off Autoplay

## 4.11.7.1.1 Ensure 'Choose how BitLocker-protected fixed drives can be recovered' is set to 'Enabled' (Automated)

Level: BL

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled.
Administrative Templates\Windows Components\BitLocker Drive Encryption\Fixed Data
Drives\Choose how BitLocker-protected fixed drives can be recovered

## 4.11.7.1.2 Ensure 'Choose how BitLocker-protected fixed drives can be recovered: Recovery Key' is set to 'Enabled: Allow 256-bit recovery key' (Automated)

Level: BL

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled: Allow 256-bit recovery key.
Administrative Templates\Windows Components\BitLocker Drive Encryption\Fixed Data
Drives\Choose how BitLocker-protected fixed drives can be recovered: Recovery Key

## 4.11.7.1.3 Ensure 'Choose how BitLocker-protected fixed drives can be recovered: Recovery Password' is set to 'Enabled: Allow 48-digit recovery password' (Automated)

Level: BL

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled: Allow 48-digit recovery password.
Administrative Templates\Windows Components\BitLocker Drive Encryption\Fixed Data
Drives\Choose how BitLocker-protected fixed drives can be recovered: Recovery
Password

## 4.11.7.1.4 Ensure 'Choose how BitLocker-protected fixed drives can be recovered: Allow data recovery agent' is set to 'Enabled: True' (Automated)

Level: BL

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled: True.
Administrative Templates\Windows Components\BitLocker Drive Encryption\Fixed Data
Drives\Choose how BitLocker-protected fixed drives can be recovered: Allow data
recovery agent

## 4.11.7.1.5 Ensure 'Choose how BitLocker-protected fixed drives can be recovered: Configure storage of BitLocker recovery information to AD DS' is set to 'Enabled: Backup recovery passwords and key packages' (Automated)

Level: BL

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled: Backup recovery passwords and key
packages.
Administrative Templates\Windows Components\BitLocker Drive Encryption\Fixed Data
Drives\Choose how BitLocker-protected fixed drives can be recovered: Configure
storage of BitLocker recovery information to AD DS:

## 4.11.7.1.6 Ensure 'Choose how BitLocker-protected fixed drives can be recovered: Do not enable BitLocker until recovery information is stored to AD DS for fixed data drives' is set to 'Enabled: False' (Automated)

Level: BL

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled: False.
Administrative Templates\Windows Components\BitLocker Drive Encryption\Fixed Data
Drives\Choose how BitLocker-protected fixed drives can be recovered: Do not enable
BitLocker until recovery information is stored to AD DS for fixed data drives

## 4.11.7.1.7 Ensure 'Choose how BitLocker-protected fixed drives can be recovered: Omit recovery options from the BitLocker setup wizard' is set to 'Enabled: True' (Automated)

Level: BL

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled: True.
Administrative Templates\Windows Components\BitLocker Drive Encryption\Fixed Data
Drives\Choose how BitLocker-protected fixed drives can be recovered: Omit recovery
options from the BitLocker setup wizard

## 4.11.7.1.8 Ensure 'Choose how BitLocker-protected fixed drives can be recovered: Save BitLocker recovery information to AD DS for fixed data drives' is set to 'Enabled: False' (Automated)

Level: BL

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled: False.
Administrative Templates\Windows Components\BitLocker Drive Encryption\Fixed Data
Drives\Choose how BitLocker-protected fixed drives can be recovered: Save BitLocker
recovery information to AD DS for fixed data drives

## 4.11.7.2.1 Ensure 'Choose how BitLocker-protected operating system drives can be recovered' is set to 'Enabled' (Automated)

Level: BL

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled.
Administrative Templates\Windows Components\BitLocker Drive Encryption\Operating
System Drives\Choose how BitLocker-protected operating system drives can be
recovered

## 4.11.7.2.2 Ensure 'Choose how BitLocker-protected operating system drives can be recovered: Recovery Key' is set to 'Enabled: Do not allow 256-bit recovery key' (Automated)

Level: BL

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled: Do not allow 256-bit recovery key.
Administrative Templates\Windows Components\BitLocker Drive Encryption\Operating
System Drives\Choose how BitLocker-protected operating system drives can be
recovered: Recovery Key

## 4.11.7.2.3 Ensure 'Choose how BitLocker-protected operating system drives can be recovered: Recovery Password' is set to 'Enabled: Require 48-digit recovery password' (Automated)

Level: BL

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled: Require 48-digit recovery password.
Administrative Templates\Windows Components\BitLocker Drive Encryption\Operating
System Drives\Choose how BitLocker-protected operating system drives can be
recovered: Recovery Password

## 4.11.7.2.4 Ensure 'Choose how BitLocker-protected operating system drives can be recovered: Allow data recovery agent' is set to 'Enabled: False' (Automated)

Level: BL

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled: False.
Administrative Templates\Windows Components\BitLocker Drive Encryption\Operating
System Drives\Choose how BitLocker-protected operating system drives can be
recovered: Allow data recovery agent

## 4.11.7.2.5 Ensure 'Choose how BitLocker-protected operating system drives can be recovered: Configure storage of BitLocker recovery information to AD DS:' is set to 'Enabled: Store recovery passwords and key packages' (Automated)

Level: BL

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled: Store recovery passwords and key
packages.
Administrative Templates\Windows Components\BitLocker Drive Encryption\Operating
System Drives\Choose how BitLocker-protected operating system drives can be
recovered: Configure storage of BitLocker recovery information to AD DS:

## 4.11.7.2.6 Ensure 'Choose how BitLocker-protected operating system drives can be recovered: Do not enable BitLocker until recovery information is stored to AD DS for operating system drives' is set to 'Enabled: True' (Automated)

Level: BL

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled: True.
Administrative Templates\Windows Components\BitLocker Drive Encryption\Operating
System Drives\Choose how BitLocker-protected operating system drives can be
recovered: Do not enable BitLocker until recovery information is stored to AD DS
for operating system drives

## 4.11.7.2.7 Ensure 'Choose how BitLocker-protected operating system drives can be recovered: Omit recovery options from the BitLocker setup wizard' is set to 'Enabled: True' (Automated)

Level: BL

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled: True.
Administrative Templates\Windows Components\BitLocker Drive Encryption\Operating
System Drives\Choose how BitLocker-protected operating system drives can be
recovered: Omit recovery options from the BitLocker setup wizard

## 4.11.7.2.8 Ensure 'Choose how BitLocker-protected operating system drives can be recovered: Save BitLocker recovery information to AD DS for operating system drives' is set to 'Enabled: True' (Automated)

Level: BL

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled: True.
Administrative Templates\Windows Components\BitLocker Drive Encryption\Operating
System Drives\Choose how BitLocker-protected operating system drives can be
recovered: Do not enable BitLocker until recovery information is stored to AD DS
for operating system drives

## 4.11.7.2.9 Ensure 'Enforce drive encryption type on operating system drives: Select the encryption type: (Device)' is set to 'Enabled: Used Space Only encryption' or 'Enabled: Full encryption' (Automated)

Level: BL

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Used Space Only encryption or Full encryption.
Administrative Templates\Windows Components\BitLocker Drive Encryption\Operating
System Drives\Enforce drive encryption type on operating system drives: Select the
encryption type: (Device)

## 4.11.7.3.1 Ensure 'Deny write access to removable drives not protected by BitLocker' is set to 'Enabled' (Automated)

Level: BL

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled.
Administrative Templates\Windows Components\BitLocker Drive Encryption\Removable
Data Drives\Deny write access to removable drives not protected by BitLocker

## 4.11.7.3.2 Ensure 'Deny write access to removable drives not protected by BitLocker: Do not allow write access to devices configured in another organization' is set to 'Enabled: False' (Automated)

Level: BL

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled: False.
Administrative Templates\Windows Components\BitLocker Drive Encryption\Removable
Data Drives\Deny write access to removable drives not protected by BitLocker: Do
not allow write access to devices configured in another organization

## 4.11.7.4 Ensure 'Choose drive encryption method and cipher strength (Windows 10 [Version 1511] and later): Select the encryption method for fixed data drives' is set to 'XTS-AES 128-bit (default)' or 'XTS-AES 256-bit' (Automated)

Level: BL

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to XTS-AES 128-bit (default) or XTS-AES 256-bit.
Administrative Templates\Windows Components\BitLocker Drive Encryption\Choose drive
encryption method and cipher strength (Windows 10 [Version 1511] and later)\Select
the encryption method for fixed data drives

## 4.11.7.5 Ensure 'Choose drive encryption method and cipher strength (Windows 10 [Version 1511] and later): Select the encryption method for operating system drives' is set to 'XTS-AES 128-bit (default)' or 'XTS-AES 256-bit' (Automated)

Level: BL

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to XTS-AES 128-bit (default) or XTS-AES 256-bit.
Administrative Templates\Windows Components\BitLocker Drive Encryption\Choose drive
encryption method and cipher strength (Windows 10 [Version 1511] and later)\Select
the encryption method for operating system drives:

## 4.11.7.6 Ensure 'Choose drive encryption method and cipher strength (Windows 10 [Version 1511] and later): Select the encryption method for removable data drives' is set to 'XTS-AES 128-bit' or higher (Automated)

Level: BL

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to: XTS-AES 128-bit or XTS-AES 256-bit.
Administrative Templates\Windows Components\BitLocker Drive Encryption\Choose drive
encryption method and cipher strength (Windows 10 [Version 1511] and later)\Select
the encryption method for removable data drives:

## 4.11.8.1 Ensure 'Do not display the password reveal button' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled.
Administrative Templates\Windows Components\Credential User Interface\Do not
display the password reveal button

## 4.11.8.2 Ensure 'Enumerate administrator accounts on elevation' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Disabled.
Administrative Templates\Windows Components\Credential User Interface\Enumerate
administrator accounts on elevation

## 4.11.8.3 Ensure 'Prevent the use of security questions for local accounts' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled.
Administrative Templates\Windows Components\Credential User Interface\Prevent the
use of security questions for local accounts

## 4.11.10.1 Ensure 'Enable App Installer Experimental Features' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Disabled:
Administrative Templates\Windows Components\Desktop App Installer\Enable App
Installer Experimental Features

## 4.11.10.2 Ensure 'Enable App Installer Hash Override' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Disabled:
Administrative Templates\Windows Components\Desktop App Installer\Enable App
Installer Hash Override

## 4.11.10.3 Ensure 'Enable App Installer ms-appinstaller protocol' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Disabled:
Administrative Templates\Windows Components\Desktop App Installer\Enable App
Installer ms-appinstaller protocol

## 4.11.15.1.1 Ensure 'Control Event Log behavior when the log file reaches its maximum size' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Disabled.
Administrative Templates\Windows Components\Event Log Service\Application\Control
Event Log behavior when the log file reaches its maximum size

## 4.11.15.1.2 Ensure 'Specify the maximum log file size (KB)' is set to 'Enabled: 32,768 or greater' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled: 32,768 or greater.
Administrative Templates\Windows Components\Event Log Service\Application\Specify
the maximum log file size (KB)

## 4.11.15.2.1 Ensure 'Control Event Log behavior when the log file reaches its maximum size' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Disabled.
Administrative Templates\Windows Components\Event Log Service\Security\Control
Event Log behavior when the log file reaches its maximum size

## 4.11.15.2.2 Ensure 'Specify the maximum log file size (KB)' is set to 'Enabled: 196,608 or greater' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled: 196,608 or greater.
Administrative Templates\Windows Components\Event Log Service\Security\Specify the
maximum log file size (KB)

## 4.11.15.3.1 Ensure 'Control Event Log behavior when the log file reaches its maximum size' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Disabled.
Administrative Templates\Windows Components\Event Log Service\Setup\Control Event
Log behavior when the log file reaches its maximum size

## 4.11.15.3.2 Ensure 'Specify the maximum log file size (KB)' is set to 'Enabled: 32,768 or greater' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled: 32,768 or greater.
Administrative Templates\Windows Components\Event Log Service\Setup\Specify the
maximum log file size (KB)

## 4.11.15.4.1 Ensure 'Control Event Log behavior when the log file reaches its maximum size' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Disabled.
Administrative Templates\Windows Components\Event Log Service\System\Control Event
Log behavior when the log file reaches its maximum size

## 4.11.15.4.2 Ensure 'Specify the maximum log file size (KB)' is set to 'Enabled: 32,768 or greater' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled: 32,768 or greater.
Administrative Templates\Windows Components\Event Log Service\System\Specify the
maximum log file size (KB)

## 4.11.18.1 Ensure 'Configure Windows Defender SmartScreen' is set to 'Enabled: Warn and prevent bypass' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled: Warn and prevent bypass.
Administrative Templates\Windows Components\File Explorer\Configure Windows
Defender SmartScreen

## 4.11.18.2 Ensure 'Turn off Data Execution Prevention for Explorer' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Disabled.
Administrative Templates\Windows Components\File Explorer\Turn off Data Execution
Prevention for Explorer

## 4.11.18.3 Ensure 'Turn off heap termination on corruption' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Disabled.
Administrative Templates\Windows Components\File Explorer\Turn off heap termination
on corruption

## 4.11.18.4 Ensure 'Turn off shell protocol protected mode' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Disabled.
Administrative Templates\Windows Components\File Explorer\Turn off shell protocol
protected mode

## 4.11.27.1 Ensure 'Block all consumer Microsoft account user authentication' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled.
Administrative Templates\Windows Components\Microsoft accounts\Block all consumer
Microsoft account user authentication

## 4.11.30.1 Ensure 'Prevent users from sharing files within their profile. (User)' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled.
Administrative Templates\Windows Components\Network Sharing\Prevent users from
sharing files within their profile. (User)

## 4.11.34.1 Ensure 'Turn off Push To Install service' is set to 'Enabled' (Automated)

Level: L2

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled.
Administrative Templates\Windows Components\Push to Install\Turn off Push To
Install service

## 4.11.35.3.2 Ensure 'Do not allow passwords to be saved' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled.
Administrative Templates\Windows Components\Remote Desktop Services\Remote Desktop
Connection Client\Do not allow passwords to be saved

## 4.11.35.4.2.1 Ensure 'Allow users to connect remotely by using Remote Desktop Services' is set to 'Disabled' (Automated)

Level: L2

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Disabled.
Administrative Templates\Windows Components\Remote Desktop Services\Remote Desktop
Session Host\Connections\Allow users to connect remotely by using Remote Desktop
Services

## 4.11.35.4.3.1 Ensure 'Do not allow COM port redirection' is set to 'Enabled' (Automated)

Level: L2

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled.
Administrative Templates\Windows Components\Remote Desktop Services\Remote Desktop
Session Host\Device and Resource Redirection\Do not allow COM port redirection

## 4.11.35.4.3.2 Ensure 'Do not allow drive redirection' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled.
Administrative Templates\Windows Components\Remote Desktop Services\Remote Desktop
Session Host\Device and Resource Redirection\Do not allow drive redirection

## 4.11.35.4.3.3 Ensure 'Do not allow LPT port redirection' is set to 'Enabled' (Automated)

Level: L2

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled.
Administrative Templates\Windows Components\Remote Desktop Services\Remote Desktop
Session Host\Device and Resource Redirection\Do not allow LPT port redirection

## 4.11.35.4.3.4 Ensure 'Do not allow supported Plug and Play device redirection' is set to 'Enabled' (Automated)

Level: L2

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled.
Administrative Templates\Windows Components\Remote Desktop Services\Remote Desktop
Session Host\Device and Resource Redirection\Do not allow supported Plug and Play
device redirection

## 4.11.35.4.3.5 Ensure 'Restrict clipboard transfer from server to client' is set to 'Enabled: Disable clipboard transfers from server to client' (Automated)

Level: L2

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled: Disable clipboard transfers from
server to client.
Administrative Templates\Windows Components\Remote Desktop Session Host\Device and
Resource Redirection\Restrict clipboard transfer from server to client

## 4.11.35.4.9.1 Ensure 'Always prompt for password upon connection' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled.
Administrative Templates\Windows Components\Remote Desktop Services\Remote Desktop
Session Host\Security\Always prompt for password upon connection

## 4.11.35.4.9.2 Ensure 'Require secure RPC communication' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled.
Administrative Templates\Windows Components\Remote Desktop Services\Remote Desktop
Session Host\Security\Require secure RPC communication

## 4.11.35.4.9.3 Ensure 'Require use of specific security layer for remote (RDP) connections' is set to 'Enabled: SSL' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled: SSL.
Administrative Templates\Windows Components\Remote Desktop Services\Remote Desktop
Session Host\Security\Require use of specific security layer for remote (RDP)
connections

## 4.11.35.4.9.4 Ensure 'Require user authentication for remote connections by using Network Level Authentication' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled.
Administrative Templates\Windows Components\Remote Desktop Services\Remote Desktop
Session Host\Security\Require user authentication for remote connections by using
Network Level Authentication

## 4.11.35.4.9.5 Ensure 'Set client connection encryption level' is set to 'Enabled: High Level' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled: High Level.
Administrative Templates\Windows Components\Remote Desktop Services\Remote Desktop
Session Host\Security\Set client connection encryption level

## 4.11.35.4.10.1 Ensure 'Set time limit for active but idle Remote Desktop Services sessions' is set to 'Enabled: 15 minutes or less, but not Never (0)' (Automated)

Level: L2

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled: 15 minutes or less, but not Never (0).
Administrative Templates\Windows Components\Remote Desktop Services\Remote Desktop
Session Host\Session Time Limits\Set time limit for active but idle Remote Desktop
Services sessions

## 4.11.35.4.10.2 Ensure 'Set time limit for disconnected sessions' is set to 'Enabled: 1 minute' (Automated)

Level: L2

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled: 1 minute.
Administrative Templates\Windows Components\Remote Desktop Services\Remote Desktop
Session Host\Session Time Limits\Set time limit for disconnected sessions

## 4.11.35.4.11.1 Ensure 'Do not delete temp folders upon exit' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Disabled.
Administrative Templates\Windows Components\Remote Desktop Services\Remote Desktop
Session Host\Temporary Folders\Do not delete temp folders upon exit

## 4.11.36.1 Ensure 'Prevent downloading of enclosures' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled.
Administrative Templates\Windows Components\RSS Feeds\Prevent downloading of
enclosures

## 4.11.41.1 Ensure 'Turn off the offer to update to the latest version of Windows' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled.
Administrative Templates\Windows Components\Store\Turn off the offer to update to
the latest version of Windows

## 4.11.41.2 Ensure 'Turn off the Store application' is set to 'Enabled' (Automated)

Level: L2

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled.
Administrative Templates\Windows Components\Store\Turn off the Store application

## 4.11.48.1 Ensure 'Prevent Internet Explorer security prompt for Windows Installer scripts' is set to 'Disabled' (Automated)

Level: L2

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Disabled.
Administrative Templates\Windows Components\Windows Installer\Prevent Internet
Explorer security prompt for Windows Installer scripts

## 4.11.49.1 Ensure 'Enable MPR notifications for the system' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Disabled:
Administrative Templates\Windows Components\Windows Logon Options\Enable MPR
notifications for the system

## 4.11.49.2 Ensure 'Sign-in and lock last interactive user automatically after a restart' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Disabled.
Administrative Templates\Windows Components\Windows Logon Options\Sign-in and lock
last interactive user automatically after a restart

## 4.11.51.2.1 Ensure 'Prevent Codec Download (User)' is set to 'Enabled' (Automated)

Level: L2

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled.
Administrative Templates\Windows Components\Windows Media Player\Playback\Prevent
Codec Download (User)

## 4.11.53.1 Ensure 'Turn on PowerShell Script Block Logging' is set to 'Enabled' (Automated)

Level: L2

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled.
Administrative Templates\Windows Components\Windows PowerShell\Turn on PowerShell
Script Block Logging

## 4.11.53.2 Ensure 'Turn on PowerShell Transcription' is set to 'Enabled' (Automated)

Level: L2

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled.
Administrative Templates\Windows Components\Windows PowerShell\Turn on PowerShell
Transcription

## 4.11.54.1.1 Ensure 'Allow Basic authentication' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Disabled.
Administrative Templates\Windows Components\Windows Remote Management (WinRM)\WinRM
Client\Allow Basic authentication

## 4.11.54.1.2 Ensure 'Allow unencrypted traffic' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Disabled.
Administrative Templates\Windows Components\Windows Remote Management (WinRM)\WinRM
Client\Allow unencrypted traffic

## 4.11.54.1.3 Ensure 'Disallow Digest authentication' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled.
Administrative Templates\Windows Components\Windows Remote Management (WinRM)\WinRM
Client\Disallow Digest authentication

## 4.11.54.2.1 Ensure 'Allow Basic authentication' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Disabled.
Administrative Templates\Windows Components\Windows Remote Management (WinRM)\WinRM
Service\Allow Basic authentication

## 4.11.54.2.2 Ensure 'Allow remote server management through WinRM' is set to 'Disabled' (Automated)

Level: L2

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Disabled.
Administrative Templates\Windows Components\Windows Remote Management (WinRM)\WinRM
Service\Allow remote server management through WinRM

## 4.11.54.2.3 Ensure 'Allow unencrypted traffic' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Disabled.
Administrative Templates\Windows Components\Windows Remote Management (WinRM)\WinRM
Service\Allow unencrypted traffic

## 4.11.54.2.4 Ensure 'Disallow WinRM from storing RunAs credentials' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled.
Administrative Templates\Windows Components\Windows Remote Management (WinRM)\WinRM
Service\Disallow WinRM from storing RunAs credentials

## 4.11.55.1 Ensure 'Allow Remote Shell Access' is set to 'Disabled' (Automated)

Level: L2

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Disabled.
Administrative Templates\Windows Components\Windows Remote Shell\Allow Remote Shell
Access

## 6.1 Ensure 'Account Logon Audit Credential Validation' is set to 'Success and Failure' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Success and Failure.
Auditing\Account Logon Audit Credential Validation

## 6.2 Ensure 'Account Logon Logoff Audit Account Lockout' is set to include 'Failure' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Failure.
Auditing\Account Logon Logoff Audit Account Lockout

## 6.3 Ensure 'Account Logon Logoff Audit Group Membership' is set to include 'Success' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Success.
Auditing\Account Logon Logoff Audit Group Membership

## 6.4 Ensure 'Account Logon Logoff Audit Logoff' is set to include 'Success' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Success.
Auditing\Account Logon Logoff Audit Logoff

## 6.5 Ensure 'Account Logon Logoff Audit Logon' is set to 'Success and Failure' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Success and Failure.
Auditing\Account Logon Logoff Audit Logon

## 6.6 Ensure 'Account Management Audit Application Group Management' is set to 'Success and Failure' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Success and Failure.
Auditing\Account Management Audit Application Group Management

## 6.7 Ensure 'Audit Authentication Policy Change' is set to include 'Success' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Success.
Auditing\Audit Authentication Policy Change

## 6.8 Ensure 'Audit Authorization Policy Change' is set to include 'Success' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Success.
Auditing\Audit Authorization Policy Change

## 6.9 Ensure 'Audit Changes to Audit Policy' is set to include 'Success' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Success.
Auditing\Audit Changes to Audit Policy

## 6.10 Ensure 'Audit File Share Access' is set to 'Success and Failure' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Success and Failure.
Auditing\Audit File Share Access

## 6.11 Ensure 'Audit Other Logon Logoff Events' is set to 'Success and Failure' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Success and Failure.
Auditing\Audit Other Logon Logoff Events

## 6.12 Ensure 'Audit Security Group Management' is set to include 'Success' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Success.
Auditing\Audit Security Group Management

## 6.13 Ensure 'Audit Security System Extension' is set to include 'Success' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Success.
Auditing\Audit Security System Extension

## 6.14 Ensure 'Audit Special Logon' is set to include 'Success' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Success.
Auditing\Audit Special Logon

## 6.15 Ensure 'Audit User Account Management' is set to 'Success and Failure' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Success and Failure.
Auditing\Audit User Account Management

## 6.16 Ensure 'Detailed Tracking Audit PNP Activity' is set to include 'Success' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Success.
Auditing\Detailed Tracking Audit PNP Activity

## 6.17 Ensure 'Detailed Tracking Audit Process Creation' is set to include 'Success' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Success.
Auditing\Detailed Tracking Audit Process Creation

## 6.18 Ensure 'Object Access Audit Detailed File Share' is set to include 'Failure' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Failure.
Auditing\Object Access Audit Detailed File Share

## 6.19 Ensure 'Object Access Audit Other Object Access Events' is set to 'Success and Failure' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Success and Failure.
Auditing\Object Access Audit Other Object Access Events

## 6.20 Ensure 'Object Access Audit Removable Storage' is set to 'Success and Failure' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Success and Failure.
Auditing\Object Access Audit Removable Storage

## 6.21 Ensure 'Policy Change Audit MPSSVC Rule Level Policy Change' is set to 'Success and Failure' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Success and Failure.
Auditing\Policy Change Audit MPSSVC Rule Level Policy Change

## 6.22 Ensure 'Policy Change Audit Other Policy Change Events' is set to include 'Failure' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Failure.
Auditing\Policy Change Audit Other Policy Change Events

## 6.23 Ensure 'Privilege Use Audit Sensitive Privilege Use' is set to 'Success' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Success.
Auditing\Privilege Use Audit Sensitive Privilege Use

## 6.24 Ensure 'System Audit I Psec Driver' is set to 'Success and Failure' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Success and Failure.
Auditing\System Audit I Psec Driver

## 6.25 Ensure 'System Audit Other System Events' is set to 'Success and Failure' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Success and Failure.
Auditing\System Audit Other System Events

## 6.26 Ensure 'System Audit Security State Change' is set to include 'Success' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Success.
Auditing\System Audit Security State Change

## 6.27 Ensure 'System Audit System Integrity' is set to 'Success and Failure' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Success and Failure.
Auditing\System Audit System Integrity

## 8.1 Ensure 'Require Device Encryption' is set to 'Enabled' (Automated)

Level: BL

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled:
Bitlocker\Require Device Encryption

## 8.2 Ensure 'Allow Warning For Other Disk Encryption' is set to 'Disabled' (Automated)

Level: BL

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Disabled:
Bitlocker\Allow Warning For Other Disk Encryption

## 8.3 Ensure 'Allow Warning For Other Disk Encryption: Allow Standard User Encryption' is set to 'Enabled' (Automated)

Level: BL

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled:
Bitlocker\Allow Standard User Encryption

## 12.1 Ensure 'Allow Camera' is set to 'Not allowed' (Automated)

Level: L2

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Not allowed:
Camera\Allow Camera

## 15.1 Ensure 'Config refresh' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled.
Config Refresh\Config refresh

## 15.2 Ensure 'Refresh cadence' is set to '90' (or less) (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to 90 (or less).
Config Refresh\Refresh cadence
Note: The shortest configurable refresh interval is 30 minutes.

## 22.1 Ensure 'DO Download Mode' is NOT set to 'HTTP blended with Internet Peering' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to any value other than HTTP blended with Internet
Peering:
Delivery Optimization\DO Download Mode

## 23.1 Ensure 'Configure System Guard Launch' is set to 'Unmanaged Enables Secure Launch if supported by hardware' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Unmanaged Enables Secure Launch if supported
by hardware:
Device Guard\Configure System Guard Launch

## 23.2 Ensure 'Credential Guard' is set to 'Enabled with UEFI lock' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled with UEFI lock:
Device Guard\Credential Guard

## 23.3 Ensure 'Enable Virtualization Based Security' is set to 'Enable virtualization based security' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enable virtualization based security:
Device Guard\Enable Virtualization Based Security

## 23.4 Ensure 'Require Platform Security Features' is set to 'Turns on VBS with Secure Boot' or higher (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Turns on VBS with Secure Boot or Turns on VBS
with Secure Boot and direct memory access (DMA). DMA requires
hardware support:
Device Guard\Require Platform Security Features

## 27.1 Ensure 'Device Enumeration Policy' is set to 'Block all (most restrictive)' (Automated)

Level: BL

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Block all (most restrictive).
Dma Guard\Device Enumeration Policy

## 33.1 Ensure 'Allow Cortana' is set to 'Block' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Block:
Experience\Allow Cortana

## 33.2 Ensure 'Allow Spotlight Collection (User)' is set to '0' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to 0:
Experience\Allow Spotlight Collection (User)

## 33.3 Ensure 'Allow Windows Spotlight (User)' is set to 'Block' (Automated)

Level: L2

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Block:
Experience\Allow Windows Spotlight (User)

## 33.4 Ensure 'Disable Consumer Account State Content' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled:
Experience\Disable Consumer Account State Content

## 33.5 Ensure 'Do not show feedback notifications' is set to 'Feedback notifications are disabled' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Feedback notifications are disabled:
Experience\Do not show feedback notifications

## 37.1 Ensure 'Enable Domain Network Firewall' is set to 'True' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to True:
Firewall\Enable Domain Network Firewall

## 37.2 Ensure 'Enable Domain Network Firewall: Default Inbound Action for Domain Profile' is set to 'Block' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Block:
Firewall\Enable Domain Network Firewall: Default Inbound Action for Domain Profile

## 37.3 Ensure 'Enable Domain Network Firewall: Disable Inbound Notifications' is set to 'True' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to True:
Firewall\Enable Domain Network Firewall: Disable Inbound Notifications

## 37.4 Ensure 'Enable Domain Network Firewall: Enable Log Dropped Packets' is set to 'Yes: Enable Logging Of Dropped Packets' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enable Logging Of Dropped Packets:
Firewall\Enable Domain Network Firewall: Enable Log Dropped Packets

## 37.5 Ensure 'Enable Domain Network Firewall: Enable Log Success Connections' is set to 'Enable Logging Of Successful Connections' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enable Logging Of Successful Connections:
Firewall\Enable Domain Network Firewall: Enable Log Success Connections

## 37.6 Ensure 'Enable Domain Network Firewall: Log File Path' is configured (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to <path>\<filename>.log:
Firewall\Enable Domain Network Firewall: Log File Path

## 37.7 Ensure 'Enable Domain Network Firewall: Log Max File Size' is set to '16,384 KB or greater' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to 16,384 KB or greater:
Firewall\Enable Domain Network Firewall: Log Max File Size (KB)

## 37.8 Ensure 'Enable Private Network Firewall' is set to 'True' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to True (recommended):
Firewall\Enable Private Network Firewall

## 37.9 Ensure 'Enable Private Network Firewall: Default Inbound Action for Private Profile' is set to 'Block' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Block:
Firewall\Enable Private Network Firewall: Default Inbound Action for Private
Profile

## 37.10 Ensure 'Enable Private Network Firewall: Disable Inbound Notifications' is set to 'True' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to True:
Firewall\Enable Private Network Firewall: Disable Inbound Notifications

## 37.11 Ensure 'Enable Private Network Firewall: Enable Log Success Connections' is set to 'Enable Logging Of Successful Connections' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enable Logging Of Successful Connections:
Firewall\Enable Private Network Firewall: Enable Log Success Connections

## 37.12 Ensure 'Enable Private Network Firewall: Enable Log Dropped Packets' is set to 'Yes: Enable Logging Of Dropped Packets' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enable Logging Of Dropped Packets:
Firewall\Enable Private Network Firewall: Enable Log Dropped Packets

## 37.13 Ensure 'Enable Private Network Firewall: Log File Path' is configured (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to <path>\<filename>.log:
Firewall\Enable Private Network Firewall: Log File Path

## 37.14 Ensure 'Enable Private Network Firewall: Log Max File Size' is set to '16,384 KB or greater' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to 16,384 KB or greater:
Firewall\Enable Private Network Firewall: Log Max File Size (KB)

## 37.15 Ensure 'Enable Public Network Firewall' is set to 'True' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to True (recommended):
Firewall\Enable Public Network Firewall

## 37.16 Ensure 'Enable Public Network Firewall: Allow Local Ipsec Policy Merge' is set to 'False' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to False:
Firewall\Enable Public Network Firewall: Allow Local Ipsec Policy Merge

## 37.17 Ensure 'Enable Public Network Firewall: Allow Local Policy Merge' is set to 'False' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to False:
Firewall\Enable Public Network Firewall: Allow Local Policy Merge

## 37.18 Ensure 'Enable Public Network Firewall: Default Inbound Action for Public Profile' is set to 'Block' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Block:
Firewall\Enable Public Network Firewall: Default Inbound Action for Public Profile

## 37.19 Ensure 'Enable Public Network Firewall: Disable Inbound Notifications' is set to 'True' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to 'True':
Firewall\Enable Public Network Firewall: Disable Inbound Notifications

## 37.20 Ensure 'Enable Public Network Firewall: Enable Log Dropped Packets' is set to 'Yes: Enable Logging Of Dropped Packets' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enable Logging Of Dropped Packets:
Firewall\Enable Public Network Firewall: Enable Log Dropped Packets

## 37.21 Ensure 'Enable Public Network Firewall: Enable Log Success Connections' is set to 'Enable Logging Of Successful Connections' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enable Logging Of Successful Connections.
Firewall\Enable Public Network Firewall: Enable Log success connections

## 37.22 Ensure 'Enable Public Network Firewall: Log File Path' is configured (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to <path>\<filename>.log:
Firewall\Enable Public Network Firewall: Log File Path

## 37.23 Ensure 'Enable Public Network Firewall: Log Max File Size' is set to '16,384 KB or greater' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to 16,384 KB or greater:
Firewall\Enable Public Network Firewall: Log Max File Size (KB)

## 45.1 Ensure 'Audit Client Does Not Support Encryption' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled:
Lanman Server\Audit Client Does Not Support Encryption

## 45.2 Ensure 'Audit Client Does Not Support Signing' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled:
Lanman Server\Audit Client Does Not Support Signing

## 45.3 Ensure 'Audit Insecure Guest Logon' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled:
Lanman Server\Audit Insecure Guest Logon

## 45.4 Ensure 'Auth Rate Limiter Delay In Ms' is set to '2000' or higher (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to 2000 or higher:
Lanman Server\Auth Rate Limiter Delay In Ms

## 45.5 Ensure 'Enable Auth Rate Limiter' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled:
Lanman Server\Enable Auth Rate Limiter

## 45.6 Ensure 'Enable Mailslots' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Disabled:
Lanman Server\Enable Mailslots
Note: A reboot is required after the setting is applied.

## 45.7 Ensure 'Min Smb2 Dialect' is set to '3.1.1' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to 3.1.1:
Lanman Server\Min Smb2 Dialect

## 46.1 Ensure 'Audit Insecure Guest Logon' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled:
Lanman Workstation\Audit Insecure Guest Logon

## 46.2 Ensure 'Audit Server Does Not Support Encryption' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled:
Lanman Workstation\Audit Server Does Not Support Encryption

## 46.3 Ensure 'Audit Server Does Not Support Signing' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled:
Lanman Workstation\Audit Server Does Not Support Signing

## 46.4 Ensure 'Enable insecure guest logons' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Disabled:
Lanman Workstation\Enable insecure guest logons

## 46.5 Ensure Enable Mailslots' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Disabled:
Lanman Workstation\Enable Mailslots
Note: A reboot is required after the setting is applied.

## 46.6 Ensure 'Min Smb2 Dialect' is set to '3.1.1' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to 3.1.1:
Lanman Workstation\Min Smb2 Dialect

## 46.7 Ensure 'Require Encryption' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:
Lanman Workstation\Require Encryption

## 47.1 Ensure 'Disallow KMS Client Online AVS Validation' is set to 'Allow' (Automated)

Level: L2

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Allow:
Licensing\Disallow KMS Client Online AVS Validation

## 49.1 Ensure 'Accounts: Enable Guest account status' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Disabled:
Local Policies Security Options\Accounts: Guest account status

## 49.2 Ensure 'Accounts: Limit local account use of blank passwords to console logon only' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled:
Local Policies Security Options\Accounts: Limit local account use of blank
passwords to console logon only

## 49.3 Configure 'Accounts: Rename administrator account' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path:
Local Policies Security Options\Accounts: Rename administrator account

## 49.4 Configure 'Accounts: Rename guest account' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path:
Local Policies Security Options\Accounts: Rename guest account

## 49.5 Ensure 'Devices: Prevent users from installing printer drivers when connecting to shared printers' is set to 'Enable' (Automated)

Level: L2

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enable:
Local Policies Security Options\Devices: Prevent users from installing printer
drivers when connecting to shared printers

## 49.6 Ensure 'Interactive logon: Do not display last signed-in' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled:
Local Policies Security Options\Interactive logon: Don't display last signed-in
Note: In older versions of Microsoft Windows, this setting was named Interactive logon:
Do not display last user name, but it was renamed starting with Windows 10 Release
1703.

## 49.7 Ensure 'Interactive logon: Do not require CTRL+ALT+DEL' is set to 'Disabled' (Automated)

Level: L2

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Disabled:
Local Policies Security Options\Interactive logon: Do not require CTRL+ALT+DEL

## 49.8 Ensure 'Interactive logon: Machine inactivity limit' is set to '900 or fewer second(s), but not 0' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to 900 or fewer seconds, but not 0:
Local Policies Security Options\Interactive logon: Machine inactivity limit

## 49.9 Configure 'Interactive logon: Message text for users attempting to log on' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to a value that is consistent with the security and operational
requirements of your organization:
Local Policies Security Options\Interactive logon: Message text for users
attempting to log on

## 49.10 Configure 'Interactive logon: Message title for users attempting to log on' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to a value that is consistent with the security and operational
requirements of your organization:
Local Policies Security Options\Interactive logon: Message title for users
attempting to log on

## 49.11 Ensure 'Interactive logon: Smart card removal behavior' is set to 'Lock Workstation' or higher (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Lock Workstation (or, if applicable for your environment,
Force Logoff or Disconnect if a Remote Desktop Services session):
Local Policies Security Options\Interactive logon: Smart card removal behavior

## 49.12 Ensure 'Microsoft network client: Digitally sign communications (always)' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled:
Local Policies Security Options\Microsoft network client: Digitally sign
communications (always)

## 49.13 Ensure 'Microsoft network client: Send unencrypted password to third-party SMB servers' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Disabled:
Local Policies Security Options\Microsoft network client: Send unencrypted password
to third-party SMB servers

## 49.14 Ensure 'Microsoft network server: Digitally sign communications (always)' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled:
Local Policies Security Options\Microsoft network server: Digitally sign
communications (always)

## 49.15 Ensure 'Network access: Do not allow anonymous enumeration of SAM accounts' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled:
Local Policies Security Options\Network access: Do not allow anonymous enumeration
of SAM accounts

## 49.16 Ensure 'Network access: Do not allow anonymous enumeration of SAM accounts and shares' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled:
Local Policies Security Options\Network access: Do not allow anonymous enumeration
of SAM accounts and shares

## 49.17 Ensure 'Network access: Restrict anonymous access to Named Pipes and Shares' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled:
Local Policies Security Options\Network access: Restrict anonymous access to Named
Pipes and Shares

## 49.18 Ensure 'Network access: Restrict clients allowed to make remote calls to SAM' is set to 'Administrators: Remote Access: Allow' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Administrators: Remote Access: Allow:
Local Policies Security Options\Network access: Restrict clients allowed to make
remote calls to SAM

## 49.19 Ensure 'Network security: Allow Local System to use computer identity for NTLM' is set to 'Allow' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Allow:
Local Policies Security Options\Network security: Allow Local System to use
computer identity for NTLM

## 49.20 Ensure 'Network Security: Allow PKU2U authentication requests' is set to 'Block' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Block:
Local Policies Security Options\Network Security: Allow PKU2U authentication
requests to this computer

## 49.21 Ensure 'Network security: LAN Manager authentication level' is set to 'Send NTLMv2 responses only. Refuse LM and NTLM' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to: Send NTLMv2 responses only. Refuse LM and
NTLM:
Local Policies Security Options\Network security: LAN Manager authentication level

## 49.22 Ensure 'Network Security Minimum Session Security For NTLMSSP Based Clients' is set to 'Require NTLM and 128-bit encryption' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Require NTLM and 128-bit encryption:
Local Policies Security Options\Network security: Minimum session security for NTLM
SSP based (including secure RPC) clients

## 49.23 Ensure 'Network Security Minimum Session Security For NTLMSSP Based Servers' is set to 'Require NTLM and 128-bit encryption' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Require NTLM and 128-bit encryption:
Local Policies Security Options\Network security: Minimum session security for NTLM
SSP based (including secure RPC) servers

## 49.24 Ensure 'Network security: Restrict NTLM: Audit Incoming NTLM Traffic' is set to 'Enable auditing for all accounts' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enable auditing for all accounts:
Local Policies Security Options\Network security: Restrict NTLM: Audit Incoming
NTLM Traffic

## 49.25 Ensure 'User Account Control: Behavior of the elevation prompt for administrators' is set to 'Prompt for consent on the secure desktop' or higher (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Prompt for consent on the secure desktop or
Prompt for credentials on the secure desktop:
Local Policies Security Options\User Account Control: Behavior of the elevation
prompt for administrators

## 49.26 Ensure 'User Account Control: Behavior of the elevation prompt for standard users' is set to 'Automatically deny elevation requests' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Automatically deny elevation requests:
Local Policies Security Options\User Account Control: Behavior of the elevation
prompt for standard users

## 49.27 Ensure 'User Account Control: Detect application installations and prompt for elevation' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled:
Local Policies Security Options\User Account Control: Detect application
installations and prompt for elevation

## 49.28 Ensure 'User Account Control: Only elevate UIAccess applications that are installed in secure locations' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled:
Local Policies Security Options\User Account Control: Only elevate UIAccess
applications that are installed in secure locations

## 49.29 Ensure 'User Account Control: Use Admin Approval Mode' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled:
Local Policies Security Options\User Account Control: Use Admin Approval Mode

## 49.30 Ensure 'User Account Control: Switch to the secure desktop when prompting for elevation' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled:
Local Policies Security Options\User Account Control: Switch to the secure desktop
when prompting for elevation

## 49.31 Ensure 'User Account Control: Run all administrators in Admin Approval Mode' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled:
Local Policies Security Options\User Account Control: Run all administrators in
Admin Approval Mode

## 49.32 Ensure 'User Account Control: Virtualize file and registry write failures to per-user locations' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled:
Local Policies Security Options\User Account Control: Virtualize file and registry
write failures to per-user locations

## 50.1 Ensure 'Configure Lsa Protected Process' is set to 'Enabled with UEFI Lock...' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled with UEFI lock....
Local Security Authority\Configure Lsa Protected Process

## 54.1 Ensure 'Allow Message Sync' is set to 'message sync is not allowed and cannot be changed by the user.' (Automated)

Level: L2

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to message sync is not allowed and cannot be
changed by the user.:
Messaging\Allow Message Sync

## 55.1 Ensure 'Allow apps from the Microsoft app store to auto update' is set to 'Allowed' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Allowed:
Microsoft App Store\Allow apps from the Microsoft app store to auto update

## 55.2 Ensure 'Allow Game DVR' is set to 'Block' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Block:
Microsoft App Store\Allow Game DVR

## 55.3 Ensure 'Allow Shared User App Data' is set to 'Block' (Automated)

Level: L2

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Block.
Microsoft App Store\Allow Shared User App Data

## 55.4 Ensure 'Block Non Admin User Install' is set to 'Allow' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Allow.
Microsoft App Store\Block Non Admin User Install

## 55.5 Ensure 'Disable Store Originated Apps' is set to 'Enabled' (Automated)

Level: L2

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled:
Microsoft App Store\Disable Store Originated Apps

## 55.6 Ensure 'MSI Allow user control over installs' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Disabled:
Microsoft App Store\MSI Allow user control over installs

## 55.7 Ensure 'MSI Always install with elevated privileges' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Disabled:
Microsoft App Store\MSI Always install with elevated privileges

## 68.1 Ensure 'Require Ipps Policy' is set to 'Enabled' (Automated)

Level: L2

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled.
Printers\Require Ipps Policy

## 69.1 Ensure 'Allow Cross Device Clipboard' is set to 'Block' (Automated)

Level: L2

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Block:
Privacy\Allow Cross Device Clipboard

## 69.2 Ensure 'Allow Input Personalization' is set to 'Block' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Block:
Privacy\Allow Input Personalization

## 69.3 Ensure 'Disable Advertising ID' is set to 'Enabled' (Automated)

Level: L2

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled:
Privacy\Disable Advertising ID

## 69.4 Ensure 'Let Apps Activate With Voice Above Lock' is set to 'Enabled: Force Deny' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled: Force Deny:
Privacy\Let Apps Activate With Voice Above Lock

## 69.5 Ensure 'Upload User Activities' is set to 'Disabled' (Automated)

Level: L2

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Disabled:
Privacy\Upload User Activities

## 73.1 Ensure 'Allow Cloud Search' is set to 'Not allowed' (Automated)

Level: L2

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Not allowed:
Search\Allow Cloud Search

## 73.2 Ensure 'Allow Indexing Encrypted Stores Or Items' is set to 'Block' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Block:
Search\Allow Indexing Encrypted Stores Or Items

## 73.3 Ensure 'Allow Search To Use Location' is set to 'Block' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Block:
Search\Allow search to use location

## 73.4 Ensure 'Allow search highlights' is set to '0' (Automated)

Level: L2

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to 0:
Search\Allow search highlights

## 75.1 Ensure 'Allow Online Tips' is set to 'Block' (Automated)

Level: L2

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Block.
Settings\Allow Online Tips

## 77.1.1 Ensure 'Notify Malicious' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled:
Smart Screen\Enhanced Phishing Protection\Notify Malicious

## 77.1.2 Ensure 'Notify Password Reuse' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled:
Smart Screen\Enhanced Phishing Protection\Notify Password Reuse

## 77.1.3 Ensure 'Notify Unsafe App' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled:
Smart Screen\Enhanced Phishing Protection\Notify Unsafe App

## 77.1.4 Ensure 'Service Enabled' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled:
Smart Screen\Enhanced Phishing Protection\Service Enabled

## 80.1 Ensure 'Enable Sudo' is set to 'Sudo is disabled' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Sudo is disabled.
Sudo\Enable Sudo

## 81.1 Ensure 'Allow Font Providers' is set to 'Not allowed' (Automated)

Level: L2

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Not allowed:
System\Allow Font Providers

## 81.2 Ensure 'Allow Location' is set to 'Force Location Off...' (Automated)

Level: L2

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Force Location Off....
System\Allow Location

## 81.3 Ensure 'Allow Telemetry' is set to 'Basic' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Basic or Security:
System\Allow Telemetry

## 81.4 Ensure 'Disable Enterprise Auth Proxy' is set to 'Enable' (Automated)

Level: L2

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enable.
System\Disable Enterprise Auth Proxy

## 81.5 Ensure 'Disable One Drive File Sync' is set to 'Sync Disabled' (Automated)

Level: L2

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Sync Disabled:
System\Disable One Drive File Sync

## 81.6 Ensure 'Enable OneSettings Auditing' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled:
System\Enable OneSettings Auditing

## 81.7 Ensure 'Limit Diagnostic Log Collection' is set to 'Enabled' (Automated)

Level: L2

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled:
System\Limit Diagnostic Log Collection

## 81.8 Ensure 'Limit Dump Collection' is set to 'Enabled' (Automated)

Level: L2

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled.
System\Limit Dump Collection

## 82.1 Ensure 'Bluetooth Audio Gateway Service (BTAGService)' is set to 'Disabled' (Automated)

Level: L2

Remediation of this service is currently not possible through Settings Catalog or a
custom profile OMA-URI. Instead, it can be scripted and deployed through the Intune
Scripts or Remediations blade or by other means.
To establish the recommended configuration via PowerShell, run the following cmdlet:
Set-Service -Name BTAGService -StartupType Disabled
Note: This service was first introduced in Windows 10 Release 1803. It appears to have
replaced the older Bluetooth Handsfree Service (BthHFSrv), which was removed from
Windows in that release (it is not simply a rename, but a different service).

## 82.2 Ensure 'Bluetooth Support Service (bthserv)' is set to 'Disabled' (Automated)

Level: L2

Remediation of this service is currently not possible through Settings Catalog or a
custom profile OMA-URI. Instead, it can be scripted and deployed through the Intune
Scripts or Remediations blade or by other means.
To establish the recommended configuration via PowerShell, run the following cmdlet:
Set-Service -Name bthserv -StartupType Disabled

## 82.3 Ensure 'Computer Browser (Browser)' is set to 'Disabled' or 'Not Installed' (Automated)

Level: L1

To establish the recommended configuration, set the following Custom Configuration
Policy to 4 or confirm that the service is Not installed:
Name:        <Enter name>
Description: <Enter Description>
OMA-
URI:     ./Device/Vendor/MSFT/Policy/Config/SystemServices/ConfigureComputerBrowser
ServiceStartupMode
Data Type:   Integer
Value:       4
Note: As of January 2024, despite its inclusion in Microsoft’s official documentation,
using an OMI-URI to configure a Windows Service Startup Mode via a custom profile
will lead to an error in Intune. This error will be logged in the local event log as “The
system cannot find the file specified.” Currently, the most reliable method for
remediation is through PowerShell.
The recommended configuration can also be established via PowerShell, by running the
following cmdlet:
if(Test-Path -LiteralPath "HKLM:\SYSTEM\CurrentControlSet\Services\Browser") {
    Set-ItemProperty -LiteralPath 'HKLM:\SYSTEM\CurrentControlSet\Services\Browser'
-Name 'Start' -Value 4 -Verbose
}
Note: This service is not installed in Windows 10 R1709 and newer. Running the cmdlet
Set-Service or Get-Service aganist 'Browser' will cause a inadvertent match
against a similarly named service called bowser which also has the DisplayName of
Browser which will then throw an error. bowser is actually the NT Lan Manager
Datagram Receiver Driver. Using the literal registry path above avoids that error.

## 82.4 Ensure 'Downloaded Maps Manager (MapsBroker)' is set to 'Disabled' (Automated)

Level: L2

Remediation of this service is currently not possible through Settings Catalog or a
custom profile OMA-URI. Instead, it can be scripted and deployed through the Intune
Scripts or Remediations blade or by other means.
To establish the recommended configuration via PowerShell, run the following cmdlet:
Set-Service -Name MapsBroker -StartupType Disabled

## 82.5 Ensure 'GameInput Service (GameInputSvc)' is set to 'Disabled' (Automated)

Level: L2

Remediation of this service is currently not possible through Settings Catalog or a
custom profile OMA-URI. Instead, it can be scripted and deployed through the Intune
Scripts or Remediations blade or by other means.
To establish the recommended configuration via PowerShell, run the following cmdlet:
Set-Service -Name GameInputSvc -StartupType Disabled

## 82.6 Ensure 'Geolocation Service (lfsvc)' is set to 'Disabled' (Automated)

Level: L2

Remediation of this service is currently not possible through Settings Catalog or a
custom profile OMA-URI. Instead, it can be scripted and deployed through the Intune
Scripts or Remediations blade or by other means.
To establish the recommended configuration via PowerShell, run the following cmdlet:
Set-Service -Name lfsvc -StartupType Disabled

## 82.7 Ensure 'IIS Admin Service (IISADMIN)' is set to 'Disabled' or 'Not Installed' (Automated)

Level: L1

To establish the recommended configuration, set the following Custom Configuration
Policy to 4 or confirm that the service is Not installed:
Name:        <Enter name>
Description: <Enter Description>
OMA-
URI:     ./Device/Vendor/MSFT/Policy/Config/SystemServices/ConfigureIISAdminService
StartupMode
Data Type:   Integer
Value:       4
Note: As of January 2024, despite its inclusion in Microsoft’s official documentation,
using an OMI-URI to configure a Windows Service Startup Mode via a custom profile
will lead to an error in Intune. This error will be logged in the local event log as “The
system cannot find the file specified.” Currently, the most reliable method for
remediation is through PowerShell.
The recommended configuration can also be established via PowerShell by running the
following cmdlet:
Set-Service -Name IISADMIN -StartupType Disabled

## 82.8 Ensure 'Infrared monitor service (irmon)' is set to 'Disabled' or 'Not Installed' (Automated)

Level: L1

To establish the recommended configuration, set the following Custom Configuration
Policy to 4 or confirm that the service is Not installed:
Name:        <Enter name>
Description: <Enter Description>
OMA-
URI:     ./Device/Vendor/MSFT/Policy/Config/SystemServices/ConfigureInfraredMonitor
ServiceStartupMode
Data Type:   Integer
Value:       4
Note: As of January 2024, despite its inclusion in Microsoft’s official documentation,
using an OMI-URI to configure a Windows Service Startup Mode via a custom profile
will lead to an error in Intune. This error will be logged in the local event log as “The
system cannot find the file specified.” Currently, the most reliable method for
remediation is through PowerShell.
The recommended configuration can also be established via PowerShell by running the
following cmdlet:
Set-Service -Name irmon -StartupType Disabled

## 82.9 Ensure 'Link-Layer Topology Discovery Mapper (lltdsvc)' is set to 'Disabled' (Automated)

Level: L2

Remediation of this service is currently not possible through Settings Catalog or a
custom profile OMA-URI. Instead, it can be scripted and deployed through the Intune
Scripts or Remediations blade or by other means.
To establish the recommended configuration via PowerShell, run the following cmdlet:
Set-Service -Name lltdsvc -StartupType Disabled

## 82.10 Ensure 'LxssManager (LxssManager)' is set to 'Disabled' or 'Not Installed' (Automated)

Level: L1

To establish the recommended configuration, set the following Custom Configuration
Policy to 4 or confirm that the service is Not installed:
Name:        <Enter name>
Description: <Enter Description>
OMA-
URI:     ./Device/Vendor/MSFT/Policy/Config/SystemServices/ConfigureLxssManagerServ
iceStartupMode
Data Type:   Integer
Value:       4
Note: As of January 2024, despite its inclusion in Microsoft’s official documentation,
using an OMI-URI to configure a Windows Service Startup Mode via a custom profile
will lead to an error in Intune. This error will be logged in the local event log as “The
system cannot find the file specified.” Currently, the most reliable method for
remediation is through PowerShell.
The recommended configuration can also be established via PowerShell by running the
following cmdlet:
Set-Service -Name LxssManager -StartupType Disabled

## 82.11 Ensure 'Microsoft FTP Service (FTPSVC)' is set to 'Disabled' or 'Not Installed' (Automated)

Level: L1

To establish the recommended configuration, set the following Custom Configuration
Policy to 4 or confirm that the service is Not installed:
Name:        <Enter name>
Description: <Enter Description>
OMA-
URI:     ./Device/Vendor/MSFT/Policy/Config/SystemServices/ConfigureMicrosoftFTPSer
viceStartupMode
Data Type:   Integer
Value:       4
Note: As of January 2024, despite its inclusion in Microsoft’s official documentation,
using an OMI-URI to configure a Windows Service Startup Mode via a custom profile
will lead to an error in Intune. This error will be logged in the local event log as “The
system cannot find the file specified.” Currently, the most reliable method for
remediation is through PowerShell.
The recommended configuration can also be established via PowerShell by running the
following cmdlet:
Set-Service -Name FTPSVC -StartupType Disabled

## 82.12 Ensure 'Microsoft iSCSI Initiator Service (MSiSCSI)' is set to 'Disabled' (Automated)

Level: L2

Remediation of this service is currently not possible through Settings Catalog or a
custom profile OMA-URI. Instead, it can be scripted and deployed through the Intune
Scripts or Remediations blade or by other means.
To establish the recommended configuration via PowerShell, run the following cmdlet:
Set-Service -Name MSiSCSI -StartupType Disabled

## 82.13 Ensure 'OpenSSH SSH Server (sshd)' is set to 'Disabled' or 'Not Installed' (Automated)

Level: L1

Remediation of this service is currently not possible through Settings Catalog or a
custom profile OMA-URI. Instead, it can be scripted and deployed through the Intune
Scripts or Remediations blade or by other means.
To establish the recommended configuration via PowerShell, run the following cmdlet:
Set-Service -Name sshd -StartupType Disabled

## 82.14 Ensure 'Print Spooler (Spooler)' is set to 'Disabled' (Automated)

Level: L2

Remediation of this service is currently not possible through Settings Catalog or a
custom profile OMA-URI. Instead, it can be scripted and deployed through the Intune
Scripts or Remediations blade or by other means.
To establish the recommended configuration via PowerShell, run the following cmdlet:
Set-Service -Name Spooler -StartupType Disabled

## 82.15 Ensure 'Problem Reports and Solutions Control Panel Support (wercplsupport)' is set to 'Disabled' (Automated)

Level: L2

Remediation of this service is currently not possible through Settings Catalog or a
custom profile OMA-URI. Instead, it can be scripted and deployed through the Intune
Scripts or Remediations blade or by other means.
To establish the recommended configuration via PowerShell, run the following cmdlet:
Set-Service -Name wercplsupport -StartupType Disabled

## 82.16 Ensure 'Remote Access Auto Connection Manager (RasAuto)' is set to 'Disabled' (Automated)

Level: L2

Remediation of this service is currently not possible through Settings Catalog or a
custom profile OMA-URI. Instead, it can be scripted and deployed through the Intune
Scripts or Remediations blade or by other means.
To establish the recommended configuration via PowerShell, run the following cmdlet:
Set-Service -Name RasAuto -StartupType Disabled

## 82.17 Ensure 'Remote Desktop Configuration (SessionEnv)' is set to 'Disabled' (Automated)

Level: L2

Remediation of this service is currently not possible through Settings Catalog or a
custom profile OMA-URI. Instead, it can be scripted and deployed through the Intune
Scripts or Remediations blade or by other means.
To establish the recommended configuration via PowerShell, run the following cmdlet:
Set-Service -Name SessionEnv -StartupType Disabled

## 82.18 Ensure 'Remote Desktop Services (TermService)' is set to 'Disabled' (Automated)

Level: L2

Remediation of this service is currently not possible through Settings Catalog or a
custom profile OMA-URI. Instead, it can be scripted and deployed through the Intune
Scripts or Remediations blade or by other means.
To establish the recommended configuration via PowerShell, run the following cmdlet:
Set-Service -Name TermService -StartupType Disabled

## 82.19 Ensure 'Remote Desktop Services UserMode Port Redirector (UmRdpService)' is set to 'Disabled' (Automated)

Level: L2

Remediation of this service is currently not possible through Settings Catalog or a
custom profile OMA-URI. Instead, it can be scripted and deployed through the Intune
Scripts or Remediations blade or by other means.
To establish the recommended configuration via PowerShell, run the following cmdlet:
Set-Service -Name UmRdpService -StartupType Disabled

## 82.20 Ensure 'Remote Procedure Call (RPC) Locator (RpcLocator)' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration, set the following Custom Configuration
Policy to 4:
Name:        <Enter name>
Description: <Enter Description>
OMA-
URI:     ./Device/Vendor/MSFT/Policy/Config/SystemServices/ConfigureRemoteProcedure
CallLocatorServiceStartupMode
Data Type:   Integer
Value:       4
Note: As of January 2024, despite its inclusion in Microsoft’s official documentation,
using an OMI-URI to configure a Windows Service Startup Mode via a custom profile
will lead to an error in Intune. This error will be logged in the local event log as “The
system cannot find the file specified.” Currently, the most reliable method for
remediation is through PowerShell.
The recommended configuration can also be established via PowerShell by running the
following cmdlet:
Set-Service -Name RpcLocator -StartupType Disabled

## 82.21 Ensure 'Remote Registry (RemoteRegistry)' is set to 'Disabled' (Automated)

Level: L2

Remediation of this service is currently not possible through Settings Catalog or a
custom profile OMA-URI. Instead, it can be scripted and deployed through the Intune
Scripts or Remediations blade or by other means.
To establish the recommended configuration via PowerShell, run the following cmdlet:
Set-Service -Name RemoteRegistry -StartupType Disabled

## 82.22 Ensure 'Routing and Remote Access (RemoteAccess)' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration, set the following Custom Configuration
Policy to 4:
Name:        <Enter name>
Description: <Enter Description>
OMA-
URI:     ./Device/Vendor/MSFT/Policy/Config/SystemServices/ConfigureRoutingAndRemot
eAccessServiceStartupMode
Data Type:   Integer
Value:       4
Note: As of January 2024, despite its inclusion in Microsoft’s official documentation,
using an OMI-URI to configure a Windows Service Startup Mode via a custom profile
will lead to an error in Intune. This error will be logged in the local event log as “The
system cannot find the file specified.” Currently, the most reliable method for
remediation is through PowerShell.
The recommended configuration can also be established via PowerShell by running the
following cmdlet:
Set-Service -Name RemoteAccess -StartupType Disabled

## 82.23 Ensure 'Server (LanmanServer)' is set to 'Disabled' (Automated)

Level: L2

Remediation of this service is currently not possible through Settings Catalog or a
custom profile OMA-URI. Instead, it can be scripted and deployed through the Intune
Scripts or Remediations blade or by other means.
To establish the recommended configuration via PowerShell, run the following cmdlet:
Set-Service -Name LanmanServer -StartupType Disabled

## 82.24 Ensure 'Simple TCP/IP Services (simptcp)' is set to 'Disabled' or 'Not Installed' (Automated)

Level: L1

To establish the recommended configuration, set the following Custom Configuration
Policy to 4 or confirm that the service is Not installed:
Name:        <Enter name>
Description: <Enter Description>
OMA-
URI:     ./Device/Vendor/MSFT/Policy/Config/SystemServices/ConfigureSimpleTCPIPServ
icesStartupMode
Data Type:   Integer
Value:       4
Note: As of January 2024, despite its inclusion in Microsoft’s official documentation,
using an OMI-URI to configure a Windows Service Startup Mode via a custom profile
will lead to an error in Intune. This error will be logged in the local event log as “The
system cannot find the file specified.” Currently, the most reliable method for
remediation is through PowerShell.
The recommended configuration can also be established via PowerShell by running the
following cmdlet:
Set-Service -Name simptcp -StartupType Disabled

## 82.25 Ensure 'SNMP Service (SNMP)' is set to 'Disabled' or 'Not Installed' (Automated)

Level: L2

Remediation of this service is currently not possible through Settings Catalog or a
custom profile OMA-URI. Instead, it can be scripted and deployed through the Intune
Scripts or Remediations blade or by other means.
To establish the recommended configuration via PowerShell, run the following cmdlet:
Set-Service -Name SNMP -StartupType Disabled

## 82.26 Ensure 'Special Administration Console Helper (sacsvr)' is set to 'Disabled' or 'Not Installed' (Automated)

Level: L1

To establish the recommended configuration, set the following Custom Configuration
Policy to 4 or confirm that the service is Not installed:
Name:        <Enter name>
Description: <Enter Description>
OMA-URI:
       ./Device/Vendor/MSFT/Policy/Config/SystemServices/ConfigureSpecialAdministra
tionConsoleHelperServiceStartupMode
Data Type:   Integer
Value:       4
Note: As of January 2024, despite its inclusion in Microsoft’s official documentation,
using an OMI-URI to configure a Windows Service Startup Mode via a custom profile
will lead to an error in Intune. This error will be logged in the local event log as “The
system cannot find the file specified.” Currently, the most reliable method for
remediation is through PowerShell.
The recommended configuration can also be established via PowerShell by running the
following cmdlet:
Set-Service -Name sacsvr -StartupType Disabled

## 82.27 Ensure 'SSDP Discovery (SSDPSRV)' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration, set the following Custom Configuration
Policy to 4:
Name:        <Enter name>
Description: <Enter Description>
OMA-
URI:     ./Device/Vendor/MSFT/Policy/Config/SystemServices/ConfigureSSDPDiscoverySe
rviceStartupMode
Data Type:   Integer
Value:       4
Note: As of January 2024, despite its inclusion in Microsoft’s official documentation,
using an OMI-URI to configure a Windows Service Startup Mode via a custom profile
will lead to an error in Intune. This error will be logged in the local event log as “The
system cannot find the file specified.” Currently, the most reliable method for
remediation is through PowerShell.
The recommended configuration can also be established via PowerShell by running the
following cmdlet:
Set-Service -Name SSDPSRV -StartupType Disabled

## 82.28 Ensure 'UPnP Device Host (upnphost)' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration, set the following Custom Configuration
Policy to 4:
Name:        <Enter name>
Description: <Enter Description>
OMA-
URI:     ./Device/Vendor/MSFT/Policy/Config/SystemServices/ConfigureUPnPDeviceHostS
erviceStartupMode
Data Type:   Integer
Value:       4
Note: As of January 2024, despite its inclusion in Microsoft’s official documentation,
using an OMI-URI to configure a Windows Service Startup Mode via a custom profile
will lead to an error in Intune. This error will be logged in the local event log as “The
system cannot find the file specified.” Currently, the most reliable method for
remediation is through PowerShell.
The recommended configuration can also be established via PowerShell by running the
following cmdlet:
Set-Service -Name upnphost -StartupType Disabled

## 82.29 Ensure 'Web Management Service (WMSvc)' is set to 'Disabled' or 'Not Installed' (Automated)

Level: L1

To establish the recommended configuration, set the following Custom Configuration
Policy to 4 or confirm that the service is Not installed:
Name:        <Enter name>
Description: <Enter Description>
OMA-
URI:     ./Device/Vendor/MSFT/Policy/Config/SystemServices/ConfigureWebManagementSe
rviceStartupMode
Data Type:   Integer
Value:       4
Note: As of January 2024, despite its inclusion in Microsoft’s official documentation,
using an OMI-URI to configure a Windows Service Startup Mode via a custom profile
will lead to an error in Intune. This error will be logged in the local event log as “The
system cannot find the file specified.” Currently, the most reliable method for
remediation is through PowerShell.
The recommended configuration can also be established via PowerShell by running the
following cmdlet:
Set-Service -Name WMSvc -StartupType Disabled

## 82.30 Ensure 'Windows Error Reporting Service (WerSvc)' is set to 'Disabled' (Automated)

Level: L2

Remediation of this service is currently not possible through Settings Catalog or a
custom profile OMA-URI. Instead, it can be scripted and deployed through the Intune
Scripts or Remediations blade or by other means.
To establish the recommended configuration via PowerShell, run the following cmdlet:
Set-Service -Name WerSvc -StartupType Disabled

## 82.31 Ensure 'Windows Event Collector (Wecsvc)' is set to 'Disabled' (Automated)

Level: L2

Remediation of this service is currently not possible through Settings Catalog or a
custom profile OMA-URI. Instead, it can be scripted and deployed through the Intune
Scripts or Remediations blade or by other means.
To establish the recommended configuration via PowerShell, run the following cmdlet:
Set-Service -Name Wecsvc -StartupType Disabled

## 82.32 Ensure 'Windows Media Player Network Sharing Service (WMPNetworkSvc)' is set to 'Disabled' or 'Not Installed' (Automated)

Level: L1

To establish the recommended configuration, set the following Custom Configuration
Policy to 4 or confirm that the service is Not installed:
Name:        <Enter name>
Description: <Enter Description>
OMA-URI:
 ./Device/Vendor/MSFT/Policy/Config/SystemServices/ConfigureWindowsMediaPlayerNetwo
rkSharingServiceStartupMode
Data Type:   Integer
Value:       4
Note: As of January 2024, despite its inclusion in Microsoft’s official documentation,
using an OMI-URI to configure a Windows Service Startup Mode via a custom profile
will lead to an error in Intune. This error will be logged in the local event log as “The
system cannot find the file specified.” Currently, the most reliable method for
remediation is through PowerShell.
The recommended configuration can also be established via PowerShell by running the
following cmdlet:
Set-Service -Name WMPNetworkSvc -StartupType Disabled

## 82.33 Ensure 'Windows Mobile Hotspot Service (icssvc)' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration, set the following Custom Configuration
Policy to 4 or confirm that the service is Not installed:
Name:        <Enter name>
Description: <Enter Description>
OMA-
URI:     ./Device/Vendor/MSFT/Policy/Config/SystemServices/ConfigureWindowsMobileHo
tspotServiceStartupMode
Data Type:   Integer
Value:       4
Note: As of January 2024, despite its inclusion in Microsoft’s official documentation,
using an OMI-URI to configure a Windows Service Startup Mode via a custom profile
will lead to an error in Intune. This error will be logged in the local event log as “The
system cannot find the file specified.” Currently, the most reliable method for
remediation is through PowerShell.
The recommended configuration can also be established via PowerShell by running the
following cmdlet:
Set-Service -Name icssvc -StartupType Disabled

## 82.34 Ensure 'Windows PushToInstall Service (PushToInstall)' is set to 'Disabled' (Automated)

Level: L2

Remediation of this service is currently not possible through Settings Catalog or a
custom profile OMA-URI. Instead, it can be scripted and deployed through the Intune
Scripts or Remediations blade or by other means.
To establish the recommended configuration via PowerShell, run the following cmdlet:
Set-Service -Name PushToInstall -StartupType Disabled

## 82.35 Ensure 'Windows Remote Management (WS-Management) (WinRM)' is set to 'Disabled' (Automated)

Level: L2

Remediation of this service is currently not possible through Settings Catalog or a
custom profile OMA-URI. Instead, it can be scripted and deployed through the Intune
Scripts or Remediations blade or by other means.
To establish the recommended configuration via PowerShell, run the following cmdlet:
Set-Service -Name WinRM -StartupType Disabled

## 82.36 Ensure 'World Wide Web Publishing Service (W3SVC)' is set to 'Disabled' or 'Not Installed' (Automated)

Level: L1

To establish the recommended configuration, set the following Custom Configuration
Policy to 4 or confirm that the service is Not installed:
Name:        <Enter name>
Description: <Enter Description>
OMA-
URI:     ./Device/Vendor/MSFT/Policy/Config/SystemServices/ConfigureWorldWideWebPub
lishingServiceStartupMode
Data Type:   Integer
Value:       4
Note: As of January 2024, despite its inclusion in Microsoft’s official documentation,
using an OMI-URI to configure a Windows Service Startup Mode via a custom profile
will lead to an error in Intune. This error will be logged in the local event log as “The
system cannot find the file specified.” Currently, the most reliable method for
remediation is through PowerShell.
The recommended configuration can also be established via PowerShell by running the
following cmdlet:
Set-Service -Name W3SVC -StartupType Disabled

## 82.37 Ensure 'Xbox Accessory Management Service (XboxGipSvc)' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Disabled.
System Services\Xbox Accessory Management Service

## 82.38 Ensure 'Xbox Live Auth Manager (XblAuthManager)' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Disabled.
System Services\Xbox Live Auth Manager

## 82.39 Ensure 'Xbox Live Game Save (XblGameSave)' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Disabled.
System Services\Xbox Live Game Save

## 82.40 Ensure 'Xbox Live Networking Service (XboxNetApiSvc)' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Disabled.
System Services\Xbox Live Networking Service

## 90.1 Ensure 'Access Credential Manager As Trusted Caller' is set to 'No One' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to (<![CDATA[]]>) which represents No One.
User Rights\Access Credential Manager As Trusted Caller
Note: Using (<![CDATA[]]>) to represent a blank value or No One is
recommended by Microsoft. However, there is a known issue where an error occurs in
Endpoint Manger (Intune) but this does not affect the policy setting from being applied
properly to the system.

## 90.2 Ensure 'Access From Network' is set to 'Administrators, Remote Desktop Users' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to *S-1-5-32-544 and *S-1-5-32-555 (Administrators,
Remote Desktop Users).
User Rights\Access From Network
Note: Include only one User or Group per line in the Settings Catalog configuration
screen.

## 90.3 Ensure 'Act As Part Of The Operating System' is set to 'No One' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to (<![CDATA[]]>) which equals No One.
User Rights\Act As Part Of The Operating System
Note: Using (<![CDATA[]]>) to represent a blank value or No One is
recommended by Microsoft. However, there is a known issue where an error occurs in
Endpoint Manger (Intune) but does not affect the policy setting from being applied to the
system properly.

## 90.4 Ensure 'Allow Local Log On' is set to 'Administrators, Users' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to *S-1-5-32-544, *S-1-5-32-545 (Administrators, Users).
User Rights\Allow Local Log On
Note: Include only one User or Group per line in the Settings Catalog configuration
screen.

## 90.5 Ensure 'Backup Files And Directories' is set to 'Administrators' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to *S-1-5-32-544 (Administrators).
User Rights\Backup Files And Directories
Note: Include only one User or Group per line in the Settings Catalog configuration
screen.

## 90.6 Ensure 'Change System Time' is set to 'Administrators, LOCAL SERVICE' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to *S-1-5-32-544 and *S-1-5-19 (Administrators, LOCAL
SERVICE).
User Rights\Change System Time
Note: Include only one User or Group per line in the Settings Catalog configuration
screen.

## 90.7 Ensure 'Create Global Objects' is set to 'Administrators, LOCAL SERVICE, NETWORK SERVICE, SERVICE' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to *S-1-5-32-544, *S-1-5-19, *S-1-5-20 and *S-1-5-6
(Administrators, LOCAL SERVICE, NETWORK SERVICE, SERVICE).
User Rights\Create Global Objects
Note: Include only one User or Group per line in the Settings Catalog configuration
screen.

## 90.8 Ensure 'Create Page File' is set to 'Administrators' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to *S-1-5-32-544 (Administrators).
User Rights\Create Page File
Note: Include only one User or Group per line in the Settings Catalog configuration
screen.

## 90.9 Ensure 'Create Permanent Shared Objects' is set to 'No One' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to (<![CDATA[]]>) which equals No One.
User Rights\Create Permanent Shared Objects
Note: Using (<![CDATA[]]>) to represent a blank value or No One is
recommended by Microsoft. However, there is a known issue where an error occurs in
Endpoint Manger (Intune) but does not affect the policy setting from being applied to the
system properly.

## 90.10 Ensure 'Create Symbolic Links' is set to 'Administrators' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to *S-1-5-32-544 (Administrators) and optionally *S-1-5-83-
0 (NT VIRTUAL MACHINE\Virtual Machines)
User Rights\Create Symbolic Links
Note: Include only one User or Group per line in the Settings Catalog configuration
screen.

## 90.11 Ensure 'Create Token' is set to 'No One' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to (<![CDATA[]]>) which equals No One.
User Rights\Create Token
Note: Using (<![CDATA[]]>) to represent a blank value or No One is
recommended by Microsoft. However, there is a known issue where an error occurs in
Endpoint Manger (Intune) but does not affect the policy setting from being applied to the
system properly.

## 90.12 Ensure 'Debug Programs' is set to 'Administrators' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to *S-1-5-32-544 (Administrators).
User Rights\Debug Programs
Note: Include only one User or Group per line in the Settings Catalog configuration
screen.

## 90.13 Ensure 'Deny Access From Network' to include 'Guests, Local account' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to *S-1-5-32-546 and *S-1-5-113 (Guests, Local account).
User Rights\Deny Access From Network
Note: Include only one User or Group per line in the Settings Catalog configuration
screen.

## 90.14 Ensure 'Deny Local Log On' to include 'Guests' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to *S-1-5-32-546 (Guests).
User Rights\Deny Local Log On
Note: Include only one User or Group per line in the Settings Catalog configuration
screen.

## 90.15 Ensure 'Deny Log On As Batch Job' to include 'Guests' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to *S-1-5-32-546 (Guests).
User Rights\Deny Log On As Batch Job

## 90.16 Ensure 'Deny Log On As Service Job' to include 'Guests' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to *S-1-5-32-546 (Guests).
User Rights\Deny Log On As Service Job

## 90.17 Ensure 'Deny Remote Desktop Services Log On' to include 'Guests, Local account' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to *S-1-5-32-546 and *S-1-5-113 (Guests, Local account).
User Rights\Deny Remote Desktop Services Log On
Note: Include only one User or Group per line in the Settings Catalog configuration
screen.

## 90.18 Ensure 'Enable Delegation' is set to 'No One' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to (<![CDATA[]]>) which equals No One.
User Rights\Enable Delegation
Note: Using (<![CDATA[]]>) to represent a blank value or No One is
recommended by Microsoft. However, there is a known issue where an error occurs in
Endpoint Manger (Intune) but does not affect the policy setting from being applied to the
system properly.

## 90.19 Ensure 'Generate Security Audits' is set to 'LOCAL SERVICE, NETWORK SERVICE, RESTRICTED SERVICES\PrintSpoolerService' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to *S-1-5-19, *S-1-5-20, and *S-1-5-99 (LOCAL
SERVICE, NETWORK SERVICE).
User Rights\Generate security audits
Note: Include only one User or Group per line in the Settings Catalog configuration
screen.

## 90.20 Ensure 'Impersonate Client' is set to 'Administrators, LOCAL SERVICE, NETWORK SERVICE, SERVICE, RESTRICTED SERVICES\PrintSpoolerService' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to *S-1-5-32-544, *S-1-5-19, *S-1-5-20, *S-1-5-6, and
*S-1-5-99 (Administrators, LOCAL SERVICE, NETWORK SERVICE, SERVICE,
RESTRICTED SERVICES\PrintSpoolerService).
User Rights\Impersonate Client
Note: Include only one User or Group per line in the Settings Catalog configuration
screen.

## 90.21 Ensure 'Increase Scheduling Priority' is set to 'Administrators, Window Manager\Window Manager Group' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to *S-1-5-32-544 and *S-1-5-90-0 (Administrators, Window
Manager\Window Manager Group).
User Rights\Increase scheduling priority
Note: Include only one User or Group per line in the Settings Catalog configuration
screen.

## 90.22 Ensure 'Load Unload Device Drivers' is set to 'Administrators' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to *S-1-5-32-544 (Administrators).
User Rights\Load Unload Device Drivers
Note: Include only one User or Group per line in the Settings Catalog configuration
screen.

## 90.23 Ensure 'Lock Memory' is set to 'No One' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to (<![CDATA[]]>) which equals No One.
User Rights\Lock Memory
Note: Using (<![CDATA[]]>) to represent a blank value or No One is
recommended by Microsoft. However, there is a known issue where an error occurs in
Endpoint Manger (Intune) but does not affect the policy setting from being applied to the
system properly.

## 90.24 Ensure 'Log On As Batch Job' is set to 'Administrators' (Automated)

Level: L2

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to *S-1-5-32-544 (Administrators).
User Rights\Log On As Batch Job

## 90.25 Ensure 'Manage auditing and security log' is set to 'Administrators' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to *S-1-5-32-544 (Administrators).
User Rights\Manage auditing and security log
Note: Include only one User or Group per line in the Settings Catalog configuration
screen.

## 90.26 Ensure 'Manage Volume' is set to 'Administrators' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to *S-1-5-32-544 (Administrators).
User Rights\Manage Volume
Note: Include only one User or Group per line in the Settings Catalog configuration
screen. \

## 90.27 Ensure 'Modify Firmware Environment' is set to 'Administrators' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to *S-1-5-32-544 (Administrators).
User Rights\Modify Firmware Environment
Note: Include only one User or Group per line in the Settings Catalog configuration
screen.

## 90.28 Ensure 'Modify Object Label' is set to 'No One' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to (<![CDATA[]]>) which equals No One.
User Rights\Modify Object Label
Note: Using (<![CDATA[]]>) to represent a blank value or No One is
recommended by Microsoft. However, there is a known issue where an error occurs in
Endpoint Manger (Intune) but does not affect the policy setting from being applied to the
system properly.

## 90.29 Ensure 'Profile Single Process' is set to 'Administrators' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to *S-1-5-32-544 (Administrators).
User Rights\Profile single process
Note: Include only one User or Group per line in the Settings Catalog configuration
screen.

## 90.30 Ensure 'Profile System Performance' is set to 'Administrators, NT SERVICE\WdiServiceHost' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to *S-1-5-32-544, *S-1-5-80 (Administrators, NT
SERVICE\WdiServiceHost).
User Rights\Profile System Performance

## 90.31 Ensure 'Remote Shutdown' is set to 'Administrators' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to *S-1-5-32-544 (Administrators).
User Rights\Remote Shutdown
Note: Include only one User or Group per line in the Settings Catalog configuration
screen.

## 90.32 Ensure 'Replace Process Level Token' is set to 'LOCAL SERVICE, NETWORK SERVICE' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to *S-1-5-19, *S-1-5-20 (LOCAL SERVICE, NETWORK
SERVICE).
User Rights\Replace Process Level Token

## 90.33 Ensure 'Restore Files And Directories' is set to 'Administrators' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to *S-1-5-32-544 (Administrators).
User Rights\Restore files and directories
Note: Include only one User or Group per line in the Settings Catalog configuration
screen.

## 90.34 Ensure 'Shut Down The System' is set to 'Administrators, Users' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to *S-1-5-32-544, *S-1-5-32-545 (Administrators, Users).
User Rights\Shut Down The System

## 90.35 Ensure 'Take Ownership' is set to 'Administrators' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to *S-1-5-32-544 (Administrators).
User Rights\Take Ownership
Note: Include only one User or Group per line in the Settings Catalog configuration
screen.

## 91.1 Ensure 'Hypervisor Enforced Code Integrity' is set to 'Enabled with UEFI lock' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled with UEFI lock.
Virtualization Based Technology\Hypervisor Enforced Code Integrity

## 91.2 Ensure 'Require UEFI Memory Attributes Table' is set to 'Require UEFI Memory Attributes Table' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Require UEFI Memory Attributes Table.
Virtualization Based Technology\Require UEFI Memory Attributes Table

## 94.1 Ensure 'Allow Auto Connect To Wi Fi Sense Hotspots' is set to 'Block' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Block.
Wi-Fi Settings\Allow Auto Connect To Wi Fi Sense Hotspots

## 95.1 Ensure 'Allow widgets' is set to 'Not allowed' (Automated)

Level: L2

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Not Allowed.
Widgets\Allow widgets

## 98.1 Ensure 'Enable ESS with Supported Peripherals' is set to 'Enhanced sign-in security will be enabled…' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enhanced sign-in security will be enabled…:
Windows Hello For Business\Enable ESS with Supported Peripherals

## 98.2 Ensure 'Facial Features Use Enhanced Anti Spoofing' is set to 'true' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to true.
Windows Hello For Business\Facial Features Use Enhanced Anti Spoofing

## 98.3 Ensure 'Minimum PIN Length' is set to '6 more character(s)' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to 6 (or more character(s)):
Windows Hello For Business\Minimum PIN Length

## 98.4 Ensure 'Require Security Device' is set to 'true' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to true:
Windows Hello For Business\Require Security Device

## 99.1 Ensure 'Allow suggested apps in Windows Ink Workspace' is set to 'Block' (Automated)

Level: L2

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Block.
Windows Ink Workspace\Allow suggested apps in Windows Ink Workspace

## 99.2 Ensure 'Allow Windows Ink Workspace' is set to 'Enabled: but the user can't access it above the lock screen' OR 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Ink workspace is enabled (feature is turned
on), but the user can't access it above the lock screen OR Access
to ink workspace is disabled. The feature is turned off.
Windows Ink Workspace\Allow Windows Ink Workspace

## 102.1 Ensure 'Allow Clipboard Redirection' is set to 'Not allowed' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Not allowed.
Windows Sandbox\Allow Clipboard Redirection

## 102.2 Ensure 'Allow Networking' is set to 'Not allowed' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Not allowed.
Windows Sandbox\Allow Networking

## 104.1 Ensure 'Allow Auto Update' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to anything other than "Turn off automatic updates".
Windows Update For Business\Allow Auto Update

## 104.2 Ensure 'Defer Feature Updates Period in Days' is set to 'Enabled: 180 or more days' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled: 180 or more days.
Windows Update for Business\Defer Feature Updates Period in Days

## 104.3 Ensure 'Manage preview builds' is set to 'Disable Preview builds' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Disable Preview builds.
Windows Update For Business\Manage preview builds

## 104.4 Ensure 'Scheduled Install Day' is set to 'Every day' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Every day.
Windows Update For Business\Scheduled Install Day

## 104.5 Ensure 'Block "Pause Updates" ability' is set to 'Block' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Block:
Windows Update For Business\Block "Pause Updates" ability

## 105.1 Ensure 'Require PIN For Pairing' is set to 'Enabled: Pairing ceremony for new devices will always require a PIN' OR 'All pairings will require PIN' (Automated)

Level: L1

To establish the recommended configuration via configuration profiles, set the following
Settings Catalog path to Enabled: Pairing ceremony for new devices will
always require a PIN' OR All pairings will require PIN.
Administrative Templates\Network\Wireless Display\Require pin pairing

## 106.1.1 Ensure 'Device Health: BitLocker' is set to 'Require' (Manual)

Level: L1

To establish the recommended configuration from Microsoft Intune Admin Center:
1. Navigate to Endpoint security > Compliance policies.
2. Create or edit a Compliance policy.
3. Under Device Health, set BitLocker to Require.

## 106.1.2 Ensure 'Device Health: Secure Boot' is set to 'Require' (Manual)

Level: L1

To establish the recommended configuration from Microsoft Intune Admin Center:
1. Navigate to Endpoint security > Compliance policies.
2. Create or edit a Compliance policy.
3. Under Device Health, set Secure Boot to Require.

## 106.1.3 Ensure 'Device Health: Code integrity' is set to 'Require' (Manual)

Level: L1

To establish the recommended configuration from Microsoft Intune Admin Center:
1. Navigate to Endpoint security > Compliance policies.
2. Create or edit a Compliance policy.
3. Under Device Health, set Code integrity to Require.

## 106.2.1.1 Ensure 'System Security: Device Security: Firewall' is set to 'Require' (Manual)

Level: L1

To establish the recommended configuration from Microsoft Intune Admin Center:
1. Navigate to Endpoint security > Compliance policies.
2. Create or edit a Compliance policy.
3. Under System Security\Device Security, set Firewall to Require.

## 106.2.1.2 Ensure 'System Security: Device Security: Trusted Platform Module (TPM)' is set to 'Require' (Manual)

Level: L1

To establish the recommended configuration from Microsoft Intune Admin Center:
1. Navigate to Endpoint security > Compliance policies.
2. Create or edit a Compliance policy.
3. Under System Security\Device Security, set Trusted Platform
Module (TPM) to Require.

## 106.2.1.3 Ensure 'System Security: Device Security: Antivirus' is set to 'Require' (Manual)

Level: L1

To establish the recommended configuration from Microsoft Intune Admin Center:
1. Navigate to Endpoint security > Compliance policies.
2. Create or edit a Compliance policy.
3. Under System Security\Device Security, set Antivirus to Require.

## 106.2.1.4 Ensure 'System Security: Device Security: Antispyware' is set to 'Require' (Manual)

Level: L1

To establish the recommended configuration from Microsoft Intune Admin Center:
1. Navigate to Endpoint security > Compliance policies.
2. Create or edit a Compliance policy.
3. Under System Security\Device Security, set Antispyware to
Require.

## 107.1 Ensure 'Backup Directory' is set to 'Backup the password to Azure AD only' (Automated)

Level: L1

To establish the recommended configuration from Microsoft Intune Admin Center:
1. Navigate to Endpoint security > Account protection.
2. Create or edit a LAPS policy of the type Local admin password solution
(Windows LAPS).
3. Set Backup Directory to Backup the password to Azure AD only.

## 107.2 Ensure 'Password Age Days' is set to 'Configured: 30 or fewer' (Automated)

Level: L1

To establish the recommended configuration from Microsoft Intune Admin Center:
1. Navigate to Endpoint security > Account protection.
2. Create or edit a LAPS policy type Local admin password solution
(Windows LAPS).
3. Set Password Age Days to Configured: 30 (or fewer)

## 107.3 Ensure 'Password Complexity' is set to 'Large letters + small letters + numbers + special characters' or higher (Automated)

Level: L1

To establish the recommended configuration from Microsoft Intune Admin Center:
1. Navigate to Endpoint security > Account protection.
2. Create or edit a LAPS policy type Local admin password solution
(Windows LAPS).
3. Set Password Complexity to Large letters + small letters +
numbers + specials, Large letters + small letters + numbers +
specials (improved readability), Passphrase (long words),
Passphrase (short words), or Passphrase (short words with
unique prefixes).

## 107.4 Ensure 'Password Length' is set to 'Configured: 15 or more' (Automated)

Level: L1

To establish the recommended configuration from Microsoft Intune Admin Center:
1. Navigate to Endpoint security > Account protection.
2. Create or edit a LAPS policy type Local admin password solution
(Windows LAPS).
3. Set Password Length to Configured: 15 (or more).

## 107.5 Ensure 'Post-authentication actions' is set to 'Reset the password and logoff the managed account' or higher (Automated)

Level: L1

To establish the recommended configuration from Microsoft Intune Admin Center:
1. Navigate to Endpoint security > Account protection.
2. Create or edit a LAPS policy type Local admin password solution
(Windows LAPS).
3. Set Post Authentication Actions to Reset the password and
logoff the managed account (or higher).
Note: Both Reset the password and logoff the managed account and
Reset the password and reboot are considered passing states.

## 107.6 Ensure 'Post Authentication Reset Delay' is set to 'Configured: 8 or fewer hours, but not 0' (Automated)

Level: L1

To establish the recommended configuration from Microsoft Intune Admin Center:
1. Navigate to Endpoint security > Account protection.
2. Create or edit a LAPS policy type Local admin password solution
(Windows LAPS).
3. Set Post Authentication Reset Delay to Configured: 8 (or fewer
hours, but not 0).
