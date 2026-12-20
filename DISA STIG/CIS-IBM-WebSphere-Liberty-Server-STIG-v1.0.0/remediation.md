# Remediation steps - CIS IBM WebSphere Liberty Server STIG Benchmark v1.0.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 IBMW-LS-000010 Maximum in-memory session count must be set according to application requirements. (Manual)

Level: CAT II

To limit the max number of concurrent sessions available, the
${server.config.dir}/server.xml must be configured with maxInMemorySessionCount set
according to system security plan and allowOverflow="false".
EXAMPLE:
\<httpSession maxInMemorySessionCount="5" allowOverflow="false" /\>

## 1.2 IBMW-LS-000020 The WebSphere Liberty Server Quality of Protection (QoP) must be set to use TLSv1.2 or higher. (Manual)

Level: CAT II

To ensure the QoP is set to TLS v1.2 or higher, the ${server.config.dir}/server.xml file
must be configured as follows:
\<featureManager\>appSecurity-2.0ssl-1.0\</featureManager\>
For every SSL configuration, the sslProtocol field must be set to TLS v1.2 or higher.

## 1.3 IBMW-LS-000030 Security cookies must be set to HTTPOnly. (Manual)

Level: CAT II

To ensure security cookies use httpOnly, the ${server.config.dir)/server.xml must be
configured as follows:
\<featureManager\>appSecurity-2.0\</featureManager\>

## 1.4 IBMW-LS-000040 The WebSphere Liberty Server must log remote session and security activity. (Manual)

Level: CAT II

To log remote access events, the featureManager setting in the
${server.config.dir}/server.xml must contain the audit and appSecurity features.

## 1.5 IBMW-LS-000050 Users in the REST API admin role must be authorized. (Manual)

Level: CAT I

If an admin user exists in either a basic user registry or a quickstartsecurity registry, edit
the ${server.config.dir}/server.xml file and remove the basic registry and/or
quickstartsecurity registry settings.
If an admin user exists via an LDAP user registry setting, document and approve the
user(s) or group that have been assigned to the admin role and ensure anyone granted
REST API admin rights is authorized.
LDAP EXAMPLE:
cn=bob,o=ibm,c=us
BASIC REGISTRY EXAMPLE:
\<basicRegistry\>
\<group name="group1" ...\>
\</basicRegistry\>
QUICKSTARTSECURITY EXAMPLE:
\<featureManager\>
restConnector-2.0
\</featureManager\>
\<quickStartSecurity userName="bob" userPassword="bobpassword" /\>
\<keyStore id="defaultKeyStore" password="keystorePassword"/\>

## 1.6 IBMW-LS-000230 The WebSphere Liberty Server must be configured to offload logs to a centralized system. (Manual)

Level: CAT II

To send Liberty logs to a centralized syslog system, the Elastic environment must be
set up as per the ELK stack/Elasticsearch directions. Once that is completed, configure
the server.xml. The following is a sample configuration. Individual keystore, truststore,
and authentication settings will vary. The SME must substitute their own values as
needed.
The message, audit, and accessLog sources must be included at a minimum.
For additional information refer to the IBM website:
https://www.ibm.com/support/knowledgecenter/SSEQTP_liberty/com.ibm.WebSphere.w
lp.doc/ae/twlp_analytics_logstash.html
EXAMPLE:
\<logstashCollector
source="message,accessLog,audit"
hostName="your ELK stack server"
port="Your ELK stack port"
sslRef="myTLSConfig"\>
\</logstashCollector\>

## 1.7 IBMW-LS-000260 The WebSphere Liberty Server must protect log information from unauthorized access or changes. (Manual)

Level: CAT II

As a user with local file access to ${server.config.dir}/logs, use the chmod command to
configure the following log files to have the correct file permissions of 660.
chmod 660 \<filename.log\>
audit.log
messages.log
console.log
trace.log (if it exists)

## 1.8 IBMW-LS-000280 The WebSphere Liberty Server must protect log tools from unauthorized access. (Manual)

Level: CAT II

As a user with local file access to the /opt/IBM/WebSphere/Liberty/bin/ folder, use the
chmod command to configure the correct file permissions of 755 for the following files.
binaryLog
auditUtility

## 1.9 IBMW-LS-000320 The WebSphere Liberty Server must be configured to encrypt log information. (Manual)

Level: CAT II

