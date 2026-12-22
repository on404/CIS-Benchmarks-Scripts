#Requires -Version 5.1
<#
  CIS VMware vSphere 7.0 ESXi STIG Benchmark v1.0.0 - CAT II
  The commands from the benchmark, one setting at a time. Nothing changes without -Apply.
  List the settings:             .\cat2_vmware_vsphere_7_0_esxi_stig_v1.ps1
  List them with the commands:   .\cat2_vmware_vsphere_7_0_esxi_stig_v1.ps1 -Show
  Preview settings:              .\cat2_vmware_vsphere_7_0_esxi_stig_v1.ps1 -Apply -Only 1.1,1.2 -WhatIf
  Run settings by number:        .\cat2_vmware_vsphere_7_0_esxi_stig_v1.ps1 -Apply -Only 1.1,1.2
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
    @{ Id = '1.1'; Title = 'ESXI-70-000001 Access to the ESXi host must be limited by enabling lockdown mode. (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
$level = "lockdownNormal" OR "lockdownStrict"
$vmhost = Get-VMHost -Name | Get-View
$lockdown = Get-View $vmhost.ConfigManager.HostAccessManager
'@ }
    @{ Id = '1.2'; Title = 'ESXI-70-000002 The ESXi host must verify the DCUI.Access list. (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Get-VMHost | Get-AdvancedSetting -Name DCUI.Access | Set-AdvancedSetting -Value "root"
'@ }
    @{ Id = '1.4'; Title = 'ESXI-70-000004 Remote logging for ESXi hosts must be configured. (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Get-VMHost | Get-AdvancedSetting -Name Syslog.global.logHost | Set-AdvancedSetting -Value ""
'@ }
    @{ Id = '1.5'; Title = 'ESXI-70-000005 The ESXi host must enforce the limit of three consecutive invalid logon attempts by a user. (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Get-VMHost | Get-AdvancedSetting -Name Security.AccountLockFailures | Set-AdvancedSetting -Value 3
'@ }
    @{ Id = '1.6'; Title = 'ESXI-70-000006 The ESXi host must enforce an unlock timeout of 15 minutes after a user account is locked out. (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Get-VMHost | Get-AdvancedSetting -Name Security.AccountUnlockTime | Set-AdvancedSetting -Value 900
'@ }
    @{ Id = '1.7'; Title = 'ESXI-70-000007 The ESXi host must display the Standard Mandatory DOD Notice and Consent Banner before granting access to the system via the Direct Console User Interface (DCUI). (Manual)'; Why = 'CIS marks it as Manual; it has a value to fill in; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Get-VMHost | Get-AdvancedSetting -Name Annotations.WelcomeMessage | Set-AdvancedSetting -Value "<Banner text above>"
'@ }
    @{ Id = '1.8'; Title = 'ESXI-70-000008 The ESXi host must display the Standard Mandatory DOD Notice and Consent Banner before granting access to the system via Secure Shell (SSH). (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Get-VMHost | Get-AdvancedSetting -Name Config.Etc.issue | Set-AdvancedSetting -Value ""
'@ }
    @{ Id = '1.10'; Title = 'ESXI-70-000010 The ESXi host Secure Shell (SSH) daemon must use FIPS 140-2 validated cryptographic modules to protect the confidentiality of remote access sessions. (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
$esxcli = Get-EsxCli -v2
$arguments = $esxcli.system.security.fips140.ssh.set.CreateArgs() $arguments.enable = $true
'@ }
    @{ Id = '1.21'; Title = 'ESXI-70-000030 The ESXi host must produce audit records containing information to establish what type of events occurred. (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Get-VMHost | Get-AdvancedSetting -Name Config.HostAgent.log.level | Set-AdvancedSetting -Value "info"
'@ }
    @{ Id = '1.23'; Title = 'ESXI-70-000031 The ESXi host must be configured with a sufficiently complex password policy. (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Get-VMHost | Get-AdvancedSetting -Name Security.PasswordQualityControl | Set-AdvancedSetting -Value "similar=deny retry=3
'@ }
    @{ Id = '1.24'; Title = 'ESXI-70-000032 The ESXi host must prohibit the reuse of passwords within five iterations. (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Get-VMHost | Get-AdvancedSetting -Name Security.PasswordHistory | Set-AdvancedSetting -Value 5
'@ }
    @{ Id = '1.25'; Title = 'ESXI-70-000034 The ESXi host must disable the Managed Object Browser (MOB). (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Get-VMHost | Get-AdvancedSetting -Name Config.HostAgent.plugins.solo.enableMob |
Set-AdvancedSetting -Value false
'@ }
    @{ Id = '1.26'; Title = 'ESXI-70-000035 The ESXi host must be configured to disable nonessential capabilities by disabling Secure Shell (SSH). (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Get-VMHost | Get-VMHostService | Where {$_.Label -eq "SSH"} | Set-VMHostService -Policy Off
Get-VMHost | Get-VMHostService | Where {$_.Label -eq "SSH"} | Stop-VMHostService
'@ }
    @{ Id = '1.27'; Title = 'ESXI-70-000036 The ESXi host must disable ESXi Shell unless needed for diagnostics or troubleshooting. (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Get-VMHost | Get-VMHostService | Where {$_.Label -eq "ESXi Shell"} | Set-VMHostService -Policy Off
Get-VMHost | Get-VMHostService | Where {$_.Label -eq "ESXi Shell"} | Stop-VMHostService
'@ }
    @{ Id = '1.30'; Title = 'ESXI-70-000039 Active Directory ESX Admin group membership must not be used when adding ESXi hosts to Active Directory. (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Get-VMHost | Get-AdvancedSetting -Name
'@ }
    @{ Id = '1.31'; Title = 'ESXI-70-000041 The ESXi host must set a timeout to automatically disable idle shell sessions after two minutes. (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Get-VMHost | Get-AdvancedSetting -Name UserVars.ESXiShellInteractiveTimeOut |
Set-AdvancedSetting -Value 120
'@ }
    @{ Id = '1.32'; Title = 'ESXI-70-000042 The ESXi host must terminate shell services after 10 minutes. (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Get-VMHost | Get-AdvancedSetting -Name UserVars.ESXiShellTimeOut | Set-AdvancedSetting -Value 600
'@ }
    @{ Id = '1.33'; Title = 'ESXI-70-000043 The ESXi host must log out of the console UI after two minutes. (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Get-VMHost | Get-AdvancedSetting -Name UserVars.DcuiTimeOut | Set-AdvancedSetting -Value 120
'@ }
    @{ Id = '1.34'; Title = 'ESXI-70-000045 The ESXi host must enable a persistent log location for all locally stored logs. (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Get-VMHost | Get-AdvancedSetting -Name Syslog.global.logDir | Set-AdvancedSetting -Value "New Log Location"
'@ }
    @{ Id = '1.35'; Title = 'ESXI-70-000046 The ESXi host must configure NTP time synchronization. (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
$NTPServers = "ntpserver1","ntpserver2"
Get-VMHost | Add-VMHostNTPServer $NTPServers
Get-VMHost | Get-VMHostService | Where {$_.Label -eq "NTP Daemon"} | Set-VMHostService -Policy On
Get-VMHost | Get-VMHostService | Where {$_.Label -eq "NTP Daemon"} | Start-VMHostService
'@ }
    @{ Id = '1.39'; Title = 'ESXI-70-000053 Simple Network Management Protocol (SNMP) must be configured properly on the ESXi host. (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Get-VMHostSnmp | Set-VMHostSnmp -Enabled $false
'@ }
    @{ Id = '1.41'; Title = 'ESXI-70-000054 The ESXi host must enable bidirectional Challenge-Handshake Authentication Protocol (CHAP) authentication for Internet Small Computer Systems Interface (iSCSI) traffic. (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Get-VMHost | Get-VMHostHba | Where {$_.Type -eq "iscsi"} | Set-VMHostHba -ChapType Required -ChapName "chapname" -ChapPassword "password" -MutualChapEnabled $true -MutualChapName "mutualchapname" -
'@ }
    @{ Id = '1.43'; Title = 'ESXI-70-000056 The ESXi host must configure the firewall to restrict access to services running on the host. (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
$esxcli = Get-EsxCli -v2
$arguments = $esxcli.network.firewall.ruleset.set.CreateArgs() $arguments.rulesetid = "sshServer"
$arguments = $esxcli.network.firewall.ruleset.allowedip.add.CreateArgs() $arguments.rulesetid = "sshServer"
'@ }
    @{ Id = '1.44'; Title = 'ESXI-70-000057 The ESXi host must configure the firewall to block network traffic by default. (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Get-VMHostFirewallDefaultPolicy | Set-VMHostFirewallDefaultPolicy -AllowIncoming $false -AllowOutgoing $false
'@ }
    @{ Id = '1.45'; Title = 'ESXI-70-000058 The ESXi host must enable Bridge Protocol Data Units (BPDU) filter on the host to prevent being locked out of physical switch ports with Portfast and BPDU Guard enabled. (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Get-VMHost | Get-AdvancedSetting -Name Net.BlockGuestBPDU | Set-AdvancedSetting -Value 1
'@ }
    @{ Id = '1.48'; Title = 'ESXI-70-000061 All port groups on standard switches must be configured to reject guest promiscuous mode requests. (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Get-VirtualSwitch -Standard | Get-SecurityPolicy | Set-SecurityPolicy -AllowPromiscuous $false
Get-VirtualPortGroup -Standard | Get-SecurityPolicy | Set-SecurityPolicy -AllowPromiscuousInherited $true
'@ }
    @{ Id = '1.49'; Title = 'ESXI-70-000062 Use of the dvFilter network application programming interfaces (APIs) must be restricted. (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Get-VMHost | Get-AdvancedSetting -Name Net.DVFilterBindIpAddress | Set-AdvancedSetting -Value ""
'@ }
    @{ Id = '1.50'; Title = 'ESXI-70-000063 All port groups on standard switches must be configured to a value other than that of the native virtual local area network (VLAN). (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Get-VirtualPortGroup -Name "portgroup name" | Set-VirtualPortGroup -VLanId "New VLAN#"
'@ }
    @{ Id = '1.51'; Title = 'ESXI-70-000064 All port groups on standard switches must not be configured to virtual local area network (VLAN) 4095 unless Virtual Guest Tagging (VGT) is required. (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Get-VirtualPortGroup -Name "portgroup name" | Set-VirtualPortGroup -VLanId "New VLAN#"
'@ }
    @{ Id = '1.52'; Title = 'ESXI-70-000065 All port groups on standard switches must not be configured to virtual local area network (VLAN) values reserved by upstream physical switches. (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Get-VirtualPortGroup -Name "portgroup name" | Set-VirtualPortGroup -VLanId "New VLAN#"
'@ }
    @{ Id = '1.58'; Title = 'ESXI-70-000079 The ESXi host must not suppress warnings that the local or remote shell sessions are enabled. (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Get-VMHost | Get-AdvancedSetting -Name UserVars.SuppressShellWarning | Set-AdvancedSetting -Value "0"
'@ }
    @{ Id = '1.59'; Title = 'ESXI-70-000081 The ESXi host must not suppress warnings about unmitigated hyperthreading vulnerabilities. (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Get-VMHost | Get-AdvancedSetting -Name UserVars.SuppressHyperthreadWarning |
Set-AdvancedSetting -Value "0"
'@ }
    @{ Id = '1.61'; Title = 'ESXI-70-000083 The ESXi host OpenSLP service must be disabled. (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Get-VMHost | Get-VMHostService | Where {$_.Label -eq "slpd"} | Set-VMHostService -Policy Off
Get-VMHost | Get-VMHostService | Where {$_.Label -eq "slpd"} | Stop-VMHostService
'@ }
    @{ Id = '1.62'; Title = 'ESXI-70-000084 The ESXi host must enable audit logging. (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
$esxcli = Get-EsxCli -v2
$arguments = $esxcli.system.auditrecords.local.set.CreateArgs() Optional
'@ }
    @{ Id = '1.63'; Title = 'ESXI-70-000085 The ESXi host must enable strict x509 verification for SSL syslog endpoints. (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
$esxcli = Get-EsxCli -v2
$arguments = $esxcli.system.syslog.config.set.CreateArgs()
'@ }
    @{ Id = '1.64'; Title = 'ESXI-70-000086 The ESXi host must verify certificates for SSL syslog endpoints. (Manual)'; Why = 'CIS marks it as Manual; it has a value to fill in; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Get-VMHost | Get-AdvancedSetting -Name Syslog.global.logCheckSSLCerts | Set-AdvancedSetting -Value "true"
$esxcli = Get-EsxCli -v2
$arguments = $esxcli.system.security.certificatestore.add.CreateArgs() $arguments.filename = <path/to/cacert>
'@ }
    @{ Id = '1.65'; Title = 'ESXI-70-000087 The ESXi host must enable volatile key destruction. (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Get-VMHost | Get-AdvancedSetting -Name Mem.MemEagerZero | Set-AdvancedSetting -Value "1"
'@ }
    @{ Id = '1.66'; Title = 'ESXI-70-000088 The ESXi host must configure a session timeout for the vSphere API. (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Get-VMHost | Get-AdvancedSetting -Name
'@ }
    @{ Id = '1.67'; Title = 'ESXI-70-000089 The ESXi Host Client must be configured with a session timeout. (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Get-VMHost | Get-AdvancedSetting -Name UserVars.HostClientSessionTimeout | Set-AdvancedSetting -Value "600"
'@ }
    @{ Id = '1.68'; Title = 'ESXI-70-000090 The ESXi host rhttpproxy daemon must use FIPS 140-2 validated cryptographic modules to protect the confidentiality of remote access sessions. (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
$esxcli = Get-EsxCli -v2
$arguments = $esxcli.system.security.fips140.rhttpproxy.set.CreateArgs() $arguments.enable = $true
'@ }
    @{ Id = '1.69'; Title = 'ESXI-70-000091 The ESXi host must be configured with an appropriate maximum password age. (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Get-VMHost | Get-AdvancedSetting -Name Security.PasswordMaxDays | Set-AdvancedSetting -Value "90"
'@ }
    @{ Id = '1.72'; Title = 'ESXI-70-000094 The ESXi host must require TPM-based configuration encryption. (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
$esxcli = Get-EsxCli -v2
$arguments = $esxcli.system.settings.encryption.set.CreateArgs() $arguments.mode = "TPM"
'@ }
    @{ Id = '1.73'; Title = 'ESXI-70-000095 The ESXi host must implement Secure Boot enforcement. (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
$esxcli = Get-EsxCli -v2
$arguments = $esxcli.system.settings.encryption.set.CreateArgs() $arguments.requiresecureboot = $true
'@ }
    @{ Id = '1.74'; Title = 'ESXI-70-000097 The ESXi Common Information Model (CIM) service must be disabled. (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Get-VMHost | Get-VMHostService | Where {$_.Label -eq "CIM Server"} | Set-VMHostService -Policy Off
Get-VMHost | Get-VMHostService | Where {$_.Label -eq "CIM Server"} | Stop-VMHostService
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
