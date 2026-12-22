#Requires -Version 5.1
#Requires -RunAsAdministrator
<#
  CIS Microsoft Office 365 ProPlus STIG Benchmark v1.1.0 - STIG category II
  Applies the registry settings for this level. Made by cis_repo_builder.py.
  Preview without changing anything:   .\cat2_office_365_proplus_stig_v1.ps1 -WhatIf
  Audit only, change nothing:         .\cat2_office_365_proplus_stig_v1.ps1 -Audit
  Undo an earlier run:                .\cat2_office_365_proplus_stig_v1.ps1 -Undo .\cat2_office_365_proplus_stig_v1-backup-DATE.json
  Only some settings:                 .\cat2_office_365_proplus_stig_v1.ps1 -Only 1.67,1.68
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
    throw ('This script is for Microsoft Office 365 ProPlus STIG, but this computer runs ' + $caption + '. Use -Force to run it anyway.')
}

# Machine settings (HKLM)
$cat2hklm = @(
    # 1.67 O365-LY-000001 The SIP security mode in Lync must be enabled. (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.67'; Role = ''; Key = 'Software\Policies\Microsoft\office\16.0\lync'; Name = 'enablesiphighsecuritymode'; Type = 'DWord'; Value = 1 }
    # 1.68 O365-LY-000002 The HTTP fallback for SIP connection in Lync must be disabled. (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.68'; Role = ''; Key = 'Software\Policies\Microsoft\office\16.0\lync'; Name = 'disablehttpconnect'; Type = 'DWord'; Value = 1 }
)

