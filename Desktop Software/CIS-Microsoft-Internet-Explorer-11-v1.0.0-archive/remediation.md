# Remediation steps - CIS Microsoft Internet Explorer 11 Benchmark v1.0.0 (archived)

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 Set 'Turn on Enhanced Protected Mode' to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Advanced Page\Turn on Enhanced Protected Mode
```

## 1.2 Set 'Allow software to run or install even if the signature is invalid' to 'Disabled' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Disabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Advanced Page\Allow software to run or install even if
the signature is invalid
```

## 1.3 Set 'Prevent Bypassing SmartScreen Filter Warnings' to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Prevent Bypassing SmartScreen Filter Warnings
```

## 1.4 Set 'Prevent bypassing SmartScreen Filter warnings about files that are not commonly downloaded from the Internet' to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Prevent bypassing SmartScreen Filter warnings about files that are not
commonly downloaded from the Internet
```

## 1.5 Configure 'Do not allow users to enable or disable add-ons' (Not Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Not Configured.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Do not allow users to enable or disable add-ons
```

## 1.6 Set 'Disable Save this program to disk option' to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled.

```text
User Configuration\Administrative Templates\Windows Components\Internet
Explorer\Browser menus\Disable Save this program to disk option
```

## 2.1 Set 'Prevent per-user installation of ActiveX controls' to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Prevent per-user installation of ActiveX controls
```

## 2.2 Set 'Specify use of ActiveX Installer Service for installation of ActiveX controls' to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Specify use of ActiveX Installer Service for installation of ActiveX controls
```

## 2.3 Set 'Turn on ActiveX Filtering' to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Turn on ActiveX Filtering
```

## 2.4 Set 'Turn off ActiveX opt-in prompt' to 'Disabled' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Disabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Turn off ActiveX opt-in prompt
```

## 2.5 Set 'Do not allow ActiveX controls to run in Protected Mode when Enhanced Protected Mode is enabled' to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Advanced Page\Do not allow ActiveX controls to run in Protected Mode when Enhanced Protected Mode is enabled
```

## 3.1 Configure 'Prevent deleting websites that the user has visited' (Not Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Not Configured.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Delete Browsing History\Prevent deleting websites that the user has visited
```

## 3.2 Configure 'Prevent Deleting Cookies' (Not Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Not Configured.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Delete Browsing History\Prevent Deleting Cookies
```

## 3.3 Set 'Disable "Configuring History"' to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Delete Browsing History\Disable "Configuring History"
```

## 3.4 Set 'Days to keep pages in History' to '40' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
40.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Delete Browsing History\Disable "Configuring History": Days to keep pages in
History
```

## 3.5 Configure 'Prevent Deleting Temporary Internet Files' (Not Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Not Configured.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Delete Browsing History\Prevent Deleting Temporary Internet Files
```

## 3.6 Configure 'Allow deleting browsing history on exit' (Not Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Not Configured.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Delete Browsing History\Allow deleting browsing history on exit
```

## 3.7 Set 'Prevent access to Delete Browsing History' to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Delete Browsing History\Prevent access to Delete Browsing History
```

## 3.8 Configure 'Turn off InPrivate Browsing' (Not Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Not Configured.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet Explorer\Privacy\Turn off InPrivate Browsing
```

4 Component Updates

## 4.1 Configure 'URL to be displayed for updates:' (Not Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Not Configured.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Settings\Component Updates\Periodic check for updates to Internet
Explorer and Internet Tools\Prevent changing the URL for checking updates to Internet
Explorer and Internet Tools: URL to be displayed for updates:
```

## 4.2 Set 'Update check interval (in days):' to 'Enabled:30' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Settings\Component Updates\Periodic check for updates to Internet
Explorer and Internet Tools\Prevent specifying the update check interval (in days)
```

Then set the Update check interval (in days): option to 30.

## 4.3 Configure 'Automatically check for Internet Explorer updates' (Not Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Not Configured.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Advanced Page\Automatically check for Internet
Explorer updates
```

## 4.4 Configure 'Install new versions of Internet Explorer automatically' (Not Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Not Configured.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Install new versions of Internet Explorer automatically
```

5 Certificates and Protocols

## 5.1 Set 'Turn off Encryption Support' to 'Use TLS 1.1 and TLS 1.2' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to

