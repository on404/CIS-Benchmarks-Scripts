# Remediation steps - CIS Google ChromeOS Benchmark v1.2.1

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1.1 Ensure more than one Super Admin account exists (Manual)

Level: L1

Create at least one additional account with a Super Admin role.
NOTE: A new account should be created vs adding this role to an existing account since
Administration tasks should be done through separate Admin accounts.

## 1.1.2 Ensure no more than 4 Super Admin accounts exist (Manual)

Level: L1

Reduce the number of accounts with a "Super Admin" role.

## 1.1.3 Ensure Super Admin accounts are used only for Super Admin activities (Manual)

Level: L1

For every Super Admin that is also a Delegated admin account, either create a
Delegated admin account for the user or elevate their existing non-admin account to
a Delegated admin account.

## 2.1.1 Review Devices Periodically (Manual)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Devices
5. Ensure all listed devices have been properly vetted and authorized by the
appropriate personnel
6. Now remove any unknown devices

## 2.2.1 Ensure Any Unused Enrollment Tokens Are Revoked (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Enrollment tokens
5. Remove any unused enrollment tokens

## 2.3.1.1.1 Ensure 'Maximum user session length' Is Configured (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under General, select Maximum user session length
6. Set Maximum session length to your organization's parameters
7. Select Save

## 2.3.1.1.2 Ensure 'Custom terms of service' Is Configured (Manual)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under General, select Custom terms of service
6. Select Upload
7. Select a .txt or .text file from your local device that contains your
organization's custom terms of service
8. Select Save

## 2.3.1.2.1 Ensure 'Task Manager' Is Set to 'Block users from ending processes with the Chrome task manager' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under Apps and extensions select Users & browsers
6. Select Task manager
7. Set to Block users from ending processes with the Chrome task
manager
8. Select Save

## 2.3.1.3.1 Ensure 'Site isolation' is set to 'Require Site Isolation for all websites, as well as any origins below' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select Site isolation
6. Set Configuration to Require Site Isolation for all websites,
as well as any origins below
7. Select Save

## 2.3.1.3.2 Ensure 'Origin-keyed process isolation' Is 'Isolate origins in separate processes' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select Origin-keyed process
isolation
6. Set Configuration to Isolate origins in separate processes
7. Select Save

## 2.3.1.4.1 Ensure 'Password manager' is Explicitly Configured (Manual)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select Password manager
6. Set Configuration to Always allow use of password manager or
Never allow use of password manager
7. Select Save

## 2.3.1.4.2 Ensure 'Web Authentication requests on sites with broken TLS certificates' Is Set to 'Do not allow WebAuthn API requests on sites with broken TLS certificates' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select Web Authentication
requests on sites with broken TLS certificates
6. Set Configuration to Do not allow WebAuthn API requests on
sites with broken TLS certificates
7. Select Save

## 2.3.1.4.3 Ensure 'Online revocation checks' is set to 'Do not perform online OCSP/CRL checks' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select Online revocation checks
6. Set Configuration to Do not perform online OCSP/CRL checks
7. Select Save

## 2.3.1.4.4 Ensure 'Insecure hashes in TLS handshakes' Is Set to 'Do not allow insecure hashes in TLS handshakes' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select Insecure hashes in TLS
handshakes
6. Set Configuration to Do not allow insecure hashes in TLS
handshakes
7. Select Save

## 2.3.1.4.5 Ensure 'Post-quantum TLS' Is Set to 'Allow post- quantum key agreement in TLS connections' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under Security, select Post-quantum TLS
6. Set Configuration to Allow post-quantum key agreement in TLS
connections
7. Select Save

## 2.3.1.4.6 Ensure 'Lock screen PIN' Is Set to 'Do not allow users to set a weak PIN' and a minimum PIN length of 6 or greater (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under Security select Users & browsers
6. Select Lock screen PIN
7. Set the Configuration to Do not allow users to set a weak PIN
8. Set Minimum PIN length to 6 or greater
9. Select Save

## 2.3.1.4.7 Ensure 'PIN auto-submit' Is Set to 'Disable PIN auto-submit on the lock and login screen' (Manual)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under Security select Users & browsers
6. Select PIN auto-submit
7. Set the Configuration to Disable PIN auto-submit on the lock
and login screen
8. Select Save

## 2.3.1.4.8 Ensure 'Incognito mode' is set to 'Disallow incognito mode' (Automated)

Level: L2

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select Incognito mode
6. Set Configuration to Disallow incognito mode
7. Select Save

## 2.3.1.4.9 Ensure 'Browser history' is set to 'Always save browser history' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select Browser history
6. Set Configuration to Always save browser history
7. Select Save

## 2.3.1.4.10 Ensure 'Clear browser history' Is Set to 'Do not allow clearing history in settings menu' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select Clear browser history
6. Set Configuration to Do not allow clearing history in settings
menu
7. Select Save

## 2.3.1.4.11 Ensure 'Online revocation checks' is set to 'Perform online OCSP/CRL checks' (Automated)

Level: L2

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select Online revocation checks
6. Set Configuration to Perform online OCSP/CRL checks
7. Select Save

## 2.3.1.4.12 Ensure 'Geolocation' is set to 'Do not allow sites to detect users' geolocation' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select Geolocation
6. Set Configuration to Do not allow sites to detect users'
geolocation
7. Select Save

## 2.3.1.4.13 Ensure 'Google online login frequency' Is Set to '1' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under Settings select Users & browsers
6. Select Google online login frequency
7. Set to Force online login flow for Google accounts is set to 1
8. Select Save

## 2.3.1.4.14 Ensure 'Google online unlock frequency' is set to '1' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under Settings select Users & browsers
6. Under Security select Google online unlock frequency
7. Set to Force online unlock flow for Google accounts is set to 1
8. Select Save

## 2.3.1.4.15 Ensure 'SAML single sign-on login frequency is set to 'Every day' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under Settings select Users & browsers
6. Under Security select SAML single sign-on login frequency
7. Set to Configuration is set to Every day
8. Select Save

## 2.3.1.4.16 Ensure 'SAML single sign-on unlock frequency is set to '1' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under Settings select Users & browsers
6. Under Security select SAML single sign-on unlock frequency
7. Set to Force online unlock for SAML based Sign-On accounts is
set to 1
8. Select Save

## 2.3.1.4.17 Ensure 'Allowed certificate transparency URLs' is Not Set (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select Allowed certificate
transparency URLs
6. Remove all URLs from Allowed certificate transparency URLs
7. Select Save

## 2.3.1.4.18 Ensure 'Certificate transparency CA allowlist' is Not Set (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select Certificate transparency
CA allowlist
6. Remove all CAs from Certificate transparency CA allowlist
7. Select Save

## 2.3.1.4.19 Ensure 'User management of installed CA certificates' Is Set to 'Disallow users from managing certificates' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under Apps and extensions select Users & browsers
6. Select User management of installed CA certificates
7. Set to Disallow users from managing certificates
8. Select Save

