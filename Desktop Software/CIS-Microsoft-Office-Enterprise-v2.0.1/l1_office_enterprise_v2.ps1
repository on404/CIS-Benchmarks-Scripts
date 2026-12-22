#Requires -Version 5.1
#Requires -RunAsAdministrator
<#
  CIS Microsoft Office Enterprise Benchmark v2.0.1 - Level 1
  Applies the registry settings for this level. Made by cis_repo_builder.py.
  Preview without changing anything:   .\l1_office_enterprise_v2.ps1 -WhatIf
  Audit only, change nothing:         .\l1_office_enterprise_v2.ps1 -Audit
  Undo an earlier run:                .\l1_office_enterprise_v2.ps1 -Undo .\l1_office_enterprise_v2-backup-DATE.json
  Only some settings:                 .\l1_office_enterprise_v2.ps1 -Only 1.1.5.1,1.1.5.2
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

$expected = ''
$caption = (Get-CimInstance Win32_OperatingSystem).Caption
if ($expected -and $caption -notmatch $expected -and -not $Force) {
    throw ('This script is for Microsoft Office Enterprise, but this computer runs ' + $caption + '. Use -Force to run it anyway.')
}

# Machine settings (HKLM)
$l1hklm = @(
    # 1.1.5.1 Ensure 'Enable Automatic Updates' is set to 'Enabled' (Automated)
    #   Benchmark: with a value of 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '1.1.5.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\common\officeupdate'; Name = 'enableautomaticupdates'; Type = 'DWord'; Value = 1 }
    # 1.1.5.2 Ensure 'Hide option to enable or disable updates' is set to 'Enabled' (Automated)
    #   Benchmark: with a value of 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '1.1.5.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\common\officeupdate'; Name = 'hideenabledisableupdates'; Type = 'DWord'; Value = 1 }
)