```text
Use TLS 1.1 and TLS 1.2
 Computer Configuration\Administrative Templates\Windows Components\Internet
 Explorer\Internet Control Panel\Advanced Page\Turn off Encryption Support: Secure
 Protocol combinations
```

## 5.2 Set 'Check for server certificate revocation' to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Advanced Page\Check for server certificate revocation
```

## 5.3 Set 'Check for signatures on downloaded programs' to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Advanced Page\Check for signatures on downloaded
programs
```

## 5.4 Set 'Turn on certificate address mismatch warning' to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Turn on certificate address mismatch
warning
```

## 5.5 Set 'Prevent ignoring certificate errors' to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Prevent ignoring certificate errors
```

## 5.6 Set 'Disable changing certificate settings' to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled.

```text
User Configuration\Administrative Templates\Windows Components\Internet
Explorer\Disable changing certificate settings
```

## 6.1 Set 'Turn off browser geolocation' to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Turn off browser geolocation
```

## 6.2 Configure 'Turn off URL Suggestions' (Not Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Not Configured.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Settings\AutoComplete\Turn off URL Suggestions
```

## 6.3 Configure 'Prevent participation in the Customer Experience Improvement Program' (Not Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Not Configured.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Prevent participation in the Customer Experience Improvement Program
```

## 6.4 Configure 'Turn on Suggested Sites' (Not Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Not Configured.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Turn on Suggested Sites
```

7 Internet Explorer Process Security Features

## 7.1 Set 'Restrict ActiveX Install' to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Security Features\Restrict ActiveX Install\Internet Explorer Processes
```

## 7.2 Set 'Scripted Window Security Restrictions' to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Security Features\Scripted Window Security Restrictions\Internet Explorer
Processes
```

## 7.3 Set 'Mime Sniffing Safety Feature' to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Security Features\Mime Sniffing Safety Feature\Internet Explorer Processes
```

## 7.4 Set 'Notification bar' to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Security Features\Notification bar\Internet Explorer Processes
```

## 7.5 Set 'MK Protocol Security Restriction' to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Security Features\MK Protocol Security Restriction\Internet Explorer
Processes
```

## 7.6 Set 'Consistent Mime Handling' to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Security Features\Consistent Mime Handling\Internet Explorer Processes
```

## 7.7 Set 'Restrict File Download' to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Security Features\Restrict File Download\Internet Explorer Processes
```

## 7.8 Set 'Protection From Zone Elevation' to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Security Features\Protection From Zone Elevation\Internet Explorer Processes
```

## 8.1.1 Set 'Java permissions' to 'Enabled:Disable Java' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Internet Zone\Java permissions
```

Then set the Java permissions option to Disable Java.

## 8.1.2 Set 'Allow paste operations via script' to 'Enabled:Disable' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Internet Zone\Allow cut, copy or paste operations from the clipboard via script
```

Then set the Allow paste operations via script option to Disable.

## 8.1.3 Set 'Protected Mode' to 'Enabled:Enable' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Internet Zone\Turn on Protected Mode
```

Then set the Protected Mode option to Enable.

## 8.1.4 Set 'Turn on Cross-Site Scripting (XSS) Filter' to 'Enabled:Enable' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Internet Zone\Turn on Cross-Site
Scripting Filter
```

Then set the Turn on Cross-Site Scripting (XSS) Filter option to Enable.

## 8.1.5 Set 'Run .NET Framework-reliant components signed with Authenticode' to 'Enabled:Disable' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Internet Zone\Run .NET Framework-reliant components signed with Authenticode
```

Then set the Run .NET Framework-reliant components signed with Authenticode
option to Disable.

## 8.1.6 Set 'Use Pop-up Blocker' to 'Enabled:Enable' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Internet Zone\Use Pop-up Blocker
```

Then set the Use Pop-up Blocker option to Enable.

## 8.1.7 Set 'Scriptlets' to 'Enabled:Disable' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Internet Zone\Allow Scriptlets
```

Then set the Scriptlets option to Disable.

## 8.1.8 Set 'Only allow approved domains to use ActiveX controls without prompt' to 'Enabled:Enable' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Internet Zone\Allow only approved
domains to use ActiveX controls without prompt
```

Then set the Only allow approved domains to use ActiveX controls without prompt
option to Enable.

