#Requires -Version 5.1
<#
  CIS Microsoft Exchange Server 2010 Benchmark v1.1.0 (archived) - Level 1
  The commands from the benchmark, one setting at a time. Nothing changes without -Apply.
  List the settings:             .\l1_exchange_server_2010_v1.ps1
  List them with the commands:   .\l1_exchange_server_2010_v1.ps1 -Show
  Preview settings:              .\l1_exchange_server_2010_v1.ps1 -Apply -Only 1.1,1.2 -WhatIf
  Run settings by number:        .\l1_exchange_server_2010_v1.ps1 -Apply -Only 1.1,1.2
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
    @{ Id = '1.1'; Title = 'Set ''Maximum send size - connector level'' to ''10240'' (Automated)'; Why = 'it has a value to fill in; it changes a live service and can use example names'; Code = @'
<strong>Set-SendConnector "Connection to Contoso.com" -MaxMessageSize 10240KB</strong>
'@ }
    @{ Id = '1.2'; Title = 'Set ''Maximum receive size - organization level'' to ''10240'' (Automated)'; Why = 'it has a value to fill in; it changes a live service and can use example names'; Code = @'
<strong>Set-TransportConfig </strong><strong><span class="st">-<em>MaxReceiveSize</em></span> 10240KB</strong>
'@ }
    @{ Id = '1.3'; Title = 'Set ''Enable Sender ID agent'' to ''True'' (Automated)'; Why = 'it has a value to fill in; it changes a live service and can use example names'; Code = @'
<span>Set-SenderIDConfig -Enabled $true</span>
'@ }
    @{ Id = '1.4'; Title = 'Set ''External send connector authentication: DNS Routing'' to ''True'' (Manual)'; Why = 'CIS marks it as Manual; it changes a live service and can use example names'; Code = @'
Set-SendConnector "Connection to Contoso.com" -DNSRoutingEnabled $true
'@ }
    @{ Id = '1.5'; Title = 'Set ''Configure Sender Filtering'' to ''Reject'' (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
Set-SenderFilterConfig -Enabled $true
'@ }
    @{ Id = '1.6'; Title = 'Set ''Enable Sender reputation'' to ''True'' (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
Set-SenderReputationConfig -SenderBlockingEnabled $true -OpenProxyDetectionEnabled $true
'@ }
    @{ Id = '1.7'; Title = 'Set ''Maximum number of recipients - organization level'' to ''5000'' (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
Set-TransportServer -Identity "Server01" -PickupDirectoryMaxRecipientsPerMessage 5000
'@ }
    @{ Id = '1.9'; Title = 'Set ''Configure login authentication for POP3'' to ''SecureLogin'' (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
Set-PopSettings -LoginType SecureLogin
'@ }
    @{ Id = '1.10'; Title = 'Set receive connector ''Configure Protocol logging'' to ''Verbose'' (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
Set-ReceiveConnector "IDENTITY" -ProtocolLoggingLevel Verbose
'@ }
    @{ Id = '1.11'; Title = 'Set send connector ''Configure Protocol logging'' to ''Verbose'' (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
Set-SendConnector "IDENTITY" -ProtocolLoggingLevel Verbose
'@ }
    @{ Id = '1.13'; Title = 'Set ''Message tracking logging - Transport'' to ''True'' (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
Set-TransportServer Mailbox01 -MessageTrackingLogEnabled $true
'@ }
    @{ Id = '1.14'; Title = 'Set ''Message tracking logging - Mailbox'' to ''True'' (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
Set-TransportServer Mailbox01 -MessageTrackingLogEnabled $true
'@ }
    @{ Id = '1.15'; Title = 'Set ''Configure login authentication for IMAP4'' to ''SecureLogin'' (Automated)'; Why = 'it has a value to fill in; it changes a live service and can use example names'; Code = @'
Set-ImapSettings<strong> -LoginType SecureLogin</strong>
'@ }
    @{ Id = '1.16'; Title = 'Set ''Turn on Connectivity logging'' to ''True'' (Automated)'; Why = 'it has a value to fill in; it changes a live service and can use example names'; Code = @'
Set-TransportServer <Identity> -ConnectivityLogEnabled $true
'@ }
    @{ Id = '1.17'; Title = 'Set ''Maximum send size - organization level'' to ''10240'' (Automated)'; Why = 'it has a value to fill in; it changes a live service and can use example names'; Code = @'
<strong>Set-TransportConfig -MaxSendSize 10240KB</strong>
'@ }
    @{ Id = '1.18'; Title = 'Set ''Maximum receive size - connector level'' to ''10240'' (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
Set-ReceiveConnector "Connection from Contoso.com" -MaxMessageSize 10240KB
'@ }
    @{ Id = '2.1'; Title = 'Set ''Mailbox quotas: Issue warning at'' to ''1991680'' (Manual)'; Why = 'CIS marks it as Manual; it has a value to fill in; it changes a live service and can use example names'; Code = @'
<span>Set-MailboxDatabase <span>"EXCHANGE01\Mailbox Database"</span> -IssueWarningQuota 1991680KB</span>
'@ }
    @{ Id = '2.2'; Title = 'Set ''Mailbox quotas: Prohibit send and receive at'' to ''2411520'' (Manual)'; Why = 'CIS marks it as Manual; it has a value to fill in; it changes a live service and can use example names'; Code = @'
Set-MailboxDatabase <span>"EXCHANGE01\Mailbox Database"</span>  -ProhibitSendReceiveQuota 2411520KB
'@ }
    @{ Id = '2.3'; Title = 'Set ''Mailbox quotas: Prohibit send at'' to ''2097152'' (Manual)'; Why = 'CIS marks it as Manual; it has a value to fill in; it changes a live service and can use example names'; Code = @'
Set-MailboxDatabase <span>"EXCHANGE01\Mailbox Database"</span>  -ProhibitSendQuota 2097152KB
'@ }
    @{ Id = '2.4'; Title = 'Set ''Keep deleted mailboxes for the specified number of days'' to ''30'' (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
Set-Mailboxdatabase "EXCHANGE01\Mailbox Database"  -MailboxRetention 30.00:00:00
'@ }
    @{ Id = '2.5'; Title = 'Set ''Do not permanently delete items until the database has been backed up'' to ''True'' (Automated)'; Why = 'it has a value to fill in; it changes a live service and can use example names'; Code = @'
Set-MailboxDatabase <Mailbox Database Name> -RetainDeletedItemsUntilBackup $true
'@ }
    @{ Id = '2.6'; Title = 'Set ''Allow simple passwords'' to ''False'' (Automated)'; Why = 'it has a value to fill in; it changes a live service and can use example names'; Code = @'
Set-ActiveSyncMailboxPolicy <Profile> -AllowSimpleDevicePassword $false
'@ }
    @{ Id = '2.7'; Title = 'Set ''Enforce Password History'' to ''4'' (Automated)'; Why = 'it has a value to fill in; it changes a live service and can use example names'; Code = @'
Set-ActiveSyncMailboxPolicy <Profile> -DevicePasswordHistory 4
'@ }
    @{ Id = '2.8'; Title = 'Set ''Password Expiration'' to ''90'' (Automated)'; Why = 'it has a value to fill in; it changes a live service and can use example names'; Code = @'
Set-ActiveSyncMailboxPolicy <Profile> -DevicePasswordExpiration 90
'@ }
    @{ Id = '2.9'; Title = 'Set ''Minimum password length'' to ''4'' (Automated)'; Why = 'it has a value to fill in; it changes a live service and can use example names'; Code = @'
Set-ActiveSyncMailboxPolicy <Profile> -MinDevicePasswordLength 4
'@ }
    @{ Id = '2.10'; Title = 'Set ''Configure startup mode'' to ''TLS'' (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
Set-UMServer -Identity MyUMServer1 -UMStartUpMode TLS
'@ }
    @{ Id = '2.11'; Title = 'Set ''Refresh interval'' to ''1'' (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
Set-ActiveSyncMailboxPolicy -Identity MyPolicy -DevicePolicyRefreshInterval 00:60:00
'@ }
    @{ Id = '2.12'; Title = 'Set ''Configure dial plan security'' to ''Secured'' (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
Set-UMDialPlan -identity MySecureDialPlan -VoIPSecurity Secured
'@ }
    @{ Id = '2.13'; Title = 'Set ''Allow access to voicemail without requiring a PIN'' to ''False'' (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
Set-UMMailboxPolicy -id MyUMMailboxPolicy -AllowPinlessVoiceMailAccess $false
'@ }
    @{ Id = '2.14'; Title = 'Set ''Retain deleted items for the specified number of days'' to ''14'' (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
Set-MailboxDatabase -Identity MDB2 -DeletedItemRetention 14
'@ }
    @{ Id = '2.15'; Title = 'Set ''Allow unmanaged devices'' to ''False'' (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
Set-ActiveSyncMailboxPolicy -Identity MyPolicy -AllowNonProvisionableDevices $false
'@ }
    @{ Id = '2.16'; Title = 'Set ''Require encryption on device'' to ''True'' (Automated)'; Why = 'it has a value to fill in; it changes a live service and can use example names'; Code = @'
Set-ActiveSyncMailboxPolicy -Identity:<em>SalesPolicy</em> -<em>RequireDeviceEncryption $true</em>
'@ }
    @{ Id = '2.17'; Title = 'Set ''Time without user input before password must be re- entered'' to ''15'' (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
Set-ActiveSyncMailboxPolicy -Identity MyPolicy -MaxInactivityTimeDeviceLock 00:15:00
'@ }
    @{ Id = '2.18'; Title = 'Set ''Require alphanumeric password'' to ''True'' (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
Set-ActiveSyncMailboxPolicy -Identity MyPolicy -AlphanumericDevicePasswordRequired $true
'@ }
    @{ Id = '2.19'; Title = 'Set ''Require client MAPI encryption'' to ''True'' (Automated)'; Why = 'it has a value to fill in; it changes a live service and can use example names'; Code = @'
Set-CASMailbox <Profile> -MAPIEnabled $true
'@ }
    @{ Id = '2.20'; Title = 'Set ''Number of attempts allowed'' to ''10'' (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
Set-ActiveSyncMailboxPolicy -Identity MyPolicy -MaxDevicePasswordFailedAttempts 10
'@ }
    @{ Id = '2.21'; Title = 'Set ''Require password'' to ''True'' (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
Set-ActiveSyncMailboxPolicy -Identity MyPolicy -DevicePasswordEnabled $true
'@ }
    @{ Id = '3.1'; Title = 'Set cmdlets ''Turn on Administrator Audit Logging'' to ''True'' (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
Set-AdminAuditLogConfig -AdminAuditLogCmdlets *
'@ }
    @{ Id = '3.3'; Title = 'Set ''Turn on script execution'' to ''RemoteSigned'' (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
Set-ExecutionPolicy RemoteSigned
'@ }
    @{ Id = '3.4'; Title = 'Set ''Turn on Administrator Audit Logging'' to ''True'' (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
Set-AdminAuditLogConfig -AdminAuditLogEnabled $True
'@ }
    @{ Id = '3.5'; Title = 'Set ''Enable automatic replies to remote domains'' to ''False'' (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
Set-RemoteDomain -Identity Contoso -AutoReplyEnabled $false
'@ }
    @{ Id = '3.6'; Title = 'Set ''Allow basic authentication'' to ''False'' (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
Set-OwaVirtualDirectory -Identity "owa (Default Web Site)" -BasicAuthentication $false
'@ }
    @{ Id = '3.7'; Title = 'Set ''Enable non-delivery reports to remote domains'' to ''False'' (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
Set-RemoteDomain -Identity Contoso -NDREnabled $false
'@ }
    @{ Id = '3.8'; Title = 'Set ''Enable OOF messages to remote domains'' to ''None'' (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
Set-RemoteDomain "RemoteDomain" -AllowedOOFType None
'@ }
    @{ Id = '3.9'; Title = 'Set ''Enable automatic forwards to remote domains'' to ''False'' (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
Set-RemoteDomain -Identity Contoso -AutoForwardEnabled $false
'@ }
    @{ Id = '3.10'; Title = 'Set ''Enable S/MIME for OWA 2010'' to ''True'' (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
Set-OWAVirtualDirectory -identity "owa (Default Web Site)" -SMimeEnabled $true
'@ }
    @{ Id = '3.11'; Title = 'Set mailbox ''Turn on Administrator Audit Logging'' to ''True'' (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
Set-AdminAuditLogConfig -AdminAuditLogEnabled true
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