## 2.3.1.4.20 Ensure 'User management of installed client certificates' Is Set to 'Disallow users from managing certificates' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under Apps and extensions select Users & browsers
6. Select User management of installed client certificates
7. Set to Disallow users from managing certificates
8. Select Save

## 2.3.1.4.21 Ensure 'Enable leak detection for entered credentials' Is Set to 'Enable Leak detection for entered credentials' (Manual)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under Security, select Enable leak detection for entered
credentials
6. Set Configuration to Users enrolled in the Advanced Protection
program will receive extra protections
7. Select Save

## 2.3.1.4.22 Ensure 'Unsupported system warning' is set to 'Allow Chrome to display warnings when running on an unsupported system' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select Unsupported system warning
6. Set Configuration to Allow Chrome to display warnings when
running on an unsupported system
7. Select Save

## 2.3.1.4.23 Ensure Advanced Protection Program is configured (Manual)

Level: L2

To verify this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Security
3. Select Advanced Protection Program
4. Under Enrollment - Allow users to enroll in the Advanced
Protection Program, set Enable user enrollment to selected for the
desired organizational unit or group
5. Under Security Codes, set Do not allow users to generate
security codes to selected for the desired organizational unit or group
6. Select Save

## 2.3.1.4.24 Ensure 'Override insecure origin restrictions' is Not Set (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select Override insecure origin
restrictions
6. Remove all hostnames from Origin or hostname patterns to ignore
insecure origins security restrictions
7. Select Save

## 2.3.1.4.25 Ensure 'Allow remote debugging' is set to 'Do not allow use of the remote debugging' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select Allow remote debugging
6. Set Configuration to Do not allow use of the remote debugging
7. Select Save

## 2.3.1.4.26 Ensure 'TLS encrypted ClientHello' Is 'Enable the TLS Encrypted ClientHello experiment' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select TLS encrypted ClientHello
6. Set Configuration to Enable the TLS Encrypted ClientHello
experiment
7. Select Save

## 2.3.1.4.27 Ensure 'Strict MIME type checking for worker scripts' Is Set to 'Require a JavaScript MIME type for worker scripts' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select Strict MIME type checking
for worker scripts
6. Set Configuration to Require a JavaScript MIME type for worker
scripts
7. Select Save

## 2.3.1.4.28 Ensure 'File/directory picker without user gesture' Is Not Set (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select File/directory picker
without user gesture
6. Remove all URLs from Allow file or directory picker APIs to be
called without prior user gesture
7. Select Save

## 2.3.1.4.29 Ensure 'Media picker without user gesture' Is Not Configured (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under Security, select Media picker without user gesture
6. Remove all URLs from Allow screen capture without prior user
gesture
7. Select Save

## 2.3.1.5.1 Ensure 'Remote access clients' Is Configured (Manual)

Level: L2

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under Remote Access, select Remote access clients
6. Set Remote access client domain to your organization's required
domain(s)
7. Select Save

## 2.3.1.5.2 Ensure 'Remote access hosts' is set with a domain defined in 'Remote access host domain' (Manual)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select Remote access hosts
6. Set Remote access host domain to your organization's required domain
7. Select Save

## 2.3.1.5.3 Ensure 'Firewall traversal' is set to 'Disable the use of relay servers' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select Firewall traversal
6. Set Configuration to Disable the use of relay servers
7. Select Save

## 2.3.1.5.4 Ensure 'Remote support connections' is set to 'Prevent remote support connections' (Manual)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select Remote support connections
6. Set Configuration to Prevent remote support connections
7. Select Save

## 2.3.1.6.1 Ensure 'Show sign-out button in tray' Is Set to 'Show sign-out button in tray' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under Session settings, select Show sign-out button in tray
6. Set Show sign-out button in tray to Show sign-out button in
tray
7. Select Save

## 2.3.1.7.1 Ensure 'Proxy mode' is Not Set to 'Always auto detect the proxy' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select Proxy mode
6. Set Configuration to a setting other than Always auto detect the
proxy
7. Select Save

## 2.3.1.7.2 Ensure 'Ignore proxy on captive portals' Is Set to 'Keep policies for captive portal pages' (Automated)

Level: L2

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under General, select Network
6. Set Ignore proxy on captive portals to Keep policies for
captive portal pages
7. Select Save

## 2.3.1.7.3 Ensure 'Supported authentication schemes' is set to 'NTLM' and 'Negotiate' (Automated)

Level: L2

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select Supported authentication
schemes
6. Set Configuration to NTLM and Negotiate
7. Select Save

## 2.3.1.7.4 Ensure 'Allow Basic authentication for HTTP' is set to 'HTTPS is required to use Basic authentication scheme' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select Allow Basic authentication
for HTTP
6. Set Configuration to HTTPS is required to use Basic
authentication scheme
7. Select Save

## 2.3.1.7.5 Ensure 'SSL error override' is set to 'Block users from clicking through SSL warnings' (Automated)

Level: L2

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select SSL error override
6. Set Configuration to Block users from clicking through SSL
warnings
7. Select Save

## 2.3.1.7.6 Ensure 'WebRTC ICE candidate URLs for local IPs' Is Not Set (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select WebRTC ICE candidate URLs
for local IPs
6. Remove all URLs from URLs for which local IPs are exposed in
WebRTC ICE candidates
7. Select Save

## 2.3.1.7.7 Ensure 'DNS over HTTPS' is set to 'Require DNS- over-HTTPS' (Automated)

Level: L2

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select DNS over HTTPS
6. Set Configuration to Require DNS-over-HTTPS
7. Select Save

## 2.3.1.7.8 Ensure 'Cross-origin authentication' is set to 'Block cross-origin authentication' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select Cross-origin
authentication
6. Set Specify whether third-party sub-content on a page is
allowed to pop-up an HTTP basic authentication dialog box. to
Block cross-origin authentication
7. Select Save

## 2.3.1.7.9 Ensure 'Enable globally scoped HTTP authentication cache' is set to 'Disabled' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select Globally scoped HTTP
authentication cache
6. Set Configuration to HTTP authentication credentials are
scoped to top-level sites
7. Select Save

## 2.3.1.7.10 Ensure 'HSTS policy bypass list' is Not Set (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select HSTS policy bypass list
6. Remove all hostnames from List of hostnames that will bypass the
HSTS policy check
7. Select Save

## 2.3.1.7.11 Ensure 'DNS interception checks enabled' is set to 'Perform DNS interception checks ' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select DNS interception checks
enabled
6. Set Configuration to Perform DNS interception checks
7. Select Save

## 2.3.1.7.12 Ensure 'Http Allowlist' Is Properly Configured (Manual)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select HTTP Allowlist
6. Set Allowed HTTP URLs to your organization's requirements
7. Select Save

## 2.3.1.7.13 Ensure 'Automatic HTTPS upgrades' Is Set to 'Allow HTTPS upgrades' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select Automatic HTTPS upgrades
6. Set Configuration to Allow HTTPS upgrades
7. Select Save

