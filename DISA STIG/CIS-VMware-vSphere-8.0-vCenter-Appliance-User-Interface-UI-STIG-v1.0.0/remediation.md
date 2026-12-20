# Remediation steps - CIS VMware vSphere 8.0 vCenter Appliance User Interface (UI) STIG Benchmark v1.0.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 VCUI-80-000001 The vCenter UI service must limit the number of maximum concurrent connections permitted. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-vsphere-ui/server/conf/server.xml
Navigate to the \<Connector\> node and configure with the value "maxThreads="800"".
Restart the service with the following command:
vmon-cli --restart vsphere-ui

## 1.2 VCUI-80-000005 The vCenter UI service cookies must have secure flag set. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-vsphere-ui/server/conf/web.xml
Navigate to the node and configure the setting as follows:
Restart the service with the following command:
vmon-cli --restart vsphere-ui

## 1.3 VCUI-80-000013 The vCenter UI service must initiate session logging upon startup. (Manual)

Level: CAT II

Navigate to and open:
/etc/vmware/vmware-vmon/svcCfgfiles/vsphere-ui.json
Below the last line of the "PreStartCommandArg" block, add the following line:
"StreamRedirectFile" : "%VMWARE_LOG_DIR%/vmware/vsphere-ui/logs/vsphere-ui-
runtime.log",
Restart the service with the following command:
vmon-cli --restart vsphere-ui

## 1.4 VCUI-80-000014 The vCenter UI service must produce log records containing sufficient information regarding event details. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-vsphere-ui/server/conf/server.xml
Inside the \<Host\> node, find the "AccessLogValve" \<Valve\> node and replace the
"pattern" element as follows:
pattern="%h %{x-forwarded-for}i %l %u %t "%r" %s %b %{hashedClientId}s
%{hashedRequestId}r %I %D"
Restart the service with the following command:
vmon-cli --restart vsphere-ui

## 1.5 VCUI-80-000025 The vCenter UI service must protect logs from unauthorized access. (Manual)

Level: CAT II

At the command prompt, run the following commands:
chmod o-w chown vsphere-ui:users
Note: Substitute with the listed file.

## 1.6 VCUI-80-000034 The vCenter UI service must limit privileges for creating or modifying hosted application shared files. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-vsphere-ui/server/conf/server.xml
Navigate to the \<Server\> node and add or update the
"org.apache.catalina.security.SecurityListener" as follows:
Restart the service with the following command:
vmon-cli --restart vsphere-ui

## 1.7 VCUI-80-000036 The vCenter UI service must disable stack tracing. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-vsphere-ui/server/conf/server.xml
Navigate to and locate:
'allowTrace="true"'
Remove the 'allowTrace="true"' setting.
Note: If "allowTrace" is not present, it defaults to false.
Restart the service with the following command:
vmon-cli --restart vsphere-ui

## 1.8 VCUI-80-000037 The vCenter UI service must be configured to use a specified IP address and port. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-vsphere-ui/server/conf/server.xml
Navigate to the \<Connector\> node and configure the port and address as follows.
port="${http.port}" address="localhost"
Restart the service with the following command:
vmon-cli --restart vsphere-ui

## 1.9 VCUI-80-000057 The vCenter UI service must be configured to limit data exposure between applications. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-vsphere-ui/server/conf/catalina.properties
Update or remove the following line:
org.apache.catalina.connector.RECYCLE_FACADES=true
Restart the service with the following command:
vmon-cli --restart vsphere-ui

## 1.10 VCUI-80-000065 The vCenter UI service must set URIEncoding to UTF-8. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-vsphere-ui/server/conf/server.xml
Configure the \<Connector\> node with the value:
URIEncoding="UTF-8"
Restart the service with the following command:
vmon-cli --restart vsphere-ui

## 1.11 VCUI-80-000062 The vCenter UI service must be configured to fail to a known safe state if system initialization fails. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-vsphere-ui/server/conf/catalina.properties
Add or change the following line:
org.apache.catalina.startup.EXIT_ON_INIT_FAILURE=true
Restart the service with the following command:
vmon-cli --restart vsphere-ui

## 1.12 VCUI-80-000067 The vCenter UI service "ErrorReportValve showServerInfo" must be set to "false". (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-vsphere-ui/server/conf/server.xml
Locate the following Host block:
\<Host ...\> ... \</Host\>
Inside this block, add or update the following on a new line:
Restart the service with the following command:
vmon-cli --restart vsphere-ui

## 1.13 VCUI-80-000070 The vCenter UI service must set an inactive timeout for sessions. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-vsphere-ui/server/conf/web.xml
Navigate to the node and configure the as follows:
Restart the service with the following command:
vmon-cli --restart vsphere-ui

## 1.14 VCUI-80-000081 The vCenter UI service must offload log records onto a different system or media from the system being logged. (Manual)

Level: CAT II

