#Requires -Version 5.1
<#
  CIS VMware vSphere 7.0 Virtual Machine STIG Benchmark v1.0.0 - CAT II
  The commands from the benchmark, one setting at a time. Nothing changes without -Apply.
  List the settings:             .\cat2_vmware_vsphere_7_0_virtual_machine_stig_v1.ps1
  List them with the commands:   .\cat2_vmware_vsphere_7_0_virtual_machine_stig_v1.ps1 -Show
  Preview settings:              .\cat2_vmware_vsphere_7_0_virtual_machine_stig_v1.ps1 -Apply -Only 1.4,1.5 -WhatIf
  Run settings by number:        .\cat2_vmware_vsphere_7_0_virtual_machine_stig_v1.ps1 -Apply -Only 1.4,1.5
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
    @{ Id = '1.4'; Title = 'VMCH-70-000004 Virtual disk shrinking must be disabled on the virtual machine (VM). (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Get-VM "VM Name" | New-AdvancedSetting -Name isolation.tools.diskShrink.disable -Value true
Get-VM "VM Name" | Get-AdvancedSetting -Name isolation.tools.diskShrink.disable |
Set-AdvancedSetting -Value true
'@ }
    @{ Id = '1.5'; Title = 'VMCH-70-000005 Virtual disk wiping must be disabled on the virtual machine (VM). (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Get-VM "VM Name" | New-AdvancedSetting -Name isolation.tools.diskWiper.disable -Value true
Get-VM "VM Name" | Get-AdvancedSetting -Name isolation.tools.diskWiper.disable |
Set-AdvancedSetting -Value true
'@ }
    @{ Id = '1.6'; Title = 'VMCH-70-000006 Independent, nonpersistent disks must not be used on the virtual machine (VM). (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Get-VM "VM Name" | Get-HardDisk | Set-HardDisk -Persistence IndependentPersistent
Get-VM "VM Name" | Get-HardDisk | Set-HardDisk -Persistence Persistent
'@ }
    @{ Id = '1.7'; Title = 'VMCH-70-000007 Host Guest File System (HGFS) file transfers must be disabled on the virtual machine (VM). (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Get-VM "VM Name" | New-AdvancedSetting -Name
Get-VM "VM Name" | Get-AdvancedSetting -Name isolation.tools.hgfsServerSet.disable | Set-AdvancedSetting -Value true
'@ }
    @{ Id = '1.8'; Title = 'VMCH-70-000008 Unauthorized floppy devices must be disconnected on the virtual machine (VM). (Manual)'; Why = 'CIS marks it as Manual; it changes a live service and can use example names'; Code = @'
Get-VM "VM Name" | Get-FloppyDrive | Remove-FloppyDrive
'@ }
    @{ Id = '1.12'; Title = 'VMCH-70-000012 Unauthorized USB devices must be disconnected on the virtual machine (VM). (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Get-VM "VM Name" | Get-USBDevice | Remove-USBDevice
'@ }
    @{ Id = '1.13'; Title = 'VMCH-70-000013 Console connection sharing must be limited on the virtual machine (VM). (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Get-VM "VM Name" | New-AdvancedSetting -Name RemoteDisplay.maxConnections -Value 1
Get-VM "VM Name" | Get-AdvancedSetting -Name RemoteDisplay.maxConnections |
Set-AdvancedSetting -Value 1
'@ }
    @{ Id = '1.15'; Title = 'VMCH-70-000016 Unauthorized removal, connection, and modification of devices must be prevented on the virtual machine (VM). (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Get-VM "VM Name" | New-AdvancedSetting -Name
Get-VM "VM Name" | Get-AdvancedSetting -Name isolation.device.connectable.disable | Set-AdvancedSetting -Value true
'@ }
    @{ Id = '1.16'; Title = 'VMCH-70-000017 The virtual machine (VM) must not be able to obtain host information from the hypervisor. (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Get-VM "VM Name" | New-AdvancedSetting -Name tools.guestlib.enableHostInfo -Value false
Get-VM "VM Name" | Get-AdvancedSetting -Name tools.guestlib.enableHostInfo | Set-AdvancedSetting -Value false
'@ }
    @{ Id = '1.21'; Title = 'VMCH-70-000022 The virtual machine (VM) guest operating system must be locked when the last console connection is closed. (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Get-VM "VM Name" | New-AdvancedSetting -Name tools.guest.desktop.autolock -Value true
Get-VM "VM Name" | Get-AdvancedSetting -Name tools.guest.desktop.autolock | Set-AdvancedSetting -Value true
'@ }
    @{ Id = '1.23'; Title = 'VMCH-70-000024 Encryption must be enabled for vMotion on the virtual machine (VM). (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
$spec = New-Object VMware.Vim.VirtualMachineConfigSpec
'@ }
    @{ Id = '1.24'; Title = 'VMCH-70-000025 Logging must be enabled on the virtual machine (VM). (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
$spec = New-Object VMware.Vim.VirtualMachineConfigSpec
'@ }
    @{ Id = '1.25'; Title = 'VMCH-70-000026 Log size must be configured properly on the virtual machine (VM). (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Get-VM "VM Name" | New-AdvancedSetting -Name log.rotateSize -Value 2048000
Get-VM "VM Name" | Get-AdvancedSetting -Name log.rotateSize | Set-AdvancedSetting -Value 2048000
'@ }
    @{ Id = '1.26'; Title = 'VMCH-70-000027 Log retention must be configured properly on the virtual machine (VM). (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Get-VM "VM Name" | New-AdvancedSetting -Name log.keepOld -Value 10
Get-VM "VM Name" | Get-AdvancedSetting -Name log.keepOld | Set-AdvancedSetting -Value 10
'@ }
    @{ Id = '1.27'; Title = 'VMCH-70-000028 DirectPath I/O must be disabled on the virtual machine (VM) when not required. (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Get-VM "VM Name" | Get-AdvancedSetting -Name pciPassthruX.present | Remove-AdvancedSetting
'@ }
    @{ Id = '1.28'; Title = 'VMCH-70-000029 Encryption must be enabled for Fault Tolerance on the virtual machine (VM). (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
$spec = New-Object VMware.Vim.VirtualMachineConfigSpec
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