## 2.3.1.7.14 Ensure 'Proxy socket pool size randomization' Is Set to 'Allow socket pool size randomization' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select Proxy socket pool size
randomization
6. Set Configuration to Allow socket pool size randomization
7. Select Save

## 2.3.1.8.1 Ensure 'SafeSearch and Restricted Mode' is set to 'Always use Safe Search for Google Web Search queries' (Automated)

Level: L2

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select SafeSearch and Restricted
Mode
6. Set Configuration to Always use Safe Search for Google Web
Search queries
7. Select Save

## 2.3.1.8.2 Ensure 'Screen video capture' is set to 'Do not allow sites to prompt the user to share a video stream of their screen' (Automated)

Level: L2

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select Screen video capture
6. Set Configuration to Do not allow sites to prompt the user to
share a video stream of their screen
7. Select Save

## 2.3.1.8.3 Ensure 'Translator API' Is Set to 'Disallow the use of Translator API in Google Chrome' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select Translator API
6. Set Configuration to Disallow the use of Translator API in
Google Chrome
7. Select Save

## 2.3.1.8.4 Ensure 'Cookies' is set to 'Session Only' (Automated)

Level: L2

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select Cookies
6. Set Configuration to Session Only
7. Select Save

## 2.3.1.8.5 Ensure 'Third-party cookie blocking' is set to 'Disallow third-party cookies' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select Third-party cookie
blocking
6. Set Configuration to Disallow third-party cookies
7. Select Save

## 2.3.1.8.6 Ensure 'First-Party Sets' Is Set to 'Disable First- Party Sets for all affected users' (Manual)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select First-Party Sets
6. Set Configuration to Disable First-Party Sets for all affected
users
7. Select Save

## 2.3.1.8.7 Ensure 'Clipboard' Is Set to 'Do not allow any site to use the clipboard site permission' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select Clipboard
6. Set Configuration to Do not allow any site to use the
clipboard site permission
7. Select Save

## 2.3.1.8.8 Ensure 'Notifications' is set to 'Do not allow any site to show desktop notifications' (Automated)

Level: L2

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select Notifications
6. Set Configuration to Do not allow any site to show desktop
notifications
7. Select Save

## 2.3.1.8.9 Ensure 'Auto open downloaded files' Is Not Set (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under Content, select Auto open downloaded files
6. Remove all file types from Auto open file types
7. Remove all URLs from Auto open URLs
8. Select Save

## 2.3.1.8.10 Ensure 'Cast' is set to 'Do not allow users to cast' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select Cast
6. Set Allow users to Cast from Chrome to Do not allow users to
cast
7. Select Save

## 2.3.1.8.11 Ensure 'Control use of insecure content exceptions' is set to 'Do not allow any site to load mixed content' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select Control use of insecure
content exceptions
6. Set Configuration to Do not allow any site to load mixed
content
7. Select Save

## 2.3.1.8.12 Ensure 'Enable URL-keyed anonymized data collection' is set to 'Data collection is never active' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select Enable URL-keyed
anonymized data collection
6. Set Configuration to Data collection is never active
7. Select Save

## 2.3.1.8.13 Ensure 'Web Bluetooth API' is set to 'Do not allow any site to request access to Bluetooth devices via the Web Bluetooth API' (Automated)

Level: L2

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select Web Bluetooth API
6. Set Configuration to Do not allow any site to request access
to Bluetooth devices via the Web Bluetooth API
7. Select Save

## 2.3.1.8.14 Ensure 'Local file access to file: // URLs on these sites in the PDF Viewer' Is Not Set (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select Allow local file access to
file: // URLs on these sites in the PDF Viewer
6. Remove all URLs from Allowed URLs
7. Select Save

## 2.3.1.8.15 Ensure 'Third-party storage partitioning' Is Set to 'Block third-party storage partitioning from being enabled' (Automated)

Level: L2

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select Third-party storage
partitioning
6. Set Configuration to Block third-party storage partitioning
from being enabled
7. Select Save

## 2.3.1.9.1 Ensure 'Download location prompt' is set to 'Ask the user where to save the file before downloading' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select Download location prompt
6. Set Configuration to Ask the user where to save the file
before downloading
7. Select Save

## 2.3.1.9.2 Ensure 'Spell check service' is set to 'Disable the spell checking web service' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select Spell check service
6. Set Configuration to Disable the spell checking web service
7. Select Save

## 2.3.1.9.3 Ensure 'Google Translate' is set to 'Never offer translation' (Automated)

Level: L2

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select Google Translate
6. Set Configuration to Never offer translation
7. Select Save

## 2.3.1.9.4 Ensure 'Alternate error pages' is set to 'Never use alternate error pages' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select Alternate error pages
6. Set Configuration to Never use alternate error pages
7. Select Save

## 2.3.1.9.5 Ensure 'Address form Autofill' is set to 'Never Autofill address forms' (Automated)

Level: L2

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select Address form Autofill
6. Set Configuration to Never Autofill address forms
7. Select Save

## 2.3.1.9.6 Ensure 'Credit card form Autofill' is set to 'Never Autofill credit card forms' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select Credit card form Autofill
6. Set Configuration to Never Autofill credit card forms
7. Select Save

## 2.3.1.9.7 Ensure 'Payment methods' is set to 'Always tell websites that no payment methods are saved' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select Payment methods
6. Set Configuration to Always tell websites that no payment
methods are saved
7. Select Save

## 2.3.1.9.8 Ensure 'Network prediction' Is Set to 'Do not predict network actions' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select Network prediction
6. Set Configuration to Do not predict network actions
7. Select Save

## 2.3.1.9.9 Ensure 'Browser guest mode' is set to 'Prevent guest browser logins' (Automated)

Level: L2

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select Browser guest mode
6. Set Configuration to Prevent guest browser logins
7. Select Save

## 2.3.1.9.10 Ensure 'Native Messaging blocked hosts' is set to '*' (Automated)

Level: L2

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select Native Messaging blocked
hosts
6. Set Prohibited Native Messaging hosts to *
7. Select Save

## 2.3.1.9.11 Ensure 'Allow user feedback' is set to 'Do not allow user feedback' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select Allow user feedback
6. Set Configuration to Do not allow user feedback
7. Select Save

## 2.3.1.9.12 Ensure 'File selection dialogs' is set to 'Block file selection dialogs' (Automated)

Level: L2

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select File selection dialogs
6. Set Configuration to Block file selection dialogs
7. Select Save

## 2.3.1.11.1 Ensure 'Live translate' Is Set to 'Disable Live Translate' (Automated)

Level: L2

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select Live translate
6. Set Configuration to Disable Live Translate
7. Select Save

## 2.3.1.12.1 Ensure 'Search suggest' is set to 'Never allow users to use Search Suggest' (Automated)

Level: L2

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select Search suggest
6. Set Configuration to Never allow users to use Search Suggest
7. Select Save

