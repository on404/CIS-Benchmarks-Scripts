# Remediation steps - CIS VMware ESXi 6.7 Benchmark v1.2.0 (archived)

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 Ensure ESXi is properly patched (Manual)

Level: L1

Employ a process to keep ESXi hosts up to date with patches in accordance with industry
standards and internal guidelines. Leverage the VMware Update Manager to test and apply
patches as they become available.

## 1.2 Ensure the Image Profile VIB acceptance level is configured properly (Automated)

Level: L1

To implement the recommended configuration state, run the following PowerCLI command
(in the example code, the level is Partner Supported):

```text
# Set the Software AcceptanceLevel for each host<span>
Foreach ($VMHost in Get-VMHost ) {
 $ESXCli = Get-EsxCli -VMHost $VMHost
 $ESXCli.software.acceptance.Set("PartnerSupported")
}
```

## 1.3 Ensure no unauthorized kernel modules are loaded on the host (Manual)

Level: L1

Secure the host by disabling unsigned modules and removing the offending VIBs from the
host.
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

From vSphere Web Client:
1. Select a host
2. Click "Configure" -\> "Settings" -\> "System" -\> "Advanced System settings"
3. Filter for Mem.ShareForceSalting.
4. Click edit
5. Set it to 2.
Additionally, the following PowerCLI command can be used:

```text
Get-VMHost | Get-AdvancedSetting -Name Mem.ShareForceSalting | Set-AdvancedSetting -Value 2
```

## 2.1 Ensure NTP time synchronization is configured properly (Automated)

Level: L1

To enable and properly configure NTP synchronization, perform the following from the
vSphere web client:
1. Select the host.
2. Click "Configure" -\> "System" -\> "Time Configuration".
3. Click the "Edit..." button.
4. Click on "Use Network Time Protocol".
5. Provide the names or IP addresses of your NTP servers. Separate servers with
commas.
6. If the NTP Service Status is "Stopped", click on "Start".
7. Change the startup policy to "Start and stop with host".
8. Click "OK".
To implement the recommended configuration state, run the following PowerCLI
command:

```text
# Set the NTP Settings for all hosts
# If an internal NTP server is used, replace pool.ntp.org with
# the IP address or the Fully Qualified Domain Name (FQDN) of the internal NTP server
$NTPServers = "pool.ntp.org", "pool2.ntp.org"
Get-VMHost | Add-VmHostNtpServer $NTPServers
```

## 2.2 Ensure the ESXi host firewall is configured to restrict access to services running on the host (Automated)

Level: L1

To properly restrict access to services running on an ESXi host, perform the following from
the vSphere web client:
1. Select the host.
2. Go to "Configure" -\> "System" -\> "Security Profile".
3. In the "Firewall" section, select "Edit...".
4. For each enabled service, (e.g., ssh, vSphere Web Access, http client) provide the
range of allowed IP addresses.
5. Click "OK".

## 2.3 Ensure Managed Object Browser (MOB) is disabled (Automated)

Level: L1

To disable the MOB, run the following ESXi shell command:

```text
vim-cmd proxysvc/remove_service "/mob" "httpsWithRedirect"
```

Additionally, the following PowerCLI command may be used:

```text
Get-VMHost | Get-AdvancedSetting -Name Config.HostAgent.plugins.solo.enableMob |Set-AdvancedSetting -value "false"
```

Note: You cannot disable the MOB while a host is in lockdown mode.

## 2.4 Ensure default self-signed certificate for ESXi communication is not used (Manual)

Level: L2

Backup and replace the details of the SSL certificate presented by the ESXi host and
determine if it is issued by a trusted CA:
1. Log in to the ESXi Shell, either directly from the DCUI or from an SSH client, as a user
with administrator privileges.
2. In the directory /etc/vmware/ssl, rename the existing certificates using the
following commands:

```text
mv rui.crt orig.rui.crt
mv rui.key orig.rui.key
```

3. Copy the certificates you want to use to /etc/vmware/ssl.
4. Rename the new certificate and key to rui.crt and rui.key.
5. Restart the host after you install the new certificate.
Alternatively, you can put the host into maintenance mode, install the new certificate, use
the Direct Console User Interface (DCUI) to restart the management agents, and set the
host to exit maintenance mode.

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

2. If SNMP is needed, refer to the vSphere Monitoring and Performance guide, chapter
8 for steps to configure it.
Additionally, the following PowerCLI command may be used to implement the
configuration:

```text
# Update the host SNMP Configuration (single host connection required)
Get-VmHostSNMP | Set-VMHostSNMP -Enabled:$true -ReadOnlyCommunity '<secret>'
```

Notes:
• SNMP must be configured on each ESXi host
• SNMP settings can be configured using Host Profiles

## 2.6 Ensure dvfilter API is not configured if not used (Automated)

Level: L1

