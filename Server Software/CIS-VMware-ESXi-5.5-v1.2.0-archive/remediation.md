# Remediation steps - CIS VMware ESXi 5.5 Benchmark v1.2.0 (archived)

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 Keep ESXi system properly patched (Scored)

Level: L1

Leverage the VMware Update Manager to test and apply patches as they become available.

## 1.2 Verify Image Profile and VIB Acceptance Levels (Scored)

Level: L1

To implement the recommended configuration state, run the following PowerCLI
command:

```text
# Set the Software AcceptanceLevel for each host
Foreach ($VMHost in Get-VMHost ) {
$ESXCli = Get-EsxCli -VMHost $VMHost
$ESXCli.software.acceptance.Set("PartnerSupported")
}
```

## 1.3 Verify no unauthorized kernel modules are loaded on the host (Scored)

Level: L1

To implement the recommended configuration state, run the following PowerCLI
command:

```text
# To disable a module:
$ESXCli = Get-EsxCli -VMHost MyHost
$ESXCli.system.module.set($false, $false, "MyModuleName")
```

Note: evacuate VMs and place the host into maintenance mode before disabling kernel
modules.

## 2.1 Configure NTP time synchronization (Scored)

Level: L1

Perform the following From the vSphere web client:
1. Select the host.
2. Click "Manage" -\> "Settings" -\> "System" -\> "Time Configuration".
3. Click the "Edit..." button.
4. Click on "Use Network Time Protocol".
5. Provide the name and / or IP of your NTP servers. Separate servers with commas.
6. If the NTP Service Status is "Stopped", click on "Start".
7. Change the startup policy to "Start and stop with host".
8. Click "OK".
To implement the recommended configuration state, run the following PowerCLI
command:

```text
# Set the NTP Settings for all hosts
# If an internal NTP server is used replace pool.ntp.org with
# the IP address of the internal NTP server
$NTPServers = "pool.ntp.org", "pool2.ntp.org" Get-VMHost | Add-VmHostNtpServer
$NTPServers
```

## 2.2 Configure the ESXi host firewall to restrict access to services running on the host (Scored)

Level: L1

Perform the following from the vSphere web client:
1. Select the host
2. Go to "Manage" -\> "Settings" -\> "System" -\> "Security Profile"
3. In the "Firewall" section select "Edit...".
4. For each enabled service, (e.g. ssh, vSphere Web Access, http client) provide a range
of allowed IP addresses.
5. Click "Ok".

## 2.3 Disable Managed Object Browser (MOB) (Scored)

Level: L1

To implement the recommended configuration state, run the following ESXi shell
command:

```text
vim-cmd proxysvc/remove_service "/mob" "httpsWithRedirect"
```

Note: You cannot disable the MOB while a host is in lockdown mode.

## 2.4 Do not use default self-signed certificates for ESXi communication (Scored)

Level: L1

Leverage VMware's SSL Certificate Automation Tool to install CA-signed SSL
certificates.  For more information on this tool, please
see http://kb.vmware.com/kb/2057340.

## 2.5 Ensure proper SNMP configuration (Not Scored)

Level: L1

To implement the recommended configuration state, run the following PowerCLI
command:

```text
# Update the host SNMP Configuration (single host connection required)
Get-VmHostSNMP | Set-VMHostSNMP -Enabled:$true -ReadOnlyCommunity '<secret>'
```

Notes:
 SNMP must be configured on each ESXi host
 SNMP settings can be configured using Host Profiles

## 2.6 Prevent unintended use of dvfilter network APIs (Scored)

Level: L1

Perform the following from the vSphere web client:
1. Select the host and click "Manage" -\> "Settings" -\> "System" -\> "Advanced System
Settings".
2. Enter Net.DVFilterBindIpAddress in the filter.
3. Verify Net.DVFilterBindIpAddress has an empty value.
4. If an appliance is being used, then make sure the value of this parameter is set to the
proper IP address.
5. Make sure the attribute is highlighted, then click the pencil icon.
6. Enter the proper IP address.
7. Click "OK".
To implement the recommended configuration state, run the following PowerCLI
command:

```text
# Set Net.DVFilterBindIpAddress to null on all hosts
Get-VMHost HOST1 | Foreach { Set-VMHostAdvancedConfiguration -VMHost $_ -Name Net.DVFilterBindIpAddress -Value "" }
```

## 2.7 Remove expired or revoked SSL certificates from the ESXi server (Not Scored)

Level: L1

