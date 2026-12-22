#Requires -Version 5.1
#Requires -RunAsAdministrator
<#
  CIS Microsoft Windows 10 Enterprise Benchmark v4.0.0 (archived) - BitLocker
  Applies the registry settings for this level. Made by cis_repo_builder.py.
  Preview without changing anything:   .\bl_windows_10_enterprise_v4.ps1 -WhatIf
  Audit only, change nothing:         .\bl_windows_10_enterprise_v4.ps1 -Audit
  Undo an earlier run:                .\bl_windows_10_enterprise_v4.ps1 -Undo .\bl_windows_10_enterprise_v4-backup-DATE.json
  Only some settings:                 .\bl_windows_10_enterprise_v4.ps1 -Only 2.3.7.3,18.9.7.1.1
  Test on a virtual machine before you use it on real computers.
#>
[CmdletBinding(SupportsShouldProcess)]
param(
    [switch]$Force,     # run even if this is a different version of Windows
    [switch]$Audit,     # compare the settings with the benchmark and write a report; change nothing
    [string]$Undo,      # put back the old values saved in this backup file by an earlier run
    [switch]$NoBackup,  # do not save the old values before changing them
    [string[]]$Only     # run only these settings by number, including those marked review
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
    @{ Id = '2.3.7.3'; Role = ''; Key = 'SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System'; Name = 'MaxDevicePasswordFailedAttempts'; Type = 'DWord'; Value = 10; Min = 1; Max = 10 }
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
    @{ Id = '18.10.10.1.4'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\FVE'; Name = 'FDVRecoveryPassword'; Type = 'DWord'; Value = 2; Allow = @(1, 2) }
    # 18.10.10.1.5 Ensure 'Choose how BitLocker-protected fixed drives can be recovered: Recovery Key' is set to 'Enabled: Allow 256-bit recovery key' or higher (Automated)
    #   Benchmark: REG_DWORD value of 2 or 1
    @{ Id = '18.10.10.1.5'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\FVE'; Name = 'FDVRecoveryKey'; Type = 'DWord'; Value = 2; Allow = @(1, 2) }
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

# Password, lockout and user rights policies (secedit) and audit policies (auditpol)
$blpolicy = @(
)

$script:Applied = 0
$script:Skipped = 0
$script:Failed = 0
$script:Passed = 0
$script:BackupPath = ''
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

# Save one old value just before it changes. It goes to the file at once, so -Undo also works after a run that was stopped
function Add-BackupEntry {
    param($Entry)
    $json = ConvertTo-Json -InputObject $Entry -Depth 4 -Compress
    if ($script:BackupPath) { [IO.File]::AppendAllText($script:BackupPath, ",`r`n" + $json, [Text.Encoding]::UTF8); return }
    $path = Join-Path (Get-Location -PSProvider FileSystem).ProviderPath ($script:Name + '-backup-' + $script:Stamp + '.json')
    [IO.File]::WriteAllText($path, "[`r`n" + $json, [Text.Encoding]::UTF8)
    $script:BackupPath = $path
    Write-Host ('Old values are saved in ' + $path)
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

# Does the value on this computer meet the benchmark? Min, Max and Allow hold the other values it accepts
function Test-RuleState {
    param($State, $Rule)
    if ($Rule.Type -eq 'Delete') { return (-not $State.Exists) }
    if (-not $State.Exists -or $State.Type -ne $Rule.Type) { return $false }
    $have = ConvertTo-Comparable -Value $State.Value -Type $State.Type
    if ($have -eq (ConvertTo-Comparable -Value $Rule.Value -Type $Rule.Type)) { return $true }
    $n = [int64]0
    if (-not [int64]::TryParse($have, [ref]$n)) { return $false }
    if ($Rule.Allow) { return ($Rule.Allow -contains $n) }
    if ($null -eq $Rule.Min -and $null -eq $Rule.Max) { return $false }
    return (($null -eq $Rule.Min -or $n -ge $Rule.Min) -and ($null -eq $Rule.Max -or $n -le $Rule.Max))
}

# The expected value, as text for the report
function Get-RuleText {
    param($Rule)
    if ($Rule.Type -eq 'Delete') { return '(not set)' }
    if ($Rule.Allow) { return ($Rule.Allow -join ' or ') }
    if ($null -ne $Rule.Min -and $null -ne $Rule.Max) { return ([string]$Rule.Min + ' to ' + $Rule.Max) }
    if ($null -ne $Rule.Min) { return ([string]$Rule.Min + ' or more') }
    if ($null -ne $Rule.Max) { return ([string]$Rule.Max + ' or less') }
    return (ConvertTo-Comparable -Value $Rule.Value -Type $Rule.Type)
}

# -Audit: compare one rule with the registry and keep the result for the report
function Test-RuleValue {
    param([string]$Root, [string]$Key, $Rule)
    $state = Get-RuleState -Root $Root -Key $Key -Name $Rule.Name
    $ok = Test-RuleState -State $state -Rule $Rule
    $want = Get-RuleText -Rule $Rule
    if (-not $state.Exists) { $have = '(not set)' }
    else {
        $have = ConvertTo-Comparable -Value $state.Value -Type $state.Type
        if ($state.Type -ne $Rule.Type -and $Rule.Type -ne 'Delete') { $have = $have + ' (' + $state.Type + ')' }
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
    try { $old = Get-RuleState -Root $Root -Key $Key -Name $Rule.Name }
    catch {
        $script:Failed++
        Write-Warning ($Rule.Id + ' not changed: ' + $_.Exception.Message)
        return
    }
    if (Test-RuleState -State $old -Rule $Rule) { $script:Applied++; return }      # already right, or in the range the benchmark accepts
    $action = $(if ($Rule.Type -eq 'Delete') { 'Remove' } else { 'Set ' + $Rule.Type + ' = ' + ($Rule.Value -join ', ') })
    if (-not $script:Cmdlet.ShouldProcess($path + ' : ' + $Rule.Name, $action)) { return }
    try {
        # Save the old value once, for -Undo. When that fails, nothing is changed
        $seenId = $path + '\' + $Rule.Name
        if (-not $NoBackup -and -not $script:Seen.ContainsKey($seenId)) {
            Add-BackupEntry ([pscustomobject]@{
                Number = $Rule.Id; Root = $Root; Key = $Key; Name = $Rule.Name
                Existed = $old.Exists; Type = $old.Type; Value = $old.Value
            })
            $script:Seen[$seenId] = $true
        }
        if ($Rule.Type -eq 'Delete') {
            $k = Open-RuleKey -Root $Root -Key $Key -Writable $true
            try { $k.DeleteValue($Rule.Name, $false) } finally { $k.Close() }
            $script:Applied++
            return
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
    if (-not (Test-Path -LiteralPath $File -PathType Leaf)) { throw ('There is no backup file ' + $File) }
    $text = [IO.File]::ReadAllText((Resolve-Path -LiteralPath $File).ProviderPath).TrimEnd()
    if (-not $text.EndsWith(']')) {
        # That run was stopped before its end: close the list, without a last line that was cut off
        $lines = @($text -split "`r?`n")
        if (-not $lines[-1].EndsWith('}')) { $lines = @($lines | Select-Object -SkipLast 1) }
        $text = ($lines -join "`n").TrimEnd(',') + ']'
    }
    $entries = $text | ConvertFrom-Json
    $entries = @($entries)      # in two steps: Windows PowerShell 5.1 would keep the list as one item
    [array]::Reverse($entries)
    $policies = Restore-PolicyBackup -Entries @($entries | Where-Object { $_.Root -eq 'Policy' })
    $entries = @($entries | Where-Object { $_.Root -ne 'Policy' })
    $restored = $policies.Good; $bad = $policies.Bad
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

# -Only 2.2.2,2.2.5 arrives as one text when the script is started with powershell -File
$Only = @($Only -split ',' | ForEach-Object { $_.Trim() } | Where-Object { $_ })
$script:Review = 0

# Settings marked review run only when -Only names them; -Audit reads them all
function Test-Wanted {
    param($Rule)
    if ($Only.Count -gt 0) { return $Only -contains $Rule.Id }
    if ($Rule.Review -and -not $Audit) { $script:Review++; return $false }
    return $true
}

# Account name or *SID to a plain SID, or $null when this computer does not know the account
function ConvertTo-Sid {
    param([string]$Account)
    $a = $Account.Trim()
    if ($a.StartsWith('*')) { return $a.Substring(1) }
    try { return (New-Object System.Security.Principal.NTAccount($a)).Translate([System.Security.Principal.SecurityIdentifier]).Value }
    catch { return $null }
}

# Password, lockout and user rights policies as they are now: name and value
function Get-SecurityPolicy {
    $file = Join-Path ([IO.Path]::GetTempPath()) ('cis-' + [guid]::NewGuid() + '.inf')
    try {
        secedit.exe /export /cfg $file /areas SECURITYPOLICY USER_RIGHTS /quiet | Out-Null
        if (-not [IO.File]::Exists($file)) { throw 'secedit could not read the security policy' }
        $now = @{}
        foreach ($line in [IO.File]::ReadAllLines($file)) {
            if ($line -match '^\s*(\w+)\s*=\s*(.*?)\s*$') { $now[$Matches[1]] = $Matches[2] }
        }
        return $now
    }
    finally { [IO.File]::Delete($file) }
}

# Audit policies as they are now: subcategory GUID and 0 none, 1 success, 2 failure, 3 both
function Get-AuditPolicy {
    $file = Join-Path ([IO.Path]::GetTempPath()) ('cis-' + [guid]::NewGuid() + '.csv')
    try {
        auditpol.exe /backup "/file:$file" | Out-Null
        if (-not [IO.File]::Exists($file)) { throw 'auditpol could not read the audit policy' }
        $now = @{}
        foreach ($line in [IO.File]::ReadAllLines($file)) {
            if ($line -match '(\{[0-9A-Fa-f-]{36}\}).*,(\d)\s*$') { $now[$Matches[1].ToUpper()] = [int]$Matches[2] }
        }
        if ($now.Count -eq 0) { throw 'the audit policy could not be read' }
        return $now
    }
    finally { [IO.File]::Delete($file) }
}

# Write policies with secedit. $Sections: section name and a table of names and values
function Write-SecurityPolicy {
    param($Sections)
    $base = Join-Path ([IO.Path]::GetTempPath()) ('cis-' + [guid]::NewGuid())
    $inf = @('[Unicode]', 'Unicode=yes', '[Version]', 'signature="$CHICAGO$"', 'Revision=1')
    foreach ($section in $Sections.Keys) {
        $inf += '[' + $section + ']'
        foreach ($key in $Sections[$section].Keys) { $inf += $key + ' = ' + $Sections[$section][$key] }
    }
    try {
        [IO.File]::WriteAllLines($base + '.inf', [string[]]$inf, [Text.Encoding]::Unicode)
        secedit.exe /configure /db ($base + '.sdb') /cfg ($base + '.inf') /areas SECURITYPOLICY USER_RIGHTS /quiet | Out-Null
    }
    finally {
        foreach ($f in [IO.Directory]::GetFiles([IO.Path]::GetTempPath(), [IO.Path]::GetFileName($base) + '*')) {
            try { [IO.File]::Delete($f) } catch { Write-Verbose ('Could not delete ' + $f) }
        }
    }
}

function Write-AuditPolicy {
    param([string]$Guid, [int]$Value)
    $success = $(if ($Value -band 1) { 'enable' } else { 'disable' })
    $failure = $(if ($Value -band 2) { 'enable' } else { 'disable' })
    auditpol.exe /set "/subcategory:$Guid" "/success:$success" "/failure:$failure" | Out-Null
    return ($LASTEXITCODE -eq 0)
}

# Compare one policy rule with this computer: Ok, Have, Want, New (value to write), Kept (accounts we do not remove unasked)
function Get-PolicyState {
    param($Rule, $Now)
    $raw = $Now[$Rule.Key]
    if ($Rule.Section -eq 'Audit') {
        $have = [int]$raw
        if ($Rule.Op -eq 'include') { $new = $have -bor $Rule.Value } else { $new = $Rule.Value }
        $names = @('No Auditing', 'Success', 'Failure', 'Success and Failure')
        return @{ Ok = ($have -eq $new); Have = $names[$have -band 3]; Want = $names[$Rule.Value]; New = $new; Kept = @() }
    }
    if ($Rule.Section -eq 'System Access') {
        $n = 0
        $known = [int]::TryParse([string]$raw, [ref]$n)
        switch ($Rule.Op) {
            'min' { $ok = $known -and $n -ge $Rule.Value; $want = [string]$Rule.Value + ' or more' }
            'max' { $ok = $known -and $n -gt 0 -and $n -le $Rule.Value; $want = [string]$Rule.Value + ' or less, but not 0' }
            default { $ok = $known -and $n -eq $Rule.Value; $want = [string]$Rule.Value }
        }
        return @{ Ok = $ok; Have = $(if ($known) { [string]$n } else { '(not set)' }); Want = $want; New = [string]$Rule.Value; Kept = @() }
    }
    # User rights: compare by SID, so names and Windows languages do not matter
    $tokens = @([string]$raw -split ',' | ForEach-Object { $_.Trim() } | Where-Object { $_ })
    $haveSids = @($tokens | ForEach-Object { $s = ConvertTo-Sid $_; if ($s) { $s } else { $_ } })
    $wantSids = @(); $unknown = @()
    foreach ($a in $Rule.Value) { $s = ConvertTo-Sid $a; if ($s) { $wantSids += $s } else { $unknown += $a } }
    $missing = @($wantSids | Where-Object { $haveSids -notcontains $_ })
    $extra = @($haveSids | Where-Object { $wantSids -notcontains $_ })
    $ok = $missing.Count -eq 0 -and $unknown.Count -eq 0 -and ($Rule.Op -eq 'include' -or $extra.Count -eq 0)
    $kept = @()
    if ($Rule.Op -eq 'include') { $new = @($tokens) + @($missing | ForEach-Object { '*' + $_ }) }
    else {
        $new = @($wantSids | ForEach-Object { '*' + $_ })
        # Built-in groups can go; a named user, service or app pool may stop working without the right
        $kept = @($extra | Where-Object { $_ -notmatch '^S-1-(1-0|5-\d{1,3}|5-32-\d+|5-90-0)$' })
    }
    return @{ Ok = $ok; Have = ($haveSids -join ','); Want = ((@($wantSids) + @($unknown)) -join ','); New = ($new -join ','); Kept = $kept; Unknown = $unknown }
}

function Add-PolicyBackup {
    param($Rule, $Now)
    $id = $Rule.Section + '\' + $Rule.Key
    if ($NoBackup -or $script:Seen.ContainsKey($id)) { return }
    Add-BackupEntry ([pscustomobject]@{
        Number = $Rule.Id; Root = 'Policy'; Key = $Rule.Section; Name = $Rule.Key
        Existed = $Now.ContainsKey($Rule.Key); Type = 'Policy'; Value = $Now[$Rule.Key]
    })
    $script:Seen[$id] = $true
}

# Audit or apply the password, lockout, user rights and audit policies
function Invoke-PolicyRules {
    param($Rules, [int]$Done, [int]$Total)
    $wanted = @()
    foreach ($rule in $Rules) {
        if (($rule.Role -eq 'DC' -and -not $isDC) -or ($rule.Role -eq 'MS' -and $isDC)) { $script:Skipped++; continue }
        # A domain controller takes password and lockout policy from the Default Domain Policy
        if ($rule.Section -eq 'System Access' -and $isDC) { $script:Skipped++; continue }
        if (Test-Wanted $rule) { $wanted += $rule }
    }
    if ($wanted.Count -eq 0) { return }
    $now = @{ }
    try {
        if (@($wanted | Where-Object { $_.Section -ne 'Audit' }).Count -gt 0) { $now['Security'] = Get-SecurityPolicy }
        if (@($wanted | Where-Object { $_.Section -eq 'Audit' }).Count -gt 0) { $now['Audit'] = Get-AuditPolicy }
    }
    catch {
        $script:Failed += $wanted.Count
        Write-Warning ('Policies were not checked or changed: ' + $_.Exception.Message)
        return
    }
    $write = [ordered]@{ }; $changed = @()
    foreach ($rule in $wanted) {
        $Done++
        Show-Progress -Done $Done -Total $Total -Id $rule.Id
        $table = $(if ($rule.Section -eq 'Audit') { $now['Audit'] } else { $now['Security'] })
        $state = Get-PolicyState -Rule $rule -Now $table
        if ($Audit) {
            if ($state.Ok) { $script:Passed++ } else { $script:Failed++ }
            [void]$script:Report.Add([pscustomobject]@{
                Number = $rule.Id; Result = $(if ($state.Ok) { 'pass' } else { 'fail' })
                Path = $rule.Section; Name = $rule.Name; Expected = $state.Want; Actual = $state.Have
            })
            if (-not $state.Ok) { Write-Host ('[fail] ' + $rule.Id + ' ' + $rule.Name + ' is ' + $state.Have + ', should be ' + $state.Want) }
            continue
        }
        if ($state.Ok) { $script:Applied++; continue }      # already right, or stricter
        if ($state.Unknown) {
            $script:Failed++
            Write-Warning ($rule.Id + ' not changed: this computer does not know the account ' + ($state.Unknown -join ', '))
            continue
        }
        if ($state.Kept.Count -gt 0 -and $Only -notcontains $rule.Id) {
            $script:Review++
            Write-Warning ($rule.Id + ' not changed: ' + $rule.Name + ' would be taken from ' + ($state.Kept -join ', ') + '. Check these accounts, then use -Only ' + $rule.Id)
            continue
        }
        if (-not $script:Cmdlet.ShouldProcess($rule.Section + ' : ' + $rule.Name, 'Set to ' + $(if ($rule.Section -eq 'Audit') { $state.Want } elseif ($state.New) { $state.New } else { 'no one' }))) { continue }
        try { Add-PolicyBackup -Rule $rule -Now $table }
        catch {
            $script:Failed++
            Write-Warning ($rule.Id + ' not changed: the old value could not be saved. ' + $_.Exception.Message)
            continue
        }
        if ($rule.Section -eq 'Audit') {
            if (Write-AuditPolicy -Guid $rule.Key -Value $state.New) { $script:Applied++ }
            else { $script:Failed++; Write-Warning ($rule.Id + ' failed: auditpol could not set ' + $rule.Name) }
            continue
        }
        if (-not $write.Contains($rule.Section)) { $write[$rule.Section] = [ordered]@{ } }
        $write[$rule.Section][$rule.Key] = $state.New
        $changed += $rule
    }
    if ($changed.Count -eq 0) { return }
    # Write them together, then read them back to see what Windows accepted
    try {
        Write-SecurityPolicy -Sections $write
        $after = Get-SecurityPolicy
        foreach ($rule in $changed) {
            if ((Get-PolicyState -Rule $rule -Now $after).Ok) { $script:Applied++ }
            else { $script:Failed++; Write-Warning ($rule.Id + ' failed: Windows did not accept ' + $rule.Name + '. See %windir%\security\logs\scesrv.log') }
        }
    }
    catch {
        $script:Failed += $changed.Count
        Write-Warning ('Security policy failed: ' + $_.Exception.Message)
    }
}

# -Undo for the policies in a backup file. Returns the number put back and the number that failed
function Restore-PolicyBackup {
    param($Entries)
    $write = [ordered]@{ }; $good = 0; $bad = 0; $count = 0
    foreach ($e in $Entries) {
        # Windows leaves lockout times out of the export while lockout is off
        if ($e.Key -eq 'System Access' -and -not $e.Existed) { continue }
        if (-not $script:Cmdlet.ShouldProcess($e.Key + ' : ' + $e.Name, 'Put back ' + $e.Value)) { continue }
        if ($e.Key -eq 'Audit') {
            if (Write-AuditPolicy -Guid $e.Name -Value ([int]$e.Value)) { $good++ }
            else { $bad++; Write-Warning ('Could not put back audit policy ' + $e.Name) }
            continue
        }
        if (-not $write.Contains($e.Key)) { $write[$e.Key] = [ordered]@{ } }
        $write[$e.Key][$e.Name] = [string]$e.Value
        $count++
    }
    if ($count -gt 0) {
        try {
            Write-SecurityPolicy -Sections $write
            $after = Get-SecurityPolicy
            foreach ($section in $write.Keys) {
                foreach ($key in $write[$section].Keys) {
                    $a = (@([string]$after[$key] -split ',' | Sort-Object) -join ',')
                    $b = (@($write[$section][$key] -split ',' | Sort-Object) -join ',')
                    if ($a -eq $b) { $good++ } else { $bad++; Write-Warning ('Could not put back ' + $key) }
                }
            }
        }
        catch { $bad += $count; Write-Warning ('Could not put back the security policy: ' + $_.Exception.Message) }
    }
    return @{ Good = $good; Bad = $bad }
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
$total = [Math]::Max(1, $blhklm.Count + $sids.Count * $blhku.Count + $blpolicy.Count)
$done = 0

foreach ($rule in $blhklm) {
    $done++
    Show-Progress -Done $done -Total $total -Id $rule.Id
    # Rules marked DC or MS are only for domain controllers or member servers
    if (($rule.Role -eq 'DC' -and -not $isDC) -or ($rule.Role -eq 'MS' -and $isDC)) { $script:Skipped++; continue }
    if (-not (Test-Wanted $rule)) { continue }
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
        if (-not (Test-Wanted $rule)) { continue }
        Set-RegistryValue -Root ('HKEY_USERS\' + $sid) -Key $rule.Key -Rule $rule
    }
}
Invoke-PolicyRules -Rules $blpolicy -Done $done -Total $total
Write-Progress -Activity 'CIS Microsoft Windows 10 Enterprise Benchmark v4.0.0 (archived) - BitLocker' -Completed

if ($Audit) {
    $reportPath = Join-Path (Get-Location) ($script:Name + '-audit-' + $script:Stamp + '.csv')
    $script:Report | Export-Csv -LiteralPath $reportPath -NoTypeInformation -Encoding UTF8
    Write-Host ('Audit: ' + $script:Passed + ' pass, ' + $script:Failed + ' fail, ' + $script:Skipped + ' skipped. Nothing was changed. Report: ' + $reportPath)
    if ($script:Failed -gt 0) { exit 1 }
    exit 0
}

if ($script:BackupPath) {
    [IO.File]::AppendAllText($script:BackupPath, "`r`n]`r`n", [Text.Encoding]::UTF8)
    Write-Host ('To undo: .\' + $script:Name + '.ps1 -Undo "' + $script:BackupPath + '"')
}

if (-not $WhatIfPreference) {
    Write-Host ('BitLocker finished: ' + $script:Applied + ' applied, ' + $script:Skipped + ' skipped, ' + $script:Review + ' left to review (-Only), ' + $script:Failed + ' failed. Restart the computer.')
}
