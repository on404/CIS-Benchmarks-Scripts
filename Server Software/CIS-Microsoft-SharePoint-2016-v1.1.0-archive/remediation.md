# Remediation steps - CIS Microsoft SharePoint 2016 Benchmark v1.1.0 (archived)

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 Ensure access to SharePointEmailws.asmx is limited to only the server farm account (Not Scored)

Level: L1

Navigate to the directory %CommonProgramFiles%\Microsoft Shared\Web Server

```text
Extensions\16\ISAPI
```

1. Find the SharePointEmailws.asmx file used by the Microsoft SharePoint
Directory Management Service in the following
2. Right-click on the File and view the Properties.
3. On the Security tab verify that only the WSS_RESTRICTED_WPG has access to modify
the file.

## 1.2 Ensure that the SharePoint Central Administration Site is TLS- enabled (Not Scored)

Level: L1

An SSL certificate must be acquired before enabling TLS. For more information about SSL
certificates, see related topics in IIS Help.
The Central Administration site must also be first configured to use port 443 and HTTPS.
To configure this, execute the following Windows PowerShell command:

```text
Set-SPCentralAdministration -Port <port> -SecureSocketsLayer
```

NOTE: If the server certificate is for an FQDN update the AAM URL of the Central
Administration web site:

```text
Set-SPAlternateUrl -Identity https://servername:443 -Url https://fully.qualified.domain.name:443 -Zone Default
```

Navigate to Internet Information Services (IIS) Manager.
1. Locate the SharePoint Central Administration v4 from the Sites category and
verify that it is configured with an HTTPS binding.
2. Locate the SharePoint Central Administration v4 from the Sites category.
3. Double click on the Actions pane, in the Edit Site section.
4. Click the Bindings link.
5. In the Site Bindings dialog, select the HTTPS binding and click Edit.
6. In the Edit Site Binding dialog, ensure that the Port, Hostname and SSL
Certificate settings fields accordingly.

## 1.3 Ensure specific whitelisted IP addresses, IP address ranges, and/or domains are set (Not Scored)

Level: L1

Start Internet Information Services (IIS) Manager.
1. Locate the SharePoint Central Administration v4 in the Connections pane.
2. Double-click IP Address and Domain Restrictions in the list of features.
3. Click Add Allow Entry....
4. Add the single IP address or group of addresses for whitelisting.

## 1.4 Ensure that the underlying Internet Information Services (IIS) Authentication module is set to use Kerberos as its Authentication Provider (Not Scored)

Level: L1

Navigate to the Inetpub\Adminscripts folder using a Command Prompt window on the
server that is running IIS
1. Enter the command cd Drive:\inetpub\adminscripts in the command prompt
window.
Note In this command, Drive is the drive where Microsoft Windows is installed.
2. Enter the command cscript adsutil.vbs get
w3svc/##/root/NTAuthenticationProviders in the command prompt window.
Note In this command, ## is the virtual server ID number. The virtual server ID
number of the Default Web site in IIS is 1.
3. Enter the command cscript adsutil.vbs set

```text
w3svc/##/root/NTAuthenticationProviders Negotiate,NTLM
```

Note In this command, ## is the virtual server ID number.
4. Enter the following command in the command prompt window iisreset to reset
IIS.

## 2.1 Ensure 'Block File Types' is configured to match the enterprise blacklist (Scored)

Level: L1

Navigate to Central Administration.
1. Click Security, and then click Define blocked file type.
2. To change the web application, click the link next to Web Application: and then
click Change Web Application.
3. In the Select Web Application dialog, click an app.
4. On the Blocked File Types page to add a file to block, type a file extension (with
the period), one per line.
5. Add all file types listed in the enterprise blacklist.
6. Repeat check for each web application.

## 2.2 Ensure the SharePoint farm service account (database access account) is configured with the minimum privileges for the local server. (Scored)

Level: L1

1. On the server(s) where the SharePoint software is installed, navigate to Server
Manager \> Local Users and Groups.
2. Select the Member of tab and ensure this account is only a member of the
WSS_RESTRICTED_WPG, WSS_ADMIN_WPG, and WSS_WPG groups.
3. Select the other tabs in this area to ensure there are no other services or
permissions are configured for this account.

## 2.3 Ensure the SharePoint setup account is configured with the minimum privileges in Active Directory. (Not Scored)

Level: L1

1. Navigate to Active Directory Users and Computers \> Users.
2. Double click on the setup user account to view the account properties.
3. Select the Members of tab and remove and group that is not Domain Users.
4. Select the other tabs in this area to verify no other services or permissions are
configured for this account.

## 2.4 Ensure SharePoint provides the ability to prohibit the transfer of unsanctioned information in accordance with security policy. (Not Scored)