To remove the configuration for the dvfilter network API, perform the following from the
vSphere web client:
1. Select the host and click "Configure" -\> "System" -\> "Advanced System Settings".
2. Enter Net.DVFilterBindIpAddress in the filter.
3. Set Net.DVFilterBindIpAddress to an empty value.
4. If an appliance is being used, make sure the value of this parameter is set to the
proper IP address.
5. Make sure the attribute is highlighted, then click the pencil icon.
6. Enter the proper IP address.
7. Click "OK".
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
1. Log in to the ESXi Shell, either directly from the DCUI or from an SSH client, as a user
with administrator privileges.
2. In the directory /etc/vmware/ssl, rename the existing certificates using the
following commands:

```text
mv rui.crt orig.rui.crt
mv rui.key orig.rui.key
```

3. Copy the certificates that you want to use to /etc/vmware/ssl.
4. Rename the new certificate and key to rui.crt and rui.key.
5. Restart the host after you install the new certificate.
Alternatively, you can put the host into maintenance mode, install the new certificate, use
the Direct Console User Interface (DCUI) to restart the management agents, and set the
host to exit maintenance mode.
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
Alternatively, you can put the host into maintenance mode, install the new certificate, and
then use the Direct Console User Interface (DCUI) to restart the management agents.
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

## 2.8 Ensure vSphere Authentication Proxy is used when adding hosts to Active Directory (Automated)

Level: L1

To properly set the vSphere Authentication Proxy from Web Client directly:
1. Select the host
2. Click on "Configure" -\> "Settings" -\> "Authentication Services"
3. Click on "Join Domain"
4. Select "Using Proxy Server" radio button.
5. Provide proxy server IP address.
To properly set the vSphere Authentication Proxy via Host Profiles:
1. Install and configure the Authentication proxy
2. From the vSphere web client, navigate to "Host Profiles"
3. Select the host profile
4. Select "Configure" -\> "Edit Host profile"
5. Expand "Security and Services" -\> "Security Settings" -\> "Authentication
Configuration"
6. Select "Active Directory configuration"
7. Set the "Join Domain Method" to "Use vSphere Authentication Proxy to add the host
do domain"
8. Provide the IP address of the authentication proxy

## 2.9 Ensure VDS health check is disabled (Automated)

Level: L1

Using the vSphere Web Client for each VDS:
1. Select a VDS
2. Go to "Configure" -\> "Settings" -\> Health check".
3. Click "Edit"
4. Set "VLAN and MTU Check" to "Disabled".
5. Set "Teaming and Failover Check" to "Disabled".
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

## 3.2 Ensure persistent logging is configured for all ESXi hosts (Automated)

Level: L1

To configure persistent logging properly, perform the following from the vSphere web
client:
1. Select the host and go to "Configure" -\> "System" -\> "Advanced System Settings".
2. Enter Syslog.global.LogDir in the filter.
3. Set the Syslog.global.LogDir to a persistent location specified as [datastorename]
path_to_file where the path is relative to the datastore. For example, [datastore1]
/systemlogs.
4. Make sure the attribute is highlighted, then click the pencil icon.
Alternatively, run the following PowerCLI command:

```text
# Set Syslog.global.logDir for each host
Get-VMHost | Foreach { Set-AdvancedConfiguration -VMHost $_ -Name Syslog.global.logDir -Value "<NewLocation>" }
```

## 3.3 Ensure remote logging is configured for ESXi hosts (Automated)

Level: L1

To configure remote logging properly, perform the following from the vSphere web client:
1. Select the host and click "Configure" -\> "System" -\> "Advanced System Settings".
2. Enter Syslog.global.logHost in the filter.
3. Make sure Syslog.global.logHost is highlighted, then click the pencil icon.
4. Set Syslog.global.logHost to the hostname or IP address of the central log server.
5. Click "OK".
Alternately, run the following PowerCLI command:

```text
# Set Syslog.global.logHost for each host
Get-VMHost | Foreach { Set-<span>AdvancedSetting </span><span>-VMHost $_ -Name Syslog.global.logHost -Value "<NewLocation>" }</span>
```

## 4.1 Ensure a non-root user account exists for local admin access (Automated)

Level: L1

To create one or more named user accounts (local ESXi user accounts), perform the
following using the vSphere client (not the vSphere web client) for each ESXi host:
1. Connect directly to the ESXi host using the vSphere Client.
2. Login as root.
3. Select Manage, then select the Security & Users tab.
4. Select User and view the local users.
5. Add a local user and grant shell access to this user.
6. Select the Host, then select "Actions" and "Permissions".
7. Assign the "Administrator" role to the user.
Notes:
1. Even if you add your ESXi host to an Active Directory domain, it is still
recommended to add at least one local user account to ensure admins can still login
in the event the host ever becomes isolated and unable to access Active Directory.
2. Adding local user accounts can be automated using Host Profiles.

## 4.2 Ensure passwords are required to be complex (Manual)

