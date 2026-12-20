# Remediation steps - CIS VMware vSphere 7.0 vCenter Appliance STS STIG Benchmark v1.0.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 VCST-70-000001 The Security Token Service must limit the amount of time that each Transmission Control Protocol (TCP) connection is kept alive. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-sso/vmware-sts/conf/server.xml
Navigate to each of the \<Connector\> nodes.
Configure each \<Connector\> node with the value:
connectionTimeout="60000"
Restart the service with the following command:

```text
# vmon-cli --restart sts
```

## 1.2 VCST-70-000002 The Security Token Service must limit the number of concurrent connections permitted. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-sso/vmware-sts/conf/server.xml
Navigate to the \<Executor\> mode with the name of "tomcatThreadPool" and configure
with the value 'maxThreads="150"' as follows:

```text
<Executor maxThreads="150" minSpareThreads="50" name="tomcatThreadPool" namePrefix="tomcat-http--" />
```

Restart the service with the following command:

```text
# vmon-cli --restart sts
```

## 1.3 VCST-70-000003 The Security Token Service must limit the maximum size of a POST request. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-sso/vmware-sts/conf/server.xml
Navigate to each of the \<Connector\> nodes.
Remove any configuration for "maxPostSize".
Restart the service with the following command:

```text
# vmon-cli --restart sts
```

## 1.4 VCST-70-000004 The Security Token Service must protect cookies from cross-site scripting (XSS). (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-sso/vmware-sts/conf/web.xml
Navigate to the \<session-config\> node and configure it as follows:

```text
<session-config>
        <session-timeout>30</session-timeout>
        <cookie-config>
            <http-only>true</http-only>
            <secure>true</secure>
       </cookie-config>
</session-config>
```

Restart the service with the following command:

```text
# vmon-cli --restart sts
```

## 1.5 VCST-70-000005 The Security Token Service must record user access in a format that enables monitoring of remote access. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-sso/vmware-sts/conf/server.xml
Inside the \<Host\> node, find the "AccessLogValve" \<Valve\> node and replace the
"pattern" element as follows:
pattern="%t %I [RemoteIP] %{X-Forwarded-For}i %u [Request] %h:%{remote}p to local
%{local}p - %H %m %U%q [Response] %s - %b bytes [Perf] process %Dms / commit
%Fms / conn [%X]"
Restart the service with the following command:

```text
# vmon-cli --restart sts
```

## 1.6 VCST-70-000006 The Security Token Service must generate log records during Java startup and shutdown. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-sso/vmware-sts/conf/logging.properties
Ensure that the "handlers" and ".handlers" lines are configured as follows:

```text
handlers = 1catalina.org.apache.juli.FileHandler, 2localhost.org.apache.juli.FileHandler, 3manager.org.apache.juli.FileHandler, 4host-manager.org.apache.juli.FileHandler
.handlers = 1catalina.org.apache.juli.FileHandler 1catalina.org.apache.juli.FileHandler.level = FINE 1catalina.org.apache.juli.FileHandler.directory = ${catalina.base}/logs/tomcat
1catalina.org.apache.juli.FileHandler.prefix = catalina. 1catalina.org.apache.juli.FileHandler.bufferSize = -1 1catalina.org.apache.juli.FileHandler.formatter = java.util.logging.SimpleFormatter 1catalina.org.apache.juli.FileHandler.maxDays = 10 org.apache.catalina.startup.Catalina.handlers = 1catalina.org.apache.juli.FileHandler
```

Restart the service with the following command:

```text
# vmon-cli --restart sts
```

## 1.7 VCST-70-000007 Security Token Service log files must only be modifiable by privileged users. (Manual)

Level: CAT II

At the command prompt, run the following commands:

```text
# chmod o-w <file>
# chown root:root <file>
```

Note: Substitute \<file\> with the listed file.

## 1.8 VCST-70-000008 The Security Token Service application files must be verified for their integrity. (Manual)

Level: CAT II