Level: L1

An IRM must be enabled in SharePoint. The Windows Rights Management Services (RMS)
(or a comparable IRM product) can either be located through Active Directory or specified.

## 2.5 Ensure the SharePoint setup account is configured with the minimum privileges on the SQL server. (Scored)

Level: L1

1. Launch SQL Server Management Console and navigate to Security \> Logins.
2. Select the SharePoint Setup User account.
3. Click on Server Roles and check only dbcreator and securityadmin.

## 2.6 Ensure the SharePoint farm service account (database access account) is configured with the minimum privileges on the SQL server. (Scored)

Level: L1

1. Launch the SQL Server Management Console and navigate to Security \> Logins.
2. Select the SharePoint farm service account.
3. Click on Server Roles and check ONLY dbcreator and securityadmin.

## 2.7 Ensure a separate organizational unit (OU) in Active Directory exists for SharePoint 2016 objects. (Scored)

Level: L1

1. Open Active Directory Users and Computers on a domain controller within the
Active Directory domain used for SharePoint.
2. Validate there is a separate OU created for use only with SharePoint 2016 objects, if
there is not a separate OU create one.
3. Modify the separate OU so that only the account used for the Microsoft SharePoint
Directory Management Servers has write access to that OU.

## 2.8 Ensure the SharePoint Central Administration site is not accessible from Extranet or Internet connections (Scored)

Level: L1

• On the system where your SharePoint platform is installed, open a command-line
window and type the following command:

```text
cd %CommonProgramFiles%\Microsoft Shared\Web Server Extensions\16\ISAPI
```

• Determine the current port number for the Central Administration Web site, by
typing the following command:

```text
stsadm -o getadminport
```

• Configure your firewall so that the SharePoint system and the identified port is not
exposed to external connections.

## 2.9 Ensure Dbcreator and Securityadmin roles are only used as needed (Not Scored)

Level: L1

Using SQL Server Management Studio access Object Explorer.
1. Expand the server in which you want to view a fixed server role.
2. Expand the Security folder.
3. Expand the Server Roles folder.
4. Right-click the dbcreator or securityadmin role and select Properties.
5. In the dbcreator or securityadmin dialog box, on the Members page click the list of
members.
6. Remove the members from the list.

## 2.10 Ensure that the SharePoint Online Web Part Gallery component is configured with limited access (Scored)

Level: L1

Login to Central Administration.
Navigate to Security \> Manage Web Part Security
For each web application in the web application section, perform the following:
• Select the correct web application in the web application section.
• Select the "Prevents users from accessing the Online Web Part Gallery, and helps to
improve security and performance" option in the Online Web Part Gallery section.

## 3.1 Ensure a secondary SharePoint site collection administrator has been defined on each site collection. (Scored)

Level: L1

1. Log on to SharePoint Central Administration as a member of the Farm
Administration Group.
2. In Central Administration, click Application Management.
3. On the Site Collection Administrators page, click the arrow next to the site
collection name, and then select Change Site Collection if the site collection you
want is not already selected.
4. Select the URL of the site collection, and then click OK. If the site collection is not
listed, click the arrow next to the web application name, click Change Web
Application, select the name of the web application that contains the site collection,
select the URL of the site collection, and then click OK.
5. In the secondary site collection administrator area, either type the name of the user
whom you want to add by using the format \<domain\>\\<username\> or select the user
by using the address book.
6. Click OK

## 3.2 Ensure SharePoint implements an information system isolation boundary that minimizes the number of non-security functions included within the boundary containing security functions. (Not Scored)

Level: L1

1. In the server hosting the farm's Central Administration website Open 'IIS Manager'.
2. Expand Sites tree view and right-click the web application named SharePoint
Central Administration.
3. Select Edit Bindings ....
4. Change the site is bound to an out-of-band (OOB) IP address.

## 3.3 Ensure SharePoint implements security functions as a layered structure minimizing interactions between layers of the design and avoiding any dependence by lower layers on the functionality or correctness of higher layers. (Not Scored)

Level: L1

Move Central Administration servers to an isolated section of the network.

## 3.4 Ensure SharePoint identifies data type, specification, and usage when transferring information between different security domains so policy restrictions may be applied. (Not Scored)

Level: L1

1. In Central Administration, click on Security.
2. On the Security page, in the Information policy list, click Configure information
rights management.
3. Ensure Do not use IRM on this server is not selected.

## 3.5 Ensure that SharePoint specific malware (i.e. anti-virus) protection software is integrated and configured (Scored)

Level: L1

1. Log on to the Central Administration website.
2. Navigate to Operations \> Security Configuration.
3. Select Anti-virus.
4. SharePoint specific malware (i.e. anti-virus) protection software must be integrated
and configured for each of the following:
o Scan documents on upload.
o Scan documents on download.
o Attempt to clean infected documents.

