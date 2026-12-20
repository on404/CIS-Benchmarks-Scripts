# Remediation steps - CIS VMware vSphere 8.0 vCenter STIG Benchmark v1.0.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 VCSA-80-000009 The vCenter Server must use DOD-approved encryption to protect the confidentiality of network sessions. (Manual)

Level: CAT II

From the vSphere Client, go to Developer Center \>\> API Explorer.
Select "appliance" from the "Select API" drop down list then scroll down to the
"tls/profiles/global" section.
Expand the PUT call and enter the following in the value box:
{
"profile": "NIST_2024"
}
Click Execute and Continue to configure a new global TLS profile.
or
From a PowerCLI command prompt while connected to the vCenter server, run the
following command:
Invoke-SetProfilesGlobalAsync -TlsProfilesGlobalSetSpec (Initialize-
TlsProfilesGlobalSetSpec -VarProfile NIST_2024)
To monitor the status of the operation the task id from the command output can be used
with the "Invoke-GetTask" command. For example:
Invoke-GetTask -Task 66b247c2-fe02-4425-9338-
1c88eb856138:com.vmware.appliance.tls.profiles.global

## 1.2 VCSA-80-000023 The vCenter Server must enforce the limit of three consecutive invalid login attempts by a user. (Manual)

Level: CAT II

From the vSphere Client, go to Administration \>\> Single Sign On \>\> Configuration \>\>
Local Accounts \>\> Lockout Policy.
Click "Edit".
Set the "Maximum number of failed login attempts" to "3" and click "Save".

## 1.3 VCSA-80-000024 The vCenter Server must display the Standard Mandatory DOD Notice and Consent Banner before logon. (Manual)

Level: CAT II

From the vSphere Client, go to Administration \>\> Single Sign On \>\> Configuration \>\>
Login Message.
Click "Edit".
Click the "Show login message" slider to enable.
Configure the "Login message" to "DOD User Agreement".
Click the "Consent checkbox" slider to enable.
Set the "Details of login message" to the Standard Mandatory DOD Notice and Consent
Banner text.
Click "Save".

## 1.4 VCSA-80-000034 The vCenter Server must produce audit records containing information to establish what type of events occurred. (Manual)

Level: CAT II

From the vSphere Client, go to Host and Clusters.
Select a vCenter Server \>\> Configure \>\> Settings \>\> Advanced Settings.
Click "Edit Settings" and configure the "config.log.level" setting to "info".
or
From a PowerCLI command prompt while connected to the vCenter server, run the
following command:
Get-AdvancedSetting -Entity -Name config.log.level | Set-AdvancedSetting -Value info

## 1.5 VCSA-80-000057 vCenter Server plugins must be verified. (Manual)

Level: CAT II

From the vSphere Client, go to Administration \>\> Solutions \>\> Client Plug-Ins, click the
radio button next to the unknown plug-in, and click "Disable".
If the plugin will not be needed in the future, proceed to uninstall the plug-in.
To uninstall plug-ins, do the following:
If vCenter Server is in linked mode, perform this procedure on the vCenter Server that is
used to install the plug-in initially and then restart the vCenter Server services on the
linked vCenter Server:
In a web browser, navigate to "http://vCenter_Server_name_or_IP/mob", where
"vCenter_Server_name_or_IP/mob" is the name of the vCenter Server or its IP address.
Click "Content".
Click "ExtensionManager".
Select and copy the name of the plug-in to be removed from the list of values under
"Properties".
Click "UnregisterExtension". A new window appears.
Paste the name of the plug-in and click "Invoke Method". This removes the plug-in.
Close the window.
Refresh the Managed Object Type:ManagedObjectReference:ExtensionManager
window to verify the plug-in is removed successfully.
Note: If the plug-in still appears, restart the vSphere Client.
Note: The Managed Object Browser (MOB) may have to be enabled temporarily if it was
disabled previously.

## 1.6 VCSA-80-000059 The vCenter Server must uniquely identify and authenticate users or processes acting on behalf of users. (Manual)

Level: CAT II

When using the embedded identity provider type, perform the following:
From the vSphere Web Client, go to Administration \>\> Single Sign On \>\> Configuration
\>\> Identity Provider \>\> Identity Sources.
Click "Add".
Select either "Active Directory over LDAP" or "Active Directory (Windows Integrated
Authentication)" and configure appropriately.
Note: Windows Integrated Authentication requires that the vCenter server be joined to
Active Directory before configuration via Administration \>\> Single Sign On \>\>
Configuration \>\> Identity Provider \>\> Active Directory Domain.
OR
To change the identity provider type to a third-party identity provider such as Microsoft
ADFS, perform the following:
From the vSphere Web Client, go to Administration \>\> Single Sign On \>\> Configuration
\>\> Identity Provider.
Click "Change Identity Provider".
Select "Microsoft ADFS" and click "Next".
Enter the ADFS server information and User and Group details and click "Finish".
For additional information on configuring ADFS for use with vCenter, refer to the
vSphere documentation.

## 1.7 VCSA-80-000060 The vCenter Server must require multifactor authentication. (Manual)

Level: CAT II

To configure smart card authentication for vCenter when using the embedded identity
provider, refer to the vSphere documentation.
For vCenter Servers using a third-party identity provider, consult the product's
documentation for enabling multifactor authentication.

## 1.8 VCSA-80-000069 The vCenter Server passwords must be at least 15 characters in length. (Manual)

Level: CAT II

