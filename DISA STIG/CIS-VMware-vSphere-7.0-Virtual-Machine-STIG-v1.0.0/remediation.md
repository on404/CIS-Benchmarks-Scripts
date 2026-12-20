# Remediation steps - CIS VMware vSphere 7.0 Virtual Machine STIG Benchmark v1.0.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 VMCH-70-000001 Copy operations must be disabled on the virtual machine (VM). (Manual)

Level: CAT III

From the vSphere Client, right-click the Virtual Machine and go to Edit Settings \>\> VM
Options \>\> Advanced \>\> Configuration Parameters \>\> Edit Configuration.
Find the "isolation.tools.copy.disable" value and set it to "true".
If the setting does not exist, add the Name and Value setting at the bottom of screen.
Note: The VM must be powered off to configure the advanced settings through the
vSphere Client. Therefore, it is recommended to configure these settings with PowerCLI
as this can be done while the VM is powered on. Settings do not take effect via either
method until the virtual machine is cold started, not rebooted.
or
From a PowerCLI command prompt while connected to the ESXi host or vCenter
server, run the provided commands as noted below.
If the setting does not exist, run:
Get-VM "VM Name" | New-AdvancedSetting -Name isolation.tools.copy.disable -Value
true
If the setting exists, run:
Get-VM "VM Name" | Get-AdvancedSetting -Name isolation.tools.copy.disable | Set-
AdvancedSetting -Value true

## 1.2 VMCH-70-000002 Drag and drop operations must be disabled on the virtual machine (VM). (Manual)

Level: CAT III

From the vSphere Client, right-click the Virtual Machine and go to Edit Settings \>\> VM
Options \>\> Advanced \>\> Configuration Parameters \>\> Edit Configuration.
Verify the "isolation.tools.dnd.disable" value is set to "true".
If the setting does not exist, add the Name and Value setting at the bottom of screen.
Note: The VM must be powered off to configure the advanced settings through the
vSphere Client. Therefore, it is recommended to configure these settings with PowerCLI
as this can be done while the VM is powered on. Settings do not take effect via either
method until the virtual machine is cold started, not rebooted.
or
From a PowerCLI command prompt while connected to the ESXi host or vCenter
server, run the provided commands as noted below.
If the setting does not exist, run:
Get-VM "VM Name" | New-AdvancedSetting -Name isolation.tools.dnd.disable -Value
true
If the setting exists, run:
Get-VM "VM Name" | Get-AdvancedSetting -Name isolation.tools.dnd.disable | Set-
AdvancedSetting -Value true

## 1.3 VMCH-70-000003 Paste operations must be disabled on the virtual machine (VM). (Manual)

Level: CAT III

From the vSphere Client, right-click the Virtual Machine and go to Edit Settings \>\> VM
Options \>\> Advanced \>\> Configuration Parameters \>\> Edit Configuration.
Find the "isolation.tools.paste.disable" value and set it to "true".
If the setting does not exist, add the Name and Value setting at the bottom of screen.
Note: The VM must be powered off to configure the advanced settings through the
vSphere Client. Therefore, it is recommended to configure these settings with PowerCLI
as this can be done while the VM is powered on. Settings do not take effect via either
method until the virtual machine is cold started, not rebooted.
or
From a PowerCLI command prompt while connected to the ESXi host or vCenter
server, run the provided commands as shown below.
If the setting does not exist, run:
Get-VM "VM Name" | New-AdvancedSetting -Name isolation.tools.paste.disable -Value
true
If the setting exists, run:
Get-VM "VM Name" | Get-AdvancedSetting -Name isolation.tools.paste.disable | Set-
AdvancedSetting -Value true

## 1.4 VMCH-70-000004 Virtual disk shrinking must be disabled on the virtual machine (VM). (Manual)

Level: CAT II

