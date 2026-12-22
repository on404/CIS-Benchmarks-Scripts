#Requires -Version 5.1
<#
  CIS Microsoft Exchange Server 2019 Benchmark v1.0.1 - Level 1
  The commands from the benchmark, one setting at a time. Nothing changes without -Apply.
  List the settings:             .\l1_exchange_server_2019_v1.ps1
  List them with the commands:   .\l1_exchange_server_2019_v1.ps1 -Show
  Preview settings:              .\l1_exchange_server_2019_v1.ps1 -Apply -Only 1.1,1.2 -WhatIf
  Run settings by number:        .\l1_exchange_server_2019_v1.ps1 -Apply -Only 1.1,1.2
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
    @{ Id = '1.1'; Title = 'Ensure ''Enable sender ID agent'' is configured (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
Set-SenderIDConfig -Enabled $true -SpoofedDomainAction Reject
'@ }
    @{ Id = '1.2'; Title = 'Ensure ''Configure sender filtering'' is set to ''Enabled'' (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
Set-SenderFilterConfig -Enabled $true
'@ }
    @{ Id = '1.3'; Title = 'Ensure ''Sender reputation'' is configured (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
Set-SenderReputationConfig -Enabled $true -SenderBlockingEnabled $true -OpenProxyDetectionEnabled $true -SrlBlockThreshold 6
'@ }
    @{ Id = '1.4'; Title = 'Ensure ''Blank sender field'' is configured (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
Set-SenderFilterConfig -Action Reject -BlankSenderBlockingEnabled $true
'@ }
    @{ Id = '1.5'; Title = 'Ensure ''Spam quarantine mailbox exists'' is set to ''<SmtpAddress>'' (Manual)'; Why = 'CIS marks it as Manual; it has a value to fill in; it changes a live service and can use example names'; Code = @'
Set-ContentFilterConfig -QuarantineMailbox <'QuarantineMailbox SmtpAddress'>
'@ }
    @{ Id = '1.6'; Title = 'Ensure ''SCL Quarantine'' is ''Enabled'' (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
Set-ContentFilterConfig -SCLQuarantineEnabled $true -SCLRejectThreshold 8 -SCLQuarantineThreshold 6
'@ }
    @{ Id = '1.7'; Title = 'Ensure ''Nonexistent recipients'' is set to ''True'' (Manual)'; Why = 'CIS marks it as Manual; it changes a live service and can use example names'; Code = @'
Set-RecipientFilterConfig -RecipientValidationEnabled $true
'@ }
    @{ Id = '1.8'; Title = 'Ensure ''Attachment Filtering Agent'' is configured (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
Enable-TransportAgent "Attachment Filtering Agent"

$attachmentExtensions = @(
    "*.ace", "*.ade", "*.adp", "*.ani", "*.app", "*.appx", "*.arj", "*.asx", "*.bas", "*.bat", "*.cab", "*.chm",
    "*.cmd", "*.com", "*.cpl", "*.crt", "*.csh", "*.dbf", "*.dcr", "*.deb", "*.dex", "*.dif", "*.dir", "*.dll",
    "*.doc", "*.dot", "*.docm", "*.elf", "*.exe", "*.fxp", "*.hlp", "*.hta", "*.htc", "*.htm", "*.html", "*.img",
    "*.inf", "*.ins", "*.iso", "*.isp", "*.jar", "*.jnlp", "*.js", "*.jse", "*.kext", "*.ksh", "*.lha", "*.lib",
    "*.lnk", "*.lzh", "*.macho", "*.mda", "*.mdb", "*.mde", "*.mdt", "*.mdw", "*.mdz", "*.mht", "*.mhtml", "*.msc",
    "*.msi", "*.msix", "*.msp", "*.mst", "*.ops", "*.pcd", "*.pif", "*.plg", "*.ppa", "*.ppt", "*.ppam", "*.prf",
    "*.prg", "*.ps1", "*.ps11", "*.ps11xml", "*.ps1xml", "*.ps2", "*.ps2xml", "*.psc1", "*.psc2", "*.reg", "*.rev",
    "*.scf", "*.scr", "*.sct", "*.shb", "*.shs", "*.shtm", "*.shtml", "*.slk", "*.spl", "*.stm", "*.swf", "*.sys",
    "*.uif", "*.url", "*.vb", "*.vbe", "*.vbs", "*.vxd", "*.wsc", "*.wsf", "*.wsh", "*.xlam", "*.xla", "*.xlc",
    "*.xll", "*.xls", "*.xlsm", "*.xlt", "*.xlw", "*.xml", "*.xnk", "*.xz", "*.z"
)
foreach ($extension in $attachmentExtensions) {
    $result = Add-AttachmentFilterEntry -Name $extension -Type FileName -ErrorAction SilentlyContinue
    if ($result) {
        Write-Host "Successfully added attachment $extension" -ForegroundColor Green
    } else {
        Write-Host "Attachment $extension already exists in the list." -ForegroundColor Red
    }
}
'@ }
    @{ Id = '1.9'; Title = 'Ensure ''Maximum receive size: Connector level'' is set to ''25'' (Automated)'; Why = 'it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Set-ReceiveConnector "Connection from Contoso.com" -MaxMessageSize 25MB
'@ }
    @{ Id = '1.10'; Title = 'Ensure ''Transport Pickup Directory Path'' is not set (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
Get-TransportService | Set-TransportService -PickupDirectoryPath $null
'@ }
    @{ Id = '1.11'; Title = 'Ensure ''Exchange recipient filter'' is set to ''True'' (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
Set-RecipientFilterConfig -Enabled $true
'@ }
    @{ Id = '1.12'; Title = 'Ensure ''Internet-facing receive connectors'' is set to ''Tls, BasicAuth, BasicAuthRequireTLS'' (Automated)'; Why = 'it has a value to fill in; it changes a live service and can use example names'; Code = @'
Set-ReceiveConnector -Identity <'IdentityName'> -AuthMechanism 'Tls, BasicAuth, BasicAuthRequireTLS'

Get-ReceiveConnector | Set-ReceiveConnector -AuthMechanism 'Tls, BasicAuth, BasicAuthRequireTLS'
'@ }
    @{ Id = '2.1.1'; Title = 'Ensure ''Mailbox quotas: Issue warning at'' is set to ''<value>'' (Automated)'; Why = 'it has a value to fill in; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Set-MailboxDatabase "Mailbox Database" -IssueWarningQuota <value>KB
'@ }
    @{ Id = '2.1.2'; Title = 'Ensure ''Retain deleted items for the specified number of days'' is set to ''14'' (Automated)'; Why = 'it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Set-MailboxDatabase "Mailbox Database" -DeletedItemRetention 14
'@ }
    @{ Id = '2.1.3'; Title = 'Ensure ''Mailbox quotas: Prohibit send and receive at'' is set to ''<value>'' (Automated)'; Why = 'it has a value to fill in; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Set-MailboxDatabase "Mailbox Database" -ProhibitSendReceiveQuota <value>GB
'@ }
    @{ Id = '2.1.4'; Title = 'Ensure ''Mailbox quotas: Prohibit send at'' is set to ''<value>'' (Automated)'; Why = 'it has a value to fill in; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Set-MailboxDatabase "Mailbox Database"  -ProhibitSendQuota <value>
'@ }
    @{ Id = '2.1.5'; Title = 'Ensure ''Keep deleted mailboxes for the specified number of days'' is set to ''30'' (Automated)'; Why = 'it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Set-Mailboxdatabase "Mailbox Database" -MailboxRetention 30.00:00:00
'@ }
    @{ Id = '2.1.6'; Title = 'Ensure ''Do not permanently delete items until the database has been backed up'' is set to ''True'' (Automated)'; Why = 'it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Set-MailboxDatabase "Mailbox Database" -RetainDeletedItemsUntilBackup $true
'@ }
    @{ Id = '2.2.1'; Title = 'Ensure ''Transport Pickup Directory Path'' is not set (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
Get-TransportService | Set-TransportService -PickupDirectoryPath $null
'@ }
    @{ Id = '2.2.2'; Title = 'Ensure ''Maximum send size: Organization level'' is set to ''25'' (Automated)'; Why = 'it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Set-TransportConfig -MaxSendSize 25MB
'@ }
    @{ Id = '2.2.3'; Title = 'Ensure ''Maximum receive size: Organization level'' is set to ''25'' (Automated)'; Why = 'it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Set-TransportConfig -MaxReceiveSize 25MB
'@ }
    @{ Id = '2.2.4'; Title = 'Ensure ''Maximum send size: Connector level'' is set to ''25'' (Automated)'; Why = 'it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Set-SendConnector "Connection to Contoso.com" -MaxMessageSize 25MB
'@ }
    @{ Id = '2.2.5'; Title = 'Ensure ''Maximum receive size: Connector level'' is set to ''25'' (Automated)'; Why = 'it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Set-ReceiveConnector "Connection from Contoso.com" -MaxMessageSize 25MB

Get-ReceiveConnector | Set-ReceiveConnector -MaxMessageSize 25MB
'@ }
    @{ Id = '2.2.6'; Title = 'Ensure ''Send connector timeout'' is set to ''10'' (Automated)'; Why = 'it has a value to fill in; it changes a live service and can use example names'; Code = @'
Set-SendConnector -Identity <'IdentityName'> -ConnectionInactivityTimeOut 00:10:00
'@ }
    @{ Id = '2.2.7'; Title = 'Ensure ''Receive connector timeout'' is set to ''5'' (Automated)'; Why = 'it has a value to fill in; it changes a live service and can use example names'; Code = @'
Set-ReceiveConnector -Identity <IdentityName> -ConnectionTimeout 00:05:00
'@ }
    @{ Id = '2.2.8'; Title = 'Ensure ''External send connector authentication: DNS routing'' is set to ''True'' (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
Set-SendConnector "Connection to Contoso.com" -DNSRoutingEnabled $true
'@ }
    @{ Id = '2.2.9'; Title = 'Ensure ''External send connector authentication: IgnoreStartTLS'' is set to ''False'' (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
Set-SendConnector "Connector Name" -IgnoreSTARTTLS $false
'@ }
    @{ Id = '2.2.10'; Title = 'Ensure ''External send connector authentication: Domain security'' is set to ''True'' (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
Set-SendConnector "Connector name" -DomainSecureEnabled $true
'@ }
    @{ Id = '2.3.3'; Title = 'Ensure ''Enable automatic replies to remote domains'' is set to ''False'' (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
Set-RemoteDomain "RemoteDomain" -AutoReplyEnabled $false
'@ }
    @{ Id = '2.3.4'; Title = 'Ensure ''Enable automatic forwards to remote domains'' is set to ''False'' (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
Set-RemoteDomain "RemoteDomain" -AutoForwardEnabled $false
'@ }
    @{ Id = '2.3.5'; Title = 'Ensure ''Enable S/MIME for OWA'' is set to ''True'' (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
Set-OWAVirtualDirectory "owa (Default Web Site)" -SMimeEnabled $true
'@ }
    @{ Id = '2.3.6'; Title = 'Ensure ''Require client MAPI encryption'' is set to ''True'' (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
Set-RpcClientAccess -Server "Server" -EncryptionRequired $true
'@ }
    @{ Id = '2.4.1'; Title = 'Ensure ''POP3'' Windows services are ''Disabled'' (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
Stop-Service MSExchangePop3,MSExchangePop3BE
Get-Service MSExchangePOP3,MSExchangePOP3BE | Set-Service -StartupType Disabled
'@ }
    @{ Id = '2.4.2'; Title = 'Ensure ''IMAP4'' Windows services are ''Disabled'' (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
Stop-Service MSExchangeImap4,MSExchangeIMAP4BE
Get-Service MSExchangeImap4,MSExchangeIMAP4BE | Set-Service -StartupType Disabled
'@ }
    @{ Id = '2.4.3'; Title = 'Ensure ''Receive connector'' is set to ''TLS'' (Manual)'; Why = 'CIS marks it as Manual; it has a value to fill in; it changes a live service and can use example names'; Code = @'
Set-ReceiveConnector -Identity <'IdentityName'> -AuthMechanism 'Tls'

Get-ReceiveConnector | Set-ReceiveConnector -AuthMechanism 'Tls'
'@ }
    @{ Id = '2.4.5'; Title = 'Ensure ''SMTP automated banner response'' is set to ''220 SMTP Server Ready'' (Automated)'; Why = 'it has a value to fill in; it changes a live service and can use example names'; Code = @'
Set-ReceiveConnector -Identity <'IdentityName'> -Banner '220 SMTP Server Ready'
'@ }
    @{ Id = '3.1'; Title = 'Ensure ''Allow simple passwords'' is set to ''False'' (Automated)'; Why = 'it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Set-MobileDeviceMailboxPolicy "Profile" -AllowSimplePassword $false
'@ }
    @{ Id = '3.2'; Title = 'Ensure ''Allow unmanaged devices'' is set to ''False'' (Automated)'; Why = 'it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Set-MobileDeviceMailboxPolicy "Profile" -AllowNonProvisionableDevices $false
'@ }
    @{ Id = '3.3'; Title = 'Ensure ''Enforce password history'' is set to ''4'' or greater (Automated)'; Why = 'it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Set-MobileDeviceMailboxPolicy "Profile" -PasswordHistory 4
'@ }
    @{ Id = '3.4'; Title = 'Ensure ''Minimum password length'' is set to ''4'' or more (Automated)'; Why = 'it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Set-MobileDeviceMailboxPolicy "Profile" -MinPasswordLength 4
'@ }
    @{ Id = '3.5'; Title = 'Ensure ''Number of attempts allowed'' is set to ''10'' (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
Set-MobileDeviceMailboxPolicy "Profile" -MaxPasswordFailedAttempts 10
'@ }
    @{ Id = '3.6'; Title = 'Ensure ''Password expiration'' is set to ''365'' or less (Automated)'; Why = 'it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Set-MobileDeviceMailboxPolicy "Profile" -PasswordExpiration 90
'@ }
    @{ Id = '3.7'; Title = 'Ensure ''Refresh interval'' is set to ''1'' (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
Set-MobileDeviceMailboxPolicy "Profile" -DevicePolicyRefreshInterval '1:00:00'
'@ }
    @{ Id = '3.8'; Title = 'Ensure ''Require alphanumeric password'' is set to ''True'' (Automated)'; Why = 'it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Set-MobileDeviceMailboxPolicy "Profile" -AlphanumericPasswordRequired $true
'@ }
    @{ Id = '3.9'; Title = 'Ensure ''Require encryption on device'' is set to ''True'' (Automated)'; Why = 'it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Set-MobileDeviceMailboxPolicy "Profile" -RequireDeviceEncryption $true
'@ }
    @{ Id = '3.10'; Title = 'Ensure ''Require password'' is set to ''True'' (Automated)'; Why = 'it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Set-MobileDeviceMailboxPolicy "Profile" -PasswordEnabled $true
'@ }
    @{ Id = '3.11'; Title = 'Ensure ''Time without user input before password must be re-entered'' is set to ''15'' (Automated)'; Why = 'it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Set-MobileDeviceMailboxPolicy "Profile" -MaxInactivityTimeLock 00:15:00
'@ }
    @{ Id = '4.1'; Title = 'Ensure ''Receive connector: Configure protocol logging'' is set to ''Verbose'' (Automated)'; Why = 'it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Set-ReceiveConnector "IDENTITY" -ProtocolLoggingLevel Verbose
'@ }
    @{ Id = '4.2'; Title = 'Ensure ''Turn on administrator audit logging'' is set to ''<values>'' (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
$params = @{
    AdminAuditLogEnabled = $True
    AdminAuditLogCmdlets = '*'
    AdminAuditLogParameters = '*'
    AdminAuditLogExcludedCmdlets = $null
    AdminAuditLogAgeLimit = '90.00:00:00'
    LogLevel = 'Verbose'
}
Set-AdminAuditLogConfig @params
'@ }
    @{ Id = '4.3'; Title = 'Ensure ''Turn on connectivity logging'' is set to ''True'' (Automated)'; Why = 'it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Set-TransportService "EXCHANGE1" -ConnectivityLogEnabled $true
'@ }
    @{ Id = '4.4'; Title = 'Ensure ''Send connector: Configure protocol logging'' is set to ''Verbose'' (Automated)'; Why = 'it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Set-SendConnector "IDENTITY" -ProtocolLoggingLevel Verbose
'@ }
    @{ Id = '4.5'; Title = 'Ensure ''Message tracking logging'' is set to ''True'' (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
Set-TransportService "EXCHANGE1" -MessageTrackingLogEnabled $true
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
