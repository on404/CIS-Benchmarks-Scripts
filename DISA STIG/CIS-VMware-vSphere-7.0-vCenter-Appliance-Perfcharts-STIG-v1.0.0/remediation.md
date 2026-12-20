# Remediation steps - CIS VMware vSphere 7.0 vCenter Appliance Perfcharts STIG Benchmark v1.0.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 VCPF-70-000001 Performance Charts must limit the amount of time that each Transport Control Protocol (TCP) connection is kept alive. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-perfcharts/tc-instance/conf/server.xml
Navigate to each of the \<Connector\> nodes.
Configure each \<Connector\> node with the value:
connectionTimeout="20000"
Restart the service with the following command:

```text
# vmon-cli --restart perfcharts
```

## 1.2 VCPF-70-000002 Performance Charts must limit the number of concurrent connections permitted. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-perfcharts/tc-instance/conf/server.xml
Navigate to the \<Executor\> mode with the name of "tomcatThreadPool" and configure
with the value 'maxThreads="300"'.
Note: The \<Executor\> node should be configured as follows:

```text
<Executor maxThreads="300" minSpareThreads="50" name="tomcatThreadPool" namePrefix="tomcat-http--"/>
```

Restart the service with the following command:

```text
# vmon-cli --restart perfcharts
```

## 1.3 VCPF-70-000003 Performance Charts must limit the maximum size of a POST request. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-perfcharts/tc-instance/conf/server.xml
Navigate to each of the \<Connector\> nodes.
Remove any configuration for "maxPostSize".
Restart the service with the following command:

```text
# vmon-cli --restart perfcharts
```

## 1.4 VCPF-70-000004 Performance Charts must protect cookies from cross-site scripting (XSS). (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-perfcharts/tc-instance/webapps/statsreport/WEB-INF/web.xml
Navigate to the \<session-config\> node and configure it as follows:

```text
<session-config>
  <cookie-config>
    <http-only>true</http-only>
    <secure>true</secure>
  </cookie-config>
  <session-timeout>30</session-timeout>
</session-config>
```

Restart the service with the following command:

```text
# vmon-cli --restart perfcharts
```

## 1.5 VCPF-70-000005 Performance Charts must record user access in a format that enables monitoring of remote access. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-perfcharts/tc-instance/conf/server.xml
Inside the \<Host\> node, find the "AccessLogValve" \<Valve\> node and replace the
"pattern" element as follows:
pattern="%h %{X-Forwarded-For}i %l %u %t "%r" %s %b "%{User-Agent}i""
Restart the service with the following command:

```text
# vmon-cli --restart perfcharts
```

## 1.6 VCPF-70-000006 Performance Charts must generate log records for system startup and shutdown. (Manual)

Level: CAT II

Navigate to and open:
/etc/vmware/vmware-vmon/svcCfgfiles/perfcharts.json
Below the last line of the "PreStartCommandArg" block, add the following line:
"StreamRedirectFile" : "%VMWARE_LOG_DIR%/vmware/perfcharts/vmware-
perfcharts-runtime.log",
Restart the appliance for changes to take effect.

## 1.7 VCPF-70-000007 Performance Charts log files must only be modifiable by privileged users. (Manual)

Level: CAT II

At the command prompt, run the following commands:

```text
# chmod o-w <file>
# chown perfcharts:users <file>
```

Note: Substitute with the listed file.

## 1.8 VCPF-70-000008 Performance Charts application files must be verified for their integrity. (Manual)

Level: CAT II

Reinstall the vCenter Server Appliance (VCSA) or roll back to a backup. VMware does
not support modifying the Performance Charts installation files manually.

## 1.9 VCPF-70-000009 Performance Charts must only run one webapp. (Manual)

Level: CAT II

For each unexpected directory returned in the check, run the following command:

```text
# rm /usr/lib/vmware-perfcharts/tc-instance/webapps/<NAME>
```

Restart the service with the following command:

```text
# vmon-cli --restart perfcharts
```

## 1.10 VCPF-70-000010 Performance Charts must not be configured with unsupported realms. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-perfcharts/tc-instance/conf/server.xml
Remove the \<Realm\> node returned in the check.
Restart the service with the following command:

```text
# vmon-cli --restart perfcharts
```

## 1.11 VCPF-70-000011 Performance Charts must be configured to limit access to internal packages. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-sso/vmware-sts/conf/catalina.properties
Ensure the "package.access" line is configured as follows:
package.access=sun.,org.apache.catalina.,org.apache.coyote.,org.apache.jasper.,org.a
pache.tomcat.
Restart the service with the following command:

```text
# vmon-cli --restart perfcharts
```

## 1.12 VCPF-70-000012 Performance Charts must have Multipurpose Internet Mail Extensions (MIMEs) that invoke operating system shell programs disabled. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-perfcharts/tc-instance/conf/web.xml
Remove any and all of the following nodes lines:

