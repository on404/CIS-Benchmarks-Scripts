# Remediation steps - CIS VMware vSphere 7.0 vCenter Appliance UI STIG Benchmark v1.0.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 VCUI-70-000001 vSphere UI must limit the amount of time that each Transmission Control Protocol (TCP) connection is kept alive. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-vsphere-ui/server/conf/server.xml
Configure the http \<Connector\> node with the value:
connectionTimeout="300000"
Example:

```text
<Connector .. connectionTimeout="300000" ..>
```

Restart the service with the following command:

```text
# vmon-cli --restart vsphere-ui
```

## 1.2 VCUI-70-000002 vSphere UI must limit the number of concurrent connections permitted. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-vsphere-ui/server/conf/server.xml
Configure each

```text
<Connector>
```

node with the value:
maxThreads="800"
Example:

```text
<Connector .. maxThreads="800" ..>
```

Restart the service with the following command:

```text
# vmon-cli --restart vsphere-ui
```

## 1.3 VCUI-70-000003 vSphere UI must limit the maximum size of a POST request. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-vsphere-ui/server/conf/server.xml
Navigate to each of the \<Connector\> nodes.
Remove any configuration for "maxPostSize".
Restart the service with the following command:

```text
# vmon-cli --restart vsphere-ui
```

## 1.4 VCUI-70-000004 vSphere UI must protect cookies from cross-site scripting (XSS). (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-vsphere-ui/server/conf/context.xml
Add the following configuration to the \<Context\> node:
useHttpOnly="true"
Example:

```text
<Context useHttpOnly="true" sessionCookieName="VSPHERE-UI-JSESSIONID" sessionCookiePath="/ui">
```

Restart the service with the following command:

```text
# vmon-cli --restart vsphere-ui
```

