# Remediation steps - CIS Microsoft IIS 7 Benchmark v1.8.0 (archived)

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 Ensure web content is on non-system partition (Scored)

Level: L1

1. Browse to web content in C:\inetpub\wwwroot\
2. Copy or cut content onto a dedicated and restricted web folder on a non-system
drive such as D:\webroot\
3. Change mappings for any applications or Virtual Directories to reflect the new
location
To change the mapping for the application named app1 which resides under the Default
Web Site, open IIS Manager:
1. Expand the server node
2. Expand Sites
3. Expand Default Web Site
4. Click on app1
5. In the Actions pane, select Basic Settings
6. In the Physical path text box, put the new location of the application,
D:\wwwroot\app1 in the example above

## 1.2 Ensure 'host headers' are on all sites (Scored)

Level: L1

Obtain a listing of all sites by using the following appcmd.exe command:

```text
%systemroot%\system32\inetsrv\appcmd list sites
```

Perform the following in IIS Manager to configure host headers for the Default Web Site:
1. Open IIS Manager
2. In the Connections pane expand the Sites node and select Default Web Site
3. In the Actions pane click Bindings
4. In the Site Bindings dialog box, select the binding for which host headers are going
to be configured, Port 80 in this example
5. Click Edit
6. Under host name, enter the sites FQDN, such as \<www.examplesite.com\>
7. Click OK, then Close
Note: Requiring a host header may impair site functionality for HTTP/1.0 clients.

## 1.3 Ensure 'directory browsing' is set to disabled (Scored)

Level: L1

Directory Browsing can be set by using the UI, running appcmd.exe commands, by editing
configuration files directly, or by writing WMI scripts.  To disable directory browsing at the
server level using an appcmd.exe command:

```text
%systemroot%\system32\inetsrv\appcmd set config /section:directoryBrowse
/enabled:false
```

## 1.4 Ensure 'application pool identity' is configured for all application pools (Scored)

Level: L1

The default Application Pool identity may be set for an application using the IIS Manager
GUI, using AppCmd.exe commands in a command-line window, directly editing the
configuration files, or by writing WMI scripts. Perform the following to change the default
identity to the built-in ApplicationPoolIdentity in the IIS Manager GUI:
1. Open the IIS Manager GUI
2. In the connections pane, expand the server node and click Application Pools
3. On the Application Pools page, select the DefaultAppPool, and then click Advanced
Settings in the Actions pane
4. For the Identity property, click the '...' button to open the Application Pool
Identity dialog box
5. Select the Built-in account option choose ApplicationPoolIdentity from the list, or
input a unique application user created for this purpose
6. Restart IIS
To change the ApplicationPool identity to the built-in ApplicationPoolIdentity using
AppCmd.exe, run the following from a command prompt:

```text
%systemroot%\system32\inetsrv\appcmd set config /section:applicationPools
/[name='<your apppool>'].processModel.identityType:ApplicationPoolIdentity
```

The example code above will set just the DefaultAppPool.  Run this command for each
configured Application Pool.  Additionally, ApplicationPoolIdentity can be made the
default for all Application Pools by using the Set Application Pool Defaults action on the
Application Pools node.
If using a custom defined Windows user such as a dedicated service account, that user will
need to be a member of the IIS_IUSRS group. The IIS_IUSRS group has access to all the
necessary file and system resources so that an account, when added to this group, can
seamlessly act as an application pool identity.

## 1.5 Ensure 'unique application pools' is set for sites (Scored)

Level: L1

1. Open IIS Manager
2. Open the Sites node underneath the machine node
3. Select the Site to be changed
4. In the Actions pane, select Basic Settings
5. Click the Select… box next to the Application Pool text box
6. Select the desired Application Pool
7. Once selected, click OK

## 1.6 Ensure 'application pool identity' is configured for anonymous user identity (Scored)

Level: L1

The Anonymous User Identity can be set to Application Pool Identity by using the IIS
Manager GUI, using AppCmd.exe commands in a command-line window, directly editing the
configuration files, or by writing WMI scripts. Perform the following to set the username
attribute of the anonymousAuthentication node in the IIS Manager GUI:
1. Open the IIS Manager GUI and navigate to the desired server, site, or application
2. In Features View, find and double-click the Authentication icon
3. Select the Anonymous Authentication option and in the Actions pane select Edit...
4. Choose Application pool identity in the modal window and then press the OK button
To use AppCmd.exe to configure anonymousAuthentication at the server level, the
command would look like this:

```text
%systemroot%\system32\inetsrv\appcmd set config -section:anonymousAuthentication
/username:"" --password
```

## 2.1 Ensure 'global authorization rule' is set to restrict access (Not Scored)

Level: L1

To configure URL Authorization at the server level using IIS Manager:
1. Connect to Internet Information Services (IIS Manager)
2. Select the server
3. Select Authorization Rules
4. Remove the "Allow All Users" rule
5. Click Add Allow Rule…
6. Allow access to the user(s), user groups, or roles that are authorized across all of the
web sites and applications (e.g. the Administratorsgroup)

## 2.2 Ensure access to sensitive site features is restricted to authenticated principals only (Not Scored)

Level: L1

When configuring an authentication module for the first time, each mechanism must be
completely configured before use.
Enabling authentication can be performed by using the user interface (UI), running
AppCmd.exe commands in a command-line window, editing configuration files directly, or
by writing WMI scripts. To verify an authentication mechanism is in place for sensitive
content using the IIS Manager GUI:
1. Open IIS Manager and navigate to level with sensitive content
2. In Features View, double-click Authentication
3. On the Authentication page, make sure an authentication module is enabled, while
anonymous authentication is enabled (Forms Authentication can have anonymous
as well)
4. If necessary, select the desired authentication module, then in the Actions pane,
click Enable

## 2.3 Ensure 'forms authentication' require SSL (Scored)

Level: L1

1. Open IIS Manager and navigate to the appropriate tier
2. In Features View, double-click Authentication
3. On the Authentication page, select Forms Authentication
4. In the Actions pane, click Edit
5. Check the Requires SSL checkbox in the cookie settings section, click OK

## 2.4 Ensure 'forms authentication' is set to use cookies (Scored)

Level: L2

1. Open IIS Manager and navigate to the level where Forms Authentication is enabled
2. In Features View, double-click Authentication
3. On the Authentication page, select Forms Authentication
4. In the Actions pane, click Edit
5. In the Cookie settings section, select Use cookies from the Mode dropdown

## 2.5 Ensure 'cookie protection mode' is configured for forms authentication (Scored)

Level: L1

Cookie protection mode can be configured by using the user interface (UI), by running
Appcmd.exe commands in a command-line window, by editing configuration files directly,
or by writing WMI scripts. Using IIS Manager:
1. Open IIS Manager and navigate to the level where Forms Authentication is enabled
2. In Features View, double-click Authentication
3. On the Authentication page, select Forms Authentication
4. In the Actions pane, click Edit
5. In the Cookie settings section, verify the drop-down for Protection mode is set for
Encryption and validation

## 2.6 Ensure transport layer security for 'basic authentication' is configured (Scored)

Level: L1

To protect Basic Authentication with transport layer security:
1. Open IIS Manager
2. In the Connections pane on the left, select the server to be configured
3. In the Connections pane, expand the server, then expand Sites and select the site to
be configured
4. In the Actions pane, click Bindings; the Site Bindings dialog appears
5. If an HTTPS binding is available, click Close and see below "To require SSL"
6. If no HTTPS binding is visible, perform the following steps
To add an HTTPS binding:
1. In the Site Bindings dialog, click Add; the Add Site Binding dialog appears
2. Under Type, select https
3. Under SSL certificate, select an X.509 certificate
4. Click OK, then close
To require SSL:
1. In Features View, double-click SSL Settings
2. On the SSL Settings page, select Require SSL.
3. On Windows 2008, also check Require 128-bit SSL.
4. In the Actions pane, click Apply

## 2.7 Ensure 'passwordFormat' is not set to clear (Scored)

Level: L1

Authentication mode is configurable at the machine.config, root-level web.config, or
application-level web.config:
1. Locate and open the configuration file where the credentials are stored
2. Find the \<credentials\> element
3. If present, ensure passwordFormat is not set to Clear
4. Change passwordFormat to SHA1
The clear text passwords will need to be replaced with the appropriate hashed version.

## 2.8 Ensure 'credentials' are not stored in configuration files (Scored)

Level: L2

Authentication mode is configurable at the machine.config, root-level web.config, or
application-level web.config:
1. Locate and open the configuration file where the credentials are stored
2. Find the \<credentials\> element
3. If present, remove the section
This will remove all references to stored users in the configuration files.

## 3.1 Ensure transport layer security for 'basic authentication' is configured (Scored)

Level: Base Profile , L1 IIS 7.0 , L1 IIS 7.5

