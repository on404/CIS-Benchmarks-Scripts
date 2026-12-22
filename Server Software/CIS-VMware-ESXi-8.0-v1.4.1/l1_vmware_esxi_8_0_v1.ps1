#Requires -Version 5.1
<#
  CIS VMware ESXi 8.0 Benchmark v1.4.1 - Level 1
  The commands from the benchmark, one setting at a time. Nothing changes without -Apply.
  List the settings:             .\l1_vmware_esxi_8_0_v1.ps1
  List them with the commands:   .\l1_vmware_esxi_8_0_v1.ps1 -Show
  Preview settings:              .\l1_vmware_esxi_8_0_v1.ps1 -Apply -Only 2.4,2.6 -WhatIf
  Run settings by number:        .\l1_vmware_esxi_8_0_v1.ps1 -Apply -Only 2.4,2.6
  Needs: VMware PowerCLI, connected with Connect-VIServer
  Every setting is marked review: read the commands and replace the example names and <...> values first.
  There is no undo. Test on a test system first.
#>
[CmdletBinding(SupportsShouldProcess)]
param(
    [switch]$Show,      # print the commands too
    [switch]$Apply,     # run the settings named with -Only
    [string[]]$Only     # settings by number
)

$settings = @(
    @{ Id = '2.4'; Title = '(Host image profile acceptance level must be PartnerSupported or higher (Automated)'; Why = 'it has a value to fill in; it changes a live service and can use example names'; Code = @'
# Set the Software AcceptanceLevel for each host<span>
Foreach ($VMHost in Get-VMHost ) {
 $ESXCli = Get-EsxCli -VMHost $VMHost
 $ESXCli.software.acceptance.Set("PartnerSupported")
}
'@ }
    @{ Id = '2.6'; Title = 'Host must have reliable time synchronization sources (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
# Set the NTP Settings for all hosts
# If an internal NTP server is used, replace pool.ntp.org with
# the IP address or the Fully Qualified Domain Name (FQDN) of the internal NTP server
$NTPServers = "pool.ntp.org", "pool2.ntp.org"
Get-VMHost | Add-VmHostNtpServer $NTPServers
'@ }
    @{ Id = '2.9'; Title = 'Host must not suppress warnings about unmitigated hyperthreading vulnerabilities (Manual)'; Why = 'CIS marks it as Manual; it changes a live service and can use example names'; Code = @'
Set-AdvancedSetting -Value 0 -Confirm:$false
'@ }
    @{ Id = '2.10'; Title = 'Host must restrict inter-VM transparent page sharing (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
Get-VMHost | Get-AdvancedSetting -Name Mem.ShareForceSalting | Set-AdvancedSetting -Value 2
'@ }
    @{ Id = '3.1'; Title = 'Host should deactivate SSH (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
# Set SSH to start manually rather than automatically for all hosts
Get-VMHost | Get-VMHostService | Where { $_.key -eq "TSM-SSH" } | Set-VMHostService -Policy Off
'@ }
    @{ Id = '3.2'; Title = 'Host must deactivate the ESXi shell (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
# Set the ESXi shell to start manually rather than automatically for all hosts
Get-VMHost | Get-VMHostService | Where { $_.key -eq "TSM" } | Set-VMHostService -Policy Off
'@ }
    @{ Id = '3.7'; Title = 'Host must automatically terminate idle DCUI sessions (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
Get-VMHost | Get-AdvancedSetting -Name UserVars.DcuiTimeOut | Set-AdvancedSetting -Value 600
'@ }
    @{ Id = '3.8'; Title = 'Host must automatically terminate idle shells (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
# Set Remove UserVars.ESXiShellInteractiveTimeOut to 300 on all hosts
Get-VMHost | Get-AdvancedSetting -Name 'UserVars.ESXiShellInteractiveTimeOut' | Set-AdvancedSetting -Value "300"
'@ }
    @{ Id = '3.9'; Title = 'Host must automatically deactivate shell services (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
# Set UserVars.ESXiShellTimeOut to 3600 on all hosts
Get-VMHost | Get-AdvancedSetting -Name 'UserVars.ESXiShellTimeOut' | Set-AdvancedSetting -Value "3600"
'@ }
    @{ Id = '3.11'; Title = 'Host must enforce password complexity (Manual)'; Why = 'CIS marks it as Manual; it changes a live service and can use example names'; Code = @'
Get-VMHOST | Get-AdvancedSetting -Name "Security.PasswordQualityControl" | Set-AdvancedSetting -Value "retry=3 min=disabled,disabled,disabled,disabled,15"
'@ }
    @{ Id = '3.12'; Title = 'Host must lock an account after a specified number of failed login attempts (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
Get-VMHost | Get-AdvancedSetting -Name Security.AccountLockFailures | Set-AdvancedSetting -Value 5
'@ }
    @{ Id = '3.13'; Title = 'Host must unlock accounts after a specified timeout period (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
Get-VMHost | Get-AdvancedSetting -Name Security.AccountUnlockTime | Set-AdvancedSetting -Value 900
'@ }
    @{ Id = '3.14'; Title = 'Host must configure the password history setting to restrict the reuse of passwords (Manual)'; Why = 'CIS marks it as Manual; it changes a live service and can use example names'; Code = @'
Get-VMHost | Get-AdvancedSetting Security.PasswordHistory | Set-AdvancedSetting -Value 5
'@ }
    @{ Id = '3.17'; Title = 'Host must automatically terminate idle host client sessions (Manual)'; Why = 'CIS marks it as Manual; it changes a live service and can use example names'; Code = @'
Get-VMHost | Get-AdvancedSetting -Name
'@ }
    @{ Id = '3.20'; Title = 'Host must enable lockdown mode (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
# Enable lockdown mode for each host
Get-VMHost | Foreach { $_.EnterLockdownMode() }
'@ }
    @{ Id = '4.1'; Title = 'Host must configure a persistent log location for all locally stored system logs (Manual)'; Why = 'CIS marks it as Manual; it has a value to fill in; it changes a live service and can use example names'; Code = @'
# Set Syslog.global.logDir for each host
Get-VMHost | Foreach { Set-AdvancedConfiguration -VMHost $_ -Name Syslog.global.logDir -Value "<NewLocation>" }
'@ }
    @{ Id = '4.2'; Title = 'Host must transmit system logs to a remote log collector (Automated)'; Why = 'it has a value to fill in; it changes a live service and can use example names'; Code = @'
# Set Syslog.global.logHost for each host
Get-VMHost | Foreach { Set-AdvancedSetting -VMHost $_ -Name Syslog.global.logHost -Value "<NewLocation>" }
'@ }
    @{ Id = '4.9'; Title = 'Host must transmit audit records to a remote log collector (Manual)'; Why = 'CIS marks it as Manual; it has a value to fill in; it changes a live service and can use example names'; Code = @'
# Set Syslog.global.logHost for each host
Get-VMHost | Foreach { Set-AdvancedSetting -VMHost $_ -Name Syslog.global.logHost -Value "<NewLocation>" }
'@ }
    @{ Id = '4.11'; Title = 'Host must use strict x509 verification for TLS-enabled remote logging endpoints (Manual)'; Why = 'CIS marks it as Manual; it changes a live service and can use example names'; Code = @'
Get-VMHost |
    Get-AdvancedSetting -Name "Syslog.global.certificate.strictX509Compliance" |
    Set-AdvancedSetting -Value $true -Confirm:$false

Get-VMHost |
    Get-AdvancedSetting -Name "Syslog.global.certificate.strictX509Compliance"
'@ }
    @{ Id = '5.3'; Title = 'Host must restrict use of the dvFilter network API (Manual)'; Why = 'CIS marks it as Manual; it changes a live service and can use example names'; Code = @'
# Set Net.DVFilterBindIpAddress to null on all hosts
Get-VMHost HOST1 | Foreach { Set-AdvancedSetting -VMHost $_ -Name Net.DVFilterBindIpAddress -IPValue "" }
'@ }
    @{ Id = '5.4'; Title = 'Host must filter Bridge Protocol Data Unit (BPDU) packets (Manual)'; Why = 'CIS marks it as Manual; it changes a live service and can use example names'; Code = @'
Get-VMHost | Get-AdvancedSetting -Name Net.BlockGuestBPDU | Set-AdvancedSetting -Value 1 -Confirm:$false.
'@ }
    @{ Id = '6.1.1'; Title = 'Host CIM services, if enabled, must limit access (Manual)'; Why = 'CIS marks it as Manual; it has a value to fill in; it changes a live service and can use example names'; Code = @'
# Create a new host user account -Host Local connection required-
New-VMHostAccount -ID ServiceUser -Password <password> -UserAccount
'@ }
    @{ Id = '6.3.1'; Title = 'Host iSCSI client, if enabled, must employ bidirectional/mutual CHAP authentication (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
# Set the Chap settings for the Iscsi Adapter
Get-VMHost | Get-VMHostHba | Where {$_.Type -eq "Iscsi"} | Set-VMHostHba # Use desired parameters here
'@ }
    @{ Id = '6.4.1'; Title = 'Host SNMP services, if enabled, must limit access (Manual)'; Why = 'CIS marks it as Manual; it has a value to fill in; it changes a live service and can use example names'; Code = @'
# Update the host SNMP Configuration (single host connection required)
Get-VmHostSNMP | Set-VMHostSNMP -Enabled:$true -ReadOnlyCommunity '<secret>'
'@ }
    @{ Id = '7.2'; Title = 'Virtual machines must require encryption for vMotion (Manual)'; Why = 'CIS marks it as Manual; it changes a live service and can use example names'; Code = @'
$VMview = Get-VM -Name $VM | Get-View
$ConfigSpec = New-Object VMware.Vim.VirtualMachineConfigSpec
$ConfigSpec.MigrateEncryption = New-Object VMware.Vim.VirtualMachineConfigSpecEncryptedVMotionModes
$ConfigSpec.MigrateEncryption = "required"
$VMview.ReconfigVM_Task($ConfigSpec)
'@ }
    @{ Id = '7.3'; Title = 'Virtual machines must require encryption for Fault Tolerance (Manual)'; Why = 'CIS marks it as Manual; it changes a live service and can use example names'; Code = @'
$VMview = Get-VM -Name $VM | Get-View
$ConfigSpec = New-Object VMware.Vim.VirtualMachineConfigSpec
$ConfigSpec.FtEncryptionMode = New-object VMware.Vim.VirtualMachineConfigSpecEncryptedFtModes
$ConfigSpec.FtEncryptionMode = "ftEncryptionRequired"
$VMview.ReconfigVM_Task($ConfigSpec)
'@ }
    @{ Id = '7.5'; Title = 'Virtual machines must be configured to lock when the last console connection is closed (Manual)'; Why = 'CIS marks it as Manual; it changes a live service and can use example names'; Code = @'
Get-VM -Name $VM | New-AdvancedSetting -Name tools.guest.desktop.autolock $True

Get-VM | get-AdvancedSetting -Name tools.guest.desktop.autolock | set-advancedsetting -Value $True
'@ }
    @{ Id = '7.6'; Title = 'Virtual machines must limit console sharing. (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "RemoteDisplay.maxConnections" -value 1

# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "RemoteDisplay.maxConnections" -value 1 -Force
'@ }
    @{ Id = '7.7'; Title = 'Virtual machines must limit PCI/PCIe device passthrough functionality (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "pciPassthru*.present" -value "false"
'@ }
    @{ Id = '7.8'; Title = 'Ensure unauthorized modification and disconnection of devices is disabled (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.device.edit.disable" -value $true
'@ }
    @{ Id = '7.9'; Title = 'Virtual machines must prevent unauthorized connection of devices (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.device.connectable.disable" -value $true
'@ }
    @{ Id = '7.12'; Title = 'Virtual machines must remove unnecessary USB/XHCI devices (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
# Remove all USB Devices attached to VMs
Get-VM | Get-USBDevice | Remove-USBDevice
'@ }
    @{ Id = '7.13'; Title = 'Virtual machines must remove unnecessary serial port devices (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
# In this Example you will need to add the functions from this post: http://blogs.vmware.com/vipowershell/2012/05/working-with-vm-devices-in-powercli.html
# Remove all Serial Ports attached to VMs
Get-VM | Get-SerialPort | Remove-SerialPort
'@ }
    @{ Id = '7.14'; Title = 'Virtual machines must remove unnecessary parallel port devices (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
# In this Example you will need to add the functions from this post: http://blogs.vmware.com/vipowershell/2012/05/working-with-vm-devices-in-powercli.html
# Remove all Parallel Ports attached to VMs
Get-VM | Get-ParallelPort | Remove-ParallelPort
'@ }
    @{ Id = '7.16'; Title = 'Virtual machines must remove unnecessary floppy devices (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
# Remove all Floppy drives attached to VMs
Get-VM | Get-FloppyDrive | Remove-FloppyDrive
'@ }
    @{ Id = '7.17'; Title = 'Virtual machines must deactivate console drag and drop operations (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
# Add the setting to all VMs
Get-VM -Name $VM | Remove-AdvancedSetting -Name isolation.tools.dnd.disable
'@ }
    @{ Id = '7.18'; Title = 'Virtual machines must deactivate console copy operations (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.copy.disable" -value $true
'@ }
    @{ Id = '7.19'; Title = 'Virtual machines must deactivate console paste operations (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.paste.disable" -value $true
'@ }
    @{ Id = '7.21'; Title = 'Virtual machines must deactivate virtual disk shrinking operations (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.diskShrink.disable" -value $true
'@ }
    @{ Id = '7.22'; Title = 'Virtual machines must deactivate virtual disk wiping operations (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.diskWiper.disable" -value $true
'@ }
    @{ Id = '7.24'; Title = 'Virtual machines must not be able to obtain host information from the hypervisor (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "tools.guestlib.enableHostInfo" -value $false
'@ }
    @{ Id = '7.26'; Title = 'Virtual machines must limit the number of retained diagnostic logs (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "log.keepOld" -value "10"
'@ }
    @{ Id = '7.27'; Title = 'Virtual machines must limit the size of diagnostic logs (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "log.rotateSize" -value "1024000"
'@ }
)

# -Only 1.1,1.2 arrives as one text when the script is started with powershell -File
$chosen = @($Only -split ',' | ForEach-Object { $_.Trim() } | Where-Object { $_ })
foreach ($id in $chosen) {
    if (@($settings | ForEach-Object { $_.Id }) -notcontains $id) { Write-Warning ('There is no setting ' + $id + ' in this script') }
}
if ($Apply -and $chosen.Count -eq 0) {
    Write-Warning 'Every setting here needs a review first. Name the ones to run: -Apply -Only 1.1,1.2'
    exit 2
}
$done = 0; $failed = 0; $listed = 0
foreach ($s in $settings) {
    if ($chosen.Count -gt 0 -and $chosen -notcontains $s.Id) { continue }
    if (-not $Apply) {
        $listed++
        Write-Host ('[review] ' + $s.Id + ' ' + $s.Title + ' - ' + $s.Why)
        if ($Show) { $s.Code -split "`r?`n" | ForEach-Object { Write-Host ('      ' + $_) } }
        continue
    }
    if ($s.Code -match "<'?[A-Za-z][^<>\r\n]*>") {
        $failed++; Write-Warning ($s.Id + ' not run: first replace ' + $Matches[0] + ' in this script'); continue
    }
    $tokens = $null; $problems = $null
    [void][System.Management.Automation.Language.Parser]::ParseInput($s.Code, [ref]$tokens, [ref]$problems)
    if ($problems.Count -gt 0) {
        $failed++; Write-Warning ($s.Id + ' not run: the commands are not complete, see remediation.md. ' + $problems[0].Message); continue
    }
    if (-not $PSCmdlet.ShouldProcess($s.Id + ' ' + $s.Title, $s.Code)) { continue }
    try {
        $ErrorActionPreference = 'Stop'
        & ([scriptblock]::Create($s.Code)) | Out-Host
        $done++; Write-Host ('[done] ' + $s.Id + ' ' + $s.Title)
    }
    catch { $failed++; Write-Warning ($s.Id + ' failed: ' + $_.Exception.Message) }
    finally { $ErrorActionPreference = 'Continue' }
}
if ($Apply) { Write-Host ([string]$done + ' done, ' + $failed + ' failed.') }
else { Write-Host ([string]$listed + ' settings to review. Nothing was changed.') }
if ($failed -gt 0) { exit 1 }