## 3.6 Ensure that SharePoint is configured with "Strict" browser file handling settings (Scored)

Level: L1

1. Navigate to Central Administration website.
2. Click Manage Web Applications.
3. For each Web Application in the Farm:
• Click on the Web Application to configure.
• Click on the drop-down box below General Settings.
• Click on General Settings in the drop down box.
• Under Browser File Handling, select Strict.

## 3.7 Ensure that SharePoint is set to reject or delay network traffic generated above configurable traffic volume thresholds. (Not Scored)

Level: L1

Access the Internet Information Service Manager on the appropriate SharePoint server.
1. For each site IIS site subject to user traffic, select the site.
2. Click Advanced Settings.
3. Expand Connection Limits.
4. Ensure the following settings possess a value:
• Connection Time-Out
• Maximum Bandwidth
• Maximum Concurrent Connections
5. Repeat steps for each site subject to user traffic.

## 3.8 Ensure that On-Premise SharePoint servers is configured without OneDrive redirection linkages. (Scored)

Level: L1

1. Navigate to the Central Administration Menu in SharePoint.
2. Click on Configure OneDrive and Site links.
3. Remove any URLs in the My Site URL field.

## 3.9 Ensure that SharePoint application servers are protected by a reverse proxy (Not Scored)

Level: L1

Implement a reverse proxy to process all HTTPS requests and route them to the SharePoint
servers.

## 3.10 Ensure SharePoint database servers are segregated from application server and placed in a secure zone. (Not Scored)

Level: L1

Review the SharePoint server architecture and move the SharePoint database server in a
secure network zone. Only open the specific ports required from the application server to
the database server.

## 3.11 Ensure that the SharePoint Central Administration interface is not hosted in the DMZ. (Scored)

Level: L1

For environments requiring an Internet-facing capability, remove the SharePoint Central
Administration application server upon which Central Administration is installed from the
DMZ.
On the existing farm remove the Central Administration website by:
1. Run the SharePoint configuration wizard.
2. Select Do not disconnect from the server farm.
3. Select Yes, I want to remove the website from this machine.
4. Select OK.

## 4.1 Ensure SharePoint displays an approved system use notification message or banner before granting access to the system. (Scored)

Level: L1

Configure all SharePoint web applications to display the authorized warning banner text at
session start. There are many ways to ensure that a warning banner text is shown to the
user when using the web application. The following is only one such method of doing so.
For each existing SharePoint site or web application:
1. Verify that a global.asax file exists in each SharePoint web application root
directory.
2. Create a back-up on the global.asax file in a safe location.
3. Create a banner page resource file within the web application directories, created to
display the authorized warning banner text and redirects the user back to the web
application afterwards.
4. Modify the web application global.asax file to add a Session_Start method that
redirects the user to the banner page resource created from step 3.
The created banner page resource should successfully display the banner upon the start of
a new session and redirect the user to the web application afterwards.

## 4.2 Ensure claims-based authentication is used for all web applications and zones of a SharePoint 2016 farm (Scored)

Level: L1

1. Navigate to Central Administration website.
2. Click on Manage web applications.
3. Click on the site you’re planning to verify Claims Based Authentication.
4. Under Web Applications tab click on the Authentication Providers icon.
5. Under the small window pop-up verify if the default value is set to Windows.
6. Create a PowerShell (.ps1) file and paste the following code into it:

```text
$setcba = Get-SPWebApplication "http://<YourSiteURL>" $setcba.UseClaimsAuthentication = 1;
$setcba.Update()
```

7. Save the Code as SetClaimsBasedAuthentication.ps1 on the SharePoint server.
8. Execute the PowerShell script from the SharePoint Management Shell using the
following command ./SetClaimsBasedAuthentication.ps1

## 4.3 Ensure Windows Authentication uses Kerberos and not the NT Lan Manager (NTLM) authentication protocol (Not Scored)

Level: L1

1. Launch Central Administration.
2. Click on Application Management then Manage web applications.
3. In Authentication Providers click each available zone.
4. Under Authentication Providers - Zone popup check Integrated Windows

```text
authentication
```

and select Negotiate (Kerberos).

## 4.4 Ensure Anonymous authentication is denied (Not Scored)

Level: L1

1. Navigate to Central Administration website.
2. Click on Manage web applications.
3. Click the web application name.
4. Click the Authentication Providers button in the Web Applications ribbon.
5. Click each Zone, and uncheck Enable anonymous access.
6. Repeat for each web application.

## 5.1 Ensure that auditable events and diagnostic tracking settings within the SharePoint system is consistent with the organization's security plans (Scored)