From the vSphere Client, go to Administration \>\> Single Sign On \>\> Configuration \>\>
Local Accounts \>\> Password Policy.
Click "Edit".
Set the "Minimum Length" to "15" and click "Save".

## 1.9 VCSA-80-000070 The vCenter Server must prohibit password reuse for a minimum of five generations. (Manual)

Level: CAT II

From the vSphere Client, go to Administration \>\> Single Sign On \>\> Configuration \>\>
Local Accounts \>\> Password Policy.
Click "Edit".
Set the "Restrict reuse" to "5" and click "Save".

## 1.10 VCSA-80-000072 The vCenter Server passwords must contain at least one lowercase character. (Manual)

Level: CAT II

From the vSphere Client, go to Administration \>\> Single Sign On \>\> Configuration \>\>
Local Accounts \>\> Password Policy.
Click "Edit".
Set "lowercase characters" to at least "1" and click "Save".

## 1.11 VCSA-80-000071 The vCenter Server passwords must contain at least one uppercase character. (Manual)

Level: CAT II

From the vSphere Client, go to Administration \>\> Single Sign On \>\> Configuration \>\>
Local Accounts \>\> Password Policy.
Click "Edit".
Set "uppercase characters" to at least "1" and click "Save".

## 1.12 VCSA-80-000073 The vCenter Server passwords must contain at least one numeric character. (Manual)

Level: CAT II

From the vSphere Client, go to Administration \>\> Single Sign On \>\> Configuration \>\>
Local Accounts \>\> Password Policy.
Click "Edit".
Set "numeric characters" to at least "1" and click "Save".

## 1.13 VCSA-80-000074 The vCenter Server passwords must contain at least one special character. (Manual)

Level: CAT II

From the vSphere Client, go to Administration \>\> Single Sign On \>\> Configuration \>\>
Local Accounts \>\> Password Policy.
Click "Edit".
Set "special characters" to at least "1" and click "Save".

## 1.14 VCSA-80-000077 The vCenter Server must enable FIPS-validated cryptography. (Manual)

Level: CAT I

From the vSphere Web Client go to Developer Center \>\> API Explorer.
From the "Select API" drop-down menu, select appliance.
Expand system/security/global_fips \>\> PUT.
In the response body under "Try it out" paste the following:
{
"enabled": true
}
Click "Execute".
or
From a PowerCLI command prompt while connected to the vCenter server, run the
following command:
$spec = Initialize-SystemSecurityGlobalFipsUpdateSpec -Enabled $true; Invoke-
SetSystemGlobalFips -SystemSecurityGlobalFipsUpdateSpec $spec
Note: The vCenter server reboots after FIPS is enabled or disabled.

## 1.15 VCSA-80-000080 The vCenter Server must enable revocation checking for certificate-based authentication. (Manual)

Level: CAT II

From the vSphere Client, go to Administration \>\> Single Sign On \>\> Configuration \>\>
Identity Provider \>\> Smart Card Authentication.
Under Smart Card Authentication settings \>\> Certificate Revocation, click the "Edit"
button.
Configure revocation checking per site requirements. OCSP with CRL failover is
recommended.
Note: If FIPS mode is enabled on vCenter, OCSP revocation validation may not function
and CRL bay be used instead.
By default, both locations are pulled from the cert. CRL location can be overridden in
this screen, and local responders can be specified via the sso-config command line tool.
Refer to the vSphere documentation for more information.

## 1.16 VCSA-80-000079 The vCenter Server must enforce a 90-day maximum password lifetime restriction. (Manual)

Level: CAT II

From the vSphere Client, go to Administration \>\> Single Sign On \>\> Configuration \>\>
Local Accounts \>\> Password Policy.
Click "Edit".
Set "Maximum lifetime" to "90" and click "Save".

## 1.17 VCSA-80-000089 The vCenter Server must terminate vSphere Client sessions after 15 minutes of inactivity. (Manual)

Level: CAT II

From the vSphere Client, go to Administration \>\> Deployment \>\> Client Configuration.
Click "Edit" and enter "15" minutes into the "Session timeout" setting. Click "Save".

## 1.18 VCSA-80-000095 The vCenter Server user roles must be verified. (Manual)

Level: CAT II

To update a user's or group's permissions to an existing role with reduced permissions,
do the following:
From the vSphere Client, go to Administration \>\> Access Control \>\> Global
Permissions.
Select the user or group, click the pencil button, change the assigned role, and click
"OK".
Note: If permissions are assigned on a specific object, the role must be updated where
it is assigned (for example, at the cluster level).
To create a new role with reduced permissions, do the following:
From the vSphere Client, go to Administration \>\> Access Control \>\> Roles.
Click the green plus sign and enter a name for the role and select only the specific
permissions required.
Users can then be assigned to the newly created role.

## 1.19 VCSA-80-000110 The vCenter Server must manage excess capacity, bandwidth, or other redundancy to limit the effects of information flooding types of denial-of-service (DoS) attacks by enabling Network I/O Control (NIOC). (Manual)

Level: CAT II

From the vSphere Client, go to Networking.
Select a distributed switch \>\> Configure \>\> Settings \>\> Properties.
In the "Properties" pane, click "Edit". Change "Network I/O Control" to "Enabled". Click
"OK".
or
From a PowerCLI command prompt while connected to the vCenter server, run the
following command:
(Get-VDSwitch "VDSwitch Name" | Get-
View).EnableNetworkResourceManagement($true)

