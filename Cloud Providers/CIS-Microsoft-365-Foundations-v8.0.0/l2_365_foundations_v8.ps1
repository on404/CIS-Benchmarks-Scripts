#Requires -Version 5.1
<#
  CIS Microsoft 365 Foundations Benchmark v8.0.0 - Level 2
  The commands from the benchmark, one setting at a time. Nothing changes without -Apply.
  List the settings:             .\l2_365_foundations_v8.ps1
  List them with the commands:   .\l2_365_foundations_v8.ps1 -Show
  Preview settings:              .\l2_365_foundations_v8.ps1 -Apply -Only 1.3.3,1.3.6 -WhatIf
  Run settings by number:        .\l2_365_foundations_v8.ps1 -Apply -Only 1.3.3,1.3.6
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
    @{ Id = '1.3.3'; Title = 'Ensure ''External sharing'' of calendars is not available (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
Set-SharingPolicy -Identity "Default Sharing Policy" -Enabled $False
'@ }
    @{ Id = '1.3.6'; Title = 'Ensure the customer lockbox feature is enabled (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
Set-OrganizationConfig -CustomerLockBoxEnabled $true
'@ }
    @{ Id = '1.3.7'; Title = 'Ensure ''third-party storage services'' are restricted in ''Microsoft 365 on the web'' (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
$SP = Get-MgServicePrincipal -Filter "appId eq 'c1f33bc0-bdb4-4248-ba9b-096807ddb43e'"
# If the service principal doesn't exist then create it first.
if (-not $SP) {
    $SP = New-MgServicePrincipal -AppId "c1f33bc0-bdb4-4248-ba9b-096807ddb43e"
}
Update-MgServicePrincipal -ServicePrincipalId $SP.Id -AccountEnabled:$false
'@ }
    @{ Id = '2.1.1'; Title = 'Ensure Safe Links for Office Applications is Enabled (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
# Create the Policy
$params = @{
    Name                     = "CIS SafeLinks Policy"
    EnableSafeLinksForEmail  = $true
    EnableSafeLinksForTeams  = $true
    EnableSafeLinksForOffice = $true
    TrackClicks              = $true
    AllowClickThrough        = $false
    ScanUrls                 = $true
    EnableForInternalSenders = $true
    DeliverMessageAfterScan  = $true
    DisableUrlRewrite        = $false
}
New-SafeLinksPolicy @params
# Create the rule for all users in all valid domains
$rule = @{
    Name              = "CIS SafeLinks"
    SafeLinksPolicy   = "CIS SafeLinks Policy"
    RecipientDomainIs = (Get-AcceptedDomain).Name
    Priority          = 0
}
New-SafeLinksRule @rule
'@ }
    @{ Id = '2.1.4'; Title = 'Ensure Safe Attachments policy is enabled (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
Set-SafeAttachmentPolicy -Identity 'Example policy' -Action 'Block' -QuarantineTag 'AdminOnlyAccessPolicy' -Enable $true

New-SafeAttachmentPolicy -Name "CIS 2.1.4" -Enable $true -Action 'Block' -QuarantineTag 'AdminOnlyAccessPolicy'
New-SafeAttachmentRule -Name "CIS 2.1.4 Rule" -SafeAttachmentPolicy "CIS 2.1.4" -RecipientDomainIs 'exampledomain[.]com'
'@ }
    @{ Id = '2.1.5'; Title = 'Ensure Safe Attachments for SharePoint, OneDrive, and Microsoft Teams is Enabled (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
Set-AtpPolicyForO365 -EnableATPForSPOTeamsODB $true -EnableSafeDocs $true -AllowSafeDocsOpen $false
'@ }
    @{ Id = '2.1.7'; Title = 'Ensure that an anti-phishing policy has been created (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
# Create the Policy
$params = @{
   Name = "CIS AntiPhish Policy"
   PhishThresholdLevel = 3
   EnableTargetedUserProtection = $true
   TargetedUsersToProtect = @('Display Name;user@contoso.com')
   EnableOrganizationDomainsProtection = $true
   EnableMailboxIntelligence = $true
   EnableMailboxIntelligenceProtection = $true
   EnableSpoofIntelligence = $true
   TargetedUserProtectionAction = 'Quarantine'
   TargetedDomainProtectionAction = 'Quarantine'
   MailboxIntelligenceProtectionAction = 'Quarantine'
   TargetedUserQuarantineTag = 'DefaultFullAccessWithNotificationPolicy'
   MailboxIntelligenceQuarantineTag = 'DefaultFullAccessWithNotificationPolicy'
   TargetedDomainQuarantineTag = 'DefaultFullAccessWithNotificationPolicy'
   EnableFirstContactSafetyTips = $true
   EnableSimilarUsersSafetyTips = $true
   EnableSimilarDomainsSafetyTips = $true
   EnableUnusualCharactersSafetyTips = $true
   HonorDmarcPolicy = $true
}
New-AntiPhishPolicy @params
# Create the rule for all users in all valid domains and associate with Policy
New-AntiPhishRule -Name $params.Name -AntiPhishPolicy $params.Name -RecipientDomainIs (Get-AcceptedDomain).Name -Priority 0
'@ }
    @{ Id = '2.1.11'; Title = 'Ensure comprehensive attachment filtering is applied (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
# Create an attachment policy and associated rule. The rule is
# intentionally disabled allowing the org to enable it when ready
$Policy = @{
    Name                                   = "CIS L2 Attachment Policy"
    EnableFileFilter                       = $true
    ZapEnabled                             = $true
    EnableInternalSenderAdminNotifications = $true
    InternalSenderAdminAddress             = 'admin@contoso.com' # Change this.
}
$L2Extensions = @(
    '7z', 'a3x', 'ace', 'ade', 'adp', 'ani', 'apk', 'app', 'appinstaller',
    'applescript', 'application', 'appref-ms', 'appx', 'appxbundle', 'arj',
    'asd', 'asx', 'bas', 'bat', 'bgi', 'bz2', 'cab', 'chm', 'cmd', 'com',
    'cpl', 'crt', 'cs', 'csh', 'daa', 'dbf', 'dcr', 'deb',
    'desktopthemepackfile', 'dex', 'diagcab', 'dif', 'dir', 'dll', 'dmg',
    'doc', 'docm', 'dot', 'dotm', 'elf', 'eml', 'exe', 'fxp', 'gadget', 'gz',
    'hlp', 'hta', 'htc', 'htm', 'html', 'hwpx', 'ics', 'img', 'inf', 'ins',
    'iqy', 'iso', 'isp', 'jar', 'jnlp', 'js', 'jse', 'kext', 'ksh', 'lha',
    'lib', 'library', 'library-ms', 'lnk', 'lzh', 'macho', 'mam', 'mda', 'mdb',
    'mde', 'mdt', 'mdw', 'mdz', 'mht', 'mhtml', 'mobileconfig', 'mof', 'msc',
    'msi', 'msix', 'msp', 'msrcincident', 'mst', 'ocx', 'odt', 'ops', 'oxps',
    'pcd', 'pif', 'plg', 'pot', 'potm', 'ppa', 'ppam', 'ppkg', 'pps', 'ppsm',
    'ppt', 'pptm', 'prf', 'prg', 'ps1', 'ps11', 'ps11xml', 'ps1xml', 'ps2',
    'ps2xml', 'psc1', 'psc2', 'pub', 'py', 'pyc', 'pyo', 'pyw', 'pyz', 'pyzw',
    'rar', 'reg', 'rev', 'rtf', 'scf', 'scpt', 'scr', 'sct',
    'searchConnector-ms', 'service', 'settingcontent-ms', 'sh', 'shb', 'shs',
    'shtm', 'shtml', 'sldm', 'slk', 'so', 'spl', 'stm', 'svg', 'swf', 'sys',
    'tar', 'theme', 'themepack', 'timer', 'uif', 'url', 'uue', 'vb', 'vbe',
    'vbs', 'vhd', 'vhdx', 'vxd', 'wbk', 'website', 'wim', 'wiz', 'ws', 'wsc',
    'wsf', 'wsh', 'xla', 'xlam', 'xlc', 'xll', 'xlm', 'xls', 'xlsb', 'xlsm',
    'xlt', 'xltm', 'xlw', 'xnk', 'xps', 'xsl', 'xz', 'z'
)
# Create the policy
New-MalwareFilterPolicy @Policy -FileTypes $L2Extensions
# Create the rule for all accepted domains
$Rule = @{
    Name                = $Policy.Name
    Enabled             = $false
    MalwareFilterPolicy = $Policy.Name
    RecipientDomainIs   = (Get-AcceptedDomain).Name
    Priority            = 0
}
New-MalwareFilterRule @Rule

Enable-MalwareFilterRule -Identity "CIS L2 Attachment Policy"
'@ }
    @{ Id = '5.1.4.6'; Title = 'Ensure users are restricted from recovering BitLocker keys (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
$params = @{
        defaultUserRolePermissions = @{
                AllowedToReadBitlockerKeysForOwnedDevice = $false
        }
}
Update-MgPolicyAuthorizationPolicy -BodyParameter $params
'@ }
    @{ Id = '5.1.5.1'; Title = 'Ensure user consent to apps accessing company data on their behalf is not allowed (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
$p = (Get-MgPolicyAuthorizationPolicy).DefaultUserRolePermissions
$keep = @($p.PermissionGrantPoliciesAssigned |
    Where-Object { $_ -notlike 'ManagePermissionGrantsForSelf.*' })
$body = @{
    defaultUserRolePermissions = @{
        permissionGrantPoliciesAssigned = $keep
    }
}
Update-MgPolicyAuthorizationPolicy -BodyParameter $body
'@ }
    @{ Id = '5.1.5.9'; Title = 'Ensure user assignment is required for Microsoft administrative and developer applications (Automated)'; Why = 'it has a value to fill in; it changes a live service and can use example names'; Code = @'
Connect-MgGraph -Scopes "Application.ReadWrite.All","AppRoleAssignment.ReadWrite.All"

$ids = @(
    '04b07795-8ddb-461a-bbee-02f9e1bf7b46'
    '1950a258-227b-4e31-a9cf-717495945fc2'
    '9bc3ab49-b65d-410a-85ad-de819febfddc'
    '90f610bf-206d-4950-b61d-37fa6fd1b224'
    '1b730954-1685-4b74-9bfd-dac224a7b894'
    'fb78d390-0c51-40cd-8e17-fdbfab77341b'
    '12128f48-ec9e-42f0-b203-ea49fb6af367'
    '872cd9fa-d31f-45e0-9eab-6e460a02d1f1'
    '04f0c124-f2bc-4f59-8241-bf6df9866bbd'
    'aebc6443-996d-45c2-90f0-388ff96faa56'
    '14d82eec-204b-4c2f-b7e8-296a70dab67e'
)

$base = 'v1.0/servicePrincipals'
$spIds = @{}
foreach ($id in $ids) {
    $get = Invoke-MgGraphRequest -Uri "$base`?`$filter=appId eq '$id'"
    $sp = $get.value[0]
    if (-not $sp) {
        $new = @{ appId = $id }
        $sp = Invoke-MgGraphRequest -Method POST -Uri $base -Body $new
    }
    $spIds[$id] = $sp.id
}

$principalId = '<group or user object ID>'
$appIds = @(
    '<application ID>'
    '<application ID>'
)

foreach ($appId in $appIds) {
    $spId = $spIds[$appId]
    $params = @{
        Method             = 'POST'
        Uri                = "$base/$spId/appRoleAssignedTo"
        SkipHttpErrorCheck = $true
        StatusCodeVariable = 'sc'
        Body               = @{
            principalId = $principalId
            resourceId  = $spId
            appRoleId   = '00000000-0000-0000-0000-000000000000'
        }
    }
    $wait = 5
    for ($try = 1; $try -le 5; $try++) {
        $r = Invoke-MgGraphRequest @params
        if ($sc -ne 404 -or $try -eq 5) { break }
        Start-Sleep -Seconds $wait
        $wait *= 2
    }
    if ($sc -eq 201) {
        '{0}: {1}' -f $r.resourceDisplayName, $r.principalDisplayName
    } else {
        '{0}: {1} {2}' -f $appId, $sc, $r.error.message
    }
}

$body = @{ appRoleAssignmentRequired = $true }
foreach ($id in $ids) {
    $uri = "v1.0/servicePrincipals(appId='$id')"
    Invoke-MgGraphRequest -Method PATCH -Uri $uri -Body $body
}

$id = '<application ID>'
$uri = "v1.0/servicePrincipals(appId='$id')"
$body = @{ accountEnabled = $false }
$headers = @{ Prefer = 'create-if-missing' }
Invoke-MgGraphRequest -Method PATCH -Uri $uri -Body $body -Headers $headers
'@ }
    @{ Id = '5.1.6.3'; Title = 'Ensure guest user invitations are limited (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
Update-MgPolicyAuthorizationPolicy -AllowInvitesFrom 'adminsAndGuestInviters'

Update-MgPolicyAuthorizationPolicy -AllowInvitesFrom "none"
'@ }
    @{ Id = '5.1.6.5'; Title = 'Ensure default cross-tenant access settings limit outbound B2B collaboration (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
$Uri = "https://graph.microsoft.com/v1.0/policies/crossTenantAccessPolicy/default"
$Rms = "00000012-0000-0000-c000-000000000000"
$Outbound = @{
    usersAndGroups = @{
        accessType = "allowed"
        targets    = @(@{ target = "AllUsers"; targetType = "user" })
    }
    applications   = @{
        accessType = "allowed"
        targets    = @(@{ target = $Rms; targetType = "application" })
    }
}
$Body = @{ b2bCollaborationOutbound = $Outbound } | ConvertTo-Json -Depth 5
Invoke-MgGraphRequest -Method PATCH -Uri $Uri -Body $Body

$Uri = "https://graph.microsoft.com/v1.0/policies/crossTenantAccessPolicy/default"
$Outbound = @{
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
$Body = @{ b2bCollaborationOutbound = $Outbound } | ConvertTo-Json -Depth 5
Invoke-MgGraphRequest -Method PATCH -Uri $Uri -Body $Body
'@ }
    @{ Id = '5.2.3.7'; Title = 'Ensure the email OTP authentication method is disabled (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
$params = @(
        @{ Id = "Email"; State = "disabled" }
)
Update-MgPolicyAuthenticationMethodPolicy -AuthenticationMethodConfigurations $params
'@ }
    @{ Id = '6.3.1'; Title = 'Ensure users installing Outlook add-ins is not allowed (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
$TargetRoles = @(
    "My Custom Apps", "My Marketplace Apps", "My ReadWriteMailbox Apps"
)
$DefaultPolicy = Get-RoleAssignmentPolicy |
    Where-Object { $_.IsDefault -eq $true }
$Assignments = Get-ManagementRoleAssignment -RoleAssignee $DefaultPolicy.Identity |
    Where-Object { $_.Role -in $TargetRoles }
foreach ($Assignment in $Assignments) {
    Remove-ManagementRoleAssignment -Identity $Assignment.Identity -Confirm:$false
}
'@ }
    @{ Id = '6.5.3'; Title = 'Ensure additional storage providers are restricted in Outlook on the web (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
Set-OwaMailboxPolicy -Identity OwaMailboxPolicy-Default -AdditionalStorageProvidersAvailable $false
'@ }
    @{ Id = '6.5.5'; Title = 'Ensure Direct Send submissions are rejected (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
Set-OrganizationConfig -RejectDirectSend $true
'@ }
    @{ Id = '7.2.3'; Title = 'Ensure OneDrive content sharing is restricted (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
Set-SPOTenant -OneDriveSharingCapability Disabled

# Replace [tenant] with your tenant id
Set-SPOSite -Identity https://[tenant]-my.sharepoint.com/ -SharingCapability Disabled
# Or run this to filter to the specific site without supplying the tenant name. $OneDriveSite = Get-SPOSite -Filter { Url -like "*-my.sharepoint.com/" }
Set-SPOSite -Identity $OneDriveSite -SharingCapability Disabled
'@ }
    @{ Id = '7.2.4'; Title = 'Ensure that SharePoint guest users cannot share items they don''t own (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
Set-SPOTenant -PreventExternalUsersFromResharing $True
'@ }
    @{ Id = '7.2.5'; Title = 'Ensure SharePoint external sharing is restricted (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
Set-SPOTenant -SharingDomainRestrictionMode AllowList -SharingAllowedDomainList "domain1.com domain2.com"
'@ }
    @{ Id = '7.2.7'; Title = 'Ensure external sharing is restricted by security group (Automated)'; Why = 'it has a value to fill in; it changes a live service and can use example names'; Code = @'
Set-SPOTenant -WhoCanShareAuthenticatedGuestAllowList "<GroupObjectId>"
'@ }
    @{ Id = '7.3.1'; Title = 'Ensure Office 365 SharePoint infected files are disallowed for download (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
Set-SPOTenant -DisallowInfectedFileDownload $true
'@ }
    @{ Id = '8.1.1'; Title = 'Ensure external file sharing in Teams is enabled for only approved cloud storage services (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
$Params = @{
    Identity = 'Global'
    AllowGoogleDrive = $false
    AllowShareFile = $false
    AllowBox = $false
    AllowDropBox = $false
    AllowEgnyte = $false
}
Set-CsTeamsClientConfiguration @Params
'@ }
    @{ Id = '8.2.1'; Title = 'Ensure external domains are restricted in the Teams admin center (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
Set-CsExternalAccessPolicy -Identity Global -EnableFederationAccess $false
'@ }
    @{ Id = '8.5.1'; Title = 'Ensure anonymous users can''t join a meeting (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
Set-CsTeamsMeetingPolicy -Identity Global -AllowAnonymousUsersToJoinMeeting $false
'@ }
    @{ Id = '8.5.5'; Title = 'Ensure meeting chat does not allow anonymous users (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
Set-CsTeamsMeetingPolicy -Identity Global -MeetingChatEnabledType "EnabledExceptAnonymous"
'@ }
    @{ Id = '8.5.6'; Title = 'Ensure only organizers and co-organizers can present (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
Set-CsTeamsMeetingPolicy -Identity Global -DesignatedPresenterRoleMode "OrganizerOnlyUserOverride"
'@ }
    @{ Id = '8.5.8'; Title = 'Ensure external meeting chat is off (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
Set-CsTeamsMeetingPolicy -Identity Global -AllowExternalNonTrustedMeetingChat $false
'@ }
    @{ Id = '8.5.9'; Title = 'Ensure meeting recording is off by default (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
Set-CsTeamsMeetingPolicy -Identity Global -AllowCloudRecording $false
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