# User settings (applied to every user profile that is loaded)
$cat2hku = @(
    # 1.1 O365-AC-000001 Macros must be blocked from running in Access files from the Internet. (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.1'; Role = ''; Key = 'Software\Policies\Microsoft\Office\16.0\access\security'; Name = 'blockcontentexecutionfrominternet'; Type = 'DWord'; Value = 1 }
    # 1.2 O365-AC-000002 Trust Bar Notifications for unsigned application add-ins in Access must be disabled and blocked. (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.2'; Role = ''; Key = 'Software\Policies\Microsoft\Office\16.0\access\security'; Name = 'NoTBPromptUnsignedAddin'; Type = 'DWord'; Value = 1 }
    # 1.3 O365-AC-000003 VBA macros not digitally signed must be blocked in Access. (Automated)
    #   Benchmark: REG_DWORD value of 3
    @{ Id = '1.3'; Role = ''; Key = 'software\policies\Microsoft\office\16.0\access\security'; Name = 'vbawarnings'; Type = 'DWord'; Value = 3 }
    # 1.4 O365-CO-000001 The Macro Runtime Scan Scope must be enabled for all documents. (Automated)
    #   Benchmark: REG_DWORD value of 2
    @{ Id = '1.4'; Role = ''; Key = 'software\policies\microsoft\office\16.0\common\security'; Name = 'macroruntimescanscope'; Type = 'DWord'; Value = 2 }
    # 1.8 O365-CO-000005 ActiveX Controls must be initialized in Safe Mode. (Automated)
    #   Benchmark: REG_DWORD value of 6
    @{ Id = '1.8'; Role = ''; Key = 'Software\Policies\Microsoft\Office\Common\Security'; Name = 'UFIControls'; Type = 'DWord'; Value = 6 }
    # 1.9 O365-CO-000006 Macros in all Office applications that are opened programmatically by another application must be opened based upon macro security level. (Automated)
    #   Benchmark: REG_DWORD value of 2
    @{ Id = '1.9'; Role = ''; Key = 'Software\Policies\Microsoft\Office\Common\Security'; Name = 'AutomationSecurity'; Type = 'DWord'; Value = 2 }
    # 1.10 O365-CO-000007 Trust Bar notifications must be configured to display information in the Message Bar about the content that has been automatically blocked. (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.10'; Role = ''; Key = 'software\policies\microsoft\office\16.0\common\trustcenter'; Name = 'trustbar'; Type = 'DWord'; Value = 0 }
    # 1.14 O365-CO-000012 Office applications must not load XML expansion packs with Smart Documents. (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.14'; Role = ''; Key = 'software\policies\microsoft\office\common\smart tag'; Name = 'neverloadmanifests'; Type = 'DWord'; Value = 1 }
    # 1.15 O365-CO-000013 The load of controls in Forms3 must be blocked. (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.15'; Role = ''; Key = 'Software\Policies\Microsoft\VBA\Security'; Name = 'LoadControlsInForms'; Type = 'DWord'; Value = 1 }
    # 1.30 O365-CO-000029 (Automated)
    #   Benchmark: REG_DWORD value of 2
    @{ Id = '1.30'; Role = ''; Key = 'software\policies\Microsoft\office\16.0\common\privacy'; Name = 'UserContentDisabled'; Type = 'DWord'; Value = 2 }
    # 1.31 O365-CO-000030 (Automated)
    #   Benchmark: REG_DWORD value of 2
    @{ Id = '1.31'; Role = ''; Key = 'software\policies\Microsoft\office\16.0\common\privacy'; Name = 'DownloadContentDisabled'; Type = 'DWord'; Value = 2 }
    # 1.32 O365-CO-000031 (Automated)
    #   Benchmark: REG_DWORD value of 2
    @{ Id = '1.32'; Role = ''; Key = 'software\policies\Microsoft\office\16.0\common\privacy'; Name = 'ControllerConnectedServicesEnabled'; Type = 'DWord'; Value = 2 }
    # 1.33 O365-EX-000001 Trusted Locations on the network must be disabled in Excel. (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.33'; Role = ''; Key = 'Software\Policies\Microsoft\Office\16.0\excel\security\trusted locations'; Name = 'AllowNetworkLocations'; Type = 'DWord'; Value = 0 }
    # 1.34 O365-EX-000002 VBA Macros not digitally signed must be blocked in Excel. (Automated)
    #   Benchmark: REG_DWORD value of 3
    @{ Id = '1.34'; Role = ''; Key = 'software\policies\Microsoft\office\16.0\excel\security'; Name = 'vbawarnings'; Type = 'DWord'; Value = 3 }
    # 1.35 O365-EX-000003 Dynamic Data Exchange (DDE) server launch in Excel must be blocked. (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.35'; Role = ''; Key = 'software\policies\microsoft\office\16.0\excel\security\external content'; Name = 'disableddeserverlaunch'; Type = 'DWord'; Value = 1 }
    # 1.36 O365-EX-000004 Dynamic Data Exchange (DDE) server lookup in Excel must be blocked. (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.36'; Role = ''; Key = 'software\policies\microsoft\office\16.0\excel\security\external content'; Name = 'disableddeserverlookup'; Type = 'DWord'; Value = 1 }
    # 1.37 O365-EX-000005 Open/save of dBase III / IV format files must be blocked. (Automated)
    #   Benchmark: REG_DWORD value of 2
    @{ Id = '1.37'; Role = ''; Key = 'Software\Policies\Microsoft\Office\16.0\excel\security\fileblock'; Name = 'DBaseFiles'; Type = 'DWord'; Value = 2 }
    # 1.38 O365-EX-000007 Open/save of Excel 2 macrosheets and add-in files must be blocked. (Automated)
    #   Benchmark: REG_DWORD value of 2
    @{ Id = '1.38'; Role = ''; Key = 'Software\Policies\Microsoft\Office\16.0\excel\security\fileblock'; Name = 'XL2Macros'; Type = 'DWord'; Value = 2 }
    # 1.39 O365-EX-000006 Open/save of Dif and Sylk format files must be blocked. (Automated)
    #   Benchmark: REG_DWORD value of 2
    @{ Id = '1.39'; Role = ''; Key = 'Software\Policies\Microsoft\Office\16.0\excel\security\fileblock'; Name = 'DifandSylkFiles'; Type = 'DWord'; Value = 2 }
    # 1.40 O365-EX-000008 Open/save of Excel 2 worksheets must be blocked. (Automated)
    #   Benchmark: REG_DWORD value of 2
    @{ Id = '1.40'; Role = ''; Key = 'Software\Policies\Microsoft\Office\16.0\excel\security\fileblock'; Name = 'XL2Worksheets'; Type = 'DWord'; Value = 2 }
    # 1.41 O365-EX-000009 Open/save of Excel 3 macrosheets and add-in files must be blocked. (Automated)
    #   Benchmark: REG_DWORD value of 2
    @{ Id = '1.41'; Role = ''; Key = 'Software\Policies\Microsoft\Office\16.0\excel\security\fileblock'; Name = 'XL3Macros'; Type = 'DWord'; Value = 2 }
    # 1.42 O365-EX-000010 Open/save of Excel 3 worksheets must be blocked. (Automated)
    #   Benchmark: REG_DWORD value of 2
    @{ Id = '1.42'; Role = ''; Key = 'Software\Policies\Microsoft\Office\16.0\excel\security\fileblock'; Name = 'XL3Worksheets'; Type = 'DWord'; Value = 2 }
    # 1.43 O365-EX-000011 Open/save of Excel 4 macrosheets and add-in files must be blocked. (Automated)
    #   Benchmark: REG_DWORD value of 2
    @{ Id = '1.43'; Role = ''; Key = 'Software\Policies\Microsoft\Office\16.0\excel\security\fileblock'; Name = 'XL4Macros'; Type = 'DWord'; Value = 2 }
    # 1.44 O365-EX-000012 Open/save of Excel 4 workbooks must be blocked. (Automated)
    #   Benchmark: REG_DWORD value of 2
    @{ Id = '1.44'; Role = ''; Key = 'Software\Policies\Microsoft\Office\16.0\excel\security\fileblock'; Name = 'XL4Workbooks'; Type = 'DWord'; Value = 2 }
    # 1.45 O365-EX-000013 Open/save of Excel 4 worksheets must be blocked. (Automated)
    #   Benchmark: REG_DWORD value of 2
    @{ Id = '1.45'; Role = ''; Key = 'Software\Policies\Microsoft\Office\16.0\excel\security\fileblock'; Name = 'XL4Worksheets'; Type = 'DWord'; Value = 2 }
    # 1.46 O365-EX-000014 Open/save of Excel 95 workbooks must be blocked. (Automated)
    #   Benchmark: REG_DWORD value of 2
    @{ Id = '1.46'; Role = ''; Key = 'software\policies\microsoft\office\16.0\excel\security\fileblock'; Name = 'xl95workbooks'; Type = 'DWord'; Value = 2 }
    # 1.47 O365-EX-000015 Open/save of Excel 95-97 workbooks and templates must be blocked. (Automated)
    #   Benchmark: REG_DWORD value of 2
    @{ Id = '1.47'; Role = ''; Key = 'Software\Policies\Microsoft\office\16.0\excel\security\fileblock'; Name = 'XL9597WorkbooksandTemplates'; Type = 'DWord'; Value = 2 }
    # 1.48 O365-EX-000016 The default file block behavior must be set to not open blocked files in Excel. (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.48'; Role = ''; Key = 'Software\Policies\Microsoft\Office\16.0\excel\security\fileblock'; Name = 'OpenInProtectedView'; Type = 'DWord'; Value = 0 }
    # 1.49 O365-EX-000017 Open/save of Web pages and Excel 2003 XML spreadsheets must be blocked. (Automated)
    #   Benchmark: REG_DWORD value of 2
    @{ Id = '1.49'; Role = ''; Key = 'software\policies\microsoft\office\16.0\excel\security\fileblock'; Name = 'htmlandxmlssfiles'; Type = 'DWord'; Value = 2 }
    # 1.50 O365-EX-000018 Extraction options must be blocked when opening corrupt Excel workbooks. (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.50'; Role = ''; Key = 'software\policies\microsoft\office\16.0\excel\options'; Name = 'extractdatadisableui'; Type = 'DWord'; Value = 1 }
    # 1.51 O365-EX-000019 Updating of links in Excel must be prompted and not automatic. (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.51'; Role = ''; Key = 'software\policies\microsoft\office\16.0\excel\options\binaryoptions'; Name = 'fupdateext_78_1'; Type = 'DWord'; Value = 0 }
    # 1.52 O365-EX-000020 Loading of pictures from Web pages not created in Excel must be disabled. (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.52'; Role = ''; Key = 'software\policies\microsoft\office\16.0\excel\internet'; Name = 'donotloadpictures'; Type = 'DWord'; Value = 1 }
    # 1.53 O365-EX-000021 AutoRepublish in Excel must be disabled. (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.53'; Role = ''; Key = 'software\policies\microsoft\office\16.0\excel\options'; Name = 'disableautorepublish'; Type = 'DWord'; Value = 1 }
    # 1.56 O365-EX-000024 Scan of encrypted macros in Excel Open XML workbooks must be enabled. (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.56'; Role = ''; Key = 'software\policies\microsoft\office\16.0\excel\security'; Name = 'excelbypassencryptedmacroscan'; Type = 'DWord'; Value = 0 }
    # 1.57 O365-EX-000025 File validation in Excel must be enabled. (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.57'; Role = ''; Key = 'software\policies\microsoft\office\16.0\excel\security\filevalidation'; Name = 'enableonload'; Type = 'DWord'; Value = 1 }
    # 1.58 O365-EX-000026 WEBSERVICE Function Notification in Excel must be configured to disable all, with notifications. (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.58'; Role = ''; Key = 'software\policies\microsoft\office\16.0\excel\security'; Name = 'webservicefunctionwarnings'; Type = 'DWord'; Value = 1 }
    # 1.59 O365-EX-000027 Macros must be blocked from running in Excel files from the Internet. (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.59'; Role = ''; Key = 'software\policies\microsoft\office\16.0\excel\security'; Name = 'blockcontentexecutionfrominternet'; Type = 'DWord'; Value = 1 }
    # 1.60 O365-EX-000028 Trust Bar notification must be enabled for unsigned application add-ins in Excel and blocked. (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.60'; Role = ''; Key = 'software\policies\microsoft\office\16.0\excel\security'; Name = 'notbpromptunsignedaddin'; Type = 'DWord'; Value = 1 }
    # 1.61 O365-EX-000029 Untrusted Microsoft Query files must be blocked from opening in Excel. (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.61'; Role = ''; Key = 'Software\Policies\Microsoft\Office\16.0\excel\security\external content'; Name = 'enableblockunsecurequeryfiles'; Type = 'DWord'; Value = 1 }
    # 1.62 O365-EX-000030 Untrusted database files must be opened in Excel in Protected View mode. (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.62'; Role = ''; Key = 'software\policies\microsoft\office\16.0\excel\security\protectedview'; Name = 'enabledatabasefileprotectedview'; Type = 'DWord'; Value = 1 }
    # 1.63 O365-EX-000031 Files from Internet zone must be opened in Excel in Protected View mode. (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.63'; Role = ''; Key = 'software\policies\microsoft\office\16.0\excel\security\protectedview'; Name = 'DisableInternetFilesInPV'; Type = 'DWord'; Value = 0 }
    # 1.64 O365-EX-000032 Files from unsafe locations must be opened in Excel in Protected View mode. (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.64'; Role = ''; Key = 'software\policies\microsoft\office\16.0\excel\security\protectedview'; Name = 'DisableUnsafeLocationsInPV'; Type = 'DWord'; Value = 0 }
    # 1.66 O365-EX-000034 File attachments from Outlook must be opened in Excel in Protected mode. (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.66'; Role = ''; Key = 'software\policies\microsoft\office\16.0\excel\security\protectedview'; Name = 'DisableAttachmentsInPV'; Type = 'DWord'; Value = 0 }
    # 1.70 O365-OU-000002 Outlook must use remote procedure call (RPC) encryption to communicate with Microsoft Exchange servers. (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.70'; Role = ''; Key = 'software\policies\microsoft\office\16.0\outlook\rpc'; Name = 'enablerpcencryption'; Type = 'DWord'; Value = 1 }
    # 1.71 O365-OU-000003 Scripts associated with public folders must be prevented from execution in Outlook. (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.71'; Role = ''; Key = 'software\policies\microsoft\office\16.0\outlook\security'; Name = 'publicfolderscript'; Type = 'DWord'; Value = 0 }
    # 1.72 O365-OU-000004 Scripts associated with shared folders must be prevented from execution in Outlook. (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.72'; Role = ''; Key = 'software\policies\microsoft\office\16.0\outlook\security'; Name = 'sharedfolderscript'; Type = 'DWord'; Value = 0 }
    # 1.73 O365-OU-000005 Files dragged from an Outlook e-mail to the file system must be created in ANSI format. (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.73'; Role = ''; Key = 'software\policies\microsoft\office\16.0\outlook\options\general'; Name = 'msgformat'; Type = 'DWord'; Value = 0 }
    # 1.75 O365-OU-000007 Active X One-Off forms must only be enabled to load with Outlook Controls. (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.75'; Role = ''; Key = 'software\policies\microsoft\office\16.0\outlook\security'; Name = 'allowactivexoneoffforms'; Type = 'DWord'; Value = 0 }
    # 1.76 O365-OU-000008 Outlook must be configured to prevent users overriding attachment security settings. (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.76'; Role = ''; Key = 'software\policies\microsoft\office\16.0\outlook'; Name = 'disallowattachmentcustomization'; Type = 'DWord'; Value = 1 }
    # 1.77 O365-OU-000009 Internet must not be included in Safe Zone for picture download in Outlook. (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.77'; Role = ''; Key = 'software\policies\microsoft\office\16.0\outlook\options\mail'; Name = 'Internet'; Type = 'DWord'; Value = 0 }
    # 1.78 O365-OU-000010 The Publish to Global Address List (GAL) button must be disabled in Outlook. (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.78'; Role = ''; Key = 'software\policies\microsoft\office\16.0\outlook\security'; Name = 'publishtogaldisabled'; Type = 'DWord'; Value = 1 }
    # 1.80 O365-OU-000012 The warning about invalid digital signatures must be enabled to warn Outlook users. (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.80'; Role = ''; Key = 'software\policies\microsoft\office\16.0\outlook\security'; Name = 'warnaboutinvalid'; Type = 'DWord'; Value = 1 }
    # 1.81 O365-OU-000013 Outlook must be configured to allow retrieving of Certificate Revocation Lists (CRLs) always when online. (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.81'; Role = ''; Key = 'software\policies\microsoft\office\16.0\outlook\security'; Name = 'usecrlchasing'; Type = 'DWord'; Value = 1 }
    # 1.82 O365-OU-000014 The Outlook Security Mode must be enabled to always use the Outlook Security Group Policy. (Automated)
    #   Benchmark: REG_DWORD value of 3
    @{ Id = '1.82'; Role = ''; Key = 'software\policies\microsoft\office\16.0\outlook\security'; Name = 'adminsecuritymode'; Type = 'DWord'; Value = 3 }
    # 1.83 O365-OU-000015 The ability to demote attachments from Level 2 to Level 1 must be disabled. (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.83'; Role = ''; Key = 'software\policies\microsoft\office\16.0\outlook\security'; Name = 'allowuserstolowerattachments'; Type = 'DWord'; Value = 0 }
    # 1.84 O365-OU-000016 The display of Level 1 attachments must be disabled in Outlook. (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.84'; Role = ''; Key = 'Software\Policies\Microsoft\Office\16.0\outlook\security'; Name = 'ShowLevel1Attach'; Type = 'DWord'; Value = 0 }
    # 1.87 O365-OU-000019 Outlook must be configured to not run scripts in forms in which the script and the layout are contained within the message. (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.87'; Role = ''; Key = 'Software\Policies\Microsoft\Office\16.0\outlook\security'; Name = 'EnableOneOffFormScripts'; Type = 'DWord'; Value = 0 }
    # 1.88 O365-OU-000020 When a custom action is executed that uses the Outlook object model, Outlook must automatically deny it. (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.88'; Role = ''; Key = 'software\policies\microsoft\office\16.0\outlook\security'; Name = 'promptoomcustomaction'; Type = 'DWord'; Value = 0 }
    # 1.89 O365-OU-000021 When an untrusted program attempts to programmatically access an Address Book using the Outlook object model, Outlook must automatically deny it. (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.89'; Role = ''; Key = 'software\policies\microsoft\office\16.0\outlook\security'; Name = 'promptoomaddressbookaccess'; Type = 'DWord'; Value = 0 }
    # 1.90 O365-OU-000022 When a user designs a custom form in Outlook and attempts to bind an Address Information field to a combination or formula custom field, Outlook must automatically deny it. (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.90'; Role = ''; Key = 'Software\Policies\Microsoft\Office\16.0\outlook\security'; Name = 'PromptOOMFormulaAccess'; Type = 'DWord'; Value = 0 }
    # 1.91 O365-OU-000023 When an untrusted program attempts to use the Save As command to programmatically save an item, Outlook must automatically deny it. (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.91'; Role = ''; Key = 'software\policies\microsoft\office\16.0\outlook\security'; Name = 'promptoomsaveas'; Type = 'DWord'; Value = 0 }
    # 1.92 O365-OU-000024 When an untrusted program attempts to gain access to a recipient field, such as the, To: field, using the Outlook object model, Outlook must automatically deny it. (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.92'; Role = ''; Key = 'software\policies\microsoft\office\16.0\outlook\security'; Name = 'promptoomaddressinformationaccess'; Type = 'DWord'; Value = 0 }
    # 1.93 O365-OU-000025 When an untrusted program attempts to programmatically send e-mail in Outlook using the Response method of a task or meeting request, Outlook must automatically deny it. (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.93'; Role = ''; Key = 'software\policies\microsoft\office\16.0\outlook\security'; Name = 'promptoommeetingtaskrequestresponse'; Type = 'DWord'; Value = 0 }
    # 1.94 O365-OU-000026 When an untrusted program attempts to send e-mail programmatically using the Outlook object model, Outlook must automatically deny it. (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.94'; Role = ''; Key = 'software\policies\microsoft\office\16.0\outlook\security'; Name = 'promptoomsend'; Type = 'DWord'; Value = 0 }
    # 1.95 O365-OU-000027 Outlook must be configured to not allow hyperlinks in suspected phishing messages. (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.95'; Role = ''; Key = 'Software\Policies\Microsoft\Office\16.0\outlook\options\mail'; Name = 'JunkMailEnableLinks'; Type = 'DWord'; Value = 0 }
    # 1.96 O365-OU-000028 The Security Level for macros in Outlook must be configured to Warn for signed and disable unsigned. (Automated)
    #   Benchmark: REG_DWORD value of 3
    @{ Id = '1.96'; Role = ''; Key = 'software\policies\microsoft\office\16.0\outlook\security'; Name = 'level'; Type = 'DWord'; Value = 3 }
    # 1.97 O365-PR-000001 Trusted Locations on the network must be disabled in Project. (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.97'; Role = ''; Key = 'software\policies\microsoft\office\16.0\ms project\security\trusted locations'; Name = 'allownetworklocations'; Type = 'DWord'; Value = 0 }
    # 1.98 O365-PR-000002 Project must automatically disable unsigned add-ins without informing users. (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.98'; Role = ''; Key = 'software\policies\Microsoft\office\16.0\ms project\security'; Name = 'notbpromptunsignedaddin'; Type = 'DWord'; Value = 1 }
    # 1.99 O365-PR-000003 VBA Macros not digitally signed must be blocked in Project. (Automated)
    #   Benchmark: REG_DWORD value of 3
    @{ Id = '1.99'; Role = ''; Key = 'software\policies\microsoft\office\16.0\ms project\security'; Name = 'vbawarnings'; Type = 'DWord'; Value = 3 }
    # 1.100 O365-PT-000001 VBA Macros not digitally signed must be blocked in PowerPoint. (Automated)
    #   Benchmark: REG_DWORD value of 3
    @{ Id = '1.100'; Role = ''; Key = 'software\policies\microsoft\office\16.0\powerpoint\security'; Name = 'vbawarnings'; Type = 'DWord'; Value = 3 }
    # 1.102 O365-PT-000003 Open/Save of PowerPoint 97-2003 presentations, shows, templates, and add-in files must be blocked. (Automated)
    #   Benchmark: REG_DWORD value of 2
    @{ Id = '1.102'; Role = ''; Key = 'software\policies\microsoft\office\16.0\powerpoint\security\fileblock'; Name = 'binaryfiles'; Type = 'DWord'; Value = 2 }
    # 1.103 O365-PT-000004 The default file block behavior must be set to not open blocked files in PowerPoint. (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.103'; Role = ''; Key = 'Software\Policies\Microsoft\Office\16.0\PowerPoint\security\fileblock'; Name = 'OpenInProtectedView'; Type = 'DWord'; Value = 0 }
    # 1.105 O365-PT-000006 File validation in PowerPoint must be enabled. (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.105'; Role = ''; Key = 'Software\Policies\Microsoft\Office\16.0\PowerPoint\security\filevalidation'; Name = 'EnableOnLoad'; Type = 'DWord'; Value = 1 }
    # 1.106 O365-PT-000007 Macros from the Internet must be blocked from running in PowerPoint. (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.106'; Role = ''; Key = 'Software\Policies\Microsoft\Office\16.0\powerpoint\security'; Name = 'blockcontentexecutionfrominternet'; Type = 'DWord'; Value = 1 }
    # 1.107 O365-PT-000008 Unsigned add-ins in PowerPoint must be blocked with no Trust Bar Notification to the user. (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.107'; Role = ''; Key = 'software\policies\Microsoft\office\16.0\powerpoint\security'; Name = 'notbpromptunsignedaddin'; Type = 'DWord'; Value = 1 }
    # 1.108 O365-PT-000009 Files downloaded from the Internet must be opened in Protected view in PowerPoint. (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.108'; Role = ''; Key = 'Software\Policies\Microsoft\Office\16.0\PowerPoint\security\protectedview'; Name = 'DisableInternetFilesInPV'; Type = 'DWord'; Value = 0 }
    # 1.109 O365-PT-000010 PowerPoint attachments opened from Outlook must be in Protected View. (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.109'; Role = ''; Key = 'Software\Policies\Microsoft\Office\16.0\PowerPoint\security\protectedview'; Name = 'DisableAttachmentsInPV'; Type = 'DWord'; Value = 0 }
    # 1.110 O365-PT-000011 Files in unsafe locations must be opened in Protected view in PowerPoint. (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.110'; Role = ''; Key = 'Software\Policies\Microsoft\Office\16.0\PowerPoint\security\protectedview'; Name = 'DisableUnsafeLocationsInPV'; Type = 'DWord'; Value = 0 }
    # 1.112 O365-PT-000013 The use of network locations must be ignored in PowerPoint. (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.112'; Role = ''; Key = 'Software\Policies\Microsoft\Office\16.0\PowerPoint\security\trusted locations'; Name = 'AllowNetworkLocations'; Type = 'DWord'; Value = 0 }
    # 1.113 O365-PU-000001 Publisher must be configured to prompt the user when another application programmatically opens a macro. (Automated)
    #   Benchmark: REG_DWORD value of 2
    @{ Id = '1.113'; Role = ''; Key = 'software\policies\microsoft\office\common\security'; Name = 'automationsecuritypublisher'; Type = 'DWord'; Value = 2 }
    # 1.114 O365-PU-000002 Publisher must automatically disable unsigned add-ins without informing users. (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.114'; Role = ''; Key = 'software\policies\microsoft\office\16.0\publisher\security'; Name = 'notbpromptunsignedaddin'; Type = 'DWord'; Value = 1 }
    # 1.115 O365-PU-000003 Publisher must disable all unsigned VBA macros. (Automated)
    #   Benchmark: REG_DWORD value of 3
    @{ Id = '1.115'; Role = ''; Key = 'software\policies\microsoft\office\16.0\publisher\security'; Name = 'vbawarnings'; Type = 'DWord'; Value = 3 }
    # 1.116 O365-VI-000001 VBA Macros not digitally signed must be blocked in Visio. (Automated)
    #   Benchmark: REG_DWORD value of 3
    @{ Id = '1.116'; Role = ''; Key = 'software\policies\microsoft\office\16.0\visio\security'; Name = 'vbawarnings'; Type = 'DWord'; Value = 3 }
    # 1.117 O365-VI-000002 Trusted Locations on the network must be disabled in Visio. (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.117'; Role = ''; Key = 'software\policies\microsoft\office\16.0\visio\security\trusted locations'; Name = 'allownetworklocations'; Type = 'DWord'; Value = 0 }
    # 1.118 O365-VI-000003 Visio must automatically disable unsigned add-ins without informing users. (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.118'; Role = ''; Key = 'software\policies\microsoft\office\16.0\visio\security'; Name = 'notbpromptunsignedaddin'; Type = 'DWord'; Value = 1 }
    # 1.119 O365-VI-000004 Visio 2000-2002 Binary Drawings, Templates and Stencils must be blocked. (Automated)
    #   Benchmark: REG_DWORD value of 2
    @{ Id = '1.119'; Role = ''; Key = 'Software\Policies\Microsoft\Office\16.0\visio\security\fileblock'; Name = 'visio2000files'; Type = 'DWord'; Value = 2 }
    # 1.120 O365-VI-000005 Visio 2003-2010 Binary Drawings, Templates and Stencils must be blocked. (Automated)
    #   Benchmark: REG_DWORD value of 2
    @{ Id = '1.120'; Role = ''; Key = 'Software\Policies\Microsoft\Office\16.0\visio\security\fileblock'; Name = 'visio2003files'; Type = 'DWord'; Value = 2 }
    # 1.121 O365-VI-000006 Visio 5.0 or earlier Binary Drawings, Templates and Stencils must be blocked. (Automated)
    #   Benchmark: REG_DWORD value of 2
    @{ Id = '1.121'; Role = ''; Key = 'Software\Policies\Microsoft\Office\16.0\visio\security\fileblock'; Name = 'visio50andearlierfiles'; Type = 'DWord'; Value = 2 }
    # 1.122 O365-VI-000007 Macros must be blocked from running in Visio files from the Internet. (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.122'; Role = ''; Key = 'software\policies\microsoft\office\16.0\visio\security'; Name = 'blockcontentexecutionfrominternet'; Type = 'DWord'; Value = 1 }
    # 1.123 O365-WD-000001 Word must automatically disable unsigned add-ins without informing users. (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.123'; Role = ''; Key = 'software\policies\microsoft\office\16.0\word\security'; Name = 'notbpromptunsignedaddin'; Type = 'DWord'; Value = 1 }
    # 1.125 O365-WD-000003 Files downloaded from the Internet must be opened in Protected view in Word. (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.125'; Role = ''; Key = 'software\policies\microsoft\office\16.0\word\security\protectedview'; Name = 'disableinternetfilesinpv'; Type = 'DWord'; Value = 0 }
    # 1.126 O365-WD-000004 Files located in unsafe locations must be opened in Protected view in Word. (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.126'; Role = ''; Key = 'software\policies\microsoft\office\16.0\word\security\protectedview'; Name = 'disableunsafelocationsinpv'; Type = 'DWord'; Value = 0 }
    # 1.128 O365-WD-000006 Word attachments opened from Outlook must be in Protected View. (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.128'; Role = ''; Key = 'software\policies\microsoft\office\16.0\word\security\protectedview'; Name = 'disableattachmentsinpv'; Type = 'DWord'; Value = 0 }
    # 1.129 O365-WD-000007 The default file block behavior must be set to not open blocked files in Word. (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.129'; Role = ''; Key = 'Software\Policies\Microsoft\Office\16.0\word\security\fileblock'; Name = 'OpenInProtectedView'; Type = 'DWord'; Value = 0 }
    # 1.130 O365-WD-000008 Open/Save of Word 2 and earlier binary documents and templates must be blocked. (Automated)
    #   Benchmark: REG_DWORD value of 2
    @{ Id = '1.130'; Role = ''; Key = 'Software\Policies\Microsoft\Office\16.0\word\security\fileblock'; Name = 'Word2Files'; Type = 'DWord'; Value = 2 }
    # 1.131 O365-WD-000009 Open/Save of Word 2000 binary documents and templates must be blocked. (Automated)
    #   Benchmark: REG_DWORD value of 2
    @{ Id = '1.131'; Role = ''; Key = 'Software\Policies\Microsoft\Office\16.0\word\security\fileblock'; Name = 'Word2000Files'; Type = 'DWord'; Value = 2 }
    # 1.132 O365-WD-000010 Open/Save of Word 2003 binary documents and templates must be blocked. (Automated)
    #   Benchmark: REG_DWORD value of 2
    @{ Id = '1.132'; Role = ''; Key = 'Software\Policies\Microsoft\Office\16.0\word\security\fileblock'; Name = 'word2003files'; Type = 'DWord'; Value = 2 }
    # 1.133 O365-WD-000011 Open/Save of Word 2007 and later binary documents and templates must be blocked. (Automated)
    #   Benchmark: REG_DWORD value of 2
    @{ Id = '1.133'; Role = ''; Key = 'Software\Policies\Microsoft\Office\16.0\word\security\fileblock'; Name = 'word2007files'; Type = 'DWord'; Value = 2 }
    # 1.134 O365-WD-000012 Open/Save of Word 6.0 binary documents and templates must be blocked. (Automated)
    #   Benchmark: REG_DWORD value of 2
    @{ Id = '1.134'; Role = ''; Key = 'Software\Policies\Microsoft\Office\16.0\word\security\fileblock'; Name = 'word60files'; Type = 'DWord'; Value = 2 }
    # 1.135 O365-WD-000013 Open/Save of Word 95 binary documents and templates must be blocked. (Automated)
    #   Benchmark: REG_DWORD value of 2
    @{ Id = '1.135'; Role = ''; Key = 'Software\Policies\Microsoft\Office\16.0\word\security\fileblock'; Name = 'word95files'; Type = 'DWord'; Value = 2 }
    # 1.136 O365-WD-000014 Open/Save of Word 97 binary documents and templates must be blocked. (Automated)
    #   Benchmark: REG_DWORD value of 2
    @{ Id = '1.136'; Role = ''; Key = 'Software\Policies\Microsoft\Office\16.0\word\security\fileblock'; Name = 'word97files'; Type = 'DWord'; Value = 2 }
    # 1.137 O365-WD-000015 Open/Save of Word XP binary documents and templates must be blocked. (Automated)
    #   Benchmark: REG_DWORD value of 2
    @{ Id = '1.137'; Role = ''; Key = 'Software\Policies\Microsoft\Office\16.0\word\security\fileblock'; Name = 'wordxpfiles'; Type = 'DWord'; Value = 2 }
    # 1.138 O365-WD-000016 In Word, macros must be blocked from running, even if Enable all macros is selected in the Macro Settings section of the Trust Center. (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.138'; Role = ''; Key = 'Software\Policies\Microsoft\Office\16.0\word\security'; Name = 'blockcontentexecutionfrominternet'; Type = 'DWord'; Value = 1 }
    # 1.139 O365-WD-000017 Trusted Locations on the network must be disabled in Word. (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.139'; Role = ''; Key = 'software\policies\microsoft\office\16.0\word\security\trusted locations'; Name = 'allownetworklocations'; Type = 'DWord'; Value = 0 }
    # 1.140 O365-WD-000018 VBA Macros not digitally signed must be blocked in Word. (Automated)
    #   Benchmark: REG_DWORD value of 3
    @{ Id = '1.140'; Role = ''; Key = 'software\policies\Microsoft\office\16.0\word\security'; Name = 'vbawarnings'; Type = 'DWord'; Value = 3 }
    # 1.141 O365-WD-000019 File validation in Word must be enabled. (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.141'; Role = ''; Key = 'software\policies\microsoft\office\16.0\word\security\filevalidation'; Name = 'enableonload'; Type = 'DWord'; Value = 1 }
    # 1.142 O365-CO-000032 (Automated)
    #   Benchmark: REG_DWORD value of 2
    @{ Id = '1.142'; Role = ''; Key = 'software\policies\Microsoft\office\16.0\common\privacy'; Name = 'DisconnectedState'; Type = 'DWord'; Value = 2 }
)

