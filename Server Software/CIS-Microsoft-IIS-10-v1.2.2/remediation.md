# Remediation steps - CIS Microsoft IIS 10 Benchmark v1.2.2

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 Ensure 'Web content' is on non-system partition (Manual)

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

## 1.2 Ensure 'Host headers' are on all sites (Automated)

Level: L1

Obtain a listing of all sites by using the following appcmd.exe command:
Enter the following command in AppCmd.exe to configure the host header:

```text
%systemroot%\system32\inetsrv\appcmd.exe set config  -section:system.applicationHost/sites /"[name='<website
name>'].bindings.[protocol='http',bindingInformation='*:80:<host
header>'].bindingInformation:"*:80:<host header>""  /commit:apphost
```

OR
Enter the following command in PowerShell to configure the host header:

```text
Set-WebConfigurationProperty -pspath 'MACHINE/WEBROOT/APPHOST'  -filter 'system.applicationHost/sites/site[@name='<website
name>']/bindings/binding[@protocol='http' and @bindingInformation='*:80:']' -name 'bindingInformation' -value '*:80:<host header value>'
```

OR
Perform the following in IIS Manager to configure host headers for the Default Web Site:
1. Open IIS Manager
2. In the Connections pane expand the Sites node and select Default Web Site
3. In the Actions pane click Bindings
4. In the Site Bindings dialog box, select the binding for which host headers are
going to be configured, Port 80 in this example
5. Click Edit
6. Under host name, enter the sites FQDN, such as \<www.examplesite.com\>
7. Click OK, then Close
Note: Requiring a host header may impair site functionality for HTTP/1.0 clients.

## 1.3 Ensure 'Directory browsing' is set to Disabled (Automated)

Level: L1

Directory Browsing can be set by using the UI, running appcmd.exe commands, by
editing configuration files directly, or by writing WMI scripts. To disable directory
browsing at the server level using an appcmd.exe command:
Enter the following command in AppCmd.exe to configure:

```text
%systemroot%\system32\inetsrv\appcmd set config /section:directoryBrowse /enabled:false
```

OR
Enter the following command in PowerShell to configure:

```text
Set-WebConfigurationProperty -Filter system.webserver/directorybrowse -PSPath iis:\
-Name Enabled  -Value False
```

## 1.4 Ensure 'application pool identity' is configured for all application pools (Automated)

Level: L1

The default Application Pool identity may be set for an application using the IIS
Manager GUI, using AppCmd.exe commands in a command-line window, directly
editing the configuration files, or by writing WMI scripts. Perform the following to change
the default identity to the built-in ApplicationPoolIdentity in the IIS Manager GUI:
1. Open the IIS Manager GUI
2. In the connections pane, expand the server node and click Application Pools
3. On the Application Pools page, select the DefaultAppPool, and then click
Advanced Settings in the Actions pane
4. For the Identity property, click the '...' button to open the Application Pool
Identity dialog box
5. Select the Built-in account option choose ApplicationPoolIdentity from
the list, or input a unique application user created for this purpose
6. Restart IIS
To change the ApplicationPool identity to the built-in
ApplicationPoolIdentity using AppCmd.exe, run the following from a command
prompt:
Enter the following command in AppCmd.exe to configure

```text
%systemroot%\system32\inetsrv\appcmd set config /section:applicationPools /[name='<apppool name>'].processModel.identityType:ApplicationPoolIdentity
```

OR
To change the ApplicationPool identity to the built-in
ApplicationPoolIdentity using PowerShell:

```text
Set-WebConfigurationProperty -pspath 'MACHINE/WEBROOT/APPHOST'  -filter 'system.applicationHost/applicationPools/add[@name='<apppool name>']/processModel' -name 'identityType' -value 'ApplicationPoolIdentity'
```

The example code above will set just the DefaultAppPool. Run this command for
each configured Application Pool. Additionally, ApplicationPoolIdentity can be
made the default for all Application Pools by using the Set Application Pool Defaults
action on the Application Pools node.
If using a custom defined Windows user such as a dedicated service account, that user
will need to be a member of the IIS_IUSRS group. The IIS_IUSRS group has access to
all the necessary file and system resources so that an account, when added to this
group, can seamlessly act as an application pool identity.

## 1.5 Ensure 'unique application pools' is set for sites (Automated)

Level: L1

The following appcmd.exe command will set the application pool for a given application:

```text
%systemroot%\system32\inetsrv\appcmd set app '<website name>/' /applicationpool:<apppool name>
```

The output of this command will be similar to the following: APP object "Default Web
Site/" changed (applicationPool:DefaultAppPool)
Run the above command to ensure a unique application pool is assigned for each site
listed
OR
Enter the following command in PowerShell to configure:

```text
Set-ItemProperty -Path 'IIS:\Sites\<website name>' -Name applicationPool -Value <apppool name>
```

OR
1. Open IIS Manager
2. Open the Sites node underneath the machine node
3. Select the Site to be changed
4. In the Actions pane, select Basic Settings
5. Click the Select… box next to the Application Pool text box
6. Select the desired Application Pool
7. Once selected, click OK

## 1.6 Ensure 'application pool identity' is configured for anonymous user identity (Automated)

Level: L1

The Anonymous User Identity can be set to Application Pool Identity by using the IIS
Manager GUI, using AppCmd.exe commands in a command-line window, directly
editing the configuration files, or by writing WMI scripts. Perform the following to set the
username attribute of the anonymousAuthentication node in the IIS Manager GUI:
1. Open the IIS Manager GUI and navigate to the desired server, site, or application
2. In Features View, find and double-click the Authentication icon
3. Select the Anonymous Authentication option and in the Actions pane select
Edit...
4. Choose Application pool identity in the modal window and then press the OK
button
OR
To use AppCmd.exe to configure anonymousAuthentication at the server level, the
command would look like this:

```text
%systemroot%\system32\inetsrv\appcmd set config -section:anonymousAuthentication /username:"" --password
```

OR
Enter the following command in PowerShell to configure:

```text
Set-ItemProperty -Path IIS:\AppPools\<apppool name> -Name passAnonymousToken -Value True
```

## 1.7 Ensure' WebDav' feature is disabled (Automated)

Level: L1

To disable this feature using PowerShell, enter the following command:

```text
Uninstall-WindowsFeature Web-DAV-Publishing
```

Verify that Success is True

## 2.1 Ensure 'global authorization rule' is set to restrict access (Manual)

Level: L1

To configure URL Authorization at the server level using command line utilities:
Enter the following command in AppCmd.exe to configure:

