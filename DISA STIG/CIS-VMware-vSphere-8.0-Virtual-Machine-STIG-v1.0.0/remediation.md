# Remediation steps - CIS VMware vSphere 8.0 Virtual Machine STIG Benchmark v1.0.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 VMCH-80-000189 Virtual machines (VMs) must have copy operations disabled. (Manual)

Level: CAT III

For each virtual machine do the following:
From the vSphere Client, right-click the Virtual Machine and go to Edit Settings \>\>
Advanced Parameters.
Find the "isolation.tools.copy.disable" value and set it to "true".
If the setting does not exist no action is needed.
or
From a PowerCLI command prompt while connected to the ESXi host or vCenter
server, run the following command:
Get-VM "VM Name" | Get-AdvancedSetting -Name isolation.tools.copy.disable | Set-
AdvancedSetting -Value true
Note: The VM must be powered off to configure the advanced settings through the
vSphere Client. Therefore, it is recommended to configure these settings with PowerCLI
as this can be done while the VM is powered on. Settings do not take effect via either
method until the virtual machine is cold started, not rebooted.

## 1.2 VMCH-80-000191 Virtual machines (VMs) must have drag and drop operations disabled. (Manual)

Level: CAT III

For each virtual machine do the following:
From the vSphere Client, right-click the Virtual Machine and go to Edit Settings \>\>
Advanced Parameters.
Find the "isolation.tools.dnd.disable" value and set it to "true".
If the setting does not exist no action is needed.
or
From a PowerCLI command prompt while connected to the ESXi host or vCenter
server, run the following command:
Get-VM "VM Name" | Get-AdvancedSetting -Name isolation.tools.dnd.disable | Set-
AdvancedSetting -Value true
Note: The VM must be powered off to configure the advanced settings through the
vSphere Client. Therefore, it is recommended to configure these settings with PowerCLI
as this can be done while the VM is powered on. Settings do not take effect via either
method until the virtual machine is cold started, not rebooted.

## 1.3 VMCH-80-000192 Virtual machines (VMs) must have paste operations disabled. (Manual)

Level: CAT III

For each virtual machine do the following:
From the vSphere Client, right-click the Virtual Machine and go to Edit Settings \>\>
Advanced Parameters.
Find the "isolation.tools.paste.disable" value and set it to "true".
If the setting does not exist no action is needed.
or
From a PowerCLI command prompt while connected to the ESXi host or vCenter
server, run the following command:
Get-VM "VM Name" | Get-AdvancedSetting -Name isolation.tools.paste.disable | Set-
AdvancedSetting -Value true
Note: The VM must be powered off to configure the advanced settings through the
vSphere Client. Therefore, it is recommended to configure these settings with PowerCLI
as this can be done while the VM is powered on. Settings do not take effect via either
method until the virtual machine is cold started, not rebooted.

## 1.4 VMCH-80-000193 Virtual machines (VMs) must have virtual disk shrinking disabled. (Manual)

Level: CAT II

For each virtual machine do the following:
From the vSphere Client, right-click the Virtual Machine and go to Edit Settings \>\>
Advanced Parameters.
Find the "isolation.tools.diskShrink.disable" value and set it to "true".
If the setting does not exist no action is needed.
or
From a PowerCLI command prompt while connected to the ESXi host or vCenter
server, run the following command:
Get-VM "VM Name" | Get-AdvancedSetting -Name isolation.tools.diskShrink.disable |
Set-AdvancedSetting -Value true
Note: The VM must be powered off to configure the advanced settings through the
vSphere Client. Therefore, it is recommended to configure these settings with PowerCLI
as this can be done while the VM is powered on. Settings do not take effect via either
method until the virtual machine is cold started, not rebooted.

## 1.5 VMCH-80-000194 Virtual machines (VMs) must have virtual disk wiping disabled. (Manual)

Level: CAT II