Level: L1

Navigate to Central Administration.
1. Click Monitoring.
2. Click Configure Diagnostic Logging.
Configure the event categories and trace levels to match those defined by the
organization's system security plan.

## 5.2 Ensure that remote sessions for accessing security functions and security-relevant information are audited (Not Scored)

Level: L1

To configure audit settings at the site collection level for each site collection level subject to
auditing per organizational requirements:
Navigate to Site Collection Administration:
1. Click on Settings.
2. Click on Site Settings.
3. Click Site collection audit settings.
4. Select the events that are required to be audited.
5. Click OK.

## 6.1 Ensure that the SQL Server component to SharePoint is set to listen on non-default ports, with the defaults (UDP 1434 and TCP 1433) disabled (Not Scored)

Level: L1

1. Verify that the User account that is performing this procedure is a member of
either the sysadmin or the serveradmin fixed server role.
2. Navigate to SQL Server Configuration Manager on the computer that is running
SQL Server.
3. Expand SQL Server Network Configuration in the navigation pane.
4. Click the corresponding entry for the instance that you are examining. The default
instance is listed as Protocols for MSSQLSERVER. Named instances will appear as
Protocols for named_instance.
5. Right-click TCP/IP in the main window in the Protocol Name column,
6. Click on Properties.
7. Click on the IP Addresses tab.
For every IP address that is assigned to the computer that is running SQL Server,
there is a corresponding entry on this tab. By default, SQL Server listens on all IP
addresses that are assigned to the computer.
To globally examine the port that the default instance is listening on, follow these
steps:
1. For each IP address except IPAll, examine all values for both TCP dynamic ports
and TCP Port and confirm UDP 1434 and TCP 1433 are blocked.
2. For IPAll, examine the value for TCP dynamic ports and confirm UDP 1434 and
TCP 1433 are blocked.

## 6.2 Ensure SharePoint is configured with HTTPS connections (Scored)

Level: L1

On the Service Applications page in Central Administration, select the service application,
and then click Publish.

## 6.3 Ensure that SharePoint user sessions are terminated upon user logoff and when the idle time limit is exceeded (Not Scored)

Level: L1

Review the SharePoint server configuration to ensure user sessions are terminated upon
user logoff, and when idle time limit is exceeded.
Navigate to Central Administration website.
Click Application Management.
Click Manage Web Applications.
Repeat the following steps for each web application:
• Select the Web Application.
• Click General Settings in the Web Application ribbon.
• In the Web Page Security Validation section, verify that Security Validation is:
is set to On and that the Security Validation Expires: setting is set to 15 minutes

## 7.1 Ensure that the MaxZoneParts setting for Web Part limits is set to 100. (Scored)

Level: L1

Navigate to the IIS Manager on the Web Front End (WFE) servers
1. Click on the Sites folder.
2. Highlight the site (web application).
3. On the right-hand navigation bar, Click on Explore.
4. Open the web.config file with Notepad.
5. Find the following phrase: \<WebPartLimits MaxZoneParts="50"
PropertySize="1048576"/\>.
6. Change the value for MaxZoneParts from 50 to 100.
7. Save the file.
8. Open a command prompt as Administrator and type in iisreset to restart IIS.
9. Repeat for the remaining Web Front End servers.

## 7.2 Ensure that the SafeControls list is set to the minimum set of controls needed for your sites (Scored)

Level: L1

1. Copy the \<YourWebPartName\>.dll assembly in the project's Bin directory to the Bin
directory in your Web application root directory. For example:
C:\inetpub\wwwroot\wss\VirtualDirectories\80\.
2. Locate the Web.config file in your application root directory and open it for editing.
3. Add the following safe-control entry for your custom assembly to the Web.config
file:

```text
<SafeControl Assembly="<YourWebPartName>, Version=1.0.0.0, Culture=neutral, PublicKeyToken=null" Namespace="<YourWebPartNamespace>" TypeName="*" Safe="True" AllowRemoteDesigner="True"/>
```

\<YourWebPartName\> is the name of the Web Part that is being deployed.
\<YourWebPartNamespace\> is the namespace that is associated with your Web Part.

## 7.3 Ensure compilation or scripting of database pages via the PageParserPaths elements is not allowed (Scored)

Level: L1

Do not allow compilation or scripting of database pages via the PageParserPaths elements
in Web.Config file

## 7.4 Ensure the SharePoint CallStack and AllowPageLevelTrace "SafeMode" parameters are set to false (Scored)

Level: L1

Locate the Web.configfile in your application root directory and edit it.
Edit the following SafeMode entry in the Web.config file:
1. Edit parameter CallStack="false".
2. Edit parameter AllowPageLevelTrace="false".
3. Close the Web.config file and save it.