## 1.20 VCSA-80-000123 The vCenter Server must provide an immediate real-time alert to the system administrator (SA) and information system security officer (ISSO), at a minimum, on every Single Sign-On (SSO) account action. (Manual)

Level: CAT II

From the vSphere Client, go to Host and Clusters.
Select a vCenter Server \>\> Configure \>\> Security \>\> Alarm Definitions.
Click "Add".
Provide the alarm name of "SSO account actions -
com.vmware.sso.PrincipalManagement" and an optional description.
From the "Target type" dropdown menu, select "vCenter Server".
Click "Next".
Paste "com.vmware.sso.PrincipalManagement" (without quotes) in the line after "IF"
and press "Enter".
Next to "Trigger the alarm and", select "Show as Warning".
Configure the desired notification actions that will inform the SA and ISSO of the event.
Click "Next". Click "Next" again. Click "Create".

## 1.21 VCSA-80-000145 The vCenter Server must set the interval for counting failed login attempts to at least 15 minutes. (Manual)

Level: CAT II

From the vSphere Client, go to Administration \>\> Single Sign On \>\> Configuration \>\>
Local Accounts \>\> Lockout Policy.
Click "Edit".
Set the "Time interval between failures" to "900" and click "Save".

## 1.22 VCSA-80-000148 The vCenter Server must be configured to send logs to a central log server. (Manual)

Level: CAT II

Open the VAMI by navigating to https://\<vCenter server\>:5480.
Log in with local operating system administrative credentials or with an SSO account
that is a member of the "SystemConfiguration.BashShellAdministrator" group.
Select "Syslog" on the left navigation pane.
On the resulting pane on the right, click "Edit" or "Configure".
Edit or add the address and port of a site-specific syslog aggregator or Security
Information Event Management (SIEM) system with the appropriate protocol.
User Datagram Protocol (UDP) is discouraged due to its stateless and unencrypted
nature. Transport Layer Security (TLS) is preferred.
Click "Save".

## 1.23 VCSA-80-000150 The vCenter server must provide an immediate real-time alert to the system administrator (SA) and information system security officer (ISSO), at a minimum, of all audit failure events requiring real-time alerts. (Manual)

Level: CAT II

Configure the Central Logging Server being used to alert the SA and ISSO, at a
minimum, on any AO-defined events.

## 1.24 VCSA-80-000158 The vCenter Server must compare internal information system clocks at least every 24 hours with an authoritative time server. (Manual)

Level: CAT II

Open the VAMI by navigating to https://\<vCenter server\>:5480.
Log in with local operating system administrative credentials or with an SSO account
that is a member of the "SystemConfiguration.BashShellAdministrator" group.
Select "Time" on the left navigation pane.
On the resulting pane on the right, click "Edit" under "Time Synchronization".
Select "NTP" for "Mode" and enter a list of authorized time servers separated by
commas. Click "Save".

## 1.25 VCSA-80-000195 The vCenter Server Machine Secure Sockets Layer (SSL) certificate must be issued by a DOD certificate authority. (Manual)

Level: CAT II

Obtain a DOD-issued certificate and private key for each vCenter in the system
following the requirements below:
Key size: 2048 bits or more (PEM encoded)
CRT format (Base-64)
x509 version 3
SubjectAltName must contain DNS Name=\<machine_FQDN\>
Contains the following Key Usages: Digital Signature, Non Repudiation, Key
Encipherment
Export the entire certificate issuing chain up to the root in Base-64 format. Concatenate
the individual certificates into one file with the ".cer" extension.
From the vSphere Client, go to Administration \>\> Certificates \>\> Certificate
Management \>\> Machine SSL Certificate.
Click Actions \>\> Import and Replace Certificate.
Select the "Replace with external CA certificate" radio button and click "Next".
Supply the CA-issued certificate , the exported roots file, and the private key.
Click "Replace".

## 1.26 VCSA-80-000196 The vCenter Server must enable data at rest encryption for vSAN. (Manual)

Level: CAT II

From the vSphere Client, go to Host and Clusters.
Select the vCenter Server \>\> Select the target cluster \>\> Configure \>\> vSAN \>\>
Services \>\> Data Services.
Click "Edit".
Enable "Data-At-Rest encryption" and select a pre-configured key provider from the
drop down. Click "Apply".
Note: Before enabling, read and understand the operational implications of enabling
data at rest encryption in vSAN and how it effects capacity, performance, and recovery
scenarios.

## 1.27 VCSA-80-000248 The vCenter Server must disable the Customer Experience Improvement Program (CEIP). (Manual)

Level: CAT II

From the vSphere Client, go to Administration \>\> Deployment \>\> Customer Experience
Improvement Program.
Click "Leave Program".

## 1.28 VCSA-80-000253 The vCenter server must enforce SNMPv3 security features where SNMP is required. (Manual)

Level: CAT II

At the command prompt on the vCenter Server Appliance, run the following commands:
appliancesh
snmp.set --authentication SHA1
snmp.set --privacy AES128
To change the security level of a user, run the following command:
snmp.set --users /\<auth_password\> \<priv_password\>/priv

## 1.29 VCSA-80-000265 The vCenter server must disable SNMPv1/2 receivers. (Manual)

Level: CAT II

From the vSphere Client, go to Host and Clusters.
Select a vCenter Server \>\> Configure \>\> Settings \>\> General.
Click "Edit".
On the "SNMP receivers" tab, ensure all receivers are disabled.