For each virtual machine do the following:
From the vSphere Client, right-click the Virtual Machine and go to Edit Settings \>\>
Advanced Parameters.
Find the "isolation.tools.diskWiper.disable" value and set it to "true".
If the setting does not exist no action is needed.
or
From a PowerCLI command prompt while connected to the ESXi host or vCenter
server, run the following command:
Get-VM "VM Name" | Get-AdvancedSetting -Name isolation.tools.diskWiper.disable |
Set-AdvancedSetting -Value true
Note: The VM must be powered off to configure the advanced settings through the
vSphere Client. Therefore, it is recommended to configure these settings with PowerCLI
as this can be done while the VM is powered on. Settings do not take effect via either
method until the virtual machine is cold started, not rebooted.

## 1.6 VMCH-80-000195 Virtual machines (VMs) must limit console sharing. (Manual)

Level: CAT II

For each virtual machine do the following:
From the vSphere Client, right-click the Virtual Machine and go to Edit Settings \>\>
Advanced Parameters.
Find the "RemoteDisplay.maxConnections" value and set it to "1".
If the setting does not exist, add the Name and Value setting at the bottom of screen.
or
From a PowerCLI command prompt while connected to the ESXi host or vCenter
server, run the following command:
Get-VM "VM Name" | Get-AdvancedSetting -Name RemoteDisplay.maxConnections |
Set-AdvancedSetting -Value 1
Note: The VM must be powered off to configure the advanced settings through the
vSphere Client. Therefore, it is recommended to configure these settings with PowerCLI
as this can be done while the VM is powered on. Settings do not take effect via either
method until the virtual machine is cold started, not rebooted.

## 1.7 VMCH-80-000196 Virtual machines (VMs) must limit informational messages from the virtual machine to the VMX file. (Manual)

Level: CAT III

For each virtual machine do the following:
From the vSphere Client, right-click the Virtual Machine and go to Edit Settings \>\>
Advanced Parameters.
Find the "tools.setinfo.sizeLimit" value and set it to "1048576".
If the setting does not exist no action is needed.
or
From a PowerCLI command prompt while connected to the ESXi host or vCenter
server, run the following command:
Get-VM "VM Name" | Get-AdvancedSetting -Name tools.setinfo.sizeLimit | Set-
AdvancedSetting -Value 1048576
Note: The VM must be powered off to configure the advanced settings through the
vSphere Client. Therefore, it is recommended to configure these settings with PowerCLI
as this can be done while the VM is powered on. Settings do not take effect via either
method until the virtual machine is cold started, not rebooted.

## 1.8 VMCH-80-000197 Virtual machines (VMs) must prevent unauthorized removal, connection, and modification of devices. (Manual)

Level: CAT II

For each virtual machine do the following:
From the vSphere Client, right-click the Virtual Machine and go to Edit Settings \>\>
Advanced Parameters.
Find the "isolation.device.connectable.disable" value and set it to "true".
If the setting does not exist no action is needed.
or
From a PowerCLI command prompt while connected to the ESXi host or vCenter
server, run the following command:
Get-VM "VM Name" | Get-AdvancedSetting -Name isolation.device.connectable.disable
| Set-AdvancedSetting -Value true
Note: The VM must be powered off to configure the advanced settings through the
vSphere Client. Therefore, it is recommended to configure these settings with PowerCLI
as this can be done while the VM is powered on. Settings do not take effect via either
method until the virtual machine is cold started, not rebooted.

## 1.9 VMCH-80-000198 Virtual machines (VMs) must not be able to obtain host information from the hypervisor. (Manual)

Level: CAT II

