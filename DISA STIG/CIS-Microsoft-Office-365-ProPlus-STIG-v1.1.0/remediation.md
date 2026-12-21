# Remediation steps - CIS Microsoft Office 365 ProPlus STIG Benchmark v1.1.0

The scripts in this folder set registry values. This file has the steps for every recommendation, including password policy, user rights, audit policy and the other settings the scripts leave out.

## 1.1 O365-AC-000001 Macros must be blocked from running in Access files from the Internet. (Automated)

Level: CAT II

Set the policy value for
User Configuration >> Administrative Templates >> Microsoft Access 2016 >>
Application Settings >> Security >> Trust Center "Block macros from running
in Office files from the Internet"
to "Enabled".

## 1.2 O365-AC-000002 Trust Bar Notifications for unsigned application add-ins in Access must be disabled and blocked. (Automated)

Level: CAT II

Set the policy value for
User Configuration >> Administrative Templates >> Microsoft Access 2016 >>
Application Settings >> Security >> Trust Center "Disable Trust Bar
Notification for unsigned application add-ins and block them"
to "Enabled".

## 1.3 O365-AC-000003 VBA macros not digitally signed must be blocked in Access. (Automated)

Level: CAT II

Set User Configuration >> Administrative Templates >> Microsoft Access 2016 >>
Application Settings >> Security >> Trust Center >> VBA Macro Notification Settings to
"Disable all except digitally signed macros".

## 1.4 O365-CO-000001 The Macro Runtime Scan Scope must be enabled for all documents. (Automated)

Level: CAT II

Set the policy value for
User Configuration >> Administrative Templates >> Microsoft Office 2016>>
Security Settings "Macro Runtime Scan Scope"
to "Enable for all documents".

## 1.5 O365-CO-000002 Document metadata for rights managed Office Open XML files must be protected. (Automated)

Level: CAT I

Set the policy value for
User Configuration >> Administrative Templates >> Microsoft Office 2016 >>
Security Settings "Protect document metadata for rights managed Office Open
XML Files"
to "Enabled".

## 1.6 O365-CO-000003 The Office client must be prevented from polling the SharePoint Server for published links. (Automated)

Level: CAT II

Set the policy value for
User Configuration >> Administrative Templates >> Microsoft Office 2016 >>
Server Settings >> Disable the Office client from polling the SharePoint
Server for published links
to "Enabled".

## 1.7 O365-CO-000004 Custom user interface (UI) code must be blocked from loading in all Office applications. (Automated)

Level: CAT II

Set the policy value for
User Configuration >> Administrative Templates >> Microsoft Office 2016 >>
Global Options >> Customize >> Disable UI extending from documents and
templates
to Enabled: Disallow in Word; Excel; PowerPoint; Access; Outlook; Publisher; Project;
Visio; InfoPath.

## 1.8 O365-CO-000005 ActiveX Controls must be initialized in Safe Mode. (Automated)

Level: CAT II

Set the policy value for
User Configuration >> Administrative Templates >> Microsoft Office 2016 >>
Security Settings "ActiveX Control Initialization"
to "Enabled + 6".

## 1.9 O365-CO-000006 Macros in all Office applications that are opened programmatically by another application must be opened based upon macro security level. (Automated)

Level: CAT II

Set the policy value for
User Configuration >> Administrative Templates >> Microsoft Office 2016 >>
Security Settings "Automation Security"
to "Enabled (Use application macro security level)".

## 1.10 O365-CO-000007 Trust Bar notifications must be configured to display information in the Message Bar about the content that has been automatically blocked. (Automated)

Level: CAT II

Set the policy value for
User Configuration >> Administrative Templates >> Microsoft Office 2016 >>
Security Settings "Disable all Trust Bar notifications for security issues"
to "Disabled".

## 1.11 O365-CO-000008 Office applications must be configured to specify encryption type in password-protected Office 97-2003 files. (Automated)

Level: CAT II

Set the policy value for
User Configuration >> Administrative Templates >> Microsoft Office 2016 >>
Security Settings >> Encryption type for password protected Office 97-2003
files
to Microsoft Enhanced RSA and AES Cryptographic Provider,AES 256,256.

## 1.12 O365-CO-000009 Office applications must be configured to specify encryption type in password-protected Office Open XML files. (Automated)

Level: CAT II

Set the policy value for
User Configuration >> Administrative Templates >> Microsoft Office 2016 >>
Security Settings >> Encryption type for password protected Office Open XML
files
to Microsoft Enhanced RSA and AES Cryptographic Provider,AES 256,256.

## 1.13 O365-CO-000010 Users must be prevented from creating new trusted locations in the Trust Center. (Automated)

Level: CAT II

Set the policy value for
User Configuration >> Administrative Templates >> Microsoft Office 2016 >>
Security Settings >> Trust Center >> Allow mix of policy and user locations
to "Disabled".

## 1.14 O365-CO-000012 Office applications must not load XML expansion packs with Smart Documents. (Automated)

Level: CAT II

Set the policy value for
User Configuration >> Administrative Templates >> Microsoft Office 2016 >>
Smart Documents (Word, Excel) >> Disable Smart Document's use of manifests
to "Enabled".

## 1.15 O365-CO-000013 The load of controls in Forms3 must be blocked. (Automated)

Level: CAT II

Set the policy value for
User Configuration >> Administrative Templates >> Microsoft Office 2016 >>
Security Settings "Load Controls in Forms3"
to "Enabled:1" or set it to "Disabled."

## 1.16 O365-CO-000014 Add-on Management must be enabled for all Office 365 ProPlus programs. (Manual)

Level: CAT II

Set the policy value for
Computer Configuration >> Administrative Templates >> Microsoft Office 2016
(Machine) >> Security Settings >> IE Security "Add-on Management"
to "Enabled" and select the check boxes for all installed Office programs.

## 1.17 O365-CO-000015 Consistent MIME handling must be enabled for all Office 365 ProPlus programs. (Manual)

Level: CAT II

Set the policy value for
Computer Configuration >> Administrative Templates >> Microsoft Office 2016
(Machine) >> Security Settings >> IE Security "Consistent Mime Handling"
to "Enabled" and select the check boxes for all installed Office programs.

## 1.18 O365-CO-000016 User name and password must be disabled in all Office programs. (Manual)

Level: CAT II

