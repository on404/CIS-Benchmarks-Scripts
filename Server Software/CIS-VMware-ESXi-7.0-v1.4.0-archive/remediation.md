# Remediation steps - CIS VMWare ESXi 7.0 Benchmark v1.4.0 (archived)

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 Ensure ESXi is properly patched (Manual)

Level: L1

Employ a process to keep ESXi hosts up to date with patches in accordance with
industry standards and internal guidelines. Leverage the VMware Lifecycle Manager to
test and apply patches as they become available.

## 1.2 Ensure the Image Profile VIB acceptance level is configured properly (Automated)

Level: L1

To verify the host image profile acceptance level perform the following:
1. From the vSphere Web Client, select the host.
2. Click Configure, then under System select Security Profile.
3. Under Host Image Profile Acceptance Level select Edit
4. In the dropdown select one of the following - VMware Certified, VMware
Accepted, or Partner Supported.
To implement the recommended configuration state, run the following PowerCLI
command (in the example code, the level is Partner Supported):

```text
# Set the Software AcceptanceLevel for each host<span>
Foreach ($VMHost in Get-VMHost ) {
 $ESXCli = Get-EsxCli -VMHost $VMHost
 $ESXCli.software.acceptance.Set("PartnerSupported")
}
```

## 1.3 Ensure no unauthorized kernel modules are loaded on the host (Manual)

Level: L1

Secure the host by disabling unsigned modules and removing the offending VIBs from
the host.
To implement the recommended configuration state, run the following PowerCLI
command:

```text
# To disable a module:
$ESXCli = Get-EsxCli -VMHost "MyHostName_or_IPaddress" $ESXCli.system.module.set($false, $false, "MyModuleName")
```

Note: evacuate VMs and place the host into maintenance mode before disabling kernel
modules.

## 1.4 Ensure the default value of individual salt per vm is configured (Automated)

Level: L2

From the vSphere Web Client:
1. Select a host
2. Click Configure then expand System then select Advanced System settings.
3. Click Edit then Filter for Mem.ShareForceSalting.
4. Set the value to 2.
5. Click OK.
Additionally, the following PowerCLI command can be used:

```text
Get-VMHost | Get-AdvancedSetting -Name Mem.ShareForceSalting | Set-AdvancedSetting -Value 2
```

## 2.1 Ensure NTP time synchronization is configured properly (Automated)

Level: L1

To enable and properly configure NTP synchronization, perform the following from the
vSphere web client:
1. Select a host
2. Click Configure then expand System then select Time Configuration.
3. Select Edit next to Network Time Protocol
4. Select the Enable box, then fill in the appropriate NTP Servers.
5. in the NTP Service Startup Policy drop down select Start and stop with
host.
6. Click OK.
To implement the recommended configuration state, run the following PowerCLI
command:

```text
# Set the NTP Settings for all hosts
# If an internal NTP server is used, replace pool.ntp.org with
# the IP address or the Fully Qualified Domain Name (FQDN) of the internal NTP server
$NTPServers = "pool.ntp.org", "pool2.ntp.org"
Get-VMHost | Add-VmHostNtpServer $NTPServers
```

## 2.2 Ensure the ESXi host firewall is configured to restrict access to services running on the host (Manual)

Level: L1

To properly restrict access to services running on an ESXi host, perform the following
from the vSphere web client:
1. Select a host
2. Click Configure then expand System then select Firewall.
3. Click Edit to view services which are enabled (indicated by a check).
4. For each enabled service, (e.g., ssh, vSphere Web Access, http client) provide a
list of allowed IP addresses.
5. Click OK.

## 2.3 Ensure Managed Object Browser (MOB) is disabled (Automated)

Level: L1

To disabled MOB, perform the following from the vSphere Web Client:
1. Select a host
2. Click Configure then expand System then select Advanced System Settings.
3. Click Edit then search for Config.HostAgent.plugins.solo.enableMob
4. Set the value to false.
5. Click OK.
Note: You cannot disable the MOB while a host is in lockdown mode.
Note 2: You must disable MOB from the vSphere interface not via the vim-cmd
command.

## 2.4 Ensure default self-signed certificate for ESXi communication is not used (Manual)

Level: L2

Backup and replace the details of the SSL certificate presented by the ESXi host and
determine if it is issued by a trusted CA:
1. Log in to the ESXi Shell, either directly from the DCUI or from an SSH client, as a
user with administrator privileges.
2. In the directory /etc/vmware/ssl, rename the existing certificates using the
following commands:

```text
mv rui.crt orig.rui.crt
mv rui.key orig.rui.key
```

3. Copy the certificates you want to use to /etc/vmware/ssl.
4. Rename the new certificate and key to rui.crt and rui.key.
5. Restart the host after you install the new certificate.
Alternatively, you can put the host into maintenance mode, install the new certificate,
use the Direct Console User Interface (DCUI) to restart the management agents, and
set the host to exit maintenance mode.

```text
Leverage VMware's SSL Certificate Automation Tool to install CA-signed SSL certificates. For more information on this tool, please see [http://kb.vmware.com/kb/2057340](http://kb.vmware.com/kb/2057340).
```

## 2.5 Ensure SNMP is configured properly (Manual)

Level: L1

To correct the SNMP configuration, perform the following from the ESXi Shell or vCLI:
1. If SNMP is not needed, disable it by running:

```text
esxcli system snmp set --enable false
```

2. If SNMP is needed, refer to the vSphere Monitoring and Performance guide,
chapter 8 for steps to configure it.
Additionally, the following PowerCLI command may be used to implement the
configuration:

```text
# Update the host SNMP Configuration (single host connection required)
Get-VmHostSNMP | Set-VMHostSNMP -Enabled:$true -ReadOnlyCommunity '<secret>'
```

Notes:
• SNMP must be configured on each ESXi host
• SNMP settings can be configured using Host Profiles

## 2.6 Ensure dvfilter API is not configured if not used (Manual)

Level: L1

To remove the configuration for the dvfilter network API, perform the following from the
vSphere web client:
1. From the vSphere web client, select the host and click Configure then expand

```text
System
```

2. Click on Advanced System Settings then Edit.
3. Search for Net.DVFilterBindIpAddress in the filter.
4. Set Net.DVFilterBindIpAddress has an empty value.
5. If an appliance is being used, make sure the value of this parameter is set to the
proper IP address.
6. Enter the proper IP address.
7. Click OK.
To implement the recommended configuration state, run the following PowerCLI
command:

```text
# Set Net.DVFilterBindIpAddress to null on all hosts
Get-VMHost HOST1 | Foreach { Set-AdvancedSetting -VMHost $_ -Name Net.DVFilterBindIpAddress -IPValue "" }
```

## 2.7 Ensure expired and revoked SSL certificates are removed from the ESXi server (Manual)

Level: L1

