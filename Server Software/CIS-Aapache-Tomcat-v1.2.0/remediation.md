# Remediation steps - CIS Aapache Tomcat Benchmark v1.2.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 Remove extraneous files and directories (Manual)

Level: L2

Perform the following to remove extraneous resources:

```text
$ rm -rf $CATALINA_HOME/webapps/docs \
     $CATALINA_HOME/webapps/examples \
     $CATALINA_HOME/webapps/ROOT
```

If the Manager and HOST-Manager application are not utilized, also remove the
following resources:

```text
$ rm –rf $CATALINA_HOME/webapps/host-manager \
     $CATALINA_HOME/webapps/manager
```

## 1.2 Disable Unused Connectors (Manual)

Level: L2

Within the $CATALINA_HOME/conf/server.xml, remove, or comment out, each unused
Connector. For example, to disable an instance of the HTTPConnector, remove the
following:

```text
<Connector className="org.apache.catalina.connector.http.HttpConnector"
...
connectionTimeout="60000"/>
```

## 2.1 Alter the Advertised server.info String (Manual)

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

## 2.2 Alter the Advertised server.number String (Manual)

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

## 2.3 Alter the Advertised server.built Date (Manual)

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

## 2.4 Disable X-Powered-By HTTP Header and Rename the Server Value for all Connectors (Automated)

Level: L2

Perform the following to prevent Tomcat from advertising its presence via the X-
PoweredBy HTTP header.
1. Add the xpoweredBy attribute to each Connector specified in
$CATALINA_HOME/conf/server.xml. Set the xpoweredBy attributes value to
false.

```text
<Connector
...
xpoweredBy="false" />
```

Alternatively, ensure the xpoweredBy attribute for each Connector specified in
$CATALINA_HOME/conf/server.xml is absent.
2. Add the server attribute to each Connector specified in
$CATALINA_HOME/conf/server.xml. Set the server attribute value to anything
except a blank string.

## 2.5 Disable client facing Stack Traces (Manual)

Level: L1

Perform the following to prevent Tomcat from providing debug information to the
requestor during runtime errors:
1. Create a web page that contains the logic or message you wish to invoke when
encountering a runtime error. For example purposes, assume this page is
located at /error.jsp.
2. Add a child element, \<error-page\>, to the \<web-app\> element, in the
$CATALINA_HOME/conf/web.xml file.
3. Add a child element, \<exception-type\>, to the \<error-page\> element. Set the
value of the \<exception-type\> element to java.lang.Throwable.
4. Add a child element \<location\> to the \<error-page\> element. Set the value of
the \<location\> element to the location of page created in step 1.
The resulting entry will look as follows:

```text
<error-page>
 <exception-type>java.lang.Throwable</exception-type>
 <location>/error.jsp</location>
</error-page>
```

## 2.6 Turn off TRACE (Automated)

Level: L1

Perform the following to prevent Tomcat from accepting a TRACE request:
1. Set the allowTrace attribute for each Connector specified in
$CATALINA_HOME/conf/server.xml to false.

```text
<Connector ... allowTrace="false" />
```

