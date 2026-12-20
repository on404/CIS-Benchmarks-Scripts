#Requires -Version 5.1
#Requires -RunAsAdministrator
<#
  CIS Mozilla Firefox ESR GPO Benchmark v1.0.1 - Level 2
  Applies the registry settings for this level. Made by cis_repo_builder.py.
  Preview without changing anything:   .\l2_mozilla_firefox_esr_gpo_v1.ps1 -WhatIf
  Test on a virtual machine before you use it on real computers.
#>
[CmdletBinding(SupportsShouldProcess)]
param(
    [switch]$Force   # run even if this is a different version of Windows
)

$expected = ''
$caption = (Get-CimInstance Win32_OperatingSystem).Caption
if ($expected -and $caption -notmatch $expected -and -not $Force) {
    throw ('This script is for Mozilla Firefox ESR GPO, but this computer runs ' + $caption + '. Use -Force to run it anyway.')
}

# Machine settings (HKLM)
$l2hklm = @(
    # 1.1.18.9 Ensure 'network.IDN_show_punycode' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.1.18.9'; Role = ''; Key = 'SOFTWARE\Policies\Mozilla\Firefox\Preferences'; Name = 'network.IDN_show_punycode'; Type = 'DWord'; Value = 1 }
    # 1.1.20.1 Ensure 'Search Suggestions' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.1.20.1'; Role = ''; Key = 'SOFTWARE\Policies\Mozilla\Firefox'; Name = 'SearchSuggestEnabled'; Type = 'DWord'; Value = 0 }
    # 1.1.31 Ensure 'Disable Form History' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.1.31'; Role = ''; Key = 'SOFTWARE\Policies\Mozilla\Firefox'; Name = 'DisableFormHistory'; Type = 'DWord'; Value = 1 }
    # 1.1.40 Ensure 'New Tab Page' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.1.40'; Role = ''; Key = 'SOFTWARE\Policies\Mozilla\Firefox'; Name = 'NewTabPage'; Type = 'DWord'; Value = 0 }
)

# User settings (applied to every user profile that is loaded)
$l2hku = @(

)

$script:Applied = 0
$script:Skipped = 0
$script:Failed = 0

function Set-RegistryValue {
    param([string]$Root, [string]$Key, $Rule)
    $path = $Root + '\' + $Key
    if (-not $script:Cmdlet.ShouldProcess($path + ' : ' + $Rule.Name, 'Set ' + $Rule.Type + ' = ' + ($Rule.Value -join ', '))) { return }
    try {
        $value = $Rule.Value
        if ($Rule.Type -eq 'MultiString') { $value = [string[]]@($Rule.Value) }
        if ($Rule.Type -eq 'DWord') { $value = [BitConverter]::ToInt32([BitConverter]::GetBytes([uint32]$Rule.Value), 0) }
        [Microsoft.Win32.Registry]::SetValue($path, $Rule.Name, $value, [Microsoft.Win32.RegistryValueKind]$Rule.Type)
        $script:Applied++
    }
    catch {
        $script:Failed++
        Write-Warning ($Rule.Id + ' failed: ' + $_.Exception.Message)
    }
}

$script:Cmdlet = $PSCmdlet
$isDC = (Get-CimInstance Win32_ComputerSystem).DomainRole -ge 4

function Show-Progress {
    param([int]$Done, [int]$Total, [string]$Id)
    Write-Progress -Activity 'CIS Mozilla Firefox ESR GPO Benchmark v1.0.1 - Level 2' -Status ('Setting ' + $Done + ' of ' + $Total + ': ' + $Id) -PercentComplete ([Math]::Min(100, 100 * $Done / $Total))
}

$sids = @()
if ($l2hku.Count -gt 0) {
    $sids = @([Microsoft.Win32.Registry]::Users.GetSubKeyNames() | Where-Object { $_ -match '^S-1-(5-21|12-1)-[\d-]+$' })
}
$total = [Math]::Max(1, $l2hklm.Count + $sids.Count * $l2hku.Count)
$done = 0

foreach ($rule in $l2hklm) {
    $done++
    Show-Progress -Done $done -Total $total -Id $rule.Id
    # Rules marked DC or MS are only for domain controllers or member servers
    if (($rule.Role -eq 'DC' -and -not $isDC) -or ($rule.Role -eq 'MS' -and $isDC)) { $script:Skipped++; continue }
    # Do not create entries for Windows services that are not installed
    if ($rule.Name -eq 'Start' -and $rule.Key -match '\\Services\\[^\\]+$') {
        if (-not (Test-Path -LiteralPath ('HKLM:\' + $rule.Key))) { $script:Skipped++; continue }
    }
    Set-RegistryValue -Root 'HKEY_LOCAL_MACHINE' -Key $rule.Key -Rule $rule
}

foreach ($sid in $sids) {
    foreach ($rule in $l2hku) {
        $done++
        Show-Progress -Done $done -Total $total -Id $rule.Id
        Set-RegistryValue -Root ('HKEY_USERS\' + $sid) -Key $rule.Key -Rule $rule
    }
}
Write-Progress -Activity 'CIS Mozilla Firefox ESR GPO Benchmark v1.0.1 - Level 2' -Completed

if (-not $WhatIfPreference) {
    Write-Host ('Level 2 finished: ' + $script:Applied + ' applied, ' + $script:Skipped + ' skipped, ' + $script:Failed + ' failed. Restart the computer.')
}
