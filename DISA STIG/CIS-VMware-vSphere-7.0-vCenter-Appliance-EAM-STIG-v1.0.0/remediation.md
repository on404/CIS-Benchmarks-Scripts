# Remediation steps - CIS VMware vSphere 7.0 vCenter Appliance EAM STIG Benchmark v1.0.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 VCEM-70-000001 ESX Agent Manager must limit the amount of time that each Transmission Control Protocol (TCP) connection is kept alive. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-eam/web/conf/server.xml
Configure the \<Connector\> node with the value:
connectionTimeout="60000"
Restart the service with the following command:

```text
# vmon-cli --restart eam
```

## 1.2 VCEM-70-000002 ESX Agent Manager must limit the number of concurrent connections permitted. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-eam/web/conf/server.xml
Navigate to the \<Executor\> mode with the name of "tomcatThreadPool" and configure
with the value 'maxThreads="300"'.
Note: The \<Executor\> node should be configured as follows:
\<Executor maxThreads="300"
minSpareThreads="50"
name="tomcatThreadPool"
namePrefix="tomcat-http--"/\>
Restart the service with the following command:

```text
# vmon-cli --restart eam
```

## 1.3 VCEM-70-000003 ESX Agent Manager must limit the maximum size of a POST request. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-eam/web/conf/server.xml
Remove any configuration for "maxPostSize" from the \<Connector\> node.
Restart the service with the following command:

```text
# vmon-cli --restart eam
```

## 1.4 VCEM-70-000004 ESX Agent Manager must protect cookies from cross-site scripting (XSS). (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-eam/web/webapps/eam/WEB-INF/web.xml
Navigate to the node and configure it as follows:

```text
<session-config>
  <cookie-config>
     <http-only>true</http-only>
     <secure>true</secure>
  </cookie-config>
  <session-timeout>30</session-timeout>
```

Restart the service with the following command:
# vmon-cli --restart eam

## 1.5 VCEM-70-000005 ESX Agent Manager must record user access in a format that enables monitoring of remote access. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-eam/web/conf/server.xml
Inside the \<Host\> node, find the "AccessLogValve" \<Valve\> node and replace the
"pattern" element as follows:
pattern="%h %{X-Forwarded-For}i %l %u %t [%I] "%r" %s %b [Processing time %D
msec] "%{User-Agent}i""
Restart the service with the following command:

```text
# vmon-cli --restart eam
```

## 1.6 VCEM-70-000006 ESX Agent Manager must generate log records for system startup and shutdown. (Manual)

Level: CAT II

Navigate to and open:
/etc/vmware/vmware-vmon/svcCfgfiles/eam.json
Below the last line of the "PreStartCommandArg" block, add the following line:
"StreamRedirectFile" : "%VMWARE_LOG_DIR%/vmware/eam/jvm.log",
Restart the appliance for changes to take effect.

## 1.7 VCEM-70-000007 ESX Agent Manager log files must only be modifiable by privileged users. (Manual)

Level: CAT II

At the command prompt, run the following commands:

```text
# chmod o-w
# chown eam:users
```

Note: Substitute with the listed file.

## 1.8 VCEM-70-000008 ESX Agent Manager application files must be verified for their integrity. (Manual)

Level: CAT II

Reinstall the vCenter Server Appliance (VCSA) or roll back to a backup. Modifying the
EAM installation files manually is not supported by VMware.

## 1.9 VCEM-70-000009 ESX Agent Manager must only run one webapp. (Manual)

Level: CAT II

For each unexpected directory returned in the check, run the following command:

```text
# rm /usr/lib/vmware-eam/web/webapps/<NAME>
```

Restart the service with the following command:

```text
# vmon-cli --restart eam
```

## 1.10 VCEM-70-000010 ESX Agent Manager must not be configured with unsupported realms. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-eam/web/conf/server.xml
Remove the \<Realm\> node returned in the check.
Restart the service with the following command:

```text
# vmon-cli --restart eam
```

## 1.11 VCEM-70-000011 ESX Agent Manager must be configured to limit access to internal packages. (Manual)

Level: CAT II

Navigate to and open:
/etc/vmware-eam/catalina.properties
Ensure the "package.access" line is configured as follows:
package.access=\
sun.,\
org.apache.catalina.,\
org.apache.coyote.,\
org.apache.tomcat.,\
org.apache.jasper.
Restart the service with the following command:

```text
# vmon-cli --restart eam
```

## 1.12 VCEM-70-000012 ESX Agent Manager must have Multipurpose Internet Mail Extensions (MIMEs) that invoke operating system shell programs disabled. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-eam/web/webapps/eam/WEB-INF/web.xml
Remove all of the following nodes lines:
\<mime-type\>application/x-csh\</mime-type\>
\<mime-type\>application/x-shar\</mime-type\>
\<mime-type\>application/x-sh\</mime-type\>
\<mime-type\>application/x-ksh\</mime-type\>
Restart the service with the following command:

```text
# vmon-cli --restart eam
```

Note: Delete the entire mime-mapping node for the target mime-type.
Example:
\<mime-mapping\>
\<extension\>sh\</extension\>
\<mime-type\>application/x-sh\</mime-type\>
\</mime-mapping\>

## 1.13 VCEM-70-000013 ESX Agent Manager must have mappings set for Java servlet pages. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-eam/web/webapps/eam/WEB-INF/web.xml
Navigate to and locate the mapping for the JSP servlet. It is the node that contains
JspServlet.
Configure the node to look like the code snippet below:
\<servlet-mapping\>
\<servlet-name\>JspServlet\</servlet-name\>
\<url-pattern\>*.jsp\</url-pattern\>
\</servlet-mapping\>
Restart the service with the following command:

```text
# vmon-cli --restart eam
```

## 1.14 VCEM-70-000014 ESX Agent Manager must not have the Web Distributed Authoring (WebDAV) servlet installed. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-eam/web/webapps/eam/WEB-INF/web.xml
Find the webdav node and remove the entire parent block.
Find the webdav node and remove the entire parent block.
Restart the service with the following command:

```text
# vmon-cli --restart eam
```

## 1.15 VCEM-70-000015 ESX Agent Manager must be configured with memory leak protection. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-eam/web/conf/server.xml
Navigate to the \<Server\> node.
Add '\<Listener
className="org.apache.catalina.core.JreMemoryLeakPreventionListener"/\>' to the
\<Server\> node.
Restart the service with the following command:

```text
# vmon-cli --restart eam
```

## 1.16 VCEM-70-000016 ESX Agent Manager must not have any symbolic links in the web content directory tree. (Manual)

Level: CAT II

At the command prompt, run the following command:
Note: Replace \<file_name\> for the name of any files that were returned.
unlink \<file_name\>
Repeat the command for each file that was returned.

## 1.17 VCEM-70-000017 ESX Agent Manager directory tree must have permissions in an out-of-the-box state. (Manual)

Level: CAT II

At the command prompt, run the following command:

```text
# chown root:root <file_name>
```

Repeat the command for each file that was returned.
Note: Replace \<file_name\> for the name of the file that was returned.

## 1.18 VCEM-70-000018 ESX Agent Manager must fail to a known safe state if system initialization fails, shutdown fails, or aborts fail. (Manual)

Level: CAT II

Navigate to and open:
/etc/vmware-eam/catalina.properties
Add or change the following line:
org.apache.catalina.startup.EXIT_ON_INIT_FAILURE=true
Restart the service with the following command:

```text
# vmon-cli --restart eam
```

## 1.19 VCEM-70-000019 ESX Agent Manager must limit the number of allowed connections. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-eam/web/conf/server.xml
Configure the \<Connector\> node with the value:
acceptCount="300"
Restart the service with the following command:

```text
# vmon-cli --restart eam
```

## 1.20 VCEM-70-000020 ESX Agent Manager must set URIEncoding to UTF-8. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-eam/web/conf/server.xml
Configure the \<Connector\> node with the value:
URIEncoding="UTF-8"
Restart the service with the following command:

```text
# vmon-cli --restart eam
```

