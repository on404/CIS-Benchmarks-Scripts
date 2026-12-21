# Remediation steps - CIS Microsoft Intune for Office Benchmark v1.1.0

The scripts in this folder set registry values. This file has the steps for every recommendation, including password policy, user rights, audit policy and the other settings the scripts leave out.

## 1.1.1.1 Ensure 'Block Flash activation in Office documents' is set to 'Enabled: Block all activation' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled: Block all activation.
Administrative Templates\MS Security Guide\Block Flash activation in Office
documents

## 1.1.1.2 Ensure 'Restrict legacy JScript execution for Office' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled: 69632 for each application listed.
Administrative Templates\MS Security Guide\Restrict legacy JScript execution
for Office

## 1.2.5.1.1 Ensure 'Add-on Management' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to `Enabled: check all applications':
Microsoft Office 2016 (Machine)\Security Settings\IE Security\Add-on
Management

## 1.2.5.1.2 Ensure 'Bind to object' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled: check all applications:
Microsoft Office 2016 (Machine)\Security Settings\IE Security\Bind to Object

## 1.2.5.1.3 Ensure 'Consistent Mime Handling' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled: check all applications:
Microsoft Office 2016 (Machine)\Security Settings\IE Security\Consistent Mime
Handling

## 1.2.5.1.4 Ensure 'Disable user name and password' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled: check all applications:
Microsoft Office 2016 (Machine)\Security Settings\IE Security\Disable User
Name and Password

## 1.2.5.1.5 Ensure 'Information Bar' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled: check all applications:
Microsoft Office 2016 (Machine)\Security Settings\IE Security\Information Bar

## 1.2.5.1.6 Ensure 'Local Machine Zone Lockdown Security' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled: check all applications:
Microsoft Office 2016 (Machine)\Security Settings\IE Security\Local Machine
Zone Lockdown Security

## 1.2.5.1.7 Ensure 'Mime Sniffing Safety Feature' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled: check all applications:
Microsoft Office 2016 (Machine)\Security Settings\IE Security\Mime Sniffing
Safety Feature

## 1.2.5.1.8 Ensure 'Navigate URL' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled: check all applications:
Microsoft Office 2016 (Machine)\Security Settings\IE Security\Navigate URL

## 1.2.5.1.9 Ensure 'Object Caching Protection' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled: check all applications:
Microsoft Office 2016 (Machine)\Security Settings\IE Security\Object Caching
Protection

## 1.2.5.1.10 Ensure 'Protection From Zone Elevation' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled: Check all applications:
Microsoft Office 2016 (Machine)\Security Settings\IE Security\Protection From
Zone Elevation

## 1.2.5.1.11 Ensure 'Restrict ActiveX Install' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled: Check all applications:
Microsoft Office 2016 (Machine)\Security Settings\IE Security\Restrict
ActiveX Install

## 1.2.5.1.12 Ensure 'Restrict File Download' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled: Check all applications:
Microsoft Office 2016 (Machine)\Security Settings\IE Security\Restrict File
Download

## 1.2.5.1.13 Ensure 'Saved from URL' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled: Check all applications:
Microsoft Office 2016 (Machine)\Security Settings\IE Security\Saved from URL

## 1.2.5.1.14 Ensure 'Scripted Window Security Restrictions' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled: Check all applications:
Microsoft Office 2016 (Machine)\Security Settings\IE Security\Scripted Window
Security Restrictions

## 1.2.6.1 Ensure 'Enable Automatic Updates' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled.
Microsoft Office 2016 (Machine)\Updates\Enable Automatic Updates

## 1.2.6.2 Ensure 'Hide option to enable or disable updates' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled.
Microsoft Office 2016 (Machine)\Updates\Hide option to enable or disable
updates

## 2.1.1.3.2.1.1 Ensure 'Allow Trusted Locations on the network' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Disabled.
Microsoft Access 2016\Application Settings\Security\Trust Center\Trusted
Locations\Allow Trusted Locations on the network

## 2.1.1.3.2.1.2 Ensure 'Disable all trusted locations' is set to 'Enabled' (Automated)

Level: L2

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled.
Microsoft Access 2016\Application Settings\Security\Trust Center\Trusted
Locations\Disable all trusted locations

## 2.1.1.3.2.2 Ensure 'Block macros from running in Office files from the internet' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled.
Microsoft Access 2016\Application Settings\Security\Trust Center\Block macros
from running in Office files from the internet

## 2.1.1.3.2.3 Ensure 'Disable Trust Bar Notification for unsigned application add-ins and block them' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled.
Microsoft Access 2016\Application Settings\Security\Trust Center\Disable
Trust Bar Notification for unsigned application add-ins and block them

## 2.1.1.3.2.4 Ensure 'Require that application add-ins are signed by Trusted Publisher' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled.
Microsoft Access 2016\Application Settings\Security\Trust Center\Require that
application add-ins are signed by Trusted Publisher

## 2.1.1.4.1.1 Ensure 'Underline hyperlinks' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled.
Microsoft Access 2016\Application Settings\Web Options...\General\Underline
hyperlinks

## 2.1.4.1 Ensure 'Default file format' is set to 'Enabled: Access 2007' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled: Access 2007.
Microsoft Access 2016\Miscellaneous\Default file format

## 2.1.4.2 Ensure 'Do not prompt to convert older databases' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Disabled.
Microsoft Access 2016\Miscellaneous\Do not prompt to convert older databases

## 2.1.5.1 Ensure 'Modal Trust Decision Only' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Disabled.
Microsoft Access 2016\Tools | Security\Modal Trust Decision Only

## 2.2.2.1 Ensure 'Do not show data extraction options when opening corrupt workbooks' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled:
Microsoft Excel 2016\Data Recovery\Do Not Show Data Extraction Options When
Opening Corrupt Workbooks

## 2.2.4.1.1.1 Ensure 'Load Pictures from Web pages not created in Excel' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Disabled.
Microsoft Excel 2016\Excel Options\Advanced\General\Load Pictures from Web
Pages Not Created in Excel

## 2.2.4.1.2 Ensure 'Ask to update automatic links' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled:
Microsoft Excel 2016\Excel Options\Advanced\Ask to Update Automatic Links

## 2.2.4.2.1 Ensure 'Internet and network paths as hyperlinks' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Disabled:
Microsoft Excel 2016\Excel Options\Autocorrect Options\Internet and Network
Paths as Hyperlinks

## 2.2.4.6.1 Ensure 'Default file format' is set to 'Enabled: Excel Workbook (*.xlsx)' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled: Excel Workbook (*.xlsx):
Microsoft Excel 2016\Excel Options\Save\Default File Format

## 2.2.4.6.2 Ensure 'Disable AutoRepublish' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled:
Microsoft Excel 2016\Excel Options\Save\Disable AutoRepublish

## 2.2.4.6.3 Ensure 'Do not show AutoRepublish warning alert' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Disabled:
Microsoft Excel 2016\Excel Options\Save\Do Not Show AutoRepublish Warning
Alert

## 2.2.4.7.2.1.1 Ensure 'Always prevent untrusted Microsoft Query files from opening' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled.
Microsoft Excel 2016\Excel Options\Security\Trust Center\External
Content\Always prevent untrusted Microsoft Query files from opening

## 2.2.4.7.2.1.2 Ensure 'Don’t allow Dynamic Data Exchange (DDE) server launch in Excel' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled.
Microsoft Excel 2016\Excel Options\Security\Trust Center\External
Content\Don’t allow Dynamic Data Exchange (DDE) server launch in Excel

## 2.2.4.7.2.1.3 Ensure 'Don’t allow Dynamic Data Exchange (DDE) server lookup in Excel' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled.
Microsoft Excel 2016\Excel Options\Security\Trust Center\External
Content\Don’t allow Dynamic Data Exchange (DDE) server lookup in Excel

