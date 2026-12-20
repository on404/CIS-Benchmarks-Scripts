# Remediation steps - CIS VMware vSphere 8.0 vCenter Appliance Perfcharts STIG Benchmark v1.0.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 VCPF-80-000001 The vCenter Perfcharts service must limit the number of maximum concurrent connections permitted. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-perfcharts/tc-instance/conf/server.xml
Navigate to the \<Executor\> node with the name of tomcatThreadPool and configure
with the value "maxThreads="300"".
Note: The \<Executor\> node should be configured similar to the following:
\<Executor maxThreads="300"
minSpareThreads="50"
name="tomcatThreadPool"
namePrefix="tomcat-http--"/\>
Restart the service with the following command:
vmon-cli --restart perfcharts

## 1.2 VCPF-80-000005 The vCenter Perfcharts service cookies must have secure flag set. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-perfcharts/tc-instance/webapps/statsreport/WEB-INF/web.xml
Navigate to the node and configure the setting as follows:
Restart the service with the following command:
vmon-cli --restart perfcharts

## 1.3 VCPF-80-000013 The vCenter Perfcharts service must initiate session logging upon startup. (Manual)

Level: CAT II

Navigate to and open:
/etc/vmware/vmware-vmon/svcCfgfiles/perfcharts.json
Below the last line of the "PreStartCommandArg" block, add the following line:
"StreamRedirectFile" : "%VMWARE_LOG_DIR%/vmware/perfcharts/vmware-
perfcharts-runtime.log",
Restart the service with the following command:
vmon-cli --restart perfcharts

## 1.4 VCPF-80-000014 The vCenter Perfcharts service must produce log records containing sufficient information regarding event details. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-perfcharts/tc-instance/conf/server.xml
Inside the \<Host\> node, find the "AccessLogValve" \<Valve\> node and replace the
"pattern" element as follows:
pattern="%h %{X-Forwarded-For}i %l %u %t "%r" %s %b "%{User-Agent}i""
Restart the service with the following command:
vmon-cli --restart perfcharts

## 1.5 VCPF-80-000025 The vCenter Perfcharts service logs folder permissions must be set correctly. (Manual)

Level: CAT II

At the command prompt, run the following commands:
chmod o-w
chown perfcharts:users
Note: Substitute with the listed file.

## 1.6 VCPF-80-000034 The vCenter Perfcharts service must limit privileges for creating or modifying hosted application shared files. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-perfcharts/tc-instance/conf/server.xml
Navigate to the \<Server\> node and add or update the
"org.apache.catalina.security.SecurityListener" as follows:
Restart the service with the following command:
vmon-cli --restart perfcharts

## 1.7 VCPF-80-000036 The vCenter Perfcharts service must disable stack tracing. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-perfcharts/tc-instance/conf/server.xml
Navigate to and locate:
'allowTrace="true"'
Remove the 'allowTrace="true"' setting.
Note: If "allowTrace" is not present, it defaults to "false".
Restart the service with the following command:
vmon-cli --restart perfcharts

## 1.8 VCPF-80-000037 The vCenter Perfcharts service must be configured to use a specified IP address and port. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-perfcharts/tc-instance/conf/server.xml
Navigate to the \<Connector\> node and configure the port and address as follows.
port="${bio.http.port}"
address="localhost"
Restart the service with the following command:
vmon-cli --restart perfcharts

## 1.9 VCPF-80-000057 The vCenter Perfcharts service must be configured to limit data exposure between applications. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-perfcharts/tc-instance/conf/catalina.properties
Update or remove the following line:
org.apache.catalina.connector.RECYCLE_FACADES=true
Restart the service with the following command:
vmon-cli --restart perfcharts

## 1.10 VCPF-80-000062 The vCenter Perfcharts service must be configured to fail to a known safe state if system initialization fails. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-perfcharts/tc-instance/conf/catalina.properties
Add or change the following line:
org.apache.catalina.startup.EXIT_ON_INIT_FAILURE=true
Restart the service with the following command:
vmon-cli --restart perfcharts

## 1.11 VCPF-80-000065 The vCenter Perfcharts service must set URIEncoding to UTF-8. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-perfcharts/tc-instance/conf/server.xml
Configure the \<Connector\> node with the value:
URIEncoding="UTF-8"
Restart the service with the following command:
vmon-cli --restart perfcharts

