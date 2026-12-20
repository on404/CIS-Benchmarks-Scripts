# Remediation steps - CIS VMware vSphere 8.0 vCenter Appliance ESX Agent Manager (EAM) STIG Benchmark v1.0.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 VCEM-80-000001 The vCenter ESX Agent Manager service must limit the number of maximum concurrent connections permitted. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-eam/web/conf/server.xml
Navigate to the \<Executor\> node with the name of tomcatThreadPool and configure
with the value "maxThreads="300"".
Note: The \<Executor\> node should be configured similar to the following:
\<Executor maxThreads="300"
minSpareThreads="50"
name="tomcatThreadPool"
namePrefix="tomcat-http--"/\>
Restart the service with the following command:
vmon-cli --restart eam

## 1.2 VCEM-80-000005 The vCenter ESX Agent Manager service cookies must have secure flag set. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-eam/web/webapps/eam/WEB-INF/web.xml
Navigate to the node and configure the setting as follows:
Restart the service with the following command:
vmon-cli --restart eam

## 1.3 VCEM-80-000013 The vCenter ESX Agent Manager service must initiate session logging upon startup. (Manual)

Level: CAT II

Navigate to and open:
/etc/vmware/vmware-vmon/svcCfgfiles/eam.json
Below the last line of the "PreStartCommandArg" block, add the following line:
"StreamRedirectFile" : "%VMWARE_LOG_DIR%/vmware/eam/jvm.log",
Restart the service with the following command:
vmon-cli --restart eam

## 1.4 VCEM-80-000014 The vCenter ESX Agent Manager service must produce log records containing sufficient information regarding event details. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-eam/web/conf/server.xml
Inside the \<Host\> node, find the "AccessLogValve" \<Valve\> node and replace the
"pattern" element as follows:
pattern="%h %{X-Forwarded-For}i %l %u %t [%I] "%r" %s %b [Processing time %D
msec] "%{User-Agent}i""
Restart the service with the following command:
vmon-cli --restart eam

## 1.5 VCEM-80-000025 The vCenter ESX Agent Manager service logs folder permissions must be set correctly. (Manual)

Level: CAT II

At the command prompt, run the following commands:
chmod o-w
chown eam:eam
Note: Substitute with the listed file.

## 1.6 VCEM-80-000034 The vCenter ESX Agent Manager service must limit privileges for creating or modifying hosted application shared files. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-eam/web/conf/server.xml
Navigate to the \<Server\> node and add or update the
"org.apache.catalina.security.SecurityListener" as follows:
Restart the service with the following command:
vmon-cli --restart eam

## 1.7 VCEM-80-000036 The vCenter ESX Agent Manager service must disable stack tracing. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-eam/web/conf/server.xml
Navigate to and locate:
'allowTrace="true"'
Remove the 'allowTrace="true"' setting.
Note: If "allowTrace" is not present, it defaults to "false".
Restart the service with the following command:
vmon-cli --restart eam

## 1.8 VCEM-80-000037 The vCenter ESX Agent Manager service must be configured to use a specified IP address and port. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-eam/web/conf/server.xml
Navigate to the \<Connector\> node and configure the port and address as follows:
port="${bio.http.port}"
address="localhost"
Restart the service with the following command:
vmon-cli --restart eam

## 1.9 VCEM-80-000057 The vCenter ESX Agent Manager service must be configured to limit data exposure between applications. (Manual)

Level: CAT II

Navigate to and open:
/etc/vmware-eam/catalina.properties
Update or remove the following line:
org.apache.catalina.connector.RECYCLE_FACADES=true
Restart the service with the following command:
vmon-cli --restart eam

## 1.10 VCEM-80-000062 The vCenter ESX Agent Manager service must be configured to fail to a known safe state if system initialization fails. (Manual)

Level: CAT II

Navigate to and open:
/etc/vmware-eam/catalina.properties
Add or change the following line:
org.apache.catalina.startup.EXIT_ON_INIT_FAILURE=true
Restart the service with the following command:
vmon-cli --restart eam

## 1.11 VCEM-80-000065 The vCenter ESX Agent Manager service must set URIEncoding to UTF-8. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-eam/web/conf/server.xml
Configure the \<Connector\> node with the value:
URIEncoding="UTF-8"
Restart the service with the following command:
vmon-cli --restart eam