## 8.1.9 Set 'Allow drag and drop or copy and paste files' to 'Enabled:Disable' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Internet Zone\Allow drag and drop or
copy and paste files
```

Then set the Allow drag and drop or copy and paste files option to Disable.

## 8.1.10 Set 'Run .NET Framework-reliant components not signed with Authenticode' to 'Enabled:Disable' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Internet Zone\Run .NET Framework-reliant components not signed with Authenticode
```

Then set the Run .NET Framework-reliant components not signed with Authenticode
option to Disable.

## 8.1.11 Set 'Internet Explorer web browser control' to 'Enabled:Disable' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Internet Zone\Allow scripting of
Internet Explorer WebBrowser controls
```

Then set the Internet Explorer web browser control option to Disable.

## 8.1.12 Set 'Download unsigned ActiveX controls' to 'Enabled:Disable' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Internet Zone\Download unsigned ActiveX
controls
```

Then set the Download unsigned ActiveX controls option to Disable.

## 8.1.13 Set 'Download signed ActiveX controls' to 'Enabled:Disable' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Internet Zone\Download signed ActiveX
controls
```

Then set the Download signed ActiveX controls option to Disable.

## 8.1.14 Set 'Allow font downloads' to 'Enabled:Disable' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Internet Zone\Allow font downloads
```

Then set the Allow font downloads option to Disable.

## 8.1.15 Set 'Launching programs and unsafe files' to 'Enabled:Disable' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Internet Zone\Show security warning for potentially unsafe files
```

Then set the Launching programs and unsafe files option to Disable.

## 8.1.16 Set 'Automatic prompting for file downloads' to 'Enabled:Disable' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Internet Zone\Automatic prompting for
file downloads
```

Then set the Automatic prompting for file downloads option to Disable.

## 8.1.17 Set 'Allow installation of desktop items' to 'Enabled:Disable' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Internet Zone\Allow installation of
desktop items
```

Then set the Allow installation of desktop items option to Disable.

## 8.1.18 Set 'XAML Files' to 'Enabled:Disable' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Internet Zone\Allow loading of XAML
files
```

Then set the XAML Files option to Disable.

## 8.1.19 Set 'Initialize and script ActiveX controls not marked as safe' to 'Enabled:Disable' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Internet Zone\Initialize and script
ActiveX controls not marked as safe
```

Then set the Initialize and script ActiveX controls not marked as safe option to
Disable.

## 8.1.20 Set 'Enable MIME Sniffing' to 'Enabled:Enable' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Internet Zone\Enable MIME Sniffing
```

Then set the Enable MIME Sniffing option to Enable.

## 8.1.21 Set 'Logon options' to 'Enabled:Prompt for user name and password' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Internet Zone\Logon options
```

Then set the Logon options option to Prompt for user name and password.

## 8.1.22 Set 'Access data sources across domains' to 'Enabled:Disable' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Internet Zone\Access data sources across
domains
```

Then set the Access data sources across domains option to Disable.

## 8.1.23 Set 'Status bar updates via script' to 'Enabled:Enable' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Internet Zone\Allow updates to status
bar via script
```

Then set the Status bar updates via script option to Enable.

## 8.1.24 Set 'Include local directory path when uploading files to a server' to 'Enabled:Disable' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Internet Zone\Include local path when
user is uploading files to a server
```

Then set the Include local directory path when uploading files to a server
option to Disable.

## 8.1.25 Set 'Userdata persistence' to 'Enabled:Disable' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Internet Zone\Userdata persistence
```

Then set the Userdata persistence option to Disable.

## 8.1.26 Set 'Enable dragging of content from different domains within a window' to 'Enabled:Disable' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Internet Zone\Enable dragging of content
from different domains within a window
```

Then set the Enable dragging of content from different domains within a window
option to Disable.

## 8.1.27 Set 'Navigate windows and frames across different domains' to 'Enabled:Disable' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Internet Zone\Navigate windows and
frames across different domains
```

Then set the Navigate windows and frames across different domains option to
Disable.

## 8.1.28 Set 'Enable dragging of content from different domains across windows' to 'Enabled:Disable' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Internet Zone\Enable dragging of content
from different domains across windows
```

Then set the Enable dragging of content from different domains across windows
option to Disable.

## 8.1.29 Set 'Allow script-initiated windows without size or position constraints' to 'Enabled:Disable' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Internet Zone\Allow script-initiated
windows without size or position constraints
```

Then set the Allow script-initiated windows without size or position constraints
option to Disable.

## 8.1.30 Set 'Launching applications and files in an IFRAME' to 'Enabled:Disable' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Internet Zone\Launching applications and
files in an IFRAME
```

