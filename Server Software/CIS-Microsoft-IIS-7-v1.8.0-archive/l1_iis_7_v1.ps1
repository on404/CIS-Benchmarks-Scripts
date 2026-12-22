#Requires -Version 5.1
<#
  CIS Microsoft IIS 7 Benchmark v1.8.0 (archived) - Level 1
  The commands from the benchmark, one setting at a time. Nothing changes without -Apply.
  List the settings:             .\l1_iis_7_v1.ps1
  List them with the commands:   .\l1_iis_7_v1.ps1 -Show
  Preview settings:              .\l1_iis_7_v1.ps1 -Apply -Only 1.2,1.3 -WhatIf
  Run settings by number:        .\l1_iis_7_v1.ps1 -Apply -Only 1.2,1.3
  Needs: Windows PowerShell as administrator on the web server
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
    @{ Id = '1.2'; Title = 'Ensure ''host headers'' are on all sites (Scored)'; Why = 'it changes a live service and can use example names'; Code = @'
cmd /c '%systemroot%\system32\inetsrv\appcmd list sites'
'@ }
    @{ Id = '1.3'; Title = 'Ensure ''directory browsing'' is set to disabled (Scored)'; Why = 'it changes a live service and can use example names'; Code = @'
cmd /c '%systemroot%\system32\inetsrv\appcmd set config /section:directoryBrowse'
/enabled:false
'@ }
    @{ Id = '1.4'; Title = 'Ensure ''application pool identity'' is configured for all application pools (Scored)'; Why = 'it has a value to fill in; it changes a live service and can use example names'; Code = @'
cmd /c '%systemroot%\system32\inetsrv\appcmd set config /section:applicationPools'
/[name='<your apppool>'].processModel.identityType:ApplicationPoolIdentity
'@ }
    @{ Id = '1.6'; Title = 'Ensure ''application pool identity'' is configured for anonymous user identity (Scored)'; Why = 'it changes a live service and can use example names'; Code = @'
cmd /c '%systemroot%\system32\inetsrv\appcmd set config -section:anonymousAuthentication'
/username:"" --password
'@ }
    @{ Id = '3.9'; Title = 'Ensure ''MachineKey validation method - .Net 4.5'' is configured (Scored)'; Why = 'it changes a live service and can use example names'; Code = @'
cmd /c '%systemroot%\system32\inetsrv\appcmd set config /commit:WEBROOT /section:machineKey /validation:HMACSHA256'
'@ }
    @{ Id = '3.10'; Title = 'Ensure global .NET trust level is configured (Scored)'; Why = 'it changes a live service and can use example names'; Code = @'
cmd /c '%systemroot%\system32\inetsrv\appcmd set config /commit:WEBROOT /section:trust'
/level:Medium
'@ }
    @{ Id = '4.5'; Title = 'Ensure Double-Encoded requests will be rejected (Scored)'; Why = 'it changes a live service and can use example names'; Code = @'
cmd /c '%systemroot%\system32\inetsrv\appcmd set config /section:requestfiltering /allowDoubleEscaping:false'
'@ }
    @{ Id = '4.6'; Title = 'Ensure ''HTTP Trace Method'' is disabled (Scored)'; Why = 'it changes a live service and can use example names'; Code = @'
cmd /c '%systemroot%\system32\inetsrv\appcmd set config /section:requestfiltering /+verbs.[verb=''TRACE'',allowed=''false'']'
'@ }
    @{ Id = '4.7'; Title = 'Ensure Unlisted File Extensions are not allowed (Scored)'; Why = 'it changes a live service and can use example names'; Code = @'
cmd /c '%systemroot%\system32\inetsrv\appcmd set config /section:requestfiltering /fileExtensions.allowunlisted:false'
'@ }
    @{ Id = '4.8'; Title = 'Ensure Handler is not granted Write and Script/Execute (Scored)'; Why = 'it changes a live service and can use example names'; Code = @'
cmd /c '%systemroot%\system32\inetsrv\appcmd set config /section:handlers'
/accessPolicy:Read,Script
'@ }
    @{ Id = '4.9'; Title = 'Ensure ''notListedIsapisAllowed'' is set to false (Scored)'; Why = 'it changes a live service and can use example names'; Code = @'
cmd /c '%systemroot%\system32\inetsrv\appcmd.exe set config  -section:system.webServer/security/isapiCgiRestriction /notListedIsapisAllowed:false'
'@ }
    @{ Id = '4.10'; Title = 'Ensure ''notListedCgisAllowed'' is set to false (Scored)'; Why = 'it changes a live service and can use example names'; Code = @'
cmd /c '%systemroot%\system32\inetsrv\appcmd.exe set config  -section:system.webServer/security/isapiCgiRestriction /notListedCgisAllowed:false'
'@ }
    @{ Id = '5.1'; Title = 'Ensure Default IIS web log location is moved (Scored)'; Why = 'it changes a live service and can use example names'; Code = @'
cmd /c '%systemroot%\system32\inetsrv\appcmd set config -section:sites -siteDefaults.logfile.directory:"D:\LogFiles"'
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
