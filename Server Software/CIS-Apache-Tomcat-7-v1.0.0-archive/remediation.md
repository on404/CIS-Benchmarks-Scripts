# Remediation steps - CIS Apache Tomcat 7 Benchmark v1.0.0 (archived)

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 Remove extraneous files and directories (Scored)

Level: L2

Perform the following to remove extraneous resources:
1.      The following should yield no output:

```text
$ rm -rf $CATALINA_HOME/webapps/js-examples \
     $CATALINA_HOME/webapps/servlet-example \
     $CATALINA_HOME/webapps/webdav \
     $CATALINA_HOME/webapps/tomcat-docs \
     $CATALINA_HOME/webapps/balancer \
     $CATALINA_HOME/webapps/ROOT/admin \$CATALINA_HOME/webapps/examples
```

If the Manager application is not utilized, also remove the following resources:

```text
$ rm –rf $CATALINA_HOME/server/webapps/host-manager \
     $CATALINA_HOME/server/webapps/manager \
     $CATALINA_HOME/conf/Catalina/localhost/host-manager.xml \
     $CATALINA_HOME/conf/Catalina/localhost/manager.xml
```

## 1.2 Disable Unused Connectors (Not Scored)

Level: L2

Perform the following to disable unused Connectors:
1. Within $CATALINA_HOME/conf/server.xml, remove or comment each unused Connector.
For example, to disable an instance of the HTTPConnector, remove the following:

```text
<Connector className="org.apache.catalina.connector.http.HttpConnector"
...
connectionTimeout="60000"/>
```

## 2.1 Alter the Advertised server.info String (Scored)

Level: L2

Perform the following to alter the server platform string that gets displayed when clients
connect to the tomcat server.
1. Extract the ServerInfo.properties file from the catalina.jar file:

```text
$ cd $CATALINA_HOME/lib
$ jar xf catalina.jar org/apache/catalina/util/ServerInfo.properties
```

2. Navigate to the util directory that was created

```text
cd org/apache/Catalina/util
```

3. Open ServerInfo.properties in an editor
4. Update the server.info attribute in the ServerInfo.properties file.

```text
server.info=<SomeWebServer>
```

5. Update the catalina.jar with the modified ServerInfo.properties file.

```text
$ jar uf catalina.jar org/apache/catalina/util/ServerInfo.properties
```

## 2.2 Alter the Advertised server.number String (Scored)

Level: L2

Perform the following to alter the server version string that gets displayed when clients
connect to the server.
1. Extract the ServerInfo.properties file from the catalina.jar file:

```text
$ cd $CATALINA_HOME/lib
$ jar xf catalina.jar org/apache/catalina/util/ServerInfo.properties
```

2. Navigate to the util directory that was created

```text
$ cd org/apache/Catalina/util
```

3. Open ServerInfo.properties in an editor
4. Update the server.number attribute

```text
server.number=<someversion>
```

5. Update the catalina.jar with the modified ServerInfo.properties file.

```text
$ jar uf catalina.jar org/apache/catalina/util/ServerInfo.properties
```

## 2.3 Alter the Advertised server.built Date (Scored)

Level: L2

Perform the following to alter the server version string that gets displayed when clients
connect to the server.
1. Extract the ServerInfo.properties file from the catalina.jar file:

```text
$ cd $CATALINA_HOME/lib
$ jar xf catalina.jar org/apache/catalina/util/ServerInfo.properties
```

2. Navigate to the util directory that was created

```text
$ cd org/apache/Catalina/util
```

3. Open ServerInfo.properties in an editor
4. Update the server.built attribute in the ServerInfo.properties file.

```text
server.built=
```

5. Update the catalina.jar with the modified ServerInfo.properties file.

```text
$ jar uf catalina.jar org/apache/catalina/util/ServerInfo.properties
```

## 2.4 Disable X-Powered-By HTTP Header and Rename the Server Value for all Connectors (Scored)

