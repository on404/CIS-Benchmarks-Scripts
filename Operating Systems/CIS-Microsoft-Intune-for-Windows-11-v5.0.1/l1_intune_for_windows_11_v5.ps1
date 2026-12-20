#Requires -Version 5.1
#Requires -RunAsAdministrator
<#
  CIS Microsoft Intune for Windows 11 Benchmark v5.0.1 - Level 1
  Applies the registry settings for this level. Made by cis_repo_builder.py.
  Preview without changing anything:   .\l1_intune_for_windows_11_v5.ps1 -WhatIf
  Test on a virtual machine before you use it on real computers.
#>
[CmdletBinding(SupportsShouldProcess)]
param(
    [switch]$Force   # run even if this is a different version of Windows
)

$expected = ''
$caption = (Get-CimInstance Win32_OperatingSystem).Caption
if ($expected -and $caption -notmatch $expected -and -not $Force) {
    throw ('This script is for Microsoft Intune for Windows 11, but this computer runs ' + $caption + '. Use -Force to run it anyway.')
}

# Machine settings (HKLM)
$l1hklm = @(
    # 4.10.24.1 Ensure 'Allow Custom SSPs and APs to be loaded into LSASS' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '4.10.24.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\System'; Name = 'AllowCustomSSPsAPs'; Type = 'DWord'; Value = 0 }
    # 45.1 Ensure 'Audit Client Does Not Support Encryption' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '45.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\LanmanServer'; Name = 'AuditClientDoesNotSupportEncryption'; Type = 'DWord'; Value = 1 }
    # 45.2 Ensure 'Audit Client Does Not Support Signing' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '45.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\LanmanServer'; Name = 'AuditClientDoesNotSupportSigning'; Type = 'DWord'; Value = 1 }
    # 45.3 Ensure 'Audit Insecure Guest Logon' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '45.3'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\LanmanServer'; Name = 'AuditInsecureGuestLogon'; Type = 'DWord'; Value = 1 }
    # 45.4 Ensure 'Auth Rate Limiter Delay In Ms' is set to '2000' or higher (Automated)
    #   Benchmark: REG_DWORD value of 2000 or higher
    @{ Id = '45.4'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\LanmanServer'; Name = 'InvalidAuthenticationDelayTimeInMs'; Type = 'DWord'; Value = 2000 }
    # 45.5 Ensure 'Enable Auth Rate Limiter' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '45.5'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\LanmanServer'; Name = 'EnableAuthRateLimiter'; Type = 'DWord'; Value = 1 }
    # 45.6 Ensure 'Enable Mailslots' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '45.6'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\Bowser'; Name = 'EnableMailslots'; Type = 'DWord'; Value = 0 }
    # 45.7 Ensure 'Min Smb2 Dialect' is set to '3.1.1' (Automated)
    #   Benchmark: REG_DWORD value of 785
    @{ Id = '45.7'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\LanmanServer'; Name = 'MinSmb2Dialect'; Type = 'DWord'; Value = 785 }
    # 46.1 Ensure 'Audit Insecure Guest Logon' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '46.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\LanmanWorkstation'; Name = 'AuditInsecureGuestLogon'; Type = 'DWord'; Value = 1 }
    # 46.2 Ensure 'Audit Server Does Not Support Encryption' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '46.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\LanmanWorkstation'; Name = 'AuditServerDoesNotSupportEncryption'; Type = 'DWord'; Value = 1 }
    # 46.3 Ensure 'Audit Server Does Not Support Signing' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '46.3'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\LanmanWorkstation'; Name = 'AuditServerDoesNotSupportSigning'; Type = 'DWord'; Value = 1 }
    # 46.5 Ensure Enable Mailslots' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '46.5'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\NetworkProvider'; Name = 'EnableMailslots'; Type = 'DWord'; Value = 0 }
    # 46.6 Ensure 'Min Smb2 Dialect' is set to '3.1.1' (Automated)
    #   Benchmark: REG_DWORD value of 785
    @{ Id = '46.6'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\LanmanWorkstation'; Name = 'MinSmb2Dialect'; Type = 'DWord'; Value = 785 }
    # 46.7 Ensure 'Require Encryption' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '46.7'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\LanmanWorkstation'; Name = 'RequireEncryption'; Type = 'DWord'; Value = 1 }
)

# User settings (applied to every user profile that is loaded)
$l1hku = @(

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
    Write-Progress -Activity 'CIS Microsoft Intune for Windows 11 Benchmark v5.0.1 - Level 1' -Status ('Setting ' + $Done + ' of ' + $Total + ': ' + $Id) -PercentComplete ([Math]::Min(100, 100 * $Done / $Total))
}

$sids = @()
if ($l1hku.Count -gt 0) {
    $sids = @([Microsoft.Win32.Registry]::Users.GetSubKeyNames() | Where-Object { $_ -match '^S-1-(5-21|12-1)-[\d-]+$' })
}
$total = [Math]::Max(1, $l1hklm.Count + $sids.Count * $l1hku.Count)
$done = 0

foreach ($rule in $l1hklm) {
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
    foreach ($rule in $l1hku) {
        $done++
        Show-Progress -Done $done -Total $total -Id $rule.Id
        Set-RegistryValue -Root ('HKEY_USERS\' + $sid) -Key $rule.Key -Rule $rule
    }
}
Write-Progress -Activity 'CIS Microsoft Intune for Windows 11 Benchmark v5.0.1 - Level 1' -Completed

if (-not $WhatIfPreference) {
    Write-Host ('Level 1 finished: ' + $script:Applied + ' applied, ' + $script:Skipped + ' skipped, ' + $script:Failed + ' failed. Restart the computer.')
}