```text
%systemroot%\system32\inetsrv\appcmd set config  -section:system.webServer/security/authorization /-"[users='*',roles='',verbs='']" %systemroot%\system32\inetsrv\appcmd set config  -section:system.webServer/security/authorization /+"[accessType='Allow',roles='Administrators']"
```

OR
Enter the following command in PowerShell to configure:

```text
Remove-WebConfigurationProperty  -pspath 'MACHINE/WEBROOT/APPHOST'  -filter "system.webServer/security/authorization" -name "." -AtElement @{users='*';roles='';verbs=''}
Add-WebConfigurationProperty -pspath 'MACHINE/WEBROOT/APPHOST'  -filter "system.webServer/security/authorization" -name "." -value @{accessType='Allow';roles='Administrators'}
```

OR
To configure URL Authorization at the server level using IIS Manager:
1. Connect to Internet Information Services (IIS Manager)
2. Select the server
3. Select Authorization Rules
4. Remove the "Allow All Users" rule
5. Click Add Allow Rule…
6. Allow access to the user(s), user groups, or roles that are authorized across all of
the web sites and applications (e.g. the Administrators group)

## 2.2 Ensure access to sensitive site features is restricted to authenticated principals only (Manual)

Level: L1

When configuring an authentication module for the first time, each mechanism must be
completely configured before use.
Enabling authentication can be performed by using the user interface (UI), running
AppCmd.exe commands in a command-line window, editing configuration files directly,
or by writing WMI scripts. To verify an authentication mechanism is in place for sensitive
content using the IIS Manager GUI:
1. Open IIS Manager and navigate to level with sensitive content
2. In Features View, double-click Authentication
3. On the Authentication page, make sure an authentication module is enabled,
while anonymous authentication is enabled (Forms Authentication can have
anonymous as well)
4. If necessary, select the desired authentication module, then in the Actions pane,
click Enable
OR
Enter the following command in AppCmd.exe to configure:

```text
%systemroot%\system32\inetsrv\appcmd set config  -section:system.web/authentication /mode:<Windows|Passport|Forms>
```

OR
Enter the following command in PowerShell to configure:

```text
Set-WebConfigurationProperty -pspath 'MACHINE/WEBROOT/APPHOST' -location '<website
location>' -filter 'system.webServer/security/authentication/anonymousAuthentication' -name 'enabled' -value 'False'
Set-WebConfigurationProperty -pspath 'MACHINE/WEBROOT/APPHOST' -location '<website
location>' -filter 'system.webServer/security/authentication/windowsAuthentication' -name 'enabled' -value 'True'
```

## 2.3 Ensure 'forms authentication' require SSL (Automated)

Level: L1

1. Open IIS Manager and navigate to the appropriate tier
2. In Features View, double-click Authentication
3. On the Authentication page, select Forms Authentication
4. In the Actions pane, click Edit
5. Check the Requires SSL checkbox in the cookie settings section, click OK
OR
Enter the following command in AppCmd.exe to configure:

```text
%systemroot%\system32\inetsrv\appcmd set config  -section:system.web/authentication /mode:Forms
```

OR
Enter the following command in PowerShell to configure:

```text
Set-WebConfigurationProperty -pspath 'MACHINE/WEBROOT/APPHOST/Default Web Site'  -filter 'system.web/authentication/forms' -name 'requireSSL' -value 'True'
```

## 2.4 Ensure 'forms authentication' is set to use cookies (Automated)

Level: L2

1. Open IIS Manager and navigate to the level where Forms Authentication is
enabled
2. In Features View, double-click Authentication
3. On the Authentication page, select Forms Authentication
4. In the Actions pane, click Edit
5. In the Cookie settings section, select Use cookies from the Mode dropdown
OR
Enter the following command in AppCmd.exe to configure:

```text
%systemroot%\system32\inetsrv\appcmd set config  -section:system.web/authentication /forms.cookieless:"UseCookies"
```

OR
Enter the following command in PowerShell to configure:

```text
Set-WebConfigurationProperty -pspath 'MACHINE/WEBROOT/APPHOST/Default Web Site'  -filter 'system.web/authentication/forms' -name 'cookieless' -value 'UseCookies'
```

## 2.5 Ensure 'cookie protection mode' is configured for forms authentication (Automated)

Level: L1

Cookie protection mode can be configured by using the user interface (UI), by running
Appcmd.exe commands in a command-line window, by editing configuration files
directly, or by writing WMI scripts. Using IIS Manager:
1. Open IIS Manager and navigate to the level where Forms Authentication is
enabled
2. In Features View, double-click Authentication
3. On the Authentication page, select Forms Authentication
4. In the Actions pane, click Edit
5. In the Cookie settings section, verify the drop-down for Protection mode is set for
Encryption and validation
OR
Enter the following command in PowerShell to configure:

```text
Set-WebConfigurationProperty -pspath 'MACHINE/WEBROOT/APPHOST/<website name>'  -filter 'system.web/authentication/forms' -name 'protection' -value 'All'
```

## 2.6 Ensure transport layer security for 'basic authentication' is configured (Automated)

Level: L1

To protect Basic Authentication with transport layer security:
1. Open IIS Manager
2. In the Connections pane on the left, select the server to be configured
3. In the Connections pane, expand the server, then expand Sites and select the
site to be configured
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
3. In the Actions pane, click Apply
OR
Enter the following command in PowerShell to configure:

```text
Set-WebConfigurationProperty -pspath 'MACHINE/WEBROOT/APPHOST' -location '<website
name>' -filter 'system.webServer/security/access' -name 'sslFlags' -value 'Ssl'
```

## 2.7 Ensure 'passwordFormat' is not set to clear (Automated)

Level: L1

Authentication mode is configurable at the machine.config, root-level web.config,
or application-level web.config:
1. Locate and open the configuration file where the credentials are stored
2. Find the \<credentials\> element
3. If present, ensure passwordFormat is not set to Clear
4. Change passwordFormat to SHA1
The clear text passwords will need to be replaced with the appropriate hashed version.
OR
Enter the following command in PowerShell to configure:

```text
Set-WebConfigurationProperty -pspath 'MACHINE/WEBROOT/APPHOST/<website name>'  -filter 'system.web/authentication/forms/credentials' -name 'passwordFormat' -value 'SHA1'
```

## 2.8 Ensure 'credentials' are not stored in configuration files (Automated)

Level: L2