Reinstall the vCenter Server Appliance (VCSA) or roll back to a backup.
VMware does not support modifying the Security Token Service installation files
manually.

## 1.9 VCST-70-000009 The Security Token Service must only run one webapp. (Manual)

Level: CAT II

For each unexpected file returned in the check, run the following command:

```text
# rm /usr/lib/vmware-sso/vmware-sts/webapps/<NAME>.war
```

Restart the service with the following command:

```text
# vmon-cli --restart sts
```

## 1.10 VCST-70-000010 The Security Token Service must not be configured with unused realms. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-sso/vmware-sts/conf/server.xml
Remove the \<Realm\> node returned in the check.
Restart the service with the following command:

```text
# vmon-cli --restart sts
```

## 1.11 VCST-70-000011 The Security Token Service must be configured to limit access to internal packages. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-sso/vmware-sts/conf/catalina.properties
Ensure the "package.access" line is configured as follows:
package.access=sun.,org.apache.catalina.,org.apache.coyote.,org.apache.tomcat.,org.
apache.jasper.
Restart the service with the following command:

```text
# vmon-cli --restart sts
```

## 1.12 VCST-70-000012 The Security Token Service must have Multipurpose Internet Mail Extensions (MIME) that invoke operating system shell programs disabled. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-sso/vmware-sts/conf/web.xml
Remove all of the following nodes lines:

```text
<mime-type>application/x-csh</mime-type>
<mime-type>application/x-shar</mime-type>
<mime-type>application/x-sh</mime-type>
<mime-type>application/x-ksh</mime-type>
```

Restart the service with the following command:

```text
# vmon-cli --restart sts
```

Note: Delete the entire mime-mapping node for the target mime-type.
Example:

```text
<mime-mapping>
    <extension>sh</extension>
    <mime-type>application/x-sh</mime-type>
</mime-mapping>
```

## 1.13 VCST-70-000013 The Security Token Service must have mappings set for Java servlet pages. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-sso/vmware-sts/conf/web.xml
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
# vmon-cli --restart sts
```

## 1.14 VCST-70-000014 The Security Token Service must not have the Web Distributed Authoring (WebDAV) servlet installed. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-sso/vmware-sts/conf/web.xml
Find the \<servlet-name\>webdav\</servlet-name\> node and remove the entire parent
\<servlet\> block.
Restart the service with the following command:

```text
# vmon-cli --restart sts
```

## 1.15 VCST-70-000015 The Security Token Service must be configured with memory leak protection. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-sso/vmware-sts/conf/server.xml
Navigate to the \<Server\> node.
Add '\<Listener
className="org.apache.catalina.core.JreMemoryLeakPreventionListener"/\>' to the
\<Server\> node.
Restart the service with the following command:

```text
# vmon-cli --restart sts
```

## 1.16 VCST-70-000016 The Security Token Service must not have any symbolic links in the web content directory tree. (Manual)

Level: CAT II

At the command prompt, run the following command:
Note: Replace \<file_name\> for the name of any files that were returned.

```text
# unlink <file_name>
```

Repeat the command for each file that was returned.

## 1.17 VCST-70-000017 The Security Token Service directory tree must have permissions in an out-of-the-box state. (Manual)

Level: CAT II

At the command prompt, run the following command:

```text
# chown root:root <file_name>
```

Repeat the command for each file that was returned.
Note: Replace \<file_name\> for the name of the file that was returned.

## 1.18 VCST-70-000018 The Security Token Service must fail to a known safe state if system initialization fails, shutdown fails, or aborts fail. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-sso/vmware-sts/conf/catalina.properties
Add or change the following line:
org.apache.catalina.startup.EXIT_ON_INIT_FAILURE=true
Restart the service with the following command:

```text
# vmon-cli --restart sts
```

## 1.19 VCST-70-000020 The Security Token Service must set "URIEncoding" to UTF-8. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-sso/vmware-sts/conf/server.xml
Navigate to each of the \<Connector\> nodes.
Configure each \<Connector\> node with the value 'URIEncoding="UTF-8"'.
Restart the service with the following command:

```text
# vmon-cli --restart sts
```

## 1.20 VCST-70-000019 The Security Token Service must limit the number of allowed connections. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-sso/vmware-sts/conf/server.xml
Navigate to the \<Connector\> configured with port="${bio-custom.http.port}".
Add or change the following value:
acceptCount="100"
Restart the service with the following command:

```text
# vmon-cli --restart sts
```

## 1.21 VCST-70-000021 The Security Token Service must use the "setCharacterEncodingFilter" filter. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-sso/vmware-sts/conf/web.xml
Configure the node with the child nodes listed below:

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
# vmon-cli --restart sts
```