## 2.2.4.7.2.2.1 Ensure 'dBase III /IV files' is set to 'Enable: Open/Save blocked, use open policy' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled: Open/Save blocked, use open policy.
Microsoft Excel 2016\Excel Options\Security\Trust Center\File Block
Settings\dBase III /IV Files

## 2.2.4.7.2.2.2 Ensure 'Dif and Sylk files' is set to 'Enabled: Open/Save blocked, use open policy' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled: Open/Save blocked, use open policy.
Microsoft Excel 2016\Excel Options\Security\Trust Center\File Block
Settings\Dif and Sylk Files

## 2.2.4.7.2.2.3 Ensure 'Excel 2 macrosheets and add-in files' is set to 'Enabled: Open/Save blocked, use open policy' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled: Open/Save blocked, use open policy.
Microsoft Excel 2016\Excel Options\Security\Trust Center\File Block
Settings\Excel 2 Macrosheets and Add-in Files

## 2.2.4.7.2.2.4 Ensure 'Excel 2 worksheets' is set to 'Enabled: Open/Save blocked, use open policy' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled: Open/Save blocked, use open policy.
Microsoft Excel 2016\Excel Options\Security\Trust Center\File Block
Settings\Excel 2 Worksheets

## 2.2.4.7.2.2.5 Ensure 'Excel 3 macrosheets and add-in files' is set to 'Enabled: Open/Save blocked, use open policy' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled: Open/Save blocked, use open policy.
Microsoft Excel 2016\Excel Options\Security\Trust Center\File Block
Settings\Excel 3 Macrosheets and Add-in Files

## 2.2.4.7.2.2.6 Ensure 'Excel 3 worksheets' is set to 'Enabled: Open/Save blocked, use open policy' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled: Open/Save blocked, use open policy.
Microsoft Excel 2016\Excel Options\Security\Trust Center\File Block
Settings\Excel 3 Worksheets

## 2.2.4.7.2.2.7 Ensure 'Excel 4 macrosheets and add-in files' is set to 'Enabled: Open/Save blocked, use open policy' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled: Open/Save blocked, use open policy.
Microsoft Excel 2016\Excel Options\Security\Trust Center\File Block
Settings\Excel 4 macrosheets and add-in Files

## 2.2.4.7.2.2.8 Ensure 'Excel 4 workbooks' is set to 'Enabled: Open/Save blocked, use open policy' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled: Open/Save blocked, use open policy.
Microsoft Excel 2016\Excel Options\Security\Trust Center\File Block
Settings\Excel 4 Workbooks

## 2.2.4.7.2.2.9 Ensure 'Excel 4 worksheets' is set to 'Enabled: Open/Save blocked, use open policy' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled: Open/Save blocked, use open policy.
Microsoft Excel 2016\Excel Options\Security\Trust Center\File Block
Settings\Excel 4 Worksheets

## 2.2.4.7.2.2.10 Ensure 'Excel 95 workbooks' is set to 'Enabled: Open/Save Blocked, Use Open Policy' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled: Open/Save blocked, use open policy.
Microsoft Excel 2016\Excel Options\Security\Trust Center\File Block
Settings\Excel 95 Workbooks

## 2.2.4.7.2.2.11 Ensure 'Excel 95-97 workbooks and templates' is set to 'Enabled: Open/Save Blocked, Use Open Policy' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled: Open/Save blocked, use open policy.
Microsoft Excel 2016\Excel Options\Security\Trust Center\File Block
Settings\Excel 95-97 Workbooks and Templates

## 2.2.4.7.2.2.12 Ensure 'Excel 97-2003 workbooks and templates' is set to 'Enabled: Open/Save Blocked, Use Open Policy' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled: Open/Save blocked, use open policy.
Microsoft Excel 2016\Excel Options\Security\Trust Center\File Block
Settings\Excel 97-2003 workbooks and templates

## 2.2.4.7.2.2.13 Ensure 'Set default file block behavior' is set to 'Enabled: Blocked files are not opened' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled: Blocked files are not opened.
Microsoft Excel 2016\Excel Options\Security\Trust Center\File Block
Settings\Set Default File Block Behavior

## 2.2.4.7.2.2.14 Ensure 'Web pages and Excel 2003 XML spreadsheets' is set to 'Enabled: Open/Save blocked, use open policy' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled: Open/Save blocked, use open policy.
Microsoft Excel 2016\Excel Options\Security\Trust Center\File Block
Settings\Web Pages and Excel 2003 XML Spreadsheets

## 2.2.4.7.2.3.1 Ensure 'Always open untrusted database files in Protected View' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled.
Microsoft Excel 2016\Excel Options\Security\Trust Center\Protected
View\Always open untrusted database files in Protected View

## 2.2.4.7.2.3.2 Ensure 'Do not open files from the internet zone in Protected View' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Disabled.
Microsoft Excel 2016\Excel Options\Security\Trust Center\Protected View\Do
not open files from the internet zone in Protected View

## 2.2.4.7.2.3.3 Ensure 'Do not open files in unsafe locations in Protected View' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Disabled.
Microsoft Excel 2016\Excel Options\Security\Trust Center\Protected View\Do
Not Open Files in Unsafe Locations in Protected View

## 2.2.4.7.2.3.4 Ensure 'Set document behavior if file validation fails' is set to 'Enabled: Open in Protected View' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled: Open in Protected View.
Microsoft Excel 2016\Excel Options\Security\Trust Center\Protected View\Set
document behavior if file validation fails

## 2.2.4.7.2.3.5 Ensure 'Set document behavior if file validation fails' is set to 'Unchecked: Do not allow edit' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path Unchecked: Do not allow edit (False). The value should be set to
False.
Microsoft Excel 2016\Excel Options\Security\Trust Center\Protected View\Set
document behavior if file validation fails

## 2.2.4.7.2.3.6 Ensure 'Turn off Protected View for attachments opened from Outlook' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Disabled.
Microsoft Excel 2016\Excel Options\Security\Trust Center\Protected View\Turn
off Protected View for attachments opened from Outlook

## 2.2.4.7.2.4.1 Ensure 'Allow Trusted Locations on the network' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Disabled.
Microsoft Excel 2016\Excel Options\Security\Trust Center\Trusted
Locations\Allow Trusted Locations on the network

## 2.2.4.7.2.4.2 Ensure 'Disable all trusted locations' is set to 'Enabled' (Automated)

Level: L2

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled.
Microsoft Excel 2016\Excel Options\Security\Trust Center\Trusted
Locations\Disable all trusted locations

## 2.2.4.7.2.5 Ensure 'Block Excel XLL Add-ins that come from an untrusted source' is set to 'Enabled: Blocked' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled:
Microsoft Excel 2016\Excel Options\Security\Trust Center\Block Excel XLL Add-
ins that come from an untrusted source

## 2.2.4.7.2.6 Ensure 'Block macros from running in Office files from the internet' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled.
Microsoft Excel 2016\Excel Options\Security\Trust Center\Block macros from
running in Office files from the internet

## 2.2.4.7.2.7 Ensure 'VBA Macro Notification Settings' is set to 'Enabled: Disable all except digitally signed macros' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled: Disable all except digitally signed macros.
Microsoft Excel 2016\Excel Options\Security\Trust Center\VBA Macro
Notification Settings

## 2.2.4.7.2.8 Ensure 'Prevent Excel from running XLM macros' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled.
Microsoft Excel 2016\Excel Options\Security\Trust Center\Prevent Excel from
running XLM macros

## 2.2.4.7.2.9 Ensure 'Require that application add-ins are signed by Trusted Publisher' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled.
Microsoft Excel 2016\Excel Options\Security\Trust Center\Require that
application add-ins are signed by Trusted Publisher

## 2.2.4.7.2.10 Ensure 'Disable Trust Bar Notification for unsigned application add-ins and block them' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled.
Microsoft Excel 2016\Excel Options\Security\Trust Center\Require that
application add-ins are signed by Trusted Publisher (User)\Disable Trust Bar
Notification for unsigned application add-ins and block them
Note: This setting is nested under Require that application add-ins are signed
by Trusted Publisher (User) which needs to be enable first before disabling trust
bar notifications for unsigned application add-ins.