## 2.3.1.12.2 Ensure 'Side Panel search' Is Set to 'Disable Side Panel search on all web pages' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select Side Panel search
6. Set Configuration to Disable Side Panel search on all web
pages
7. Select Save

## 2.3.1.13.1 Ensure 'WebUSB API' is set to 'Do not allow any site to request access to USB devices via the WebUSB API' (Automated)

Level: L2

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select WebUSB API
6. Set Configuration to Do not allow any site to request access
to USB devices via the WebUSB API
7. Select Save

## 2.3.1.13.2 Ensure 'Audio input (microphone)' is set to 'Disable audio input' (Automated)

Level: L2

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select Audio input (microphone)
6. Set Configuration to Disable audio input
7. Select Save

## 2.3.1.13.3 Ensure 'Video input (camera)' is set to 'Disable camera input for websites and apps' (Automated)

Level: L2

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select Video input (camera)
6. Set Configuration to Disable camera input for websites and
apps
7. Select Save

## 2.3.1.13.4 Ensure 'Web Serial API' is set to 'Do not allow any site to request access to serial ports via the Web Serial API' (Automated)

Level: L2

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select Web Serial API
6. Set Configuration to Do not allow any site to request access
to serial ports via the Web Serial API
7. Select Save

## 2.3.1.13.5 Ensure 'Privacy screen' Is Set to 'Always enable the privacy screen' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under Hardware, select Privacy screen
6. Set Privacy screen to Always enable the privacy screen
7. Select Save

## 2.3.1.13.6 Ensure 'Sensors' is set to 'Do not allow any site to access sensors' (Automated)

Level: L2

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select Sensors
6. Set Configuration to Do not allow any site to access sensors
7. Select Save

## 2.3.1.13.7 Ensure 'File system write access' Is Set to 'Do not allow sites to request write access to files and directories' (Automated)

Level: L2

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select File system write access
6. Set Configuration to Do not allow sites to request write
access to files and directories
7. Select Save

## 2.3.1.13.8 Ensure 'Enterprise Hardware Platform API' is set to 'Do not allow managed extensions to use the Enterprise Hardware Platform API' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select Enterprise Hardware
Platform API
6. Set Configuration to Do not allow managed extensions to use
the Enterprise Hardware Platform API
7. Select Save

## 2.3.1.14.1 Ensure 'Verified Mode' Is Set to 'Require verified mode boot for Verified Access' (Manual)

Level: L2

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User verification, select Verified Mode
6. Set Verified Mode boot check to Verified Mode
7. Select Save

## 2.3.1.15.1 Ensure 'Managed browser reporting' Is Set to 'Enable managed browser cloud reporting' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under Browser reporting, select Managed browser reporting
6. Set Browser reporting to Enable managed browser cloud
reporting
7. Select Save

## 2.3.1.15.2 Ensure 'Managed browser reporting upload frequency' Is Set to Less Than or Equal to 24 Hours (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under Browser reporting, select Managed browser reporting upload
frequency
6. Set Managed browser reporting upload frequency to ≤24
7. Select Save

## 2.3.1.16.1 Ensure 'Safe Browsing protection' is set to 'Safe Browsing is active in the standard mode', 'Allow real time proxied checks', and 'Do not allow users to override this setting' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select Safe Browsing protection
6. Set Safe Browsing Protection Level to Safe Browsing is active
in the standard mode
7. Set Safe Browsing standard protection real time proxied
checks to Allow real time proxied checks
8. Set User override to Do not allow users to override this
setting
9. Select Save

## 2.3.1.16.2 Ensure no URLs Are Configured in 'Safe Browsing allowed domains' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select Safe Browsing allowed
domains
6. Remove any URLs from Allowed Domains
7. Select Save

## 2.3.1.16.3 Ensure 'Safe Browsing for trusted sources' is set to 'Perform Safe Browsing checks on all downloaded files' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select Safe Browsing for trusted
sources
6. Set Configuration to Perform Safe Browsing checks on all
downloaded files
7. Select Save

## 2.3.1.16.4 Ensure 'Download restrictions' is set to 'Block malicious downloads' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select Download restrictions
6. Set Configuration to Block malicious downloads
7. Select Save

## 2.3.1.16.5 Ensure 'Disable bypassing Safe Browsing warnings' is set to 'Do not allow user to bypass Safe Browsing warning' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select Disable bypassing Safe
Browsing warnings
6. Set Configuration to Do not allow user to bypass Safe Browsing
warning
7. Select Save

## 2.3.1.16.6 Ensure 'SafeSites URL filter' is set to 'Filter sites for adult content' (Automated)

Level: L2

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select SafeSites URL filter
6. Set Configuration to Filter sites for adult content
7. Select Save

## 2.3.1.16.7 Ensure 'Suppress lookalike domain warnings on domains' is Not Set (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select Suppress lookalike domain
warnings on domains
6. Remove all URLs from Allowlisted Domains
7. Select Save

## 2.3.1.16.8 Ensure 'Abusive Experience Intervention' is set to 'Prevent sites with abusive experiences from opening new windows or tabs' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select Abusive Experience
Intervention
6. Set Configuration to Prevent sites with abusive experiences
from opening new windows or tabs
7. Select Save

## 2.3.1.17.1 Ensure 'Generative AI policy defaults' Is Set to 'Allow GenAI features without improving AI models' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under Generative AI, select Generative AI policy defaults
6. Set Configuration to Allow GenAI features without improving AI
models
7. Select Save
Note: For compliance, adherence to security recommendations is also achieved by
setting Configuration to Do not allow GenAI features.

## 2.3.1.17.2 Ensure 'Help me write' Is Set to 'Use the value specified in the Generative AI policy defaults setting' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under Generative AI, select Help me write
6. Set Configuration to Allow help me write without improving AI
models (or Use the value specified in the Generative AI policy
defaults setting)
7. Select Save
Note: For compliance, adherence to security recommendations is also achieved by
setting Configuration to Do not allow help me write.

## 2.3.1.17.3 Ensure 'DevTools AI features' Is Set to 'Use the value specified in the Generative AI policy defaults setting' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under Generative AI, select DevTools AI features
6. Set Configuration to Allow DevTools Generative AI Features
without improving AI models (or Use the value specified in the
Generative AI policy defaults setting)
7. Select Save
Note: For compliance, adherence to security recommendations is also achieved by
setting Configuration to Do not allow DevTools Generative AI
Features.

## 2.3.1.17.4 Ensure 'History search settings' Is Set to 'Use the value specified in the Generative AI policy defaults setting' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under Generative AI, select History search settings
6. Set Configuration to Allow AI history search without improving
AI models (or Use the value specified in the Generative AI
policy defaults setting)
7. Select Save
Note: For compliance, adherence to security recommendations is also achieved by
setting Configuration to Do not allow AI history search.

