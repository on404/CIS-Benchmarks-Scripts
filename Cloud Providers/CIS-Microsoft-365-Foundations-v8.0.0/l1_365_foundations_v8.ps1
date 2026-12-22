#Requires -Version 5.1
<#
  CIS Microsoft 365 Foundations Benchmark v8.0.0 - Level 1
  The commands from the benchmark, one setting at a time. Nothing changes without -Apply.
  List the settings:             .\l1_365_foundations_v8.ps1
  List them with the commands:   .\l1_365_foundations_v8.ps1 -Show
  Preview settings:              .\l1_365_foundations_v8.ps1 -Apply -Only 1.2.2,1.3.1 -WhatIf
  Run settings by number:        .\l1_365_foundations_v8.ps1 -Apply -Only 1.2.2,1.3.1
  Needs: the PowerShell modules the commands use, signed in to your tenant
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
    @{ Id = '1.2.2'; Title = 'Ensure sign-in to shared mailboxes is blocked (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
$MBX = Get-EXOMailbox -Identity TestUser@example.com
Update-MgUser -UserId $MBX.ExternalDirectoryObjectId -AccountEnabled:$false

$MBX = Get-EXOMailbox -RecipientTypeDetails SharedMailbox
$MBX | ForEach-Object { Update-MgUser -UserId $_.ExternalDirectoryObjectId -AccountEnabled:$false }
'@ }
    @{ Id = '1.3.1'; Title = 'Ensure the ''Password expiration policy'' is set to ''Set passwords to never expire (recommended)'' (Automated)'; Why = 'it has a value to fill in; it changes a live service and can use example names'; Code = @'
Update-MgDomain -DomainId <Domain> -PasswordValidityPeriodInDays 2147483647
'@ }
    @{ Id = '1.3.4'; Title = 'Ensure ''User owned apps and services'' is restricted (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
$uri = "https://graph.microsoft.com/beta/admin/appsAndServices"
$body = @{
    "Settings" = @{
        "isAppAndServicesTrialEnabled" = $false
        "isOfficeStoreEnabled"         = $false
    }
} | ConvertTo-Json
Invoke-MgGraphRequest -Method PATCH -Uri $uri -Body $body
'@ }
    @{ Id = '1.3.5'; Title = 'Ensure internal phishing protection for Forms is enabled (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
$uri = 'https://graph.microsoft.com/beta/admin/forms/settings'
$body = @{ "isInOrgFormsPhishingScanEnabled" = $true } | ConvertTo-Json
Invoke-MgGraphRequest -Method PATCH -Uri $uri -Body $body
'@ }
    @{ Id = '1.3.9'; Title = 'Ensure shared bookings pages are restricted to select users (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
Set-OwaMailboxPolicy "OwaMailboxPolicy-Default" -BookingsMailboxCreationEnabled $false

Set-OrganizationConfig -BookingsEnabled $false
'@ }
    @{ Id = '2.1.2'; Title = 'Ensure the Common Attachment Types Filter is enabled (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
Set-MalwareFilterPolicy -Identity Default -EnableFileFilter $true
'@ }
    @{ Id = '2.1.3'; Title = 'Ensure notifications for internal users sending malware is Enabled (Automated)'; Why = 'it has a value to fill in; it changes a live service and can use example names'; Code = @'
Set-MalwareFilterPolicy -Identity '{Identity Name}' -EnableInternalSenderAdminNotifications $True -InternalSenderAdminAddress {admin@domain1.com}
'@ }
    @{ Id = '2.1.6'; Title = 'Ensure Exchange Online Spam Policies are set to notify administrators (Automated)'; Why = 'it has a value to fill in; it changes a live service and can use example names'; Code = @'
$BccEmailAddress = @("<INSERT-EMAIL>")
$NotifyEmailAddress = @("<INSERT-EMAIL>")
Set-HostedOutboundSpamFilterPolicy -Identity Default -BccSuspiciousOutboundAdditionalRecipients $BccEmailAddress -BccSuspiciousOutboundMail $true -NotifyOutboundSpam $true -NotifyOutboundSpamRecipients $NotifyEmailAddress
'@ }
    @{ Id = '2.1.12'; Title = 'Ensure the connection filter IP allow list is not used (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
Set-HostedConnectionFilterPolicy -Identity Default -IPAllowList @{}
'@ }
    @{ Id = '2.1.13'; Title = 'Ensure the connection filter safe list is off (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
Set-HostedConnectionFilterPolicy -Identity Default -EnableSafeList $false
'@ }
    @{ Id = '2.1.14'; Title = 'Ensure inbound anti-spam policies do not contain allowed domains (Automated)'; Why = 'it has a value to fill in; it changes a live service and can use example names'; Code = @'
Set-HostedContentFilterPolicy -Identity "<Policy>" -AllowedSenderDomains $null
'@ }
    @{ Id = '2.1.15'; Title = 'Ensure outbound anti-spam message limits are in place (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
$params = @{
    RecipientLimitExternalPerHour = 500
    RecipientLimitInternalPerHour = 1000
    RecipientLimitPerDay = 1000
    ActionWhenThresholdReached = 'BlockUser'
    NotifyOutboundSpamRecipients = @('admin@example.com','security@example.com')
}
Set-HostedOutboundSpamFilterPolicy -Identity 'Default' @params
'@ }
    @{ Id = '2.4.4'; Title = 'Ensure Zero-hour auto purge for Microsoft Teams is on (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
Set-TeamsProtectionPolicy -Identity "Teams Protection Policy" -ZapEnabled $true
'@ }
    @{ Id = '3.1.1'; Title = 'Ensure Microsoft 365 audit log search is Enabled (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
Set-AdminAuditLogConfig -UnifiedAuditLogIngestionEnabled $true
'@ }
    @{ Id = '4.1'; Title = 'Ensure devices without a compliance policy are marked ''not compliant'' (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
$Uri = 'https://graph.microsoft.com/v1.0/deviceManagement'
$Body = @{
    settings = @{
        secureByDefault = $true
    }
} | ConvertTo-Json
Invoke-MgGraphRequest -Uri $Uri -Method PATCH -Body $Body
'@ }
    @{ Id = '5.1.2.2'; Title = 'Ensure users cannot register applications (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
$param = @{ AllowedToCreateApps = $false }
Update-MgPolicyAuthorizationPolicy -DefaultUserRolePermissions $param
'@ }
    @{ Id = '5.1.2.3'; Title = 'Ensure ''Restrict non-admin users from creating tenants'' is set to ''Yes'' (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
# Create hashtable and update the auth policy
$params = @{ AllowedToCreateTenants = $false }
Update-MgPolicyAuthorizationPolicy -DefaultUserRolePermissions $params
'@ }
    @{ Id = '5.1.2.4'; Title = 'Ensure access to the Entra admin center is restricted (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
$uri = 'https://graph.microsoft.com/beta/admin/entra/uxSetting'
$body = @{ restrictNonAdminAccess = 'true' } | ConvertTo-Json
Invoke-MgGraphRequest -Method PATCH -Uri $uri -Body $body
'@ }
    @{ Id = '5.1.2.7'; Title = 'Ensure self-service sign-up for email-based subscriptions is disabled (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
$params = @{ allowedToSignUpEmailBasedSubscriptions = $false }
Update-MgPolicyAuthorizationPolicy -BodyParameter $params
'@ }
    @{ Id = '5.1.3.1'; Title = 'Ensure users cannot create security groups (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
$params = @{
        defaultUserRolePermissions = @{
                AllowedToCreateSecurityGroups = $false
        }
}
Update-MgPolicyAuthorizationPolicy -BodyParameter $params
'@ }
    @{ Id = '5.1.5.8'; Title = 'Ensure Microsoft-owned service principals don''t have credentials configured (Automated)'; Why = 'it has a value to fill in; it changes a live service and can use example names'; Code = @'
$Uri = "https://graph.microsoft.com/v1.0/servicePrincipals" +
    "(appId='<AppId>')/removePassword"
$Body = @{ keyId = "<KeyId>" } | ConvertTo-Json
Invoke-MgGraphRequest -Uri $Uri -Method POST -Body $Body

$AppId = "<AppId>"
$KeepKeyIds = @()
$Uri = "https://graph.microsoft.com/v1.0/servicePrincipals(appId='$AppId')"
$Get = Invoke-MgGraphRequest -Uri "$Uri`?`$select=keyCredentials"
$Current = @($Get.keyCredentials)
$Current | ConvertTo-Json -Depth 5 | Set-Content ".\$AppId-backup.json"
$Keep = @($Current | Where-Object { $_.keyId -in $KeepKeyIds })
if ($Keep.Count -ne $KeepKeyIds.Count) {
    throw "A KeyId in KeepKeyIds wasn't found. No changes made."
}
$Body = @{ keyCredentials = $Keep } | ConvertTo-Json -Depth 5
Invoke-MgGraphRequest -Uri $Uri -Method PATCH -Body $Body
'@ }
    @{ Id = '5.1.6.2'; Title = 'Ensure that guest user access is restricted (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
# Guest users have limited access to properties and memberships of directory objects
Update-MgPolicyAuthorizationPolicy -GuestUserRoleId '10dae51f-b6af-4016-8d66-8c2a99b929b3'

# Guest user access is restricted to properties and memberships of their own directory objects (most restrictive)
Update-MgPolicyAuthorizationPolicy -GuestUserRoleId '2af84b1e-32c8-42b7-82bc-daa82404023b'
'@ }
    @{ Id = '5.1.6.4'; Title = 'Ensure default cross-tenant access settings block outbound B2B direct connect (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
$Uri = "https://graph.microsoft.com/v1.0/policies/crossTenantAccessPolicy/default"
$Block = @{
    usersAndGroups = @{
        accessType = "blocked"
        targets    = @(@{ target = "AllUsers"; targetType = "user" })
    }
    applications   = @{
        accessType = "blocked"
        targets    = @(
            @{ target = "AllApplications"; targetType = "application" }
        )
    }
}
$Body = @{ b2bDirectConnectOutbound = $Block } | ConvertTo-Json -Depth 5
Invoke-MgGraphRequest -Method PATCH -Uri $Uri -Body $Body
'@ }
    @{ Id = '5.2.3.5'; Title = 'Ensure weak authentication methods are disabled (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
$params = @(
        @{ Id = "Sms"; State = "disabled" },
        @{ Id = "Voice"; State = "disabled" }
)
Update-MgPolicyAuthenticationMethodPolicy -AuthenticationMethodConfigurations $params
'@ }
    @{ Id = '6.1.1'; Title = 'Ensure ''AuditDisabled'' organizationally is set to ''False'' (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
Set-OrganizationConfig -AuditDisabled $false
'@ }
    @{ Id = '6.1.2'; Title = 'Ensure mailbox audit actions are configured (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
# This script expects the Audit Procedure script to have already been run in this PowerShell
# session. It reuses the $Results variable produced by that script.
$NonCompliant = $Results | Where-Object { $_.IsCISCompliant -eq $false }
foreach ($result in $NonCompliant) {
    $NewAuditAdmin = $result.AuditAdmin + $result.AdminMissing
    $NewAuditDelegate = $result.AuditDelegate + $result.DelegateMissing
    $NewAuditOwner = $result.AuditOwner + $result.OwnerMissing
    Set-Mailbox -Identity $result.UPN -AuditEnabled $true `
        -AuditAdmin $NewAuditAdmin -AuditDelegate $NewAuditDelegate `
        -AuditOwner $NewAuditOwner
}
'@ }
    @{ Id = '6.1.3'; Title = 'Ensure ''AuditBypassEnabled'' is not enabled on mailboxes (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
# Get mailboxes with AuditBypassEnabled set to $true
$MBXAudit = Get-MailboxAuditBypassAssociation -ResultSize unlimited | Where-Object { $_.AuditBypassEnabled -eq $true }
foreach ($mailbox in $MBXAudit) {
    $mailboxName = $mailbox.Name
    Set-MailboxAuditBypassAssociation -Identity $mailboxName -AuditBypassEnabled $false
    Write-Host "Audit Bypass disabled for mailbox Identity: $mailboxName" -ForegroundColor Green
}
'@ }
    @{ Id = '6.2.1'; Title = 'Ensure all forms of mail forwarding are blocked and/or disabled (Automated)'; Why = 'it has a value to fill in; it changes a live service and can use example names'; Code = @'
Remove-TransportRule {RuleName}

Set-HostedOutboundSpamFilterPolicy -Identity {policyName} -AutoForwardingMode Off

Get-HostedOutboundSpamFilterPolicy | Set-HostedOutboundSpamFilterPolicy -AutoForwardingMode Off
'@ }
    @{ Id = '6.2.2'; Title = 'Ensure mail transport rules do not whitelist specific domains (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
Remove-TransportRule -Identity "RuleName"
'@ }
    @{ Id = '6.2.3'; Title = 'Ensure email from external senders is identified (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
Set-ExternalInOutlook -Enabled $true
'@ }
    @{ Id = '6.3.2'; Title = 'Ensure the ability to add personal email accounts and calendars is disabled (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
$DefaultPolicy = Get-OwaMailboxPolicy | Where-Object { $_.IsDefault }
Set-OwaMailboxPolicy -Identity $DefaultPolicy.Identity -PersonalAccountsEnabled $false -PersonalAccountCalendarsEnabled $false
'@ }
    @{ Id = '6.5.1'; Title = 'Ensure modern authentication for Exchange Online is enabled (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
Set-OrganizationConfig -OAuth2ClientProfileEnabled $True
'@ }
    @{ Id = '6.5.2'; Title = 'Ensure MailTips are enabled for end users (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
$TipsParams = @{
    MailTipsAllTipsEnabled                 = $true
    MailTipsExternalRecipientsTipsEnabled  = $true
    MailTipsGroupMetricsEnabled            = $true
    MailTipsLargeAudienceThreshold         = '25'
}
Set-OrganizationConfig @TipsParams
'@ }
    @{ Id = '6.5.4'; Title = 'Ensure SMTP AUTH is disabled (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
Set-TransportConfig -SmtpClientAuthenticationDisabled $true
'@ }
    @{ Id = '7.2.1'; Title = 'Ensure modern authentication for SharePoint applications is required (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
Set-SPOTenant -LegacyAuthProtocolsEnabled $false
'@ }
    @{ Id = '7.2.2'; Title = 'Ensure external content sharing is restricted (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
Set-SPOTenant -SharingCapability ExternalUserSharingOnly
'@ }
    @{ Id = '7.2.6'; Title = 'Ensure link sharing is restricted in SharePoint and OneDrive (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
Set-SPOTenant -DefaultSharingLinkType Direct

Set-SPOTenant -DefaultSharingLinkType Internal
'@ }
    @{ Id = '7.2.8'; Title = 'Ensure guest access to a site or OneDrive will expire automatically (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
Set-SPOTenant -ExternalUserExpireInDays 30 -ExternalUserExpirationRequired $True
'@ }
    @{ Id = '7.2.9'; Title = 'Ensure reauthentication with verification code is restricted (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
Set-SPOTenant -EmailAttestationRequired $true -EmailAttestationReAuthDays 15
'@ }
    @{ Id = '7.2.10'; Title = 'Ensure the SharePoint default sharing link permission is set (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
Set-SPOTenant -DefaultLinkPermission View
'@ }
    @{ Id = '8.1.2'; Title = 'Ensure email into Teams channels is restricted (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
Set-CsTeamsClientConfiguration -Identity Global -AllowEmailIntoChannel $false

$params = @{
    Identity              = 'Global'
    AllowEmailIntoChannel = $true
    RestrictedSenderList  = 'contoso.com;fabrikam.com'
}
Set-CsTeamsClientConfiguration @params
'@ }
    @{ Id = '8.2.2'; Title = 'Ensure communication with unmanaged Teams users is disabled (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
Set-CsExternalAccessPolicy -Identity Global -EnableTeamsConsumerAccess $false
'@ }
    @{ Id = '8.2.3'; Title = 'Ensure external Teams users cannot initiate conversations (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
Set-CsExternalAccessPolicy -Identity Global -EnableTeamsConsumerInbound $false
'@ }
    @{ Id = '8.2.4'; Title = 'Ensure the organization cannot communicate with accounts in trial Teams tenants (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
Set-CsTenantFederationConfiguration -ExternalAccessWithTrialTenants "Blocked"
'@ }
    @{ Id = '8.5.2'; Title = 'Ensure anonymous users and dial-in callers can''t start a meeting (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
Set-CsTeamsMeetingPolicy -Identity Global -AllowAnonymousUsersToStartMeeting $false
'@ }
    @{ Id = '8.5.3'; Title = 'Ensure only people in my org can bypass the lobby (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
Set-CsTeamsMeetingPolicy -Identity Global -AutoAdmittedUsers "InvitedUsers"

Set-CsTeamsMeetingPolicy -Identity Global -AutoAdmittedUsers "EveryoneInCompanyExcludingGuests"

Set-CsTeamsMeetingPolicy -Identity Global -AutoAdmittedUsers "OrganizerOnly"
'@ }
    @{ Id = '8.5.4'; Title = 'Ensure users dialing in can''t bypass the lobby (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
Set-CsTeamsMeetingPolicy -Identity Global -AllowPSTNUsersToBypassLobby $false
'@ }
    @{ Id = '8.5.7'; Title = 'Ensure external participants can''t give or request control (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
Set-CsTeamsMeetingPolicy -Identity Global -AllowExternalParticipantGiveRequestControl $false
'@ }
    @{ Id = '8.6.1'; Title = 'Ensure users can report security concerns in Teams (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
Set-CsTeamsMessagingPolicy -Identity Global -AllowSecurityEndUserReporting $true

$usersub = "userreportedmessages@fabrikam.com" # Change this.
$params = @{
 Identity = "DefaultReportSubmissionPolicy"
 ReportChatMessageEnabled = $false
 ReportChatMessageToCustomizedAddressEnabled = $true
 ReportChatMessageAddresses = $usersub
}
Set-ReportSubmissionPolicy @params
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