Alternatively, ensure the allowTrace attribute is absent from each Connector
specified in $CATALINA_HOME/conf/server.xml.
2. Add the \<url-pattern\>/*\</url-pattern\> inside the \<web-resource-collection\>
element of your application’s WEB-INF/web.xml.

```text
<security-constraint>
    <web-resource-collection>
        <web-resource-name>Protected Application</web-resource-name>
        <url-pattern>/*</url-pattern>
    </web-resource-collection>
    <auth-constraint>
        <role-name>authenticated-user</role-name>
    </auth-constraint>
</security-constraint>`
3. Add the following as a child of the `web-app` root element, if present, in each web applications `web.xml`:
```

\<security-constraint\> \<web-resource-collection\> \<web-resource-name\>restricted
methods\</web-resource-name\> ... \<http-method\>TRACE\</http-method\> ... \</web-
resource-collection\> ... \</security-constraint\> ```

## 2.7 Remove the Server Header To Prevent Information Disclosure (Automated)

Level: L2

Edit $CATALINA_BASE/conf/server.xml and remove the server attribute from all active
HTTP and HTTPS Connector elements. Restart Tomcat and verify that HTTP
responses no longer disclose a Server header.

## 3.1 Set a nondeterministic Shutdown command value (Automated)

Level: L1

Perform the following to set a nondeterministic value for the shutdown attribute.
Update the shutdown attribute in $CATALINA_HOME/conf/server.xml as follows:

```text
<Server port="8005" shutdown="NONDETERMINISTICVALUE">
```

Note: NONDETERMINISTICVALUE should be replaced with a sequence of random
characters.

## 3.2 Disable the Shutdown port (Automated)

Level: L2

Set the port to -1 in the $CATALINA_HOME/conf/server.xml to disable the shutdown
port:

```text
<Server port="-1" shutdown="SHUTDOWN">
```

## 4.1 Restrict access to $CATALINA_HOME (Automated)

Level: L1

Perform the following to establish the recommended state on $CATALINA_HOME.
Ownership of the directory should be 'tomcat_admin' and the owenrs group should be
'tomcat'.
Permissions should block read, write, and execute for the world (o-rwx) and block write
access to the group (g-w).
1. Set the ownership of the $CATALINA_HOME to tomcat_admin:tomcat.

```text
# chown tomcat_admin.tomcat $CATALINA_HOME
```

2. Remove write permissions for the group and read, write, and execute
permissions for the world and block write access to the group (g-w).

```text
# chmod g-w,o-rwx $CATALINA_HOME
```

## 4.2 Restrict access to $CATALINA_BASE (Automated)

Level: L1

Perform the following to establish the recommended state on $CATALINA_BASE.
Ownership of the directory should be 'tomcat_admin' and the owenrs group should be
'tomcat'.
Permissions should block read, write, and execute for the world (o-rwx) and block write
access to the group (g-w).
1. Set the ownership of the $CATALINA_BASE to tomcat_admin:tomcat.

```text
# chown tomcat_admin.tomcat $CATALINA_BASE
```

2. Remove write permissions for the group and read, write, and execute
permissions for the world and block write access to the group (g-w).

```text
# chmod g-w,o-rwx $CATALINA_BASE
```

## 4.3 Restrict access to Tomcat configuration directory (Automated)

Level: L1

Perform the following to establish the recommended state on $CATALINA_HOME/conf.
Ownership of the directory should be 'tomcat_admin' and the owenrs group should be
'tomcat'.
Permissions should block read, write, and execute for the world (o-rwx) and block write
access to the group (g-w).
1. Set the ownership of the $CATALINA_HOME/conf to tomcat_admin:tomcat.

```text
# chown tomcat_admin.tomcat $CATALINA_HOME/conf
```

2. Remove write permissions for the group and read, write, and execute
permissions for the world and block write access to the group (g-w).

```text
# chmod g-w,o-rwx $CATALINA_HOME/conf
```

## 4.4 Restrict access to Tomcat logs directory (Automated)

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

## 4.5 Restrict access to Tomcat temp directory (Automated)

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

## 4.6 Restrict access to Tomcat binaries directory (Automated)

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

## 4.7 Restrict access to Tomcat web application directory (Automated)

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

## 4.8 Restrict access to Tomcat catalina.properties (Automated)

Level: L1

Perform the following to restrict access to catalina.properties:
1. Set the ownership of the $CATALINA_HOME/conf/catalina.properties to
tomcat_admin:tomcat.

```text
# chown tomcat_admin:tomcat $CATALINA_HOME/conf/catalina.properties
```

2. Set the permissions of the $CATALINA_HOME/conf/catalina.properties to
600

```text
# chmod 600 $CATALINA_HOME/conf/catalina.properties
```

## 4.9 Restrict access to Tomcat catalina.policy (Automated)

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

## 4.10 Restrict access to Tomcat context.xml (Automated)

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

## 4.11 Restrict access to Tomcat logging.properties (Automated)

Level: L1

Perform the following to restrict access to logging.properties:
1. Set the ownership of the $CATALINA_BASE/conf/logging.properties to
tomcat_admin:tomcat.

```text
# chown tomcat_admin:tomcat $CATALINA_BASE/conf/logging.properties
```

2. Set the permissions for the $CATALINA_BASE/conf/logging.properties file to
600.

```text
# chmod 600 $CATALINA_BASE/conf/logging.properties
```

## 4.12 Restrict access to Tomcat server.xml (Automated)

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

## 4.13 Restrict access to Tomcat tomcat-users.xml (Automated)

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

## 4.14 Restrict access to Tomcat web.xml (Automated)

Level: L1

Perform the following to restrict access to web.xml:
1. Set the ownership of the $CATALINA_HOME/conf/web.xml to
tomcat_admin:tomcat.

```text
# chown tomcat_admin:tomcat $CATALINA_HOME/conf/web.xml
```

2. Set the permissions for the $CATALINA_HOME/conf/web.xml file to 400.

```text
# chmod 400 $CATALINA_HOME/conf/web.xml
```

## 4.15 Restrict access to jaspic-providers.xml (Automated)

Level: L1

Perform the following to restrict access to $CATALINA_HOME/conf/jaspic-
providers.xml.
1. Set the ownership of the $CATALINA_HOME/conf/jaspic-providers.xml file to
tomcat_admin:tomcat.

```text
# chown tomcat_admin:tomcat $CATALINA_HOME/conf/jaspic-providers.xml
```

2. Set the permissions for the $CATALINA_HOME/conf/jaspic-providers.xml file
to 600.

```text
# chmod 600 $CATALINA_HOME/conf/jaspic-providers.xml
```

## 5.1 Use secure Realms (Automated)

Level: L2

Set the Realm className setting in $CATALINA_HOME/conf/server.xml to one of the
appropriate realms.

## 5.2 Use LockOut Realms (Automated)

Level: L2

Create a lockout realm wrapping the main realm similar to the example below:

```text
<Realm className="org.apache.catalina.realm.LockOutRealm"
failureCount="3" lockOutTime="600" cacheSize="1000" cacheRemovalWarningTime="3600">
    <Realm
className="org.apache.catalina.realm.DataSourceRealm"
dataSourceName=... />
</Realm>
```

## 6.1 Setup Client-cert Authentication (Automated)

Level: L2

In the Connector element, set the clientAuth parameter to true and the
certificateVerification to required

```text
<-- Define a SSL Coyote HTTP/1.1 Connector on port 8443 -->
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

## 6.2 Ensure SSLEnabled is set to True for Sensitive Connectors (Automated)

Level: L1

In server.xml, set the SSLEnabled attribute to true for each Connector that sends or
receives sensitive information

```text
<Connector
 …
 SSLEnabled="true"
 …
/>
```

## 6.3 Ensure scheme is set accurately (Automated)

Level: L1

In server.xml, set the Connector’s scheme attribute to http for Connectors operating
over HTTP. Set the Connector’s scheme attribute to https for Connectors operating
over HTTPS.

```text
<Connector
    …
    scheme="https"
    …
/>
```

## 6.4 Ensure secure is set to true only for SSL-enabled Connectors (Automated)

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

## 6.5 Ensure 'sslProtocol' is Configured Correctly for Secure Connectors (Automated)

Level: L1

In server.xml, set the sslProtocol attribute to TLSv1.2+TLSv1.3 for Connectors
having SSLEnabled set to true.

```text
<Connector
…
sslProtocol="TLSv1.2+TLSv1.3"
…
/>
```

## 7.1 Application specific logging (Manual)

Level: L2

Create a logging.properties file and place that into your application WEB-
INF/classes directory.
Note: By default, installing Tomcat places a logging.properties file in
$CATALINA_HOME/conf. This file can be used as base for an application specific logging
properties file

## 7.2 Specify file handler in logging.properties files (Automated)

Level: L1

Add the following entries, replacing \<file_handler\> with either FileHandler or
AsyncFileHandler, to your logging.properties file if they do not exist.

```text
handlers=1catalina.org.apache.juli.<file_handler>, 2localhost.org.apache.juli.<file_handler>, 3manager.org.apache.juli.<file_handler>, 4host-manager.org.apache.juli.<file_handler>, java.util.logging.ConsoleHandler
```

Ensure logging is not off and set the \<logging_level\> to the desired level (SEVERE,
WARNING, INFO, CONFIG, FINE, FINER, FINEST or ALL), for example:

```text
org.apache.juli.FileHandler.level=<logging_level>
```

## 7.3 Ensure className is set correctly in context.xml (Manual)

Level: L2

Add the following statement into the $CATALINA_BASE/webapps/\<app_name\>/META-
INF/context.xml file if it does not already exist.

```text
<Valve
className="org.apache.catalina.valves.AccessLogValve" directory="$CATALINA_HOME/logs/"
prefix="access_log"
fileDateFormat="yyyy-MM-dd.HH"
suffix=".log"
pattern="%h %t %H cookie:%{SESSIONID}c request:%{SESSIONID}r %m %U %s %q %r" />
```

## 7.4 Ensure directory in context.xml is a secure location (Manual)

Level: L1

Perform the following:
1. Add the following statement into the
$CATALINA_BASE/webapps/\<app_name\>/META-INF/context.xml file if it does
not already exist.

```text
<Valve className="org.apache.catalina.valves.AccessLogValve" directory="$CATALINA_HOME/logs/"
prefix="access_log" fileDateFormat="yyyy-MM-dd.HH" suffix=".log" pattern="%h %t %H cookie:%{SESSIONID}c request:%{SESSIONID}r %m %U %s %q %r"
/>
```

2. Set the location pointed to by the directory attribute to be owned by
tomcat_admin:tomcat with permissions of o-rwx.

```text
# chown tomcat_admin:tomcat $CATALINA_HOME/logs
# chmod o-rwx $CATALINA_HOME/logs
```

## 7.5 Ensure pattern in context.xml is correct (Manual)

Level: L1

Add the following statement into the $CATALINA_BASE/webapps/\<app_name\>/META-
INF/context.xml file if it does not already exist.

```text
<Valve
className="org.apache.catalina.valves.AccessLogValve" directory="$CATALINA_HOME/logs/" prefix="access_log" fileDateFormat="yyyy-MM-dd.HH" suffix=".log"
pattern="%h %t %H cookie:%{SESSIONID}c request:%{SESSIONID}r %m %U %s %q %r" />
```

## 7.6 Ensure directory in logging.properties is a secure location (Automated)

Level: L1

Perform the following:
1. Set the location pointed to by the directory attribute to be owned by
tomcat_admin:tomcat with permissions of o-rwx.

```text
# chown tomcat_admin:tomcat <log_location>
# chmod o-rwx <log_location>
```

## 8.1 Restrict runtime access to sensitive packages (Automated)

Level: L1

Edit $CATALINA_BASE/conf/catalina.properties by adding allowed packages to
the package.access list:

```text
package.access = sun.,org.apache.catalina.,org.apache.coyote.,org.apache.jasper.,org.apache.tomcat.
```

## 9.1 Disabling auto deployment of applications (Automated)

Level: L2

In the $CATALINA_HOME/conf/server.xml file, change autoDeploy to false.

```text
autoDeploy="false"
```

## 9.2 Disable deploy on startup of applications (Automated)

Level: L2

In the $CATALINA_HOME/conf/server.xml file, change deployOnStartup to false.

```text
deployOnStartup="false"
```

## 10.1 Ensure Web content directory is on a separate partition from the Tomcat system files (Manual)

Level: L1

Move the web content files to a separate partition from the tomcat system files and
update your configuration.

## 10.2 Restrict access to the web administration application (Automated)

Level: L1

For the administration application, edit $CATALINA_HOME/conf/server.xml and
uncomment the following:

```text
<Valve className="org.apache.catalina.valves.RemoteAddrValve" allow="127\.0\.0\.1"/>
```

Note: The RemoteAddrValve property expects a regular expression, therefore periods
and other regular expression meta-characters must be escaped.

## 10.3 Restrict manager application (Manual)

Level: L2

To restrict access to the Tomcat Manager application, edit the following file:
$CATALINA_BASE/conf/\<engine-name\>/\<host-name\>/manager.xml Add or update the
\<Valve\> element within the \<Context\> configuration:

```text
<Context
    path="/manager"
    docBase="${catalina.home}/webapps/manager"
    debug="0"
    privileged="true">
    <Valve
        className="org.apache.catalina.valves.RemoteAddrValve"
        allow="127\.0\.0\.1" />
</Context>
```

Update the allow attribute to include all IP addresses or host patterns that are permitted
to access the Tomcat Manager application. Separate multiple entries with commas.
Example: allow="127.0.0.1,192.168.1.\d+,10.20.30.40" The RemoteAddrValve allow
value is interpreted as a regular expression. Periods and other regular-expression
metacharacters must therefore be escaped. Restart Tomcat after making the change so
the updated configuration takes effect.

## 10.4 Force SSL when accessing the manager application via HTTP (Manual)

Level: L1

Set \<transport-guarantee\> to CONFIDENTIAL in
$CATALINA_HOME/webapps/manager/WEB-INF/web.xml:

```text
<security-constraint>
  <user-data-constraint>
    <transport-guarantee>CONFIDENTIAL</transport-guarantee>
  </user-data-constraint>
</security-constraint>
```

## 10.5 Rename the manager application (Manual)

Level: L2

Perform the following to rename the manager application:
1. Rename the manager application XML file:

```text
# mv $CATALINA_HOME/webapps/host-manager/manager.xml \
$CATALINA_HOME/webapps/host-manager/<new-name>.xml
```

2. Update the docBase attribute within $CATALINA_HOME/webapps/host-
manager/\<new-name\>.xml to $CATALINA_HOME/webapps/\<new-name\>
3. Move $CATALINA_HOME/webapps/manager to
$CATALINA_HOME/webapps/\<new-name\>

```text
# mv $CATALINA_HOME/webapps/manager $CATALINA_HOME/webapps/<new-name>
```

## 10.6 Enable strict servlet Compliance (Manual)

Level: L2

Start Tomcat with strict compliance enabled, add -
Dorg.apache.catalina.STRICT_SERVLET_COMPLIANCE=true to your startup script.

## 10.7 Turn off session facade recycling (Manual)

Level: L1

Start Tomcat with RECYCLE_FACADES set to true. Add -
Dorg.apache.catalina.connector.RECYCLE_FACADES=true to your environment
variable setting script which, by default, is located at $CATALINA_HOME/bin/setenv.sh.
In Tomcat versions after 9.0.31 set the discardFacades=true option in the connector
configurations in $CATALINA_HOME/conf/server.xml

## 10.8 Do not allow additional path delimiters (Manual)

Level: L2

To start Tomcat with ALLOW_BACKSLASH and ALLOW_ENCODED_SLASH set to false, add
-Dorg.apache.catalina.connector.CoyoteAdapter.ALLOW_BACKSLASH=false and
-Dorg.apache.tomcat.util.buf.UDecoder.ALLOW_ENCODED_SLASH=false to your
startup script in setenv.sh in CATALINA_BASE/bin.

## 10.9 Configure connectionTimeout (Automated)

Level: L2

Set the connectionTimeout for each connector in
$CATALINA_HOME/conf/server.xml ensure to the optimal number of milliseconds
based on hardware resources, load, and number of concurrent connections.

```text
connectionTimeout="60000"
```

## 10.10 Configure maxHttpHeaderSize (Automated)

Level: L2

Set maxHttpHeaderSize for each connector in $CATALINA_HOME/conf/server.xml to
the appropriate setting.

```text
maxHttpHeaderSize=”8192”
```

## 10.11 Force SSL for all applications (Automated)

Level: L2

Set transport-guarantee to CONFIDENTIAL in $CATALINA_HOME/conf/web.xml:

```text
<user-data-constraint>
  <transport-guarantee>CONFIDENTIAL</transport-guarantee>
</user-data-constraint>
```

## 10.12 Do not allow symbolic linking (Automated)

Level: L1

In all context.xml, set the allowLinking attribute to false:

```text
<Context
...
    <Resources ... allowLinking=”false” />
...
</Context>
```

## 10.13 Do not run applications as privileged (Manual)

Level: L1

Set the privileged attribute in all context.xml files to false unless it is required as
for the manager application:

```text
<Context ... privileged=”false” />
```

## 10.14 Do not allow cross context requests (Automated)

Level: L1

Set the crossContext attribute in all context.xml files to false:

```text
<Context ... crossContext=”false” />
```

## 10.15 Do not resolve hosts on logging valves (Automated)

Level: L2

In Connector elements, set the enableLookups attribute to false or remove it.

```text
<Connector ... enableLookups="false" />
```

## 10.16 Enable memory leak listener (Automated)

Level: L1

Uncomment the JRE Memory Leak Prevention Listener in
$CATALINA_HOME/conf/server.xml

```text
<Listener className="org.apache.catalina.core.JreMemoryLeakPreventionListener" />
```

## 10.17 Setting Security Lifecycle Listener (Manual)

Level: L1

Uncomment the listener in $CATALINA_BASE/conf/server.xml. If the operating
system supports umask then the line in $CATALINA_HOME/bin/catalina.sh that
obtains the umask also needs to be uncommented.
Within Server elements add:
• checkedOsUsers: A comma separated list of OS users that must not be used to
start Tomcat. If not specified, the default value of root is used.
• minimumUmask: The least restrictive umask that must be configured before
Tomcat will start. If not specified, the default value of 0007 is used.

```text
<Listener className="org.apache.catalina.security.SecurityListener" checkedOsUsers="alex,bob" minimumUmask="0007" />
```

## 10.18 Use the logEffectiveWebXml and metadata-complete settings for deploying applications in production (Manual)

Level: L1

• Set the metadata-complete value in the web.xml in each of the applications to
true.
Note: The metadata-complete option is not enough to disable all of annotation
scanning. If there is a ServletContainerInitializer with a @HandlesTypes
annotation, Tomcat has to scan your application for classes that use annotations
or interfaces specified in that annotation.
• Set the logEffectiveWebXml value in the context.xml in each of the
application to true.

## 10.19 Ensure Manager Application Passwords are Encrypted (Manual)

Level: L1

1. Generate the encrypted password:

```text
cd $CATALINA_HOME/bin
digest.bat -a sha-256 YOURPASSWORD
```

This will return the original password followed by encrypted password:

```text
YOURPASSWORD:240be518fabd2724ddb6f04eeb1da5967448d7e831c08c8fa822809f74c720a9
```

2. Replace the plain text password with the above encrypted password generated
above in CATALINA_HOME/conf/tomcat-user.xml file as follows.

```text
<user username="admin" password="240be518fabd2724ddb6f04eeb1da5967448d7e831c08c8fa822809f74c720a9"
roles="manager-gui"/>
```

3. Add the digest element as a child to the login-config element where the
realm-name element has a value of UserDatabase. For example:

```text
<login-config>
   <auth-method>DIGEST</auth-method>
   <realm-name>UserDatabase</realm-name>
</login-config>
```