Replace self-signed certificates with certificates from a trusted CA, either a commercial CA
or an organizational CA. Certificates can be replaced in a number of ways:
1. Replace a Default ESXi Certificate and Key from the ESXi Shell
2. Replace a Default ESXi Certificate and Key by Using the vifs Command
3. Replace a Default ESXi Certificate and Key Using HTTPS PUT
If you accidentally deleted the default self-signed certificate and key or you changed the
host name, you can generate a new self-signed certificate and key from the ESXi Shell.
See Generate New Self-Signed Certificates for ESXi.

## 3.1 Configure a centralized location to collect ESXi host core dumps (Scored)

Level: L1

To implement the recommended configuration state, run the following ESXi shell
command:

```text
# Configure remote Dump Collector Server
esxcli system coredump network set -v [VMK#] -i [DUMP_SERVER] -o [PORT]
# Enable remote Dump Collector
esxcli system coredump network set -e true
```

## 3.2 Configure persistent logging for all ESXi host (Scored)

Level: L1

Perform the following from the vSphere web client:
1. Select the host and go to "Manage" -\> "Settings" -\> "Advanced System Settings".
2. Enter Syslog.global.LogDir in the filter.
3. Set the Syslog.global.LogDir to the desired datastore path.
4. Make sure the attribute is highlighted, then click the pencil icon.
Alternatively, run the following PowerCLI command:

```text
# Set Syslog.global.logDir for each host
Get-VMHost | Foreach { Set-VMHostAdvancedConfiguration -VMHost $_ -Name
Syslog.global.logDir -Value "<NewLocation>" }
```

## 3.3 Configure remote logging for ESXi hosts (Scored)

Level: L1

Perform the following:
1. Install/Enable a syslog host (i.e vSphere Syslog Collector).
2. From the vSphere web client select the host.
3. Click "Manage" -\> "Settings" -\> "System" -\> "Advanced System Settings".
4. Enter Syslog.global.logHost in the filter.
5. Make sure Syslog.global.logHost is highlighted, then click the pencil icon.
6. Set the Syslog.global.logHost to the hostname or IP address of your syslog
server.
7. Click "OK".
To implement the recommended configuration state, run the following PowerCLI
command:

```text
# Set Syslog.global.logHost for each host
Get-VMHost | Foreach { Set-VMHostAdvancedConfiguration -VMHost $_ -Name
Syslog.global.logHost -Value "<NewLocation>" }
```

Note: When setting a remote log host it is also recommended to set the
"Syslog.global.logDirUnique" to true. You must configure the syslog settings for each host.
The host syslog parameters can also be configured using the vCLI or PowerCLI, or using an
API client.

## 4.1 Create a non-root user account for local admin access (Scored)

Level: L1

Local ESXi user accounts cannot be created using the vSphere web client, you must use the
vSphere client.
1. Connect directly to the ESXi host using the vSphere Client.
2. Login as root.
3. Select the "Local Users & Groups" tab
4. Add a local user, be sure to grant shell access to this user.
5. Select the "Permissions" tab.
6. Assign the "Administrator" role to the user.
7. Repeat this for each ESXi hosts.
Notes:
1. Even if you add your ESXi host to an Active Directory domain it is still recommended
to add at least one local user account to ensure admins can still login in the event the
host ever becomes isolated and unable to access Active Directory.
2. Adding local user accounts can be automated using Host Profiles.

## 4.2 Establish a password policy for password complexity (Scored)

Level: L1

Perform the following:
1. Login to the ESXi shell as a user with administrator privileges.
2. Open /etc./pam.d/passwd
3. Locate the following line:

```text
password requisite /lib/security/$ISA/pam_passwdqc.so retry=N
min=N0,N1,N2,N3,N4
```

4. Set N is less than or equal to 5
5. Set N0 to disabled
6. Set N1 to disabled
7. Set N2 to disabled
8. Set N3 to disabled
9. Set N4 to 14 or greater
This above requires all passwords to be 14 or more characters long and comprised of at
least one character from four distinct character sets. Additionally, a maximum of 5 login
attempts are permitted.

## 4.3 Use Active Directory for local user authentication (Scored)

Level: L1

From the vSphere Web Client:
1. Select the host and go to "Manage" -\> "Settings" -\> "System" -\> "Authentication
Services".
2. Click the "Join Domain" button.
3. Provide the domain name along with the user credentials for an AD user that has the
rights to join computers to the domain.
4. Click "OK".
To implement the recommended configuration state, run the following PowerCLI
command:

```text
# Join the ESXI Host to the Domain
Get-VMHost HOST1 | Get-VMHostAuthentication | Set-VMHostAuthentication -Domain
domain.local -User Administrator -Password Passw0rd -JoinDomain
```

Notes:
1. Host Profiles can be used to automate adding hosts to an AD domain.
2. Consider using the vSphere Authentication proxy to avoid transmitting AD
credentials over the network.
3. If the AD group "ESX Admins" (default) is created all users and groups that are
assigned as members to this group will have full administrative access to all ESXi
hosts the domain.