## 1.30 VCSA-80-000266 The vCenter Server must require an administrator to unlock an account locked due to excessive login failures. (Manual)

Level: CAT II

From the vSphere Client, go to Administration \>\> Single Sign On \>\> Configuration \>\>
Local Accounts \>\> Lockout Policy.
Click "Edit".
Set the "Unlock time" to "0" and click "Save".

## 1.31 VCSA-80-000267 The vCenter Server must disable the distributed virtual switch health check. (Manual)

Level: CAT II

From the vSphere Client, go to "Networking".
Select a distributed switch \>\> Configure \>\> Settings \>\> Health Check.
Click "Edit".
Disable the "VLAN and MTU" and "Teaming and failover" checks.
Click "OK".
or
From a PowerCLI command prompt while connected to the vCenter server, run the
following command:
Get-View -ViewType DistributedVirtualSwitch | ?{($.config.HealthCheckConfig |
?{$.enable -notmatch "False"})}| %{$_.UpdateDVSHealthCheckConfig(@((New-Object
Vmware.Vim.VMwareDVSVlanMtuHealthCheckConfig -property @{enable=0}),(New-
Object Vmware.Vim.VMwareDVSTeamingHealthCheckConfig -property
@{enable=0})))}

## 1.32 VCSA-80-000268 The vCenter Server must set the distributed port group Forged Transmits policy to "Reject". (Manual)

Level: CAT II

From the vSphere Client, go to "Networking".
Select a distributed switch \>\> Select a port group \>\> Configure \>\> Settings \>\> Policies.
Click "Edit".
Click the "Security" tab.
Set "Forged Transmits" to "Reject".
Click "OK".
or
From a PowerCLI command prompt while connected to the vCenter server, run the
following commands:
Get-VDSwitch | Get-VDSecurityPolicy | Set-VDSecurityPolicy -ForgedTransmits $false
Get-VDPortgroup | ?{$_.IsUplink -eq $false} | Get-VDSecurityPolicy | Set-
VDSecurityPolicy -ForgedTransmits $false

## 1.33 VCSA-80-000269 The vCenter Server must set the distributed port group Media Access Control (MAC) Address Change policy to "Reject". (Manual)

Level: CAT II

From the vSphere Client, go to "Networking".
Select a distributed switch \>\> Select a port group \>\> Configure \>\> Settings \>\> Policies.
Click "Edit".
Click the "Security" tab.
Set "MAC Address Changes" to "Reject".
Click "OK".
or
From a PowerCLI command prompt while connected to the vCenter server, run the
following commands:
Get-VDSwitch | Get-VDSecurityPolicy | Set-VDSecurityPolicy -MacChanges $false
Get-VDPortgroup | ?{$_.IsUplink -eq $false} | Get-VDSecurityPolicy | Set-
VDSecurityPolicy -MacChanges $false

## 1.34 VCSA-80-000270 The vCenter Server must set the distributed port group Promiscuous Mode policy to "Reject". (Manual)

Level: CAT II

From the vSphere Client, go to "Networking".
Select a distributed switch \>\> Select a port group \>\> Configure \>\> Settings \>\> Policies.
Click "Edit".
Click the "Security" tab.
Set "Promiscuous Mode" to "Reject".
Click "OK".
or
From a PowerCLI command prompt while connected to the vCenter server, run the
following commands:
Get-VDSwitch | Get-VDSecurityPolicy | Set-VDSecurityPolicy -AllowPromiscuous $false
Get-VDPortgroup | ?{$_.IsUplink -eq $false} | Get-VDSecurityPolicy | Set-
VDSecurityPolicy -AllowPromiscuous $false

## 1.35 VCSA-80-000271 The vCenter Server must only send NetFlow traffic to authorized collectors. (Manual)

Level: CAT II

To remove collector IPs, do the following:
From the vSphere Client, go to "Networking".
Select a distributed switch \>\> Configure \>\> Settings \>\> NetFlow.
Click "Edit".
Remove any unknown collector IPs.
or
From a PowerCLI command prompt while connected to the vCenter server, run the
following commands:
$dvs = Get-VDSwitch dvswitch | Get-View
ForEach($vs in $dvs){
$spec = New-Object VMware.Vim.VMwareDVSConfigSpec
$spec.configversion = $vs.Config.ConfigVersion
$spec.IpfixConfig = New-Object VMware.Vim.VMwareIpfixConfig
$spec.IpfixConfig.CollectorIpAddress = ""
$spec.IpfixConfig.CollectorPort = "0"
$spec.IpfixConfig.ActiveFlowTimeout = "60"
$spec.IpfixConfig.IdleFlowTimeout = "15"
$spec.IpfixConfig.SamplingRate = "0"
$spec.IpfixConfig.InternalFlowsOnly = $False
$vs.ReconfigureDvs_Task($spec)
}
Note: This will reset the NetFlow collector configuration back to the defaults.
To disable NetFlow on a distributed port group, do the following:
From the vSphere Client, go to "Networking".
Select a distributed port group \>\> Configure \>\> Settings \>\> Policies.
Click "Edit".
Click the "Monitoring" tab.
Change "NetFlow" to "Disabled".
or
From a PowerCLI command prompt while connected to the vCenter server, run the
following commands:
$pgs = Get-VDPortgroup | Get-View
ForEach($pg in $pgs){
$spec = New-Object VMware.Vim.DVPortgroupConfigSpec
$spec.configversion = $pg.Config.ConfigVersion
$spec.defaultPortConfig = New-Object VMware.Vim.VMwareDVSPortSetting
$spec.defaultPortConfig.ipfixEnabled = New-Object VMware.Vim.BoolPolicy
$spec.defaultPortConfig.ipfixEnabled.inherited = $false
$spec.defaultPortConfig.ipfixEnabled.value = $false
$pg.ReconfigureDVPortgroup_Task($spec)
}

