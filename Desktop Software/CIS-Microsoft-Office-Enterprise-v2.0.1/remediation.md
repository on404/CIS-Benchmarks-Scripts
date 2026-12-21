# Remediation steps - CIS Microsoft Office Enterprise Benchmark v2.0.1

The scripts in this folder set registry values. This file has the steps for every recommendation, including password policy, user rights, audit policy and the other settings the scripts leave out.

## 1.1.4.1.1 Ensure 'Add-on Management' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
`Enabled: check all applications':
Computer Configuration\Administrative Templates\Microsoft Office 2016
(Machine)\Security Settings\IE Security\Add-on Management

## 1.1.4.1.2 Ensure 'Bind to object' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: check all applications:
Computer Configuration\Administrative Templates\Microsoft Office 2016
(Machine)\Security Settings\IE Security\Bind to Object

## 1.1.4.1.3 Ensure 'Consistent Mime Handling' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: check all applications:
Computer Configuration\Administrative Templates\Microsoft Office 2016
(Machine)\Security Settings\IE Security\Consistent Mime Handling

## 1.1.4.1.4 Ensure 'Disable user name and password' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: check all applications:
Computer Configuration\Administrative Templates\Microsoft Office 2016
(Machine)\Security Settings\IE Security\Disable User Name and Password

## 1.1.4.1.5 Ensure 'Information Bar' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: check all applications:
Computer Configuration\Administrative Templates\Microsoft Office 2016
(Machine)\Security Settings\IE Security\Information Bar

## 1.1.4.1.6 Ensure 'Local Machine Zone Lockdown Security' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: check all applications:
Computer Configuration\Administrative Templates\Microsoft Office 2016
(Machine)\Security Settings\IE Security\Local Machine Zone Lockdown Security

## 1.1.4.1.7 Ensure 'Mime Sniffing Safety Feature' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: check all applications:
Computer Configuration\Administrative Templates\Microsoft Office 2016
(Machine)\Security Settings\IE Security\Mime Sniffing Safety Feature

## 1.1.4.1.8 Ensure 'Navigate URL' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: check all applications:
Computer Configuration\Administrative Templates\Microsoft Office 2016
(Machine)\Security Settings\IE Security\Navigate URL

## 1.1.4.1.9 Ensure 'Object Caching Protection' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: check all applications:
Computer Configuration\Administrative Templates\Microsoft Office 2016
(Machine)\Security Settings\IE Security\Object Caching Protection

## 1.1.4.1.10 Ensure 'Protection From Zone Elevation' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: Check all applications:
Computer Configuration\Administrative Templates\Microsoft Office 2016
(Machine)\Security Settings\IE Security\Protection From Zone Elevation

## 1.1.4.1.11 Ensure 'Restrict ActiveX Install' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: Check all applications:
Computer Configuration\Administrative Templates\Microsoft Office 2016
(Machine)\Security Settings\IE Security\Restrict ActiveX Install

## 1.1.4.1.12 Ensure 'Restrict File Download' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: Check all applications:
Computer Configuration\Administrative Templates\Microsoft Office 2016
(Machine)\Security Settings\IE Security\Restrict File Download

## 1.1.4.1.13 Ensure 'Saved from URL' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: Check all applications:
Computer Configuration\Administrative Templates\Microsoft Office 2016
(Machine)\Security Settings\IE Security\Saved from URL

## 1.1.4.1.14 Ensure 'Scripted Window Security Restrictions' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: Check all applications:
Computer Configuration\Administrative Templates\Microsoft Office 2016
(Machine)\Security Settings\IE Security\Scripted Window Security Restrictions

## 1.1.5.1 Ensure 'Enable Automatic Updates' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled.
Computer Configuration\Administrative Templates\Microsoft Office 2016
(Machine)\Updates\Enable Automatic Updates

## 1.1.5.2 Ensure 'Hide option to enable or disable updates' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled.
Computer Configuration\Administrative Templates\Microsoft Office 2016
(Machine)\Updates\Hide option to enable or disable updates

## 1.3.1 Ensure 'Block Flash activation in Office documents' is set to 'Enabled: Block all activation' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: Block all activation.
Computer Configuration\Administrative Templates\MS Security Guide\Block Flash
activation in Office documents
Note: This Group Policy path does not exist by default. An additional Group Policy
template (SecGuide.admx/adml) is required - it is available from Microsoft at this link.

## 1.3.2 Ensure 'Restrict legacy JScript execution for Office' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled.
Computer Configuration\Administrative Templates\MS Security Guide\Restrict legacy
JScript execution for Office
Note: This Group Policy path does not exist by default. An additional Group Policy
template (SecGuide.admx/adml) is required - it is available from Microsoft at this link.

## 2.1.1.3.2.1.1 Ensure 'Allow Trusted Locations on the network' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled.
User Configuration\Administrative Templates\Microsoft Access 2016\Application
Settings\Security\Trust Center\Trusted Locations\Allow Trusted Locations on the
network

## 2.1.1.3.2.1.2 Ensure 'Disable all trusted locations' is set to 'Enabled' (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to
Enabled.
User Configuration\Administrative Templates\Microsoft Access 2016\Application
Settings\Security\Trust Center\Trusted Locations\Disable all trusted locations

## 2.1.1.3.2.2 Ensure 'Block macros from running in Office files from the internet' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled.
User Configuration\Administrative Templates\Microsoft Access 2016\Application
Settings\Security\Trust Center\Block macros from running in Office files from the
internet

## 2.1.1.3.2.3 Ensure 'Disable Trust Bar Notification for unsigned application add-ins and block them' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled.
User Configuration\Administrative Templates\Microsoft Access 2016\Application
Settings\Security\Trust Center\Disable Trust Bar Notification for unsigned
application add-ins and block them

## 2.1.1.3.2.4 Ensure 'Require that application add-ins are signed by Trusted Publisher' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled.
User Configuration\Administrative Templates\Microsoft Access 2016\Application
Settings\Security\Trust Center\Require that application add-ins are signed by
Trusted Publisher

## 2.1.1.4.1.1 Ensure 'Underline hyperlinks' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled.
User Configuration\Administrative Templates\Microsoft Access 2016\Application
Settings\Web Options...\General\Underline hyperlinks

## 2.1.4.1 Ensure 'Default file format' is set to 'Enabled: Access 2007' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: Access 2007.
User Configuration\Administrative Templates\Microsoft Access
2016\Miscellaneous\Default file format

## 2.1.4.2 Ensure 'Do not prompt to convert older databases' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled.
User Configuration\Administrative Templates\Microsoft Access 2016\Miscellaneous\Do
not prompt to convert older databases

## 2.1.5.1 Ensure 'Modal Trust Decision Only' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled.
User Configuration\Administrative Templates\Microsoft Access 2016\Tools |
Security\Modal Trust Decision Only

## 2.2.2.1 Ensure 'Do not show data extraction options when opening corrupt workbooks' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:
User Configuration\Administrative Templates\Microsoft Excel 2016\Data Recovery\Do
Not Show Data Extraction Options When Opening Corrupt Workbooks

## 2.2.4.1.1.1.1 Ensure 'Load Pictures from Web pages not created in Excel' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled.
User Configuration\Administrative Templates\Microsoft Excel 2016\Excel
Options\Advanced\Web Options...\General\Load Pictures from Web Pages Not Created in
Excel

## 2.2.4.1.2 Ensure 'Ask to update automatic links' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:
User Configuration\Administrative Templates\Microsoft Excel 2016\Excel
Options\Advanced\Ask to Update Automatic Links

## 2.2.4.5.1.1 Ensure 'Internet and network paths as hyperlinks' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:
User Configuration\Administrative Templates\Microsoft Excel 2016\Excel
Options\Proofing\Autocorrect Options\Internet and Network Paths as Hyperlinks

## 2.2.4.6.1 Ensure 'Default file format' is set to 'Enabled: Excel Workbook (*.xlsx)' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to:
Enabled: Excel Workbook (*.xlsx):
User Configuration\Administrative Templates\Microsoft Excel 2016\Excel
Options\Save\Default File Format

## 2.2.4.6.2 Ensure 'Disable AutoRepublish' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:
User Configuration\Administrative Templates\Microsoft Excel 2016\Excel
Options\Save\Disable AutoRepublish

## 2.2.4.6.3 Ensure 'Do not show AutoRepublish warning alert' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:
User Configuration\Administrative Templates\Microsoft Excel 2016\Excel
Options\Save\Do Not Show AutoRepublish Warning Alert

## 2.2.4.7.2.1.1 Ensure 'Always prevent untrusted Microsoft Query files from opening' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled.
User Configuration\Administrative Templates\Microsoft Excel 2016\Excel
Options\Security\Trust Center\External Content\Always prevent untrusted Microsoft
Query files from opening

## 2.2.4.7.2.1.2 Ensure 'Don’t allow Dynamic Data Exchange (DDE) server launch in Excel' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled.
User Configuration\Administrative Templates\Microsoft Excel 2016\Excel
Options\Security\Trust Center\External Content\Don’t allow Dynamic Data Exchange
(DDE) server launch in Excel

## 2.2.4.7.2.1.3 Ensure 'Don’t allow Dynamic Data Exchange (DDE) server lookup in Excel' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled.
User Configuration\Administrative Templates\Microsoft Excel 2016\Excel
Options\Security\Trust Center\External Content\Don’t allow Dynamic Data Exchange
(DDE) server lookup in Excel

## 2.2.4.7.2.2.1 Ensure 'dBase III / IV files' is set to 'Enabled: Open/Save blocked, use open policy' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: Open/Save blocked, use open policy.
User Configuration\Administrative Templates\Microsoft Excel 2016\Excel
Options\Security\Trust Center\File Block Settings\dBase III / IV Files

## 2.2.4.7.2.2.2 Ensure 'Dif and Sylk files' is set to 'Enabled: Open/Save blocked, use open policy' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: Open/Save blocked, use open policy.
User Configuration\Administrative Templates\Microsoft Excel 2016\Excel
Options\Security\Trust Center\File Block Settings\Dif and Sylk Files

## 2.2.4.7.2.2.3 Ensure 'Excel 2 macrosheets and add-in files' is set to 'Enabled: Open/Save blocked, use open policy' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: Open/Save blocked, use open policy.
User Configuration\Administrative Templates\Microsoft Excel 2016\Excel
Options\Security\Trust Center\File Block Settings\Excel 2 Macrosheets and Add-in
Files

## 2.2.4.7.2.2.4 Ensure 'Excel 2 worksheets' is set to 'Enabled: Open/Save blocked, use open policy' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: Open/Save blocked, use open policy.
User Configuration\Administrative Templates\Microsoft Excel 2016\Excel
Options\Security\Trust Center\File Block Settings\Excel 2 Worksheets

## 2.2.4.7.2.2.5 Ensure 'Excel 3 macrosheets and add-in files' is set to 'Enabled: Open/Save blocked, use open policy' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: Open/Save blocked, use open policy.
User Configuration\Administrative Templates\Microsoft Excel 2016\Excel
Options\Security\Trust Center\File Block Settings\Excel 3 Macrosheets and Add-in
Files

## 2.2.4.7.2.2.6 Ensure 'Excel 3 worksheets' is set to 'Enabled: Open/Save blocked, use open policy' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: Open/Save blocked, use open policy.
User Configuration\Administrative Templates\Microsoft Excel 2016\Excel
Options\Security\Trust Center\File Block Settings\Excel 3 Worksheets

## 2.2.4.7.2.2.7 Ensure 'Excel 4 macrosheets and add-in files' is set to 'Enabled: Open/Save blocked, use open policy' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: Open/Save blocked, use open policy.
User Configuration\Administrative Templates\Microsoft Excel 2016\Excel
Options\Security\Trust Center\File Block Settings\Excel 4 macrosheets and add-in
Files

## 2.2.4.7.2.2.8 Ensure 'Excel 4 workbooks' is set to 'Enabled: Open/Save blocked, use open policy' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: Open/Save blocked, use open policy.
User Configuration\Administrative Templates\Microsoft Excel 2016\Excel
Options\Security\Trust Center\File Block Settings\Excel 4 Workbooks

## 2.2.4.7.2.2.9 Ensure 'Excel 4 worksheets' is set to 'Enabled: Open/Save blocked, use open policy' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: Open/Save blocked, use open policy.
User Configuration\Administrative Templates\Microsoft Excel 2016\Excel
Options\Security\Trust Center\File Block Settings\Excel 4 Worksheets

## 2.2.4.7.2.2.10 Ensure 'Excel 95 workbooks' is set to 'Enabled: Open/Save Blocked, Use Open Policy' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: Open/Save blocked, use open policy.
User Configuration\Administrative Templates\Microsoft Excel 2016\Excel
Options\Security\Trust Center\File Block Settings\Excel 95 Workbooks

## 2.2.4.7.2.2.11 Ensure 'Excel 95-97 workbooks and templates' is set to 'Enabled: Open/Save Blocked, Use Open Policy' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: Open/Save blocked, use open policy.
User Configuration\Administrative Templates\Microsoft Excel 2016\Excel
Options\Security\Trust Center\File Block Settings\Excel 95-97 Workbooks and
Templates

## 2.2.4.7.2.2.12 Ensure 'Excel 97-2003 workbooks and templates' is set to 'Enabled: Open/Save Blocked, Use Open Policy' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: Open/Save blocked, use open policy.
User Configuration\Administrative Templates\Microsoft Excel 2016\Excel
Options\Security\Trust Center\File Block Settings\Excel 97-2003 workbooks and
templates

## 2.2.4.7.2.2.13 Ensure 'Set default file block behavior' is set to 'Enabled: Blocked files are not opened' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: Blocked files are not opened.
User Configuration\Administrative Templates\Microsoft Excel 2016\Excel
Options\Security\Trust Center\File Block Settings\Set Default File Block Behavior

## 2.2.4.7.2.2.14 Ensure 'Web pages and Excel 2003 XML spreadsheets' is set to 'Enabled: Open/Save blocked, use open policy' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: Open/Save blocked, use open policy.
User Configuration\Administrative Templates\Microsoft Excel 2016\Excel
Options\Security\Trust Center\File Block Settings\Web Pages and Excel 2003 XML
Spreadsheets

## 2.2.4.7.2.3.1 Ensure 'Always open untrusted database files in Protected View' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled.
User Configuration\Administrative Templates\Microsoft Excel 2016\Excel
Options\Security\Trust Center\Protected View\Always open untrusted database files
in Protected View

## 2.2.4.7.2.3.2 Ensure 'Do not open files from the internet zone in Protected View' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled.
User Configuration\Administrative Templates\Microsoft Excel 2016\Excel
Options\Security\Trust Center\Protected View\Do not open files from the internet
zone in Protected View

## 2.2.4.7.2.3.3 Ensure 'Do not open files in unsafe locations in Protected View' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled.
User Configuration\Administrative Templates\Microsoft Excel 2016\Excel
Options\Security\Trust Center\Protected View\Do Not Open Files in Unsafe Locations
in Protected View

## 2.2.4.7.2.3.4 Ensure 'Set document behavior if file validation fails' is set to 'Enabled: Open in Protected View' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: Open in Protected View.
User Configuration\Administrative Templates\Microsoft Excel 2016\Excel
Options\Security\Trust Center\Protected View\Set document behavior if file
validation fails

## 2.2.4.7.2.3.5 Ensure 'Set document behavior if file validation fails' is set to 'Unchecked: Do not allow edit' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Unchecked: Do not allow edit.
User Configuration\Administrative Templates\Microsoft Excel 2016\Excel
Options\Security\Trust Center\Protected View\Set document behavior if file
validation fails

## 2.2.4.7.2.3.6 Ensure 'Turn off Protected View for attachments opened from Outlook' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled.
User Configuration\Administrative Templates\Microsoft Excel 2016\Excel
Options\Security\Trust Center\Protected View\Turn off Protected View for
attachments opened from Outlook

## 2.2.4.7.2.4.1 Ensure 'Allow Trusted Locations on the network' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled.
User Configuration\Administrative Templates\Microsoft Excel 2016\Excel
Options\Security\Trust Center\Trusted Locations\Allow Trusted Locations on the
network

## 2.2.4.7.2.4.2 Ensure 'Disable all trusted locations' is set to 'Enabled' (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to
Enabled.
User Configuration\Administrative Templates\Microsoft Excel 2016\Excel
Options\Security\Trust Center\Trusted Locations\Disable all trusted locations

## 2.2.4.7.2.5 Ensure 'Block Excel XLL Add-ins that come from an untrusted source' is set to 'Enabled: Blocked' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:
User Configuration\Administrative Templates\Microsoft Excel 2016\Excel
Options\Security\Trust Center\Block Excel XLL Add-ins that come from an untrusted
source

## 2.2.4.7.2.6 Ensure 'Block macros from running in Office files from the internet' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled.
User Configuration\Administrative Templates\Microsoft Excel 2016\Excel
Options\Security\Trust Center\Block macros from running in Office files from the
internet

## 2.2.4.7.2.7 Ensure 'Disable Trust Bar Notification for unsigned application add-ins and block them' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled.
User Configuration\Administrative Templates\Microsoft Excel 2016\Excel
Options\Security\Trust Center\Disable Trust Bar Notification for unsigned
application add-ins and block them

## 2.2.4.7.2.8 Ensure 'Macro Notification Settings' is set to 'Enabled: Disable VBA macros except digitally signed macros' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: Disable VBA macros except digitally signed macros.
User Configuration\Administrative Templates\Microsoft Excel 2016\Excel
Options\Security\Trust Center\Macro Notification Settings

## 2.2.4.7.2.9 Ensure 'Macro Notification Settings' is set to 'Require macros to be signed by a trusted publisher' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Require macros to be signed by a trusted publisher.
User Configuration\Administrative Templates\Microsoft Excel 2016\Excel
Options\Security\Trust Center\Macro Notification Settings

## 2.2.4.7.2.10 Ensure 'Prevent Excel from running XLM macros' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled.
User Configuration\Administrative Templates\Microsoft Excel 2016\Excel
Options\Security\Trust Center\Prevent Excel from running XLM macros

## 2.2.4.7.2.11 Ensure 'Require that application add-ins are signed by Trusted Publisher' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled.
User Configuration\Administrative Templates\Microsoft Excel 2016\Excel
Options\Security\Trust Center\Require that application add-ins are signed by
Trusted Publisher

## 2.2.4.7.2.12 Ensure 'Store macro in Personal Macro Workbook by default' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled.
User Configuration\Administrative Templates\Microsoft Excel 2016\Excel
Options\Security\Trust Center\Store Macro In Personal Macro Workbook by Default

## 2.2.4.7.2.13 Ensure 'Trust access to Visual Basic Project' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled.
User Configuration\Administrative Templates\Microsoft Excel 2016\Excel
Options\Security\Trust Center\Trust Access To Visual Basic Project

## 2.2.4.7.3 Ensure 'Force file extension to match file type' is set to 'Enabled: Always match file type' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: Always match file type.
User Configuration\Administrative Templates\Microsoft Excel 2016\Excel
Options\Security\Force File Extension to Match File Type

## 2.2.4.7.4 Ensure 'Scan encrypted macros in Excel Open XML workbooks' is set to 'Enabled: Scan encrypted macros (default)' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: Scan encrypted macros (default).
User Configuration\Administrative Templates\Microsoft Excel 2016\Excel
Options\Security\Scan Encrypted Macros in Excel Open XML Workbooks

## 2.2.4.7.5 Ensure 'Turn off file validation' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled.
User Configuration\Administrative Templates\Microsoft Excel 2016\Excel
Options\Security\Turn Off File Validation

## 2.2.4.7.6 Ensure 'WEBSERVICE Function Notification Settings' is set to 'Enabled: Disable all without notification' or 'Enabled: Disable all with notification' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: Disable all without notification or Enabled: Disable all
with notification.
User Configuration\Administrative Templates\Microsoft Excel 2016\Excel
Options\Security\WEBSERVICE Function Notification Settings

## 2.3.8.1 Ensure 'Document Information Panel Beaconing UI' is set to 'Enabled: Always show UI' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: Always show UI:
User Configuration\Administrative Templates\Microsoft Office 2016\Document
Information Panel\Document Information Panel Beaconing UI

## 2.3.12.1.2 Ensure 'Disable UI extending from documents and templates' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: Disallow in Word, Excel, PowerPoint, Access, Outlook,
Publisher, Project, Visio, InfoPath:
User Configuration\Administrative Templates\Microsoft Office 2016\Global
Options\Customize\Disable UI extending from documents and templates

## 2.3.18.1 Ensure 'Allow users with earlier versions of Office to read with browsers...' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:
User Configuration\Administrative Templates\Microsoft Office 2016\Manage Restricted
Permissions\Allow users with earlier versions of Office to read with browsers...

## 2.3.18.2 Ensure 'Always expand groups in Office when restricting permission for documents' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:
User Configuration\Administrative Templates\Microsoft Office 2016\Manage Restricted
Permissions\Always expand groups in office when restricting permission for
documents

## 2.3.18.3 Ensure 'Always require users to connect to verify permission' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:
User Configuration\Administrative Templates\Microsoft Office 2016\Manage Restricted
Permissions\Always require users to connect to verify permission

## 2.3.18.4 Ensure 'Never allow users to specify groups when restricting permission for documents' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:
User Configuration\Administrative Templates\Microsoft Office 2016\Manage Restricted
Permissions\Never Allow Users to Specify Groups When Restricting Permission for
Documents

## 2.3.22.2 Ensure 'Block signing into Office' is set to 'Enabled: Org ID only' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: Org ID only:
User Configuration\Administrative Templates\Microsoft Office
2016\Miscellaneous\Block Signing into Office

## 2.3.22.3 Ensure 'Control Blogging' is set to 'Enabled: All Blogging Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: All Blogging Disabled:
User Configuration\Administrative Templates\Microsoft Office
2016\Miscellaneous\Control Blogging

## 2.3.23.1 Ensure 'Block opening of pre-release versions of file formats new to Excel 2016 through the Compatibility Pack for Office 2016 and Excel 2016 Converter' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:
User Configuration\Administrative Templates\Microsoft Office 2016\Office 2016
Converters\Block opening of pre-release versions of file formats new to Excel 2016
through the Compatibility Pack for Office 2016 and Excel 2016 Converter

## 2.3.23.2 Ensure 'Block opening of pre-release versions of file formats new to PowerPoint 2016 through the Compatibility Pack for Office 2016 and PowerPoint 2016 Converter' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:
User Configuration\Administrative Templates\Microsoft Office 2016\Office 2016
Converters\Block opening of pre-release versions of file formats new to PowerPoint
2016 through the Compatibility Pack for Office 2016 and PowerPoint 2016 Converter

## 2.3.24.2 Ensure 'Remove Office Presentation Service from the list of online presentation services in PowerPoint and Word' is set to 'Enabled' (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to
Enabled:
User Configuration\Administrative Templates\Microsoft Office 2016\Present
Online\Remove Office Presentation Service from the list of online presentation
services in PowerPoint and Word

## 2.3.25.1.1 Ensure 'Allow users to submit feedback to Microsoft' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:
User Configuration\Administrative Templates\Microsoft Office 2016\Privacy\Trust
Center\Allow users to submit feedback to Microsoft

## 2.3.25.1.2 Ensure 'Automatically receive small updates to improve reliability' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:
User Configuration\Administrative Templates\Microsoft Office 2016\Privacy\Trust
Center\Automatically Receive Small Updates to Improve Reliability

## 2.3.25.1.3 Ensure 'Disable Opt-in Wizard on first run' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:
User Configuration\Administrative Templates\Microsoft Office 2016\Privacy\Trust
Center\Disable Opt-in Wizard on First Run

## 2.3.25.1.4 Ensure 'Enable Customer Experience Improvement Program' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:
User Configuration\Administrative Templates\Microsoft Office 2016\Privacy\Trust
Center\Enable Customer Experience Improvement Program

## 2.3.25.1.5 Ensure 'Send personal information' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:
User Configuration\Administrative Templates\Microsoft Office 2016\Privacy\Trust
Center\Send personal information

## 2.3.27.3.4 Ensure 'Allow mix of policy and user locations' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:
User Configuration\Administrative Templates\Microsoft Office 2016\Security
Settings\Trust Center\Allow mix of policy and user locations

## 2.3.27.4 Ensure 'ActiveX Control Initialization' is set to 'Enabled: 6' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: 6
User Configuration\Administrative Templates\Microsoft Office 2016\Security
Settings\ActiveX Control Initialization

## 2.3.27.5 Ensure 'Allow Basic Authentication prompts from network proxies' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:
User Configuration\Administrative Templates\Microsoft Office 2016\Security
Settings\Allow Basic Authentication prompts from network proxies

## 2.3.27.6 Ensure 'Allow VBA to load typelib references by path from untrusted intranet locations' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:
User Configuration\Administrative Templates\Microsoft Office 2016\Security
Settings\Allow VBA to load typelib references by path from untrusted intranet
locations

## 2.3.27.7 Ensure 'Automation Security' is set to 'Enabled: Disable Macros by default' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: Disable Macros by default:
User Configuration\Administrative Templates\Microsoft Office 2016\Security
Settings\Automation Security

## 2.3.27.8 Ensure 'Control how Office handles form-based sign-in prompts' is set to 'Enabled: Block all prompts' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: Block all prompts:
User Configuration\Administrative Templates\Microsoft Office 2016\Security
Settings\Control how Office handles form-based sign-in prompts

## 2.3.27.9 Ensure 'Disable additional security checks on VBA library references that may refer to unsafe locations on the local machine' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:
User Configuration\Administrative Templates\Microsoft Office 2016\Security
Settings\Disable additional security checks on VBA library references that may
refer to unsafe locations on the local machine

## 2.3.27.10 Ensure 'Disable all Trust Bar notifications for security issues' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:
User Configuration\Administrative Templates\Microsoft Office 2016\Security
Settings\Disable all Trust Bar notifications for security issues

## 2.3.27.11 Ensure 'Disable password to open UI' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:
User Configuration\Administrative Templates\Microsoft Office 2016\Security
Settings\Disable password to open UI

## 2.3.27.12 Ensure 'Encryption mode for Information Rights Management (IRM)' is set to 'Enabled: Cipher Block Chaining (CBC)' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: Cipher Block Chaining (CBC):
User Configuration\Administrative Templates\Microsoft Office 2016\Security
Settings\Encryption mode for Information Rights Management (IRM)

## 2.3.27.13 Ensure 'Encryption type for password protected Office 97-2003 files' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: Microsoft Enhanced RSA and AES Cryptographic
Provider,AES 256,256:
User Configuration\Administrative Templates\Microsoft Office 2016\Security
Settings\Encryption type for password protected Office 97-2003 files

## 2.3.27.14 Ensure 'Encryption type for password protected Office Open XML files' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: Microsoft Enhanced RSA and AES Cryptographic
Provider,AES 256,256:
User Configuration\Administrative Templates\Microsoft Office 2016\Security
Settings\Encryption type for password protected Office Open XML files

## 2.3.27.15 Ensure 'Load Controls in Forms3' is set to 'Enabled: 4' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: 4:
User Configuration\Administrative Templates\Microsoft Office 2016\Security
Settings\Load Controls in Forms3

## 2.3.27.16 Ensure 'Macro Runtime Scan Scope' is set to 'Enabled: Enable for all documents' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: Enable for all documents:
User Configuration\Administrative Templates\Microsoft Office 2016\Security
Settings\Macro Runtime Scan Scope

## 2.3.27.17 Ensure 'Protect document metadata for password protected files' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:
User Configuration\Administrative Templates\Microsoft Office 2016\Security
Settings\Protect document metadata for password protected files

## 2.3.27.18 Ensure 'Protect document metadata for rights managed Office Open XML Files' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:
User Configuration\Administrative Templates\Microsoft Office 2016\Security
Settings\Protect document metadata for rights managed Office Open XML Files

## 2.3.27.19 Ensure 'Suppress hyperlink warnings' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:
User Configuration\Administrative Templates\Microsoft Office 2016\Security
Settings\Suppress Hyperlink Warnings

## 2.3.27.20 Ensure 'Disable All ActiveX' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:
User Configuration\Administrative Templates\Microsoft Office 2016\Security
Settings\Disable All ActiveX

## 2.3.28.2 Ensure 'Disable the Office client from polling the SharePoint Server for published links' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:
User Configuration\Administrative Templates\Microsoft Office 2016\Server
Settings\Disable the Office client from polling the SharePoint Server for published
links

## 2.3.29.1.1 Ensure 'Disable Internet Fax feature' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:
User Configuration\Administrative Templates\Microsoft Office
2016\Services\Fax\Disable Internet Fax Feature

## 2.3.31.1 Ensure 'Legacy format signatures' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:
User Configuration\Administrative Templates\Microsoft Office 2016\Signing\Legacy
format signatures

## 2.3.31.2 Ensure 'Suppress external signature services menu item' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:
User Configuration\Administrative Templates\Microsoft Office 2016\Signing\Suppress
external signature services menu item

## 2.3.32.1 Ensure 'Disable Smart Document's use of manifests' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:
User Configuration\Administrative Templates\Microsoft Office 2016\Smart Documents
(Word, Excel)\Disable Smart Document's Use of Manifests

## 2.3.36.1.1 Ensure 'Conversion Service Options' is set to 'Enabled: Do not allow to use Microsoft Conversion Service' (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to
Enabled: Do not allow to use Microsoft Conversion Service:
User Configuration\Administrative Templates\Microsoft Office 2016\Tools | Options |
General | Service Options...\Online Content\Conversion Service\Conversion Service
Options

## 2.3.36.2.1 Ensure 'Online Content Options' is set to 'Enabled: Do not allow Office to connect to the Internet' (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to
Enabled: Do not allow Office to connect to the Internet:
User Configuration\Administrative Templates\Microsoft Office 2016\Tools | Options |
General | Service Options...\Online Content\Online Content Options

## 2.3.37.3.1 Ensure 'Open Office documents as read/write while browsing' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:
User Configuration\Administrative Templates\Microsoft Office 2016\Tools | Options |
General | Web Options...\Files\Open Office Documents as Read/Write While Browsing

## 2.3.38.1.1 Ensure 'Improve Proofing Tools' is set to 'Disabled' (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to
Disabled:
User Configuration\Administrative Templates\Microsoft Office 2016\Tools | Options |
Spelling\Proofing Data Collection\Improve Proofing Tools

## 2.5.1.2.1 Ensure 'Authentication with Exchange server' is set to 'Enabled: Kerberos Password Authentication' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: Kerberos Password Authentication:
User Configuration\Administrative Templates\Microsoft Outlook 2016\Account
Settings\Exchange\Authentication with Exchange Server

## 2.5.1.2.2 Ensure 'Do not allow users to change permissions on folders' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:
User Configuration\Administrative Templates\Microsoft Outlook 2016\Account
Settings\Exchange\Do not allow users to change permissions on folders

## 2.5.1.2.3 Ensure 'Enable RPC encryption' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:
User Configuration\Administrative Templates\Microsoft Outlook 2016\Account
Settings\Exchange\Enable RPC encryption

## 2.5.1.5.1 Ensure 'Automatically download attachments' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:
User Configuration\Administrative Templates\Microsoft Outlook 2016\Account
Settings\Internet Calendars\Automatically download attachments

## 2.5.1.5.2 Ensure 'Do not include Internet Calendar integration in Outlook' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:
User Configuration\Administrative Templates\Microsoft Outlook 2016\Account
Settings\Internet Calendars\Do not include Internet Calendar integration in Outlook

## 2.5.1.6.1 Ensure 'Download full text of articles as HTML attachments' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:
User Configuration\Administrative Templates\Microsoft Outlook 2016\Account
Settings\RSS Feeds\Download full text of articles as HTML attachments

## 2.5.1.6.2 Ensure 'Synchronize Outlook RSS Feeds with Common Feed List' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:
User Configuration\Administrative Templates\Microsoft Outlook 2016\Account
Settings\RSS Feeds\Synchronize Outlook RSS Feeds with Common Feed List

## 2.5.1.6.3 Ensure 'Turn off RSS feature' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:
User Configuration\Administrative Templates\Microsoft Outlook 2016\Account
Settings\RSS Feeds\Turn Off RSS Feature

## 2.5.4.1 Ensure 'Do not allow Home Page URL to be set in folder Properties' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:
User Configuration\Administrative Templates\Microsoft Outlook 2016\Folder Home
Pages for Outlook Special Folders\Do not allow Home Page URL to be set in folder
Properties

## 2.5.7.1 Ensure 'Disable user entries to server list' is set to 'Enabled: Publish default, disallow others' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: Publish default, disallow others:
User Configuration\Administrative Templates\Microsoft Outlook 2016\Meeting
Workspace\Disable user entries to server list

## 2.5.9.2.1 Ensure 'PST Null Data on Delete' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:
User Configuration\Administrative Templates\Microsoft Outlook
2016\Miscellaneous\PST Settings\PST Null Data on Delete

## 2.5.10.4.2.2 Ensure 'Plain Text Options' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:
User Configuration\Administrative Templates\Microsoft Outlook 2016\Outlook
Options\Mail Format\Internet Formatting\Plain text options

## 2.5.10.6.1.2 Ensure 'Do not allow folders in non-default stores to be set as folder home pages' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:
User Configuration\Administrative Templates\Microsoft Outlook 2016\Outlook
Options\Other\Advanced\Do not allow folders in non-default stores to be set as
folder home pages

## 2.5.10.6.1.3 Ensure 'Do not allow Outlook object model scripts to run for public folders' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:
User Configuration\Administrative Templates\Microsoft Outlook 2016\Outlook
Options\Other\Advanced\Do not allow Outlook object model scripts to run for public
folders

## 2.5.10.6.1.4 Ensure 'Do not allow Outlook object model scripts to run for shared folders' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:
User Configuration\Administrative Templates\Microsoft Outlook 2016\Outlook
Options\Other\Advanced\Do not allow Outlook object model scripts to run for shared
folders

## 2.5.10.6.1.5 Ensure 'Use Unicode format when dragging e-mail message to file system' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:
User Configuration\Administrative Templates\Microsoft Outlook 2016\Outlook
Options\Other\Advanced\Use Unicode format when dragging e-mail message to file
system

## 2.5.10.6.3 Ensure 'Make Outlook the default program for E-mail, Contacts, and Calendar' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:
User Configuration\Administrative Templates\Microsoft Outlook 2016\Outlook
Options\Other\Make Outlook the default program for E-mail, Contacts, and Calendar

## 2.5.10.8.1.2.1 Ensure 'Access to published calendars' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:
User Configuration\Administrative Templates\Microsoft Outlook 2016\Outlook
Options\Preferences\Calendar Options\Office.com Sharing Service\Access to published
calendars

## 2.5.10.8.1.2.2 Ensure 'Prevent publishing to a DAV server' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:
User Configuration\Administrative Templates\Microsoft Outlook 2016\Outlook
Options\Preferences\Calendar Options\Office.com Sharing Service\Prevent publishing
to a DAV server

## 2.5.10.8.1.2.3 Ensure 'Prevent publishing to Office.com' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:
User Configuration\Administrative Templates\Microsoft Outlook 2016\Outlook
Options\Preferences\Calendar Options\Office.com Sharing Service\Prevent publishing
to Office.com

## 2.5.10.8.1.2.4 Ensure 'Restrict level of calendar details users can publish' is set to 'Enabled: Disables Full details and Limited details' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: Disables 'Full details' and 'Limited details':
User Configuration\Administrative Templates\Microsoft Outlook 2016\Outlook
Options\Preferences\Calendar Options\Office.com Sharing Service\Restrict level of
calendar details users can publish

## 2.5.10.8.1.2.5 Ensure 'Restrict upload method' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:
User Configuration\Administrative Templates\Microsoft Outlook 2016\Outlook
Options\Preferences\Calendar Options\Office.com Sharing Service\Restrict upload
method

## 2.5.10.8.4.1 Ensure 'Add e-mail recipients to users' Safe Senders Lists' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:
User Configuration\Administrative Templates\Microsoft Outlook 2016\Outlook
Options\Preferences\Junk E-mail\Add e-mail recipients to users' Safe Senders Lists

## 2.5.10.8.4.2 Ensure 'Hide Junk Mail UI' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:
User Configuration\Administrative Templates\Microsoft Outlook 2016\Outlook
Options\Preferences\Junk E-mail\Hide Junk Mail UI

## 2.5.10.8.4.3 Ensure 'Junk E-mail protection level' is set to 'Enabled: High' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: High:
User Configuration\Administrative Templates\Microsoft Outlook 2016\Outlook
Options\Preferences\Junk E-mail\Junk E-mail protection level

## 2.5.10.8.4.4 Ensure 'Trust e-mail from contacts' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:
User Configuration\Administrative Templates\Microsoft Outlook 2016\Outlook
Options\Preferences\Junk E-mail\Trust e-mail from contacts

## 2.5.10.11 Ensure 'Internet and network paths into hyperlinks' is set to 'Disabled' (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to
Disabled:
User Configuration\Administrative Templates\Microsoft Outlook 2016\Outlook
Options\Internet and Network Paths into Hyperlinks

## 2.5.11.1 Ensure 'Turn off Outlook Social Connector' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:
User Configuration\Administrative Templates\Microsoft Outlook 2016\Outlook Social
Connector\Turn off Outlook Social Connector

## 2.5.14.1.1 Ensure 'Automatically download content for e-mail from people in Safe Senders and Safe Recipients Lists' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:
User Configuration\Administrative Templates\Microsoft Outlook
2016\Security\Automatic Picture Download Settings\Automatically download content
for e-mail from people in Safe Senders and Safe Recipients Lists

## 2.5.14.1.2 Ensure 'Block Trusted Zones' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:
User Configuration\Administrative Templates\Microsoft Outlook
2016\Security\Automatic Picture Download Settings\Block Trusted Zones

## 2.5.14.1.3 Ensure 'Display pictures and external content in HTML e-mail' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:
User Configuration\Administrative Templates\Microsoft Outlook
2016\Security\Automatic Picture Download Settings\Display pictures and external
content in HTML e-mail

## 2.5.14.1.4 Ensure 'Do not permit download of content from safe zones' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:
User Configuration\Administrative Templates\Microsoft Outlook
2016\Security\Automatic Picture Download Settings\Do not permit download of content
from safe zones

## 2.5.14.1.5 Ensure 'Include Internet in Safe Zones for Automatic Picture Download' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:
User Configuration\Administrative Templates\Microsoft Outlook
2016\Security\Automatic Picture Download Settings\Include Internet in Safe Zones
for Automatic Picture Download

## 2.5.14.2.1.1 Ensure 'Attachment Secure Temporary Folder' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:
User Configuration\Administrative Templates\Microsoft Outlook
2016\Security\Cryptography\Signature Status dialog box\Attachment Secure Temporary
Folder

## 2.5.14.2.1.2 Ensure 'Missing CRLs' is set to 'Enabled: Error' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: Error.
User Configuration\Administrative Templates\Microsoft Outlook
2016\Security\Cryptography\Signature Status dialog box\Missing CRLs

## 2.5.14.2.1.3 Ensure 'Missing Root Certificates' is set to 'Enabled: Error' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: Error:
User Configuration\Administrative Templates\Microsoft Outlook
2016\Security\Cryptography\Signature Status dialog box\Missing root certificates

## 2.5.14.2.1.4 Ensure 'Promote Level 2 errors as errors, not warnings' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:
User Configuration\Administrative Templates\Microsoft Outlook
2016\Security\Cryptography\Signature Status dialog box\Promote Level 2 errors as
errors, not warnings

## 2.5.14.2.1.5 Ensure 'Retrieving CRLs (Certificate Revocation Lists)' is set to 'Enabled: When online always retrieve the CRL' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: When online always retrieve the CRL:
User Configuration\Administrative Templates\Microsoft Outlook
2016\Security\Cryptography\Signature Status dialog box\Retrieving CRLs (Certificate
Revocation Lists)

## 2.5.14.2.2 Ensure 'Do not display 'Publish to GAL' button' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:
User Configuration\Administrative Templates\Microsoft Outlook
2016\Security\Cryptography\Do not display 'Publish to GAL' button

## 2.5.14.2.3 Ensure 'Do not provide Continue option on Encryption warning dialog boxes' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:
User Configuration\Administrative Templates\Microsoft Outlook
2016\Security\Cryptography\Do not provide Continue option on Encryption warning
dialog boxes

## 2.5.14.2.4 Ensure 'Message Formats' is set to 'Enabled: S/MIME' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: S/MIME:
User Configuration\Administrative Templates\Microsoft Outlook
2016\Security\Cryptography\Message Formats

## 2.5.14.2.5 Ensure 'Minimum encryption settings' is set to 'Enabled: 256' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: 256:
User Configuration\Administrative Templates\Microsoft Outlook
2016\Security\Cryptography\Minimum encryption settings

## 2.5.14.2.6 Ensure 'S/MIME interoperability with external clients:' is set to 'Enabled: Handle internally' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: Handle internally:
User Configuration\Administrative Templates\Microsoft Outlook
2016\Security\Cryptography\S/MIME interoperability with external clients:

## 2.5.14.2.7 Ensure 'Signature Warning' is set to 'Enabled: Always warn about invalid signatures' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: Always warn about invalid signatures:
User Configuration\Administrative Templates\Microsoft Outlook
2016\Security\Cryptography\Signature Warning

## 2.5.14.3.1.1 Ensure 'Allow users to demote attachments to Level 2' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:
User Configuration\Administrative Templates\Microsoft Outlook
2016\Security\Security Form Settings\Attachment Security\Allow users to demote
attachments to Level 2

## 2.5.14.3.1.2 Ensure 'Display Level 1 attachments' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:
User Configuration\Administrative Templates\Microsoft Outlook
2016\Security\Security Form Settings\Attachment Security\Display Level 1
attachments

## 2.5.14.3.1.3 Ensure 'Do not prompt about Level 1 attachments when closing an item' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:
User Configuration\Administrative Templates\Microsoft Outlook
2016\Security\Security Form Settings\Attachment Security\Do not prompt about Level
1 attachments when closing an item

## 2.5.14.3.1.4 Ensure 'Do not prompt about Level 1 attachments when sending an item' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:
User Configuration\Administrative Templates\Microsoft Outlook
2016\Security\Security Form Settings\Attachment Security\Do not prompt about Level
1 attachments when sending an item

## 2.5.14.3.1.5 Ensure 'Remove file extensions blocked as Level 1' is set to 'Enabled: ;' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled and enter a single semicolon (;) in the file extensions field, leaving no other
extensions listed:
User Configuration\Administrative Templates\Microsoft Outlook
2016\Security\Security Form Settings\Attachment Security\Remove file extensions
blocked as Level 1

## 2.5.14.3.1.6 Ensure 'Remove file extensions blocked as Level 2' is set to 'Enabled: ;' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled and enter a single semicolon (;) in the file extensions field, leaving no other
extensions listed:
User Configuration\Administrative Templates\Microsoft Outlook
2016\Security\Security Form Settings\Attachment Security\Remove file extensions
blocked as Level 2

## 2.5.14.3.2.1 Ensure 'Allow scripts in one-off Outlook forms' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:
User Configuration\Administrative Templates\Microsoft Outlook
2016\Security\Security Form Settings\Custom Form Security\Allow scripts in one-off
Outlook forms

## 2.5.14.3.2.2 Ensure 'Set Outlook object model custom actions execution prompt' is set to 'Enabled: Automatically Deny' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: Automatically Deny:
User Configuration\Administrative Templates\Microsoft Outlook
2016\Security\Security Form Settings\Custom Form Security\Set Outlook object model
custom actions execution prompt

## 2.5.14.3.3.2 Ensure 'Configure Outlook object model prompt when accessing an address book' is set to 'Enabled: Automatically Deny' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: Automatically Deny:
User Configuration\Administrative Templates\Microsoft Outlook
2016\Security\Security Form Settings\Programmatic Security\Configure Outlook object
model prompt when accessing an address book

## 2.5.14.3.3.3 Ensure 'Configure Outlook object model prompt When accessing the Formula property of a UserProperty object' is set to 'Enabled: Automatically Deny' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: Automatically Deny:
User Configuration\Administrative Templates\Microsoft Outlook
2016\Security\Security Form Settings\Programmatic Security\Configure Outlook object
model prompt When accessing the Formula property of a UserProperty object

## 2.5.14.3.3.4 Ensure 'Configure Outlook object model prompt when executing Save As' is set to 'Enabled: Automatically Deny' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: Automatically Deny:
User Configuration\Administrative Templates\Microsoft Outlook
2016\Security\Security Form Settings\Programmatic Security\Configure Outlook object
model prompt when executing Save As

## 2.5.14.3.3.5 Ensure 'Configure Outlook object model prompt when reading address information' is set to 'Enabled: Automatically Deny' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: Automatically Deny:
User Configuration\Administrative Templates\Microsoft Outlook
2016\Security\Security Form Settings\Programmatic Security\Configure Outlook object
model prompt when reading address information

## 2.5.14.3.3.6 Ensure 'Configure Outlook object model prompt when responding to meeting and task requests' is set to 'Enabled: Automatically Deny' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: Automatically Deny:
User Configuration\Administrative Templates\Microsoft Outlook
2016\Security\Security Form Settings\Programmatic Security\Configure Outlook object
model prompt when responding to meeting and task requests
Important: For this setting to apply, the Outlook Security Mode setting must be enabled
in User Configuration\Administrative Templates\Microsoft Outlook
2016\Security\Security with Use Outlook Security Group Policy selected, as set in this
benchmark in Section 2.5.14.3.

## 2.5.14.3.3.7 Ensure 'Configure Outlook object model prompt when sending mail' is set to 'Enabled: Automatically Deny' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: Automatically Deny:
User Configuration\Administrative Templates\Microsoft Outlook
2016\Security\Security Form Settings\Programmatic Security\Configure Outlook object
model prompt when sending mail

## 2.5.14.3.4 Ensure 'Outlook Security Mode' is set to 'Enabled: Use Outlook Security Group Policy' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: Use Outlook Security Group Policy:
User Configuration\Administrative Templates\Microsoft Outlook
2016\Security\Security Form Settings\Outlook Security Mode

## 2.5.14.4.1 Ensure 'Allow hyperlinks in suspected phishing e-mail messages' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:
User Configuration\Administrative Templates\Microsoft Outlook 2016\Security\Trust
Center\Allow hyperlinks in suspected phishing e-mail messages

## 2.5.14.4.2 Ensure 'Security setting for macros' is set to 'Enabled: Warn for signed, disable unsigned' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: Warn for signed, disable unsigned:
User Configuration\Administrative Templates\Microsoft Outlook 2016\Security\Trust
Center\Security setting for macros

## 2.5.14.5 Ensure 'Allow Active X One Off Forms' is set to 'Enabled: Load only Outlook Controls' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: Load only Outlook Controls:
User Configuration\Administrative Templates\Microsoft Outlook 2016\Security\Allow
Active X One Off Forms

## 2.5.14.6 Ensure 'Disable 'Remember password' for Internet e-mail accounts' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:
User Configuration\Administrative Templates\Microsoft Outlook 2016\Security\Disable
'Remember password' for Internet e-mail accounts

## 2.5.14.7 Ensure 'Do not automatically sign replies' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:
User Configuration\Administrative Templates\Microsoft Outlook 2016\Security\Do not
automatically sign replies

## 2.5.14.8 Ensure 'Prevent users from customizing attachment security settings' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:
User Configuration\Administrative Templates\Microsoft Outlook 2016\Security\Prevent
users from customizing attachment security settings

## 2.5.14.9 Ensure 'Prompt user to choose security settings if default settings fail' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:
User Configuration\Administrative Templates\Microsoft Outlook 2016\Security\Prompt
user to choose security settings if default settings fail

## 2.6.5.2 Ensure 'Disable Slide Update' is set to 'Enabled' (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to
Enabled:
User Configuration\Administrative Templates\Microsoft PowerPoint
2016\Miscellaneous\Disable Slide Update

## 2.6.6.5.1 Ensure 'Default file format' is set to 'Enabled: PowerPoint Presentation (*pptx)' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: PowerPoint Presentation (*pptx):
User Configuration\Administrative Templates\Microsoft PowerPoint 2016\PowerPoint
Options\Save\Default file format

## 2.6.6.6.2.1.1 Ensure 'PowerPoint 97-2003 presentations, shows, templates and add-in files' is set to 'Enabled: Open/Save blocked, use open policy' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: Open/Save blocked, use open policy.
User Configuration\Administrative Templates\Microsoft PowerPoint 2016\PowerPoint
Options\Security\Trust Center\File Block Settings\PowerPoint 97-2003 presentations,
shows, templates and add-in files

## 2.6.6.6.2.1.2 Ensure 'Set default file block behavior' is set to 'Enabled: Blocked files are not opened' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: Blocked files are not opened:
User Configuration\Administrative Templates\Microsoft PowerPoint 2016\PowerPoint
Options\Security\Trust Center\File Block Settings\Set Default File Block Behavior

## 2.6.6.6.2.2.1 Ensure 'Do not open files from the internet zone in Protected View' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled.
User Configuration\Administrative Templates\Microsoft PowerPoint 2016\PowerPoint
Options\Security\Trust Center\Protected View\Do not open files from the internet
zone in Protected View

## 2.6.6.6.2.2.2 Ensure 'Do not open files in unsafe locations in Protected View' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled.
User Configuration\Administrative Templates\Microsoft PowerPoint 2016\PowerPoint
Options\Security\Trust Center\Protected View\Do not open files in unsafe locations
in Protected View

## 2.6.6.6.2.2.3 Ensure 'Set document behavior if file validation fails' is set to 'Enabled: Open in Protected View' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: Open in Protected View.
User Configuration\Administrative Templates\Microsoft PowerPoint 2016\PowerPoint
Options\Security\Trust Center\Protected View\Set document behavior if file
validation fails

## 2.6.6.6.2.2.4 Ensure 'Set document behavior if file validation fails' is set to 'Unchecked: Do not allow edit' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Unchecked: Do not allow edit.
User Configuration\Administrative Templates\Microsoft PowerPoint 2016\PowerPoint
Options\Security\Trust Center\Protected View\Set document behavior if file
validation fails

## 2.6.6.6.2.2.5 Ensure 'Turn off Protected View for attachments opened from Outlook' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled.
User Configuration\Administrative Templates\Microsoft PowerPoint 2016\PowerPoint
Options\Security\Trust Center\Protected View\Turn off Protected View for
attachments opened from Outlook

## 2.6.6.6.2.3.1 Ensure 'Allow Trusted Locations on the network' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled.
User Configuration\Administrative Templates\Microsoft PowerPoint 2016\PowerPoint
Options\Security\Trust Center\Trusted Locations\Allow Trusted Locations on the
network

## 2.6.6.6.2.3.2 Ensure 'Disable all trusted locations' is set to 'Enabled' (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to
Enabled.
User Configuration\Administrative Templates\Microsoft PowerPoint 2016\PowerPoint
Options\Security\Trust Center\Trusted Locations\Disable all trusted locations

## 2.6.6.6.2.4 Ensure 'Block macros from running in Office files from the internet' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled.
User Configuration\Administrative Templates\Microsoft PowerPoint 2016\PowerPoint
Options\Security\Trust Center\Block macros from running in Office files from the
internet

## 2.6.6.6.2.5 Ensure 'Disable Trust Bar Notification for unsigned application add-ins and block them' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled.
User Configuration\Administrative Templates\Microsoft PowerPoint 2016\PowerPoint
Options\Security\Trust Center\Disable Trust Bar Notification for unsigned
application add-ins and block them

## 2.6.6.6.2.6 Ensure 'Require that application add-ins are signed by Trusted Publisher' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled.
User Configuration\Administrative Templates\Microsoft PowerPoint 2016\PowerPoint
Options\Security\Trust Center\Require that application add-ins are signed by
Trusted Publisher

## 2.6.6.6.2.7 Ensure 'Trust access to Visual Basic Project' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled.
User Configuration\Administrative Templates\Microsoft PowerPoint 2016\PowerPoint
Options\Security\Trust Center\Trust access to Visual Basic Project

## 2.6.6.6.2.8 Ensure 'VBA Macro Notification Settings' is set to 'Enabled: Disable all except digitally signed macros' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: Disable all except digitally signed macros.
User Configuration\Administrative Templates\Microsoft PowerPoint 2016\PowerPoint
Options\Security\Trust Center\VBA Macro Notification Settings

## 2.6.6.6.2.9 Ensure 'VBA Macro Notification Settings' is set to 'Require macros to be signed by a trusted publisher' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Require macros to be signed by a trusted publisher.
User Configuration\Administrative Templates\Microsoft PowerPoint 2016\PowerPoint
Options\Security\Trust Center\VBA Macro Notification Settings

## 2.6.6.6.3 Ensure 'Make hidden markup visible' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:
User Configuration\Administrative Templates\Microsoft PowerPoint 2016\PowerPoint
Options\Security\Make hidden markup visible

## 2.6.6.6.4 Ensure 'Run Programs' is set to 'Enabled: disable (don't run any programs)' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: disable (don't run any programs).
User Configuration\Administrative Templates\Microsoft PowerPoint 2016\PowerPoint
Options\Security\Run Programs

## 2.6.6.6.5 Ensure 'Scan encrypted macros in PowerPoint Open XML presentations' is set to 'Enabled: Scan encrypted macros' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: Scan encrypted macros.
User Configuration\Administrative Templates\Microsoft PowerPoint 2016\PowerPoint
Options\Security\Scan encrypted macros in PowerPoint Open XML presentations

## 2.6.6.6.6 Ensure 'Turn off file validation' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled.
User Configuration\Administrative Templates\Microsoft PowerPoint 2016\PowerPoint
Options\Security\Turn off file validation

## 2.6.6.6.7 Ensure 'Unblock automatic download of linked images' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:
User Configuration\Administrative Templates\Microsoft PowerPoint 2016\PowerPoint
Options\Security\Unblock automatic download of linked images

## 2.6.6.6.8 Ensure 'OLE Active Content' is set to 'Enabled: enable (prompt user before activating OLE Active Content)' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: enable (prompt user before activating OLE Active
Content).
User Configuration\Administrative Templates\Microsoft PowerPoint 2016\PowerPoint
Options\Security\OLE Active Content
The more restrictive Enabled: disable (don't allow activating OLE
Active Content) option may be set instead at the same UI path, in environments
that can accept action buttons assigned the Object action action having no effect.

## 2.8.4.1.1 Ensure 'Block macros from running in Office files from the internet' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled.
User Configuration\Administrative Templates\Microsoft Publisher 2016\Security\Trust
Center\Block macros from running in Office files from the internet

## 2.8.4.1.2 Ensure 'Disable Trust Bar Notification for unsigned application add-ins and block them' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled.
User Configuration\Administrative Templates\Microsoft Publisher 2016\Security\Trust
Center\Disable Trust Bar Notification for unsigned application add-ins and block
them

## 2.8.4.1.3 Ensure 'Require that application add-ins are signed by Trusted Publisher' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled.
User Configuration\Administrative Templates\Microsoft Publisher 2016\Security\Trust
Center\Require that application add-ins are signed by Trusted Publisher

## 2.8.4.1.4 Ensure 'VBA Macro Notification Settings' is set to 'Enabled: Disable all except digitally signed macros' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: Disable all except digitally signed macros.
User Configuration\Administrative Templates\Microsoft Publisher 2016\Security\Trust
Center\VBA Macro Notification Settings

## 2.8.4.1.5 Ensure 'VBA Macro Notification Settings' is set to 'Require macros to be signed by a trusted publisher' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Require macros to be signed by a trusted publisher.
User Configuration\Administrative Templates\Microsoft Publisher 2016\Security\Trust
Center\VBA Macro Notification Settings

## 2.8.4.2 Ensure 'Publisher Automation Security Level' is set to 'Enabled: By UI (prompted)' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: By UI (prompted):
User Configuration\Administrative Templates\Microsoft Publisher
2016\Security\Publisher Automation Security Level

## 2.11.6.2 Ensure 'Use online translation dictionaries' is set to 'Disabled' (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to
Disabled.
User Configuration\Administrative Templates\Microsoft Word 2016\Miscellaneous\Use
online translation dictionaries

## 2.11.8.1.2 Ensure 'Update automatic links at Open' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled.
User Configuration\Administrative Templates\Microsoft Word 2016\Word
Options\Advanced\Update automatic links at Open

## 2.11.8.3.1 Ensure 'Hidden text' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled.
User Configuration\Administrative Templates\Microsoft Word 2016\Word
Options\Display\Hidden text

## 2.11.8.6.1 Ensure 'Default file format' is set to 'Enabled: Word Document (*.docx)' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: Word Document (*.docx).
User Configuration\Administrative Templates\Microsoft Word 2016\Word
Options\Save\Default file format

## 2.11.8.7.2.1.1 Ensure 'Set default file block behavior' is set to 'Enabled: Blocked files are not opened' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: Blocked files are not opened.
User Configuration\Administrative Templates\Microsoft Word 2016\Word
Options\Security\Trust Center\File Block Settings\Set Default File Block Behavior

## 2.11.8.7.2.1.2 Ensure 'Word 2 and earlier binary documents and templates' is set to 'Enabled: Open/Save blocked, use open policy' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: Open/Save blocked, use open policy.
User Configuration\Administrative Templates\Microsoft Word 2016\Word
Options\Security\Trust Center\File Block Settings\Word 2 and Earlier Binary
Documents and Templates

## 2.11.8.7.2.1.3 Ensure 'Word 2000 binary documents and templates' is set to 'Enabled: Open/Save blocked, use open policy' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: Open/Save blocked, use open policy.
User Configuration\Administrative Templates\Microsoft Word 2016\Word
Options\Security\Trust Center\File Block Settings\Word 2000 binary documents and
templates

## 2.11.8.7.2.1.4 Ensure 'Word 2003 binary documents and templates' is set to 'Enabled: Open/Save blocked, use open policy' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: Open/Save blocked, use open policy.
User Configuration\Administrative Templates\Microsoft Word 2016\Word
Options\Security\Trust Center\File Block Settings\Word 2003 binary documents and
templates

## 2.11.8.7.2.1.5 Ensure 'Word 2007 and later binary documents and templates' is set to 'Enabled: Open/Save blocked, use open policy' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: Open/Save blocked, use open policy.
User Configuration\Administrative Templates\Microsoft Word 2016\Word
Options\Security\Trust Center\File Block Settings\Word 2007 and later binary
documents and templates

## 2.11.8.7.2.1.6 Ensure 'Word 6.0 binary documents and templates' is set to 'Enabled: Open/Save blocked, use open policy' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: Open/Save blocked, use open policy.
User Configuration\Administrative Templates\Microsoft Word 2016\Word
Options\Security\Trust Center\File Block Settings\Word 6.0 Binary Documents and
Templates

## 2.11.8.7.2.1.7 Ensure 'Word 95 binary documents and templates' is set to 'Enabled: Open/Save blocked, use open policy' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: Open/Save blocked, use open policy.
User Configuration\Administrative Templates\Microsoft Word 2016\Word
Options\Security\Trust Center\File Block Settings\Word 95 Binary Documents and
Templates

## 2.11.8.7.2.1.8 Ensure 'Word 97 binary documents and templates' is set to 'Enabled: Open/Save blocked, use open policy' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: Open/Save blocked, use open policy.
User Configuration\Administrative Templates\Microsoft Word 2016\Word
Options\Security\Trust Center\File Block Settings\Word 97 Binary Documents and
Templates

## 2.11.8.7.2.1.9 Ensure 'Word XP binary documents and templates' is set to 'Enabled: Open/Save blocked, use open policy' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: Open/Save blocked, use open policy.
User Configuration\Administrative Templates\Microsoft Word 2016\Word
Options\Security\Trust Center\File Block Settings\Word XP binary documents and
templates

## 2.11.8.7.2.2.1 Ensure 'Do not open files from the internet zone in Protected View' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled.
User Configuration\Administrative Templates\Microsoft Word 2016\Word
Options\Security\Trust Center\Protected View\Do not open files from the internet
zone in Protected View

## 2.11.8.7.2.2.2 Ensure 'Do not open files in unsafe locations in Protected View' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled.
User Configuration\Administrative Templates\Microsoft Word 2016\Word
Options\Security\Trust Center\Protected View\Do not open files in unsafe locations
in Protected View

## 2.11.8.7.2.2.3 Ensure 'Set document behavior if file validation fails' is set to 'Enabled: Open in Protected View' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: Open in Protected View.
User Configuration\Administrative Templates\Microsoft Word 2016\Word
Options\Security\Trust Center\Protected View\Set document behavior if file
validation fails

## 2.11.8.7.2.2.4 Ensure 'Set document behavior if file validation fails' is set to 'Unchecked: Do not allow edit' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Unchecked: Do not allow edit.
User Configuration\Administrative Templates\Microsoft Word 2016\Word
Options\Security\Trust Center\Protected View\Set document behavior if file
validation fails

## 2.11.8.7.2.2.5 Ensure 'Turn off Protected View for attachments opened from Outlook' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled.
User Configuration\Administrative Templates\Microsoft Word 2016\Word
Options\Security\Trust Center\Protected View\Turn off Protected View for
attachments opened from Outlook

## 2.11.8.7.2.3.1 Ensure 'Allow Trusted Locations on the network' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled.
User Configuration\Administrative Templates\Microsoft Word 2016\Word
Options\Security\Trust Center\Trusted Locations\Allow Trusted Locations on the
network

## 2.11.8.7.2.3.2 Ensure 'Disable all trusted locations' is set to 'Enabled' (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to
Enabled.
User Configuration\Administrative Templates\Microsoft Word 2016\Word
Options\Security\Trust Center\Trusted Locations\Disable all trusted locations

## 2.11.8.7.2.4 Ensure 'Block macros from running in Office files from the internet' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled.
User Configuration\Administrative Templates\Microsoft Word 2016\Word
Options\Security\Trust Center\Block macros from running in Office files from the
internet

## 2.11.8.7.2.5 Ensure 'Disable Trust Bar Notification for unsigned application add-ins and block them' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled.
User Configuration\Administrative Templates\Microsoft Word 2016\Word
Options\Security\Trust Center\Disable Trust Bar Notification for unsigned
application add-ins and block them

## 2.11.8.7.2.6 Ensure 'Dynamic Data Exchange' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled.
User Configuration\Administrative Templates\Microsoft Word 2016\Word
Options\Security\Trust Center\Dynamic Data Exchange

## 2.11.8.7.2.7 Ensure 'Require that application add-ins are signed by Trusted Publisher' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled.
User Configuration\Administrative Templates\Microsoft Word 2016\Word
Options\Security\Trust Center\Require that application add-ins are signed by
Trusted Publisher

## 2.11.8.7.2.8 Ensure 'Scan encrypted macros in Word Open XML Documents' is set to 'Enabled: Scan encrypted macros (default)' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: Scan encrypted macros (default).
User Configuration\Administrative Templates\Microsoft Word 2016\Word
Options\Security\Trust Center\Scan encrypted macros in Word Open XML Documents

## 2.11.8.7.2.9 Ensure 'Trust access to Visual Basic Project' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled.
User Configuration\Administrative Templates\Microsoft Word 2016\Word
Options\Security\Trust Center\Trust access to Visual Basic Project

## 2.11.8.7.2.10 Ensure 'VBA Macro Notification Settings' is set to 'Enabled: Disable all except digitally signed macros' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: Disable all except digitally signed macros.
User Configuration\Administrative Templates\Microsoft Word 2016\Word
Options\Security\Trust Center\VBA Macro Notification Settings

## 2.11.8.7.2.11 Ensure 'VBA Macro Notification Settings' is set to 'Require macros to be signed by a trusted publisher' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Require macros to be signed by a trusted publisher.
User Configuration\Administrative Templates\Microsoft Word 2016\Word
Options\Security\Trust Center\VBA Macro Notification Settings

## 2.11.8.7.3 Ensure 'Make hidden markup visible' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled.
User Configuration\Administrative Templates\Microsoft Word 2016\Word
Options\Security\Make hidden markup visible

## 2.11.8.7.4 Ensure 'Turn off file validation' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled.
User Configuration\Administrative Templates\Microsoft Word 2016\Word
Options\Security\Turn off file validation
