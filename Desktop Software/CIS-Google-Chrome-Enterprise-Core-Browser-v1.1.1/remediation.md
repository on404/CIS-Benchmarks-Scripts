# Remediation steps - CIS Google Chrome Enterprise Core Browser Benchmark v1.1.1

The scripts in this folder set registry values. This file has the steps for every recommendation, including password policy, user rights, audit policy and the other settings the scripts leave out.

## 2.1.1 Ensure 'Browser sign in settings' Is Set to Either 'Disable browser sign-in' or 'Force users to sign-in to use the browser' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select Browser sign in settings
6. Set Configuration to Disabled browser sign-in
7. Select Save

## 2.1.2 Ensure 'Azure Cloud Authentication' Is Set to 'Enable Azure cloud authentication' (Manual)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select Azure Cloud Authentication
6. Set Configuration to Enable Azure cloud authentication
7. Select Save

## 2.3.1 Ensure 'Site isolation' is set to 'Require Site Isolation for all websites, as well as any origins below' (Automated)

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

## 2.3.2 Ensure 'Origin-keyed process isolation' Is 'Isolate origins in separate processes' (Automated)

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

## 2.4.1 Ensure 'Password manager' is Explicitly Configured (Manual)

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

## 2.4.2 Ensure 'Web Authentication requests on sites with broken TLS certificates' Is Set to 'Do not allow WebAuthn API requests on sites with broken TLS certificates' (Automated)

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

## 2.4.3 Ensure 'Post-quantum TLS' Is Set to 'Allow post- quantum key agreement in TLS connections' (Automated)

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

## 2.4.4 Ensure 'Incognito mode' is set to 'Disallow incognito mode' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select Incognito mode
6. Set Configuration to Disallow incognito mode
7. Select Save

## 2.4.5 Ensure 'Browser history' is set to 'Always save browser history' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select Browser history
6. Set Configuration to Always save browser history
7. Select Save

## 2.4.6 Ensure 'Clear browser history' Is Set to 'Do not allow clearing history in settings menu' (Automated)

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

## 2.4.7 Ensure 'Force ephemeral mode' is set to 'Do not erase local user data' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select Force ephemeral mode
6. Set Erase local data when the browser is closed to Do not
erase local user data
7. Select Save

## 2.4.8 Ensure 'Online revocation checks' is set to 'Perform online OCSP/CRL checks' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select Online revocation checks
6. Set Configuration to Perform online OCSP/CRL checks
7. Select Save

## 2.4.9 Ensure 'Geolocation' is set to 'Do not allow sites to detect users' geolocation' (Automated)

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

## 2.4.10 Ensure 'Allowed certificate transparency URLs' is Not Set (Automated)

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

## 2.4.11 Ensure 'Certificate transparency CA allowlist' is Not Set (Automated)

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

## 2.4.12 Ensure 'Renderer App Container' Is Set to 'Enable the Renderer App Container sandbox' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select Renderer App Container
6. Set Configuration to Enable the Renderer App Container sandbox
7. Select Save

## 2.4.13 Ensure 'Enable leak detection for entered credentials' Is Set to 'Enable Leak detection for entered credentials' (Manual)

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

## 2.4.14 Ensure 'Audio sandbox' is set to 'Always sandbox the audio process' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select Audio sandbox
6. Set Configuration to Always sandbox the audio process
7. Select Save

## 2.4.15 Ensure 'Unsupported system warning' is set to 'Allow Chrome to display warnings when running on an unsupported system' (Automated)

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

## 2.4.16 Ensure 'Advanced Protection program' Is Set to 'Users enrolled in the Advanced Protection program will receive extra protections' (Manual)

Level: L2

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under Security, select Advanced Protection program
6. Set Configuration to Users enrolled in the Advanced Protection
program will receive extra protections
7. Select Save

## 2.4.17 Ensure 'Override insecure origin restrictions' is Not Set (Automated)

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

## 2.4.18 Ensure 'Command-line flags' is set to 'Show security warnings when potentially dangerous command-line flags are used' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select Command-line flags
6. Set Configuration to Show security warnings when potentially
dangerous command-line flags are used
7. Select Save

## 2.4.19 Ensure 'Allow remote debugging' is set to 'Do not allow use of the remote debugging' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select Allow remote debugging
6. Set Configuration to Do not allow use of the remote debugging
7. Select Save