## 4.4 Verify Active Directory group membership for the "ESX Admins" group (Not Scored)

Level: L1

1. Verify the setting of the esxAdminsGroup attribute ("ESX Admins" by default).
2. Check the list of members for that Microsoft Active Directory group.
3. Remove any unauthorized users from that group.

## 5.1 Disable DCUI to prevent local administrative control (Scored)

Level: L2

Perform the following:
1. From the vSphere web client select the host.
2. Select "Manage" -\> "Settings" -\> "System" -\> "Security Profile".
3. Scroll down to "Services".
4. Click "Edit...".
5. Select "Direct Console UI".
6. Click "Stop".
7. Change the Startup Policy "Start and Stop Manually".
8. Click "OK".
Additionally, the following PowerCLI command will implement the recommended
configuration state:

```text
# Set DCUI to start manually rather than automatic for all hosts
Get-VMHost | Get-VMHostService | Where { $_.key -eq "DCUI" } | Set-VMHostService -
Policy Off
```

## 5.2 Disable ESXi Shell unless needed for diagnostics or troubleshooting (Scored)

Level: L1

Perform the following:
1. From the vSphere web client select the host.
2. Select "Manage" -\> "Settings" -\> "System" -\> "Security Profile".
3. Scroll down to "Services".
4. Click "Edit...".
5. Select "ESXi Shell".
6. Click "Stop".
7. Change the Startup Policy "Start and Stop Manually"
8. Click "OK".
Additionally, the following PowerCLI command will implement the recommended
configuration state:

```text
# Set ESXi Shell to start manually rather than automatic for all hosts
Get-VMHost | Get-VMHostService | Where { $_.key -eq "TSM" } | Set-VMHostService -
Policy Off
```

## 5.3 Disable SSH (Scored)

Level: L1

Perform the following:
1. From the vSphere web client select the host.
2. Select "Manage" -\> "Settings" -\> "System" -\> "Security Profile".
3. Scroll down to "Services".
4. Click "Edit...".
5. Select "SSH".
6. Click "Stop".
7. Change the Startup Policy "to Start and Stop Manually".
8. Click "OK".
Additionally, the following PowerCLI command will implement the recommended
configuration state:

```text
# Set SSH to start manually rather than automatic for all hosts
Get-VMHost | Get-VMHostService | Where { $_.key -eq "TSM-SSH" } | Set-VMHostService -
Policy Off
```

## 5.4 Limit CIM Access (Not Scored)

Level: L1

To implement the recommended configuration state, run the following PowerCLI
command:

```text
# Create a new host user account -Host Local connection required-
New-VMHostAccount -ID ServiceUser -Password <password> -UserAccount
```

## 5.5 Enable lockdown mode to restrict remote access (Scored)

Level: L1

From the vSphere web client:
1. Select the host
2. Select "Manage" -\> "Settings" -\> "System" -\> "Security Profile".
3. Scroll down to "Lockdown Mode".
4. Click "Edit...".
5. Select the "Enable Lockdown Mode" checkbox.
6. Click "OK".
To implement the recommended configuration state, run the following PowerCLI
command:

```text
# Enable lockdown mode for each host
Get-VMHost | Foreach { $_.EnterLockdownMode() }
```

## 5.6 Remove keys from SSH authorized_keys file (Scored)

Level: L2

To check for SSH keys added to the authorized_keys file:
1. Logon to the ESXi shell as root or an authorized admin user.
2. Verify the contents of the /etc/ssh/keys-root/authorized_keys file.
3. If the file is not empty remove any keys found in the file.

## 5.7 Set a timeout to automatically terminate idle ESXi Shell and SSH sessions (Scored)

Level: L1

From the vSphere web client:
1. Select the host.
2. Click "Manage" -\> "Settings" -\> "System" -\> "Advanced System Settings".
3. Type ESXiShellInteractiveTimeOut in the filter.
4. Click on the attribute to highlight it.
5. Click the pencil icon to edit.
6. Set the attribute to the desired value (300 or less).
7. Click "OK".
Note: A value of 0 disables the ESXi ShellInteractiveTimeOut.
Additionally, the following PowerCLI command will implement the recommended
configuration state:

```text
# Set Remove UserVars.ESXiShellInteractiveTimeOut to 300 on all hosts
Get-VMHost | Foreach { Set-VMHostAdvancedConfiguration -VMHost $_ -Name UserVars.ESXiShellInteractiveTimeOut -Value 300 }
```

## 5.8 Set a timeout for Shell Services (Scored)

Level: L1

