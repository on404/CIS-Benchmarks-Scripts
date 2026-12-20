# Remediation steps - CIS Apache Tomcat 8 Benchmark v1.1.0 (archived)

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 Remove extraneous files and directories (Scored)

Level: L2

Perform the following to remove extraneous resources:

```text
$ rm -rf $CATALINA_HOME/webapps/docs \
     $CATALINA_HOME/webapps/examples \
     $CATALINA_HOME/webapps/ROOT
```

If the Manager and HOST-Manager application are not utilized, also remove the following
resources:

```text
$ rm –rf $CATALINA_HOME/webapps/host-manager \
     $CATALINA_HOME/webapps/manager \
```

## 1.2 Disable Unused Connectors (Not Scored)

Level: L2

Within the $CATALINA_HOME/conf/server.xml, remove, or comment out, every unused
Connectors. For example, to disable an instance of the HTTPConnector, remove the
following:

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

2. Navigate to the util directory which was created

```text
cd org/apache/catalina/util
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

Perform the following to alter the server version string which gets displayed when clients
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

Perform the following to prevent Tomcat from advertising its presence via the X-PoweredBy
HTTP header.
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
$CATALINA_HOME/conf/server.xml. Set the server attribute value to anything except
a blank string.

## 2.5 Disable client facing Stack Traces (Scored)

Level: L1

Perform the following to prevent Tomcat from providing debug information to the
requestor during runtime errors:
1. Create a web page that contains the logic or message you wish to invoke when
encountering a runtime error. For example purposes, assume this page is located at
/error.jsp.
2. Add a child element, \<error-page\>, to the \<web-app\> element, in the
$CATALINA_HOME/conf/web.xml file.
3. Add a child element, \<exception-type\>, to the \<error-page\> element. Set the value
of the \<exception-type\> element to java.lang.Throwable.
4. Add a child element \<location\> to the \<error-page\> element. Set the value of the
\<location\> element to the location of page created in step 1.
The resulting entry will look as follows:

```text
<error-page>
<span> <exception-type>java.lang.Throwable</exception-type>
 <location>/error.jsp</location>