## 1.12 VCPF-80-000067 The vCenter Perfcharts service "ErrorReportValve showServerInfo" must be set to "false". (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-perfcharts/tc-instance/conf/server.xml
Locate the following Host block:
\<Host ...\>
...
\</Host\>
Inside this block, add or update the following on a new line:
Restart the service with the following command:
vmon-cli --restart perfcharts

## 1.13 VCPF-80-000070 The vCenter Perfcharts service must set an inactive timeout for sessions. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-perfcharts/tc-instance/webapps/statsreport/WEB-INF/web.xml
Navigate to the node and configure the as follows:
Restart the service with the following command:
vmon-cli --restart perfcharts

## 1.14 VCPF-80-000081 The vCenter Perfcharts service must offload log records onto a different system or media from the system being logged. (Manual)

Level: CAT II

Navigate to and open:
/etc/vmware-syslog/vmware-services-perfcharts.conf
Create the file if it does not exist.
Set the contents of the file as follows:
stats
input(type="imfile"
File="/var/log/vmware/perfcharts/stats.log"
Tag="perfcharts-stats"
Severity="info"
Facility="local0")
localhost_access_log
input(type="imfile"
File="/var/log/vmware/perfcharts/localhost_access_log.txt"
Tag="perfcharts-localhost_access"
Severity="info"
Facility="local0")
vmware-perfcharts-gc.log
input(type="imfile"
File="/var/log/vmware/perfcharts/vmware-perfcharts-gc.log..current"
Tag="perfcharts-gc"
Severity="info"
Facility="local0")
vmware-perfcharts-runtime.log
input(type="imfile"
File="/var/log/vmware/perfcharts/vmware-perfcharts-runtime.log.std"
Tag="perfcharts-runtime"
Severity="info"
Facility="local0")
tomcat/catalina_log
input(type="imfile"
File="/var/log/vmware/perfcharts/tomcat/catalina..log"
Tag="perfcharts-tomcat-catalina"
Severity="info"
Facility="local0")
tomcat/localhost_log
input(type="imfile"
File="/var/log/vmware/perfcharts/tomcat/localhost..log"
Tag="perfcharts-tomcat-localhost"
Severity="info"
Facility="local0")

## 1.15 VCPF-80-000124 The vCenter Perfcharts service must enable "STRICT_SERVLET_COMPLIANCE". (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-perfcharts/tc-instance/conf/catalina.properties
Add or change the following line:
org.apache.catalina.STRICT_SERVLET_COMPLIANCE=true
Restart the service with the following command:
vmon-cli --restart perfcharts

## 1.16 VCPF-80-000125 The vCenter Perfcharts service must limit the amount of time that each Transmission Control Protocol (TCP) connection is kept alive. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-perfcharts/tc-instance/conf/server.xml
Configure the \<Connector\> node with the value:
connectionTimeout="20000"
Restart the service with the following command:
vmon-cli --restart perfcharts

## 1.17 VCPF-80-000126 The vCenter Perfcharts service must limit the number of times that each Transmission Control Protocol (TCP) connection is kept alive. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-perfcharts/tc-instance/conf/server.xml
Configure the \<Connector\> node with the value:
maxKeepAliveRequests="15"
Restart the service with the following command:
vmon-cli --restart perfcharts

## 1.18 VCPF-80-000127 The vCenter Perfcharts service must configure the "setCharacterEncodingFilter" filter. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-perfcharts/tc-instance/webapps/statsreport/WEB-INF/web.xml
Configure the node with the child nodes listed below:
Restart the service with the following command:
vmon-cli --restart perfcharts

## 1.19 VCPF-80-000129 The vCenter Perfcharts service cookies must have "http-only" flag set. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-perfcharts/tc-instance/webapps/statsreport/WEB-INF/web.xml
Navigate to the node and configure the as follows:
Restart the service with the following command:
vmon-cli --restart perfcharts

## 1.20 VCPF-80-000130 The vCenter Perfcharts service DefaultServlet must be set to "readonly" for "PUT" and "DELETE" commands. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-perfcharts/tc-instance/webapps/statsreport/WEB-INF/web.xml
Navigate to the ///org.apache.catalina.servlets.DefaultServlet/ node and remove the
following node:
Restart the service with the following command:
vmon-cli --restart perfcharts