Set the policy value for
Computer Configuration >> Administrative Templates >> Microsoft Office 2016
(Machine) >> Security Settings >> IE Security "Disable user name and
password"
to "Enabled" and select the check boxes for all installed Office programs.

## 1.19 O365-CO-000017 The Information Bar must be enabled in all Office programs. (Manual)

Level: CAT II

Set the policy value for
Computer Configuration >> Administrative Templates >> Microsoft Office 2016
(Machine) >> Security Settings >> IE Security >> Information Bar to "Enabled"
and select the check boxes for all installed Office programs.

## 1.20 O365-CO-000018 The Local Machine Zone Lockdown Security must be enabled in all Office programs. (Manual)

Level: CAT II

Set the policy value for
Computer Configuration >> Administrative Templates >> Microsoft Office 2016
(Machine) >> Security Settings >> IE Security >> Local Machine Zone Lockdown
to "Enabled"
and select the check boxes for all installed Office programs.

## 1.21 O365-CO-000019 The MIME Sniffing safety feature must be enabled in all Office programs. (Manual)

Level: CAT II

Set the policy value for
Computer Configuration >> Administrative Templates >> Microsoft Office 2016
(Machine) >> Security Settings >> IE Security >> Mime Sniffing Safety Feature
to "Enabled"
for all installed Office programs.

## 1.22 O365-CO-000021 Object Caching Protection must be enabled in all Office programs. (Manual)

Level: CAT II

Set the policy value for
Computer Configuration >> Administrative Templates >> Microsoft Office 2016
(Machine) >> Security Settings >> IE Security >> Object Caching Protection to
"Enabled"
and select the check boxes for all installed Office programs.

## 1.23 O365-CO-000020 Navigate URL must be enabled in all Office programs. (Manual)

Level: CAT II

Set the policy value for
Computer Configuration >> Administrative Templates >> Microsoft Office 2016
(Machine) >> Security Settings >> IE Security >> Navigate URL to "Enabled"
and select the check boxes for all installed Office programs.

## 1.24 O365-CO-000022 Protection from zone elevation must be enabled in all Office programs. (Manual)

Level: CAT II

Set the policy value for
Computer Configuration >> Administrative Templates >> Microsoft Office 2016
(Machine) >> Security Settings >> IE Security >> Protection from Zone
Elevation to "Enabled"
and select the check boxes for all installed Office programs.

## 1.25 O365-CO-000023 ActiveX installation restriction must be enabled in all Office programs. (Manual)

Level: CAT II

Set the policy value for
Computer Configuration >> Administrative Templates >> Microsoft Office 2016
(Machine) >> Security Settings >> IE Security >> Restrict ActiveX Install to
"Enabled"
and select the check boxes for all installed Office programs.

## 1.26 O365-CO-000024 File Download Restriction must be enabled in all Office programs. (Manual)

Level: CAT II

Set the policy value for
Computer Configuration >> Administrative Templates >> Microsoft Office 2016
(Machine) >> Security Settings >> IE Security >> Restrict File Download to
"Enabled"
and select the check boxes for all installed Office programs.

## 1.27 O365-CO-000025 The Save from URL feature must be enabled in all Office programs. (Manual)

Level: CAT II

Set the policy value for
Computer Configuration >> Administrative Templates >> Microsoft Office 2016
(Machine) >> Security Settings >> IE Security >> Saved from URL to "Enabled"
and select the check boxes for all installed Office programs.

## 1.28 O365-CO-000026 Scripted Windows Security restrictions must be enabled in all Office programs. (Manual)

Level: CAT II

Set the policy value for
Computer Configuration >> Administrative Templates >> Microsoft Office 2016
(Machine) >> Security Settings >> IE Security >>Scripted Window Security
Restrictions to "Enabled"
and select the check boxes for all installed Office programs.

## 1.29 O365-CO-000027 Flash player activation must be disabled in all Office programs. (Automated)

Level: CAT II

Set the policy value for
Computer Configuration >> Administrative Templates >> MS Security Guide >>
Block Flash activation in Office documents >> Enabled >> Block all activation
to "Enabled"
(Block all activation).

## 1.30 O365-CO-000029 (Automated)

Level: CAT II

Set the policy value for
User Configuration >> Administrative Templates >> Microsoft Office 2016 >>
Privacy >> Trust Center >> "Allow the use of connected experiences in Office
that analyze content"
to "Disabled".

## 1.31 O365-CO-000030 (Automated)

Level: CAT II

Set the policy value for
User Configuration >> Administrative Templates >> Microsoft Office 2016 >>
Privacy >> Trust Center >> "Allow the use of connected experiences in Office
that download online content"
to "Disabled".

## 1.32 O365-CO-000031 (Automated)

Level: CAT II

Set the policy value for
User Configuration >> Administrative Templates >> Microsoft Office 2016 >>
Privacy >> Trust Center >> "Allow the use of additional optional connected
experiences in Office"
to "Disabled".

## 1.33 O365-EX-000001 Trusted Locations on the network must be disabled in Excel. (Automated)

Level: CAT II

Set the policy value for
User Configuration >> Administrative Templates >> Microsoft Excel 2016 >>
Excel Options >> Security >> Trust Center >> Trusted Locations "Allow Trusted
Locations on the network"
to "Disabled".

## 1.34 O365-EX-000002 VBA Macros not digitally signed must be blocked in Excel. (Automated)

Level: CAT II

Set the policy value for
User Configuration >> Administrative Templates >> Microsoft Excel 2016 >>
Excel Options >> Security >> Trust Center >> "Macro Notification Settings"
is set to "Enabled" and select "Disable VBA macros except digitally signed macros" from
the Options.

## 1.35 O365-EX-000003 Dynamic Data Exchange (DDE) server launch in Excel must be blocked. (Automated)

Level: CAT II

Set policy value for
User Configuration >> Administrative Templates >> Microsoft Excel 2016 >>
Excel Options >> Security >> Trust Center >> External Content >> Don't allow
Dynamic Data Exchange (DDE) server launch in Excel
to "Enabled".

## 1.36 O365-EX-000004 Dynamic Data Exchange (DDE) server lookup in Excel must be blocked. (Automated)

Level: CAT II

Set policy value for
User Configuration >> Administrative Templates >> Microsoft Excel 2016 >>
Excel Options >> Security >> Trust Center >> External Content >> Don't allow
Dynamic Data Exchange (DDE) server lookup in Excel
to "Enabled".

## 1.37 O365-EX-000005 Open/save of dBase III / IV format files must be blocked. (Automated)