If the system is configured to send logs to a remote ELK stack log server, (or other
remote logging solution) as per requirement IBMW-LS-000230, this requirement is Not
Applicable.
Signing is optional. The encrypted and/or signed audit logs are found under the
${server.config.dir}/logs directory and are named audit.log for the most recent, and
audit_.log for any archived logs. Two keystores are recommended but not required
when doing both encryption and signing (ikeyman as part of the JDK may be used) and
a certificate imported into each. One keystore will contain the certificate used to encrypt
the logs; the other keystore will contain the certificate used to sign the logs. The audit
configuration must define the location of every keystore, their passwords, and the alias
of each certificate used to encrypt and sign the logs.
1. Enable the following features:
2. Verify a keystore is configured. The following is a JKS keystore example.
PKCS12 is also a viable keystore:
\<keyStore
id="auditEncKeyStore"
password="ENTER THE ENCRYPTION KEYSTORE PASSWORD"
location="${server.config.dir}/resources/security/AuditEncryptionKeyStore.jks"
type="JKS" /\>

```text
  <keyStore
     id="auditSignKeyStore"
     password="ENTER THE SIGNING KEYSTORE PASSWORD" location="${server.config.dir}/resources/security/AuditSigningKeyStore2.jks"
     type="JKS" />
```

3. Enable auditFileHandler encryption. Signing the logs is optional.
\<auditFileHandler
encrypt="true"
encryptAlias="auditencryption"
encryptKeyStoreRef="auditEncKeyStore"
sign="true"
signingAlias="auditsigning2"
signingKeyStoreRef="auditSignKeyStore"\>
\</auditFileHandler\>

## 1.10 IBMW-LS-000340 The WebSphere Liberty Server must protect software libraries from unauthorized access. (Manual)

Level: CAT II

As a privileged user with local file access to the /opt/IBM/WebSphere/Liberty/lib/ folder,
verify all of the jar files in the lib folder have the correct file permissions of 664.
If the file permissions for all jar files in the lib folder are not set to 664, use the chmod
command to change the file permissions.
chmod 664 *.jar

## 1.11 IBMW-LS-000370 The WebSphere Liberty Server must prohibit or restrict the use of nonsecure ports, protocols, modules, and/or services as defined in the PPSM CAL and vulnerability assessments. (Manual)

Level: CAT II

Every port listed in ${server.config.dir}/server.xml must be registered with PPSM.
Refer to the PPSM website on https://cyber.mil/ppsm for information.

## 1.12 IBMW-LS-000380 The WebSphere Liberty Server must use an LDAP user registry. (Manual)

Level: CAT II

To ensure an enterprise user management system is configured to uniquely identify and
authenticate users and processes acting on behalf of org users, the server.xml must be
configured to use an ldap configuration as follows:
\<ldapRegistry id="ldap" realm="SampleLdapRealm" host="${ldap.server.name}"
port="${ldap.server.port}" ignoreCase="true"
baseDN="${ldap.server.base.dn}"
ldapType="${ldap.vendor.type}"
searchTimeout="8m"\>
\</ldapRegistry\>

## 1.13 IBMW-LS-000381 Basic Authentication must be disabled. (Manual)

Level: CAT II

Delete basicRegistry settings and re-configure the server.xml file to use a centralized
LDAP user store.
SAMPLE:
\<ldapRegistry id="ldap" realm="SampleLdapRealm" host="${ldap.server.name}"
port="${ldap.server.port}" ignoreCase="true"
baseDN="${ldap.server.base.dn}"
ldapType="${ldap.vendor.type}"
searchTimeout="8m"\>
\</ldapRegistry\>

## 1.14 IBMW-LS-000390 Multifactor authentication for network access to privileged accounts must be used. (Manual)

Level: CAT I

Refer to IBM documentation on how to configure TLS and client based certificate
authentication for additional configuration details. The following is a summary list of
items needed to configure the system for certificate based authentication. Production
systems and installations will vary.
The application’s web.xml file must be configured to use client certs.
EXAMPLE:
CLIENT-CERT
The server.xml features must be configured to use transportSecurity and an ldap
configuration.
The server.xml TLS and LDAP settings must be configured. The following is an
EXAMPLE only. "Default" verbiage and keystore information in the below SSL
configuration will be different in production systems.

```text
<sslDefault sslRef="defaultSSLSettings" />
<ssl id="defaultSSLSettings" keyStoreRef="defaultKeyStore" sslProtocol="SSL_TLSv2" trustStoreRef="defaultTrustStore"
```