```text
<mime-type>application/x-csh</mime-type>
<mime-type>application/x-shar</mime-type>
<mime-type>application/x-sh</mime-type>
<mime-type>application/x-ksh</mime-type>
```

Restart the service with the following command:

```text
# vmon-cli --restart perfcharts
```

Note: Delete the entire mime-mapping node for the target mime-type.
Example:

```text
<mime-mapping>
    <extension>sh</extension>
    <mime-type>application/x-sh</mime-type>
</mime-mapping>
```

## 1.13 VCPF-70-000013 Performance Charts must have mappings set for Java servlet pages. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-perfcharts/tc-instance/conf/web.xml
Inside the \<web-app\> parent node, add the following:

```text
<servlet-mapping>
    <servlet-name>jsp</servlet-name>
    <url-pattern>*.jsp</url-pattern>
    <url-pattern>*.jspx</url-pattern>
</servlet-mapping>
```

Restart the service with the following command:

```text
# vmon-cli --restart perfcharts
```

## 1.14 VCPF-70-000014 Performance Charts must not have the Web Distributed Authoring (WebDAV) servlet installed. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-perfcharts/tc-instance/conf/web.xml
Find the \<servlet-name\>webdav\</servlet-name\> node and remove the entire parent
\<servlet\> block.
Restart the service with the following command:

```text
# vmon-cli --restart perfcharts
```

## 1.15 VCPF-70-000015 Performance Charts must be configured with memory leak protection. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-perfcharts/tc-instance/conf/server.xml
Navigate to the \<Server\> node.
Add '\<Listener
className="org.apache.catalina.core.JreMemoryLeakPreventionListener"/\>' to the
\<Server\> node.
Restart the service with the following command:

```text
# vmon-cli --restart perfcharts
```

## 1.16 VCPF-70-000016 Performance Charts must not have any symbolic links in the web content directory tree. (Manual)

Level: CAT II

At the command prompt, run the following command:
Note: Replace \<file_name\> for the name of any files that were returned.

```text
# unlink <file_name>
```

Repeat the command for each file that was returned.

## 1.17 VCPF-70-000017 Performance Charts directory tree must have permissions in an out-of-the-box state. (Manual)

Level: CAT II

At the command prompt, run the following command:

```text
# chown root:root <file_name>
```

Repeat the command for each file that was returned.
Note: Replace \<file_name\> for the name of the file that was returned.

## 1.18 VCPF-70-000018 Performance Charts must fail to a known safe state if system initialization fails, shutdown fails, or aborts fail. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-perfcharts/tc-instance/conf/catalina.properties
Add or change the following line:
org.apache.catalina.startup.EXIT_ON_INIT_FAILURE=true
Restart the service with the following command:

```text
# vmon-cli --restart perfcharts
```

## 1.19 VCPF-70-000019 Performance Charts must limit the number of allowed connections. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-perfcharts/tc-instance/conf/server.xml
Configure the \<Connector\> node with the value:
acceptCount="300"
Restart the service with the following command:

```text
# vmon-cli --restart perfcharts
```

## 1.20 VCPF-70-000020 Performance Charts must set "URIEncoding" to UTF-8. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-perfcharts/tc-instance/conf/server.xml
Configure the \<Connector\> node with the value 'URIEncoding="UTF-8"'.
Restart the service with the following command:

```text
# vmon-cli --restart perfcharts
```

## 1.21 VCPF-70-000021 Performance Charts must use the "setCharacterEncodingFilter" filter. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-perfcharts/tc-instance/webapps/statsreport/WEB-INF/web.xml
Configure the \<web-app\> node with the child nodes listed below:

```text
<filter-mapping>
    <filter-name>setCharacterEncodingFilter</filter-name>
    <url-pattern>/*</url-pattern>
</filter-mapping>
   <filter>
      <filter-name>setCharacterEncodingFilter</filter-name>
      <filter-class>
         org.apache.catalina.filters.SetCharacterEncodingFilter
      </filter-class>
      <init-param>
         <param-name>encoding</param-name>
         <param-value>UTF-8</param-value>
      </init-param>
      <init-param>
         <param-name>ignore</param-name>
         <param-value>true</param-value>
      </init-param>
      <async-supported>true</async-supported>
   </filter>
```

Restart the service with the following command:

```text
# vmon-cli --restart perfcharts
```

## 1.22 VCPF-70-000022 Performance Charts must set the welcome-file node to a default web page. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-perfcharts/tc-instance/conf/web.xml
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
# vmon-cli --restart perfcharts
```

## 1.23 VCPF-70-000023 Performance Charts must not show directory listings. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-perfcharts/tc-instance/conf/web.xml
Set the \<param-value\> to "false" in all \<param-name\>listing\</param-name\> nodes.
Note: The setting should look like the following:

```text
<init-param>
      <param-name>listings</param-name>
      <param-value>false</param-value>
