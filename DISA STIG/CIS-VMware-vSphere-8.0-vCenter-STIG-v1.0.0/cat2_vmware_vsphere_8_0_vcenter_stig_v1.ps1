#Requires -Version 5.1
<#
  CIS VMware vSphere 8.0 vCenter STIG Benchmark v1.0.0 - CAT II
  The commands from the benchmark, one setting at a time. Nothing changes without -Apply.
  List the settings:             .\cat2_vmware_vsphere_8_0_vcenter_stig_v1.ps1
  List them with the commands:   .\cat2_vmware_vsphere_8_0_vcenter_stig_v1.ps1 -Show
  Preview settings:              .\cat2_vmware_vsphere_8_0_vcenter_stig_v1.ps1 -Apply -Only 1.1,1.4 -WhatIf
  Run settings by number:        .\cat2_vmware_vsphere_8_0_vcenter_stig_v1.ps1 -Apply -Only 1.1,1.4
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
    @{ Id = '1.1'; Title = 'VCSA-80-000009 The vCenter Server must use DOD-approved encryption to protect the confidentiality of network sessions. (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Invoke-SetProfilesGlobalAsync -TlsProfilesGlobalSetSpec (Initialize-TlsProfilesGlobalSetSpec -VarProfile NIST_2024)
Invoke-GetTask -Task 66b247c2-fe02-4425-9338-
'@ }
    @{ Id = '1.4'; Title = 'VCSA-80-000034 The vCenter Server must produce audit records containing information to establish what type of events occurred. (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Get-AdvancedSetting -Entity -Name config.log.level | Set-AdvancedSetting -Value info
'@ }
    @{ Id = '1.31'; Title = 'VCSA-80-000267 The vCenter Server must disable the distributed virtual switch health check. (Manual)'; Why = 'CIS marks it as Manual; it has a value to fill in; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Get-View -ViewType DistributedVirtualSwitch | ?{($_.config.HealthCheckConfig | ?{$_.enable -notmatch "False"})}| %{$_.UpdateDVSHealthCheckConfig(@((New-Object Vmware.Vim.VMwareDVSVlanMtuHealthCheckConfig -property @{enable=0}),(New-Object Vmware.Vim.VMwareDVSTeamingHealthCheckConfig -property
'@ }
    @{ Id = '1.32'; Title = 'VCSA-80-000268 The vCenter Server must set the distributed port group Forged Transmits policy to "Reject". (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Get-VDSwitch | Get-VDSecurityPolicy | Set-VDSecurityPolicy -ForgedTransmits $false
Get-VDPortgroup | ?{$_.IsUplink -eq $false} | Get-VDSecurityPolicy | Set-VDSecurityPolicy -ForgedTransmits $false
'@ }
    @{ Id = '1.33'; Title = 'VCSA-80-000269 The vCenter Server must set the distributed port group Media Access Control (MAC) Address Change policy to "Reject". (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Get-VDSwitch | Get-VDSecurityPolicy | Set-VDSecurityPolicy -MacChanges $false
Get-VDPortgroup | ?{$_.IsUplink -eq $false} | Get-VDSecurityPolicy | Set-VDSecurityPolicy -MacChanges $false
'@ }
    @{ Id = '1.34'; Title = 'VCSA-80-000270 The vCenter Server must set the distributed port group Promiscuous Mode policy to "Reject". (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Get-VDSwitch | Get-VDSecurityPolicy | Set-VDSecurityPolicy -AllowPromiscuous $false
Get-VDPortgroup | ?{$_.IsUplink -eq $false} | Get-VDSecurityPolicy | Set-VDSecurityPolicy -AllowPromiscuous $false
'@ }
    @{ Id = '1.35'; Title = 'VCSA-80-000271 The vCenter Server must only send NetFlow traffic to authorized collectors. (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
$dvs = Get-VDSwitch dvswitch | Get-View
$spec = New-Object VMware.Vim.VMwareDVSConfigSpec
$pgs = Get-VDPortgroup | Get-View
$spec = New-Object VMware.Vim.DVPortgroupConfigSpec
'@ }
    @{ Id = '1.36'; Title = 'VCSA-80-000272 The vCenter Server must configure all port groups to a value other than that of the native virtual local area network (VLAN). (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Get-VDPortgroup "portgroup name" | Set-VDVlanConfiguration -VlanId "New VLAN"
'@ }
    @{ Id = '1.37'; Title = 'VCSA-80-000273 The vCenter Server must not configure VLAN Trunking unless Virtual Guest Tagging (VGT) is required and authorized. (Manual)'; Why = 'CIS marks it as Manual; it has a value to fill in; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Get-VDPortgroup "Portgroup Name" | Set-VDVlanConfiguration -VlanTrunkRange "<VLAN Range(s) comma separated>"
Get-VDPortgroup "Portgroup Name" | Set-VDVlanConfiguration -VlanId "<New VLAN>"
'@ }
    @{ Id = '1.38'; Title = 'VCSA-80-000275 The vCenter Server must configure the "vpxuser" auto-password to be changed every 30 days. (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Get-AdvancedSetting -Entity -Name VirtualCenter.VimPasswordExpirationInDays | Set-AdvancedSetting -Value 30
New-AdvancedSetting -Entity -Name VirtualCenter.VimPasswordExpirationInDays -Value 30
'@ }
    @{ Id = '1.39'; Title = 'VCSA-80-000276 The vCenter Server must configure the "vpxuser" password to meet length policy. (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Get-AdvancedSetting -Entity -Name config.vpxd.hostPasswordLength | Set-AdvancedSetting -Value 32
'@ }
    @{ Id = '1.40'; Title = 'VCSA-80-000274 The vCenter Server must not configure all port groups to virtual local area network (VLAN) values reserved by upstream physical switches. (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Get-VDPortgroup "portgroup name" | Set-VDVlanConfiguration -VlanId "New VLAN"
'@ }
    @{ Id = '1.44'; Title = 'VCSA-80-000280 The vCenter server must be configured to send events to a central log server. (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Get-AdvancedSetting -Entity -Name vpxd.event.syslog.enabled | Set-AdvancedSetting -Value true
'@ }
    @{ Id = '1.46'; Title = 'VCSA-80-000282 The vCenter Server must configure the vSAN Datastore name to a unique name. (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Write-Host "vSAN Enabled Cluster found"
$Clusters = Get-Cluster | where {$_.VsanEnabled}
Write-Host "vSAN is not enabled, this finding is not applicable." }
'@ }
    @{ Id = '1.63'; Title = 'VCSA-80-000301 The vCenter Server must not override port group settings at the port level on distributed switches. (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
$pgs = Get-VDPortgroup | Get-View
$spec = New-Object VMware.Vim.DVPortgroupConfigSpec
'@ }
    @{ Id = '1.64'; Title = 'VCSA-80-000302 The vCenter Server must reset port configuration when virtual machines are disconnected. (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
$pgs = Get-VDPortgroup | Get-View
$spec = New-Object VMware.Vim.DVPortgroupConfigSpec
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