Replace expired and revoked certificates with certificates from a trusted CA. Certificates
can be replaced in a number of ways:
Replace a Default ESXi Certificate and Key from the ESXi Shell
1. Log in to the ESXi Shell, either directly from the DCUI or from an SSH client, as a
user with administrator privileges.
2. In the directory /etc/vmware/ssl, rename the existing certificates using the
following commands:

```text
mv rui.crt orig.rui.crt
mv rui.key orig.rui.key
```

3. Copy the certificates that you want to use to /etc/vmware/ssl.
4. Rename the new certificate and key to rui.crt and rui.key.
5. Restart the host after you install the new certificate.
Alternatively, you can put the host into maintenance mode, install the new certificate,
use the Direct Console User Interface (DCUI) to restart the management agents, and
set the host to exit maintenance mode.
Replace a Default ESI Certificate and Key by Using the vifs Command
1. Back up the existing certificates.
2. Generate a certificate request following the instructions from the certificate
authority.
3. At the command line, use the vifs command to upload the certificate to the
appropriate location on the host.

```text
vifs --server hostname --username username --put rui.crt /host/ssl_cert
vifs --server hostname --username username --put rui.key /host/ssl_key
```

4. Restart the host.
Alternatively, you can put the host into maintenance mode, install the new certificate,
and then use the Direct Console User Interface (DCUI) to restart the management
agents.
Replace A Default ESI Certificate and Key Using HTTP PUT
1. Back up the existing certificates.
2. In your upload application, process each file as follows:
3. Open the file.
4. Publish the file to one of these locations:

```text
Certificates   https://hostname/host/ssl_cert
Keys   https://hostname/host/ssl_key
```

3. The locations /host/ssl_cert and host/ssl_key link to the certificate files in
/etc/vmware/ssl.
4. Restart the host.

## 2.8 Ensure vSphere Authentication Proxy is used when adding hosts to Active Directory (Manual)

Level: L1

To properly set the vSphere Authentication Proxy from Web Client directly:
1. Select the host
2. Click on Configure then expand System, select Authentication Services.
3. Click on Join Domain
4. Select Using Proxy Server radio button.
5. Provide proxy server IP address.
To properly set the vSphere Authentication Proxy via Host Profiles:
1. In the vSphere Web Client go to Home in the menu.
2. Click on Policies and Profiles followed by Host Profiles.
3. Choose the appropriate host profile
4. Select Configure followed by Edit Host Profile... then expand Security and
Services followed by Security Settings, then Authentication configuration.
5. Select Active Directory configuration.
6. Set the JoinDomain Method is configured to Use vSphere Authentication Proxy
to add the host to the domain.
7. Click on Save.

## 2.9 Ensure VDS health check is disabled (Manual)

Level: L2

Using the vSphere Web Client for each VDS:
1. Select a VDS
2. Go to Configure, expand Settings then select Health Check.
3. Click on Edit.
4. Set VLAN and MTU state to Disabled.
5. Set Teaming and failover state to Disabled.
6. Click OK.
Additionally, the following PowerCLI command can be used:

```text
Get-View -ViewType DistributedVirtualSwitch | ?{($_.config.HealthCheckConfig | ?{$_.enable -notmatch "False"})}| %{$_.UpdateDVSHealthCheckConfig(@((New-Object Vmware.Vim.VMwareDVSVlanMtuHealthCheckConfig -property @{enable=0}),(New-Object Vmware.Vim.VMwareDVSTeamingHealthCheckConfig -property @{enable=0})))}
```

## 3.1 Ensure a centralized location is configured to collect ESXi host core dumps (Automated)

Level: L1

To implement the recommended configuration state, run the following ESXi shell
commands:

```text
# Configure remote Dump Collector Server
esxcli system coredump network set -v [VMK#] -i [DUMP_SERVER] -o [PORT]
# Enable remote Dump Collector
esxcli system coredump network set -e true
```

## 3.2 Ensure persistent logging is configured for all ESXi hosts (Manual)

Level: L1

To configure persistent logging properly, perform the following from the vSphere web
client:
1. Select the host
2. Click Configure then expand System then select Advanced System Settings.
3. Select Edit then enter Syslog.global.LogDir in the filter.
4. Set Syslog.global.logDir to a persistent location specified as [datastorename]
path_to_file where the path is relative to the datastore. For example, [datastore1]
/systemlogs.
5. Click OK.
Alternatively, run the following PowerCLI command:

```text
# Set Syslog.global.logDir for each host
Get-VMHost | Foreach { Set-AdvancedConfiguration -VMHost $_ -Name Syslog.global.logDir -Value "<NewLocation>" }
```

## 3.3 Ensure remote logging is configured for ESXi hosts (Automated)

Level: L1

To configure remote logging properly, perform the following from the vSphere web
client:
1. Select the host
2. Click Configure then expand System then select Advanced System Settings.
3. Select Edit then enter Syslog.global.logHost in the filter.
4. Set the Syslog.global.logHost to the hostname or IP address of the central log
server.
5. Click OK.
Alternately, run the following PowerCLI command:

```text
# Set Syslog.global.logHost for each host
Get-VMHost | Foreach { Set-AdvancedSetting -VMHost $_ -Name Syslog.global.logHost -Value "<NewLocation>" }
```

Note: When setting a remote log host, it is also recommended to set the
"Syslog.global.logDirUnique" to true. You must configure the syslog settings for each
host.

## 4.1 Ensure a non-root user account exists for local admin access (Automated)

Level: L1

To create one or more named user accounts (local ESXi user accounts), perform the
following using the vSphere client (not the vSphere web client) for each ESXi host:
1. Connect directly to the ESXi host using the vSphere Client.
2. Login as root.
3. Select Manage, then select the Security & Users tab.
4. Select Users then click Add user to add a new user.
5. Once added now select the Host, then select Actions followed by Permissions.
6. Assign the Administrator role to the user.
Notes:
1. Even if you add your ESXi host to an Active Directory domain, it is still
recommended to add at least one local user account to ensure admins can still
login in the event the host ever becomes isolated and unable to access Active
Directory.
2. Adding local user accounts can be automated using Host Profiles.

## 4.2 Ensure passwords are required to be complex (Manual)

Level: L1

To set the password complexity requirements, perform the following:
1. Login to the ESXi shell as a user with administrator privileges.
2. Open /etc./pam.d/passwd.
3. Locate the following line:

```text
  password requisite /lib/security/$ISA/pam_passwdqc.so retry=N min=N0,N1,N2,N3,N4
```

4. Set N0 to disabled.
5. Set N1 to disabled.
6. Set N2 to disabled.
7. Set N3 to disabled.
8. Set N4 to 14 or greater.
The above requires all passwords to be 14 or more characters long and comprised of at
least one character from four distinct character sets.

## 4.3 Ensure the maximum failed login attempts is set to 5 (Automated)

Level: L1

To set the maximum failed login attempts correctly, perform the following steps:
1. From the vSphere Web Client, select the host.
2. Click Configure then expand System.
3. Select Advanced System Settings then click Edit.
4. Enter Security.AccountLockFailures in the filter.
5. Set the value for this parameter to 5.
Alternately, use the following PowerCLI command:

```text
Get-VMHost | Get-AdvancedSetting -Name Security.AccountLockFailures | Set-AdvancedSetting -Value 5
```

## 4.4 Ensure account lockout is set to 15 minutes (Automated)

Level: L1

To set the account lockout to 15 minutes, perform the following:
1. From the vSphere Web Client, select the host.
2. Click Configure then expand System.
3. Select Advanced System Settings then click Edit.
4. Enter Security.AccountUnlockTime in the filter.
5. Set the value for this parameter to 900.
Alternately, use the following PowerCLI command:

```text
Get-VMHost | Get-AdvancedSetting -Name Security.AccountUnlockTime | Set-AdvancedSetting -Value 900
```

## 4.5 Ensure previous 5 passwords are prohibited (Manual)

Level: L1

To set the password history 5, perform the following:
1. From the vSphere Web Client, select the host.
2. Click Configure then expand System.
3. Select Advanced System Settings then click Edit.
4. Enter Security.PasswordHistory in the filter.
5. Set the value for this parameter is set to 5.
Alternately, the following PowerCLI command may be used:

```text
Get-VMHost | Get-AdvancedSetting Security.PasswordHistory | Set-AdvancedSetting -Value 5
```

## 4.6 Ensure Active Directory is used for local user authentication (Manual)

Level: L1

To use AD for local user authentication, perform the following from the vSphere Web
Client:
1. Select the host
2. Click on Configure then expand System.
3. Select Authentication Services.
4. Click Join Domain followed by the appropriate domain and credentials.
5. Click OK.
Alternately, run the following PowerCLI command:

```text
# Join the ESXI Host to the Domain
Get-VMHost HOST1 | Get-VMHostAuthentication | Set-VMHostAuthentication -Domain domain.local -User Administrator -Password Passw0rd -JoinDomain
```

Notes:
1. Host Profiles can be used to automate adding hosts to an AD domain.
2. Consider using the vSphere Authentication proxy to avoid transmitting AD
credentials over the network.

## 4.7 Ensure only authorized users and groups belong to the esxAdminsGroup group (Manual)

Level: L1

To remove unauthorized users and groups belonging to esxAdminsGroup, perform the
following steps after coordination between vSphere admins and Active Directory
admins:
1. Verify the setting of the esxAdminsGroup attribute.
2. View the list of members for that Microsoft Active Directory group.
3. Remove all unauthorized users and groups from that group.
If full admin access for the AD ESX admins group is not desired, you can disable this
behavior using the advanced host setting:
"Config.HostAgent.plugins.hostsvc.esxAdminsGroupAutoAdd".

## 4.8 Ensure the Exception Users list is properly configured (Manual)

Level: L1

To correct the membership of the Exception Users list, perform the following in the
vSphere Web Client:
1. Select the host.
2. Click on Configure then expand System and select Security Profile.
3. Select Edit next to Lockdown Mode.
4. Click on Exception Users.
5. Add or delete users as appropriate.
6. Click OK.

## 5.1 Ensure the DCUI timeout is set to 600 seconds or less (Automated)

Level: L1

To correct the DCUI timeout setting, perform the following steps:
1. From the vSphere Web Client, select the host.
2. Click Configure, then under System select Advanced System Settings.
3. Select Edit then enter UserVars.DcuiTimeOut in the filter.
4. Click in the box for the current value, then set the value to 600 seconds or less.
Alternately, use the following PowerCLI command:

```text
Get-VMHost | Get-AdvancedSetting -Name UserVars.DcuiTimeOut | Set-AdvancedSetting -Value 600
```

## 5.2 Ensure the ESXi shell is disabled (Automated)

Level: L1

To disable the ESXi shell, perform the following:
1. From the vSphere Web Client, select the host.
2. Select Configure then expand System and select Services.
3. Click on ESXi Shell then click Edit Startup Policy.
4. Set the Startup Policy is set to Start and Stop Manually.
5. Click on OK.
Alternately, use the following PowerCLI command:

```text
# Set the ESXi shell to start manually rather than automatically for all hosts
Get-VMHost | Get-VMHostService | Where { $_.key -eq "TSM" } | Set-VMHostService -Policy Off
```

## 5.3 Ensure SSH is disabled (Automated)

Level: L1

To disable SSH, perform the following:
1. From the vSphere Web Client, select the host.
2. Select Configure then expand System and select Services.
3. Click on SSH then click Edit Startup Policy.
4. Set the Startup Policy is set to Start and Stop Manually.
5. Click OK.
6. While ESXi Shell is still selected click Stop.
Alternately, use the following PowerCLI command:

```text
# Set SSH to start manually rather than automatically for all hosts
Get-VMHost | Get-VMHostService | Where { $_.key -eq "TSM-SSH" } | Set-VMHostService -Policy Off
```

## 5.4 Ensure CIM access is limited (Manual)

Level: L1

To limit CIM access, perform the following:
1. Create a limited-privileged service account for CIM and other third-party
applications.
2. This account should access the system via vCenter.
3. Give the account the CIM Interaction privilege only. This will enable the account
to obtain a CIM ticket, which can then be used to perform both read and write
CIM operations on the target host. If an account must connect to the host
directly, this account must be granted the full "Administrator" role on the host.
This is not recommended unless required by the monitoring software being used.
Alternately, run the following PowerCLI command:

```text
# Create a new host user account -Host Local connection required-
New-VMHostAccount -ID ServiceUser -Password <password> -UserAccount
```

## 5.5 Ensure Normal Lockdown mode is enabled (Automated)

Level: L1

To enable lockdown mode, perform the following from the vSphere web client:
1. From the vSphere Web Client, select the host.
2. Select Configure then expand System and select Security Profile.
3. Across from Lockdown Mode click on Edit.
4. Click the radio button for Normal.
5. Click OK.
Alternately, run the following PowerCLI command:

```text
# Enable lockdown mode for each host
(Get-VMHost | Get-View).EnterLockdownMode()
```

## 5.6 Ensure Strict Lockdown mode is enabled (Automated)

Level: L2

To enable lockdown mode, perform the following from the vSphere web client:
1. From the vSphere Web Client, select the host.
2. Select Configure then expand System and select Security Profile.
3. Across from Lockdown Mode click on Edit.
4. Click the radio button for Strict.
5. Click OK.
Alternately, run the following PowerCLI command:

```text
# Enable lockdown mode for each host
Get-VMHost | Foreach { $_.EnterLockdownMode() }
```

## 5.7 Ensure the SSH authorized_keys file is empty (Manual)

Level: L2

To remove all keys from the authorized_keys file, perform the following:
1. Logon to the ESXi shell as root or another admin user.
• SSH may need to be enabled first
2. Edit the /etc/ssh/keys-root/authorized_keys file.
3. Remove all keys from the file and save the file.

## 5.8 Ensure idle ESXi shell and SSH sessions time out after 300 seconds or less (Automated)

Level: L1