From the vSphere web client:
1. Select the host and click "Manage" -\> "Settings" -\> "System" -\> "Advanced System
Settings".
2. Type ESXiShellTimeOut in the filter.
3. Click on the attribute to highlight it.
4. Click the pencil icon to edit.
5. Set the attribute to 3600 seconds (1 hour) or less.
6. Click "OK".
Note: A value of 0 disables the ESXi ShellTimeOut. It is recommended to set
the ESXiShellInteractiveTimeOut together with ESXiShellTimeOut.
To implement the recommended configuration state, run the following PowerCLI
command:

```text
# Set UserVars.ESXiShellTimeOut to 3660 on all hosts
Get-VMHost | Foreach { Set-VMHostAdvancedConfiguration -VMHost $_ -Name UserVars.ESXiShellTimeOut -Value 3600 }
```

## 5.9 Set DCUI.Access to allow trusted users to override lockdown mode (Not Scored)

Level: L1

From the vSphere web client:
1. Select the host.
2. Select "Manage" -\> "Settings" -\> "System" -\> "Advanced System Settings".
3. Type DCUI.Access in the filter.
4. Click on the attribute to highlight it.
5. Click the pencil icon to edit.
6. Set the DCUI.Access attribute to a comma-separated list of the users who are
allowed to override lockdown mode.
7. Click "OK"

## 5.10 Verify contents of exposed configuration files (Not Scored)

Level: L2

During a configuration backup, the serial number is backed up with the configuration. The
number is restored when you restore the configuration. The number is not preserved when
you run the Recovery CD (ESXi Embedded) or perform a repair operation (ESXi Installable).
You can back up and restore configuration information as follows.
1. Back up the configuration by using the vicfg-cfgbackup command.
2. Run the Recovery CD or repair operation
3. Restore the configuration by using the vicfg-cfgbackup command.
When you restore a configuration, you must make sure that all virtual machines on the host
are stopped.

## 6.1 Enable bidirectional CHAP authentication for iSCSI traffic. (Scored)

Level: L1

Perform the following:
1. From the vSphere Web Client, navigate to "Hosts".
2. Click on a host.
3. Click on "Manage" -\> "Storage" -\> "Storage Adapters".
4. Select the iSCSI adapter to configure OR click the green plus symbol to create a new
adapter.
5. Under Adapter Details, click the Properties tab and click "Edit" in the Authentication
panel.
6. Specify authentication method: "Use bidirectional CHAP".
7. Specify the outgoing CHAP name.
o Make sure that the name you specify matches the name configured on the
storage side.
 To set the CHAP name to the iSCSI adapter name, select Use initiator
name.
 To set the CHAP name to anything other than the iSCSI initiator name,
deselect Use initiator name and type a name in the Name text box.
8. Enter an outgoing CHAP secret to be used as part of authentication. Use the same
secret as your storage side secret.
9. Specify incoming CHAP credentials. Make sure your outgoing and incoming secrets
do not match.
10. Click OK.
11. Click the second to last symbol to rescan the iSCSI adapter.
To implement the recommended configuration state, run the following PowerCLI
command:

```text
# Set the Chap settings for the Iscsi Adapter
Get-VMHost | Get-VMHostHba | Where {$_.Type -eq "Iscsi"} | Set-VMHostHba # Use desired parameters here
```

## 6.2 Ensure uniqueness of CHAP authentication secrets (Not Scored)

Level: L1

Perform the following:
1. From the vSphere Web Client, navigate to "Hosts".
2. Click on a host.
3. Click on "Manage" -\> "Storage" -\> "Storage Adapters".
4. Select the iSCSI adapter to configure OR click the green plus symbol to create a new
adapter.
5. Under Adapter Details, click the Properties tab and click "Edit" in the Authentication
panel.
6. Specify authentication method.
1.
 None
 Use unidirectional CHAP if required by target
 Use unidirectional CHAP unless prohibited by target
 Use unidirectional CHAP
 Use bidirectional CHAP.
7. Specify the outgoing CHAP name.
o Make sure that the name you specify matches the name configured on the
storage side.
 To set the CHAP name to the iSCSI adapter name, select Use initiator
name.
 To set the CHAP name to anything other than the iSCSI initiator name,
deselect Use initiator name and type a name in the Name text box.
8. Enter an outgoing CHAP secret to be used as part of authentication. Use the same
secret as your storage side secret.
9. If configuring with bidirectional CHAP, specify incoming CHAP credentials.
o Make sure your outgoing and incoming secrets do not match.
10. Click OK.
11. Click the second to last symbol to rescan the iSCSI adapter.

## 6.3 Mask and zone SAN resources appropriately (Not Scored)