From the vSphere Client, right-click the Virtual Machine and go to Edit Settings \>\> VM
Options \>\> Advanced \>\> Configuration Parameters \>\> Edit Configuration.
Find the "isolation.tools.diskShrink.disable" value and set it to "true".
If the setting does not exist, add the Name and Value setting at the bottom of screen.
Note: The VM must be powered off to configure the advanced settings through the
vSphere Client. Therefore, it is recommended to configure these settings with PowerCLI
as this can be done while the VM is powered on. Settings do not take effect via either
method until the virtual machine is cold started, not rebooted.
or
From a PowerCLI command prompt while connected to the ESXi host or vCenter
server, run the provided commands as shown below.
If the setting does not exist, run:
Get-VM "VM Name" | New-AdvancedSetting -Name isolation.tools.diskShrink.disable -
Value true
If the setting exists, run:
Get-VM "VM Name" | Get-AdvancedSetting -Name isolation.tools.diskShrink.disable |
Set-AdvancedSetting -Value true

## 1.5 VMCH-70-000005 Virtual disk wiping must be disabled on the virtual machine (VM). (Manual)

Level: CAT II

From the vSphere Client, right-click the Virtual Machine and go to Edit Settings \>\> VM
Options \>\> Advanced \>\> Configuration Parameters \>\> Edit Configuration.
Find the "isolation.tools.diskWiper.disable" value and set it to "true".
If the setting does not exist, add the Name and Value setting at the bottom of screen.
Note: The VM must be powered off to configure the advanced settings through the
vSphere Client. Therefore, it is recommended to configure these settings with PowerCLI
as this can be done while the VM is powered on. Settings do not take effect via either
method until the virtual machine is cold started, not rebooted.
or
From a PowerCLI command prompt while connected to the ESXi host or vCenter
server, run the provided commands as shown below.
If the setting does not exist, run:
Get-VM "VM Name" | New-AdvancedSetting -Name isolation.tools.diskWiper.disable -
Value true
If the setting exists, run:
Get-VM "VM Name" | Get-AdvancedSetting -Name isolation.tools.diskWiper.disable |
Set-AdvancedSetting -Value true

## 1.6 VMCH-70-000006 Independent, nonpersistent disks must not be used on the virtual machine (VM). (Manual)

Level: CAT II

From the vSphere Client, right-click the Virtual Machine and go to "Edit Settings".
Select the target hard disk and change the mode to "persistent" or uncheck
"Independent".
or
From a PowerCLI command prompt while connected to the ESXi host or vCenter
server, run the provided commands as shown below.
Get-VM "VM Name" | Get-HardDisk | Set-HardDisk -Persistence IndependentPersistent
or
Get-VM "VM Name" | Get-HardDisk | Set-HardDisk -Persistence Persistent

## 1.7 VMCH-70-000007 Host Guest File System (HGFS) file transfers must be disabled on the virtual machine (VM). (Manual)

Level: CAT II

From the vSphere Client, right-click the Virtual Machine and go to Edit Settings \>\> VM
Options \>\> Advanced \>\> Configuration Parameters \>\> Edit Configuration.
Find the "isolation.tools.hgfsServerSet.disable" value and set it to "true".
If the setting does not exist, add the Name and Value setting at the bottom of screen.
Note: The VM must be powered off to configure the advanced settings through the
vSphere Client. Therefore, it is recommended to configure these settings with PowerCLI
as this can be done while the VM is powered on. Settings do not take effect via either
method until the virtual machine is cold started, not rebooted.
or
From a PowerCLI command prompt while connected to the ESXi host or vCenter
server, run the provided commands as shown below.
If the setting does not exist, run:
Get-VM "VM Name" | New-AdvancedSetting -Name
isolation.tools.hgfsServerSet.disable -Value true
If the setting exists, run:
Get-VM "VM Name" | Get-AdvancedSetting -Name isolation.tools.hgfsServerSet.disable
| Set-AdvancedSetting -Value true

## 1.8 VMCH-70-000008 Unauthorized floppy devices must be disconnected on the virtual machine (VM). (Manual)

Level: CAT II

