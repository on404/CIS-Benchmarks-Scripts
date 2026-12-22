#Requires -Version 5.1
<#
  CIS Microsoft Exchange 2016 Mailbox Server STIG Benchmark v1.0.0 - CAT II
  The commands from the benchmark, one setting at a time. Nothing changes without -Apply.
  List the settings:             .\cat2_exchange_2016_mailbox_server_stig_v1.ps1
  List them with the commands:   .\cat2_exchange_2016_mailbox_server_stig_v1.ps1 -Show
  Preview settings:              .\cat2_exchange_2016_mailbox_server_stig_v1.ps1 -Apply -Only 1.1,1.3 -WhatIf
  Run settings by number:        .\cat2_exchange_2016_mailbox_server_stig_v1.ps1 -Apply -Only 1.1,1.3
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
    @{ Id = '1.1'; Title = 'EX16-MB-000010 Exchange must have Administrator audit logging enabled. (Manual)'; Why = 'CIS marks it as Manual; it changes a live service and can use example names'; Code = @'
Set-AdminAuditLogConfig -AdminAuditLogEnabled $true
'@ }
    @{ Id = '1.3'; Title = 'EX16-MB-000030 Exchange auto-forwarding email to remote domains must be disabled or restricted. (Manual)'; Why = 'CIS marks it as Manual; it has a value to fill in; it changes a live service and can use example names'; Code = @'
Set-RemoteDomain -Identity <'IdentityName'> -AutoForwardEnabled $false
New-RemoteDomain -Name <NewRemoteDomainName> -DomainName <SMTP Address>
Set-RemoteDomain -Identity <'RemoteDomainIdentity'> -AutoForwardEnabled $true
'@ }
    @{ Id = '1.4'; Title = 'EX16-MB-000040 Exchange Connectivity logging must be enabled. (Manual)'; Why = 'CIS marks it as Manual; it has a value to fill in; it changes a live service and can use example names'; Code = @'
Set-TransportService -Identity <'IdentityName'> -ConnectivityLogEnabled $true
'@ }
    @{ Id = '1.5'; Title = 'EX16-MB-000050 The Exchange Email Diagnostic log level must be set to the lowest level. (Manual)'; Why = 'CIS marks it as Manual; it has a value to fill in; it changes a live service and can use example names'; Code = @'
Set-EventLogLevel -Identity <'IdentityName\EventlogName'> -Level Lowest
'@ }
    @{ Id = '1.8'; Title = 'EX16-MB-000080 Exchange Email Subject Line logging must be disabled. (Manual)'; Why = 'CIS marks it as Manual; it changes a live service and can use example names'; Code = @'
Set-Transportservice -MessageTrackingLogSubjectLoggingEnabled $False
'@ }
    @{ Id = '1.9'; Title = 'EX16-MB-000090 Exchange Message Tracking Logging must be enabled. (Manual)'; Why = 'CIS marks it as Manual; it has a value to fill in; it changes a live service and can use example names'; Code = @'
Set-Transportservice <IdentityName> -MessageTrackingLogEnabled $true
'@ }
    @{ Id = '1.11'; Title = 'EX16-MB-000110 Exchange Send Fatal Errors to Microsoft must be disabled. (Manual)'; Why = 'CIS marks it as Manual; it has a value to fill in; it changes a live service and can use example names'; Code = @'
Set-ExchangeServer -Identity <'IdentityName'> -ErrorReportingEnabled $false
'@ }
    @{ Id = '1.13'; Title = 'EX16-MB-000130 Exchange must not send Customer Experience reports to Microsoft. (Manual)'; Why = 'CIS marks it as Manual; it changes a live service and can use example names'; Code = @'
Set-OrganizationConfig -CustomerFeedbackEnabled $false
'@ }
    @{ Id = '1.17'; Title = 'EX16-MB-000170 Exchange Local machine policy must require signed scripts. (Manual)'; Why = 'CIS marks it as Manual; it changes a live service and can use example names'; Code = @'
Set-ExecutionPolicy RemoteSigned
'@ }
    @{ Id = '1.21'; Title = 'EX16-MB-000210 Exchange Internet-facing Send connectors must specify a Smart Host. (Manual)'; Why = 'CIS marks it as Manual; it has a value to fill in; it changes a live service and can use example names'; Code = @'
Set-SendConnector -Identity <'IdentityName'> -SmartHosts <'IP Address of Smart Host'> -DNSRoutingEnabled $false
'@ }
    @{ Id = '1.22'; Title = 'EX16-MB-000220 Exchange internal Receive connectors must require encryption. (Manual)'; Why = 'CIS marks it as Manual; it has a value to fill in; it changes a live service and can use example names'; Code = @'
Set-ReceiveConnector -Identity <'IdentityName'> -AuthMechanism 'Tls'
'@ }
    @{ Id = '1.23'; Title = 'EX16-MB-000270 Exchange Mailboxes must be retained until backups are complete. (Manual)'; Why = 'CIS marks it as Manual; it has a value to fill in; it changes a live service and can use example names'; Code = @'
Set-MailboxDatabase -Identity <'IdentityName'> -RetainDeletedItemsUntilBackup $true
'@ }
    @{ Id = '1.24'; Title = 'EX16-MB-000290 Exchange email forwarding must be restricted. (Manual)'; Why = 'CIS marks it as Manual; it has a value to fill in; it changes a live service and can use example names'; Code = @'
Set-Mailbox -Identity <'IdentityName'> -ForwardingSMTPAdddress $null
'@ }
    @{ Id = '1.39'; Title = 'EX16-MB-000480 Exchange external/Internet-bound automated response messages must be disabled. (Manual)'; Why = 'CIS marks it as Manual; it has a value to fill in; it changes a live service and can use example names'; Code = @'
Set-RemoteDomain -Identity <'IdentityName'> -AllowedOOFType 'InternalLegacy'
Set-ReceiveConnector -Identity <'IdentityName'> -PermissionGroups and enter a valid value user group.
'@ }
    @{ Id = '1.41'; Title = 'EX16-MB-000500 Exchange must have anti-spam filtering enabled. (Manual)'; Why = 'CIS marks it as Manual; it changes a live service and can use example names'; Code = @'
Set-ContentFilterConfig -Enabled $true
Set-SenderFilterConfig -Enabled $true
Set-SenderIDConfig -Enabled $true
Set-SenderReputationConfig -Enabled $true
'@ }
    @{ Id = '1.42'; Title = 'EX16-MB-000510 Exchange must have anti-spam filtering configured. (Manual)'; Why = 'CIS marks it as Manual; it has a value to fill in; it changes a live service and can use example names'; Code = @'
Set-TransportConfig -InternalSMTPServers @{Add=''}
Set-TransportConfig -InternalSMTPServers @{Add='',''}
'@ }
    @{ Id = '1.43'; Title = 'EX16-MB-000520 Exchange must not send automated replies to remote domains. (Manual)'; Why = 'CIS marks it as Manual; it has a value to fill in; it changes a live service and can use example names'; Code = @'
Set-RemoteDomain -Identity <'IdentityName'> -AutoReplyEnabled $false
'@ }
    @{ Id = '1.51'; Title = 'EX16-MB-000610 Exchange Outlook Anywhere clients must use NTLM authentication to access email. (Manual)'; Why = 'CIS marks it as Manual; it has a value to fill in; it changes a live service and can use example names'; Code = @'
Set-OutlookAnywhere -Identity '<IdentityName'> -InternalClientAuthenticationMethod NTLM
Set-OutlookAnywhere -Identity '<IdentityName'> -ExternalClientAuthenticationMethod NTLM
'@ }
    @{ Id = '1.53'; Title = 'EX16-MB-000630 Exchange must not send delivery reports to remote domains. (Manual)'; Why = 'CIS marks it as Manual; it has a value to fill in; it changes a live service and can use example names'; Code = @'
Set-RemoteDomain -Identity <'IdentityName'> -DeliveryReportEnabled $false
'@ }
    @{ Id = '1.54'; Title = 'EX16-MB-000640 Exchange must not send nondelivery reports to remote domains. (Manual)'; Why = 'CIS marks it as Manual; it has a value to fill in; it changes a live service and can use example names'; Code = @'
Set-RemoteDomain -Identity <'IdentityName'> -NDREnabled $false
'@ }
    @{ Id = '1.55'; Title = 'EX16-MB-000660 Exchange Internal Send connectors must use an authentication level. (Manual)'; Why = 'CIS marks it as Manual; it has a value to fill in; it changes a live service and can use example names'; Code = @'
Set-SendConnector -Identity <'IdentityName'> -TlsAuthLevel DomainValidation
Set-ReceiveConnector -Identity <'IdentityName'> -Banner '220 SMTP Server Ready'
'@ }
    @{ Id = '1.57'; Title = 'EX16-MB-000670 Exchange must provide Mailbox databases in a highly available and redundant configuration. (Manual)'; Why = 'CIS marks it as Manual; it changes a live service and can use example names'; Code = @'
New-DatabaseAvailabilityGroup
'@ }
    @{ Id = '1.61'; Title = 'EX16-MB-002900 Exchange must use encryption for RPC client access. (Manual)'; Why = 'CIS marks it as Manual; it has a value to fill in; it changes a live service and can use example names'; Code = @'
Set-RpcClientAccess -Server <ServerName> -EncryptionRequired $true
'@ }
    @{ Id = '1.63'; Title = 'EX16-MB-002920 Exchange must have forms-based authentication disabled. (Manual)'; Why = 'CIS marks it as Manual; it has a value to fill in; it changes a live service and can use example names'; Code = @'
Set-OwaVirtualDirectory -Identity <'IdentityName'> -FormsAuthentication $false
'@ }
    @{ Id = '1.64'; Title = 'EX16-MB-002930 Exchange must have authenticated access set to Integrated Windows Authentication only. (Manual)'; Why = 'CIS marks it as Manual; it has a value to fill in; it changes a live service and can use example names'; Code = @'
Set-OwaVirtualDirectory -Identity '<IdentityName>' -WindowsAuthentication $true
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
