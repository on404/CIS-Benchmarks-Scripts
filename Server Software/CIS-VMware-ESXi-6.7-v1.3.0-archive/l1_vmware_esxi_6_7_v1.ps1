#Requires -Version 5.1
<#
  CIS VMware ESXi 6.7 Benchmark v1.3.0 (archived) - Level 1
  The commands from the benchmark, one setting at a time. Nothing changes without -Apply.
  List the settings:             .\l1_vmware_esxi_6_7_v1.ps1
  List them with the commands:   .\l1_vmware_esxi_6_7_v1.ps1 -Show
  Preview settings:              .\l1_vmware_esxi_6_7_v1.ps1 -Apply -Only 1.2,1.3 -WhatIf
  Run settings by number:        .\l1_vmware_esxi_6_7_v1.ps1 -Apply -Only 1.2,1.3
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
    @{ Id = '1.2'; Title = 'Ensure the Image Profile VIB acceptance level is configured properly (Automated)'; Why = 'it has a value to fill in; it changes a live service and can use example names'; Code = @'
# Set the Software AcceptanceLevel for each host<span>
Foreach ($VMHost in Get-VMHost ) {
 $ESXCli = Get-EsxCli -VMHost $VMHost
 $ESXCli.software.acceptance.Set("PartnerSupported")
}
'@ }
    @{ Id = '1.3'; Title = 'Ensure no unauthorized kernel modules are loaded on the host (Manual)'; Why = 'CIS marks it as Manual; it changes a live service and can use example names'; Code = @'
# To disable a module:
$ESXCli = Get-EsxCli -VMHost "MyHostName_or_IPaddress" $ESXCli.system.module.set($false, $false, "MyModuleName")
'@ }
    @{ Id = '2.1'; Title = 'Ensure NTP time synchronization is configured properly (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
# Set the NTP Settings for all hosts
# If an internal NTP server is used, replace pool.ntp.org with
# the IP address or the Fully Qualified Domain Name (FQDN) of the internal NTP server
$NTPServers = "pool.ntp.org", "pool2.ntp.org"
Get-VMHost | Add-VmHostNtpServer $NTPServers
'@ }
    @{ Id = '2.3'; Title = 'Ensure Managed Object Browser (MOB) is disabled (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
Get-VMHost | Get-AdvancedSetting -Name Config.HostAgent.plugins.solo.enableMob |Set-AdvancedSetting -value "false"
'@ }
    @{ Id = '2.5'; Title = 'Ensure SNMP is configured properly (Manual)'; Why = 'CIS marks it as Manual; it has a value to fill in; it changes a live service and can use example names'; Code = @'
# Update the host SNMP Configuration (single host connection required)
Get-VmHostSNMP | Set-VMHostSNMP -Enabled:$true -ReadOnlyCommunity '<secret>'
'@ }
    @{ Id = '2.6'; Title = 'Ensure dvfilter API is not configured if not used (Manual)'; Why = 'CIS marks it as Manual; it changes a live service and can use example names'; Code = @'
# Set Net.DVFilterBindIpAddress to null on all hosts
Get-VMHost HOST1 | Foreach { Set-AdvancedSetting -VMHost $_ -Name Net.DVFilterBindIpAddress -IPValue "" }
'@ }
    @{ Id = '2.9'; Title = 'Ensure VDS health check is disabled (Manual)'; Why = 'CIS marks it as Manual; it has a value to fill in; it changes a live service and can use example names'; Code = @'
Get-View -ViewType DistributedVirtualSwitch | ?{($_.config.HealthCheckConfig | ?{$_.enable -notmatch "False"})}| %{$_.UpdateDVSHealthCheckConfig(@((New-Object Vmware.Vim.VMwareDVSVlanMtuHealthCheckConfig -property @{enable=0}),(New-Object Vmware.Vim.VMwareDVSTeamingHealthCheckConfig -property @{enable=0})))}
'@ }
    @{ Id = '3.2'; Title = 'Ensure persistent logging is configured for all ESXi hosts (Manual)'; Why = 'CIS marks it as Manual; it has a value to fill in; it changes a live service and can use example names'; Code = @'
# Set Syslog.global.logDir for each host
Get-VMHost | Foreach { Set-AdvancedConfiguration -VMHost $_ -Name Syslog.global.logDir -Value "<NewLocation>" }
'@ }
    @{ Id = '3.3'; Title = 'Ensure remote logging is configured for ESXi hosts (Automated)'; Why = 'it has a value to fill in; it changes a live service and can use example names'; Code = @'
# Set Syslog.global.logHost for each host
Get-VMHost | Foreach { Set-<span>AdvancedSetting </span><span>-VMHost $_ -Name Syslog.global.logHost -Value "<NewLocation>" }</span>
'@ }
    @{ Id = '4.2'; Title = 'Ensure passwords are required to be complex (Manual)'; Why = 'CIS marks it as Manual; it changes a live service and can use example names'; Code = @'
Get-VmHost | Get-AdvancedSetting -Name Security.PasswordQualityControl | Set-AdvancedSetting -Value 'retry=N min=N0,N1,N2,N3,N4'
'@ }
    @{ Id = '4.3'; Title = 'Ensure the maximum failed login attempts is set to 5 (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
Get-VMHost | Get-AdvancedSetting -Name Security.AccountLockFailures | Set-AdvancedSetting -Value 5
'@ }
    @{ Id = '4.4'; Title = 'Ensure account lockout is set to 15 minutes (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
Get-VMHost | Get-AdvancedSetting -Name Security.AccountUnlockTime | Set-AdvancedSetting -Value 900
'@ }
    @{ Id = '4.5'; Title = 'Ensure Active Directory is used for local user authentication (Manual)'; Why = 'CIS marks it as Manual; it changes a live service and can use example names'; Code = @'
# Join the ESXI Host to the Domain
Get-VMHost HOST1 | Get-VMHostAuthentication | Set-VMHostAuthentication -Domain domain.local -User Administrator -Password Passw0rd -JoinDomain
'@ }
    @{ Id = '4.6'; Title = 'Ensure only authorized users and groups belong to the esxAdminsGroup group (Manual)'; Why = 'CIS marks it as Manual; it changes a live service and can use example names'; Code = @'
# Join the ESXI Host to the Domain
Get-VMHost | Get-AdvancedSetting -Name Config.HostAgent.plugins.hostsvc.esxAdminsGroup | Set-AdvancedSetting -Value
'@ }
    @{ Id = '5.1'; Title = 'Ensure the DCUI timeout is set to 600 seconds or less (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
Get-VMHost | Get-AdvancedSetting -Name UserVars.DcuiTimeOut | Set-AdvancedSetting -Value 600
'@ }
    @{ Id = '5.3'; Title = 'Ensure the ESXi shell is disabled (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
# Set the ESXi shell to start manually rather than automatically for all hosts
Get-VMHost | Get-VMHostService | Where { $_.key -eq "TSM" } | Set-VMHostService -Policy Off
'@ }
    @{ Id = '5.4'; Title = 'Ensure SSH is disabled (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
# Set SSH to start manually rather than automatically for all hosts
Get-VMHost | Get-VMHostService | Where { $_.key -eq "TSM-SSH" } | Set-VMHostService -Policy Off
'@ }
    @{ Id = '5.5'; Title = 'Ensure CIM access is limited (Manual)'; Why = 'CIS marks it as Manual; it has a value to fill in; it changes a live service and can use example names'; Code = @'
# Create a new host user account -Host Local connection required-
New-VMHostAccount -ID ServiceUser -Password <password> -UserAccount
'@ }
    @{ Id = '5.6'; Title = 'Ensure Lockdown mode is enabled (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
# Enable lockdown mode for each host
Get-VMHost | Foreach { $_.EnterLockdownMode() }
'@ }
    @{ Id = '5.8'; Title = 'Ensure idle ESXi shell and SSH sessions time out after 300 seconds or less (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
# Set Remove UserVars.ESXiShellInteractiveTimeOut to 300 on all hosts
Get-VMHost | Get-AdvancedSetting -Name 'UserVars.ESXiShellInteractiveTimeOut' | Set-AdvancedSetting -Value "300"
'@ }
    @{ Id = '5.9'; Title = 'Ensure the shell services timeout is set to 1 hour or less (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
# Set UserVars.ESXiShellTimeOut to 3600 on all hosts
Get-VMHost | Get-AdvancedSetting -Name 'UserVars.ESXiShellTimeOut' | Set-AdvancedSetting -Value "3600"
'@ }
    @{ Id = '6.1'; Title = 'Ensure bidirectional CHAP authentication for iSCSI traffic is enabled (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
# Set the Chap settings for the Iscsi Adapter
Get-VMHost | Get-VMHostHba | Where {$_.Type -eq "Iscsi"} | Set-VMHostHba # Use desired parameters here
'@ }
    @{ Id = '7.7'; Title = 'Ensure Virtual Disributed Switch Netflow traffic is sent to an authorized collector (Manual)'; Why = 'CIS marks it as Manual; it has a value to fill in; it changes a live service and can use example names'; Code = @'
"# Disable Netfow for a VDPortgroup
$DPortgroup = <name of portgroup>
Get-VDPortgroup $DPortGroup | Disable-PGNetflow
#Function for  Disable-PGNetflow
#From: http://www.virtu-al.net/2013/07/23/disabling-netflow-with-powercli/ Function Disable-PGNetflow {
   [CmdletBinding()]
   Param (
      [Parameter(ValueFromPipeline=$true)]
      $DVPG
   )
   Process {
      Foreach ($PG in $DVPG) {
         $spec = New-Object VMware.Vim.DVPortgroupConfigSpec
         $spec.configversion = $PG.Extensiondata.Config.ConfigVersion
         $spec.defaultPortConfig = New-Object VMware.Vim.VMwareDVSPortSetting
         $spec.defaultPortConfig.ipfixEnabled = New-Object VMware.Vim.BoolPolicy
         $spec.defaultPortConfig.ipfixEnabled.inherited = $false
         $spec.defaultPortConfig.ipfixEnabled.value = $false
         $PGView = Get-View -Id $PG.Id
         $PGView.ReconfigureDVPortgroup_Task($spec)
      }
   }
}
'@ }
    @{ Id = '8.1.1'; Title = 'Ensure informational messages from the VM to the VMX file are limited (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "tools.setInfo.sizeLimit" -value 1048576
'@ }
    @{ Id = '8.2.1'; Title = 'Ensure unnecessary floppy devices are disconnected (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
# Remove all Floppy drives attached to VMs
Get-VM | Get-FloppyDrive | Remove-FloppyDrive
'@ }
    @{ Id = '8.2.3'; Title = 'Ensure unnecessary parallel ports are disconnected (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
# In this Example you will need to add the functions from this post: http://blogs.vmware.com/vipowershell/2012/05/working-with-vm-devices-in-powercli.html
# Remove all Parallel Ports attached to VMs
Get-VM | Get-ParallelPort | Remove-ParallelPort
'@ }
    @{ Id = '8.2.4'; Title = 'Ensure unnecessary serial ports are disconnected (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
# In this Example you will need to add the functions from this post: http://blogs.vmware.com/vipowershell/2012/05/working-with-vm-devices-in-powercli.html
# Remove all Serial Ports attached to VMs
Get-VM | Get-SerialPort | Remove-SerialPort
'@ }
    @{ Id = '8.2.5'; Title = 'Ensure unnecessary USB devices are disconnected (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
# Remove all USB Devices attached to VMs
Get-VM | Get-USBDevice | Remove-USBDevice
'@ }
    @{ Id = '8.2.6'; Title = 'Ensure unauthorized modification and disconnection of devices is disabled (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.device.edit.disable" -value $true
'@ }
    @{ Id = '8.2.7'; Title = 'Ensure unauthorized connection of devices is disabled (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.device.connectable.disable" -value $true
'@ }
    @{ Id = '8.2.8'; Title = 'Ensure PCI and PCIe device passthrough is disabled (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "pciPassthru*.present" -value ""
'@ }
    @{ Id = '8.4.21'; Title = 'Ensure VM Console Copy operations are disabled (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.copy.disable" -value $true
'@ }
    @{ Id = '8.4.22'; Title = 'Ensure VM Console Drag and Drop operations is disabled (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.dnd.disable" -value $true
'@ }
    @{ Id = '8.4.23'; Title = 'Ensure VM Console GUI Options is disabled (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.setGUIOptions.enable" -value $false
'@ }
    @{ Id = '8.4.24'; Title = 'Ensure VM Console Paste operations are disabled (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.paste.disable" -value $true
'@ }
    @{ Id = '8.4.25'; Title = 'Ensure access to VM console via VNC protocol is limited (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "RemoteDisplay.vnc.enabled" -value $false
'@ }
    @{ Id = '8.6.2'; Title = 'Ensure virtual disk shrinking is disabled (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.diskShrink.disable" -value $true
'@ }
    @{ Id = '8.6.3'; Title = 'Ensure virtual disk wiping is disabled (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.diskWiper.disable" -value $true
'@ }
    @{ Id = '8.7.2'; Title = 'Ensure the number of VM log files is configured properly (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "log.keepOld" -value "10"
'@ }
    @{ Id = '8.7.4'; Title = 'Ensure VM log file size is limited (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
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
