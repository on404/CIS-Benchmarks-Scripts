# Remediation steps - CIS VMware ESXi 5.1 Benchmark v1.0.1 (archived)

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

## 1.4 Ensure that the Forged Transmits policy is set to reject (Scored)

Level: L1

1. Configure by using the vSphere Web Client to connect to the vCenter Server and as
administrator:
2. Go to Home \> Networking.
3. Select each VDS and edit each dvPortgroup connected to active VM's requiring
securing.
4. Edit Settings for each PortGroup under Security.
5. Set the Forged transmits value to "Reject"

## 1.5 Ensure that VDS Netflow traffic is only being sent to authorized collector IP Addresses (Not Scored)

Level: L1

1. From the Web or vSphere Clients.
2. Configure the Netflow destinations to be correct.
3. Edit the VDS properties.
4. In the Netflow tab, set the Collector Settings \> IP Address and Port.

## 1.6 Restrict port-level configuration overrides on vDS (Scored)

Level: L1

1. From the Web or vSphere Clients.
2. Verify that Port Mirror destination interfaces are correct.
3. Edit the VDS properties and in the Port Mirror tab.
4. Configure the Destination VLAN, Port or Uplink ID's.

## 2.1 Configure NTP time synchronization (Scored)

Level: L1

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

To implement the recommended configuration state, run the following ESXi shell
command:

```text
# /etc/init.d/[SERVICE] STOP
```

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
certificates.  Fore more information on this tool, please
see http://kb.vmware.com/kb/2041600.

## 2.5 Enable SSL for Network File copy (NFC) (Scored)

Level: L2

Perform the following:
1. From the vSphere client select "Administration -\> vCenter Server Settings -\>
Advanced Settings"
2. Check if the config.nfc.useSSL key exists
3. If the key does not exist, add it to the list of keys
4. Set the value of the key to true

## 2.6 Ensure proper SNMP configuration (Scored)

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

## 2.7 Prevent unintended use of dvfilter network APIs (Scored)

Level: L1

To implement the recommended configuration state, run the following PowerCLI
command:

```text
# Set Net.DVFilterBindIpAddress to null on all hosts
Get-VMHost HOST1 | Foreach { Set-VMHostAdvancedConfiguration -VMHost $_ -Name Net.DVFilterBindIpAddress -Value "" }
```

## 2.8 When adding ESXi hosts to Active Directory use the vSphere Authentication Proxy to protect passwords (Scored)

Level: L1

To implement the recommended configuration state, perform the following:
1. From the vSphere web client, navigate to "Host Profiles"
2. Select the host profile.
3. Select "Manage" -\> "Edit Host profile".
4. Expand "Security and Services" -\> "Security Settings" -\> "Authentication
Configuration".
5. Select "Active Directory configuration".
6. Set the "Join Domain Method" to "Use vSphere Authentication Proxy to add the host
do domain".
7. Provide the IP address of the authentication proxy.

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

## 3.2 Configure Host Profiles to monitor and alert on configuration changes (Scored)

Level: L1

Perform the following:
1. Configure a reference ESXi host with the desired configuration and use the host to
create a Host Profile.
2. Attach the host profile to other hosts with identical hardware configurations.
3. Monitor hosts compliance to the host profile from the vSphere Client.

## 3.3 Configure persistent logging for all ESXi host (Scored)

Level: L1

Perform the following:
1. Logon to the ESXi shell.
2. Run "ls -al /" to verify/scratch is not linked to/tmp/scratch.
3. If/scratch is linked to/tmp/scratch change it to a persistent datastore.
4. Identify the datastore path where you want to place scratch.
5. Login to the vSphere web client.
6. Navigating to the host.
7. Select "Manage" -\> "Advanced System Settings".
8. EnterSyslog.global.LogDir in the filter.
9. Set theSyslog.global.LogDirto the desired datastore path.
Alternatively, run the following PowerCLI command:

```text
# Set Syslog.global.logDir for each host
Get-VMHost | Foreach { Set-VMHostAdvancedConfiguration -VMHost $_ -Name
Syslog.global.logDir -Value "<NewLocation>" }
```

