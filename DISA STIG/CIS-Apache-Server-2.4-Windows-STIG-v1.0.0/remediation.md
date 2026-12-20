# Remediation steps - CIS Apache Server 2.4 Windows STIG Benchmark v1.0.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 AS24-W1-000010 The Apache web server must limit the number of allowed simultaneous session requests. (Manual)

Level: CAT II

With an editor, open the configuration file:
\conf\extra\httpd-default
Search for the following directive:
MaxKeepAliveRequests
Set the "MaxKeepAliveRequests" directive to a value of "100" or greater. Add the
"MaxKeepAliveRequests" directive if it does not exist.
It is recommended that the "MaxKeepAliveRequests" directive be explicitly set to
prevent unexpected results if the defaults change with updated software.

## 1.2 AS24-W1-000020 The Apache web server must perform server-side session management. (Manual)

Level: CAT II

Uncomment the "usertrack_module" module line and the "session_module" module in
the \<'INSTALL PATH'\>\conf\httpd.conf file.
Restart the Apache service.
Additional documentation can be found at:
https://httpd.apache.org/docs/2.4/mod/mod_usertrack.html
https://httpd.apache.org/docs/2.4/mod/mod_session.html
External - General

## 1.3 AS24-W1-000030 The Apache web server must use encryption strength in accordance with the categorization of data hosted by the Apache web server when remote connections are provided. (Manual)

Level: CAT II

Ensure the "ssl_module" is loaded in the httpd.conf file (not commented out).
Ensure the "SSLProtocol" is added and looks like the following in the \<'INSTALL
PATH'\>\conf\httpd.conf file:
SSLProtocol -ALL +TLSv1.2
Restart the Apache service.
External - General

## 1.4 AS24-W1-000065 System logging must be enabled. (Manual)

Level: CAT II

Edit the httpd.conf file and enter the name, path, and level for the CustomLog.

## 1.5 AS24-W1-000070 The Apache web server must generate, at a minimum, log records for system startup and shutdown, system access, and system authentication events. (Manual)

Level: CAT II

Uncomment the "log_config_module" module line in the \<'INSTALL
PATH'\>\conf\httpd.conf file.
Restart the Apache service.

## 1.6 AS24-W1-000090 The Apache web server must produce log records containing sufficient information to establish what type of events occurred. (Manual)

Level: CAT II

Configure the "LogFormat" in the "httpd.conf" file to look like the following:
LogFormat "%a %A %h %H %l %m %s %t %u %U "%{Referer}i" " combined
Restart the Apache service.
NOTE: Your log format may be using different variables based on your environment,
however, it should be verified to be producing the same end result of logged elements.
External - General

## 1.7 AS24-W1-000130 An Apache web server, behind a load balancer or proxy server, must produce log records containing the client IP information as the source and destination and not the load balancer or proxy IP information with each event. (Manual)

Level: CAT II

Access the proxy server through which inbound web traffic is passed and configure
settings to pass web traffic to the Apache web server transparently.
External - General

## 1.8 AS24-W1-000160 The Apache web server must use a logging mechanism that is configured to alert the (ISSO) and System Administrator (SA) in the event of a processing failure. (Manual)

Level: CAT II

Work with the SIEM administrator to configure an alert when no audit data is received
from Apache based on the defined schedule of connections.

## 1.9 AS24-W1-000180 The Apache web server log files must only be accessible by privileged users. (Manual)

Level: CAT II

To maintain the integrity of the data that is being captured in the log files, ensure that
only the members of the Auditors group, Administrators, and the user assigned to run
the web server software are granted permissions to read the log files.

## 1.10 AS24-W1-000200 The log information from the Apache web server must be protected from unauthorized deletion and modification. (Manual)

Level: CAT II

Obtain the log location by reviewing the \<'INSTALL PATH'\>\conf\httpd.conf file.
Click the "Browse" button and navigate to the directory where the log files are stored.
Right-click the log file name to review and click "Properties".
Click the "Security" tab.
Set the log file permissions for the appropriate group(s).
Click "OK".
Select "Apply" in the "Actions" pane.

## 1.11 AS24-W1-000210 The log data and records from the Apache web server must be backed up onto a different system or media. (Manual)

Level: CAT II

Document the web server backup procedures.

