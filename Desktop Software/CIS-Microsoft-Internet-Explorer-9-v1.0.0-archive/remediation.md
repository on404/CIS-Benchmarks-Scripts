# Remediation steps - CIS Microsoft Internet Explorer 9 Benchmark v1.0.0 (archived)

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 Set 'Allow software to run or install even if the signature is invalid' to 'Disabled' (Scored)

Level: L1

To implement the recommended configuration state, set the following Group Policy setting
to Disabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Advanced Page\Allow software to run or install even if
the signature is invalid
```

## 1.2 Set 'Prevent Bypassing SmartScreen Filter Warnings' to 'Enabled' (Scored)

Level: L1

To implement the recommended configuration state, set the following Group Policy setting
to Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Prevent Bypassing SmartScreen Filter Warnings
```

## 1.3 Set 'Prevent users from bypassing SmartScreen Filter's application reputation warnings about files that are not commonly downloaded from the Internet' to 'Enabled' (Scored)

Level: L1

To implement the recommended configuration state, set the following Group Policy setting
to Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Prevent users from bypassing SmartScreen Filter's application reputation
warnings about files that are not commonly downloaded from the Internet
```

## 1.4 Configure 'Do not allow users to enable or disable add-ons' (Not Scored)

Level: L1

Configure the following Group Policy setting in a manner that is consistent with the
security and operational requirements of your organization:

## 1.5 Set 'Disable Save this program to disk option' to 'Enabled' (Scored)

Level: L1

To implement the recommended configuration state, set the following Group Policy setting
to Enabled.

```text
User Configuration\Administrative Templates\Windows Components\Internet
Explorer\Browser menus\Disable Save this program to disk option
```

## 1.6 Set 'Select SmartScreen Filter mode for Internet Explorer 9' to 'Enabled:On' (Scored)

Level: L1

To implement the recommended configuration state, set the following Group Policy setting
to Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Turn off Managing SmartScreen Filter for Internet Explorer 9\Turn off
Managing SmartScreen Filter for Internet Explorer 9
```

Then set the Select SmartScreen Filter mode for Internet Explorer 9 option to On.

## 2.1 Set 'Disable Per-User Installation of ActiveX Controls' to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path
to Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Prevent per-user installation of ActiveX controls
```

## 2.2 Set 'Only use the ActiveX Installer Service for installation of ActiveX Controls' to 'Enabled' (Scored)

Level: L1

To implement the recommended configuration state, set the following Group Policy setting
to Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Only use the ActiveX Installer Service for installation of ActiveX Controls
```

## 2.3 Set 'Turn off ActiveX opt-in prompt' to 'Disabled' (Scored)

Level: L1

To implement the recommended configuration state, set the following Group Policy setting
to Disabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Turn off ActiveX opt-in prompt
```

## 2.4 Set 'Turn on ActiveX Filtering' to 'Enabled' (Scored)

Level: L1

To implement the recommended configuration state, set the following Group Policy setting
to Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Turn on ActiveX Filtering
```

## 3.1 Configure 'Prevent Deleting Cookies' (Not Scored)

Level: L1

Configure the following Group Policy setting in a manner that is consistent with the
security and operational requirements of your organization:

## 3.2 Configure 'Prevent Deleting Temporary Internet Files' (Not Scored)

Level: L1

Configure the following Group Policy setting in a manner that is consistent with the
security and operational requirements of your organization:

## 3.3 Configure 'Turn off "Delete Browsing History" functionality' (Not Scored)

Level: L1

Configure the following Group Policy setting in a manner that is consistent with the
security and operational requirements of your organization:

## 4.1 Configure 'Automatically check for Internet Explorer updates' (Not Scored)

Level: L1

Configure the following Group Policy setting in a manner that is consistent with the
security and operational requirements of your organization:

## 5.1 Set 'Secure Protocol combinations' to 'Enabled:Only use TLS 1.0' (Scored)