For each virtual machine do the following:
From the vSphere Client, right-click the Virtual Machine and go to Edit Settings \>\>
Advanced Parameters.
Find the "tools.guestlib.enableHostInfo" value and set it to "false".
If the setting does not exist no action is needed.
or
From a PowerCLI command prompt while connected to the ESXi host or vCenter
server, run the following command:
Get-VM "VM Name" | Get-AdvancedSetting -Name tools.guestlib.enableHostInfo | Set-
AdvancedSetting -Value false
Note: The VM must be powered off to configure the advanced settings through the
vSphere Client. Therefore, it is recommended to configure these settings with PowerCLI
as this can be done while the VM is powered on. Settings do not take effect via either
method until the virtual machine is cold started, not rebooted.

## 1.10 VMCH-80-000199 Virtual machines (VMs) must have shared salt values disabled. (Manual)

Level: CAT III

For each virtual machine do the following:
From the vSphere Client, right-click the Virtual Machine and go to Edit Settings \>\>
Advanced Parameters.
Delete the "sched.mem.pshare.salt" setting.
or
From a PowerCLI command prompt while connected to the ESXi host or vCenter
server, run the following command:
Get-VM "VM Name" | Get-AdvancedSetting -Name sched.mem.pshare.salt | Remove-
AdvancedSetting
Note: The VM must be powered off to configure the advanced settings through the
vSphere Client. Therefore, it is recommended to configure these settings with PowerCLI
as this can be done while the VM is powered on. Settings do not take effect via either
method until the virtual machine is cold started, not rebooted.

## 1.11 VMCH-80-000200 Virtual machines (VMs) must disable access through the "dvfilter" network Application Programming Interface (API). (Manual)

Level: CAT III

For each virtual machine do the following:
From the vSphere Client, right-click the Virtual Machine and go to Edit Settings \>\>
Advanced Parameters.
Look for settings with the format "ethernet*.filter*.name".
Ensure only required VMs use this setting.
or
From a PowerCLI command prompt while connected to the ESXi host or vCenter
server, run the following command:
Get-VM "VM Name" | Get-AdvancedSetting -Name ethernetX.filterY.name | Remove-
AdvancedSetting
Note: Change the X and Y values to match the specific setting in the organization's
environment.
Note: The VM must be powered off to configure the advanced settings through the
vSphere Client. Therefore, it is recommended to configure these settings with PowerCLI
as this can be done while the VM is powered on. Settings do not take effect via either
method until the virtual machine is cold started, not rebooted.

## 1.12 VMCH-80-000201 Virtual machines (VMs) must be configured to lock when the last console connection is closed. (Manual)

Level: CAT II

For each virtual machine do the following:
From the vSphere Client, right-click the Virtual Machine and go to Edit Settings \>\> VM
Options \>\> VMware Remote Console Options.
Check the box next to "Lock the guest operating system when the last remote user
disconnects". Click "OK".
or
From a PowerCLI command prompt while connected to the ESXi host or vCenter
server, run the following command:
Get-VM "VM Name" | Get-AdvancedSetting -Name tools.guest.desktop.autolock | Set-
AdvancedSetting -Value true

## 1.13 VMCH-80-000202 Virtual machines (VMs) must disable 3D features when not required. (Manual)

Level: CAT III

For each virtual machine do the following:
From the vSphere Client, right-click the Virtual Machine and go to Edit Settings.
Expand the "Video card" and uncheck the "Enable 3D Support" checkbox.
Click "OK".
or
From a PowerCLI command prompt while connected to the ESXi host or vCenter
server, run the following command:
Get-VM "VM Name" | Get-AdvancedSetting -Name mks.enable3d | Set-
AdvancedSetting -Value "false"
Note: The VM must be powered off to configure the advanced settings through the
vSphere Client. Therefore, it is recommended to configure these settings with PowerCLI
as this can be done while the VM is powered on. Settings do not take effect via either
method until the virtual machine is cold started, not rebooted.

## 1.14 VMCH-80-000203 Virtual machines (VMs) must enable encryption for vMotion. (Manual)

Level: CAT II

