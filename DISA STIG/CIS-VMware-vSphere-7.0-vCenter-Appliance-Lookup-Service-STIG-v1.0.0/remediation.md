# Remediation steps - CIS VMware vSphere 7.0 vCenter Appliance Lookup Service STIG Benchmark v1.0.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 VCLU-70-000001 Lookup Service must limit the amount of time that each Transport Control Protocol (TCP) connection is kept alive. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-lookupsvc/conf/server.xml
Configure the \<Connector\> node with the value:
connectionTimeout="60000"
Example:
\<Connector .. connectionTimeout="60000" ..\>
Restart the service with the following command:

```text
# vmon-cli --restart lookupsvc
```

## 1.2 VCLU-70-000002 Lookup Service must limit the number of concurrent connections permitted. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-lookupsvc/conf/server.xml
In the \<Connector\> node, remove the "maxThreads" key/value pair.
Restart the service with the following command:

```text
# vmon-cli --restart lookupsvc
```

## 1.3 VCLU-70-000003 Lookup Service must limit the maximum size of a POST request. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-lookupsvc/conf/server.xml
In the \<Connector\> node, remove the "maxPostSize" key/value pair.
Restart the service with the following command:

```text
# vmon-cli --restart lookupsvc
```

## 1.4 VCLU-70-000004 Lookup Service must protect cookies from cross-site scripting (XSS). (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-lookupsvc/conf/context.xml
Add the following configuration to the \<Context\> node:
useHttpOnly="true"
Example:

```text
<Context useHttpOnly="true">
```

Restart the service with the following command:

```text
# vmon-cli --restart lookupsvc
```

## 1.5 VCLU-70-000005 Lookup Service must record user access in a format that enables monitoring of remote access. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-lookupsvc/conf/server.xml
Inside the \<Host\> node, find the "AccessLogValve" \<Valve\> node and replace the
"pattern" element as follows:
pattern="%t %I [RemoteIP] %{X-Forwarded-For}i %u [Request] %h:%{remote}p to local
%{local}p - %H %m %U%q [Response] %s - %b bytes [Perf] process %Dms / commit
%Fms / conn [%X]"
Restart the service with the following command:

```text
# vmon-cli --restart lookupsvc
```

## 1.6 VCLU-70-000006 Lookup Service must generate log records for system startup and shutdown. (Manual)

Level: CAT II

Navigate to and open:
/etc/vmware/vmware-vmon/svcCfgfiles/lookupsvc.json
Below the last line of the "PreStartCommandArg" block, add or reconfigure the following
line:
"StreamRedirectFile":
"%VMWARE_LOG_DIR%/vmware/lookupsvc/lookupsvc_stream.log",
Restart the appliance for changes to take effect.

## 1.7 VCLU-70-000007 Lookup Service log files must only be accessible by privileged users. (Manual)

Level: CAT II

At the command prompt, run the following commands:

```text
# chmod o-w /var/log/vmware/lookupsvc/<file>
# chown lookupsvc:lookupsvc /var/log/vmware/lookupsvc/<file>
```

Note: Substitute with the listed file.

## 1.8 VCLU-70-000008 Lookup Service application files must be verified for their integrity. (Manual)

Level: CAT II

Reinstall the vCenter Server Appliance (VCSA) or roll back to a backup. VMware does
not support modifying the Lookup Service installation files manually.

## 1.9 VCLU-70-000009 Lookup Service must only run one webapp. (Manual)

Level: CAT II

For each unexpected directory returned in the check, run the following command:

```text
# rm /usr/lib/vmware-lookupsvc/webapps/<NAME>
```

Restart the service with the following command:

```text
# vmon-cli --restart lookupsvc
```

## 1.10 VCLU-70-000010 Lookup Service must not be configured with the "UserDatabaseRealm" enabled. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-lookupsvc/conf/server.xml
Remove all \<Realm\> nodes.
Restart the service with the following command:

```text
# vmon-cli --restart lookupsvc
```

## 1.11 VCLU-70-000011 Lookup Service must be configured to limit access to internal packages. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-sso/vmware-sts/conf/catalina.properties
Ensure the "package.access" line is configured as follows:
package.access=sun.,org.apache.catalina.,org.apache.coyote.,org.apache.tomcat.,org.
apache.jasper.
Restart the service with the following command:

```text
# vmon-cli --restart lookupsvc
```

## 1.12 VCLU-70-000012 Lookup Service must have Multipurpose Internet Mail Extensions (MIMEs) that invoke operating system shell programs disabled. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-lookupsvc/conf/web.xml
Remove all of the following nodes lines:

```text
<mime-type>application/x-csh</mime-type>
<mime-type>application/x-shar</mime-type>
<mime-type>application/x-sh</mime-type>
<mime-type>application/x-ksh</mime-type>
```

Restart the service with the following command:

```text
# vmon-cli --restart lookupsvc
```

Note: Delete the entire mime-mapping node for the target mime-type.
Example:

```text
<mime-mapping>
    <extension>sh</extension>
    <mime-type>application/x-sh</mime-type>
</mime-mapping>
```

## 1.13 VCLU-70-000013 Lookup Service must have mappings set for Java servlet pages. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-lookupsvc/conf/web.xml
Navigate to and locate the mapping for the JSP servlet. It is the \<servlet-mapping\>
node that contains \<servlet-name\>jsp\</servlet-name\>.
Configure the node to look like the code snippet below:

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
# vmon-cli --restart lookupsvc
```

## 1.14 VCLU-70-000014 Lookup Service must not have the Web Distributed Authoring (WebDAV) servlet installed. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-lookupsvc/conf/web.xml
Find the \<servlet-name\>webdav\</servlet-name\> node and remove the entire parent
\<servlet\> block.
Find the \<servlet-name\>webdav\</servlet-name\> node and remove the entire parent
\<servlet-mapping\> block.
Restart the service with the following command:

```text
# vmon-cli --restart lookupsvc
```

## 1.15 VCLU-70-000015 Lookup Service must be configured with memory leak protection. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-lookupsvc/conf/server.xml
Navigate to the \<Server\> node.
Add '\<Listener
className="org.apache.catalina.core.JreMemoryLeakPreventionListener"/\>' to the
\<Server\> node.
Restart the service with the following command:

```text
# vmon-cli --restart lookupsvc
```

## 1.16 VCLU-70-000016 Lookup Service must not have any symbolic links in the web content directory tree. (Manual)

Level: CAT II

At the command prompt, run the following command:
Note: Replace \<file_name\> for the name of any files that were returned.

```text
# unlink <file_name>
```

Repeat the commands for each file that was returned.

## 1.17 VCLU-70-000017 Lookup Service directory tree must have permissions in an out-of-the-box state. (Manual)

Level: CAT II

At the command prompt, run the following commands:

```text
# chmod o-w <file>
# chown root:root <file>
```

Repeat the command for each file that was returned.

## 1.18 VCLU-70-000018 Lookup Service must fail to a known safe state if system initialization fails, shutdown fails, or aborts fail. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-lookupsvc/conf/catalina.properties
Add or change the following line:
org.apache.catalina.startup.EXIT_ON_INIT_FAILURE=true
Restart the service with the following command:

```text
# vmon-cli --restart lookupsvc
```

## 1.19 VCLU-70-000019 Lookup Service must limit the number of allowed connections. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-lookupsvc/conf/server.xml
Navigate to the \<Connector\> configured with port="${bio-custom.http.port}".
Add or change the following value:
acceptCount="100"
Restart the service with the following command:

```text
# vmon-cli --restart lookupsvc
```

## 1.20 VCLU-70-000020 Lookup Service must set URIEncoding to UTF-8. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-lookupsvc/conf/server.xml
Navigate to each of the \<Connector\> nodes.
Configure each \<Connector\> node with the value 'URIEncoding="UTF-8"'.
Restart the service with the following command:

```text
# vmon-cli --restart lookupsvc
```

## 1.21 VCLU-70-000021 Lookup Service must set the welcome-file node to a default web page. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-lookupsvc/conf/web.xml
Add the following section under the \<web-apps\> node:

```text
<welcome-file-list>
  <welcome-file>index.html</welcome-file>
  <welcome-file>index.htm</welcome-file>
  <welcome-file>index.jsp</welcome-file>
</welcome-file-list>
```

Restart the service with the following command:

```text
# vmon-cli --restart lookupsvc
```

## 1.22 VCLU-70-000022 The Lookup Service must not show directory listings. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-lookupsvc/conf/web.xml
Set the to "false" in all \<param-name\>listing\</param-name\> nodes.
The setting should look like the following:

```text
<init-param>
      <param-name>listings</param-name>
      <param-value>false</param-value>