To set the timeout to the desired value, perform the following from the vSphere web
client:
1. From the vSphere Web Client, select the host.
2. Click Configure then expand System.
3. Select Advanced System Settings then click Edit.
4. Enter ESXiShellInteractiveTimeOut in the filter.
5. Set the value for this parameter is set to the appropriate value (300 seconds or
less).
6. Click OK.
Note: A value of 0 disables the ESXi ShellInteractiveTimeOut.
Alternately, use the following PowerCLI command:

```text
# Set Remove UserVars.ESXiShellInteractiveTimeOut to 300 on all hosts
Get-VMHost | Get-AdvancedSetting -Name 'UserVars.ESXiShellInteractiveTimeOut' | Set-AdvancedSetting -Value "300"
```

## 5.9 Ensure the shell services timeout is set to 1 hour or less (Automated)

Level: L1

To set the timeout to the desired value, perform the following from the vSphere web
client:
1. From the vSphere Web Client, select the host.
2. Click Configure then expand System.
3. Select Advanced System Settings then click Edit.
4. Enter ESXiShellTimeOut in the filter.
5. Set the value for this parameter is set to 3600 (1 hour) or less
6. Click OK.
Note: A value of 0 disables the ESXiShellTimeOut.
Alternately, run the following PowerCLI command:

```text
# Set UserVars.ESXiShellTimeOut to 3600 on all hosts
Get-VMHost | Get-AdvancedSetting -Name 'UserVars.ESXiShellTimeOut' | Set-AdvancedSetting -Value "3600"
```

## 5.10 Ensure DCUI has a trusted users list for lockdown mode (Manual)

Level: L1

To set a trusted users list for DCUI, perform the following from the vSphere web client:
1. From the vSphere Web Client, select the host.
2. Click Configure then expand System.
3. Select Advanced System Settings then click Edit.
4. Enter DCUI.Access in the filter.
5. Set the DCUI.Access attribute is set to a comma-separated list of the users who
are allowed to override lockdown mode.

## 5.11 Ensure contents of exposed configuration files have not been modified (Manual)

Level: L2

Restore all modified configuration files to a known good state by restoring backups or
using other means.
To help prevent future occurrences, you can back up the host configuration data after
configuring or reconfiguring an ESXi host. The vicfg-cfgbackup command is available
only for ESXi hosts; it is not available through a vCenter Server system connection. No
equivalent ESXCLI command is supported.
To help identify future occurrences more quickly, implement a procedure to monitor the
files and their contents over time to ensure they are not improperly modified. Be sure
not to monitor log files and other files whose content is expected to change regularly
due to system activity. Also, account for configuration file changes that are due to
authorized administrative activity.
Note: Host Profiles may also be used to track configuration changes on the host;
however, Host Profiles do not track all configuration changes.

## 6.1 Ensure bidirectional CHAP authentication for iSCSI traffic is enabled (Automated)

Level: L1

To enable bidirectional CHAP authentication for iSCSI traffic, perform the following:
1. From the vSphere Web Client, select the host.
2. Click Configure then expand Storage.
3. Select Storage Adapters then select the iSCSI Adapter.
4. Under Properties click on Edit next to Authentication.
5. Next to Authentication Method select Use bidirectional CHAP from the
dropdown.
6. Specify the outgoing CHAP name.
• Make sure that the name you specify matches the name configured on the
storage side.
o To set the CHAP name to the iSCSI adapter name, select "Use initiator
name".
o To set the CHAP name to anything other than the iSCSI initiator name,
deselect "Use initiator name" and type a name in the Name text box.
8. Enter an outgoing CHAP secret to be used as part of authentication. Use the
same secret as your storage side secret.
9. Specify incoming CHAP credentials. Make sure your outgoing and incoming
secrets do not match.
10. Click OK.
11. Click the second to last symbol labeled Rescan Adapter.
Alternately, run the following PowerCLI command:

```text
# Set the Chap settings for the Iscsi Adapter
Get-VMHost | Get-VMHostHba | Where {$_.Type -eq "Iscsi"} | Set-VMHostHba # Use desired parameters here
```

## 6.2 Ensure the uniqueness of CHAP authentication secrets for iSCSI traffic (Manual)

Level: L2

To change the values of CHAP secrets so they are unique, perform the following:
1. From the vSphere Web Client, select the host.
2. Click Configure then expand Storage.
3. Select Storage Adapters then select the iSCSI Adapter.
4. Under Properties click on Edit next to Authentication.
5. Next to Authentication Method specify the authentication method from the
dropdown.
o None
o Use unidirectional CHAP if required by target
o Use unidirectional CHAP unless prohibited by target
o Use unidirectional CHAP
o Use bidirectional CHAP
6. Specify the outgoing CHAP name.
• Make sure that the name you specify matches the name configured on the
storage side.
o To set the CHAP name to the iSCSI adapter name, select "Use initiator
name".
o To set the CHAP name to anything other than the iSCSI initiator name,
deselect "Use initiator name" and type a name in the Name text box.
8. Enter an outgoing CHAP secret to be used as part of authentication. Use the
same secret as your storage side secret.
9. If configuring with bidirectional CHAP, specify incoming CHAP credentials.
• Make sure your outgoing and incoming secrets do not match.
10. If configuring with bidirectional CHAP, specify incoming CHAP credentials.
• Make sure your outgoing and incoming secrets do not match.
11. Click OK.
12. Click the second to last symbol labeled Rescan Adapter

## 6.3 Ensure storage area network (SAN) resources are segregated properly (Manual)

Level: L1

The remediation procedures to properly segregate SAN activity are SAN vendor or
product-specific.
In general, with ESXi hosts, use a single-initiator zoning or a single-initiator-single-target
zoning. The latter is a preferred zoning practice. Using the more restrictive zoning
prevents problems and misconfigurations that can occur on the SAN.

## 7.1 Ensure the vSwitch Forged Transmits policy is set to reject (Automated)

Level: L1

To set the policy to reject forged transmissions, perform the following:
1. From the vSphere Web Client, select the host.
2. Click Configure then expand Networking.
3. Select Virtual switches then click Edit.
4. Click on Security.
5. Set Forged transmits to Reject in the dropdown.
6. Click on OK.
Alternately, the following ESXi shell command may be used:

```text
# esxcli network vswitch standard policy security set -v vSwitch2 -f false
```

## 7.2 Ensure the vSwitch MAC Address Change policy is set to reject (Automated)

Level: L1

To set the policy to reject, perform the following:
1. From the vSphere Web Client, select the host.
2. Click Configure then expand Networking.
3. Select Virtual switches then click Edit.
4. Click on Security.
5. Set MAC address changes to Reject in the dropdown.
6. Click on OK.
Alternately, perform the following using the ESXi shell:

```text
# esxcli network vswitch standard policy security set -v vSwitch2 -m false
```

## 7.3 Ensure the vSwitch Promiscuous Mode policy is set to reject (Automated)

Level: L1