## 2.3.1.17.5 Ensure 'Tab compare' Is Set to 'Use the value specified in the Generative AI policy defaults setting' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under Generative AI, select Tab compare
6. Set Configuration to Allow tab compare without improving AI
models (or Use the value specified in the Generative AI policy
defaults setting)
7. Select Save
Note: For compliance, adherence to security recommendations is also achieved by
setting Configuration to Do not allow tab compare.

## 2.3.1.17.6 Ensure 'Local foundational model settings' is set to 'Do not download model' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under Generative AI, select Local foundational model settings
6. Set Configuration to Do not download model
7. Select Save

## 2.3.1.17.7 Ensure 'Help me read' Is Set to 'Use the value specified in the Generative AI policy defaults setting' (Manual)

Level: L2

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under Generative AI, select Help me read
6. Set Configuration to Allow help me read without improving AI
models (or Use the value specified in the Generative AI policy
defaults setting)
7. Select Save
Note: For compliance, adherence to security recommendations is also achieved by
setting Configuration to Do not allow help me write.

## 2.3.1.17.8 Ensure 'Built-in AI APIs' is set to 'Do not allow the built- in APIs' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under Generative AI, select Built-in AI APIs
6. Set Configuration to Do not allow the built-in APIs
7. Select Save

## 2.3.1.18.1 Ensure 'Component updates' is set to 'Enable updates for all components' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select Component updates
6. Set Configuration to Enable updates for all components
7. Select Save

## 2.3.1.18.2 Ensure 'Relaunch notification' sets 'Time Period (hours)' to '168 or less' and 'Initial quiet period (hours)' to less than 'Time Period (hours)' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select Relaunch notification
6. Set Time Period (hours) to a value ≤168
7. Set Initial quiet period (hours) to a value \< the value of Time
Period (hours)
8. Select Save

## 2.3.1.18.3 Ensure 'Relaunch notification' is set to 'Show notification recommending relaunch' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select Relaunch notification
6. Set Configuration to Show notification recommending relaunch
7. Select Save

## 2.3.1.19.1 Ensure 'Variations' is set to 'Enable Chrome variations' (Manual)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select Variations
6. Set Configuration to Enable Chrome variations
7. Select Save

## 2.3.1.20.1 Ensure 'Allow reporting of domain reliability related data' Is 'Never send domain reliability data to Google' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select Allow reporting of domain
reliability related data
6. Set Configuration to Never send domain reliability data to
Google
7. Select Save

## 2.3.1.20.2 Ensure 'Chrome Sync (ChromeOS)' is set to 'Allow Chrome Sync' and Exclude 'Passwords' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select Chrome Sync (ChromeOS)
6. Set Configuration to Allow Chrome Sync
7. Set List of types that should be excluded from
synchronization to Passwords
8. Select Save

## 2.3.2.1.1 Ensure 'Forced re-enrollment' Is Set to 'Force device to re-enroll with user credentials after wiping' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Select Device settings
6. Under Enrollment and access, select Forced re-enrollment
7. Set Forced re-enrollment to Force device to re-enroll with
user credentials after wiping
8. Select Save

## 2.3.2.1.2 Ensure 'Powerwash' Is Set to 'Allow powerwash to be triggered' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Select Device settings
6. Under Enrollment and access, select Powerwash
7. Set Powerwash to Allow powerwash to be triggered
8. Select Save

## 2.3.2.1.3 Ensure 'Verified access' Is Set to 'Enable for content protection' (Manual)

Level: L2

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Select Device settings
6. Under Enrollment and access, select Verified access
7. Set Verified access to Enable for content protection
8. Select Save

## 2.3.2.1.4 Ensure 'Disabled device return instructions' Is Configured (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Select Device settings
6. Under Enrollment and access, select Disabled device return
instructions
7. Configure Disabled device return instructions to your organization's
return instructions
8. Select Save

## 2.3.2.2.1 Ensure 'Guest mode' Is Set to 'Disable guest mode' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Select Device settings
6. Under Sign-in settings, select Guest mode
7. Set Guest mode to Disable guest mode
8. Select Save

## 2.3.2.2.2 Ensure 'Sign-in restriction' Is Set to 'Restrict sign-in to a list of users' and Configured (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Select Device settings
6. Under Sign-in settings, select Sign-in restriction
7. Set Sign-in restriction to Restrict sign-in to a list of users
8. Set Allowed users to your organization's requirements
9. Select Save

## 2.3.2.2.3 Ensure 'Sign-in screen' Is Set to 'Never show user names and photos' (Automated)

Level: L2

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Select Device settings
6. Under Sign-in settings, select Sign-in screen
7. Set Sign-in screen to Never show user names and photos
8. Select Save

## 2.3.2.2.4 Ensure 'User data' Is Set to 'Do not erase local user data' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Select Device settings
6. Under Sign-in settings, select User data
7. Set User data to Do not erase local user data
8. Select Save

## 2.3.2.2.5 Ensure 'Privacy screen on sign-in screen' Is Set to 'Always enable the privacy screen on sign-in screen' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Select Device settings
6. Under Sign-in settings, select Privacy screen on sign-in screen
7. Set Privacy screen on sign-in screen to Always enable the
privacy screen on sign-in screen
8. Select Save

## 2.3.2.2.6 Ensure 'Show numeric keyboard for password' Is Set to 'Default to a standard keyboard for password input' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Select Device settings
6. Under Sign-in settings, select Show numeric keyboard for
password
7. Set Show numeric keyboard for password to Default to a
standard keyboard for password input
8. Select Save

## 2.3.2.3.1.1 Ensure 'Allow devices to automatically update OS version' Is Set to 'Allow updates' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Select Device settings
6. Under Device update settings, select Edit in legacy view beside
Auto-update settings
7. Set Allow devices to automatically update OS version to Allow
updates
8. Select Save

## 2.3.2.3.1.2 Ensure 'Target version' Is Set to Either 'Use latest version' or no older than n-3 (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Select Device settings
6. Under Device update settings, select Edit in legacy view beside
Auto-update settings
7. Set Target version to the current version of ChromeOS or one of the three
previous versions
8. Select Save

## 2.3.2.3.1.3 Ensure 'Roll back to target version' Is Set to 'Do not roll back OS' (Automated)

Level: L2

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Select Device settings
6. Under Device update settings, select Edit in legacy view beside
Auto-update settings
7. Set Roll back to target version to Do not roll back OS
8. Select Save

## 2.3.2.3.1.4 Ensure 'Release channel' Is Set to 'Stable channel' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Select Device settings
6. Under Device update settings, select Edit in legacy view beside
Auto-update settings
7. Set Release channel to Stable channel
8. Select Save

## 2.3.2.3.1.5 Ensure 'Rollout plan' Is Configured (Manual)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Select Device settings
6. Under Device update settings, select Edit in legacy view beside
Auto-update settings
7. Set Rollout plan to your organization's requirements
8. Select Save

## 2.3.2.3.1.6 Ensure 'Peer to peer' Is Set to 'Do not allow peer to peer auto update downloads' (Automated)

