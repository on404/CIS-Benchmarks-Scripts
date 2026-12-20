#Requires -Version 5.1
#Requires -RunAsAdministrator
<#
  CIS Microsoft Windows 10 STIG Benchmark v1.0.0 - STIG category I
  Applies the registry settings for this level. Made by cis_repo_builder.py.
  Preview without changing anything:   .\cat1_windows_10_stig_v1.ps1 -WhatIf
  Test on a virtual machine before you use it on real computers.
#>
[CmdletBinding(SupportsShouldProcess)]
param(
    [switch]$Force   # run even if this is a different version of Windows
)

$expected = 'Windows 10(?! R2)(?![\d.])'
$caption = (Get-CimInstance Win32_OperatingSystem).Caption
if ($expected -and $caption -notmatch $expected -and -not $Force) {
    throw ('This script is for Microsoft Windows 10 STIG, but this computer runs ' + $caption + '. Use -Force to run it anyway.')
}

# Machine settings (HKLM)
$cat1hklm = @(
    # 1.32 WN10-00-000150 Structured Exception Handling Overwrite Protection (SEHOP) must be enabled. (Manual)
    #   Benchmark: REG_DWORD value of 0x00000000 (0)
    @{ Id = '1.32'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Control\Session Manager\kernel'; Name = 'DisableExceptionChainValidation'; Type = 'DWord'; Value = 0 }
    # 1.131 WN10-CC-000155 Solicited Remote Assistance must not be allowed. (Manual)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.131'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows NT\Terminal Services'; Name = 'fAllowToGetHelp'; Type = 'DWord'; Value = 0 }
    # 1.135 WN10-CC-000180 Autoplay must be turned off for non-volume devices. (Manual)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.135'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\Explorer'; Name = 'NoAutoplayfornonVolume'; Type = 'DWord'; Value = 1 }
    # 1.136 WN10-CC-000185 The default autorun behavior must be configured to prevent autorun commands. (Manual)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.136'; Role = ''; Key = 'SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Explorer'; Name = 'NoAutorun'; Type = 'DWord'; Value = 1 }
    # 1.137 WN10-CC-000190 Autoplay must be disabled for all drives. (Manual)
    #   Benchmark: REG_DWORD value of 0x000000ff (255)
    @{ Id = '1.137'; Role = ''; Key = 'SOFTWARE\Microsoft\Windows\CurrentVersion\policies\Explorer'; Name = 'NoDriveTypeAutoRun'; Type = 'DWord'; Value = 255 }
    # 1.165 WN10-CC-000315 The Windows Installer Always install with elevated privileges must be disabled. (Manual)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.165'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\Installer'; Name = 'AlwaysInstallElevated'; Type = 'DWord'; Value = 0 }
    # 1.170 WN10-CC-000330 The Windows Remote Management (WinRM) client must not use Basic authentication. (Manual)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.170'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\WinRM\Client'; Name = 'AllowBasic'; Type = 'DWord'; Value = 0 }
    # 1.172 WN10-CC-000345 The Windows Remote Management (WinRM) service must not use Basic authentication. (Manual)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.172'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\WinRM\Service'; Name = 'AllowBasic'; Type = 'DWord'; Value = 0 }
    # 1.208 WN10-SO-000145 Anonymous enumeration of SAM accounts must not be allowed. (Manual)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.208'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Control\Lsa'; Name = 'RestrictAnonymousSAM'; Type = 'DWord'; Value = 1 }
    # 1.209 WN10-SO-000150 Anonymous enumeration of shares must be restricted. (Manual)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.209'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Control\Lsa'; Name = 'RestrictAnonymous'; Type = 'DWord'; Value = 1 }
    # 1.211 WN10-SO-000165 Anonymous access to Named Pipes and Shares must be restricted. (Manual)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.211'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\LanManServer\Parameters'; Name = 'RestrictNullSessAccess'; Type = 'DWord'; Value = 1 }
    # 1.216 WN10-SO-000195 The system must be configured to prevent the storage of the LAN Manager hash of passwords. (Manual)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.216'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Control\Lsa'; Name = 'NoLMHash'; Type = 'DWord'; Value = 1 }
    # 1.217 WN10-SO-000205 The LanMan authentication level must be set to send NTLMv2 response only, and to refuse LM and NTLM. (Manual)
    #   Benchmark: REG_DWORD value of 5
    @{ Id = '1.217'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Control\Lsa'; Name = 'LmCompatibilityLevel'; Type = 'DWord'; Value = 5 }
)

# User settings (applied to every user profile that is loaded)
$cat1hku = @(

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
    Write-Progress -Activity 'CIS Microsoft Windows 10 STIG Benchmark v1.0.0 - STIG category I' -Status ('Setting ' + $Done + ' of ' + $Total + ': ' + $Id) -PercentComplete ([Math]::Min(100, 100 * $Done / $Total))
}

$sids = @()
if ($cat1hku.Count -gt 0) {
    $sids = @([Microsoft.Win32.Registry]::Users.GetSubKeyNames() | Where-Object { $_ -match '^S-1-(5-21|12-1)-[\d-]+$' })
}
$total = [Math]::Max(1, $cat1hklm.Count + $sids.Count * $cat1hku.Count)
$done = 0

foreach ($rule in $cat1hklm) {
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
    foreach ($rule in $cat1hku) {
        $done++
        Show-Progress -Done $done -Total $total -Id $rule.Id
        Set-RegistryValue -Root ('HKEY_USERS\' + $sid) -Key $rule.Key -Rule $rule
    }
}
Write-Progress -Activity 'CIS Microsoft Windows 10 STIG Benchmark v1.0.0 - STIG category I' -Completed

if (-not $WhatIfPreference) {
    Write-Host ('STIG category I finished: ' + $script:Applied + ' applied, ' + $script:Skipped + ' skipped, ' + $script:Failed + ' failed. Restart the computer.')
}