Then set the Launching applications and files in an IFRAME option to Disable.

## 8.1.31 Set 'Software channel permissions' to 'Enabled:High safety' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Internet Zone\Software channel
permissions
```

Then set the Software channel permissions option to High safety.

## 8.1.32 Configure 'First-Run Opt-In' (Not Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Not Configured.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Internet Zone\Turn off first-run prompt:
First-Run Opt-In
```

## 8.1.33 Set 'Web sites in less privileged Web content zones can navigate into this zone' to 'Enabled:Disable' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Internet Zone\Web sites in less
privileged Web content zones can navigate into this zone
```

Then set the Web sites in less privileged Web content zones can navigate into
this zone option to Disable.

## 8.1.34 Set 'Don't run antimalware programs against ActiveX controls' to 'Enabled:Disabled' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled:Disabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Internet Zone
```

8.2 Intranet Zone

## 8.2.1 Set 'Java permissions' to 'Enabled:High safety' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Intranet Zone\Java permissions
```

Then set the Java permissions option to High safety.

## 8.2.2 Set 'Initialize and script ActiveX controls not marked as safe' to 'Enabled:Disable' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Intranet Zone\Initialize and script
ActiveX controls not marked as safe
```

Then set the Initialize and script ActiveX controls not marked as safe option to
Disable.

## 8.2.3 Set 'Intranet Sites: Include all network paths (UNCs)' to 'Disabled' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Disabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Intranet Sites: Include all network
paths (UNCs)
```

## 8.2.4 Set 'Don't run antimalware programs against ActiveX controls' to 'Enabled:Disabled' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled:Disabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Intranet Zone
```

8.3 Restricted Sites Zone

## 8.3.1 Set 'Java permissions' to 'Enabled:Disable Java' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Restricted Sites Zone\Java permissions
```

Then set the Java permissions option to Disable Java.

## 8.3.2 Set 'Allow drag and drop or copy and paste files' to 'Enabled:Disable' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Restricted Sites Zone\Allow drag and
drop or copy and paste files
```

Then set the Allow drag and drop or copy and paste files option to Disable.

## 8.3.3 Set 'Download signed ActiveX controls' to 'Enabled:Disable' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Restricted Sites Zone\Download signed
ActiveX controls
```

Then set the Download signed ActiveX controls option to Disable.

## 8.3.4 Set 'Script ActiveX controls marked safe for scripting' to 'Enabled:Disable' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Restricted Sites Zone\Script ActiveX
controls marked safe for scripting
```

Then set the Script ActiveX controls marked safe for scripting option to Disable.

## 8.3.5 Set 'Allow active scripting' to 'Enabled:Disable' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Restricted Sites Zone\Allow active
scripting
```

Then set the Allow active scripting option to Disable.

## 8.3.6 Set 'Turn on Cross-Site Scripting (XSS) Filter' to 'Enabled:Enable' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Restricted Sites Zone\Turn on Cross-Site Scripting Filter
```

Then set the Turn on Cross-Site Scripting (XSS) Filter option to Enable.

## 8.3.7 Set 'Initialize and script ActiveX controls not marked as safe' to 'Enabled:Disable' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Restricted Sites Zone\Initialize and
script ActiveX controls not marked as safe
```

Then set the Initialize and script ActiveX controls not marked as safe option to
Disable.

## 8.3.8 Set 'Run .NET Framework-reliant components signed with Authenticode' to 'Enabled:Disable' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Restricted Sites Zone\Run .NET
Framework-reliant components signed with Authenticode
```

Then set the Run .NET Framework-reliant components signed with Authenticode
option to Disable.

## 8.3.9 Set 'Allow paste operations via script' to 'Enabled:Disable' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Restricted Sites Zone\Allow cut, copy or
paste operations from the clipboard via script
```

Then set the Allow paste operations via script option to Disable.

## 8.3.10 Set 'Protected Mode' to 'Enabled:Enable' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Restricted Sites Zone\Turn on Protected
Mode
```

Then set the Protected Mode option to Enable.

## 8.3.11 Set 'Allow installation of desktop items' to 'Enabled:Disable' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Restricted Sites Zone\Allow installation
of desktop items
```

Then set the Allow installation of desktop items option to Disable.

## 8.3.12 Set 'Launching programs and unsafe files' to 'Enabled:Prompt' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Restricted Sites Zone\Show security
warning for potentially unsafe files
```