To protect Basic Authentication with transport layer security:
1. Open IIS Manager
2. In the Connections pane on the left, select the server to be configured
3. In the Connections pane, expand the server, then expand Sites and select the site to
be configured
4. In the Actions pane, click Bindings; the Site Bindings dialog appears
5. If an HTTPS binding is available, click Close and see below "To require SSL"
6. If no HTTPS binding is visible, perform the following steps
To add an HTTPS binding:
1. In the Site Bindings dialog, click Add; the Add Site Binding dialog appears
2. Under Type, select https
3. Under SSL certificate, select an X.509 certificate
4. Click OK, then close
To require SSL:
1. In Features View, double-click SSL Settings
2. On the SSL Settings page, select Require SSL, and Require 128-bit SSL
3. In the Actions pane, click Apply
1. Open the machine.config file located
in:  %systemroot%\Microsoft.NET\Framework\<bitness (if not the 32

```text
bit)>\<framework version>\CONFIG
```

2. Add the line \<deployment retail="true" /\> within the \<system.web\> section
3. If systems are 64-bit, do the same for the machine.config located in:

```text
%systemroot%\Microsoft.NET\Framework<bitness (if not the 32
bit)>\<framework version>\CONFIG
```

## 3.2 Ensure 'debug' is turned off (Scored)

Level: L2

To use the UI to make this change:
1. Open IIS Manager and navigate desired server, site, or application
2. In Features View, double-click .NET Compilation
3. On the .NET Compilation page, in the Behavior section, ensure the Debug field is set
to False
4. When finished, click Apply in the Actions pane
Note: The \<compilation debug\> switch will not be present in the web.config file unless it
has been added manually, or has previously been configured using the IIS Manager GUI.

## 3.3 Ensure custom error messages are not off (Scored)

Level: L2

customErrors may be set for a server, site, or application using the IIS Manager GUI, using
AppCmd.exe commands in a command-line window, directly editing the configuration files,
or by writing WMI scripts.  Perform the following to set the customErrors mode to
RemoteOnly or On for a Web Site in the IIS Manager GUI:
1. Open the IIS Manager GUI and navigate to the site to be configured
2. In Features View, find and double-click .NET Error Pages icon
3. In the Actions Pane, click Edit Feature Settings
4. In modal dialog, choose On or Remote Only for Mode settings
5. Click OK

## 3.4 Ensure IIS HTTP detailed errors are hidden from displaying remotely (Scored)

Level: L1

The following describes how to change the errorMode attribute to DetailedLocalOnly or
Custom for a Web site by using IIS Manager:
1. Open IIS Manager with Administrative privileges
2. In the Connections pane on the left, expand the server, then expand the Sites folder
3. Select the Web site or application to be configured
4. In Features View, select Error Pages, in the Actions pane, select Open Feature
5. In the Actions pane, select Edit Feature Settings
6. In the Edit Error Pages Settings dialog, under Error Responses, select either Custom
error pages or Detailed errors for local requests and custom error pages for remote
requests
7. Click OK and exit the Edit Error Pages Settings dialog

## 3.5 Ensure ASP.NET stack tracing is not enabled (Scored)

Level: L2

1. Ensure \<deployment retail="true" /\> is enabled in the machine.config.
2. Remove all attribute references to ASP.NET tracing by deleting the trace and trace
enable attributes.
Per Page:
Remove any references to:

```text
Trace="true"
```

Per Application:

```text
<configuration>
  <system.web>
  ...
     <trace enabled="true">
  ...
  </system.web>
</configuration>
```

## 3.6 Ensure 'httpcookie' mode is configured for session state (Scored)

Level: L2

SessionState can be set to UseCookies by using the IIS Manager GUI, using AppCmd.exe
commands in a command-line window, directly editing the configuration files, or by writing
WMI scripts.  Perform the following to set the cookieless attribute of the sessionState
node to UseCookies in the IIS Manager GUI:
1. Open the IIS Manager GUI and navigate desired server, site, or application
2. In Features View, find and double-click the Session State icon
3. In the Cookie Settings section, choose Use Cookies from the Mode dropdown
4. In the Actions Pane, click Apply
To use AppCmd.exe to configure sessionState at the server level, the command would look
like this:

```text
%systemroot%\system32\inetsrv\appcmd set config /commit:WEBROOT /section:sessionState /cookieless:UseCookies /cookieName:ASP.NET_SessionID /timeout:20
```

When Appcmd.exe is used to configure the \<sessionstate\> element at the global level in
IIS, the /commit:WEBROOT switch must be included so that configuration changes are made
to the root web.config file instead of ApplicationHost.config.

## 3.7 Ensure 'cookies' are set with HttpOnly attribute (Scored)

Level: L1

1. Locate and open the application's web.config file
2. Add the \<httpCookies httpOnlyCookies="true" /\> tag within \<system.web\>:

```text
<configuration>
  <system.web>
    <httpCookies httpOnlyCookies="true" />
  </system.web>
</configuration>
```

Setting the value of the httpOnlyCookies attribute of the httpCookies element to true
will add the HttpOnly flag to all the cookies set by the application.  All modern versions of
browsers recognize HttpOnly attribute; older versions will either treat them as normal
cookies or simply ignore them altogether.

## 3.8 Ensure 'MachineKey validation method - .Net 3.5' is configured (Scored)

Level: L2

Machine key encryption can be set by using the UI, running appcmd.exe commands, by
editing configuration files directly, or by writing WMI scripts.  To set the Machine Key
encryption at the global level using an appcmd.exe command:

```text
%systemroot%\system32\inetsrv\appcmd set config /commit:WEBROOT /section:machineKey /validation:SHA1
```

Note: When Appcmd.exe is used to configure the \<machineKey\> element at the global level
in IIS, the /commit:WEBROOT switch must be included so that configuration changes are
made to the root web.config file instead of ApplicationHost.config.

## 3.9 Ensure 'MachineKey validation method - .Net 4.5' is configured (Scored)

Level: L1

Machine key encryption can be set by using the UI, running appcmd.exe commands, by
editing configuration files directly, or by writing WMI scripts.  To set the Machine Key
encryption at the global level using an appcmd.exe command:

```text
%systemroot%\system32\inetsrv\appcmd set config /commit:WEBROOT /section:machineKey /validation:HMACSHA256
```

Note: When Appcmd.exe is used to configure the \<machineKey\> element at the global level
in IIS, the /commit:WEBROOT switch must be included so that configuration changes are
made to the root web.config file instead of ApplicationHost.config.

## 3.10 Ensure global .NET trust level is configured (Scored)

Level: L1

Trust level can be set by using the UI, running appcmd.exe commands, by editing
configuration files directly, or by writing WMI scripts.  To set the .Net Trust Level to
Medium at the server level using an appcmd.exe command:

```text
%systemroot%\system32\inetsrv\appcmd set config /commit:WEBROOT /section:trust
/level:Medium
```

When Appcmd.exe is used to configure the element at the global level in IIS, the
/commit:WEBROOT switch must be included so that configuration changes are made to the
root web.config file instead of ApplicationHost.config.

## 3.11 Ensure 'encryption providers' are locked down (Scored)

Level: L2

Removing access to the iisWasKey can be done by using an aspnet_regiis.exe
command.  The syntax is as follows, and is dependent on the version of .NET being used:

```text
%systemroot%\Microsoft.NET\Framework<bitness (if not the 32 bit)>\<framework
version>\aspnet_regiis.exe -pr iisWasKey IIS_IUSRS
```

To remove read access to the IIS_IUSRS security group on a system using .NET Framework
v2.0:
1. Open an elevated command prompt
2. Run the following aspnet_regiis.exe command:

```text
%systemroot%\Microsoft.NET\Framework\v2.0.50727\aspnet_regiis.exe -pr iisWasKey
IIS_IUSRS
```

If running a 64-bit system, also run the following:

```text
%systemroot%\Microsoft.NET\Framework64\v2.0.50727\aspnet_regiis.exe -pr iisWasKey
IIS_IUSRS
```

Note: A unique version of aspnet_regiis.exe is included with each version of the .NET
Framework.  Since each version of the tool applies only to its associated version of the .NET
Framework, be sure to use the appropriate version of the tool.

## 4.1 Ensure 'maxAllowedContentLength' is configured (Not Scored)

Level: L2

The MaxAllowedContentLength Request Filter may be set for a server, website, or
application using the IIS Manager GUI, using AppCmd.exe commands in a command-line
window, and/or directly editing the configuration files.  To configure using the IIS Manager
GUI:
1. Open Internet Information Services (IIS) Manager
2. In the Connections pane, click on the server, site, application, or directory to be
configured
3. In the Home pane, double-click Request Filtering
4. Click Edit Feature Settings... in the Actions pane
5. Under the Request Limits section, key the maximum content length in bytes that will
allow applications to retain their intended functionality, such as 30000000 (approx.
28.6 MB)
To set this Request Filter using an AppCmd.exe command, run the following command at an
elevated command prompt:

```text
%systemroot%\system32\inetsrv\appcmd set config /section:requestfiltering /requestLimits.maxAllowedContentLength:30000000
```

## 4.2 Ensure 'maxURL request filter' is configured (Scored)

Level: L2

The MaxURL Request Filter may be set for a server, website, or application using the IIS
Manager GUI, using AppCmd.exe commands in a command-line window, and/or directly
editing the configuration files.  To configure using the IIS Manager GUI:
1. Open Internet Information Services (IIS) Manager
2. In the Connections pane, click on the connection, site, application, or directory to be
configured
3. In the Home pane, double-click Request Filtering
4. Click Edit Feature Settings... in the Actions pane
5. Under the Request Limits section, key the maximum URL length in bytes that has
been tested with web applications
To set this Request Filter using an AppCmd.exe command, run the following command at an
elevated command prompt:

```text
%systemroot%\system32\inetsrv\appcmd set config /section:requestfiltering /requestLimits.maxURL:4096
```

## 4.3 Ensure 'MaxQueryString request filter' is configured (Scored)

Level: L2

The MaxQueryString Request Filter may be set for a server, website, or application using
the IIS Manager GUI, using AppCmd.exe commands in a command-line window, and/or
directly editing the configuration files.  To configure using the IIS Manager GUI:
1. Open Internet Information Services (IIS) Manager
2. In the Connections pane, go to the connection, site, application, or directory to be
configured
3. In the Home pane, double-click Request Filtering
4. Click Edit Feature Settings... in the Actions pane
5. Under the Request Limits section, key in a safe upper bound in the Maximum query
string (Bytes) textbox
To set this Request Filter using an AppCmd.exe command, run the following command at an
elevated command prompt:

```text
%systemroot%\system32\inetsrv\appcmd set config /section:requestfiltering /requestLimits.maxQueryString:2048
```

## 4.4 Ensure non-ASCII characters in URLs are not allowed (Scored)

Level: L2

The AllowHighBitCharacters Request Filter may be set for a server, website, or
application using the IIS Manager GUI, using AppCmd.exe commands in a command-line
window, and/or directly editing the configuration files.  To configure using the IIS Manager
GUI:
1. Open Internet Information Services (IIS) Manager
2. In the Connections pane, go to the connection, site, application, or directory to be
configured
3. In the Home pane, double-click Request Filtering
4. Click Edit Feature Settings... in the Actions pane
5. Under the General section, uncheck Allow high-bit characters
Note: Disallowing high-bit ASCII characters in the URL may negatively impact the
functionality of sites requiring international language support.
To set this Request Filter using an AppCmd.exe command, run the following command at an
elevated command prompt:

```text
%systemroot%\system32\inetsrv\appcmd set config /section:requestfiltering /allowHighBitCharacters:false
```

## 4.5 Ensure Double-Encoded requests will be rejected (Scored)

Level: L1

The allowDoubleEscaping Request Filter may be set for a server, website, or application
using the IIS Manager GUI, using AppCmd.exe commands in a command-line window,
and/or directly editing the configuration files.  To configure using the IIS Manager GUI:
1. Open Internet Information Services (IIS) Manager
2. In the Connections pane, select the site, application, or directory to be configured
3. In the Home pane, double-click Request Filtering
4. Click Edit Feature Settings... in the Actions pane
5. Under the General section, uncheck Allow double escaping
If a file name in a URL includes "+" then allowDoubleEscaping must be set to true to allow
functionality.
To set this Request Filter using an AppCmd.exe command, run the following command at an
elevated command prompt:

```text
%systemroot%\system32\inetsrv\appcmd set config /section:requestfiltering /allowDoubleEscaping:false
```

## 4.6 Ensure 'HTTP Trace Method' is disabled (Scored)

Level: L1

1. Open Internet Information Services (IIS) Manager
2. In the Connections pane, select the site, application, or directory to be configured
3. In the Home pane, double-click Request Filtering
4. In the Request Filtering pane, click the HTTP verbs tab, and then click Deny Verb... in
the Actions pane
5. In the Deny Verb dialog box, enter the TRACE, and then click OK
To set this Request Filter using an AppCmd.exe command, run the following command at an
elevated command prompt:

```text
%systemroot%\system32\inetsrv\appcmd set config /section:requestfiltering /+verbs.[verb='TRACE',allowed='false']
```

## 4.7 Ensure Unlisted File Extensions are not allowed (Scored)

Level: L1

The allowUnlisted Request Filter may be set for a server, website, or application using
the IIS Manager GUI, using AppCmd.exe commands in a command-line window, and/or
directly editing the configuration files.  To configure at the server level using the IIS
Manager GUI:
1. Open Internet Information Services (IIS) Manager
2. In the Connections pane, select the server
3. In the Home pane, double-click Request Filtering
4. Click Edit Feature Settings... in the Actions pane
5. Under the General section, uncheck Allow unlisted file name extensions
To set this Request Filter using an AppCmd.exe command, run the following command at an
elevated command prompt:

```text
%systemroot%\system32\inetsrv\appcmd set config /section:requestfiltering /fileExtensions.allowunlisted:false
```

## 4.8 Ensure Handler is not granted Write and Script/Execute (Scored)

Level: L1

The accessPolicy attribute in the \<handlers\> section of either the
ApplicationHost.config (server-wide) or web.config (site or application) must not have
Write present when Script or Execute are present.  To resolve this issue for a Web
server, the attribute in the \<handlers\> section of the ApplicationHost.config file for the
server must manually be edited.  To edit the ApplicationHost.config file by using Notepad,
perform the following steps:
1. Open Notepad as Administrator
2. Open the ApplicationHost.config file in %systemroot%\system32\inetsrv\config
3. Edit the \<handlers\> section accessPolicy attribute so that Write is not present
when Script or Execute are present
To set this Request Filter using an AppCmd.exe command, run the following command at an
elevated command prompt:

```text
%systemroot%\system32\inetsrv\appcmd set config /section:handlers
/accessPolicy:Read,Script
```

Note: This configuration change cannot be made by using IIS Manager.

## 4.9 Ensure 'notListedIsapisAllowed' is set to false (Scored)

Level: L1

To use IIS Manager to set the notListedIsapisAllowed attribute to false:
1. Open IIS Manager as Administrator
2. In the Connections pane on the left, select server to be configured
3. In Features View, select ISAPI and CGI Restrictions; in the Actions pane, select Open
Feature
4. In the Actions pane, select Edit Feature Settings
5. In the Edit ISAPI and CGI Restrictions Settings dialog, clear the Allow unspecified
ISAPI modules check box, if checked
6. Click OK
To set this Request Filter using an AppCmd.exe command, run the following command at an
elevated command prompt:

```text
%systemroot%\system32\inetsrv\appcmd.exe set config  -section:system.webServer/security/isapiCgiRestriction /notListedIsapisAllowed:false
```

## 4.10 Ensure 'notListedCgisAllowed' is set to false (Scored)

Level: L1

To set the notListedCgisAllowed attribute to false using IIS Manager:
1. Open IIS Manager as Administrator
2. In the Connections pane on the left, select the server to configure
3. In Features View, select ISAPI and CGI Restrictions; in the Actions pane, select Open
Feature
4. In the Actions pane, select Edit Feature Settings
5. In the Edit ISAPI and CGI Restrictions Settings dialog, clear the Allow unspecified
CGI modules check box
6. Click OK
To set this Request Filter using an AppCmd.exe command, run the following command at an
elevated command prompt:

```text
%systemroot%\system32\inetsrv\appcmd.exe set config  -section:system.webServer/security/isapiCgiRestriction /notListedCgisAllowed:false
```

## 4.11 Ensure 'Dynamic IP Address Restrictions' is enabled (Not Scored)

Level: L1

1. Open IIS Manager.
2. Open the IP Address and Domain Restrictions feature.
3. Click Edit Dynamic Restrictions Settings.
4. Check the Deny IP Address based on the number of concurrent requests and the Deny IP
Address based on the number of requests over a period of time boxes. The values can be
tweaked as needed for your specific environment.

## 5.1 Ensure Default IIS web log location is moved (Scored)

Level: L1

Moving the default log location can be easily accomplished using the Logging feature in the
IIS Management UI or AppCmd.exe.  To change to D:\LogFiles using AppCmd.exe:

```text
%systemroot%\system32\inetsrv\appcmd set config -section:sites -siteDefaults.logfile.directory:"D:\LogFiles"
```

Moving log file stores to a non-system drive or partition separate from where web
applications run and/or content is served is preferred.  Additionally, folder-level NTFS
permissions should be set as restrictive as possible; Administrators and SYSTEM are
typically the only principals requiring access.
While standard IIS logs can be moved and edited using IIS Manager, additional
management tool add-ons are required in order to manage logs generated by other IIS
features, such as Request Filtering and IIS Advanced Logging.  These add-ons can be
obtained using the Web Platform Installer or from Microsoft's site. The HTTPErr logging
location can be changed by adding a registry key.

## 5.2 Ensure Advanced IIS logging is enabled (Scored)

Level: L1

IIS Advanced Logging can be configured for servers, Web sites, and directories in IIS
Manager.  To enable Advanced Logging using the UI:
1. Open Internet Information Services (IIS) Manager
2. Click the server in the Connections pane
3. Double-click the Advanced Logging icon on the Home page
4. Click Enable Advanced Logging in the Actions pane
The fields that will be logged need to be configured using the Edit Logging Fields action. As
with IIS's standard log files, their location should be changed.
Note: There may be performance considerations depending on the extent of the
configuration. Advanced logging requires installation using Web Platform Installer or
manually form the download link in the References section.

## 6.1 Ensure FTP requests are encrypted (Scored)

Level: L1

To secure an existing FTP site using a SSL Certificate, a certificate must first be installed on
the system. Production systems should always use a third party certificate from a trusted
root, such as VeriSign. Once that certificate is installed for use in IIS, follow the steps below
to configure the FTP site for SSL:
1. Open IIS Manager, select the FTP server and choose FTP SSL Settings in the Features
View pane
2. Under the SSL Certificate dropdown, choose the X.509 certificate to be configured
for use
3. In the SSL Policy section, click the radio button next to Require SSL connections; it is
important to require SSL, because allow SSL still permits non-SSL FTP
4. Click Apply in the Actions pane

## 7.1 Ensure HSTS Header is set (Not Scored)

Level: Base Profile

Any value greater than 0 meets this recommendation. The examples below are specific to 8
minutes but can be adjusted to meet your requirements.
To set the HTTP Header at the server level using an AppCmd.exe command, run the
following command from an elevated command prompt:

```text
%systemroot%\system32\inetsrv\appcmd.exe set config -
section:system.webServer/httpProtocol /+"customHeaders.[name='Strict-Transport-Security',value='max-age=480']"
```

To set the HTTP Header and include subdomains at the server level using
an AppCmd.exe command, run the following command from an elevated command prompt:

```text
%systemroot%\system32\inetsrv\appcmd.exe set config -
section:system.webServer/httpProtocol /+"customHeaders.[name='Strict-Transport-Security',value='max-age=480; includeSubDomains']"
```

To set the HTTP Header at the Website level using an AppCmd.exe command, run the
following command from an elevated command prompt:

```text
%systemroot%\system32\inetsrv\appcmd.exe set config -
section:system.webServer/httpProtocol /+"customHeaders.[name='Strict-Transport-Security',value='max-age=480']"
```

To set the HTTP Header and include subdomains at the Website level using an
AppCmd.exe command, run the following command from an elevated command prompt:

```text
%systemroot%\system32\inetsrv\appcmd.exe set config "Website" -section:system.webServer/httpProtocol /+"customHeaders.[name='Strict-Transport-Security',value='max-age=480; includeSubDomains']"
```

## 7.2 Ensure SSLv2 is disabled (Scored)

Level: L1

Perform the following to disable SSL 2.0:
1. If the following key is not present, SSL 2.0 is disabled. You can delete the key to disable
the protocol. If you delete the key, steps 2 and 3 are not necessary.

```text
HKLM\System\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\SSL 2.0
```

2. If the key exists, set it to 0.

```text
HKLM\System\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\SSL 2.0\Server\Enabled
```

## 7.3 Ensure SSLv3 is disabled (Scored)

Level: L1

Perform the following to disable SSL 3.0:
1. Set the following keyto 0.

```text
HKLM\System\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\SSL 3.0\Server\Enabled
```

## 7.4 Ensure TLS 1.0 is enabled (Not Scored)

Level: L1

Set the following registry locations to configure TLS 1.0. To disable, set Enabled to 0 and
DisabledByDefault to 1. To enable, set Enabled to 1 and DisabledByDefault to 0.

```text
HKLM\System\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\TLS 1.0\Server\Enabled HKLM\System\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\TLS 1.0\Server\DisabledByDefault
```

## 7.5 Ensure TLS 1.0 is disabled (Not Scored)

Level: L2

Set the following registry locations to configure TLS 1.0. To disable, set Enabled to 0.

```text
HKLM\System\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\TLS 1.0\Server\Enabled
```

## 7.6 Ensure TLS 1.1 is enabled (Not Scored)

Level: L1

Set the following registry locations to enable TLS 1.1. Set Enabled to 1.

```text
HKLM\System\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\TLS 1.1\Server\Enabled
```

## 7.7 Ensure NULL Cipher Suites is disabled (Scored)

Level: L1

To disable the NULL cipher, ensure the following key is absent.  If the key is present, ensure
it is set to 0.

```text
HKLM System\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Ciphers\NULL\Enabled
```

## 7.8 Ensure DES Cipher Suites is disabled (Scored)

Level: L1

To disable DES 56/56, ensure the following key is absent.  If the key is present, ensure it is
set to 0.

```text
HKLM\System\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Ciphers\DES
56/56\Enabled
```

## 7.9 Ensure RC2 Cipher Suites is disabled (Scored)

Level: L1

To disable RC2 40/128, ensure the following key is absent.  If the key is present, ensure it is
set to 0.

```text
HKLM\System\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Ciphers\RC2
40/128\Enabled
```

To disable RC2 56/128, ensure the following key is absent. If the key is present, ensure it is
set to 0.

```text
HKLM\System\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Ciphers\RC2
56/128\Enabled
```

## 7.10 Ensure RC4 Cipher Suites is disabled (Scored)

Level: L1

To disable RC4 40/128, ensure the following key is absent.  If the key is present, ensure it is
set to 0.

```text
HKLM\System\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Ciphers\RC4
40/128\Enabled
```

To disable RC4 56/128, ensure the following key is absent. If the key is present, ensure it is
set to 0.

```text
HKLM\System\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Ciphers\RC4
56/128\Enabled
```

To disable RC4 64/128, ensure the following key is absent. If the key is present, ensure it is
set to 0.

```text
HKLM\System\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Ciphers\RC4
64/128\Enabled
```

To disable RC4 128/128, ensure the following key is set to 0.

```text
HKLM\System\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Ciphers\RC4
128/128\Enabled
```

## 7.11 Ensure Triple DES Cipher Suite is configured (Not Scored)

Level: L1

To enable Triple DES 168/168, ensure the following key is not present or is set to
0xFFFFFFFF.

```text
HKLM\System\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Ciphers\Triple DES 168/168\Enabled
```

## 7.12 Ensure AES 128/128 Cipher Suite is configured (Not Scored)

Level: L1

To enable the AES 128/128 cipher, ensure the following key is set to 0xFFFFFFFF:

```text
HKLM\System\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Ciphers\AES
128/128\Enabled
```

## 7.13 Ensure AES 256/256 Cipher Suite is enabled (Scored)

Level: L1

To enable the AES 256/256 cipher:
1. Ensure that the following key does not exist. If it does exist, you can either delete the key
or proceed to step 2.

```text
HKLM\System\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Ciphers\AES 256/256\
```

2. If the key exists, ensure the following is set to 0xFFFFFFFF.

```text
HKLM\System\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Ciphers\AES
256/256\Enabled
```

## 7.14 Ensure TLS Cipher Suite ordering is configured (IIS7.0 only) (Scored)

Level: L1

To order the cipher suites correctly, ensure the following key is set to:
TLS_ECDHE_RSA_WITH_AES_256_CBC_SHA_P256
TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA_P256
TLS_RSA_WITH_AES_256_CBC_SHA
TLS_RSA_WITH_AES_128_CBC_SHA
TLS_RSA_WITH_3DES_EDE_CBC_SHA

```text
HKLM\System\CurrentControlSet\Control\Cryptography\Configuration\Local\SSL\00010002\Fu
nctions
```

## 7.15 Ensure TLS Cipher Suite ordering is configured (IIS7.5 only) (Scored)

Level: L1

To order the cipher suites correctly, ensure the following key is set to:
TLS_ECDHE_ECDSA_WITH_AES_256_GCM_SHA384_P384
TLS_ECDHE_ECDSA_WITH_AES_128_GCM_SHA256_P256
TLS_ECDHE_RSA_WITH_AES_256_CBC_SHA384_P256
TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA256_P256
TLS_ECDHE_RSA_WITH_AES_256_CBC_SHA_P256
TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA_P256
TLS_RSA_WITH_AES_256_GCM_SHA384
TLS_RSA_WITH_AES_128_GCM_SHA256
TLS_RSA_WITH_AES_256_CBC_SHA256
TLS_RSA_WITH_AES_128_CBC_SHA256
TLS_RSA_WITH_AES_256_CBC_SHA
TLS_RSA_WITH_AES_128_CBC_SHA
TLS_RSA_WITH_3DES_EDE_CBC_SHA

```text
HKLM\System\CurrentControlSet\Control\Cryptography\Configuration\Local\SSL\00010002\Fu
nctions
```