## 1.12 AS24-W1-000240 The Apache web server must not perform user management for hosted applications. (Manual)

Level: CAT II

Reconfigure any hosted applications on the Apache web server to perform user
management outside the web server.
Document how the hosted application user management is accomplished.

## 1.13 AS24-W1-000250 The Apache web server must only contain services and functions necessary for operation. (Manual)

Level: CAT II

Review all pre-installed content and remove content that is not required. In particular,
look for the unnecessary content that may be found in the document root directory, a
configuration directory such as conf/extra directory, or as a UNIX/Linux package
Remove the default index.html or welcome page if it is a separate package. If the
default welcome page is part of the main Apache httpd package as it is on Red Hat
Linux, comment out the configuration as shown below. Removing a file such as the
"welcome.conf" is not recommended as it may be replaced if the package is updated.
This configuration file enables the default "Welcome"
External - General
page if there is no default index page present for
the root URL. To disable the Welcome page, comment
out all the lines below.
##\<LocationMatch "^/+$"\>
Options -Indexes
ErrorDocument 403 /error/noindex.html
##\</LocationMatch\>
Remove the Apache User Manual content or comment out configurations referencing
the manual:
yum erase httpd-manual
Remove or comment out any Server Status handler configuration:
Allow server status reports generated by mod_status,
with the URL of http://servername/server-status
Change the ".example.com" to match your domain to enable.
External - General
##\<Location /server-status\>
SetHandler server-status
Order deny,allow
Deny from all
Allow from .example.com
##\</Location\>
Remove or comment out any Server Information handler configuration:
Allow remote server configuration reports, with the URL of
http://servername/server-info (requires that mod_info.c be
loaded).
Change the ".example.com" to match your domain to enable.
##\<Location /server-info\>
SetHandler server-info
Order deny,allow
External - General
Deny from all
Allow from .example.com
##\</Location\>
Remove or comment out any other handler configuration such as perl-status:
This will allow remote server configuration reports, with the
URL of
http://servername/perl-status
Change the ".example.com" to match your domain to enable.
##\<Location /perl-status\>
SetHandler perl-script
PerlResponseHandler Apache2::Status
Order deny,allow
Deny from all
External - General
Allow from .example.com
##\</Location\>
The default source build provides extra content available in the
/usr/local/apache2/conf/extra/ directory, but the configuration of most of the extra
content is commented out by default. In particular, the inclusion of
conf/extra/proxyhtml.conf is not commented out in "httpd.conf":
Server-pool management (MPM specific)
#Include conf/extra/httpd-mpm.conf
Multi-language error messages
#Include conf/extra/httpd-multilang-errordoc.conf
Fancy directory listings
#Include conf/extra/httpd-autoindex.conf
Language settings
#Include conf/extra/httpd-languages.conf
User home directories
#Include conf/extra/httpd-userdir.conf
Real-time info on requests and configuration
#Include conf/extra/httpd-info.conf
External - General
Virtual hosts
#Include conf/extra/httpd-vhosts.conf
Local access to the Apache HTTP Server Manual
#Include conf/extra/httpd-manual.conf
Distributed authoring and versioning (WebDAV)
#Include conf/extra/httpd-dav.conf
Various default settings
#Include conf/extra/httpd-default.conf
Configure mod_proxy_html to understand HTML4/XHTML1
For applications developed in-house, ensure that development artifacts (sample data
and scripts; unused libraries, components, debug code; or tools) are not included in the
deployed software or accessible in the production environment.

## 1.14 AS24-W1-000260 The Apache web server must not be a proxy server. (Manual)

Level: CAT II

Open the \<'INSTALL PATH'\>\conf\httpd.conf file with an editor and search for the
following directive:
ProxyRequests
Set the directive to a value of "off".
Restart the Apache service.

## 1.15 AS24-W1-000270 The Apache web server must provide install options to exclude the installation of documentation, sample code, example applications, and tutorials. (Manual)

Level: CAT I

Remove any unnecessary applications.

## 1.16 AS24-W1-000280 Apache web server application directories, libraries, and configuration files must only be accessible to privileged users. (Manual)

Level: CAT I

Ensure non-administrators are not allowed access to the directory tree, the shell, or
other operating system functions and utilities.