## 2.4.20 Ensure 'TLS encrypted ClientHello' Is 'Enable the TLS Encrypted ClientHello experiment' (Automated)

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

## 2.4.21 Ensure 'Strict MIME type checking for worker scripts' Is Set to 'Require a JavaScript MIME type for worker scripts' (Automated)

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

## 2.4.22 Ensure 'Enforce local anchor constraints' Is 'Enforce constraints in locally added trust anchors' (Automated)

Level: L2

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select Enforce local anchor
constraints
6. Set Configuration to Enforce constraints in locally added
trust anchors
7. Select Save

## 2.4.23 Ensure 'File/directory picker without user gesture' Is Not Set (Automated)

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

## 2.4.24 Ensure 'Media picker without user gesture' Is Not Configured (Automated)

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

## 2.4.25 Ensure 'Device Bound Session Credentials' Is Set to 'Enable Device Bound Session Credentials' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select Device Bound Session
Credentials
6. Set Configuration to Enable Device Bound Session Credentials
7. Select Save

## 2.4.26 Ensure 'Application bound encryption' Is Set to 'Enable application bound encryption' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select Application bound
encryption
6. Set Configuration to Enable application bound encryption
7. Select Save

## 2.4.27 Ensure 'Dynamic Code' Is Set to 'Do not create dynamic code' (Automated)

Level: L2

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select Dynamic Code
6. Set Configuration to Do not create dynamic code
7. Select Save

## 2.5.1 Ensure 'Remote access hosts' is set with a domain defined in 'Remote access host domain' (Manual)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select Remote access hosts
6. Set Remote access host domain to your organization's required domain
7. Select Save

## 2.5.2 Ensure 'Firewall traversal' is set to 'Disable firewall traversal' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select Firewall traversal
6. Set Configuration to Disable firewall traversal
7. Select Save

## 2.5.3 Ensure 'Remote support connections' is set to 'Prevent remote support connections' (Manual)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select Remote support connections
6. Set Configuration to Prevent remote support connections
7. Select Save

## 2.6.1 Ensure 'Proxy mode' is Not Set to 'Always auto detect the proxy' (Automated)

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

## 2.6.2 Ensure 'Supported authentication schemes' is set to 'NTLM' and 'Negotiate' (Automated)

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

## 2.6.3 Ensure 'Allow Basic authentication for HTTP' is set to 'HTTPS is required to use Basic authentication scheme' (Automated)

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

## 2.6.4 Ensure 'SSL error override' is set to 'Block users from clicking through SSL warnings' (Automated)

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

## 2.6.5 Ensure 'WebRTC ICE candidate URLs for local IPs' Is Not Set (Automated)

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

## 2.6.6 Ensure 'DNS over HTTPS' is set to 'Enable DNS-over- HTTPS without insecure fallback' (Automated)

Level: L2

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select DNS over HTTPS
6. Set Configuration to Enable DNS-over-HTTPS without insecure
fallback
7. Select Save

## 2.6.7 Ensure 'Cross-origin authentication' is set to 'Block cross-origin authentication' (Automated)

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

## 2.6.8 Ensure 'Enable globally scoped HTTP authentication cache' is set to 'Disabled' (Automated)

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

## 2.6.9 Ensure 'HSTS policy bypass list' is Not Set (Automated)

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

## 2.6.10 Ensure 'DNS interception checks enabled' is set to 'Perform DNS interception checks ' (Automated)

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

## 2.6.11 Ensure 'Network service sandbox' Is Set to 'Enable the network sandbox' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under Network, select Network service sandbox
6. Set Configuration to Enable the network sandbox
7. Select Save

## 2.6.12 Ensure 'Http Allowlist' Is Properly Configured (Manual)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select HTTP Allowlist
6. Set Allowed HTTP URLs to your organization's requirements
7. Select Save

## 2.6.13 Ensure 'Automatic HTTPS upgrades' Is Set to 'Allow HTTPS upgrades' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select Automatic HTTPS upgrades
6. Set Configuration to Allow HTTPS upgrades
7. Select Save

## 2.6.14 Ensure 'Proxy socket pool size randomization' Is Set to 'Allow socket pool size randomization' (Automated)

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

## 2.7.1 Ensure 'Import autofill data' is set to 'Disable imports of autofill data' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select Import autofill data
6. Set Configuration to Disable imports of autofill data
7. Select Save

## 2.7.2 Ensure 'Import homepage' is set to 'Disable imports of homepage' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select Import homepage
6. Set Configuration to Disable imports of homepage
7. Select Save