clientAuthentication="true"/\>
Configure LDAP certificate filter settings according the certificates being used.
\<ldapRegistry id="ldap" realm="SampleLdapRealm" host="${ldap.server.name}"
port="${ldap.server.port}" ignoreCase="true"
baseDN="${ldap.server.base.dn}"
ldapType="${ldap.vendor.type}"
certificateMapMode="Certificate_Filter" or "Exact_DN"
certificateFilter="${your certificate mapping}"
searchTimeout="8m"
sslEnabled="true"\>
\</ldapRegistry\>

## 1.15 IBMW-LS-000440 The WebSphere Liberty Server must store only encrypted representations of user passwords. (Manual)

Level: CAT I

For additional information regarding the use of the SecurityUtility command, refer to
IBM’s website:
https://www.ibm.com/docs/en/was-liberty/base?topic=applications-securityutility-
command
Create a new xml file with file permissions of 660.
File owner and group membership is the same as the WebSphere Liberty server user.
Add the following line to the new xml file:
In the above, "mysecret" is the passphrase selected to create a cryptographic hash that
represents the password.
Save the file to a secured location. Note the path and name, as it will be needed when
updating server.xml.
Edit the server.xml file and add the following line:
For every unencrypted password in server.xml, run the following SecurityUtility
command, which can be found in the Liberty Server install path:
SecurityUtility encode --encoding=aes
This will prompt the user to enter the plain-text password stored within the server.xml
file.
The SecurityUtility tool will generate an AES cryptographic hash of the password.
Copy and replace the plain-text password with the hashed value.
This must be done for every plain-text password in server.xml.
Restart the server by entering:
server stop
server start

## 1.16 IBMW-LS-000450 The WebSphere Liberty Server must use TLS-enabled LDAP. (Manual)

Level: CAT I

To ensure the Liberty Server transmits only encrypted passwords, the
${server.config.dir}/server.xml must be configured as follows:
\<ldapRegistry id="ldap" realm="SampleLdapRealm" host="${ldap.server.name}"
port="${ldap.server.port}" ignoreCase="true"
baseDN="${ldap.server.base.dn}"
bindDN="${ldap.server.bind.dn}’
bindPassword="${ldap.server.bind.password}"
sslEnabled="true"
sslRef="LDAPTLSSettings"
ldapType="${ldap.vendor.type}"
searchTimeout="8m"\>
\</ldapRegistry\>

## 1.17 IBMW-LS-000500 The WebSphere Liberty Server must use DoD-issued/signed certificates. (Manual)

Level: CAT II

Do not use self-signed certificates in a production environment. Only import certificates
signed by an authorized DoD CA or authorized for DoD use.
Obtain the signer certificate either as a Base 64-encoded ASCII file or as binary DER
data.
Using the JDK’s ikeyman or keytool utility, open the default trusted keystore specified in
the ${server.config.dir}/server.xml.
Click on signer certificates and import the file that contains the DoD signed certificate.

## 1.18 IBMW-LS-000520 The WebSphere Liberty Server must use FIPS 140-2 approved encryption modules when authenticating users and processes. (Manual)

Level: CAT I

There are two ways to meet this requirement. Only one method is required.
If IBM JDK 8 is installed and configured to run with WebSphere Liberty, proceed with
method (I).
If IBM Semeru Runtimes version 11 and above is installed and configured with
WebSphere Liberty, proceed with method (II). Currently IBM Semeru supports FIPS on
RedHat Enterprise Linux.
Method (I) IBM JDK 8 is configured to run with WebSphere Liberty:
1. Edit/Create the ${server.config.dir}/jvm.options file.
Edit/Add the following two properties:
Dcom.ibm.jsse2.usefipsprovider=true
Dcom.ibm.jsse2.usefipsProviderName=IBMJCEPlusFIPS
2. Edit ${JAVA_HOME}/jre/lib/security/java.security file and locate the list of
cryptographic providers. Edit/add the following four providers:
security.provider.1=com.ibm.jsse2.IBMJSSEProvider2
security.provider.2=com.ibm.crypto.plus.provider.IBMJCEPlusFIPS
security.provider.3=com.ibm.crypto.provider.IBMJCE
security.provider.4=com.ibm.crypto.plus.provider.IBMJCEPlus
Method (II) Semeru Runtimes version 11 and above is installed and configured with
WebSphere Liberty. Requires RedHat Enterprise Linux as the Host Operating System.
1. Log in as root or super user.
2. Enable FIPS on the RedHat Enterprise Linux.