</error-page>
```

## 2.6 Turn off TRACE (Scored)

Level: L1

Perform the following to prevent Tomcat from accepting a TRACE request:
Set the allowTrace attribute for each Connector specified in
$CATALINA_HOME/conf/server.xml to false.

```text
<Connector ... allowTrace="false" />
```

Alternatively, ensure the allowTrace attribute is absent from each Connector specified in
$CATALINA_HOME/conf/server.xml.

## 2.7 Ensure Sever Header is Modified To Prevent Information Disclosure (Not Scored)

Level: L2

In $CATALINA_HOME/conf/server.xml, add the server directive to the connector as shown
below replacing apache with the text of your choosing. This text should not help in
identifying the server.

```text
<Connector port="8443" server=”I am a teapot" redirectPort="8080" />
```

Scripted:
• If you do not have the header defined:

```text
sed -ir 's/Connector/Connector server=”I am a teapot"/g' $CATALINA_HOME/conf/server.xml
```

• If you already have a header but it is still revealing

```text
sed -ir 's/server="[^"]*"/server="I Am A Teapot"/g' $CATALINA_HOME/conf/server.xml
```

## 3.1 Set a nondeterministic Shutdown command value (Scored)

Level: L1

Perform the following to set a nondeterministic value for the shutdown attribute.
Update the shutdown attribute in $CATALINA_HOME/conf/server.xml as follows:

```text
<Server port="8005" shutdown="NONDETERMINISTICVALUE">
```

Note: NONDETERMINISTICVALUE should be replaced with a sequence of random characters.

## 3.2 Disable the Shutdown port (Not Scored)

Level: L2

Set the port to -1 in the $CATALINA_HOME/conf/server.xml to disable the shutdown port

```text
<Server port="-1" shutdown="SHUTDOWN">
```

## 4.1 Restrict access to $CATALINA_HOME (Scored)

Level: L1

Perform the following to establish the recommended state:
1. Set the ownership of the $CATALINA_HOME to tomcat_admin:tomcat.

```text
# chown tomcat_admin.tomcat $CATALINA_HOME
```

2. Remove write permissions for the group and read, write, and execute permissions
for the world

```text
# chmod g-w,o-rwx $CATALINA_HOME
```

## 4.2 Restrict access to $CATALINA_BASE (Scored)

Level: L1

Perform the following to establish the recommended state:
1. Set the ownership of the $CATALINA_BASE to tomcat_admin:tomcat.

```text
# chown tomcat_admin.tomcat $CATALINA_BASE
```

2. Remove write permissions for the group and read, write, and execute permissions
for the world

```text
# chmod g-w,o-rwx $CATALINA_BASE
```

## 4.3 Restrict access to Tomcat configuration directory (Scored)

Level: L1

Perform the following to restrict access to Tomcat configuration files:
1. Set the ownership of the $CATALINA_HOME/conf to tomcat_admin:tomcat.

```text
# chown tomcat_admin:tomcat $CATALINA_HOME/conf
```

2. Remove write permissions for the group and read, write, and execute permissions
for the world.

```text
# chmod g-w,o-rwx $CATALINA_HOME/conf
```

## 4.4 Restrict access to Tomcat logs directory (Scored)

Level: L1

Perform the following to restrict access to Tomcat log files:
1. Set the ownership of the $CATALINA_HOME/logs to tomcat_admin:tomcat.

```text
# chown tomcat_admin:tomcat $CATALINA_HOME/logs
```

2. Remove read, write, and execute permissions for the world

```text
# chmod o-rwx $CATALINA_HOME/logs
```

## 4.5 Restrict access to Tomcat temp directory (Scored)

Level: L1

Perform the following to restrict access to Tomcat temp directory:
1. Set the ownership of the $CATALINA_HOME/temp to tomcat_admin:tomcat.

```text
# chown tomcat_admin:tomcat $CATALINA_HOME/temp
```

2. Remove read, write, and execute permissions for the world

```text
# chmod o-rwx $CATALINA_HOME/temp
```

## 4.6 Restrict access to Tomcat binaries directory (Scored)

Level: L1

Perform the following to restrict access to Tomcat bin directory:
1. Set the ownership of the $CATALINA_HOME/bin to tomcat_admin:tomcat.

```text
# chown tomcat_admin:tomcat $CATALINA_HOME/bin
```

2. Remove read, write, and execute permissions for the world

```text
# chmod g-w,o-rwx $CATALINA_HOME/bin
```

## 4.7 Restrict access to Tomcat web application directory (Scored)

Level: L1

Perform the following to restrict access to Tomcat webapps directory:
1. Set the ownership of the $CATALINA_HOME/webapps to tomcat_admin:tomcat.

```text
# chown tomcat_admin:tomcat $CATALINA_HOME/webapps
```

2. Remove read, write, and execute permissions for the world.

```text
# chmod g-w,o-rwx $CATALINA_HOME/webapps
```

## 4.8 Restrict access to Tomcat catalina.properties (Scored)

Level: L1

Perform the following to restrict access to catalina.properties:
1. Set the ownership of the $CATALINA_HOME/conf/catalina.properties to
tomcat_admin:tomcat.

```text
# chown tomcat_admin:tomcat $CATALINA_HOME/conf/catalina.properties
```

2. Set the permissions of the $CATALINA_HOME/conf/catalina.properties to 600

```text
# chmod 600 $CATALINA_HOME/conf/catalina.properties
```

## 4.9 Restrict access to Tomcat catalina.policy (Scored)

Level: L1

Perform the following to restrict access to $CATALINA_HOME/conf/catalina.policy.
1. Set the owner and group owner of the contents of
$CATALINA_HOME/conf/catalina.policy to tomcat_admin:tomcat.

```text
# chown tomcat_admin:tomcat $CATALINA_HOME/conf/catalina.policy
```

2. Set the permissions of the $CATALINA_HOME/conf/catalina.policy file to 600.

```text
# chmod 600 $CATALINA_HOME/conf/catalina.policy
```

## 4.10 Restrict access to Tomcat context.xml (Scored)

Level: L1

Perform the following to restrict access to context.xml:
1. Set the ownership of the $CATALINA_HOME/conf/context.xml to
tomcat_admin:tomcat.

```text
# chown tomcat_admin:tomcat $CATALINA_HOME/conf/context.xml
```

2. Set the permissions for the $CATALINA_HOME/conf/context.xml to 600.

```text
# chmod 600 $CATALINA_HOME/conf/context.xml
```

## 4.11 Restrict access to Tomcat logging.properties (Scored)

Level: L1

Perform the following to restrict access to logging.properties:
1. Set the ownership of the $CATALINA_HOME/conf/logging.properties to
tomcat_admin:tomcat.

```text
# chown tomcat_admin:tomcat $CATALINA_HOME/conf/logging.properties
```

2. Set the permissions for the $CATALINA_HOME/conf/logging.properties file to 600.

```text
# chmod 600 $CATALINA_HOME/conf/logging.properties
```

## 4.12 Restrict access to Tomcat server.xml (Scored)

Level: L1

Perform the following to restrict access to server.xml:
1. Set the ownership of the $CATALINA_HOME/conf/server.xml to
tomcat_admin:tomcat.

```text
# chown tomcat_admin:tomcat $CATALINA_HOME/conf/server.xml
```

2. Set the permissions of the $CATALINA_HOME/conf/server.xml to 600

```text
# chmod 600 $CATALINA_HOME/conf/server.xml
```

## 4.13 Restrict access to Tomcat tomcat-users.xml (Scored)

Level: L1

Perform the following to restrict access to tomcat-users.xml:
1. Set the ownership of the $CATALINA_HOME/conf/tomcat-users.xml to
tomcat_admin:tomcat.

```text
# chown tomcat_admin:tomcat $CATALINA_HOME/conf/tomcat-users.xml
```

2. Set the permissions of the $CATALINA_HOME/conf/tomcat-users.xml to 600

```text
# chmod 600 $CATALINA_HOME/conf/tomcat-users.xml
```

## 4.14 Restrict access to Tomcat web.xml (Scored)

Level: L1

Perform the following to restrict access to web.xml:
1. Set the ownership of the $CATALINA_HOME/conf/web.xml to tomcat_admin:tomcat.

```text
# chown tomcat_admin:tomcat $CATALINA_HOME/conf/web.xml
```

2. Set the permissions for the $CATALINA_HOME/conf/web.xml file to 400.

```text
# chmod 400 $CATALINA_HOME/conf/web.xml
```

## 5.1 Use secure Realms (Scored)

Level: L2

Set the Realm className setting in $CATALINA_HOME/conf/server.xml to one of the
appropriate realms.

## 5.2 Use LockOut Realms (Scored)

Level: L2

Create a lockout realm wrapping the main realm similar to the example below:

```text
<Realm className="org.apache.catalina.realm.LockOutRealm" failureCount="3" lockOutTime="600" acheSize="1000" cacheRemovalWarningTime="3600">
    <Realm className="org.apache.catalina.realm.DataSourceRealm" dataSourceName=... />
