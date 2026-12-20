#Requires -Version 5.1
#Requires -RunAsAdministrator
<#
  CIS Microsoft Defender Antivirus Benchmark v1.0.1 - Level 2
  Applies the registry settings for this level. Made by cis_repo_builder.py.
  Preview without changing anything:   .\l2_defender_antivirus_v1.ps1 -WhatIf
  Test on a virtual machine before you use it on real computers.
#>
[CmdletBinding(SupportsShouldProcess)]
param(
    [switch]$Force   # run even if this is a different version of Windows
)

$expected = ''
$caption = (Get-CimInstance Win32_OperatingSystem).Caption
if ($expected -and $caption -notmatch $expected -and -not $Force) {
    throw ('This script is for Microsoft Defender Antivirus, but this computer runs ' + $caption + '. Use -Force to run it anyway.')
}

# Machine settings (HKLM)
$l2hklm = @(
    # 1.8.1 Ensure 'Convert warn verdict to block' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.8.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows Defender\NIS'; Name = 'EnableConvertWarnToBlock'; Type = 'DWord'; Value = 1 }
    # 1.11.1.1.1 Ensure 'Configure Brute-Force Protection aggressiveness' is set to 'Enabled: Medium' or higher (Automated)
    #   Benchmark: REG_DWORD value of 1 or 2
    @{ Id = '1.11.1.1.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows Defender\Remediation\Behavioral Network Blocks\Brute Force Protection'; Name = 'BruteForceProtectionAggressiveness'; Type = 'DWord'; Value = 1 }
    # 1.11.1.2.1 Ensure 'Configure how aggressively Remote Encryption Protection blocks threats' is set to 'Enabled: Medium' or higher (Automated)
    #   Benchmark: REG_DWORD value of 1 or 2
    @{ Id = '1.11.1.2.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows Defender\Remediation\Behavioral Network Blocks\Remote Encryption Protection'; Name = 'RemoteEncryptionProtectionAggressiveness'; Type = 'DWord'; Value = 1 }
    # 1.12.1 Ensure 'Configure Watson events' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.12.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows Defender\Reporting'; Name = 'DisableGenericRePorts'; Type = 'DWord'; Value = 1 }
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
    Write-Progress -Activity 'CIS Microsoft Defender Antivirus Benchmark v1.0.1 - Level 2' -Status ('Setting ' + $Done + ' of ' + $Total + ': ' + $Id) -PercentComplete ([Math]::Min(100, 100 * $Done / $Total))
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
Write-Progress -Activity 'CIS Microsoft Defender Antivirus Benchmark v1.0.1 - Level 2' -Completed

if (-not $WhatIfPreference) {
    Write-Host ('Level 2 finished: ' + $script:Applied + ' applied, ' + $script:Skipped + ' skipped, ' + $script:Failed + ' failed. Restart the computer.')
}