Level: L1

To implement the recommended configuration state, set the following Group Policy setting
to Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Advanced Page\Turn off Encryption Support\Turn off
Encryption Support
```

Then set the Secure Protocol combinations option to Only use TLS 1.0.

## 5.2 Set 'Check for server certificate revocation' to 'Enabled' (Scored)

Level: L1

To implement the recommended configuration state, set the following Group Policy setting
to Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Advanced Page\Check for server certificate revocation
```

## 5.3 Set 'Prevent ignoring certificate errors' to 'Enabled' (Scored)

Level: L1

To implement the recommended configuration state, set the following Group Policy setting
to Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Prevent ignoring certificate errors
```

## 5.4 Set 'Disable changing certificate settings' to 'Enabled' (Scored)

Level: L1

To implement the recommended configuration state, set the following Group Policy setting
to Enabled.

```text
User Configuration\Administrative Templates\Windows Components\Internet
Explorer\Disable changing certificate settings
```

## 5.5 Set 'Check for signatures on downloaded programs' to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled.

```text
User Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Advanced Page\Check for signatures on downloaded
programs
```

## 6.1 Set 'Disable Browser Geolocation' to 'Enabled' (Scored)

Level: L1

To implement the recommended configuration state, set the following Group Policy setting
to Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Disable Browser Geolocation
```

## 7.1 Set 'Restrict File Download' to 'Enabled' (Scored)

Level: L1

To implement the recommended configuration state, set the following Group Policy setting
to Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Security Features\Restrict File Download\Internet Explorer Processes
```

## 7.2 Set 'Notification bar' to 'Enabled' (Scored)

Level: L1

To implement the recommended configuration state, set the following Group Policy setting
to Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Security Features\Notification bar\Internet Explorer Processes
```

## 7.3 Set 'Restrict ActiveX Install' to 'Enabled' (Scored)

Level: L1

To implement the recommended configuration state, set the following Group Policy setting
to Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Security Features\Restrict ActiveX Install\Internet Explorer Processes
```

## 7.4 Set 'Consistent Mime Handling' to 'Enabled' (Scored)

Level: L1

To implement the recommended configuration state, set the following Group Policy setting
to Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Security Features\Consistent Mime Handling\Internet Explorer Processes
```

## 7.5 Set 'Protection From Zone Elevation' to 'Enabled' (Scored)

Level: L1

To implement the recommended configuration state, set the following Group Policy setting
to Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Security Features\Protection From Zone Elevation\Internet Explorer Processes
```

## 7.6 Set 'Scripted Window Security Restrictions' to 'Enabled' (Scored)

Level: L1

To implement the recommended configuration state, set the following Group Policy setting
to Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Security Features\Scripted Window Security Restrictions\Internet Explorer
Processes
```

## 7.7 Set 'Mime Sniffing Safety Feature' to 'Enabled' (Scored)

Level: L1

To implement the recommended configuration state, set the following Group Policy setting
to Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Security Features\Mime Sniffing Safety Feature\Internet Explorer Processes
```

## 7.8 Set 'MK Protocol Security Restriction' to 'Enabled' (Scored)

Level: L1

To implement the recommended configuration state, set the following Group Policy setting
to Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Security Features\MK Protocol Security Restriction\Internet Explorer
Processes
```

## 8.1.1 Set 'Access data sources across domains' to 'Enabled:Disable' (Scored)

Level: L1

To implement the recommended configuration state, set the following Group Policy setting
to Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Internet Zone\Access data sources across domains\Access data sources across domains
```

Then set the Access data sources across domains option to Disable.

## 8.1.2 Set 'Allow drag and drop or copy and paste files' to 'Enabled:Disable' (Scored)

Level: L1

To implement the recommended configuration state, set the following Group Policy setting
to Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Internet Zone\Allow drag and drop or
copy and paste files\Allow drag and drop or copy and paste files
```