## 1.21 VCEM-70-000021 ESX Agent Manager must use the "setCharacterEncodingFilter" filter. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-eam/web/webapps/eam/WEB-INF/web.xml
Configure the node with the child nodes listed below:
\<filter-mapping\>
\<filter-name\>setCharacterEncodingFilter\</filter-name\>
\<url-pattern\>/*\</url-pattern\>
\</filter-mapping\>
\<filter\>
\<filter-name\>setCharacterEncodingFilter\</filter-name\>
\<filter-
class\>org.apache.catalina.filters.SetCharacterEncodingFilter\</f
ilter-class\>
\<init-param\>
\<param-name\>encoding\</param-name\>
\<param-value\>UTF-8\</param-value\>
\</init-param\>
\<init-param\>
\<param-name\>ignore\</param-name\>
\<param-value\>true\</param-value\>
\</init-param\>
\<async-supported\>true\</async-supported\>
\</filter\>
Restart the service with the following command:

```text
# vmon-cli --restart eam
```

## 1.22 VCEM-70-000022 ESX Agent Manager must set the welcome-file node to a default web page. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-eam/web/webapps/eam/WEB-INF/web.xml
Add the following section under the node:
\<welcome-file-list\>
\<welcome-file\>index.jsp\</welcome-file\>
\</welcome-file-list\>
Restart the service with the following command:

```text
# vmon-cli --restart eam
```

## 1.23 VCEM-70-000023 ESX Agent Manager must not show directory listings. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-eam/web/webapps/eam/WEB-INF/web.xml
Find and remove the entire block returned in the check.
Example:
\<init-param\>
\<param-name\>listings\</param-name\>
\<param-value\>true\</param-value\>
\</init-param\>
Restart the service with the following command:

```text
# vmon-cli --restart eam
```

## 1.24 VCEM-70-000024 ESX Agent Manager must be configured to show error pages with minimal information. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-eam/web/webapps/eam/WEB-INF/web.xml
Add the following section under the node:
\<error-page\>
\<exception-type\>java.lang.Throwable\</exception-type\>
\<location\>/error.jsp\</location\>
\</error-page\>
Restart the service with the following command:

```text
# vmon-cli --restart eam
```

## 1.25 VCEM-70-000025 ESX Agent Manager must be configured to not show error reports. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-eam/web/conf/server.xml
Locate the following Host block:
\<Host ...\>
...
\</Host\>
Inside this block, add the following on a new line:
\<Valve className="org.apache.catalina.valves.ErrorReportValve"
showServerInfo="false" showReport="false"/\>
Restart the service with the following command:

```text
# vmon-cli --restart eam
```

## 1.26 VCEM-70-000026 ESX Agent Manager must hide the server version. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-eam/web/conf/server.xml
Configure the \<Connector\> node with the value:
server="Anonymous"
Restart the service with the following command:

```text
# vmon-cli --restart eam
```

## 1.27 VCEM-70-000027 ESX Agent Manager must not enable support for TRACE requests. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-eam/web/conf/server.xml
Locate and navigate to 'allowTrace="true"'.
Remove the 'allowTrace="true"' setting.
Restart the service with the following command:

```text
# vmon-cli --restart eam
```

## 1.28 VCEM-70-000028 ESX Agent Manager must have the debug option disabled. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-eam/web/webapps/eam/WEB-INF/web.xml
Navigate to all nodes that are not set to "0".
Set the to "0" in all debug nodes.
Note: The debug setting should look like the following:
\<init-param\>
\<param-name\>debug\</param-name\>
\<param-value\>0\</param-value\>
\</init-param\>
Restart the service with the following command:

```text
# vmon-cli --restart eam
```

## 1.29 VCEM-70-000029 Rsyslog must be configured to monitor and ship ESX Agent Manager log files. (Manual)

Level: CAT II

Navigate to and open:
/etc/vmware-syslog/vmware-services-eam.conf
Create the file if it does not exist.
Set the contents of the file as follows:
#eam.log
input(type="imfile"
File="/var/log/vmware/eam/eam.log"
Tag="eam-main"
Severity="info"
Facility="local0")
#eam web access logs
input(type="imfile"
File="/var/log/vmware/eam/web/localhost_access.log"
Tag="eam-access"
Severity="info"
Facility="local0")
#eam jvm logs
input(type="imfile"
File="/var/log/vmware/eam/jvm.log.stdout"
Tag="eam-stdout"
Severity="info"
Facility="local0")
input(type="imfile"
File="/var/log/vmware/eam/jvm.log.stderr"
Tag="eam-stderr"
Severity="info"
Facility="local0")
#eam catalina logs
input(type="imfile"
File="/var/log/vmware/eam/web/catalina.log"
Tag="eam-catalina"
Severity="info"
Facility="local0")
#eam catalina localhost logs
input(type="imfile"
File="/var/log/vmware/eam/web/localhost.log"
Tag="eam-catalina"
Severity="info"
Facility="local0")
#eam firstboot logs
input(type="imfile"
File="/var/log/vmware/firstboot/eam_firstboot.py*.log"
Tag="eam-firstboot"
Severity="info"
Facility="local0")

## 1.30 VCEM-70-000030 ESX Agent Manager must set the secure flag for cookies. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-eam/web/webapps/eam/WEB-INF/web.xml
Navigate to the /\<web-apps\>/\<session-config\>/\<cookie-config\> node and
configure it as follows:

```text
<cookie-config>
  <http-only>true</http-only>
  <secure>true</secure>
</cookie-config>
```

Restart the service with the following command:
# vmon-cli --restart eam

## 1.31 VCEM-70-000031 ESX Agent Manager must be configured with the appropriate ports. (Manual)

Level: CAT II

Navigate to and open:
/etc/vmware-eam/catalina.properties
Navigate to the port's specification section.
Set the ESX Agent Manager port specifications according to the following:
bio.http.port=15005
Restart the service with the following command:

```text
# vmon-cli --restart eam
```

## 1.32 VCEM-70-000032 ESX Agent Manager must disable the shutdown port. (Manual)

Level: CAT II

Navigate to and open:
/etc/vmware-eam/catalina.properties
Add or modify the setting "base.shutdown.port=-1" in the "catalina.properties" file.
Restart the service with the following command:

```text
# vmon-cli --restart eam
```

## 1.33 VCEM-70-000033 ESX Agent Manager default servlet must be set to "readonly". (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-eam/web/webapps/eam/WEB-INF/web.xml
Navigate to the ///default/ node and remove the following node:
\<init-param\>
\<param-name\>readonly\</param-name\>
\<param-value\>false\</param-value\>
\</init-param\>
Restart the service with the following command:

```text
# vmon-cli --restart eam
```
