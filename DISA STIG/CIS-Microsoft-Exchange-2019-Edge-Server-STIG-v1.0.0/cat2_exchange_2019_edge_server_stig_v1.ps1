#Requires -Version 5.1
<#
  CIS Microsoft Exchange 2019 Edge Server STIG Benchmark v1.0.0 - CAT II
  The commands from the benchmark, one setting at a time. Nothing changes without -Apply.
  List the settings:             .\cat2_exchange_2019_edge_server_stig_v1.ps1
  List them with the commands:   .\cat2_exchange_2019_edge_server_stig_v1.ps1 -Show
  Preview settings:              .\cat2_exchange_2019_edge_server_stig_v1.ps1 -Apply -Only 1.3,1.4 -WhatIf
  Run settings by number:        .\cat2_exchange_2019_edge_server_stig_v1.ps1 -Apply -Only 1.3,1.4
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
    @{ Id = '1.3'; Title = 'EX19-ED-000017 Exchange must have accepted domains configured. (Manual)'; Why = 'CIS marks it as Manual; it has a value to fill in; it changes a live service and can use example names'; Code = @'
Set-AcceptedDomain -Identity <'IdentityName'> -MakeDefault $true
'@ }
    @{ Id = '1.4'; Title = 'EX19-ED-000019 Exchange external Receive connectors must be domain secure-enabled. (Manual)'; Why = 'CIS marks it as Manual; it has a value to fill in; it changes a live service and can use example names'; Code = @'
Set-ReceiveConnector -Identity <'IdentityName'> -DomainSecureEnabled $true
'@ }
    @{ Id = '1.5'; Title = 'EX19-ED-000026 The Exchange email diagnostic log level must be set to the lowest level. (Manual)'; Why = 'CIS marks it as Manual; it has a value to fill in; it changes a live service and can use example names'; Code = @'
Set-EventLogLevel -Identity <'IdentityName\EventlogName'> -Level Lowest
'@ }
    @{ Id = '1.6'; Title = 'EX19-ED-000027 Exchange connectivity logging must be enabled. (Manual)'; Why = 'CIS marks it as Manual; it has a value to fill in; it changes a live service and can use example names'; Code = @'
Set-TransportService -Identity <'IdentityName'> -ConnectivityLogEnabled $true
'@ }
    @{ Id = '1.8'; Title = 'EX19-ED-000034 Exchange message tracking logging must be enabled. (Manual)'; Why = 'CIS marks it as Manual; it has a value to fill in; it changes a live service and can use example names'; Code = @'
Set-Transportservice <IdentityName> -MessageTrackingLogEnabled $true
'@ }
    @{ Id = '1.13'; Title = 'EX19-ED-000053 Exchange local machine policy must require signed scripts. (Manual)'; Why = 'CIS marks it as Manual; it changes a live service and can use example names'; Code = @'
Set-ExecutionPolicy RemoteSigned
'@ }
    @{ Id = '1.14'; Title = 'EX19-ED-000055 Exchange must not send customer experience reports to Microsoft. (Manual)'; Why = 'CIS marks it as Manual; it changes a live service and can use example names'; Code = @'
Set-OrganizationConfig -CustomerFeedbackEnabled $false
'@ }
    @{ Id = '1.15'; Title = 'EX19-ED-000056 Exchange Send Fatal Errors to Microsoft must be disabled. (Manual)'; Why = 'CIS marks it as Manual; it has a value to fill in; it changes a live service and can use example names'; Code = @'
Set-ExchangeServer -Identity <'IdentityName'> -ErrorReportingEnabled $false
'@ }
    @{ Id = '1.17'; Title = 'EX19-ED-000095 Exchange internet-facing send connectors must specify a Smart Host. (Manual)'; Why = 'CIS marks it as Manual; it has a value to fill in; it changes a live service and can use example names'; Code = @'
Set-SendConnector <'IdentityName'> -SmartHosts <'IP Address of Smart Host'> -DNSRoutingEnabled $false
'@ }
    @{ Id = '1.18'; Title = 'EX19-ED-000098 Exchange internal send connectors must use domain security (mutual authentication Transport Layer Security). (Manual)'; Why = 'CIS marks it as Manual; it has a value to fill in; it changes a live service and can use example names'; Code = @'
Set-SendConnector <'IdentityName'> -DomainSecureEnabled $true
'@ }
    @{ Id = '1.19'; Title = 'EX19-ED-000099 Exchange internet-facing receive connectors must offer Transport Layer Security (TLS) before using basic authentication. (Manual)'; Why = 'CIS marks it as Manual; it has a value to fill in; it changes a live service and can use example names'; Code = @'
Set-ReceiveConnector -Identity <'IdentityName'> -AuthMechanism 'Tls, BasicAuth, BasicAuthRequireTLS'
'@ }
    @{ Id = '1.21'; Title = 'EX19-ED-000110 Exchange Outbound Connection Timeout must be 10 minutes or less. (Manual)'; Why = 'CIS marks it as Manual; it has a value to fill in; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Set-SendConnector -Identity <'IdentityName'> -ConnectionInactivityTimeOut 00:10:00
'@ }
    @{ Id = '1.22'; Title = 'EX19-ED-000111 Exchange Outbound Connection limit per Domain Count must be controlled. (Manual)'; Why = 'CIS marks it as Manual; it has a value to fill in; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Set-TransportService -Identity <'IdentityName'> -MaxPerDomainOutboundConnections 20
'@ }
    @{ Id = '1.23'; Title = 'EX19-ED-000112 Exchange receive connector maximum hop count must be 60. (Manual)'; Why = 'CIS marks it as Manual; it has a value to fill in; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Set-ReceiveConnector -Identity <'IdentityName'> -MaxHopCount 60
'@ }
    @{ Id = '1.24'; Title = 'EX19-ED-000113 Exchange receive connectors must control the number of recipients per message. (Manual)'; Why = 'CIS marks it as Manual; it has a value to fill in; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Set-ReceiveConnector -Identity <'IdentityName'> -MaxRecipientsPerMessage 5000
'@ }
    @{ Id = '1.25'; Title = 'EX19-ED-000114 Exchange send connector connections count must be limited. (Manual)'; Why = 'CIS marks it as Manual; it has a value to fill in; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Set-TransportService -Identity <'IdentityName'> -MaxOutboundConnections 1000
'@ }
    @{ Id = '1.26'; Title = 'EX19-ED-000115 Exchange message size restrictions must be controlled on Send connectors. (Manual)'; Why = 'CIS marks it as Manual; it has a value to fill in; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Set-SendConnector -Identity <'IdentityName'> -MaxMessageSize <MaxSendSize>
'@ }
    @{ Id = '1.27'; Title = 'EX19-ED-000116 Exchange send connectors delivery retries must be controlled. (Manual)'; Why = 'CIS marks it as Manual; it has a value to fill in; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Set-TransportService -Identity <'IdentityName'> -TransientFailureRetryCount 10
'@ }
    @{ Id = '1.28'; Title = 'EX19-ED-000117 Exchange receive connectors must be clearly named. (Manual)'; Why = 'CIS marks it as Manual; it has a value to fill in; it changes a live service and can use example names'; Code = @'
Set-ReceiveConnector -Name <'NewName'> -Identity <'IdentityName'>
'@ }
    @{ Id = '1.29'; Title = 'EX19-ED-000118 Exchange receive connectors must control the number of recipients chunked on a single message. (Manual)'; Why = 'CIS marks it as Manual; it has a value to fill in; it changes a live service and can use example names'; Code = @'
Set-ReceiveConnector -Identity <'IdentityName'> -ChunkingEnabled $true
'@ }
    @{ Id = '1.30'; Title = 'EX19-ED-000119 The Exchange internet receive connector connections count must be set to default. (Manual)'; Why = 'CIS marks it as Manual; it has a value to fill in; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Set-ReceiveConnector -Identity <'IdentityName'> -MaxInboundConnection 5000
'@ }
    @{ Id = '1.31'; Title = 'EX19-ED-000120 Exchange Message size restrictions must be controlled on receive connectors. (Manual)'; Why = 'CIS marks it as Manual; it has a value to fill in; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Set-ReceiveConnector -Identity <'IdentityName'> -MaxMessageSize <'MaxReceiveSize'>
'@ }
    @{ Id = '1.33'; Title = 'EX19-ED-000123 Exchange messages with a blank sender field must be rejected. (Manual)'; Why = 'CIS marks it as Manual; it changes a live service and can use example names'; Code = @'
Set-SenderFilterConfig -Action Reject
'@ }
    @{ Id = '1.34'; Title = 'EX19-ED-000124 Exchange messages with a blank sender field must be filtered. (Manual)'; Why = 'CIS marks it as Manual; it changes a live service and can use example names'; Code = @'
Set-SenderFilterConfig -BlankSenderBlockingEnabled $true
'@ }
    @{ Id = '1.35'; Title = 'EX19-ED-000125 Exchange filtered messages must be archived. (Manual)'; Why = 'CIS marks it as Manual; it has a value to fill in; it changes a live service and can use example names'; Code = @'
Set-ContentFilterConfig -quarantineMailbox <'quarantineMailbox SmtpAddress'>
'@ }
    @{ Id = '1.36'; Title = 'EX19-ED-000126 The Exchange sender filter must block unaccepted domains. (Manual)'; Why = 'CIS marks it as Manual; it has a value to fill in; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Set-SenderFilterConfig -BlockedDomains <BlockedDomain>

Set-SenderFilterConfig -BlockedDomains @{add="<blockeddomain2>","<blockeddomain3>","<blockeddomain4>"}

Set-SenderFilterConfig -BlockedDomainsAndSubdomains <BlockedDomainAndSubdomain>
'@ }
    @{ Id = '1.37'; Title = 'EX19-ED-000127 Exchange nonexistent recipients must not be blocked. (Manual)'; Why = 'CIS marks it as Manual; it changes a live service and can use example names'; Code = @'
Set-RecipientFilterConfig -RecipientValidationEnabled $false
'@ }
    @{ Id = '1.38'; Title = 'EX19-ED-000128 The Exchange Sender Reputation filter must be enabled. (Manual)'; Why = 'CIS marks it as Manual; it changes a live service and can use example names'; Code = @'
Set-SenderReputationConfig -Enabled $true
'@ }
    @{ Id = '1.39'; Title = 'EX19-ED-000129 The Exchange Sender Reputation filter must identify the spam block level. (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Set-SenderReputationConfig -SrlBlockThreshold 6
'@ }
    @{ Id = '1.40'; Title = 'EX19-ED-000131 The Exchange Spam Evaluation filter must be enabled. (Manual)'; Why = 'CIS marks it as Manual; it changes a live service and can use example names'; Code = @'
Set-ContentFilterConfig -Enabled $true
'@ }
    @{ Id = '1.41'; Title = 'EX19-ED-000130 Exchange Attachment filtering must remove undesirable attachments by file type. (Manual)'; Why = 'CIS marks it as Manual; it changes a live service and can use example names'; Code = @'
Add-AttachmentFilterEntry -Name <'*.FileExtension'> -Type FileName
'@ }
    @{ Id = '1.42'; Title = 'EX19-ED-000132 The Exchange Block List service provider must be identified. (Manual)'; Why = 'CIS marks it as Manual; it has a value to fill in; it changes a live service and can use example names'; Code = @'
Set-IPBlockListProvider -Name <Provider Name> [Additional optional parameters as required by the service provider]
'@ }
    @{ Id = '1.43'; Title = 'EX19-ED-000133 Exchange messages with a malformed From address must be rejected. (Manual)'; Why = 'CIS marks it as Manual; it changes a live service and can use example names'; Code = @'
Set-SenderIdConfig -SpoofedDomainAction Reject
'@ }
    @{ Id = '1.44'; Title = 'EX19-ED-000134 The Exchange Recipient filter must be enabled. (Manual)'; Why = 'CIS marks it as Manual; it changes a live service and can use example names'; Code = @'
Set-RecipientFilterConfig -Enabled $true
'@ }
    @{ Id = '1.45'; Title = 'EX19-ED-000135 The Exchange tarpitting interval must be set. (Manual)'; Why = 'CIS marks it as Manual; it has a value to fill in; it changes a live service and can use example names'; Code = @'
Set-ReceiveConnector -Identity <'IdentityName'> -TarpitInterval '00:00:05'
'@ }
    @{ Id = '1.46'; Title = 'EX19-ED-000136 Exchange internal Receive connectors must not allow anonymous connections. (Manual)'; Why = 'CIS marks it as Manual; it has a value to fill in; it changes a live service and can use example names'; Code = @'
Set-ReceiveConnector -Identity <'IdentityName'> -PermissionGroups 'valid user group(s)'
'@ }
    @{ Id = '1.47'; Title = 'EX19-ED-000137 Exchange Simple Mail Transfer Protocol (SMTP) IP Allow List entries must be empty. (Manual)'; Why = 'CIS marks it as Manual; it has a value to fill in; it changes a live service and can use example names'; Code = @'
Remove-IPAllowListEntry -Identity <IP Allow List entry ID>
'@ }
    @{ Id = '1.48'; Title = 'EX19-ED-000138 The Exchange Simple Mail Transfer Protocol (SMTP) IP Allow List Connection filter must be enabled. (Manual)'; Why = 'CIS marks it as Manual; it changes a live service and can use example names'; Code = @'
Set-IPAllowListConfig -Enabled $true
'@ }
    @{ Id = '1.49'; Title = 'EX19-ED-000139 The Exchange Simple Mail Transfer Protocol (SMTP) Sender filter must be enabled. (Manual)'; Why = 'CIS marks it as Manual; it changes a live service and can use example names'; Code = @'
Set-SenderFilterConfig -Enabled $true
'@ }
    @{ Id = '1.51'; Title = 'EX19-ED-000141 Exchange must have anti-spam filtering enabled. (Manual)'; Why = 'CIS marks it as Manual; it changes a live service and can use example names'; Code = @'
Set-ContentFilterConfig -Enabled $true
Set-SenderFilterConfig -Enabled $true
Set-SenderIDConfig -Enabled $true
Set-SenderReputationConfig -Enabled $true
'@ }
    @{ Id = '1.53'; Title = 'EX19-ED-000143 Exchange Sender Identification Framework must be enabled. (Manual)'; Why = 'CIS marks it as Manual; it changes a live service and can use example names'; Code = @'
Set-SenderIdConfig -Enable $true
'@ }
    @{ Id = '1.54'; Title = 'EX19-ED-000159 Exchange must limit the Receive connector timeout. (Manual)'; Why = 'CIS marks it as Manual; it has a value to fill in; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Set-ReceiveConnector -Identity <'IdentityName'> -ConnectionTimeout 00:05:00
'@ }
    @{ Id = '1.58'; Title = 'EX19-ED-000198 The Exchange local machine policy must require signed scripts. (Manual)'; Why = 'CIS marks it as Manual; it changes a live service and can use example names'; Code = @'
Set-ExecutionPolicy RemoteSigned
'@ }
    @{ Id = '1.59'; Title = 'EX19-ED-000199 Exchange services must be documented, and unnecessary services must be removed or disabled. (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Stop-Service -Name ;
Set-Service -Name -StartupType Disabled
'@ }
    @{ Id = '1.60'; Title = 'EX19-ED-000224 The Exchange Edge server must point to a trusted list of DNS servers for external and internal resolution. (Manual)'; Why = 'CIS marks it as Manual; it has a value to fill in; it changes a live service and can use example names'; Code = @'
Set-TransportService -Identity <name of server> -ExternalDNSAdapterEnabled $true -ExternalDNSAdapterGuid <externalAdapterGUID> -InternalDNSAdapterEnabled $true -InternalDNSAdapterGuid <InternalAdapterGuid>

Set-TransportService -Identity  <name of server> -InternalDNSServers @{add="Trusted DNS IP1","Trusted DNS IP2"}
Set-TransportService -Identity  <name of server> -ExternalDNSServers @{add="Trusted DNS IP1","Trusted DNS IP2"}
'@ }
    @{ Id = '1.61'; Title = 'EX19-ED-000231 The Exchange SMTP automated banner response must not reveal server details. (Manual)'; Why = 'CIS marks it as Manual; it has a value to fill in; it changes a live service and can use example names'; Code = @'
Set-ReceiveConnector -Identity <'IdentityName'> -Banner '220 SMTP Server Ready'
'@ }
    @{ Id = '1.63'; Title = 'EX19-ED-000232 Exchange internal Send connectors must use an authentication level. (Manual)'; Why = 'CIS marks it as Manual; it has a value to fill in; it changes a live service and can use example names'; Code = @'
Set-SendConnector -Identity <'IdentityName'> -TlsAuthLevel DomainValidation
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
