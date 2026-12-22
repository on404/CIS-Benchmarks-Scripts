#Requires -Version 5.1
<#
  CIS Microsoft Exchange 2016 Edge Transport Server STIG Benchmark v1.0.0 - CAT III
  The commands from the benchmark, one setting at a time. Nothing changes without -Apply.
  List the settings:             .\cat3_exchange_2016_edge_transport_server_stig_v1.ps1
  List them with the commands:   .\cat3_exchange_2016_edge_transport_server_stig_v1.ps1 -Show
  Preview settings:              .\cat3_exchange_2016_edge_transport_server_stig_v1.ps1 -Apply -Only 1.20,1.21 -WhatIf
  Run settings by number:        .\cat3_exchange_2016_edge_transport_server_stig_v1.ps1 -Apply -Only 1.20,1.21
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
    @{ Id = '1.20'; Title = 'EX16-ED-000230 Exchange Send connector connections count must be limited. (Manual)'; Why = 'CIS marks it as Manual; it has a value to fill in; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Set-TransportService -Identity <'IdentityName'> -MaxOutboundConnections 1000
'@ }
    @{ Id = '1.21'; Title = 'EX16-ED-000240 Exchange message size restrictions must be controlled on Send connectors. (Manual)'; Why = 'CIS marks it as Manual; it has a value to fill in; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Set-SendConnector -Identity <'IdentityName'> -MaxMessageSize <MaxSendSize>
'@ }
    @{ Id = '1.22'; Title = 'EX16-ED-000250 Exchange Send connectors delivery retries must be controlled. (Manual)'; Why = 'CIS marks it as Manual; it has a value to fill in; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Set-TransportService -Identity <'IdentityName'> -TransientFailureRetryCount 10
'@ }
    @{ Id = '1.23'; Title = 'EX16-ED-000260 Exchange Send connectors must be clearly named. (Manual)'; Why = 'CIS marks it as Manual; it has a value to fill in; it changes a live service and can use example names'; Code = @'
Set-SendConnector -Name <'NewName'> -Identity <'IdentityName'>
'@ }
    @{ Id = '1.25'; Title = 'EX16-ED-000280 Exchange Receive connectors must be clearly named. (Manual)'; Why = 'CIS marks it as Manual; it has a value to fill in; it changes a live service and can use example names'; Code = @'
Set-ReceiveConnector -Name <'NewName'> -Identity <'IdentityName'>
'@ }
    @{ Id = '1.26'; Title = 'EX16-ED-000290 Exchange Receive connectors must control the number of recipients chunked on a single message. (Manual)'; Why = 'CIS marks it as Manual; it has a value to fill in; it changes a live service and can use example names'; Code = @'
Set-ReceiveConnector -Identity <'IdentityName'> -ChunkingEnabled $true
'@ }
    @{ Id = '1.28'; Title = 'EX16-ED-000310 The Exchange Internet Receive connector connections count must be set to default. (Manual)'; Why = 'CIS marks it as Manual; it has a value to fill in; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Set-ReceiveConnector -Identity <'IdentityName'> -MaxInboundConnection 5000
'@ }
    @{ Id = '1.29'; Title = 'EX16-ED-000320 Exchange Message size restrictions must be controlled on Receive connectors. (Manual)'; Why = 'CIS marks it as Manual; it has a value to fill in; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Set-ReceiveConnector -Identity <'IdentityName'> -MaxMessageSize <'MaxReceiveSize'>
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