Level: CAT II

Set the policy value for
User Configuration >> Administrative Templates >> Microsoft Excel 2016 >>
Excel Options >> Security >> Trust Center >> File Block Settings "dBase III /
IV files"
to "Enabled: Open/Save blocked, use open policy".

## 1.38 O365-EX-000007 Open/save of Excel 2 macrosheets and add-in files must be blocked. (Automated)

Level: CAT II

Set the policy value for
User Configuration >> Administrative Templates >> Microsoft Excel 2016 >>
Excel Options >> Security >> Trust Center >> File Block Settings "Excel 2
macrosheets and add-in files"
to "Enabled: Open/Save blocked, use open policy".

## 1.39 O365-EX-000006 Open/save of Dif and Sylk format files must be blocked. (Automated)

Level: CAT II

Set the policy value for
User Configuration >> Administrative Templates >> Microsoft Excel 2016 >>
Excel Options >> Security >> Trust Center >> File Block Settings "Dif and
Sylk files"
to "Enabled: Open/Save blocked, use open policy".

## 1.40 O365-EX-000008 Open/save of Excel 2 worksheets must be blocked. (Automated)

Level: CAT II

Set the policy value for
User Configuration >> Administrative Templates >> Microsoft Excel 2016 >>
Excel Options >> Security >> Trust Center >> File Block Settings "Excel 2
worksheets"
to "Enabled: Open/Save blocked, use open policy".

## 1.41 O365-EX-000009 Open/save of Excel 3 macrosheets and add-in files must be blocked. (Automated)

Level: CAT II

Set the policy value for
User Configuration >> Administrative Templates >> Microsoft Excel 2016 >>
Excel Options >> Security >> Trust Center >> File Block Settings "Excel 3
macrosheets and add-in files"
to "Enabled: Open/Save blocked, use open policy".

## 1.42 O365-EX-000010 Open/save of Excel 3 worksheets must be blocked. (Automated)

Level: CAT II

Set the policy value for
User Configuration >> Administrative Templates >> Microsoft Excel 2016 >>
Excel Options >> Security >> Trust Center >> File Block Settings "Excel 3
worksheets"
to "Enabled: Open/Save blocked, use open policy".

## 1.43 O365-EX-000011 Open/save of Excel 4 macrosheets and add-in files must be blocked. (Automated)

Level: CAT II

Set the policy value for
User Configuration >> Administrative Templates >> Microsoft Excel 2016 >>
Excel Options >> Security >> Trust Center >> File Block Settings "Excel 4
macrosheets and add-in files"
to "Enabled: Open/Save blocked, use open policy".

## 1.44 O365-EX-000012 Open/save of Excel 4 workbooks must be blocked. (Automated)

Level: CAT II

Set the policy value for User
Configuration >> Administrative Templates >> Microsoft Excel 2016 >> Excel
Options >> Security >> Trust Center >> File Block Settings "Excel 4
workbooks"
to "Enabled: Open/Save blocked, use open policy".

## 1.45 O365-EX-000013 Open/save of Excel 4 worksheets must be blocked. (Automated)

Level: CAT II

Set the policy value for
User Configuration >> Administrative Templates >> Microsoft Excel 2016 >>
Excel Options >> Security >> Trust Center >> File Block Settings "Excel 4
worksheets"
to "Enabled: Open/Save blocked, use open policy".

## 1.46 O365-EX-000014 Open/save of Excel 95 workbooks must be blocked. (Automated)

Level: CAT II

Set policy value for
User Configuration >> Administrative Templates >> Microsoft Excel 2016 >>
Excel Options >> Security >> Trust Center >> File Block Settings >> Excel 95
workbooks
to "Open/Save blocked, use open policy".

## 1.47 O365-EX-000015 Open/save of Excel 95-97 workbooks and templates must be blocked. (Automated)

Level: CAT II

Set the policy value for
User Configuration >> Administrative Templates >> Microsoft Excel 2016 >>
Excel Options >> Security >> Trust Center >> File Block Settings "Excel 95-97
workbooks and templates"
to "Open/Save blocked, use open policy".

## 1.48 O365-EX-000016 The default file block behavior must be set to not open blocked files in Excel. (Automated)

Level: CAT II

Set policy value for
User Configuration >> Administrative Templates >> Microsoft Excel 2016 >>
Excel Options >> Security >> Trust Center >> File Block Settings >> Set
default file block behavior
to "Enabled:Blocked files are not opened".

## 1.49 O365-EX-000017 Open/save of Web pages and Excel 2003 XML spreadsheets must be blocked. (Automated)

Level: CAT II

Set policy value for
User Configuration >> Administrative Templates >> Microsoft Excel 2016 >>
Excel Options >> Security >> Trust Center >> File Block Settings >> Web pages
and Excel 2003 XML spreadsheets
to "Open/Save blocked, use open policy".

## 1.50 O365-EX-000018 Extraction options must be blocked when opening corrupt Excel workbooks. (Automated)

Level: CAT II

Set policy value for
User Configuration >> Administrative Templates >> Microsoft Excel 2016 >>
Data Recovery >> Do not show data extraction options when opening corrupt
workbooks
to "Enabled".

## 1.51 O365-EX-000019 Updating of links in Excel must be prompted and not automatic. (Automated)

Level: CAT II

Set the policy value for
User Configuration >> Administrative Templates >> Microsoft Excel 2016 >>
Excel Options >> Advanced >> Ask to update automatic links
to "Enabled".

## 1.52 O365-EX-000020 Loading of pictures from Web pages not created in Excel must be disabled. (Automated)

Level: CAT II

Set policy value for
User Configuration >> Administrative Templates >> Microsoft Excel 2016 >>
Excel Options >> Advanced >> Web Options... >> General >> Load pictures from
Web pages not created in Excel
to "Disabled".

## 1.53 O365-EX-000021 AutoRepublish in Excel must be disabled. (Automated)

Level: CAT II

Set policy value for
User Configuration >> Administrative Templates >> Microsoft Excel 2016 >>
Excel Options >> Save >> Disable AutoRepublish
to "Enabled".

## 1.54 O365-EX-000022 AutoRepublish warning alert in Excel must be enabled. (Automated)

Level: CAT II

Set policy value for
User Configuration >> Administrative Templates >> Microsoft Excel 2016 >>
Excel Options >> Save >> Do not show AutoRepublish warning alert
to "Disabled".