## 2.2.4.7.2.11 Ensure 'Store macro in Personal Macro Workbook by default' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled.
Microsoft Excel 2016\Excel Options\Security\Trust Center\Store Macro In
Personal Macro Workbook by Default

## 2.2.4.7.2.12 Ensure 'Trust access to Visual Basic Project' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Disabled.
Microsoft Excel 2016\Excel Options\Security\Trust Center\Trust Access To
Visual Basic Project

## 2.2.4.7.3 Ensure 'Force file extension to match file type' is set to 'Enabled: Always match file type' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled: Always match file type.
Microsoft Excel 2016\Excel Options\Security\Force File Extension to Match
File Type

## 2.2.4.7.4 Ensure 'Scan encrypted macros in Excel Open XML workbooks' is set to 'Enabled: Scan encrypted macros (default)' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled: Scan encrypted macros (default).
Microsoft Excel 2016\Excel Options\Security\Scan Encrypted Macros in Excel
Open XML Workbooks

## 2.2.4.7.5 Ensure 'Turn off file validation' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Disabled.
Microsoft Excel 2016\Excel Options\Security\Turn Off File Validation

## 2.2.4.7.6 Ensure 'WEBSERVICE Function Notification Settings' is set to 'Enabled: Disable all without notification' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled: Disable all without notification or Enabled:
Disable all with notification.
Microsoft Excel 2016\Excel Options\Security\WEBSERVICE Function Notification
Settings

## 2.3.6.2 Ensure 'Disable UI extending from documents and templates' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled: Disallow in Word, Excel, PowerPoint, Access,
Outlook, Publisher, Project, Visio, InfoPath:
Microsoft Office 2016\Customize\Disable UI extending from documents and
templates

## 2.3.9.1 Ensure 'Document Information Panel Beaconing UI' is set to 'Enabled: Always show UI' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled: Always show UI:
Microsoft Office 2016\Document Information Panel\Document Information Panel
Beaconing UI

## 2.3.19.1 Ensure 'Allow users with earlier versions of Office to read with browsers...' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Disabled:
Microsoft Office 2016\Manage Restricted Permissions\Allow users with earlier
versions of Office to read with browsers....

## 2.3.19.2 Ensure 'Always expand groups in Office when restricting permission for documents' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled:
Microsoft Office 2016\Manage Restricted Permissions\Always expand groups in
office when restricting permission for documents

## 2.3.19.3 Ensure 'Always require users to connect to verify permission' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled:
Microsoft Office 2016\Manage Restricted Permissions\Always require users to
connect to verify permission

## 2.3.19.4 Ensure 'Never allow users to specify groups when restricting permission for documents' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled:
Microsoft Office 2016\Manage Restricted Permissions\Never Allow Users to
Specify Groups When Restricting Permission for Documents

## 2.3.19.5 Ensure 'Prevent users from changing permissions on rights managed content' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Disabled:
Microsoft Office 2016\Manage Restricted Permissions\Prevent Users From
Changing Permissions on Rights Managed Content

## 2.3.23.2 Ensure 'Block signing into Office' is set to 'Enabled: Org ID only' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled: Org ID only:
Microsoft Office 2016\Miscellaneous\Block Signing into Office

## 2.3.23.3 Ensure 'Control Blogging' is set to 'Enabled: All Blogging Disabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled: All Blogging Disabled:
Microsoft Office 2016\Miscellaneous\Control Blogging

## 2.3.24.1 Ensure 'Block opening of pre-release versions of file formats new to Excel 2016 through the Compatibility Pack for Office 2016 and Excel 2016 Converter' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled:
Microsoft Office 2016\Office 2016 Converters\Block opening of pre-release
versions of file formats new to Excel 2016 through the Compatibility Pack for
Office 2016 and Excel 2016 Converter

## 2.3.24.2 Ensure 'Block opening of pre-release versions of file formats new to PowerPoint 2016 through the Compatibility Pack for Office 2016 and PowerPoint 2016 Converter' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled:
Microsoft Office 2016\Office 2016 Converters\Block opening of pre-release
versions of file formats new to PowerPoint 2016 through the Compatibility
Pack for Office 2016 and PowerPoint 2016 Converter

## 2.3.25.2 Ensure 'Remove Office Presentation Service from the list of online presentation services in PowerPoint and Word' is set to 'Enabled' (Automated)

Level: L2

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled:
Microsoft Office 2016\Present Online\Remove Office Presentation Service from
the list of online presentation services in PowerPoint and Word

## 2.3.27.3.4 Ensure 'Allow mix of policy and user locations' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Disabled:
Microsoft Office 2016\Security Settings\Trust Center\Allow Mix of Policy and
User Locations

## 2.3.27.4 Ensure 'ActiveX Control Initialization' is set to 'Enabled: 6' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled: 6
Microsoft Office 2016\Security Settings\ActiveX Control Initialization

## 2.3.27.5 Ensure 'Allow Basic Authentication prompts from network proxies' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Disabled:
Microsoft Office 2016\Security Settings\Allow Basic Authentication prompts
from network proxies

## 2.3.27.6 Ensure 'Allow VBA to load typelib references by path from untrusted intranet locations' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Disabled:
Microsoft Office 2016\Security Settings\Allow VBA to load typelib references
by path from untrusted intranet locations

## 2.3.27.7 Ensure 'Automation Security' is set to 'Enabled: Disable Macros by default' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled: Disable Macros by default:
Microsoft Office 2016\Security Settings\Automation Security

## 2.3.27.8 Ensure 'Control how Office handles form-based sign-in prompts' is set to 'Enabled: Block all prompts' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled: Block all prompts:
Microsoft Office 2016\Security Settings\Control how Office handles form-based
sign-in prompts

## 2.3.27.9 Ensure 'Disable additional security checks on VBA library references that may refer to unsafe locations on the local machine' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Disabled:
Microsoft Office 2016\Security Settings\Disable additional security checks on
VBA library references that may refer to unsafe locations on the local
machine

## 2.3.27.10 Ensure 'Disable all Trust Bar notifications for security issues' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Disabled:
Microsoft Office 2016\Security Settings\Disable all Trust Bar notifications
for security issues

## 2.3.27.11 Ensure 'Disable password to open UI' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Disabled:
Microsoft Office 2016\Security Settings\Disable password to open UI

## 2.3.27.12 Ensure 'Encryption mode for Information Rights Management (IRM)' is set to 'Enabled: Cipher Block Chaining (CBC)' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled: Cipher Block Chaining (CBC):
Microsoft Office 2016\Security Settings\Encryption mode for Information
Rights Management (IRM)

## 2.3.27.13 Ensure 'Encryption type for password protected Office 97-2003 files' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled: Microsoft Enhanced RSA and AES Cryptographic
Provider,AES 256,256:
Microsoft Office 2016\Security Settings\Encryption type for password
protected Office 97-2003 files

## 2.3.27.14 Ensure 'Encryption type for password protected Office Open XML files' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled: Microsoft Enhanced RSA and AES Cryptographic
Provider,AES 256,256:
Microsoft Office 2016\Security Settings\Encryption type for password
protected Office Open XML files

## 2.3.27.15 Ensure 'Load Controls in Forms3' is set to 'Enabled: 4' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled: 4:
Microsoft Office 2016\Security Settings\Load Controls in Forms3

## 2.3.27.16 Ensure 'Macro Runtime Scan Scope' is set to 'Enabled: Enable for all documents' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled: Enable for all documents:
Microsoft Office 2016\Security Settings\Macro Runtime Scan Scope

## 2.3.27.17 Ensure 'Protect document metadata for password protected files' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled:
Microsoft Office 2016\Security Settings\Protect document metadata for
password protected files