## 1.17 AS24-W1-000300 The Apache web server must have resource mappings set to disable the serving of certain file types. (Manual)

Level: CAT II

Disable MIME types for .exe, .dll, .com, .bat, and .csh programs.
If "Action" or "AddHandler" exist and they configure .exe, .dll, .com, .bat, or .csh, remove
those references.
Restart the Apache service.

## 1.18 AS24-W1-000310 The Apache web server must allow the mappings to unused and vulnerable scripts to be removed. (Manual)

Level: CAT II

Remove any scripts in cgi-bin directory if they are not needed for application operation.

## 1.19 AS24-W1-000330 The Apache web server must have Web Distributed Authoring (WebDAV) disabled. (Manual)

Level: CAT II

Edit the \<'INSTALL PATH'\>\conf\httpd.conf file and remove the following modules:
dav_module
dav_fs_module
dav_lock_module
Restart the Apache service.

## 1.20 AS24-W1-000360 The Apache web server must be configured to use a specified IP address and port. (Manual)

Level: CAT II

Edit the \<'INSTALL PATH'\>\conf\httpd.conf file and set the "Listen" directive to listen on
a specific IP address and port.
Restart the Apache service.

## 1.21 AS24-W1-000370 The Apache web server must encrypt passwords during transmission. (Manual)

Level: CAT II

Edit the \<'INSTALL PATH'\>\conf\httpd.conf file and set the value of "SSLVerifyClient" to
"require".
Restart the Apache service.

## 1.22 AS24-W1-000380 The Apache web server must perform RFC 5280-compliant certification path validation. (Manual)

Level: CAT II

Configure the web server's trust store to trust only DoD-approved PKIs (e.g., DoD PKI,
DoD ECA, and DoD-approved external partners).
Restart the Apache service.

## 1.23 AS24-W1-000430 Apache web server accounts accessing the directory tree, the shell, or other operating system functions and utilities must only be administrative accounts. (Manual)

Level: CAT II

Limit the functions, directories, and files that are accessible by each account and role to
administrative accounts and remove or modify non-privileged account access.

## 1.24 AS24-W1-000450 The Apache web server must separate the hosted applications from hosted Apache web server management functionality. (Manual)

Level: CAT II

Configure Apache to separate the hosted applications from web server management
functionality.

## 1.25 AS24-W1-000460 The Apache web server must invalidate session identifiers upon hosted application user logout or other session termination. (Manual)

Level: CAT II

Open the \<'INSTALL PATH'\>\conf\httpd.conf file.
Set the "SessionMaxAge" directive to a value of no more than "600".
Add the directive if it does not exist.
Restart the Apache service.

## 1.26 AS24-W1-000470 Cookies exchanged between the Apache web server and client, such as session cookies, must have security settings that disallow cookie access outside the originating Apache web server and hosted application. (Manual)

Level: CAT II