## 1.55 O365-EX-000023 File extensions must be enabled to match file types in Excel. (Automated)

Level: CAT II

Set policy value for
User Configuration >> Administrative Templates >> Microsoft Excel 2016 >>
Excel Options >> Security >> Force file extension to match file type
to "Enabled" and select the option "Always match file type".

## 1.56 O365-EX-000024 Scan of encrypted macros in Excel Open XML workbooks must be enabled. (Automated)

Level: CAT II

Set policy value for
User Configuration >> Administrative Templates >> Microsoft Excel 2016 >>
Excel Options >> Security >> Scan encrypted macros in Excel Open XML
workbooks
to "Scan encrypted macros (default)".

## 1.57 O365-EX-000025 File validation in Excel must be enabled. (Automated)

Level: CAT II

Set policy value for
User Configuration >> Administrative Templates >> Microsoft Excel 2016 >>
Excel Options >> Security >> Turn off file validation
to "Disabled".

## 1.58 O365-EX-000026 WEBSERVICE Function Notification in Excel must be configured to disable all, with notifications. (Automated)

Level: CAT II

Set policy value for
User Configuration >> Administrative Templates >> Microsoft Excel 2016 >>
Excel Options >> Security >> WEBSERVICE Function Notification Settings
to "Enabled" and "Disable all with notification".

## 1.59 O365-EX-000027 Macros must be blocked from running in Excel files from the Internet. (Automated)

Level: CAT II

Set policy value for
User Configuration >> Administrative Templates >> Microsoft Excel 2016 >>
Excel Options >> Security >> Trust Center >> Block macros from running in
Office files from the Internet
to "Enabled".

## 1.60 O365-EX-000028 Trust Bar notification must be enabled for unsigned application add-ins in Excel and blocked. (Automated)

Level: CAT II

Set policy value for
User Configuration >> Administrative Templates >> Microsoft Excel 2016 >>
Excel Options >> Security >> Trust Center >> Disable Trust Bar Notification
for unsigned application add-ins and block them
to "Enabled".

## 1.61 O365-EX-000029 Untrusted Microsoft Query files must be blocked from opening in Excel. (Automated)

Level: CAT II

Set policy value for
User Configuration >> Administrative Templates >> Microsoft Excel 2016 >>
Excel Options >> Security >> Trust Center >> External Content >> Always
prevent untrusted Microsoft Query files
from opening to "Enabled".

## 1.62 O365-EX-000030 Untrusted database files must be opened in Excel in Protected View mode. (Automated)

Level: CAT II

Set policy value for
User Configuration >> Administrative Templates >> Microsoft Excel 2016 >>
Excel Options >> Security >> Trust Center >> Protected View >> Always open
untrusted database files in Protected View
to "Enabled".

## 1.63 O365-EX-000031 Files from Internet zone must be opened in Excel in Protected View mode. (Automated)

Level: CAT II

Set policy value for
User Configuration >> Administrative Templates >> Microsoft Excel 2016 >>
Excel Options >> Security >> Trust Center >> Protected View >> Do not open
files from the Internet zone in Protected View
to "Disabled".

## 1.64 O365-EX-000032 Files from unsafe locations must be opened in Excel in Protected View mode. (Automated)

Level: CAT II

Set policy value for
User Configuration >> Administrative Templates >> Microsoft Excel 2016 >>
Excel Options >> Security >> Trust Center >> Protected View >> Do not open
files in unsafe locations in Protected View
to "Disabled".

## 1.65 O365-EX-000033 Files failing file validation must be opened in Excel in Protected view mode and disallow edits. (Automated)

Level: CAT II

Set the policy value for
User Configuration >> Administrative Templates >> Microsoft Excel 2016 >>
Excel Options >> Security >> Trust Center >> Protected View >> Set document
behavior if file validation fails
to "Enabled: Open in Protected View".
Uncheck the "Allow edit" check box.

## 1.66 O365-EX-000034 File attachments from Outlook must be opened in Excel in Protected mode. (Automated)

Level: CAT II

Set policy value for
User Configuration >> Administrative Templates >> Microsoft Excel 2016 >>
Excel Options >> Security >> Trust Center >> Protected View >> Turn off
Protected View for attachments opened from Outlook
to "Disabled".

## 1.67 O365-LY-000001 The SIP security mode in Lync must be enabled. (Automated)

Level: CAT II

Set the policy value for
Computer Configuration >> Administrative Templates >> Skype for Business 2016
>> Microsoft Lync Feature Policies "Configure SIP security mode"
to "Enabled".

## 1.68 O365-LY-000002 The HTTP fallback for SIP connection in Lync must be disabled. (Automated)

Level: CAT II

Set the policy value for
Computer Configuration >> Administrative Templates >> Skype for Business 2016
>> Microsoft Lync Feature Policies "Disable HTTP fallback for SIP connection"
to "Enabled".

## 1.69 O365-OU-000001 The Exchange client authentication with Exchange servers must be enabled to use Kerberos Password Authentication. (Automated)

Level: CAT II

Set the policy value for
User Configuration >> Administrative Templates >> Microsoft Outlook 2016 >>
Account Settings >> Exchange >> Authentication with Exchange Server
to Kerberos Password Authentication.

## 1.70 O365-OU-000002 Outlook must use remote procedure call (RPC) encryption to communicate with Microsoft Exchange servers. (Automated)

Level: CAT II

Set the policy value for
User Configuration >> Administrative Templates >> Microsoft Outlook 2016 >>
Account Settings >> Exchange >> Enable RPC encryption
to "Enabled".

## 1.71 O365-OU-000003 Scripts associated with public folders must be prevented from execution in Outlook. (Automated)

Level: CAT II

Set the policy for
User Configuration >> Administrative Templates >> Microsoft Outlook 2016 >>
Outlook Options >> Other >> Advanced >> Do not allow Outlook object model
scripts to run for public folders
to "Enabled".

## 1.72 O365-OU-000004 Scripts associated with shared folders must be prevented from execution in Outlook. (Automated)

Level: CAT II

Set the policy for
User Configuration >> Administrative Templates >> Microsoft Outlook 2016 >>
Outlook Options >> Other >> Advanced >> Do not allow Outlook object model
scripts to run for shared folders
to "Enabled".

## 1.73 O365-OU-000005 Files dragged from an Outlook e-mail to the file system must be created in ANSI format. (Automated)

Level: CAT II