</Realm>
```

## 6.1 Setup Client-cert Authentication (Scored)

Level: L2

In the Connector element, set the clientAuth to true and, in Tomcat 8.5.x, set the
certificateVerification to required

```text
<Connector
     port="8443" minProcessors="5" maxProcessors="75"
     enableLookups="true" disableUploadTimeout="true"
     acceptCount="100" debug="0" scheme="https" secure="true";
     clientAuth="true" sslProtocol="TLS"/>
...
<Connector ...>
     <SSLHostConfig
      certificateVerification="required"
     />
```

## 6.2 Ensure SSLEnabled is set to True for Sensitive Connectors (Not Scored)

Level: L1

In server.xml, set the SSLEnabled attribute to true for each Connector that sends or
receives sensitive information:

```text
<Connector
 …
 SSLEnabled="true"
 …
/>
```

## 6.3 Ensure scheme is set accurately (Scored)

Level: L1

In server.xml, set the Connector’s scheme attribute to http for Connectors operating over
HTTP. Set the Connector’s scheme attribute to https for Connectors operating over HTTPS.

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
Connectors having SSLEnabled set to true. Set the secure attribute to false for those
Connectors having SSLEnabled set to false.

```text
<Connector SSLEnabled="true"
    …
    secure="true"
    …
/>
…
<Connector SSLEnabled="false"
    …
    secure="false"
    …
/>
```

## 6.5 Ensure SSL Protocol is set to TLS for Secure Connectors (Scored)

Level: L1

In server.xml, set the sslProtocol attribute to TLS for Connectors having SSLEnabled set
to true.

```text
<Connector
…
sslProtocol="TLS"
…
/>
```

In Tomcat 8.5.x using JSSE, set it to TLS or alternatively remove it.

```text
<Connector
…
    <SSLHostConfig
        …
        sslProtocol="TLS"