</init-param>
```

Restart the service with the following command:

```text
# vmon-cli --restart perfcharts
```

## 1.24 VCPF-70-000024 Performance Charts must be configured to show error pages with minimal information. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-perfcharts/tc-instance/webapps/statsreport/WEB-INF/web.xml
Add the following section under the \<web-apps\> node:

```text
<error-page>
    <exception-type>java.lang.Throwable</exception-type>
    <location>/http_error.jsp</location>
</error-page>
```

Restart the service with the following command:

```text
# vmon-cli --restart perfcharts
```

## 1.25 VCPF-70-000025 Performance Charts must be configured to not show error reports. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-perfcharts/tc-instance/conf/server.xml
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
# vmon-cli --restart perfcharts
```

## 1.26 VCPF-70-000026 Performance Charts must hide the server version. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-perfcharts/tc-instance/conf/server.xml
Configure the \<Connector\> node with the following value:
server="Anonymous"
Restart the service with the following command:

```text
# vmon-cli --restart perfcharts
```

## 1.27 VCPF-70-000027 Performance Charts must not enable support for TRACE requests. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-perfcharts/tc-instance/conf/server.xml
Locate and navigate to 'allowTrace="true"'.
Remove the 'allowTrace="true"' setting.
Restart the service with the following command:

```text
# vmon-cli --restart perfcharts
```

## 1.28 VCPF-70-000028 Performance Charts must have the debug option turned off. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-perfcharts/tc-instance/conf/web.xml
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
# vmon-cli --restart perfcharts
```

## 1.29 VCPF-70-000029 Performance Charts must properly configure log sizes and rotation. (Manual)

Level: CAT II

Navigate to and open:
/etc/vmware-perfcharts/log4j.properties
Ensure the appender.rolling entries are configured as follows:

```text
appender.rolling.type = RollingFile
appender.rolling.name = FileLog
appender.rolling.fileName = /var/log/vmware/perfcharts/stats.log appender.rolling.filePattern = /var/log/vmware/perfcharts/stats-%i.log appender.rolling.policies.type = Policies appender.rolling.policies.size.type = SizeBasedTriggeringPolicy appender.rolling.policies.size.size = 5MB
appender.rolling.strategy.type = DefaultRolloverStrategy appender.rolling.strategy.max = 10
appender.rolling.layout.type = PatternLayout
appender.rolling.layout.pattern = %d{yyyy-MM-dd'T'HH:mm:ss.SSSXXX} [%t %-5p %c] %m%n
appender.rolling.level = info
```

Note: This fix is currently only applicable to 7.0 U2+ and is different in older versions.

## 1.30 VCPF-70-000030 Rsyslog must be configured to monitor and ship Performance Charts log files. (Manual)

Level: CAT II

Navigate to and open:
/etc/vmware-syslog/vmware-services-perfcharts.conf
Create the file if it does not exist.
Set the contents of the file as follows:

```text
#stats
input(type="imfile"
      File="/var/log/vmware/perfcharts/stats.log"
      Tag="perfcharts-stats"
      Severity="info"
      Facility="local0")
#localhost_access_log
input(type="imfile"
      File="/var/log/vmware/perfcharts/localhost_access_log.txt"
      Tag="perfcharts-localhost_access"
      Severity="info"
      Facility="local0")
#vmware-perfcharts-gc.log
input(type="imfile"
      File="/var/log/vmware/perfcharts/vmware-perfcharts-gc.log.*.current"
      Tag="perfcharts-gc"
      Severity="info"
      Facility="local0")
#vmware-perfcharts-runtime.log
input(type="imfile"
      File="/var/log/vmware/perfcharts/vmware-perfcharts-runtime.log.std*"
      Tag="perfcharts-runtime"
      Severity="info"
      Facility="local0")
```

## 1.31 VCPF-70-000031 Performance Charts must be configured with the appropriate ports. (Manual)

Level: CAT II

Navigate to and open:
/etc/vmware-eam/catalina.properties
Navigate to the ports specification section.
Add or modify the following lines:
bio.http.port=13080
Restart the service with the following command:

```text
# vmon-cli --restart perfcharts
```

## 1.32 VCPF-70-000032 Performance Charts must disable the shutdown port. (Manual)

Level: CAT II

Navigate to and open:
/etc/vmware-eam/catalina.properties
Navigate to the ports specification section.
Add or modify the following line:
base.shutdown.port=-1
Restart the service with the following command:

```text
# vmon-cli --restart perfcharts
```

## 1.33 VCPF-70-000033 Performance Charts must set the secure flag for cookies. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-perfcharts/tc-instance/webapps/statsreport/WEB-INF/web.xml
Navigate to the \<session-config\> node and configure it as follows:

```text
<session-config>
    <cookie-config>
      <http-only>true</http-only>
      <secure>true</secure>
    </cookie-config>
    <session-timeout>6</session-timeout>
</session-config>
```

Restart the service with the following command:

```text
# vmon-cli --restart perfcharts
```

## 1.34 VCPF-70-000034 Performance Charts default servlet must be set to "readonly". (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-perfcharts/tc-instance/conf/web.xml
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
# vmon-cli --restart perfcharts
```