## 1.5 VCUI-70-000005 vSphere UI must record user access in a format that enables monitoring of remote access. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-vsphere-ui/server/conf/server.xml
Ensure the log pattern in the "org.apache.catalina.valves.AccessLogValve" node is set
to the following:
pattern="%h %{x-forwarded-for}i %l %u %t "%r" %s %b %{#hashedClientId#}s
%{#hashedRequestId#}r %I %D"
Restart the service with the following command:

```text
# vmon-cli --restart vsphere-ui
```

## 1.6 VCUI-70-000006 vSphere UI must generate log records for system startup and shutdown. (Manual)

Level: CAT II

Navigate to and open:
/etc/vmware/vmware-vmon/svcCfgfiles/vsphere-ui.json
Below the last line of the "PreStartCommandArg" block, add or reconfigure the following
line:
"StreamRedirectFile": "%VMWARE_LOG_DIR%/vmware/vsphere-ui/logs/vsphere-ui-
runtime.log",
Restart the appliance for changes to take effect.

## 1.7 VCUI-70-000007 vSphere UI log files must only be accessible by privileged users. (Manual)

Level: CAT II

At the command prompt, run the following commands:

```text
# chmod 644 /storage/log/vmware/vsphere-ui/logs/<file>
# chown vsphere-ui:users /storage/log/vmware/vsphere-ui/logs/<file>
```

Note: Substitute \<file\> with the listed file.

## 1.8 VCUI-70-000008 vSphere UI application files must be verified for their integrity. (Manual)

Level: CAT II

Reinstall the vCenter Server Appliance (VCSA) or roll back to a snapshot.
VMware does not support modifying the vSphere UI installation files manually.

## 1.9 VCUI-70-000009 vSphere UI plugins must be authorized before use. (Manual)

Level: CAT II

For every unauthorized plugin returned by the check, run the following command:

```text
# rm <file>
```

## 1.10 VCUI-70-000010 vSphere UI must not be configured with the "UserDatabaseRealm" enabled. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-vsphere-ui/server/conf/server.xml
Remove all \<Realm\> nodes.
Restart the service with the following command:

```text
# vmon-cli --restart vsphere-ui
```

## 1.11 VCUI-70-000011 vSphere UI must be configured to limit access to internal packages. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-sso/vmware-sts/conf/catalina.properties
Ensure the "package.access" line is configured as follows:
package.access=sun.,org.apache.catalina.,org.apache.coyote.,org.apache.jasper.,org.a
pache.tomcat.
Restart the service with the following command:

```text
# vmon-cli --restart vsphere-ui
```

## 1.12 VCUI-70-000012 vSphere UI must have Multipurpose Internet Mail Extensions (MIME) that invoke operating system shell programs disabled. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-vsphere-ui/server/conf/web.xml
Remove all of the following nodes lines:

```text
<mime-type>application/x-csh</mime-type>
<mime-type>application/x-shar</mime-type>
<mime-type>application/x-sh</mime-type>
<mime-type>application/x-ksh</mime-type>
```

Restart the service with the following command:

```text
# vmon-cli --restart vsphere-ui
```

Note: Delete the entire mime-mapping node for the target mime-type.
Example:

```text
<mime-mapping>
    <extension>sh</extension>
    <mime-type>application/x-sh</mime-type>
</mime-mapping>
```

## 1.13 VCUI-70-000013 vSphere UI must have mappings set for Java servlet pages. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-vsphere-ui/server/conf/web.xml
Navigate to and locate the mapping for the JSP servlet. It is the \<servlet-mapping\>
node that contains \<servlet-name\>jsp\</servlet-name\>.
Configure the \<servlet-mapping\> node to look like the code snippet below:

```text
<!-- The mappings for the JSP servlet -->
<servlet-mapping>
  <servlet-name>jsp</servlet-name>
  <url-pattern>*.jsp</url-pattern>
  <url-pattern>*.jspx</url-pattern>
</servlet-mapping>
```

Restart the service with the following command:

```text
# vmon-cli --restart vsphere-ui
```

## 1.14 VCUI-70-000014 vSphere UI must not have the Web Distributed Authoring (WebDAV) servlet installed. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-vsphere-ui/server/conf/web.xml.
Find the \<servlet-name\>webdav\</servlet-name\> node and remove the entire parent
\<servlet\> block.
Find the \<servlet-name\>webdav\</servlet-name\> node and remove the entire parent
\<servlet-mapping\> block.
Restart the service with the following command:

```text
# vmon-cli --restart vsphere-ui
```

## 1.15 VCUI-70-000015 vSphere UI must be configured with memory leak protection. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-vsphere-ui/server/conf/server.xml
Navigate to the \<Server\> node.
Add '\<Listener
className="org.apache.catalina.core.JreMemoryLeakPreventionListener"/\>' to the
\<Server\> node.
Restart the service with the following command:

```text
# vmon-cli --restart vsphere-ui
```

## 1.16 VCUI-70-000016 vSphere UI must not have any symbolic links in the web content directory tree. (Manual)

Level: CAT II

At the command prompt, run the following command:
Note: Replace \<file_name\> for the name of any files that were returned.

```text
unlink <file_name>
```

Repeat the command for each file that was returned.

## 1.17 VCUI-70-000017 The vSphere UI directory tree must have permissions in an out-of-the-box state. (Manual)

Level: CAT II

At the command prompt, run the following commands:

```text
# chmod o-w <file>
# chown root:root <file>
```

Repeat the commands for each file that was returned.

## 1.18 VCUI-70-000018 vSphere UI must restrict its cookie path. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-vsphere-ui/server/conf/context.xml
Add the following configuration to the \<Context\> node:
sessionCookiePath="/ui"
Example:

```text
<Context useHttpOnly="true" sessionCookieName="VSPHERE-UI-JSESSIONID" sessionCookiePath="/ui">
```

Restart the service with the following command:

```text
# vmon-cli --restart vsphere-ui
```

## 1.19 VCUI-70-000019 vSphere UI must fail to a known safe state if system initialization fails, shutdown fails, or aborts fail. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-vsphere-ui/server/conf/catalina.properties
Add or change the following line:
org.apache.catalina.startup.EXIT_ON_INIT_FAILURE=true
Restart the service with the following command:

```text
# vmon-cli --restart vsphere-ui
```

## 1.20 VCUI-70-000020 vSphere UI must limit the number of allowed connections. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-vsphere-ui/server/conf/server.xml
Navigate to the \<Connector\> configured with port="${http.port}".
Add or change the following value:
acceptCount="300"
Restart the service with the following command:

```text
# vmon-cli --restart vsphere-ui
```

## 1.21 VCUI-70-000021 vSphere UI must set URIEncoding to UTF-8. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-vsphere-ui/server/conf/server.xml
Navigate to each of the \<Connector\> nodes.
Configure each \<Connector\> node with the value 'URIEncoding="UTF-8"'.
Restart the service with the following command:

```text
# vmon-cli --restart vsphere-ui
```

## 1.22 VCUI-70-000022 vSphere UI must set the welcome-file node to a default web page. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-vsphere-ui/server/conf/web.xml
Add the following section under the node:

```text
<welcome-file-list>
  <welcome-file>index.html</welcome-file>
  <welcome-file>index.htm</welcome-file>
  <welcome-file>index.jsp</welcome-file>
</welcome-file-list>
```

Restart the service with the following command:

```text
# vmon-cli --restart vsphere-ui
```

## 1.23 VCUI-70-000023 The vSphere UI must not show directory listings. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-vsphere-ui/server/conf/web.xml
Set the \<param-value\> to "false" in all listing nodes.
Note: The setting should look like the following:

```text
<init-param>
      <param-name>listings</param-name>
      <param-value>false</param-value>
</init-param>
```

Restart the service with the following command:

```text
# vmon-cli --restart vsphere-ui
```

## 1.24 VCUI-70-000024 vSphere UI must be configured to hide the server version. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-vsphere-ui/server/conf/server.xml
Navigate to each of the \<Connector\> nodes.
Configure each \<Connector\> node with 'server="Anonymous"'.
Restart the service with the following command:

```text
# vmon-cli --restart vsphere-ui
```

## 1.25 VCUI-70-000025 vSphere UI must be configured to show error pages with minimal information. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-vsphere-ui/server/conf/server.xml
Locate the following Host block:

```text
<Host ...>
...
</Host>
```

Inside this block, remove any existing Valve with
className="org.apache.catalina.valves.ErrorReportValve" and add the following:

```text
<Valve className="org.apache.catalina.valves.ErrorReportValve" showServerInfo="false" showReport="false"/>
```

Restart the service with the following command:

```text
# vmon-cli --restart vsphere-ui
```

## 1.26 VCUI-70-000026 vSphere UI must not enable support for TRACE requests. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-vsphere-ui/server/conf/server.xml
Navigate to and locate 'allowTrace="true"'.
Remove the 'allowTrace="true"' setting.
Restart the service with the following command:

```text
# vmon-cli --restart vsphere-ui
```

## 1.27 VCUI-70-000027 vSphere UI must have the debug option turned off. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-vsphere-ui/server/conf/web.xml
Navigate to all \<debug\> nodes that are not set to "0".
Set the \<param-value\> to "0" in all \<param-name\>debug\</param-name\> nodes.
Note: The debug setting should look like the following:

```text
<init-param>
  <param-name>debug</param-name>
  <param-value>0</param-value>
</init-param>
```

Restart the service with the following command:

```text
# vmon-cli --restart vsphere-ui
```

## 1.28 VCUI-70-000028 vSphere UI must use a logging mechanism that is configured to allocate log record storage capacity large enough to accommodate the logging requirements of the web server. (Manual)

Level: CAT II

Reinstall the VCSA or roll back to a snapshot.
VMware does not support modifying the vSphere UI installation files manually.

## 1.29 VCUI-70-000029 vSphere UI log files must be moved to a permanent repository in accordance with site policy. (Manual)

Level: CAT II

Navigate to and open:
/etc/vmware-syslog/vmware-services-vsphere-ui.conf
Create the file if it does not exist.
Set the contents of the file as follows:

```text
input(type="imfile"
      File="/var/log/vmware/vsphere-ui/logs/vsphere_client_virgo.log"
      Tag="ui-main"
      Severity="info"
      Facility="local0")
input(type="imfile"
      File="/var/log/vmware/vsphere-ui/logs/changelog.log"
      Tag="ui-changelog"
      Severity="info"
      Facility="local0")
input(type="imfile"
      File="/var/log/vmware/vsphere-ui/logs/dataservice.log"
      Tag="ui-dataservice"
      Severity="info"
      Facility="local0")
input(type="imfile"
      File="/var/log/vmware/vsphere-ui/logs/apigw.log"
      Tag="ui-apigw"
      Severity="info"
      Facility="local0")
input(type="imfile"
      File="/var/log/vmware/vsphere-ui/logs/equinox.log"
      Tag="ui-equinox"
      Severity="info"
      Facility="local0")
input(type="imfile"
      File="/var/log/vmware/vsphere-ui/logs/eventlog.log"
      Tag="ui-eventlog"
      Severity="info"
      Facility="local0")
input(type="imfile"
      File="/var/log/vmware/vsphere-ui/logs/httpRequest.log"
      Tag="ui-httpRequest"
      Severity="info"
      Facility="local0")
input(type="imfile"
      File="/var/log/vmware/vsphere-ui/logs/opid.log"
      Tag="ui-opid"
      Severity="info"
      Facility="local0")
input(type="imfile"
      File="/var/log/vmware/vsphere-ui/logs/osgi.log"
      Tag="ui-osgi"
      Severity="info"
      Facility="local0")
input(type="imfile"
      File="/var/log/vmware/vsphere-ui/logs/performanceAudit.log"
      Tag="ui-performanceAudit"
      Severity="info"
      Facility="local0")
input(type="imfile"
      File="/var/log/vmware/vsphere-ui/logs/plugin-medic.log"
      Tag="ui-plugin-medic"
      Severity="info"
      Facility="local0")
input(type="imfile"
      File="/var/log/vmware/vsphere-ui/logs/threadmonitor.log"
      Tag="ui-threadmonitor"
      Severity="info"
      Facility="local0")
input(type="imfile"
      File="/var/log/vmware/vsphere-ui/logs/threadpools.log"
      Tag="ui-threadpools"
      Severity="info"
      Facility="local0")
input(type="imfile"
      File="/var/log/vmware/vsphere-ui/logs/vspheremessaging.log"
      Tag="ui-vspheremessaging"
      Severity="info"
      Facility="local0")
input(type="imfile"
      File="/var/log/vmware/vsphere-ui/logs/vsphere-ui-rpm.log"
      Tag="ui-rpm"
      Severity="info"
      Facility="local0")
input(type="imfile"
      File="/var/log/vmware/vsphere-ui/logs/vsphere-ui-runtime*"
      Tag="ui-runtime"
      Severity="info"
      Facility="local0")
input(type="imfile"
      File="/var/log/vmware/vsphere-ui/logs/access/localhost_access*"
      Tag="ui-access"
      Severity="info"
      Facility="local0")
input(type="imfile"
      File="/var/log/vmware/vsphere-ui/vsphere-ui-gc*"
      Tag="ui-gc"
      Severity="info"
      Facility="local0")
input(type="imfile"
      File="/var/log/firstboot/vsphere_ui_firstboot*"
      Tag="ui-firstboot"
      Severity="info"
      Facility="local0")
```

## 1.30 VCUI-70-000030 vSphere UI must be configured with the appropriate ports. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-vsphere-ui/server/conf/catalina.properties
Navigate to the ports specification section.
Set the vSphere UI port specifications according to the shipping configuration as
follows:

```text
http.port=5090
proxy.port=443
```

Restart the service with the following command:

```text
# vmon-cli --restart vsphere-ui
```

## 1.31 VCUI-70-000031 vSphere UI must disable the shutdown port. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-vsphere-ui/server/conf/server.xml
Ensure the server port is disabled:

```text
<Server port="${shutdown.port}">
```

Restart the service with the following command:

```text
# vmon-cli --restart vsphere-ui
```

## 1.32 VCUI-70-000032 vSphere UI must set the secure flag for cookies. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-vsphere-ui/server/conf/web.xml
Navigate to the /\<web-apps\>/\<session-config\>/\<cookie-config\> node and
configure it as follows.

```text
<cookie-config>
  <http-only>true</http-only>
  <secure>true</secure>
</cookie-config>
```

Restart the service with the following command:

```text
# vmon-cli --restart vsphere-ui
```

## 1.33 VCUI-70-000033 The vSphere UI default servlet must be set to "readonly". (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-vsphere-ui/server/conf/web.xml
Navigate to the /\<web-apps\>/\<servlet\>/\<servlet-name\>default\</servlet-
name\>/ node and remove the following node:

```text
<init-param>
      <param-name>readonly</param-name>
      <param-value>false</param-value>
</init-param>
```

Restart the service with the following command:

```text
# vmon-cli --restart vsphere-ui
```