Set the policy value for
User Configuration >> Administrative Templates >> Microsoft Outlook 2016 >>
Outlook Options >> Other >> Advanced >> Use Unicode format when dragging e-
mail message
to file system to "Disabled".

## 1.74 O365-OU-000006 The junk email protection level must be set to No Automatic Filtering. (Manual)

Level: CAT II

In Outlook, click Home tab >> Delete group >> Junk >> Junk E-mail Options.
Set the Junk E-mail protection level to "No Automatic Filtering".

## 1.75 O365-OU-000007 Active X One-Off forms must only be enabled to load with Outlook Controls. (Automated)

Level: CAT II

Set the policy value for
User Configuration >> Administrative Templates >> Microsoft Outlook 2016 >>
Security >> Allow Active X One Off Forms to "Enabled"
"Load only Outlook Controls".

## 1.76 O365-OU-000008 Outlook must be configured to prevent users overriding attachment security settings. (Automated)

Level: CAT II

Set the policy value for
User Configuration >> Administrative Templates >> Microsoft Outlook 2016 >>
Security >> Prevent users from customizing attachment security settings
to "Enabled".

## 1.77 O365-OU-000009 Internet must not be included in Safe Zone for picture download in Outlook. (Automated)

Level: CAT II

Set the policy value for
User Configuration >> Administrative Templates >> Microsoft Outlook 2016 >>
Security >> Automatic Picture Download Settings >> Include Internet in Safe
Zones for Automatic Picture Download
to "Disabled".

## 1.78 O365-OU-000010 The Publish to Global Address List (GAL) button must be disabled in Outlook. (Automated)

Level: CAT II

Set the policy value for
User Configuration >> Administrative Templates >> Microsoft Outlook 2016 >>
Security >> Cryptography >> Do not display 'Publish to GAL' button
to "Enabled".

## 1.79 O365-OU-000011 The minimum encryption key length in Outlook must be at least 168. (Automated)

Level: CAT II

Set the policy value for
User Configuration >> Administrative Templates >> Microsoft Outlook 2016 >>
Security >> Cryptography >> Minimum encryption settings to "Enabled"
and a Minimum key size (in bits) of "168" or above.

## 1.80 O365-OU-000012 The warning about invalid digital signatures must be enabled to warn Outlook users. (Automated)

Level: CAT II

Set the policy value for
User Configuration >> Administrative Templates >> Microsoft Outlook 2016 >>
Security >> Cryptography >> Signature Warning
to "Enabled" "Always warn about invalid signatures".

## 1.81 O365-OU-000013 Outlook must be configured to allow retrieving of Certificate Revocation Lists (CRLs) always when online. (Automated)

Level: CAT II

Set the policy value for
User Configuration >> Administrative Templates >> Microsoft Outlook 2016 >>
Security >> Cryptography >> Signature Status dialog box >> Retrieving CRLs
(Certificate Revocation Lists)
to "Enabled" "When online always retrieve the CRL".

## 1.82 O365-OU-000014 The Outlook Security Mode must be enabled to always use the Outlook Security Group Policy. (Automated)

Level: CAT II

Set the policy value for
User Configuration >> Administrative Templates >> Microsoft Outlook 2016 >>
Security >> Security Form Settings >> Outlook Security Mod
to "Enabled (Use Outlook Security Group Policy)".

## 1.83 O365-OU-000015 The ability to demote attachments from Level 2 to Level 1 must be disabled. (Automated)

Level: CAT II

Set the policy value for
User Configuration >> Administrative Templates >> Microsoft Outlook 2016 >>
Security >> Security Form Settings >> Attachment Security >> Allow users to
demote attachments
to Level 2 to "Disabled".

## 1.84 O365-OU-000016 The display of Level 1 attachments must be disabled in Outlook. (Automated)

Level: CAT II

Set the policy value for
User Configuration >> Administrative Templates >> Microsoft Outlook 2016 >>
Security >> Security Form Settings >> Attachment Security "Display Level 1
attachments"
to "Disabled".

## 1.85 O365-OU-000017 Level 1 file attachments must be blocked from being delivered. (Automated)

Level: CAT II

Set the policy value for
User Configuration >> Administrative Templates >> Microsoft Outlook 2016 >>
Security >> Security Form Settings >> Attachment Security >> Remove file
extensions blocked as Level 1
to "Disabled".

## 1.86 O365-OU-000018 Level 2 file attachments must be blocked from being delivered. (Automated)

Level: CAT II

Set the policy value for
User Configuration >> Administrative Templates >> Microsoft Outlook 2016 >>
Security >> Security Form Settings >> Attachment Security >> Remove file
extensions blocked as Level 2
to "Disabled".

## 1.87 O365-OU-000019 Outlook must be configured to not run scripts in forms in which the script and the layout are contained within the message. (Automated)

Level: CAT II

Set the policy value for
User Configuration >> Administrative Templates >> Microsoft Outlook 2016 >>
Security >> Security Form Settings >> Custom Form Security "Allow scripts in
one-off Outlook forms"
to "Disabled".

## 1.88 O365-OU-000020 When a custom action is executed that uses the Outlook object model, Outlook must automatically deny it. (Automated)

Level: CAT II

Set the policy value for
User Configuration >> Administrative Templates >> Microsoft Outlook 2016 >>
Security >> Security Form Settings >> Custom Form Setting >> Set Outlook
object model custom actions execution prompt
to "Enabled" and select "Automatically Deny".

## 1.89 O365-OU-000021 When an untrusted program attempts to programmatically access an Address Book using the Outlook object model, Outlook must automatically deny it. (Automated)

Level: CAT II

Set the policy value for
User Configuration >> Administrative Templates >> Microsoft Outlook 2016 >>
Security >> Security Form Settings >> Programmatic Security >> Configure
Outlook object model prompt when accessing an address book
to "Enabled (Automatically Deny)".

## 1.90 O365-OU-000022 When a user designs a custom form in Outlook and attempts to bind an Address Information field to a combination or formula custom field, Outlook must automatically deny it. (Automated)

Level: CAT II

Set the policy value for
User Configuration >> Administrative Templates >> Microsoft Outlook 2016 >>
Security >> Security Form Settings >> Programmatic Security >> Configure
Outlook object model prompt When accessing the Formula property of a
UserProperty object
to "Enabled (Automatically Deny)".

## 1.91 O365-OU-000023 When an untrusted program attempts to use the Save As command to programmatically save an item, Outlook must automatically deny it. (Automated)