To set the policy to reject, perform the following:
1. From the vSphere Web Client, select the host.
2. Click Configure then expand Networking.
3. Select Virtual switches then click Edit.
4. Click on Security.
5. Set Promiscuous mode to Reject in the dropdown.
6. Click on OK.
Alternately, perform the following via the ESXi shell:

```text
# esxcli network vswitch standard policy security set -v vSwitch2 -p false
```

## 7.4 Ensure port groups are not configured to the value of the native VLAN (Automated)

Level: L1

To stop using the native VLAN ID for port groups, perform the following:
1. From the vSphere Web Client, select the host.
2. Click Configure then expand Networking.
3. Select Virtual switches.
4. Expand the Standard vSwitch.
5. View the topology diagram of the switch, which shows the various port groups
associated with that switch.
6. For each port group on the vSwitch, verify and record the VLAN IDs used.
7. If a VLAN ID change is needed, click the name of the port group in the topology
diagram of the virtual switch.
8. Click the Edit settings option.
9. In the Properties section, enter an appropriate name in the Network label field.
10. In the VLAN ID dropdown select or type a new VLAN.
11. Click OK.

## 7.5 Ensure port groups are not configured to VLAN values reserved by upstream physical switches (Manual)

Level: L1

To change the VLAN values for port groups to non-reserved values, perform the
following:
1. From the vSphere Web Client, select the host.
2. Click Configure then expand Networking.
3. Select Virtual switches.
4. Expand the Standard vSwitch.
5. View the topology diagram of the switch, which shows the various port groups
associated with that switch.
6. For each port group on the vSwitch, verify and record the VLAN IDs used.
7. If a VLAN ID change is needed, click the name of the port group in the topology
diagram of the virtual switch.
8. Click the Edit settings option.
9. In the Properties section, enter an appropriate name in the Network label field.
10. In the VLAN ID dropdown select or type a new VLAN.
11. Click OK.

## 7.6 Ensure port groups are not configured to VLAN 4095 and 0 except for Virtual Guest Tagging (VGT) (Automated)

Level: L1

To set port groups to values other than 4095 and 0 unless VGT is required, perform the
following:
1. From the vSphere Web Client, select the host.
2. Click Configure then expand Networking.
3. Select Virtual switches.
4. Expand the Standard vSwitch.
5. View the topology diagram of the switch, which shows the various port groups
associated with that switch.
6. For each port group on the vSwitch, verify and record the VLAN IDs used.
7. If a VLAN ID change is needed, click the name of the port group in the topology
diagram of the virtual switch.
8. Click the Edit settings option.
9. In the Properties section, enter an appropriate name in the Network label field.
10. In the VLAN ID dropdown select or type a new VLAN.
11. Click OK.

## 7.7 Ensure Virtual Distributed Switch Netflow traffic is sent to an authorized collector (Manual)

Level: L1

Using the vSphere Web Client
1. Go to the Networking section of vCenter
2. After selecting each individual switch you will need to perform the following.
3. Go to Configure then expand Settings.
4. Click on Netflow.
5. Click on Edit.
6. Enter the Collector IP address and Collector port as required.
7. Click OK.
Additionally, the following PowerCLI command may be used

```text
"# Disable Netfow for a VDPortgroup
$DPortgroup = <name of portgroup>
Get-VDPortgroup $DPortGroup | Disable-PGNetflow
#Function for  Disable-PGNetflow
#From: http://www.virtu-al.net/2013/07/23/disabling-netflow-with-powercli/ Function Disable-PGNetflow {
   [CmdletBinding()]
   Param (
      [Parameter(ValueFromPipeline=$true)]
      $DVPG
   )
   Process {
      Foreach ($PG in $DVPG) {
         $spec = New-Object VMware.Vim.DVPortgroupConfigSpec
         $spec.configversion = $PG.Extensiondata.Config.ConfigVersion
         $spec.defaultPortConfig = New-Object VMware.Vim.VMwareDVSPortSetting
         $spec.defaultPortConfig.ipfixEnabled = New-Object VMware.Vim.BoolPolicy
         $spec.defaultPortConfig.ipfixEnabled.inherited = $false
         $spec.defaultPortConfig.ipfixEnabled.value = $false
         $PGView = Get-View -Id $PG.Id
         $PGView.ReconfigureDVPortgroup_Task($spec)
      }
   }
}
```

## 7.8 Ensure port-level configuration overrides are disabled. (Automated)

Level: L1

Using the vSphere Web Client,
1. Go to the Networking section of vCenter
2. After expanding each individual switch you will need to perform the following for
each PortGroup.
3. Go to Configure then expand Settings.
4. Click on Properties then click on Edit.
5. Select Advanced then under Override port policies set each to Disabled.
6. Click OK.

## 8.1.1 Ensure only one remote console connection is permitted to a VM at any time (Automated)

Level: L2

To set this configuration utilize the vSphere interface as follows:
1. Select the VM then select Actions followed by Edit Settings.
2. Click on the VM Options tab then expand Advanced.
3. Click on EDIT CONFIGURATION.
4. Click on ADD CONFIGURATION PARAMS then input RemoteDisplay.maxConnections
with a value of 1.
5. Click OK, then OK again.
Alternatively, run the following PowerCLI command for VMs that do not specify the
setting:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "RemoteDisplay.maxConnections" -value 1
```

Run the following PowerCLI command for VMs that specify the setting but have the
wrong value for it:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "RemoteDisplay.maxConnections" -value 1 -Force
```

## 8.2.1 Ensure unnecessary floppy devices are disconnected (Automated)

Level: L1

To disconnect all floppy drives from VMs, run the following PowerCLI command:

```text
# Remove all Floppy drives attached to VMs
Get-VM | Get-FloppyDrive | Remove-FloppyDrive
```

The VM will need to be powered off for this change to take effect.

## 8.2.2 Ensure unnecessary CD/DVD devices are disconnected (Automated)

Level: L2

To disconnect all CD/DVD drives from VMs, run the following PowerCLI command:

```text
# Remove all CD/DVD Drives attached to VMs
Get-VM | Get-CDDrive | Remove-CDDrive
```

The VM will need to be powered off for this change to take effect.

## 8.2.3 Ensure unnecessary parallel ports are disconnected (Automated)

Level: L1

To disconnect all parallel ports from VMs, run the following PowerCLI command:

```text
# In this Example you will need to add the functions from this post: http://blogs.vmware.com/vipowershell/2012/05/working-with-vm-devices-in-powercli.html
# Remove all Parallel Ports attached to VMs
Get-VM | Get-ParallelPort | Remove-ParallelPort
```

The VM will need to be powered off for this change to take effect.

## 8.2.4 Ensure unnecessary serial ports are disconnected (Automated)

Level: L1

To disconnect all serial ports from VMs, run the following PowerCLI command:

```text
# In this Example you will need to add the functions from this post: http://blogs.vmware.com/vipowershell/2012/05/working-with-vm-devices-in-powercli.html
# Remove all Serial Ports attached to VMs
Get-VM | Get-SerialPort | Remove-SerialPort
```