## 1.21 VCPF-80-000134 The vCenter Perfcharts service shutdown port must be disabled. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-perfcharts/tc-instance/conf/catalina.properties
Add or modify the setting "base.shutdown.port=-1" in the "catalina.properties" file.
Navigate to and open:
/usr/lib/vmware-perfcharts/tc-instance/conf/server.xml
Configure the \<Server\> node with the value:
port="${base.shutdown.port}"
Restart the service with the following command:
vmon-cli --restart perfcharts

## 1.22 VCPF-80-000136 The vCenter Perfcharts service debug parameter must be disabled. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-perfcharts/tc-instance/webapps/statsreport/WEB-INF/web.xml
Navigate to all nodes that are not set to "0".
Set the to "0" in all debug nodes.
Note: The debug setting should look like the following:
Restart the service with the following command:
vmon-cli --restart perfcharts

## 1.23 VCPF-80-000137 The vCenter Perfcharts service directory listings parameter must be disabled. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-perfcharts/tc-instance/webapps/statsreport/WEB-INF/web.xml
Find and remove the entire block returned in the check.
Example:
Restart the service with the following command:
vmon-cli --restart perfcharts

## 1.24 VCPF-80-000138 The vCenter Perfcharts service deployXML attribute must be disabled. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-perfcharts/tc-instance/conf/server.xml
Navigate to the \<Host\> node and configure with the value "deployXML="false"".
Restart the service with the following command:
vmon-cli --restart perfcharts

## 1.25 VCPF-80-000139 The vCenter Perfcharts service must have Autodeploy disabled. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-perfcharts/tc-instance/conf/server.xml
Navigate to the \<Host\> node and configure with the value "autoDeploy="false"".
Restart the service with the following command:
vmon-cli --restart perfcharts

## 1.26 VCPF-80-000141 The vCenter Perfcharts service example applications must be removed. (Manual)

Level: CAT II

At the command prompt, run the following command:
rm -rf /usr/lib/vmware-perfcharts/tc-instance/webapps/examples

## 1.27 VCPF-80-000140 The vCenter Perfcharts service xpoweredBy attribute must be disabled. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-perfcharts/tc-instance/conf/server.xml
Navigate to the \<Connector\> node and remove the "xpoweredBy" attribute.
Restart the service with the following command:
vmon-cli --restart perfcharts

## 1.28 VCPF-80-000140 The vCenter Perfcharts service xpoweredBy attribute must be disabled. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-perfcharts/tc-instance/conf/server.xml
Navigate to the \<Connector\> node and remove the "xpoweredBy" attribute.
Restart the service with the following command:
vmon-cli --restart perfcharts

## 1.29 VCPF-80-000143 The vCenter Perfcharts service default documentation must be removed. (Manual)

Level: CAT II

At the command prompt, run the following command:
rm -rf /usr/lib/vmware-perfcharts/tc-instance/webapps/docs

## 1.30 VCPF-80-000144 The vCenter Perfcharts service files must have permissions in an out-of-the-box state. (Manual)

Level: CAT II

At the command prompt, run the following commands:
chmod o-w
chown root:root
Note: Substitute with the listed file.

## 1.31 VCPF-80-000151 The vCenter Perfcharts service must disable "ALLOW_BACKSLASH". (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-perfcharts/tc-instance/conf/catalina.properties
Update or remove the following line:
org.apache.catalina.connector.ALLOW_BACKSLASH=false
Restart the service with the following command:
vmon-cli --restart perfcharts

## 1.32 VCPF-80-000152 The vCenter Perfcharts service must enable "ENFORCE_ENCODING_IN_GET_WRITER". (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-perfcharts/tc-instance/conf/catalina.properties
Update or remove the following line:
org.apache.catalina.connector.response.ENFORCE_ENCODING_IN_GET_WRITER=tr
ue
Restart the service with the following command:
vmon-cli --restart perfcharts

## 1.33 VCPF-80-000154 The vCenter Perfcharts service manager webapp must be removed. (Manual)

Level: CAT II

At the command prompt, run the following command:
rm -rf /usr/lib/vmware-perfcharts/tc-instance/webapps/manager

## 1.34 VCPF-80-000155 The vCenter Perfcharts service host-manager webapp must be removed. (Manual)

Level: CAT II

At the command prompt, run the following command:
rm -rf /usr/lib/vmware-perfcharts/tc-instance/webapps/host-manager