Floppy drives are no longer visible through the vSphere Client and must be done via the
API or PowerCLI.
From a PowerCLI command prompt while connected to the ESXi host or vCenter
server, run the following command:
Get-VM "VM Name" | Get-FloppyDrive | Remove-FloppyDrive
Note: The VM must be powered off to remove the floppy drive.

## 1.9 VMCH-70-000009 Unauthorized CD/DVD devices must be disconnected on the virtual machine (VM). (Manual)

Level: CAT III

From the vSphere Client, right-click the Virtual Machine and go to "Edit Settings".
Select the CD/DVD drive and uncheck "Connected" and "Connect at power on" and
remove any attached ISOs.
or
From a PowerCLI command prompt while connected to the ESXi host or vCenter
server, run the following command:
Get-VM "VM Name" | Get-CDDrive | Set-CDDrive -NoMedia

## 1.10 VMCH-70-000010 Unauthorized parallel devices must be disconnected on the virtual machine (VM). (Manual)

Level: CAT II

The VM must be powered off to remove a parallel device.
From the vSphere Client, right-click the Virtual Machine and go to "Edit Settings".
Select the parallel device, click the circled "X" to remove it, and click "OK".

## 1.11 VMCH-70-000011 Unauthorized serial devices must be disconnected on the virtual machine (VM). (Manual)

Level: CAT II

The VM must be powered off to remove a serial device.
From the vSphere Client, right-click the Virtual Machine and go to "Edit Settings".
Select the serial device, click the circled "X" to remove it, and click "OK".

## 1.12 VMCH-70-000012 Unauthorized USB devices must be disconnected on the virtual machine (VM). (Manual)

Level: CAT II

From the vSphere Client, right-click the Virtual Machine and go to "Edit Settings".
Select the USB controller, click the circled "X" to remove it, and click "OK".
or
From a PowerCLI command prompt while connected to the ESXi host or vCenter
server, run the following command:
Get-VM "VM Name" | Get-USBDevice | Remove-USBDevice
Note: This will not remove the USB controller, just any connected devices.

## 1.13 VMCH-70-000013 Console connection sharing must be limited on the virtual machine (VM). (Manual)

Level: CAT II

From the vSphere Client, right-click the Virtual Machine and go to Edit Settings \>\> VM
Options \>\> Advanced \>\> Configuration Parameters \>\> Edit Configuration.
Find the "RemoteDisplay.maxConnections" value and set it to "1".
If the setting does not exist, add the Name and Value setting at the bottom of screen.
Note: The VM must be powered off to configure the advanced settings through the
vSphere Client. Therefore, it is recommended to configure these settings with PowerCLI
as this can be done while the VM is powered on. Settings do not take effect via either
method until the virtual machine is cold started, not rebooted.
or
From a PowerCLI command prompt while connected to the ESXi host or vCenter
server, run the provided commands as shown below.
If the setting does not exist, run:
Get-VM "VM Name" | New-AdvancedSetting -Name RemoteDisplay.maxConnections -
Value 1
If the setting exists, run:
Get-VM "VM Name" | Get-AdvancedSetting -Name RemoteDisplay.maxConnections |
Set-AdvancedSetting -Value 1

## 1.14 VMCH-70-000015 Informational messages from the virtual machine to the VMX file must be limited on the virtual machine (VM). (Manual)

Level: CAT III

From the vSphere Client, right-click the Virtual Machine and go to Edit Settings \>\> VM
Options \>\> Advanced \>\> Configuration Parameters \>\> Edit Configuration.
Find the "tools.setInfo.sizeLimit" value and set it to "1048576".
If the setting does not exist, add the Name and Value setting at the bottom of screen.
Note: The VM must be powered off to configure the advanced settings through the
vSphere Client. Therefore, it is recommended to configure these settings with PowerCLI
as this can be done while the VM is powered on. Settings do not take effect via either
method until the virtual machine is cold started, not rebooted.
or
From a PowerCLI command prompt while connected to the ESXi host or vCenter
server, run the provided commands as shown below.
If the setting does not exist, run:
Get-VM "VM Name" | New-AdvancedSetting -Name tools.setInfo.sizeLimit -Value
1048576
If the setting exists, run:
Get-VM "VM Name" | Get-AdvancedSetting -Name tools.setInfo.sizeLimit | Set-
AdvancedSetting -Value 1048576

