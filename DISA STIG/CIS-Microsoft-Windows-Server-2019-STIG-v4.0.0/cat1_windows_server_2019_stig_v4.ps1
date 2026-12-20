#Requires -Version 5.1
#Requires -RunAsAdministrator
<#
  CIS Microsoft Windows Server 2019 STIG Benchmark v4.0.0 - STIG category I
  Applies the registry settings for this level. Made by cis_repo_builder.py.
  Preview without changing anything:   .\cat1_windows_server_2019_stig_v4.ps1 -WhatIf
  Test on a virtual machine before you use it on real computers.
#>
[CmdletBinding(SupportsShouldProcess)]
param(
    [switch]$Force   # run even if this is a different version of Windows
)

$expected = 'Windows Server 2019(?! R2)(?![\d.])'
$caption = (Get-CimInstance Win32_OperatingSystem).Caption
if ($expected -and $caption -notmatch $expected -and -not $Force) {
    throw ('This script is for Microsoft Windows Server 2019 STIG, but this computer runs ' + $caption + '. Use -Force to run it anyway.')
}

# Machine settings (HKLM)
$cat1hklm = @(
    # 1.114 WN19-CC-000210 Windows Server 2019 Autoplay must be turned off for non-volume devices. (Automated)
    #   Benchmark: REG_DWORD value of 0x00000001 (1)
    @{ Id = '1.114'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\Explorer'; Name = 'NoAutoplayfornonVolume'; Type = 'DWord'; Value = 1 }
    # 1.115 WN19-CC-000220 Windows Server 2019 default AutoRun behavior must be configured to prevent AutoRun commands. (Automated)
    #   Benchmark: REG_DWORD value of 0x00000001 (1)
    @{ Id = '1.115'; Role = ''; Key = 'SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Explorer'; Name = 'NoAutorun'; Type = 'DWord'; Value = 1 }
    # 1.116 WN19-CC-000230 Windows Server 2019 AutoPlay must be disabled for all drives. (Automated)
    #   Benchmark: REG_DWORD value of 0x000000ff (255)
    @{ Id = '1.116'; Role = ''; Key = 'SOFTWARE\Microsoft\Windows\CurrentVersion\policies\Explorer'; Name = 'NoDriveTypeAutoRun'; Type = 'DWord'; Value = 255 }
    # 1.136 WN19-CC-000430 Windows Server 2019 must disable the Windows Installer Always install with elevated privileges option. (Automated)
    #   Benchmark: REG_DWORD value of 0x00000000 (0)
    @{ Id = '1.136'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\Installer'; Name = 'AlwaysInstallElevated'; Type = 'DWord'; Value = 0 }
    # 1.140 WN19-CC-000470 Windows Server 2019 Windows Remote Management (WinRM) client must not use Basic authentication. (Automated)
    #   Benchmark: REG_DWORD value of 0x00000000 (0)
    @{ Id = '1.140'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\WinRM\Client'; Name = 'AllowBasic'; Type = 'DWord'; Value = 0 }
    # 1.143 WN19-CC-000500 Windows Server 2019 Windows Remote Management (WinRM) service must not use Basic authentication. (Automated)
    #   Benchmark: REG_DWORD value of 0x00000000 (0)
    @{ Id = '1.143'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\WinRM\Service'; Name = 'AllowBasic'; Type = 'DWord'; Value = 0 }
    # 1.209 WN19-SO-000020 Windows Server 2019 must prevent local accounts with blank passwords from being used from the network. (Automated)
    #   Benchmark: REG_DWORD value of 0x00000001 (1)
    @{ Id = '1.209'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Control\Lsa'; Name = 'LimitBlankPasswordUse'; Type = 'DWord'; Value = 1 }
    # 1.229 WN19-SO-000220 Windows Server 2019 must not allow anonymous enumeration of Security Account Manager (SAM) accounts. (Automated)
    #   Benchmark: REG_DWORD value of 0x00000001 (1)
    @{ Id = '1.229'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Control\Lsa'; Name = 'RestrictAnonymousSAM'; Type = 'DWord'; Value = 1 }
    # 1.230 WN19-SO-000230 Windows Server 2019 must not allow anonymous enumeration of shares. (Automated)
    #   Benchmark: REG_DWORD value of 0x00000001 (1)
    @{ Id = '1.230'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Control\Lsa'; Name = 'RestrictAnonymous'; Type = 'DWord'; Value = 1 }
    # 1.232 WN19-SO-000250 Windows Server 2019 must restrict anonymous access to Named Pipes and Shares. (Automated)
    #   Benchmark: REG_DWORD value of 0x00000001 (1)
    @{ Id = '1.232'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\LanManServer\Parameters'; Name = 'RestrictNullSessAccess'; Type = 'DWord'; Value = 1 }
    # 1.237 WN19-SO-000300 Windows Server 2019 must be configured to prevent the storage of the LAN Manager hash of passwords. (Automated)
    #   Benchmark: REG_DWORD value of 0x00000001 (1)
    @{ Id = '1.237'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Control\Lsa'; Name = 'NoLMHash'; Type = 'DWord'; Value = 1 }
    # 1.238 WN19-SO-000310 Windows Server 2019 LAN Manager authentication level must be configured to send NTLMv2 response only and to refuse LM and NTLM. (Automated)
    #   Benchmark: REG_DWORD value of 0x00000005 (5)
    @{ Id = '1.238'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Control\Lsa'; Name = 'LmCompatibilityLevel'; Type = 'DWord'; Value = 5 }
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
    Write-Progress -Activity 'CIS Microsoft Windows Server 2019 STIG Benchmark v4.0.0 - STIG category I' -Status ('Setting ' + $Done + ' of ' + $Total + ': ' + $Id) -PercentComplete ([Math]::Min(100, 100 * $Done / $Total))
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
Write-Progress -Activity 'CIS Microsoft Windows Server 2019 STIG Benchmark v4.0.0 - STIG category I' -Completed

if (-not $WhatIfPreference) {
    Write-Host ('STIG category I finished: ' + $script:Applied + ' applied, ' + $script:Skipped + ' skipped, ' + $script:Failed + ' failed. Restart the computer.')
}
