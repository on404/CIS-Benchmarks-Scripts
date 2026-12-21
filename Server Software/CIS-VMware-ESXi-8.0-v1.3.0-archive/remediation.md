# Remediation steps - CIS VMware ESXi 8.0 Benchmark v1.3.0 (archived)

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 Host hardware must have auditable, authentic, and up to date system & device firmware (Manual)

Level: L1

## 1.2 Host hardware must enable UEFI Secure Boot (Manual)

Level: L1

## 1.3 Host hardware must enable Intel TXT, if available (Manual)

Level: L1

## 1.4 Host hardware must enable and configure a TPM 2.0 (Manual)

Level: L1

## 1.5 Host integrated hardware management controller must be secure (Manual)

Level: L1

## 1.6 Host integrated hardware management controller must enable time synchronization (Manual)

Level: L1

## 1.7 Host integrated hardware management controller must enable remote logging of events (Manual)

Level: L1

## 1.8 Host integrated hardware management controller must secure authentication (Manual)

Level: L2

## 1.9 Host hardware must enable AMD SEV-ES, if available (Manual)

Level: L2

## 1.10 Host hardware must enable Intel SGX, if available (Manual)

Level: L2

## 1.11 Host hardware must secure unused external hardware ports (Manual)

Level: L2

## 1.12 Host integrated hardware management controller must deactivate internal networking (Manual)

Level: L2

## 2.1 Host must run software that has not reached End of General Support status (Manual)

Level: L1

## 2.2 Host must have all software updates installed (Manual)

Level: L1

Use VMware Lifecycle Manager to update and upgrade hosts when ESXi is managed
through VMware vCenter. For standalone hosts use esxcli or API-driven methods for
applying updates.
Employ a process to keep ESXi hosts up to date with patches in accordance with
industry standards and internal guidelines. Leverage the VMware Lifecycle Manager to
test and apply patches as they become available.

## 2.3 Host must enable Secure Boot enforcement (Manual)

Level: L1

## 2.4 Host image profile acceptance level must be PartnerSupported or higher (Automated)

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

## 2.5 Host must only run binaries delivered via signed VIB (Manual)

Level: L1

## 2.6 Host must have reliable time synchronization sources (Automated)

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

## 2.7 Host must have time synchronization services enabled and running (Manual)

Level: L1

## 2.8 Host must require TPM-based configuration encryption (Manual)

Level: L1

## 2.9 Host must not suppress warnings about unmitigated hyperthreading vulnerabilities (Manual)

Level: L1

## 2.10 Host must restrict inter-VM transparent page sharing (Automated)

Level: L1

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

## 2.11 Host must use sufficient entropy for cryptographic operations (Manual)

Level: L1

## 2.12 Host must enable volatile key destruction (Manual)

Level: L2

## 3.1 Host should deactivate SSH (Automated)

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

## 3.2 Host must deactivate the ESXi shell (Automated)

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

## 3.3 Host must deactivate the ESXi Managed Object Browser (MOB) (Automated)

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

## 3.4 Host must deactivate SLP (Manual)

Level: L1

## 3.5 Host must deactivate CIM (Manual)

Level: L1

## 3.6 Host should deactivate SNMP (Manual)

Level: L1

## 3.7 Host must automatically terminate idle DCUI sessions (Automated)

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

## 3.8 Host must automatically terminate idle shells (Automated)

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

## 3.9 Host must automatically deactivate shell services (Automated)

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

## 3.10 Host must not suppress warnings that the shell is enabled (Manual)

Level: L1

## 3.11 Host must enforce password complexity (Manual)

Level: L1

To set the password complexity requirements, perform the following PowerCLI
command:

```text
Get-VMHOST | Get-AdvancedSetting -Name “Security.PasswordQualityControl" | Set-AdvancedSetting -Value "retry=3 min=disabled,disabled,disabled,disabled,15"
```

The above requires all passwords to be 15 or more characters long and comprised of at
least one character from four distinct character sets.

## 3.12 Host must lock an account after a specified number of failed login attempts (Automated)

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

## 3.13 Host must unlock accounts after a specified timeout period (Automated)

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

