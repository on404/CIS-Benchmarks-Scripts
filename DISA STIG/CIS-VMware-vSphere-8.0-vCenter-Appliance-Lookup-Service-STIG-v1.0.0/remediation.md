# Remediation steps - CIS VMware vSphere 8.0 vCenter Appliance Lookup Service STIG Benchmark v1.0.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 VCLU-80-000001 The vCenter Lookup service must limit the number of maximum concurrent connections permitted. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-lookupsvc/conf/server.xml
Navigate to the \<Executor\> node with the name of tomcatThreadPool and configure
with the value "maxThreads="300"".
Note: The \<Executor\> node should be configured similar to the following:
\<Executor maxThreads="300"
minSpareThreads="50"
name="tomcatThreadPool"
namePrefix="tomcat-http--"/\>
Restart the service with the following command:
vmon-cli --restart lookupsvc

## 1.2 VCLU-80-000005 The vCenter Lookup service cookies must have secure flag set. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-lookupsvc/conf/web.xml
Navigate to the node and configure the setting as follows:
Restart the service with the following command:
vmon-cli --restart lookupsvc

## 1.3 VCLU-80-000013 The vCenter Lookup service must initiate session logging upon startup. (Manual)

Level: CAT II

Navigate to and open:
/etc/vmware/vmware-vmon/svcCfgfiles/lookupsvc.json
Below the last line of the "PreStartCommandArg" block, add the following line:
"StreamRedirectFile":
"%VMWARE_LOG_DIR%/vmware/lookupsvc/lookupsvc_stream.log",
Restart the service with the following command:
vmon-cli --restart lookupsvc

## 1.4 VCLU-80-000014 The vCenter Lookup service must produce log records containing sufficient information regarding event details. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-lookupsvc/conf/server.xml
Inside the \<Host\> node, find the "AccessLogValve" \<Valve\> node and replace the
"pattern" element as follows:
pattern="%t %I [Request] "%{User-Agent}i" %{X-Forwarded-For}i/%h:%{remote}p %l
%u to local %{local}p - "%r" %H %m %U%q [Response] %s - %b bytes [Perf] process
%Dms / commit %Fms / conn [%X]"
Restart the service with the following command:
vmon-cli --restart lookupsvc

## 1.5 VCLU-80-000025 The vCenter Lookup service logs folder permissions must be set correctly. (Manual)

Level: CAT II

At the command prompt, run the following commands:
chmod o-w
chown lookupsvc:lookupsvc
Note: Substitute with the listed file.

## 1.6 VCLU-80-000034 The vCenter Lookup service must limit privileges for creating or modifying hosted application shared files. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-lookupsvc/conf/server.xml
Navigate to the \<Server\> node and add or update the
"org.apache.catalina.security.SecurityListener" as follows:
Restart the service with the following command:
vmon-cli --restart lookupsvc

## 1.7 VCLU-80-000036 The vCenter Lookup service must disable stack tracing. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-lookupsvc/conf/server.xml
Navigate to and locate:
'allowTrace="true"'
Remove the 'allowTrace="true"' setting.
Note: If "allowTrace" is not present, it defaults to "false".
Restart the service with the following command:
vmon-cli --restart lookupsvc

## 1.8 VCLU-80-000037 The vCenter Lookup service must be configured to use a specified IP address and port. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-lookupsvc/conf/server.xml
Navigate to the \<Connector\> node and configure the port and address as follows:
port="${bio-custom.http.port}"
address="localhost"
Restart the service with the following command:
vmon-cli --restart lookupsvc

## 1.9 VCLU-80-000057 The vCenter Lookup service must be configured to limit data exposure between applications. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-lookupsvc/conf/catalina.properties
Update or remove the following line:
org.apache.catalina.connector.RECYCLE_FACADES=true
Restart the service with the following command:
vmon-cli --restart lookupsvc

## 1.10 VCLU-80-000062 The vCenter Lookup service must be configured to fail to a known safe state if system initialization fails. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-lookupsvc/conf/catalina.properties
Add or change the following line:
org.apache.catalina.startup.EXIT_ON_INIT_FAILURE=true
Restart the service with the following command:
vmon-cli --restart lookupsvc

## 1.11 VCLU-80-000065 The vCenter Lookup service must set URIEncoding to UTF-8. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-lookupsvc/conf/server.xml
Configure the \<Connector\> node with the value:
URIEncoding="UTF-8"
Restart the service with the following command:
vmon-cli --restart lookupsvc

