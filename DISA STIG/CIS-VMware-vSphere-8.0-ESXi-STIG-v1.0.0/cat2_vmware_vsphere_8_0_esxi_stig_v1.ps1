#Requires -Version 5.1
<#
  CIS VMware vSphere 8.0 ESXi STIG Benchmark v1.0.0 - CAT II
  The commands from the benchmark, one setting at a time. Nothing changes without -Apply.
  List the settings:             .\cat2_vmware_vsphere_8_0_esxi_stig_v1.ps1
  List them with the commands:   .\cat2_vmware_vsphere_8_0_esxi_stig_v1.ps1 -Show
  Preview settings:              .\cat2_vmware_vsphere_8_0_esxi_stig_v1.ps1 -Apply -Only 1.1,1.2 -WhatIf
  Run settings by number:        .\cat2_vmware_vsphere_8_0_esxi_stig_v1.ps1 -Apply -Only 1.1,1.2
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
    @{ Id = '1.1'; Title = 'ESXI-80-000005 The ESXi host must enforce the limit of three consecutive invalid logon attempts by a user. (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Get-VMHost | Get-AdvancedSetting -Name Security.AccountLockFailures | Set-AdvancedSetting -Value 3
'@ }
    @{ Id = '1.2'; Title = 'ESXI-80-000006 The ESXi host must display the Standard Mandatory DOD Notice and Consent Banner before granting access to the system via the Direct Console User Interface (DCUI). (Manual)'; Why = 'CIS marks it as Manual; it has a value to fill in; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Get-VMHost | Get-AdvancedSetting -Name Annotations.WelcomeMessage | Set-AdvancedSetting -Value "<Banner text above>"
'@ }
    @{ Id = '1.3'; Title = 'ESXI-80-000008 The ESXi host must enable lockdown mode. (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
$level = "lockdownNormal" OR "lockdownStrict"
$vmhost = Get-VMHost -Name | Get-View
$lockdown = Get-View $vmhost.ConfigManager.HostAccessManager
'@ }
    @{ Id = '1.4'; Title = 'ESXI-80-000010 The ESXi host client must be configured with an idle session timeout. (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Get-VMHost | Get-AdvancedSetting -Name UserVars.HostClientSessionTimeout | Set-AdvancedSetting -Value "900"
'@ }
    @{ Id = '1.6'; Title = 'ESXI-80-000015 The ESXi must produce audit records containing information to establish what type of events occurred. (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Get-VMHost | Get-AdvancedSetting -Name Config.HostAgent.log.level | Set-AdvancedSetting -Value "info"
'@ }
    @{ Id = '1.7'; Title = 'ESXI-80-000035 The ESXi host must enforce password complexity by configuring a password quality policy. (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Get-VMHost | Get-AdvancedSetting -Name Security.PasswordQualityControl | Set-AdvancedSetting -Value "similar=deny retry=3
'@ }
    @{ Id = '1.8'; Title = 'ESXI-80-000043 The ESXi host must prohibit password reuse for a minimum of five generations. (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Get-VMHost | Get-AdvancedSetting -Name Security.PasswordHistory | Set-AdvancedSetting -Value 5
'@ }
    @{ Id = '1.9'; Title = 'ESXI-80-000047 The ESXi host must be configured to disable nonessential capabilities by disabling the Managed Object Browser (MOB). (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Get-VMHost | Get-AdvancedSetting -Name Config.HostAgent.plugins.solo.enableMob |
Set-AdvancedSetting -Value false
'@ }
    @{ Id = '1.11'; Title = 'ESXI-80-000052 The ESXi host Secure Shell (SSH) daemon must ignore .rhosts files. (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
$esxcli = Get-EsxCli -v2
$arguments = $esxcli.system.ssh.server.config.set.CreateArgs() $arguments.keyword = 'ignorerhosts'
'@ }
    @{ Id = '1.12'; Title = 'ESXI-80-000068 The ESXi host must set a timeout to automatically end idle shell sessions after fifteen minutes. (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Get-VMHost | Get-AdvancedSetting -Name UserVars.ESXiShellInteractiveTimeOut |
Set-AdvancedSetting -Value 900
'@ }
    @{ Id = '1.13'; Title = 'ESXI-80-000085 The ESXi host must implement Secure Boot enforcement. (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
$esxcli = Get-EsxCli -v2
$arguments = $esxcli.system.settings.encryption.set.CreateArgs() $arguments.requiresecureboot = $true
'@ }
    @{ Id = '1.15'; Title = 'ESXI-80-000111 The ESXi host must enforce an unlock timeout of 15 minutes after a user account is locked out. (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Get-VMHost | Get-AdvancedSetting -Name Security.AccountUnlockTime | Set-AdvancedSetting -Value 900
'@ }
    @{ Id = '1.16'; Title = 'ESXI-80-000113 The ESXi host must allocate audit record storage capacity to store at least one week''s worth of audit records. (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Get-VMHost | Get-AdvancedSetting -Name Syslog.global.auditRecord.storageCapacity | Set-AdvancedSetting -Value 100
'@ }
    @{ Id = '1.17'; Title = 'ESXI-80-000114 The ESXi host must offload logs via syslog. (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Get-VMHost | Get-AdvancedSetting -Name Syslog.global.logHost | Set-AdvancedSetting -Value "enter site specific servers"
'@ }
    @{ Id = '1.19'; Title = 'ESXI-80-000124 The ESXi host must synchronize internal information system clocks to an authoritative time source. (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
$NTPServers = "ntpserver1","ntpserver2"
Get-VMHost | Add-VMHostNTPServer $NTPServers
Get-VMHost | Get-VMHostService | Where {$_.Label -eq "NTP Daemon"} | Set-VMHostService -Policy On
Get-VMHost | Get-VMHostService | Where {$_.Label -eq "NTP Daemon"} | Start-VMHostService
'@ }
    @{ Id = '1.20'; Title = 'ESXI-80-000145 The ESXi host must enable bidirectional Challenge-Handshake Authentication Protocol (CHAP) authentication for Internet Small Computer Systems Interface (iSCSI) traffic. (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Get-VMHost | Get-VMHostHba | Where {$_.Type -eq "iscsi"} | Set-VMHostHba -ChapType Required -ChapName "chapname" -ChapPassword "password" -MutualChapEnabled $true -MutualChapName "mutualchapname" -
'@ }
    @{ Id = '1.22'; Title = 'ESXI-80-000187 The ESXi host Secure Shell (SSH) daemon must be configured to only use FIPS 140-2 validated ciphers. (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
$esxcli = Get-EsxCli -v2
$arguments = $esxcli.system.ssh.server.config.set.CreateArgs() $arguments.keyword = 'ciphers'
'@ }
    @{ Id = '1.23'; Title = 'ESXI-80-000189 The ESXi host DCUI.Access list must be verified. (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Get-VMHost | Get-AdvancedSetting -Name DCUI.Access | Set-AdvancedSetting -Value "root"
'@ }
    @{ Id = '1.24'; Title = 'ESXI-80-000191 The ESXi host must display the Standard Mandatory DOD Notice and Consent Banner before granting access to the system via Secure Shell (SSH). (Manual)'; Why = 'CIS marks it as Manual; it has a value to fill in; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Get-VMHost | Get-AdvancedSetting -Name Config.Etc.issue | Set-AdvancedSetting -Value "<Banner text above>"
'@ }
    @{ Id = '1.25'; Title = 'ESXI-80-000192 The ESXi host Secure Shell (SSH) daemon must display the Standard Mandatory DOD Notice and Consent Banner before granting access to the system. (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
$esxcli = Get-EsxCli -v2
$arguments = $esxcli.system.ssh.server.config.set.CreateArgs() $arguments.keyword = 'banner'
'@ }
    @{ Id = '1.26'; Title = 'ESXI-80-000193 The ESXi host must be configured to disable nonessential capabilities by disabling Secure Shell (SSH). (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Get-VMHost | Get-VMHostService | Where {$_.Label -eq "SSH"} | Set-VMHostService -Policy Off
Get-VMHost | Get-VMHostService | Where {$_.Label -eq "SSH"} | Stop-VMHostService
'@ }
    @{ Id = '1.27'; Title = 'ESXI-80-000194 The ESXi host must be configured to disable nonessential capabilities by disabling the ESXi shell. (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Get-VMHost | Get-VMHostService | Where {$_.Label -eq "ESXi Shell"} | Set-VMHostService -Policy Off
Get-VMHost | Get-VMHostService | Where {$_.Label -eq "ESXi Shell"} | Stop-VMHostService
'@ }
    @{ Id = '1.28'; Title = 'ESXI-80-000195 The ESXi host must automatically stop shell services after 10 minutes. (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Get-VMHost | Get-AdvancedSetting -Name UserVars.ESXiShellTimeOut | Set-AdvancedSetting -Value 600
'@ }
    @{ Id = '1.29'; Title = 'ESXI-80-000196 The ESXi host must set a timeout to automatically end idle DCUI sessions after 10 minutes. (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Get-VMHost | Get-AdvancedSetting -Name UserVars.DcuiTimeOut | Set-AdvancedSetting -Value 600
'@ }
    @{ Id = '1.33'; Title = 'ESXI-80-000202 The ESXi host Secure Shell (SSH) daemon must not allow host-based authentication. (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
$esxcli = Get-EsxCli -v2
$arguments = $esxcli.system.ssh.server.config.set.CreateArgs() $arguments.keyword = 'hostbasedauthentication'
'@ }
    @{ Id = '1.34'; Title = 'ESXI-80-000204 The ESXi host Secure Shell (SSH) daemon must not permit user environment settings. (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
$esxcli = Get-EsxCli -v2
$arguments = $esxcli.system.ssh.server.config.set.CreateArgs() $arguments.keyword = 'permituserenvironment'
'@ }
    @{ Id = '1.36'; Title = 'ESXI-80-000209 The ESXi host Secure Shell (SSH) daemon must not permit tunnels. (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
$esxcli = Get-EsxCli -v2
$arguments = $esxcli.system.ssh.server.config.set.CreateArgs() $arguments.keyword = 'permittunnel'
'@ }
    @{ Id = '1.39'; Title = 'ESXI-80-000212 The ESXi host must disable Simple Network Management Protocol (SNMP) v1 and v2c. (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Get-VMHostSnmp | Set-VMHostSnmp -Enabled $false
'@ }
    @{ Id = '1.41'; Title = 'ESXI-80-000214 The ESXi host must configure the firewall to block network traffic by default. (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
$esxcli = Get-EsxCli -v2
$arguments = $esxcli.network.firewall.set.CreateArgs()
'@ }
    @{ Id = '1.42'; Title = 'ESXI-80-000215 The ESXi host must enable Bridge Protocol Data Units (BPDU) filter on the host to prevent being locked out of physical switch ports with Portfast and BPDU Guard enabled. (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Get-VMHost | Get-AdvancedSetting -Name Net.BlockGuestBPDU | Set-AdvancedSetting -Value 1
'@ }
    @{ Id = '1.43'; Title = 'ESXI-80-000216 The ESXi host must configure virtual switch security policies to reject forged transmits. (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Get-VirtualSwitch | Get-SecurityPolicy | Set-SecurityPolicy -ForgedTransmits $false
Get-VirtualPortGroup | Get-SecurityPolicy | Set-SecurityPolicy -ForgedTransmitsInherited $true
'@ }
    @{ Id = '1.45'; Title = 'ESXI-80-000218 The ESXi host must configure virtual switch security policies to reject promiscuous mode requests. (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Get-VirtualSwitch | Get-SecurityPolicy | Set-SecurityPolicy -AllowPromiscuous $false
Get-VirtualPortGroup | Get-SecurityPolicy | Set-SecurityPolicy -AllowPromiscuousInherited $true
'@ }
    @{ Id = '1.46'; Title = 'ESXI-80-000219 The ESXi host must restrict use of the dvFilter network application programming interface (API). (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Get-VMHost | Get-AdvancedSetting -Name Net.DVFilterBindIpAddress | Set-AdvancedSetting -Value ""
'@ }
    @{ Id = '1.47'; Title = 'ESXI-80-000220 The ESXi host must restrict the use of Virtual Guest Tagging (VGT) on standard switches. (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Get-VirtualPortGroup -Name "portgroup name" | Set-VirtualPortGroup -VLanId "New VLAN"
'@ }
    @{ Id = '1.49'; Title = 'ESXI-80-000222 The ESXi host must not suppress warnings that the local or remote shell sessions are enabled. (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Get-VMHost | Get-AdvancedSetting -Name UserVars.SuppressShellWarning | Set-AdvancedSetting -Value 0
'@ }
    @{ Id = '1.50'; Title = 'ESXI-80-000223 The ESXi host must not suppress warnings about unmitigated hyperthreading vulnerabilities. (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Get-VMHost | Get-AdvancedSetting -Name UserVars.SuppressHyperthreadWarning |
Set-AdvancedSetting -Value 0
'@ }
    @{ Id = '1.51'; Title = 'ESXI-80-000224 The ESXi host must verify certificates for SSL syslog endpoints. (Manual)'; Why = 'CIS marks it as Manual; it has a value to fill in; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Get-VMHost | Get-AdvancedSetting -Name Syslog.global.certificate.checkSSLCerts |
Set-AdvancedSetting -Value "true"
$esxcli = Get-EsxCli -v2
$arguments = $esxcli.system.security.certificatestore.add.CreateArgs() $arguments.filename = <path/to/cacert>
'@ }
    @{ Id = '1.52'; Title = 'ESXI-80-000225 The ESXi host must enable volatile key destruction. (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Get-VMHost | Get-AdvancedSetting -Name Mem.MemEagerZero | Set-AdvancedSetting -Value 1
'@ }
    @{ Id = '1.53'; Title = 'ESXI-80-000226 The ESXi host must configure a session timeout for the vSphere API. (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Get-VMHost | Get-AdvancedSetting -Name
'@ }
    @{ Id = '1.54'; Title = 'ESXI-80-000227 The ESXi host must be configured with an appropriate maximum password age. (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Get-VMHost | Get-AdvancedSetting -Name Security.PasswordMaxDays | Set-AdvancedSetting -Value 90
'@ }
    @{ Id = '1.55'; Title = 'ESXI-80-000228 The ESXi Common Information Model (CIM) service must be disabled. (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Get-VMHost | Get-VMHostService | Where {$_.Label -eq "CIM Server"} | Set-VMHostService -Policy Off
Get-VMHost | Get-VMHostService | Where {$_.Label -eq "CIM Server"} | Stop-VMHostService
'@ }
    @{ Id = '1.57'; Title = 'ESXI-80-000230 The ESXi host Secure Shell (SSH) daemon must disable port forwarding. (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
$esxcli = Get-EsxCli -v2
$arguments = $esxcli.system.ssh.server.config.set.CreateArgs() $arguments.keyword = 'allowtcpforwarding'
'@ }
    @{ Id = '1.58'; Title = 'ESXI-80-000231 The ESXi host OpenSLP service must be disabled. (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Get-VMHost | Get-VMHostService | Where {$_.Label -eq "slpd"} | Set-VMHostService -Policy Off
Get-VMHost | Get-VMHostService | Where {$_.Label -eq "slpd"} | Stop-VMHostService
'@ }
    @{ Id = '1.59'; Title = 'ESXI-80-000232 The ESXi host must enable audit logging. (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Get-VMHost | Get-AdvancedSetting -Name Syslog.global.auditRecord.storageEnable |
Set-AdvancedSetting -Value "true"
'@ }
    @{ Id = '1.60'; Title = 'ESXI-80-000233 The ESXi host must off-load audit records via syslog. (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Get-VMHost | Get-AdvancedSetting -Name Syslog.global.auditRecord.remoteEnable |
Set-AdvancedSetting -Value "true"
'@ }
    @{ Id = '1.61'; Title = 'ESXI-80-000234 The ESXi host must enable strict x509 verification for SSL syslog endpoints. (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Get-VMHost | Get-AdvancedSetting -Name
'@ }
    @{ Id = '1.62'; Title = 'ESXI-80-000235 The ESXi host must forward audit records containing information to establish what type of events occurred. (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Get-VMHost | Get-AdvancedSetting -Name Syslog.global.logLevel | Set-AdvancedSetting -Value "info"
'@ }
    @{ Id = '1.65'; Title = 'ESXI-80-000238 The ESXi host must require TPM-based configuration encryption. (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
$esxcli = Get-EsxCli -v2
$arguments = $esxcli.system.settings.encryption.set.CreateArgs() $arguments.mode = "TPM"
'@ }
    @{ Id = '1.66'; Title = 'ESXI-80-000239 The ESXi host must configure the firewall to restrict access to services running on the host. (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
$esxcli = Get-EsxCli -v2
$arguments = $esxcli.network.firewall.ruleset.set.CreateArgs() $arguments.rulesetid = "sshServer"
$arguments = $esxcli.network.firewall.ruleset.allowedip.add.CreateArgs() $arguments.rulesetid = "sshServer"
'@ }
    @{ Id = '1.68'; Title = 'ESXI-80-000241 The ESXi host must not use the default Active Directory ESX Admin group. (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Get-VMHost | Get-AdvancedSetting -Name
'@ }
    @{ Id = '1.69'; Title = 'ESXI-80-000244 The ESXi host must enforce the exclusive running of executables from approved VIBs. (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Get-VMHost | Get-AdvancedSetting -Name VMkernel.Boot.execInstalledOnly | Set-AdvancedSetting -Value True
Get-VMHost | Get-AdvancedSetting -Name Syslog.global.logDir | Set-AdvancedSetting -Value "New Log Location"
'@ }
    @{ Id = '1.70'; Title = 'ESXI-80-000245 The ESXi host must use sufficient entropy for cryptographic operations. (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
$esxcli = Get-EsxCli -v2
$arguments = $esxcli.system.settings.kernel.set.CreateArgs()
'@ }
    @{ Id = '1.72'; Title = 'ESXI-80-000246 The ESXi host must not enable log filtering. (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
$esxcli = Get-EsxCli -v2
$arguments = $esxcli.system.syslog.config.logfilter.set.CreateArgs() $arguments.logfilteringenabled = $false
'@ }
    @{ Id = '1.73'; Title = 'ESXI-80-000247 The ESXi host must use DOD-approved encryption to protect the confidentiality of network sessions. (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
$esxcli = Get-EsxCli -v2
$arguments = $esxcli.system.tls.server.set.CreateArgs()
'@ }
    @{ Id = '1.74'; Title = 'ESXI-80-000248 The ESXi host must disable key persistence. (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
$esxcli = Get-EsxCli -v2
$arguments = $esxcli.system.security.keypersistence.disable.CreateArgs() $arguments.removeallstoredkeys = $true
'@ }
    @{ Id = '1.75'; Title = 'ESXI-80-000249 The ESXi host must deny shell access for the dcui account. (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
$esxcli = Get-EsxCli -v2
$arguments = $esxcli.system.account.set.CreateArgs()
'@ }
    @{ Id = '1.76'; Title = 'ESXI-80-000250 The ESXi host must disable virtual hardware management network interfaces. (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Get-VMHost | Get-AdvancedSetting -Name Net.BMCNetworkEnable | Set-AdvancedSetting -Value 0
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