## 3.14 Host must configure the password history setting to restrict the reuse of passwords (Manual)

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

## 3.15 Host must be configured with an appropriate maximum password age (Manual)

Level: L1

## 3.16 Host must configure a session timeout for the API (Manual)

Level: L1

## 3.17 Host must automatically terminate idle host client sessions (Manual)

Level: L1

## 3.18 Host must have an accurate DCUI.Access list (Manual)

Level: L1

To set a trusted users list for DCUI, perform the following from the vSphere web client:
1. From the vSphere Web Client, select the host.
2. Click Configure then expand System.
3. Select Advanced System Settings then click Edit.
4. Enter DCUI.Access in the filter.
5. Set the DCUI.Access attribute is set to a comma-separated list of the users who
are allowed to override lockdown mode.

## 3.19 Host must have an accurate Exception Users list (Manual)

Level: L1

To correct the membership of the Exception Users list, perform the following in the
vSphere Web Client:
1. Select the host.
2. Click on Configure then expand System and select Security Profile.
3. Select Edit next to Lockdown Mode.
4. Click on Exception Users.
5. Add or delete users as appropriate.
6. Click OK.

## 3.20 Host must enable lockdown mode (Automated)

Level: L1

To enable lockdown mode, perform the following from the vSphere web client:
1. From the vSphere Web Client, select the host.
2. Select Configure then expand System and select Security Profile.
3. Across from Lockdown Mode click on Edit.
4. Click the radio button for Normal or 'Strict'.
5. Click OK.
Alternately, run the following PowerCLI command:

```text
# Enable lockdown mode for each host
Get-VMHost | Foreach { $_.EnterLockdownMode() }
```

## 3.21 Host should enable strict lockdown mode (Automated)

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

## 3.22 Host must deny shell access for the dcui account (Manual)

Level: L1

## 3.23 Host must deny shell access for the vpxuser account (Manual)

Level: L2

## 3.24 Host must display a login banner for the DCUI and Host Client (Manual)

Level: L1

## 3.25 Host must display a login banner for SSH connections (Manual)

Level: L1

## 3.26 Host must enable the highest version of TLS supported (Manual)

Level: L1

## 4.1 Host must configure a persistent log location for all locally stored system logs (Manual)

Level: L1

To configure persistent logging properly, perform the following from the vSphere web
client:
1. Select the host
2. Click Configure then expand System then select Advanced System Settings.
3. Select Edit then enter Syslog.global.LogDir in the filter.
4. Set Syslog.global.logDir to a persistent location specified as
[datastorename] path_to_file where the path is relative to the datastore. For
example, [datastore1] /systemlogs.
5. Click OK.
Alternatively, run the following PowerCLI command:

```text
# Set Syslog.global.logDir for each host
Get-VMHost | Foreach { Set-AdvancedConfiguration -VMHost $_ -Name Syslog.global.logDir -Value "<NewLocation>" }
```

## 4.2 Host must transmit system logs to a remote log collector (Automated)

Level: L1

To configure remote logging properly, perform the following from the vSphere web
client:
1. Select the host
2. Click Configure then expand System then select Advanced System Settings.
3. Select Edit then enter Syslog.global.logHost in the filter.
4. Set the Syslog.global.logHost to the hostname or IP address of the central
log server.
5. Click OK.
Alternately, run the following PowerCLI command:

```text
# Set Syslog.global.logHost for each host
Get-VMHost | Foreach { Set-AdvancedSetting -VMHost $_ -Name Syslog.global.logHost -Value "<NewLocation>" }
```

Note: When setting a remote log host, it is also recommended to set the
"Syslog.global.logDirUnique" to true. You must configure the syslog settings for each
host.

## 4.3 Host must log sufficient information for events (Manual)

Level: L1

## 4.4 Host must set the logging informational level to info (Manual)

Level: L1

## 4.5 Host must deactivate log filtering (Manual)

Level: L1

## 4.6 Host must enable audit record logging (Manual)

Level: L1

## 4.7 Host must configure a persistent log location for all locally stored audit records (Manual)

Level: L1