Level: L1

To set the password complexity requirements, perform the following:

```text
Get-VmHost | Get-AdvancedSetting -Name Security.PasswordQualityControl | Set-AdvancedSetting -Value 'retry=N min=N0,N1,N2,N3,N4'
```

4. Confirm N is less than or equal to 5.
5. Confirm N0 is set to disabled.
6. Confirm N1 is set to disabled.
7. Confirm N2 is set to disabled.
8. Confirm N3 is set to disabled.
9. Confirm N4 is set to 14 or greater.
The above requires all passwords to be 14 or more characters long and comprised of at
least one character from four distinct character sets.

## 4.3 Ensure the maximum failed login attempts is set to 5 (Automated)

Level: L1

To set the maximum failed login attempts correctly, perform the following steps:
1. From the vSphere Web Client, select the host.
2. Click "Configure" -\> "Settings" -\> "System" -\> "Advanced System Settings".
3. Enter "Security.AccountLockFailures" in the filter.
4. Click "Edit".
5. Set the value for this parameter to 5.
Alternately, use the following PowerCLI command:

```text
Get-VMHost | Get-AdvancedSetting -Name Security.AccountLockFailures | Set-AdvancedSetting -Value 5
```

## 4.4 Ensure account lockout is set to 15 minutes (Automated)

Level: L1

To set the account lockout to 15 minutes, perform the following:
1. From the vSphere Web Client, select the host.
2. Click "Configure" -\> "Settings" -\> "System" -\> "Advanced System Settings".
3. Enter "Security.AccountUnlockTime" in the filter.
4. Click "Edit".
5. Set the value for this parameter to 900.
Alternately, use the following PowerCLI command:

```text
Get-VMHost | Get-AdvancedSetting -Name Security.AccountUnlockTime | Set-AdvancedSetting -Value 900
```

## 4.5 Ensure Active Directory is used for local user authentication (Automated)

Level: L1

To use AD for local user authentication, perform the following from the vSphere Web
Client:
1. Select the host and go to "Manage" -\> "Security & Users" -\> "Authentication".
2. Click the "Join Domain" button.
3. Provide the domain name along with the user credentials for an AD user that has the
rights to join computers to the domain.
4. Click "OK".
Alternately, run the following PowerCLI command:

```text
# Join the ESXI Host to the Domain
Get-VMHost HOST1 | Get-VMHostAuthentication | Set-VMHostAuthentication -Domain domain.local -User Administrator -Password Passw0rd -JoinDomain
```

Notes:
1. Host Profiles can be used to automate adding hosts to an AD domain.
2. Consider using the vSphere Authentication proxy to avoid transmitting AD
credentials over the network.

## 4.6 Ensure only authorized users and groups belong to the esxAdminsGroup group (Manual)

Level: L1

To remove unauthorized users and groups belonging to esxAdminsGroup, perform the
following steps after coordination between vSphere admins and Active Directory admins:
1. Verify the setting of the esxAdminsGroup attribute.
2. View the list of members for that Microsoft Active Directory group.
3. Remove all unauthorized users and groups from that group.
If full admin access for the AD ESX admins group is not desired, you can disable this
behavior using the advanced host setting:
"Config.HostAgent.plugins.hostsvc.esxAdminsGroupAutoAdd".
Alternately, run the following PowerCLI command:

```text
# Join the ESXI Host to the Domain
Get-VMHost | Get-AdvancedSetting -Name Config.HostAgent.plugins.hostsvc.esxAdminsGroup | Set-AdvancedSetting -Value
```

## 4.7 Ensure the Exception Users list is properly configured (Manual)

Level: L1

To correct the membership of the "Exception Users" list, perform the following:
1. From the vSphere web client, select host.
2. Click on "Configure" -\> "Settings" -\> "System" -\> "Security Profile".
3. Scroll down to "Lockdown Mode".
4. Click "Edit", then click on "Exception Users".
5. Add or delete users as per your organization's requirements.

## 5.1 Ensure the DCUI timeout is set to 600 seconds or less (Automated)

Level: L1

To correct the DCUI timeout setting, perform the following steps:
1. From the vSphere Web Client, select the host.
2. Click "Configure" -\> "Settings" -\> "System" -\> "Advanced System Settings".
3. Enter "UserVars.DcuiTimeOut" in the filter.
4. Click "Edit".
5. Set the value for this parameter to 600 seconds or less.
Alternately, use the following PowerCLI command:

```text
Get-VMHost | Get-AdvancedSetting -Name UserVars.DcuiTimeOut | Set-AdvancedSetting -Value 600
```

## 5.2 Ensure DCUI is disabled (Automated)

Level: L2

To disable DCUI, perform the following:
1. From the vSphere web client, select the host.
2. Select "Configure" -\> "System" -\> "Security Profile".
3. Scroll down to "Services".
4. Click "Edit...".
5. Select "Direct Console UI".
6. Click "Stop".
7. Change the Startup Policy to "Start and Stop Manually".
8. Click "OK".
Alternately, use the following PowerCLI command:

```text
# Set DCUI to start manually rather than automatically for all hosts
Get-VMHost | Get-VMHostService | Where { $_.key -eq "DCUI" } | Set-VMHostService -Policy Off
```

## 5.3 Ensure the ESXi shell is disabled (Automated)

Level: L1

To disable the ESXi shell, perform the following:
1. From the vSphere web client, select the host.
2. Select "Configure" -\> "System" -\> "Security Profile".
3. Scroll down to "Services".
4. Click "Edit...".
5. Select "ESXi Shell".
6. Click "Stop".
7. Change the Startup Policy to "Start and Stop Manually".
8. Click "OK".
Alternately, use the following PowerCLI command:

```text
# Set the ESXi shell to start manually rather than automatically for all hosts
Get-VMHost | Get-VMHostService | Where { $_.key -eq "TSM" } | Set-VMHostService -Policy Off
```

## 5.4 Ensure SSH is disabled (Automated)

Level: L1

To disable SSH, perform the following:
1. From the vSphere web client, select the host.
2. Select "Configure" -\> "System" -\> "Security Profile".
3. Scroll down to "Services".
4. Click "Edit...".
5. Select "SSH".
6. Click "Stop".
7. Change the Startup Policy to "to Start and Stop Manually".
8. Click "OK".
Alternately, use the following PowerCLI command:

```text
# Set SSH to start manually rather than automatically for all hosts
Get-VMHost | Get-VMHostService | Where { $_.key -eq "TSM-SSH" } | Set-VMHostService -Policy Off
```

## 5.5 Ensure CIM access is limited (Manual)

Level: L1

To limit CIM access, perform the following:
1. Create a limited-privileged service account for CIM and other third-party
applications.
2. This account should access the system via vCenter.
3. Give the account the "CIM Interaction" privilege only. This will enable the account to
obtain a CIM ticket, which can then be used to perform both read and write CIM
operations on the target host. If an account must connect to the host directly, this
account must be granted the full "Administrator" role on the host. This is not
recommended unless required by the monitoring software being used.
Alternately, run the following PowerCLI command:

```text
# Create a new host user account -Host Local connection required-
New-VMHostAccount -ID ServiceUser -Password <password> -UserAccount
```

## 5.6 Ensure Lockdown mode is enabled (Automated)

Level: L1

To enable lockdown mode, perform the following from the vSphere web client:
1. Select the host.
2. Select "Configure" -\> "System" -\> "Security Profile".
3. Scroll down to "Lockdown Mode".
4. Click "Edit...".
5. Select the "Enable Lockdown Mode" checkbox.
6. Click "OK".
Alternately, run the following PowerCLI command:

```text
# Enable lockdown mode for each host
Get-VMHost | Foreach { $_.EnterLockdownMode() }
```

## 5.7 Ensure the SSH authorized_keys file is empty (Manual)

Level: L2

To remove all keys from the authorized_keys file, perform the following:
1. Logon to the ESXi shell as root or another admin user.
2. Edit the /etc/ssh/keys-root/authorized_keys file.
3. Remove all keys from the file and save the file.

## 5.8 Ensure idle ESXi shell and SSH sessions time out after 300 seconds or less (Automated)

Level: L1

To set the timeout to the desired value, perform the following from the vSphere web client:
1. Select the host.
2. Click "Configure" -\> "System" -\> "Advanced System Settings".
3. Type ESXiShellInteractiveTimeOut in the filter.
4. Click on the attribute to highlight it.
5. Click the pencil icon to edit.
6. Set the attribute to the desired value (300 seconds or less).
7. Click "OK".
Note: A value of 0 disables the ESXi ShellInteractiveTimeOut.
Alternately, use the following PowerCLI command:

```text
# Set Remove UserVars.ESXiShellInteractiveTimeOut to 300 on all hosts
Get-VMHost | Get-AdvancedSetting -Name 'UserVars.ESXiShellInteractiveTimeOut' | Set-AdvancedSetting -Value "300"
```

## 5.9 Ensure the shell services timeout is set to 1 hour or less (Automated)

Level: L1

To set the timeout to the desired value, perform the following from the vSphere web client:
1. Select the host and click "Configure" -\> "System" -\> "Advanced System Settings".
2. Type ESXiShellTimeOut in the filter.
3. Click on the attribute to highlight it.
4. Click the pencil icon to edit.
5. Set the attribute to 3600 seconds (1 hour) or less.
6. Click "OK".
Note: A value of 0 disables the ESXiShellTimeOut.
Alternately, run the following PowerCLI command:

```text
# Set UserVars.ESXiShellTimeOut to 3600 on all hosts
Get-VMHost | Get-AdvancedSetting -Name 'UserVars.ESXiShellTimeOut' | Set-AdvancedSetting -Value "3600"
```

