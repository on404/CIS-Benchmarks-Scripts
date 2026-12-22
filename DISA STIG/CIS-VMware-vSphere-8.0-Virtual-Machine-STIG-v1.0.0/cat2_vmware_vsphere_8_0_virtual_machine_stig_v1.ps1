#Requires -Version 5.1
<#
  CIS VMware vSphere 8.0 Virtual Machine STIG Benchmark v1.0.0 - CAT II
  The commands from the benchmark, one setting at a time. Nothing changes without -Apply.
  List the settings:             .\cat2_vmware_vsphere_8_0_virtual_machine_stig_v1.ps1
  List them with the commands:   .\cat2_vmware_vsphere_8_0_virtual_machine_stig_v1.ps1 -Show
  Preview settings:              .\cat2_vmware_vsphere_8_0_virtual_machine_stig_v1.ps1 -Apply -Only 1.4,1.5 -WhatIf
  Run settings by number:        .\cat2_vmware_vsphere_8_0_virtual_machine_stig_v1.ps1 -Apply -Only 1.4,1.5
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
    @{ Id = '1.4'; Title = 'VMCH-80-000193 Virtual machines (VMs) must have virtual disk shrinking disabled. (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Get-VM "VM Name" | Get-AdvancedSetting -Name isolation.tools.diskShrink.disable |
Set-AdvancedSetting -Value true
'@ }
    @{ Id = '1.5'; Title = 'VMCH-80-000194 Virtual machines (VMs) must have virtual disk wiping disabled. (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Get-VM "VM Name" | Get-AdvancedSetting -Name isolation.tools.diskWiper.disable |
Set-AdvancedSetting -Value true
'@ }
    @{ Id = '1.6'; Title = 'VMCH-80-000195 Virtual machines (VMs) must limit console sharing. (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Get-VM "VM Name" | Get-AdvancedSetting -Name RemoteDisplay.maxConnections |
Set-AdvancedSetting -Value 1
'@ }
    @{ Id = '1.8'; Title = 'VMCH-80-000197 Virtual machines (VMs) must prevent unauthorized removal, connection, and modification of devices. (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Get-VM "VM Name" | Get-AdvancedSetting -Name isolation.device.connectable.disable | Set-AdvancedSetting -Value true
'@ }
    @{ Id = '1.9'; Title = 'VMCH-80-000198 Virtual machines (VMs) must not be able to obtain host information from the hypervisor. (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Get-VM "VM Name" | Get-AdvancedSetting -Name tools.guestlib.enableHostInfo | Set-AdvancedSetting -Value false
'@ }
    @{ Id = '1.12'; Title = 'VMCH-80-000201 Virtual machines (VMs) must be configured to lock when the last console connection is closed. (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Get-VM "VM Name" | Get-AdvancedSetting -Name tools.guest.desktop.autolock | Set-AdvancedSetting -Value true
'@ }
    @{ Id = '1.14'; Title = 'VMCH-80-000203 Virtual machines (VMs) must enable encryption for vMotion. (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
$spec = New-Object VMware.Vim.VirtualMachineConfigSpec
'@ }
    @{ Id = '1.15'; Title = 'VMCH-80-000205 Virtual machines (VMs) must configure log size. (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Get-VM "VM Name" | Get-AdvancedSetting -Name log.rotateSize | Set-AdvancedSetting -Value 2048000
'@ }
    @{ Id = '1.16'; Title = 'VMCH-80-000204 Virtual machines (VMs) must enable encryption for Fault Tolerance. (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
$spec = New-Object VMware.Vim.VirtualMachineConfigSpec
'@ }
    @{ Id = '1.17'; Title = 'VMCH-80-000206 Virtual machines (VMs) must configure log retention. (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Get-VM "VM Name" | Get-AdvancedSetting -Name log.keepOld | Set-AdvancedSetting -Value 10
'@ }
    @{ Id = '1.18'; Title = 'VMCH-80-000207 Virtual machines (VMs) must enable logging. (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
$spec = New-Object VMware.Vim.VirtualMachineConfigSpec
'@ }
    @{ Id = '1.19'; Title = 'VMCH-80-000208 Virtual machines (VMs) must not use independent, nonpersistent disks. (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Get-VM "VM Name" | Get-HardDisk | Set-HardDisk -Persistence IndependentPersistent
Get-VM "VM Name" | Get-HardDisk | Set-HardDisk -Persistence Persistent
'@ }
    @{ Id = '1.20'; Title = 'VMCH-80-000209 Virtual machines (VMs) must remove unneeded floppy devices. (Manual)'; Why = 'CIS marks it as Manual; it changes a live service and can use example names'; Code = @'
Get-VM "VM Name" | Get-FloppyDrive | Remove-FloppyDrive
'@ }
    @{ Id = '1.22'; Title = 'VMCH-80-000211 Virtual machines (VMs) must remove unneeded parallel devices. (Manual)'; Why = 'CIS marks it as Manual; it changes a live service and can use example names'; Code = @'
$pport = (Get-VM -Name ).ExtensionData.Config.Hardware.Device | Where {$_.DeviceInfo.Label -match "Parallel"}
$spec = New-Object VMware.Vim.VirtualMachineConfigSpec
'@ }
    @{ Id = '1.24'; Title = 'VMCH-80-000213 Virtual machines (VMs) must remove unneeded USB devices. (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Get-VM "VM Name" | Get-USBDevice | Remove-USBDevice
'@ }
    @{ Id = '1.25'; Title = 'VMCH-80-000214 Virtual machines (VMs) must disable DirectPath I/O devices when not required. (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Get-VM "VM Name" | Get-PassthroughDevice | Remove-PassthroughDevice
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