## 1.36 VCSA-80-000272 The vCenter Server must configure all port groups to a value other than that of the native virtual local area network (VLAN). (Manual)

Level: CAT II

From the vSphere Client, go to "Networking".
Select a distributed switch \>\> Select a distributed port group \>\> Configure \>\> Settings
\>\> Policies.
Click "Edit".
Click the "VLAN" tab.
Change the VLAN ID to a nonnative VLAN.
Click "OK".
or
From a PowerCLI command prompt while connected to the vCenter server, run the
following command:
Get-VDPortgroup "portgroup name" | Set-VDVlanConfiguration -VlanId "New VLAN"

## 1.37 VCSA-80-000273 The vCenter Server must not configure VLAN Trunking unless Virtual Guest Tagging (VGT) is required and authorized. (Manual)

Level: CAT II

From the vSphere Client, go to "Networking".
Select a distributed switch \>\> Select a distributed port group \>\> Configure \>\> Settings
\>\> Policies.
Click "Edit".
Click the "VLAN" tab.
If "VLAN trunking" is not authorized, remove it by setting "VLAN type" to "VLAN" and
configure an appropriate VLAN ID. Click "OK".
If "VLAN trunking" is authorized but the range is too broad, modify the range in the
"VLAN trunk range" field to the minimum necessary and authorized range. An example
range would be "1,3-5,8". Click "OK".
or
From a PowerCLI command prompt while connected to the vCenter server, run the
following command to configure trunking:
Get-VDPortgroup "Portgroup Name" | Set-VDVlanConfiguration -VlanTrunkRange
"\<VLAN Range(s) comma separated\>"
or
Run this command to configure a single VLAN ID:
Get-VDPortgroup "Portgroup Name" | Set-VDVlanConfiguration -VlanId "\<New VLAN\>"

## 1.38 VCSA-80-000275 The vCenter Server must configure the "vpxuser" auto-password to be changed every 30 days. (Manual)

Level: CAT II

From the vSphere Client, go to Host and Clusters.
Select a vCenter Server \>\> Configure \>\> Settings \>\> Advanced Settings.
Click "Edit Settings" and configure the "VirtualCenter.VimPasswordExpirationInDays"
value to "30" or if the value does not exist create it by entering the values in the "Key"
and "Value" fields and clicking "Add".
or
From a PowerCLI command prompt while connected to the vCenter server, run the
following command:
If the setting already exists:
Get-AdvancedSetting -Entity -Name VirtualCenter.VimPasswordExpirationInDays | Set-
AdvancedSetting -Value 30
If the setting does not exist:
New-AdvancedSetting -Entity -Name VirtualCenter.VimPasswordExpirationInDays -
Value 30

## 1.39 VCSA-80-000276 The vCenter Server must configure the "vpxuser" password to meet length policy. (Manual)

Level: CAT II

From the vSphere Client, go to Host and Clusters.
Select a vCenter Server \>\> Configure \>\> Settings \>\> Advanced Settings.
Click "Edit Settings" and configure the "config.vpxd.hostPasswordLength" value to "32".
or
From a PowerCLI command prompt while connected to the vCenter server, run the
following command:
Get-AdvancedSetting -Entity -Name config.vpxd.hostPasswordLength | Set-
AdvancedSetting -Value 32

## 1.40 VCSA-80-000274 The vCenter Server must not configure all port groups to virtual local area network (VLAN) values reserved by upstream physical switches. (Manual)

Level: CAT II

From the vSphere Client, go to "Networking".
Select a distributed switch \>\> Select a distributed port group \>\> Configure \>\> Settings
\>\> Policies.
Click "Edit".
Click the "VLAN" tab. Change the VLAN ID to an unreserved VLAN ID.
Click "OK".
or
From a PowerCLI command prompt while connected to the vCenter server, run the
following command:
Get-VDPortgroup "portgroup name" | Set-VDVlanConfiguration -VlanId "New VLAN"

## 1.41 VCSA-80-000277 The vCenter Server must be isolated from the public internet but must still allow for patch notification and delivery. (Manual)

Level: CAT III

Option 1:
From the vSphere Client, go to Lifecycle Manager \>\> Settings \>\> Patch Setup.
Click the "Change Download Source" button.
Select the "Download patches from a UMDS shared repository" radio button and supply
a valid UMDS repository.
Click "Save".
Option 2:
From the vSphere Client, go to Lifecycle Manager \>\> Settings \>\> Patch Setup.
Click the "Change Download Source" button.
Select the "Download patches directly from the internet" radio button.
Click "Save".
Navigate to the vCenter Server Management interface at https://:5480 \>\> Networking
\>\> Proxy Settings.
Click "Edit".
Slide "HTTPS" to "Enabled".
Supply the appropriate proxy server configuration.
Click "Save".
Option 3:
From the vSphere Client, go to Lifecycle Manager \>\> Settings \>\> Patch Downloads.
Click "Edit" and uncheck "Download patches".
Under "Patch Setup" select each download source and click Disable.

## 1.42 VCSA-80-000278 The vCenter Server must use unique service accounts when applications connect to vCenter. (Manual)