Then set the Launching programs and unsafe files option to Prompt.

## 8.3.13 Set 'Automatic prompting for file downloads' to 'Enabled:Disable' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Restricted Sites Zone\Automatic
prompting for file downloads
```

Then set the Automatic prompting for file downloads option to Disable.

## 8.3.14 Set 'XAML Files' to 'Enabled:Disable' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Restricted Sites Zone\Allow loading of
XAML files
```

Then set the XAML Files option to Disable.

## 8.3.15 Set 'Allow font downloads' to 'Enabled:Disable' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Restricted Sites Zone\Allow font
downloads
```

Then set the Allow font downloads option to Disable.

## 8.3.16 Set 'Enable MIME Sniffing' to 'Enabled:Enable' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Restricted Sites Zone\Enable MIME
Sniffing
```

Then set the Enable MIME Sniffing option to Enable.

## 8.3.17 Set 'Internet Explorer web browser control' to 'Enabled:Disable' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Restricted Sites Zone\Allow scripting of Internet Explorer WebBrowser controls
```

Then set the Internet Explorer web browser control option to Disable.

## 8.3.18 Set 'Allow Binary and Script Behaviors' to 'Enabled:Disable' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Restricted Sites Zone\Allow binary and
script behaviors
```

Then set the Allow Binary and Script Behaviors option to Disable.

## 8.3.19 Set 'Scripting of Java applets' to 'Enabled:Disable' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Restricted Sites Zone\Scripting of Java
applets
```

Then set the Scripting of Java applets option to Disable.

## 8.3.20 Set 'Use Pop-up Blocker' to 'Enabled:Enable' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Restricted Sites Zone\Use Pop-up Blocker
```

Then set the Use Pop-up Blocker option to Enable.

## 8.3.21 Set 'Download unsigned ActiveX controls' to 'Enabled:Disable' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Restricted Sites Zone\Download unsigned
ActiveX controls
```

Then set the Download unsigned ActiveX controls option to Disable.

## 8.3.22 Set 'Scriptlets' to 'Enabled:Disable' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Restricted Sites Zone\Allow Scriptlets
```

Then set the Scriptlets option to Disable.

## 8.3.23 Set 'Allow file downloads' to 'Enabled:Disable' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Restricted Sites Zone\Allow file
downloads
```

Then set the Allow file downloads option to Disable.

## 8.3.24 Set 'Only allow approved domains to use ActiveX controls without prompt' to 'Enabled:Enable' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Restricted Sites Zone\Allow only
approved domains to use ActiveX controls without prompt
```

Then set the Only allow approved domains to use ActiveX controls without prompt
option to Enable.

## 8.3.25 Set 'Use SmartScreen Filter' to 'Enabled:Enable' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Restricted Sites Zone\Turn on
SmartScreen Filter scan
```

Then set the Use SmartScreen Filter option to Enable.

## 8.3.26 Set 'Run ActiveX controls and plugins' to 'Enabled:Disable' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Restricted Sites Zone\Run ActiveX
controls and plugins
```

Then set the Run ActiveX controls and plugins option to Disable.

## 8.3.27 Set 'Run .NET Framework-reliant components not signed with Authenticode' to 'Enabled:Disable' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Restricted Sites Zone\Run .NET
Framework-reliant components not signed with Authenticode
```

Then set the Run .NET Framework-reliant components not signed with Authenticode
option to Disable.

## 8.3.28 Set 'Logon options' to 'Enabled:Anonymous logon' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Restricted Sites Zone\Logon options
```

Then set the Logon options option to Anonymous logon.

## 8.3.29 Set 'Allow script-initiated windows without size or position constraints' to 'Enabled:Disable' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Restricted Sites Zone\Allow script-
initiated windows without size or position constraints
```

Then set the Allow script-initiated windows without size or position constraints
option to Disable.

## 8.3.30 Set 'Allow META REFRESH' to 'Enabled:Disable' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Restricted Sites Zone\Allow META REFRESH
```

Then set the Allow META REFRESH option to Disable.

## 8.3.31 Set 'Userdata persistence' to 'Enabled:Disable' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Restricted Sites Zone\Userdata
persistence
```

Then set the Userdata persistence option to Disable.

## 8.3.32 Set 'Navigate windows and frames across different domains' to 'Enabled:Disable' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Restricted Sites Zone\Navigate windows
and frames across different domains
```