Then set the Allow drag and drop or copy and paste files option to Disable.

## 8.1.3 Set 'Allow font downloads' to 'Enabled:Disable' (Scored)

Level: L1

To implement the recommended configuration state, set the following Group Policy setting
to Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Internet Zone\Allow font downloads\Allow
font downloads
```

Then set the Allow font downloads option to Disable.

## 8.1.4 Set 'Allow installation of desktop items' to 'Enabled:Disable' (Scored)

Level: L1

To implement the recommended configuration state, set the following Group Policy setting
to Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Internet Zone\Allow installation of
desktop items\Allow installation of desktop items
```

Then set the Allow installation of desktop items option to Disable.

## 8.1.5 Set 'Allow paste operations via script' to 'Enabled:Disable' (Scored)

Level: L1

To implement the recommended configuration state, set the following Group Policy setting
to Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Internet Zone\Allow cut, copy or paste operations from the clipboard via script\Allow cut, copy or paste operations from the clipboard via script
```

Then set the Allow paste operations via script option to Disable.

## 8.1.6 Set 'Allow script-initiated windows without size or position constraints' to 'Enabled:Disable' (Scored)

Level: L1

To implement the recommended configuration state, set the following Group Policy setting
to Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Internet Zone\Allow script-initiated
windows without size or position constraints\Allow script-initiated windows without
size or position constraints
```

Then set the Allow script-initiated windows without size or position constraints
option to Disable.

## 8.1.7 Set 'Automatic prompting for file downloads' to 'Enabled:Disable' (Scored)

Level: L1

To implement the recommended configuration state, set the following Group Policy setting
to Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Internet Zone\Automatic prompting for
file downloads\Automatic prompting for file downloads
```

Then set the Automatic prompting for file downloads option to Disable.

## 8.1.8 Set 'Download signed ActiveX controls' to 'Enabled:Disable' (Scored)

Level: L1

To implement the recommended configuration state, set the following Group Policy setting
to Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Internet Zone\Download signed ActiveX controls\Download signed ActiveX controls
```

Then set the Download signed ActiveX controls option to Disable.

## 8.1.9 Set 'Download unsigned ActiveX controls' to 'Enabled:Disable' (Scored)

Level: L1

To implement the recommended configuration state, set the following Group Policy setting
to Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Internet Zone\Download unsigned ActiveX controls\Download unsigned ActiveX controls
```

Then set the Download unsigned ActiveX controls option to Disable.

## 8.1.10 Set 'Enable MIME Sniffing' to 'Enabled:Enable' (Scored)

Level: L1

To implement the recommended configuration state, set the following Group Policy setting
to Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Internet Zone\Enable MIME
Sniffing\Enable MIME Sniffing
```

Then set the Enable MIME Sniffing option to Enable.

## 8.1.11 Set 'Initialize and script ActiveX controls not marked as safe' to 'Enabled:Disable' (Scored)

Level: L1

To implement the recommended configuration state, set the following Group Policy setting
to Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Internet Zone\Initialize and script
ActiveX controls not marked as safe\Initialize and script ActiveX controls not marked
as safe
```

Then set the Initialize and script ActiveX controls not marked as safe option to
Disable.

## 8.1.12 Set 'Java permissions' to 'Enabled:Disable Java' (Scored)

Level: L1

To implement the recommended configuration state, set the following Group Policy setting
to Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Internet Zone\Java permissions\Java
permissions
```

Then set the Java permissions option to Disable Java.

## 8.1.13 Set 'Launching applications and files in an IFRAME' to 'Enabled:Disable' (Scored)

Level: L1

To implement the recommended configuration state, set the following Group Policy setting
to Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Internet Zone\Launching applications and
files in an IFRAME\Launching applications and files in an IFRAME
```

Then set the Launching applications and files in an IFRAME option to Disable.

## 8.1.14 Set 'Logon options' to 'Enabled:Prompt for user name and password' (Scored)

Level: L1

To implement the recommended configuration state, set the following Group Policy setting
to Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Internet Zone\Logon options\Logon
options
```