# Password, lockout and user rights policies (secedit) and audit policies (auditpol)
$cat2policy = @(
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
    Write-Progress -Activity 'CIS Microsoft Office 365 ProPlus STIG Benchmark v1.1.0 - STIG category II' -Status ('Setting ' + $Done + ' of ' + $Total + ': ' + $Id) -PercentComplete ([Math]::Min(100, 100 * $Done / $Total))
}

$sids = @()
if ($cat2hku.Count -gt 0) {
    $sids = @([Microsoft.Win32.Registry]::Users.GetSubKeyNames() | Where-Object { $_ -match '^S-1-(5-21|12-1)-[\d-]+$' })
}
$total = [Math]::Max(1, $cat2hklm.Count + $sids.Count * $cat2hku.Count + $cat2policy.Count)
$done = 0

foreach ($rule in $cat2hklm) {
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
    foreach ($rule in $cat2hku) {
        $done++
        Show-Progress -Done $done -Total $total -Id $rule.Id
        if (-not (Test-Wanted $rule)) { continue }
        Set-RegistryValue -Root ('HKEY_USERS\' + $sid) -Key $rule.Key -Rule $rule
    }
}
Invoke-PolicyRules -Rules $cat2policy -Done $done -Total $total
Write-Progress -Activity 'CIS Microsoft Office 365 ProPlus STIG Benchmark v1.1.0 - STIG category II' -Completed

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
    Write-Host ('STIG category II finished: ' + $script:Applied + ' applied, ' + $script:Skipped + ' skipped, ' + $script:Review + ' left to review (-Only), ' + $script:Failed + ' failed. Restart the computer.')
}