Note: the Syslog.global.LogDir must be set for each host. The host syslog parameters can
also be configured using the vCLI or PowerCLI, or using an API client.

## 3.4 Configure remote logging for ESXi hosts (Scored)

Level: L1

Perform the following:
1. Install/Enable a syslog host (i.e vSphere Syslog Collector).
2. From the vSphere web client select the host and click "Manage" -\> "Advanced Sytem
Settings"
3. Enter Syslog.global.logHost in the filter.
4. Set the Syslog.global.logHost to the hostname of your syslog server.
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

## 4.2 Ensure the vpxuser account's password is automatically changed every 10 or fewer days (Scored)

Level: L1

To implement the recommended configuration state, run the following PowerCLI
command:

```text
# Set the vCenter Password Expiration Value to 10
Get-AdvancedSetting -Entity $defaultVIServer -Name
"VirtualCenter.VimPasswordExpirationInDays" | Set-AdvancedSetting -Value 10
```

## 4.3 Establish a password policy for password complexity (Scored)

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

## 4.4 Use Active Directory for local user authentication (Scored)

Level: L1

From the vSphere Web Client:
1. Select the host and go to "Manage" -\> "Authentication Services" and click the "Join
Domain" button.
2. Provide the domain name along with the user credentials for an AD user that has the
rights to join computers to the domain.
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

## 4.5 Verify Active Directory group membership for the "ESX Admins" group (Not Scored)

Level: L1

1. Verify the setting of the esxAdminsGroup attribute ("ESX Admins" by default).
2. Check the list of members for that Microsoft Active Directory group.
3. Remove any unauthorized users from that group.

## 5.1 Disable DCUI to prevent local administrative control (Scored)

Level: L2

Perform the following:
1. From the vSphere web client select the host.
2. Select "Manage" -\> "Security Profile".
3. Scroll down to "Services".
4. Click "Edit...".
5. Select "Direct Console UI".
6. Click "Stop".
7. Change the Startup Policy "Start and Stop Manually".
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
2. Select "Manage" -\> "Security Profile".
3. Scroll down to "Services".
4. Click "Edit...".
5. Select "ESXi Shell".
6. Click "Stop".
7. Change the Startup Policy "Start and Stop Manually"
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
2. Select "Manage" -\> "Security Profile".
3. Scroll down to "Services".
4. Click "Edit...".
5. Select "SSH".
6. Click "Stop".
7. Change the Startup Policy "to Start and Stop Manually".
Additionally, the following PowerCLI command will implement the recommended
configuration state:

```text
# Set SSH to start manually rather than automatic for all hosts
Get-VMHost | Get-VMHostService | Where { $_.key -eq "TSM-SSH" } | Set-VMHostService -
Policy Off
```

## 5.4 Enable lockdown mode to restrict remote access (Scored)

Level: L1

From the vSphere web client:
1. Select the host
2. Select "Manage" -\> "Security Profile".
3. Scroll down to "Lockdown Mode".
4. Click "Edit...".
5. Select the "Enable Lockdown Mode" checkbox.
To implement the recommended configuration state, run the following PowerCLI
command:

```text
# Enable lockdown mode for each host
Get-VMHost | Foreach { $_.EnterLockdownMode() }
```

## 5.5 Remove keys from SSH authorized_keys file (Scored)

Level: L1

To check for SSH keys added to the authorized_keys file:
1. Logon to the ESXi shell as root or an authorized admin user.
2. Verify the contents of the /etc/ssh/keys-root/authorized_keys file.
3. If the file is not empty remove any keys found in the file.

## 5.6 Set a timeout to automatically terminate idle ESXi Shell and SSH sessions (Scored)

Level: L1

From the vSphere web client:
1. Select the host.
2. Click "Manage" -\> "Advanced System Settings".
3. Type ESXiShellInteractiveTimeOut in the filter.
4. Set the attribute to the desired value.
Note: A value of 0 disables the ESXi ShellInteractiveTimeOut.
Additionally, the following PowerCLI command will implement the recommended
configuration state:

```text
# Set Remove UserVars.ESXiShellInteractiveTimeOut to 300 on all hosts
Get-VMHost | Foreach { Set-VMHostAdvancedConfiguration -VMHost $_ -Name UserVars.ESXiShellInteractiveTimeOut -Value 300 }
```