Then set the Logon options option to Prompt for user name and password.

## 8.1.15 Set 'Navigate windows and frames across different domains' to 'Enabled:Disable' (Scored)

Level: L1

To implement the recommended configuration state, set the following Group Policy setting
to Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Internet Zone\Navigate windows and
frames across different domains\Navigate windows and frames across different domains
```

Then set the Navigate windows and frames across different domains option to
Disable.

## 8.1.16 Set 'Only allow approved domains to use ActiveX controls without prompt' to 'Enabled:Enable' (Scored)

Level: L1

To implement the recommended configuration state, set the following Group Policy setting
to Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Internet Zone\Only allow approved
domains to use ActiveX controls without prompt\Only allow approved domains to use
ActiveX controls without prompt
```

Then set the Only allow approved domains to use ActiveX controls without prompt
option to Enable.

## 8.1.17 Set 'Software channel permissions' to 'Enabled:High safety' (Scored)

Level: L1

To implement the recommended configuration state, set the following Group Policy setting
to Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Internet Zone\Software channel permissions\Software channel permissions
```

Then set the Software channel permissions option to High safety.

## 8.1.18 Set 'Status bar updates via script' to 'Enabled:Disable' (Scored)

Level: L1

To implement the recommended configuration state, set the following Group Policy setting
to Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Internet Zone\Allow status bar updates
via script\Allow status bar updates via script
```

Then set the Status bar updates via script option to Disable.

## 8.1.19 Set 'Use Pop-up Blocker' to 'Enabled:Enable' (Scored)

Level: L1

To implement the recommended configuration state, set the following Group Policy setting
to Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Internet Zone\Use Pop-up Blocker\Use
Pop-up Blocker
```

Then set the Use Pop-up Blocker option to Enable.

## 8.1.20 Set 'Web sites in less privileged Web content zones can navigate into this zone' to 'Enabled:Disable' (Scored)

Level: L1

To implement the recommended configuration state, set the following Group Policy setting
to Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Internet Zone\Web sites in less
privileged Web content zones can navigate into this zone\Web sites in less privileged
Web content zones can navigate into this zone
```

Then set the Web sites in less privileged Web content zones can navigate into
this zone option to Disable.

## 8.1.21 Set 'Scriptlets' to 'Enabled:Disable' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled.

```text
User Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Internet Zone\Allow Scriptlets
```

Then set the Scriptlets option to Disable.

## 8.1.22 Set 'Userdata persistence' to 'Enabled:Disable' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled.

```text
User Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Internet Zone\Userdata persistence
```

Then set the Userdata persistence option to Disable.

## 8.1.23 Set 'Run .NET Framework-reliant components signed with Authenticode' to 'Enabled:Disable' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled.

```text
User Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Internet Zone\Run .NET Framework-reliant components signed with Authenticode
```

Then set the Run .NET Framework-reliant components signed with Authenticode
option to Disable.

## 8.1.24 Set 'Run .NET Framework-reliant components not signed with Authenticode' to 'Enabled:Disable' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled.

```text
User Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Internet Zone\Run .NET Framework-reliant components not signed with Authenticode
```

Then set the Run .NET Framework-reliant components not signed with Authenticode
option to Disable.

## 8.2.1 Set 'Intranet Sites: Include all network paths (UNCs)' to 'Disabled' (Scored)

Level: L1

To implement the recommended configuration state, set the following Group Policy setting
to Disabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Intranet Sites: Include all network
paths (UNCs)
```

## 8.3.1 Set 'Access data sources across domains' to 'Enabled:Disable' (Scored)

Level: L1

To implement the recommended configuration state, set the following Group Policy setting
to Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Restricted Sites Zone\Access data
sources across domains\Access data sources across domains
```

Then set the Access data sources across domains option to Disable.