## 2.3.27.18 Ensure 'Protect document metadata for rights managed Office Open XML Files' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled:
Microsoft Office 2016\Security Settings\Protect document metadata for rights
managed Office Open XML Files

## 2.3.27.19 Ensure 'Suppress hyperlink warnings' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Disabled:
Microsoft Office 2016\Security Settings\Suppress Hyperlink Warnings

## 2.3.28.2 Ensure 'Disable the Office client from polling the SharePoint Server for published links' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled:
Microsoft Office 2016\Server Settings\Disable the Office client from polling
the SharePoint Server for published links

## 2.3.29.1.1 Ensure 'Disable Internet Fax feature' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled:
Microsoft Office 2016\Services\Fax\Disable Internet Fax Feature

## 2.3.31.1 Ensure 'Legacy format signatures' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Disabled:
Microsoft Office 2016\Signing\Legacy format signatures

## 2.3.31.2 Ensure 'Suppress external signature services menu item' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled:
Microsoft Office 2016\Signing\Suppress external signature services menu item

## 2.3.32.1 Ensure 'Disable Smart Document's use of manifests' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled:
Microsoft Office 2016\Smart Documents (Word, Excel)\Disable Smart Document's
Use of Manifests

## 2.3.36.1.1 Ensure 'Conversion Service Options' is set to 'Enabled: Do not allow to use Microsoft Conversion Service' (Automated)

Level: L2

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled: Do not allow to use Microsoft Conversion Service:
Microsoft Office 2016\Tools | Options | General | Service Options...\Online
Content\Conversion Service\Conversion Service Options

## 2.3.36.2.1 Ensure 'Online Content Options' is set to 'Enabled: Do not allow Office to connect to the Internet' (Automated)

Level: L2

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled: Do not allow Office to connect to the Internet:
Microsoft Office 2016\Tools | Options | General | Service Options...\Online
Content\Online Content Options

## 2.3.37.3.1 Ensure 'Open Office documents as read/write while browsing' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Disabled:
Microsoft Office 2016\Tools | Options | General | Web Options...\Files\Open
Office Documents as Read/Write While Browsing

## 2.3.38.1.1 Ensure 'Improve Proofing Tools' is set to 'Disabled' (Automated)

Level: L2

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Disabled:
Microsoft Office 2016\Tools | Options | Spelling\Proofing Data
Collection\Improve Proofing Tools

## 2.3.39.1 Ensure 'Send Office Feedback' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Disabled:
Microsoft Office 2016\Trust Center\Send Office Feedback

## 2.3.39.2 Ensure 'Automatically receive small updates to improve reliability' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Disabled:
Microsoft Office 2016\Trust Center\Automatically Receive Small Updates to
Improve Reliability

## 2.3.39.3 Ensure 'Disable Opt-in Wizard on first run' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled:
Microsoft Office 2016\Trust Center\Disable Opt-in Wizard on First Run

## 2.3.39.4 Ensure 'Enable Customer Experience Improvement Program' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Disabled:
Microsoft Office 2016\Trust Center\Enable Customer Experience Improvement
Program

## 2.3.39.5 Ensure 'Send personal information' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Disabled:
Microsoft Office 2016\Trust Center\Send personal information

## 2.5.1.2.1 Ensure 'Do not allow users to change permissions on folders' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled:
Microsoft Outlook 2016\Account Settings\Exchange\Do not allow users to change
permissions on folders

## 2.5.1.5.1 Ensure 'Automatically download attachments' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Disabled:
Microsoft Outlook 2016\Account Settings\Internet Calendars\Automatically
download attachments

## 2.5.1.5.2 Ensure 'Do not include Internet Calendar integration in Outlook' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled:
Microsoft Outlook 2016\Account Settings\Internet Calendars\Do not include
Internet Calendar integration in Outlook

## 2.5.1.6.1 Ensure 'Download full text of articles as HTML attachments' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Disabled:
Microsoft Outlook 2016\Account Settings\RSS Feeds\Download full text of
articles as HTML attachments

## 2.5.1.6.2 Ensure 'Synchronize Outlook RSS Feeds with Common Feed List' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Disabled:
Microsoft Outlook 2016\Account Settings\RSS Feeds\Synchronize Outlook RSS
Feeds with Common Feed List

## 2.5.1.6.3 Ensure 'Turn off RSS feature' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled:
Microsoft Outlook 2016\Account Settings\RSS Feeds\Turn Off RSS Feature

## 2.5.4.1 Ensure 'Do not allow Home Page URL to be set in folder Properties' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled:
Microsoft Outlook 2016\Folder Home Pages for Outlook Special Folders\Do not
allow Home Page URL to be set in folder Properties

## 2.5.7.1 Ensure 'Disable user entries to server list' is set to 'Enabled: Publish default, disallow others' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled: Publish default, disallow others:
Microsoft Outlook 2016\Meeting Workspace\Disable user entries to server list

## 2.5.9.2.1 Ensure 'PST Null Data on Delete' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled:
Microsoft Outlook 2016\Miscellaneous\PST Settings\PST Null Data on Delete

## 2.5.10.4.2.2 Ensure 'Plain Text Options' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Disabled:
Microsoft Outlook 2016\Outlook Options\Mail Format\Internet Formatting\Plain
text options

## 2.5.10.6.1.2 Ensure 'Do not allow folders in non-default stores to be set as folder home pages' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled:
Microsoft Outlook 2016\Outlook Options\Other\Advanced\Do not allow folders in
non-default stores to be set as folder home pages

## 2.5.10.6.3 Ensure 'Make Outlook the default program for E- mail, Contacts, and Calendar' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled:
Microsoft Outlook 2016\Outlook Options\Other\Make Outlook the default program
for E-mail, Contacts, and Calendar

## 2.5.10.8.1.2.1 Ensure 'Access to published calendars' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled:
Microsoft Outlook 2016\Outlook Options\Preferences\Calendar
Options\Office.com Sharing Service\Access to published calendars

## 2.5.10.8.1.2.2 Ensure 'Prevent publishing to a DAV server' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled:
Microsoft Outlook 2016\Outlook Options\Preferences\Calendar
Options\Office.com Sharing Service\Prevent publishing to a DAV server

## 2.5.10.8.1.2.3 Ensure 'Prevent publishing to Office.com' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled:
Microsoft Outlook 2016\Outlook Options\Preferences\Calendar
Options\Office.com Sharing Service\Prevent publishing to Office.com

## 2.5.10.8.1.2.4 Ensure 'Restrict level of calendar details users can publish' is set to 'Enabled: Disables Full details and Limited details' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled: Disables 'Full details' and 'Limited details':
Microsoft Outlook 2016\Outlook Options\Preferences\Calendar
Options\Office.com Sharing Service\Restrict level of calendar details users
can publish

## 2.5.10.8.1.2.5 Ensure 'Restrict upload method' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled:
Microsoft Outlook 2016\Outlook Options\Preferences\Calendar
Options\Office.com Sharing Service\Restrict upload method

## 2.5.10.8.3.1 Ensure 'Read e-mail as plain text' is set to 'Enabled' (Automated)

Level: L2

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled:
Microsoft Outlook 2016\Outlook Options\Preferences\E-mail Options\Read e-mail
as plain text

## 2.5.10.8.3.2 Ensure 'Read signed e-mail as plain text' is set to 'Enabled' (Automated)

Level: L2

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled:
Microsoft Outlook 2016\Outlook Options\Preferences\E-mail Options\Read signed
e-mail as plain text

## 2.5.10.8.4.1 Ensure 'Add e-mail recipients to users' Safe Senders Lists' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Disabled:
Microsoft Outlook 2016\Outlook Options\Preferences\Junk E-mail\Add e-mail
recipients to users' Safe Senders Lists

## 2.5.10.8.4.2 Ensure 'Hide Junk Mail UI' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Disabled:
Microsoft Outlook 2016\Outlook Options\Preferences\Junk E-mail\Hide Junk Mail
UI