## 1.22 VCST-70-000022 The Security Token Service must set the welcome-file node to a default web page. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-sso/vmware-sts/conf/web.xml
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
# vmon-cli --restart sts
```

## 1.23 VCST-70-000023 The Security Token Service must not show directory listings. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-sso/vmware-sts/conf/web.xml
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
# vmon-cli --restart sts
```

## 1.24 VCST-70-000024 The Security Token Service must be configured to not show error reports. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-sso/vmware-sts/conf/server.xml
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
# vmon-cli --restart sts
```

## 1.25 VCST-70-000025 The Security Token Service must not enable support for TRACE requests. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-sso/vmware-sts/conf/server.xml
Locate and remove the 'allowTrace="true"' setting.
Restart the service with the following command:

```text
# vmon-cli --restart sts
```

## 1.26 VCST-70-000026 The Security Token Service must have the debug option disabled. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-sso/vmware-sts/conf/web.xml
Navigate to all nodes that are not set to "0".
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
# vmon-cli --restart sts
```

## 1.27 VCST-70-000028 The Security Token Service must be configured with the appropriate ports. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-sso/vmware-sts/conf/catalina.properties
Navigate to the ports specification section.
Set the Security Token Service port specifications according to the following list:

```text
bio-custom.http.port=7080
bio-custom.https.port=8443
bio-ssl-clientauth.https.port=3128
bio-ssl-localhost.https.port=7444
```

Restart the service with the following command:

```text
# vmon-cli --restart sts
```

## 1.28 VCST-70-000029 The Security Token Service must disable the shutdown port. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-sso/vmware-sts/conf/catalina.properties
Add or modify the following setting:
base.shutdown.port=-1
Restart the service with the following command:

```text
# vmon-cli --restart sts
```

## 1.29 VCST-70-000030 The Security Token Service must set the secure flag for cookies. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-sso/vmware-sts/conf/web.xml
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
# vmon-cli --restart sts
```

## 1.30 VCST-70-000031 The Security Token Service default servlet must be set to "readonly". (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-sso/vmware-sts/conf/web.xml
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
# vmon-cli --restart sts
```

## 1.31 VCST-70-000050 Security Token Service log data and records must be backed up onto a different system or media. (Manual)

Level: CAT II

Navigate to and open:
/etc/vmware-syslog/vmware-services-sso-services.conf
Create the file if it does not exist.
Set the contents of the file as follows:

```text
#vmidentity logs
input(type="imfile"
      File="/var/log/vmware/sso/activedirectoryservice.log"
      Tag="activedirectoryservice"
      PersistStateInterval="200"
      Severity="info"
      startmsg.regex="^[[:digit:]]{4}-[[:digit:]]{1,2}-[[:digit:]]{1,2}T[[:digit:]]{1,2}:[[:digit:]]{1,2}:[[:digit:]]{1,2}.[[:digit:]]{0,3}Z"
      Facility="local0")
input(type="imfile"
      File="/var/log/vmware/sso/lookupsvc-init.log"
      Tag="ssolookupsvc-init"
      PersistStateInterval="200"
      Severity="info"
      startmsg.regex="^[[:digit:]]{4}-[[:digit:]]{1,2}-[[:digit:]]{1,2}T[[:digit:]]{1,2}:[[:digit:]]{1,2}:[[:digit:]]{1,2}.[[:digit:]]{0,3}Z"
      Facility="local0")
input(type="imfile"
      File="/var/log/vmware/sso/openidconnect.log"
      Tag="openidconnect"
      PersistStateInterval="200"
      Severity="info"
      startmsg.regex="^[[:digit:]]{4}-[[:digit:]]{1,2}-[[:digit:]]{1,2}T[[:digit:]]{1,2}:[[:digit:]]{1,2}:[[:digit:]]{1,2}.[[:digit:]]{0,3}Z"
      Facility="local0")
input(type="imfile"
      File="/var/log/vmware/sso/ssoAdminServer.log"
      Tag="ssoadminserver"
      PersistStateInterval="200"
      Severity="info"
      startmsg.regex="^[[:digit:]]{4}-[[:digit:]]{1,2}-[[:digit:]]{1,2}T[[:digit:]]{1,2}:[[:digit:]]{1,2}:[[:digit:]]{1,2}.[[:digit:]]{0,3}Z"
      Facility="local0")
input(type="imfile"
      File="/var/log/vmware/sso/svcaccountmgmt.log"
      Tag="svcaccountmgmt"
      PersistStateInterval="200"
      Severity="info"
      startmsg.regex="^[[:digit:]]{4}-[[:digit:]]{1,2}-[[:digit:]]{1,2}T[[:digit:]]{1,2}:[[:digit:]]{1,2}:[[:digit:]]{1,2}.[[:digit:]]{0,3}Z"
      Facility="local0")
input(type="imfile"
      File="/var/log/vmware/sso/tokenservice.log"
      Tag="tokenservice"
      PersistStateInterval="200"
      Severity="info"
      startmsg.regex="^[[:digit:]]{4}-[[:digit:]]{1,2}-[[:digit:]]{1,2}T[[:digit:]]{1,2}:[[:digit:]]{1,2}:[[:digit:]]{1,2}.[[:digit:]]{0,3}Z"
      Facility="local0")
#sts health log
input(type="imfile"
      File="/var/log/vmware/sso/sts-health-status.log.*"
      Tag="sts-health-status"
      PersistStateInterval="200"
      Severity="info"
      startmsg.regex="^[[:digit:]]{4}-[[:digit:]]{1,2}-[[:digit:]]{1,2} [[:digit:]]{1,2}:[[:digit:]]{1,2}:[[:digit:]]{1,2},[[:digit:]]{0,4}"
      Facility="local0")
#sts runtime log
input(type="imfile"
      File="/var/log/vmware/sso/sts-runtime.log.*"
      Tag="sts-runtime"
      PersistStateInterval="200"
      Severity="info"
      Facility="local0")
#gclogFile.0.current log
input(type="imfile"
      File="/var/log/vmware/sso/gclogFile.*.current"
      Tag="gclog"
      PersistStateInterval="200"
      Severity="info"
      startmsg.regex="^[[:digit:]]{4}-[[:digit:]]{1,2}-[[:digit:]]{1,2}T[[:digit:]]{1,2}:[[:digit:]]{1,2}:[[:digit:]]{1,2}.[[:digit:]]{0,3}+[[:digit:]]{0,4}"
      Facility="local0")
#tomcat log
input(type="imfile"
      File="/var/log/vmware/sso/tomcat/localhost_access.log"
      Tag="sso-tomcat"
      PersistStateInterval="200"
      Severity="info"
      Facility="local0")
#vmdir log
input(type="imfile"
      File="/var/log/vmware/vmdir/*.log"
      Tag="vmdir"
      PersistStateInterval="200"
      Severity="info"
      Facility="local0")
#vmafd log
input(type="imfile"
      File="/var/log/vmware/vmafd/*.log"
      Tag="vmafd"
      PersistStateInterval="200"
      Severity="info"
      Facility="local0")
```
