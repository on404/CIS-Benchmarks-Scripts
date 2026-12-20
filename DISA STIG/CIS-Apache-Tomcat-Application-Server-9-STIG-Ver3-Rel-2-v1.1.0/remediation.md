# Remediation steps - CIS Apache Tomcat Application Server 9 STIG - Ver3, Rel 2 Benchmark v1.1.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 TCAT-AS-000020 Secured connectors must be configured to use strong encryption ciphers. (Automated)

Level: CAT II

As a privileged user on the Tomcat server, edit the $CATALINA_BASE/conf/server.xml
and modify the \<Connector/\> element.
Add the SSLEnabledProtocols="TLSv1.2" setting to the connector or modify the existing
setting.
Set SSLEnabledProtocols="TLSv1.2". Save the server.xml file and restart Tomcat: sudo
systemctl restart tomcat sudo systemctl reload-daemon

## 1.2 TCAT-AS-000010 The number of allowed simultaneous sessions to the manager application must be limited. (Manual)

Level: CAT III

Determine the number of authorized admins requiring simultaneous access and
increase the number of allowed simultaneous sessions by a small percentage in order
to address potential lockout scenarios. Document that value in the System Security
Plan.
Review the maxActiveSessions setting in the $CATALINA_BASE/webapps/manager/
META-INF/context.xml configuration file.
Configure maxActiveSessions setting according to admin access requirements defined
in the SSP.
EXAMPLE: \<Manager … maxActiveSessions="10" /\>

## 1.3 TCAT-AS-000030 HTTP Strict Transport Security (HSTS) must be enabled. (Automated)

Level: CAT III