Authentication mode is configurable at the machine.config, root-level web.config,
or application-level web.config:
1. Locate and open the configuration file where the credentials are stored
2. Find the \<credentials\> element
3. If present, remove the section
This will remove all references to stored users in the configuration files.
OR
Enter the following command in PowerShell to configure:

```text
Remove-WebConfigurationProperty  -pspath 'MACHINE/WEBROOT/APPHOST/<website name>' -filter 'system.web/authentication/forms/credentials' -name '.'
```

## 3.1 Ensure 'deployment method retail' is set (Manual)

Level: L1

1. Open the machine.config file located
in: %systemroot%\Microsoft.NET\Framework\<bitness (if not the
32 bit)\>\\<framework version\>\CONFIG
2. Add the line \<deployment retail="true" /\> within the \<system.web\>
section
3. If systems are 64-bit, do the same for the machine.config located
in: %systemroot%\Microsoft.NET\Framework\<bitness (if not the
32 bit)\>\\<framework version\>\CONFIG

## 3.2 Ensure 'debug' is turned off (Automated)

Level: L2

To use the UI to make this change:
1. Open IIS Manager and navigate desired server, site, or application
2. In Features View, double-click .NET Compilation
3. On the .NET Compilation page, in the Behavior section, ensure the Debug field is
set to False
4. When finished, click Apply in the Actions pane
Note: The \<compilation debug\> switch will not be present in the web.config file
unless it has been added manually, or has previously been configured using the IIS
Manager GUI.
OR
Enter the following command in PowerShell to configure:

```text
Set-WebConfigurationProperty -pspath 'MACHINE/WEBROOT/APPHOST/<website name>'  -filter "system.web/compilation" -name "debug" -value "False"
```

## 3.3 Ensure custom error messages are not off (Automated)

Level: L2

customErrors may be set for a server, site, or application using the IIS Manager GUI,
using AppCmd.exe commands in a command-line window, directly editing the
configuration files, or by writing WMI scripts. Perform the following to set the
customErrors mode to RemoteOnly or On for a Web Site in the IIS Manager GUI:
1. Open the IIS Manager GUI and navigate to the site to be configured
2. In Features View, find and double-click .NET Error Pages icon
3. In the Actions Pane, click Edit Feature Settings
4. In modal dialog, choose On or Remote Only for Mode settings
5. Click OK
OR
Enter the following command in PowerShell to configure:

```text
Set-WebConfigurationProperty -pspath 'MACHINE/WEBROOT/APPHOST/Default Web Site'  -filter "system.web/customErrors" -name "mode" -value "RemoteOnly"
```

## 3.4 Ensure IIS HTTP detailed errors are hidden from displaying remotely (Automated)

Level: L1

The following describes how to change the errorMode attribute to
DetailedLocalOnly or Custom for a Web site by using IIS Manager:
1. Open IIS Manager with Administrative privileges
2. In the Connections pane on the left, expand the server, then expand the Sites
folder
3. Select the Web site or application to be configured
4. In Features View, select Error Pages, in the Actions pane, select Open Feature
5. In the Actions pane, select Edit Feature Settings
6. In the Edit Error Pages Settings dialog, under Error Responses, select either
Custom error pages or Detailed errors for local requests and custom error pages
for remote requests
7. Click OK and exit the Edit Error Pages Settings dialog
OR
Enter the following command in PowerShell to configure:

```text
Set-WebConfigurationProperty -pspath 'MACHINE/WEBROOT/APPHOST/<website name>'  -filter "system.webServer/httpErrors" -name "errorMode" -value "DetailedLocalOnly"
```

## 3.5 Ensure ASP.NET stack tracing is not enabled (Automated)

Level: L2

1. Ensure \<deployment retail="true" /\> is enabled in the
machine.config.
2. Remove all attribute references to ASP.NET tracing by deleting the trace and
trace enable attributes.
Per Page:
Remove any references to:

```text
Trace="true"
```

Per Application:

```text
<configuration>
  <system.web>
     <trace enabled="true">
  </system.web>
</configuration>
```

OR
Enter the following command in PowerShell to configure:

```text
Set-WebConfigurationProperty -pspath 'MACHINE/WEBROOT/APPHOST/<website name>'  -filter "system.web/trace" -name "enabled" -value "False"
```

## 3.6 Ensure 'httpcookie' mode is configured for session state (Automated)

Level: L2

SessionState can be set to UseCookies by using the IIS Manager GUI, using
AppCmd.exe commands in a command-line window, directly editing the configuration
files, or by writing WMI scripts. Perform the following to set the cookieless attribute of
the sessionState node to UseCookies in the IIS Manager GUI:
1. Open the IIS Manager GUI and navigate desired server, site, or application
2. In Features View, find and double-click the Session State icon
3. In the Cookie Settings section, choose Use Cookies from the Mode dropdown
4. In the Actions Pane, click Apply
To use AppCmd.exe to configure sessionState at the server level, the command
would look like this:

```text
%systemroot%\system32\inetsrv\appcmd set config /commit:WEBROOT /section:sessionState /cookieless:UseCookies /cookieName:ASP.NET_SessionID /timeout:20
```

When Appcmd.exe is used to configure the \<sessionstate\> element at the global
level in IIS, the /commit:WEBROOT switch must be included so that configuration
changes are made to the root web.config file instead of
ApplicationHost.config.
OR
Enter the following command in PowerShell to configure:

```text
Set-WebConfigurationProperty -pspath 'MACHINE/WEBROOT/APPHOST/<website name>'  -filter "system.web/sessionState" -name "mode" -value "StateServer"
```

## 3.7 Ensure 'cookies' are set with HttpOnly attribute (Automated)

Level: L1

1. Locate and open the application's web.config file
2. Add the \<httpCookies httpOnlyCookies="true" /\> tag within
\<system.web\>:

```text
<configuration>
  <system.web>
    <httpCookies httpOnlyCookies="true" />
  </system.web>
</configuration>
```

Setting the value of the httpOnlyCookies attribute of the httpCookies element to
true will add the HttpOnly flag to all the cookies set by the application. All modern
versions of browsers recognize HttpOnly attribute; older versions will either treat them
as normal cookies or simply ignore them altogether.

## 3.8 Ensure 'MachineKey validation method - .Net 3.5' is configured (Automated)

Level: L2

Machine key encryption can be set by using the UI, running appcmd.exe commands,
by editing configuration files directly, or by writing WMI scripts. To set the Machine Key
encryption at the global level using an appcmd.exe command:

```text
%systemroot%\system32\inetsrv\appcmd set config /commit:WEBROOT /section:machineKey /validation:SHA1
```

Note: When Appcmd.exe is used to configure the \<machineKey\> element at the
global level in IIS, the /commit:WEBROOT switch must be included so that configuration
changes are made to the root web.config file instead of
ApplicationHost.config.

## 3.9 Ensure 'MachineKey validation method - .Net 4.5' is configured (Automated)

Level: L1

Machine key encryption can be set by using the UI, running appcmd.exe commands,
by editing configuration files directly, or by writing WMI scripts. To set the Machine Key
encryption at the global level using an appcmd.exe command:

```text
%systemroot%\system32\inetsrv\appcmd set config /commit:WEBROOT /section:machineKey /validation:<validation method>
```

Note: When Appcmd.exe is used to configure the \<machineKey\> element at the
global level in IIS, the /commit:WEBROOT switch must be included so that configuration
changes are made to the root web.config file instead of
ApplicationHost.config.
OR
Enter the following command in PowerShell to configure:

```text
Set-WebConfigurationProperty -pspath 'MACHINE/WEBROOT'  -filter "system.web/machineKey" -name "validation" -value "<validation method>"
```

## 3.10 Ensure global .NET trust level is configured (Automated)

Level: L1

Trust level can be set by using the UI, running appcmd.exe commands, by editing
configuration files directly, or by writing WMI scripts. To set the .Net Trust Level to
Medium at the server level using an appcmd.exe command:

```text
%systemroot%\system32\inetsrv\appcmd set config /commit:WEBROOT /section:trust /level:Medium
```

When Appcmd.exe is used to configure the element at the global level in IIS, the
/commit:WEBROOT switch must be included so that configuration changes are made to
the root web.config file instead of ApplicationHost.config.
OR
Enter the following command in PowerShell to configure:

```text
Set-WebConfigurationProperty -pspath 'MACHINE/WEBROOT'  -filter "system.web/trust" -name "level" -value "Medium"
```

## 3.11 Ensure X-Powered-By Header is removed (Manual)

Level: L2

Enter the following command in AppCmd.exe to configure:

```text
%systemroot%\system32\inetsrv\appcmd.exe set config  -section:system.webServer/httpProtocol /-"customHeaders.[name='X-Powered-By']" /commit:apphost
```

OR
Enter the following command in PowerShell to configure:

```text
Remove-WebConfigurationProperty -pspath 'MACHINE/WEBROOT/APPHOST' -filter "system.webserver/httpProtocol/customHeaders" -name "." -AtElement @{name='X-Powered-By'}
```

## 3.12 Ensure Server Header is removed (Manual)

Level: L2

Enter the following command to use AppCmd.exe to configure:

```text
%systemroot%\system32\inetsrv\appcmd.exe set config -section:system.webServer/security/requestFiltering /removeServerHeader:"True" /commit:apphost
```

OR
Enter the following command in PowerShell to configure:

```text
Set-WebConfigurationProperty -pspath 'MACHINE/WEBROOT/APPHOST/' -filter "system.webServer/security/requestFiltering" -name "removeServerHeader" -value "True"
```

## 4.1 Ensure 'maxAllowedContentLength' is configured (Manual)

Level: L2

The MaxAllowedContentLength Request Filter may be set for a server, website, or
application using the IIS Manager GUI, using AppCmd.exe commands in a command-
line window, and/or directly editing the configuration files. To configure using the IIS
Manager GUI:
1. Open Internet Information Services (IIS) Manager
2. In the Connections pane, click on the server, site, application, or directory to be
configured
3. In the Home pane, double-click Request Filtering
4. Click Edit Feature Settings... in the Actions pane
5. Under the Request Limits section, key the maximum content length in bytes that
will allow applications to retain their intended functionality, such as 30000000
(approx. 28.6 MB)
Enter the following command in AppCmd.exe to configure:

```text
%systemroot%\system32\inetsrv\appcmd set config /section:requestfiltering /requestLimits.maxAllowedContentLength:30000000
```

OR
Enter the following command in PowerShell to configure:

```text
Set-WebConfigurationProperty -pspath 'MACHINE/WEBROOT/APPHOST'  -filter "system.webServer/security/requestFiltering/requestLimits" -name "maxAllowedContentLength" -value 30000000
```

## 4.2 Ensure 'maxURL request filter' is configured (Automated)

Level: L2

The MaxURL Request Filter may be set for a server, website, or application using the IIS
Manager GUI, using AppCmd.exe commands in a command-line window, and/or
directly editing the configuration files. To configure using the IIS Manager GUI:
1. Open Internet Information Services (IIS) Manager
2. In the Connections pane, click on the connection, site, application, or directory to
be configured
3. In the Home pane, double-click Request Filtering
4. Click Edit Feature Settings... in the Actions pane
5. Under the Request Limits section, key the maximum URL length in bytes that has
been tested with web applications
Enter the following command in AppCmd.exe to configure:

```text
%systemroot%\system32\inetsrv\appcmd set config /section:requestfiltering /requestLimits.maxURL:4096
```

OR
Enter the following command in PowerShell to configure:

```text
Set-WebConfigurationProperty -pspath 'MACHINE/WEBROOT/APPHOST'  -filter "system.webServer/security/requestFiltering/requestLimits" -name "maxUrl" -value 4096
```

## 4.3 Ensure 'MaxQueryString request filter' is configured (Automated)

Level: L2

The MaxQueryString Request Filter may be set for a server, website, or application
using the IIS Manager GUI, using AppCmd.exe commands in a command-line window,
and/or directly editing the configuration files. To configure using the IIS Manager GUI:
1. Open Internet Information Services (IIS) Manager
2. In the Connections pane, go to the connection, site, application, or directory to be
configured
3. In the Home pane, double-click Request Filtering
4. Click Edit Feature Settings... in the Actions pane
5. Under the Request Limits section, key in a safe upper bound in the Maximum
query string (Bytes) textbox
Enter the following command in AppCmd.exe to configure:

```text
%systemroot%\system32\inetsrv\appcmd set config /section:requestfiltering /requestLimits.maxQueryString:2048
```

OR
Enter the following command in PowerShell to configure:

```text
Set-WebConfigurationProperty -pspath 'MACHINE/WEBROOT/APPHOST' -filter "system.webServer/security/requestFiltering/requestLimits" -name "maxQueryString" -value 2048
```

## 4.4 Ensure non-ASCII characters in URLs are not allowed (Automated)

Level: L2