Level: CAT II

For applications sharing service accounts, create a new service account to assign to the
application so that no application shares a service account with another.
When standing up a new application that requires access to vCenter, always create a
new service account prior to installation and grant only the permissions needed for that
application.

## 1.43 VCSA-80-000279 The vCenter Server must protect the confidentiality and integrity of transmitted information by isolating Internet Protocol (IP)-based storage traffic. (Manual)

Level: CAT II

Configuration of an IP-based VMkernel will be unique to each environment.
To configure VLANs and traffic types, do the following:
Standard switch:
From the vSphere Client, select the ESXi host and go to Configure \>\> Networking \>\>
VMkernel adapters.
Select the Storage VMkernel (for any IP-based storage). Click "Edit..." and click the
"Port properties" tab.
Uncheck everything (unless vSAN).
Click the "IPv4" settings or "IPv6" settings tab.
Enter the appropriate IP address and subnet information.
Click "OK".
From the vSphere Client, select the ESXi host and go to Configure \>\> Networking \>\>
Virtual switches. Select a standard switch.
For each storage port group (iSCSI, NFS, vSAN), select the port group and click "...".
Click "Edit Settings". On the "Properties" tab, enter the appropriate VLAN ID and click
"OK".
Distributed switch:
From the vSphere Client, go to "Networking".
Select a distributed switch \>\> Configure \>\> Settings \>\> Topology.
Select the Storage VMkernel (for any IP-based storage). Click "..." and click "Edit
Settings".
On the "Port properties" tab, uncheck everything (unless vSAN).
Click the "IPv4" settings or "IPv6" settings tab.
Enter the appropriate IP address and subnet information.
Click "OK".
From the vSphere Client, go to "Networking".
Select and expand a distributed switch.
For each storage port group (iSCSI, NFS, vSAN), select the port group and navigate to
Configure \>\> Settings \>\> Properties.
Click "Edit".
Click the "VLAN" tab.
Enter the appropriate VLAN type and ID and click "OK".

## 1.44 VCSA-80-000280 The vCenter server must be configured to send events to a central log server. (Manual)

Level: CAT II

From the vSphere Client, go to Host and Clusters.
Select a vCenter Server \>\> Configure \>\> Settings \>\> Advanced Settings.
Click "Edit Settings" and configure the "vpxd.event.syslog.enabled" setting to "true".
or
From a PowerCLI command prompt while connected to the vCenter server, run the
following command:
Get-AdvancedSetting -Entity -Name vpxd.event.syslog.enabled | Set-AdvancedSetting -
Value true

## 1.45 VCSA-80-000281 The vCenter Server must disable or restrict the connectivity between vSAN Health Check and public Hardware Compatibility List (HCL) by use of an external proxy server. (Manual)

Level: CAT II

From the vSphere Client, go to Host and Clusters.
Select the vCenter Server \>\> Configure \>\> vSAN \>\> Internet Connectivity.
Click "Edit".
If the HCL internet download is not required, ensure that "Status" is "Disabled".
If the HCL internet download is required, ensure that "Status" is "Enabled" and that a
proxy host is appropriately configured.

## 1.46 VCSA-80-000282 The vCenter Server must configure the vSAN Datastore name to a unique name. (Manual)

Level: CAT II

From the vSphere Client, go to Host and Clusters.
Select a vSAN Enabled Cluster \>\> Datastores.
Right-click on the datastore named "vsanDatastore" and select "Rename".
Rename the datastore based on site-specific naming standards.
Click "OK".
or
From a PowerCLI command prompt while connected to the vCenter server, run the
following commands:
If($(Get-Cluster | where {$.VsanEnabled} | Measure).Count -gt 0){
Write-Host "vSAN Enabled Cluster found"
$Clusters = Get-Cluster | where {$.VsanEnabled}
Foreach ($clus in $clusters){
$clus | Get-Datastore | where {$_.type -match "vsan"} | Set-Datastore -Name
$(($clus.name) + "_vSAN_Datastore")
}
}
else{
Write-Host "vSAN is not enabled, this finding is not applicable."
}

## 1.47 VCSA-80-000283 The vCenter Server must disable Username/Password and Windows Integrated Authentication. (Manual)

Level: CAT II

From the vSphere Client, go to Administration \>\> Single Sign On \>\> Configuration \>\>
Identity Provider \>\> Smart Card Authentication.
Next to "Authentication method", click "Edit".
Select to radio button to "Enable smart card authentication".
Click "Save".
To re-enable password authentication for troubleshooting purposes, run the following
command on the vCenter Server Appliance:
/opt/vmware/bin/sso-config.sh -set_authn_policy -pwdAuthn true -winAuthn false -
certAuthn false -securIDAuthn false -t vsphere.local

## 1.48 VCSA-80-000284 The vCenter Server must restrict access to the default roles with cryptographic permissions. (Manual)

Level: CAT II

From the vSphere Client, go to Administration \>\> Access Control \>\> Roles.
Move any accounts not explicitly designated for cryptographic operations, other than
Solution Users, to other roles such as "No Cryptography Administrator".

## 1.49 VCSA-80-000285 The vCenter Server must restrict access to cryptographic permissions. (Manual)

Level: CAT II

From the vSphere Client, go to Administration \>\> Access Control \>\> Roles.
Highlight the target custom role and click "Edit".
Remove the following permissions from any custom role that is not authorized to
perform cryptographic related operations:
Cryptographic Operations privileges
Global.Diagnostics
Host.Inventory.Add host to cluster
Host.Inventory.Add standalone host
Host.Local operations.Manage user groups