## 5.7 Set a timeout for Shell Services (Scored)

Level: L2

From the vSphere web client:
1. Select the host and click "Manage" -\> "Advanced System Settings".
2. Type ESXiShellTimeOut in the filter.
3. Set the attribute to 3600 seconds (1 hour) or less.
Note: A value of 0 disables the ESXi ShellTimeOut. It is recommended to set
the ESXiShellInteractiveTimeOut together with ESXiShellTimeOut.
To implement the recommended configuration state, run the following PowerCLI
command:

```text
# Set UserVars.ESXiShellTimeOut to 3660 on all hosts
Get-VMHost | Foreach { Set-VMHostAdvancedConfiguration -VMHost $_ -Name UserVars.ESXiShellTimeOut -Value 3600 }
```

## 5.8 Set DCUI.Access to allow trusted users to override lockdown mode (Not Scored)

Level: L1

To implement the recommended configuration state, run the following ESXi shell
command:

```text
vim-cmd hostsvc/advopt/update DCUI.Access string [USERS]
```

## 6.1 Enable bidirectional CHAP authentication for iSCSI traffic (Scored)

Level: L1

To implement the recommended configuration state, run the following PowerCLI
command:

```text
# Set the Chap settings for the Iscsi Adapter
Get-VMHost | Get-VMHostHba | Where {$_.Type -eq "Iscsi"} | Set-VMHostHba # Use desired parameters here
```

## 6.2 Ensure uniqueness of CHAP authentication secrets (Scored)

Level: L1

To implement the recommended configuration state, run the following PowerCLI
command:

```text
# Set the Chap settings for the Iscsi Adapter
Get-VMHost | Get-VMHostHba | Where {$_.Type -eq "Iscsi"} | Set-VMHostHba # Use desired parameters here
```

## 7.1.1 Disable VDS network healthcheck if not used (Scored)

Level: L1

1. Using the vSphere Web Client.
2. Select each VDS.
3. Go to Manage \> Settings \> Health check".
4. Disable the VLAN and MTU Check and Teaming and Failover Check settings.

## 7.1.2 Ensure that the MAC Address Change policy is set to reject (Scored)

Level: L1

1. Configure by using the vSphere Client to connect to the vCenter Server and logging
in as an administrator.
2. Go to "Home \> Inventory \> Networking".
3. Select each dvPortgroup connected to active VMs requiring securing.
4. Go to tab "Summary \> Edit Settings \> Policies \> Security".
5. Set "Mac Address Changes" = "Reject"

## 7.1.3 Ensure that the Promiscuous Mode policy is set to reject (Scored)

Level: L1

1. Verify by using the vSphere Client to connect to the vCenter Server and logging in as
an administrator.
2. Go to "Home \> Inventory \> Networking".
3. Select each dvPortgroup connected to active VMs requiring securing.
4. Go to tab "Summary \> Edit Settings \> Policies \> Security".
5. Configure "Promiscuous Mode" = "Reject"

## 7.1.4 Ensure that there are no unused ports on a distributed virtual port group (Scored)

Level: L1

1. Connect to the vCenter Server with vSphere Client ( Home \> Inventory \>
Networking view, find all dvSwitches) or the Web Client (Networking \> vDS name \>
dvPortgroup name \> Manage \> Edit Settings \> General)
2. Configure the number of ports available to be only the amount required for
legitimate virtual machine connections to that dvPortgroup.

## 7.1.5 Ensure that VDS Port Mirror traffic is only being sent to authorized collector ports or VLANs (Not Scored)

Level: L1

1. From the Web or vSphere Clients.
2. Configure the Port Mirror destination interfaces to be correct.
3. Edit the VDS properties.
4. In the Port Mirror tab, configure the Destination VLAN, Port, and Uplink ID's.

## 7.1.6 Verify that the autoexpand option for VDS dvPortgroups is disabled (Scored)

Level: L1

1. Connect to the vCenter Server using the Web Client.
2. Open the settings for Networking \> (vDS name) \> (dvPortgroup name) \> Manage \>
Edit Settings \> General
3. Configure "Port allocation" to "Fixed".
4. Configure the "Number of Ports" to the exact amount required for legitimate virtual
machine connections to that dvPortgroup.

