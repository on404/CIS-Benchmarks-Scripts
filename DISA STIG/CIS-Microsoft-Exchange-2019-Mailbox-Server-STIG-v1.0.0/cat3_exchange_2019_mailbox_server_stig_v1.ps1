#Requires -Version 5.1
<#
  CIS Microsoft Exchange 2019 Mailbox Server STIG Benchmark v1.0.0 - CAT III
  The commands from the benchmark, one setting at a time. Nothing changes without -Apply.
  List the settings:             .\cat3_exchange_2019_mailbox_server_stig_v1.ps1
  List them with the commands:   .\cat3_exchange_2019_mailbox_server_stig_v1.ps1 -Show
  Preview settings:              .\cat3_exchange_2019_mailbox_server_stig_v1.ps1 -Apply -Only 1.10,1.14 -WhatIf
  Run settings by number:        .\cat3_exchange_2019_mailbox_server_stig_v1.ps1 -Apply -Only 1.10,1.14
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
    @{ Id = '1.10'; Title = 'EX19-MB-000033 Exchange audit record parameters must be set. (Manual)'; Why = 'CIS marks it as Manual; it changes a live service and can use example names'; Code = @'
Set-AdminAuditLogConfig -AdminAuditLogParameters *
'@ }
    @{ Id = '1.14'; Title = 'EX19-MB-000042 Exchange circular logging must be disabled. (Manual)'; Why = 'CIS marks it as Manual; it has a value to fill in; it changes a live service and can use example names'; Code = @'
Set-MailboxDatabase -Identity <'IdentityName'> -CircularLoggingEnabled $false
'@ }
    @{ Id = '1.30'; Title = 'EX19-MB-000121 Exchange mailbox stores must mount at startup. (Manual)'; Why = 'CIS marks it as Manual; it has a value to fill in; it changes a live service and can use example names'; Code = @'
Set-MailboxDatabase -Identity <'IdentityName'> -MountAtStartup $true
'@ }
    @{ Id = '1.31'; Title = 'EX19-MB-000122 Exchange mail quota settings must not restrict receiving mail. (Manual)'; Why = 'CIS marks it as Manual; it has a value to fill in; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Set-MailboxDatabase -Identity <'IdentityName'> -ProhibitSendReceiveQuota Unlimited
'@ }
    @{ Id = '1.32'; Title = 'EX19-MB-000123 Exchange mail quota settings must not restrict sending mail. (Manual)'; Why = 'CIS marks it as Manual; it has a value to fill in; it changes a live service and can use example names'; Code = @'
Set-MailboxDatabase -Identity <'IdentityName'> -ProhibitSendQuota <'QuotaLimit'>
'@ }
    @{ Id = '1.33'; Title = 'EX19-MB-000124 Exchange Message size restrictions must be controlled on Receive connectors. (Manual)'; Why = 'CIS marks it as Manual; it has a value to fill in; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Set-ReceiveConnector -Identity <'IdentityName'> -MaxMessageSize <'MaxReceiveSize'>
'@ }
    @{ Id = '1.34'; Title = 'EX19-MB-000125 The Exchange Receive Connector Maximum Hop Count must be 60. (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Set-ReceiveConnector -MaxHopCount 60
'@ }
    @{ Id = '1.35'; Title = 'EX19-MB-000126 The Exchange send connector connections count must be limited. (Manual)'; Why = 'CIS marks it as Manual; it has a value to fill in; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Set-TransportService -Identity <'IdentityName'> -MaxOutboundConnections 1000
'@ }
    @{ Id = '1.36'; Title = 'EX19-MB-000127 Exchange receive connectors must control the number of recipients per message. (Manual)'; Why = 'CIS marks it as Manual; it has a value to fill in; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Set-ReceiveConnector -Identity <'IdentityName'> -MaxRecipientsPerMessage 5000
'@ }
    @{ Id = '1.37'; Title = 'EX19-MB-000128 Exchange message size restrictions must be controlled on send connectors. (Manual)'; Why = 'CIS marks it as Manual; it has a value to fill in; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Set-SendConnector -Identity <'IdentityName'> -MaxMessageSize <MaxSendSize>
'@ }
    @{ Id = '1.38'; Title = 'EX19-MB-000129 The Exchange global inbound message size must be controlled. (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Set-TransportConfig -MaxReceiveSize 10MB
'@ }
    @{ Id = '1.39'; Title = 'EX19-MB-000130 The Exchange global outbound message size must be controlled. (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Set-TransportConfig -MaxSendSize 10MB
'@ }
    @{ Id = '1.40'; Title = 'EX19-MB-000131 The Exchange Outbound Connection Limit per Domain Count must be controlled. (Manual)'; Why = 'CIS marks it as Manual; it has a value to fill in; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Set-TransportService -Identity <'IdentityName'> -MaxPerDomainOutboundConnections 20
'@ }
    @{ Id = '1.41'; Title = 'EX19-MB-000132 The Exchange Outbound Connection Timeout must be 10 minutes or less. (Manual)'; Why = 'CIS marks it as Manual; it has a value to fill in; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Set-SendConnector -Identity <'IdentityName'> -ConnectionInactivityTimeOut 00:10:00
'@ }
    @{ Id = '1.49'; Title = 'EX19-MB-000142 The Exchange Global Recipient Count Limit must be set. (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Set-TransportConfig -MaxRecipientEnvelopeLimit 5000
'@ }
    @{ Id = '1.52'; Title = 'EX19-MB-000158 The Exchange receive connector timeout must be limited. (Manual)'; Why = 'CIS marks it as Manual; it has a value to fill in; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Set-ReceiveConnector -Identity <'IdentityName'> -ConnectionTimeout 00:10:00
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