Level: L2

Perform the following to prevent Tomcat from advertising its presence via the X-
PoweredBy HTTP header.
1. Add the xpoweredBy attribute to each Connector specified in
$CATALINA_HOME/conf/server.xml. Set the xpoweredBy attributes value to false.

```text
<Connector
...
xpoweredBy="false" />
```

Alternatively, ensure the xpoweredBy attribute for each Connector specified in
$CATALINA_HOME/conf/server.xml is absent.
2. Add the server attribute to each Connector specified in
$CATALINA_HOME/conf/server.xml. Set the server attribute value to anything except a
blank string.

## 2.5 Disable client facing Stack Traces (Scored)

Level: L1

Perform the following to prevent Tomcat from providing debug information to the
requestor during runtime errors:
1. Create a web page that contains the logic or message you wish to invoke when
encountering a runtime error. For example, purposes, assume this page is located at
/error.jsp.
2. Add a child element, \<error-page\>, to the \<web-app\>element, in the
$CATALINA_HOME/conf/web.xml file.
3. Add a child element, \<exception-type\>, to the \<error-page\> element. Set the value of
the \<exception-type\> element to java.lang.Throwable.
4. Add a child element, \<location\>, to the \<error-page\> element. Set the value of the
\<location\> element to the location of page created in #1.
The resulting entry will look as follows:

```text
<error-page>
 <exception-type>java.lang.Throwable</exception-type>
 <location>/error.jsp</location>
</error-page>
```

## 2.6 Turn off TRACE (Scored)

Level: L1

Perform the following to prevent Tomcat from accepting a TRACE request:
1. Add the allowTrace attribute to each Connector specified in
$CATALINA_HOME/conf/server.xml. Set the allowTrace attributes value to false.

```text
2. <Connector ... allowTrace="false" />
```

Alternatively, ensure the allowTrace attribute for each Connector specified in
$CATALINA_HOME/conf/server.xml is absent.

## 3.1 Set a nondeterministic Shutdown command value (Scored)

Level: L1

Perform the following to set a nondeterministic value for the shutdown attribute.
1. Update the shutdown attribute in $CATALINA_HOME/conf/server.xml as follows:

```text
2. <Server port="8005" shutdown="NONDETERMINISTICVALUE">
```

Note: NONDETERMINISTICVALUE should be replaced with a sequence of random
characters.

## 3.2 Disable the Shutdown port (Not Scored)

Level: L2

Perform the following to disable the Shutdown port.
1. Set the port to -1 in the $CATALINA_HOME/conf/server.xml file:

```text
<Server port="-1" shutdown="SHUTDOWN">
```

## 4.1 Restrict access to $CATALINA_HOME (Scored)

Level: L1

Perform the following to establish the recommended state:
1. Set the ownership of the $CATALINA_HOME to tomcat_admin.tomcat.
2. Remove read, write, and execute permissions for the world
3. Remove write permissions for the group.

```text
# chown tomcat_admin.tomcat $CATALINA_HOME
# chmod g-w,o-rwx $CATALINA_HOME
```

## 4.2 Restrict access to $CATALINA_BASE (Scored)

Level: L1

Perform the following to establish the recommended state:
1. Set the ownership of the $CATALINA_BASE to tomcat_admin.tomcat.
2. Remove read, write, and execute permissions for the world
3. Remove write permissions for the group.

```text
4. # chown tomcat_admin.tomcat $CATALINA_BASE
   # chmod g-w,o-rwx $CATALINA_BASE
```

## 4.3 Restrict access to Tomcat configuration directory (Scored)

Level: L1

Perform the following to restrict access to Tomcat configuration files:
1. Set the ownership of the $CATALINA_HOME/conf to tomcat_admin:tomcat.
2. Remove read, write, and execute permissions for the world
3. Remove write permissions for the group.

```text
4. # chown tomcat_admin:tomcat $CATALINA_HOME/conf
   # chmod g-w,o-rwx $CATALINA_HOME/conf
```