```text
$ fips-mode-setup --enable
$ fips-mode-setup --check
```

3. Update/create the ${server.config.dir}/jvm.options.
Edit/Add the following property:
Dsemeru.fips=true
4. Install NSS packages. Run "$ dnf install nss".
5. Import keystores to NSS Database by using "pk12util" command. Replace
"changeit" for -W option to the desired password.

```text
$ pk12util -i resources/security/key.p12 -W changeit -d /etc/pki/nssdb
```

pk12util: PKCS12 IMPORT SUCCESSFUL
6. Mark the imported certificates as a trusted certificate authority (CA).

```text
$ certutil -M -n default -t "CT,CT,CT" -d /etc/pki/nssdb
```

7. List the contents of the NSS Database to confirm the alias name and the Trust
Attributes.

```text
$ certutil -L -d /etc/pki/nssdb
```

Certificate Nickname Trust Attributes
SSL,S/MIME,JAR/XPI
default CTu,Cu,Cu
8. Create a config file (pkcs11cfg.cfg) with the contents below. It will be used by
${server.config.dir}/server.xml.
name = NSS-FIPS
library = /usr/lib64/libsoftokn3.so
slot = 3
showInfo = true
9. Update the ${server.config.dir}/server.xml file to use the configuration file in its
SSL configuration.
\<ssl id="defaultSSLConfig"
keyStoreRef="defaultKeyStore"
sslProtocol="TLSv1.2" /\>
\<keyStore id="defaultKeyStore" password="password used in -W parameter earlier
here"
location="${server.config.dir}/pkcs11cfg.cfg" type="PKCS11"
fileBased="false" provider="SunPKCS11-NSS-FIPS"/\>
9.1 Find the \<keyStore/\> configuration referenced in the ssl configuration as
"keyStoreRef".
9.2 Set "provider" attribute to either "SunPKCS11-NSS-FIPS" or "PKCS11-NSS-FIPS".
9.3 Set the "type" attribute to "PKCS11"
9.4 Set the "fileBased" attribute to "false"
9.5 Set the "location" attribute to point to the NSS keystore configuration created in step
8 (pkcs11.cfg.cfg).
9.6 Verify the file is in a location that is accessible to Liberty.

## 1.19 IBMW-LS-000720 HTTP session timeout must be configured. (Manual)

Level: CAT II

The ${server.config.dir}/server.xml file must be configured to update the
invalidationTimeout attribute on the httpSession element to set the session timeout
value in hours (h) or minutes (m). The server.xml file must define the following:
By default, httpSession invalidationTimeout is set to 30m.

## 1.20 IBMW-LS-000770 Application security must be enabled on the WebSphere Liberty Server. (Manual)

Level: CAT I

Configure the ${server.config.dir}/server.xml file and add the appSecurity-2.0 feature.
Review ${server.config.dir}/logs/messages.log
Validate log entry that indicates "Security service is ready".

## 1.21 IBMW-LS-000790 Users in a reader-role must be authorized. (Manual)

Level: CAT II

Edit the ${server.config.dir}/server.xml file. If unauthorized users have been added to
the reader-role, remove those users.
Otherwise, document the users who are granted the reader-role access.
To allow read-only access to select administrative REST APIs, the
${server.config.dir}/server.xml must be configured as follows. Additionally, the users and
groups they are a part of must be defined within LDAP.
EXAMPLE:
\<featureManager\>
appSecurity-2.0
\</featureManager\>
\<ldapRegistry id="ldap" realm="SampleLdapRealm" host="${ldap.server.name}"
port="${ldap.server.port}" ignoreCase="true"
baseDN="${ldap.server.base.dn}"
ldapType="${ldap.vendor.type}"
searchTimeout="8m"\>
\</ldapRegistry\>

## 1.22 IBMW-LS-000830 The WebSphere Liberty Server must allocate JVM log record storage capacity in accordance with organization-defined log record storage requirements. (Manual)

Level: CAT II

Edit the bootstrap.properties file and configure the
com.ibm.ws.logging.console.log.level=ON.
Edit the ${server.config.dir}/server.xml file. Configure \<logging traceSpecification\> in
accordance with local policy and system storage limits.
EXAMPLE:
\<logging traceSpecification="=info=enabled:my.package.=all" maxFileSize="40"
maxFiles="20"/\>,
where maxFileSize is set to the maximum file size defined in local policy and maxFiles
is set to the maximum number of historical files defined in local policy and in
accordance with system storage limits.