## 8.3.2 Set 'Allow active scripting' to 'Enabled:Disable' (Scored)

Level: L1

To implement the recommended configuration state, set the following Group Policy setting
to Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Restricted Sites Zone\Allow active scripting\Allow active scripting
```

Then set the Allow active scripting option to Disable.

## 8.3.3 Set 'Allow Binary and Script Behaviors' to 'Enabled:Disable' (Scored)

Level: L1

To implement the recommended configuration state, set the following Group Policy setting
to Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Restricted Sites Zone\Allow binary and
script behaviors\Allow binary and script behaviors
```

Then set the Allow Binary and Script Behaviors option to Disable.

## 8.3.4 Set 'Allow drag and drop or copy and paste files' to 'Enabled:Disable' (Scored)

Level: L1

To implement the recommended configuration state, set the following Group Policy setting
to Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Restricted Sites Zone\Allow drag and
drop or copy and paste files\Allow drag and drop or copy and paste files
```

Then set the Allow drag and drop or copy and paste files option to Disable.

## 8.3.5 Set 'Allow file downloads' to 'Enabled:Disable' (Scored)

Level: L1

To implement the recommended configuration state, set the following Group Policy setting
to Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Restricted Sites Zone\Allow file
downloads\Allow file downloads
```

Then set the Allow file downloads option to Disable.

## 8.3.6 Set 'Allow font downloads' to 'Enabled:Disable' (Scored)

Level: L1

To implement the recommended configuration state, set the following Group Policy setting
to Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Restricted Sites Zone\Allow font
downloads\Allow font downloads
```

Then set the Allow font downloads option to Disable.

## 8.3.7 Set 'Allow installation of desktop items' to 'Enabled:Disable' (Scored)

Level: L1

To implement the recommended configuration state, set the following Group Policy setting
to Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Restricted Sites Zone\Allow installation
of desktop items\Allow installation of desktop items
```

Then set the Allow installation of desktop items option to Disable.

## 8.3.8 Set 'Allow META REFRESH' to 'Enabled:Disable' (Scored)

Level: L1

To implement the recommended configuration state, set the following Group Policy setting
to Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Restricted Sites Zone\Allow META
REFRESH\Allow META REFRESH
```

Then set the Allow META REFRESH option to Disable.

## 8.3.9 Set 'Allow paste operations via script' to 'Enabled:Disable' (Scored)

Level: L1

To implement the recommended configuration state, set the following Group Policy setting
to Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Restricted Sites Zone\Allow cut, copy or
paste operations from the clipboard via script\Allow cut, copy or paste operations
from the clipboard via script
```

Then set the Allow paste operations via script option to Disable.

## 8.3.10 Set 'Allow script-initiated windows without size or position constraints' to 'Enabled:Disable' (Scored)

Level: L1

To implement the recommended configuration state, set the following Group Policy setting
to Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Restricted Sites Zone\Allow script-
initiated windows without size or position constraints\Allow script-initiated windows
without size or position constraints
```

Then set the Allow script-initiated windows without size or position constraints
option to Disable.

## 8.3.11 Set 'Automatic prompting for file downloads' to 'Enabled:Disable' (Scored)

Level: L1

To implement the recommended configuration state, set the following Group Policy setting
to Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Restricted Sites Zone\Automatic
prompting for file downloads\Automatic prompting for file downloads
```

Then set the Automatic prompting for file downloads option to Disable.

## 8.3.12 Set 'Download signed ActiveX controls' to 'Enabled:Disable' (Scored)

Level: L1

To implement the recommended configuration state, set the following Group Policy setting
to Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Restricted Sites Zone\Download signed
ActiveX controls\Download signed ActiveX controls
```

Then set the Download signed ActiveX controls option to Disable.

## 8.3.13 Set 'Download unsigned ActiveX controls' to 'Enabled:Disable' (Scored)

Level: L1

To implement the recommended configuration state, set the following Group Policy setting
to Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Restricted Sites Zone\Download unsigned
ActiveX controls\Download unsigned ActiveX controls
```