Level: CAT II

Set the policy value for
User Configuration >> Administrative Templates >> Microsoft Outlook 2016 >>
Security >> Security Form Settings >> Programmatic Security >> Configure
Outlook object model prompt when executing Save A
to "Enabled (Automatically Deny)".

## 1.92 O365-OU-000024 When an untrusted program attempts to gain access to a recipient field, such as the, To: field, using the Outlook object model, Outlook must automatically deny it. (Automated)

Level: CAT II

Set the policy value for
User Configuration >> Administrative Templates >> Microsoft Outlook 2016 >>
Security >> Security Form Settings >> Programmatic Security >> Configure
Outlook object model prompt when reading address information
to "Enabled (Automatically Deny)".

## 1.93 O365-OU-000025 When an untrusted program attempts to programmatically send e-mail in Outlook using the Response method of a task or meeting request, Outlook must automatically deny it. (Automated)

Level: CAT II

Set the policy value for
User Configuration >> Administrative Templates >> Microsoft Outlook 2016 >>
Security >> Security Form Settings >> Programmatic Security >> Configure
Outlook object model prompt when responding to meeting and task requests
to "Enabled (Automatically Deny)".

## 1.94 O365-OU-000026 When an untrusted program attempts to send e-mail programmatically using the Outlook object model, Outlook must automatically deny it. (Automated)

Level: CAT II

Set the policy value for
User Configuration >> Administrative Templates >> Microsoft Outlook 2016 >>
Security >> Security Form Settings >> Programmatic Security >> Configure
Outlook object model prompt when sending mail
to "Enabled (Automatically Deny)".

## 1.95 O365-OU-000027 Outlook must be configured to not allow hyperlinks in suspected phishing messages. (Automated)

Level: CAT II

Set the policy value for
User Configuration >> Administrative Templates >> Microsoft Outlook 2016 >>
Security >> Trust Center "Allow hyperlinks in suspected phishing e-mail
messages"
to "Disabled".

## 1.96 O365-OU-000028 The Security Level for macros in Outlook must be configured to Warn for signed and disable unsigned. (Automated)

Level: CAT II

Set the policy value for
User Configuration >> Administrative Templates >> Microsoft Outlook 2016 >>
Security >> Trust Center >> Security setting for macros
must to "Enabled: Warn for signed, disable unsigned".

## 1.97 O365-PR-000001 Trusted Locations on the network must be disabled in Project. (Automated)

Level: CAT II

Set the policy value for
User Configuration >> Administrative Templates >> Microsoft Project 2016 >>
Project Options >> Security >> Trust Center >> Allow Trusted Locations on the
network
to "Disabled".

## 1.98 O365-PR-000002 Project must automatically disable unsigned add-ins without informing users. (Automated)

Level: CAT II

Set the policy value for
User Configuration >> Administrative Templates >> Microsoft Project 2016 >>
Project Options >> Security >> Trust Center >> "Disable Trust Bar
Notification for unsigned application add-ins and block them"
to "Enabled".

## 1.99 O365-PR-000003 VBA Macros not digitally signed must be blocked in Project. (Automated)

Level: CAT II

Set the policy value for
User Configuration >> Administrative Templates >> Microsoft Project 2016 >>
Project Options >> Security >> Trust Center >> VBA Macro Notification
Settings
to "Enabled" "Disable all except digitally signed macros".

## 1.100 O365-PT-000001 VBA Macros not digitally signed must be blocked in PowerPoint. (Automated)

Level: CAT II

Set the policy value for
User Configuration >> Administrative Templates >> Microsoft PowerPoint 2016
>> PowerPoint Options >> Security >> Trust Center >> VBA Macro Notification
Settings
to "Enabled" "Disable all except digitally signed macros".

## 1.101 O365-PT-000002 The ability to run programs from PowerPoint must be disabled. (Automated)

Level: CAT II

Set the policy value for
User Configuration >> Administrative Templates >> Microsoft PowerPoint 2016
>> PowerPoint Options >> Security >> Run Programs
to "Enabled" "Disable (do not run any programs)".

## 1.102 O365-PT-000003 Open/Save of PowerPoint 97-2003 presentations, shows, templates, and add-in files must be blocked. (Automated)

Level: CAT II

Set the policy value for
User Configuration >> Administrative Templates >> Microsoft PowerPoint 2016
>> PowerPoint Options >> Security >> Trust Center >> File Block Settings >>
PowerPoint 97-2003 presentations, shows, templates and add-in files
to "Enabled" "Open/Save blocked, use open policy".

## 1.103 O365-PT-000004 The default file block behavior must be set to not open blocked files in PowerPoint. (Automated)

Level: CAT II

Set the policy value for
User Configuration >> Administrative Templates >> Microsoft PowerPoint 2016
>> PowerPoint Options >> Security >> Trust Center >> File Block Settings "Set
default file block behavior"
to "Enabled: Blocked files are not opened".

## 1.104 O365-PT-000005 Encrypted macros in PowerPoint Open XML presentations must be scanned. (Automated)

Level: CAT II

Set the policy value for
User Configuration >> Administrative Templates >> Microsoft PowerPoint 2016
>> PowerPoint Options >> Security "Scan encrypted macros in PowerPoint Open
XML presentations"
to "Enabled" and "Scan encrypted macros".

## 1.105 O365-PT-000006 File validation in PowerPoint must be enabled. (Automated)

Level: CAT II

Set the policy value for
User Configuration >> Administrative Templates >> Microsoft PowerPoint 2016
>> PowerPoint Options >> Security "Turn off file validation"
to "Disabled".

## 1.106 O365-PT-000007 Macros from the Internet must be blocked from running in PowerPoint. (Automated)

Level: CAT II

Set the policy value for
User Configuration >> Administrative Templates >> Microsoft PowerPoint 2016
>> PowerPoint Options >> Security >> Trust Center "Block macros from running
in Office files from the Internet"
to "Enabled".

## 1.107 O365-PT-000008 Unsigned add-ins in PowerPoint must be blocked with no Trust Bar Notification to the user. (Automated)

Level: CAT II

Set the policy value for
User Configuration >> Administrative Templates >> Microsoft PowerPoint 2016
>> PowerPoint Options >> Security >> Trust Center "Disable Trust Bar
Notification for unsigned application add-ins and block them"
to "Enabled".