## 1.23 IBMW-LS-000910 The server.xml file must be protected from unauthorized modification. (Manual)

Level: CAT II

As a privileged user with local file access to ${server.config.dir}/server.xml.
Use the chmod command to configure the correct file permissions of 660.
chmod 660 server.xml

## 1.24 IBMW-LS-000970 The WebSphere Liberty Server must prohibit the use of cached authenticators after an organization-defined time period. (Manual)

Level: CAT II

Edit the server.xml file and define the authCache timeout value as 10 minutes or AO
approved value. Also ensure the appSecurity-2.0 feature is enabled.
EXAMPLE:

## 1.25 IBMW-LS-001050 The WebSphere Liberty Server LTPA keys password must be changed. (Manual)

Level: CAT II

To update key password and force a regeneration of keys follow these steps. To obtain
encoded values, use the Liberty "securityUtility encode" command.
1. Shut down the server.
2. Configure the element in the server.xml file as follows, replacing the sample
values in the example with local values. The password may be encoded or
encrypted.
3. Delete the existing ${wlp.server.dir}/resources/security/ltpa.keys file.
4. Sync changes with all servers in the cell.
5. Start the servers.

## 1.26 IBMW-LS-001110 The WebSphere Liberty Server must remove all export ciphers to protect the confidentiality and integrity of transmitted information. (Manual)

Level: CAT II

Review the ${server.config.dir}/server.xml file and if needed, modify the
"enabledCiphers" setting for each affected SSL configuration.
\<ssl id="myDefaultSSLConfig"
keyStoreRef="defaultKeyStore"
trustStoreRef="defaultTrustStore"
clientAuthentication="true"
sslProtocol="TLS"
enabledCiphers="SSL_xxx_yyy_zzz"/\>
where xxx, yyy, and zzz do not contain "EXPORT".

## 1.27 IBMW-LS-001120 The WebSphere Liberty Server must be configured to use HTTPS only. (Manual)

Level: CAT II

Modify the server.xml file. Enable the ssl-1.0 feature and configure the httpEndpoint
settings. The keystores and truststores must also be configured.

```text
<httpEndpoint id="defaultHttpEndpoint"
      host="localhost"
      httpPort="${bvt.prop.HTTP_default}"
      httpsPort="${bvt.prop.HTTP_default.secure}" >
      <tcpOptions soReuseAddr="true" />
      <sslOptions sslRef="testSSLConfig" />
 <ssl id="defaultSSLConfig"
  keyStoreRef="defaultKeyStore"
  trustStoreRef="defaultKeyStore"
  serverKeyAlias="default" />
 <ssl id="testSSLConfig"
  keyStoreRef="defaultKeyStore"
  trustStoreRef="alternateTrustStore"
  serverKeyAlias="alternateCert"
  enabledCiphers="AES256-SHA AES128-SHA" />
```

\<keyStore id="defaultKeyStore" password="Liberty"
location="${server.config.dir}/resources/security/sslOptions.jks" /\>
\<keyStore id="defaultTrustStore" password="Liberty"
location="${server.config.dir}/resources/security/trust.jks" /\>
\<keyStore id="alternateTrustStore" password="Liberty"
location="${server.config.dir}/resources/security/optionsTrust.jks" /\>

```text
<application type="war" id="basicauth" name="basicauth"
         location="${server.config.dir}/apps/basicauth.war" />
```

## 1.28 IBMW-LS-001170 The WebSphere Liberty Server must install security-relevant software updates within the time period directed by an authoritative source. (Manual)

Level: CAT II

Obtain WebSphere Liberty product security and patch support at http://www-
01.ibm.com/support/docview.wss?uid=swg27009661.
Run the productInfo validate command to validate the MD5 checksum file for server
installation and each feature.
If a feature is not valid, the command outputs an error and lists the manifest file for the
affected feature. The following example validates the features for the current installation
and outputs the results to the validate.txt file:
productInfo validate --output=/tmp/validate.txt

## 1.29 IBMW-LS-001190 The WebSphere Liberty Server must generate log records for authentication and authorization events. (Manual)

Level: CAT II

Modify the ${server.config.dir}/server.xml file and configure the audit-1.0 feature.
Configure the auditFileHandler setting to record SECURITY_AUTHN and
SECURITY_AUTHZ events.
Review audit logs located under the ${server.config.dir}/logs directory and ensure
AUTHN and AUTHZ events are logged.