</init-param>
```

Restart the service with the following command:

```text
# vmon-cli --restart lookupsvc
```

## 1.23 VCLU-70-000023 Lookup Service must be configured to hide the server version. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-lookupsvc/conf/server.xml
Navigate to each of the \<Connector\> nodes.
Configure each \<Connector\> node with 'server="Anonymous"'.
Restart the service with the following command:

```text
# vmon-cli --restart lookupsvc
```

## 1.24 VCLU-70-000024 Lookup Service must be configured to show error pages with minimal information. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-lookupsvc/conf/server.xml
Locate the following Host block:

```text
<Host ...>
...
</Host>
```

Inside this block, add the following on a new line:

```text
<Valve className="org.apache.catalina.valves.ErrorReportValve" showServerInfo="false" showReport="false"/>
```

Restart the service with the following command:

```text
# vmon-cli --restart lookupsvc
```

## 1.25 VCLU-70-000025 Lookup Service must not enable support for TRACE requests. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-lookupsvc/conf/server.xml
Locate and navigate to 'allowTrace="true"'.
Remove the 'allowTrace="true"' setting.
Restart the service with the following command:

```text
# vmon-cli --restart lookupsvc
```

## 1.26 VCLU-70-000026 Lookup Service must have the debug option turned off. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-lookupsvc/conf/web.xml
Navigate to all \<debug\> nodes that are not set to "0".
Set the \<param-value\> to "0" in all debug nodes.
Note: The debug setting should look like the following:

```text
<init-param>
  <param-name>debug</param-name>
  <param-value>0</param-value>
</init-param>
```

Restart the service with the following command:

```text
# vmon-cli --restart lookupsvc
```

## 1.27 VCLU-70-000027 Lookup Service must use a logging mechanism that is configured to allocate log record storage capacity large enough to accommodate the logging requirements of the web server. (Manual)

Level: CAT II

Reinstall the vCenter Server Appliance (VCSA) or roll back to a backup. VMware does
not support modifying the Lookup Service installation files manually.

## 1.28 VCLU-70-000028 Lookup Service log files must be offloaded to a central log server in real time. (Manual)

Level: CAT II

Navigate to and open:
/etc/vmware-syslog/vmware-services-lookupsvc.conf
Create the file if it does not exist.
Set the contents of the file as follows:

```text
#localhost_access_log
input(type="imfile"
      File="/var/log/vmware/lookupsvc/tomcat/localhost_access.log"
      Tag="lookupsvc-localhost_access"
      Severity="info"
      Facility="local0")
#lookupsvc_stream.log.std
input(type="imfile"
      File="/var/log/vmware/lookupsvc/lookupsvc_stream.log.std*"
      Tag="lookupsvc-std"
      Severity="info"
      Facility="local0")
#lookupserver-default
input(type="imfile"
      File="/var/log/vmware/lookupsvc/lookupserver-default.log"
      Tag="lookupsvc-lookupserver-default"
      Severity="info"
      Facility="local0")
#lookupServer
input(type="imfile"
      File="/var/log/vmware/lookupsvc/lookupServer.log"
      Tag="lookupsvc-lookupServer"
      Severity="info"
      Facility="local0")
#ls-perflogs
input(type="imfile"
      File="/var/log/vmware/lookupsvc/vmware-lookupservice-perf.log"
      Tag="lookupsvc-perf"
      Severity="info"
      Facility="local0")
#ls-gc
input(type="imfile"
      File="/var/log/vmware/lookupsvc/vmware-lookupsvc-gc.log.*.current"
      Tag="lookupsvc-gc"
      Severity="info"
      Facility="local0")
```

## 1.29 VCLU-70-000029 Lookup Service must be configured with the appropriate ports. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-lookupsvc/conf/catalina.properties
Navigate to the port's specification section.
Set the Lookup Service port specifications according to the shipping configuration
below:
base.shutdown.port=-1
base.jmx.port=-1
bio-custom.http.port=7090
bio-custom.https.port=8443
Restart the service with the following command:

```text
# vmon-cli --restart lookupsvc
```

## 1.30 VCLU-70-000030 Lookup Service must disable the shutdown port. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-lookupsvc/conf/server.xml
Ensure the server port is set as follows:
Restart the service with the following command:

```text
# vmon-cli --restart lookupsvc
```

## 1.31 VCLU-70-000031 Lookup Service must set the secure flag for cookies. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-lookupsvc/conf/web.xml
Navigate to the /\<web-apps\>/\<session-config\>/\<cookie-config\> node and
configure it as follows:

```text
<cookie-config>
  <http-only>true</http-only>
  <secure>true</secure>
</cookie-config>
```

Restart the service with the following command:

```text
# vmon-cli --restart lookupsvc
```