## 1.108 O365-PT-000009 Files downloaded from the Internet must be opened in Protected view in PowerPoint. (Automated)

Level: CAT II

Set the policy value for
User Configuration >> Administrative Templates >> Microsoft PowerPoint 2016
>> PowerPoint Options >> Security >> Trust Center >> Protected View "Do not
open files from the Internet zone in Protected View"
to "Disabled".

## 1.109 O365-PT-000010 PowerPoint attachments opened from Outlook must be in Protected View. (Automated)

Level: CAT II

Set the policy value for
User Configuration >> Administrative Templates >> Microsoft PowerPoint 2016
>> PowerPoint Options >> Security >> Trust Center >> Protected View "Turn off
Protected View for attachments opened from Outlook"
to "Disabled".

## 1.110 O365-PT-000011 Files in unsafe locations must be opened in Protected view in PowerPoint. (Automated)

Level: CAT II

Set the policy value for
User Configuration >> Administrative Templates >> Microsoft PowerPoint 2016
>> PowerPoint Options >> Security >> Trust Center >> Protected View "Do not
open files in unsafe locations in Protected View"
to "Disabled".

## 1.111 O365-PT-000012 If file validation fails, files must be opened in Protected view in PowerPoint with ability to edit disabled. (Automated)

Level: CAT II

Set the policy value for
User Configuration >> Administrative Templates >> Microsoft PowerPoint 2016
>> PowerPoint Options >> Security >> Trust Center >> Protected View >> Set
document behavior if file validation fails
to "Enabled: Open in Protected View".
Uncheck the "Allow edit" check box.

## 1.112 O365-PT-000013 The use of network locations must be ignored in PowerPoint. (Automated)

Level: CAT II

Set the policy value for
User Configuration >> Administrative Templates >> Microsoft PowerPoint 2016
>> PowerPoint Options >> Security >> Trust Center >> Trusted Locations "Allow
Trusted Locations on the network"
to "Disabled".

## 1.113 O365-PU-000001 Publisher must be configured to prompt the user when another application programmatically opens a macro. (Automated)

Level: CAT II

Set the policy value for
User Configuration >> Administrative Templates >> Microsoft Publisher 2016 >>
Security >> Publisher Automation Security Level
to "Enabled" "By UI (prompted)"

## 1.114 O365-PU-000002 Publisher must automatically disable unsigned add-ins without informing users. (Automated)

Level: CAT II

Set the policy value for
User Configuration >> Administrative Templates >> Microsoft Publisher 2016 >>
Security >> Trust Center >> Disable Trust Bar Notification for unsigned
application add-ins
to "Enabled".

## 1.115 O365-PU-000003 Publisher must disable all unsigned VBA macros. (Automated)

Level: CAT II

Set the policy value for
User Configuration >> Administrative Templates >> Microsoft Publisher 2016 >>
Security >> Trust Center >> VBA Macro Notification Settings >> VBA Macro
Notification Settings
must be set to "Enabled" and "Disable all except digitally signed macros".

## 1.116 O365-VI-000001 VBA Macros not digitally signed must be blocked in Visio. (Automated)

Level: CAT II

Set the policy value for
User Configuration >> Administrative Templates/Microsoft Visio 2016 >> Visio
Options >> Security >> Trust Center >> VBA Macro Notification Settings
to "Enabled" and select "Disable all except digitally signed macros".

## 1.117 O365-VI-000002 Trusted Locations on the network must be disabled in Visio. (Automated)

Level: CAT II

Set the policy value for
User Configuration >> Administrative Templates >> Microsoft Visio 2016 >>
Visio Options >> Security >> Trust Center >> Allow Trusted Locations on the
network
to "Disabled".

## 1.118 O365-VI-000003 Visio must automatically disable unsigned add-ins without informing users. (Automated)

Level: CAT II

Set the policy value for
User Configuration >> Administrative Templates >> Microsoft Visio 2016 >>
Visio Options >> Security >> Trust Center >> Disable Trust Bar Notification
for unsigned application add-ins and block them
to Enabled.

## 1.119 O365-VI-000004 Visio 2000-2002 Binary Drawings, Templates and Stencils must be blocked. (Automated)

Level: CAT II

Set the policy value for
User Configuration >> Administrative Templates >> Microsoft Visio 2016 >>
Visio Options >> Security >> Trust Center >> File Block Settings "Visio 2000-
2002 Binary Drawings, Templates and Stencils"
to "Enabled" and "Open/Save blocked".

## 1.120 O365-VI-000005 Visio 2003-2010 Binary Drawings, Templates and Stencils must be blocked. (Automated)

Level: CAT II

Set the policy value for
User Configuration >> Administrative Templates >> Microsoft Visio 2016 >>
Visio Options >> Security >> Trust Center >> File Block Settings "Visio 2003-
2010 Binary Drawings, Templates and Stencils"
to "Enabled" and "Open/Save blocked".

## 1.121 O365-VI-000006 Visio 5.0 or earlier Binary Drawings, Templates and Stencils must be blocked. (Automated)

Level: CAT II

Set the policy value for
User Configuration >> Administrative Templates >> Microsoft Visio 2016 >>
Visio Options >> Security >> Trust Center >> File Block Settings "Visio 5.0
or earlier Binary Drawings, Templates and Stencils"
to "Enabled" and "Open/Save blocked".

## 1.122 O365-VI-000007 Macros must be blocked from running in Visio files from the Internet. (Automated)

Level: CAT II

Set the policy value for
User Configuration >> Administrative Templates >> Microsoft Visio 2016 >>
Visio Options >> Security >> Trust Center >> Block macros from running in
Office files from the Internet
to "Enabled".

## 1.123 O365-WD-000001 Word must automatically disable unsigned add-ins without informing users. (Automated)

Level: CAT II

Set the policy value for
User Configuration >> Administrative Templates >> Microsoft Word 2016 >> Word
Options >> Security >> Trust Center >> Disable Trust Bar Notification for
unsigned application add-ins and block them
to "Enabled".

## 1.124 O365-WD-000002 In Word, encrypted macros must be scanned. (Automated)

Level: CAT II

Set the policy value for
User Configuration >> Administrative Templates >> Microsoft Word 2016 >> Word
Options >> Security >> Trust Center >> Scan encrypted macros in Word Open XML
documents
to "Enabled" "Scan encrypted macros (default)".

## 1.125 O365-WD-000003 Files downloaded from the Internet must be opened in Protected view in Word. (Automated)