## 1.12 VCLU-80-000067 The vCenter Lookup service "ErrorReportValve showServerInfo" must be set to "false". (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-lookupsvc/conf/server.xml
Locate the following Host block:
\<Host ...\>
...
\</Host\>
Inside this block, add or update the following on a new line:
Restart the service with the following command:
vmon-cli --restart lookupsvc

## 1.13 VCLU-80-000081 The vCenter Lookup service must offload log records onto a different system or media from the system being logged. (Manual)

Level: CAT II

Navigate to and open:
/etc/vmware-syslog/vmware-services-lookupsvc.conf
Create the file if it does not exist.
Set the contents of the file as follows:
catalina
input(type="imfile"
File="/var/log/vmware/lookupsvc/tomcat/catalina..log"
Tag="lookupsvc-tc-catalina"
Severity="info"
Facility="local0")
localhost
input(type="imfile"
File="/var/log/vmware/lookupsvc/tomcat/localhost..log"
Tag="lookupsvc-tc-localhost"
Severity="info"
Facility="local0")
localhost_access_log
input(type="imfile"
File="/var/log/vmware/lookupsvc/tomcat/localhost_access.log"
Tag="lookupsvc-localhost_access"
Severity="info"
Facility="local0")
lookupsvc-init
input(type="imfile"
File="/var/log/vmware/lookupsvc/lookupsvc-init.log"
Tag="lookupsvc-init"
Severity="info"
Facility="local0")
prestart
input(type="imfile"
File="/var/log/vmware/lookupsvc/lookupsvc-prestart.log"
Tag="lookupsvc-prestart"
Severity="info"
Facility="local0")
health
input(type="imfile"
File="/var/log/vmware/lookupsvc/lookupsvc-health.log"
Tag="lookupsvc-health"
Severity="info"
Facility="local0")
lookupserver-default
input(type="imfile"
File="/var/log/vmware/lookupsvc/lookupserver-default.log"
Tag="lookupsvc-lookupserver-default"
Severity="info"
Facility="local0")
lookupsvc_stream.log.std
input(type="imfile"
File="/var/log/vmware/lookupsvc/lookupsvc_stream.log.std*"
Tag="lookupsvc-std"
Severity="info"
Facility="local0")
ls-gc
input(type="imfile"
File="/var/log/vmware/lookupsvc/vmware-lookupsvc-gc.log.*.current"
Tag="lookupsvc-gc"
Severity="info"
Facility="local0")

## 1.14 VCLU-80-000070 The vCenter Lookup service must set an inactive timeout for sessions. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-lookupsvc/conf/web.xml
Navigate to the node and configure the as follows:
Restart the service with the following command:
vmon-cli --restart lookupsvc

## 1.15 VCLU-80-000124 The vCenter Lookup service must enable "STRICT_SERVLET_COMPLIANCE". (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-lookupsvc/conf/catalina.properties
Add or change the following line:
org.apache.catalina.STRICT_SERVLET_COMPLIANCE=true
Restart the service with the following command:
vmon-cli --restart lookupsvc

## 1.16 VCLU-80-000125 The vCenter Lookup service must limit the amount of time that each Transmission Control Protocol (TCP) connection is kept alive. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-lookupsvc/conf/server.xml
Configure the \<Connector\> node with the value:
connectionTimeout="60000"
Restart the service with the following command:
vmon-cli --restart lookupsvc

## 1.17 VCLU-80-000126 The vCenter Lookup service must limit the number of times that each Transmission Control Protocol (TCP) connection is kept alive. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-lookupsvc/conf/server.xml
Configure the \<Connector\> node with the value:
maxKeepAliveRequests="50"
Restart the service with the following command:
vmon-cli --restart lookupsvc

## 1.18 VCLU-80-000127 The vCenter Lookup service must configure the "setCharacterEncodingFilter" filter. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-lookupsvc/conf/web.xml
Configure the node with the child nodes listed below:
Restart the service with the following command:
vmon-cli --restart lookupsvc

## 1.19 VCLU-80-000129 The vCenter Lookup service cookies must have "http-only" flag set. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-lookupsvc/conf/web.xml
Navigate to the node and configure the as follows:
Restart the service with the following command:
vmon-cli --restart lookupsvc