Navigate to and open:
vmware-services-vsphere-ui.conf
Create the file if it does not exist.
Set the contents of the file as follows:
vsphere-ui main log input(type="imfile" File="/var/log/vmware/vsphere-
ui/logs/vsphere_client_virgo.log" Tag="ui-main" Severity="info" Facility="local0")
vsphere-ui change log input(type="imfile" File="/var/log/vmware/vsphere-
ui/logs/changelog.log" Tag="ui-changelog" Severity="info" Facility="local0") vsphere-ui
dataservice log input(type="imfile" File="/var/log/vmware/vsphere-
ui/logs/dataservice.log" Tag="ui-dataservice" Severity="info" Facility="local0") vsphere-
ui apigw log input(type="imfile" File="/var/log/vmware/vsphere-ui/logs/apigw.log"
Tag="ui-apigw" Severity="info" Facility="local0") vsphere-ui equinox log
input(type="imfile" File="/var/log/vmware/vsphere-ui/logs/equinox.log" Tag="ui-equinox"
Severity="info" Facility="local0") vsphere-ui event log input(type="imfile"
File="/var/log/vmware/vsphere-ui/logs/eventlog.log" Tag="ui-eventlog" Severity="info"
Facility="local0") vsphere-ui op id log input(type="imfile" File="/var/log/vmware/vsphere-
ui/logs/opId.log" Tag="ui-opid" Severity="info" Facility="local0") vsphere-ui performance
audit log input(type="imfile" File="/var/log/vmware/vsphere-
ui/logs/performanceAudit.log" Tag="ui-performanceAudit" Severity="info"
Facility="local0") vsphere-ui plugin-medic log input(type="imfile"
File="/var/log/vmware/vsphere-ui/logs/plugin-medic.log" Tag="ui-plugin-medic"
Severity="info" Facility="local0") vsphere-ui threadmonitor log input(type="imfile"
File="/var/log/vmware/vsphere-ui/logs/threadmonitor.log" Tag="ui-threadmonitor"
Severity="info" Facility="local0") vsphere-ui threadpools log input(type="imfile"
File="/var/log/vmware/vsphere-ui/logs/threadpools.log" Tag="ui-threadpools"
Severity="info" Facility="local0") vsphere-ui vspheremessaging log input(type="imfile"
File="/var/log/vmware/vsphere-ui/logs/vspheremessaging.log" Tag="ui-
vspheremessaging" Severity="info" Facility="local0") vsphere-ui rpm log
input(type="imfile" File="/var/log/vmware/vsphere-ui/logs/vsphere-ui-rpm.log" Tag="ui-
rpm" Severity="info" Facility="local0") vsphere-ui runtime log stdout input(type="imfile"
File="/var/log/vmware/vsphere-ui/logs/vsphere-ui-runtime.log*" Tag="ui-runtime-stdout"
Severity="info" Facility="local0") vsphere-ui runtime log stderr input(type="imfile"
File="/var/log/vmware/vsphere-ui/logs/vsphere-ui-runtime.log*" Tag="ui-runtime-stderr"
Severity="info" Facility="local0") vsphere-ui access log input(type="imfile"
File="/var/log/vmware/vsphere-ui/logs/access/localhost_access_log.txt" Tag="ui-
access" Severity="info" Facility="local0") vsphere-ui gc log input(type="imfile"
File="/var/log/vmware/vsphere-ui/vsphere-ui-gc*" Tag="ui-gc" Severity="info"
Facility="local0") vsphere-ui firstboot log input(type="imfile"
File="/var/log/firstboot/vsphere_ui_firstboot*" Tag="ui-firstboot" Severity="info"
Facility="local0") vsphere-ui catalina input(type="imfile" File="/var/log/vmware/vsphere-
ui/logs/catalina..log" Tag="ui-runtime-catalina" Severity="info" Facility="local0") vsphere-
ui endpoint input(type="imfile" File="/var/log/vmware/vsphere-ui/logs/endpoint.log"
Tag="ui-runtime-endpoint" Severity="info" Facility="local0") vsphere-ui localhost
input(type="imfile" File="/var/log/vmware/vsphere-ui/logs/localhost..log" Tag="ui-
runtime-localhost" Severity="info" Facility="local0") vsphere-ui vsan input(type="imfile"
File="/var/log/vmware/vsphere-ui/logs/vsan-plugin.log" Tag="ui-runtime-vsan"
Severity="info" Facility="local0")

## 1.15 VCUI-80-000124 The vCenter UI service must enable "STRICT_SERVLET_COMPLIANCE". (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-vsphere-ui/server/conf/catalina.properties
Add or change the following line:
org.apache.catalina.STRICT_SERVLET_COMPLIANCE=true
Restart the service with the following command:
vmon-cli --restart vsphere-ui

## 1.16 VCUI-80-000125 The vCenter UI service must limit the amount of time that each Transmission Control Protocol (TCP) connection is kept alive. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-vsphere-ui/server/conf/server.xml
Configure the \<Connector\> node with the value:
connectionTimeout="300000"
Restart the service with the following command:
vmon-cli --restart vsphere-ui

## 1.17 VCUI-80-000126 The vCenter UI service must limit the number of times that each Transmission Control Protocol (TCP) connection is kept alive. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-vsphere-ui/server/conf/server.xml
Configure the \<Connector\> node with the value:
maxKeepAliveRequests="100"
Restart the service with the following command:
vmon-cli --restart vsphere-ui

## 1.18 VCUI-80-000127 The vCenter UI service must configure the "setCharacterEncodingFilter" filter. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-vsphere-ui/server/conf/web.xml
Configure the node with the child nodes listed below:
Restart the service with the following command:
vmon-cli --restart vsphere-ui

## 1.19 VCUI-80-000129 The vCenter UI service cookies must have "http-only" flag set. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-vsphere-ui/server/conf/web.xml
Navigate to the node and configure the as follows:
Restart the service with the following command:
vmon-cli --restart vsphere-ui

## 1.20 VCUI-80-000130 The vCenter UI service DefaultServlet must be set to "readonly" for "PUT" and "DELETE" commands. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-vsphere-ui/server/conf/web.xml
Navigate to the ///org.apache.catalina.servlets.DefaultServlet/ node and remove the
following node:
Restart the service with the following command:
vmon-cli --restart vsphere-ui

## 1.21 VCUI-80-000134 The vCenter UI service shutdown port must be disabled. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-vsphere-ui/server/conf/catalina.properties
Add or modify the setting "shutdown.port=-1" in the "catalina.properties" file.
Navigate to and open:
/usr/lib/vmware-vsphere-ui/server/conf/server.xml
Configure the \<Server\> node with the value:
port="${shutdown.port}"
Restart the service with the following command:
vmon-cli --restart vsphere-ui

## 1.22 VCUI-80-000137 The vCenter UI service directory listings parameter must be disabled. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-vsphere-ui/server/conf/web.xml
Find and remove the entire block returned in the check.
Example:
Restart the service with the following command:
vmon-cli --restart vsphere-ui

## 1.23 VCUI-80-000136 The vCenter UI service debug parameter must be disabled. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-vsphere-ui/server/conf/web.xml
Navigate to all nodes that are not set to "0".
Set the to "0" in all debug nodes.
Note: The debug setting should look like the following:
Restart the service with the following command:
vmon-cli --restart vsphere-ui

## 1.24 VCUI-80-000138 The vCenter UI service deployXML attribute must be disabled. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-vsphere-ui/server/conf/server.xml
Navigate to the \<Host\> node and configure with the value "deployXML="false"".
Restart the service with the following command:
vmon-cli --restart vsphere-ui

## 1.25 VCUI-80-000139 The vCenter UI service must have Autodeploy disabled. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-vsphere-ui/server/conf/server.xml
Navigate to the \<Host\> node and configure with the value "autoDeploy="false"".
Restart the service with the following command:
vmon-cli --restart vsphere-ui

## 1.26 VCUI-80-000140 The vCenter UI service xpoweredBy attribute must be disabled. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-vsphere-ui/server/conf/server.xml
Navigate to the \<Connector\> node and remove the "xpoweredBy" attribute.
Restart the service with the following command:
vmon-cli --restart vsphere-ui

## 1.27 VCUI-80-000141 The vCenter UI service example applications must be removed. (Manual)

Level: CAT II

At the command prompt, run the following command:
rm -rf /usr/lib/vmware-vsphere-ui/server/webapps/examples

## 1.28 VCUI-80-000142 The vCenter UI service default ROOT web application must be removed. (Manual)

Level: CAT II

At the command prompt, run the following command:
rm -rf /usr/lib/vmware-vsphere-ui/server/webapps/ROOT/*

## 1.29 VCUI-80-000143 The vCenter UI service default documentation must be removed. (Manual)

Level: CAT II

At the command prompt, run the following command:
rm -rf /usr/lib/vmware-vsphere-ui/server/webapps/docs

## 1.30 VCUI-80-000151 The vCenter UI service must disable "ALLOW_BACKSLASH". (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-vsphere-ui/server/conf/catalina.properties
Update or remove the following line:
org.apache.catalina.connector.ALLOW_BACKSLASH=false
Restart the service with the following command:
vmon-cli --restart vsphere-ui

## 1.31 VCUI-80-000152 The vCenter UI service must enable "ENFORCE_ENCODING_IN_GET_WRITER". (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-vsphere-ui/server/conf/catalina.properties
Update or remove the following line:
org.apache.catalina.connector.response.ENFORCE_ENCODING_IN_GET_WRITER=tr
ue
Restart the service with the following command:
vmon-cli --restart vsphere-ui

## 1.32 VCUI-80-000154 The vCenter UI service manager webapp must be removed. (Manual)

Level: CAT II

At the command prompt, run the following command:
rm -rf /usr/lib/vmware-vsphere-ui/server/webapps/manager

## 1.33 VCUI-80-000155 The vCenter UI service host-manager webapp must be removed. (Manual)

Level: CAT II

At the command prompt, run the following command:
rm -rf /usr/lib/vmware-vsphere-ui/server/webapps/host-manager
