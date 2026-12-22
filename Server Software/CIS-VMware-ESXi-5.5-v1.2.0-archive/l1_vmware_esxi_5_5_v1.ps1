#Requires -Version 5.1
<#
  CIS VMware ESXi 5.5 Benchmark v1.2.0 (archived) - Level 1
  The commands from the benchmark, one setting at a time. Nothing changes without -Apply.
  List the settings:             .\l1_vmware_esxi_5_5_v1.ps1
  List them with the commands:   .\l1_vmware_esxi_5_5_v1.ps1 -Show
  Preview settings:              .\l1_vmware_esxi_5_5_v1.ps1 -Apply -Only 1.2,1.3 -WhatIf
  Run settings by number:        .\l1_vmware_esxi_5_5_v1.ps1 -Apply -Only 1.2,1.3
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
    @{ Id = '1.2'; Title = 'Verify Image Profile and VIB Acceptance Levels (Scored)'; Why = 'it changes a live service and can use example names'; Code = @'
# Set the Software AcceptanceLevel for each host
Foreach ($VMHost in Get-VMHost ) {
$ESXCli = Get-EsxCli -VMHost $VMHost
$ESXCli.software.acceptance.Set("PartnerSupported")
}
'@ }
    @{ Id = '1.3'; Title = 'Verify no unauthorized kernel modules are loaded on the host (Scored)'; Why = 'it changes a live service and can use example names'; Code = @'
# To disable a module:
$ESXCli = Get-EsxCli -VMHost MyHost
$ESXCli.system.module.set($false, $false, "MyModuleName")
'@ }
    @{ Id = '2.1'; Title = 'Configure NTP time synchronization (Scored)'; Why = 'it changes a live service and can use example names'; Code = @'
# Set the NTP Settings for all hosts
# If an internal NTP server is used replace pool.ntp.org with
# the IP address of the internal NTP server
$NTPServers = "pool.ntp.org", "pool2.ntp.org" Get-VMHost | Add-VmHostNtpServer
$NTPServers
'@ }
    @{ Id = '2.5'; Title = 'Ensure proper SNMP configuration (Not Scored)'; Why = 'CIS marks it as Manual; it has a value to fill in; it changes a live service and can use example names'; Code = @'
# Update the host SNMP Configuration (single host connection required)
Get-VmHostSNMP | Set-VMHostSNMP -Enabled:$true -ReadOnlyCommunity '<secret>'
'@ }
    @{ Id = '2.6'; Title = 'Prevent unintended use of dvfilter network APIs (Scored)'; Why = 'it changes a live service and can use example names'; Code = @'
# Set Net.DVFilterBindIpAddress to null on all hosts
Get-VMHost HOST1 | Foreach { Set-VMHostAdvancedConfiguration -VMHost $_ -Name Net.DVFilterBindIpAddress -Value "" }
'@ }
    @{ Id = '3.2'; Title = 'Configure persistent logging for all ESXi host (Scored)'; Why = 'it has a value to fill in; it changes a live service and can use example names'; Code = @'
# Set Syslog.global.logDir for each host
Get-VMHost | Foreach { Set-VMHostAdvancedConfiguration -VMHost $_ -Name
Syslog.global.logDir -Value "<NewLocation>" }
'@ }
    @{ Id = '3.3'; Title = 'Configure remote logging for ESXi hosts (Scored)'; Why = 'it has a value to fill in; it changes a live service and can use example names'; Code = @'
# Set Syslog.global.logHost for each host
Get-VMHost | Foreach { Set-VMHostAdvancedConfiguration -VMHost $_ -Name
Syslog.global.logHost -Value "<NewLocation>" }
'@ }
    @{ Id = '4.3'; Title = 'Use Active Directory for local user authentication (Scored)'; Why = 'it changes a live service and can use example names'; Code = @'
# Join the ESXI Host to the Domain
Get-VMHost HOST1 | Get-VMHostAuthentication | Set-VMHostAuthentication -Domain
domain.local -User Administrator -Password Passw0rd -JoinDomain
'@ }
    @{ Id = '5.2'; Title = 'Disable ESXi Shell unless needed for diagnostics or troubleshooting (Scored)'; Why = 'it changes a live service and can use example names'; Code = @'
# Set ESXi Shell to start manually rather than automatic for all hosts
Get-VMHost | Get-VMHostService | Where { $_.key -eq "TSM" } | Set-VMHostService -
Policy Off
'@ }
    @{ Id = '5.3'; Title = 'Disable SSH (Scored)'; Why = 'it changes a live service and can use example names'; Code = @'
# Set SSH to start manually rather than automatic for all hosts
Get-VMHost | Get-VMHostService | Where { $_.key -eq "TSM-SSH" } | Set-VMHostService -
Policy Off
'@ }
    @{ Id = '5.4'; Title = 'Limit CIM Access (Not Scored)'; Why = 'CIS marks it as Manual; it has a value to fill in; it changes a live service and can use example names'; Code = @'
# Create a new host user account -Host Local connection required-
New-VMHostAccount -ID ServiceUser -Password <password> -UserAccount
'@ }
    @{ Id = '5.5'; Title = 'Enable lockdown mode to restrict remote access (Scored)'; Why = 'it changes a live service and can use example names'; Code = @'
# Enable lockdown mode for each host
Get-VMHost | Foreach { $_.EnterLockdownMode() }
'@ }
    @{ Id = '5.7'; Title = 'Set a timeout to automatically terminate idle ESXi Shell and SSH sessions (Scored)'; Why = 'it changes a live service and can use example names'; Code = @'
# Set Remove UserVars.ESXiShellInteractiveTimeOut to 300 on all hosts
Get-VMHost | Foreach { Set-VMHostAdvancedConfiguration -VMHost $_ -Name UserVars.ESXiShellInteractiveTimeOut -Value 300 }
'@ }
    @{ Id = '5.8'; Title = 'Set a timeout for Shell Services (Scored)'; Why = 'it changes a live service and can use example names'; Code = @'
# Set UserVars.ESXiShellTimeOut to 3660 on all hosts
Get-VMHost | Foreach { Set-VMHostAdvancedConfiguration -VMHost $_ -Name UserVars.ESXiShellTimeOut -Value 3600 }
'@ }
    @{ Id = '6.1'; Title = 'Enable bidirectional CHAP authentication for iSCSI traffic. (Scored)'; Why = 'it changes a live service and can use example names'; Code = @'
# Set the Chap settings for the Iscsi Adapter
Get-VMHost | Get-VMHostHba | Where {$_.Type -eq "Iscsi"} | Set-VMHostHba # Use desired parameters here
'@ }
    @{ Id = '8.1.1'; Title = 'Limit informational messages from the VM to the VMX file (Scored)'; Why = 'it changes a live service and can use example names'; Code = @'
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "tools.setInfo.sizeLimit" -value 1048576
'@ }
    @{ Id = '8.2.6'; Title = 'Prevent unauthorized removal and modification of devices. (Scored)'; Why = 'it changes a live service and can use example names'; Code = @'
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.device.edit.disable" -value $true
'@ }
    @{ Id = '8.2.7'; Title = 'Prevent unauthorized connection of devices. (Scored)'; Why = 'it changes a live service and can use example names'; Code = @'
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.device.connectable.disable" -value $true
'@ }
    @{ Id = '8.4.24'; Title = 'Disable VM Console Copy operations (Scored)'; Why = 'it changes a live service and can use example names'; Code = @'
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.copy.disable" -value $true
'@ }
    @{ Id = '8.4.25'; Title = 'Disable VM Console Drag and Drop operations (Scored)'; Why = 'it changes a live service and can use example names'; Code = @'
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.dnd.disable" -value $true
'@ }
    @{ Id = '8.4.26'; Title = 'Disable VM Console GUI Options (Scored)'; Why = 'it changes a live service and can use example names'; Code = @'
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.setGUIOptions.enable" -value
$false
'@ }
    @{ Id = '8.4.27'; Title = 'Disable VM Console Paste operations (Scored)'; Why = 'it changes a live service and can use example names'; Code = @'
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.paste.disable" -value $true
'@ }
    @{ Id = '8.4.28'; Title = 'Control access to VM console via VNC protocol (Scored)'; Why = 'it changes a live service and can use example names'; Code = @'
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "RemoteDisplay.vnc.enabled" -value $false
'@ }
    @{ Id = '8.6.2'; Title = 'Disable virtual disk shrinking (Scored)'; Why = 'it changes a live service and can use example names'; Code = @'
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.diskShrink.disable" -value $true
'@ }
    @{ Id = '8.6.3'; Title = 'Disable virtual disk wiping (Scored)'; Why = 'it changes a live service and can use example names'; Code = @'
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.diskWiper.disable" -value $true
'@ }
    @{ Id = '8.7.2'; Title = 'Limit number of VM log files (Scored)'; Why = 'it changes a live service and can use example names'; Code = @'
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "log.keepOld" -value "10"
'@ }
    @{ Id = '8.7.4'; Title = 'Limit VM log file size (Scored)'; Why = 'it changes a live service and can use example names'; Code = @'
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