## 1.20 VCLU-80-000130 The vCenter Lookup service DefaultServlet must be set to "readonly" for "PUT" and "DELETE" commands. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-lookupsvc/conf/web.xml
Navigate to the ///org.apache.catalina.servlets.DefaultServlet/ node and remove the
following node:
Restart the service with the following command:
vmon-cli --restart lookupsvc

## 1.21 VCLU-80-000134 The vCenter Lookup service shutdown port must be disabled. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-lookupsvc/conf/catalina.properties
Add or modify the setting "base.shutdown.port=-1" in the "catalina.properties" file.
Navigate to and open:
/usr/lib/vmware-lookupsvc/conf/server.xml
Configure the \<Server\> node with the value:
port="${base.shutdown.port}"
Restart the service with the following command:
vmon-cli --restart lookupsvc

## 1.22 VCLU-80-000136 The vCenter Lookup service debug parameter must be disabled. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-lookupsvc/conf/web.xml
Navigate to all nodes that are not set to "0".
Set the to "0" in all debug nodes.
Note: The debug setting should look like the following:
Restart the service with the following command:
vmon-cli --restart lookupsvc

## 1.23 VCLU-80-000137 The vCenter Lookup service directory listings parameter must be disabled. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-lookupsvc/conf/web.xml
Find and remove the entire block returned in the check.
Example:
Restart the service with the following command:
vmon-cli --restart lookupsvc

## 1.24 VCLU-80-000138 The vCenter Lookup service deployXML attribute must be disabled. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-lookupsvc/conf/server.xml
Navigate to the \<Host\> node and configure with the value "deployXML="false"".
Restart the service with the following command:
vmon-cli --restart lookupsvc

## 1.25 VCLU-80-000139 The vCenter Lookup service must have Autodeploy disabled. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-lookupsvc/conf/server.xml
Navigate to the \<Host\> node and configure with the value "autoDeploy="false"".
Restart the service with the following command:
vmon-cli --restart lookupsvc

## 1.26 VCLU-80-000140 The vCenter Lookup service xpoweredBy attribute must be disabled. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-lookupsvc/conf/server.xml
Navigate to the \<Connector\> node and remove the "xpoweredBy" attribute.
Restart the service with the following command:
vmon-cli --restart lookupsvc

## 1.27 VCLU-80-000141 The vCenter Lookup service example applications must be removed. (Manual)

Level: CAT II

At the command prompt, run the following command:
rm -rf /var/opt/apache-tomcat/webapps/examples

## 1.28 VCLU-80-000142 The vCenter Lookup service default ROOT web application must be removed. (Manual)

Level: CAT II

At the command prompt, run the following command:
rm -rf /var/opt/apache-tomcat/webapps/ROOT/*

## 1.29 VCLU-80-000143 The vCenter Lookup service default documentation must be removed. (Manual)

Level: CAT II

At the command prompt, run the following command:
rm -rf /var/opt/apache-tomcat/webapps/docs

## 1.30 VCLU-80-000144 The vCenter Lookup service files must have permissions in an out-of-the-box state. (Manual)

Level: CAT II

At the command prompt, run the following commands:
chmod o-w
chown root:root
Note: Substitute with the listed file.

## 1.31 VCLU-80-000151 The vCenter Lookup service must disable "ALLOW_BACKSLASH". (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-lookupsvc/conf/catalina.properties
Update or remove the following line:
org.apache.catalina.connector.ALLOW_BACKSLASH=false
Restart the service with the following command:
vmon-cli --restart lookupsvc

## 1.32 VCLU-80-000152 The vCenter Lookup service must enable "ENFORCE_ENCODING_IN_GET_WRITER". (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-lookupsvc/conf/catalina.properties
Update or remove the following line:
org.apache.catalina.connector.response.ENFORCE_ENCODING_IN_GET_WRITER=tr
ue
Restart the service with the following command:
vmon-cli --restart lookupsvc

## 1.33 VCLU-80-000154 The vCenter Lookup service manager webapp must be removed. (Manual)

Level: CAT II

At the command prompt, run the following command:
rm -rf /var/opt/apache-tomcat/webapps/manager

## 1.34 VCLU-80-000155 The vCenter Lookup service host-manager webapp must be removed. (Manual)

Level: CAT II

At the command prompt, run the following command:
rm -rf /var/opt/apache-tomcat/webapps/host-manager