Level: L1

With ESXi hosts, use a single-initiator zoning or a single-initiator-single-target zoning. The
latter is a preferred zoning practice. Using the more restrictive zoning prevents problems
and misconfigurations that can occur on the SAN.
For detailed instructions and best zoning practices, contact storage array or switch
vendors. Zoning and masking capabilities for each SAN switch and disk array are vendor
specific.

## 6.4 Zero out VMDK files prior to deletion (Not Scored)

Level: L2

When deleting a VMDK file with sensitive data:
1. Shut down or stop the virtual machine.
2. Issue the CLI command 'vmkfstools -writezeroes' on that file prior to deleting it
from the datastore.

## 7.1 Ensure that the vSwitch Forged Transmits policy is set to reject (Scored)

Level: L1

1. In the vSphere Web Client, navigate to the host.
2. "Hosts and Clusters" -\> "vCenter" -\> host.
3. On the Manage tab, click Networking, and select Virtual switches.
4. Select a standard switch from the list and click the pencil icon to edit settings.
5. Select Security.
6. Set Forged transmits to "Reject".
7. Click "OK".
Additionally, the following ESXi shell command may be used:

```text
# esxcli network vswitch standard policy security set -v vSwitch2 -f false
```

## 7.2 Ensure that the vSwitch MAC Address Change policy is set to reject (Scored)

Level: L1

1. In the vSphere Web Client, navigate to the host.
2. "Hosts and Clusters" -\> "vCenter" -\> host.
3. On the Manage tab, click Networking, and select Virtual switches.
4. Select a standard switch from the list and click the pencil icon to edit settings.
5. Select Security.
6. Set MAC Address Changes to "Reject".
7. Click "OK".
Additionally, perform the following to implement the recommended configuration state
using the ESXi shell:

```text
# esxcli network vswitch standard policy security set -v vSwitch2 -m false
```

## 7.3 Ensure that the vSwitch Promiscuous Mode policy is set to reject (Scored)

Level: L1

1. In the vSphere Web Client, navigate to the host.
2. "Hosts and Clusters" -\> "vCenter" -\> host.
3. On the Manage tab, click Networking, and select Virtual switches.
4. Select a standard switch from the list and click the pencil icon to edit settings.
5. Select Security.
6. Set Promiscuous Mode to "Reject".
7. Click "OK".
Additionally, perform the following to implement the recommended configuration state via
the ESXi shell:

```text
# esxcli network vswitch standard policy security set -v vSwitch2 -p false
```

## 7.4 Ensure that port groups are not configured to the value of the native VLAN (Scored)

Level: L1

If the default value of 1 for the native VLAN is being used, the ESXi Server virtual switch
port groups should be configured with any value between 2 and 4094. Otherwise, ensure
that the port group is not configured to use whatever value is set for the native VLAN.
1. From the vSphere web client select the host.
2. On the Manage tab, click Networking, and select Virtual switches.
3. Select a standard switch from the list.
4. The topology diagram of the switch appears showing the various port groups
associated with that switch.
5. For each port group on the vSwitch, verify and record the VLAN IDs used.
6. If a VLAN ID change is needed click the name of the port group in the topology
diagram of the virtual switch.
7. Click the "Edit settings" pencil icon under the topology diagram title.
8. In the Properties section, name the port group in the Network Label text field.
9. Choose an existing VLAN ID drop-down menu or type in a new one.

## 7.5 Ensure that port groups are not configured to VLAN values reserved by upstream physical switches (Not Scored)

Level: L1

VLAN ID setting on all port groups should not be set to reserved values of the physical
switch.
1. From the vSphere web client select the host.
2. On the Manage tab, click Networking, and select Virtual switches.
3. Select a standard switch from the list.
4. The topology diagram of the switch appears showing the various port groups
associated with that switch.
5. For each port group on the vSwitch, verify and record the VLAN IDs used.
6. If a VLAN ID change is needed click the name of the port group in the topology
diagram of the virtual switch.
7. Click the "Edit settings" pencil icon under the topology diagram title.
8. In the Properties section, name the port group in the Network Label text field.
9. Choose an existing VLAN ID drop-down menu or type in a new one.

## 7.6 Ensure that port groups are not configured to VLAN 4095 except for Virtual Guest Tagging (VGT) (Scored)

Level: L1

VLAN ID setting on all port groups should not be set to 4095 unless VGT is required.
1. From the vSphere web client select the host.
2. On the Manage tab, click Networking, and select Virtual switches.
3. Select a standard switch from the list.
4. The topology diagram of the switch appears showing the various port groups
associated with that switch.
5. For each port group on the vSwitch, verify and record the VLAN IDs used.
6. If a VLAN ID change is needed click the name of the port group in the topology
diagram of the virtual switch.
7. Click the "Edit settings" pencil icon under the topology diagram title.
8. In the Properties section, name the port group in the Network Label text field.
9. Choose an existing VLAN ID drop-down menu or type in a new one.