The AllowHighBitCharacters Request Filter may be set for a server, website, or
application using the IIS Manager GUI, using AppCmd.exe commands in a command-
line window, and/or directly editing the configuration files. To configure using the IIS
Manager GUI:
1. Open Internet Information Services (IIS) Manager
2. In the Connections pane, go to the connection, site, application, or directory to be
configured
3. In the Home pane, double-click Request Filtering
4. Click Edit Feature Settings... in the Actions pane
5. Under the General section, uncheck Allow high-bit characters
Note: Disallowing high-bit ASCII characters in the URL may negatively impact the
functionality of sites requiring international language support.
Enter the following command in AppCmd.exe to configure:

```text
%systemroot%\system32\inetsrv\appcmd set config /section:requestfiltering /allowHighBitCharacters:false
```

OR
Enter the following command in PowerShell to configure:

```text
Set-WebConfigurationProperty -pspath 'MACHINE/WEBROOT/APPHOST' -filter "system.webServer/security/requestFiltering" -name "allowHighBitCharacters" -value "False"
```

## 4.5 Ensure Double-Encoded requests will be rejected (Automated)

Level: L1

The allowDoubleEscaping Request Filter may be set for a server, website, or
application using the IIS Manager GUI, using AppCmd.exe commands in a command-
line window, and/or directly editing the configuration files. To configure using the IIS
Manager GUI:
1. Open Internet Information Services (IIS) Manager
2. In the Connections pane, select the site, application, or directory to be configured
3. In the Home pane, double-click Request Filtering
4. Click Edit Feature Settings... in the Actions pane
5. Under the General section, uncheck Allow double escaping
If a file name in a URL includes "+" then allowDoubleEscaping must be set to true
to allow functionality.
Enter the following command in AppCmd.exe to configure:

```text
%systemroot%\system32\inetsrv\appcmd set config /section:requestfiltering /allowDoubleEscaping:false
```

OR
Enter the following command in PowerShell to configure:

```text
Set-WebConfigurationProperty -pspath 'MACHINE/WEBROOT/APPHOST' -filter "system.webServer/security/requestFiltering" -name "allowDoubleEscaping" -value "True"
```

## 4.6 Ensure 'HTTP Trace Method' is disabled (Manual)

Level: L1

1. Open Internet Information Services (IIS) Manager
2. In the Connections pane, select the site, application, or directory to be configured
3. In the Home pane, double-click Request Filtering
4. In the Request Filtering pane, click the HTTP verbs tab, and then click Deny
Verb... in the Actions pane
5. In the Deny Verb dialog box, enter the TRACE, and then click OK
Enter the following command in AppCmd.exe to configure:

```text
%systemroot%\system32\inetsrv\appcmd set config /section:requestfiltering /+verbs.[verb='TRACE',allowed='false']
```

OR
Enter the following command in PowerShell to configure:

```text
Add-WebConfigurationProperty -pspath 'MACHINE/WEBROOT/APPHOST'  -filter "system.webServer/security/requestFiltering/verbs" -name "." -value @{verb='TRACE';allowed='False'}
```

## 4.7 Ensure Unlisted File Extensions are not allowed (Automated)

Level: L1

The allowUnlisted Request Filter may be set for a server, website, or application
using the IIS Manager GUI, using AppCmd.exe commands in a command-line window,
and/or directly editing the configuration files. To configure at the server level using the
IIS Manager GUI:
1. Open Internet Information Services (IIS) Manager
2. In the Connections pane, select the server
3. In the Home pane, double-click Request Filtering
4. Click Edit Feature Settings... in the Actions pane
5. Under the General section, uncheck Allow unlisted file name extensions
Enter the following command in AppCmd.exe to configure:

```text
%systemroot%\system32\inetsrv\appcmd set config /section:requestfiltering /fileExtensions.allowunlisted:false
```

OR
Enter the following command in PowerShell to configure:

```text
Set-WebConfigurationProperty -pspath 'MACHINE/WEBROOT/APPHOST'  -filter "system.webServer/security/requestFiltering/fileExtensions" -name "allowUnlisted" -value "False"
```

## 4.8 Ensure Handler is not granted Write and Script/Execute (Manual)

Level: L1

The accessPolicy attribute in the \<handlers\> section of either the
ApplicationHost.config (server-wide) or web.config (site or application) must
not have Write present when Script or Execute are present. To resolve this issue
for a Web server, the attribute in the \<handlers\> section of the
ApplicationHost.config file for the server must manually be edited. To edit the
ApplicationHost.config file by using Notepad, perform the following steps:
1. Open Notepad as Administrator
2. Open the ApplicationHost.config file
in %systemroot%\system32\inetsrv\config
3. Edit the \<handlers\> section accessPolicy attribute so that Write is not
present when Script or Execute are present
Enter the following command in AppCmd.exe to configure:

```text
%systemroot%\system32\inetsrv\appcmd set config /section:handlers /accessPolicy:Read,Script
```

OR
Enter the following command in PowerShell to configure:

```text
Set-WebConfigurationProperty -pspath 'MACHINE/WEBROOT/APPHOST'  -filter "system.webServer/handlers" -name "accessPolicy" -value "Read,Script"
```

Note: This configuration change cannot be made by using IIS Manager.

## 4.9 Ensure 'notListedIsapisAllowed' is set to false (Automated)

Level: L1

To use IIS Manager to set the notListedIsapisAllowed attribute to false:
1. Open IIS Manager as Administrator
2. In the Connections pane on the left, select server to be configured
3. In Features View, select ISAPI and CGI Restrictions; in the Actions pane, select
Open Feature
4. In the Actions pane, select Edit Feature Settings
5. In the Edit ISAPI and CGI Restrictions Settings dialog, clear the Allow
unspecified ISAPI modules check box, if checked
6. Click OK
Enter the following command in AppCmd.exe to configure:

```text
%systemroot%\system32\inetsrv\appcmd.exe set config  -section:system.webServer/security/isapiCgiRestriction /notListedIsapisAllowed:false
```

OR
Enter the following command in PowerShell to configure:

```text
Set-WebConfigurationProperty -pspath 'MACHINE/WEBROOT/APPHOST'  -filter "system.webServer/security/isapiCgiRestriction" -name "notListedIsapisAllowed" -value "False"
```

## 4.10 Ensure 'notListedCgisAllowed' is set to false (Automated)

Level: L1

