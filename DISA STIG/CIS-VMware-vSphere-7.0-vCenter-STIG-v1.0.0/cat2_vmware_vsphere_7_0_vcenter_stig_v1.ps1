#Requires -Version 5.1
<#
  CIS VMware vSphere 7.0 vCenter STIG Benchmark v1.0.0 - CAT II
  The commands from the benchmark, one setting at a time. Nothing changes without -Apply.
  List the settings:             .\cat2_vmware_vsphere_7_0_vcenter_stig_v1.ps1
  List them with the commands:   .\cat2_vmware_vsphere_7_0_vcenter_stig_v1.ps1 -Show
  Preview settings:              .\cat2_vmware_vsphere_7_0_vcenter_stig_v1.ps1 -Apply -Only 1.4,1.31 -WhatIf
  Run settings by number:        .\cat2_vmware_vsphere_7_0_vcenter_stig_v1.ps1 -Apply -Only 1.4,1.31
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
    @{ Id = '1.4'; Title = 'VCSA-70-000034 The vCenter Server must produce audit records containing information to establish what type of events occurred. (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Get-AdvancedSetting -Entity -Name config.log.level | Set-AdvancedSetting -Value info
'@ }
    @{ Id = '1.31'; Title = 'VCSA-70-000268 The vCenter Server must set the distributed port group Forged Transmits policy to "Reject". (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Get-VDSwitch | Get-VDSecurityPolicy | Set-VDSecurityPolicy -ForgedTransmits $false
Get-VDPortgroup | ?{$_.IsUplink -eq $false} | Get-VDSecurityPolicy | Set-VDSecurityPolicy -ForgedTransmits $false
'@ }
    @{ Id = '1.32'; Title = 'VCSA-70-000269 The vCenter Server must set the distributed port group Media Access Control (MAC) Address Change policy to "Reject". (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Get-VDSwitch | Get-VDSecurityPolicy | Set-VDSecurityPolicy -MacChanges $false Get-VDPortgroup | ?{$_.IsUplink -eq $false} | Get-VDSecurityPolicy | Set-VDSecurityPolicy -MacChanges $false
'@ }
    @{ Id = '1.33'; Title = 'VCSA-70-000270 The vCenter Server must set the distributed port group Promiscuous Mode policy to "Reject". (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Get-VDSwitch | Get-VDSecurityPolicy | Set-VDSecurityPolicy -AllowPromiscuous $false
Get-VDPortgroup | ?{$_.IsUplink -eq $false} | Get-VDSecurityPolicy | Set-VDSecurityPolicy -AllowPromiscuous $false
'@ }
    @{ Id = '1.34'; Title = 'VCSA-70-000271 The vCenter Server must only send NetFlow traffic to authorized collectors. (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
$dvs = Get-VDSwitch dvswitch | Get-View
ForEach($vs in $dvs){
$spec = New-Object VMware.Vim.VMwareDVSConfigSpec
$spec.configversion = $vs.Config.ConfigVersion
$spec.IpfixConfig = New-Object VMware.Vim.VMwareIpfixConfig
$spec.IpfixConfig.CollectorIpAddress = ""
$spec.IpfixConfig.CollectorPort = "0"
$spec.IpfixConfig.ActiveFlowTimeout = "60"
$spec.IpfixConfig.IdleFlowTimeout = "15"
$spec.IpfixConfig.SamplingRate = "0"
$spec.IpfixConfig.InternalFlowsOnly = $False
$vs.ReconfigureDvs_Task($spec)
}

$pgs = Get-VDPortgroup | Get-View
ForEach($pg in $pgs){
$spec = New-Object VMware.Vim.DVPortgroupConfigSpec
$spec.configversion = $pg.Config.ConfigVersion
$spec.defaultPortConfig = New-Object VMware.Vim.VMwareDVSPortSetting
$spec.defaultPortConfig.ipfixEnabled = New-Object VMware.Vim.BoolPolicy
$spec.defaultPortConfig.ipfixEnabled.inherited = $false
$spec.defaultPortConfig.ipfixEnabled.value = $false
$pg.ReconfigureDVPortgroup_Task($spec)
}
'@ }
    @{ Id = '1.35'; Title = 'VCSA-70-000272 The vCenter Server must configure all port groups to a value other than that of the native virtual local area network (VLAN). (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Get-VDPortgroup "portgroup name" | Set-VDVlanConfiguration -VlanId "New VLAN#"
'@ }
    @{ Id = '1.36'; Title = 'VCSA-70-000273 The vCenter Server must not configure VLAN Trunking unless Virtual Guest Tagging (VGT) is required and authorized. (Manual)'; Why = 'CIS marks it as Manual; it has a value to fill in; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Get-VDPortgroup "Portgroup Name" | Set-VDVlanConfiguration -VlanTrunkRange "<VLAN Range(s) comma separated>"
Get-VDPortgroup "Portgroup Name" | Set-VDVlanConfiguration -VlanId "<New VLAN#>"
'@ }
    @{ Id = '1.37'; Title = 'VCSA-70-000274 The vCenter Server must not configure all port groups to virtual local area network (VLAN) values reserved by upstream physical switches. (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Get-VDPortgroup "portgroup name" | Set-VDVlanConfiguration -VlanId "New VLAN#"
'@ }
    @{ Id = '1.38'; Title = 'VCSA-70-000275 The vCenter Server must configure the "vpxuser" auto-password to be changed every 30 days. (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Get-AdvancedSetting -Entity -Name VirtualCenter.VimPasswordExpirationInDays | Set-AdvancedSetting -Value 30
New-AdvancedSetting -Entity -Name VirtualCenter.VimPasswordExpirationInDays -Value 30
'@ }
    @{ Id = '1.39'; Title = 'VCSA-70-000276 The vCenter Server must configure the "vpxuser" password to meet length policy. (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Get-AdvancedSetting -Entity -Name config.vpxd.hostPasswordLength | Set-AdvancedSetting -Value 32
'@ }
    @{ Id = '1.43'; Title = 'VCSA-70-000280 The vCenter server must be configured to send events to a central log server. (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Get-AdvancedSetting -Entity -Name vpxd.event.syslog.enabled | Set-AdvancedSetting -Value true
'@ }
    @{ Id = '1.45'; Title = 'VCSA-70-000282 The vCenter Server must configure the vSAN Datastore name to a unique name. (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
If($(Get-Cluster | where {$_.VsanEnabled} | Measure).Count -gt 0){
Write-Host "vSAN Enabled Cluster found"
$Clusters = Get-Cluster | where {$_.VsanEnabled}
Foreach ($clus in $clusters){
 $clus | Get-Datastore | where {$_.type -match "vsan"} | Set-Datastore -Name $(($clus.name) + "_vSAN_Datastore")
}
}
else{
Write-Host "vSAN is not enabled, this finding is not applicable"
}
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