## 4.8 Host must store one week of audit records (Manual)

Level: L1

## 4.9 Host must transmit audit records to a remote log collector (Manual)

Level: L1

## 4.10 Host must verify certificates for TLS remote logging endpoints (Manual)

Level: L1

## 4.11 Host must use strict x509 verification for TLS-enabled remote logging endpoints (Manual)

Level: L1

## 5.1 Host firewall must only allow traffic from authorized networks (Manual)

Level: L1

To properly restrict access to services running on an ESXi host, perform the following
from the vSphere web client:
1. Select a host
2. Click Configure then expand System then select Firewall.
3. Click Edit to view services which are enabled (indicated by a check).
4. For each enabled service, (e.g., ssh, vSphere Web Access, http client) provide a
list of allowed IP addresses.
5. Click OK.

## 5.2 Host must block network traffic by default (Manual)

Level: L1

## 5.3 Host must restrict use of the dvFilter network API (Manual)

Level: L1

To remove the configuration for the dvfilter network API, perform the following from the
vSphere web client:
1. From the vSphere web client, select the host and click Configure then expand
System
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

## 5.4 Host must filter Bridge Protocol Data Unit (BPDU) packets (Manual)

Level: L1

## 5.5 Host should deactivate virtual hardware management network interfaces (Manual)

Level: L2

## 5.6 Host should reject forged transmits on standard virtual switches and port groups (Automated)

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

## 5.7 Host should reject MAC address changes on standard virtual switches and port groups (Automated)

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

## 5.8 Host should reject promiscuous mode requests on standard virtual switches and port groups (Automated)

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

## 5.9 Host must restrict access to a default or native VLAN on standard virtual switches (Automated)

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

## 5.10 Host must restrict the use of Virtual Guest Tagging (VGT) on standard virtual switches (Automated)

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

## 5.11 Host must isolate management communications (Manual)

Level: L1

## 6.1.1 Host CIM services, if enabled, must limit access (Manual)

Level: L1

To limit CIM access, perform the following:
1. Create a limited-privileged service account for CIM and other third-party
applications.
2. This account should access the system via vCenter.
3. Give the account the CIM Interaction privilege only. This will enable the
account to obtain a CIM ticket, which can then be used to perform both read and
write CIM operations on the target host. If an account must connect to the host
directly, this account must be granted the full "Administrator" role on the host.
This is not recommended unless required by the monitoring software being used.
Alternately, run the following PowerCLI command:

```text
# Create a new host user account -Host Local connection required-
New-VMHostAccount -ID ServiceUser -Password <password> -UserAccount
```

## 6.2.1 Host must isolate storage communications (Manual)

Level: L1

The remediation procedures to properly segregate SAN activity are SAN vendor or
product-specific.
In general, with ESXi hosts, use a single-initiator zoning or a single-initiator-single-target
zoning. The latter is a preferred zoning practice. Using the more restrictive zoning
prevents problems and misconfigurations that can occur on the SAN.

## 6.2.2 Host must ensure all datastores have unique names (Manual)

Level: L1

## 6.3.1 Host iSCSI client, if enabled, must employ bidirectional/mutual CHAP authentication (Automated)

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

## 6.3.2 Host iSCSI client, if enabled, must employ unique CHAP authentication secrets (Manual)

Level: L1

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

## 6.4.1 Host SNMP services, if enabled, must limit access (Manual)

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

## 6.5.1 Host SSH daemon, if enabled, must use FIPS 140- 2/140-3 validated ciphers (Manual)

Level: L1

## 6.5.2 Host SSH daemon, if enabled, must use FIPS 140- 2/140-3 validated cryptographic modules (Manual)

Level: L1

## 6.5.3 Host SSH daemon, if enabled, must not allow use of gateway ports (Manual)

Level: L1

## 6.5.4 Host SSH daemon, if enabled, must not allow host- based authentication (Manual)

Level: L1

## 6.5.5 Host SSH daemon, if enabled, must set a timeout count on idle sessions (Manual)

Level: L1

## 6.5.6 Host SSH daemon, if enabled, must set a timeout interval on idle sessions (Manual)

