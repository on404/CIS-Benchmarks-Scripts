#Requires -Version 5.1
<#
  CIS Microsoft Exchange 2019 Mailbox Server STIG Benchmark v1.0.0 - CAT II
  The commands from the benchmark, one setting at a time. Nothing changes without -Apply.
  List the settings:             .\cat2_exchange_2019_mailbox_server_stig_v1.ps1
  List them with the commands:   .\cat2_exchange_2019_mailbox_server_stig_v1.ps1 -Show
  Preview settings:              .\cat2_exchange_2019_mailbox_server_stig_v1.ps1 -Apply -Only 1.1,1.2 -WhatIf
  Run settings by number:        .\cat2_exchange_2019_mailbox_server_stig_v1.ps1 -Apply -Only 1.1,1.2
  Needs: the Exchange Management Shell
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
    @{ Id = '1.1'; Title = 'EX19-MB-000006 Exchange must use encryption for RPC client access. (Manual)'; Why = 'CIS marks it as Manual; it has a value to fill in; it changes a live service and can use example names'; Code = @'
Set-RpcClientAccess -Server <ServerName> -EncryptionRequired $true
'@ }
    @{ Id = '1.2'; Title = 'EX19-MB-000007 Exchange must use encryption for Outlook Web App (OWA) access. (Manual)'; Why = 'CIS marks it as Manual; it has a value to fill in; it changes a live service and can use example names'; Code = @'
Set-OwaVirtualDirectory -Identity "<Server>\owa (Default Web Site) -InternalUrl "https://mail.contoso.com/owa" -ExternalUrl "https://mail.contoso.com/owa"
'@ }
    @{ Id = '1.3'; Title = 'EX19-MB-000008 Exchange must have forms-based authentication enabled. (Manual)'; Why = 'CIS marks it as Manual; it has a value to fill in; it changes a live service and can use example names'; Code = @'
Set-OwaVirtualDirectory -Identity <'IdentityName'> -FormsAuthentication $false
'@ }
    @{ Id = '1.4'; Title = 'EX19-MB-000016 Exchange must have administrator audit logging enabled. (Manual)'; Why = 'CIS marks it as Manual; it changes a live service and can use example names'; Code = @'
Set-AdminAuditLogConfig -AdminAuditLogEnabled $true
'@ }
    @{ Id = '1.6'; Title = 'EX19-MB-000020 Exchange must have authenticated access set to integrated Windows authentication only. (Manual)'; Why = 'CIS marks it as Manual; it has a value to fill in; it changes a live service and can use example names'; Code = @'
Set-OwaVirtualDirectory -Identity '<IdentityName>' -WindowsAuthentication $true
'@ }
    @{ Id = '1.7'; Title = 'EX19-MB-000021 Exchange auto-forwarding email to remote domains must be disabled or restricted. (Manual)'; Why = 'CIS marks it as Manual; it has a value to fill in; it changes a live service and can use example names'; Code = @'
Set-RemoteDomain -Identity <'IdentityName'> -AutoForwardEnabled $false

New-RemoteDomain -Name <NewRemoteDomainName> -DomainName <SMTP Address>

Set-RemoteDomain -Identity <'RemoteDomainIdentity'> -AutoForwardEnabled $true
'@ }
    @{ Id = '1.8'; Title = 'EX19-MB-000031 Exchange connectivity logging must be enabled. (Manual)'; Why = 'CIS marks it as Manual; it has a value to fill in; it changes a live service and can use example names'; Code = @'
Set-TransportService -Identity <'IdentityName'> -ConnectivityLogEnabled $true
'@ }
    @{ Id = '1.9'; Title = 'EX19-MB-000032 The Exchange email diagnostic log level must be set to the lowest level. (Manual)'; Why = 'CIS marks it as Manual; it has a value to fill in; it changes a live service and can use example names'; Code = @'
Set-EventLogLevel -Identity <'IdentityName\EventlogName'> -Level Lowest
'@ }
    @{ Id = '1.11'; Title = 'EX19-MB-000034 The RBAC role for audit log management must be defined and restricted. (Manual)'; Why = 'CIS marks it as Manual; it has a value to fill in; it changes a live service and can use example names'; Code = @'
"Add-RoleGroupMember -Identity "Records Management" -Member <user>"
'@ }
    @{ Id = '1.12'; Title = 'EX19-MB-000040 Exchange email subject line logging must be disabled. (Manual)'; Why = 'CIS marks it as Manual; it changes a live service and can use example names'; Code = @'
Set-Transportservice -MessageTrackingLogSubjectLoggingEnabled $False
'@ }
    @{ Id = '1.13'; Title = 'EX19-MB-000041 Exchange message tracking logging must be enabled. (Manual)'; Why = 'CIS marks it as Manual; it has a value to fill in; it changes a live service and can use example names'; Code = @'
Set-TransportService <IdentityName> -MessageTrackingLogEnabled $true
'@ }
    @{ Id = '1.20'; Title = 'EX19-MB-000061 Exchange local machine policy must require signed scripts. (Manual)'; Why = 'CIS marks it as Manual; it changes a live service and can use example names'; Code = @'
Set-ExecutionPolicy RemoteSigned
'@ }
    @{ Id = '1.21'; Title = 'EX19-MB-000063 Exchange Send Fatal Errors to Microsoft must be disabled. (Manual)'; Why = 'CIS marks it as Manual; it has a value to fill in; it changes a live service and can use example names'; Code = @'
Set-ExchangeServer -Identity <'IdentityName'> -ErrorReportingEnabled $false
'@ }
    @{ Id = '1.22'; Title = 'EX19-MB-000064 Exchange must not send customer experience reports to Microsoft. (Manual)'; Why = 'CIS marks it as Manual; it changes a live service and can use example names'; Code = @'
Set-OrganizationConfig -CustomerFeedbackEnabled $false
'@ }
    @{ Id = '1.23'; Title = 'EX19-MB-000065 The Exchange Internet Message Access Protocol 4 (IMAP4) service must be disabled. (Manual)'; Why = 'CIS marks it as Manual; it has a value to fill in; it changes a live service and can use example names'; Code = @'
Get-Service -Name MSExchangeIMAPBE,MSExchangeImap4 |ForEach-Object {Set-Service -Name $_.Name -StartupType Disabled}
'@ }
    @{ Id = '1.24'; Title = 'EX19-MB-000066 The Exchange Post Office Protocol 3 (POP3) service must be disabled. (Manual)'; Why = 'CIS marks it as Manual; it has a value to fill in; it changes a live service and can use example names'; Code = @'
Get-Service -Name MSExchangePop3,MSExchangePOP3BE |ForEach-Object {Set-Service -Name $_.Name -StartupType Disabled}
'@ }
    @{ Id = '1.25'; Title = 'EX19-MB-000105 Exchange Mailbox databases must reside on a dedicated partition. (Manual)'; Why = 'CIS marks it as Manual; it has a value to fill in; it changes a live service and can use example names'; Code = @'
Move-DatabasePath -Identity "<name of database>" -EdbFilePath "<drive>:\PathToDatabase\<MailboxDatabase.edb>" -LogFolderPath "<drive>:\LogFolderPath\"

Move-DatabasePath -Identity "Database1" -EdbFilePath "D:\MailboxDBs\Database1.edb" -LogFolderPath "D:\MailboxDBLogs\"
'@ }
    @{ Id = '1.26'; Title = 'EX19-MB-000106 Exchange internet-facing send connectors must specify a smart host. (Manual)'; Why = 'CIS marks it as Manual; it has a value to fill in; it changes a live service and can use example names'; Code = @'
Set-SendConnector -Identity <'IdentityName'> -SmartHosts <'IP Address of Smart Host'> -DNSRoutingEnabled $false
'@ }
    @{ Id = '1.27'; Title = 'EX19-MB-000115 Exchange mailboxes must be retained until backups are complete. (Manual)'; Why = 'CIS marks it as Manual; it has a value to fill in; it changes a live service and can use example names'; Code = @'
Set-MailboxDatabase -Identity <'IdentityName'> -RetainDeletedItemsUntilBackup $true
'@ }
    @{ Id = '1.28'; Title = 'EX19-MB-000116 Exchange email forwarding must be restricted. (Manual)'; Why = 'CIS marks it as Manual; it has a value to fill in; it changes a live service and can use example names'; Code = @'
Set-Mailbox -Identity <'IdentityName'> -ForwardingSMTPAdddress $null
'@ }
    @{ Id = '1.29'; Title = 'EX19-MB-000117 Exchange email-forwarding SMTP domains must be restricted. (Manual)'; Why = 'CIS marks it as Manual; it has a value to fill in; it changes a live service and can use example names'; Code = @'
Set-RemoteDomain -Identity <RemoteDomainIdParameter>  -AutoForwardEnabled $true

Set-RemoteDomain -Identity [RemoteDomainIdentity] -AutoForwardingEnabled $false
'@ }
    @{ Id = '1.43'; Title = 'EX19-MB-000135 Exchange internal receive connectors must not allow anonymous connections. (Manual)'; Why = 'CIS marks it as Manual; it has a value to fill in; it changes a live service and can use example names'; Code = @'
Set-ReceiveConnector -Identity ['IdentityName'] -PermissionGroups and enter a valid value user group.

Set-ReceiveConnector -Identity <'IdentityName'> -PermissionGroups ExchangeUsers
'@ }
    @{ Id = '1.44'; Title = 'EX19-MB-000137 Exchange must have anti-spam filtering installed. (Manual)'; Why = 'CIS marks it as Manual; it changes a live service and can use example names'; Code = @'
& $env:ExchangeInstallPath\Scripts\Install-AntiSpamAgents.ps1
'@ }
    @{ Id = '1.45'; Title = 'EX19-MB-000136 Exchange external/internet-bound automated response messages must be disabled. (Manual)'; Why = 'CIS marks it as Manual; it has a value to fill in; it changes a live service and can use example names'; Code = @'
Set-RemoteDomain -Identity <'IdentityName'> -AllowedOOFType 'InternalLegacy'
'@ }
    @{ Id = '1.46'; Title = 'EX19-MB-000138 Exchange must have anti-spam filtering enabled. (Manual)'; Why = 'CIS marks it as Manual; it changes a live service and can use example names'; Code = @'
Set-ContentFilterConfig -Enabled $true
Set-SenderFilterConfig -Enabled $true
Set-SenderIDConfig -Enabled $true
Set-SenderReputationConfig -Enabled $true
'@ }
    @{ Id = '1.47'; Title = 'EX19-MB-000139 Exchange must have anti-spam filtering configured. (Manual)'; Why = 'CIS marks it as Manual; it has a value to fill in; it changes a live service and can use example names'; Code = @'
Set-TransportConfig -InternalSMTPServers @{Add='<ip address1>'}

Set-TransportConfig -InternalSMTPServers @{Add='<ip address1>','<ip
address2>'}
'@ }
    @{ Id = '1.48'; Title = 'EX19-MB-000140 Exchange must not send automated replies to remote domains. (Manual)'; Why = 'CIS marks it as Manual; it has a value to fill in; it changes a live service and can use example names'; Code = @'
Set-RemoteDomain -Identity <'IdentityName'> -AutoReplyEnabled $false
'@ }
    @{ Id = '1.50'; Title = 'EX19-MB-000146 Exchange antimalware agent must be enabled and configured. (Manual)'; Why = 'CIS marks it as Manual; it changes a live service and can use example names'; Code = @'
& $env:ExchangeInstallPath\Scripts\Enable-AntimalwareScanning.ps1

Restart-Service MSExchangeTransport
'@ }
    @{ Id = '1.51'; Title = 'EX19-MB-000147 The Exchange malware scanning agent must be configured for automatic updates. (Manual)'; Why = 'CIS marks it as Manual; it has a value to fill in; it changes a live service and can use example names'; Code = @'
Set-MalwareFilteringServer -Identity <Identity> -UpdateFrequency <integer>
'@ }
    @{ Id = '1.58'; Title = 'EX19-MB-000203 Exchange Outlook Anywhere clients must use NTLM authentication to access email. (Manual)'; Why = 'CIS marks it as Manual; it has a value to fill in; it changes a live service and can use example names'; Code = @'
Set-OutlookAnywhere -Identity '<IdentityName'> -InternalClientAuthenticationMethod NTLM

Set-OutlookAnywhere -Identity '<IdentityName'> -ExternalClientAuthenticationMethod NTLM
'@ }
    @{ Id = '1.60'; Title = 'EX19-MB-000230 Exchange must not send delivery reports to remote domains. (Manual)'; Why = 'CIS marks it as Manual; it has a value to fill in; it changes a live service and can use example names'; Code = @'
Set-RemoteDomain -Identity <'IdentityName'> -DeliveryReportEnabled $false
'@ }
    @{ Id = '1.61'; Title = 'EX19-MB-000231 Exchange must not send nondelivery reports to remote domains. (Manual)'; Why = 'CIS marks it as Manual; it has a value to fill in; it changes a live service and can use example names'; Code = @'
Set-RemoteDomain -Identity <'IdentityName'> -NDREnabled $false
'@ }
    @{ Id = '1.62'; Title = 'EX19-MB-000232 The Exchange SMTP automated banner response must not reveal server details. (Manual)'; Why = 'CIS marks it as Manual; it has a value to fill in; it changes a live service and can use example names'; Code = @'
Set-ReceiveConnector -Identity <'IdentityName'> -Banner '220 SMTP Server Ready'
'@ }
    @{ Id = '1.63'; Title = 'EX19-MB-000233 Exchange internal send connectors must use an authentication level. (Manual)'; Why = 'CIS marks it as Manual; it has a value to fill in; it changes a live service and can use example names'; Code = @'
Set-SendConnector -Identity <'IdentityName'> -TlsAuthLevel DomainValidation
'@ }
    @{ Id = '1.67'; Title = 'EX19-MB-000283 Exchange must be configured in accordance with the security configuration settings based on DOD security configuration or implementation guidance, including STIGs, NSA configuration guides, CTOs, and ... (Manual)'; Why = 'CIS marks it as Manual; it changes a live service and can use example names'; Code = @'
Set-WebBinding -Name 'Default Web Site' -BindingInformation "127.0.0.1:443:" -PropertyName Port -Value 443
Set-WebBinding -Name 'Default Web Site' -BindingInformation ":443:" -PropertyName Port -Value 443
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