## 4.4 Restrict access to Tomcat logs directory (Scored)

Level: L1

Perform the following to restrict access to Tomcat log files:
1. Set the ownership of the $CATALINA_HOME/logs to tomcat_admin:tomcat.
2. Remove read, write, and execute permissions for the world

```text
# chown tomcat_admin:tomcat $CATALINA_HOME/logs
# chmod o-rwx $CATALINA_HOME/logs
```

## 4.5 Restrict access to Tomcat temp directory (Scored)

Level: L1

Perform the following to restrict access to Tomcat log files:
1. Set the ownership of the $CATALINA_HOME/logs to tomcat_admin:tomcat.
2. Remove read, write, and execute permissions for the world

```text
# chown tomcat_admin:tomcat $CATALINA_HOME/temp
# chmod o-rwx $CATALINA_HOME/temp
```

## 4.6 Restrict access to Tomcat binaries directory (Scored)

Level: L1

Perform the following to restrict access to Tomcat log files:
1. Set the ownership of the $CATALINA_HOME/logs to tomcat_admin:tomcat.
2. Remove read, write, and execute permissions for the world

```text
# chown tomcat_admin:tomcat $CATALINA_HOME/bin
# chmod g-w,o-rwx $CATALINA_HOME/bin
```

## 4.7 Restrict access to Tomcat web application directory (Scored)

Level: L1

Perform the following to restrict access to Tomcat log files:
1. Set the ownership of the $CATALINA_HOME/webapps to tomcat_admin:tomcat.
2. Remove read, write, and execute permissions for the world.

```text
# chown tomcat_admin:tomcat $CATALINA_HOME/webapps
# chmod g-w,o-rwx $CATALINA_HOME/webapps
```

## 4.8 Restrict access to Tomcat catalina.policy (Scored)

Level: L1

Perform the following to restrict access to $CATALINA_HOME/conf/catalina.policy.
1. Set the owner and group owner of the contents of $CATALINA_HOME/ to
tomcat_admin and tomcat, respectively.

```text
# chmod 770 $CATALINA_HOME/conf/catalina.policy
# chown tomcat_admin:tomcat $CATALINA_HOME/conf/catalina.policy
```

## 4.9 Restrict access to Tomcat catalina.properties (Scored)

Level: L1

Perform the following to restrict access to catalina.policy:
1. Set the ownership of the $CATALINA_HOME/conf/catalina.policy to
tomcat_admin:tomcat.
2. Remove read, write, and execute permissions for the world.
3. Remove write permissions for the group.

```text
# chown tomcat_admin:tomcat $CATALINA_HOME/conf/catalina.properties
# chmod g-w,o-rwx $CATALINA_HOME/conf/catalina.properties
```

## 4.10 Restrict access to Tomcat context.xml (Scored)

Level: L1

Perform the following to restrict access to context.xml:
1. Set the ownership of the $CATALINA_HOME/conf/context.xml to
tomcat_admin:tomcat.
2. Remove read, write, and execute permissions for the world.
3. Remove write permissions for the group.

```text
# chown tomcat_admin:tomcat $CATALINA_HOME/conf/context.xml
# chmod g-w,o-rwx $CATALINA_HOME/conf/context.xml
```

## 4.11 Restrict access to Tomcat logging.properties (Scored)

Level: L1

Perform the following to restrict access to logging.properties:
1. Set the ownership of the $CATALINA_HOME/conf/logging.properties to
tomcat_admin:tomcat.
2. Remove read, write, and execute permissions for the world.
3. Remove write permissions for the group.

```text
# chown tomcat_admin:tomcat $CATALINA_HOME/conf/logging.properties
# chmod g-w,o-rwx $CATALINA_HOME/conf/logging.properties
```

## 4.12 Restrict access to Tomcat server.xml (Scored)

Level: L1