Add this line to "httpd.conf" file:
Header always edit Set-Cookie ^(.*)$ $1;HttpOnly;secure
Add the secure attribute to the JavaScript set cookie:
function setCookie() { document.cookie = "ALEPH_SESSION_ID = $SESS; path = /;
secure"; }
HttpOnly cannot be used since by definition this is a cookie set by JavaScript.
Restart the Apache service.

## 1.27 AS24-W1-000480 The Apache web server must accept only system-generated session identifiers. (Manual)

Level: CAT II

Edit the \<'INSTALL PATH'\>\conf\httpd.conf file and load the "mod_unique_id" module.
Restart the Apache service.

## 1.28 AS24-W1-000500 The Apache web server must generate unique session identifiers that cannot be reliably reproduced. (Manual)

Level: CAT II

Edit the \<'INSTALL PATH'\>\conf\httpd.conf file and load the "mod_unique_id" module.
Restart the Apache service.

## 1.29 AS24-W1-000530 The Apache web server must generate unique session identifiers with definable entropy. (Manual)

Level: CAT II

Edit the \<'INSTALLED PATH'\>\conf\httpd.conf file and load the "ssl_module" module.
Set the "SSLRandomSeed" directives to the following:
SSLRandomSeed startup builtin
SSLRandomSeed connect builtin
Restart the Apache service.

## 1.30 AS24-W1-000550 The Apache web server must be built to fail to a known safe state if system initialization fails, shutdown fails, or aborts fail. (Manual)

Level: CAT II

Prepare documentation for disaster recovery methods for the Apache 2.4 web server in
the event of the necessity for rollback.
Document and test the disaster recovery methods designed.

## 1.31 AS24-W1-000580 The Apache web server document directory must be in a separate partition from the Apache web servers system files. (Manual)

Level: CAT II

Configure the public web server to not have a trusted relationship with any system
resource that is also not accessible to the public. Web content is not to be shared via
Microsoft shares or NFS mounts.

## 1.32 AS24-W1-000590 The Apache web server must restrict the ability of users to launch denial-of-service (DoS) attacks against other information systems or networks. (Manual)

Level: CAT II

Review the \<'INSTALLED PATH'\>\conf\httpd.conf file.
Add or modify the "Timeout" directive in the Apache configuration to have a value of
"10" seconds or less.

```text
"Timeout 10"
```

Restart the Apache service.

## 1.33 AS24-W1-000620 Warning and error messages displayed to clients must be modified to minimize the identity of the Apache web server, patches, loaded modules, and directory paths. (Manual)

Level: CAT II

Edit the \<'INSTALL PATH'\>\conf\httpd.conf file and use the "ErrorDocument" directive to
enable custom error pages.
ErrorDocument 500 "Sorry, our script crashed. Oh dear"
ErrorDocument 500 /cgi-bin/crash-recover
ErrorDocument 500 http://error.example.com/server_error.html
ErrorDocument 404 /errors/not_found.html
ErrorDocument 401 /subscription/how_to_subscribe.html
The syntax of the ErrorDocument directive is:
ErrorDocument \<3-digit-code\>
Restart the Apache service.

## 1.34 AS24-W1-000630 Debugging and trace information used to diagnose the Apache web server must be disabled. (Manual)

Level: CAT II

Edit the \<'INSTALL PATH'\>\conf\httpd.conf file and add or set the value of
"TraceEnable" to "Off".
Restart the Apache service.

## 1.35 AS24-W1-000640 The Apache web server must set an absolute timeout for sessions. (Manual)

Level: CAT II

Open the \<'INSTALL PATH'\>\conf\httpd.conf file.
Set the "SessionMaxAge" directive to a value of "600" or less; add the directive if it does
not exist.
Restart the Apache service.

## 1.36 AS24-W1-000650 The Apache web server must set an inactive timeout for completing the TLS handshake (Manual)

Level: CAT II

Edit the \<'INSTALL PATH'\>\conf\httpd.conf file and load the "mod_reqtimeout" module.
Set the "RequestReadTimeout" directive to a value compatible with the organization's
operations.
Restart the Apache service.
External - General

## 1.37 AS24-W1-000670 The Apache web server must restrict inbound connections from nonsecure zones. (Manual)

Level: CAT II

Configure the "http.conf" file to include restrictions.
Example:
Restart the Apache service.

## 1.38 AS24-W1-000680 The Apache web server must be configured to immediately disconnect or disable remote access to the hosted applications. (Manual)

Level: CAT II

Prepare documented procedures for shutting down an Apache website in the event of
an attack.
The procedure should, at a minimum, provide the following step:
Stop the Apache service.
External - General

## 1.39 AS24-W1-000690 Non-privileged accounts on the hosting system must only access Apache web server security-relevant information and functions through a distinct administrative account. (Manual)

Level: CAT II

Restrict access to the web administration tool to only the System Administrator, Web
Manager, or the Web Manager designees.

## 1.40 AS24-W1-000700 An Apache web server that is part of a web server cluster must route all remote management through a centrally managed access control point. (Manual)

Level: CAT II

Edit the \<'INSTALL PATH'\>\conf\httpd.conf file and load the "mod_proxy" module.
Set the "ProxyPass" directive.
Restart the Apache service.

## 1.41 AS24-W1-000710 The Apache web server must use a logging mechanism that is configured to allocate log record storage capacity large enough to accommodate the logging requirements of the Apache web server. (Manual)

Level: CAT II

Work with the SIEM administrator to determine if the SIEM is configured to allocate log
record storage capacity large enough to accommodate the logging requirements of the
Apache web server.

## 1.42 AS24-W1-000720 The Apache web server must not impede the ability to write specified log record content to an audit log server. (Manual)

Level: CAT II

Work with the SIEM administrator to integrate with an organizations security
infrastructure.

## 1.43 AS24-W1-000730 The Apache web server must be configurable to integrate with an organizations security infrastructure. (Manual)

Level: CAT II

Work with the SIEM administrator to integrate with an organizations security
infrastructure.

## 1.44 AS24-W1-000740 The Apache web server must use a logging mechanism that is configured to provide a warning to the Information System Security Officer (ISSO) and System Administrator (SA) when allocated record storage volume reaches 75 percent of maximum log record storage capacity. (Manual)

Level: CAT II

Work with the SIEM administrator to configure an alert when no audit data is received
from Apache based on the defined schedule of connections.

## 1.45 AS24-W1-000760 The Apache web server must generate log records that can be mapped to Coordinated Universal Time (UTC) or Greenwich Mean Time (GMT) with a minimum granularity of one second. (Manual)

Level: CAT II

In a command line, navigate to "\<'INSTALLED PATH'\>\bin". Run "httpd -M" to view a list
of installed modules.
If "log_config_module" is not listed, enable this module.
In a command line, navigate to "\<'INSTALLED PATH'\>\bin". Determine the location of
the "httpd.conf" file by running the following command:
httpd -V
Review the "HTTPD_ROOT" path.
Navigate to the "HTTPD_ROOT"/conf directory.
Edit the "httpd.conf" file.
Determine if the "LogFormat" directive exists. If it does not exist, ensure the
"LogFormat" line contains the "%t" flag.

## 1.46 AS24-W1-000800 The Apache web server must only accept client certificates issued by DoD PKI or DoD-approved PKI Certification Authorities (CAs). (Manual)

Level: CAT II

Configure the web server's trust store to trust only DoD-approved PKIs (e.g., DoD PKI,
DoD ECA, and DoD-approved external partners).