Level: CAT II

Set the policy setting,
User Configuration >> Administrative Templates >> Microsoft Word 2016 >> Word
Options >> Security >> Trust Center >> Protected View >> Do not open files
from the Internet zone in Protected View
to "Disabled".

## 1.126 O365-WD-000004 Files located in unsafe locations must be opened in Protected view in Word. (Automated)

Level: CAT II

Set the policy setting,
User Configuration >> Administrative Templates >> Microsoft Word 2016 >> Word
Options >> Security >> Trust Center >> Protected View >> Do not open files in
unsafe locations in Protected View
to "Disabled".

## 1.127 O365-WD-000005 If file validation fails, files must be opened in Protected view in Word with ability to edit disabled. (Automated)

Level: CAT II

Set the policy value for
User Configuration >> Administrative Templates >> Microsoft Word 2016 >> Word
Options >> Security >> Trust Center >> Protected View >> Set document
behavior if file validation fails
to "Enabled: Open in Protected View".
Uncheck the "Allow edit" check box.

## 1.128 O365-WD-000006 Word attachments opened from Outlook must be in Protected View. (Automated)

Level: CAT II

Set policy value for
User Configuration >> Administrative Templates >> Microsoft Word 2016 >> Word
Options >> Security>> Trust Center>> Protected View >> Turn off Protected
View for attachments opened from Outlook
to "Disabled".

## 1.129 O365-WD-000007 The default file block behavior must be set to not open blocked files in Word. (Automated)

Level: CAT II

Set the policy value for
User Configuration >> Administrative Templates >> Microsoft Word 2016 >> Word
Options >> Security >> Trust Center >> File Block Settings "Set default file
block behavior"
to "Enabled: Blocked files are not opened".

## 1.130 O365-WD-000008 Open/Save of Word 2 and earlier binary documents and templates must be blocked. (Automated)

Level: CAT II

Set the policy value for
User Configuration >> Administrative Templates >> Microsoft Word 2016 >> Word
Options >> Security >> Trust Center >> File Block Settings "Word 2 and
earlier binary documents and templates"
to "Enabled: Open/Save blocked, use open policy".

## 1.131 O365-WD-000009 Open/Save of Word 2000 binary documents and templates must be blocked. (Automated)

Level: CAT II

Set the policy value for
User Configuration >> Administrative Templates >> Microsoft Word 2016 >> Word
Options >> Security >> Trust Center >> File Block Settings "Word 2000 binary
documents and templates"
to "Enabled: Open/Save blocked, use open policy".

## 1.132 O365-WD-000010 Open/Save of Word 2003 binary documents and templates must be blocked. (Automated)

Level: CAT II

Set the policy value for
User Configuration >> Administrative Templates >> Microsoft Word 2016 >> Word
Options >> Security >> Trust Center >> File Block Settings "Word 2003 binary
documents and templates"
to "Enabled: Open/Save blocked, use open policy".

## 1.133 O365-WD-000011 Open/Save of Word 2007 and later binary documents and templates must be blocked. (Automated)

Level: CAT II

Set the policy value for
User Configuration >> Administrative Templates >> Microsoft Word 2016 >> Word
Options >> Security >> Trust Center >> File Block Settings "Word 2007 and
later binary documents and templates"
to "Enabled: Open/Save blocked, use open policy".

## 1.134 O365-WD-000012 Open/Save of Word 6.0 binary documents and templates must be blocked. (Automated)

Level: CAT II

Set the policy value for
User Configuration >> Administrative Templates >> Microsoft Word 2016 >> Word
Options >> Security >> Trust Center >> File Block Settings "Word 6.0 binary
documents and templates"
to "Enabled: Open/Save blocked, use open policy".

## 1.135 O365-WD-000013 Open/Save of Word 95 binary documents and templates must be blocked. (Automated)

Level: CAT II

Set the policy value for
User Configuration >> Administrative Templates >> Microsoft Word 2016 >> Word
Options >> Security >> Trust Center >> File Block Settings "Word 95 binary
documents and templates"
to "Enabled: Open/Save blocked, use open policy".

## 1.136 O365-WD-000014 Open/Save of Word 97 binary documents and templates must be blocked. (Automated)

Level: CAT II

Set the policy value for
User Configuration >> Administrative Templates >> Microsoft Word 2016 >> Word
Options >> Security >> Trust Center >> File Block Settings "Word 97 binary
documents and templates"
to "Enabled: Open/Save blocked, use open policy".

## 1.137 O365-WD-000015 Open/Save of Word XP binary documents and templates must be blocked. (Automated)

Level: CAT II

Set the policy value for
User Configuration >> Administrative Templates >> Microsoft Word 2016 >> Word
Options >> Security >> Trust Center >> File Block Settings "Word XP binary
documents and templates"
to "Enabled: Open/Save blocked, use open policy".

## 1.138 O365-WD-000016 In Word, macros must be blocked from running, even if Enable all macros is selected in the Macro Settings section of the Trust Center. (Automated)

Level: CAT II

Set the policy value for
User Configuration >> Administrative Templates >> Microsoft Word 2016 >> Word
Options >> Security >> Trust Center "Block macros from running in Office
files from the Internet"
to "Enabled".

## 1.139 O365-WD-000017 Trusted Locations on the network must be disabled in Word. (Automated)

Level: CAT II

Set the policy value for
User Configuration >> Administrative Templates >> Microsoft Word 2016 >> Word
Options >> Security >> Trust Center >> Trusted Locations >> Allow Trusted
Locations on the network
to "Disabled".

## 1.140 O365-WD-000018 VBA Macros not digitally signed must be blocked in Word. (Automated)

Level: CAT II

Set the policy value for User Configuration >> Administrative Templates >> Microsoft
Word 2016 >> Security >> Trust Center >> "VBA macro Notification Settings" to
"Enabled" and "Disable all except digitally signed macros" from the Options.

## 1.141 O365-WD-000019 File validation in Word must be enabled. (Automated)

Level: CAT II

Set policy value for
User Configuration >> Administrative Templates >> Microsoft Word 2016 >> Word
Options >> Security >> Turn off file validation
to "Disabled".

## 1.142 O365-CO-000032 (Automated)

Level: CAT II

Set the policy value for
User Configuration >> Administrative Templates >> Microsoft Office 2016 >>
Privacy >> Trust Center >> "Allow the use of connected experiences in Office"
to "Disabled".