Level: L2

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Select Device settings
6. Under Device update settings, select Edit in legacy view beside
Auto-update settings
7. Set Peer to peer to Do not allow peer to peer auto update
downloads
8. Select Save

## 2.3.2.3.1.7 Ensure 'Enforce updates' Is Configured (Manual)

Level: L2

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Select Device settings
6. Under Device update settings, select Edit in legacy view beside
Auto-update settings
7. Set Enforce updates to match your organization's requirements
8. Select Save

## 2.3.2.3.1.8 Ensure 'Update downloads' Is Set to 'Use HTTPS for update downloads' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Select Device settings
6. Under Device update settings, select Edit in legacy view beside
Auto-update settings
7. Set Update downloads to Use HTTPS for update downloads
8. Select Save

## 2.3.2.3.2 Ensure 'Variations' Is Set to 'Enable Chrome variations' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Select Device settings
6. Under Device update settings, select Variations
7. Set Variations to Enable Chrome variations
8. Select Save

## 2.3.2.4.1 Ensure 'Metrics reporting' Is Set to 'Never send metrics to Google' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Select Device settings
6. Under User and device reporting, select Metrics reporting
7. Set Metrics reporting to Never send metrics to Google
8. Select Save

## 2.3.2.4.2 Ensure 'Device system log upload' Is Set to 'Enable device system log upload' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Select Device settings
6. Under User and device reporting, select Device system log upload
7. Set Device system log upload to Enable device system log
upload
8. Select Save

## 2.3.2.5.1 Ensure 'Authenticated Proxy Traffic' Is Set to 'Block system traffic to go through a proxy with authentication' (Automated)

Level: L2

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Select Device settings
6. Under User and device reporting, select Authenticated Proxy
Traffic
7. Set Authenticated Proxy Traffic to Block system traffic from
going through a proxy server with authentication
8. Select Save

## 2.3.2.5.2 Ensure 'Enable Key Locker' Is Set to 'Use Key Locker with the encryption algorithm for user storage encryption' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Select Device settings
6. Under Other settings, select Enable Key Locker
7. Set Enable Key Locker to Use Key Locker with the encryption
algorithm for user storage encryption, if supported
8. Select Save

## 2.3.2.6.1 Ensure 'Post-quantum TLS' Is Set to 'Allow post- quantum key agreement in TLS connections' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Select Device settings
6. Under Security, select Post-quantum TLS
7. Set Configuration to Allow post-quantum key agreement in TLS
connections
8. Select Save

## 2.3.3.1.1 Ensure 'Managed guest session' Is Configured (Manual)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Select Managed guest session settings
6. Under General, select Managed guest session
7. Set Managed guest session to your organization's requirements
8. Select Save

## 2.3.3.1.2 Ensure 'Maximum user session length' Is Configured (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Select Managed guest session settings
6. Under General, select Maximum user session length
7. Set Maximum session length to your organization's parameters
8. Select Save

## 2.3.3.1.3 Ensure 'Custom terms of service' Is Configured (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Select Managed guest session settings
6. Under General, select Custom terms of service
7. Select Upload
8. Select a .txt or .text file from your local device that contains your
organization's custom terms of service
9. Select Save

## 2.3.3.2.1 Ensure 'Task Manager' Is Set to 'Block users from ending processes with the Chrome task manager' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Select Managed guest session settings
6. Under Apps and extensions, select Task manager
7. Set Task manager to Block users from ending processes with the
Chrome task manager
8. Select Save

## 2.3.3.2.2 Ensure 'Manifest v2 extension availability' Is Set to 'Enable force-installed manifest v2 extensions on the sign-in screen' (Automated)

Level: L2

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Select Managed guest session settings
6. Under Apps and extensions, select Manifest v2 extension
availability
7. Set Configuration to Enable force-installed manifest v2
extensions on the sign-in screen
8. Select Save

## 2.3.3.3.1 Ensure 'Web Authentication requests on sites with broken TLS certificates' Is Set to 'Do not allow WebAuthn API requests on sites with broken TLS certificates' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Select Managed guest session settings
6. Under Security, select Web Authentication requests on sites with
broken TLS certificates
7. Set Web Authentication requests on sites with broken TLS
certificates to Do not allow WebAuthn API requests on sites
with broken TLS certificates
8. Select Save

## 2.3.3.3.2 Ensure 'Insecure hashes in TLS handshakes' Is Set to 'Do not allow insecure hashes in TLS handshakes' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Select Managed guest session settings
6. Under Security, select Insecure hashes in TLS handshakes
7. Set Insecure hashes in TLS handshakes to Do not allow insecure
hashes in TLS handshakes
8. Select Save

## 2.3.3.3.3 Ensure 'Post-quantum TLS' Is Set to 'Allow post- quantum key agreement in TLS connections' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Select Managed guest session settings
6. Under Security, select Post-quantum TLS
7. Set Configuration to Allow post-quantum key agreement in TLS
connections
8. Select Save

## 2.3.3.3.4 Ensure 'Incognito mode' is set to 'Disallow incognito mode' (Automated)

Level: L2

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Select Managed guest session settings
6. Under Security, select Incognito mode
7. Set Incognito mode to Disallow incognito mode
8. Select Save

## 2.3.3.3.5 Ensure 'Browser history' is set to 'Always save browser history' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Select Managed guest session settings
6. Under Security, select Browser history
7. Set Browser history to Always save browser history
8. Select Save

## 2.3.3.3.6 Ensure 'TLS encrypted ClientHello' Is 'Enable the TLS Encrypted ClientHello experiment' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Select Managed guest session settings
6. Under Security, select TLS encrypted ClientHello
7. Set Configuration to Enable the TLS Encrypted ClientHello
experiment
8. Select Save

## 2.3.3.3.7 Ensure 'Strict MIME type checking for worker scripts' Is Set to 'Require a JavaScript MIME type for worker scripts' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Select Managed guest session settings
6. Under Security, select Strict MIME type checking for worker
scripts
7. Set Configuration to Require a JavaScript MIME type for worker
scripts
8. Select Save

## 2.3.3.3.8 Ensure 'File/directory picker without user gesture' Is Not Set (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Select Managed guest session settings
6. Under Security, select File/directory picker without user
gesture
7. Remove all URLs from Allow file or directory picker APIs to be
called without prior user gesture
8. Select Save

## 2.3.3.3.9 Ensure 'Media picker without user gesture' Is Not Set (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Select Managed guest session settings
6. Under Security, select Media picker without user gesture
7. Remove all URLs from Allow screen capture without prior user
gesture
8. Select Save

## 2.3.3.4.1 Ensure 'Remote access clients' Is Configured (Manual)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Select Managed guest session settings
6. Under Remote access, select Remote access clients
7. Set Remote access client domain to your organization's requirements
8. Select Save

## 2.3.3.4.2 Ensure 'Remote access hosts' is set with a domain defined in 'Remote access host domain' (Manual)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Select Managed guest session settings
6. Under Remote access, select Remote access hosts
7. Set Remote access host domain to your organization's requirements
8. Select Save