## 2.5.10.8.4.3 Ensure 'Trust e-mail from contacts' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Disabled:
Microsoft Outlook 2016\Outlook Options\Preferences\Junk E-mail\Trust e-mail
from contacts

## 2.5.10.11 Ensure 'Internet and network paths into hyperlinks' is set to 'Disabled' (Automated)

Level: L2

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Disabled:
Microsoft Outlook 2016\Outlook Options\Internet and Network Paths into
Hyperlinks

## 2.5.11.1 Ensure 'Turn off Outlook Social Connector' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled:
Microsoft Outlook 2016\Outlook Social Connector\Turn off Outlook Social
Connector

## 2.5.14.1.1 Ensure 'Automatically download content for e-mail from people in Safe Senders and Safe Recipients Lists' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Disabled:
Microsoft Outlook 2016\Security\Automatic Picture Download
Settings\Automatically download content for e-mail from people in Safe
Senders and Safe Recipients Lists

## 2.5.14.1.2 Ensure 'Block Trusted Zones' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled:
Microsoft Outlook 2016\Security\Automatic Picture Download Settings\Block
Trusted Zones

## 2.5.14.1.3 Ensure 'Display pictures and external content in HTML e-mail' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled:
Microsoft Outlook 2016\Security\Automatic Picture Download Settings\Display
pictures and external content in HTML e-mail

## 2.5.14.1.4 Ensure 'Do not permit download of content from safe zones' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Disabled:
Microsoft Outlook 2016\Security\Automatic Picture Download Settings\Do not
permit download of content from safe zones

## 2.5.14.2.1.1 Ensure 'Attachment Secure Temporary Folder' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Disabled:
Microsoft Outlook 2016\Security\Cryptography\Signature Status dialog
box\Attachment Secure Temporary Folder

## 2.5.14.2.1.2 Ensure 'Missing CRLs' is set to 'Enabled: Error' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled: Error.
Microsoft Outlook 2016\Security\Cryptography\Signature Status dialog
box\Missing CRLs

## 2.5.14.2.1.3 Ensure 'Missing Root Certificates' is set to 'Enabled: Error' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled: Error:
Microsoft Outlook 2016\Security\Cryptography\Signature Status dialog
box\Missing root certificates

## 2.5.14.2.1.4 Ensure 'Promote Level 2 errors as errors, not warnings' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Disabled:
Microsoft Outlook 2016\Security\Cryptography\Signature Status dialog
box\Promote Level 2 errors as errors, not warnings

## 2.5.14.2.2 Ensure 'Do not display 'Publish to GAL' button' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled:
Microsoft Outlook 2016\Security\Cryptography\Do not display 'Publish to GAL'
button

## 2.5.14.2.3 Ensure 'Do not provide Continue option on Encryption warning dialog boxes' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled:
Microsoft Outlook 2016\Security\Cryptography\Do not provide Continue option
on Encryption warning dialog boxes

## 2.5.14.2.4 Ensure 'Message Formats' is set to 'Enabled: S/MIME' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled: S/MIME:
Microsoft Outlook 2016\Security\Cryptography\Message Formats

## 2.5.14.2.5 Ensure 'S/MIME interoperability with external clients:' is set to 'Enabled: Handle internally' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled: Handle internally:
Microsoft Outlook 2016\Security\Cryptography\S/MIME interoperability with
external clients

## 2.5.14.3.1.1 Ensure 'Do not prompt about Level 1 attachments when closing an item' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Disabled:
Microsoft Outlook 2016\Security\Security Form Settings\Attachment Security\Do
not prompt about Level 1 attachments when closing an item
Important: For this setting to apply, the Outlook Security Mode setting must be enabled
in Microsoft Outlook 2016\Security\Security Form Settings with Use Outlook Security
Group Policy selected, as set in this benchmark.

## 2.5.14.3.1.2 Ensure 'Do not prompt about Level 1 attachments when sending an item' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Disabled:
Microsoft Outlook 2016\Security\Security Form Settings\Attachment Security\Do
not prompt about Level 1 attachments when sending an item
Important: For this setting to apply, the Outlook Security Mode setting must be enabled
in Microsoft Outlook 2016\Security\Security Form Settings with Use Outlook Security
Group Policy selected, as set in this benchmark.

## 2.5.14.3.4 Ensure 'Outlook Security Mode' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled:
Microsoft Outlook 2016\Security\Security Form Settings\Outlook Security Mode

## 2.5.14.3.5 Ensure 'Allow Active X One Off Forms' is set to 'Enabled: Load only Outlook Controls' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled: Load only Outlook Controls:
Microsoft Outlook 2016\Security\Security Form Settings\Outlook Security Mode
> Allow Active X One Off Forms
Important: For this setting to apply, the Outlook Security Mode setting must be enabled
in Microsoft Outlook 2016\Security\Security Form Settings with Use Outlook Security
Group Policy selected, as set in this benchmark.

## 2.5.14.3.6 Ensure 'Allow hyperlinks in suspected phishing e- mail messages' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Disabled:
Microsoft Outlook 2016\Security\Security Form Settings\Outlook Security Mode
> Allow hyperlinks in suspected phishing e-mail messages
Important: For this setting to apply, the Outlook Security Mode setting must be enabled
in Microsoft Outlook 2016\Security\Security Form Settings with Use Outlook Security
Group Policy selected, as set in this benchmark.

## 2.5.14.3.7 Ensure 'Allow scripts in one-off Outlook forms' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Disabled:
Microsoft Outlook 2016\Security\Security Form Settings\Outlook Security Mode
> Allow scripts in one-off Outlook forms
Important: For this setting to apply, the Outlook Security Mode setting must be enabled
in Microsoft Outlook 2016\Security\Security Form Settings with Use Outlook Security
Group Policy selected, as set in this benchmark.

## 2.5.14.3.8 Ensure 'Allow users to demote attachments to Level 2' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Disabled:
Microsoft Outlook 2016\Security\Security Form Settings\Outlook Security Mode
> Allow users to demote attachments to Level 2
Important: For this setting to apply, the Outlook Security Mode setting must be enabled
in Microsoft Outlook 2016\Security\Security Form Settings with Use Outlook Security
Group Policy selected, as set in this benchmark.

## 2.5.14.3.9 Ensure 'Authentication with Exchange server' is set to 'Enabled: Kerberos Password Authentication' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled: Kerberos/NTLM Password Authentication:
Microsoft Outlook 2016\Security\Security Form Settings\Outlook Security Mode
> Authentication with Exchange Server
Warning: When configuring on Outlook clients that connect to Exchange Online (365),
this setting must be set to Disabled or left unconfigured.
Important: For this setting to apply, the Outlook Security Mode setting must be enabled
in Microsoft Outlook 2016\Security\Security Form Settings with Use Outlook Security
Group Policy selected, as set in this benchmark.

## 2.5.14.3.10 Ensure 'Configure Outlook object model prompt when accessing an address book' is set to 'Enabled: Automatically Deny' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled: Automatically Deny:
Microsoft Outlook 2016\Security\Security Form Settings\Outlook Security Mode
> Configure Outlook object model prompt when accessing an address book
Important: For this setting to apply, the Outlook Security Mode setting must be enabled
in Microsoft Outlook 2016\Security\Security Form Settings with Use Outlook Security
Group Policy selected, as set in this benchmark.

## 2.5.14.3.11 Ensure 'Configure Outlook object model prompt When accessing the Formula property of a UserProperty object' is set to 'Enabled: Automatically Deny' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled: Automatically Deny:
Microsoft Outlook 2016\Security\Security Form Settings\Outlook Security Mode
> Configure Outlook object model prompt When accessing the Formula property
of a UserProperty object
Important: For this setting to apply, the Outlook Security Mode setting must be enabled
in Microsoft Outlook 2016\Security\Security Form Settings with Use Outlook Security
Group Policy selected, as set in this benchmark.

