# Remediation steps - CIS VMware vSphere 8.0 vCenter Appliance Secure Token Service (STS) STIG Benchmark v1.0.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 VCST-80-000001 The vCenter STS service must limit the number of maximum concurrent connections permitted. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-sso/vmware-sts/conf/server.xml
Navigate to the \<Executor\> node with the name of tomcatThreadPool and configure
with the value "maxThreads="150"".
Note: The \<Executor\> node should be configured similar to the following:
\<Executor maxThreads="150" minSpareThreads="50" name="tomcatThreadPool"
namePrefix="tomcat-http--"/\>
Restart the service with the following command:
vmon-cli --restart sts

## 1.2 VCST-80-000005 The vCenter STS service cookies must have secure flag set. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-sso/vmware-sts/conf/web.xml
Navigate to the node and configure the setting as follows:
Restart the service with the following command:
vmon-cli --restart sts

## 1.3 VCST-80-000013 The vCenter STS service must initiate session logging upon startup. (Manual)

Level: CAT II

Navigate to and open:
/etc/vmware/vmware-vmon/svcCfgfiles/sts-lin.json
Below the last line of the "PreStartCommandArg" block, add the following line:
"StreamRedirectFile" : "%VMWARE_LOG_DIR%/vmware/sso/sts-runtime.log",
Restart the service with the following command:
vmon-cli --restart sts

## 1.4 VCST-80-000014 The vCenter STS service must produce log records containing sufficient information regarding event details. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-sso/vmware-sts/conf/server.xml
Inside the \<Host\> node, find the "AccessLogValve" \<Valve\> node and replace the
"pattern" element as follows:
pattern="%t %I [Request] "%{User-Agent}i" %{X-Forwarded-For}i/%h:%{remote}p %l
%u to local %{local}p - "%r" %H %m %U%q [Response] %s - %b bytes [Perf] process
%Dms / commit %Fms / conn [%X]"
Restart the service with the following command:
vmon-cli --restart sts

## 1.5 VCST-80-000025 The vCenter STS service logs folder permissions must be set correctly. (Manual)

Level: CAT II

At the command prompt, run the following commands:
chmod o-w chown sts:lwis
Note: Substitute with the listed file.

## 1.6 VCST-80-000034 The vCenter STS service must limit privileges for creating or modifying hosted application shared files. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-sso/vmware-sts/conf/server.xml
Navigate to the \<Server\> node and add or update the
"org.apache.catalina.security.SecurityListener" as follows:
Restart the service with the following command:
vmon-cli --restart sts

## 1.7 VCST-80-000036 The vCenter STS service must disable stack tracing. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-sso/vmware-sts/conf/server.xml
Navigate to and locate:
'allowTrace="true"'
Remove the 'allowTrace="true"' setting.
Note: If "allowTrace" is not present, it defaults to false.
Restart the service with the following command:
vmon-cli --restart sts

## 1.8 VCST-80-000037 The vCenter STS service must be configured to use a specified IP address and port. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-sso/vmware-sts/conf/server.xml
The STS service has 2 connectors with the below pairs of ports and addresses.
Navigate to the target \<Connector\> node and configure the port and address as follows.
port="${bio-custom.http.port}" address="localhost"
port="${bio-ssl-localhost.https.port}" address="localhost"
Restart the service with the following command:
vmon-cli --restart sts
Note: The connector with port="${bio-ssl-clientauth.https.port}" should not have address
set.

## 1.9 VCST-80-000057 The vCenter STS service must be configured to limit data exposure between applications. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-sso/vmware-sts/conf/catalina.properties
Update or remove the following line:
org.apache.catalina.connector.RECYCLE_FACADES=true
Restart the service with the following command:
vmon-cli --restart sts

## 1.10 VCST-80-000062 The vCenter STS service must be configured to fail to a known safe state if system initialization fails. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-sso/vmware-sts/conf/catalina.properties
Add or change the following line:
org.apache.catalina.startup.EXIT_ON_INIT_FAILURE=true
Restart the service with the following command:
vmon-cli --restart sts

## 1.11 VCST-80-000065 The vCenter STS service must set URIEncoding to UTF-8. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-sso/vmware-sts/conf/server.xml
Configure the \<Connector\> node with the value:
URIEncoding="UTF-8"
Restart the service with the following command:
vmon-cli --restart sts