## 2.3.3.4.3 Ensure 'Firewall traversal' is set to 'Disable the use of relay servers' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Select Managed guest session settings
6. Under Remote access, select Firewall traversal
7. Set Firewall traversal to Disable the use of relay servers
8. Select Save

## 2.3.3.4.4 Ensure 'Remote support connections' is set to 'Prevent remote support connections' (Manual)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Select Managed guest session settings
6. Under Remote access, select Remote support connections
7. Set Remote support connections to Prevent remote support
connections
8. Select Save

## 2.3.3.5.1 Ensure 'Show sign-out button in tray' Is Set to 'Show sign-out button in tray' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Select Managed guest session settings
6. Under Session settings, select Show sign-out button in tray
7. Set Show sign-out button in tray to Show sign-out button in
tray
8. Select Save

## 2.3.3.6.1 Ensure 'Proxy mode' is Not Set to 'Always auto detect the proxy' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Select Managed guest session settings
6. Under Network, select Proxy mode
7. Set Proxy mode to a setting other than Always auto detect the proxy
8. Select Save

## 2.3.3.6.2 Ensure 'Ignore proxy on captive portals' Is Set to 'Keep policies for captive portal pages' (Manual)

Level: L2

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Select Managed guest session settings
6. Under Network, select Ignore proxy on captive portals
7. Set Ignore proxy on captive portals to Keep policies for
captive portal pages
8. Select Save

## 2.3.3.6.3 Ensure 'SSL error override' is set to 'Block users from clicking through SSL warnings' (Automated)

Level: L2

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Select Managed guest session settings
6. Under Network, select SSL error override
7. Set SSL error override to Block users from clicking through
SSL warnings
8. Select Save

## 2.3.3.6.4 Ensure 'DNS over HTTPS' is set to 'Require DNS- over-HTTPS' (Automated)

Level: L2

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Select Managed guest session settings
6. Under Network, select DNS over HTTPS
7. Set DNS over HTTPS to Require DNS-over-HTTPS
8. Select Save

## 2.3.3.6.5 Ensure 'SharedArrayBuffer' Is Set to 'Prevent sites that are not cross-origin isolated from using SharedArrayBuffers' (Manual)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Select Managed guest session settings
6. Under Network, select SharedArrayBuffer
7. Set SharedArrayBuffer to Prevent sites that are not cross-
origin isolated from using SharedArrayBuffers
8. Select Save

## 2.3.3.6.6 Ensure 'Globally scoped HTTP authentication cache' is set to 'HTTP authentication credentials are scoped to top-level sites' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Select Managed guest session settings
6. Under Network, select Globally scoped HTTP authentication cache
7. Set Globally scoped HTTP authentication cache to HTTP
authentication credentials are scoped to top-level sites
8. Select Save

## 2.3.3.6.7 Ensure 'HSTS policy bypass list' is Not Set (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Select Managed guest session settings
6. Under Network, select HSTS policy bypass list
7. Remove all hostnames from List of hostnames that will bypass the
HSTS policy check
8. Select Save

## 2.3.3.6.8 Ensure 'DNS interception checks enabled' is set to 'Perform DNS interception checks' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Select Managed guest session settings
6. Under Network, select DNS interception checks enabled
7. Set DNS interception checks enabled to Perform DNS
interception checks
8. Select Save

## 2.3.3.6.9 Ensure 'Proxy socket pool size randomization' Is Set to 'Allow socket pool size randomization' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select Proxy socket pool size
randomization
6. Set Configuration to Allow socket pool size randomization
7. Select Save

## 2.3.3.7.1 Ensure 'SafeSearch and Restricted Mode' is set to 'Always use Safe Search for Google Web Search queries' (Automated)

Level: L2

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Select Managed guest session settings
6. Under Content, select SafeSearch and Restricted Mode
7. Set SafeSearch and Restricted Mode to Always use Safe Search
for Google Web Search queries
8. Select Save

## 2.3.3.7.2 Ensure 'Clipboard' Is Set to 'Do not allow any site to use the clipboard site permission' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Select Managed guest session settings
6. Under Content, select Clipboard
7. Set Clipboard to Do not allow any site to use the clipboard
site permission
8. Select Save

## 2.3.3.7.3 Ensure 'Auto open downloaded files' Is Not Set (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Select Managed guest session settings
6. Under Content, select Auto open downloaded files
7. Remove all file types from Auto open file types
8. Remove all URLs from Auto open URLs
9. Select Save

## 2.3.3.7.4 Ensure 'Control use of insecure content exceptions' is set to 'Do not allow any site to load mixed content' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Select Managed guest session settings
6. Under Content, select Control use of insecure content exceptions
7. Set Control use of insecure content exceptions to Do not allow
any site to load mixed content
8. Select Save

## 2.3.3.7.5 Ensure 'Allow insecure content on these sites' Is Not Set (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Select Managed guest session settings
6. Under Content, select Allow insecure content on these sites
7. Remove all URLs from Allow insecure content on these sites
8. Select Save

## 2.3.3.7.6 Ensure 'Enable URL-keyed anonymized data collection' is set to 'Data collection is never active' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Select Managed guest session settings
6. Under Network, select Enable URL-keyed anonymized data
collection
7. Set Enable URL-keyed anonymized data collection to Data
collection is never active
8. Select Save

## 2.3.3.7.7 Ensure 'Local file access to file: // URLs on these sites in the PDF Viewer' Is Not Set (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Select Managed guest session settings
6. Under Content, select Allow local file access to file: // URLs on
these sites in the PDF Viewer
7. Remove all URLs from Allowed URLs
8. Select Save

## 2.3.3.8.1 Ensure 'Idle settings' Is Configured (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Select Managed guest session settings
6. Under Power and shutdown, select Idle settings
7. Set Idle settings to your organization's requirements
8. Select Save

## 2.3.3.9.1 Ensure 'WebUSB API' is set to 'Do not allow any site to request access' (Automated)

Level: L2

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Select Managed guest session settings
6. Under Hardware, select WebUSB API
7. Set WebUSB API to Do not allow any site to request access
8. Select Save

## 2.3.3.9.2 Ensure 'Audio input (microphone)' is set to 'Disable audio input' (Automated)

Level: L2

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Select Managed guest session settings
6. Under Hardware, select Audio input (microphone)
7. Set Audio input (microphone) to Disable audio input
8. Select Save

## 2.3.3.9.3 Ensure 'Video input (camera)' is set to 'Disable camera input for websites and apps' (Automated)

Level: L2

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Select Managed guest session settings
6. Under Hardware, select Video input (camera)
7. Set Configuration to Disable camera input for websites and
apps
8. Select Save

## 2.3.3.9.4 Ensure 'Web Serial API' is set to 'Do not allow any site to request access to serial ports via the Web Serial API' (Automated)