## 2.5.14.3.12 Ensure 'Configure Outlook object model prompt when executing Save As' is set to 'Enabled: Automatically Deny' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled: Automatically Deny:
Microsoft Outlook 2016\Security\Security Form Settings\Outlook Security Mode
> Configure Outlook object model prompt when executing Save As
Important: For this setting to apply, the Outlook Security Mode setting must be enabled
in Microsoft Outlook 2016\Security\Security Form Settings with Use Outlook Security
Group Policy selected, as set in this benchmark.

## 2.5.14.3.13 Ensure 'Configure Outlook object model prompt when reading address information' is set to 'Enabled: Automatically Deny' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled: Automatically Deny:
Microsoft Outlook 2016\Security\Security Form Settings\Outlook Security Mode
> Configure Outlook object model prompt when reading address information
Important: For this setting to apply, the Outlook Security Mode setting must be enabled
in Microsoft Outlook 2016\Security\Security Form Settings with Use Outlook Security
Group Policy selected, as set in this benchmark.

## 2.5.14.3.14 Ensure 'Configure Outlook object model prompt when responding to meeting and task requests' is set to 'Enabled: Automatically Deny' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled: Automatically Deny:
Microsoft Outlook 2016\Security\Security Form Settings\Outlook Security Mode
> Configure Outlook object model prompt when responding to meeting and task
requests
Important: For this setting to apply, the Outlook Security Mode setting must be enabled
in Microsoft Outlook 2016\Security\Security Form Settings with Use Outlook Security
Group Policy selected, as set in this benchmark.

## 2.5.14.3.15 Ensure 'Display Level 1 attachments' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Disabled:
Microsoft Outlook 2016\Security\Security Form Settings\Outlook Security Mode
> Display Level 1 attachments
Important: For this setting to apply, the Outlook Security Mode setting must be enabled
in Microsoft Outlook 2016\Security\Security Form Settings with Use Outlook Security
Group Policy selected, as set in this benchmark.

## 2.5.14.3.16 Ensure 'Configure Outlook object model prompt when sending mail' is set to 'Enabled: Automatically Deny' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled: Automatically Deny:
Microsoft Outlook 2016\Security\Security Form Settings\Outlook Security Mode
> Configure Outlook object model prompt when sending mail
Important: For this setting to apply, the Outlook Security Mode setting must be enabled
in Microsoft Outlook 2016\Security\Security Form Settings with Use Outlook Security
Group Policy selected, as set in this benchmark.

## 2.5.14.3.17 Ensure 'Do not allow Outlook object model scripts to run for public folders' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled:
Microsoft Outlook 2016\Security\Security Form Settings\Outlook Security Mode
> Do not allow Outlook object model scripts to run for public folders
Important: For this setting to apply, the Outlook Security Mode setting must be enabled
in Microsoft Outlook 2016\Security\Security Form Settings with Use Outlook Security
Group Policy selected, as set in this benchmark.

## 2.5.14.3.18 Ensure 'Do not allow Outlook object model scripts to run for shared folders' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled:
Microsoft Outlook 2016\Security\Security Form Settings\Outlook Security Mode
> Do not allow Outlook object model scripts to run for shared folders
Important: For this setting to apply, the Outlook Security Mode setting must be enabled
in Microsoft Outlook 2016\Security\Security Form Settings with Use Outlook Security
Group Policy selected, as set in this benchmark.

## 2.5.14.3.19 Ensure 'Enable RPC encryption' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled:
Microsoft Outlook 2016\Security\Security Form Settings\Outlook Security Mode
> Enable RPC encryption
Important: For this setting to apply, the Outlook Security Mode setting must be enabled
in Microsoft Outlook 2016\Security\Security Form Settings with Use Outlook Security
Group Policy selected, as set in this benchmark.

## 2.5.14.3.20 Ensure 'Include Internet in Safe Zones for Automatic Picture Download' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Disabled:
Microsoft Outlook 2016\Security\Security Form Settings\Outlook Security Mode
> Include Internet in Safe Zones for Automatic Picture Download
Important: For this setting to apply, the Outlook Security Mode setting must be enabled
in Microsoft Outlook 2016\Security\Security Form Settings with Use Outlook Security
Group Policy selected, as set in this benchmark.

## 2.5.14.3.21 Ensure 'Junk E-mail protection level' is set to 'Enabled: High' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled: High:
Microsoft Outlook 2016\Security\Security Form Settings\Outlook Security Mode
> Junk E-mail protection level
Important: For this setting to apply, the Outlook Security Mode setting must be enabled
in Microsoft Outlook 2016\Security\Security Form Settings with Use Outlook Security
Group Policy selected, as set in this benchmark.

## 2.5.14.3.22 Ensure 'Minimum encryption settings' is set to 'Enabled: 256' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled: 256:
Microsoft Outlook 2016\Security\Security Form Settings\Outlook Security Mode
> Minimum encryption settings
Important: For this setting to apply, the Outlook Security Mode setting must be enabled
in Microsoft Outlook 2016\Security\Security Form Settings with Use Outlook Security
Group Policy selected, as set in this benchmark.

## 2.5.14.3.23 Ensure 'Outlook Security Policy' is set to 'Use Outlook Security Group Policy' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled:
Microsoft Outlook 2016\Security\Security Form Settings\Outlook Security Mode
> Outlook Security Policy
Important: For this setting to apply, the Outlook Security Mode setting must be enabled
in Microsoft Outlook 2016\Security\Security Form Settings with Use Outlook Security
Group Policy selected, as set in this benchmark.

## 2.5.14.3.24 Ensure 'Prevent users from customizing attachment security settings' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled:
Microsoft Outlook 2016\Security\Security Form Settings\Outlook Security Mode
> Prevent users from customizing attachment security settings
Important: For this setting to apply, the Outlook Security Mode setting must be enabled
in Microsoft Outlook 2016\Security\Security Form Settings with Use Outlook Security
Group Policy selected, as set in this benchmark.

## 2.5.14.3.25 Ensure 'Remove file extensions blocked as Level 1' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Disabled:
Microsoft Outlook 2016\Security\Security Form Settings\Outlook Security Mode
> Remove file extensions blocked as Level 1
Important: For this setting to apply, the Outlook Security Mode setting must be enabled
in Microsoft Outlook 2016\Security\Security Form Settings with Use Outlook Security
Group Policy selected, as set in this benchmark.

## 2.5.14.3.26 Ensure 'Remove file extensions blocked as Level 2' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Disabled:
Microsoft Outlook 2016\Security\Security Form Settings\Outlook Security Mode
> Remove file extensions blocked as Level 2
Important: For this setting to apply, the Outlook Security Mode setting must be enabled
in Microsoft Outlook 2016\Security\Security Form Settings with Use Outlook Security
Group Policy selected, as set in this benchmark.

## 2.5.14.3.27 Ensure 'Retrieving CRLs (Certificate Revocation Lists)' is set to 'Enabled: When online always retrieve the CRL' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled: When online always retrieve the CRL:
Microsoft Outlook 2016\Security\Security Form Settings\Outlook Security Mode
> Retrieving CRLs (Certificate Revocation Lists)
Important: For this setting to apply, the Outlook Security Mode setting must be enabled
in Microsoft Outlook 2016\Security\Security Form Settings with Use Outlook Security
Group Policy selected, as set in this benchmark.

## 2.5.14.3.28 Ensure 'Security setting for macros' is set to 'Enabled: Warn for signed, disable unsigned' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled: Warn for signed, disable unsigned:
Microsoft Outlook 2016\Security\Security Form Settings\Outlook Security Mode
> Security setting for macros
Important: For this setting to apply, the Outlook Security Mode setting must be enabled
in Microsoft Outlook 2016\Security\Security Form Settings with Use Outlook Security
Group Policy selected, as set in this benchmark.