## 2.7.3 Ensure 'Import saved passwords' is set to 'Disable imports of saved passwords' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select Import saved passwords
6. Set Configuration to Disable imports of saved passwords
7. Select Save

## 2.7.4 Ensure 'Import search engines' is set to 'Disable imports of search engines' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select Import search engines
6. Set Configuration to Disable imports of search engines
7. Select Save

## 2.8.1 Ensure 'Screen video capture' is set to 'Do not allow sites to prompt the user to share a video stream of their screen' (Automated)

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

## 2.8.2 Ensure 'Cast' is set to 'Do not allow users to cast' (Automated)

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

## 2.8.3 Ensure 'Translator API' Is Set to 'Disallow the use of Translator API in Google Chrome' (Automated)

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

## 2.8.4 Ensure 'Clipboard' Is Set to 'Do not allow any site to use the clipboard site permission' (Automated)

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

## 2.8.5 Ensure 'Enable URL-keyed anonymized data collection' is set to 'Data collection is never active' (Automated)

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

## 2.8.6 Ensure 'Third-party cookie blocking' is set to 'Disallow third-party cookies' (Automated)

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

## 2.8.7 Ensure 'Cast' is set to 'Do not allow users to Cast' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select Cast
6. Set Configuration to Do not allow users to Cast
7. Select Save

## 2.8.8 Ensure 'Cookies' is set to 'Session Only' (Automated)

Level: L2

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select Cookies
6. Set Configuration to Session Only
7. Select Save

## 2.8.9 Ensure 'SafeSearch and Restricted Mode' is set to 'Always use Safe Search for Google Web Search queries' (Automated)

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

## 2.8.10 Ensure 'First-Party Sets' Is Set to 'Disable First-Party Sets for all affected users' (Manual)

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

## 2.8.11 Ensure 'Allow local file access to file: // URLs on these sites in the PDF Viewer' Is Not Set (Automated)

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

## 2.8.12 Ensure 'Notifications' is set to 'Do not allow any site to show desktop notifications' (Automated)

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

## 2.8.13 Ensure 'WebUSB API' is set to 'Do not allow any site to request access to USB devices via the WebUSB API' (Automated)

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

## 2.8.14 Ensure 'Allow third-party partitioning to be enabled' in 'Third-party storage partitioning' Is Configured (Manual)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select Third-party storage
partitioning
6. Set Third-party storage partitioning to to your organization's
requirements
7. Select Save

## 2.8.15 Ensure 'Third-party storage partitioning' Is Set to 'Block third-party storage partitioning from being enabled' (Automated)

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

## 2.8.16 Ensure 'Web Bluetooth API' is set to 'Do not allow any site to request access to Bluetooth devices via the Web Bluetooth API' (Automated)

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

## 2.8.17 Ensure 'Control use of insecure content exceptions' is set to 'Do not allow any site to load mixed content' (Automated)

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

## 2.9.1 Ensure 'Download location prompt' is set to 'Ask the user where to save the file before downloading' (Automated)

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

## 2.9.2 Ensure 'Browser guest mode' is set to 'Prevent guest browser logins' (Automated)

Level: L2

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select Browser guest mode
6. Set Configuration to Prevent guest browser logins
7. Select Save

## 2.9.3 Ensure 'Credit card form Autofill' is set to 'Never Autofill credit card forms' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select Credit card form Autofill
6. Set Configuration to Never Autofill credit card forms
7. Select Save

## 2.9.4 Ensure 'Address form Autofill' is set to 'Never Autofill address forms' (Automated)

Level: L2

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select Address form Autofill
6. Set Configuration to Never Autofill address forms
7. Select Save

## 2.9.5 Ensure 'Allow user feedback' is set to 'Do not allow user feedback' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select Allow user feedback
6. Set Configuration to Do not allow user feedback
7. Select Save

## 2.9.6 Ensure 'File selection dialogs' is set to 'Block file selection dialogs' (Automated)

Level: L2

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select File selection dialogs
6. Set Configuration to Block file selection dialogs
7. Select Save

## 2.9.7 Ensure 'Google Translate' is set to 'Never offer translation' (Automated)

Level: L2

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select Google Translate
6. Set Configuration to Never offer translation
7. Select Save

## 2.9.8 Ensure 'Spell check service' is set to 'Disable the spell checking web service' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select Spell check service
6. Set Configuration to Disable the spell checking web service
7. Select Save