Level: L1

## 6.5.7 Host SSH daemon, if enabled, must display the system login banner before granting access (Manual)

Level: L1

## 6.5.8 Host SSH daemon, if enabled, must ignore .rhosts files (Manual)

Level: L1

## 6.5.9 Host SSH daemon, if enabled, must disable stream local forwarding (Manual)

Level: L1

## 6.5.10 Host SSH daemon, if enabled, must disable TCP forwarding (Manual)

Level: L1

## 6.5.11 Host SSH daemon, if enabled, must not permit tunnels (Manual)

Level: L1

## 6.5.12 Host SSH daemon, if enabled, must not permit user environment settings (Manual)

Level: L1

## 7.1 Virtual machines must enable Secure Boot (Manual)

Level: L2

The following PowerCLI command may be used:

```text
$VMobj = (Get-VM -Name $VM)
$ConfigSpec = New-Object VMware.Vim.VirtualMachineConfigSpec
$bootOptions = New-Object VMware.Vim.VirtualMachineBootOptions $bootOptions.EfiSecureBootEnabled = $true
$ConfigSpec.BootOptions = $bootOptions
$task = $VMobj.ExtensionData.ReconfigVM_Task($ConfigSpec)
```

## 7.2 Virtual machines must require encryption for vMotion (Manual)

Level: L1

The following PowerCLI command may be used:

```text
$VMview = Get-VM -Name $VM | Get-View
$ConfigSpec = New-Object VMware.Vim.VirtualMachineConfigSpec $ConfigSpec.MigrateEncryption = New-Object VMware.Vim.VirtualMachineConfigSpecEncryptedVMotionModes $ConfigSpec.MigrateEncryption = "required" $VMview.ReconfigVM_Task($ConfigSpec)
```

## 7.3 Virtual machines must require encryption for Fault Tolerance (Manual)

Level: L1

The following PowerCLI command may be used:

```text
$VMview = Get-VM -Name $VM | Get-View
$ConfigSpec = New-Object VMware.Vim.VirtualMachineConfigSpec $ConfigSpec.FtEncryptionMode = New-object VMware.Vim.VirtualMachineConfigSpecEncryptedFtModes $ConfigSpec.FtEncryptionMode = "ftEncryptionRequired" $VMview.ReconfigVM_Task($ConfigSpec)
```

## 7.4 Virtual machines should deactivate 3D graphics features when not required (Automated)

Level: L2

The following PowerCLI command may be used:

```text
Get-VM -Name $VM | Get-AdvancedSetting mks.enable3d | Set-AdvancedSetting -Value FALSE
```

## 7.5 Virtual machines must be configured to lock when the last console connection is closed (Manual)

Level: L1

The following PowerCLI command may be used:
If the audit returns blank or the value is not yet set

```text
Get-VM -Name $VM | New-AdvancedSetting -Name tools.guest.desktop.autolock $True
```

otherwise use

```text
Get-VM | get-AdvancedSetting -Name tools.guest.desktop.autolock | set-advancedsetting -Value $True
```

## 7.6 Virtual machines must limit console sharing. (Automated)

Level: L1

To set this configuration utilize the vSphere interface as follows:
1. Select the VM then select Actions followed by Edit Settings.
2. Click on the VM Options tab then expand Advanced.
3. Click on EDIT CONFIGURATION.
4. Click on ADD CONFIGURATION PARAMS then input
RemoteDisplay.maxConnections with a value of 1.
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

## 7.7 Virtual machines must limit PCI/PCIe device passthrough functionality (Automated)

Level: L1

The following PowerCLI command can be used:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "pciPassthru*.present" -value ""
```

## 7.8 Ensure unauthorized modification and disconnection of devices is disabled (Automated)

Level: L1

To prevent unauthorized device modifications and disconnections, run the following
PowerCLI command:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.device.edit.disable" -value $true
```

## 7.9 Virtual machines must prevent unauthorized connection of devices (Automated)

Level: L1