## 8.1.1 Limit informational messages from the VM to the VMX file (Scored)

Level: L1

To implement the recommended configuration state, run the following PowerCLI
command:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "tools.setInfo.sizeLimit" -value 1048576
```

## 8.1.2 Limit sharing of console connections (Scored)

Level: L2

To implement the recommended configuration state, run the following PowerCLI
command:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "RemoteDisplay.maxConnections" -value 1
```

## 8.2.1 Disconnect unauthorized devices - Floppy Devices (Scored)

Level: L2

To implement the recommended configuration state, run the following PowerCLI
command:

```text
# Remove all Floppy drives attached to VMs
Get-VM | Get-FloppyDrive | Remove-FloppyDrive
```

## 8.2.2 Disconnect unauthorized devices - CD/DVD Devices (Scored)

Level: L2

To implement the recommended configuration state, run the following PowerCLI
command:

```text
# Remove all CD/DVD Drives attached to VMs
Get-VM | Get-CDDrive | Remove-CDDrive
```

## 8.2.3 Disconnect unauthorized devices - Parallel Devices (Scored)

Level: L2

To implement the recommended configuration state, run the following PowerCLI
command:

```text
# In this Example you will need to add the functions from this post: http://blogs.vmware.com/vipowershell/2012/05/working-with-vm-devices-in-powercli.html
# Remove all Parallel Ports attached to VMs
Get-VM | Get-ParallelPort | Remove-ParallelPort
```

## 8.2.4 Disconnect unauthorized devices - Serial Devices (Scored)

Level: L2

To implement the recommended configuration state, run the following PowerCLI
command:

```text
# In this Example you will need to add the functions from this post: http://blogs.vmware.com/vipowershell/2012/05/working-with-vm-devices-in-powercli.html
# Remove all Serial Ports attached to VMs
Get-VM | Get-SerialPort | Remove-SerialPort
```

## 8.2.5 Disconnect unauthorized devices - USB Devices (Scored)

Level: L2

To implement the recommended configuration state, run the following PowerCLI
command:

```text
# Remove all USB Devices attached to VMs
Get-VM | Get-USBDevice | Remove-USBDevice
```

## 8.2.6 Prevent unauthorized removal and modification of devices. (Scored)

Level: L1

To implement the recommended configuration state, run the following PowerCLI
command:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.device.edit.disable" -value $true
```

## 8.2.7 Prevent unauthorized connection of devices. (Scored)

Level: L1

To implement the recommended configuration state, run the following PowerCLI
command:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.device.connectable.disable" -value $true
```

## 8.3.1 Disable unnecessary or superfluous functions inside VMs (Not Scored)

Level: L1

Some of these steps include:
1. Disable unused services in the operating system. For example, if the system runs a
file server, make sure to turn off any Web services.
2. Disconnect unused physical devices, such as CD/DVD drives, floppy drives, and USB
adaptors. This is described in the Removing Unnecessary Hardware Devices section
in the ESXI Configuration Guide.
3. Turn off any screen savers. If using a Linux, BSD, or Solaris guest operating system,
do not run the X Window system unless it is necessary.

## 8.3.2 Minimize use of the VM console (Not Scored)

Level: L1

By default the vCenter roles "Virtual Machine Power User" and "Virtual Machine
Administrator" have the "Virtual Machine.Interaction.Console Interaction" privilege. Do not
allow unauthorized individuals to have these roles on a virtual machine or folder of virtual
machines.
1. From the vSphere Client, navigate to Administration\Roles section of vCenter.
2. Create a custom role and choose edit to enable only the minimum needed effective
privileges.
3. Next, select an object in the inventory.
4. Click the Permissions tab to view the user and role pair assignments for that object.
5. Remove any default "Admin" or "Power User" roles and assign the new custom role
as needed.

## 8.3.3 Use secure protocols for virtual serial port access (Not Scored)

Level: L1

Configuring Virtual Serial Port Communications with Secure Network Protocols:
 ssl - the equivalent of TCP+SSL
 tcp+ssl - SSL over TCP over IPv4 or IPv6
 tcp4+ssl - SSL over TCP over IPv4
 tcp6+ssl - SSL over TCP over IPv6
 telnet over TCP with SSL. The virtual machine and remote system can negotiate and
use SSL if the remote system supports the telnet authentication option. If not, the
connection uses unencrypted text (plain text)
 telnets - telnet over SSL over TCP. In this case, SSL negotiation begins immediately