From the Tomcat server as a privileged user, edit the web.xml file:
sudo nano $CATALINA_BASE/conf/web.xml file.
Uncomment the existing httpHeaderSecurity filter section or create the filter section
using the following code:
NOTE: includeSubDomains param-value and url-pattern values may change and can
vary according to local deployment requirements. \<filter\> \<filter-
name\>httpHeaderSecurity\</filter-name\> \<filter-
class\>org.apache.catalina.filters.HttpHeaderSecurityFilter\</filter-class\> \<init-param\>
\<param-name\>hstsEnabled\</param-name\> \<param-value\>true\</param-value\> \</init-
param\> \<init-param\> \<param-name\>hstsMaxAgeSeconds\</param-name\> \<param-
value\>31536000\</param-value\> \</init-param\> \<init-param\> \<param-
name\>hstsIncludeSubDomains\</param-name\> \<param-value\>true\</param-value\>
\</init-param\> \<async-supported\>true\</async-supported\> \</filter\>
Create or uncomment the httpHeaderSecurity filter mapping: \<filter-mapping\> \<filter-
name\>httpHeaderSecurity\</filter-name\> \<url-pattern\>/*\</url-pattern\>
\<dispatcher\>REQUEST\</dispatcher\> \</filter-mapping\>

## 1.4 TCAT-AS-000040 TLS 1.2 must be used on secured HTTP connectors. (Automated)

Level: CAT II

As a privileged user on the Tomcat server, edit the $CATALINA_BASE/conf/server.xml
and modify the \<Connector/\> element.
Add the "SSLEnabledProtocols=" flag to the connector or modify the existing flag.
Set SSLEnabledProtocols="TLSv1.2". Save the server.xml file and restart Tomcat: sudo
systemctl restart tomcat sudo systemctl reload-daemon

## 1.5 TCAT-AS-000050 AccessLogValve must be configured for each application context. (Automated)

Level: CAT II

As a privileged user on the Tomcat server:
Edit the $CATALINA_BASE/conf/server.xml file.
Create a \<Valve\> element that is nested within the \<Context\> element containing an
AccessLogValve.
EXAMPLE:
\<Context ... \<Valve className="org.apache.catalina.valves.AccessLogValve"
directory="logs" prefix="application_name_log" suffix=".txt" pattern="%h %l %t %u "%r"
%s %b" /\> ... /\>
Restart the Tomcat server: sudo systemctl restart tomcat sudo systemctl daemon-
reload

## 1.6 TCAT-AS-000060 Default password for keystore must be changed. (Manual)

Level: CAT I

From the Tomcat server as a privileged user, run the following command:
sudo keytool -storepasswd
When prompted for the keystore password, select a strong password, minimum 10
characters, mixed case alpha-numeric.
Document the password and store in a secured location that is only accessible to
authorized personnel.

## 1.7 TCAT-AS-000080 Cookies must have http-only flag set. (Manual)

Level: CAT II

From the Tomcat server console as a privileged user:
edit the $CATALINA_BASE/conf/web.xml
If the cookie-config section does not exist it must be added. Add or modify the \<http-
only\> setting and set to true.
EXAMPLE: \<session-config\> \<session-timeout\>15\</session-timeout\> \<cookie-config\>
\<http-only\>true\</http-only\> \<secure\>true\</secure\> \</cookie-config\> \</session-config\>

## 1.8 TCAT-AS-000070 Cookies must have secure flag set. (Manual)

Level: CAT II

From the Tomcat server console as a privileged user:
edit the $CATALINA_BASE/conf/web.xml
If the cookie-config section does not exist it must be added. Add or modify the \<secure\>
setting and set to true.
EXAMPLE: \<session-config\> \<session-timeout\>15\</session-timeout\> \<cookie-config\>
\<http-only\>true\</http-only\> \<secure\>true\</secure\> \</cookie-config\> \</session-config\>

## 1.9 TCAT-AS-000090 DefaultServlet must be set to readonly for PUT and DELETE. (Manual)

Level: CAT II

From the Tomcat server console as a privileged user:
Edit the $CATALINA_BASE/conf/web.xml file.
If the "readonly" param-value does not exist, it must be created.
Ensure the "readonly" param-value for the "DefaultServlet" servlet class = "true".

## 1.10 TCAT-AS-000100 Connectors must be secured. (Automated)

Level: CAT II

From the Tomcat server as a privileged user, edit the server.xml file.
sudo nano $CATALINA_BASE/conf/server.xml.
Locate each \<Connector/\> element which is lacking a secure setting.
EXAMPLE Connector: \<Connector port="8080" protocol="HTTP/1.1"
connectionTimeout="20000" redirectPort="443" /\>
Set or add scheme="https" and secure="true" for each HTTP connector element.
EXAMPLE: \<Connector port="443"
protocol="org.apache.coyote.http11.Http11NioProtocol" SSLEnabled="true"
maxThreads="150" scheme="https" secure="true".../\>
Save the server.xml file and restart Tomcat: sudo systemctl restart tomcat sudo
systemctl reload-daemon

## 1.11 TCAT-AS-000110 The Java Security Manager must be enabled. (Manual)

Level: CAT II

Refer to the vulnerability discussion of this requirement for additional information. Install
the application in a test environment and determine the application access
requirements. Test and document the Java Security Manager policy and then transfer
the JSM policy to the $CATALINA_BASE/conf/catalina.properties file. If operating
multiple instances of Tomcat, use $CATALINA_BASE in place of $CATALINA_HOME
as per standard Tomcat practice.
As an admin user on the Tomcat server, modify the /etc/systemd/system/tomcat.service
file and set the "ExecStart" parameter to read:

```text
"ExecStart=/opt/tomcat/bin/startup.sh -security"
```

sudo systemctl restart tomcat sudo systemctl daemon-reload

## 1.12 TCAT-AS-000170 Tomcat servers behind a proxy or load balancer must log client IP. (Manual)

Level: CAT II

From the Tomcat server as a privileged user:
Edit the $CATALINA_BASE/conf/server.xml file.
Only execute this first step if the proxy server is using a routable IP address or an RFC
1918 Class B address space: Add or edit the RemoteIpValve and configure the
internalProxies setting to reflect the proxy addresses.
Modify the AccessLogValve and configure the requestAttributesEnabled setting =
"True".
EXAMPLE:
\<Valve className="org.apache.catalina.valves.RemoteIpValve"
internalProxies="172.16.0.10|172.16.0.11" /\>
\<Valve className="org.apache.catalina.valves.AccessLogValve" directory="logs"
prefix="access" suffix=".log" pattern="combined" renameOnRotate="true"
requestAttributesEnabled="true" /\>
Restart Tomcat: sudo systemctl restart tomcat sudo systemctl tomcat daemon-reload

## 1.13 TCAT-AS-000180 AccessLogValve must be configured per each virtual host. (Manual)

Level: CAT II

As a privileged user on the Tomcat server:
Edit the $CATALINA_BASE/conf/server.xml file.
Create a \<Valve\> element that is nested beneath the \<Host\> element containing an
AccessLogValve.
EXAMPLE: \<Host name="localhost" appBase="webapps" unpackWARs="true"
autoDeploy="false"\> ... \<Valve
className="org.apache.catalina.valves.AccessLogValve" directory="logs"
prefix="localhost_access_log" suffix=".txt" pattern="%h %l %t %u "%r" %s %b" /\> ...
\</Host\>
Restart the Tomcat server: sudo systemctl restart tomcat sudo systemctl daemon-
reload

## 1.14 TCAT-AS-000240 Date and time of events must be logged. (Manual)

Level: CAT II

As a privileged user on the Tomcat server:
Edit the $CATALINA_BASE/conf/server.xml file.
Modify the \<Valve\> element(s) nested within the \<Host\> element(s).
Change the AccessLogValve setting to include %t in the pattern= statement.
EXAMPLE: \<Host name="localhost" appBase="webapps" unpackWARs="true"
autoDeploy="false"\> ... \<Valve
className="org.apache.catalina.valves.AccessLogValve" directory="logs"
prefix="localhost_access_log" suffix=".txt" pattern="%h %l %t %u "%r" %s %b" /\> ...
\</Host\>
Restart the Tomcat server: sudo systemctl restart tomcat sudo systemctl daemon-
reload

## 1.15 TCAT-AS-000250 Remote hostname must be logged. (Manual)

Level: CAT II

As a privileged user on the Tomcat server:
Edit the $CATALINA_BASE/conf/server.xml file.
Modify the \<Valve\> element(s) nested within the \<Host\> element(s).
Change the AccessLogValve setting to include %h in the pattern= statement.
EXAMPLE: \<Host name="localhost" appBase="webapps" unpackWARs="true"
autoDeploy="false"\> ... \<Valve
className="org.apache.catalina.valves.AccessLogValve" directory="logs"
prefix="localhost_access_log" suffix=".txt" pattern="%h %l %t %u "%r" %s %b" /\> ...
\</Host\>
Restart the Tomcat server: sudo systemctl restart tomcat sudo systemctl daemon-
reload

## 1.16 TCAT-AS-000260 HTTP status code must be logged. (Manual)

Level: CAT III

As a privileged user on the Tomcat server:
Edit the $CATALINA_BASE/conf/server.xml file.
Modify the \<Valve\> element(s) nested within the \<Host\> element(s).
Change the AccessLogValve setting to include %s in the pattern= statement.
EXAMPLE: \<Host name="localhost" appBase="webapps" unpackWARs="true"
autoDeploy="false"\> ... \<Valve
className="org.apache.catalina.valves.AccessLogValve" directory="logs"
prefix="localhost_access_log" suffix=".txt" pattern="%h %l %t %u "%r" %s %b" /\> ...
\</Host\>
Restart the Tomcat server: sudo systemctl restart tomcat sudo systemctl daemon-
reload

## 1.17 TCAT-AS-000270 The first line of request must be logged. (Manual)

Level: CAT II

As a privileged user on the Tomcat server:
Edit the $CATALINA_BASE/conf/server.xml file.
Modify the \<Valve\> element(s) nested within the \<Host\> element(s).
Change the AccessLogValve setting to include "%r" in the pattern= statement.
EXAMPLE: \<Host name="localhost" appBase="webapps" unpackWARs="true"
autoDeploy="false"\> ... \<Valve
className="org.apache.catalina.valves.AccessLogValve" directory="logs"
prefix="localhost_access_log" suffix=".txt" pattern="%h %l %t %u "%r" %s %b" /\> ...
\</Host\>
Restart the Tomcat server: sudo systemctl restart tomcat sudo systemctl daemon-
reload

## 1.18 TCAT-AS-000360 $CATALINA_BASE/logs folder permissions must be set to 750. (Automated)

Level: CAT II

If operational/application requirements specify different file permissions, obtain ISSM
risk acceptance and set permissions according to risk acceptance.
Run the following command on the Tomcat server:
sudo find $CATALINA_BASE/logs -follow -maxdepth 0 -type d -print0 | sudo xargs
chmod 750 $CATALINA_BASE/logs

## 1.19 TCAT-AS-000361 Files in the $CATALINA_BASE/logs/ folder must have their permissions set to 640. (Automated)

Level: CAT II

If operational/application requirements specify different file permissions, obtain ISSM
risk acceptance and set permissions according to risk acceptance.
Run the following command on the Tomcat server:
sudo find $CATALINA_BASE/logs/* -follow -maxdepth 0 -type f -print0 | sudo xargs
chmod 640 $CATALINA_BASE/logs/*

## 1.20 TCAT-AS-000370 Files in the $CATALINA_BASE/conf/ folder must have their permissions set to 640. (Automated)

Level: CAT II

If operational/application requirements specify different file permissions, obtain ISSM
risk acceptance and set permissions according to risk acceptance.
Run the following command on the Tomcat server:
sudo find $CATALINA_BASE/conf/* -follow -maxdepth 0 -type f -print0 | sudo xargs
chmod 640 $CATALINA_BASE/conf/*

## 1.21 TCAT-AS-000371 $CATALINA_BASE/conf folder permissions must be set to 750. (Automated)

Level: CAT II

If operational/application requirements specify different file permissions, obtain ISSM
risk acceptance and set permissions according to risk acceptance.
Run the following command on the Tomcat server:
sudo find $CATALINA_BASE/conf -follow -maxdepth 0 -type d -print0 | sudo xargs
chmod 750 $CATALINA_BASE/conf

## 1.22 TCAT-AS-000380 Jar files in the $CATALINA_HOME/bin/ folder must have their permissions set to 640. (Manual)

Level: CAT II

Run the following command on the Tomcat server:
sudo find $CATALINA_HOME/bin/*jar -follow -maxdepth 0 -type f -print0 | sudo xargs
chmod 640 $CATALINA_HOME/bin/*jar

## 1.23 TCAT-AS-000390 $CATALINA_HOME/bin folder permissions must be set to 750. (Automated)

Level: CAT II

Run the following command on the Tomcat server:
sudo find $CATALINA_HOME/bin -follow -maxdepth 0 -type d -print0 | sudo xargs
chmod 750 $CATALINA_HOME/bin

## 1.24 TCAT-AS-000450 Tomcat user UMASK must be set to 0027. (Manual)

Level: CAT II

From the Tomcat server as a privileged user:
Use a file editor like nano or vi and edit the /etc/systemd/system/tomcat.service file.
Change the "UMask=" setting to 0027.
UMask =0027
Save the file and restart Tomcat: sudo systemctl restart tomcat sudo systemctl daemon-
reload

## 1.25 TCAT-AS-000470 Stack tracing must be disabled. (Automated)

Level: CAT II

From the Tomcat server as a privileged user, edit the xml files containing the "allow
Trace=true" statement.
Remove the "allow Trace=true" statement from the affected xml configuration files and
restart the Tomcat server: sudo systemctl restart tomcat sudo systemctl daemon-reload

## 1.26 TCAT-AS-000490 The shutdown port must be disabled. (Automated)

Level: CAT II

From the Tomcat server as a privileged user, edit the
$CATALINA_BASE/conf/server.xml file: set the Server port setting to -1 and restart the
Tomcat server.
\<Server port="-1" shutdown="SHUTDOWN"\>
sudo systemctl restart tomcat sudo systemctl daemon-reload

## 1.27 TCAT-AS-000500 Unapproved connectors must be disabled. (Manual)

Level: CAT II

Obtain ISSO approvals for the configured connectors and document in the SSP.
Alternatively, edit the $CATALINA_BASE/conf/server.xml file, remove any unapproved
connectors, and restart Tomcat: sudo systemctl restart tomcat sudo systemctl daemon-
reload

## 1.28 TCAT-AS-000510 DefaultServlet debug parameter must be disabled. (Manual)

Level: CAT III

From the Tomcat server as a privileged user:
Edit the $CATALINA_BASE/conf/web.xml file.
Examine the \<init-param\> elements within the \<Servletclass\> element, if the "debug"
\<param-value\>element is not "0"" change the "debug" \<param-value\> to read "0".
sudo systemctl restart tomcat sudo systemctl daemon-reload

## 1.29 TCAT-AS-000520 DefaultServlet directory listings parameter must be disabled. (Manual)

Level: CAT III

From the Tomcat server as a privileged user:
Edit the $CATALINA_BASE/conf/web.xml file.
Examine the \<init-param\> elements within the \<Servletclass\> element, if the "listings"
\<param-value\>element is "true" change the "listings" \<param-value\> to read "false".
sudo systemctl restart tomcat sudo systemctl daemon-reload

## 1.30 TCAT-AS-000530 The deployXML attribute must be set to false in hosted environments. (Manual)

Level: CAT II

Document authorization for application auto deployment in the System Security Plan
(SSP).
From the Tomcat server as a privileged user, edit the
$CATALINA_BASE/conf/server.xml file.
sudo nano $CATALINA_BASE/conf/server.xml
Locate each \<host\> element in the server xml file.
If the deployXML="true" ensure each host is authorized for application auto deployment
and document the authorization in the system security plan.
If authorization is not provided, set the deployXML="false".

## 1.31 TCAT-AS-000540 Autodeploy must be disabled. (Automated)

Level: CAT II

From the Tomcat server as a privileged user, edit the
$CATALINA_BASE/conf/server.xml file.
Examine each \<Host\> \</Host\> element, if the element contains autoDeploy="true",
modify the statement to read ", autoDeploy="false".
sudo systemctl restart tomcat sudo systemctl daemon-reload

## 1.32 TCAT-AS-000550 xpoweredBy attribute must be disabled. (Automated)

Level: CAT III

From the Tomcat server as a privileged user, edit the
$CATALINA_BASE/conf/server.xml file.
Examine each \<Connector\> \</Connector\> element, if the element contains
xpoweredBy="true", modify the statement to read ", xpoweredBy="false".
sudo systemctl restart tomcat sudo systemctl daemon-reload

## 1.33 TCAT-AS-000560 Example applications must be removed. (Manual)

Level: CAT III

From the Tomcat server OS type the following command:
sudo rm -rf $CATALINA_BASE/webapps/examples

## 1.34 TCAT-AS-000570 Tomcat default ROOT web application must be removed. (Manual)

Level: CAT III

WARNING: Removing the ROOT folder without replacing the content with valid web
based content will result in an error page being displayed to the browser when the
browser lands on the default page.
From the Tomcat server OS:
Either remove the files contained in $CATALINA_BASE/webapps/ROOT folder or
replace the content of the folder with a new application that serves as the new default
server application.

## 1.35 TCAT-AS-000580 Documentation must be removed. (Manual)

Level: CAT III

From the Tomcat server OS type the following command:
sudo rm -rf $CATALINA_BASE/webapps/docs

## 1.36 TCAT-AS-000590 Applications in privileged mode must be approved by the ISSO. (Manual)

Level: CAT II

On the Tomcat server as a privileged user, modify the relevant context.xml file and set
the privileged attribute to false (privileged=false). A restart should not be required if the
context element is not maintained in the server.xml file.
If privileged mode is required for a particular application, verify trust of application and
obtain documented approval from the ISSO. Document the applications that are
approved to run in privileged mode and retain approvals in the system security plan
(SSP) for CCRI reviews.

## 1.37 TCAT-AS-000600 Tomcat management applications must use LDAP realm authentication. (Automated)

Level: CAT II

Identify the server IP that is providing LDAP services and configure the Tomcat user
roles schema within LDAP. Refer to the manager and host-manager web.xml files for
application specific role information that can be used for setting up the roles for those
applications. The default location for these files is:
$CATALINA_BASE/webapps/\<AppName\>/WEB-INF/web.xml
From the Tomcat server console as a privileged user, edit the
$CATALINA_BASE/conf/server.xml file.
Locate the \<Realm\> element in the server.xml file, add a nested \<Realm\> element
using the JNDIRealm className and configure the associated LDAP settings as per
the LDAP server connection requirements.
EXAMPLE: This is for illustration purposes only. Modify the LDAP settings on a case-
by-case basis as per the individual LDAP server and schema.
\<Realm className="org.apache.catalina.realm.JNDIRealm"
connectionURL="ldaps://localhost:686"
userPattern="uid={0},ou=people,dc=myunit,dc=mil"
roleBase="ou=groups,dc=myunit,dc=mil" roleName="cn"
roleSearch="(uniqueMember={0})" /\>

## 1.38 TCAT-AS-000610 JMX authentication must be secured. (Manual)

Level: CAT II

If using JMX for management of the Tomcat server, start the Tomcat server by adding
the following command line flags to the systemd startup scripts in
/etc/systemd/system/tomcat.service.
Environment='CATALINA_OPTS -Dcom.sun.management.jmxremote -
Dcom.sun.management.jmxremote.authenticate=true -
Dcom.sun.management.jmxremote.ssl=true'
sudo systemctl start tomcat sudo systemctl daemon-reload

## 1.39 TCAT-AS-000630 TLS must be enabled on JMX. (Manual)

Level: CAT I

If using JMX for management of the Tomcat server, start the Tomcat server by adding
the following command line flags to the systemd startup scripts in
/etc/systemd/system/tomcat.service.
Environment='CATALINA_OPTS -Dcom.sun.management.jmxremote -
Dcom.sun.management.jmxremote.authenticate=true -
Dcom.sun.management.jmxremote.ssl=true'
sudo systemctl start tomcat sudo systemctl daemon-reload

## 1.40 TCAT-AS-000690 LDAP authentication must be secured. (Manual)

Level: CAT I

Identify the server IP that is providing LDAP services and configure the Tomcat user
roles schema within LDAP. Refer to the manager and host-manager web.xml files for
application specific role information that can be used for setting up the roles for those
applications. The default location for these files is:
$CATALINA_BASE/webapps/\<AppName\>/WEB-INF/web.xml
From the Tomcat server console as a privileged user, edit the
$CATALINA_BASE/conf/server.xml file.
Locate the \<Realm\> element in the server.xml file, add a nested \<Realm\> element
using the JNDIRealm className and configure the associated LDAP settings as per
the LDAP server connection requirements.
EXAMPLE: This is for illustration purposes only. The user must modify the LDAP
settings on a case by case basis as per your individual LDAP server and schema.
\<Realm className="org.apache.catalina.realm.JNDIRealm"
connectionURL="ldaps://localhost:686"
userPattern="uid={0},ou=people,dc=myunit,dc=mil"
roleBase="ou=groups,dc=myunit,dc=mil" roleName="cn"
roleSearch="(uniqueMember={0})" /\>

## 1.41 TCAT-AS-000700 DOD root CA certificates must be installed in Tomcat trust store. (Manual)

Level: CAT II

Obtain and install the DOD PKI CA certificate bundles by accessing the DOD PKI office
website at cyber.mil/pki-pke.
Import the DOD CA certificates.

## 1.42 TCAT-AS-000710 Keystore file must be protected. (Manual)

Level: CAT II

Run the following commands on the Tomcat server:
sudo chmod 640 [keystorefile] sudo chown root [keystorefile] sudo chgrp tomcat
[keystorefile]
Store the keystore file in a secured folder within the Tomcat folder path.

## 1.43 TCAT-AS-000750 Tomcat must use FIPS-validated ciphers on secured connectors. (Manual)

Level: CAT I

In addition to configuring Tomcat, the admin must also configure the underlying OS and
Java engine to use FIPS validated encryption modules. This fix instructs how to enable
FIPSMode within Tomcat, the OS and Java engine must be configured to use the FIPS
validated modules according to the chosen OS and Java engine.
From the Tomcat server as a privileged user:
sudo nano $CATALINA_BASE/conf/server.xml.
In the \<Listener/\> element, locate the AprLifecycleListener. Either add or modify the
FIPSMode setting and set it to FIPSMode="on".
EXAMPLE: \<Listener className="org.apache.catalina.core.AprLifecycleListener"
SSLEngine="on" FIPSMode="on" /\>
Restart the Tomcat server: sudo systemctl restart tomcat sudo systemctl daemon-
reload

## 1.44 TCAT-AS-000780 Access to JMX management interface must be restricted. (Manual)

Level: CAT II

Make an operational determination regarding the use of JMX. If JMX management is
decided upon, identify the management networks that are used for system
management. Update the system security plan and network documentation with the
information.
Edit the /etc/systemd/system/tomcat.service file.
Add or modify the existing CATALINA_OPTS -Dcom.sun.management.jmxremote.host
setting. Set the host parameter to an IP address that is only available on a management
network.
EXAMPLE: CATALINA_OPTS='-
Dcom.sun.management.jmxremote.host=192.168.0.150'
Restart Tomcat: sudo systemctl restart tomcat sudo systemctl daemon-reload
Verify jmxmanagement access is restricted to the management network IP address
range.

## 1.45 TCAT-AS-000800 Tomcat servers must mutually authenticate proxy or load balancer connections. (Manual)

Level: CAT II

From the Tomcat server as a privileged user, edit the
$CATALINA_BASE/conf/server.xml file.
Modify each \<Connector\> element where the IP address is behind a proxy or load
balancer.
Set clientAuth="true" then identify the applications that are associated with the
connector and edit the associated web.xml files. Assure the \<auth-method\> is set to
CLIENT-CERT.

## 1.46 TCAT-AS-000790 Access to Tomcat manager application must be restricted. (Automated)

Level: CAT II

Update system documentation (SSP) and identify the documented management
networks as well as the documented client networks.
As a privileged user, edit the $CATALINA_BASE/webapps/manager/META-
INF/context.xml file.
Configure the RemoteAddrValve or RemoteCIDRValve to restrict access to the
management application. This can be a restriction to the localhost or to specific
management networks or hosts on the management network. Choice of address or
CIDR block usage is based on operational requirements.
Order is allow from, deny from. See Tomcat Valve component documentation at the
Tomcat website for specific details and additional configuration options.
Test the access restrictions once configured to assure compliance.
EXAMPLES:
• RemoteAddrValve Localhost only IPV4 and IPV6
\<Valve className="org.apache.catalina.valves.RemoteAddrValve"
allow="127.\d+.\d+.\d+|::1|0:0:0:0:0:0:0:1"/\>
• Localhost and Management network CIDR block IPV4 and IPV6
\<Valve className="org.apache.catalina.valves.RemoteCIDRValve"
allow="127.0.0.1, ::1",192.168.1.0/24/\>

## 1.47 TCAT-AS-000820 Tomcat must be configured to limit data exposure between applications. (Manual)

Level: CAT III

From the Tomcat server as a privileged user:
edit the /etc/systemd/system/tomcat.service file and either add or edit the
org.apache.catalina.connector. RECYCLE_FACADES setting.
Set the org.apache.catalina.connector. RECYCLE_FACADES=true.
EXAMPLE: Environment='CATALINA_OPTS -Dorg.apache.catalina.connector.
RECYCLE_FACADES=true'
Restart the Tomcat server: sudo systemctl restart tomcat sudo systemctl daemon-
reload

## 1.48 TCAT-AS-000860 Clusters must operate on a trusted network. (Manual)

Level: CAT II

Update the System Security Plan (SSP) and document the network interface, their
related IP addresses, and which interfaces transport Tomcat cluster traffic. Also
document which interface is multi-cast enabled if using the McastService membership
class versus Static.
To obtain the information needed for the SSP: sudo grep -i -A3 "\<Membership
className" $CATALINA_BASE/conf.server.xml
Document the address="\<ipAddress\>" value.
Review the OS routing tables. Identify and document which interface is configured to
route the Tomcat class D IP multicast traffic.
sudo netstat -r
END of Documentation instructions.
From the Tomcat server as a privileged user, edit the
$CATALINA_BASE/conf/server.xml file.
sudo nano $CATALINA_BASE/conf/server.xml
Locate the \<Interceptor/\> element nested within the \<Channel/\> element.
Add the \<Interceptor className="org.apache.catalina.tribes.group.
interceptors.EncryptInterceptor"/\> to the server.xml and save the file.
Restart the Tomcat server: sudo systemctl restart tomcat
NOTE: The EncryptInterceptor adds encryption to the channel messages carrying
session data between nodes. This feature was added in Tomcat 9.0.13. If using the
TcpFailureDetector interceptor, the EncryptInterceptor must be inserted into the
interceptor chain BEFORE the TcpFailureDetector. When validating cluster members,
TcpFailureDetector writes channel data directly to the other members without using the
remainder of the interceptor chain, but on the receiving side, the message still goes
through the chain (in reverse). Because of this asymmetry, the EncryptInterceptor must
execute before the TcpFailureDetector on the sender and after it on the receiver;
otherwise, message corruption will occur.

## 1.49 TCAT-AS-000920 ErrorReportValve showServerInfo must be set to false. (Manual)

Level: CAT II

As a privileged user on the Tomcat server:
Edit the $CATALINA_BASE/conf/server.xml file.
Create or modify an ErrorReportValve \<Valve\> element nested beneath each \<Host\>
element.
EXAMPLE: \<Host name="localhost" appBase="webapps" unpackWARs="true"
autoDeploy="false"\> ... \<Valve
className="org.apache.catalina.valves.ErrorReportValve" showServerInfo="false" /\> ...
\</Host\>
Restart the Tomcat server: sudo systemctl restart tomcat sudo systemctl daemon-
reload

## 1.50 TCAT-AS-000930 Default error pages for manager application must be customized. (Manual)

Level: CAT III

From the Tomcat server as a privileged user:
sudo cd $CATALINA_BASE/webapps/manager/WEB-INF/jsp/
Use a file editor like nano or vi and edit the 401, 402, and 403 jsp files. Remove account
information and make the files reflect generic error information that assists users but
does not provide sample data to users.
Save the file and restart Tomcat: sudo systemctl restart tomcat sudo systemctl daemon-
reload

## 1.51 TCAT-AS-000940 ErrorReportValve showReport must be set to false. (Manual)

Level: CAT II

As a privileged user on the Tomcat server:
Edit the $CATALINA_BASE/conf/server.xml file.
Create or modify an ErrorReportValve \<Valve\> element nested beneath each \<Host\>
element.
EXAMPLE: \<Host name="localhost" appBase="webapps" unpackWARs="true"
autoDeploy="false"\> ... \<Valve
className="org.apache.catalina.valves.ErrorReportValve" showReport="false" /\>
\</Host\>
Restart the Tomcat server: sudo systemctl restart tomcat sudo systemctl daemon-
reload

## 1.52 TCAT-AS-000970 Idle timeout for the management application must be set to 10 minutes. (Manual)

Level: CAT II

From the Tomcat server as a privileged user:
To affect session timeout for all applications including the management application, edit
the $CATALINA_BASE/conf/web.xml file.
To affect session timeout for the management application only, edit the
$CATALINA_BASE/webapps/manager/META-INF/web.xml file.
Locate the session-timeout setting located within the session-config element.
Modify the session-timeout setting to be 10 minutes.
Save the file.
sudo systemctl restart tomcat sudo systemctl daemon-reload

## 1.53 TCAT-AS-001020 LockOutRealms must be used for management of Tomcat. (Automated)

Level: CAT II

From the Tomcat server console as a privileged user edit the
$CATALINA_BASE/conf/server.xml file.
sudo nano $CATALINA_BASE/conf/server.xml file
Locate or add the LockOutRealm element. Make sure the LockOutRealm element is
applied to the management application at a minimum (if the management application is
in use on the system). This is done by ensuring the LockOutRealm is nested under the
Engine, Host or directly within the management application Context container.
EXAMPLE:

```text
  <Realm className="org.apache.catalina.realm.LockOutRealm" failureCount="5" lockOutTime="600">
```

... \</Realm\>

## 1.54 TCAT-AS-001030 LockOutRealms failureCount attribute must be set to 5 failed logins for admin users. (Automated)

Level: CAT II

From the Tomcat server console as a privileged user edit the
$CATALINA_BASE/conf/server.xml file.
sudo nano $CATALINA_BASE/conf/server.xml file
Locate or add the LockOutRealm element. Set LockOutRealm failureCount="5"
EXAMPLE: \<Realm className="org.apache.catalina.realm.LockOutRealm"
failureCount="5" lockOutTime="600"\> ... \</Realm\>

## 1.55 TCAT-AS-001040 LockOutRealms lockOutTime attribute must be set to 600 seconds (10 minutes) for admin users. (Automated)

Level: CAT III

From the Tomcat server console as a privileged user, edit the
$CATALINA_BASE/conf/server.xml file.
sudo nano $CATALINA_BASE/conf/server.xml file
Locate or add the LockOutRealm element. Set lockOutTime="600"
EXAMPLE: \<Realm className="org.apache.catalina.realm.LockOutRealm"
failureCount="5" lockOutTime="600"\> ... \</Realm\>

## 1.56 TCAT-AS-001050 Tomcat user account must be set to nologin. (Manual)

Level: CAT II

From the Tomcat command line type the following command:
sudo usermod -s /usr/sbin/nologin tomcat

## 1.57 TCAT-AS-001060 Tomcat user account must be a non-privileged user. (Manual)

Level: CAT II

From the Tomcat server, create a tomcat user by adding a new non-privileged user OS
account with the following command:
sudo useradd tomcat
Edit the systemd tomcat.service file or create one if it does not exist. Use the new
"tomcat" user account by setting; USER=tomcat
Location of the file should be /etc/systemd/system/tomcat.service.
Enable the Tomcat service: sudo restorecon /etc/systemd/system/tomcat.service sudo
chmod 644 /etc/systemd/system/tomcat.service sudo systemctl enable tomcat.service
Start Tomcat: sudo systemctl start tomcat

## 1.58 TCAT-AS-001080 Application user name must be logged. (Manual)

Level: CAT III

As a privileged user on the Tomcat server:
Edit the $CATALINA_BASE/conf/server.xml file.
Modify the \<Valve\> element that is nested beneath the \<Host\> element. Change the
AccessLogValve setting to include %u in the pattern= statement.
EXAMPLE: \<Host name="localhost" appBase="webapps" unpackWARs="true"
autoDeploy="false"\> ... \<Valve
className="org.apache.catalina.valves.AccessLogValve" directory="logs"
prefix="localhost_access_log" suffix=".txt" pattern="%h %l %t %u "%r" %s %b" /\> ...
\</Host\>
Restart the Tomcat server: sudo systemctl restart tomcat sudo systemctl daemon-
reload

## 1.59 TCAT-AS-001200 $CATALINA_HOME folder must be owned by the root user, group tomcat. (Automated)

Level: CAT II

Run the following commands on the Tomcat server:
sudo find $CATALINA_HOME -maxdepth 0 ( ! -user root ) | sudo xargs chown root
sudo find $CATALINA_HOME -maxdepth 0 ( ! -group tomcat ) | sudo xargs chgrp
tomcat

## 1.60 TCAT-AS-001220 $CATALINA_BASE/conf/ folder must be owned by root, group tomcat. (Automated)

Level: CAT II

If operational/application requirements specify different group file permissions, obtain
ISSM risk acceptance and set permissions according to risk acceptance. Ownership
must not be changed.
Run the following commands on the Tomcat server:
sudo find $CATALINA_BASE/conf -maxdepth 0 ( ! -user root ) | sudo xargs chown root
sudo find $CATALINA_BASE/conf -maxdepth 0 ( ! -group tomcat ) | sudo xargs chgrp
tomcat

## 1.61 TCAT-AS-001260 $CATALINA_BASE/temp/ folder must be owned by tomcat user, group tomcat. (Manual)

Level: CAT III

If operational/application requirements specify different file permissions, obtain ISSM
risk acceptance and set permissions according to risk acceptance.
Run the following commands on the Tomcat server:
sudo find $CATALINA_BASE/temp -maxdepth 0 ( ! -user tomcat ) | sudo xargs chown
tomcat
sudo find $CATALINA_BASE/temp -maxdepth 0 ( ! -group tomcat ) | sudo xargs chgrp
tomcat

## 1.62 TCAT-AS-001250 $CATALINA_BASE/logs/ folder must be owned by tomcat user, group tomcat. (Manual)

Level: CAT II

If operational/application requirements specify different group file permissions, obtain
ISSM risk acceptance and set permissions according to risk acceptance.
Run the following commands on the Tomcat server:
sudo find $CATALINA_BASE/logs -maxdepth 0 ( ! -user tomcat ) | sudo xargs chown
tomcat
sudo find $CATALINA_BASE/logs -maxdepth 0 ( ! -group tomcat ) | sudo xargs chgrp
tomcat

## 1.63 TCAT-AS-001270 $CATALINA_BASE/temp folder permissions must be set to 750. (Automated)

Level: CAT III

If operational/application requirements specify different file permissions, obtain ISSM
risk acceptance and set permissions according to risk acceptance.
Run the following commands on the Tomcat server:
sudo find $CATALINA_BASE/temp -follow -maxdepth 0 -type d -print0 | sudo xargs
chmod 750 $CATALINA_BASE/temp

## 1.64 TCAT-AS-001280 $CATALINA_BASE/work/ folder must be owned by tomcat user, group tomcat. (Manual)

Level: CAT II

If operational/application requirements specify different group file permissions, obtain
ISSM risk acceptance and set permissions according to risk acceptance.
Run the following commands on the Tomcat server:
sudo find $CATALINA_BASE/work -maxdepth 0 ( ! -user tomcat ) | sudo xargs chown
tomcat
sudo find $CATALINA_BASE/work -maxdepth 0 ( ! -group tomcat ) | sudo xargs chgrp
tomcat

## 1.65 TCAT-AS-001320 Multifactor certificate-based tokens (CAC) must be used when accessing the management interface. (Automated)

Level: CAT II

From the Tomcat server as a privileged user, edit the
$CATALINA_BASE/webapps/manager/WEB-INF/web.xml file and modify the auth-
method for the manager application security constraint.
sudo nano $CATALINA_BASE/webapps/manager/WEB-INF/web.xml
Locate \<auth-method\> contained within the \<login-config\> section, modify \<auth-
method\> to specify CLIENT-CERT.
EXAMPLE: \<auth-method\>CLIENT-CERT\</auth-method\>
In addition, the connector used for accessing the manager application must be
configured to require client authentication by setting clientAuth="true" and the manager
application roles must be configured in the LDAP server.
Restart the Tomcat server: sudo systemctl restart tomcat

## 1.66 TCAT-AS-001430 Certificates in the trust store must be issued/signed by an approved CA. (Manual)

Level: CAT II

Obtain and install the DoD PKI CA certificate bundles by accessing the DoD PKI office
website at https://cyber.mil/pki-pke.
Download the certificate bundles and then use certificate management utilities such as
keytool or openssl to import the DoD CA certificates into the trust store.

## 1.67 TCAT-AS-001460 The application server, when categorized as a high availability system within RMF, must be in a high-availability (HA) cluster. (Manual)

Level: CAT II

From the Tomcat server as a privileged user, modify the
$CATALINA_BASE/conf/server.xml file.
Uncomment the "\<Cluster/\> object and configure the system into a cluster as per the
Tomcat clustering documentation provided at the Tomcat website.
https://tomcat.apache.org/tomcat-9.0-doc/config/cluster.html

## 1.68 TCAT-AS-001470 Tomcat server must be patched for security vulnerabilities. (Manual)

Level: CAT II

Follow operational procedures for upgrading Tomcat. Download latest version of
Tomcat and install in a test environment. Test applications that are running in
production and follow all operations best practices when upgrading the production
Tomcat application servers.
Update the Tomcat production instance accordingly and ensure corrected builds are
installed once tested and verified.

## 1.69 TCAT-AS-001560 AccessLogValve must be configured for Catalina engine. (Manual)

Level: CAT II

As a privileged user on the Tomcat server, edit the $CATALINA_BASE/conf/server.xml
file.
Create a \<Valve\> element that is nested beneath the \<Host\> element containing an
AccessLogValve.
EXAMPLE: \<Host name="localhost" appBase="webapps" unpackWARs="true"
autoDeploy="false"\> ... \<Valve
className="org.apache.catalina.valves.AccessLogValve" directory="logs"
prefix="localhost_access_log" suffix=".txt" pattern="%h %l %t %u "%r" %s %b" /\> ...
\</Host\>
Restart the Tomcat server: sudo systemctl restart tomcat sudo systemctl daemon-
reload

## 1.70 TCAT-AS-001590 Changes to $CATALINA_HOME/bin/ folder must be logged. (Manual)

Level: CAT II

From the Tomcat server as a privileged user, use the auditctl command.
sudo auditctl -w $CATALINA_HOME/bin -p wa -k tomcat
Validate the audit watch was created. sudo auditctl -l
The user should see: -w $CATALINA_HOME/ -p wa -k tomcat

## 1.71 TCAT-AS-001591 Changes to $CATALINA_BASE/conf/ folder must be logged. (Manual)

Level: CAT II

From the Tomcat server as a privileged user, use the auditctl command.
sudo auditctl -w $CATALINA_BASE/conf -p wa -k tomcat
Validate the audit watch was created. sudo auditctl -l
The user should see: -w $CATALINA_HOME/ -p wa -k tomcat

## 1.72 TCAT-AS-001592 Changes to $CATALINA_HOME/lib/ folder must be logged. (Manual)

Level: CAT II

From the Tomcat server as a privileged user, use the auditctl command.
sudo auditctl -w $CATALINA_HOME/lib -p wa -k tomcat
Validate the audit watch was created. sudo auditctl -l
The user should see: -w $CATALINA_HOME/ -p wa -k tomcat

## 1.73 TCAT-AS-001640 Application servers must use NIST-approved or NSA-approved key management technology and processes. (Manual)

Level: CAT III

Obtain and install the DoD PKI CA certificate bundles by accessing the DoD PKI office
website at cyber.mil/pki-pke.
Import the DoD CA certificates.

## 1.74 TCAT-AS-001660 STRICT_SERVLET_COMPLIANCE must be set to true. (Manual)

Level: CAT III

From the Tomcat server as a privileged user:
Edit the /etc/systemd/system/tomcat.service file and either add or edit the
org.apache.catalina.STRICT_SERVLET_COMPLIANCE setting.
Set the org.apache.catalina.STRICT_SERVLET_COMPLIANCE=true
EXAMPLE:
CATALINA_OPTS='-Dorg.apache.catalina.STRICT_SERVLET_COMPLIANCE=true'
Restart the Tomcat server: sudo systemctl restart tomcat sudo systemctl daemon-
reload

## 1.75 TCAT-AS-001670 RECYCLE_FACADES must be set to true. (Manual)

Level: CAT III

From the Tomcat server as a privileged user:
Edit the /etc/systemd/system/tomcat.service file and either add or edit the
org.apache.catalina.connector. RECYCLE_FACADES setting.
Set the org.apache.catalina.connector. RECYCLE_FACADES=true
EXAMPLE: Environment='CATALINA_OPTS -Dorg.apache.catalina.connector.
RECYCLE_FACADES=true'
Restart the Tomcat server: sudo systemctl restart tomcat sudo systemctl daemon-
reload

## 1.76 TCAT-AS-001680 ALLOW_BACKSLASH must be set to false. (Manual)

Level: CAT II

As a privileged user on the Tomcat server:
If the finding is in the catalina.properties file, edit the
$CATALINA_BASE/conf/catalina.properties file.
sudo nano $CATALINA_BASE/conf/catalina.properties
Change the org.apache.catalina.connector.ALLOW_BACKSLASH=true setting to
=false.
If the finding is in the /etc/systemd/services/tomcat/service file, edit the file using a text
editor.
sudo nano /etc/systemd/services/tomcat.service
Locate the "Environment='CATALINA_OPTS=' line and change the -
D.org.apache.catalina.connectorALLOW_BACKSLASH=true setting to =false.
Restart Tomcat by running the following commands: sudo systemctl restart tomcat sudo
systemctl daemon-reload

## 1.77 TCAT-AS-001690 ENFORCE_ENCODING_IN_GET_WRITER must be set to true. (Manual)

Level: CAT II

From the Tomcat server as a privileged user:
Edit the /etc/systemd/system/tomcat.service file, and either add or edit the
org.apache.catalina.connector.response.ENFORCE_ENCODING_IN_GET_WRITER
setting.
Set the
org.apache.catalina.connector.response.ENFORCE_ENCODING_IN_GET_WRITER=tr
ue
EXAMPLE: Environment='CATALINA_OPTS -
Dorg.apache.catalina.connector.response.ENFORCE_ENCODING_IN_GET_WRITER=
true'
Restart the Tomcat server: sudo systemctl restart tomcat sudo systemctl daemon-
reload

## 1.78 TCAT-AS-001700 Tomcat users in a management role must be approved by the ISSO. (Manual)

Level: CAT II

Document the users and the roles that have been defined for use with the Tomcat
server.
Ensure that all users and roles with access to Tomcat management features and
capabilities are approved by the ISSO.

## 1.79 TCAT-AS-001710 Hosted applications must be documented in the system security plan. (Manual)

Level: CAT III

Document the applications that have an ATO on the Tomcat server.
Retain the information in the SSP and present to the auditor in the event of a CCRI.

## 1.80 TCAT-AS-001720 Connectors must be approved by the ISSO. (Manual)

Level: CAT III

Document and obtain ISSO approval for the Connectors that are configured on the
Tomcat server.
Retain the information in the SSP and present to the auditor in the event of a CCRI.

## 1.81 TCAT-AS-001730 Connector address attribute must be set. (Manual)

Level: CAT III

Ensure the address attribute for each connector and the network interfaces are
specified in the SSP.
Edit the following file From the Tomcat server as a privileged user:
$CATALINA_BASE/conf/server.xml
Locate each Connector element then edit or add the "address=" field for each connector
and specify the appropriate network IP address. The following is an example using a
random IP address:
EXAMPLE: \<Connector port="8443" address="192.168.0.145" ... /\>
Restart the Tomcat server: sudo systemctl restart tomcat sudo systemctl daemon-
reload

## 1.82 TCAT-AS-001731 The application server must alert the system administrator (SA) and information system security offer (ISSO), at a minimum, in the event of a log processing failure. (Manual)

Level: CAT II

Procedures for meeting this requirement will vary according to the OS. For Ubuntu
Linux systems, instructions for notifying via email are provided. Other alert methods are
also acceptable but are not provided here.
Configure "auditd" service to notify the SA and ISSO in the event of an audit processing
failure.
Edit the following line in "/etc/audit/auditd.conf" to ensure that administrators are notified
via email for those situations:
action_mail_acct = root
Restart the auditd service so the changes take effect:
sudo systemctl restart auditd.service