## 1.15 VMCH-70-000016 Unauthorized removal, connection, and modification of devices must be prevented on the virtual machine (VM). (Manual)

Level: CAT II

From the vSphere Client, right-click the Virtual Machine and go to Edit Settings \>\> VM
Options \>\> Advanced \>\> Configuration Parameters \>\> Edit Configuration.
Find the "isolation.device.connectable.disable" value and set it to "true".
If the setting does not exist, add the Name and Value setting at the bottom of screen.
Note: The VM must be powered off to configure the advanced settings through the
vSphere Client. Therefore, it is recommended to configure these settings with PowerCLI
as this can be done while the VM is powered on. Settings do not take effect via either
method until the virtual machine is cold started, not rebooted.
or
From a PowerCLI command prompt while connected to the ESXi host or vCenter
server, run the provided commands as shown below.
If the setting does not exist, run:
Get-VM "VM Name" | New-AdvancedSetting -Name
isolation.device.connectable.disable -Value true
If the setting exists, run:
Get-VM "VM Name" | Get-AdvancedSetting -Name isolation.device.connectable.disable
| Set-AdvancedSetting -Value true

## 1.16 VMCH-70-000017 The virtual machine (VM) must not be able to obtain host information from the hypervisor. (Manual)

Level: CAT II

From the vSphere Client, right-click the Virtual Machine and go to Edit Settings \>\> VM
Options \>\> Advanced \>\> Configuration Parameters \>\> Edit Configuration.
Find the "tools.guestlib.enableHostInfo" value and set it to "false".
If the setting does not exist, add the Name and Value setting at the bottom of screen.
Note: The VM must be powered off to configure the advanced settings through the
vSphere Client. Therefore, it is recommended to configure these settings with PowerCLI
as this can be done while the VM is powered on. Settings do not take effect via either
method until the virtual machine is cold started, not rebooted.
or
From a PowerCLI command prompt while connected to the ESXi host or vCenter
server, run the provided commands as shown below.
If the setting does not exist, run:
Get-VM "VM Name" | New-AdvancedSetting -Name tools.guestlib.enableHostInfo -
Value false
If the setting exists, run:
Get-VM "VM Name" | Get-AdvancedSetting -Name tools.guestlib.enableHostInfo | Set-
AdvancedSetting -Value false

## 1.17 VMCH-70-000018 Shared salt values must be disabled on the virtual machine (VM). (Manual)

Level: CAT III

From the vSphere Client, right-click the Virtual Machine and go to Edit Settings \>\> VM
Options \>\> Advanced \>\> Configuration Parameters \>\> Edit Configuration.
Delete the "sched.mem.pshare.salt" setting.
Note: The VM must be powered off to configure the advanced settings through the
vSphere Client. Therefore, it is recommended to configure these settings with PowerCLI
as this can be done while the VM is powered on. Settings do not take effect via either
method until the virtual machine is cold started, not rebooted.
or
From a PowerCLI command prompt while connected to the ESXi host or vCenter
server, run the following command:
Get-VM "VM Name" | Get-AdvancedSetting -Name sched.mem.pshare.salt | Remove-
AdvancedSetting

## 1.18 VMCH-70-000019 Access to virtual machines (VMs) through the "dvfilter" network Application Programming Interface (API) must be controlled. (Manual)

Level: CAT III

From the vSphere Client, right-click the Virtual Machine and go to Edit Settings \>\> VM
Options \>\> Advanced \>\> Configuration Parameters \>\> Edit Configuration.
Look for settings with the format "ethernet*.filter*.name".
Ensure only required VMs use this setting.
Note: The VM must be powered off to configure the advanced settings through the
vSphere Client. Therefore, it is recommended to configure these settings with PowerCLI
as this can be done while the VM is powered on. Settings do not take effect via either
method until the virtual machine is cold started, not rebooted.
or
From a PowerCLI command prompt while connected to the ESXi host or vCenter
server, run the following command:
Get-VM "VM Name" | Get-AdvancedSetting -Name ethernetX.filterY.name | Remove-
AdvancedSetting
Note: Change the X and Y values to match the specific setting in the organization's
environment.