The VM will need to be powered off for this change to take effect.

## 8.2.5 Ensure unnecessary USB devices are disconnected (Automated)

Level: L1

To disconnect all USB devices from VMs, run the following PowerCLI command:

```text
# Remove all USB Devices attached to VMs
Get-VM | Get-USBDevice | Remove-USBDevice
```

The VM will need to be powered off for this change to take effect.

## 8.2.6 Ensure unauthorized modification and disconnection of devices is disabled (Automated)

Level: L1

To prevent unauthorized device modifications and disconnections, run the following
PowerCLI command:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.device.edit.disable" -value $true
```

## 8.2.7 Ensure unauthorized connection of devices is disabled (Automated)

Level: L1

To prevent unauthorized device connections, run the following PowerCLI command:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.device.connectable.disable" -value $true
```

## 8.2.8 Ensure PCI and PCIe device passthrough is disabled (Automated)

Level: L1

The following PowerCLI command can be used:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "pciPassthru*.present" -value ""
```

## 8.3.1 Ensure unnecessary or superfluous functions inside VMs are disabled (Manual)

Level: L1

To disable unneeded functions, perform whichever of the following steps are applicable:
1. Disable unused services in the operating system.
2. Disconnect unused physical devices, such as CD/DVD drives, floppy drives, and
USB adaptors.
3. Turn off any screen savers.
4. If using a Linux, BSD, or Solaris guest operating system, do not run the X
Windows system unless it is necessary.

## 8.3.2 Ensure use of the VM console is limited (Manual)

Level: L1

To properly limit use of the VM console, perform the following steps:
1. From within vCenter select Menu go to Administration then Roles.
2. Create a custom role then choose the pencil icon to edit the new role.
3. Give the appropriate permissions.
4. View the usage and privileges as required.
5. Remove any default Admin or Power User roles then assign the new custom roles
as needed.

## 8.3.3 Ensure secure protocols are used for virtual serial port access (Manual)

Level: L1

To configure all virtual serial ports to use secure protocols, change any protocols that
are not secure to one of the following:
• ssl - the equivalent of TCP+SSL
• tcp+ssl - SSL over TCP over IPv4 or IPv6
• tcp4+ssl - SSL over TCP over IPv4
• tcp6+ssl - SSL over TCP over IPv6
• telnets - telnet over SSL over TCP

## 8.3.4 Ensure standard processes are used for VM deployment (Manual)

Level: L1

Create documentation and a standard process for the method for VM deployment. If
utilizing templates in VMware create the templates, document the process for using
them as well as keeping them up-to-date, then ensure the process is followed
accordingly through periodic review.

## 8.4.1 Ensure access to VMs through the dvfilter network APIs is configured correctly (Manual)

Level: L1

To set this configuration utilize the vSphere interface as follows:
1. Select the VM then select Actions followed by Edit Settings.
2. Click on the VM Options tab then expand Advanced.
3. Click on EDIT CONFIGURATION.
4. Remove the value from ethernet0.filter1.name = dv-filter.
• Parameters are removed when no value is present
5. Click OK.
You may also configure a VM to allow dvfilter access via the following method in the
VMX file:
1. Configure the following in the VMX file: ethernet0.filter1.name = dv-filter1
where ethernet0 is the network adapter interface of the virtual machine that is to
be protected, filter1 is the number of the filter that is being used, and dv-filter1
is the name of the particular data path kernel module that is protecting the VM.
• If dvfilter access should not be permitted: Remove the following from its VMX
file: ethernet0.filter1.name = dv-filter1.
2. Set the name of the data path kernel correctly.

## 8.4.2 Ensure Autologon is disabled (Automated)

Level: L2

To set this configuration utilize the vSphere interface as follows:
1. Select the VM then select Actions followed by Edit Settings.
2. Click on the VM Options tab then expand Advanced.
3. Click on EDIT CONFIGURATION.
4. Click on ADD CONFIGURATION PARAMS then input
isolation.tools.ghi.autologon.disable with a value of TRUE.
5. Click OK, then OK again.
Alternatively you may run the following PowerCLI command:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.ghi.autologon.disable" -value $true
```

## 8.4.3 Ensure BIOS BBS is disabled (Automated)

Level: L2

To set this configuration utilize the vSphere interface as follows:
1. Select the VM then select Actions followed by Edit Settings.
2. Click on the VM Options tab then expand Advanced.
3. Click on EDIT CONFIGURATION.
4. Click on ADD CONFIGURATION PARAMS then input isolation.bios.bbs.disable with
a value of TRUE.
5. Click OK, then OK again.
To disable BIOS BBS, run the following PowerCLI command:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.bios.bbs.disable" -value $true
```

## 8.4.4 Ensure Guest Host Interaction Protocol Handler is set to disabled (Automated)

Level: L2

To set this configuration utilize the vSphere interface as follows:
1. Select the VM then select Actions followed by Edit Settings.
2. Click on the VM Options tab then expand Advanced.
3. Click on EDIT CONFIGURATION.
4. Click on ADD CONFIGURATION PARAMS then input
isolation.tools.ghi.protocolhandler.info.disable with a value of TRUE.
5. Click OK, then OK again.
To disable Guest Host Interaction Protocol Handle, run the following PowerCLI
command:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.ghi.protocolhandler.info.disable" -value $true
```

## 8.4.5 Ensure Unity Taskbar is disabled (Automated)

Level: L2

To set this configuration utilize the vSphere interface as follows:
1. Select the VM then select Actions followed by Edit Settings.
2. Click on the VM Options tab then expand Advanced.
3. Click on EDIT CONFIGURATION.
4. Click on ADD CONFIGURATION PARAMS then input
isolation.tools.unity.taskbar.disable with a value of TRUE.
5. Click OK, then OK again.
To disable the Unity Taskbar feature, run the following PowerCLI command:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.unity.taskbar.disable" -value $true
```

## 8.4.6 Ensure Unity Active is disabled (Automated)

Level: L2

To set this configuration utilize the vSphere interface as follows:
1. Select the VM then select Actions followed by Edit Settings.
2. Click on the VM Options tab then expand Advanced.
3. Click on EDIT CONFIGURATION.
4. Click on ADD CONFIGURATION PARAMS then input
isolation.tools.unityActive.disable with a value of TRUE.
5. Click OK, then OK again.
To disable the Unity Active feature, run the following PowerCLI command:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.unityActive.disable" -value $True
```

## 8.4.7 Ensure Unity Window Contents is disabled (Automated)

Level: L2

