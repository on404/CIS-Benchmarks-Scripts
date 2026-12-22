#Requires -Version 5.1
<#
  CIS Microsoft Exchange Server 2019 Benchmark v1.0.1 - Level 2
  The commands from the benchmark, one setting at a time. Nothing changes without -Apply.
  List the settings:             .\l2_exchange_server_2019_v1.ps1
  List them with the commands:   .\l2_exchange_server_2019_v1.ps1 -Show
  Preview settings:              .\l2_exchange_server_2019_v1.ps1 -Apply -Only 2.3.1,2.3.2 -WhatIf
  Run settings by number:        .\l2_exchange_server_2019_v1.ps1 -Apply -Only 2.3.1,2.3.2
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
    @{ Id = '2.3.1'; Title = 'Ensure ''Enable non-delivery reports to remote domains'' is set to ''False'' (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
Set-RemoteDomain "RemoteDomain" -NDREnabled $false
'@ }
    @{ Id = '2.3.2'; Title = 'Ensure ''Enable OOF messages to remote domains'' is set to ''None'' (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
Set-RemoteDomain "RemoteDomain" -AllowedOOFType None
'@ }
    @{ Id = '2.4.4'; Title = 'Ensure ''Send Exchange Customer Experience reports'' is set to ''False'' (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
Set-OrganizationConfig -CustomerFeedbackEnabled $false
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
