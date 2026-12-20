#Requires -Version 5.1
#Requires -RunAsAdministrator
<#
  CIS Microsoft Windows Server 2025 STIG Benchmark v1.0.0 - STIG category III
  Applies the registry settings for this level. Made by cis_repo_builder.py.
  Preview without changing anything:   .\cat3_windows_server_2025_stig_v1.ps1 -WhatIf
  Test on a virtual machine before you use it on real computers.
#>
[CmdletBinding(SupportsShouldProcess)]
param(
    [switch]$Force   # run even if this is a different version of Windows
)

$expected = 'Windows Server 2025(?! R2)(?![\d.])'
$caption = (Get-CimInstance Win32_OperatingSystem).Caption
if ($expected -and $caption -notmatch $expected -and -not $Force) {
    throw ('This script is for Microsoft Windows Server 2025 STIG, but this computer runs ' + $caption + '. Use -Force to run it anyway.')
}

# Machine settings (HKLM)
$cat3hklm = @(
    # 1.103 WN25-CC-000030 Windows Server 2025 Internet Protocol version 6 (IPv6) source routing must be configured to the highest protection level to prevent IP source routing. (Automated)
    #   Benchmark: REG_DWORD value of 0x00000002 (2)
    @{ Id = '1.103'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\Tcpip6\Parameters'; Name = 'DisableIPSourceRouting'; Type = 'DWord'; Value = 2 }
    # 1.104 WN25-CC-000040 Windows Server 2025 source routing must be configured to the highest protection level to prevent Internet Protocol (IP) source routing. (Automated)
    #   Benchmark: REG_DWORD value of 0x00000002 (2)
    @{ Id = '1.104'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\Tcpip\Parameters'; Name = 'DisableIPSourceRouting'; Type = 'DWord'; Value = 2 }
    # 1.105 WN25-CC-000050 Windows Server 2025 must be configured to prevent Internet Control Message Protocol (ICMP) redirects from overriding Open Shortest Path First (OSPF)-generated routes. (Automated)
    #   Benchmark: REG_DWORD value of 0x00000000 (0)
    @{ Id = '1.105'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\Tcpip\Parameters'; Name = 'EnableICMPRedirect'; Type = 'DWord'; Value = 0 }
    # 1.119 WN25-CC-000200 Windows Server 2025 Application Compatibility Program Inventory must be prevented from collecting data and sending the information to Microsoft. (Automated)
    #   Benchmark: REG_DWORD value of 0x00000001 (1)
    @{ Id = '1.119'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\AppCompat'; Name = 'DisableInventory'; Type = 'DWord'; Value = 1 }
    # 1.260 WN25-SO-000370 Windows Server 2025 default permissions of global system objects must be strengthened. (Automated)
    #   Benchmark: REG_DWORD value of 0x00000001 (1)
    @{ Id = '1.260'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Control\Session Manager'; Name = 'ProtectionMode'; Type = 'DWord'; Value = 1 }
)

# User settings (applied to every user profile that is loaded)
$cat3hku = @(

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
    Write-Progress -Activity 'CIS Microsoft Windows Server 2025 STIG Benchmark v1.0.0 - STIG category III' -Status ('Setting ' + $Done + ' of ' + $Total + ': ' + $Id) -PercentComplete ([Math]::Min(100, 100 * $Done / $Total))
}

$sids = @()
if ($cat3hku.Count -gt 0) {
    $sids = @([Microsoft.Win32.Registry]::Users.GetSubKeyNames() | Where-Object { $_ -match '^S-1-(5-21|12-1)-[\d-]+$' })
}
$total = [Math]::Max(1, $cat3hklm.Count + $sids.Count * $cat3hku.Count)
$done = 0

foreach ($rule in $cat3hklm) {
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
    foreach ($rule in $cat3hku) {
        $done++
        Show-Progress -Done $done -Total $total -Id $rule.Id
        Set-RegistryValue -Root ('HKEY_USERS\' + $sid) -Key $rule.Key -Rule $rule
    }
}
Write-Progress -Activity 'CIS Microsoft Windows Server 2025 STIG Benchmark v1.0.0 - STIG category III' -Completed

if (-not $WhatIfPreference) {
    Write-Host ('STIG category III finished: ' + $script:Applied + ' applied, ' + $script:Skipped + ' skipped, ' + $script:Failed + ' failed. Restart the computer.')
}