## 2.9.9 Ensure 'Network prediction' Is Set to 'Do not predict network actions' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select Network prediction
6. Set Configuration to Do not predict network actions
7. Select Save

## 2.9.10 Ensure 'Alternate error pages' is set to 'Never use alternate error pages' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select Alternate error pages
6. Set Configuration to Never use alternate error pages
7. Select Save

## 2.9.11 Ensure 'Payment methods' is set to 'Always tell websites that no payment methods are saved' (Automated)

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

## 2.10.1 Ensure 'Search suggest' is set to 'Never allow users to use Search Suggest' (Automated)

Level: L2

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select Search suggest
6. Set Configuration to Never allow users to use Search Suggest
7. Select Save

## 2.10.2 Ensure 'Side Panel search' Is Set to 'Disable Side Panel search on all web pages' (Automated)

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

## 2.11.1 Ensure 'Live translate' Is Set to 'Disable Live Translate' (Automated)

Level: L2

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select Live translate
6. Set Configuration to Disable Live Translate
7. Select Save

## 2.12.1 Ensure 'Enterprise Hardware Platform API' is set to 'Do not allow managed extensions to use the Enterprise Hardware Platform API' (Automated)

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

## 2.12.2 Ensure 'Video input (camera)' is set to 'Disable camera input for websites and apps' (Automated)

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

## 2.12.3 Ensure 'Audio input (microphone)' is set to 'Disable audio input' (Automated)

Level: L2

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select Audio input (microphone)
6. Set Configuration to Disable audio input
7. Select Save

## 2.12.4 Ensure 'Sensors' is set to 'Do not allow any site to access sensors' (Automated)

Level: L2

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select Sensors
6. Set Configuration to Do not allow any site to access sensors
7. Select Save

## 2.12.5 Ensure 'Web Serial API' is set to 'Do not allow any site to request access to serial ports via the Web Serial API' (Automated)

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

## 2.12.6 Ensure 'File system write access' Is Set to 'Do not allow sites to request write access to files and directories' (Automated)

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

## 2.13.1 Ensure no URLs Are Configured in 'Safe Browsing allowed domains' (Automated)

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

## 2.13.2 Ensure 'Safe Browsing for trusted sources' is set to 'Perform Safe Browsing checks on all downloaded files' (Automated)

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

## 2.13.3 Ensure 'Disable bypassing Safe Browsing warnings' is set to 'Do not allow user to bypass Safe Browsing warning' (Automated)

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

## 2.13.4 Ensure 'Download restrictions' is set to 'Block malicious downloads' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select Download restrictions
6. Set Configuration to Block malicious downloads
7. Select Save

## 2.13.5 Ensure 'Suppress lookalike domain warnings on domains' is Not Set (Automated)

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

## 2.13.6 Ensure 'SafeSites URL filter' is set to 'Filter top level sites (but not embedded iframes) for adult content' (Automated)

Level: L2

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select SafeSites URL filter
6. Set Configuration to Filter top level sites (but not embedded
iframes) for adult content
7. Select Save

## 2.13.7 Ensure 'Safe Browsing protection' is set to 'Safe Browsing is active in the standard mode' and 'Allow higher- protection proxied lookups' (Manual)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select Safe Browsing protection
6. Ensure Safe Browsing Protection Level is set to Safe Browsing is
active in the standard mode
7. Ensure Allow Safe Browsing's standard protection mode to send
partial hashes of URLs to Google is set to Allow higher-
protection proxied lookups
8. Select Save

## 2.14.1 Ensure 'Generative AI policy defaults' Is Set to 'Allow GenAI features without improving AI models' (Automated)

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
Note:* For compliance, adherence to security recommendations is also achieved by
setting Configuration to Do not allow GenAI features.

## 2.14.2 Ensure 'Help me write' Is Set to 'Use the value specified in the Generative AI policy defaults setting' (Automated)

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

## 2.14.3 Ensure 'DevTools AI features' Is Set to 'Use the value specified in the Generative AI policy defaults setting' (Automated)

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

## 2.14.4 Ensure 'History search settings' Is Set to 'Use the value specified in the Generative AI policy defaults setting' (Automated)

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

## 2.14.5 Ensure 'Tab compare' Is Set to 'Use the value specified in the Generative AI policy defaults setting' (Automated)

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