Then set the Download unsigned ActiveX controls option to Disable.

## 8.3.14 Set 'Enable MIME Sniffing' to 'Enabled:Enable' (Scored)

Level: L1

To implement the recommended configuration state, set the following Group Policy setting
to Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Restricted Sites Zone\Enable MIME Sniffing\Enable MIME Sniffing
```

Then set the Enable MIME Sniffing option to Enable.

## 8.3.15 Set 'Initialize and script ActiveX controls not marked as safe' to 'Enabled:Disable' (Scored)

Level: L1

To implement the recommended configuration state, set the following Group Policy setting
to Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Restricted Sites Zone\Initialize and
script ActiveX controls not marked as safe\Initialize and script ActiveX controls not
marked as safe
```

Then set the Initialize and script ActiveX controls not marked as safe option to
Disable.

## 8.3.16 Set 'Java permissions' to 'Enabled:Disable Java' (Scored)

Level: L1

To implement the recommended configuration state, set the following Group Policy setting
to Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Restricted Sites Zone\Java
permissions\Java permissions
```

Then set the Java permissions option to Disable Java.

## 8.3.17 Set 'Launching applications and files in an IFRAME' to 'Enabled:Disable' (Scored)

Level: L1

To implement the recommended configuration state, set the following Group Policy setting
to Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Restricted Sites Zone\Launching
applications and files in an IFRAME\Launching applications and files in an IFRAME
```

Then set the Launching applications and files in an IFRAME option to Disable.

## 8.3.18 Set 'Logon options' to 'Enabled:Anonymous logon' (Scored)

Level: L1

To implement the recommended configuration state, set the following Group Policy setting
to Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Restricted Sites Zone\Logon
options\Logon options
```

Then set the Logon options option to Anonymous logon.

## 8.3.19 Set 'Navigate windows and frames across different domains' to 'Enabled:Disable' (Scored)

Level: L1

To implement the recommended configuration state, set the following Group Policy setting
to Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Restricted Sites Zone\Navigate windows
and frames across different domains\Navigate windows and frames across different
domains
```

Then set the Navigate windows and frames across different domains option to
Disable.

## 8.3.20 Set 'Only allow approved domains to use ActiveX controls without prompt' to 'Enabled:Enable' (Scored)

Level: L1

To implement the recommended configuration state, set the following Group Policy setting
to Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Restricted Sites Zone\Only allow
approved domains to use ActiveX controls without prompt\Only allow approved domains to
use ActiveX controls without prompt
```

Then set the Only allow approved domains to use ActiveX controls without prompt
option to Enable.

## 8.3.21 Set 'Run .NET Framework-reliant components not signed with Authenticode' to 'Enabled:Disable' (Scored)

Level: L1

To implement the recommended configuration state, set the following Group Policy setting
to Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Restricted Sites Zone\Run .NET
Framework-reliant components not signed with Authenticode\Run .NET Framework-reliant components not signed with Authenticode
```

Then set the Run .NET Framework-reliant components not signed with Authenticode
option to Disable.

## 8.3.22 Set 'Run .NET Framework-reliant components signed with Authenticode' to 'Enabled:Disable' (Scored)

Level: L1

To implement the recommended configuration state, set the following Group Policy setting
to Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Restricted Sites Zone\Run .NET
Framework-reliant components signed with Authenticode\Run .NET Framework-reliant
components signed with Authenticode
```

Then set the Run .NET Framework-reliant components signed with Authenticode
option to Disable.

## 8.3.23 Set 'Run ActiveX controls and plugins' to 'Enabled:Disable' (Scored)

Level: L1

To implement the recommended configuration state, set the following Group Policy setting
to Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Restricted Sites Zone\Run ActiveX
controls and plugins\Run ActiveX controls and plugins
```