## 1.12 VCEM-80-000067 The vCenter ESX Agent Manager service "ErrorReportValve showServerInfo" must be set to "false". (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-eam/web/conf/server.xml
Locate the following Host block:
\<Host ...\>
...
\</Host\>
Inside this block, add or update the following on a new line:
Restart the service with the following command:
vmon-cli --restart eam

## 1.13 VCEM-80-000070 The vCenter ESX Agent Manager service must set an inactive timeout for sessions. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-eam/web/webapps/eam/WEB-INF/web.xml
Navigate to the node and configure the as follows:
Restart the service with the following command:
vmon-cli --restart eam

## 1.14 VCEM-80-000081 The vCenter ESX Agent Manager service must offload log records onto a different system or media from the system being logged. (Manual)

Level: CAT II

Navigate to and open:
/etc/vmware-syslog/vmware-services-eam.conf
Create the file if it does not exist.
Set the contents of the file as follows:
eam.log
input(type="imfile"
File="/var/log/vmware/eam/eam.log"
Tag="eam-main"
Severity="info"
Facility="local0")
eam_api.log
input(type="imfile"
File="/var/log/vmware/eam/eam_api.log"
Tag="eam-api"
Severity="info"
Facility="local0")
eam web access logs
input(type="imfile"
File="/var/log/vmware/eam/web/localhost_access.log"
Tag="eam-access"
Severity="info"
Facility="local0")
eam jvm logs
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
eam catalina logs
input(type="imfile"
File="/var/log/vmware/eam/web/catalina.log"
Tag="eam-catalina"
Severity="info"
Facility="local0")
eam catalina localhost logs
input(type="imfile"
File="/var/log/vmware/eam/web/localhost.log"
Tag="eam-catalina"
Severity="info"
Facility="local0")
eam firstboot logs
input(type="imfile"
File="/var/log/vmware/firstboot/eam_firstboot.py*.log"
Tag="eam-firstboot"
Severity="info"
Facility="local0")

## 1.15 VCEM-80-000124 The vCenter ESX Agent Manager service must enable STRICT_SERVLET_COMPLIANCE. (Manual)

Level: CAT II

Navigate to and open:
/etc/vmware-eam/catalina.properties
Add or change the following line:
org.apache.catalina.STRICT_SERVLET_COMPLIANCE=true
Restart the service with the following command:
vmon-cli --restart eam

## 1.16 VCEM-80-000125 The vCenter ESX Agent Manager service must limit the amount of time that each Transmission Control Protocol (TCP) connection is kept alive. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-eam/web/conf/server.xml
Configure the \<Connector\> node with the value:
connectionTimeout="60000"
Restart the service with the following command:
vmon-cli --restart eam

## 1.17 VCEM-80-000126 The vCenter ESX Agent Manager service must limit the number of times that each Transmission Control Protocol (TCP) connection is kept alive. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-eam/web/conf/server.xml
Configure the \<Connector\> node with the value:
maxKeepAliveRequests="50"
Restart the service with the following command:
vmon-cli --restart eam

## 1.18 VCEM-80-000127 The vCenter ESX Agent Manager service must configure the "setCharacterEncodingFilter" filter. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-eam/web/webapps/eam/WEB-INF/web.xml
Configure the node with the child nodes listed below:
Restart the service with the following command:
vmon-cli --restart eam

## 1.19 VCEM-80-000129 The vCenter ESX Agent Manager service cookies must have the "http-only" flag set. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-eam/web/webapps/eam/WEB-INF/web.xml
Navigate to the node and configure the as follows:
Restart the service with the following command:
vmon-cli --restart eam

## 1.20 VCEM-80-000130 The vCenter ESX Agent Manager service DefaultServlet must be set to "readonly" for "PUT" and "DELETE" commands. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-eam/web/webapps/eam/WEB-INF/web.xml
Navigate to the ///org.apache.catalina.servlets.DefaultServlet/ node and remove the
following node:
Restart the service with the following command:
vmon-cli --restart eam

## 1.21 VCEM-80-000134 The vCenter ESX Agent Manager service shutdown port must be disabled. (Manual)