## 2.14.6 Ensure 'Local foundational model settings' is set to 'Do not download model' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under Generative AI, select Local foundational model settings
6. Set Configuration to Do not download model
7. Select Save

## 2.14.7 Ensure 'Help me read' Is Set to 'Use the value specified in the Generative AI policy defaults setting' (Automated)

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
setting Configuration to Do not allow tab compare.

## 2.14.8 Ensure 'Built-in AI APIs' is set to 'Do not allow the built-in APIs' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under Generative AI, select Built-in AI APIs
6. Set Configuration to Do not allow the built-in APIs
7. Select Save

## 2.15.1 Ensure 'Component updates' is set to 'Enable updates for all components' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select Component updates
6. Set Configuration to Enable updates for all components
7. Select Save

## 2.15.2 Ensure 'Relaunch notification' sets 'Time Period (hours)' to '168 or less' and 'Initial quiet period (hours)' to less than 'Time Period (hours)' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select Relaunch notification
6. Set Time Period (hours) to a value ≤168
7. Set Initial quiet period (hours) to a value < the value of Time
Period (hours)
8. Select Save

## 2.15.3 Ensure 'Relaunch notification' is set to 'Show notification recommending relaunch' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select Relaunch notification
6. Set Configuration to Show notification recommending relaunch
7. Select Save

## 2.16.1 Ensure 'Variations' is set to 'Enable Chrome variations' (Manual)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select Variations
6. Set Configuration to Enable Chrome variations
7. Select Save

## 2.17.1 Ensure 'Google time service' is set to 'Allow queries to a Google server to retrieve an accurate timestamp' (Automated)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path
to Enabled:
Computer Configuration\Policies\Administrative Templates\Google\Google
Chrome\Allow queries to a Google time service
To configure this setting via the Google Workspace Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select Google time service
6. Set Configuration to Allow queries to a Google server to
retrieve an accurate timestamp
7. Select Save

## 2.17.2 Ensure 'Disk cache size in bytes' in 'Disk cache size' is set to `250609664' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select Disk cache size
6. Set Disk cache size in bytes to 250609664
7. Select Save

## 2.17.3 Ensure 'Chrome Sync (ChromeOS)' is set to 'Allow Chrome Sync' and Exclude 'Passwords' (Automated)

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

## 2.17.4 Ensure 'Metrics reporting' is set to 'Do not send anonymous reports of usage and crash-related data to Google' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select Metrics reporting
6. Set Configuration to Do not send anonymous reports of usage
and crash-related data to Google
7. Select Save

## 2.17.5 Ensure 'Chrome Sync and Roaming Profiles (Chrome Browser - Cloud Managed)' is set to 'Disallow Sync' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select Chrome Sync and Roaming
Profiles (Chrome Browser - Cloud Managed)
6. Set Configuration to Disallow Sync
7. Select Save

## 2.17.6 Ensure 'Allow reporting of domain reliability related data' Is 'Never send domain reliability data to Google' (Automated)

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

## 2.17.7 Ensure 'Prohibited Native Messaging hosts' in 'Native Messaging blocked hosts' is set to '*' (Automated)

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

## 2.17.8 Ensure 'Background mode' is set to 'Disable background mode' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Settings
5. Under User & browser settings, select Background mode
6. Set Configuration to Disable background mode
7. Select Save

## 3.1.1 Ensure 'External extensions' is set to 'Block external extensions from being installed' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Apps & extensions
5. Under User & browser settings, select Additional Settings
6. Set External extensions to Block external extensions from
being installed
7. Select Save

## 3.1.2 Ensure 'Allowed types of apps and extensions' is set to 'Extension', 'Hosted App', 'Chrome Packaged App', and 'Theme' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Apps & extensions
5. Under User & browser settings, select Additional Settings
6. Set Allowed types of apps and extensions to Extension, Hosted
App, Chrome Packaged App, and Theme
7. Select Save

## 3.1.3 Ensure 'App and extension install sources' Is Not Set (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Apps & extensions
5. Under User & browser settings, select Additional Settings
6. Remove all URLs from App and extension install sources
7. Select Save

## 3.1.4 Ensure 'Chrome Web Store unpublished extensions' Is Set to 'Disable unpublished extensions' (Automated)

Level: L1

To configure this setting via the Google Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Devices
3. Select Chrome
4. Select Apps & extensions
5. Under User & browser settings, select Additional Settings
6. Set Chrome Web Store unpublished extensions to Disable
unpublished extensions
7. Select Save