Perform the following to restrict access to server.xml:
1. Set the ownership of the $CATALINA_HOME/conf/server.xml to
tomcat_admin:tomcat.
2. Remove read, write, and execute permissions for the world.
3. Remove write permissions for the group.

```text
# chown tomcat_admin:tomcat $CATALINA_HOME/conf/server.xml
# chmod g-w,o-rwx $CATALINA_HOME/conf/server.xml
```

## 4.13 Restrict access to Tomcat tomcat-users.xml (Scored)

Level: L1

Perform the following to restrict access to tomcat-users.xml:
1. Set the ownership of the $CATALINA_HOME/conf/tomcat-users.xml to
tomcat_admin:tomcat.
2. Remove read, write, and execute permissions for the world.
3. Remove write permissions for the group.

```text
# chown tomcat_admin:tomcat $CATALINA_HOME/conf/tomcat-users.xml
# chmod g-w,o-rwx $CATALINA_HOME/conf/tomcat-users.xml
```

## 4.14 Restrict access to Tomcat web.xml (Scored)

Level: L1

Perform the following to restrict access to web.xml:
1. Set the ownership of the $CATALINA_HOME/conf/web.xml to tomcat_admin:tomcat.
2. Remove read, write, and execute permissions for the world.
3. Remove write permissions for the group.

```text
# chown tomcat_admin:tomcat $CATALINA_HOME/conf/web.xml
# chmod g-w,o-rwx $CATALINA_HOME/conf/web.xml
```

## 5.1 Use secure Realms (Scored)

Level: L2

Set the Realm className setting in $CATALINA_HOME/conf/server.xml to one of the
appropriate realms.

## 5.2 Use LockOut Realms (Scored)

Level: L2

Create a lockout realm wrapping the main realm like the example below:

```text
<Realm className="org.apache.catalina.realm.LockOutRealm"
failureCount="3" lockOutTime="600" cacheSize="1000"
cacheRemovalWarningTime="3600">
    <Realm
className="org.apache.catalina.realm.DataSourceRealm"
dataSourceName=... />
</Realm>
```

## 6.1 Setup Client-cert Authentication (Scored)

Level: L2

In the Connector element, set the clientAuth parameter to true.

```text
<-- Define a SSL Coyote HTTP/1.1 Connector on port 8443 -->
<Connector
     port="8443" minProcessors="5" maxProcessors="75"
     enableLookups="true" disableUploadTimeout="true"
     acceptCount="100" debug="0" scheme="https" secure="true";
     clientAuth="true" sslProtocol="TLS"/>
```

## 6.2 Ensure SSLEnabled is set to True for Sensitive Connectors (Not Scored)

Level: L1

Set the SSLEngine attribute is set to on in the Listener node within server.xml. Also in
server.xml, set the SSLEnabled attribute to true for each Connector that sends or receives
sensitive information

```text
<Listener className="org.apache.catalina.core.AprLifecycleListener" SSLEngine="on" /> <Connector
    …
 SSLEnabled="true"
 …
/>
```

## 6.3 Ensure scheme is set accurately (Scored)

Level: L1

In server.xml, set the Connector’s scheme attribute to http for Connectors operating over
HTTP. Set the Connector’s scheme attribute to https for Connectors operating of HTTPS.

```text
<Connector
    …
    scheme="https"
    …
/>
```

## 6.4 Ensure secure is set to true only for SSL-enabled Connectors (Scored)

Level: L1

For each Connector defined in server.xml, set the secure attribute to true for those
Connectors having SSLEnabled set to true. Set the secure attribute set to false for those
Connectors having SSLEnabled set to false.

## 6.5 Ensure SSL Protocol is set to TLS for Secure Connectors (Scored)

Level: L1

In server.xml, set the sslProtocol attribute to TLS for all Connectors having SSLEngine set to
on.

```text
<Connector
…
sslProtocol="TLS"
…
/>
```

## 7.1 Application specific logging (Scored)