# User settings (applied to every user profile that is loaded)
$l1hku = @(
    # 2.1.1.3.2.1.1 Ensure 'Allow Trusted Locations on the network' is set to 'Disabled' (Automated)
    #   Benchmark: with a value of 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.1.1.3.2.1.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\access\security\trusted locations'; Name = 'allownetworklocations'; Type = 'DWord'; Value = 0 }
    # 2.1.1.3.2.2 Ensure 'Block macros from running in Office files from the internet' is set to 'Enabled' (Automated)
    #   Benchmark: with a value of 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.1.1.3.2.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\access\security'; Name = 'blockcontentexecutionfrominternet'; Type = 'DWord'; Value = 1 }
    # 2.1.1.3.2.3 Ensure 'Disable Trust Bar Notification for unsigned application add-ins and block them' is set to 'Enabled' (Automated)
    #   Benchmark: with a value of 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.1.1.3.2.3'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\access\security'; Name = 'notbpromptunsignedaddin'; Type = 'DWord'; Value = 1 }
    # 2.1.1.3.2.4 Ensure 'Require that application add-ins are signed by Trusted Publisher' is set to 'Enabled' (Automated)
    #   Benchmark: and has the value of 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.1.1.3.2.4'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\access\security'; Name = 'requireaddinsig'; Type = 'DWord'; Value = 1 }
    # 2.1.1.4.1.1 Ensure 'Underline hyperlinks' is set to 'Enabled' (Automated)
    #   Benchmark: with a value of 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.1.1.4.1.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\access\internet'; Name = 'donotunderlinehyperlinks'; Type = 'DWord'; Value = 0 }
    # 2.1.4.2 Ensure 'Do not prompt to convert older databases' is set to 'Disabled' (Automated)
    #   Benchmark: with a value of 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.1.4.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\access\settings'; Name = 'noconvertdialog'; Type = 'DWord'; Value = 0 }
    # 2.1.5.1 Ensure 'Modal Trust Decision Only' is set to 'Disabled' (Automated)
    #   Benchmark: with a value of 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.1.5.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\access\security'; Name = 'modaltrustdecisiononly'; Type = 'DWord'; Value = 0 }
    # 2.2.2.1 Ensure 'Do not show data extraction options when opening corrupt workbooks' is set to 'Enabled' (Automated)
    #   Benchmark: with a value of 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.2.2.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\excel\options'; Name = 'extractdatadisableui'; Type = 'DWord'; Value = 1 }
    # 2.2.4.1.1.1.1 Ensure 'Load Pictures from Web pages not created in Excel' is set to 'Disabled' (Automated)
    #   Benchmark: with a value of 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.2.4.1.1.1.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\excel\internet'; Name = 'donotloadpictures'; Type = 'DWord'; Value = 1 }
    # 2.2.4.1.2 Ensure 'Ask to update automatic links' is set to 'Enabled' (Automated)
    #   Benchmark: with a value of 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.2.4.1.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\excel\options\binaryoptions'; Name = 'fupdateext_78_1'; Type = 'DWord'; Value = 0 }
    # 2.2.4.5.1.1 Ensure 'Internet and network paths as hyperlinks' is set to 'Disabled' (Automated)
    #   Benchmark: with a value of 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.2.4.5.1.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\excel\options'; Name = 'autohyperlink'; Type = 'DWord'; Value = 0 }
    # 2.2.4.6.1 Ensure 'Default file format' is set to 'Enabled: Excel Workbook (*.xlsx)' (Automated)
    #   Benchmark: and has the recommended value of 51 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.2.4.6.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\excel\options'; Name = 'defaultformat'; Type = 'DWord'; Value = 51 }
    # 2.2.4.6.2 Ensure 'Disable AutoRepublish' is set to 'Enabled' (Automated)
    #   Benchmark: with a value of 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.2.4.6.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\excel\options'; Name = 'disableautorepublish'; Type = 'DWord'; Value = 1 }
    # 2.2.4.6.3 Ensure 'Do not show AutoRepublish warning alert' is set to 'Disabled' (Automated)
    #   Benchmark: with a value of 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.2.4.6.3'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\excel\options'; Name = 'disableautorepublishwarning'; Type = 'DWord'; Value = 0 }
    # 2.2.4.7.2.1.1 Ensure 'Always prevent untrusted Microsoft Query files from opening' is set to 'Enabled' (Automated)
    #   Benchmark: with a value of 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.2.4.7.2.1.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\excel\security\external content'; Name = 'enableblockunsecurequeryfiles'; Type = 'DWord'; Value = 1 }
    # 2.2.4.7.2.1.2 Ensure 'Don’t allow Dynamic Data Exchange (DDE) server launch in Excel' is set to 'Enabled' (Automated)
    #   Benchmark: with a value of 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.2.4.7.2.1.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\excel\security\external content'; Name = 'disableddeserverlaunch'; Type = 'DWord'; Value = 1 }
    # 2.2.4.7.2.1.3 Ensure 'Don’t allow Dynamic Data Exchange (DDE) server lookup in Excel' is set to 'Enabled' (Automated)
    #   Benchmark: with a value of 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.2.4.7.2.1.3'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\excel\security\external content'; Name = 'disableddeserverlookup'; Type = 'DWord'; Value = 1 }
    # 2.2.4.7.2.2.1 Ensure 'dBase III / IV files' is set to 'Enabled: Open/Save blocked, use open policy' (Automated)
    #   Benchmark: with a value of 2 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.2.4.7.2.2.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\excel\security\fileblock'; Name = 'dbasefiles'; Type = 'DWord'; Value = 2 }
    # 2.2.4.7.2.2.2 Ensure 'Dif and Sylk files' is set to 'Enabled: Open/Save blocked, use open policy' (Automated)
    #   Benchmark: and with a value of 2 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.2.4.7.2.2.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\excel\security\fileblock'; Name = 'difandsylkfiles'; Type = 'DWord'; Value = 2 }
    # 2.2.4.7.2.2.4 Ensure 'Excel 2 worksheets' is set to 'Enabled: Open/Save blocked, use open policy' (Automated)
    #   Benchmark: with a value of 2 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.2.4.7.2.2.4'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\excel\security\fileblock'; Name = 'xl2worksheets'; Type = 'DWord'; Value = 2 }
    # 2.2.4.7.2.2.5 Ensure 'Excel 3 macrosheets and add-in files' is set to 'Enabled: Open/Save blocked, use open policy' (Automated)
    #   Benchmark: with a value of 2 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.2.4.7.2.2.5'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\excel\security\fileblock'; Name = 'xl3macros'; Type = 'DWord'; Value = 2 }
    # 2.2.4.7.2.2.6 Ensure 'Excel 3 worksheets' is set to 'Enabled: Open/Save blocked, use open policy' (Automated)
    #   Benchmark: with a value of 2 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.2.4.7.2.2.6'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\excel\security\fileblock'; Name = 'xl3worksheets'; Type = 'DWord'; Value = 2 }
    # 2.2.4.7.2.2.7 Ensure 'Excel 4 macrosheets and add-in files' is set to 'Enabled: Open/Save blocked, use open policy' (Automated)
    #   Benchmark: with a value of 2 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.2.4.7.2.2.7'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\excel\security\fileblock'; Name = 'xl4macros'; Type = 'DWord'; Value = 2 }
    # 2.2.4.7.2.2.8 Ensure 'Excel 4 workbooks' is set to 'Enabled: Open/Save blocked, use open policy' (Automated)
    #   Benchmark: with a value of 2 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.2.4.7.2.2.8'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\excel\security\fileblock'; Name = 'xl4workbooks'; Type = 'DWord'; Value = 2 }
    # 2.2.4.7.2.2.9 Ensure 'Excel 4 worksheets' is set to 'Enabled: Open/Save blocked, use open policy' (Automated)
    #   Benchmark: with a value of 2 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.2.4.7.2.2.9'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\excel\security\fileblock'; Name = 'xl4worksheets'; Type = 'DWord'; Value = 2 }
    # 2.2.4.7.2.2.10 Ensure 'Excel 95 workbooks' is set to 'Enabled: Open/Save Blocked, Use Open Policy' (Automated)
    #   Benchmark: and has the recommended value of 2 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.2.4.7.2.2.10'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\excel\security\fileblock'; Name = 'xl95workbooks'; Type = 'DWord'; Value = 2 }
    # 2.2.4.7.2.2.11 Ensure 'Excel 95-97 workbooks and templates' is set to 'Enabled: Open/Save Blocked, Use Open Policy' (Automated)
    #   Benchmark: with a value of 2 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.2.4.7.2.2.11'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\excel\security\fileblock'; Name = 'xl9597workbooksandtemplates'; Type = 'DWord'; Value = 2 }
    # 2.2.4.7.2.2.12 Ensure 'Excel 97-2003 workbooks and templates' is set to 'Enabled: Open/Save Blocked, Use Open Policy' (Automated)
    #   Benchmark: with a value of 2 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.2.4.7.2.2.12'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\excel\security\fileblock'; Name = 'xl97workbooksandtemplates'; Type = 'DWord'; Value = 2 }
    # 2.2.4.7.2.2.13 Ensure 'Set default file block behavior' is set to 'Enabled: Blocked files are not opened' (Automated)
    #   Benchmark: with a value of 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.2.4.7.2.2.13'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\excel\security\fileblock'; Name = 'openinprotectedview'; Type = 'DWord'; Value = 0 }
    # 2.2.4.7.2.2.14 Ensure 'Web pages and Excel 2003 XML spreadsheets' is set to 'Enabled: Open/Save blocked, use open policy' (Automated)
    #   Benchmark: with a value of 2 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.2.4.7.2.2.14'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\excel\security\fileblock'; Name = 'htmlandxmlssfiles'; Type = 'DWord'; Value = 2 }
    # 2.2.4.7.2.3.1 Ensure 'Always open untrusted database files in Protected View' is set to 'Enabled' (Automated)
    #   Benchmark: with a value of 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.2.4.7.2.3.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\excel\security\protectedview'; Name = 'enabledatabasefileprotectedview'; Type = 'DWord'; Value = 1 }
    # 2.2.4.7.2.3.2 Ensure 'Do not open files from the internet zone in Protected View' is set to 'Disabled' (Automated)
    #   Benchmark: with a value of 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.2.4.7.2.3.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\excel\security\protectedview'; Name = 'disableinternetfilesinpv'; Type = 'DWord'; Value = 0 }
    # 2.2.4.7.2.3.3 Ensure 'Do not open files in unsafe locations in Protected View' is set to 'Disabled' (Automated)
    #   Benchmark: with a value of 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.2.4.7.2.3.3'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\excel\security\protectedview'; Name = 'disableunsafelocationsinpv'; Type = 'DWord'; Value = 0 }
    # 2.2.4.7.2.3.4 Ensure 'Set document behavior if file validation fails' is set to 'Enabled: Open in Protected View' (Automated)
    #   Benchmark: with a value of 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.2.4.7.2.3.4'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\excel\security\filevalidation'; Name = 'openinprotectedview'; Type = 'DWord'; Value = 1 }
    # 2.2.4.7.2.3.5 Ensure 'Set document behavior if file validation fails' is set to 'Unchecked: Do not allow edit' (Automated)
    #   Benchmark: with a value of 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.2.4.7.2.3.5'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\excel\security\filevalidation'; Name = 'disableeditfrompv'; Type = 'DWord'; Value = 1 }
    # 2.2.4.7.2.3.6 Ensure 'Turn off Protected View for attachments opened from Outlook' is set to 'Disabled' (Automated)
    #   Benchmark: with a value of 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.2.4.7.2.3.6'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\excel\security\protectedview'; Name = 'disableattachmentsinpv'; Type = 'DWord'; Value = 0 }
    # 2.2.4.7.2.4.1 Ensure 'Allow Trusted Locations on the network' is set to 'Disabled' (Automated)
    #   Benchmark: with a value of 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.2.4.7.2.4.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\excel\security\trusted locations'; Name = 'allownetworklocations'; Type = 'DWord'; Value = 0 }
    # 2.2.4.7.2.5 Ensure 'Block Excel XLL Add-ins that come from an untrusted source' is set to 'Enabled: Blocked' (Automated)
    #   Benchmark: with a value of 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.2.4.7.2.5'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\excel\security'; Name = 'blockxllfrominternet'; Type = 'DWord'; Value = 1 }
    # 2.2.4.7.2.6 Ensure 'Block macros from running in Office files from the internet' is set to 'Enabled' (Automated)
    #   Benchmark: with a value of 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.2.4.7.2.6'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\excel\security'; Name = 'blockcontentexecutionfrominternet'; Type = 'DWord'; Value = 1 }
    # 2.2.4.7.2.7 Ensure 'Disable Trust Bar Notification for unsigned application add-ins and block them' is set to 'Enabled' (Automated)
    #   Benchmark: with a value of 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.2.4.7.2.7'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\excel\security'; Name = 'notbpromptunsignedaddin'; Type = 'DWord'; Value = 1 }
    # 2.2.4.7.2.8 Ensure 'Macro Notification Settings' is set to 'Enabled: Disable VBA macros except digitally signed macros' (Automated)
    #   Benchmark: with a value of 3 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.2.4.7.2.8'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\excel\security'; Name = 'vbawarnings'; Type = 'DWord'; Value = 3 }
    # 2.2.4.7.2.9 Ensure 'Macro Notification Settings' is set to 'Require macros to be signed by a trusted publisher' (Automated)
    #   Benchmark: with a value of 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.2.4.7.2.9'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\excel\security'; Name = 'vbadigsigtrustedpublishers'; Type = 'DWord'; Value = 1 }
    # 2.2.4.7.2.10 Ensure 'Prevent Excel from running XLM macros' is set to 'Enabled' (Automated)
    #   Benchmark: with a value of 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.2.4.7.2.10'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\excel\security'; Name = 'xl4macrooff'; Type = 'DWord'; Value = 1 }
    # 2.2.4.7.2.11 Ensure 'Require that application add-ins are signed by Trusted Publisher' is set to 'Enabled' (Automated)
    #   Benchmark: with a value of 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.2.4.7.2.11'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\excel\security'; Name = 'requireaddinsig'; Type = 'DWord'; Value = 1 }
    # 2.2.4.7.2.12 Ensure 'Store macro in Personal Macro Workbook by default' is set to 'Enabled' (Automated)
    #   Benchmark: with a value of 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.2.4.7.2.12'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\excel\options\binaryoptions'; Name = 'fglobalsheet_37_1'; Type = 'DWord'; Value = 1 }
    # 2.2.4.7.2.13 Ensure 'Trust access to Visual Basic Project' is set to 'Disabled' (Automated)
    #   Benchmark: with a value of 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.2.4.7.2.13'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\excel\security'; Name = 'accessvbom'; Type = 'DWord'; Value = 0 }
    # 2.2.4.7.3 Ensure 'Force file extension to match file type' is set to 'Enabled: Always match file type' (Automated)
    #   Benchmark: with a value of 2 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.2.4.7.3'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\excel\security'; Name = 'extensionhardening'; Type = 'DWord'; Value = 2 }
    # 2.2.4.7.4 Ensure 'Scan encrypted macros in Excel Open XML workbooks' is set to 'Enabled: Scan encrypted macros (default)' (Automated)
    #   Benchmark: with a value of 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.2.4.7.4'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\excel\security'; Name = 'excelbypassencryptedmacroscan'; Type = 'DWord'; Value = 0 }
    # 2.2.4.7.5 Ensure 'Turn off file validation' is set to 'Disabled' (Automated)
    #   Benchmark: with a value of 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.2.4.7.5'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\excel\security\filevalidation'; Name = 'enableonload'; Type = 'DWord'; Value = 1 }
    # 2.2.4.7.6 Ensure 'WEBSERVICE Function Notification Settings' is set to 'Enabled: Disable all without notification' or 'Enabled: Disable all with notification' (Automated)
    #   Benchmark: with a value of 1 or 2 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.2.4.7.6'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\excel\security'; Name = 'webservicefunctionwarnings'; Type = 'DWord'; Value = 1; Allow = @(1, 2) }
    # 2.3.8.1 Ensure 'Document Information Panel Beaconing UI' is set to 'Enabled: Always show UI' (Automated)
    #   Benchmark: with a value of 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.3.8.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\common\documentinformationpanel'; Name = 'msoridcuxdocspropertypanelbeaconing'; Type = 'DWord'; Value = 1 }
    # 2.3.18.1 Ensure 'Allow users with earlier versions of Office to read with browsers...' is set to 'Disabled' (Automated)
    #   Benchmark: with a value of 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.3.18.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\common\drm'; Name = 'includehtml'; Type = 'DWord'; Value = 0 }
    # 2.3.18.2 Ensure 'Always expand groups in Office when restricting permission for documents' is set to 'Enabled' (Automated)
    #   Benchmark: with a value of 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.3.18.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\common\drm\autoexpanddls'; Name = 'autoexpanddlsenable'; Type = 'DWord'; Value = 1 }
    # 2.3.18.3 Ensure 'Always require users to connect to verify permission' is set to 'Enabled' (Automated)
    #   Benchmark: with a value of 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.3.18.3'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\common\drm'; Name = 'requireconnection'; Type = 'DWord'; Value = 1 }
    # 2.3.18.4 Ensure 'Never allow users to specify groups when restricting permission for documents' is set to 'Enabled' (Automated)
    #   Benchmark: with a value of 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.3.18.4'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\common\drm'; Name = 'neverallowdls'; Type = 'DWord'; Value = 1 }
    # 2.3.22.2 Ensure 'Block signing into Office' is set to 'Enabled: Org ID only' (Automated)
    #   Benchmark: with a value of 2 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.3.22.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\common\signin'; Name = 'signinoptions'; Type = 'DWord'; Value = 2 }
    # 2.3.22.3 Ensure 'Control Blogging' is set to 'Enabled: All Blogging Disabled' (Automated)
    #   Benchmark: with a value of 2 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.3.22.3'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\common\blog'; Name = 'disableblog'; Type = 'DWord'; Value = 2 }
    # 2.3.23.1 Ensure 'Block opening of pre-release versions of file formats new to Excel 2016 through the Compatibility Pack for Office 2016 and Excel 2016 Converter' is set to 'Enabled' (Automated)
    #   Benchmark: with a value of 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.3.23.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\excel\security\fileblock'; Name = 'excel12betafilesfromconverters'; Type = 'DWord'; Value = 1 }
    # 2.3.23.2 Ensure 'Block opening of pre-release versions of file formats new to PowerPoint 2016 through the Compatibility Pack for Office 2016 and PowerPoint 2016 Converter' is set to 'Enabled' (Automated)
    #   Benchmark: with a value of 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.3.23.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\powerpoint\security\fileblock'; Name = 'powerpoint12betafilesfromconverters'; Type = 'DWord'; Value = 1 }
    # 2.3.25.1.1 Ensure 'Allow users to submit feedback to Microsoft' is set to 'Disabled' (Automated)
    #   Benchmark: with a value of 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.3.25.1.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\common\feedback'; Name = 'enabled'; Type = 'DWord'; Value = 0 }
    # 2.3.25.1.2 Ensure 'Automatically receive small updates to improve reliability' is set to 'Disabled' (Automated)
    #   Benchmark: with a value of 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.3.25.1.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\common'; Name = 'updatereliabilitydata'; Type = 'DWord'; Value = 0 }
    # 2.3.25.1.3 Ensure 'Disable Opt-in Wizard on first run' is set to 'Enabled' (Automated)
    #   Benchmark: with a value of 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.3.25.1.3'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\common\general'; Name = 'shownfirstrunoptin'; Type = 'DWord'; Value = 1 }
    # 2.3.25.1.4 Ensure 'Enable Customer Experience Improvement Program' is set to 'Disabled' (Automated)
    #   Benchmark: with a value of 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.3.25.1.4'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\common'; Name = 'qmenable'; Type = 'DWord'; Value = 0 }
    # 2.3.25.1.5 Ensure 'Send personal information' is set to 'Disabled' (Automated)
    #   Benchmark: with a value of 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.3.25.1.5'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\common'; Name = 'sendcustomerdata'; Type = 'DWord'; Value = 0 }
    # 2.3.27.4 Ensure 'ActiveX Control Initialization' is set to 'Enabled: 6' (Automated)
    #   Benchmark: with a value of 6 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.3.27.4'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\common\security'; Name = 'uficontrols'; Type = 'DWord'; Value = 6 }
    # 2.3.27.5 Ensure 'Allow Basic Authentication prompts from network proxies' is set to 'Disabled' (Automated)
    #   Benchmark: with a value of 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.3.27.5'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\common\identity'; Name = 'basicauthproxybehavior'; Type = 'DWord'; Value = 0 }
    # 2.3.27.6 Ensure 'Allow VBA to load typelib references by path from untrusted intranet locations' is set to 'Disabled' (Automated)
    #   Benchmark: with a value of 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.3.27.6'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\vba\security'; Name = 'allowvbaintranetreferences'; Type = 'DWord'; Value = 0 }
    # 2.3.27.7 Ensure 'Automation Security' is set to 'Enabled: Disable Macros by default' (Automated)
    #   Benchmark: with a value of 3 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.3.27.7'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\common\security'; Name = 'automationsecurity'; Type = 'DWord'; Value = 3 }
    # 2.3.27.8 Ensure 'Control how Office handles form-based sign-in prompts' is set to 'Enabled: Block all prompts' (Automated)
    #   Benchmark: with a value of 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.3.27.8'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\common'; Name = 'fbabehavior'; Type = 'DWord'; Value = 1 }
    # 2.3.27.9 Ensure 'Disable additional security checks on VBA library references that may refer to unsafe locations on the local machine' is set to 'Disabled' (Automated)
    #   Benchmark: with a value of 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.3.27.9'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\vba\security'; Name = 'disablestrictvbarefssecurity'; Type = 'DWord'; Value = 0 }
    # 2.3.27.10 Ensure 'Disable all Trust Bar notifications for security issues' is set to 'Disabled' (Automated)
    #   Benchmark: with a value of 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.3.27.10'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\common\trustcenter'; Name = 'trustbar'; Type = 'DWord'; Value = 0 }
    # 2.3.27.11 Ensure 'Disable password to open UI' is set to 'Disabled' (Automated)
    #   Benchmark: with a value of 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.3.27.11'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\common\security'; Name = 'disablepasswordui'; Type = 'DWord'; Value = 0 }
    # 2.3.27.12 Ensure 'Encryption mode for Information Rights Management (IRM)' is set to 'Enabled: Cipher Block Chaining (CBC)' (Automated)
    #   Benchmark: with a value of 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.3.27.12'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\common\drm'; Name = 'compatibleencryption'; Type = 'DWord'; Value = 1 }
    # 2.3.27.16 Ensure 'Macro Runtime Scan Scope' is set to 'Enabled: Enable for all documents' (Automated)
    #   Benchmark: with a value of 2 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.3.27.16'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\common\security'; Name = 'macroruntimescanscope'; Type = 'DWord'; Value = 2 }
    # 2.3.27.17 Ensure 'Protect document metadata for password protected files' is set to 'Enabled' (Automated)
    #   Benchmark: with a value of 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.3.27.17'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\common\security'; Name = 'openxmlencryptproperty'; Type = 'DWord'; Value = 1 }
    # 2.3.27.18 Ensure 'Protect document metadata for rights managed Office Open XML Files' is set to 'Enabled' (Automated)
    #   Benchmark: with a value of 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.3.27.18'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\common\security'; Name = 'drmencryptproperty'; Type = 'DWord'; Value = 1 }
    # 2.3.27.19 Ensure 'Suppress hyperlink warnings' is set to 'Disabled' (Automated)
    #   Benchmark: with a value of 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.3.27.19'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\common\security'; Name = 'disablehyperlinkwarning'; Type = 'DWord'; Value = 0 }
    # 2.3.27.20 Ensure 'Disable All ActiveX' is set to 'Enabled' (Automated)
    #   Benchmark: with a value of 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.3.27.20'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\common\security'; Name = 'disableallactivex'; Type = 'DWord'; Value = 1 }
    # 2.3.28.2 Ensure 'Disable the Office client from polling the SharePoint Server for published links' is set to 'Enabled' (Automated)
    #   Benchmark: with a value of 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.3.28.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\common\portal'; Name = 'linkpublishingdisabled'; Type = 'DWord'; Value = 1 }
    # 2.3.29.1.1 Ensure 'Disable Internet Fax feature' is set to 'Enabled' (Automated)
    #   Benchmark: with a value of 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.3.29.1.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\common\services\fax'; Name = 'nofax'; Type = 'DWord'; Value = 1 }
    # 2.3.31.1 Ensure 'Legacy format signatures' is set to 'Disabled' (Automated)
    #   Benchmark: with a value of 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.3.31.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\common\signatures'; Name = 'enablecreationofweakxpsignatures'; Type = 'DWord'; Value = 0 }
    # 2.3.31.2 Ensure 'Suppress external signature services menu item' is set to 'Enabled' (Automated)
    #   Benchmark: with a value of 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.3.31.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\common\signatures'; Name = 'suppressextsigningsvcs'; Type = 'DWord'; Value = 1 }
    # 2.3.32.1 Ensure 'Disable Smart Document's use of manifests' is set to 'Enabled' (Automated)
    #   Benchmark: with a value of 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.3.32.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\common\smart tag'; Name = 'neverloadmanifests'; Type = 'DWord'; Value = 1 }
    # 2.3.37.3.1 Ensure 'Open Office documents as read/write while browsing' is set to 'Disabled' (Automated)
    #   Benchmark: with a value of 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.3.37.3.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\common\internet'; Name = 'opendocumentsreadwritewhilebrowsing'; Type = 'DWord'; Value = 0 }
    # 2.5.1.2.1 Ensure 'Authentication with Exchange server' is set to 'Enabled: Kerberos Password Authentication' (Automated)
    #   Benchmark: with a value of 16 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.5.1.2.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\outlook\security'; Name = 'authenticationservice'; Type = 'DWord'; Value = 16 }
    # 2.5.1.2.2 Ensure 'Do not allow users to change permissions on folders' is set to 'Enabled' (Automated)
    #   Benchmark: with a value of 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.5.1.2.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\outlook\options\folders'; Name = 'disableeditpermissions'; Type = 'DWord'; Value = 1 }
    # 2.5.1.2.3 Ensure 'Enable RPC encryption' is set to 'Enabled' (Automated)
    #   Benchmark: with a value of 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.5.1.2.3'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\outlook\rpc'; Name = 'enablerpcencryption'; Type = 'DWord'; Value = 1 }
    # 2.5.1.5.1 Ensure 'Automatically download attachments' is set to 'Disabled' (Automated)
    #   Benchmark: with a value of 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.5.1.5.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\outlook\options\webcal'; Name = 'enableattachments'; Type = 'DWord'; Value = 0 }
    # 2.5.1.5.2 Ensure 'Do not include Internet Calendar integration in Outlook' is set to 'Enabled' (Automated)
    #   Benchmark: with a value of 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.5.1.5.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\outlook\options\webcal'; Name = 'disable'; Type = 'DWord'; Value = 1 }
    # 2.5.1.6.1 Ensure 'Download full text of articles as HTML attachments' is set to 'Disabled' (Automated)
    #   Benchmark: with a value of 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.5.1.6.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\outlook\options\rss'; Name = 'enablefulltexthtml'; Type = 'DWord'; Value = 0 }
    # 2.5.1.6.2 Ensure 'Synchronize Outlook RSS Feeds with Common Feed List' is set to 'Disabled' (Automated)
    #   Benchmark: with a value of 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.5.1.6.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\outlook\options\rss'; Name = 'synctosyscfl'; Type = 'DWord'; Value = 0 }
    # 2.5.1.6.3 Ensure 'Turn off RSS feature' is set to 'Enabled' (Automated)
    #   Benchmark: with a value of 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.5.1.6.3'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Office\16.0\Outlook\options\rss'; Name = 'disable'; Type = 'DWord'; Value = 1 }
    # 2.5.4.1 Ensure 'Do not allow Home Page URL to be set in folder Properties' is set to 'Enabled' (Automated)
    #   Benchmark: with a value of 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.5.4.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\outlook\webview'; Name = 'disable'; Type = 'DWord'; Value = 1 }
    # 2.5.7.1 Ensure 'Disable user entries to server list' is set to 'Enabled: Publish default, disallow others' (Automated)
    #   Benchmark: with a value of 2 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.5.7.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\meetings\profile'; Name = 'serverui'; Type = 'DWord'; Value = 2 }
    # 2.5.9.2.1 Ensure 'PST Null Data on Delete' is set to 'Enabled' (Automated)
    #   Benchmark: with a value of 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.5.9.2.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Office\16.0\Outlook\PST'; Name = 'pstnullfreeondelete'; Type = 'DWord'; Value = 1 }
    # 2.5.10.6.1.2 Ensure 'Do not allow folders in non-default stores to be set as folder home pages' is set to 'Enabled' (Automated)
    #   Benchmark: with a value of 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.5.10.6.1.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\outlook\security'; Name = 'nondefaultstorescript'; Type = 'DWord'; Value = 0 }
    # 2.5.10.6.1.3 Ensure 'Do not allow Outlook object model scripts to run for public folders' is set to 'Enabled' (Automated)
    #   Benchmark: with a value of 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.5.10.6.1.3'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\outlook\security'; Name = 'publicfolderscript'; Type = 'DWord'; Value = 0 }
    # 2.5.10.6.1.4 Ensure 'Do not allow Outlook object model scripts to run for shared folders' is set to 'Enabled' (Automated)
    #   Benchmark: with a value 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.5.10.6.1.4'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\outlook\security'; Name = 'sharedfolderscript'; Type = 'DWord'; Value = 0 }
    # 2.5.10.6.1.5 Ensure 'Use Unicode format when dragging e-mail message to file system' is set to 'Disabled' (Automated)
    #   Benchmark: with a value of 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.5.10.6.1.5'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\outlook\options\general'; Name = 'msgformat'; Type = 'DWord'; Value = 0 }
    # 2.5.10.8.1.2.1 Ensure 'Access to published calendars' is set to 'Enabled' (Automated)
    #   Benchmark: with a value of 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.5.10.8.1.2.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\outlook\options\pubcal'; Name = 'restrictedaccessonly'; Type = 'DWord'; Value = 1 }
    # 2.5.10.8.1.2.2 Ensure 'Prevent publishing to a DAV server' is set to 'Enabled' (Automated)
    #   Benchmark: with a value of 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.5.10.8.1.2.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\outlook\options\pubcal'; Name = 'disabledav'; Type = 'DWord'; Value = 1 }
    # 2.5.10.8.1.2.3 Ensure 'Prevent publishing to Office.com' is set to 'Enabled' (Automated)
    #   Benchmark: with a value of 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.5.10.8.1.2.3'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\outlook\options\pubcal'; Name = 'disableofficeonline'; Type = 'DWord'; Value = 1 }
    # 2.5.10.8.1.2.4 Ensure 'Restrict level of calendar details users can publish' is set to 'Enabled: Disables Full details and Limited details' (Automated)
    #   Benchmark: with a value of 16384 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.5.10.8.1.2.4'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Office\16.0\Outlook\options\pubcal'; Name = 'publishcalendardetailspolicy'; Type = 'DWord'; Value = 16384 }
    # 2.5.10.8.1.2.5 Ensure 'Restrict upload method' is set to 'Enabled' (Automated)
    #   Benchmark: with a value of 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.5.10.8.1.2.5'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\outlook\options\pubcal'; Name = 'singleuploadonly'; Type = 'DWord'; Value = 1 }
    # 2.5.10.8.4.1 Ensure 'Add e-mail recipients to users' Safe Senders Lists' is set to 'Disabled' (Automated)
    #   Benchmark: with a value of 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.5.10.8.4.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\outlook\options\mail'; Name = 'junkmailtrustoutgoingrecipients'; Type = 'DWord'; Value = 0 }
    # 2.5.10.8.4.2 Ensure 'Hide Junk Mail UI' is set to 'Disabled' (Automated)
    #   Benchmark: with a value of 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.5.10.8.4.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\outlook'; Name = 'disableantispam'; Type = 'DWord'; Value = 0 }
    # 2.5.10.8.4.3 Ensure 'Junk E-mail protection level' is set to 'Enabled: High' (Automated)
    #   Benchmark: with a value of 3 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.5.10.8.4.3'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\outlook\options\mail'; Name = 'junkmailprotection'; Type = 'DWord'; Value = 3 }
    # 2.5.10.8.4.4 Ensure 'Trust e-mail from contacts' is set to 'Disabled' (Automated)
    #   Benchmark: with a value of 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.5.10.8.4.4'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\outlook\options\mail'; Name = 'junkmailtrustcontacts'; Type = 'DWord'; Value = 0 }
    # 2.5.11.1 Ensure 'Turn off Outlook Social Connector' is set to 'Enabled' (Automated)
    #   Benchmark: with a value of 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.5.11.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\outlook\socialconnector'; Name = 'runosc'; Type = 'DWord'; Value = 0 }
    # 2.5.14.1.1 Ensure 'Automatically download content for e-mail from people in Safe Senders and Safe Recipients Lists' is set to 'Disabled' (Automated)
    #   Benchmark: with a value of 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.5.14.1.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\outlook\options\mail'; Name = 'unblockspecificsenders'; Type = 'DWord'; Value = 0 }
    # 2.5.14.1.2 Ensure 'Block Trusted Zones' is set to 'Enabled' (Automated)
    #   Benchmark: with a value of 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.5.14.1.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\outlook\options\mail'; Name = 'trustedzone'; Type = 'DWord'; Value = 0 }
    # 2.5.14.1.3 Ensure 'Display pictures and external content in HTML e-mail' is set to 'Enabled' (Automated)
    #   Benchmark: with a value of 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.5.14.1.3'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\outlook\options\mail'; Name = 'blockextcontent'; Type = 'DWord'; Value = 1 }
    # 2.5.14.1.4 Ensure 'Do not permit download of content from safe zones' is set to 'Disabled' (Automated)
    #   Benchmark: with a value of 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.5.14.1.4'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\outlook\options\mail'; Name = 'unblocksafezone'; Type = 'DWord'; Value = 1 }
    # 2.5.14.1.5 Ensure 'Include Internet in Safe Zones for Automatic Picture Download' is set to 'Disabled' (Automated)
    #   Benchmark: with a value of 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.5.14.1.5'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\outlook\options\mail'; Name = 'internet'; Type = 'DWord'; Value = 0 }
    # 2.5.14.2.1.2 Ensure 'Missing CRLs' is set to 'Enabled: Error' (Automated)
    #   Benchmark: with a value of 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.5.14.2.1.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\outlook\security'; Name = 'sigstatusnocrl'; Type = 'DWord'; Value = 1 }
    # 2.5.14.2.1.3 Ensure 'Missing Root Certificates' is set to 'Enabled: Error' (Automated)
    #   Benchmark: with a value of 2 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.5.14.2.1.3'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\outlook\security'; Name = 'sigstatusnotrustdecision'; Type = 'DWord'; Value = 2 }
    # 2.5.14.2.1.4 Ensure 'Promote Level 2 errors as errors, not warnings' is set to 'Disabled' (Automated)
    #   Benchmark: with a value of 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.5.14.2.1.4'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\outlook\security'; Name = 'promoteerrorsaswarnings'; Type = 'DWord'; Value = 0 }
    # 2.5.14.2.1.5 Ensure 'Retrieving CRLs (Certificate Revocation Lists)' is set to 'Enabled: When online always retrieve the CRL' (Automated)
    #   Benchmark: with a value of 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.5.14.2.1.5'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\outlook\security'; Name = 'usecrlchasing'; Type = 'DWord'; Value = 1 }
    # 2.5.14.2.2 Ensure 'Do not display 'Publish to GAL' button' is set to 'Enabled' (Automated)
    #   Benchmark: with a value of 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.5.14.2.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\outlook\security'; Name = 'publishtogaldisabled'; Type = 'DWord'; Value = 1 }
    # 2.5.14.2.3 Ensure 'Do not provide Continue option on Encryption warning dialog boxes' is set to 'Enabled' (Automated)
    #   Benchmark: with a value of 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.5.14.2.3'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\outlook\security'; Name = 'disablecontinueencryption'; Type = 'DWord'; Value = 1 }
    # 2.5.14.2.4 Ensure 'Message Formats' is set to 'Enabled: S/MIME' (Automated)
    #   Benchmark: with a value of 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.5.14.2.4'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\outlook\security'; Name = 'msgformats'; Type = 'DWord'; Value = 1 }
    # 2.5.14.2.5 Ensure 'Minimum encryption settings' is set to 'Enabled: 256' (Automated)
    #   Benchmark: with a value of 256 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.5.14.2.5'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\outlook\security'; Name = 'minenckey'; Type = 'DWord'; Value = 256 }
    # 2.5.14.2.6 Ensure 'S/MIME interoperability with external clients:' is set to 'Enabled: Handle internally' (Automated)
    #   Benchmark: with a value of 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.5.14.2.6'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\outlook\security'; Name = 'externalsmime'; Type = 'DWord'; Value = 0 }
    # 2.5.14.2.7 Ensure 'Signature Warning' is set to 'Enabled: Always warn about invalid signatures' (Automated)
    #   Benchmark: and has the value of 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.5.14.2.7'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\outlook\security'; Name = 'warnaboutinvalid'; Type = 'DWord'; Value = 1 }
    # 2.5.14.3.1.1 Ensure 'Allow users to demote attachments to Level 2' is set to 'Disabled' (Automated)
    #   Benchmark: with a value of 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.5.14.3.1.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\outlook\security'; Name = 'allowuserstolowerattachments'; Type = 'DWord'; Value = 0 }
    # 2.5.14.3.1.2 Ensure 'Display Level 1 attachments' is set to 'Disabled' (Automated)
    #   Benchmark: with a value of 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.5.14.3.1.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\outlook\security'; Name = 'showlevel1attach'; Type = 'DWord'; Value = 0 }
    # 2.5.14.3.1.3 Ensure 'Do not prompt about Level 1 attachments when closing an item' is set to 'Disabled' (Automated)
    #   Benchmark: with a value of 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.5.14.3.1.3'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\outlook\security'; Name = 'dontpromptlevel1attachclose'; Type = 'DWord'; Value = 0 }
    # 2.5.14.3.1.4 Ensure 'Do not prompt about Level 1 attachments when sending an item' is set to 'Disabled' (Automated)
    #   Benchmark: with a value of 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.5.14.3.1.4'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\outlook\security'; Name = 'dontpromptlevel1attachsend'; Type = 'DWord'; Value = 0 }
    # 2.5.14.3.2.1 Ensure 'Allow scripts in one-off Outlook forms' is set to 'Disabled' (Automated)
    #   Benchmark: with a value of 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.5.14.3.2.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\outlook\security'; Name = 'enableoneoffformscripts'; Type = 'DWord'; Value = 0 }
    # 2.5.14.3.2.2 Ensure 'Set Outlook object model custom actions execution prompt' is set to 'Enabled: Automatically Deny' (Automated)
    #   Benchmark: with a value of 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.5.14.3.2.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\outlook\security'; Name = 'promptoomcustomaction'; Type = 'DWord'; Value = 0 }
    # 2.5.14.3.3.2 Ensure 'Configure Outlook object model prompt when accessing an address book' is set to 'Enabled: Automatically Deny' (Automated)
    #   Benchmark: with a value of 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.5.14.3.3.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\outlook\security'; Name = 'promptoomaddressbookaccess'; Type = 'DWord'; Value = 0 }
    # 2.5.14.3.3.3 Ensure 'Configure Outlook object model prompt When accessing the Formula property of a UserProperty object' is set to 'Enabled: Automatically Deny' (Automated)
    #   Benchmark: with a value of 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.5.14.3.3.3'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\outlook\security'; Name = 'promptoomformulaaccess'; Type = 'DWord'; Value = 0 }
    # 2.5.14.3.3.4 Ensure 'Configure Outlook object model prompt when executing Save As' is set to 'Enabled: Automatically Deny' (Automated)
    #   Benchmark: with a value of 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.5.14.3.3.4'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\outlook\security'; Name = 'promptoomsaveas'; Type = 'DWord'; Value = 0 }
    # 2.5.14.3.3.5 Ensure 'Configure Outlook object model prompt when reading address information' is set to 'Enabled: Automatically Deny' (Automated)
    #   Benchmark: with a value of 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.5.14.3.3.5'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\outlook\security'; Name = 'promptoomaddressinformationaccess'; Type = 'DWord'; Value = 0 }
    # 2.5.14.3.3.6 Ensure 'Configure Outlook object model prompt when responding to meeting and task requests' is set to 'Enabled: Automatically Deny' (Automated)
    #   Benchmark: with a value of 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.5.14.3.3.6'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\outlook\security'; Name = 'promptoommeetingtaskrequestresponse'; Type = 'DWord'; Value = 0 }
    # 2.5.14.3.3.7 Ensure 'Configure Outlook object model prompt when sending mail' is set to 'Enabled: Automatically Deny' (Automated)
    #   Benchmark: with a value of 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.5.14.3.3.7'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\outlook\security'; Name = 'promptoomsend'; Type = 'DWord'; Value = 0 }
    # 2.5.14.3.4 Ensure 'Outlook Security Mode' is set to 'Enabled: Use Outlook Security Group Policy' (Automated)
    #   Benchmark: with a value of 3 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.5.14.3.4'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\outlook\security'; Name = 'adminsecuritymode'; Type = 'DWord'; Value = 3 }
    # 2.5.14.4.1 Ensure 'Allow hyperlinks in suspected phishing e-mail messages' is set to 'Disabled' (Automated)
    #   Benchmark: with a value of 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.5.14.4.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\outlook\options\mail'; Name = 'junkmailenablelinks'; Type = 'DWord'; Value = 0 }
    # 2.5.14.4.2 Ensure 'Security setting for macros' is set to 'Enabled: Warn for signed, disable unsigned' (Automated)
    #   Benchmark: with a value of 3 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.5.14.4.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\outlook\security'; Name = 'level'; Type = 'DWord'; Value = 3 }
    # 2.5.14.5 Ensure 'Allow Active X One Off Forms' is set to 'Enabled: Load only Outlook Controls' (Automated)
    #   Benchmark: with a value of 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.5.14.5'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\outlook\security'; Name = 'allowactivexoneoffforms'; Type = 'DWord'; Value = 0 }
    # 2.5.14.6 Ensure 'Disable 'Remember password' for Internet e-mail accounts' is set to 'Enabled' (Automated)
    #   Benchmark: with a value of 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.5.14.6'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\outlook\security'; Name = 'enablerememberpwd'; Type = 'DWord'; Value = 0 }
    # 2.5.14.7 Ensure 'Do not automatically sign replies' is set to 'Disabled' (Automated)
    #   Benchmark: with a value of 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.5.14.7'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\outlook\security'; Name = 'nosignonreply'; Type = 'DWord'; Value = 0 }
    # 2.5.14.8 Ensure 'Prevent users from customizing attachment security settings' is set to 'Enabled' (Automated)
    #   Benchmark: with a value of 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.5.14.8'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\outlook'; Name = 'disallowattachmentcustomization'; Type = 'DWord'; Value = 1 }
    # 2.5.14.9 Ensure 'Prompt user to choose security settings if default settings fail' is set to 'Disabled' (Automated)
    #   Benchmark: with a value of 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.5.14.9'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\outlook\security'; Name = 'forcedefaultprofile'; Type = 'DWord'; Value = 0 }
    # 2.6.6.5.1 Ensure 'Default file format' is set to 'Enabled: PowerPoint Presentation (*pptx)' (Automated)
    #   Benchmark: with a value of 27 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.6.6.5.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\powerpoint\options'; Name = 'defaultformat'; Type = 'DWord'; Value = 27 }
    # 2.6.6.6.2.1.1 Ensure 'PowerPoint 97-2003 presentations, shows, templates and add-in files' is set to 'Enabled: Open/Save blocked, use open policy' (Automated)
    #   Benchmark: with a value of 2 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.6.6.6.2.1.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\powerpoint\security\fileblock'; Name = 'binaryfiles'; Type = 'DWord'; Value = 2 }
    # 2.6.6.6.2.1.2 Ensure 'Set default file block behavior' is set to 'Enabled: Blocked files are not opened' (Automated)
    #   Benchmark: with a value of 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.6.6.6.2.1.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Office\16.0\powerpoint\security\fileblock'; Name = 'openinprotectedview'; Type = 'DWord'; Value = 0 }
    # 2.6.6.6.2.2.1 Ensure 'Do not open files from the internet zone in Protected View' is set to 'Disabled' (Automated)
    #   Benchmark: with a value of 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.6.6.6.2.2.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\powerpoint\security\protectedview'; Name = 'disableinternetfilesinpv'; Type = 'DWord'; Value = 0 }
    # 2.6.6.6.2.2.2 Ensure 'Do not open files in unsafe locations in Protected View' is set to 'Disabled' (Automated)
    #   Benchmark: with a value of 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.6.6.6.2.2.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\powerpoint\security\protectedview'; Name = 'disableunsafelocationsinpv'; Type = 'DWord'; Value = 0 }
    # 2.6.6.6.2.2.3 Ensure 'Set document behavior if file validation fails' is set to 'Enabled: Open in Protected View' (Automated)
    #   Benchmark: with a value of 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.6.6.6.2.2.3'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\powerpoint\security\filevalidation'; Name = 'openinprotectedview'; Type = 'DWord'; Value = 1 }
    # 2.6.6.6.2.2.4 Ensure 'Set document behavior if file validation fails' is set to 'Unchecked: Do not allow edit' (Automated)
    #   Benchmark: with a value of 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.6.6.6.2.2.4'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\powerpoint\security\filevalidation'; Name = 'disableeditfrompv'; Type = 'DWord'; Value = 1 }
    # 2.6.6.6.2.2.5 Ensure 'Turn off Protected View for attachments opened from Outlook' is set to 'Disabled' (Automated)
    #   Benchmark: with a value of 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.6.6.6.2.2.5'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\powerpoint\security\protectedview'; Name = 'disableattachmentsinpv'; Type = 'DWord'; Value = 0 }
    # 2.6.6.6.2.3.1 Ensure 'Allow Trusted Locations on the network' is set to 'Disabled' (Automated)
    #   Benchmark: with a value of 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.6.6.6.2.3.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\powerpoint\security\trusted locations'; Name = 'allownetworklocations'; Type = 'DWord'; Value = 0 }
    # 2.6.6.6.2.4 Ensure 'Block macros from running in Office files from the internet' is set to 'Enabled' (Automated)
    #   Benchmark: with a value of 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.6.6.6.2.4'; Role = ''; Key = 'SOFTWARE\policies\microsoft\office\16.0\powerpoint\security'; Name = 'blockcontentexecutionfrominternet'; Type = 'DWord'; Value = 1 }
    # 2.6.6.6.2.5 Ensure 'Disable Trust Bar Notification for unsigned application add-ins and block them' is set to 'Enabled' (Automated)
    #   Benchmark: with a value of 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.6.6.6.2.5'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\powerpoint\security'; Name = 'notbpromptunsignedaddin'; Type = 'DWord'; Value = 1 }
    # 2.6.6.6.2.6 Ensure 'Require that application add-ins are signed by Trusted Publisher' is set to 'Enabled' (Automated)
    #   Benchmark: with a value of 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.6.6.6.2.6'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\powerpoint\security'; Name = 'requireaddinsig'; Type = 'DWord'; Value = 1 }
    # 2.6.6.6.2.7 Ensure 'Trust access to Visual Basic Project' is set to 'Disabled' (Automated)
    #   Benchmark: with a value of 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.6.6.6.2.7'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\powerpoint\security'; Name = 'accessvbom'; Type = 'DWord'; Value = 0 }
    # 2.6.6.6.2.8 Ensure 'VBA Macro Notification Settings' is set to 'Enabled: Disable all except digitally signed macros' (Automated)
    #   Benchmark: with a value of 3 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.6.6.6.2.8'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\powerpoint\security'; Name = 'vbawarnings'; Type = 'DWord'; Value = 3 }
    # 2.6.6.6.2.9 Ensure 'VBA Macro Notification Settings' is set to 'Require macros to be signed by a trusted publisher' (Automated)
    #   Benchmark: with a value of 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.6.6.6.2.9'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\powerpoint\security'; Name = 'vbadigsigtrustedpublishers'; Type = 'DWord'; Value = 1 }
    # 2.6.6.6.3 Ensure 'Make hidden markup visible' is set to 'Enabled' (Automated)
    #   Benchmark: with a value of 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.6.6.6.3'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\powerpoint\options'; Name = 'markupopensave'; Type = 'DWord'; Value = 1 }
    # 2.6.6.6.4 Ensure 'Run Programs' is set to 'Enabled: disable (don't run any programs)' (Automated)
    #   Benchmark: with a value of 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.6.6.6.4'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\powerpoint\security'; Name = 'runprograms'; Type = 'DWord'; Value = 0 }
    # 2.6.6.6.5 Ensure 'Scan encrypted macros in PowerPoint Open XML presentations' is set to 'Enabled: Scan encrypted macros' (Automated)
    #   Benchmark: with a value of 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.6.6.6.5'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\powerpoint\security'; Name = 'powerpointbypassencryptedmacroscan'; Type = 'DWord'; Value = 0 }
    # 2.6.6.6.6 Ensure 'Turn off file validation' is set to 'Disabled' (Automated)
    #   Benchmark: with a value of 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.6.6.6.6'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\powerpoint\security\filevalidation'; Name = 'enableonload'; Type = 'DWord'; Value = 1 }
    # 2.6.6.6.7 Ensure 'Unblock automatic download of linked images' is set to 'Disabled' (Automated)
    #   Benchmark: with a value of 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.6.6.6.7'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\powerpoint\security'; Name = 'downloadimages'; Type = 'DWord'; Value = 0 }
    # 2.6.6.6.8 Ensure 'OLE Active Content' is set to 'Enabled: enable (prompt user before activating OLE Active Content)' (Automated)
    #   Benchmark: with a value of 1 or 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.6.6.6.8'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\powerpoint\security'; Name = 'enableoleactions'; Type = 'DWord'; Value = 1; Allow = @(0, 1) }
    # 2.8.4.1.1 Ensure 'Block macros from running in Office files from the internet' is set to 'Enabled' (Automated)
    #   Benchmark: with a value of 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.8.4.1.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\publisher\security'; Name = 'blockcontentexecutionfrominternet'; Type = 'DWord'; Value = 1 }
    # 2.8.4.1.2 Ensure 'Disable Trust Bar Notification for unsigned application add-ins and block them' is set to 'Enabled' (Automated)
    #   Benchmark: with a value of 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.8.4.1.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\publisher\security'; Name = 'notbpromptunsignedaddin'; Type = 'DWord'; Value = 1 }
    # 2.8.4.1.3 Ensure 'Require that application add-ins are signed by Trusted Publisher' is set to 'Enabled' (Automated)
    #   Benchmark: with a value of 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.8.4.1.3'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\publisher\security'; Name = 'requireaddinsig'; Type = 'DWord'; Value = 1 }
    # 2.8.4.1.4 Ensure 'VBA Macro Notification Settings' is set to 'Enabled: Disable all except digitally signed macros' (Automated)
    #   Benchmark: with a value of 3 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.8.4.1.4'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\publisher\security'; Name = 'vbawarnings'; Type = 'DWord'; Value = 3 }
    # 2.8.4.1.5 Ensure 'VBA Macro Notification Settings' is set to 'Require macros to be signed by a trusted publisher' (Automated)
    #   Benchmark: with a value of 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.8.4.1.5'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\publisher\security'; Name = 'vbadigsigtrustedpublishers'; Type = 'DWord'; Value = 1 }
    # 2.8.4.2 Ensure 'Publisher Automation Security Level' is set to 'Enabled: By UI (prompted)' (Automated)
    #   Benchmark: with a value of 2 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.8.4.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\common\security'; Name = 'automationsecuritypublisher'; Type = 'DWord'; Value = 2 }
    # 2.11.8.1.2 Ensure 'Update automatic links at Open' is set to 'Disabled' (Automated)
    #   Benchmark: with a value of 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.11.8.1.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\word\options'; Name = 'dontupdatelinks'; Type = 'DWord'; Value = 1 }
    # 2.11.8.3.1 Ensure 'Hidden text' is set to 'Enabled' (Automated)
    #   Benchmark: with a value of 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.11.8.3.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\word\options'; Name = 'showhiddentext'; Type = 'DWord'; Value = 1 }
    # 2.11.8.7.2.1.1 Ensure 'Set default file block behavior' is set to 'Enabled: Blocked files are not opened' (Automated)
    #   Benchmark: with a value of 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.11.8.7.2.1.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\word\security\fileblock'; Name = 'openinprotectedview'; Type = 'DWord'; Value = 0 }
    # 2.11.8.7.2.1.2 Ensure 'Word 2 and earlier binary documents and templates' is set to 'Enabled: Open/Save blocked, use open policy' (Automated)
    #   Benchmark: with a value of 2 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.11.8.7.2.1.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\word\security\fileblock'; Name = 'word2files'; Type = 'DWord'; Value = 2 }
    # 2.11.8.7.2.1.3 Ensure 'Word 2000 binary documents and templates' is set to 'Enabled: Open/Save blocked, use open policy' (Automated)
    #   Benchmark: with a value of 2 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.11.8.7.2.1.3'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\word\security\fileblock'; Name = 'word2000files'; Type = 'DWord'; Value = 2 }
    # 2.11.8.7.2.1.4 Ensure 'Word 2003 binary documents and templates' is set to 'Enabled: Open/Save blocked, use open policy' (Automated)
    #   Benchmark: with a value of 2 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.11.8.7.2.1.4'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\word\security\fileblock'; Name = 'word2003files'; Type = 'DWord'; Value = 2 }
    # 2.11.8.7.2.1.5 Ensure 'Word 2007 and later binary documents and templates' is set to 'Enabled: Open/Save blocked, use open policy' (Automated)
    #   Benchmark: with a value of 2 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.11.8.7.2.1.5'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\word\security\fileblock'; Name = 'word2007files'; Type = 'DWord'; Value = 2 }
    # 2.11.8.7.2.1.6 Ensure 'Word 6.0 binary documents and templates' is set to 'Enabled: Open/Save blocked, use open policy' (Automated)
    #   Benchmark: with a value of 2 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.11.8.7.2.1.6'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\word\security\fileblock'; Name = 'word60files'; Type = 'DWord'; Value = 2 }
    # 2.11.8.7.2.1.7 Ensure 'Word 95 binary documents and templates' is set to 'Enabled: Open/Save blocked, use open policy' (Automated)
    #   Benchmark: with a value of 2 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.11.8.7.2.1.7'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\word\security\fileblock'; Name = 'word95files'; Type = 'DWord'; Value = 2 }
    # 2.11.8.7.2.1.8 Ensure 'Word 97 binary documents and templates' is set to 'Enabled: Open/Save blocked, use open policy' (Automated)
    #   Benchmark: with a value of 2 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.11.8.7.2.1.8'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\word\security\fileblock'; Name = 'word97files'; Type = 'DWord'; Value = 2 }
    # 2.11.8.7.2.1.9 Ensure 'Word XP binary documents and templates' is set to 'Enabled: Open/Save blocked, use open policy' (Automated)
    #   Benchmark: with a value of 2 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.11.8.7.2.1.9'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\word\security\fileblock'; Name = 'wordxpfiles'; Type = 'DWord'; Value = 2 }
    # 2.11.8.7.2.2.1 Ensure 'Do not open files from the internet zone in Protected View' is set to 'Disabled' (Automated)
    #   Benchmark: with a value of 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.11.8.7.2.2.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\word\security\protectedview'; Name = 'disableinternetfilesinpv'; Type = 'DWord'; Value = 0 }
    # 2.11.8.7.2.2.2 Ensure 'Do not open files in unsafe locations in Protected View' is set to 'Disabled' (Automated)
    #   Benchmark: with a value of 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.11.8.7.2.2.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\word\security\protectedview'; Name = 'disableunsafelocationsinpv'; Type = 'DWord'; Value = 0 }
    # 2.11.8.7.2.2.3 Ensure 'Set document behavior if file validation fails' is set to 'Enabled: Open in Protected View' (Automated)
    #   Benchmark: with a value of 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.11.8.7.2.2.3'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\word\security\filevalidation'; Name = 'openinprotectedview'; Type = 'DWord'; Value = 1 }
    # 2.11.8.7.2.2.4 Ensure 'Set document behavior if file validation fails' is set to 'Unchecked: Do not allow edit' (Automated)
    #   Benchmark: with a value of 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.11.8.7.2.2.4'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\word\security\filevalidation'; Name = 'disableeditfrompv'; Type = 'DWord'; Value = 1 }
    # 2.11.8.7.2.2.5 Ensure 'Turn off Protected View for attachments opened from Outlook' is set to 'Disabled' (Automated)
    #   Benchmark: with a value of 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.11.8.7.2.2.5'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\word\security\protectedview'; Name = 'disableattachmentsinpv'; Type = 'DWord'; Value = 0 }
    # 2.11.8.7.2.3.1 Ensure 'Allow Trusted Locations on the network' is set to 'Disabled' (Automated)
    #   Benchmark: with a value of 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.11.8.7.2.3.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\word\security\trusted locations'; Name = 'allownetworklocations'; Type = 'DWord'; Value = 0 }
    # 2.11.8.7.2.4 Ensure 'Block macros from running in Office files from the internet' is set to 'Enabled' (Automated)
    #   Benchmark: with a value of 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.11.8.7.2.4'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\word\security'; Name = 'blockcontentexecutionfrominternet'; Type = 'DWord'; Value = 1 }
    # 2.11.8.7.2.5 Ensure 'Disable Trust Bar Notification for unsigned application add-ins and block them' is set to 'Enabled' (Automated)
    #   Benchmark: with a value of 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.11.8.7.2.5'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\word\security'; Name = 'notbpromptunsignedaddin'; Type = 'DWord'; Value = 1 }
    # 2.11.8.7.2.7 Ensure 'Require that application add-ins are signed by Trusted Publisher' is set to 'Enabled' (Automated)
    #   Benchmark: with a value of 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.11.8.7.2.7'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\word\security'; Name = 'requireaddinsig'; Type = 'DWord'; Value = 1 }
    # 2.11.8.7.2.8 Ensure 'Scan encrypted macros in Word Open XML Documents' is set to 'Enabled: Scan encrypted macros (default)' (Automated)
    #   Benchmark: with a value of 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.11.8.7.2.8'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\word\security'; Name = 'wordbypassencryptedmacroscan'; Type = 'DWord'; Value = 0 }
    # 2.11.8.7.2.9 Ensure 'Trust access to Visual Basic Project' is set to 'Disabled' (Automated)
    #   Benchmark: with a value of 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.11.8.7.2.9'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\word\security'; Name = 'accessvbom'; Type = 'DWord'; Value = 0 }
    # 2.11.8.7.2.10 Ensure 'VBA Macro Notification Settings' is set to 'Enabled: Disable all except digitally signed macros' (Automated)
    #   Benchmark: with a value of 3 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.11.8.7.2.10'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\word\security'; Name = 'vbawarnings'; Type = 'DWord'; Value = 3 }
    # 2.11.8.7.2.11 Ensure 'VBA Macro Notification Settings' is set to 'Require macros to be signed by a trusted publisher' (Automated)
    #   Benchmark: with a value of 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.11.8.7.2.11'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\word\security'; Name = 'vbadigsigtrustedpublishers'; Type = 'DWord'; Value = 1 }
    # 2.11.8.7.3 Ensure 'Make hidden markup visible' is set to 'Enabled' (Automated)
    #   Benchmark: with a value of 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.11.8.7.3'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\word\options'; Name = 'showmarkupopensave'; Type = 'DWord'; Value = 1 }
    # 2.11.8.7.4 Ensure 'Turn off file validation' is set to 'Disabled' (Automated)
    #   Benchmark: with a value of 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.11.8.7.4'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\word\security\filevalidation'; Name = 'enableonload'; Type = 'DWord'; Value = 1 }
)