## 7.2.1 Ensure that port groups are not configured to the value of the native VLAN (Scored)

Level: L1

If the default value of 1 for the native VLAN is being used, the ESXi Server virtual switch
port groups should be configured with any value between 2 and 4094. Otherwise, ensure
that the port group is not configured to use whatever value is set for the native VLAN.

## 7.2.2 Ensure that port groups are not configured to VLAN 4095 except for Virtual Guest Tagging (VGT) (Scored)

Level: L1

VLAN ID setting on all port groups should not be set to 4095 unless VGT is required.

## 7.2.3 Ensure that port groups are not configured to VLAN values reserved by upstream physical switches (Not Scored)

Level: L1

VLAN ID setting on all port groups should not be set to reserved values of the physical
switch.
Additionally, the following PowerCLI command may be used:

```text
# List all vSwitches, their Portgroups and VLAN Ids
Get-VirtualPortGroup -Standard | Select virtualSwitch, Name, VlanID
```

## 7.3.1 Ensure that the vSwitch Forged Transmits policy is set to reject (Scored)

Level: L1

Verify by using the vSphere Client to connect to the vCenter Server and as administrator:
1. Go to "Home \> Inventory \> Hosts and clusters".
2. Select each ESXi host with active virtual switches connected to active VM's requiring
securing.
3. Go to tab "Configuration \> Network \> vSwitch(?) \> Properties \> Ports \> vSwitch \>
Default Policies \> Security"
4. Set "Forged Transmits" to "Reject"
Additionally, the following ESXi shell command may be used:

```text
# esxcli network vswitch standard policy security set -v vSwitch2 -f false
```

## 7.3.2 Ensure that the vSwitch MAC Address Change policy is set to reject (Scored)

Level: L1

Using the vSphere Client, connect to the vCenter Server and as administrator:
1. Go to "Home \> Inventory \> Hosts and clusters".
2. Select each ESXi host with active virtual switches connected to active VM's requiring
securing.
3. Go to tab "Configuration \> Network \> vSwitch(?) \> Properties \> Ports \> vSwitch \>
Default Policies \> Security"
4. Set "Mac Address Changes" to "Reject".
Additionally, perform the following to implement the recommended configuration state
using the ESXi shell:

```text
# esxcli network vswitch standard policy security set -v vSwitch2 -m false
```

## 7.3.3 Ensure that the vSwitch Promiscuous Mode policy is set to reject (Scored)

Level: L1

Using the vSphere Client, connect to the vCenter Server and as administrator:
1. Go to "Home \> Inventory \> Hosts and clusters".
2. Select each ESXi host with active virtual switches connected to active VM's requiring
securing.
3. Go to tab "Configuration \> Network \> vSwitch name \> Properties \> Ports \> vSwitch \>
Default Policies \> Security"
4. Set "Promiscuous Mode" = "Reject"
Additionally, perform the following to implement the recommended configuration state via
the ESXi shell:

```text
# esxcli network vswitch standard policy security set -v vSwitch2 -p false
```

## 8.1.1 Disable VM communication through VMCI (Scored)

Level: L1

To implement the recommended configuration state, run the following PowerCLI
command:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "vmci0.unrestricted" -value $false
```

## 8.1.2 Limit informational messages from the VM to the VMX file (Scored)

Level: L1

To implement the recommended configuration state, run the following PowerCLI
command:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "tools.setInfo.sizeLimit" -value 1048576
```

## 8.1.3 Limit sharing of console connections (Scored)

Level: L1