Level: CAT II

Navigate to and open:
/etc/vmware-eam/catalina.properties
Add or modify the setting "base.shutdown.port=-1" in the "catalina.properties" file.
Navigate to and open:
/usr/lib/vmware-eam/web/conf/server.xml
Configure the \<Server\> node with the value:
port="${base.shutdown.port}"
Restart the service with the following command:
vmon-cli --restart eam

## 1.22 VCEM-80-000136 The vCenter ESX Agent Manager service debug parameter must be disabled. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-eam/web/webapps/eam/WEB-INF/web.xml
Navigate to all nodes that are not set to "0".
Set the to "0" in all debug nodes.
Note: The debug setting should look like the following:
Restart the service with the following command:
vmon-cli --restart eam

## 1.23 VCEM-80-000137 The vCenter ESX Agent Manager service directory listings parameter must be disabled. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-eam/web/webapps/eam/WEB-INF/web.xml
Find and remove the entire block returned in the check.
Example:
Restart the service with the following command:
vmon-cli --restart eam

## 1.24 VCEM-80-000138 The vCenter ESX Agent Manager service deployXML attribute must be disabled. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-eam/web/conf/server.xml
Navigate to the \<Host\> node and configure with the value "deployXML="false"".
Restart the service with the following command:
vmon-cli --restart eam

## 1.25 VCEM-80-000139 The vCenter ESX Agent Manager service must have Autodeploy disabled. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-eam/web/conf/server.xml
Navigate to the \<Host\> node and configure with the value "autoDeploy="false"".
Restart the service with the following command:
vmon-cli --restart eam

## 1.26 VCEM-80-000140 The vCenter ESX Agent Manager service xpoweredBy attribute must be disabled. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-eam/web/conf/server.xml
Navigate to the \<Connector\> node and remove the "xpoweredBy" attribute.
Restart the service with the following command:
vmon-cli --restart eam

## 1.27 VCEM-80-000142 The vCenter ESX Agent Manager service default ROOT web application must be removed. (Manual)

Level: CAT II

At the command prompt, run the following command:
rm -rf /var/opt/apache-tomcat/webapps/ROOT/*

## 1.28 VCEM-80-000141 The vCenter ESX Agent Manager service example applications must be removed. (Manual)

Level: CAT II

At the command prompt, run the following command:
rm -rf /var/opt/apache-tomcat/webapps/examples

## 1.29 VCEM-80-000143 The vCenter ESX Agent Manager service default documentation must be removed. (Manual)

Level: CAT II

At the command prompt, run the following command:
rm -rf /var/opt/apache-tomcat/webapps/docs

## 1.30 VCEM-80-000144 The vCenter ESX Agent Manager service files must have permissions in an out-of-the-box state. (Manual)

Level: CAT II

At the command prompt, run the following commands:
chmod o-w
chown root:root
Note: Substitute with the listed file.

## 1.31 VCEM-80-000151 The vCenter ESX Agent Manager service must disable "ALLOW_BACKSLASH". (Manual)

Level: CAT II

Navigate to and open:
/etc/vmware-eam/catalina.properties
Update or remove the following line:
org.apache.catalina.connector.ALLOW_BACKSLASH=false
Restart the service with the following command:
vmon-cli --restart eam

## 1.32 VCEM-80-000152 The vCenter ESX Agent Manager service must enable "ENFORCE_ENCODING_IN_GET_WRITER". (Manual)

Level: CAT II

Navigate to and open:
/etc/vmware-eam/catalina.properties
Update or remove the following line:
org.apache.catalina.connector.response.ENFORCE_ENCODING_IN_GET_WRITER=tr
ue
Restart the service with the following command:
vmon-cli --restart eam

## 1.33 VCEM-80-000154 The vCenter ESX Agent Manager service manager webapp must be removed. (Manual)

Level: CAT II

At the command prompt, run the following command:
rm -rf /var/opt/apache-tomcat/webapps/manager

## 1.34 VCEM-80-000155 The vCenter ESX Agent Manager service host-manager webapp must be removed. (Manual)

Level: CAT II

At the command prompt, run the following command:
rm -rf /var/opt/apache-tomcat/webapps/host-manager
