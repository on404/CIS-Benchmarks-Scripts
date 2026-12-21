#Requires -Version 5.1
#Requires -RunAsAdministrator
<#
  CIS Microsoft Windows 10 Enterprise Benchmark v4.0.0 (archived) - BitLocker
  Applies the registry settings for this level. Made by cis_repo_builder.py.
  Preview without changing anything:   .\bl_windows_10_enterprise_v4.ps1 -WhatIf
  Audit only, change nothing:         .\bl_windows_10_enterprise_v4.ps1 -Audit
  Undo an earlier run:                .\bl_windows_10_enterprise_v4.ps1 -Undo .\bl_windows_10_enterprise_v4-backup-DATE.json
  Test on a virtual machine before you use it on real computers.
#>
[CmdletBinding(SupportsShouldProcess)]
param(
    [switch]$Force,     # run even if this is a different version of Windows
    [switch]$Audit,     # compare the registry with the benchmark and write a report; change nothing
    [string]$Undo,      # put back the old values saved in this backup file by an earlier run
    [switch]$NoBackup   # do not save the old values before changing them
)

$expected = 'Windows 10(?! R2)(?![\d.])'
$caption = (Get-CimInstance Win32_OperatingSystem).Caption
if ($expected -and $caption -notmatch $expected -and -not $Force) {
    throw ('This script is for Microsoft Windows 10 Enterprise, but this computer runs ' + $caption + '. Use -Force to run it anyway.')
}