Then set the Run ActiveX controls and plugins option to Disable.

## 8.3.24 Set 'Script ActiveX controls marked safe for scripting' to 'Enabled:Disable' (Scored)

Level: L1

To implement the recommended configuration state, set the following Group Policy setting
to Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Restricted Sites Zone\Script ActiveX
controls marked safe for scripting\Script ActiveX controls marked safe for scripting
```

Then set the Script ActiveX controls marked safe for scripting option to Disable.

## 8.3.25 Set 'Scripting of Java applets' to 'Enabled:Disable' (Scored)

Level: L1

To implement the recommended configuration state, set the following Group Policy setting
to Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Restricted Sites Zone\Scripting of Java applets\Scripting of Java applets
```

Then set the Scripting of Java applets option to Disable.

## 8.3.26 Set 'Software channel permissions' to 'Enabled:High safety' (Scored)

Level: L1

To implement the recommended configuration state, set the following Group Policy setting
to Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Restricted Sites Zone\Software channel permissions\Software channel permissions
```

Then set the Software channel permissions option to High safety.

## 8.3.27 Set 'Status bar updates via script' to 'Enabled:Disable' (Scored)

Level: L1

To implement the recommended configuration state, set the following Group Policy setting
to Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Restricted Sites Zone\Allow status bar
updates via script\Allow status bar updates via script
```

Then set the Status bar updates via script option to Disable.

## 8.3.28 Set 'Use Pop-up Blocker' to 'Enabled:Enable' (Scored)

Level: L1

To implement the recommended configuration state, set the following Group Policy setting
to Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Restricted Sites Zone\Use Pop-up
Blocker\Use Pop-up Blocker
```

Then set the Use Pop-up Blocker option to Enable.

## 8.3.29 Set 'Web sites in less privileged Web content zones can navigate into this zone' to 'Enabled:Disable' (Scored)

Level: L1

To implement the recommended configuration state, set the following Group Policy setting
to Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Restricted Sites Zone\Web sites in less privileged Web content zones can navigate into this zone\Web sites in less privileged
Web content zones can navigate into this zone
```

Then set the Web sites in less privileged Web content zones can navigate into
this zone option to Disable.

## 8.3.30 Set 'Use SmartScreen Filter' to 'Enabled:Enable' (Scored)

Level: L1

To implement the recommended configuration state, set the following Group Policy setting
to Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Locked-Down Trusted Sites Zone\Use
SmartScreen Filter\Use SmartScreen Filter
```

Then set the Use SmartScreen Filter option to Enable.

## 8.4.1 Set 'Use SmartScreen Filter' to 'Enabled:Enable' (Scored)

Level: L1

To implement the recommended configuration state, set the following Group Policy setting
to Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Local Machine Zone\Use SmartScreen
Filter\Use SmartScreen Filter
```

Then set the Use SmartScreen Filter option to Enable.

## 8.5.1 Set 'Only allow approved domains to use ActiveX controls without prompt' to 'Enabled:Enable' (Scored)

Level: L1

To implement the recommended configuration state, set the following Group Policy setting
to Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Locked-Down Internet Zone\Only allow
approved domains to use ActiveX controls without prompt\Only allow approved domains to
use ActiveX controls without prompt
```

Then set the Only allow approved domains to use ActiveX controls without prompt
option to Enable.

## 8.5.2 Set 'Use SmartScreen Filter' to 'Enabled:Enable' (Scored)

Level: L1

To implement the recommended configuration state, set the following Group Policy setting
to Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Locked-Down Internet Zone\Use
SmartScreen Filter\Use SmartScreen Filter
```

Then set the Use SmartScreen Filter option to Enable.

## 8.6.1 Set 'Use SmartScreen Filter' to 'Enabled:Enable' (Scored)

Level: L1

