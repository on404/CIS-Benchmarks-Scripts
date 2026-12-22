#Requires -Version 5.1
<#
  CIS VMware ESXi 5.5 Benchmark v1.2.0 (archived) - Level 2
  The commands from the benchmark, one setting at a time. Nothing changes without -Apply.
  List the settings:             .\l2_vmware_esxi_5_5_v1.ps1
  List them with the commands:   .\l2_vmware_esxi_5_5_v1.ps1 -Show
  Preview settings:              .\l2_vmware_esxi_5_5_v1.ps1 -Apply -Only 5.1,8.1.2 -WhatIf
  Run settings by number:        .\l2_vmware_esxi_5_5_v1.ps1 -Apply -Only 5.1,8.1.2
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
    @{ Id = '5.1'; Title = 'Disable DCUI to prevent local administrative control (Scored)'; Why = 'it changes a live service and can use example names'; Code = @'
# Set DCUI to start manually rather than automatic for all hosts
Get-VMHost | Get-VMHostService | Where { $_.key -eq "DCUI" } | Set-VMHostService -
Policy Off
'@ }
    @{ Id = '8.1.2'; Title = 'Limit sharing of console connections (Scored)'; Why = 'it changes a live service and can use example names'; Code = @'
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "RemoteDisplay.maxConnections" -value 1
'@ }
    @{ Id = '8.2.1'; Title = 'Disconnect unauthorized devices - Floppy Devices (Scored)'; Why = 'it changes a live service and can use example names'; Code = @'
# Remove all Floppy drives attached to VMs
Get-VM | Get-FloppyDrive | Remove-FloppyDrive
'@ }
    @{ Id = '8.2.2'; Title = 'Disconnect unauthorized devices - CD/DVD Devices (Scored)'; Why = 'it changes a live service and can use example names'; Code = @'
# Remove all CD/DVD Drives attached to VMs
Get-VM | Get-CDDrive | Remove-CDDrive
'@ }
    @{ Id = '8.2.3'; Title = 'Disconnect unauthorized devices - Parallel Devices (Scored)'; Why = 'it changes a live service and can use example names'; Code = @'
# In this Example you will need to add the functions from this post: http://blogs.vmware.com/vipowershell/2012/05/working-with-vm-devices-in-powercli.html
# Remove all Parallel Ports attached to VMs
Get-VM | Get-ParallelPort | Remove-ParallelPort
'@ }
    @{ Id = '8.2.4'; Title = 'Disconnect unauthorized devices - Serial Devices (Scored)'; Why = 'it changes a live service and can use example names'; Code = @'
# In this Example you will need to add the functions from this post: http://blogs.vmware.com/vipowershell/2012/05/working-with-vm-devices-in-powercli.html
# Remove all Serial Ports attached to VMs
Get-VM | Get-SerialPort | Remove-SerialPort
'@ }
    @{ Id = '8.2.5'; Title = 'Disconnect unauthorized devices - USB Devices (Scored)'; Why = 'it changes a live service and can use example names'; Code = @'
# Remove all USB Devices attached to VMs
Get-VM | Get-USBDevice | Remove-USBDevice
'@ }
    @{ Id = '8.4.5'; Title = 'Disable Autologon (Scored)'; Why = 'it changes a live service and can use example names'; Code = @'
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.ghi.autologon.disable" -value
$true
'@ }
    @{ Id = '8.4.6'; Title = 'Disable BIOS BBS (Scored)'; Why = 'it changes a live service and can use example names'; Code = @'
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.bios.bbs.disable" -value $true
'@ }
    @{ Id = '8.4.7'; Title = 'Disable Guest Host Interaction Protocol Handler (Scored)'; Why = 'it changes a live service and can use example names'; Code = @'
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.ghi.protocolhandler.info.disable" -value $true
'@ }
    @{ Id = '8.4.8'; Title = 'Disable Unity Taskbar (Scored)'; Why = 'it changes a live service and can use example names'; Code = @'
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.unity.taskbar.disable" -value
$true
'@ }
    @{ Id = '8.4.9'; Title = 'Disable Unity Active (Scored)'; Why = 'it changes a live service and can use example names'; Code = @'
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.unityActive.disable" -value $True
'@ }
    @{ Id = '8.4.10'; Title = 'Disable Unity Window Contents (Scored)'; Why = 'it changes a live service and can use example names'; Code = @'
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.unity.windowContents.disable" -
value $True
'@ }
    @{ Id = '8.4.11'; Title = 'Disable Unity Push Update (Scored)'; Why = 'it changes a live service and can use example names'; Code = @'
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.unity.push.update.disable" -value
$true
'@ }
    @{ Id = '8.4.12'; Title = 'Disable Drag and Drop Version Get (Scored)'; Why = 'it changes a live service and can use example names'; Code = @'
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.vmxDnDVersionGet.disable" -value
$true
'@ }
    @{ Id = '8.4.13'; Title = 'Disable Drag and Drop Version Set (Scored)'; Why = 'it changes a live service and can use example names'; Code = @'
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.guestDnDVersionSet.disable" -value
$true
'@ }
    @{ Id = '8.4.14'; Title = 'Disable Shell Action (Scored)'; Why = 'it changes a live service and can use example names'; Code = @'
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.ghi.host.shellAction.disable" -value
$true
'@ }
    @{ Id = '8.4.15'; Title = 'Disable Request Disk Topology (Scored)'; Why = 'it changes a live service and can use example names'; Code = @'
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.dispTopoRequest.disable" -value
$true
'@ }
    @{ Id = '8.4.16'; Title = 'Disable Trash Folder State (Scored)'; Why = 'it changes a live service and can use example names'; Code = @'
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.trashFolderState.disable" -value
$true
'@ }
    @{ Id = '8.4.17'; Title = 'Disable Guest Host Interaction Tray Icon (Scored)'; Why = 'it changes a live service and can use example names'; Code = @'
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.ghi.trayicon.disable" -value $true
'@ }
    @{ Id = '8.4.18'; Title = 'Disable Unity (Scored)'; Why = 'it changes a live service and can use example names'; Code = @'
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.unity.disable" -value $true
'@ }
    @{ Id = '8.4.19'; Title = 'Disable Unity Interlock (Scored)'; Why = 'it changes a live service and can use example names'; Code = @'
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.unityInterlockOperation.disable" -
value $true
'@ }
    @{ Id = '8.4.20'; Title = 'Disable GetCreds (Scored)'; Why = 'it changes a live service and can use example names'; Code = @'
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.getCreds.disable" -value $true
'@ }
    @{ Id = '8.4.21'; Title = 'Disable Host Guest File System Server (Scored)'; Why = 'it changes a live service and can use example names'; Code = @'
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.hgfsServerSet.disable" -value
$true
'@ }
    @{ Id = '8.4.22'; Title = 'Disable Guest Host Interaction Launch Menu (Scored)'; Why = 'it changes a live service and can use example names'; Code = @'
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.ghi.launchmenu.change" -value
$true
'@ }
    @{ Id = '8.4.23'; Title = 'Disable memSchedFakeSampleStats (Scored)'; Why = 'it changes a live service and can use example names'; Code = @'
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.memSchedFakeSampleStats.disable" -
value $true
'@ }
    @{ Id = '8.4.29'; Title = 'Disable all but VGA mode on virtual machines. (Not Scored)'; Why = 'CIS marks it as Manual; it changes a live service and can use example names'; Code = @'
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "svga.vgaOnly" -value $true
'@ }
    @{ Id = '8.6.1'; Title = 'Avoid using nonpersistent disks (Scored)'; Why = 'it changes a live service and can use example names'; Code = @'
#Alter the parameters for the following cmdlet to set the VM Disk Type:
Get-VM | Get-HardDisk | Set-HardDisk
'@ }
    @{ Id = '8.7.1'; Title = 'Disable VIX messages from the VM (Scored)'; Why = 'it changes a live service and can use example names'; Code = @'
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.vixMessage.disable" -value $true
'@ }
    @{ Id = '8.7.3'; Title = 'Do not send host information to guests (Scored)'; Why = 'it changes a live service and can use example names'; Code = @'
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "tools.guestlib.enableHostInfo" -value $false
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