Then set the Navigate windows and frames across different domains option to
Disable.

## 8.3.33 Set 'Software channel permissions' to 'Enabled:High safety' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Restricted Sites Zone\Software channel permissions
```

Then set the Software channel permissions option to High safety.

## 8.3.34 Set 'Include local directory path when uploading files to a server' to 'Enabled:Disable' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Restricted Sites Zone\Include local path
when user is uploading files to a server
```

Then set the Include local directory path when uploading files to a server
option to Disable.

## 8.3.35 Set 'Enable dragging of content from different domains within a window' to 'Enabled:Disable' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Restricted Sites Zone\Enable dragging of
content from different domains within a window
```

Then set the Enable dragging of content from different domains within a window
option to Disable.

## 8.3.36 Set 'Status bar updates via script' to 'Enabled:Enable' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Restricted Sites Zone\Allow updates to
status bar via script
```

Then set the Status bar updates via script option to Enable.

## 8.3.37 Set 'Access data sources across domains' to 'Enabled:Disable' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Restricted Sites Zone\Access data
sources across domains
```

Then set the Access data sources across domains option to Disable.

## 8.3.38 Set 'Web sites in less privileged Web content zones can navigate into this zone' to 'Enabled:Disable' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Restricted Sites Zone\Web sites in less privileged Web content zones can navigate into this zone
```

Then set the Web sites in less privileged Web content zones can navigate into
this zone option to Disable.

## 8.3.39 Configure 'First-Run Opt-In' (Not Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Not Configured.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Restricted Sites Zone\Turn off first-run
prompt: First-Run Opt-In
```

## 8.3.40 Set 'Enable dragging of content from different domains across windows' to 'Enabled:Disable' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Restricted Sites Zone\Enable dragging of
content from different domains across windows
```

Then set the Enable dragging of content from different domains across windows
option to Disable.

## 8.3.41 Set 'Launching applications and files in an IFRAME' to 'Enabled:Disable' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Restricted Sites Zone\Launching
applications and files in an IFRAME
```

Then set the Launching applications and files in an IFRAME option to Disable.

## 8.3.42 Set 'Don't run antimalware programs against ActiveX controls' to 'Enabled:Disabled' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled:Disabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Restricted Sites Zone
```

8.4 Local Machine Zone

## 8.4.1 Set 'Java permissions' to 'Enabled:Disable Java' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Local Machine Zone\Java permissions
```

Then set the Java permissions option to Disable Java.

## 8.4.2 Set 'Use SmartScreen Filter' to 'Enabled:Enable' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Local Machine Zone\Turn on SmartScreen
Filter scan
```

Then set the Use SmartScreen Filter option to Enable.

## 8.4.3 Set 'Don't run antimalware programs against ActiveX controls' to 'Enabled:Disabled' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled:Disabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Local Machine Zone
```

8.5 Trusted Sites Zone

## 8.5.1 Set 'Java permissions' to 'Enabled:High safety' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Trusted Sites Zone\Java permissions
```

Then set the Java permissions option to High safety.

## 8.5.2 Set 'Initialize and script ActiveX controls not marked as safe' to 'Enabled:Disable' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Trusted Sites Zone\Initialize and script
ActiveX controls not marked as safe
```

Then set the Initialize and script ActiveX controls not marked as safe option to
Disable.

## 8.5.3 Set 'Don't run antimalware programs against ActiveX controls' to 'Enabled:Disabled' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled:Disabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Trusted Sites Zone
```

8.6 Locked-Down Internet Zone

## 8.6.1 Set 'Use SmartScreen Filter' to 'Enabled:Enable' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Locked-Down Internet Zone\Turn on
SmartScreen Filter scan
```

Then set the Use SmartScreen Filter option to Enable.

## 8.6.2 Set 'Only allow approved domains to use ActiveX controls without prompt' to 'Enabled:Enable' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Locked-Down Internet Zone\Allow only
approved domains to use ActiveX controls without prompt
```

Then set the Only allow approved domains to use ActiveX controls without prompt
option to Enable.

## 8.7.1 Set 'Java permissions' to 'Enabled:Disable Java' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Locked-Down Intranet Zone\Java
permissions
```

Then set the Java permissions option to Disable Java.

## 8.7.2 Set 'Use SmartScreen Filter' to 'Enabled:Enable' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Locked-Down Intranet Zone\Turn on
SmartScreen Filter scan
```

