# CIS IBM WebSphere Liberty Benchmark v1.0.0

Working files for the CIS IBM WebSphere Liberty Benchmark v1.0.0.

## Files

| File | What it is |
| --- | --- |
| `CIS_IBM_WebSphere_Liberty_Benchmark_v1.0.0.xlsx` | All 113 recommendations with their audit and remediation details |
| `CIS_IBM_WebSphere_Liberty_Benchmark_v1.0.0.json` | The same recommendations as JSON |
| `l1_ibm_websphere_liberty_v1.sh` | Shell script: 0 ready to run, 4 to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| L1 | 105 |
| L2 | 8 |

## Requirements

- Run it on the computer where IBM WebSphere Liberty is installed
- Bash and sudo rights

## Usage

Test on a virtual machine or take a backup first. Without `--apply` nothing is changed.

```bash
./l1_ibm_websphere_liberty_v1.sh --show                 # list the settings and their commands
sudo ./l1_ibm_websphere_liberty_v1.sh --apply           # run the ready settings
sudo ./l1_ibm_websphere_liberty_v1.sh --apply --only ID # run one setting, also a review one
./l1_ibm_websphere_liberty_v1.sh --check                 # audit: what passes and fails, nothing changed
sudo ./l1_ibm_websphere_liberty_v1.sh --undo BACKUP --apply # undo a run from its backup folder
```

Each script holds only its own level, so for Level 2 run the Level 1 script as well.
`remediation.md` has the full steps, including those done in a console or a settings file.

`--apply` saves a copy of `/etc` first and prints the `--undo` command. `--check` tests the settings that have a check and lists the rest to check by hand. **Ready** settings run with `--apply`. **Review** settings need a decision or could lock you out, so they only run when you name them with `--only`.

## Review first (4)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.1 | Ensure root does not have ownership of Websphere Liberty binaries (Manual) | CIS marks it as Manual; it has a placeholder to fill in; it uses a value that you have to set first |
| 1.2 | Ensure extraneous files and directories are removed (Manual) | CIS marks it as Manual; it has a placeholder to fill in; it uses a value that you have to set first; it restarts the computer or removes data |
| 1.3 | Ensure only defined users have access to the file system (Manual) | CIS marks it as Manual; it uses a value that you have to set first |
| 1.8 | Ensure Websphere Liberty file system access is Restricted (Manual) | CIS marks it as Manual; it uses a value that you have to set first |

