#Requires -Version 5.1
#Requires -RunAsAdministrator
<#
  CIS Microsoft Office Enterprise Benchmark v2.0.1 - Level 2
  Applies the registry settings for this level. Made by cis_repo_builder.py.
  Preview without changing anything:   .\l2_office_enterprise_v2.ps1 -WhatIf
  Test on a virtual machine before you use it on real computers.
#>
[CmdletBinding(SupportsShouldProcess)]
param(
    [switch]$Force   # run even if this is a different version of Windows
)

$expected = ''
$caption = (Get-CimInstance Win32_OperatingSystem).Caption
if ($expected -and $caption -notmatch $expected -and -not $Force) {
    throw ('This script is for Microsoft Office Enterprise, but this computer runs ' + $caption + '. Use -Force to run it anyway.')
}

# Machine settings (HKLM)
$l2hklm = @(

)

# User settings (applied to every user profile that is loaded)
$l2hku = @(
    # 2.1.1.3.2.1.2 Ensure 'Disable all trusted locations' is set to 'Enabled' (Automated)
    #   Benchmark: and has the value of 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.1.1.3.2.1.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\access\security\trusted locations'; Name = 'alllocationsdisabled'; Type = 'DWord'; Value = 1 }
    # 2.2.4.7.2.4.2 Ensure 'Disable all trusted locations' is set to 'Enabled' (Automated)
    #   Benchmark: with a value of 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.2.4.7.2.4.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\excel\security\trusted locations'; Name = 'alllocationsdisabled'; Type = 'DWord'; Value = 1 }
    # 2.3.24.2 Ensure 'Remove Office Presentation Service from the list of online presentation services in PowerPoint and Word' is set to 'Enabled' (Automated)
    #   Benchmark: with a value of 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.3.24.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\common\broadcast'; Name = 'disabledefaultservice'; Type = 'DWord'; Value = 1 }
    # 2.3.36.1.1 Ensure 'Conversion Service Options' is set to 'Enabled: Do not allow to use Microsoft Conversion Service' (Automated)
    #   Benchmark: with a value of 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.3.36.1.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\common\internet'; Name = 'useconversionservices'; Type = 'DWord'; Value = 0 }
    # 2.3.36.2.1 Ensure 'Online Content Options' is set to 'Enabled: Do not allow Office to connect to the Internet' (Automated)
    #   Benchmark: with a value of 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.3.36.2.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\common\internet'; Name = 'useonlinecontent'; Type = 'DWord'; Value = 0 }
    # 2.3.38.1.1 Ensure 'Improve Proofing Tools' is set to 'Disabled' (Automated)
    #   Benchmark: with a value of 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.3.38.1.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\common\ptwatson'; Name = 'ptwoptin'; Type = 'DWord'; Value = 0 }
    # 2.5.10.11 Ensure 'Internet and network paths into hyperlinks' is set to 'Disabled' (Automated)
    #   Benchmark: and has the recommended value of 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.5.10.11'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Office\16.0\Outlook\options\autoformat'; Name = 'pgrfafo_25_1'; Type = 'DWord'; Value = 0 }
    # 2.6.5.2 Ensure 'Disable Slide Update' is set to 'Enabled' (Automated)
    #   Benchmark: with a value of 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.6.5.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\powerpoint\slide libraries'; Name = 'disableslideupdate'; Type = 'DWord'; Value = 1 }
    # 2.6.6.6.2.3.2 Ensure 'Disable all trusted locations' is set to 'Enabled' (Automated)
    #   Benchmark: with a value of 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.6.6.6.2.3.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\powerpoint\security\trusted locations'; Name = 'alllocationsdisabled'; Type = 'DWord'; Value = 1 }
    # 2.11.6.2 Ensure 'Use online translation dictionaries' is set to 'Disabled' (Automated)
    #   Benchmark: with a value of 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.11.6.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\common\research\translation'; Name = 'useonline'; Type = 'DWord'; Value = 0 }
    # 2.11.8.7.2.3.2 Ensure 'Disable all trusted locations' is set to 'Enabled' (Automated)
    #   Benchmark: with a value of 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.11.8.7.2.3.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\word\security\trusted locations'; Name = 'alllocationsdisabled'; Type = 'DWord'; Value = 1 }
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
    Write-Progress -Activity 'CIS Microsoft Office Enterprise Benchmark v2.0.1 - Level 2' -Status ('Setting ' + $Done + ' of ' + $Total + ': ' + $Id) -PercentComplete ([Math]::Min(100, 100 * $Done / $Total))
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
Write-Progress -Activity 'CIS Microsoft Office Enterprise Benchmark v2.0.1 - Level 2' -Completed

if (-not $WhatIfPreference) {
    Write-Host ('Level 2 finished: ' + $script:Applied + ' applied, ' + $script:Skipped + ' skipped, ' + $script:Failed + ' failed. Restart the computer.')
}