## 2.5.14.3.29 Ensure 'Set Outlook object model custom actions execution prompt' is set to 'Enabled: Automatically Deny' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled: Automatically Deny:
Microsoft Outlook 2016\Security\Security Form Settings\Outlook Security Mode
> Set Outlook object model custom actions execution prompt
Important: For this setting to apply, the Outlook Security Mode setting must be enabled
in Microsoft Outlook 2016\Security\Security Form Settings with Use Outlook Security
Group Policy selected, as set in this benchmark.

## 2.5.14.3.30 Ensure 'Signature Warning' is set to 'Enabled: Always warn about invalid signatures' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled: Always warn about invalid signatures:
Microsoft Outlook 2016\Security\Security Form Settings\Outlook Security Mode
> Signature Warning
Important: For this setting to apply, the Outlook Security Mode setting must be enabled
in Microsoft Outlook 2016\Security\Security Form Settings with Use Outlook Security
Group Policy selected, as set in this benchmark.

## 2.5.14.3.31 Ensure 'Use Unicode format when dragging e- mail message to file system' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Disabled:
Microsoft Outlook 2016\Security\Security Form Settings\Outlook Security Mode
> Use Unicode format when dragging e-mail message to file system
Important: For this setting to apply, the Outlook Security Mode setting must be enabled
in Microsoft Outlook 2016\Security\Security Form Settings with Use Outlook Security
Group Policy selected, as set in this benchmark.

## 2.5.14.5 Ensure 'Disable 'Remember password' for Internet e-mail accounts' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled:
Microsoft Outlook 2016\Security\Disable 'Remember password' for Internet e-
mail accounts

## 2.5.14.6 Ensure 'Do not automatically sign replies' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Disabled:
Microsoft Outlook 2016\Security\Do not automatically sign replies

## 2.5.14.7 Ensure 'Prompt user to choose security settings if default settings fail' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Disabled:
Microsoft Outlook 2016\Security\Prompt user to choose security settings if
default settings fail

## 2.6.5.2 Ensure 'Disable Slide Update' is set to 'Enabled' (Automated)

Level: L2

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled:
Microsoft PowerPoint 2016\Miscellaneous\Disable Slide Update

## 2.6.6.5.1 Ensure 'Default file format' is set to 'Enabled: PowerPoint Presentation (*pptx)' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled: PowerPoint Presentation (*pptx):
Microsoft PowerPoint 2016\PowerPoint Options\Save\Default file format

## 2.6.6.6.2.1.1 Ensure 'PowerPoint 97-2003 presentations, shows, templates and add-in files' is set to 'Enabled: Open/Save blocked, use open policy' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled: Open/Save blocked, use open policy.
Microsoft PowerPoint 2016\PowerPoint Options\Security\Trust Center\File Block
Settings\PowerPoint 97-2003 presentations, shows, templates and add-in files

## 2.6.6.6.2.1.2 Ensure 'Set default file block behavior' to 'Enabled: Blocked files are not opened' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled: Blocked files are not opened:
Microsoft PowerPoint 2016\PowerPoint Options\Security\Trust Center\File Block
Settings\Set Default File Block Behavior

## 2.6.6.6.2.2.1 Ensure 'Do not open files from the Internet zone in Protected View' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Disabled.
Microsoft PowerPoint 2016\PowerPoint Options\Security\Trust Center\Protected
View\Do not open files from the Internet zone in Protected View

## 2.6.6.6.2.2.2 Ensure 'Do not open files in unsafe locations in Protected View' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Disabled.
Microsoft PowerPoint 2016\PowerPoint Options\Security\Trust Center\Protected
View\Do not open files in unsafe locations in Protected View

## 2.6.6.6.2.2.3 Ensure 'Set document behavior if file validation fails' is set to 'Enabled: Open in Protected View' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled: Open in Protected View.
Microsoft PowerPoint 2016\PowerPoint Options\Security\Trust Center\Protected
View\Set Document Behavior if File Validation Fails

## 2.6.6.6.2.2.4 Ensure 'Set document behavior if file validation fails' is set to 'Unchecked: Do not allow edit' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Unchecked: Do not allow edit (False).
Microsoft PowerPoint 2016\PowerPoint Options\Security\Trust Center\Protected
View\Set Document Behavior if File Validation Fails

## 2.6.6.6.2.2.5 Ensure 'Turn off Protected View for attachments opened from Outlook' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Disabled.
Microsoft PowerPoint 2016\PowerPoint Options\Security\Trust Center\Protected
View\Turn off Protected View for attachments opened from Outlook

## 2.6.6.6.2.3.1 Ensure 'Allow Trusted Locations on the network' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Disabled.
Microsoft PowerPoint 2016\PowerPoint Options\Security\Trust Center\Trusted
Locations\Allow Trusted Locations on the network

## 2.6.6.6.2.3.2 Ensure 'Disable all trusted locations' is set to 'Enabled' (Automated)

Level: L2

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled.
Microsoft PowerPoint 2016\PowerPoint Options\Security\Trust Center\Trusted
Locations\Disable all trusted locations

## 2.6.6.6.2.4 Ensure 'Block macros from running in Office files from the Internet' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled.
Microsoft PowerPoint 2016\PowerPoint Options\Security\Trust Center\Block
macros from running in Office files from the Internet

## 2.6.6.6.2.5 Ensure 'Require that application add-ins are signed by Trusted Publisher' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled.
Microsoft PowerPoint 2016\PowerPoint Options\Security\Trust Center\Require
that application add-ins are aigned by Trusted Publisher

## 2.6.6.6.2.6 Ensure 'Disable Trust Bar Notification for unsigned application add-ins and block them' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled.
Microsoft PowerPoint 2016\PowerPoint Options\Security\Trust Center\Require
that application add-ins are signed by Trusted Publisher\Disable Trust Bar
Notification for Unsigned Application Add-ins and Block Them

## 2.6.6.6.2.7 Ensure 'Trust Access to Visual Basic Project' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Disabled.
Microsoft PowerPoint 2016\PowerPoint Options\Security\Trust Center\Trust
Access to Visual Basic Project

## 2.6.6.6.2.8 Ensure 'VBA Macro Notification Settings' is set to 'Enabled: Disable all except digitally signed macros' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled: Disable all except digitally signed macros.
Microsoft PowerPoint 2016\PowerPoint Options\Security\Trust Center\VBA Macro
Notification Settings

## 2.6.6.6.3 Ensure 'Make hidden markup visible' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled:
Microsoft PowerPoint 2016\PowerPoint Options\Security\Make hidden markup
visible

## 2.6.6.6.4 Ensure 'Run Programs' is set to 'Enabled: disable (don't run any programs)' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled: disable (don't run any programs).
Microsoft PowerPoint 2016\PowerPoint Options\Security\Run Programs

## 2.6.6.6.5 Ensure 'Scan encrypted macros in PowerPoint Open XML presentations' is set to 'Enabled: Scan encrypted macros' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled: Scan encrypted macros.
Microsoft PowerPoint 2016\PowerPoint Options\Security\Scan encrypted macros
in PowerPoint Open XML presentations

## 2.6.6.6.6 Ensure 'Turn off file validation' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Disabled.
Microsoft PowerPoint 2016\PowerPoint Options\Security\Turn off file
validation

## 2.6.6.6.7 Ensure 'Unblock automatic download of linked images' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Disabled:
Microsoft PowerPoint 2016\PowerPoint Options\Security\Unblock automatic
download of linked images

## 2.8.4.1.1 Ensure 'Block macros from running in Office files from the internet' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled:
Microsoft Publisher 2016\Security\Trust Center\Block macros from running in
Office files from the internet

## 2.8.4.1.2 Ensure 'Require that application add-ins are signed by Trusted Publisher' to 'Enabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled.
Microsoft Publisher 2016\Security\Trust Center\Require that application add-
ins are signed by Trusted Publisher

## 2.8.4.1.3 Ensure 'Disable Trust Bar Notification for unsigned application add-ins and block them' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled.
Microsoft Publisher 2016\Security\Trust Center\Require that application add-
ins are signed by Trusted Publisher\Disable Trust Bar Notification for
unsigned application add-ins and block them