Level: L2

Create a logging.properties file and place that into your application WEB-INF\classes
directory. Note: By default, installing Tomcat places a logging.properties file in
$CATALINA_HOME\conf. This file can be used as base for an application specific logging
properties file

## 7.2 Specify file handler in logging.properties files (Scored)

Level: L1

Add the following entries to your logging.properties file if they do not exist.

```text
handlers=org.apache.juli.FileHandler, java.util.logging.ConsoleHandler
```

Ensure logging is not off and set the logging level to the desired level such as:

```text
org.apache.juli.FileHandler.level=FINEST
```

## 7.3 Ensure className is set correctly in context.xml (Scored)

Level: L2

Add the following statement into the $CATALINA_BASE\\META-INF\context.xml file if it
does not already exist.

```text
<Valve
className="org.apache.catalina.valves.AccessLogValve" directory="$CATALINA_HOME/logs/"
prefix="access_log"
fileDateFormat="yyyy-MM-dd.HH"
suffix=".log"
pattern="%t %H cookie:%{SESSIONID}c request:%{SESSIONID}r %m %U %s %q %r"
/>
```

## 7.4 Ensure directory in context.xml is a secure location (Scored)

Level: L1

Perform the following:
1. Add the following statement into the $CATALINA_BASE\\<app-name\>\META-
INF\context.xml file if it does not already exist.

```text
<Valve className="org.apache.catalina.valves.AccessLogValve" directory="$CATALINA_HOME/logs/"
prefix="access_log" fileDateFormat="yyyy-MM-dd.HH" suffix=".log" pattern="%t %H cookie:%{SESSIONID}c request:%{SESSIONID}r %m %U %s %q %r"
/>
```

2. Set the location pointed to by the directory attribute to be owned by
tomcat_admin:tomcat with permissions of o-rwx.

```text
# chown tomcat_admin:tomcat $CATALINA_HOME/logs
# chmod o-rwx $CATALINA_HOME/logs
```

## 7.5 Ensure pattern in context.xml is correct (Scored)

Level: L1

Add the following statement into the $CATALINA_BASE\\<app-name\>\META-
INF\context.xml file if it does not already exist.

```text
<Valve
className="org.apache.catalina.valves.AccessLogValve" directory="$CATALINA_HOME/logs/" prefix="access_log" fileDateFormat="yyyy-MM-dd.HH" suffix=".log"
pattern="%h %t %H cookie:%{SESSIONID}c request:%{SESSIONID}r %m %U %s %q %r"
/>
```

## 7.6 Ensure directory in logging.properties is a secure location (Scored)

Level: L1

Perform the following:
1. Add the following properties into your logging.properties file if they do not exist

```text
<application_name>.org.apache.juli.FileHandler.directory=<log_location> <application_name>.org.apache.juli.FileHandler.prefix=<application_name>
```

2. Set the location pointed to by the directory attribute to be owned by
tomcat_admin:tomcat with permissions of o-rwx.

```text
# chown tomcat_admin:tomcat <log_location>
# chmod o-rwx <log_location>
```

## 7.7 Configure log file size limit (Scored)

Level: L2

Create the following entry in your logging.properties file. This field is specified in bytes.

```text
java.util.logging.FileHandler.limit=10000
```

## 8.1 Restrict runtime access to sensitive packages (Scored)

Level: L1

Edit $CATALINA_BASE/conf/catalina.properties by adding allowed packages to the
package.access list:

```text
package.access = sun.,org.apache.catalina.,org.apache.coyote.,org.apache.tomcat., org.apache.jasper
```

## 9.1 Starting Tomcat with Security Manager (Scored)

Level: L1

The security policies implemented by the Java SecurityManager are configured in the
$CATALINA_HOME/conf/catalina.policy file. Once you have configured the catalina.policy
file for use with a SecurityManager, Tomcat can be started with a SecurityManager in place
by using the --security option:

```text
$ $CATALINA_HOME/bin/catalina.sh start -security (Unix)
C:\> %CATALINA_HOME%\bin\catalina start -security (Windows)
```

## 9.2 Disabling auto deployment of applications (Scored)

Level: L2

In the $CATALINA_HOME/conf/server.xml file, change autoDeploy to false.

```text
autoDeploy="false"
```

## 9.3 Disable deploy on startup of applications (Scored)

Level: L2

In the $CATALINA_HOME/conf/server.xml file, change deployOnStartup to false.

```text
deployOnStartup="false"
```

## 10.1 Ensure Web content directory is on a separate partition from the Tomcat system files (Not Scored)

Level: L1

Move the web content files to a separate partition from the tomcat system files and update
your configuration.

## 10.2 Restrict access to the web administration (Not Scored)

Level: L2

For the administration application, edit $CATALINA_HOME/conf/server.xml and
uncomment the following:

```text
<Valve className="org.apache.catalina.valves.RemoteAddrValve" allow="127\.0\.0\.1"/>
```

Note: The RemoteAddrValve property expects a regular expression, therefore periods and
other regular expression meta-characters must be escaped.

## 10.3 Restrict manager application (Not Scored)

Level: L2

For the manager application, edit $CATALINA_HOME/webapps/host-
manager/manager.xml, and add the bolded line:

```text
<Context path="/manager" docBase="${catalina.home}/server/webapps/manager" debug="0" privileged="true">
<Valve className="org.apache.catalina.valves.RemoteAddrValve" allow="127\.0\.0\.1"/> <!-- Link to the user database we will get roles from -->
 <ResourceLink name="users" global="UserDatabase"
 type="org.apache.catalina.UserDatabase"/>
</Context>
```

Add hosts, comma separated, which are allowed to access the admin application.
Note: The RemoteAddrValve property expects a regular expression, therefore periods and
other regular expression meta-characters must be escaped.

## 10.4 Force SSL when accessing the manager application (Scored)

Level: L1

Set $CATALINA_HOME/webapps/manager/WEB-INF/web.xml:

```text
<security-constraint>
  <user-data-constraint>
    <transport-guarantee>CONFIDENTIAL<</transport-guarantee>>
  <user-data-constraint>
</security-constraint>
```

## 10.5 Rename the manager application (Scored)

Level: L2

Perform the following to rename the manager application:
1. Rename the manager application XML file:

```text
# mv $CATALINA_HOME/webapps/host-manager/manager.xml \
$CATALINA_HOME/webapps/host-manager/new-name.xml
```

2. Update the docBase attribute within $CATALINA_HOME/webapps/host-manager/new-
name.xml to ${catalina.home}/server/webapps/new-name
3. Move $CATALINA_HOME/webapps/manager to $CATALINA_HOME/webapps/new-
name

```text
# mv $CATALINA_HOME/webapps/manager $CATALINA_HOME/webapps/new-name
```

## 10.6 Enable strict servlet Compliance (Scored)

Level: L1

Start Tomcat with strict compliance enabled. Add the following to your startup script.

```text
-Dorg.apache.catalina.STRICT_SERVLET_COMPLIANCE=true
```

## 10.7 Turn off session façade recycling (Scored)

Level: L1

Start Tomcat with RECYCLE_FACADES set to false. Add the following to your startup script.

```text
-Dorg.apache.catalina.connector.RECYCLE_FACADES=false
```

## 10.8 Do not allow additional path delimiters (Scored)

Level: L2

Start Tomcat with ALLOW_BACKSLASH set to false and ALLOW_ENCODED_SLASH set to
false. Add the following to your startup script.

```text
-Dorg.apache.catalina.connector.CoyoteAdapter.ALLOW_BACKSLASH=false -Dorg.apache.tomcat.util.buf.UDecoder.ALLOW_ENCODED_SLASH=false
```

## 10.9 Do not allow custom header status messages (Scored)