To set this configuration utilize the vSphere interface as follows:
1. Select the VM then select Actions followed by Edit Settings.
2. Click on the VM Options tab then expand Advanced.
3. Click on EDIT CONFIGURATION.
4. Click on ADD CONFIGURATION PARAMS then input
isolation.tools.unity.windowContents.disable with a value of TRUE.
5. Click OK, then OK again.
To disable the Unity Window Contents feature, run the following PowerCLI command:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.unity.windowContents.disable" -value $True
```

## 8.4.8 Ensure Unity Push Update is disabled (Automated)

Level: L2

To set this configuration utilize the vSphere interface as follows:
1. Select the VM then select Actions followed by Edit Settings.
2. Click on the VM Options tab then expand Advanced.
3. Click on EDIT CONFIGURATION.
4. Click on ADD CONFIGURATION PARAMS then input
isolation.tools.unity.push.update.disable with a value of TRUE.
5. Click OK, then OK again.
To disable the Unity Push Update feature, run the following PowerCLI command:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.unity.push.update.disable" -value $true
```

## 8.4.9 Ensure Drag and Drop Version Get is disabled (Automated)

Level: L2

To set this configuration utilize the vSphere interface as follows:
1. Select the VM then select Actions followed by Edit Settings.
2. Click on the VM Options tab then expand Advanced.
3. Click on EDIT CONFIGURATION.
4. Click on ADD CONFIGURATION PARAMS then input
isolation.tools.vmxDnDVersionGet.disable with a value of TRUE.
5. Click OK, then OK again.
To disable the Drag and Drop Version Get feature, run the following PowerCLI
command:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.vmxDnDVersionGet.disable" -value $true
```

## 8.4.10 Ensure Drag and Drop Version Set is disabled (Automated)

Level: L2

To set this configuration utilize the vSphere interface as follows:
1. Select the VM then select Actions followed by Edit Settings.
2. Click on the VM Options tab then expand Advanced.
3. Click on EDIT CONFIGURATION.
4. Click on ADD CONFIGURATION PARAMS then input
isolation.tools.guestDnDVersionSet.disable with a value of TRUE.
5. Click OK, then OK again.
To disable the Drag and Drop Version Set feature, run the following PowerCLI
command:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.guestDnDVersionSet.disable" -value $true
```

## 8.4.11 Ensure Shell Action is disabled (Automated)

Level: L2

To set this configuration utilize the vSphere interface as follows:
1. Select the VM then select Actions followed by Edit Settings.
2. Click on the VM Options tab then expand Advanced.
3. Click on EDIT CONFIGURATION.
4. Click on ADD CONFIGURATION PARAMS then input
isolation.ghi.host.shellAction.disable with a value of TRUE.
5. Click OK, then OK again.
To disable the Shell Action feature, run the following PowerCLI command:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.ghi.host.shellAction.disable" -value $true
```

## 8.4.12 Ensure Request Disk Topology is disabled (Automated)

Level: L2

To set this configuration utilize the vSphere interface as follows:
1. Select the VM then select Actions followed by Edit Settings.
2. Click on the VM Options tab then expand Advanced.
3. Click on EDIT CONFIGURATION.
4. Click on ADD CONFIGURATION PARAMS then input
isolation.tools.dispTopoRequest.disable with a value of TRUE.
5. Click OK, then OK again.
To disable the Request Disk Topology feature, run the following PowerCLI command:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.dispTopoRequest.disable" -value $true
```

## 8.4.13 Ensure Trash Folder State is disabled (Automated)

Level: L2

To set this configuration utilize the vSphere interface as follows:
1. Select the VM then select Actions followed by Edit Settings.
2. Click on the VM Options tab then expand Advanced.
3. Click on EDIT CONFIGURATION.
4. Click on ADD CONFIGURATION PARAMS then input
isolation.tools.trashFolderState.disable with a value of TRUE.
5. Click OK, then OK again.
To disable the Trash Folder State feature, run the following PowerCLI command:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.trashFolderState.disable" -value $true
```

## 8.4.14 Ensure Guest Host Interaction Tray Icon is disabled (Automated)

Level: L2

To set this configuration utilize the vSphere interface as follows:
1. Select the VM then select Actions followed by Edit Settings.
2. Click on the VM Options tab then expand Advanced.
3. Click on EDIT CONFIGURATION.
4. Click on ADD CONFIGURATION PARAMS then input
isolation.tools.ghi.trayicon.disable with a value of TRUE.
5. Click OK, then OK again.
To disable the Guest Host Interaction Tray Icon feature, run the following PowerCLI
command:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.ghi.trayicon.disable" -value $true
```

## 8.4.15 Ensure Unity is disabled (Automated)

Level: L2

To set this configuration utilize the vSphere interface as follows:
1. Select the VM then select Actions followed by Edit Settings.
2. Click on the VM Options tab then expand Advanced.
3. Click on EDIT CONFIGURATION.
4. Click on ADD CONFIGURATION PARAMS then input isolation.tools.unity.disable
with a value of TRUE.
5. Click OK, then OK again.
To disable the Unity feature, run the following PowerCLI command:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.unity.disable" -value $true
```

## 8.4.16 Ensure Unity Interlock is disabled (Automated)

Level: L2

To set this configuration utilize the vSphere interface as follows:
1. Select the VM then select Actions followed by Edit Settings.
2. Click on the VM Options tab then expand Advanced.
3. Click on EDIT CONFIGURATION.
4. Click on ADD CONFIGURATION PARAMS then input
isolation.tools.unityInterlockOperation.disable with a value of TRUE.
5. Click OK, then OK again.
To disable the Unity Interlock feature, run the following PowerCLI command:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.unityInterlockOperation.disable" -value $true
```

## 8.4.17 Ensure GetCreds is disabled (Automated)

Level: L2

To set this configuration utilize the vSphere interface as follows:
1. Select the VM then select Actions followed by Edit Settings.
2. Click on the VM Options tab then expand Advanced.
3. Click on EDIT CONFIGURATION.
4. Click on ADD CONFIGURATION PARAMS then input
isolation.tools.getCreds.disable with a value of TRUE.
5. Click OK, then OK again.
To disable the GetCreds feature, run the following PowerCLI command:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.getCreds.disable" -value $true
```

## 8.4.18 Ensure Host Guest File System Server is disabled (Automated)

Level: L2

To set this configuration utilize the vSphere interface as follows:
1. Select the VM then select Actions followed by Edit Settings.
2. Click on the VM Options tab then expand Advanced.
3. Click on EDIT CONFIGURATION.
4. Click on ADD CONFIGURATION PARAMS then input
isolation.tools.hgfsServerSet.disable with a value of TRUE.
5. Click OK, then OK again.
To disable the Host Guest File System Server, run the following PowerCLI command:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.hgfsServerSet.disable" -value $true
```

## 8.4.19 Ensure Guest Host Interaction Launch Menu is disabled (Automated)

Level: L2