## 1.12 VCST-80-000067 The vCenter STS service "ErrorReportValve showServerInfo" must be set to "false". (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-sso/vmware-sts/conf/server.xml
Locate the following Host block:
\<Host ...\> ... \</Host\>
Inside this block, add or update the following on a new line:
Restart the service with the following command:
vmon-cli --restart sts

## 1.13 VCST-80-000070 The vCenter STS service must set an inactive timeout for sessions. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-sso/vmware-sts/conf/web.xml
Navigate to the node and configure the as follows:
Restart the service with the following command:
vmon-cli --restart sts

## 1.14 VCST-80-000081 The vCenter STS service must offload log records onto a different system or media from the system being logged. (Manual)

Level: CAT II

Navigate to and open:
/etc/vmware-syslog/vmware-services-sso-services.conf
Create the file if it does not exist.
Set the contents of the file as follows:
vmidentity logs input(type="imfile" File="/var/log/vmware/sso/activedirectoryservice.log"
Tag="activedirectoryservice" PersistStateInterval="200" Severity="info"
startmsg.regex="^[[:digit:]]{4}-[[:digit:]]{1,2}-
[[:digit:]]{1,2}T[[:digit:]]{1,2}:[[:digit:]]{1,2}:[[:digit:]]{1,2}.[[:digit:]]{0,3}Z" Facility="local0")
input(type="imfile" File="/var/log/vmware/sso/lookupsvc-init.log" Tag="ssolookupsvc-init"
PersistStateInterval="200" Severity="info" startmsg.regex="^[[:digit:]]{4}-[[:digit:]]{1,2}-
[[:digit:]]{1,2}T[[:digit:]]{1,2}:[[:digit:]]{1,2}:[[:digit:]]{1,2}.[[:digit:]]{0,3}Z" Facility="local0")
input(type="imfile" File="/var/log/vmware/sso/openidconnect.log" Tag="openidconnect"
PersistStateInterval="200" Severity="info" startmsg.regex="^[[:digit:]]{4}-[[:digit:]]{1,2}-
[[:digit:]]{1,2}T[[:digit:]]{1,2}:[[:digit:]]{1,2}:[[:digit:]]{1,2}.[[:digit:]]{0,3}Z" Facility="local0")
input(type="imfile" File="/var/log/vmware/sso/ssoAdminServer.log"
Tag="ssoadminserver" PersistStateInterval="200" Severity="info"
startmsg.regex="^[[:digit:]]{4}-[[:digit:]]{1,2}-
[[:digit:]]{1,2}T[[:digit:]]{1,2}:[[:digit:]]{1,2}:[[:digit:]]{1,2}.[[:digit:]]{0,3}Z" Facility="local0")
input(type="imfile" File="/var/log/vmware/sso/svcaccountmgmt.log"
Tag="svcaccountmgmt" PersistStateInterval="200" Severity="info"
startmsg.regex="^[[:digit:]]{4}-[[:digit:]]{1,2}-
[[:digit:]]{1,2}T[[:digit:]]{1,2}:[[:digit:]]{1,2}:[[:digit:]]{1,2}.[[:digit:]]{0,3}Z" Facility="local0")
input(type="imfile" File="/var/log/vmware/sso/tokenservice.log" Tag="tokenservice"
PersistStateInterval="200" Severity="info" startmsg.regex="^[[:digit:]]{4}-[[:digit:]]{1,2}-
[[:digit:]]{1,2}T[[:digit:]]{1,2}:[[:digit:]]{1,2}:[[:digit:]]{1,2}.[[:digit:]]{0,3}Z" Facility="local0")
sts health log input(type="imfile" File="/var/log/vmware/sso/sts-health-status.log"
Tag="sts-health-status" PersistStateInterval="200" Severity="info"
startmsg.regex="^[[:digit:]]{4}-[[:digit:]]{1,2}-[[:digit:]]{1,2}
[[:digit:]]{1,2}:[[:digit:]]{1,2}:[[:digit:]]{1,2},[[:digit:]]{0,4}" Facility="local0") sts runtime log
stdout input(type="imfile" File="/var/log/vmware/sso/sts-runtime.log.stdout" Tag="sts-
runtime-stdout" PersistStateInterval="200" Severity="info" Facility="local0") sts runtime
log stderr input(type="imfile" File="/var/log/vmware/sso/sts-runtime.log.stderr" Tag="sts-
runtime-stderr" PersistStateInterval="200" Severity="info" Facility="local0")
gclogFile.0.current log input(type="imfile" File="/var/log/vmware/sso/gclogFile..current"
Tag="gclog" PersistStateInterval="200" Severity="info" startmsg.regex="^[[:digit:]]{4}-
[[:digit:]]{1,2}-
[[:digit:]]{1,2}T[[:digit:]]{1,2}:[[:digit:]]{1,2}:[[:digit:]]{1,2}.[[:digit:]]{0,3}+[[:digit:]]{0,4}"
Facility="local0") identity sts default input(type="imfile"
File="/var/log/vmware/sso/vmware-identity-sts-default.log" Tag="sso-identity-sts-default"
PersistStateInterval="200" Severity="info" Facility="local0") identity sts
input(type="imfile" File="/var/log/vmware/sso/vmware-identity-sts.log" Tag="sso-identity-
sts" PersistStateInterval="200" Severity="info" Facility="local0") identity perf
input(type="imfile" File="/var/log/vmware/sso/vmware-identity-sts-perf.log" Tag="sso-
identity-perf" PersistStateInterval="200" Severity="info" Facility="local0") identity
prestart input(type="imfile" File="/var/log/vmware/sso/sts-prestart.log" Tag="sso-identity-
prestart" PersistStateInterval="200" Severity="info" Facility="local0") rest idm
input(type="imfile" File="/var/log/vmware/sso/vmware-rest-idm.log" Tag="sso-rest-idm"
PersistStateInterval="200" Severity="info" Facility="local0") rest vmdir
input(type="imfile" File="/var/log/vmware/sso/vmware-rest-vmdir.log" Tag="sso-rest-
vmdir" PersistStateInterval="200" Severity="info" Facility="local0") rest afd
input(type="imfile" File="/var/log/vmware/sso/vmware-rest-afd.log" Tag="sso-rest-afd"
PersistStateInterval="200" Severity="info" Facility="local0") websso input(type="imfile"
File="/var/log/vmware/sso/websso.log" Tag="sso-websso" PersistStateInterval="200"
Severity="info" Facility="local0") tomcat catalina input(type="imfile"
File="/var/log/vmware/sso/tomcat/catalina..log" Tag="sso-tomcat-catalina"
PersistStateInterval="200" Severity="info" Facility="local0") tomcat localhost
input(type="imfile" File="/var/log/vmware/sso/tomcat/localhost..log" Tag="sso-tomcat-
localhost" PersistStateInterval="200" Severity="info" Facility="local0") tomcat localhost
access input(type="imfile" File="/var/log/vmware/sso/tomcat/localhost_access.log"
Tag="sso-tomcat-localhost-access" PersistStateInterval="200" Severity="info"
Facility="local0") vmdir log input(type="imfile" File="/var/log/vmware/vmdir/.log"
Tag="vmdir" PersistStateInterval="200" Severity="info" Facility="local0") vmafd log
input(type="imfile" File="/var/log/vmware/vmafd/*.log" Tag="vmafd"
PersistStateInterval="200" Severity="info" Facility="local0")

## 1.15 VCST-80-000125 The vCenter STS service must limit the amount of time that each Transmission Control Protocol (TCP) connection is kept alive. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-sso/vmware-sts/conf/server.xml
Configure the \<Connector\> node with the value:
connectionTimeout="60000"
Restart the service with the following command:
vmon-cli --restart sts

## 1.16 VCST-80-000126 The vCenter STS service must limit the number of times that each Transmission Control Protocol (TCP) connection is kept alive. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-sso/vmware-sts/conf/server.xml
Configure the \<Connector\> node with the value:
maxKeepAliveRequests="100"
Restart the service with the following command:
vmon-cli --restart sts

## 1.17 VCST-80-000129 The vCenter STS service cookies must have "http-only" flag set. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-sso/vmware-sts/conf/web.xml
Navigate to the node and configure the as follows:
Restart the service with the following command:
vmon-cli --restart sts

## 1.18 VCST-80-000130 The vCenter STS service DefaultServlet must be set to "readonly" for "PUT" and "DELETE" commands. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-sso/vmware-sts/conf/web.xml
Navigate to the ///org.apache.catalina.servlets.DefaultServlet/ node and remove the
following node:
Restart the service with the following command:
vmon-cli --restart sts

## 1.19 VCST-80-000127 The vCenter STS service must configure the "setCharacterEncodingFilter" filter. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-sso/vmware-sts/conf/web.xml
Configure the node with the child nodes listed below:
Restart the service with the following command:
vmon-cli --restart sts

## 1.20 VCST-80-000134 The vCenter STS service shutdown port must be disabled. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-sso/vmware-sts/conf/catalina.properties
Add or modify the setting "base.shutdown.port=-1" in the "catalina.properties" file.
Navigate to and open:
/usr/lib/vmware-sso/vmware-sts/conf/server.xml
Configure the \<Server\> node with the value:
port="${base.shutdown.port}"
Restart the service with the following command:
vmon-cli --restart sts

## 1.21 VCST-80-000136 The vCenter STS service debug parameter must be disabled. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-sso/vmware-sts/conf/web.xml
Navigate to all nodes that are not set to "0".
Set the to "0" in all debug nodes.
Note: The debug setting should look like the following:
Restart the service with the following command:
vmon-cli --restart sts

## 1.22 VCST-80-000137 The vCenter STS service directory listings parameter must be disabled. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-sso/vmware-sts/conf/web.xml
Find and remove the entire block returned in the check.
Example:
Restart the service with the following command:
vmon-cli --restart sts

## 1.23 VCST-80-000138 The vCenter STS service deployXML attribute must be disabled. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-sso/vmware-sts/conf/server.xml
Navigate to the \<Host\> node and configure with the value "deployXML="false"".
Restart the service with the following command:
vmon-cli --restart sts

## 1.24 VCST-80-000139 The vCenter STS service must have Autodeploy disabled. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-sso/vmware-sts/conf/server.xml
Navigate to the \<Host\> node and configure with the value "autoDeploy="false"".
Restart the service with the following command:
vmon-cli --restart sts

## 1.25 VCST-80-000140 The vCenter STS service xpoweredBy attribute must be disabled. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-sso/vmware-sts/conf/server.xml
Navigate to the \<Connector\> node and remove the "xpoweredBy" attribute.
Restart the service with the following command:
vmon-cli --restart sts

## 1.26 VCST-80-000141 The vCenter STS service example applications must be removed. (Manual)

Level: CAT II

At the command prompt, run the following command:
rm -rf /var/opt/apache-tomcat/webapps/examples

## 1.27 VCST-80-000142 The vCenter STS service default ROOT web application must be removed. (Manual)

Level: CAT II

At the command prompt, run the following command:
rm -rf /var/opt/apache-tomcat/webapps/ROOT/*

## 1.28 VCST-80-000143 The vCenter STS service default documentation must be removed. (Manual)

Level: CAT II

At the command prompt, run the following command:
rm -rf /var/opt/apache-tomcat/webapps/docs

## 1.29 VCST-80-000144 The vCenter STS service files must have permissions in an out-of-the-box state. (Manual)

Level: CAT II

At the command prompt, run the following commands:
chmod o-w chown root:root
Note: Substitute with the listed file.

## 1.30 VCST-80-000151 The vCenter STS service must disable "ALLOW_BACKSLASH". (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-sso/vmware-sts/conf/catalina.properties
Update or remove the following line:
org.apache.catalina.connector.ALLOW_BACKSLASH=false
Restart the service with the following command:
vmon-cli --restart sts

## 1.31 VCST-80-000152 The vCenter STS service must enable "ENFORCE_ENCODING_IN_GET_WRITER". (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/vmware-sso/vmware-sts/conf/catalina.properties
Update or remove the following line:
org.apache.catalina.connector.response.ENFORCE_ENCODING_IN_GET_WRITER=tr
ue
Restart the service with the following command:
vmon-cli --restart sts

## 1.32 VCST-80-000154 The vCenter STS service manager webapp must be removed. (Manual)

Level: CAT II

At the command prompt, run the following command:
rm -rf /var/opt/apache-tomcat/webapps/manager

## 1.33 VCST-80-000155 The vCenter STS service host-manager webapp must be removed. (Manual)

Level: CAT II

At the command prompt, run the following command:
rm -rf /var/opt/apache-tomcat/webapps/host-manager