## 5.10 Ensure DCUI has a trusted users list for lockdown mode (Manual)

Level: L1

To set a trusted users list for DCUI, perform the following from the vSphere web client:
1. Select the host.
2. Select "Configure" -\> "System" -\> "Advanced System Settings".
3. Type DCUI.Access in the filter.
4. Click on the attribute to highlight it.
5. Click edit.
6. Set the DCUI.Access attribute to a comma-separated list of the users who are
allowed to override lockdown mode.
7. Click "OK".

## 5.11 Ensure contents of exposed configuration files have not been modified (Manual)

Level: L2

Restore all modified configuration files to a known good state by restoring backups or
using other means.
To help prevent future occurrences, you can back up the host configuration data after
configuring or reconfiguring an ESXi host. The vicfg-cfgbackup command is available only
for ESXi hosts; it is not available through a vCenter Server system connection. No
equivalent ESXCLI command is supported.
To help identify future occurrences more quickly, implement a procedure to monitor the
files and their contents over time to ensure they are not improperly modified. Be sure not
to monitor log files and other files whose content is expected to change regularly due to
system activity. Also, account for configuration file changes that are due to authorized
administrative activity.
Note: Host Profiles may also be used to track configuration changes on the host; however,
Host Profiles do not track all configuration changes.

## 6.1 Ensure bidirectional CHAP authentication for iSCSI traffic is enabled (Automated)

Level: L1

To enable bidirectional CHAP authentication for iSCSI traffic, perform the following:
1. From the vSphere Web Client, navigate to "Hosts and Clusters".
2. Click on a host.
3. Click on "Configure" -\> "Storage" -\> "Storage Adapters".
4. Select the iSCSI adapter to configure OR click the green plus symbol to create a new
adapter.
5. Under Adapter Details, click the Properties tab and click "Edit" in the Authentication
panel.
6. Specify authentication method: "Use bidirectional CHAP".
7. Specify the outgoing CHAP name.
• Make sure that the name you specify matches the name configured on the storage
side.
o To set the CHAP name to the iSCSI adapter name, select "Use initiator name".
o To set the CHAP name to anything other than the iSCSI initiator name,
deselect "Use initiator name" and type a name in the Name text box.
8. Enter an outgoing CHAP secret to be used as part of authentication. Use the same
secret as your storage side secret.
9. Specify incoming CHAP credentials. Make sure your outgoing and incoming secrets
do not match.
10. Click OK.
11. Click the second to last symbol to rescan the iSCSI adapter.
Alternately, run the following PowerCLI command:

```text
# Set the Chap settings for the Iscsi Adapter
Get-VMHost | Get-VMHostHba | Where {$_.Type -eq "Iscsi"} | Set-VMHostHba # Use desired parameters here
```

## 6.2 Ensure the uniqueness of CHAP authentication secrets for iSCSI traffic (Manual)

Level: L1

To change the values of CHAP secrets so they are unique, perform the following:
1. From the vSphere Web Client, navigate to "Hosts".
2. Click on a host.
3. Click on "Configure" -\> "Storage" -\> "Storage Adapters".
4. Select the iSCSI adapter to configure OR click the green plus symbol to create a new
adapter.
5. Under Adapter Details, click the Properties tab and click "Edit" in the Authentication
panel.
6. Specify the authentication method.
o None
o Use unidirectional CHAP if required by target
o Use unidirectional CHAP unless prohibited by target
o Use unidirectional CHAP
o Use bidirectional CHAP
7. Specify the outgoing CHAP name.
• Make sure that the name you specify matches the name configured on the storage
side.
o To set the CHAP name to the iSCSI adapter name, select "Use initiator name".
o To set the CHAP name to anything other than the iSCSI initiator name,
deselect "Use initiator name" and type a name in the Name text box.
8. Enter an outgoing CHAP secret to be used as part of authentication. Use the same
secret as your storage side secret.
9. If configuring with bidirectional CHAP, specify incoming CHAP credentials.
• Make sure your outgoing and incoming secrets do not match.
10. Click OK.
11. Click the second to last symbol to rescan the iSCSI adapter.

## 6.3 Ensure storage area network (SAN) resources are segregated properly (Manual)

Level: L1

The remediation procedures to properly segregate SAN activity are SAN vendor or product-
specific.
In general, with ESXi hosts, use a single-initiator zoning or a single-initiator-single-target
zoning. The latter is a preferred zoning practice. Using the more restrictive zoning prevents
problems and misconfigurations that can occur on the SAN.

## 7.1 Ensure the vSwitch Forged Transmits policy is set to reject (Automated)

Level: L1

To set the policy to reject forged transmissions, perform the following:
1. In the vSphere Web Client, navigate to the host.
2. Go to "Hosts and Clusters" -\> "vCenter" -\> host.
3. On the Configure tab, click Networking, and select Virtual switches.
4. Select a standard switch from the list and click the pencil icon to edit settings.
5. Select Security.
6. Set Forged transmits to "Reject".
7. Click "OK".
Alternately, the following ESXi shell command may be used:

```text
# esxcli network vswitch standard policy security set -v vSwitch2 -f false
```

## 7.2 Ensure the vSwitch MAC Address Change policy is set to reject (Automated)

Level: L1

To set the policy to reject, perform the following:
1. In the vSphere Web Client, navigate to the host.
2. Go to "Hosts and Clusters" -\> "vCenter" -\> host.
3. On the Configure tab, click Networking, and select Virtual switches.
4. Select a standard switch from the list and click the pencil icon to edit settings.
5. Select Security.
6. Set MAC Address Changes to "Reject".
7. Click "OK".
Alternately, perform the following using the ESXi shell:

```text
# esxcli network vswitch standard policy security set -v vSwitch2 -m false
```

## 7.3 Ensure the vSwitch Promiscuous Mode policy is set to reject (Automated)

Level: L1

To set the policy to reject, perform the following:
1. In the vSphere Web Client, navigate to the host.
2. Go to "Hosts and Clusters" -\> "vCenter" -\> host.
3. On the Configure tab, click Networking, and select Virtual switches.
4. Select a standard switch from the list and click the pencil icon to edit settings.
5. Select Security.
6. Set Promiscuous Mode to "Reject".
7. Click "OK".
Alternately, perform the following via the ESXi shell:

```text
# esxcli network vswitch standard policy security set -v vSwitch2 -p false
```

## 7.4 Ensure port groups are not configured to the value of the native VLAN (Automated)

Level: L1

To stop using the native VLAN ID for port groups, perform the following:
1. From the vSphere web client, select the host.
2. On the Configure tab, click Networking, and select Virtual switches.
3. Select a standard switch from the list.
4. View the topology diagram of the switch, which shows the various port groups
associated with that switch.
5. For each port group on the vSwitch, verify and record the VLAN IDs used.
6. If a VLAN ID change is needed, click the name of the port group in the topology
diagram of the virtual switch.
7. Click the "Edit settings" pencil icon under the topology diagram title.
8. In the Properties section, name the port group in the Network Label text field.
9. Choose an existing VLAN ID drop-down menu or type in a new one.

## 7.5 Ensure port groups are not configured to VLAN values reserved by upstream physical switches (Manual)

Level: L1

To change the VLAN values for port groups to non-reserved values, perform the following:
1. From the vSphere web client, select the host.
2. On the Configure tab, click Networking, and select Virtual switches.
3. Select a standard switch from the list.
4. View the topology diagram of the switch, which shows the various port groups
associated with that switch.
5. For each port group on the vSwitch, verify and record the VLAN IDs used.
6. If a VLAN ID change is needed, click the name of the port group in the topology
diagram of the virtual switch.
7. Click the "Edit settings" pencil icon under the topology diagram title.
8. In the Properties section, name the port group in the Network Label text field.
9. Choose an existing VLAN ID drop-down menu or type in a new one.

## 7.6 Ensure port groups are not configured to VLAN 4095 except for Virtual Guest Tagging (VGT) (Automated)

Level: L1

To set port groups to values other than 4095 unless VGT is required, perform the following:
1. From the vSphere web client, select the host.
2. On the Configure tab, click Networking, and select Virtual switches.
3. Select a standard switch from the list.
4. View the topology diagram of the switch, which shows the various port groups
associated with that switch.
5. For each port group on the vSwitch, verify and record the VLAN IDs used.
6. If a VLAN ID change is needed, click the name of the port group in the topology
diagram of the virtual switch.
7. Click the "Edit settings" pencil icon under the topology diagram title.
8. In the Properties section, name the port group in the Network Label text field.
9. Choose an existing VLAN ID drop-down menu or type in a new one.

## 7.7 Ensure Virtual Disributed Switch Netflow traffic is sent to an authorized collector (Manual)

Level: L1

Using the vSphere Web Client
1. For each distributed switch
2. Go to "Configure" -\> "Settings" -\> "NetFlow".
3. Click "Edit"
4. Set the "Collector IP address" and "Collector port" to the organization approved
systems.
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
1. For each portgroup within each distributed switch
2. Go to "Configure" -\> "Settings" -\> "Properties".
3. Click "Edit"
4. Go to "Advanced".
5. Disable all "Override port policies".

## 8.1.1 Ensure informational messages from the VM to the VMX file are limited (Automated)

Level: L1

To limit informational messages to 1 MB, run the following PowerCLI command:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "tools.setInfo.sizeLimit" -value 1048576
```

## 8.1.2 Ensure only one remote console connection is permitted to a VM at any time (Automated)

Level: L2

To permit only one remote console session at a time, run the following PowerCLI command
for VMs that do not specify the setting:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "RemoteDisplay.maxConnections" -value 1
```

