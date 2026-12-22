#Requires -Version 5.1
<#
  CIS VMware vSphere 7.0 Virtual Machine STIG Benchmark v1.0.0 - CAT III
  The commands from the benchmark, one setting at a time. Nothing changes without -Apply.
  List the settings:             .\cat3_vmware_vsphere_7_0_virtual_machine_stig_v1.ps1
  List them with the commands:   .\cat3_vmware_vsphere_7_0_virtual_machine_stig_v1.ps1 -Show
  Preview settings:              .\cat3_vmware_vsphere_7_0_virtual_machine_stig_v1.ps1 -Apply -Only 1.1,1.2 -WhatIf
  Run settings by number:        .\cat3_vmware_vsphere_7_0_virtual_machine_stig_v1.ps1 -Apply -Only 1.1,1.2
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
    @{ Id = '1.1'; Title = 'VMCH-70-000001 Copy operations must be disabled on the virtual machine (VM). (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Get-VM "VM Name" | New-AdvancedSetting -Name isolation.tools.copy.disable -Value true
Get-VM "VM Name" | Get-AdvancedSetting -Name isolation.tools.copy.disable | Set-AdvancedSetting -Value true
'@ }
    @{ Id = '1.2'; Title = 'VMCH-70-000002 Drag and drop operations must be disabled on the virtual machine (VM). (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Get-VM "VM Name" | New-AdvancedSetting -Name isolation.tools.dnd.disable -Value true
Get-VM "VM Name" | Get-AdvancedSetting -Name isolation.tools.dnd.disable | Set-AdvancedSetting -Value true
'@ }
    @{ Id = '1.3'; Title = 'VMCH-70-000003 Paste operations must be disabled on the virtual machine (VM). (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Get-VM "VM Name" | New-AdvancedSetting -Name isolation.tools.paste.disable -Value true
Get-VM "VM Name" | Get-AdvancedSetting -Name isolation.tools.paste.disable | Set-AdvancedSetting -Value true
'@ }
    @{ Id = '1.9'; Title = 'VMCH-70-000009 Unauthorized CD/DVD devices must be disconnected on the virtual machine (VM). (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Get-VM "VM Name" | Get-CDDrive | Set-CDDrive -NoMedia
'@ }
    @{ Id = '1.14'; Title = 'VMCH-70-000015 Informational messages from the virtual machine to the VMX file must be limited on the virtual machine (VM). (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Get-VM "VM Name" | New-AdvancedSetting -Name tools.setInfo.sizeLimit -Value 1048576
Get-VM "VM Name" | Get-AdvancedSetting -Name tools.setInfo.sizeLimit | Set-AdvancedSetting -Value 1048576
'@ }
    @{ Id = '1.17'; Title = 'VMCH-70-000018 Shared salt values must be disabled on the virtual machine (VM). (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Get-VM "VM Name" | Get-AdvancedSetting -Name sched.mem.pshare.salt | Remove-AdvancedSetting
'@ }
    @{ Id = '1.18'; Title = 'VMCH-70-000019 Access to virtual machines (VMs) through the "dvfilter" network Application Programming Interface (API) must be controlled. (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Get-VM "VM Name" | Get-AdvancedSetting -Name ethernetX.filterY.name | Remove-AdvancedSetting
'@ }
    @{ Id = '1.22'; Title = 'VMCH-70-000023 All 3D features on the virtual machine (VM) must be disabled when not required. (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Get-VM "VM Name" | New-AdvancedSetting -Name mks.enable3d -Value false
Get-VM "VM Name" | Get-AdvancedSetting -Name mks.enable3d | Set-AdvancedSetting -Value false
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