## 1.47 AS24-W1-000820 The Apache web server must be protected from being stopped by a non-privileged user. (Manual)

Level: CAT II

Restrict access to the web administration tool to only the Web Manager and the Web
Manager's designees.
External - General

## 1.48 AS24-W1-000830 The Apache web server must be tuned to handle the operational requirements of the hosted application. (Manual)

Level: CAT II

Add or modify the "Timeout" directive in the Apache configuration to have a value of
"60" seconds or less.

```text
"Timeout 60"
```

Restart the Apache service.

## 1.49 AS24-W1-000860 The Apache web server cookies, such as session cookies, sent to the client using SSL/TLS must not be compressed. (Manual)

Level: CAT II

Perform the following to implement the recommended state:
Search the Apache configuration files for the "SSLCompression" directive. If the
directive is present, set it to "Off".
Restart the Apache service.

## 1.50 AS24-W1-000930 The Apache web server must install security-relevant software updates within the configured time period directed by an authoritative source (e.g., IAVM, CTOs, DTMs, and STIGs). (Manual)

Level: CAT II

Install the current version of the web server software and maintain appropriate service
packs and patches.

## 1.51 AS24-W1-000940 All accounts installed with the Apache web server software and tools must have passwords assigned and default passwords changed. (Manual)

Level: CAT I

Access "Apps" menu. Under "Administrative Tools", select "Computer Management".
In left pane, expand "Local Users and Groups" and click on "Users".
Change passwords for any local accounts that are present and are used by Apache
Web Server.
Develop an internal process for changing passwords on a regular basis.

## 1.52 AS24-W1-000950 The Apache web server must be configured in accordance with the security configuration settings based on DoD security configuration or implementation guidance, including STIGs, NSA configuration guides, CTOs, and DTMs. (Manual)

Level: CAT III

Ensure the website enforces the use of IANA well-known ports for "HTTP" and
"HTTPS".

## 1.53 AS24-W1-000960 The Apache web server software must be a vendor-supported version. (Manual)

Level: CAT I

Install the current version of the web server software and maintain appropriate service
packs and patches.

## 1.54 AS24-W1-000970 The Apache web server must alert the ISSO and SA (at a minimum) in the event of an audit processing failure. (Manual)

Level: CAT II

Work with the SIEM administrator to configure an alert when no audit data is received
from Apache based on the defined schedule of connections.