## 1.19 VMCH-70-000020 System administrators must use templates to deploy virtual machines (VMs) whenever possible. (Manual)

Level: CAT III

Create hardened VM templates to use for operating system deployments.

## 1.20 VMCH-70-000021 Use of the virtual machine (VM) console must be minimized. (Manual)

Level: CAT II

Develop a policy prohibiting the use of a VM console for performing management
services.
This policy should include procedures for the use of SSH and Terminal Management
services for VM management.
Where SSH and Terminal Management services prove insufficient to troubleshoot a
VM, access to the VM console may be granted temporarily.

## 1.21 VMCH-70-000022 The virtual machine (VM) guest operating system must be locked when the last console connection is closed. (Manual)

Level: CAT II

From the vSphere Client, select the Virtual Machine, right-click and go to Edit Settings
\>\> VM Options tab \>\> Advanced \>\> Configuration Parameters \>\> Edit Configuration.
Find or create the "tools.guest.desktop.autolock" value and set it to "true".
Note: The VM must be powered off to modify the advanced settings through the
vSphere Client. It is recommended to configure these settings with PowerCLI as this
can be done while the VM is powered on. In this case, the modified settings will not take
effect until a cold boot of the VM.
or
From a PowerCLI command prompt while connected to the ESXi host or vCenter
server, run the provided commands as shown below.
If the setting does not exist, run:
Get-VM "VM Name" | New-AdvancedSetting -Name tools.guest.desktop.autolock -Value
true
If the setting exists, run:
Get-VM "VM Name" | Get-AdvancedSetting -Name tools.guest.desktop.autolock | Set-
AdvancedSetting -Value true

## 1.22 VMCH-70-000023 All 3D features on the virtual machine (VM) must be disabled when not required. (Manual)

Level: CAT III

For each virtual machine do the following:
From the vSphere Client, right-click the virtual machine and go to "Edit Settings".
Expand the "Video card" and uncheck the "Enable 3D Support" checkbox.
Click "OK".
or
From a PowerCLI command prompt while connected to the ESXi host or vCenter
server, run the provided commands as noted below.
If the setting does not exist, run:
Get-VM "VM Name" | New-AdvancedSetting -Name mks.enable3d -Value false
If the setting exists, run:
Get-VM "VM Name" | Get-AdvancedSetting -Name mks.enable3d | Set-
AdvancedSetting -Value false
Note: The VM must be powered off to configure the advanced settings through the
vSphere Client. Therefore, it is recommended to configure these settings with PowerCLI
as this can be done while the VM is powered on. Settings do not take effect via either
method until the virtual machine is cold started, not rebooted.

## 1.23 VMCH-70-000024 Encryption must be enabled for vMotion on the virtual machine (VM). (Manual)

Level: CAT II

From the vSphere Client, select the Virtual Machine, right-click, and go to Edit Settings
\>\> VM Options tab \>\> Encryption \>\> Encrypted vMotion.
Set the value to "Opportunistic" or "Required".
or
From a PowerCLI command prompt while connected to the ESXi host or vCenter
server, run the following commands:
$spec = New-Object VMware.Vim.VirtualMachineConfigSpec
$spec.MigrateEncryption = New-Object
VMware.Vim.VirtualMachineConfigSpecEncryptedVMotionModes
$spec.MigrateEncryption = $true
(Get-VM -Name ).ExtensionData.ReconfigVM($spec)

## 1.24 VMCH-70-000025 Logging must be enabled on the virtual machine (VM). (Manual)

Level: CAT II