and you cannot use the telnet authentication option.

## 8.3.4 Use templates to deploy VMs whenever possible (Not Scored)

Level: L1

Provide templates for VM creation that contain hardened, patched, and properly configured
OS deployments. If possible, pre-deploy applications in templates as well, although care
should be taken that the application doesn't depend upon VM-specific information to be
deployed. In vSphere, you can convert a template to a virtual machine and back again
quickly, which makes updating templates quite easy.

## 8.4.1 Control access to VMs through the dvfilter network APIs (Not Scored)

Level: L1

If a VM is supposed to be protected:
 Configure the following in its VMX file: ethernet0.filter1.name = dv-
filter1 where ethernet0 is the network adapter interface of the virtual machine
that is to be protected, filter1 is the number of the filter that is being used, and dv-
filter1 is the name of the particular data path kernel module that is protecting the
VM.
 Ensure that the name of the data path kernel is set correctly.
If a VM is not supposed to be protected:
 Remove the following from its VMX file: ethernet0.filter1.name = dv-
filter1 where ethernet0 is the network adapter interface of the virtual machine
that is to be protected, filter1 is the number of the filter that is being used, and dv-
filter1 is the name of the particular data path kernel module that is protecting the
VM.

## 8.4.2 Control VMsafe Agent Address (Not Scored)

Level: L1

If the VM is not being protected by a VMsafe CPU/memory product, then check virtual
machine configuration file and verify that vmsafe.agentAddress is not present.
If it is being protected by a VMsafe CPU/Memory product then make sure this is set to the
correct value

## 8.4.3 Control VMsafe Agent Port (Not Scored)

Level: L1

If the VM is not being protected by a VMsafe CPU/memory product, then check virtual
machine configuration file and verify that vmsafe.agentPort is not present.
If it is being protect by a VMsafe CPU/Memory product, make sure vmsafe.agentPort is set
to the correct value.

## 8.4.4 Control VMsafe Agent Configuration (Not Scored)

Level: L1

If the VM is not being protected by a VMsafe CPU/memory product, then check virtual
machine configuration file and set vmsafe.enable to FALSE.

## 8.4.5 Disable Autologon (Scored)

Level: L2

To implement the recommended configuration state, run the following PowerCLI
command:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.ghi.autologon.disable" -value
$true
```

## 8.4.6 Disable BIOS BBS (Scored)

Level: L2

To implement the recommended configuration state, run the following PowerCLI
command:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.bios.bbs.disable" -value $true
```

## 8.4.7 Disable Guest Host Interaction Protocol Handler (Scored)

Level: L2

To implement the recommended configuration state, run the following PowerCLI
command:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.ghi.protocolhandler.info.disable"
-value $true
```

## 8.4.8 Disable Unity Taskbar (Scored)

Level: L2

To implement the recommended configuration state, run the following PowerCLI
command:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.unity.taskbar.disable" -value
$true
```

## 8.4.9 Disable Unity Active (Scored)

Level: L2

To implement the recommended configuration state, run the following PowerCLI
command:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.unityActive.disable" -value $True
```

## 8.4.10 Disable Unity Window Contents (Scored)

Level: L2

To implement the recommended configuration state, run the following PowerCLI
command:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.unity.windowContents.disable" -
value $True
```

## 8.4.11 Disable Unity Push Update (Scored)

Level: L2

To implement the recommended configuration state, run the following PowerCLI
command:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.unity.push.update.disable" -value
$true
```

## 8.4.12 Disable Drag and Drop Version Get (Scored)

Level: L2

To implement the recommended configuration state, run the following PowerCLI
command:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.vmxDnDVersionGet.disable" -value
$true
```

## 8.4.13 Disable Drag and Drop Version Set (Scored)

Level: L2

To implement the recommended configuration state, run the following PowerCLI
command:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.guestDnDVersionSet.disable" -value
$true
```

## 8.4.14 Disable Shell Action (Scored)

Level: L2

To implement the recommended configuration state, run the following PowerCLI
command:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.ghi.host.shellAction.disable" -value
$true
```

## 8.4.15 Disable Request Disk Topology (Scored)

Level: L2

To implement the recommended configuration state, run the following PowerCLI
command:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.dispTopoRequest.disable" -value
$true
```

## 8.4.16 Disable Trash Folder State (Scored)

Level: L2

To implement the recommended configuration state, run the following PowerCLI
command:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.trashFolderState.disable" -value
$true
```

## 8.4.17 Disable Guest Host Interaction Tray Icon (Scored)

Level: L2

