# Remediation steps - CIS IBM WebSphere Liberty Benchmark v1.0.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 Ensure root does not have ownership of Websphere Liberty binaries (Manual)

Level: L1

Set the ownership and group of ${wlp.install.dir} to something other than root:

```text
chown -R <non-root user>:<non-root group> ${wlp.install.dir}
```

## 1.2 Ensure extraneous files and directories are removed (Manual)

Level: L1

Remove extraneous resources for each:
Extension:

```text
$ rm -rf ${wlp.user.dir}/extension/<non-production extension>
```

Shared resource(s):

```text
$ rm -rf ${wlp.user.dir}/shared/<non-production shared resource(s)>
```

Server:

```text
$ rm -rf ${wlp.user.dir}/server/<non-production server>
```

Client:

```text
$ rm -rf ${wlp.user.dir}/client/<non-production client>
```

## 1.3 Ensure only defined users have access to the file system (Manual)

Level: L1

Ensure that other has no access to the system.

```text
chmod -R o-rwx ${wlp.install.dir}
```

## 1.4 Ensure that only one user ID has write access to the WebSphere Liberty configuration files (Manual)

Level: L1

Create a single, non-login, user ID that owns the server's configuration directory. Add
any WebSphere administrators to the group that owns the server's configuration
directory, which will automatically give them read access to the server's configuration,
but not write access. Use sudo and the /etc/sudoers file to allow these administrators to
elevate their privilege to the user ID that owns the server's configuration directory when
write access is required.

## 1.5 Ensure Websphere Liberty Server Output is not set to the default value (Manual)

Level: L1

Create the server.env file if it does not exist. For more information about server.env
please see here.
Define WLP_OUTPUT_DIR in the server.env file:

```text
WLP_OUTPUT_DIR=/<server-writeable directory>/
```

Ensure that the WebSphere Liberty server process user ID has write access to the
WLP_OUTPUT_DIR directory.
Ensure that the WebSphere Liberty server process user ID does not have write access
to the ${server.config.dir} directory.

## 1.6 Ensure automated configuration updates are disabled (Automated)

Level: L1

