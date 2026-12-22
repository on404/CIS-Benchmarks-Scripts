#Requires -Version 5.1
<#
  CIS VMware ESXi 6.7 Benchmark v1.2.0 (archived) - Level 2
  The commands from the benchmark, one setting at a time. Nothing changes without -Apply.
  List the settings:             .\l2_vmware_esxi_6_7_v1.ps1
  List them with the commands:   .\l2_vmware_esxi_6_7_v1.ps1 -Show
  Preview settings:              .\l2_vmware_esxi_6_7_v1.ps1 -Apply -Only 1.4,5.2 -WhatIf
  Run settings by number:        .\l2_vmware_esxi_6_7_v1.ps1 -Apply -Only 1.4,5.2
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
    @{ Id = '1.4'; Title = 'Ensure the default value of individual salt per vm is configured (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
Get-VMHost | Get-AdvancedSetting -Name Mem.ShareForceSalting | Set-AdvancedSetting -Value 2
'@ }
    @{ Id = '5.2'; Title = 'Ensure DCUI is disabled (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
# Set DCUI to start manually rather than automatically for all hosts
Get-VMHost | Get-VMHostService | Where { $_.key -eq "DCUI" } | Set-VMHostService -Policy Off
'@ }
    @{ Id = '8.1.2'; Title = 'Ensure only one remote console connection is permitted to a VM at any time (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "RemoteDisplay.maxConnections" -value 1

# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "RemoteDisplay.maxConnections" -value 1 -Force
'@ }
    @{ Id = '8.2.2'; Title = 'Ensure unnecessary CD/DVD devices are disconnected (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
# Remove all CD/DVD Drives attached to VMs
Get-VM | Get-CDDrive | Remove-CDDrive
'@ }
    @{ Id = '8.4.2'; Title = 'Ensure Autologon is disabled (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.ghi.autologon.disable" -value $true
'@ }
    @{ Id = '8.4.3'; Title = 'Ensure BIOS BBS is disabled (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.bios.bbs.disable" -value $true
'@ }
    @{ Id = '8.4.4'; Title = 'Ensure Guest Host Interaction Protocol Handler is set to disabled (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.ghi.protocolhandler.info.disable" -value $true
'@ }
    @{ Id = '8.4.5'; Title = 'Ensure Unity Taskbar is disabled (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.unity.taskbar.disable" -value $true
'@ }
    @{ Id = '8.4.6'; Title = 'Ensure Unity Active is disabled (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.unityActive.disable" -value $True
'@ }
    @{ Id = '8.4.7'; Title = 'Ensure Unity Window Contents is disabled (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.unity.windowContents.disable" -value $True
'@ }
    @{ Id = '8.4.8'; Title = 'Ensure Unity Push Update is disabled (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.unity.push.update.disable" -value $true
'@ }
    @{ Id = '8.4.9'; Title = 'Ensure Drag and Drop Version Get is disabled (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.vmxDnDVersionGet.disable" -value $true
'@ }
    @{ Id = '8.4.10'; Title = 'Ensure Drag and Drop Version Set is disabled (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.guestDnDVersionSet.disable" -value $true
'@ }
    @{ Id = '8.4.11'; Title = 'Ensure Shell Action is disabled (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.ghi.host.shellAction.disable" -value $true
'@ }
    @{ Id = '8.4.12'; Title = 'Ensure Request Disk Topology is disabled (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.dispTopoRequest.disable" -value $true
'@ }
    @{ Id = '8.4.13'; Title = 'Ensure Trash Folder State is disabled (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.trashFolderState.disable" -value $true
'@ }
    @{ Id = '8.4.14'; Title = 'Ensure Guest Host Interaction Tray Icon is disabled (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.ghi.trayicon.disable" -value $true
'@ }
    @{ Id = '8.4.15'; Title = 'Ensure Unity is disabled (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.unity.disable" -value $true
'@ }
    @{ Id = '8.4.16'; Title = 'Ensure Unity Interlock is disabled (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.unityInterlockOperation.disable" -value $true
'@ }
    @{ Id = '8.4.17'; Title = 'Ensure GetCreds is disabled (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.getCreds.disable" -value $true
'@ }
    @{ Id = '8.4.18'; Title = 'Ensure Host Guest File System Server is disabled (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.hgfsServerSet.disable" -value $true
'@ }
    @{ Id = '8.4.19'; Title = 'Ensure Guest Host Interaction Launch Menu is disabled (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.ghi.launchmenu.change" -value $true
'@ }
    @{ Id = '8.4.20'; Title = 'Ensure memSchedFakeSampleStats is disabled (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.memSchedFakeSampleStats.disable" -value $true
'@ }
    @{ Id = '8.4.26'; Title = 'Ensure all but VGA mode on virtual machines is disabled (Manual)'; Why = 'CIS marks it as Manual; it changes a live service and can use example names'; Code = @'
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "svga.vgaOnly" -value $true
'@ }
    @{ Id = '8.5.2'; Title = 'Ensure hardware-based 3D acceleration is disabled (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "mks.enable3d" -value $false
'@ }
    @{ Id = '8.6.1'; Title = 'Ensure nonpersistent disks are limited (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
#Add the parameters for the following cmdlet to set the VM Disk Type:
Get-VM  | Get-HardDisk | Set-HardDisk
'@ }
    @{ Id = '8.7.1'; Title = 'Ensure VIX messages from the VM are disabled (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.vixMessage.disable" -value $true
'@ }
    @{ Id = '8.7.3'; Title = 'Ensure host information is not sent to guests (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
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
