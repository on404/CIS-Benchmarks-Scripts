#Requires -Version 5.1
#Requires -RunAsAdministrator
<#
  CIS Microsoft Windows 10 Stand-alone Benchmark v5.0.1 - Next Generation Windows Security
  Applies the registry settings for this level. Made by cis_repo_builder.py.
  Preview without changing anything:   .\ng_windows_10_stand_alone_v5.ps1 -WhatIf
  Test on a virtual machine before you use it on real computers.
#>
[CmdletBinding(SupportsShouldProcess)]
param(
    [switch]$Force   # run even if this is a different version of Windows
)

$expected = 'Windows 10(?! R2)(?![\d.])'
$caption = (Get-CimInstance Win32_OperatingSystem).Caption
if ($expected -and $caption -notmatch $expected -and -not $Force) {
    throw ('This script is for Microsoft Windows 10 Stand-alone, but this computer runs ' + $caption + '. Use -Force to run it anyway.')
}

# Machine settings (HKLM)
$nghklm = @(
    # 18.9.5.1 Ensure 'Turn On Virtualization Based Security' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.9.5.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\DeviceGuard'; Name = 'EnableVirtualizationBasedSecurity'; Type = 'DWord'; Value = 1 }
    # 18.9.5.2 Ensure 'Turn On Virtualization Based Security: Select Platform Security Level' is set to 'Secure Boot' or higher (Automated)
    #   Benchmark: REG_DWORD value of 1 or 3
    @{ Id = '18.9.5.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\DeviceGuard'; Name = 'RequirePlatformSecurityFeatures'; Type = 'DWord'; Value = 1 }
    # 18.9.5.3 Ensure 'Turn On Virtualization Based Security: Virtualization Based Protection of Code Integrity' is set to 'Enabled with UEFI lock' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.9.5.3'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\DeviceGuard'; Name = 'HypervisorEnforcedCodeIntegrity'; Type = 'DWord'; Value = 1 }
    # 18.9.5.4 Ensure 'Turn On Virtualization Based Security: Require UEFI Memory Attributes Table' is set to 'True (checked)' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.9.5.4'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\DeviceGuard'; Name = 'HVCIMATRequired'; Type = 'DWord'; Value = 1 }
    # 18.9.5.5 Ensure 'Turn On Virtualization Based Security: Credential Guard Configuration' is set to 'Enabled with UEFI lock' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.9.5.5'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\DeviceGuard'; Name = 'LsaCfgFlags'; Type = 'DWord'; Value = 1 }
    # 18.9.5.6 Ensure 'Turn On Virtualization Based Security: Secure Launch Configuration' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.9.5.6'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\DeviceGuard'; Name = 'ConfigureSystemGuardLaunch'; Type = 'DWord'; Value = 1 }
    # 18.9.27.2 Ensure 'Configures LSASS to run as a protected process' is set to 'Enabled: Enabled with UEFI Lock' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.9.27.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\System'; Name = 'RunAsPPL'; Type = 'DWord'; Value = 1 }
    # 18.10.43.1 Ensure 'Allow auditing events in Microsoft Defender Application Guard' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.10.43.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\AppHVSI'; Name = 'AuditApplicationGuard'; Type = 'DWord'; Value = 1 }
    # 18.10.43.2 Ensure 'Allow camera and microphone access in Microsoft Defender Application Guard' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.10.43.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\AppHVSI'; Name = 'AllowCameraMicrophoneRedirection'; Type = 'DWord'; Value = 0 }
    # 18.10.43.3 Ensure 'Allow data persistence for Microsoft Defender Application Guard' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.10.43.3'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\AppHVSI'; Name = 'AllowPersistence'; Type = 'DWord'; Value = 0 }
    # 18.10.43.4 Ensure 'Allow files to download and save to the host operating system from Microsoft Defender Application Guard' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.10.43.4'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\AppHVSI'; Name = 'SaveFilesToHost'; Type = 'DWord'; Value = 0 }
    # 18.10.43.5 Ensure 'Configure Microsoft Defender Application Guard clipboard settings: Clipboard behavior setting' is set to 'Enabled: Enable clipboard operation from an isolated session to the host' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.10.43.5'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\AppHVSI'; Name = 'AppHVSIClipboardSettings'; Type = 'DWord'; Value = 1 }
    # 18.10.43.6 Ensure 'Turn on Microsoft Defender Application Guard in Managed Mode' is set to 'Enabled: 1' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.10.43.6'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\AppHVSI'; Name = 'AllowAppHVSI_ProviderSet'; Type = 'DWord'; Value = 1 }
)

# User settings (applied to every user profile that is loaded)
$nghku = @(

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
    Write-Progress -Activity 'CIS Microsoft Windows 10 Stand-alone Benchmark v5.0.1 - Next Generation Windows Security' -Status ('Setting ' + $Done + ' of ' + $Total + ': ' + $Id) -PercentComplete ([Math]::Min(100, 100 * $Done / $Total))
}

$sids = @()
if ($nghku.Count -gt 0) {
    $sids = @([Microsoft.Win32.Registry]::Users.GetSubKeyNames() | Where-Object { $_ -match '^S-1-(5-21|12-1)-[\d-]+$' })
}
$total = [Math]::Max(1, $nghklm.Count + $sids.Count * $nghku.Count)
$done = 0

foreach ($rule in $nghklm) {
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
    foreach ($rule in $nghku) {
        $done++
        Show-Progress -Done $done -Total $total -Id $rule.Id
        Set-RegistryValue -Root ('HKEY_USERS\' + $sid) -Key $rule.Key -Rule $rule
    }
}
Write-Progress -Activity 'CIS Microsoft Windows 10 Stand-alone Benchmark v5.0.1 - Next Generation Windows Security' -Completed

if (-not $WhatIfPreference) {
    Write-Host ('Next Generation Windows Security finished: ' + $script:Applied + ' applied, ' + $script:Skipped + ' skipped, ' + $script:Failed + ' failed. Restart the computer.')
}