# Machine settings (HKLM)
$blhklm = @(
    # 2.3.7.3 Ensure 'Interactive logon: Machine account lockout threshold' is set to '10 or fewer invalid logon attempts, but not 0' (Automated)
    #   Benchmark: REG_DWORD value of 10 or less, but not 0
    @{ Id = '2.3.7.3'; Role = ''; Key = 'SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System'; Name = 'MaxDevicePasswordFailedAttempts'; Type = 'DWord'; Value = 10 }
    # 18.9.7.1.1 Ensure 'Prevent installation of devices that match any of these device IDs' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.9.7.1.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\DeviceInstall\Restrictions'; Name = 'DenyDeviceIDs'; Type = 'DWord'; Value = 1 }
    # 18.9.7.1.2 Ensure 'Prevent installation of devices that match any of these device IDs: Prevent installation of devices that match any of these device IDs' is set to 'PCI\CC_0C0A' (Automated)
    #   Benchmark: REG_SZ value of PCI\CC_0C0A
    @{ Id = '18.9.7.1.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\DeviceInstall\Restrictions\DenyDeviceIDs'; Name = '1'; Type = 'String'; Value = 'PCI\CC_0C0A' }
    # 18.9.7.1.3 Ensure 'Prevent installation of devices that match any of these device IDs: Also apply to matching devices that are already installed.' is set to 'True' (checked) (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.9.7.1.3'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\DeviceInstall\Restrictions'; Name = 'DenyDeviceIDsRetroactive'; Type = 'DWord'; Value = 1 }
    # 18.9.7.1.4 Ensure 'Prevent installation of devices using drivers that match these device setup classes' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.9.7.1.4'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\DeviceInstall\Restrictions'; Name = 'DenyDeviceClasses'; Type = 'DWord'; Value = 1 }
    # 18.9.7.1.5 Ensure 'Prevent installation of devices using drivers that match these device setup classes: Prevent installation of devices using drivers for these device setup' is set to 'IEEE 1394 device setup classes' (Automated)
    #   Benchmark: REG_SZ value of {d48179be-ec20-11d1-b6b8-00c04fa372a7}, {7ebefbc0-3200-11d2-b4c2-00a0C9697d07}, {c06ff265-ae09-48f0-812c-16753d7cba83}, and {6bdd1fc1-810f-11d0-bec7-08002be2092f}
    @{ Id = '18.9.7.1.5'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\DeviceInstall\Restrictions\DenyDeviceClasses'; Name = '1'; Type = 'String'; Value = '{d48179be-ec20-11d1-b6b8-00c04fa372a7}' }
    @{ Id = '18.9.7.1.5'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\DeviceInstall\Restrictions\DenyDeviceClasses'; Name = '2'; Type = 'String'; Value = '{7ebefbc0-3200-11d2-b4c2-00a0C9697d07}' }
    @{ Id = '18.9.7.1.5'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\DeviceInstall\Restrictions\DenyDeviceClasses'; Name = '3'; Type = 'String'; Value = '{c06ff265-ae09-48f0-812c-16753d7cba83}' }
    @{ Id = '18.9.7.1.5'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\DeviceInstall\Restrictions\DenyDeviceClasses'; Name = '4'; Type = 'String'; Value = '{6bdd1fc1-810f-11d0-bec7-08002be2092f}' }
    # 18.9.7.1.6 Ensure 'Prevent installation of devices using drivers that match these device setup classes: Also apply to matching devices that are already installed.' is set to 'True' (checked) (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.9.7.1.6'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\DeviceInstall\Restrictions'; Name = 'DenyDeviceClassesRetroactive'; Type = 'DWord'; Value = 1 }
    # 18.9.24.1 Ensure 'Enumeration policy for external devices incompatible with Kernel DMA Protection' is set to 'Enabled: Block All' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.9.24.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\Kernel DMA Protection'; Name = 'DeviceEnumerationPolicy'; Type = 'DWord'; Value = 0 }
    # 18.9.33.6.3 Ensure 'Allow standby states (S1-S3) when sleeping (on battery)' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.9.33.6.3'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Power\PowerSettings\abfc2519-3608-4c2a-94ea-171b0ed546ab'; Name = 'DCSettingIndex'; Type = 'DWord'; Value = 0 }
    # 18.9.33.6.4 Ensure 'Allow standby states (S1-S3) when sleeping (plugged in)' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.9.33.6.4'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Power\PowerSettings\abfc2519-3608-4c2a-94ea-171b0ed546ab'; Name = 'ACSettingIndex'; Type = 'DWord'; Value = 0 }
    # 18.10.10.1.1 Ensure 'Allow access to BitLocker-protected fixed data drives from earlier versions of Windows' is set to 'Disabled' (Automated)
    #   Benchmark: REG_SZ that is <blank> i.e. no value set
    @{ Id = '18.10.10.1.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\FVE'; Name = 'FDVDiscoveryVolumeType'; Type = 'String'; Value = '' }
    # 18.10.10.1.2 Ensure 'Choose how BitLocker-protected fixed drives can be recovered' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.10.10.1.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\FVE'; Name = 'FDVRecovery'; Type = 'DWord'; Value = 1 }
    # 18.10.10.1.3 Ensure 'Choose how BitLocker-protected fixed drives can be recovered: Allow data recovery agent' is set to 'Enabled: True' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.10.10.1.3'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\FVE'; Name = 'FDVManageDRA'; Type = 'DWord'; Value = 1 }
    # 18.10.10.1.4 Ensure 'Choose how BitLocker-protected fixed drives can be recovered: Recovery Password' is set to 'Enabled: Allow 48-digit recovery password' or higher (Automated)
    #   Benchmark: REG_DWORD value of 2 or 1
    @{ Id = '18.10.10.1.4'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\FVE'; Name = 'FDVRecoveryPassword'; Type = 'DWord'; Value = 2 }
    # 18.10.10.1.5 Ensure 'Choose how BitLocker-protected fixed drives can be recovered: Recovery Key' is set to 'Enabled: Allow 256-bit recovery key' or higher (Automated)
    #   Benchmark: REG_DWORD value of 2 or 1
    @{ Id = '18.10.10.1.5'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\FVE'; Name = 'FDVRecoveryKey'; Type = 'DWord'; Value = 2 }
    # 18.10.10.1.6 Ensure 'Choose how BitLocker-protected fixed drives can be recovered: Omit recovery options from the BitLocker setup wizard' is set to 'Enabled: True' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.10.10.1.6'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\FVE'; Name = 'FDVHideRecoveryPage'; Type = 'DWord'; Value = 1 }
    # 18.10.10.1.7 Ensure 'Choose how BitLocker-protected fixed drives can be recovered: Save BitLocker recovery information to AD DS for fixed data drives' is set to 'Enabled: False' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.10.10.1.7'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\FVE'; Name = 'FDVActiveDirectoryBackup'; Type = 'DWord'; Value = 0 }
    # 18.10.10.1.8 Ensure 'Choose how BitLocker-protected fixed drives can be recovered: Configure storage of BitLocker recovery information to AD DS' is set to 'Enabled: Backup recovery passwords and key packages' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.10.10.1.8'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\FVE'; Name = 'FDVActiveDirectoryInfoToStore'; Type = 'DWord'; Value = 1 }
    # 18.10.10.1.9 Ensure 'Choose how BitLocker-protected fixed drives can be recovered: Do not enable BitLocker until recovery information is stored to AD DS for fixed data drives' is set to 'Enabled: False' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.10.10.1.9'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\FVE'; Name = 'FDVRequireActiveDirectoryBackup'; Type = 'DWord'; Value = 0 }
    # 18.10.10.1.10 Ensure 'Configure use of hardware-based encryption for fixed data drives' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.10.10.1.10'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\FVE'; Name = 'FDVHardwareEncryption'; Type = 'DWord'; Value = 0 }
    # 18.10.10.1.11 Ensure 'Configure use of passwords for fixed data drives' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.10.10.1.11'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\FVE'; Name = 'FDVPassphrase'; Type = 'DWord'; Value = 0 }
    # 18.10.10.1.12 Ensure 'Configure use of smart cards on fixed data drives' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.10.10.1.12'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\FVE'; Name = 'FDVAllowUserCert'; Type = 'DWord'; Value = 1 }
    # 18.10.10.1.13 Ensure 'Configure use of smart cards on fixed data drives: Require use of smart cards on fixed data drives' is set to 'Enabled: True' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.10.10.1.13'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\FVE'; Name = 'FDVEnforceUserCert'; Type = 'DWord'; Value = 1 }
    # 18.10.10.2.1 Ensure 'Allow enhanced PINs for startup' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.10.10.2.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\FVE'; Name = 'UseEnhancedPin'; Type = 'DWord'; Value = 1 }
    # 18.10.10.2.2 Ensure 'Allow Secure Boot for integrity validation' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.10.10.2.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\FVE'; Name = 'OSAllowSecureBootForIntegrity'; Type = 'DWord'; Value = 1 }
    # 18.10.10.2.3 Ensure 'Choose how BitLocker-protected operating system drives can be recovered' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.10.10.2.3'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\FVE'; Name = 'OSRecovery'; Type = 'DWord'; Value = 1 }
    # 18.10.10.2.4 Ensure 'Choose how BitLocker-protected operating system drives can be recovered: Allow data recovery agent' is set to 'Enabled: False' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.10.10.2.4'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\FVE'; Name = 'OSManageDRA'; Type = 'DWord'; Value = 0 }
    # 18.10.10.2.5 Ensure 'Choose how BitLocker-protected operating system drives can be recovered: Recovery Password' is set to 'Enabled: Require 48-digit recovery password' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.10.10.2.5'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\FVE'; Name = 'OSRecoveryPassword'; Type = 'DWord'; Value = 1 }
    # 18.10.10.2.6 Ensure 'Choose how BitLocker-protected operating system drives can be recovered: Recovery Key' is set to 'Enabled: Do not allow 256-bit recovery key' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.10.10.2.6'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\FVE'; Name = 'OSRecoveryKey'; Type = 'DWord'; Value = 0 }
    # 18.10.10.2.7 Ensure 'Choose how BitLocker-protected operating system drives can be recovered: Omit recovery options from the BitLocker setup wizard' is set to 'Enabled: True' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.10.10.2.7'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\FVE'; Name = 'OSHideRecoveryPage'; Type = 'DWord'; Value = 1 }
    # 18.10.10.2.8 Ensure 'Choose how BitLocker-protected operating system drives can be recovered: Save BitLocker recovery information to AD DS for operating system drives' is set to 'Enabled: True' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.10.10.2.8'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\FVE'; Name = 'OSActiveDirectoryBackup'; Type = 'DWord'; Value = 1 }
    # 18.10.10.2.9 Ensure 'Choose how BitLocker-protected operating system drives can be recovered: Configure storage of BitLocker recovery information to AD DS:' is set to 'Enabled: Store recovery passwords and key packages' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.10.10.2.9'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\FVE'; Name = 'OSActiveDirectoryInfoToStore'; Type = 'DWord'; Value = 1 }
    # 18.10.10.2.10 Ensure 'Choose how BitLocker-protected operating system drives can be recovered: Do not enable BitLocker until recovery information is stored to AD DS for operating system drives' is set to 'Enabled: True' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.10.10.2.10'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\FVE'; Name = 'OSRequireActiveDirectoryBackup'; Type = 'DWord'; Value = 1 }
    # 18.10.10.2.11 Ensure 'Configure use of hardware-based encryption for operating system drives' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.10.10.2.11'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\FVE'; Name = 'OSHardwareEncryption'; Type = 'DWord'; Value = 0 }
    # 18.10.10.2.12 Ensure 'Configure use of passwords for operating system drives' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.10.10.2.12'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\FVE'; Name = 'OSPassphrase'; Type = 'DWord'; Value = 0 }
    # 18.10.10.2.13 Ensure 'Require additional authentication at startup' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.10.10.2.13'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\FVE'; Name = 'UseAdvancedStartup'; Type = 'DWord'; Value = 1 }
    # 18.10.10.2.14 Ensure 'Require additional authentication at startup: Allow BitLocker without a compatible TPM' is set to 'Enabled: False' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.10.10.2.14'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\FVE'; Name = 'EnableBDEWithNoTPM'; Type = 'DWord'; Value = 0 }
    # 18.10.10.3.1 Ensure 'Allow access to BitLocker-protected removable data drives from earlier versions of Windows' is set to 'Disabled' (Automated)
    #   Benchmark: REG_SZ value of <blank> i.e. no value set
    @{ Id = '18.10.10.3.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\FVE'; Name = 'RDVDiscoveryVolumeType'; Type = 'String'; Value = '' }
    # 18.10.10.3.2 Ensure 'Choose how BitLocker-protected removable drives can be recovered' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.10.10.3.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\FVE'; Name = 'RDVRecovery'; Type = 'DWord'; Value = 1 }
    # 18.10.10.3.3 Ensure 'Choose how BitLocker-protected removable drives can be recovered: Allow data recovery agent' is set to 'Enabled: True' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.10.10.3.3'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\FVE'; Name = 'RDVManageDRA'; Type = 'DWord'; Value = 1 }
    # 18.10.10.3.4 Ensure 'Choose how BitLocker-protected removable drives can be recovered: Recovery Password' is set to 'Enabled: Do not allow 48-digit recovery password' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.10.10.3.4'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\FVE'; Name = 'RDVRecoveryPassword'; Type = 'DWord'; Value = 0 }
    # 18.10.10.3.5 Ensure 'Choose how BitLocker-protected removable drives can be recovered: Recovery Key' is set to 'Enabled: Do not allow 256-bit recovery key' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.10.10.3.5'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\FVE'; Name = 'RDVRecoveryKey'; Type = 'DWord'; Value = 0 }
    # 18.10.10.3.6 Ensure 'Choose how BitLocker-protected removable drives can be recovered: Omit recovery options from the BitLocker setup wizard' is set to 'Enabled: True' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.10.10.3.6'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\FVE'; Name = 'RDVHideRecoveryPage'; Type = 'DWord'; Value = 1 }
    # 18.10.10.3.7 Ensure 'Choose how BitLocker-protected removable drives can be recovered: Save BitLocker recovery information to AD DS for removable data drives' is set to 'Enabled: False' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.10.10.3.7'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\FVE'; Name = 'RDVActiveDirectoryBackup'; Type = 'DWord'; Value = 0 }
    # 18.10.10.3.8 Ensure 'Choose how BitLocker-protected removable drives can be recovered: Configure storage of BitLocker recovery information to AD DS:' is set to 'Enabled: Backup recovery passwords and key packages' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.10.10.3.8'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\FVE'; Name = 'RDVActiveDirectoryInfoToStore'; Type = 'DWord'; Value = 1 }
    # 18.10.10.3.9 Ensure 'Choose how BitLocker-protected removable drives can be recovered: Do not enable BitLocker until recovery information is stored to AD DS for removable data drives' is set to 'Enabled: False' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.10.10.3.9'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\FVE'; Name = 'RDVRequireActiveDirectoryBackup'; Type = 'DWord'; Value = 0 }
    # 18.10.10.3.10 Ensure 'Configure use of hardware-based encryption for removable data drives' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.10.10.3.10'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\FVE'; Name = 'RDVHardwareEncryption'; Type = 'DWord'; Value = 0 }
    # 18.10.10.3.11 Ensure 'Configure use of passwords for removable data drives' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.10.10.3.11'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\FVE'; Name = 'RDVPassphrase'; Type = 'DWord'; Value = 0 }
    # 18.10.10.3.12 Ensure 'Configure use of smart cards on removable data drives' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.10.10.3.12'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\FVE'; Name = 'RDVAllowUserCert'; Type = 'DWord'; Value = 1 }
    # 18.10.10.3.13 Ensure 'Configure use of smart cards on removable data drives: Require use of smart cards on removable data drives' is set to 'Enabled: True' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.10.10.3.13'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\FVE'; Name = 'RDVEnforceUserCert'; Type = 'DWord'; Value = 1 }
    # 18.10.10.3.14 Ensure 'Deny write access to removable drives not protected by BitLocker' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.10.10.3.14'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Policies\Microsoft\FVE'; Name = 'RDVDenyWriteAccess'; Type = 'DWord'; Value = 1 }
    # 18.10.10.3.15 Ensure 'Deny write access to removable drives not protected by BitLocker: Do not allow write access to devices configured in another organization' is set to 'Enabled: False' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.10.10.3.15'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\FVE'; Name = 'RDVDenyCrossOrg'; Type = 'DWord'; Value = 0 }
    # 18.10.10.4 Ensure 'Disable new DMA devices when this computer is locked' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.10.10.4'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\FVE'; Name = 'DisableExternalDMAUnderLock'; Type = 'DWord'; Value = 1 }
)

# User settings (applied to every user profile that is loaded)
$blhku = @(

)

$script:Applied = 0
$script:Skipped = 0
$script:Failed = 0
$script:Passed = 0
$script:Backup = New-Object System.Collections.ArrayList
$script:Report = New-Object System.Collections.ArrayList
$script:Seen = @{}
$script:Name = [System.IO.Path]::GetFileNameWithoutExtension($PSCommandPath)
$script:Stamp = Get-Date -Format 'yyyyMMdd-HHmmss'

# Root is HKEY_LOCAL_MACHINE or HKEY_USERS\<SID>
function Open-RuleKey {
    param([string]$Root, [string]$Key, [bool]$Writable)
    if ($Root -eq 'HKEY_LOCAL_MACHINE') { return [Microsoft.Win32.Registry]::LocalMachine.OpenSubKey($Key, $Writable) }
    return [Microsoft.Win32.Registry]::Users.OpenSubKey($Root.Substring(11) + '\' + $Key, $Writable)
}

# The value as it is now: Exists, Type and Value (Binary as Base64)
function Get-RuleState {
    param([string]$Root, [string]$Key, [string]$Name)
    $k = Open-RuleKey -Root $Root -Key $Key -Writable $false
    if ($null -eq $k) { return @{ Exists = $false; Type = $null; Value = $null } }
    try {
        if (@($k.GetValueNames()) -notcontains $Name) { return @{ Exists = $false; Type = $null; Value = $null } }
        $kind = $k.GetValueKind($Name).ToString()
        $value = $k.GetValue($Name, $null, [Microsoft.Win32.RegistryValueOptions]::DoNotExpandEnvironmentNames)
        if ($value -is [byte[]]) { $value = [Convert]::ToBase64String($value) }
        return @{ Exists = $true; Type = $kind; Value = $value }
    }
    finally { $k.Close() }
}

# One text form for comparing: numbers as unsigned decimals, lists joined by new lines
function ConvertTo-Comparable {
    param($Value, [string]$Type)
    if ($null -eq $Value) { return '' }
    if ($Type -eq 'DWord' -or $Type -eq 'QWord') {
        try {
            $n = [int64]$Value
            if ($Type -eq 'DWord' -and $n -lt 0) { $n += 4294967296 }
            return [string]$n
        }
        catch { return [string]$Value }
    }
    return (@($Value) | ForEach-Object { [string]$_ }) -join "`n"
}

# -Audit: compare one rule with the registry and keep the result for the report
function Test-RuleValue {
    param([string]$Root, [string]$Key, $Rule)
    $state = Get-RuleState -Root $Root -Key $Key -Name $Rule.Name
    $want = ConvertTo-Comparable -Value $Rule.Value -Type $Rule.Type
    if (-not $state.Exists) {
        $ok = $false; $have = '(not set)'
    }
    else {
        $have = ConvertTo-Comparable -Value $state.Value -Type $state.Type
        $ok = ($state.Type -eq $Rule.Type) -and ($have -eq $want)
        if ($state.Type -ne $Rule.Type) { $have = $have + ' (' + $state.Type + ')' }
    }
    if ($ok) { $script:Passed++ } else { $script:Failed++ }
    [void]$script:Report.Add([pscustomobject]@{
        Number = $Rule.Id; Result = $(if ($ok) { 'pass' } else { 'fail' })
        Path = $Root + '\' + $Key; Name = $Rule.Name; Expected = $want; Actual = $have
    })
    if (-not $ok) { Write-Host ('[fail] ' + $Rule.Id + ' ' + $Key + '\' + $Rule.Name + ' is ' + $have + ', should be ' + $want) }
}

function Set-RegistryValue {
    param([string]$Root, [string]$Key, $Rule)
    if ($Audit) { Test-RuleValue -Root $Root -Key $Key -Rule $Rule; return }
    $path = $Root + '\' + $Key
    if (-not $script:Cmdlet.ShouldProcess($path + ' : ' + $Rule.Name, 'Set ' + $Rule.Type + ' = ' + ($Rule.Value -join ', '))) { return }
    try {
        # Keep the old value once, for -Undo
        $seenId = $path + '\' + $Rule.Name
        if (-not $NoBackup -and -not $script:Seen.ContainsKey($seenId)) {
            $script:Seen[$seenId] = $true
            $old = Get-RuleState -Root $Root -Key $Key -Name $Rule.Name
            [void]$script:Backup.Add([pscustomobject]@{
                Number = $Rule.Id; Root = $Root; Key = $Key; Name = $Rule.Name
                Existed = $old.Exists; Type = $old.Type; Value = $old.Value
            })
        }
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

# -Undo: put back the values a backup file holds, newest change first
function Restore-RegistryBackup {
    param([string]$File)
    $entries = @(Get-Content -LiteralPath $File -Raw | ConvertFrom-Json)
    [array]::Reverse($entries)
    $restored = 0; $bad = 0
    foreach ($e in $entries) {
        $target = $e.Root + '\' + $e.Key + ' : ' + $e.Name
        if ($e.Root -ne 'HKEY_LOCAL_MACHINE' -and -not (Test-Path -LiteralPath ('Registry::' + ($e.Root -split '\\')[0] + '\' + ($e.Root -split '\\')[1]))) {
            Write-Warning ('Skipped ' + $target + ': that user is not signed in')
            $bad++
            continue
        }
        if (-not $script:Cmdlet.ShouldProcess($target, $(if ($e.Existed) { 'Put back ' + $e.Type + ' = ' + $e.Value } else { 'Remove' }))) { continue }
        try {
            if ($e.Existed) {
                $value = $e.Value
                switch ($e.Type) {
                    'Binary' { $value = [Convert]::FromBase64String([string]$e.Value) }
                    'MultiString' { $value = [string[]]@($e.Value) }
                    'DWord' { $value = [int32]$e.Value }
                    'QWord' { $value = [int64]$e.Value }
                }
                [Microsoft.Win32.Registry]::SetValue($e.Root + '\' + $e.Key, $e.Name, $value, [Microsoft.Win32.RegistryValueKind]$e.Type)
            }
            else {
                $k = Open-RuleKey -Root $e.Root -Key $e.Key -Writable $true
                if ($null -ne $k) { try { $k.DeleteValue($e.Name, $false) } finally { $k.Close() } }
            }
            $restored++
        }
        catch {
            $bad++
            Write-Warning ('Could not put back ' + $target + ': ' + $_.Exception.Message)
        }
    }
    if (-not $WhatIfPreference) {
        Write-Host ('Undo finished: ' + $restored + ' values put back, ' + $bad + ' failed or skipped. Restart the computer.')
    }
    if ($bad -gt 0) { exit 1 }
}

$script:Cmdlet = $PSCmdlet
if ($Undo) { Restore-RegistryBackup -File $Undo; return }
$isDC = (Get-CimInstance Win32_ComputerSystem).DomainRole -ge 4

function Show-Progress {
    param([int]$Done, [int]$Total, [string]$Id)
    Write-Progress -Activity 'CIS Microsoft Windows 10 Enterprise Benchmark v4.0.0 (archived) - BitLocker' -Status ('Setting ' + $Done + ' of ' + $Total + ': ' + $Id) -PercentComplete ([Math]::Min(100, 100 * $Done / $Total))
}

$sids = @()
if ($blhku.Count -gt 0) {
    $sids = @([Microsoft.Win32.Registry]::Users.GetSubKeyNames() | Where-Object { $_ -match '^S-1-(5-21|12-1)-[\d-]+$' })
}
$total = [Math]::Max(1, $blhklm.Count + $sids.Count * $blhku.Count)
$done = 0

foreach ($rule in $blhklm) {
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
    foreach ($rule in $blhku) {
        $done++
        Show-Progress -Done $done -Total $total -Id $rule.Id
        Set-RegistryValue -Root ('HKEY_USERS\' + $sid) -Key $rule.Key -Rule $rule
    }
}
Write-Progress -Activity 'CIS Microsoft Windows 10 Enterprise Benchmark v4.0.0 (archived) - BitLocker' -Completed

if ($Audit) {
    $reportPath = Join-Path (Get-Location) ($script:Name + '-audit-' + $script:Stamp + '.csv')
    $script:Report | Export-Csv -LiteralPath $reportPath -NoTypeInformation -Encoding UTF8
    Write-Host ('Audit: ' + $script:Passed + ' pass, ' + $script:Failed + ' fail, ' + $script:Skipped + ' skipped. Nothing was changed. Report: ' + $reportPath)
    if ($script:Failed -gt 0) { exit 1 }
    exit 0
}

if ($script:Backup.Count -gt 0 -and -not $WhatIfPreference) {
    $backupPath = Join-Path (Get-Location) ($script:Name + '-backup-' + $script:Stamp + '.json')
    ConvertTo-Json -InputObject @($script:Backup) -Depth 4 | Set-Content -LiteralPath $backupPath -Encoding UTF8
    Write-Host ('Old values saved in ' + $backupPath)
    Write-Host ('To undo: .\' + $script:Name + '.ps1 -Undo "' + $backupPath + '"')
}

if (-not $WhatIfPreference) {
    Write-Host ('BitLocker finished: ' + $script:Applied + ' applied, ' + $script:Skipped + ' skipped, ' + $script:Failed + ' failed. Restart the computer.')
}
