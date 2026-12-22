#Requires -Version 5.1
<#
  CIS VMware ESXi 8.0 Benchmark v1.4.0 (archived) - Level 2
  The commands from the benchmark, one setting at a time. Nothing changes without -Apply.
  List the settings:             .\l2_vmware_esxi_8_0_v1.ps1
  List them with the commands:   .\l2_vmware_esxi_8_0_v1.ps1 -Show
  Preview settings:              .\l2_vmware_esxi_8_0_v1.ps1 -Apply -Only 2.12,3.21 -WhatIf
  Run settings by number:        .\l2_vmware_esxi_8_0_v1.ps1 -Apply -Only 2.12,3.21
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
    @{ Id = '2.12'; Title = 'Host must enable volatile key destruction (Manual)'; Why = 'CIS marks it as Manual; it changes a live service and can use example names'; Code = @'
Get-VMHost | Get-AdvancedSetting -Name Mem.MemEagerZero | Set-AdvancedSetting -Value 1 -Confirm:$false
'@ }
    @{ Id = '3.21'; Title = 'Host should enable strict lockdown mode (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
# Enable lockdown mode for each host
Get-VMHost | Foreach { $_.EnterLockdownMode() }
'@ }
    @{ Id = '7.1'; Title = 'Virtual machines must enable Secure Boot (Manual)'; Why = 'CIS marks it as Manual; it changes a live service and can use example names'; Code = @'
$VMobj = (Get-VM -Name $VM)
$ConfigSpec = New-Object VMware.Vim.VirtualMachineConfigSpec
$bootOptions = New-Object VMware.Vim.VirtualMachineBootOptions
$bootOptions.EfiSecureBootEnabled = $true
$ConfigSpec.BootOptions = $bootOptions
$task = $VMobj.ExtensionData.ReconfigVM_Task($ConfigSpec)
'@ }
    @{ Id = '7.4'; Title = 'Virtual machines should deactivate 3D graphics features when not required (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
Get-VM -Name $VM | Get-AdvancedSetting mks.enable3d | Set-AdvancedSetting -Value FALSE
'@ }
    @{ Id = '7.15'; Title = 'Virtual machines must remove unnecessary CD/DVD devices (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
# Remove all CD/DVD Drives attached to VMs
Get-VM | Get-CDDrive | Remove-CDDrive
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