## 2.8.4.1.4 Ensure 'VBA Macro Notification Settings' is set to 'Enabled: Disable all except digitally signed macros' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled: Disable all except digitally signed macros.
Microsoft Publisher 2016\Security\Trust Center\VBA Macro Notification
Settings

## 2.8.4.2 Ensure 'Publisher Automation Security Level' is set to 'Enabled: By UI (prompted)' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled: By UI (prompted):
Microsoft Publisher 2016\Security\Publisher Automation Security Level

## 2.11.6.2 Ensure 'Use online translation dictionaries' is set to 'Disabled' (Automated)

Level: L2

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Disabled.
Microsoft Word 2016\Miscellaneous\Use online translation dictionaries

## 2.11.8.1.2 Ensure 'Update automatic links at Open' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Disabled.
Microsoft Word 2016\Word Options\Advanced\Update automatic links at Open

## 2.11.8.3.1 Ensure 'Hidden text' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled.
Microsoft Word 2016\Word Options\Display\Hidden text

## 2.11.8.6.1 Ensure 'Default file format' is set to 'Enabled: Word Document (.docx)' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled: Word Document (.docx).
Microsoft Word 2016\Word Options\Save\Default file format

## 2.11.8.7.2.1.1 Ensure 'Set default file block behavior' is set to 'Enabled: Blocked files are not opened' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled: Blocked files are not opened.
Microsoft Word 2016\Word Options\Security\Trust Center\File Block
Settings\Set Default File Block Behavior

## 2.11.8.7.2.1.2 Ensure 'Word 2 and earlier binary documents and templates' is set to 'Enabled: Open/Save blocked, use open policy' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled: Open/Save blocked, use open policy.
Microsoft Word 2016\Word Options\Security\Trust Center\File Block
Settings\Word 2 and Earlier Binary Documents and Templates

## 2.11.8.7.2.1.3 Ensure 'Word 2000 binary documents and templates' is set to 'Enabled: Open/Save blocked, use open policy' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled: Open/Save blocked, use open policy.
Microsoft Word 2016\Word Options\Security\Trust Center\File Block
Settings\Word 2000 binary documents and templates

## 2.11.8.7.2.1.4 Ensure 'Word 2003 binary documents and templates' is set to 'Enabled: Open/Save blocked, use open policy' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled: Open/Save blocked, use open policy.
Microsoft Word 2016\Word Options\Security\Trust Center\File Block
Settings\Word 2003 binary documents and templates

## 2.11.8.7.2.1.5 Ensure 'Word 2007 and later binary documents and templates' is set to 'Enabled: Open/Save blocked, use open policy' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled: Open/Save blocked, use open policy.
Microsoft Word 2016\Word Options\Security\Trust Center\File Block
Settings\Word 2007 and later binary documents and templates

## 2.11.8.7.2.1.6 Ensure 'Word 6.0 binary documents and templates' is set to 'Enabled: Open/Save blocked, use open policy' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled: Open/Save blocked, use open policy.
Microsoft Word 2016\Word Options\Security\Trust Center\File Block
Settings\Word 6.0 Binary Documents and Templates

## 2.11.8.7.2.1.7 Ensure 'Word 95 binary documents and templates' is set to 'Enabled: Open/Save blocked, use open policy' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled: Open/Save blocked, use open policy.
Microsoft Word 2016\Word Options\Security\Trust Center\File Block
Settings\Word 95 Binary Documents and Templates

## 2.11.8.7.2.1.8 Ensure 'Word 97 binary documents and templates' is set to 'Enabled: Open/Save blocked, use open policy' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled: Open/Save blocked, use open policy.
Microsoft Word 2016\Word Options\Security\Trust Center\File Block
Settings\Word 97 Binary Documents and Templates

## 2.11.8.7.2.1.9 Ensure 'Word XP binary documents and templates' is set to 'Enabled: Open/Save blocked, use open policy' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled: Open/Save blocked, use open policy.
Microsoft Word 2016\Word Options\Security\Trust Center\File Block
Settings\Word XP binary documents and templates

## 2.11.8.7.2.2.1 Ensure 'Do not open files from the internet zone in Protected View' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Disabled.
Microsoft Word 2016\Word Options\Security\Trust Center\Protected View\Do Not
Open Files From The Internet Zone in Protected View

## 2.11.8.7.2.2.2 Ensure 'Do not open files in unsafe locations in Protected View' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Disabled.
Microsoft Word 2016\Word Options\Security\Trust Center\Protected View\Do Not
Open Files in Unsafe Locations in Protected View

## 2.11.8.7.2.2.3 Ensure 'Set document behavior if file validation fails' is set to 'Enabled: Open in Protected View' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled: Open in Protected View.
Microsoft Word 2016\Word Options\Security\Trust Center\Protected
View\Document Behavior if File Validation Fails

## 2.11.8.7.2.2.4 Ensure 'Set document behavior if file validation fails' is set to 'Unchecked: Do not allow edit` (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Unchecked: Do not allow edit (false).
Microsoft Word 2016\Word Options\Security\Trust Center\Protected
View\Document Behavior if File Validation Fails

## 2.11.8.7.2.2.5 Ensure 'Turn off Protected View for attachments opened from Outlook' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Disabled.
Microsoft Word 2016\Word Options\Security\Trust Center\Protected View\Turn
Off Protected View for Attachments Opened From Outlook

## 2.11.8.7.2.3.1 Ensure 'Allow Trusted Locations on the network' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Disabled.
Microsoft Word 2016\Word Options\Security\Trust Center\Trusted
Locations\Allow Trusted Locations on the Network

## 2.11.8.7.2.3.2 Ensure 'Disable all trusted locations' is set to 'Enabled' (Automated)

Level: L2

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled.
Microsoft Word 2016\Word Options\Security\Trust Center\Trusted
Locations\Disable All Trusted Locations

## 2.11.8.7.2.4 Ensure 'Block macros from running in Office files from the Internet' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled.
Microsoft Word 2016\Word Options\Security\Trust Center\Block macros from
running in Office files from the Internet

## 2.11.8.7.2.5 Ensure 'Dynamic Data Exchange' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Disabled.
Microsoft Word 2016\Word Options\Security\Trust Center\Dynamic Data Exchange

## 2.11.8.7.2.6 Ensure 'Require that application add-ins are signed by Trusted Publisher' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled.
Microsoft Word 2016\Word Options\Security\Trust Center\Require that
application add-ins are signed by Trusted Publisher

## 2.11.8.7.2.7 Ensure 'Disable Trust Bar Notification for unsigned application add-ins and block them' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled.
Microsoft Word 2016\Word Options\Security\Trust Center\Require that
application add-ins are signed by Trusted Publisher\Disable Trust Bar
Notification for unsigned application add-ins and block them

## 2.11.8.7.2.8 Ensure 'Scan encrypted macros in Word Open XML Documents' to 'Enabled: Scan encrypted macros (default)' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled: Scan encrypted macros (default).
Microsoft Word 2016\Word Options\Security\Trust Center\Scan encrypted macros
in Word Open XML Documents

## 2.11.8.7.2.9 Ensure 'Trust access to Visual Basic Project' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Disabled.
Microsoft Word 2016\Word Options\Security\Trust Center\Trust access to Visual
Basic Project

## 2.11.8.7.2.10 Ensure 'VBA Macro Notification Settings' is set to 'Enabled: Disable all except digitally signed macros' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled: Disable all except digitally signed macros.
Microsoft Word 2016\Word Options\Security\Trust Center\VBA Macro Notification
Settings

## 2.11.8.7.3 Ensure 'Make hidden markup visible' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Enabled.
Microsoft Word 2016\Word Options\Security\Make hidden markup visible

## 2.11.8.7.4 Ensure 'Turn off file validation' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended state via configuration profiles, set the following Settings
Catalog path to Disabled.
Microsoft Word 2016\Word Options\Security\Turn off file validation