Add the updateTrigger attribute to the config element in
${server.config.dir}/configDropins/overrides/*.xmland set to mbean or disabled.

```text
<config updateTrigger="mbean" />
```

## 1.7 Ensure the WebSphere Liberty Installation is Validated (Manual)

Level: L1

If the audit procedure fails, remove your current installation and install from a more
secure location, ensuring that you are installing the latest fixpack from a trusted source.

## 1.8 Ensure Websphere Liberty file system access is Restricted (Manual)

Level: L1

Change WebSphere Liberty file system access to 750 (owner has read/write/execute,
group has read/execute, other has no access):

```text
chmod –R 750 ${wlp.install.dir}
```

## 1.9 Ensure that the 'onConflict attribute' is set to 'IGNORE' to restrict config file overwrites (Automated)

Level: L1

Set the onConflict attribute to the IGNORE value in all include elements in the Liberty
configuration.

```text
<include ... onConflict="IGNORE" />
```

Reduce file permission on all included files to essential users only.

## 2.1 Ensure 'displayAuthenticationRealm' is set to 'false' (Automated)

Level: L1

Set the displayAuthenticationRealm attribute in the webAppSecurity element to false
in ${server.config.dir}/configDropins/overrides/\<any file name\>.xml.

```text
<webAppSecurity ... displayAuthenticationRealm="false" />
```

## 2.2 Ensure Basic Registry and Quick Start security Registry are Removed (Automated)

Level: L1

Use robust user registries, such as an LDAP registry or a Custom registry for
production.

## 2.3 Ensure that the LDAP connection uses TLS (Automated)

Level: L1

Set the sslEnabled attribute on all ldapRegistry elements in
${server.config.dir}/configDropins/overrides/\<any file name\>.xml. Also set the
sslRef attribute to a value that contains the correct keystore and truststore configuration
for LDAPS communication.

```text
<ldapRegistry
        sslEnabled="true" sslRef="LDAPSSLSettings" >
</ldapRegistry>
<ssl id="LDAPSSLSettings" keyStoreRef="LDAPKeyStore" trustStoreRef="LDAPTrustStore" />
```

## 3.1 Ensure that automatic applications updates are disabled (Automated)

Level: L1

Add the dropinsEnabled attribute and the updateTrigger attributes to the
applicationMonitor element to
${server.config.dir}/configDropins/overrides/*.xml. Set the dropinsEnabled to
false to stop usage of dropins folder. Set the updateTrigger to mbean or disabled.

```text
<applicationMonitor updateTrigger="mbean" dropinsEnabled="false" />
```

## 3.2 Ensure JDK Security Manager is Enabled (Automated)

Level: L2

Enable the websphere.java.security property in
${server.config.dir}/bootstrap.properties file

```text
websphere.java.security
```

and also confirm that the appropriate permissions are granted in the application's
permission.xml file and/or in the javaPermission element specified in
${server.config.dir}/configDropins/overrides/*.xml.
For example,

```text
<javaPermission className="java.security.PropertyPermission" name="os.name" actions="read" restriction="true" />
```

## 4.1.1.1 Ensure 'cookieSameSite' SameSite attribute is set to 'Strict' for session cookies (Automated)

Level: L1

Add the cookieSameSite attribute to the httpSession element in
${server.config.dir}/configDropins/overrides/\<any file name\>.xml. Set the
cookieSameSite value to Strict.

```text
<httpSession cookieSameSite="Strict"/>
```

## 4.1.1.2 Ensure 'cookieHttpOnly' HttpOnly attribute is set to 'true' for session cookies (Manual)

Level: L1

Set the cookieHttpOnly attribute to true in the httpSession element in the

```text
${server.config.dir}/configDropins/overrides/<any file name>.xml
<httpSession cookieHttpOnly="true" />
```

## 4.1.1.3 Ensure 'cookieDomain' cookie domain name attribute is set for the session cookies. (Automated)

Level: L1

Set the cookieDomain attribute in the httpSession element to the appropriate domain
name in the ${server.config.dir}/configDropins/overrides/\<any file name\>.xml
For Example, "mySubDomain.myCompany.com"

```text
<httpSession cookieDomain="mySubDomain.myCompany.com" />
```

## 4.1.1.4 Ensure 'cookieSecure' secure attribute is set to 'true' (Automated)

Level: L1

Set the cookieSecure attribute to true in the httpSession element in the

```text
${server.config.dir}/configDropins/overrides/<any file name>.xml
<httpSession cookieSecure="true"/>
```

## 4.1.2.1 Ensure 'sameSiteCookie' attribute is set to 'Strict' (Manual)

Level: L1

Add the sameSiteCookie attribute to the webAppSecurity element in
${server.config.dir}/configDropins/overrides/\<any file name\>.xml. Set the
sameSiteCookie value to Strict.

```text
<webAppSecurity sameSiteCookie="Strict"/>
```

## 4.1.2.2 Ensure 'ssoDomainNames' attribute is configured for the authentication cookies. (Automated)

Level: L1

Add the appropriate domain name to the ssoDomainNames attribute in the
webAppSecurity element in ${server.config.dir}/configDropins/overrides/\<any
file name\>.xml.
For example, to add mySubDomain.myCompany.com

```text
<webAppSecurity ssoDomainNames="mySubDomain.myCompany.com"/>
```

## 4.1.2.3 Ensure 'setCookieSecureFlag' secure attribute is set to 'true' for the `JWT` cookie. (Automated)

Level: L1

Set the setCookieSecureFlag attribute to true in the jwtSso element in
${server.config.dir}/configDropins/overrides/\<any file name\>.xml.

```text
<jwtSso setCookieSecureFlag="true"/>
```

## 4.1.2.4 Ensure 'ssoRequiresSSL' secure attribute is set to 'true' for the LTPA Cookies (Automated)

Level: L1

Set the ssoRequiresSSL attribute is set to true in the webAppSecurity element on

```text
${server.config.dir}/configDropins/overrides/*.xml
<webAppSecurity ssoRequiresSSL="true" />
```

## 4.1.2.5 Ensure 'ssoCookieName' LTPA cookie name is set (Automated)

Level: L1

Set the ssoCookieName attribute to something other than LtpaToken2 in the
webAppSecurity in the ${server.config.dir}/configDropins/overrides/*.xml
For Example, obscureCookieName2

```text
<webAppSecurity ssoCookieName="obscureCookieName2" />
```

Set the useOnlyCustomCookieName attribute to true in the webAppSecurity in the

```text
${server.config.dir}/configDropins/overrides/*.xml
<webAppSecurity useOnlyCustomCookieName="true" />
```

## 4.1.2.6 Ensure 'httpOnlyCookies' HttpOnly attribute is set to 'True' for the authentication cookies (Automated)

Level: L1

Set the httpOnlyCookies attribute to true in the webAppSecurity in the

```text
${server.config.dir}/configDropins/overrides/*.xml
<webAppSecurity httpOnlyCookies="true" />
```

## 4.1.2.7 Ensure 'trackLoggedOutSSOCookies' is set to 'true' (Automated)

Level: L1

Set trackLoggedOutSSOCookies to true in the webAppSecurity element in the

```text
${server.config.dir}/configDropins/overrides/<any file name>.xml <webAppSecurity trackLoggedOutSSOCookies="true" />
```

## 4.1.2.8 Ensure 'cookieName' JWT (JSON Web Token) cookie name is set (Automated)

Level: L1

Set the cookieName attribute to any obscure value in jwtSso element in the

```text
${server.config.dir}/configDropins/overrides/*.xml
```

For Example, "obscuredCookieName2"

```text
<jwtSso cookieName="obscuredCookieName2" />
```

Set the useOnlyCustomCookieName attribute to true in the webAppSecurity in the

```text
${server.config.dir}/configDropins/overrides/*.xml
<webAppSecurity useOnlyCustomCookieName="true" />
```

## 4.1.3.1 Ensure 'samesite' SameSite attribute is set to 'Strict' for additional cookies (Automated)

Level: L1

Set the strict attribute to * in the samesite element in the httpEndpoint element in
${server.config.dir}/configDropins/overrides/*.xml.

```text
<httpEndpoint
   ...
   <samesite strict="*"/>
</httpEndpoint>
```

## 4.2.1 Ensure 'trustDefaultCerts' is set to 'false' (Automated)

Level: L2

Add the trustDefaultCerts attribute to all ssl elements to
${server.config.dir}/configDropins/overrides/*.xml and set the value to false.

```text
<ssl trustDefaultCerts="false" />
```

## 4.2.2 Ensure 'sslProtocol' is set to the latest versions of TLS (Transport Layer Security) (Automated)

Level: L1

Set the sslProtocol attribute version to the latest supported level in all ssl elements to
${server.config.dir}/configDropins/overrides/*.xml.

```text
<ssl ...
   sslProtocol="TLSv1.2" />
```

## 4.2.3 Ensure HSTS (HTTP Strict Transport Security) is enabled (Automated)

Level: L1

Set the addstricttransportsecurityheader attribute in the webContainer element in the
${server.config.dir}/configDropins/overrides/*.xml as follows:

```text
<webContainer addstricttransportsecurityheader="max-age=31536000;includeSubDomains" />
```

## 4.2.4 Ensure that outbound TLS configurations are specified (Automated)

Level: L1

Add the outboundSSLRef attribute to the sslDefault elements to
${server.config.dir}/configDropins/overrides/*.xml and set the value to a valid ssl
configuration id.

```text
<sslDefault outboundSSLRef="alternateSSLSettings" />
```

Also add host and port attributes on the outboundConnection elements for all ssl
elements used for outbound requests to
${server.config.dir}/configDropins/overrides/*.xml and set the values to hosts
and ports used by the application or server.

```text
<ssl id="alternateSSLSettings" ...
      <outboundConnection host="hostname1" port="020" />
      <outboundConnection host="hostname2" port="9020" />
</ssl>
```

## 4.2.5 Ensure that secure ciphers suites are configured (Automated)

Level: L1

Add the securityLevel attribute to all ssl elements to
${server.config.dir}/configDropins/overrides/*.xml and set the value to HIGH. Also
add the enforceCipherOrder attribute and set the value to true.

```text
<ssl ...
    securityLevel="HIGH" enforceCipherOrder="true" />
```

Or add the enabledCiphers attribute to all ssl elements to
${server.config.dir}/configDropins/overrides/*.xml and set the value to space
separated list of appropriate strong ciphers in the preferred order. For example,

```text
<ssl ...
    enabledCiphers="TLS_AES_256_GCM_SHA384 SSL_ECDHE_ECDSA_WITH_AES_256_GCM_SHA384 SSL_ECDHE_RSA_WITH_AES_256_GCM_SHA384" enforceCipherOrder="true" />
```

## 4.2.6 Ensure 'transport-guarantee' is set to 'CONFIDENTIAL' for all web applications (Automated)

Level: L1

Add the transport-guarantee attribute to user-data-constraint element under the
security-constraint in ${wlp.user.dir}/shared/apps/WEB-INF/web.xml and set the
value to CONFIDENTIAL.

```text
<security-constraint>
...
<user-data-constraint>
  <transport-guarantee>CONFIDENTIAL</transport-guarantee>
</user-data-constraint>
```

Note: The security-constraints can also be set in the code using annotations like

```text
@ServletSecurity.TransportGuarantee
```

## 4.2.7 Ensure Hostname verification for TLS communication is enabled (Automated)

Level: L1

Enable hostname verification in the SSL configuration by adding the verifyHostname
attribute to the ssl configuration element in

```text
${server.config.dir}/configDropins/overrides/<any file name>.xml
<ssl ... verifyHostname="true" />
```

For JAX-RS client, enable hostname verification in the webTarget element by adding the
disableCNCheck attribute in ${server.config.dir}/configDropins/overrides/\<any

```text
file name>.xml
<webTarget ... disableCNCheck="false" />
```

## 4.2.8 Ensure that CA (Certificate Authority) certificates are used (Automated)

Level: L1

Add non self signed CA certificates as described here.

## 4.2.9 Ensure 'ocsp.enable' certificate revocation is set to 'true' (Automated)

Level: L1

Add ocsp.enable=true in $JAVA_HOME/jre/lib/security/java.security file.

```text
ocsp.enable=true
```

## 4.2.10 Ensure mutual TLS authentication is enabled (Automated)

Level: L2

Add these settings to ${server.config.dir}/configDropins/overrides/\<any file

```text
name>.xml
```

for direct login to WebSphere Liberty.

```text
<httpDispatcher ... trustedHeaderOrigin=“none”/>
<ssl ... clientAuthentication="true" />
```

For login in conjunction with a proxy, add the following. Replace the ip addresses with
your values.

```text
<httpDispatcher ... trustedHeaderOrigin=“10.20.30.40, 10.20.50.60”/>
<ssl ... clientAuthentication="true" />
```

## 4.2.11 Ensure that strong algorithms are used for TLS certificates. (Manual)

Level: L1

Create certificates with SHA256 or higher algorithm and 2048 or higher key bit size.

## 4.2.12 Ensure `httpPort` attribute set to `-1` (Automated)

Level: L1

Set the httpPort attribute to -1 in the httpEndpoint element in
${server.config.dir}/configDropins/overrides/*.xml.

```text
<httpEndpoint ... httpPort="-1"/>
```

## 4.2.13 Ensure that hardware crypto cards/modules (HSM) are used to store SSL/TLS certificates (Manual)

Level: L2

Configure the location attribute to the specific hardware crypto card configuration file.
In addition configure the type attribute to PKCS11. Both these attributes are in the
keyStore element used by the SSL configuration in
${server.config.dir}/configDropins/overrides/*.xml.
In this example, the HWCryto.cfg contains the hardware crypto configuration
information.

```text
<keyStore id="hwKeyStore"
          location="${server.config.dir}/HWCrypto.cfg"
          type="PKCS11"
          fileBased="false"
          provider="IBMPKCS11Impl"
          ...
/>
```

## 4.2.14 Ensure SP800-131a recommendation is used for stronger cryptographic keys and more robust algorithms. (Manual)

Level: L2

Configure the system property -Dcom.ibm.jsse2.sp800-131 to strict in the jvm.options
file. The link in reference section provides more information on how to customize the
Liberty environment with system properties.
In the jvm.options file add the following

```text
-Dcom.ibm.jsse2.sp800-131=strict
...
```

## 4.2.15 Ensure that the Federal Information Processing Standards (FIPS) are used for the cryptographic modules (Manual)

Level: L2

Configure the system property -Dcom.ibm.jsse2.usefipsprovider to true and -
Dcom.ibm.jsse2.usefipsProviderName to IBMJCEPlusFIPS in the jvm.options file. The
link in reference section provides more information on how to customize the Liberty
environment with system properties.

```text
-Dcom.ibm.jsse2.usefipsprovider=true -Dcom.ibm.jsse2.usefipsProviderName=`IBMJCEPlusFIPS`
...
```

In addition, configure the IBMJCEPlusFIPS provider in the
$JAVA_HOME/jre/lib/security/java.security file.

```text
security.provider.1=com.ibm.crypto.plus.provider.IBMJCEPlusFIPS
...
```

## 4.3.1 Ensure 'signatureAlgorithm' asymmetric key algorithm is set for encrypting the JSON Web Tokens (Automated)

Level: L1

Add the signatureAlgorithm attribute to the openidConnectProvider element and set it
to a strong algorithm, such as RS256 in
${server.config.dir}/configDropins/overrides/*.xml.

```text
<openidConnectProvider signatureAlgorithm="RS256" />
<openidConnectClient signatureAlgorithm="RS256" />
```

## 4.3.2 Ensure that constrained delegation is configured for SPNEGO (Simple and Protected GSSAPI Negotiation Mechanism) (Manual)

Level: L2

In ${server.config.dir}/configDropins/overrides/\<any file name\>.xml, add the
constrainedDelegation-1.0 feature to the featureManager element:

```text
<feature>constrainedDelegation-1.0</feature>
```

## 4.3.3 Ensure 'tokenReuse' is set to 'false' (Automated)

Level: L1

Add the tokenReuse attribute to the openidConnectClient element to
${server.config.dir}/configDropins/overrides/*.xml and set it to false to prevent
token reuse on JSON Web Tokens.

```text
<openidConnectClient tokenReuse="false" />
```

## 4.3.4 Ensure 'disableIssChecking' issuer claim is set to 'false' in the RP (Relying Party) (Automated)

Level: L1

Add the disableIssChecking attribute to the openidConnectClient element to
${server.config.dir}/configDropins/overrides/*.xml. Set the disableIssChecking
attribute value to false to ensure that issuer claim checking for JSON Web Tokens
occurs.

```text
<openidConnectClient disableIssChecking="false" />
```

## 4.3.5 Ensure 'hostNameVerificationEnabled' is set to 'true' in OIDC Relying Party (RP) (Automated)

Level: L1

Add the hostNameVerificationEnabled attribute to the openidConnectClient element to
${server.config.dir}/configDropins/overrides/*.xml and set it to true to do
hostname verification for JSON Web Tokens.

```text
<openidConnectClient hostNameVerificationEnabled="true" />
```

## 4.3.6 Ensure 'signatureAlgorithm' is set to a secure algorithm in OIDC Relying Party (RP) (Automated)

Level: L1

Add the signatureAlgorithm attribute to the openidConnectClient element to
${server.config.dir}/configDropins/overrides/*.xml and set it a valid signature
algorithm type, for example RS256, to enable token signing for JSON Web Tokens.

```text
<openidConnectClient signatureAlgorithm="RS256" />
```

## 4.3.7 Ensure 'signatureAlgorithm' is set to a secure algorithm in OIDC Provider (OP) (Automated)

Level: L1

Add the signatureAlgorithm attribute to the openidConnectProvider element to
${server.config.dir}/configDropins/overrides/*.xml and set it to a valid algorithm,
such as RS256, to ensure tokens are signed.

```text
<openidConnectProvider signatureAlgorithm="RS256" />
```

## 4.3.8 Ensure 'httpsRequired' is set to 'true' in OIDC Relying Party (RP) (Automated)

Level: L1

Add the httpsRequired attribute to the openidConnectClient element to
${server.config.dir}/configDropins/overrides/*.xml and set it to true to ensure
that security transport is used for JSON Web Tokens.

```text
<openidConnectClient httpsRequired="true" />
```

## 4.3.9 Ensure 'tokenEndpointAuthMethodsSupported' is set to a valid authentication method in OIDC Provider (OP) (Automated)

Level: L1

Add the tokenEndpointAuthMethodsSupported attribute to the openidConnectProvider
element to ${server.config.dir}/configDropins/overrides/*.xml and set it to a valid
list of authentication methods, such as client_secret_post, to ensure that an
authentication method is required for the token endpoint.

```text
<openidConnectProvider tokenEndpointAuthMethodsSupported="client_secret_post, client_secret_basic" />
```

## 4.3.10 Ensure 'accessTokenEncoding' is set to a strong hash algorithm in OAuth 2.0 (Automated)

Level: L1

Add the accessTokenEncoding attribute to the oauthProvider element to
${server.config.dir}/configDropins/overrides/*.xml and set it to a valid encoding
type, for example PBKDF2WithHmacSHA512, to enable stored access token encoding. Do
not use the plain value as it does not encode.

```text
<oauthProvider accessTokenEncoding="PBKDF2WithHmacSHA512" />
```

## 4.3.11 Ensure 'allowPublicClients' is set to 'false' in OAuth 2.0 (Automated)

Level: L1

Add the allowPublicClients attribute to the oauthProvider element to
${server.config.dir}/configDropins/overrides/*.xml and set it to false to block
public clients.

```text
<oauthProvider allowPublicClients="false" />
```

## 4.3.12 Ensure 'clientSecretEncoding' is set to a strong encoding type in OAuth 2.0 (Automated)

Level: L1

Add the clientSecretEncoding attribute to the oauthProvider element to
${server.config.dir}/configDropins/overrides/*.xml is set to a valid encoding type,
for example PBKDF2WithHmacSHA512, to enable stored access token encoding.

```text
<oauthProvider clientSecretEncoding="PBKDF2WithHmacSHA512" />
```

## 4.3.13 Ensure 'httpsRequired' is set to 'true' in OAuth 2.0 (Automated)

Level: L1

Add the httpsRequired attribute to the oauthProvider element to
${server.config.dir}/configDropins/overrides/*.xml and set to true to ensure
secure transport with a client.

```text
<oauthProvider httpsRequired="true" />
```

## 4.3.14 Ensure 'skipResourceOwnerValidation' is set to 'false' in OAuth 2.0 (Automated)

Level: L1

Add the skipResourceOwnerValidation attribute to the oauthProvider element to
${server.config.dir}/configDropins/overrides/*.xml and set to false to ensure
resource owner validation is completed.

```text
<oauthProvider skipResourceOwnerValidation="false" />
```

## 4.3.15 Ensure 'httpsRequired' is set to 'true' in SAML (Automated)

Level: L1

Add the httpsRequired attribute to all samlWebSso20 elements to
${server.config.dir}/configDropins/overrides/*.xml and set it to true.

```text
<samlWebSso20 ...
   httpsRequired="true"
/>
```

## 4.3.16 Enforce 'wantAssertionsSigned' to 'true' in SAML (Automated)

Level: L1

Add the wantAssertionsSigned attribute to all samlWebSso20 elements to
${server.config.dir}/configDropins/overrides/*.xml and set it to true.

```text
<samlWebSso20 ...
   wantAssertionsSigned="true"
/>
```

## 4.3.17 Ensure 'authnRequestsSigned' is set to 'true' in SAML (Automated)

Level: L1

Add the authnRequestsSigned attribute to all samlWebSso20 elements to
${server.config.dir}/configDropins/overrides/*.xml and set it to true.

```text
<samlWebSso20 ...
   authnRequestsSigned="true"
/>
```

## 4.4.1 Ensure 'disableXPoweredBy' is set to 'true' (Automated)

Level: L1

Add the disableXPoweredBy attribute to webContainer element in
${server.config.dir}/configDropins/overrides/\<any file name\>.xml. Set the
disableXPoweredBy attributes value to true.

```text
<webContainer disableXPoweredBy="true" />
```

## 4.4.2 Ensure 'preserveFullyQualifiedReferrerUrl' is set to 'false' (Automated)

Level: L1

Set the preserveFullyQualifiedReferrerUrl attribute to false in the webAppSecurity
element on ${server.config.dir}/configDropins/overrides/*.xml

```text
<webAppSecurity preserveFullyQualifiedReferrerUrl="false" />
```

## 4.4.3 Ensure 'logoutPageRedirectDomainNames' is set to relevant domain names for logout page redirects (Automated)

Level: L1

Set the logoutPageRedirectDomainNames attribute in the webAppSecurity element to a
pipe(|) separated list of domain names that are allowed for the logout page redirect in

```text
${server.config.dir}/configDropins/overrides/*.xml
```

For Example, for the two domains ibm.com and openliberty.io

```text
<webAppSecurity logoutPageRedirectDomainNames="ibm.com|openliberty.io" />
```

## 4.4.4 Ensure 'hostNameExcludeList' is set to the hostnames to be excluded for web traffic (Manual)

Level: L1

Add the hostNameExcludeList attribute to all tcpOptions elements to
${server.config.dir}/configDropins/overrides/*.xml and set to comma-separated
list of host names.

```text
<tcpOptions hostNameExcludeList="*.abc.com,sample.all.com" />
```

## 4.4.5 Ensure 'logoutOnHttpSessionExpire' is set to 'true' (Automated)

Level: L1

Set the logoutOnHttpSessionExpire attribute to true in the webAppSecurity element on

```text
${server.config.dir}/configDropins/overrides/*.xml
<webAppSecurity logoutOnHttpSessionExpire="true" />
```

## 4.4.6 Ensure 'hostNameIncludeList' is set to the host names that will be allowed for web traffic (Manual)

Level: L1

Add the hostNameIncludeList attribute to all tcpOptions elements to
${server.config.dir}/configDropins/overrides/*.xml and set to comma-separated
list of host names.

```text
<tcpOptions hostNameIncludeList="*.def.com,sample.here.com" />
```

## 4.4.7 Ensure 'addressIncludeList' is set to the IP addresses that will be allowed for web traffic (Automated)

Level: L1

Add the addressIncludeList attribute to all tcpOptions elements to
${server.config.dir}/configDropins/overrides/*.xml and set to comma-separated
list of IP Address.

```text
<tcpOptions addressIncludeList="254.*.*.9,255.0.0.2" />
```

## 4.4.8 Ensure 'addressExcludeList' is set to the IP addresses to be excluded for web traffic (Manual)

Level: L1

Add the addressExcludeList attribute to all tcpOptions elements to
${server.config.dir}/configDropins/overrides/*.xml and set it to a comma-
separated list of IP addresses.

```text
<tcpOptions addressExcludeList="254.1.0.9,*.1.255.0" />
```

## 4.4.9 Ensure ''trustedSensitiveHeaderOrigin'' is set to trusted host names and IP addresses for sensitive data (Automated)

Level: L1

Add the settings below to ${server.config.dir}/configDropins/overrides/\<any file
name\>.xml.

```text
<httpDispatcher ...
        trustedSensitiveHeaderOrigin="localhost, 127.0.0.1, 192.168.*.*, 0:0:0:0:0:ffff:*:*, *.ibm.com"/>
```

## 4.4.10 Ensure 'trustedHeaderOrigin' is set to trusted host names and IP addresses (Automated)

Level: L1

Add the settings below to ${server.config.dir}/configDropins/overrides/\<any file
name\>.xml.

```text
<httpDispatcher ...
        trustedHeaderOrigin="localhost, 127.0.0.1, 192.168.*.*, 0:0:0:0:0:ffff:*:*, *.ibm.com"/>
```

## 4.4.11 Ensure 'logoutPageRedirectDomainNames' is set to valid host names to redirect after logout (Automated)

Level: L1

Add/set the setting below to ${server.config.dir}/configDropins/overrides/\<any

```text
file name>.xml
<webAppSecurity logoutPageRedirectDomainNames="<domain name list>" />
```

## 4.4.12 Ensure security constraints are specified to protect web applications (Automated)

Level: L1

Set \<security-constraint\> elements in the web.xml deployment descriptor file of each
application or use annotations in the code.
Example using security-constraint:

```text
<security-constraint>
    <web-resource-collection>
      <url-pattern>/*</url-pattern>
    </web-resource-collection>
    <auth-constraint>
      <role-name>testing</role-name>
    </auth-constraint>
 </security-constraint>
```

Example using annotations:

```text
@WebServlet("/myServlet")
@ServletSecurity(
 httpMethodConstraints = {
  @HttpMethodConstraint(value = "GET", rolesAllowed = "user"),
  @HttpMethodConstraint(value = "POST", rolesAllowed = "manager",
                        transportGuarantee = TransportGuarantee.CONFIDENTIAL),
 }
)
public class myServlet extends HttpServlet {
    // servlet code...
}
```

## 4.4.13 Ensure application security feature is enabled (Automated)

Level: L1

Add the appSecurity-2.0 under the featureManager element in the

```text
${server.config.dir}/configDropins/overrides/<any file name>.xml <featureManager>
        <feature>appSecurity-2.0</feature>
</featureManager>
```

## 4.4.14 Ensure 'invalidateOnUnauthorizedSessionRequestException' is set to 'false' (Automated)

Level: L1

Set the invalidateOnUnauthorizedSessionRequestException attribute to true in the
httpSession element in the ${server.config.dir}/configDropins/overrides/\<any

```text
file name>.xml
<httpSession invalidateOnUnauthorizedSessionRequestException="true" />
```

## 4.4.15 Ensure Web Server Document Root does not contain information that should be private (Automated)

Level: L1

Remove all content that shouldn't be shown to users in the root of the WAR. For
example, relocate property files, class files, or other important information
within the WEB-INF directory, as permitted by the servlet specification.

## 4.4.16 Ensure HTTP session overflow is 'disabled' (Manual)

Level: L1

Set the allowOverflow attribute on the httpSession element to the value of false in
${server.config.dir}/configDropins/overrides/*.xml. Also set the
maxInMemorySessionCount attribute on the httpSession element to a maximum number
of sessions the JVM is able to support for each web module.

```text
<httpSession allowOverflow="false" maxInMemorySessionCount="1000" />
```

## 4.4.17 Ensure uncovered http methods are denied (Automated)

Level: L1

Create aliases for each servlet. Assign a security constraint for each URL defined in
alias. Add additional security by adding \<deny-uncovered-http-methods /\> to WEB-
INF/web.xml to block all undeclared methods.

```text
<servlet-mapping id="ServletMapping_1">
               <servlet-name>MyServlet</servlet-name>
               <url-pattern>/MyURLPattern</url-pattern>
</servlet-mapping>
<deny-uncovered-http-methods />
<!-- SECURITY CONSTRAINTS -->
<security-constraint id="SecurityConstraint_1">
               <web-resource-collection id="WebResourceCollection_1">
                       <web-resource-name>Protected with Employee or Manager roles</web-resource-name>
                       <url-pattern>/MyURLPattern</url-pattern>
                       <http-method>GET</http-method>
                       <http-method>POST</http-method>
               </web-resource-collection>
               <auth-constraint id="AuthConstraint_1">
                       <role-name>Employee</role-name>
                       <role-name>Manager</role-name>
               </auth-constraint>
</security-constraint>
```

Note: The security constraints can also be set in the code using annotations like

```text
@ServletSecurity
```

## 4.4.18 Ensure 'disallowServeServletsByClassName' is 'disabled' (Automated)

Level: L1

Add the disallowServeServletsByClassName attribute on the webContainer element in
${server.config.dir}/configDropins/overrides/*.xml and set it to true.

```text
<webContainer disallowServeServletsByClassName="true"/>
```

If serving servlets by class name is set at the application level, update the
webApplication elements or ibm-web-ext files.

## 4.4.19 Ensure server headers on requests are removed (Automated)

Level: L1

Add the removeServerHeader attribute to httpOptions element specified in
${server.config.dir}/configDropins/overrides/*.xml. Set the removeServerHeader
attribute value to true.

```text
<httpEndpoint id="defaultHttpEndpoint"
...
   <httpOptions removeServerHeader=`true`/>
</httpEndpoint>
```

## 4.4.20 Ensure 'directoryBrowsingEnabled' is set to 'false' for web applications (Automated)

Level: L1

Add the directoryBrowsingEnabled attribute on the webContainer element in
${server.config.dir}/configDropins/overrides/*.xml and set it to false.

```text
<webContainer directoryBrowsingEnabled="false"/>
```

If directory browsing is set at the application level, update the webApplication elements
or ibm-web-ext files.

## 4.4.21 Ensure 'default-error-page' is set for web applications (Manual)

Level: L1

Add the default-error-page attribute on the web-ext element for all webApplication
elements in ${server.config.dir}/configDropins/overrides/*.xml and set it to a
valid error page.

```text
<webApplication ... >
   <web-ext default-error-page="errorPageName.jsp"/>
```

## 4.4.22 Ensure virtual hosts are defined to isolate applications (Automated)

Level: L1

Ensure the following to enable virtual hosting.
1. Configure the application with virtual-host name in the enterpriseApplication
or webApplication elements in the [Liberty
configuration]${server.config.dir}/configDropins/overrides/*.xml

```text
<webApplication ... >
   <web-bnd virtual-host name="myApplication1"/>
</webApplication>
```

Note: The virtual-host name can also be set in the ibm-web.bnd.xml file in the
application.
2. Configure the application to use the specific virtual host in
${server.config.dir}/configDropins/overrides/*.xml.

```text
<virtualHost id="myApplication1">
    <hostAlias>your_host_name:9080</hostAlias>
</virtualHost>
```

## 4.4.23 Ensure virtual hosts are Defined to isolate JMX communication and application traffic (Automated)

Level: L1

Ensure the following to enable virtual hosting.
1. Configure the application with virtual-host name in the enterpriseApplication
or webApplication elements in the [Liberty
configuration]${server.config.dir}/configDropins/overrides/*.xml

```text
<webApplication ... >
   <web-bnd virtual-host name="myApplication1"/>
</webApplication>
```

Note: The virtual-host name can also be set in the ibm-web.bnd.xml file in the
application.
2. Configure the application to use the specific virtual host in
${server.config.dir}/configDropins/overrides/*.xml.

```text
<virtualHost id="myApplication1">
    <hostAlias>your_host_name:9080</hostAlias>
</virtualHost>
```

## 4.4.24 Ensure whitelisting of virtual hosts to validate access based on originating endpoint (Automated)

Level: L1

1. Configure a httpEndpoint element in the [Liberty
configuration]${server.config.dir}/configDropins/overrides/*.xml.
For example,

```text
<httpEndpoint id="localHostOnly" host="localhost" httpPort="9081" httpsPort="9444"/>
```

2. Configure the default_host virtualHost element with allowFromEndPointRef
pointing to the httpEndpoint value configured above.

```text
<virtualHost id="default_host" allowFromEndpointRef="localHostOnly">
    <hostAlias>*:9081</hostAlias>
    <hostAlias>*:9444</hostAlias>
</virtualHost>
```

## 5.1.1 Ensure 'sslEnabled' is set to 'true' within the CSIv2 Transport Layer (Automated)

Level: L1

Set the sslEnabled attribute in ORB \> serverPolicy.csiv2 \> layers \> transportLayer
to true in the ${server.config.dir}/configDropins/overrides/\<any file name\>.xml

```text
<orb id="defaultOrb">
            <serverPolicy.csiv2>
                <layers>
                    <transportLayer sslEnabled="true"/>
                </layers>
            </serverPolicy.csiv2>
</orb>
```

## 5.1.2 Ensure 'establishTrustInClient' is set to 'required' within the CSIv2 Authentication Layer (Automated)

Level: L1

Set the establishTrustInClient attribute in ORB \> serverPolicy.csiv2 \> layers \>
authenticationLayer to Required in the

```text
${server.config.dir}/configDropins/overrides/<any file name>.xml
<orb id="defaultOrb">
    <serverPolicy.csiv2>
        <layers>
            <authenticationLayer mechanisms="LTPA,GSSUP" establishTrustInClient="Required"/>
        </layers>
    </serverPolicy.csiv2>
</orb>
```

## 5.1.3 Ensure 'identityAssertionEnabled' is set to 'true' within the CSIv2 Attribute Layer (Automated)

Level: L1

Set the identityAssertionEnabled attribute to true and identityAssertionTypes to
ITTX509CertChain, ITTDistinguishedName in ORB \> serverPolicy.csiv2 \> layers \>
authenticationLayer in the ${server.config.dir}/configDropins/overrides/\<any

```text
file name>.xml
<orb id="defaultOrb">
    <serverPolicy.csiv2>
        <layers>
            <attributeLayer identityAssertionEnabled="true" identityAssertionTypes="ITTX509CertChain, ITTDistinguishedName"/>
        </layers>
    </serverPolicy.csiv2>
</orb>
```

## 5.2.1 Ensure 'sslEnabled' is set to 'true' within the CSIv2 TransportLayer - needsReview/Zech (Manual)

Level: L1

Set the sslEnabled attribute in ORB \> clientPolicy.csiv2 \> layers \> transportLayer
to true in the ${server.config.dir}/configDropins/overrides/\<any file name\>.xml

```text
<orb id="defaultOrb">
            <clientPolicy.csiv2>
                <layers>
                    <transportLayer sslEnabled="true"/>
                </layers>
            </clientPolicy.csiv2>
</orb>
```

## 5.2.2 Ensure 'establishTrustInClient' is 'Required' for the CSIv2 Authentication Layer - needsReview/Zech (Manual)

Level: L1

Set the establishTrustInClient attribute in ORB \> clientPolicy.csiv2 \> layers \>
authenticationLayer to Required in the

```text
${server.config.dir}/configDropins/overrides/<any file name>.xml
<orb id="defaultOrb">
    <clientPolicy.csiv2>
        <layers>
            <authenticationLayer mechanisms="LTPA,GSSUP" establishTrustInClient="Required"/>
        </layers>
    </clientPolicy.csiv2>
</orb>
```

## 5.2.3 Ensure 'identityAssertionTypes' is specified to the correct identity tokens in CSIv2 Attribute Layer - review/Zech (Manual)

Level: L1

Set the identityAssertionEnabled attribute to true and identityAssertionTypes to
ITTX509CertChain, ITTDistinguishedName in ORB \> serverPolicy.csiv2 \> layers \>
authenticationLayer in the ${server.config.dir}/configDropins/overrides/\<any

```text
file name>.xml
<orb id="defaultOrb">
    <clientPolicy.csiv2>
        <layers>
            <attributeLayer identityAssertionEnabled="true" identityAssertionTypes="ITTX509CertChain, ITTDistinguishedName"/>
        </layers>
    </clientPolicy.csiv2>
</orb>
```

## 5.3.1 Ensure filters are configured for Java serialization (JEP 290) (Manual)

Level: L1

Set the System property jdk.serialFilter in the
${server.config.dir}/bootstrap.properties file to the correct filters to restrict classes
to be deserialized. For example,

```text
jdk.serialFilter=!com.myCompany.restrictClass;com.myCompany.allowClass
```

## 5.4.1 Ensure that all appropriate EJB methods are protected (Automated)

Level: L1

Set \<method-permission\> elements in the ejb-jar.xml deployment descriptor file of
each application or use annotations.
Example using method-permission:

```text
<method-permission>
     <role-name>teller</role-name>
     <method>
         <ejb-name>myEJB1</ejb-name>
         <method-name>getBalance</method-name>
     </method>
 </method-permission>
```

Example using annotations:

```text
@RolesAllowed("teller")
public class myEJB1 {
    public void getBalance () {...}
    ...
}
```

## 6.1 Ensure 'HttpsToken' is set in WS-Security policy (Automated)

Level: L1

Add HttpsToken as seen in the example to wsdl or policy attachment files for each
web service.

```text
<wsp:Policy ...>
...
    <sp:TransportBinding>
        <wsp:Policy>
            <sp:TransportToken>
                <wsp:Policy>
                    <sp:HttpsToken />
                </wsp:Policy>
            </sp:TransportToken>
...
        </wsp:Policy>
    </sp:TransportBinding>
</wsp:Policy>
```

## 6.2 Ensured 'HashPassword' is set in UsernameToken WS- Security policy (Automated)

Level: L1

Add HashPassword as seen in the example to wsdl or policy attachment files for each
web service.

```text
<sp:UsernameToken sp:IncludeToken="...">
...
   <wsp:Policy>
      <sp:WssUsernameToken11 />
      <sp:HashPassword />
   </wsp:Policy>
..
</sp:UsernameToken>
```

## 6.3 Ensure CallbackHandler is used to access private keys in keystore files (Manual)

Level: L1

Ensure that the passwords are not configured in the wsSecurityClient and
wsSecurityProvider elements in
${server.config.dir}/configDropins/overrides/\<any file name\>.xml. For more
information, see the References section.
"Implement the callbackhandler method. For more information, see the References
section."

```text
<wsSecurityClient id="default" ws-security.callback-handler="com.myCompany.myExample.myCBH" ...>
...
</wsSecurityClient>
<wsSecurityProvider id="default" ws-security.callback-handler="com.myCompany.myExample.myCBH" ...>
...
</wsSecurityProvider>
```

## 6.4 Ensure SOAP messages are Signed and encrypted with WS- Security policy (Manual)

Level: L1

Add SignedParts and EncryptedParts assertions to sign and encrypt SOAP Body wsdl
or policy attachment files for each web service.

```text
<wsp:Policy>
...
   <sp:SignedParts>
      <sp:Body />
   </sp:SignedParts>
...
   <sp:EncryptedParts>
      <sp:Body />
   </sp:EncryptedParts>
...
</wsp:Policy>
```

## 6.5 Ensure that 2048 bit keys are used for signing and encrypting SOAP messages with WS-Security policy (Manual)

Level: L1

Create signing and encryption keys with key size of 2048 bits or higher.

## 6.6 Ensure 'AlgorithmSuite' is set to that strong algorithms for signing and encrypting messages with WS-Security policy (Automated)

Level: L1

Use Basic256Sha256 for Algorithm suite in WS-Security policy as seen in the example to
wsdl or policy attachment files for each web service.

```text
<sp:AlgorithmSuite>
   <wsp:Policy>
      <sp:Basic256Sha256/>
   </wsp:Policy>
</sp:AlgorithmSuite>
```

## 6.7 Ensure 'http.conduit.tlsClientParameters.disableCNCheck' is set to 'false' to enable hostname verification for JAX-WS applications (Automated)

Level: L1

Add the http.conduit.tlsClientParameters.disableCNCheck property to webservice-
endpoint element in ${server.config.dir}/configDropins/overrides/\<any file
name\>.xml. Set the http.conduit.tlsClientParameters.disableCNCheck attributes
value to false for both provider and client sides. The same setting can be disabled
trough WEB-INF/ibm-ws-bnd.xml of the web application or META-INF/ibm-ws-bnd.xml of
the EJB module.

```text
...
<!-- ***** Provider Side ***** -->
<webApplication ... >
    <webservices-bnd ... >
        <webservice-endpoint ... >
            <properties http.conduit.tlsClientParameters.disableCNCheck="false" />
        </webservice-endpoint>
    </webservices-bnd>
</webApplication>
...
<!-- ***** Client Side (service-ref) ***** -->
<webApplication ... >
    <webservices-bnd ... >
        <service-ref ... >
             <properties http.conduit.tlsClientParameters.disableCNCheck="false" />
        </service-ref>
    </webservices-bnd>
</webApplication>
```

## 7.1 Ensure the 'hostNameExcludeList' attribute is set to a whitelist of host names (Manual)

Level: L1

Add the hostNameExcludeList attribute to all tcpOptions elements to
${server.config.dir}/configDropins/overrides/*.xml and set to comma-separated
list of host names.

```text
<tcpOptions hostNameExcludeList="*.abc.com,sample.all.com" />
```

## 7.2 Ensure the 'hostNameIncludeList attribute' is set to a whitelist of host names (Manual)

Level: L1

Add the hostNameIncludeList attribute to all tcpOptions elements to
${server.config.dir}/configDropins/overrides/*.xml and set to comma-separated
list of host names.

```text
<tcpOptions hostNameIncludeList="*.def.com,sample.here.com" />
```

## 7.3 Ensure the 'addressExcludeList' attribute is set to a whitelist of hostnames (Manual)

Level: L1

Add the addressExcludeList attribute to all tcpOptions elements to
${server.config.dir}/configDropins/overrides/*.xml and set it to a comma-
separated list of IP addresses.

```text
<tcpOptions addressExcludeList="254.1.0.9,*.1.255.0" />
```

## 7.4 Ensure the 'addressIncludeList' attribute is set to a whitelist of IP addresses (Manual)

Level: L1

Add the addressIncludeList attribute to all tcpOptions elements to
${server.config.dir}/configDropins/overrides/*.xml and set to comma-separated
list of IP Address.

```text
<tcpOptions addressIncludeList="254.*.*.9,255.0.0.2" />
```

## 7.5 Ensure the `useSSL` attribute is set to `true` for TLS Transport (Automated)

Level: L1

Add the useSSL attribute to wasJmsOutbound element in
${server.config.dir}/configDropins/overrides/\<any file name\>.xml. Set the
useSSL attributes value to true.

```text
<wasJmsOutbound ... useSSL ="true" />
```

## 8.1 Ensure 'authentication' is set to 'true' to protect the metrics end point (Automated)

Level: L1

Ensure that the authentication attribute of the mpMetrics element is set to true in the
${server.config.dir}/configDropins/overrides/\<any file name\>.xml.

```text
<mpMetrics authentication="true"/>
```

## 9.1 Ensure 'zosSecurity-1.0' feature is 'enabled' for SAF authorization (Automated)

Level: L1

Configure the zosSecurity-1.0 feature and set the safAuthorization element in
${server.config.dir}/configDropins/overrides/\<any file name\>.xml.

```text
<feature>zosSecurity-1.0</feature>
<safAuthorization id="saf" />
```

## 9.2 Ensure the location attribute in the SSL configurations points to a valid SAF Keyring containing SSL/TLS certificates (Automated)

Level: L1

Configure the location attribute in the keyStore elements referenced by the SSL
configurations to point to a valid SAF Keyring location that contains the SSL/TLS
certificates and set the fileBased attribute to false in
${server.config.dir}/configDropins/overrides/\<any file name\>.xml.

```text
<keyStore id="DefaultKeyStore" location="safkeyring:///Keyring.LIBERTY" type="JCERACFKS" fileBased="false" readOnly="true" />
<keyStore id="DefaultTrustStore" location="safkeyring:///Keyring.LIBERTY" type="JCERACFKS" fileBased="false" readOnly="true" />
```

## 9.3 Ensure 'safkeyringhw:' is set to use a hardware crypto card (Manual)

Level: L2

For the crypto card configuration, configure the location attribute in the keyStore
elements referenced by the SSL configurations to point to a valid hardware crypto
keyring configuration and set the type attribute to JCECCARACFKS in
${server.config.dir}/configDropins/overrides/\<any file name\>.xml.

```text
<keyStore id="defaultKeyStore"
location="safkeyringhw:///myHWKeyring"
type="JCECCARACFKS"
...
/>
```

In addition, make sure that the com.ibm.crypto.hdwrCCA.provider.IBMJCECCA provider
is configured in the $JAVA_HOME/jre/lib/security/java.security file.

```text
...
security.provider.3=com.ibm.crypto.hdwrCCA.provider.IBMJCECCA
...
```

For the hybrid crypto card configuration, configure the location attribute in the keyStore
elements referenced by the SSL configurations to point to a valid hybrid hardware
crypto keyring configuration and set the type attribute to JCEHYBRIDRACFKS in
${server.config.dir}/configDropins/overrides/\<any file name\>.xml.

```text
<keyStore id="defaultKeyStore" location="safkeyringhybrid:///myHybridKeyring"
type="JCEHYBRIDRACFKS"
.../>
```

In addition, configure the com.ibm.crypto.ibmjcehybrid.provider.IBMJCEHYBRID and
the com.ibm.crypto.hdwrCCA.provider.IBMJCECCA providers in the
$JAVA_HOME/jre/lib/security/java.security file.

```text
...
security.provider.2=com.ibm.crypto.ibmjcehybrid.provider.IBMJCEHYBRID security.provider.3=com.ibm.crypto.hdwrCCA.provider.IBMJCECCA
...
```

## 9.4 Ensure 'safRegistry' is configured (Automated)

Level: L1

Configure the zosSecurity-1.0 feature and set the safRegistry element in
${server.config.dir}/configDropins/overrides/\<any file name\>.xml.

```text
<feature>zosSecurity-1.0</feature>
<safRegistry realm="myrealm" />
```

## 10.1 Ensure Unused Features are Removed (Automated)

Level: L1

Removed any unneeded features listed under the featureManager element in the
Liberty configuration

## 10.2 Ensure Passwords are Encrypted (Automated)

Level: L1

Use the Liberty provided securityUtility tool to encrypt the password.
To encrypt a password with Advanced Encryption Standard (AES) encryption:

```text
securityUtility encode --encoding=aes --key=myKey passW0rd
returns: {aes}AE/PrLc9wshAKURioFvxb41SrVbsWjZTZ8lv72ioH3yMlJN4RQj3A9aT3ev396oYRw==
```

Replace the clear text password in the Liberty configuration with the encrypted
password created by the securityUtility tool.
In this example, the encrypted password
{aes}AE/PrLc9wshAKURioFvxb41SrVbsWjZTZ8lv72ioH3yMlJN4RQj3A9aT3ev396oYRw== was
returned by the securityUtility and used to update the bindPassword attribute in the
ldapRegistry element.

```text
<ldapRegistry ... bindPassword="{aes}AE/PrLc9wshAKURioFvxb41SrVbsWjZTZ8lv72ioH3yMlJN4RQj3A9aT3ev396oYRw=="
</ldapRegistry>
```

In WebSphere Liberty, the default key that is used for encrypting and decrypting can be
overridden by setting the wlp.password.encryption.key property. Make sure that you
do not set this property in main Liberty configuration. Otherwise, the file that contains
the key might be included when you run the server dump or server package commands.
Instead, set the wlp.password.encryption.key property in a separate configuration file
and include it in the Liberty configuration, as shown in the following example:
Create a file named key.xml:

```text
<server>
  <variable name="wlp.password.encryption.key" value="myKey" />
</server>
```

Include it in the main Liberty configuration file.

```text
<server>
  ...
  <include location="/protected/key.xml" />
</server>
```

Adjust the permissions on the key.xml to only users that need to access the file.
In a test or development environment where a basic registry is used, the basic registry
user passwords can be hashed to be stored in the Liberty configuration

```text
securityUtility encode --encoding=hash basicRegUserPassword
```

## 10.3 Ensure 'enableWelcomePage' is set to 'false' (Automated)

Level: L1

Perform the following to prevent Websphere Liberty from serving a welcome page from
context root folder.
Add the enableWelcomePage attribute to the httpDispatcher element to
${server.config.dir}/configDropins/overrides/*.xml and set it to false.

```text
<httpDispatcher enableWelcomePage="false" />
```

## 10.4 Ensure 'keysPassword' is set to a custom password for ltpa keys (Automated)

Level: L1

Add a custom encrypted password to the keysPassword attribute on the ltpa element in
the Liberty configuration.

```text
<ltpa keysPassword="{aes}AE/PrLc9wshAKURioFvxb41SrVbsWjZTZ8lv72ioH3yMlJN4RQj3A9aT3ev396oYRw=="  >
```

## 10.5 Ensure 'security-role' is defined for role based authorization checks for Web and EJB applications (Automated)

Level: L1

Create the necessary role mappings for applications in the

```text
${server.config.dir}/configDropins/overrides/<any file name>.xml
```

Example:

```text
<application-bnd>
   <security-role name="admin">
     <group name="Manager" />
     <group name="TeamLead" />
   </security-role>
   <security-role name="user">
     <group name="Employee" />
   </security-role>
</application-bnd>
```

Follow steps in the Liberty Authorization Doc