To implement the recommended configuration state, run the following PowerCLI
command:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.ghi.trayicon.disable" -value $true
```

## 8.4.18 Disable Unity (Scored)

Level: L2

To implement the recommended configuration state, run the following PowerCLI
command:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.unity.disable" -value $true
```

## 8.4.19 Disable Unity Interlock (Scored)

Level: L2

To implement the recommended configuration state, run the following PowerCLI
command:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.unityInterlockOperation.disable" -
value $true
```

## 8.4.20 Disable GetCreds (Scored)

Level: L2

To implement the recommended configuration state, run the following PowerCLI
command:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.getCreds.disable" -value $true
```

## 8.4.21 Disable Host Guest File System Server (Scored)

Level: L2

To implement the recommended configuration state, run the following PowerCLI
command:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.hgfsServerSet.disable" -value
$true
```

## 8.4.22 Disable Guest Host Interaction Launch Menu (Scored)

Level: L2

To implement the recommended configuration state, run the following PowerCLI
command:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.ghi.launchmenu.change" -value
$true
```

## 8.4.23 Disable memSchedFakeSampleStats (Scored)

Level: L2

To implement the recommended configuration state, run the following PowerCLI
command:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.memSchedFakeSampleStats.disable" -
value $true
```

## 8.4.24 Disable VM Console Copy operations (Scored)

Level: L1

To implement the recommended configuration state, run the following PowerCLI
command:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.copy.disable" -value $true
```

## 8.4.25 Disable VM Console Drag and Drop operations (Scored)

Level: L1

To implement the recommended configuration state, run the following PowerCLI
command:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.dnd.disable" -value $true
```

## 8.4.26 Disable VM Console GUI Options (Scored)

Level: L1

To implement the recommended configuration state, run the following PowerCLI
command:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.setGUIOptions.enable" -value
$false
```

## 8.4.27 Disable VM Console Paste operations (Scored)

Level: L1

To implement the recommended configuration state, run the following PowerCLI
command:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.paste.disable" -value $true
```

## 8.4.28 Control access to VM console via VNC protocol (Scored)

Level: L1

To implement the recommended configuration state, run the following PowerCLI
command:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "RemoteDisplay.vnc.enabled" -value $false
```

## 8.4.29 Disable all but VGA mode on virtual machines. (Not Scored)

Level: L2

Check that the virtual machine advanced setting of "svga.vgaonly" is set to TRUE.
To modify the advanced settings of a virtual machine using the vSphere Client:
1. Ensure that the virtual machine has been shutdown and is powered off.
2. Right-click on the virtual machine.
3. Click Edit Settings... to open the Virtual Machine Properties window.
4. Click the Options tab.
5. From the list on the left, click Advanced \> General.
6. On the Configuration Parameters frame on the right, click Configuration
Parameters....
7. Click Add Row.
8. On the new row, click under the Name column and specify the configuration option
name.
9. On the new row, click under the Value column and specify the configuration value.
10. Start the virtual machine for the settings take effect.
Additionally, the following PowerCLI command may be used:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "svga.vgaOnly" -value $true
```

## 8.5.1 Prevent virtual machines from taking over resources (Not Scored)

Level: L2

 Use shares or reservations to guarantee resources to critical VMs.
 Use limits to constrain resource consumption by virtual machines that have a
greater risk of being exploited or attacked, or that run applications that are known
to have the potential to greatly consume resources.

## 8.6.1 Avoid using nonpersistent disks (Scored)

Level: L2

To implement the recommended configuration state, run the following PowerCLI
command:

```text
#Alter the parameters for the following cmdlet to set the VM Disk Type:
Get-VM | Get-HardDisk | Set-HardDisk
```

## 8.6.2 Disable virtual disk shrinking (Scored)

Level: L1

To implement the recommended configuration state, run the following PowerCLI
command:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.diskShrink.disable" -value $true
```

## 8.6.3 Disable virtual disk wiping (Scored)

Level: L1

To implement the recommended configuration state, run the following PowerCLI
command:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.diskWiper.disable" -value $true
```

## 8.7.1 Disable VIX messages from the VM (Scored)

Level: L2

To implement the recommended configuration state, run the following PowerCLI
command:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.vixMessage.disable" -value $true
```

## 8.7.2 Limit number of VM log files (Scored)

Level: L1

To implement the recommended configuration state, run the following PowerCLI
command:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "log.keepOld" -value "10"
```

## 8.7.3 Do not send host information to guests (Scored)

Level: L2

To implement the recommended configuration state, run the following PowerCLI
command:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "tools.guestlib.enableHostInfo" -value $false
```

## 8.7.4 Limit VM log file size (Scored)

Level: L1

To implement the recommended configuration state, run the following PowerCLI
command:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "log.rotateSize" -value "1024000"
```