…
/>
```

## 6.6 Control the maximum size of a POST request that will be parsed for parameter (Scored)

Level: L1

Set the maxPostSize attributes to each Connector specified in
$CATALINA_HOME/conf/server.xml per requirement.

```text
<Connector
...
maxPostSize=2097152
...
```

## 7.1 Application specific logging (Scored)

Level: L2

Create a logging.properties file and place that into your application WEB-INF/classes
directory.
Note: By default, installing Tomcat places a logging.properties file in
$CATALINA_HOME/conf. This file can be used as base for an application specific logging
properties file.

## 7.2 Specify file handler in logging.properties files (Scored)

Level: L1

Add the following entries to your logging.properties file if they do not exist.

```text
handlers=...,<prefix>org.apache.juli.FileHandler,...
```

Ensure logging is not off and set the logging level to the desired level such as:

```text
<prefix>org.apache.juli.FileHandler.level=FINEST
```

## 7.3 Ensure className is set correctly in context.xml (Scored)

Level: L2

Add the following statement into the $CATALINA_HOME/webapps/\<app name\>/META-
INF/context.xml file if it does not already exist.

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
1. Add the following statement into the $CATALINA_HOME/webapps/\<app name\>/META-
INF/context.xml file if it does not already exist.

```text
<Valve className="org.apache.catalina.valves.AccessLogValve" directory="$CATALINA_HOME/logs/"
prefix="access_log" fileDateFormat="yyyy-MM-dd.HH" suffix=".log" pattern="%t %H cookie:%{SESSIONID}c
request:%{SESSIONID}r %m %U %s %q %r”/>
```

2. Set the location pointed to by the directory attribute to be owned by
tomcat_admin:tomcat with permissions of o-rwx.

```text
# chown tomcat_admin:tomcat $CATALINA_HOME/logs
# chmod o-rwx $CATALINA_HOME/logs
```

## 7.5 Ensure pattern in context.xml is correct (Scored)

Level: L1

Add the following statement into the $CATALINA_HOME/webapps/\<app name\>/META-
INF/context.xml file if it does not already exist.

```text
<Valve
className="org.apache.catalina.valves.AccessLogValve" directory="$CATALINA_HOME/logs/" prefix="access_log" fileDateFormat="yyyy-MM-dd.HH" suffix=".log"
pattern="%h %t %H cookie:%{SESSIONID}c request:%{SESSIONID}r %m %U %s %q %r" />
```

## 7.6 Ensure directory in logging.properties is a secure location (Scored)

Level: L1

Perform the following:
1. Add the following properties into your logging.properties file if they do not exist

```text
<application_name>.org.apache.juli.FileHandler.directory=<log_location><application_name>.org.apache.juli.FileHandler.prefix=<application_name>
```

2. Set the location pointed to by the directory attribute to be owned by
tomcat_admin:tomcat with permissions of o-rwx.

```text
# chown tomcat_admin:tomcat <log_location>
# chmod o-rwx <log_location>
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
$CATALINA_HOME/conf/catalina.policy file. Once you have configured the
catalina.policy file for use with a SecurityManager, Tomcat can be started with a
SecurityManager in place by using the --security option:
On Unix:

```text
$ $CATALINA_HOME/bin/catalina.sh start -security
```

On Windows:

```text
C:\> %CATALINA_HOME%\bin\catalina start -security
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

## 10.2 Restrict access to the web administration application (Not Scored)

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

For the manager application, edit
$CATALINA_HOME/conf/\<enginename\>/\<hostname\>/manager.xml, and add the bolded line:

```text
<Context path="/manager" docBase="${catalina.home}/webapps/manager" debug="0" privileged="true">
<Valve className="org.apache.catalina.valves.RemoteAddrValve" allow="127\.0\.0\.1"/>
<!-- Link to the user database we will get roles from -->
 <ResourceLink name="users" global="UserDatabase"
 type="org.apache.catalina.UserDatabase"/>
</Context>
```

Add hosts, comma separated, which are allowed to access the admin application.
Note: The RemoteAddrValve property expects a regular expression, therefore periods and
other regular expression meta-characters must be escaped.

## 10.4 Force SSL when accessing the manager application (Scored)

Level: L1

Set \<transport-guarantee\> to CONFIDENTIAL in $CATALINA_HOME/webapps/manager/WEB-
INF/web.xml:

```text
<security-constraint>
  <user-data-constraint>
    <transport-guarantee>CONFIDENTIAL</transport-guarantee>
  <user-data-constraint>