Run the following PowerCLI command for VMs that specify the setting but have the wrong
value for it:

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

Using the vSphere Web Client:
1. Select each VM
2. Click "Configure" -\> "Settings" -\> "Virtual Hardware" -\>
3. Remove the PCI/PCIe passthrough device.
Additionally, the following PowerCLI command can be used:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "pciPassthru*.present" -value ""
```

## 8.3.1 Ensure unnecessary or superfluous functions inside VMs are disabled (Manual)

Level: L1

To disable unneeded functions, perform whichever of the following steps are applicable:
1. Disable unused services in the operating system.
2. Disconnect unused physical devices, such as CD/DVD drives, floppy drives, and USB
adaptors.
3. Turn off any screen savers.
4. If using a Linux, BSD, or Solaris guest operating system, do not run the X Windows
system unless it is necessary.

## 8.3.2 Ensure use of the VM console is limited (Manual)

Level: L1

To properly limit use of the VM console, perform the following steps:
1. From the vSphere Client, navigate to vCenter --\> Administration --\> Roles.
2. Create a custom role and choose Edit to enable only the minimum needed effective
privileges.
3. Next, select an object in the inventory.
4. Click the Permissions tab to view the user and role pair assignments for that object.
5. Remove any default "Admin" or "Power User" roles, and assign the new custom role
as needed.

## 8.3.3 Ensure secure protocols are used for virtual serial port access (Manual)

Level: L1

To configure all virtual serial ports to use secure protocols, change any protocols that are
not secure to one of the following:
• ssl - the equivalent of TCP+SSL
• tcp+ssl - SSL over TCP over IPv4 or IPv6
• tcp4+ssl - SSL over TCP over IPv4
• tcp6+ssl - SSL over TCP over IPv6
• telnets - telnet over SSL over TCP

## 8.3.4 Ensure standard processes are used for VM deployment (Manual)

Level: L1

Create documentation and a standard process for the method for VM deployment. If
utilizing templates in VMware create the templates, document the process for using them
as well as keeping them up-to-date, then ensure the process is followed accordingly
through periodic review.

## 8.4.1 Ensure access to VMs through the dvfilter network APIs is configured correctly (Manual)

Level: L1

To configure a VM to allow dvfilter access, perform the following steps:
1. Configure the following in the VMX file: ethernet0.filter1.name = dv-filter1
where ethernet0 is the network adapter interface of the virtual machine that is to
be protected, filter1 is the number of the filter that is being used, and dv-filter1 is
the name of the particular data path kernel module that is protecting the VM.
2. Set the name of the data path kernel correctly.
To configure a VM to not allow dvfilter access, perform the following steps:
1. Remove the following from its VMX file: ethernet0.filter1.name = dv-filter1.

## 8.4.2 Ensure Autologon is disabled (Automated)

Level: L2

To disable autologon, run the following PowerCLI command:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.ghi.autologon.disable" -value $true
```

## 8.4.3 Ensure BIOS BBS is disabled (Automated)

Level: L2

To disable BIOS BBS, run the following PowerCLI command:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.bios.bbs.disable" -value $true
```

## 8.4.4 Ensure Guest Host Interaction Protocol Handler is set to disabled (Automated)

Level: L2

To disable Guest Host Interaction Protocol Handle, run the following PowerCLI command:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.ghi.protocolhandler.info.disable" -value $true
```

## 8.4.5 Ensure Unity Taskbar is disabled (Automated)

Level: L2

To disable the Unity Taskbar feature, run the following PowerCLI command:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.unity.taskbar.disable" -value $true
```

## 8.4.6 Ensure Unity Active is disabled (Automated)

Level: L2

To disable the Unity Active feature, run the following PowerCLI command:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.unityActive.disable" -value $True
```

## 8.4.7 Ensure Unity Window Contents is disabled (Automated)

Level: L2

To disable the Unity Window Contents feature, run the following PowerCLI command:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.unity.windowContents.disable" -value $True
```

## 8.4.8 Ensure Unity Push Update is disabled (Automated)

Level: L2

To disable the Unity Push Update feature, run the following PowerCLI command:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.unity.push.update.disable" -value $true
```

## 8.4.9 Ensure Drag and Drop Version Get is disabled (Automated)

Level: L2

To disable the Drag and Drop Version Get feature, run the following PowerCLI command:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.vmxDnDVersionGet.disable" -value $true
```

## 8.4.10 Ensure Drag and Drop Version Set is disabled (Automated)

Level: L2

To disable the Drag and Drop Version Set feature, run the following PowerCLI command:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.guestDnDVersionSet.disable" -value $true
```

## 8.4.11 Ensure Shell Action is disabled (Automated)

Level: L2