To implement the recommended configuration state, run the following PowerCLI
command:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "RemoteDisplay.maxConnections" -value 1
```

## 8.2.1 Disconnect unauthorized devices - Floppy Devices (Scored)

Level: L1

To implement the recommended configuration state, run the following PowerCLI
command:

```text
# Remove all Floppy drives attached to VMs
Get-VM | Get-FloppyDrive | Remove-FloppyDrive
```

## 8.2.2 Disconnect unauthorized devices - CD/DVD Devices (Scored)

Level: L1

To implement the recommended configuration state, run the following PowerCLI
command:

```text
# Remove all CD/DVD Drives attached to VMs
Get-VM | Get-CDDrive | Remove-CDDrive
```

## 8.2.3 Disconnect unauthorized devices - Parallel Devices (Scored)

Level: L1

To implement the recommended configuration state, run the following PowerCLI
command:

```text
# In this Example you will need to add the functions from this post: http://blogs.vmware.com/vipowershell/2012/05/working-with-vm-devices-in-powercli.html
# Remove all Parallel Ports attached to VMs
Get-VM | Get-ParallelPort | Remove-ParallelPort
```

## 8.2.4 Disconnect unauthorized devices - Serial Devices (Scored)

Level: L1

To implement the recommended configuration state, run the following PowerCLI
command:

```text
# In this Example you will need to add the functions from this post: http://blogs.vmware.com/vipowershell/2012/05/working-with-vm-devices-in-powercli.html
# Remove all Serial Ports attached to VMs
Get-VM | Get-SerialPort | Remove-SerialPort
```

## 8.2.5 Disconnect unauthorized devices - USB Devices (Scored)

Level: L1

To implement the recommended configuration state, run the following PowerCLI
command:

```text
# Remove all USB Devices attached to VMs
Get-VM | Get-USBDevice | Remove-USBDevice
```

## 8.2.6 Prevent unauthorized removal, connection, and modification of devices (Scored)

Level: L1

To implement the recommended configuration state, run the following PowerCLI
command:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.device.edit.disable" -value $true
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

## 8.4.24 Disable VM Monitor Control (Scored)

Level: L2

To implement the recommended configuration state, run the following PowerCLI
command:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.monitor.control.disable" -value $true
```

## 8.4.25 Disable VM Console Copy operations (Scored)

Level: L1

To implement the recommended configuration state, run the following PowerCLI
command:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.copy.disable" -value $true
```

## 8.4.26 Disable VM Console Drag and Drop operations (Scored)

Level: L1

To implement the recommended configuration state, run the following PowerCLI
command:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.dnd.disable" -value $true
```

## 8.4.27 Disable VM Console and Paste GUI Options (Scored)

Level: L1

To implement the recommended configuration state, run the following PowerCLI
command:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.setGUIOptions.enable" -value
$false
```

## 8.4.28 Disable VM Console Paste operations (Scored)

Level: L1

To implement the recommended configuration state, run the following PowerCLI
command:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.paste.disable" -value $true
```

## 8.5.1 Prevent virtual machines from taking over resources (Not Scored)

Level: L2

 Use shares or reservations to guarantee resources to critical VMs.
 Use limits to constrain resource consumption by virtual machines that have a
greater risk of being exploited or attacked, or that run applications that are known
to have the potential to greatly consume resources.

## 8.6.1 Avoid using nonpersistent disks (Scored)

Level: L1

To implement the recommended configuration state, run the following PowerCLI
command:

```text
#Alter the parameters for the following cmdlet to set the VM Disk Type:
Get-VM | Get-HardDisk | Set-HardDisk
```

## 8.6.2 Disable virtual disk shrinking (Scored)

Level: L2

To implement the recommended configuration state, run the following PowerCLI
command:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.diskShrink.disable" -value $true
```

## 8.7.1 Disable VMware Tools auto install (Scored)

Level: L1

To implement the recommended configuration state, run the following PowerCLI
command:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.autoInstall.disable" -value $true
```

## 8.7.2 Disable VIX messages from the VM (Scored)

Level: L1

To implement the recommended configuration state, run the following PowerCLI
command:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.vixMessage.disable" -value $true
```

## 8.7.3 Do not send host information to guests (Scored)

Level: L1

To implement the recommended configuration state, run the following PowerCLI
command:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "tools.guestlib.enableHostInfo" -value $false
```

## 8.7.4 Limit number of VM log files (Scored)

Level: L1

To implement the recommended configuration state, run the following PowerCLI
command:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "log.keepOld" -value "10"
```

## 8.7.5 Limit VM log file size (Scored)

Level: L1

To implement the recommended configuration state, run the following PowerCLI
command:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "log.rotateSize" -value "100000"
```