To implement the recommended configuration state, set the following Group Policy setting
to Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Locked-Down Intranet Zone\Use
SmartScreen Filter\Use SmartScreen Filter
```

Then set the Use SmartScreen Filter option to Enable.

## 8.7.1 Set 'Only allow approved domains to use ActiveX controls without prompt' to 'Enabled:Enable' (Scored)

Level: L1

To implement the recommended configuration state, set the following Group Policy setting
to Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Locked-Down Restricted Sites Zone\Only
allow approved domains to use ActiveX controls without prompt\Only allow approved
domains to use ActiveX controls without prompt
```

Then set the Only allow approved domains to use ActiveX controls without prompt
option to Enable.

## 8.7.2 Set 'Use SmartScreen Filter' to 'Enabled:Enable' (Scored)

Level: L1

To implement the recommended configuration state, set the following Group Policy setting
to Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Locked-Down Restricted Sites Zone\Use SmartScreen Filter\Use SmartScreen Filter
```

Then set the Use SmartScreen Filter option to Enable.

## 8.8.1 Set 'Use SmartScreen Filter' to 'Enabled:Enable' (Scored)

Level: L1

To implement the recommended configuration state, set the following Group Policy setting
to Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Locked-Down Local Machine Zone\Use
SmartScreen Filter\Use SmartScreen Filter
```

Then set the Use SmartScreen Filter option to Enable.

## 8.9 Set 'Security Zones: Do not allow users to add/delete sites' to 'Enabled' (Scored)

Level: L1

To implement the recommended configuration state, set the following Group Policy setting
to Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Security Zones: Do not allow users to add/delete sites
```

## 8.10 Set 'Security Zones: Do not allow users to change policies' to 'Enabled' (Scored)

Level: L1

To implement the recommended configuration state, set the following Group Policy setting
to Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Security Zones: Do not allow users to change policies
```

## 8.11 Set 'Security Zones: Use only machine settings' to 'Enabled' (Scored)

Level: L1

To implement the recommended configuration state, set the following Group Policy setting
to Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Security Zones: Use only machine settings
```

## 9.1 Set 'Disable the Advanced page' to 'Enabled' (Scored)

Level: L1

To implement the recommended configuration state, set the following Group Policy setting
to Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Disable the Advanced page
```

## 9.2 Configure 'Disable changing Automatic Configuration settings' (Not Scored)

Level: L1

Configure the following Group Policy setting in a manner that is consistent with the
security and operational requirements of your organization:

## 9.3 Configure 'Disable changing connection settings' (Not Scored)

Level: L1

Configure the following Group Policy setting in a manner that is consistent with the
security and operational requirements of your organization:

## 9.4 Configure 'Disable changing proxy settings' (Not Scored)

Level: L1

Configure the following Group Policy setting in a manner that is consistent with the
security and operational requirements of your organization:

## 9.5 Set 'Prevent "Fix settings" functionality' to 'Disabled' (Scored)

Level: L1

To implement the recommended configuration state, set the following Group Policy setting
to Disabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Prevent "Fix settings" functionality
```

## 9.6 Set 'Turn off Crash Detection' to 'Enabled' (Scored)

Level: L1

To implement the recommended configuration state, set the following Group Policy setting
to Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Turn off Crash Detection
```

## 9.7 Set 'Turn off the Security Settings Check feature' to 'Disabled' (Scored)

Level: L1

To implement the recommended configuration state, set the following Group Policy setting
to Disabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Turn off the Security Settings Check feature
```

## 9.8 Set 'Disable the Security page' to 'Enabled' (Scored)

Level: L1

To implement the recommended configuration state, set the following Group Policy setting
to Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Disable the Security page
```

## 9.9 Set 'Disable AutoComplete for forms' to 'Enabled' (Scored)

Level: L1

To implement the recommended configuration state, set the following Group Policy setting
to Enabled.

```text
User Configuration\Administrative Templates\Windows Components\Internet
Explorer\Disable AutoComplete for forms
```