Then set the Use SmartScreen Filter option to Enable.

## 8.8.1 Set 'Java permissions' to 'Enabled:Disable Java' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Locked-Down Restricted Sites Zone\Java permissions
```

Then set the Java permissions option to Disable Java.

## 8.8.2 Set 'Only allow approved domains to use ActiveX controls without prompt' to 'Enabled:Enable' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Locked-Down Restricted Sites Zone\Allow
only approved domains to use ActiveX controls without prompt
```

Then set the Only allow approved domains to use ActiveX controls without prompt
option to Enable.

## 8.8.3 Set 'Use SmartScreen Filter' to 'Enabled:Enable' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Locked-Down Restricted Sites Zone\Turn
on SmartScreen Filter scan
```

Then set the Use SmartScreen Filter option to Enable.

## 8.9.1 Set 'Java permissions' to 'Enabled:Disable Java' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Locked-Down Local Machine Zone\Java
permissions
```

Then set the Java permissions option to Disable Java.

## 8.9.2 Set 'Use SmartScreen Filter' to 'Enabled:Enable' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Locked-Down Local Machine Zone\Turn on SmartScreen Filter scan
```

Then set the Use SmartScreen Filter option to Enable.

## 8.10.1 Set 'Java permissions' to 'Enabled:Disable Java' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Locked-Down Trusted Sites Zone\Java
permissions
```

Then set the Java permissions option to Disable Java.

## 8.10.2 Set 'Use SmartScreen Filter' to 'Enabled:Enable' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Security Page\Locked-Down Trusted Sites Zone\Turn on SmartScreen Filter scan
```

Then set the Use SmartScreen Filter option to Enable.

## 8.11 Set 'Security Zones: Do not allow users to change policies' to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Security Zones: Do not allow users to change policies
```

## 8.12 Set 'Security Zones: Do not allow users to add/delete sites' to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Security Zones: Do not allow users to add/delete sites
```

## 8.13 Set 'Security Zones: Use only machine settings' to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Security Zones: Use only machine settings
```

## 9.1 Set 'Disable the Security page' to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Disable the Security page
```

## 9.2 Set 'Disable the Advanced page' to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Disable the Advanced page
```

## 9.3 Set 'Prevent downloading of enclosures' to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\RSS Feeds\Prevent downloading of enclosures
```

## 9.4 Set 'Turn on Basic feed authentication over HTTP' to 'Not Configured' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Not Configured.

```text
Computer Configuration\Administrative Templates\Windows Components\RSS Feeds\Turn on
Basic feed authentication over HTTP
```

## 9.5 Configure 'Make proxy settings per-machine (rather than per-user)' (Not Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Not Configured.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Make proxy settings per-machine (rather than per-user)
```

## 9.6 Configure 'Do not display the reveal password button' (Not Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Not Configured.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Security Features\Do not display the reveal password button
```

## 9.7 Set 'Prevent changing proxy settings' to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Prevent changing proxy settings
```

## 9.8 Configure 'Disable changing Automatic Configuration settings' (Not Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Not Configured.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Disable changing Automatic Configuration settings
```

## 9.9 Set 'Prevent "Fix settings" functionality' to 'Disabled' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Disabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Prevent "Fix settings" functionality
```

## 9.10 Set 'Turn off the Security Settings Check feature' to 'Disabled' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Disabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Turn off the Security Settings Check feature
```

## 9.11 Configure 'Disable changing connection settings' (Not Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Not Configured.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Disable changing connection settings
```

## 9.12 Set 'Turn off Crash Detection' to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Turn off Crash Detection
```

## 9.13 Set 'Disable AutoComplete for forms' to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled.

```text
User Configuration\Administrative Templates\Windows Components\Internet
Explorer\Disable AutoComplete for forms
```

## 9.14 Set 'Turn on the auto-complete feature for user names and passwords on forms' to 'Disabled' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Disabled.

```text
User Configuration\Administrative Templates\Windows Components\Internet Explorer\Turn
on the auto-complete feature for user names and passwords on forms
```

## 9.15 Set 'Turn on 64-bit tab processes when running in Enhanced Protected Mode on 64-bit versions of Windows' to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Internet
Explorer\Internet Control Panel\Advanced Page
```