Level: L2

Start Tomcat with USE_CUSTOM_STATUS_MSG_IN_HEADER set to false. Add the following
to your startup script.

```text
-Dorg.apache.coyote.USE_CUSTOM_STATUS_MSG_IN_HEADER=false
```

## 10.10 Configure connectionTimeout (Scored)

Level: L2

Within $CATALINA_HOME/conf/server.xml ensure each connector is configured to the
connectionTimeout setting that is optimal based on hardware resources, load, and number
of concurrent connections.

```text
connectionTimeout="60000"
```

## 10.11 Configure maxHttpHeaderSize (Scored)

Level: L2

Within $CATALINA_HOME/conf/server.xml ensure each connector is configured to the
appropriate maxHttpHeaderSize setting.

```text
maxHttpHeaderSize=”8192”
```

## 10.12 Force SSL for all applications (Scored)

Level: L2

In $CATALINA_HOME/conf/web.xml, set the following:

```text
<user-data-constraint>
  <transport-guarantee>CONFIDENTIAL</transport-guarantee>
<user-data-constraint>
```

## 10.13 Increase the entropy in session identifiers (Scored)

Level: L1

In $CATALINA_HOME/conf/context.xml, set the following:

```text
<Manager ... secureRandomClass="java.security.SecureRandom" />
```

## 10.14 Do not allow symbolic linking (Scored)

Level: L1

In all context.xml, set the allowLinking attribute to false:

```text
<Context ... allowLinking=”false” />
```

## 10.15 Do not run applications as privileged (Scored)

Level: L1

In all context.xml, set the privileged attribute to false unless it is required like the
manager application:

```text
<Context ... privileged=”false” />
```

## 10.16 Do not allow cross context requests (Scored)

Level: L1

In all context.xml, set the crossContext attribute to false:

```text
<Context ... crossContext=”false” />
```

## 10.17 Do not resolve hosts on logging valves (Scored)

Level: L2

In all context.xml and server.xml that have Valve nodes, set the resolveHosts attribute
to false:

```text
<Valve ... resolveHosts=”false” />
```

## 10.18 Enable memory leak listener (Scored)

Level: L1

Uncomment the JRE Memory Leak Prevention Listener in
$CATALINA_HOME/conf/server.xml

```text
<Listener className="org.apache.catalina.core.JreMemoryLeakPreventionListener" />
```

## 10.19 Setting Security Lifecycle Listener (Scored)

Level: L1

To enabled it uncomment the listener in $CATALINA_BASE/conf/server.xml. If the
operating system supports umask then the line in $CATALINA_HOME/bin/catalina.sh that
obtains the umask also needs to be uncommented.
Within Server elements add:
 checkedOsUsers: A comma separated list of OS users that must not be used to start
Tomcat. If not specified, the default value of root is used.
 minimumUmask: The least restrictive umask that must be configured before Tomcat
will start. If not specified, the default value of 0007 is used.

```text
<Listener className="org.apache.catalina.security.SecurityListener" checkedOsUsers="alex,bob" minimumUmask="0007" />
```

## 10.20 use the logEffectiveWebXml and metadata-complete settings for deploying applications in production (Scored)

Level: L1

 Set the metadata-complete value in the web.xml in each of applications to true,
the web.xml contains a metadata-complete attribute in the web-app element whose
binary value defines whether other sources of metadata should be considered when
deploying this web application, this includes annotations on class files
(@WebServlet, but also @WebListener, @WebFilter, ...), web-fragment.xml as well
as classes located in WEB-INF/classes. If set to true all of these will be ignored
and web.xml is the only metadata considered.
NOTE: "The metadata-complete option is not enough to disable all of annotation
scanning. If there is a ServletContainerInitializer with a @HandlesTypes annotation,
Tomcat has to scan your application for classes that use annotations or interfaces
specified in that annotation.
 Set the logEffectiveWebXml value in the context.xml in each of applications to true