To disable the Shell Action feature, run the following PowerCLI command:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.ghi.host.shellAction.disable" -value $true
```

## 8.4.12 Ensure Request Disk Topology is disabled (Automated)

Level: L2

To disable the Request Disk Topology feature, run the following PowerCLI command:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.dispTopoRequest.disable" -value $true
```

## 8.4.13 Ensure Trash Folder State is disabled (Automated)

Level: L2

To disable the Trash Folder State feature, run the following PowerCLI command:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.trashFolderState.disable" -value $true
```

## 8.4.14 Ensure Guest Host Interaction Tray Icon is disabled (Automated)

Level: L2

To disable the Guest Host Interaction Tray Icon feature, run the following PowerCLI
command:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.ghi.trayicon.disable" -value $true
```

## 8.4.15 Ensure Unity is disabled (Automated)

Level: L2

To disable the Unity feature, run the following PowerCLI command:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.unity.disable" -value $true
```

## 8.4.16 Ensure Unity Interlock is disabled (Automated)

Level: L2

To disable the Unity Interlock feature, run the following PowerCLI command:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.unityInterlockOperation.disable" -value $true
```

## 8.4.17 Ensure GetCreds is disabled (Automated)

Level: L2

To disable the GetCreds feature, run the following PowerCLI command:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.getCreds.disable" -value $true
```

## 8.4.18 Ensure Host Guest File System Server is disabled (Automated)

Level: L2

To disable the Host Guest File System Server, run the following PowerCLI command:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.hgfsServerSet.disable" -value $true
```

## 8.4.19 Ensure Guest Host Interaction Launch Menu is disabled (Automated)

Level: L2

To disable the Guest Host Interaction Launch Menu feature, run the following PowerCLI
command:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.ghi.launchmenu.change" -value $true
```

## 8.4.20 Ensure memSchedFakeSampleStats is disabled (Automated)

Level: L2

To disable the memSchedFakeSampleStats feature, run the following PowerCLI command:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.memSchedFakeSampleStats.disable" -value $true
```

## 8.4.21 Ensure VM Console Copy operations are disabled (Automated)

Level: L1

To explicitly disable VM console copy operations, run the following PowerCLI command:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.copy.disable" -value $true
```

## 8.4.22 Ensure VM Console Drag and Drop operations is disabled (Automated)

Level: L1

To explicitly disable VM console drag and drop operations, run the following PowerCLI
command:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.dnd.disable" -value $true
```

## 8.4.23 Ensure VM Console GUI Options is disabled (Automated)

Level: L1

To explicitly disable VM console and paste GUI options, run the following PowerCLI
command:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.setGUIOptions.enable" -value $false
```

## 8.4.24 Ensure VM Console Paste operations are disabled (Automated)

Level: L1

To explicitly disable VM console paste operations, run the following PowerCLI command:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.paste.disable" -value $true
```

## 8.4.25 Ensure access to VM console via VNC protocol is limited (Automated)

Level: L1

To implement the recommended configuration state, run the following PowerCLI
command:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "RemoteDisplay.vnc.enabled" -value $false
```

## 8.4.26 Ensure all but VGA mode on virtual machines is disabled (Manual)

Level: L2

Check that the virtual machine advanced setting of "svga.vgaonly" is set to TRUE.
To modify the advanced settings of a virtual machine using the vSphere Client:
1. Ensure that the virtual machine has been shutdown and is powered off.
2. Right-click on the virtual machine.
3. Click Edit Settings... to open the Virtual Machine Properties window.
4. Click the VM Options tab.
5. From the list on the left, click Advanced.
6. On the Configuration Parameters frame on the right, click Edit Configuration ...
7. Click Add Parameter.
8. On the new row, click under the Key column and specify the configuration option
name.
9. On the new row, click under the Value column and specify the configuration value.
10. Start the virtual machine for the settings take effect.
Additionally, the following PowerCLI command may be used:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "svga.vgaOnly" -value $true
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

To implement the recommended configuration state, run the following PowerCLI
command:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.diskShrink.disable" -value $true
```

## 8.6.3 Ensure virtual disk wiping is disabled (Automated)

Level: L1

To disable virtual disk wiping, run the following PowerCLI command:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.diskWiper.disable" -value $true
```

## 8.7.1 Ensure VIX messages from the VM are disabled (Automated)

Level: L2

To disable VIX messages from the VM, run the following PowerCLI command:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.vixMessage.disable" -value $true
```

## 8.7.2 Ensure the number of VM log files is configured properly (Automated)

Level: L1

To set the number of log files to be used to 10, run the following PowerCLI command:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "log.keepOld" -value "10"
```

## 8.7.3 Ensure host information is not sent to guests (Automated)

Level: L2

To prevent host information from being sent to guests, run the following PowerCLI
command:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "tools.guestlib.enableHostInfo" -value $false
```

## 8.7.4 Ensure VM log file size is limited (Automated)

Level: L1

To properly limit the maximum log file size, run the following PowerCLI command:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "log.rotateSize" -value "1024000"
```