Level: L2

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Select Managed guest session settings
6. Under Hardware, select Web Serial API
7. Set Web Serial API to Do not allow any site to request access
to serial ports via the Web Serial API
8. Select Save

## 2.3.3.9.5 Ensure 'Privacy screen' Is Set to 'Always enable the privacy screen' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Select Managed guest session settings
6. Under Hardware, select Privacy screen
7. Set Privacy screen to Always enable the privacy screen
8. Select Save

## 2.3.3.9.6 Ensure 'File system write access' Is Set to 'Do not allow sites to request write access to files and directories' (Automated)

Level: L2

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select File system write access
6. Set Configuration to Do not allow sites to request write
access to files and directories
7. Select Save

## 2.3.3.9.7 Ensure 'Sensors' is set to 'Do not allow any site to access sensors' (Automated)

Level: L2

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Select Managed guest session settings
6. Under Hardware, select Sensors
7. Set Sensors to Do not allow any site to access sensors
8. Select Save

## 2.3.3.9.8 Ensure 'USB device detected notification' Is Set to 'Show notifications when USB devices are detected' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Select Managed guest session settings
6. Under Hardware, select USB device detected notification
7. Set USB device detected notification to Show notifications
when USB devices are detected
8. Select Save

## 2.3.3.10.1 Ensure 'Safe Browsing protection' is set to 'Safe Browsing is active in the standard mode' and 'Allow real time proxied checks' (Manual)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Select Managed guest session settings
6. Under Chrome Safe Browsing, select Safe Browsing protection
7. Set Safe Browsing Protection Level to Safe Browsing is active
in the standard mode
8. Set Allow Safe Browsing's standard protection mode to send
partial hashes of URLs to Google to Allow real time proxied
checks
9. Select Save

## 2.3.3.10.2 Ensure 'Download restrictions' is set to 'Block malicious downloads' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Select Managed guest session settings
6. Under Chrome Safe Browsing, select Download restrictions
7. Set Download restrictions to Block malicious downloads
8. Select Save

## 2.3.3.10.3 Ensure 'Disable bypassing Safe Browsing warnings' is set to 'Do not allow user to bypass Safe Browsing warning' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Select Managed guest session settings
6. Under Chrome Safe Browsing, select Disable bypassing Safe
Browsing warnings
7. Set Disable bypassing Safe Browsing warnings to Do not allow
user to bypass Safe Browsing warning
8. Select Save

## 2.3.3.10.4 Ensure 'SafeSites URL filter' is set to 'Filter top level sites (but not embedded iframes) for adult content' (Automated)

Level: L2

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Select Managed guest session settings
6. Under Chrome Safe Browsing, select SafeSites URL filter
7. Set SafeSites URL filter to Filter sites for adult content
8. Select Save

## 2.3.3.10.5 Ensure 'Suppress lookalike domain warnings on domains' is Not Set (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Select Managed guest session settings
6. Under Chrome Safe Browsing, select Suppress lookalike domain
warnings on domains
7. Remove all URLs from Allowlisted Domains
8. Select Save

## 2.3.3.11.1 Ensure 'Data controls reporting' Is Set to 'Enable reporting of data control events' (Manual)

Level: L2

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Select Managed guest session settings
6. Under Data controls, select Data controls reporting
7. Set Data controls reporting to Enable reporting of data leak
prevention events
8. Select Save
9. Select Rules in the left sidebar menu
10. Set Rules to your organization's requirements
Note: To set the appropriate rules for your organization, refer to the Google Enterprise
Help Center for the Set ChromeOS data controls documents.

## 2.3.3.12.1 Ensure 'Generative AI policy defaults' Is Set to 'Allow GenAI features without improving AI models' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under Generative AI, select Generative AI policy defaults
6. Set Configuration to Allow GenAI features without improving AI
models
7. Select Save
Note: For compliance, adherence to security recommendations is also achieved by
setting Configuration to Do not allow GenAI features.

## 2.3.3.12.2 Ensure 'Built-in AI APIs' is set to 'Do not allow the built- in APIs' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under Generative AI, select Built-in AI APIs
6. Set Configuration to Do not allow the built-in APIs
7. Select Save

## 2.4.1 Ensure 'Allowed types of apps and extensions' is set to 'Extension', 'Hosted App', 'Chrome Packaged App', and 'Theme' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Apps & extensions
5. Select User app settings
6. Under Additional app settings, select Allowed types of apps and
extensions
7. Set Configuration to Extension, Hosted App, Chrome Packaged App,
and Theme
8. Select Save

## 2.4.2 Ensure 'App and extension install sources' Is Not Set (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Apps & extensions
5. Select User app settings
6. Under Additional app settings, select App and extension install
sources
7. Remove all URLs from Configuration
8. Select Save

## 2.4.3 Ensure 'Chrome Web Store unpublished extensions' Is Set to 'Disable unpublished extensions' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Apps & extensions
5. Select User app settings
6. Under Additional app settings, select Chrome Web Store
unpublished extensions
7. Set Configuration to Disable unpublished extensions
8. Select Save

## 3.1.1.1.1 Ensure users cannot delegate access to their mailbox (Manual)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Apps
3. Select Google Workspace
4. Select Gmail
5. Under User Settings - Mail delegation, set Let users delegate
access to their mailbox to other users in the domain to
unchecked
6. Select Save

## 3.1.1.2.1.1 Ensure protection against encrypted attachments from untrusted senders is enabled (Manual)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Apps
3. Select Google Workspace
4. Select Gmail
5. Under Safety - Attachments, set Protect against encrypted
attachments from untrusted senders to checked
6. Select Save

## 3.1.1.2.1.2 Ensure protection against attachments with scripts from untrusted senders is enabled (Manual)

Level: L1

To verify this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Apps
3. Select Google Workspace
4. Select Gmail
5. Under Safety - Attachments, set Protect against attachments with
scripts from untrusted senders to checked
6. Select Save

## 3.1.1.2.1.3 Ensure protection against anomalous attachment types in emails is enabled (Manual)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Apps
3. Select Google Workspace
4. Select Gmail
5. Under Safety - Attachments, set Protect against anomalous
attachment types in emails to checked
6. Select Save

## 3.1.1.2.2.1 Ensure link identification behind shortened URLs is enabled (Manual)

Level: L1

To verify this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Apps
3. Select Google Workspace
4. Select Gmail
5. Under Safety - Links and external images, set Identify links
behind shortened URLs to checked
6. Select Save

## 3.1.1.2.2.2 Ensure scan linked images for malicious content is enabled (Manual)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Apps
3. Select Google Workspace
4. Select Gmail
5. Under Safety - Links and external images, set Scan linked images
to checked
6. Select Save

## 3.1.1.2.2.3 Ensure warning prompt is shown for any click on links to untrusted domains (Manual)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Apps
3. Select Google Workspace
4. Select Gmail
5. Under Safety - Links and external images, set Show warning
prompt for any click on links to untrusted domains is checked
6. Select Save