For each virtual machine do the following:
From the vSphere Client, right-click the Virtual Machine and go to Edit Settings \>\> VM
Options \>\> Encryption.
For "Encrypted vMotion" set the value to "Opportunistic" or "Required". Click "OK".
or
From a PowerCLI command prompt while connected to the ESXi host or vCenter
server, run the following commands:
$spec = New-Object VMware.Vim.VirtualMachineConfigSpec
$spec.MigrateEncryption = New-Object
VMware.Vim.VirtualMachineConfigSpecEncryptedVMotionModes
$spec.MigrateEncryption = $true
(Get-VM -Name ).ExtensionData.ReconfigVM($spec)

## 1.15 VMCH-80-000205 Virtual machines (VMs) must configure log size. (Manual)

Level: CAT II

For each virtual machine do the following:
From the vSphere Client, right-click the Virtual Machine and go to Edit Settings \>\>
Advanced Parameters.
Find the "log.rotateSize" value and set it to "2048000".
If the setting does not exist no action is needed.
or
From a PowerCLI command prompt while connected to the ESXi host or vCenter
server, run the following command:
Get-VM "VM Name" | Get-AdvancedSetting -Name log.rotateSize | Set-
AdvancedSetting -Value 2048000
Note: The VM must be powered off to configure the advanced settings through the
vSphere Client. Therefore, it is recommended to configure these settings with PowerCLI
as this can be done while the VM is powered on. Settings do not take effect via either
method until the virtual machine is cold started, not rebooted.

## 1.16 VMCH-80-000204 Virtual machines (VMs) must enable encryption for Fault Tolerance. (Manual)

Level: CAT II

For each virtual machine do the following:
From the vSphere Client, right-click the Virtual Machine and go to Edit Settings \>\> VM
Options \>\> Encryption.
For "Encrypted FT" set the value to "Opportunistic" or "Required". Click "OK".
or
From a PowerCLI command prompt while connected to the ESXi host or vCenter
server, run the following commands:
$spec = New-Object VMware.Vim.VirtualMachineConfigSpec
$spec.FTEncryption = New-Object
VMware.Vim.VMware.Vim.VirtualMachineConfigSpecEncryptedFtModes
$spec.FT = ftEncryptionOpportunistic or ftEncryptionRequired
(Get-VM -Name ).ExtensionData.ReconfigVM($spec)

## 1.17 VMCH-80-000206 Virtual machines (VMs) must configure log retention. (Manual)

Level: CAT II

For each virtual machine do the following:
From the vSphere Client, right-click the Virtual Machine and go to Edit Settings \>\>
Advanced Parameters.
Find the "log.keepOld" value and set it to "10".
If the setting does not exist no action is needed.
or
From a PowerCLI command prompt while connected to the ESXi host or vCenter
server, run the following command:
Get-VM "VM Name" | Get-AdvancedSetting -Name log.keepOld | Set-AdvancedSetting -
Value 10
Note: The VM must be powered off to configure the advanced settings through the
vSphere Client. Therefore, it is recommended to configure these settings with PowerCLI
as this can be done while the VM is powered on. Settings do not take effect via either
method until the virtual machine is cold started, not rebooted.

## 1.18 VMCH-80-000207 Virtual machines (VMs) must enable logging. (Manual)

Level: CAT II

For each virtual machine do the following:
From the vSphere Client, right-click the Virtual Machine and go to Edit Settings \>\> VM
Options \>\> Advanced.
Click the checkbox next to "Enable logging". Click "OK".
or
From a PowerCLI command prompt while connected to the ESXi host or vCenter
server, run the following commands:
$spec = New-Object VMware.Vim.VirtualMachineConfigSpec
$spec.Flags = New-Object VMware.Vim.VirtualMachineFlagInfo
$spec.Flags.enableLogging = $true
(Get-VM -Name ).ExtensionData.ReconfigVM($spec)

## 1.19 VMCH-80-000208 Virtual machines (VMs) must not use independent, nonpersistent disks. (Manual)

Level: CAT II