To set this configuration utilize the vSphere interface as follows:
1. Select the VM then select Actions followed by Edit Settings.
2. Click on the VM Options tab then expand Advanced.
3. Click on EDIT CONFIGURATION.
4. Click on ADD CONFIGURATION PARAMS then input
isolation.tools.ghi.launchmenu.change with a value of TRUE.
5. Click OK, then OK again.
To disable the Guest Host Interaction Launch Menu feature, run the following PowerCLI
command:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.ghi.launchmenu.change" -value $true
```

## 8.4.20 Ensure memSchedFakeSampleStats is disabled (Automated)

Level: L2

To set this configuration utilize the vSphere interface as follows:
1. Select the VM then select Actions followed by Edit Settings.
2. Click on the VM Options tab then expand Advanced.
3. Click on EDIT CONFIGURATION.
4. Click on ADD CONFIGURATION PARAMS then input
isolation.tools.memSchedFakeSampleStats.disable with a value of TRUE.
5. Click OK, then OK again.
To disable the memSchedFakeSampleStats feature, run the following PowerCLI
command:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.memSchedFakeSampleStats.disable" -value $true
```

## 8.4.21 Ensure VM Console Copy operations are disabled (Automated)

Level: L1

To set this configuration utilize the vSphere interface as follows:
1. Select the VM then select Actions followed by Edit Settings.
2. Click on the VM Options tab then expand Advanced.
3. Click on EDIT CONFIGURATION.
4. Click on ADD CONFIGURATION PARAMS then input isolation.tools.copy.disable
with a value of TRUE.
5. Click OK, then OK again.
To explicitly disable VM console copy operations, run the following PowerCLI command:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.copy.disable" -value $true
```

## 8.4.22 Ensure VM Console Drag and Drop operations is disabled (Automated)

Level: L1

To set this configuration utilize the vSphere interface as follows:
1. Select the VM then select Actions followed by Edit Settings.
2. Click on the VM Options tab then expand Advanced.
3. Click on EDIT CONFIGURATION.
4. Click on ADD CONFIGURATION PARAMS then input isolation.tools.dnd.disable
with a value of TRUE.
5. Click OK, then OK again.
To explicitly disable VM console drag and drop operations, run the following PowerCLI
command:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.dnd.disable" -value $true
```

## 8.4.23 Ensure VM Console GUI Options is disabled (Automated)

Level: L1

To set this configuration utilize the vSphere interface as follows:
1. Select the VM then select Actions followed by Edit Settings.
2. Click on the VM Options tab then expand Advanced.
3. Click on EDIT CONFIGURATION.
4. Click on ADD CONFIGURATION PARAMS then input
isolation.tools.setGUIOptions.enable with a value of FALSE.
5. Click OK, then OK again.
To explicitly disable VM console and paste GUI options, run the following PowerCLI
command:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.setGUIOptions.enable" -value $false
```

## 8.4.24 Ensure VM Console Paste operations are disabled (Automated)

Level: L1

To set this configuration utilize the vSphere interface as follows:
1. Select the VM then select Actions followed by Edit Settings.
2. Click on the VM Options tab then expand Advanced.
3. Click on EDIT CONFIGURATION.
4. Click on ADD CONFIGURATION PARAMS then input isolation.tools.paste.disable
with a value of TRUE.
5. Click OK, then OK again.
To explicitly disable VM console paste operations, run the following PowerCLI
command:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.paste.disable" -value $true
```

## 8.5.1 Ensure VM limits are configured correctly (Manual)

Level: L2

To configure VM limits correctly, do all of the following that are applicable:
1. Use shares or reservations to guarantee resources to critical VMs.
2. Use limits to constrain resource consumption by VMs that have a greater risk of
being exploited or attacked, or that run applications that are known to have the
potential to greatly consume resources.
3. Use resource pools to guarantee resources to a common group of critical VMs.

## 8.5.2 Ensure hardware-based 3D acceleration is disabled (Automated)

Level: L2

To set this configuration utilize the vSphere interface as follows:
1. Select the VM then select Actions followed by Edit Settings.
2. Click on the VM Options tab then expand Advanced.
3. Click on EDIT CONFIGURATION.
4. Click on ADD CONFIGURATION PARAMS then input mks.enable3d with a value of
FALSE.
5. Click OK, then OK again.
To disable hardware-based 3D acceleration, run the following PowerCLI command:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "mks.enable3d" -value $false
```

## 8.6.1 Ensure nonpersistent disks are limited (Automated)

Level: L2

To limit the use of nonpersistent mode, run the following PowerCLI command:

```text
#Add the parameters for the following cmdlet to set the VM Disk Type:
Get-VM  | Get-HardDisk | Set-HardDisk
```

## 8.6.2 Ensure virtual disk shrinking is disabled (Automated)

Level: L1

To set this configuration utilize the vSphere interface as follows:
1. Select the VM then select Actions followed by Edit Settings.
2. Click on the VM Options tab then expand Advanced.
3. Click on EDIT CONFIGURATION.
4. Click on ADD CONFIGURATION PARAMS then input
isolation.tools.diskShrink.disable with a value of TRUE.
5. Click OK, then OK again.
To implement the recommended configuration state, run the following PowerCLI
command:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.diskShrink.disable" -value $true
```

## 8.6.3 Ensure virtual disk wiping is disabled (Automated)

Level: L1

To set this configuration utilize the vSphere interface as follows:
1. Select the VM then select Actions followed by Edit Settings.
2. Click on the VM Options tab then expand Advanced.
3. Click on EDIT CONFIGURATION.
4. Click on ADD CONFIGURATION PARAMS then input
isolation.tools.diskWiper.disable with a value of TRUE.
5. Click OK, then OK again.
To disable virtual disk wiping, run the following PowerCLI command:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.diskWiper.disable" -value $true
```

## 8.7.1 Ensure the number of VM log files is configured properly (Automated)

Level: L1

To set this configuration utilize the vSphere interface as follows:
1. Select the VM then select Actions followed by Edit Settings.
2. Click on the VM Options tab then expand Advanced.
3. Click on EDIT CONFIGURATION.
4. Click on ADD CONFIGURATION PARAMS then input log.keepOld with a value of 10.
5. Click OK, then OK again.
To set the number of log files to be used to 10, run the following PowerCLI command:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "log.keepOld" -value "10"
```

## 8.7.2 Ensure host information is not sent to guests (Automated)

Level: L2

To set this configuration utilize the vSphere interface as follows:
1. Select the VM then select Actions followed by Edit Settings.
2. Click on the VM Options tab then expand Advanced.
3. Click on EDIT CONFIGURATION.
4. Click on ADD CONFIGURATION PARAMS then input tools.guestlib.enableHostInfo
with a value of FALSE.
5. Click OK, then OK again.
To prevent host information from being sent to guests, run the following PowerCLI
command:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "tools.guestlib.enableHostInfo" -value $false
```

## 8.7.3 Ensure VM log file size is limited (Automated)

Level: L1

To set this configuration utilize the vSphere interface as follows:
1. Select the VM then select Actions followed by Edit Settings.
2. Click on the VM Options tab then expand Advanced.
3. Click on EDIT CONFIGURATION.
4. Click on ADD CONFIGURATION PARAMS then input log.rotateSize with a value of
1024000.
5. Click OK, then OK again.
To properly limit the maximum log file size, run the following PowerCLI command:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "log.rotateSize" -value "1024000"
```