## 1.50 VCSA-80-000286 The vCenter Server must have Mutual Challenge Handshake Authentication Protocol (CHAP) configured for vSAN Internet Small Computer System Interface (iSCSI) targets. (Manual)

Level: CAT II

From the vSphere Client, go to Host and Clusters.
Select a vSAN Enabled Cluster \>\> Configure \>\> vSAN \>\> iSCSI Target Service.
For each iSCSI target, select the item and click "Edit".
Change the "Authentication" field to "Mutual CHAP" and configure the incoming and
outgoing users and secrets appropriately.

## 1.51 VCSA-80-000287 The vCenter Server must have new Key Encryption Keys (KEKs) reissued at regular intervals for vSAN encrypted datastore(s). (Manual)

Level: CAT II

If vSAN encryption is in use, ensure a regular rekey procedure is in place.
To generate new encryption keys for vSAN, do the following:
From the vSphere Client, go to Host and Clusters.
Select the vCenter Server \>\> Select the cluster \>\> Configure \>\> vSAN \>\> Services \>\>
Data Services.
Select "Generate New Encryption Keys" and optionally generate new DEKs and click
"Generate".

## 1.52 VCSA-80-000288 The vCenter Server must use secure Lightweight Directory Access Protocol (LDAPS) when adding an LDAP identity source. (Manual)

Level: CAT II

From the vSphere Client, go to Administration \>\> Single Sign On \>\> Configuration \>\>
Identity Provider.
Click the "Identity Sources" tab.
For each identity source of type "Active Directory over LDAP" where LDAPS is not
configured, highlight the item and click "Edit".
Ensure the primary and secondary server URLs, if specified, are configured for
"ldaps://".
At the bottom, click the "Browse" button, select the AD LDAP cert previously exported to
your local computer, click "Open", and "Save" to complete modifications.
Note: With LDAPS, the server must be a specific domain controller and its specific
certificate or the domain alias with a certificate that is valid for that URL.

## 1.53 VCSA-80-000290 The vCenter Server must limit membership to the "SystemConfiguration.BashShellAdministrators" Single Sign-On (SSO) group. (Manual)

Level: CAT II

From the vSphere Client, go to Administration \>\> Single Sign On \>\> Users and Groups
\>\> Groups.
Click the next page arrow until the "SystemConfiguration.BashShellAdministrators"
group appears.
Click "SystemConfiguration.BashShellAdministrators".
Click the three vertical dots next to the name of each unauthorized account.
Select "Remove Member".

## 1.54 VCSA-80-000291 The vCenter Server must limit membership to the "TrustedAdmins" Single Sign-On (SSO) group. (Manual)

Level: CAT II

From the vSphere Client, go to Administration \>\> Single Sign On \>\> Users and Groups
\>\> Groups.
Click the next page arrow until the "TrustedAdmins" group appears.
Click "TrustedAdmins".
Click the three vertical dots next to the name of each unauthorized account.
Select "Remove Member".

## 1.55 VCSA-80-000292 The vCenter server configuration must be backed up on a regular basis. (Manual)

Level: CAT II

Option 1:
Implement and document a VMware-supported storage/image-based backup schedule.
Option 2:
To configure vCenter native backup functionality, open the VAMI by navigating to
https://\<vCenter server\>:5480.
Log in with local operating system administrative credentials or with an SSO account
that is a member of the "SystemConfiguration.BashShellAdministrator" group.
Select "Backup" on the left navigation pane.
On the resulting pane on the right, click "Configure" (or "Edit" for an existing
configuration).
Enter site-specific information for the backup job.
Ensure "Schedule" is set to "Daily". Limiting the number of retained backups is
recommended but not required.
Click "Create".

## 1.56 VCSA-80-000293 The vCenter server must have task and event retention set to at least 30 days. (Manual)

Level: CAT II

From the vSphere Client, go to Host and Clusters.
Select a vCenter Server \>\> Configure \>\> Settings \>\> General.
Click "Edit".
On the "Database" tab, set the value for both "Task retention" and "Event retention" to
"30" days (default) or greater, as required by your site.
Click "Save".

## 1.57 VCSA-80-000294 The vCenter server Native Key Provider must be backed up with a strong password. (Manual)

Level: CAT II

From the vSphere Client, go to Host and Clusters.
Select a vCenter Server \>\> Configure \>\> Security \>\> Key Providers.
Select the Native Key Provider, click "Back-up", and check the box "Protect Native Key
Provider data with password".
Provide a strong password and click "Back up key provider".
Delete any previous backups that were not protected with a password.

## 1.58 VCSA-80-000295 The vCenter server must require authentication for published content libraries. (Manual)

Level: CAT II

From the vSphere Client, go to Content Libraries.
Select the target content library.
Select "Actions" then "Edit Settings".
Click the checkbox to "Enable user authentication for access to this content library".
Enter and confirm a password for the content library. Click "OK".
Note: Any subscribed content libraries will need to be updated to enable authentication
and provide the password.

## 1.59 VCSA-80-000296 The vCenter server must enable the OVF security policy for content libraries. (Manual)

Level: CAT II

From the vSphere Client, go to Content Libraries.
Select the target content library.
Select "Actions" then "Edit Settings".
Click the checkbox to "Apply Security Policy". Click "OK".
Note: If you disable the security policy of a content library, you cannot reuse the existing
OVF items.