To prevent unauthorized device connections, run the following PowerCLI command:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.device.connectable.disable" -value $true
```

## 7.10 Virtual machines must remove unnecessary audio devices (Manual)

Level: L1

## 7.11 Virtual machines must remove unnecessary AHCI devices (Manual)

Level: L1

## 7.12 Virtual machines must remove unnecessary USB/XHCI devices (Automated)

Level: L1

To disconnect all USB devices from VMs, run the following PowerCLI command:

```text
# Remove all USB Devices attached to VMs
Get-VM | Get-USBDevice | Remove-USBDevice
```

The VM will need to be powered off for this change to take effect.

## 7.13 Virtual machines must remove unnecessary serial port devices (Automated)

Level: L1

To disconnect all serial ports from VMs, run the following PowerCLI command:

```text
# In this Example you will need to add the functions from this post: http://blogs.vmware.com/vipowershell/2012/05/working-with-vm-devices-in-powercli.html
# Remove all Serial Ports attached to VMs
Get-VM | Get-SerialPort | Remove-SerialPort
```

The VM will need to be powered off for this change to take effect.

## 7.14 Virtual machines must remove unnecessary parallel port devices (Automated)

Level: L1

To disconnect all parallel ports from VMs, run the following PowerCLI command:

```text
# In this Example you will need to add the functions from this post: http://blogs.vmware.com/vipowershell/2012/05/working-with-vm-devices-in-powercli.html
# Remove all Parallel Ports attached to VMs
Get-VM | Get-ParallelPort | Remove-ParallelPort
```

The VM will need to be powered off for this change to take effect.

## 7.15 Virtual machines must remove unnecessary CD/DVD devices (Automated)

Level: L2

To disconnect all CD/DVD drives from VMs, run the following PowerCLI command:

```text
# Remove all CD/DVD Drives attached to VMs
Get-VM | Get-CDDrive | Remove-CDDrive
```

The VM will need to be powered off for this change to take effect.

## 7.16 Virtual machines must remove unnecessary floppy devices (Automated)

Level: L1

To disconnect all floppy drives from VMs, run the following PowerCLI command:

```text
# Remove all Floppy drives attached to VMs
Get-VM | Get-FloppyDrive | Remove-FloppyDrive
```

The VM will need to be powered off for this change to take effect.

## 7.17 Virtual machines must deactivate console drag and drop operations (Automated)

Level: L1

To set this configuration utilize the vSphere interface as follows:
1. Select the VM then select Actions followed by Edit Settings.
2. Click on the VM Options tab then expand Advanced.
3. Click on EDIT CONFIGURATION.
4. Click on ADD CONFIGURATION PARAMS then input
isolation.tools.dnd.disable with a value of TRUE.
5. Click OK, then OK again.
To explicitly disable VM console drag and drop operations, run the following PowerCLI
command:

```text
# Add the setting to all VMs
Get-VM -Name $VM | Remove-AdvancedSetting -Name isolation.tools.dnd.disable
```

## 7.18 Virtual machines must deactivate console copy operations (Automated)

Level: L1

To set this configuration utilize the vSphere interface as follows:
1. Select the VM then select Actions followed by Edit Settings.
2. Click on the VM Options tab then expand Advanced.
3. Click on EDIT CONFIGURATION.
4. Click on ADD CONFIGURATION PARAMS then input
isolation.tools.copy.disable with a value of TRUE.
5. Click OK, then OK again.
To explicitly disable VM console copy operations, run the following PowerCLI command:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.copy.disable" -value $true
```

## 7.19 Virtual machines must deactivate console paste operations (Automated)

Level: L1