## Not in the scripts (109)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.4 | Ensure that only one user ID has write access to the WebSphere Liberty configuration files (Manual) | the benchmark gives no command |
| 1.5 | Ensure Websphere Liberty Server Output is not set to the default value (Manual) | the benchmark gives no command |
| 1.6 | Ensure automated configuration updates are disabled (Automated) | the benchmark gives no command |
| 1.7 | Ensure the WebSphere Liberty Installation is Validated (Manual) | the benchmark gives no command |
| 1.9 | Ensure that the 'onConflict attribute' is set to 'IGNORE' to restrict config file overwrites (Automated) | the benchmark gives no command |
| 2.1 | Ensure 'displayAuthenticationRealm' is set to 'false' (Automated) | the benchmark gives no command |
| 2.2 | Ensure Basic Registry and Quick Start security Registry are Removed (Automated) | the benchmark gives no command |
| 2.3 | Ensure that the LDAP connection uses TLS (Automated) | the benchmark gives no command |
| 3.1 | Ensure that automatic applications updates are disabled (Automated) | the benchmark gives no command |
| 3.2 | Ensure JDK Security Manager is Enabled (Automated) | the benchmark gives no command |
| 4.1.1.1 | Ensure 'cookieSameSite' SameSite attribute is set to 'Strict' for session cookies (Automated) | the benchmark gives no command |
| 4.1.1.2 | Ensure 'cookieHttpOnly' HttpOnly attribute is set to 'true' for session cookies (Manual) | the benchmark gives no command |
| 4.1.1.3 | Ensure 'cookieDomain' cookie domain name attribute is set for the session cookies. (Automated) | the benchmark gives no command |
| 4.1.1.4 | Ensure 'cookieSecure' secure attribute is set to 'true' (Automated) | the benchmark gives no command |
| 4.1.2.1 | Ensure 'sameSiteCookie' attribute is set to 'Strict' (Manual) | the benchmark gives no command |
| 4.1.2.2 | Ensure 'ssoDomainNames' attribute is configured for the authentication cookies. (Automated) | the benchmark gives no command |
| 4.1.2.3 | Ensure 'setCookieSecureFlag' secure attribute is set to 'true' for the `JWT` cookie. (Automated) | the benchmark gives no command |
| 4.1.2.4 | Ensure 'ssoRequiresSSL' secure attribute is set to 'true' for the LTPA Cookies (Automated) | the benchmark gives no command |
| 4.1.2.5 | Ensure 'ssoCookieName' LTPA cookie name is set (Automated) | the benchmark gives no command |
| 4.1.2.6 | Ensure 'httpOnlyCookies' HttpOnly attribute is set to 'True' for the authentication cookies (Automated) | the benchmark gives no command |
| 4.1.2.7 | Ensure 'trackLoggedOutSSOCookies' is set to 'true' (Automated) | the benchmark gives no command |
| 4.1.2.8 | Ensure 'cookieName' JWT (JSON Web Token) cookie name is set (Automated) | the benchmark gives no command |
| 4.1.3.1 | Ensure 'samesite' SameSite attribute is set to 'Strict' for additional cookies (Automated) | the benchmark gives no command |
| 4.2.1 | Ensure 'trustDefaultCerts' is set to 'false' (Automated) | the benchmark gives no command |
| 4.2.2 | Ensure 'sslProtocol' is set to the latest versions of TLS (Transport Layer Security) (Automated) | the benchmark gives no command |
| 4.2.3 | Ensure HSTS (HTTP Strict Transport Security) is enabled (Automated) | the benchmark gives no command |
| 4.2.4 | Ensure that outbound TLS configurations are specified (Automated) | the benchmark gives no command |
| 4.2.5 | Ensure that secure ciphers suites are configured (Automated) | the benchmark gives no command |
| 4.2.6 | Ensure 'transport-guarantee' is set to 'CONFIDENTIAL' for all web applications (Automated) | the benchmark gives no command |
| 4.2.7 | Ensure Hostname verification for TLS communication is enabled (Automated) | the benchmark gives no command |
| 4.2.8 | Ensure that CA (Certificate Authority) certificates are used (Automated) | the benchmark gives no command |
| 4.2.9 | Ensure 'ocsp.enable' certificate revocation is set to 'true' (Automated) | the benchmark gives no command |
| 4.2.10 | Ensure mutual TLS authentication is enabled (Automated) | the benchmark gives no command |
| 4.2.11 | Ensure that strong algorithms are used for TLS certificates. (Manual) | the benchmark gives no command |
| 4.2.12 | Ensure `httpPort` attribute set to `-1` (Automated) | the benchmark gives no command |
| 4.2.13 | Ensure that hardware crypto cards/modules (HSM) are used to store SSL/TLS certificates (Manual) | the benchmark gives no command |
| 4.2.14 | Ensure SP800-131a recommendation is used for stronger cryptographic keys and more robust algorithms. (Manual) | the benchmark gives no command |
| 4.2.15 | Ensure that the Federal Information Processing Standards (FIPS) are used for the cryptographic modules (Manual) | the benchmark gives no command |
| 4.3.1 | Ensure 'signatureAlgorithm' asymmetric key algorithm is set for encrypting the JSON Web Tokens (Automated) | the benchmark gives no command |
| 4.3.2 | Ensure that constrained delegation is configured for SPNEGO (Simple and Protected GSSAPI Negotiation Mechanism) (Manual) | the benchmark gives no command |
| 4.3.3 | Ensure 'tokenReuse' is set to 'false' (Automated) | the benchmark gives no command |
| 4.3.4 | Ensure 'disableIssChecking' issuer claim is set to 'false' in the RP (Relying Party) (Automated) | the benchmark gives no command |
| 4.3.5 | Ensure 'hostNameVerificationEnabled' is set to 'true' in OIDC Relying Party (RP) (Automated) | the benchmark gives no command |
| 4.3.6 | Ensure 'signatureAlgorithm' is set to a secure algorithm in OIDC Relying Party (RP) (Automated) | the benchmark gives no command |
| 4.3.7 | Ensure 'signatureAlgorithm' is set to a secure algorithm in OIDC Provider (OP) (Automated) | the benchmark gives no command |
| 4.3.8 | Ensure 'httpsRequired' is set to 'true' in OIDC Relying Party (RP) (Automated) | the benchmark gives no command |
| 4.3.9 | Ensure 'tokenEndpointAuthMethodsSupported' is set to a valid authentication method in OIDC Provider (OP) (Automated) | the benchmark gives no command |
| 4.3.10 | Ensure 'accessTokenEncoding' is set to a strong hash algorithm in OAuth 2.0 (Automated) | the benchmark gives no command |
| 4.3.11 | Ensure 'allowPublicClients' is set to 'false' in OAuth 2.0 (Automated) | the benchmark gives no command |
| 4.3.12 | Ensure 'clientSecretEncoding' is set to a strong encoding type in OAuth 2.0 (Automated) | the benchmark gives no command |
| 4.3.13 | Ensure 'httpsRequired' is set to 'true' in OAuth 2.0 (Automated) | the benchmark gives no command |
| 4.3.14 | Ensure 'skipResourceOwnerValidation' is set to 'false' in OAuth 2.0 (Automated) | the benchmark gives no command |
| 4.3.15 | Ensure 'httpsRequired' is set to 'true' in SAML (Automated) | the benchmark gives no command |
| 4.3.16 | Enforce 'wantAssertionsSigned' to 'true' in SAML (Automated) | the benchmark gives no command |
| 4.3.17 | Ensure 'authnRequestsSigned' is set to 'true' in SAML (Automated) | the benchmark gives no command |
| 4.4.1 | Ensure 'disableXPoweredBy' is set to 'true' (Automated) | the benchmark gives no command |
| 4.4.2 | Ensure 'preserveFullyQualifiedReferrerUrl' is set to 'false' (Automated) | the benchmark gives no command |
| 4.4.3 | Ensure 'logoutPageRedirectDomainNames' is set to relevant domain names for logout page redirects (Automated) | the benchmark gives no command |
| 4.4.4 | Ensure 'hostNameExcludeList' is set to the hostnames to be excluded for web traffic (Manual) | the benchmark gives no command |
| 4.4.5 | Ensure 'logoutOnHttpSessionExpire' is set to 'true' (Automated) | the benchmark gives no command |
| 4.4.6 | Ensure 'hostNameIncludeList' is set to the host names that will be allowed for web traffic (Manual) | the benchmark gives no command |
| 4.4.7 | Ensure 'addressIncludeList' is set to the IP addresses that will be allowed for web traffic (Automated) | the benchmark gives no command |
| 4.4.8 | Ensure 'addressExcludeList' is set to the IP addresses to be excluded for web traffic (Manual) | the benchmark gives no command |
| 4.4.9 | Ensure ''trustedSensitiveHeaderOrigin'' is set to trusted host names and IP addresses for sensitive data (Automated) | the benchmark gives no command |
| 4.4.10 | Ensure 'trustedHeaderOrigin' is set to trusted host names and IP addresses (Automated) | the benchmark gives no command |
| 4.4.11 | Ensure 'logoutPageRedirectDomainNames' is set to valid host names to redirect after logout (Automated) | the benchmark gives no command |
| 4.4.12 | Ensure security constraints are specified to protect web applications (Automated) | the benchmark gives no command |
| 4.4.13 | Ensure application security feature is enabled (Automated) | the benchmark gives no command |
| 4.4.14 | Ensure 'invalidateOnUnauthorizedSessionRequestException' is set to 'false' (Automated) | the benchmark gives no command |
| 4.4.15 | Ensure Web Server Document Root does not contain information that should be private (Automated) | the benchmark gives no command |
| 4.4.16 | Ensure HTTP session overflow is 'disabled' (Manual) | the benchmark gives no command |
| 4.4.17 | Ensure uncovered http methods are denied (Automated) | the benchmark gives no command |
| 4.4.18 | Ensure 'disallowServeServletsByClassName' is 'disabled' (Automated) | the benchmark gives no command |
| 4.4.19 | Ensure server headers on requests are removed (Automated) | the benchmark gives no command |
| 4.4.20 | Ensure 'directoryBrowsingEnabled' is set to 'false' for web applications (Automated) | the benchmark gives no command |
| 4.4.21 | Ensure 'default-error-page' is set for web applications (Manual) | the benchmark gives no command |
| 4.4.22 | Ensure virtual hosts are defined to isolate applications (Automated) | the benchmark gives no command |
| 4.4.23 | Ensure virtual hosts are Defined to isolate JMX communication and application traffic (Automated) | the benchmark gives no command |
| 4.4.24 | Ensure whitelisting of virtual hosts to validate access based on originating endpoint (Automated) | the benchmark gives no command |
| 5.1.1 | Ensure 'sslEnabled' is set to 'true' within the CSIv2 Transport Layer (Automated) | the benchmark gives no command |
| 5.1.2 | Ensure 'establishTrustInClient' is set to 'required' within the CSIv2 Authentication Layer (Automated) | the benchmark gives no command |
| 5.1.3 | Ensure 'identityAssertionEnabled' is set to 'true' within the CSIv2 Attribute Layer (Automated) | the benchmark gives no command |
| 5.2.1 | Ensure 'sslEnabled' is set to 'true' within the CSIv2 TransportLayer - needsReview/Zech (Manual) | the benchmark gives no command |
| 5.2.2 | Ensure 'establishTrustInClient' is 'Required' for the CSIv2 Authentication Layer - needsReview/Zech (Manual) | the benchmark gives no command |
| 5.2.3 | Ensure 'identityAssertionTypes' is specified to the correct identity tokens in CSIv2 Attribute Layer - review/Zech (Manual) | the benchmark gives no command |
| 5.3.1 | Ensure filters are configured for Java serialization (JEP 290) (Manual) | the benchmark gives no command |
| 5.4.1 | Ensure that all appropriate EJB methods are protected (Automated) | the benchmark gives no command |
| 6.1 | Ensure 'HttpsToken' is set in WS-Security policy (Automated) | the benchmark gives no command |
| 6.2 | Ensured 'HashPassword' is set in UsernameToken WS- Security policy (Automated) | the benchmark gives no command |
| 6.3 | Ensure CallbackHandler is used to access private keys in keystore files (Manual) | the benchmark gives no command |
| 6.4 | Ensure SOAP messages are Signed and encrypted with WS- Security policy (Manual) | the benchmark gives no command |
| 6.5 | Ensure that 2048 bit keys are used for signing and encrypting SOAP messages with WS-Security policy (Manual) | the benchmark gives no command |
| 6.6 | Ensure 'AlgorithmSuite' is set to that strong algorithms for signing and encrypting messages with WS-Security policy (Automated) | the benchmark gives no command |
| 6.7 | Ensure 'http.conduit.tlsClientParameters.disableCNCheck' is set to 'false' to enable hostname verification for JAX-WS applications (Automated) | the benchmark gives no command |
| 7.1 | Ensure the 'hostNameExcludeList' attribute is set to a whitelist of host names (Manual) | the benchmark gives no command |
| 7.2 | Ensure the 'hostNameIncludeList attribute' is set to a whitelist of host names (Manual) | the benchmark gives no command |
| 7.3 | Ensure the 'addressExcludeList' attribute is set to a whitelist of hostnames (Manual) | the benchmark gives no command |
| 7.4 | Ensure the 'addressIncludeList' attribute is set to a whitelist of IP addresses (Manual) | the benchmark gives no command |
| 7.5 | Ensure the `useSSL` attribute is set to `true` for TLS Transport (Automated) | the benchmark gives no command |
| 8.1 | Ensure 'authentication' is set to 'true' to protect the metrics end point (Automated) | the benchmark gives no command |
| 9.1 | Ensure 'zosSecurity-1.0' feature is 'enabled' for SAF authorization (Automated) | the benchmark gives no command |
| 9.2 | Ensure the location attribute in the SSL configurations points to a valid SAF Keyring containing SSL/TLS certificates (Automated) | the benchmark gives no command |
| 9.3 | Ensure 'safkeyringhw:' is set to use a hardware crypto card (Manual) | the benchmark gives no command |
| 9.4 | Ensure 'safRegistry' is configured (Automated) | the benchmark gives no command |
| 10.1 | Ensure Unused Features are Removed (Automated) | the benchmark gives no command |
| 10.2 | Ensure Passwords are Encrypted (Automated) | the benchmark gives no command |
| 10.3 | Ensure 'enableWelcomePage' is set to 'false' (Automated) | the benchmark gives no command |
| 10.4 | Ensure 'keysPassword' is set to a custom password for ltpa keys (Automated) | the benchmark gives no command |
| 10.5 | Ensure 'security-role' is defined for role based authorization checks for Web and EJB applications (Automated) | the benchmark gives no command |

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