# Password, lockout and user rights policies (secedit) and audit policies (auditpol)
$l1policy = @(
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
    Write-Progress -Activity 'CIS Microsoft Office Enterprise Benchmark v2.0.1 - Level 1' -Status ('Setting ' + $Done + ' of ' + $Total + ': ' + $Id) -PercentComplete ([Math]::Min(100, 100 * $Done / $Total))
}

$sids = @()
if ($l1hku.Count -gt 0) {
    $sids = @([Microsoft.Win32.Registry]::Users.GetSubKeyNames() | Where-Object { $_ -match '^S-1-(5-21|12-1)-[\d-]+$' })
}
$total = [Math]::Max(1, $l1hklm.Count + $sids.Count * $l1hku.Count + $l1policy.Count)
$done = 0

foreach ($rule in $l1hklm) {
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
    foreach ($rule in $l1hku) {
        $done++
        Show-Progress -Done $done -Total $total -Id $rule.Id
        if (-not (Test-Wanted $rule)) { continue }
        Set-RegistryValue -Root ('HKEY_USERS\' + $sid) -Key $rule.Key -Rule $rule
    }
}
Invoke-PolicyRules -Rules $l1policy -Done $done -Total $total
Write-Progress -Activity 'CIS Microsoft Office Enterprise Benchmark v2.0.1 - Level 1' -Completed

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
    Write-Host ('Level 1 finished: ' + $script:Applied + ' applied, ' + $script:Skipped + ' skipped, ' + $script:Review + ' left to review (-Only), ' + $script:Failed + ' failed. Restart the computer.')
}
