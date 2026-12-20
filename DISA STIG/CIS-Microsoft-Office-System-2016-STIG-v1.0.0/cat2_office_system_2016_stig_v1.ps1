#Requires -Version 5.1
#Requires -RunAsAdministrator
<#
  CIS Microsoft Office System 2016 STIG Benchmark v1.0.0 - STIG category II
  Applies the registry settings for this level. Made by cis_repo_builder.py.
  Preview without changing anything:   .\cat2_office_system_2016_stig_v1.ps1 -WhatIf
  Test on a virtual machine before you use it on real computers.
#>
[CmdletBinding(SupportsShouldProcess)]
param(
    [switch]$Force   # run even if this is a different version of Windows
)

$expected = ''
$caption = (Get-CimInstance Win32_OperatingSystem).Caption
if ($expected -and $caption -notmatch $expected -and -not $Force) {
    throw ('This script is for Microsoft Office System 2016 STIG, but this computer runs ' + $caption + '. Use -Force to run it anyway.')
}

# Machine settings (HKLM)
$cat2hklm = @(

)

# User settings (applied to every user profile that is loaded)
$cat2hku = @(
    # 1.1 DTOO182 (Manual)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.1'; Role = ''; Key = 'Software\Policies\Microsoft\Office\16.0\common\ptwatson Criteria:'; Name = 'PTWOptIn'; Type = 'DWord'; Value = 0 }
    # 1.2 DTOO186 (Manual)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.2'; Role = ''; Key = 'Software\Policies\Microsoft\Office\16.0\common\trustcenter Criteria:'; Name = 'TrustBar'; Type = 'DWord'; Value = 0 }
    # 1.3 DTOO187 (Manual)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.3'; Role = ''; Key = 'Software\Policies\Microsoft\Office\16.0\common\security Criteria:'; Name = 'DRMEncryptProperty'; Type = 'DWord'; Value = 1 }
    # 1.4 DTOO188 (Manual)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.4'; Role = ''; Key = 'Software\Policies\Microsoft\Office\16.0\common\security Criteria:'; Name = 'OpenXMLEncryptProperty'; Type = 'DWord'; Value = 1 }
    # 1.8 DTOO192 (Manual)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.8'; Role = ''; Key = 'software\policies\microsoft\vba\security If the value for "LoadControlsInForms3" does not exist or'; Name = 'LoadControlsInForms'; Type = 'DWord'; Value = 1 }
    # 1.9 DTOO193 (Manual)
    #   Benchmark: REG_DWORD value of 2
    @{ Id = '1.9'; Role = ''; Key = 'Software\Policies\Microsoft\Office\Common\Security Criteria:'; Name = 'AutomationSecurity'; Type = 'DWord'; Value = 2 }
    # 1.11 DTOO197 (Manual)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.11'; Role = ''; Key = 'Software\Policies\Microsoft\Office\Common\Smart Tag Criteria:'; Name = 'NeverLoadManifests'; Type = 'DWord'; Value = 1 }
    # 1.12 DTOO201 (Manual)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.12'; Role = ''; Key = 'Software\Policies\Microsoft\Office\16.0\common\drm Criteria:'; Name = 'RequireConnection'; Type = 'DWord'; Value = 1 }
    # 1.13 DTOO206 (Manual)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.13'; Role = ''; Key = 'Software\Policies\Microsoft\Office\16.0\common\fixedformat Criteria:'; Name = 'DisableFixedFormatDocProperties'; Type = 'DWord'; Value = 1 }
    # 1.14 DTOO321 (Manual)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.14'; Role = ''; Key = 'Software\Policies\Microsoft\Office\16.0\common\security Criteria:'; Name = 'EncryptDocProps'; Type = 'DWord'; Value = 1 }
    # 1.15 DTOO408 (Manual)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.15'; Role = ''; Key = 'software\policies\Microsoft\office\16.0\common\broadcast Criteria:'; Name = 'disabledefaultservice'; Type = 'DWord'; Value = 1 }
    # 1.16 DTOO409 (Manual)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.16'; Role = ''; Key = 'software\policies\Microsoft\office\16.0\common\broadcast Criteria:'; Name = 'disableprogrammaticaccess'; Type = 'DWord'; Value = 1 }
    # 1.17 DTOO410 (Manual)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.17'; Role = ''; Key = 'software\policies\Microsoft\office\16.0\common\feedback'; Name = 'includescreenshot'; Type = 'DWord'; Value = 0 }
    # 1.18 DTOO412 (Manual)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.18'; Role = ''; Key = 'software\policies\Microsoft\office\16.0\wef\trustedcatalogs Criteria:'; Name = 'requireserververification'; Type = 'DWord'; Value = 1 }
    # 1.19 DTOO416 (Manual)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.19'; Role = ''; Key = 'software\policies\Microsoft\office\16.0\osm'; Name = 'enablefileobfuscation'; Type = 'DWord'; Value = 1 }
    # 1.20 DTOO601 (Manual)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.20'; Role = ''; Key = 'software\policies\Microsoft\office\16.0\common Criteria:'; Name = 'sendcustomerdata'; Type = 'DWord'; Value = 0 }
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
    Write-Progress -Activity 'CIS Microsoft Office System 2016 STIG Benchmark v1.0.0 - STIG category II' -Status ('Setting ' + $Done + ' of ' + $Total + ': ' + $Id) -PercentComplete ([Math]::Min(100, 100 * $Done / $Total))
}

$sids = @()
if ($cat2hku.Count -gt 0) {
    $sids = @([Microsoft.Win32.Registry]::Users.GetSubKeyNames() | Where-Object { $_ -match '^S-1-(5-21|12-1)-[\d-]+$' })
}
$total = [Math]::Max(1, $cat2hklm.Count + $sids.Count * $cat2hku.Count)
$done = 0

foreach ($rule in $cat2hklm) {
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
    foreach ($rule in $cat2hku) {
        $done++
        Show-Progress -Done $done -Total $total -Id $rule.Id
        Set-RegistryValue -Root ('HKEY_USERS\' + $sid) -Key $rule.Key -Rule $rule
    }
}
Write-Progress -Activity 'CIS Microsoft Office System 2016 STIG Benchmark v1.0.0 - STIG category II' -Completed

if (-not $WhatIfPreference) {
    Write-Host ('STIG category II finished: ' + $script:Applied + ' applied, ' + $script:Skipped + ' skipped, ' + $script:Failed + ' failed. Restart the computer.')
}
