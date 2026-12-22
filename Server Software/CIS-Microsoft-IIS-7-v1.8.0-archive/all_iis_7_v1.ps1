#Requires -Version 5.1
<#
  CIS Microsoft IIS 7 Benchmark v1.8.0 (archived) - All settings
  The commands from the benchmark, one setting at a time. Nothing changes without -Apply.
  List the settings:             .\all_iis_7_v1.ps1
  List them with the commands:   .\all_iis_7_v1.ps1 -Show
  Preview settings:              .\all_iis_7_v1.ps1 -Apply -Only 7.1 -WhatIf
  Run settings by number:        .\all_iis_7_v1.ps1 -Apply -Only 7.1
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
    @{ Id = '7.1'; Title = 'Ensure HSTS Header is set (Not Scored)'; Why = 'CIS marks it as Manual; it changes a live service and can use example names'; Code = @'
cmd /c '%systemroot%\system32\inetsrv\appcmd.exe set config -'
section:system.webServer/httpProtocol /+"customHeaders.[name='Strict-Transport-Security',value='max-age=480']"

cmd /c '%systemroot%\system32\inetsrv\appcmd.exe set config -'
section:system.webServer/httpProtocol /+"customHeaders.[name='Strict-Transport-Security',value='max-age=480; includeSubDomains']"

cmd /c '%systemroot%\system32\inetsrv\appcmd.exe set config -'
section:system.webServer/httpProtocol /+"customHeaders.[name='Strict-Transport-Security',value='max-age=480']"

cmd /c '%systemroot%\system32\inetsrv\appcmd.exe set config "Website" -section:system.webServer/httpProtocol /+"customHeaders.[name=''Strict-Transport-Security'',value=''max-age=480; includeSubDomains'']"'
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