To set the notListedCgisAllowed attribute to false using IIS Manager:
1. Open IIS Manager as Administrator
2. In the Connections pane on the left, select the server to configure
3. In Features View, select ISAPI and CGI Restrictions; in the Actions pane, select
Open Feature
4. In the Actions pane, select Edit Feature Settings
5. In the Edit ISAPI and CGI Restrictions Settings dialog, clear the Allow
unspecified CGI modules check box
6. Click OK
Enter the following command in AppCmd.exe to configure:

```text
%systemroot%\system32\inetsrv\appcmd.exe set config  -section:system.webServer/security/isapiCgiRestriction /notListedCgisAllowed:false
```

OR
Enter the following command in PowerShell to configure:

```text
Set-WebConfigurationProperty -pspath 'MACHINE/WEBROOT/APPHOST'  -filter "system.webServer/security/isapiCgiRestriction" -name "notListedCgisAllowed" -value "False"
```

## 4.11 Ensure 'Dynamic IP Address Restrictions' is enabled (Manual)

Level: L1

1. Open IIS Manager.
2. Open the IP Address and Domain Restrictions feature.
3. Click Edit Dynamic Restrictions Settings..
4. Check the Deny IP Address based on the number of concurrent requests and the
Deny IP Address based on the number of requests over a period of time boxes.
The values can be tweaked as needed for your specific environment.
OR
Enter the following command in PowerShell to configure:

```text
Set-WebConfigurationProperty -pspath 'MACHINE/WEBROOT/APPHOST'  -filter "system.webServer/security/dynamicIpSecurity/denyByConcurrentRequests" -name "enabled" -value "True"
Set-WebConfigurationProperty -pspath 'MACHINE/WEBROOT/APPHOST'  -filter "system.webServer/security/dynamicIpSecurity/denyByConcurrentRequests" -name "maxConcurrentRequests" -value <number of requests>
```

## 5.1 Ensure Default IIS web log location is moved (Automated)

Level: L1

Moving the default log location can be easily accomplished using the Logging feature in
the IIS Management UI, AppCmd.exe, or PowerShell.
Enter the following command in AppCmd.exe to configure:

```text
%systemroot%\system32\inetsrv\appcmd set config -section:sites -siteDefaults.logfile.directory:<new log location>
```

OR
Enter the following command in PowerShell to configure:

```text
Set-WebConfigurationProperty -pspath 'MACHINE/WEBROOT/APPHOST' -filter "system.applicationHost/sites/siteDefaults/logFile" -name "directory" -value <new log location>
```

Moving log file stores to a non-system drive or partition separate from where web
applications run and/or content is served is preferred. Additionally, folder-level NTFS
permissions should be set as restrictive as possible; Administrators and SYSTEM are
typically the only principals requiring access.
While standard IIS logs can be moved and edited using IIS Manager, additional
management tool add-ons are required in order to manage logs generated by other IIS
features, such as Request Filtering and IIS Advanced Logging. These add-ons can be
obtained using the Web Platform Installer or from Microsoft's site. The HTTPErr logging
location can be changed by adding a registry key.

## 5.2 Ensure Advanced IIS logging is enabled (Automated)

Level: L1

IIS Advanced Logging can be configured for servers, Web sites, and directories in IIS
Manager. To enable Advanced Logging using the UI:
1. Open Internet Information Services (IIS) Manager
2. Click the server in the Connections pane
3. Double-click the Logging icon on the Home page
4. Click Select Fields
The fields that will be logged need to be configured using the Add or Edit Fields button.
Note: There may be performance considerations depending on the extent of the
configuration.

## 5.3 Ensure 'ETW Logging' is enabled (Manual)

Level: L1

To configure ETW logging:
1. Open IIS Manager
2. Select the server or site to enable ETW
3. Select Logging.
4. Ensure Log file format is W3C.
5. Select Both log file and ETW event
6. Save your settings.

## 6.1 Ensure FTP requests are encrypted (Manual)

Level: L1

To configure FTP over SSL at the server level using AppCmd.exe or PowerShell:
Enter the following command in AppCmd.exe to configure:

```text
%systemroot%\system32\inetsrv\appcmd.exe set config  -section:system.applicationHost/sites /siteDefaults.ftpServer.security.ssl.controlChannelPolicy:"SslRequire" /siteDefaults.ftpServer.security.ssl.dataChannelPolicy:"SslRequire"
/commit:apphost
```

OR
Enter the following commands in PowerShell to configure:

```text
Set-WebConfigurationProperty -pspath 'MACHINE/WEBROOT/APPHOST' -filter "system.applicationHost/sites/siteDefaults/ftpServer/security/ssl" -name "controlChannelPolicy" -value "SslRequire"
Set-WebConfigurationProperty -pspath 'MACHINE/WEBROOT/APPHOST' -filter "system.applicationHost/sites/siteDefaults/ftpServer/security/ssl" -name "dataChannelPolicy" -value "SslRequire"
```

## 6.2 Ensure FTP Logon attempt restrictions is enabled (Manual)

Level: L1

To configure FTP Logon Attempt Restrictions at the server level using AppCmd.exe or
PowerShell:
Enter the following command in AppCmd.exe to configure:

```text
%systemroot%\system32\inetsrv\appcmd.exe set config  -section:system.ftpServer/security/authentication /denyByFailure.enabled:"True" /commit:apphost
```

OR
Enter the following command in PowerShell to configure:

```text
Set-WebConfigurationProperty -pspath 'MACHINE/WEBROOT/APPHOST'  -filter "system.ftpServer/security/authentication/denyByFailure" -name "enabled" -value "True"
```

## 7.1 Ensure HSTS Header is set (Manual)

Level: L2

Any value greater than 0 meets this recommendation. The examples below are specific
to 8 minutes but can be adjusted to meet your requirements.
To set the HTTP Header at the server level using an AppCmd.exe command, run the
following command from an elevated command prompt:

```text
%systemroot%\system32\inetsrv\appcmd.exe set config -section:system.webServer/httpProtocol /+"customHeaders.[name='Strict-Transport-Security',value='max-age=480; preload']"
```

To set the HTTP Header and include subdomains at the server level using an
AppCmd.exe command, run the following command from an elevated command
prompt:

```text
%systemroot%\system32\inetsrv\appcmd.exe set config -section:system.webServer/httpProtocol /+"customHeaders.[name='Strict-Transport-Security',value='max-age=480; includeSubDomains; preload']"
```

To set the HTTP Header at the Website level using an AppCmd.exe command, run the
following command from an elevated command prompt:

```text
%systemroot%\system32\inetsrv\appcmd.exe set config "<em>Website"</em> -section:system.webServer/httpProtocol /+"customHeaders.[name='Strict-Transport-Security',value='max-age=480; preload']"
```

To set the HTTP Header and include subdomains at the Website level using an
AppCmd.exe command, run the following command from an elevated command
prompt:

```text
%systemroot%\system32\inetsrv\appcmd.exe set config "<em>Website"</em> -section:system.webServer/httpProtocol /+"customHeaders.[name='Strict-Transport-Security',value='max-age=480; includeSubDomains; preload']"
```

## 7.2 Ensure SSLv2 is Disabled (Automated)

Level: L1

Perform the following to disable SSL 2.0:
1. Set the following Registry key to 0.

```text
HKLM\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\SSL 2.0\Server:Enabled HKLM\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\SSL 2.0\Client:Enabled
```

2. Set the following Registry key to 1.

```text
HKLM\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\SSL 2.0\Server:DisabledByDefault HKLM\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\SSL 2.0\Client:DisabledByDefault
```

To disable using PowerShell enter the following command:

```text
New-Item 'HKLM:\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\SSL 2.0\Server' -Force | Out-Null
New-Item 'HKLM:\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\SSL 2.0\Client' -Force | Out-Null
New-ItemProperty -path 'HKLM:\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\SSL 2.0\Server' -name 'Enabled' -value '0' -PropertyType 'DWord' -Force | Out-Null
New-ItemProperty -path 'HKLM:\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\SSL 2.0\Client' -name 'Enabled' -value '0' -PropertyType 'DWord' -Force | Out-Null
New-ItemProperty -path 'HKLM:\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\SSL 2.0\Server' -name 'DisabledByDefault' -value '1' -PropertyType 'DWord' -Force | Out-Null
New-ItemProperty -path 'HKLM:\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\SSL 2.0\Client' -name 'DisabledByDefault' -value '1' -PropertyType 'DWord' -Force | Out-Null
```

## 7.3 Ensure SSLv3 is Disabled (Automated)

Level: L1

Perform the following to disable SSL 3.0:
1. Set the following Registry key to 0.

```text
HKLM\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\SSL 3.0\Server:Enabled HKLM\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\SSL 3.0\Client:Enabled
```

2. Set the following Registry key to 1.

```text
HKLM\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\SSL 3.0\Server:DisabledByDefault HKLM\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\SSL 3.0\Client:DisabledByDefault
```

To disable using PowerShell enter the following command:

```text
New-Item 'HKLM:\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\SSL 3.0\Server' -Force | Out-Null
New-Item 'HKLM:\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\SSL 3.0\Client' -Force | Out-Null
New-ItemProperty -path 'HKLM:\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\SSL 3.0\Server' -name 'Enabled' -value '0' -PropertyType 'DWord' -Force | Out-Null
New-ItemProperty -path 'HKLM:\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\SSL 3.0\Client' -name 'Enabled' -value '0' -PropertyType 'DWord' -Force | Out-Null
New-ItemProperty -path 'HKLM:\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\SSL 3.0\Server' -name 'DisabledByDefault' -value '1' -PropertyType 'DWord' -Force | Out-Null
New-ItemProperty -path 'HKLM:\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\SSL 3.0\Client' -name 'DisabledByDefault' -value '1' -PropertyType 'DWord' -Force | Out-Null
```

## 7.4 Ensure TLS 1.0 is Disabled (Automated)

Level: L1

Perform the following to disable TLS 1.0:
1. Set the following Registry key to 0.

```text
HKLM\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\TLS 1.0\Server:Enabled HKLM\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\TLS 1.0\Client:Enabled
```

2. Set the following Registry key to 1.

```text
HKLM\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\TLS 1.0\Server:DisabledByDefault HKLM\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\TLS 1.0\Client:DisabledByDefault
```

To disable using PowerShell enter the following command:

```text
New-Item 'HKLM:\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\TLS 1.0\Server' -Force | Out-Null
New-Item 'HKLM:\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\TLS 1.0\Client' -Force | Out-Null
New-ItemProperty -path 'HKLM:\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\TLS 1.0\Server' -name 'Enabled' -value '0' -PropertyType 'DWord' -Force | Out-Null
New-ItemProperty -path 'HKLM:\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\TLS 1.0\Client' -name 'Enabled' -value '0' -PropertyType 'DWord' -Force | Out-Null
New-ItemProperty -path 'HKLM:\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\TLS 1.0\Server' -name 'DisabledByDefault' -value '1' -PropertyType 'DWord' -Force | Out-Null
New-ItemProperty -path 'HKLM:\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\TLS 1.0\Client' -name 'DisabledByDefault' -value '1' -PropertyType 'DWord' -Force | Out-Null
```

## 7.5 Ensure TLS 1.1 is Disabled (Automated)

Level: L1

Perform the following to disable TLS 1.1:
1. Set the following Registry key to 0.

```text
HKLM\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\TLS 1.1\Server:Enabled HKLM\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\TLS 1.1\Client:Enabled
```

2. Set the following Registry key to 1.

```text
HKLM\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\TLS 1.1\Server:DisabledByDefault HKLM\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\TLS 1.1\Client:DisabledByDefault
```

To disable using PowerShell enter the following command:

```text
New-Item 'HKLM:\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\TLS 1.1\Server' -Force | Out-Null
New-Item 'HKLM:\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\TLS 1.1\Client' -Force | Out-Null
New-ItemProperty -path 'HKLM:\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\TLS 1.1\Server' -name 'Enabled' -value '0' -PropertyType 'DWord' -Force | Out-Null
New-ItemProperty -path 'HKLM:\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\TLS 1.1\Client' -name 'Enabled' -value '0' -PropertyType 'DWord' -Force | Out-Null
New-ItemProperty -path 'HKLM:\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\TLS 1.1\Server' -name 'DisabledByDefault' -value '1' -PropertyType 'DWord' -Force | Out-Null
New-ItemProperty -path 'HKLM:\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\TLS 1.1\Client' -name 'DisabledByDefault' -value '1' -PropertyType 'DWord' -Force | Out-Null
```

## 7.6 Ensure TLS 1.2 is Enabled (Automated)

Level: L1

Perform the following to enable TLS 1.2:
1. Set the following Registry key to 1.

```text
HKLM\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\TLS 1.2\Server:Enabled
```

2. Set the following Registry key to 0.

```text
HKLM\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\TLS 1.2\Server:DisabledByDefault
```

To enable using PowerShell enter the following command:

```text
New-Item 'HKLM:\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\TLS 1.2\Server' -Force | Out-Null
New-ItemProperty -path 'HKLM:\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\TLS 1.2\Server' -name 'Enabled' -value '1' -PropertyType 'DWord' -Force | Out-Null
New-ItemProperty -path 'HKLM:\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\TLS 1.2\Server' -name 'DisabledByDefault' -value '0' -PropertyType 'DWord' -Force | Out-Null
```

## 7.7 Ensure NULL Cipher Suites is Disabled (Automated)

Level: L1

Perform the following to disable NULL cipher:
1. Set the following Registry key to 0.

```text
HKLM\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Ciphers\NULL:Enabled
```

To disable using PowerShell enter the following command:

```text
New-Item 'HKLM:\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Ciphers\NULL' -Force | Out-Null
New-ItemProperty -path 'HKLM:\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Ciphers\NULL' -name 'Enabled' -value '0' -PropertyType 'DWord' -Force | Out-Null
```

## 7.8 Ensure DES Cipher Suites is Disabled (Automated)

Level: L1

Perform the following to disable DES 56/56 cipher:
1. Set the following Registry key to 0.

```text
HKLM\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Ciphers\DES 56/56:Enabled
```

To disable using PowerShell enter the following command:

```text
(Get-Item 'HKLM:\').OpenSubKey('SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Ciphers', $true).CreateSubKey('DES 56/56')
New-ItemProperty -path 'HKLM:\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Ciphers\DES 56/56' -name 'Enabled' -value '0' -PropertyType 'DWord' -Force | Out-Null
```

## 7.9 Ensure RC4 Cipher Suites is Disabled (Automated)

Level: L1

Perform the following to disable RC4 40/128, RC4 56/128, RC4 64/128, RC4
128/128 ciphers:
1. Set the following Registry keys to 0.

```text
HKLM\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Ciphers\RC4 40/128:Enabled HKLM\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Ciphers\RC4 56/128:Enabled HKLM\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Ciphers\RC4 64/128:Enabled HKLM\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Ciphers\RC4 128/128:Enabled
```

To disable using PowerShell enter the following commands:

```text
(Get-Item 'HKLM:\').OpenSubKey('SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Ciphers', $true).CreateSubKey('RC4 40/128')
New-ItemProperty -path 'HKLM:\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Ciphers\RC4 40/128' -name 'Enabled' -value '0' -PropertyType 'DWord' -Force | Out-Null
(Get-Item 'HKLM:\').OpenSubKey('SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Ciphers', $true).CreateSubKey('RC4 56/128')
New-ItemProperty -path 'HKLM:\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Ciphers\RC4 56/128' -name 'Enabled' -value '0' -PropertyType 'DWord' -Force | Out-Null
(Get-Item 'HKLM:\').OpenSubKey('SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Ciphers', $true).CreateSubKey('RC4 64/128')
New-ItemProperty -path 'HKLM:\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Ciphers\RC4 64/128' -name 'Enabled' -value '0' -PropertyType 'DWord' -Force | Out-Null
(Get-Item 'HKLM:\').OpenSubKey('SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Ciphers', $true).CreateSubKey('RC4 128/128')
New-ItemProperty -path 'HKLM:\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Ciphers\RC4 128/128' -name 'Enabled' -value '0' -PropertyType 'DWord' -Force | Out-Null
```

## 7.10 Ensure AES 128/128 Cipher Suite is Disabled (Automated)

Level: L1

Perform the following to disable AES 128/128 cipher:
1. Set the following Registry key to 0.

```text
HKLM\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Ciphers\AES 128/128:Enabled
```

To disable using PowerShell enter the following command:

```text
(Get-Item 'HKLM:\').OpenSubKey('SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Ciphers', $true).CreateSubKey('AES 128/128')
New-ItemProperty -path 'HKLM:\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Ciphers\AES 128/128' -name 'Enabled' -value '0' -PropertyType 'DWord' -Force | Out-Null
```

## 7.11 Ensure AES 256/256 Cipher Suite is Enabled (Automated)

Level: L1

Perform the following to enable AES 256/256 cipher:
1. Set the following Registry key to 1.

```text
HKLM\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Ciphers\AES 256/256:Enabled
```

To enable using PowerShell enter the following command:

```text
(Get-Item 'HKLM:\').OpenSubKey('SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Ciphers', $true).CreateSubKey('AES 256/256')
New-ItemProperty -path 'HKLM:\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Ciphers\AES 256/256' -name 'Enabled' -value '1' -PropertyType 'DWord' -Force | Out-Null
```

## 7.12 Ensure TLS Cipher Suite ordering is Configured (Automated)

Level: L2

Perform the following to configure TLS cipher suite order:
1. Set the following Registry key to TLS_AES_256_GCM_SHA384,
TLS_AES_128_GCM_SHA256,TLS_ECDHE_ECDSA_WITH_AES_256_GCM_SHA3
84,TLS_ECDHE_ECDSA_WITH_AES_128_GCM_SHA256,TLS_ECDHE_RSA_WIT
H_AES_256_GCM_SHA384,TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256,T
LS_ECDHE_ECDSA_WITH_AES_256_CBC_SHA384,TLS_ECDHE_ECDSA_WITH_
AES_128_CBC_SHA256,TLS_ECDHE_RSA_WITH_AES_256_CBC_SHA384,TLS
_ECDHE_RSA_WITH_AES_128_CBC_SHA256.

```text
HKLM\SOFTWARE\Policies\Microsoft\Cryptography\Configuration\SSL\00010002:Functions
```

To configure TLS cipher suite order using PowerShell enter the following command:

```text
New-Item 'HKLM:\SOFTWARE\Policies\Microsoft\Cryptography\Configuration\SSL\00010002' -Force | Out-Null
New-ItemProperty -path 'HKLM:\SOFTWARE\Policies\Microsoft\Cryptography\Configuration\SSL\00010002' -name 'Functions' -value 'TLS_AES_256_GCM_SHA384,TLS_AES_128_GCM_SHA256,TLS_ECDHE_ECDSA_WITH_AES_256_GCM_SHA384,TLS_ECDHE_ECDSA_WITH_AES_128_GCM_SHA256,TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384,TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256,TLS_ECDHE_ECDSA_WITH_AES_256_CBC_SHA384,TLS_ECDHE_ECDSA_WITH_AES_128_CBC_SHA256,TLS_ECDHE_RSA_WITH_AES_256_CBC_SHA384,TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA256' -PropertyType 'MultiString' -Force | Out-Null
```