For each virtual machine do the following:
From the vSphere Client, right-click the Virtual Machine and go to "Edit Settings".
Select the target hard disk and change the mode to persistent or uncheck Independent.
or
From a PowerCLI command prompt while connected to the ESXi host or vCenter
server, run one of the following commands:
Get-VM "VM Name" | Get-HardDisk | Set-HardDisk -Persistence IndependentPersistent
or
Get-VM "VM Name" | Get-HardDisk | Set-HardDisk -Persistence Persistent

## 1.20 VMCH-80-000209 Virtual machines (VMs) must remove unneeded floppy devices. (Manual)

Level: CAT II

Floppy drives are no longer visible through the vSphere Client and must be done via the
Application Programming Interface (API) or PowerCLI.
The VM must be powered off to remove a floppy drive.
From a PowerCLI command prompt while connected to the ESXi host or vCenter
server, run the following command:
Get-VM "VM Name" | Get-FloppyDrive | Remove-FloppyDrive

## 1.21 VMCH-80-000210 Virtual machines (VMs) must remove unneeded CD/DVD devices. (Manual)

Level: CAT III

For each virtual machine do the following:
From the vSphere Client, right-click the Virtual Machine and go to "Edit Settings".
Select the CD/DVD drive and uncheck "Connected" and "Connect at power on" and
remove any attached ISOs.
or
From a PowerCLI command prompt while connected to the ESXi host or vCenter
server, run the following command:
Get-VM "VM Name" | Get-CDDrive | Set-CDDrive -NoMedia

## 1.22 VMCH-80-000211 Virtual machines (VMs) must remove unneeded parallel devices. (Manual)

Level: CAT II

Parallel devices are no longer visible through the vSphere Client and must be done via
the Application Programming Interface (API) or PowerCLI.
The VM must be powered off to remove a parallel device.
From a PowerCLI command prompt while connected to the ESXi host or vCenter
server, run the following commands:
$pport = (Get-VM -Name ).ExtensionData.Config.Hardware.Device | Where
{$_.DeviceInfo.Label -match "Parallel"}
$spec = New-Object VMware.Vim.VirtualMachineConfigSpec
$spec.DeviceChange += New-Object VMware.Vim.VirtualDeviceConfigSpec
$spec.DeviceChange[-1].device = $pport
$spec.DeviceChange[-1].operation = "remove"
(Get-VM -Name ).ExtensionData.ReconfigVM($spec)

## 1.23 VMCH-80-000212 Virtual machines (VMs) must remove unneeded serial devices. (Manual)

Level: CAT II

The VM must be powered off to remove a serial device.
For each virtual machine do the following:
From the vSphere Client, right-click the Virtual Machine and go to "Edit Settings".
Select the serial device, click the circled "X" to remove it, and click "OK".

## 1.24 VMCH-80-000213 Virtual machines (VMs) must remove unneeded USB devices. (Manual)

Level: CAT II

For each virtual machine do the following:
From the vSphere Client, right-click the Virtual Machine and go to "Edit Settings".
Select the USB controller, click the circled "X" to remove it, and click "OK".
or
From a PowerCLI command prompt while connected to the ESXi host or vCenter
server, run the following command:
Get-VM "VM Name" | Get-USBDevice | Remove-USBDevice
Note: This will not remove the USB controller, just any connected devices.

## 1.25 VMCH-80-000214 Virtual machines (VMs) must disable DirectPath I/O devices when not required. (Manual)

Level: CAT II

From the vSphere Client, select the Virtual Machine, right-click and go to Edit Settings
\>\> Virtual Hardware tab.
Find the unexpected PCI device returned from the check.
Hover the mouse over the device and click the circled "X" to remove the device. Click
"OK".
or
From a PowerCLI command prompt while connected to the ESXi host or vCenter
server, run the following command:
Get-VM "VM Name" | Get-PassthroughDevice | Remove-PassthroughDevice