To set this configuration utilize the vSphere interface as follows:
1. Select the VM then select Actions followed by Edit Settings.
2. Click on the VM Options tab then expand Advanced.
3. Click on EDIT CONFIGURATION.
4. Click on ADD CONFIGURATION PARAMS then input
isolation.tools.paste.disable with a value of TRUE.
5. Click OK, then OK again.
To explicitly disable VM console paste operations, run the following PowerCLI
command:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.paste.disable" -value $true
```

## 7.20 Virtual machines must limit access through the "dvfilter" network API (Manual)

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
1. Configure the following in the VMX file: ethernet0.filter1.name = dv-
filter1 where ethernet0 is the network adapter interface of the virtual
machine that is to be protected, filter1 is the number of the filter that is being
used, and dv-filter1 is the name of the particular data path kernel module that
is protecting the VM.
• If dvfilter access should not be permitted: Remove the following from its VMX
file: ethernet0.filter1.name = dv-filter1.
2. Set the name of the data path kernel correctly.

## 7.21 Virtual machines must deactivate virtual disk shrinking operations (Automated)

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

## 7.22 Virtual machines must deactivate virtual disk wiping operations (Automated)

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

## 7.23 Virtual machines must restrict sharing of memory pages with other VMs (Manual)

Level: L1

## 7.24 Virtual machines must not be able to obtain host information from the hypervisor (Automated)

Level: L1

To set this configuration utilize the vSphere interface as follows:
1. Select the VM then select Actions followed by Edit Settings.
2. Click on the VM Options tab then expand Advanced.
3. Click on EDIT CONFIGURATION.
4. Click on ADD CONFIGURATION PARAMS then input
tools.guestlib.enableHostInfo with a value of FALSE.
5. Click OK, then OK again.
To prevent host information from being sent to guests, run the following PowerCLI
command:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "tools.guestlib.enableHostInfo" -value $false
```

## 7.25 Virtual machines must enable diagnostic logging (Manual)

Level: L1

## 7.26 Virtual machines must limit the number of retained diagnostic logs (Automated)

Level: L1

To set this configuration utilize the vSphere interface as follows:
1. Select the VM then select Actions followed by Edit Settings.
2. Click on the VM Options tab then expand Advanced.
3. Click on EDIT CONFIGURATION.
4. Click on ADD CONFIGURATION PARAMS then input log.keepOld with a value of
10.
5. Click OK, then OK again.
To set the number of log files to be used to 10, run the following PowerCLI command:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "log.keepOld" -value "10"
```

## 7.27 Virtual machines must limit the size of diagnostic logs (Automated)

Level: L1

To set this configuration utilize the vSphere interface as follows:
1. Select the VM then select Actions followed by Edit Settings.
2. Click on the VM Options tab then expand Advanced.
3. Click on EDIT CONFIGURATION.
4. Click on ADD CONFIGURATION PARAMS then input log.rotateSize with a value
of 1024000.
5. Click OK, then OK again.
To properly limit the maximum log file size, run the following PowerCLI command:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "log.rotateSize" -value "1024000"
```

## 7.28 Virtual machines must limit informational messages from the virtual machine to the VMX file (Manual)

Level: L1

## 7.29 Virtual machines should have virtual machine hardware version 19 or newer (Manual)

Level: L2

## 8.1 VMware Tools must be a version that has not reached End of General Support status (Manual)

Level: L1

## 8.2 VMware Tools must have all software updates installed (Manual)

Level: L1

## 8.3 VMware Tools should configure automatic upgrades as appropriate for the environment (Manual)

Level: L1

## 8.4 VMware Tools on deployed virtual machines must prevent being recustomized (Manual)

Level: L2

## 8.5 VMware Tools must limit the automatic addition of features (Manual)

Level: L1

## 8.6 VMware Tools must limit the automatic removal of features (Manual)

Level: L1

## 8.7 VMware Tools must deactivate GlobalConf unless required (Manual)

Level: L1

## 8.8 VMware Tools must deactivate ContainerInfo unless required (Manual)

Level: L2

## 8.9 VMware Tools must deactivate Appinfo information gathering unless required (Manual)

Level: L2

## 8.10 VMware Tools must deactivate Guest Store Upgrade operations unless required (Manual)

Level: L1

## 8.11 VMware Tools must deactivate Service Discovery unless required (Manual)

Level: L2

## 8.12 VMware Tools must limit the use of MSI transforms when reconfiguring VMware Tools (Manual)

Level: L1

## 8.13 VMware Tools must enable VMware Tools logging (Manual)

Level: L1

## 8.14 VMware Tools must send VMware Tools logs to the system log service (Manual)

Level: L1

## 8.15 VMware Tools must deactivate Guest Operations unless required (Manual)

Level: L2