## 1.60 VCSA-80-000298 The vCenter Server must separate authentication and authorization for administrators. (Manual)

Level: CAT II

To add groups from an identity provider to the local SSO Administrators group, as an
example, do the following:
From the vSphere Client, go to Administration \>\> Single Sign On \>\> Groups.
Select the Administrators group and click "Edit".
In the "Add Members" section, select the identity source and type the name of the target
user/group in the search bar.
Select the target user/group to add them and click "Save".
Note: A new SSO group or groups can be created as needed and used to provide
authorization to vCenter.
To remove identity provider users/groups from a role, do the following:
From the vSphere Client, go to Administration \>\> Access Control \>\> Global
Permissions.
Select the offending user/group and click "Delete".
Note: If permissions are assigned on a specific object, then the role must be updated
where it is assigned (for example, at the cluster level).

## 1.61 VCSA-80-000299 The vCenter Server must disable CDP/LLDP on distributed switches. (Manual)

Level: CAT III

From the vSphere Client, go to "Networking".
Select a distributed switch \>\> Configure \>\> Settings \>\> Properties.
Click "Edit".
Select the advanced tab and update the "Type" under "Discovery Protocol" to disabled
and click "OK".
or
From a PowerCLI command prompt while connected to the vCenter server, run the
following command:
Get-VDSwitch -Name "DSwitch" | Set-VDSwitch -LinkDiscoveryProtocolOperation
"Disabled"

## 1.62 VCSA-80-000300 The vCenter Server must remove unauthorized port mirroring sessions on distributed switches. (Manual)

Level: CAT II

From the vSphere Client, go to "Networking".
Select a distributed switch \>\> Configure \>\> Settings \>\> Port Mirroring.
Select the unauthorized "Port Mirroring" session and click "Remove". Click "OK".

## 1.63 VCSA-80-000301 The vCenter Server must not override port group settings at the port level on distributed switches. (Manual)

Level: CAT II

From the vSphere Client, go to "Networking".
Select a distributed switch \>\> Select a distributed port group \>\> Configure \>\> Settings
\>\> Properties.
Click "Edit".
Select advanced and update all port policies besides "Block Ports" to "disabled" and
click "OK".
or
From a PowerCLI command prompt while connected to the vCenter server, run the
following command:
$pgs = Get-VDPortgroup | Get-View
ForEach($pg in $pgs){
$spec = New-Object VMware.Vim.DVPortgroupConfigSpec
$spec.configversion = $pg.Config.ConfigVersion
$spec.Policy = New-Object VMware.Vim.VMwareDVSPortgroupPolicy
$spec.Policy.VlanOverrideAllowed = $False
$spec.Policy.UplinkTeamingOverrideAllowed = $False
$spec.Policy.SecurityPolicyOverrideAllowed = $False
$spec.Policy.IpfixOverrideAllowed = $False
$spec.Policy.BlockOverrideAllowed = $True
$spec.Policy.ShapingOverrideAllowed = $False
$spec.Policy.VendorConfigOverrideAllowed = $False
$spec.Policy.TrafficFilterOverrideAllowed = $False
$pg.ReconfigureDVPortgroup_Task($spec)
}

## 1.64 VCSA-80-000302 The vCenter Server must reset port configuration when virtual machines are disconnected. (Manual)

Level: CAT II

From the vSphere Client, go to "Networking".
Select a distributed switch \>\> Select a distributed port group \>\> Configure \>\> Settings
\>\> Properties.
Click "Edit".
Select advanced and update "Configure reset at disconnect" to be enabled and click
"OK".
or
From a PowerCLI command prompt while connected to the vCenter server, run the
following command:
$pgs = Get-VDPortgroup | Get-View
ForEach($pg in $pgs){
$spec = New-Object VMware.Vim.DVPortgroupConfigSpec
$spec.configversion = $pg.Config.ConfigVersion
$spec.Policy = New-Object VMware.Vim.VMwareDVSPortgroupPolicy
$spec.Policy.PortConfigResetAtDisconnect = $True
$pg.ReconfigureDVPortgroup_Task($spec)
}

## 1.65 VCSA-80-000303 The vCenter Server must disable Secure Shell (SSH) access. (Manual)

Level: CAT II

Open the Virtual Appliance Management Interface (VAMI) by navigating to
https://\<vCenter server\>:5480.
Log in with local operating system administrative credentials or with a Single Sign-On
(SSO) account that is a member of the "SystemConfiguration.BashShellAdministrator"
group.
Select "Access" on the left navigation pane.
Click "Edit" then disable "Activate SSH Login" and click "OK".

## 1.66 VCSA-80-000304 The vCenter Server must enable data in transit encryption for vSAN. (Manual)

Level: CAT II

From the vSphere Client, go to Host and Clusters.
Select the vCenter Server \>\> Select the target cluster \>\> Configure \>\> vSAN \>\>
Services \>\> Data Services.
Click "Edit".
Enable "Data-In-Transit encryption" and choose a rekey interval suitable for the
environment then click "Apply".

## 1.67 VCSA-80-000305 The vCenter Server must disable accounts used for Integrated Windows Authentication (IWA). (Manual)

Level: CAT II

From the vSphere Client, go to Administration \>\> Single Sign On \>\> Users and Groups
\>\> Users.
Select the "K/M" or "krbtgt/VSPHERE.LOCAL" and click "More" then select "Disable".
Click "Ok" to disable the user account.