</security-constraint>
```

## 10.5 Rename the manager application (Scored)

Level: L2

Perform the following to rename the manager application:
1. Rename the manager application XML file:

```text
# mv $CATALINA_HOME/webapps/host-manager/manager.xml \
$CATALINA_HOME/webapps/host-manager/<new-name>.xml
```

2. Update the docBase attribute within $CATALINA_HOME/webapps/host-
manager/\<new-name\>.xml to $CATALINA_HOME/webapps/\<new-name\>
3. Move $CATALINA_HOME/webapps/manager to $CATALINA_HOME/webapps/\<new-name\>

```text
# mv $CATALINA_HOME/webapps/manager $CATALINA_HOME/webapps/<new-name>
```

## 10.6 Enable strict servlet Compliance (Scored)

Level: L1

To start Tomcat with strict compliance enabled, add -
Dorg.apache.catalina.STRICT_SERVLET_COMPLIANCE=true the to the startup script.

## 10.7 Turn off session facade recycling (Scored)

Level: L1

To start Tomcat with RECYCLE_FACADES set to true, add
Dorg.apache.catalina.connector.RECYCLE_FACADES=true to your startup script.

## 10.8 Do not allow additional path delimiters (Scored)

Level: L2

To start Tomcat with ALLOW_BACKSLASH and ALLOW_ENCODED_SLASH set to false, add -
Dorg.apache.catalina.connector.CoyoteAdapter.ALLOW_BACKSLASH=false and -
Dorg.apache.tomcat.util.buf.UDecoder.ALLOW_ENCODED_SLASH=false to your startup
script.

## 10.9 Do not allow custom header status messages (Scored)

Level: L2

To start Tomcat with USE_CUSTOM_STATUS_MSG_IN_HEADER set to false, add -
Dorg.apache.coyote.USE_CUSTOM_STATUS_MSG_IN_HEADER=false to your startup script.

## 10.10 Configure connectionTimeout (Scored)

Level: L2

Set the connectionTimeoutfor each connector in $CATALINA_HOME/conf/server.xml to
optimal number of milliseconds based on hardware resources, load, and number of
concurrent connections.

```text
connectionTimeout="60000"
```

## 10.11 Configure maxHttpHeaderSize (Scored)

Level: L2

Set maxHttpHeaderSize for each connector in $CATALINA_HOME/conf/server.xml to the
appropriate setting.

```text
maxHttpHeaderSize=”8192”
```

## 10.12 Force SSL for all applications (Scored)

Level: L2

Set transport-guarantee to CONFIDENTIAL in $CATALINA_HOME/conf/web.xml:

```text
<user-data-constraint>
  <transport-guarantee>CONFIDENTIAL</transport-guarantee>
<user-data-constraint>
```

## 10.13 Do not allow symbolic linking (Scored)

Level: L1

In all context.xml, set the allowLinking attribute to false:

```text
<Context
...
    <Resources ... allowLinking=”false” />
...
</Context>
```

## 10.14 Do not run applications as privileged (Scored)

Level: L1

Set the privileged attribute in all context.xml files to false unless it is required as for the
manager application:

```text
<Context ... privileged=”false” />
```

## 10.15 Do not allow cross context requests (Scored)

Level: L1

Set the crossContext attribute in all context.xml files to false:

```text
<Context ... crossContext=”false” />
```

## 10.16 Do not resolve hosts on logging valves (Scored)

Level: L2

In Connector elements, set the enableLookups attribute to false or remove it.

```text
<Connector ... enableLookups="false" />
```

## 10.17 Enable memory leak listener (Scored)

Level: L1

Uncomment the JRE Memory Leak Prevention Listener in

```text
$CATALINA_HOME/conf/server.xml
<Listener className="org.apache.catalina.core.JreMemoryLeakPreventionListener" />
```

## 10.18 Setting Security Lifecycle Listener (Scored)

Level: L1

Uncomment the listener in $CATALINA_HOME/conf/server.xml. If the operating system
supports umask then the line in $CATALINA_HOME/bin/catalina.sh that obtains the umask
also needs to be uncommented.
Within Server elements add:
• checkedOsUsers: A comma separated list of OS users that must not be used to start
Tomcat. If not specified, the default value of root is used.
• minimumUmask: The least restrictive umask that must be configured before Tomcat
will start. If not specified, the default value of 0007 is used.

```text
<Listener className="org.apache.catalina.security.SecurityListener" checkedOsUsers="alex,bob" minimumUmask="0007" />
```

## 10.19 Use the logEffectiveWebXml and metadata-complete settings for deploying applications in production (Scored)

Level: L1

• Set the metadata-complete value in the web.xml in each of the applications to true.
Note: The metadata-complete option is not enough to disable all of annotation
scanning. If there is a ServletContainerInitializer with a @HandlesTypes
annotation, Tomcat has to scan your application for classes that use annotations or
interfaces specified in that annotation.
• Set the logEffectiveWebXml value in the context.xml in each of the application to
true.

## 11.1 Limit HTTP Request Methods (Scored) (Scored)

Level: L1

Perform the following to prevent Tomcat from accepting PUT or DELETE methods:
1. Locate web.xml under $CATALINA_HOME/conf
2. Find the init param readonly, remove it or set its value with true

```text
<init-param>
   <param-name>readonly</param-name>
   <param-value>true</param-value>
</init-param>
```