From the vSphere Client, select the Virtual Machine, right-click, and go to Edit Settings
\>\> VM Options tab \>\> Advanced \>\> Settings.
Click the checkbox next to "Enable logging". Click "OK".
or
From a PowerCLI command prompt while connected to the ESXi host or vCenter
server, run the following commands:
$spec = New-Object VMware.Vim.VirtualMachineConfigSpec
$spec.Flags = New-Object VMware.Vim.VirtualMachineFlagInfo
$spec.Flags.enableLogging = $true
(Get-VM -Name ).ExtensionData.ReconfigVM($spec)

## 1.25 VMCH-70-000026 Log size must be configured properly on the virtual machine (VM). (Manual)

Level: CAT II

From the vSphere Client, select the Virtual Machine, right-click, and go to Edit Settings
\>\> VM Options tab \>\> Advanced \>\> Configuration Parameters \>\> Edit Configuration.
Find the "log.rotateSize" value and set it to "2048000".
Note: The VM must be powered off to modify the advanced settings through the
vSphere Client. It is recommended to configure these settings with PowerCLI as this
can be done while the VM is powered on. In this case, the modified settings will not take
effect until a cold boot of the VM.
or
From a PowerCLI command prompt while connected to the ESXi host or vCenter
server, run the provided commands as shown below.
If the setting does not exist, run:
Get-VM "VM Name" | New-AdvancedSetting -Name log.rotateSize -Value 2048000
If the setting exists, run:
Get-VM "VM Name" | Get-AdvancedSetting -Name log.rotateSize | Set-
AdvancedSetting -Value 2048000

## 1.26 VMCH-70-000027 Log retention must be configured properly on the virtual machine (VM). (Manual)

Level: CAT II

From the vSphere Client, select the Virtual Machine, right-click and go to Edit Settings
\>\> VM Options tab \>\> Advanced \>\> Configuration Parameters \>\> Edit Configuration.
Find the "log.keepOld" value and set it to "10".
Note: The VM must be powered off to modify the advanced settings through the
vSphere Client. It is recommended to configure these settings with PowerCLI as this
can be done while the VM is powered on. In this case, the modified settings will not take
effect until a cold boot of the VM.
or
From a PowerCLI command prompt while connected to the ESXi host or vCenter
server, run the provided commands as shown below.
If the setting does not exist, run:
Get-VM "VM Name" | New-AdvancedSetting -Name log.keepOld -Value 10
If the setting exists, run:
Get-VM "VM Name" | Get-AdvancedSetting -Name log.keepOld | Set-AdvancedSetting -
Value 10

## 1.27 VMCH-70-000028 DirectPath I/O must be disabled on the virtual machine (VM) when not required. (Manual)

Level: CAT II

From the vSphere Client, select the Virtual Machine, right-click, and go to Edit Settings
\>\> Virtual Hardware tab.
Find the unexpected PCI device returned from the check.
Hover the mouse over the device and click the circled "X" to remove the device. Click
"OK".
or
From a PowerCLI command prompt while connected to the ESXi host or vCenter
server, run the following command:
Get-VM "VM Name" | Get-AdvancedSetting -Name pciPassthruX.present | Remove-
AdvancedSetting
Note: Change the "X" value to match the specific setting in the organization's
environment.

## 1.28 VMCH-70-000029 Encryption must be enabled for Fault Tolerance on the virtual machine (VM). (Manual)

Level: CAT II

From the vSphere Client, select the Virtual Machine, right-click, and go to Edit Settings
\>\> VM Options tab \>\> Encryption \>\> FT Encryption.
Set the value to "Opportunistic" or "Required".
or
From a PowerCLI command prompt while connected to the ESXi host or vCenter
server, run the following commands:
$spec = New-Object VMware.Vim.VirtualMachineConfigSpec
$spec.FTEncryption = New-Object
VMware.Vim.VMware.Vim.VirtualMachineConfigSpecEncryptedFtModes
$spec.FT = ftEncryptionOpportunistic or ftEncryptionRequired
(Get-VM -Name ).ExtensionData.ReconfigVM($spec)
