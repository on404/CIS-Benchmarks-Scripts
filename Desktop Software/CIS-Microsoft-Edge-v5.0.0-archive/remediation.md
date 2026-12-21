# Remediation steps - CIS Microsoft Edge Benchmark v5.0.0 (archived)

The scripts in this folder set registry values. This file has the steps for every recommendation, including password policy, user rights, audit policy and the other settings the scripts leave out.

## 1.2.1 Ensure 'Enable Google Cast' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:
Computer Configuration\Policies\Administrative Templates\Microsoft Edge\Cast\Enable
Google Cast
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from: Download Microsoft Edge
for Business - Microsoft.

## 1.3.1 Ensure 'Allow users to manage installed CA certificates' is set to 'Enabled: Disallow users from managing certificates' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: Disallow users from managing certificates:
Computer Configuration\Administrative Templates\Microsoft Edge\Certificate management
settings\Allow users to manage installed CA certificates
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from: Download Microsoft Edge
for Business - Microsoft.

## 1.4.1 Ensure 'Allow read access via the File System API on these sites' is set to 'Disabled' (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to
Disabled:
Computer Configuration\Policies\Administrative Templates\Microsoft Edge\Content
settings\Allow read access via the File System API on these sites
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from: Download Microsoft Edge
for Business - Microsoft.

## 1.4.2 Ensure 'Choose whether users can receive customized background images and text, suggestions, notifications, and tips for Microsoft services' is set to 'Disabled' (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to
Disabled:
Computer Configuration\Administrative Templates\Microsoft Edge\Content
settings\Choose whether users can receive customized background images and text,
suggestions, notifications, and tips for Microsoft services
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from: Download Microsoft Edge
for Business - Microsoft.

## 1.4.3 Ensure 'Control use of insecure content exceptions' is set to 'Enabled: Do not allow any site to load mixed content' (Automated)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path
to Enabled: Do not allow any site to load mixed content:
Computer Configuration\Polices\Administrative Templates\Microsoft Edge\Content
Settings\Control use of insecure content exceptions
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from: Download Microsoft Edge
for Business - Microsoft.

## 1.4.4 Ensure 'Control use of JavaScript JIT' is set to 'Enabled: Do not allow any site to run JavaScript JIT' (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to
Enabled: Do not allow any site to run JavaScript JIT:
Computer Configuration\Policies\Administrative Templates\Microsoft Edge\Content
Settings\Control use of JavaScript JIT
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from: Download Microsoft Edge
for Business - Microsoft.

## 1.4.5 Ensure 'Control use of the File System API for reading' is set to 'Enabled: Don't allow any site to request read access to files and directories via the File System API' (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to
Enabled: Don't allow any site to request read access to files
and directories via the File System API:
Computer Configuration\Policies\Administrative Templates\Microsoft Edge\Content
settings\Control use of the File System API for reading
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from: Download Microsoft Edge
for Business - Microsoft.

## 1.4.6 Ensure 'Control use of the File System API for writing' is set to 'Enabled: Don't allow any site to request write access to files and directories' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: Don't allow any site to request write access to files
and directories:
Computer Configuration\Policies\Administrative Templates\Microsoft Edge\Content
settings\Control use of the File System API for writing
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from: Download Microsoft Edge
for Business - Microsoft.

## 1.4.7 Ensure 'Control use of the Web Bluetooth API' is set to 'Enabled: Do not allow any site to request access to Bluetooth devices via the Web Bluetooth API' (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to
Enabled: Do not allow any site to request access to Bluetooth
devices via the Web Bluetooth API:
Computer Configuration\Policies\Administrative Templates\Microsoft Edge\Content
settings\Control use of the Web Bluetooth API
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from: Download Microsoft Edge
for Business - Microsoft.

## 1.4.8 Ensure 'Control use of the WebHID API' is set to 'Enabled: Do not allow any site to request access to HID devices via the WebHID API' (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to
Enabled: Do not allow any site to request access to HID devices
via the WebHID API:
Computer Configuration\Policies\Administrative Templates\Microsoft Edge\Content
settings\Control use of the WebHID API
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from: Download Microsoft Edge
for Business - Microsoft.

## 1.4.9 Ensure 'Default automatic downloads setting' is set to 'Enabled: Prevent all websites from performing multiple downloads, even after a user gesture' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: Prevent all websites from performing multiple
downloads, even after a user gesture:
Computer Configuration\Policies\Administrative Templates\Microsoft Edge\Content
settings\Default automatic downloads setting
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from: Download Microsoft Edge
for Business - Microsoft.

## 1.4.10 Ensure 'Default geolocation setting' is set to 'Enabled: Don't allow any site to track users' physical location' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: Don't allow any site to track users' physical location:
Computer Configuration\Policies\Administrative Templates\Microsoft Edge\Content
settings\Default geolocation setting
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from: Download Microsoft Edge
for Business - Microsoft.

## 1.4.11 Ensure 'Default idle detection setting' is set to 'Enabled: Do not allow any site to detect the user's idle state' or 'Enabled: Ask every time a site wants to detect the user's idle state' (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to Do
not allow any site to detect the user's idle state or Ask every
time a site wants to detect the user's idle state:
Computer Configuration\Policies\Administrative Templates\Microsoft Edge\Content
settings\Default idle detection setting
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from: Download Microsoft Edge
for Business - Microsoft.

## 1.7.1 Ensure 'Enable insecure download warnings' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:
Computer Configuration\Policies\Administrative Templates\Microsoft
Edge\Downloads\Enable insecure download warnings
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from: Download Microsoft Edge
for Business - Microsoft.

## 1.8.1 Ensure 'Configure Edge Website Typo Protection' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:
Computer Configuration\Policies\Administrative Templates\Microsoft Edge\Edge Website
Typo Protection settings\Configure Edge Website Typo Protection
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from: Download Microsoft Edge
for Business - Microsoft.

## 1.10.1 Ensure 'Configure users ability to override feature flags' is set to 'Enabled: Prevent users from overriding feature flags' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: Prevent users from overriding feature flags:
Computer Configuration\Policies\Administrative Templates\Microsoft
Edge\Experimentation\Configure users ability to override feature flags
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from: Download Microsoft Edge
for Business - Microsoft.

## 1.11.1 Ensure 'Blocks external extensions from being installed' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path
to Enabled:
Computer Configuration\Polices\Administrative Templates\Microsoft
Edge\Extensions\Blocks external extensions from being installed

## 1.11.2 Ensure 'Configure extension management settings' is set to 'Enabled: { "*": {"installation_mode": "blocked" }}' (Automated)

Level: L2

To establish the recommended configuration via Group Policy, set the following UI path
to Enabled: { "*": {"installation_mode": "blocked" }}:
Computer Configuration\Polices\Administrative Templates\Microsoft
Edge\Extensions\Configure extension management settings
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from: Download Microsoft Edge
for Business - Microsoft.

## 1.14.1 Ensure 'Allow Basic authentication for HTTP' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:
Computer Configuration\Policies\Administrative Templates\Microsoft Edge\HTTP
authentication\Allow Basic authentication for HTTP
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from: Download Microsoft Edge
for Business - Microsoft.

## 1.14.2 Ensure 'Allow cross-origin HTTP Authentication prompts' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:
Computer Configuration\Policies\Administrative Templates\Microsoft Edge\HTTP
authentication\Allow cross-origin HTTP Authentication prompts
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from: Download Microsoft Edge
for Business - Microsoft.

## 1.14.3 Ensure 'Supported authentication schemes' is set to 'Enabled: negotiate' (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to
Enabled: negotiate:
Computer Configuration\Policies\Administrative Templates\Microsoft Edge\HTTP
authentication\Supported authentication schemes
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from: Download Microsoft Edge
for Business - Microsoft.

## 1.15.1 Ensure 'Enable sign-in to Microsoft Edge using non- Microsoft accounts' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:
Computer Configuration\Policies\Administrative Templates\Microsoft Edge\Identity and
sign-in\Enable sign-in to Microsoft Edge using non-Microsoft accounts
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from: Download Microsoft Edge
for Business - Microsoft.

## 1.15.2 Ensure 'Guided Switch Enabled' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:
Computer Configuration\Policies\Administrative Templates\Microsoft Edge\Identity and
sign-in\Guided Switch Enabled
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from: Download Microsoft Edge
for Business - Microsoft.

## 1.22.1 Ensure 'Enable saving passkeys to the password manager' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:
Computer Configuration\Policies\Administrative Templates\Microsoft Edge\Password
manager and protection\Enable saving passkeys to the password manager
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from: Download Microsoft Edge
for Business - Microsoft.

## 1.22.2 Ensure 'Enable saving passwords to the password manager' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:
Computer Configuration\Policies\Administrative Templates\Microsoft Edge\Password
manager and protection\Enable saving passwords to the password manager
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from: Download Microsoft Edge
for Business - Microsoft.

## 1.24.1 Ensure 'Enable startup boost' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:
Computer Configuration\Policies\Administrative Templates\Microsoft
Edge\Performance\Enable startup boost
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from: Download Microsoft Edge
for Business - Microsoft.

## 1.32.1 Ensure 'Configure Microsoft Edge Scareware blocker protection' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:
Computer Configuration\Policies\Administrative Templates\Microsoft Edge\Scareware
Blocker settings\Configure Microsoft Edge Scareware blocker protection
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from: Download Microsoft Edge
for Business - Microsoft.

## 1.32.2 Ensure 'Configure Microsoft Edge scareware blocker to block sites detected as potential tech scams' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:
Computer Configuration\Policies\Administrative Templates\Microsoft Edge\Scareware
Blocker settings\Configure Microsoft Edge scareware blocker to block sites detected
as potential tech scams
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from: Download Microsoft Edge
for Business - Microsoft.

## 1.34.1 Ensure 'Configure Microsoft Defender SmartScreen' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:
Computer Configuration\Policies\Administrative Templates\Microsoft Edge\SmartScreen
settings\Configure Microsoft Defender SmartScreen
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from: Download Microsoft Edge
for Business - Microsoft.

## 1.34.2 Ensure 'Configure Microsoft Defender SmartScreen to block potentially unwanted apps' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:
Computer Configuration\Policies\Administrative Templates\Microsoft Edge\SmartScreen
settings\Configure Microsoft Defender SmartScreen to block potentially unwanted apps
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from: Download Microsoft Edge
for Business - Microsoft.

## 1.34.3 Ensure 'Enable Microsoft Defender SmartScreen DNS requests' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:
Computer Configuration\Policies\Administrative Templates\Microsoft Edge\SmartScreen
settings\Enable Microsoft Defender SmartScreen DNS requests
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from: Download Microsoft Edge
for Business - Microsoft.

## 1.34.4 Ensure 'Force Microsoft Defender SmartScreen checks on downloads from trusted sources' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:
Computer Configuration\Policies\Administrative Templates\Microsoft Edge\SmartScreen
settings\Force Microsoft Defender SmartScreen checks on downloads from trusted
sources
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from: Download Microsoft Edge
for Business - Microsoft.

## 1.34.5 Ensure 'Prevent bypassing Microsoft Defender SmartScreen prompts for sites' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:
Computer Configuration\Policies\Administrative Templates\Microsoft Edge\SmartScreen
settings\Prevent bypassing Microsoft Defender SmartScreen prompts for sites
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from: Download Microsoft Edge
for Business - Microsoft.

## 1.34.6 Ensure 'Prevent bypassing of Microsoft Defender SmartScreen warnings about downloads' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:
Computer Configuration\Policies\Administrative Templates\Microsoft Edge\SmartScreen
settings\Prevent bypassing of Microsoft Defender SmartScreen warnings about downloads
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from: Download Microsoft Edge
for Business - Microsoft.

## 1.35.1 Ensure 'Disable Bing chat entry-points on Microsoft Edge Enterprise new tab page' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:
Computer Configuration\Policies\Administrative Templates\Microsoft Edge\Disable Bing
chat entry-points on Microsoft Edge Enterprise new tab page
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from Microsoft from Download
Edge for Business.

## 1.37 Ensure 'Ads setting for sites with intrusive ads' is set to 'Enabled: Block ads on sites with intrusive ads. (Default Value)' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: Block ads on sites with intrusive ads. (Default Value):
Computer Configuration\Policies\Administrative Templates\Microsoft Edge\Ads setting
for sites with intrusive ads
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from: Download Microsoft Edge
for Business - Microsoft.

## 1.38 Ensure 'Allow download restrictions' is set to 'Enabled: Block malicious downloads' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: Block malicious downloads:
Computer Configuration\Policies\Administrative Templates\Microsoft Edge\Allow
download restrictions
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from: Download Microsoft Edge
for Business - Microsoft.

## 1.39 Ensure 'Allow features to download assets from the Asset Delivery Service' is set to 'Disabled' (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to
Disabled:
Computer Configuration\Policies\Administrative Templates\Microsoft Edge\Allow
features to download assets from the Asset Delivery Service
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from: Download Microsoft Edge
for Business - Microsoft.

## 1.40 Ensure 'Allow file selection dialogs' is set to 'Disabled' (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to
Disabled:
Computer Configuration\Policies\Administrative Templates\Microsoft Edge\Allow file
selection dialogs
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from: Download Microsoft Edge
for Business - Microsoft.

## 1.41 Ensure 'Allow Google Cast to connect to Cast devices on all IP addresses' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:
Computer Configuration\Policies\Administrative Templates\Microsoft Edge\Allow Google
Cast to connect to Cast devices on all IP addresses
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from: Download Microsoft Edge
for Business - Microsoft.

## 1.42 Ensure 'Allow import of data from other browsers on each Microsoft Edge launch' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:
Computer Configuration\Policies\Administrative Templates\Microsoft Edge\Allow import
of data from other browsers on each Microsoft Edge launch
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from Microsoft from Download
Edge for Business.

## 1.43 Ensure 'Allow importing of autofill form data' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:
Computer Configuration\Policies\Administrative Templates\Microsoft Edge\Allow
importing of autofill form data
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from: Download Microsoft Edge
for Business - Microsoft.

## 1.44 Ensure 'Allow importing of browser settings' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:
Computer Configuration\Policies\Administrative Templates\Microsoft Edge\Allow
importing of browser settings
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from: Download Microsoft Edge
for Business - Microsoft.

## 1.45 Ensure 'Allow importing of home page settings' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:
Computer Configuration\Policies\Administrative Templates\Microsoft Edge\Allow
importing of home page settings
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from: Download Microsoft Edge
for Business - Microsoft.

## 1.46 Ensure 'Allow importing of payment info' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:
Computer Configuration\Policies\Administrative Templates\Microsoft Edge\Allow
importing of payment info
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from: Download Microsoft Edge
for Business - Microsoft.

## 1.47 Ensure 'Allow importing of saved passwords' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:
Computer Configuration\Policies\Administrative Templates\Microsoft Edge\Allow
importing of saved passwords
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from: Download Microsoft Edge
for Business - Microsoft.

## 1.48 Ensure 'Allow importing of search engine settings' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:
Computer Configuration\Policies\Administrative Templates\Microsoft Edge\Allow
importing of search engine settings
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from: Download Microsoft Edge
for Business - Microsoft.

## 1.49 Ensure 'Allow managed extensions to use the Enterprise Hardware Platform API' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled
Computer Configuration\Policies\Administrative Templates\Microsoft Edge\Allow managed
extensions to use the Enterprise Hardware Platform API
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from: Download Microsoft Edge
for Business - Microsoft.

## 1.50 Ensure 'Allow or block audio capture' is set to 'Disabled' (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to
Disabled
Computer Configuration\Policies\Administrative Templates\Microsoft Edge\Allow or
block audio capture
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from: Download Microsoft Edge
for Business - Microsoft.

## 1.51 Ensure 'Allow or block video capture' is set to 'Disabled' (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to
Disabled:
Computer Configuration\Policies\Administrative Templates\Microsoft Edge\Allow or
block video capture
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from: Download Microsoft Edge
for Business - Microsoft.

## 1.52 Ensure 'Allow or deny screen capture' is set to 'Disabled' (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to
Disabled:
Computer Configuration\Policies\Administrative Templates\Microsoft Edge\Allow or deny
screen capture
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from: Download Microsoft Edge
for Business - Microsoft.

## 1.53 Ensure 'Allow personalization of ads, Microsoft Edge, search, news and other Microsoft services by sending browsing history, favorites and collections, usage and other browsing data to Microsoft' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:
Computer Configuration\Policies\Administrative Templates\Microsoft Edge\Allow
personalization of ads, Microsoft Edge, search, news and other Microsoft services by
sending browsing history, favorites and collections, usage and other browsing data to
Microsoft
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from: Download Microsoft Edge
for Business - Microsoft.

## 1.54 Ensure 'Allow queries to a Browser Network Time service' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:
Computer Configuration\Policies\Administrative Templates\Microsoft Edge\Allow queries
to a Browser Network Time service
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from: Download Microsoft Edge
for Business - Microsoft.

## 1.55 Ensure 'Allow remote debugging' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:
Computer Configuration\Policies\Administrative Templates\Microsoft Edge\Allow remote
debugging
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from: Download Microsoft Edge
for Business - Microsoft.

## 1.56 Ensure 'Allow socket pool size randomization for proxies' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:
Computer Configuration\Policies\Administrative Templates\Microsoft Edge\Allow socket
pool size randomization for proxies
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from: Download Microsoft Edge
for Business - Microsoft.

## 1.57 Ensure 'Allow the audio sandbox to run' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:
Computer Configuration\Policies\Administrative Templates\Microsoft Edge\Allow the
audio sandbox to run
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from: Download Microsoft Edge
for Business - Microsoft.

## 1.58 Ensure 'Allow unconfigured sites to be reloaded in Internet Explorer mode' is set to 'Disabled' (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to
Disabled:
Computer Configuration\Policies\Administrative Templates\Microsoft Edge\Allow
unconfigured sites to be reloaded in Internet Explorer mode
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from: Download Microsoft Edge
for Business - Microsoft.

## 1.59 Ensure 'Allow user feedback' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:
Computer Configuration\Policies\Administrative Templates\Microsoft Edge\Allow user
feedback
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from: Download Microsoft Edge
for Business - Microsoft.

## 1.60 Ensure 'Allow users to open files using the ClickOnce protocol' is set to 'Disabled' (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to
Disabled:
Computer Configuration\Policies\Administrative Templates\Microsoft Edge\Allow users
to open files using the ClickOnce protocol
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from: Download Microsoft Edge
for Business - Microsoft.

## 1.61 Ensure 'Allow users to open files using the DirectInvoke protocol' is set to 'Disabled' (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to
Disabled:
Computer Configuration\Policies\Administrative Templates\Microsoft Edge\Allow users
to open files using the DirectInvoke protocol
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from: Download Microsoft Edge
for Business - Microsoft.

## 1.62 Ensure 'Allow users to proceed from the HTTPS warning page' is set to 'Disabled' (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to
Disabled:
Computer Configuration\Policies\Administrative Templates\Microsoft Edge\Allow users
to proceed from the HTTPS warning page
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from: Download Microsoft Edge
for Business - Microsoft.

## 1.63 Ensure 'Allow Web Authentication requests on sites with broken TLS certificates' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:
Computer Configuration\Administrative Templates\Microsoft Edge\Allow Web
Authentication requests on sites with broken TLS certificates
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from: Download Microsoft Edge
for Business - Microsoft.

## 1.64 Ensure 'Allow websites to query for available payment methods' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:
Computer Configuration\Policies\Administrative Templates\Microsoft Edge\Allow
websites to query for available payment methods
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from: Download Microsoft Edge
for Business - Microsoft.

## 1.65 Ensure 'AutoLaunch Protocols Component Enabled' is set to 'Disabled' (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to
Disabled:
Computer Configuration\Policies\Administrative Templates\Microsoft Edge\AutoLaunch
Protocols Component Enabled
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from: Download Microsoft Edge
for Business - Microsoft.

## 1.66 Ensure 'Automatically import another browser's data and settings at first run' is set to 'Enabled: Disables automatic import, and the import section of the first-run experience is skipped' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: Disables automatic import, and the import section of
the first-run experience is skipped:
Computer Configuration\Policies\Administrative Templates\Microsoft Edge\Automatically
import another browser's data and settings at first run
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from: Download Microsoft Edge
for Business - Microsoft.

## 1.67 Ensure 'Automatically open downloaded MHT or MHTML files from the web in Internet Explorer mode' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:
Computer Configuration\Policies\Administrative Templates\Microsoft Edge\Automatically
open downloaded MHT or MHTML files from the web in Internet Explorer mode
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from Microsoft from Download
Edge for Business.

## 1.68 Ensure 'Block third party cookies' is set to 'Enabled' (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to
Enabled:
Computer Configuration\Policies\Administrative Templates\Microsoft Edge\Block third
party cookies
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from: Download Microsoft Edge
for Business - Microsoft.

## 1.69 Ensure 'Block tracking of users' web-browsing activity' is set to 'Enabled: Balanced (Blocks harmful trackers and trackers from sites user has not visited; content and ads will be less personalized)' or higher (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: Balanced (Blocks harmful trackers and trackers from
sites user has not visited; content and ads will be less
personalized):
Computer Configuration\Policies\Administrative Templates\Microsoft Edge\Block
tracking of users' web-browsing activity
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from: Download Microsoft Edge
for Business - Microsoft.

## 1.70 Ensure 'Browser sign-in settings' is set to 'Enabled: Disable browser sign-in' (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to
Enabled: Disable browser sign-in:
Computer Configuration\Policies\Administrative Templates\Microsoft Edge\Browser sign-
in settings
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from: Download Microsoft Edge
for Business - Microsoft.

## 1.71 Ensure 'Clear browsing data when Microsoft Edge closes' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:
Computer Configuration\Policies\Administrative Templates\Microsoft Edge\Clear
browsing data when Microsoft Edge closes
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from: Download Microsoft Edge
for Business - Microsoft.

## 1.72 Ensure 'Clear cached images and files when Microsoft Edge closes' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:
Computer Configuration\Policies\Administrative Templates\Microsoft Edge\Clear cached
images and files when Microsoft Edge closes
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from: Download Microsoft Edge
for Business - Microsoft.

## 1.73 Ensure 'Clear history for IE and IE mode every time you exit' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:
Computer Configuration\Policies\Administrative Templates\Microsoft Edge\Clear history
for IE and IE mode every time you exit
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from: Download Microsoft Edge
for Business - Microsoft.

## 1.74 Ensure 'Configure browser process code integrity guard setting' is set to 'Enabled: Enable code integrity guard enforcement in the browser process.' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: Enable code integrity guard enforcement in the browser
process.:
Computer Configuration\Policies\Administrative Templates\Microsoft Edge\Configure
browser process code integrity guard setting
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from: Download Microsoft Edge
for Business - Microsoft.

## 1.75 Ensure 'Configure InPrivate mode availability' is set to 'Enabled: InPrivate mode disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: InPrivate mode disabled:
Computer Configuration\Policies\Administrative Templates\Microsoft Edge\Configure
InPrivate mode availability
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from: Download Microsoft Edge
for Business - Microsoft.

## 1.76 Ensure 'Configure Online Text To Speech' is set to 'Disabled' (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to
Disabled:
Computer Configuration\Policies\Administrative Templates\Microsoft Edge\Configure
Online Text To Speech
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from: Download Microsoft Edge
for Business - Microsoft.

## 1.77 Ensure 'Configure Speech Recognition' is set to 'Disabled' (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to
Disabled:
Computer Configuration\Policies\Administrative Templates\Microsoft Edge\Configure
Speech Recognition
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from: Download Microsoft Edge
for Business - Microsoft.

## 1.78 Ensure 'Configure the list of names that will bypass the HSTS policy check' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled.
Computer Configuration\Policies\Administrative Templates\Microsoft Edge\Configure the
list of names that will bypass the HSTS policy check
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from: Download Microsoft Edge
for Business - Microsoft.

## 1.79 Ensure 'Configure the list of types that are excluded from synchronization' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled with the following CASE SENSITIVE datatype passwords:
Computer Configuration\Policies\Administrative Templates\Microsoft Edge\Configure the
list of types that are excluded from synchronization
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from: Download Microsoft Edge
for Business - Microsoft.

## 1.80 Ensure 'Configure the Share experience' is set to 'Enabled: Don't allow using the Share experience' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: Don't allow using the Share experience:
Computer Configuration\Policies\Administrative Templates\Microsoft Edge\Configure the
Share experience
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from: Download Microsoft Edge
for Business - Microsoft.

## 1.81 Ensure 'Continue running background apps after Microsoft Edge closes' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:
Computer Configuration\Policies\Administrative Templates\Microsoft Edge\Continue
running background apps after Microsoft Edge closes
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from: Download Microsoft Edge
for Business - Microsoft.

## 1.82 Ensure 'Control communication with the Experimentation and Configuration Service' is set to 'Enabled: Disable communication with the Experimentation and Configuration Service' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: Disable communication with the Experimentation and
Configuration Service:
Computer Configuration\Policies\Administrative Templates\Microsoft Edge\Control
communication with the Experimentation and Configuration Service
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from: Download Microsoft Edge
for Business - Microsoft.

## 1.83 Ensure 'Control use of the Headless Mode' is set to 'Disabled' (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to
Disabled:
Computer Configuration\Policies\Administrative Templates\Microsoft Edge\Control use
of the Headless Mode
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from: Download Microsoft Edge
for Business - Microsoft.

## 1.84 Ensure 'Control use of the Serial API' is set to 'Enable: Do not allow any site to request access to serial ports via the Serial API' (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to
Enable: Do not allow any site to request access to serial ports
via the Serial API:
Computer Configuration\Policies\Administrative Templates\Microsoft Edge\Control use
of the Serial API
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from: Download Microsoft Edge
for Business - Microsoft.

## 1.85 Ensure 'Control where security restrictions on insecure origins apply' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path
to Disabled:
Computer Configuration\Policies\Administrative Templates\Microsoft Edge\Control where
security restrictions on insecure origins apply
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from: Download Microsoft Edge
for Business - Microsoft.

## 1.86 Ensure 'Controls the availability of browsing with Copilot in Microsoft Edge' is set to 'Disabled' (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to
Disabled:
Computer Configuration\Policies\Administrative Templates\Microsoft Edge\Controls the
availability of browsing with Copilot in Microsoft Edge
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from: Download Microsoft Edge
for Business - Microsoft.

## 1.87 Ensure 'Default sensors setting' is set to 'Enabled: Do not allow any site to access sensors' (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to
Enabled: Do not allow any site to access sensors:
Computer Configuration\Policies\Administrative Templates\Microsoft Edge\Default
sensors setting
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from: Download Microsoft Edge
for Business - Microsoft.

## 1.88 Ensure 'Delete old browser data on migration' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:
Computer Configuration\Policies\Administrative Templates\Microsoft Edge\Delete old
browser data on migration
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from: Download Microsoft Edge
for Business - Microsoft.

## 1.89 Ensure 'Disable saving browser history' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:
Computer Configuration\Policies\Administrative Templates\Microsoft Edge\Disable
saving browser history
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from: Download Microsoft Edge
for Business - Microsoft.

## 1.90 Ensure 'Disable synchronization of data using Microsoft sync services' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:
Computer Configuration\Policies\Administrative Templates\Microsoft Edge\Disable
synchronization of data using Microsoft sync services
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from: Download Microsoft Edge
for Business - Microsoft.

## 1.91 Ensure 'DNS interception checks enabled' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:
Computer Configuration\Policies\Administrative Templates\Microsoft Edge\DNS
interception checks enabled
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from: Download Microsoft Edge
for Business - Microsoft.

## 1.92 Ensure 'Dynamic Code Settings' is set to 'Enabled: Prevent the browser process from creating dynamic code' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: Prevent the browser process from creating dynamic code:
Computer Configuration\Administrative Templates\Microsoft Edge\Dynamic Code Settings
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from: Download Microsoft Edge
for Business - Microsoft.

## 1.93 Ensure 'Edge 3P SERP Telemetry Enabled' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:
Computer Configuration\Policies\Administrative Templates\Microsoft Edge\Edge 3P SERP
Telemetry Enabled
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from Microsoft from Download
Edge for Business.

## 1.94 Ensure 'Enable Application Bound Encryption' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:
Computer Configuration\Administrative Templates\Microsoft Edge\Enable Application
Bound Encryption
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from: Download Microsoft Edge
for Business - Microsoft.

## 1.95 Ensure 'Enable AutoFill for addresses' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:
Computer Configuration\Policies\Administrative Templates\Microsoft Edge\Enable
AutoFill for addresses
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from: Download Microsoft Edge
for Business - Microsoft.

## 1.96 Ensure 'Enable AutoFill for payment instruments' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:
Computer Configuration\Policies\Administrative Templates\Microsoft Edge\Enable
AutoFill for payment instruments
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from: Download Microsoft Edge
for Business - Microsoft.
Note #2: In older Microsoft Windows Administrative Templates, this setting was initially
named AutoFill for credit cards, but it was renamed to Enable AutoFill for payment
instructions.

## 1.97 Ensure 'Enable browser legacy extension point blocking' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:
Computer Configuration\Policies\Administrative Templates\Microsoft Edge\Enable
browser legacy extension point blocking
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from: Download Microsoft Edge
for Business - Microsoft.

## 1.98 Ensure 'Enable clipboard suggestions in the address bar' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:
Computer Configuration\Policies\Administrative Templates\Microsoft Edge\Enable
clipboard suggestions in the address bar
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from: Download Microsoft Edge
for Business - Microsoft.

## 1.99 Ensure 'Enable component updates in Microsoft Edge' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:
Computer Configuration\Policies\Administrative Templates\Microsoft Edge\Enable
component updates in Microsoft Edge
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from Microsoft here.

## 1.100 Ensure 'Enable Copilot address bar suggestions' is set to 'Disabled' (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to
Disabled:
Computer Configuration\Policies\Administrative Templates\Microsoft Edge\Enable
Copilot address bar suggestions
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from: Download Microsoft Edge
for Business - Microsoft.

## 1.101 Ensure 'Enable deleting browser and download history' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:
Computer Configuration\Policies\Administrative Templates\Microsoft Edge\Enable
deleting browser and download history
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from: Download Microsoft Edge
for Business - Microsoft.

## 1.102 Ensure 'Enable Drop feature in Microsoft Edge' is set to 'Disabled' (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to
Disabled:
Computer Configuration\Policies\Administrative Templates\Microsoft Edge\Enable Drop
feature in Microsoft Edge
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from Microsoft from Download
Edge for Business.

## 1.103 Ensure 'Enable globally scoped HTTP auth cache' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:
Computer Configuration\Policies\Administrative Templates\Microsoft Edge\Enable
globally scoped HTTP auth cache
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from: Download Microsoft Edge
for Business - Microsoft.

## 1.104 Ensure 'Enable guest mode' is set to 'Disabled' (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to
Disabled:
Computer Configuration\Policies\Administrative Templates\Microsoft Edge\Enable guest
mode
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from: Download Microsoft Edge
for Business - Microsoft.

## 1.105 Ensure 'Enable network prediction' is set to 'Enabled: Don't predict network actions on any network connection' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: Don't predict network actions on any network connection:
Computer Configuration\Policies\Administrative Templates\Microsoft Edge\Enable
network prediction
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from: Download Microsoft Edge
for Business - Microsoft.

## 1.106 Ensure 'Enable Process Isolation' is set to 'Enabled' (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to
Enabled:
Computer Configuration\Policies\Administrative Templates\Microsoft Edge\Enable
Process Isolation
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from: Download Microsoft Edge
for Business - Microsoft.

## 1.107 Ensure 'Enable profile creation from the Identity flyout menu or the Settings page' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:
Computer Configuration\Policies\Administrative Templates\Microsoft Edge\Enable
profile creation from the Identity flyout menu or the Settings page
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from: Download Microsoft Edge
for Business - Microsoft.

## 1.108 Ensure 'Enable QR Code Generator' is set to 'Disabled' (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to
Disabled:
Computer Configuration\Policies\Administrative Templates\Microsoft Edge\Enable QR
Code Generator
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from Microsoft from Download
Edge for Business.

## 1.109 Ensure 'Enable resolution of navigation errors using a web service' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:
Computer Configuration\Policies\Administrative Templates\Microsoft Edge\Enable
resolution of navigation errors using a web service
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from: Download Microsoft Edge
for Business - Microsoft.

## 1.110 Ensure 'Enable search suggestions' is set to 'Disabled' (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to
Disabled:
Computer Configuration\Policies\Administrative Templates\Microsoft Edge\Enable search
suggestions
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from: Download Microsoft Edge
for Business - Microsoft.

## 1.111 Ensure 'Enable security warnings for command-line flags' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:
Computer Configuration\Policies\Administrative Templates\Microsoft Edge\Enable
security warnings for command-line flags
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from: Download Microsoft Edge
for Business - Microsoft.

## 1.112 Ensure 'Enable service-based extraction for Reading Mode in Microsoft Edge' is set to 'Disabled' (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to
Disabled:
Computer Configuration\Policies\Administrative Templates\Microsoft Edge\Enable
service-based extraction for Reading Mode in Microsoft Edge
**Note:** This Group Policy path may not exist by default. It is provided by the
Group Policy template `MSEdge.admx/adml` that can be downloaded from: Download
Microsoft Edge for Business - Microsoft.

## 1.113 Ensure 'Enable site isolation for every site' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:
Computer Configuration\Policies\Administrative Templates\Microsoft Edge\Enable site
isolation for every site
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from: Download Microsoft Edge
for Business - Microsoft.

## 1.114 Ensure 'Enable strict MIME type checking for worker scripts' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:
Computer Configuration\Policies\Administrative Templates\Microsoft Edge\Enable strict
MIME type checking for worker scripts
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from: Download Microsoft Edge
for Business - Microsoft.

## 1.115 Ensure 'Enable tab organization suggestions' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:
Computer Configuration\Policies\Administrative Templates\Microsoft Edge\Enable tab
organization suggestions
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from Microsoft from Download
Edge for Business.

## 1.116 Ensure 'Enable the Copilot new tab page' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:
Computer Configuration\Policies\Administrative Templates\Microsoft Edge\Enable the
Copilot new tab page
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from: Download Microsoft Edge
for Business - Microsoft.

## 1.117 Ensure 'Enable the Search bar' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:
Computer Configuration\Policies\Administrative Templates\Microsoft Edge\Enable the
Search bar
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from Microsoft from Download
Edge for Business.

## 1.118 Ensure 'Enable Translate' is set to 'Disabled' (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to
Disabled:
Computer Configuration\Policies\Administrative Templates\Microsoft Edge\Enable
Translate
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from: Download Microsoft Edge
for Business - Microsoft.

## 1.119 Ensure 'Enable upload files from mobile in Microsoft Edge desktop' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:
Computer Configuration\Policies\Administrative Templates\Microsoft Edge\Enable upload
files from mobile in Microsoft Edge desktop
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from Microsoft from Download
Edge for Business.

## 1.120 Ensure 'Enable use of ephemeral profiles' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:
Computer Configuration\Policies\Administrative Templates\Microsoft Edge\Enable use of
ephemeral profiles
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from: Download Microsoft Edge
for Business - Microsoft.

## 1.121 Ensure 'Enable User Web App Install From Browser' is set to 'Disabled' (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to
Disabled:
Computer Configuration\Policies\Administrative Templates\Microsoft Edge\Enable User
Web App Install From Browser
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from: Download Microsoft Edge
for Business - Microsoft.

## 1.122 Ensure 'Enable warnings for insecure forms' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:
Computer Configuration\Policies\Administrative Templates\Microsoft Edge\Enable
warnings for insecure forms
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from: Download Microsoft Edge
for Business - Microsoft.

## 1.123 Ensure 'Enables DALL-E themes generation' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:
Computer Configuration\Policies\Administrative Templates\Microsoft Edge\Enables DALL-
E themes generation
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from: Download Microsoft Edge
for Business - Microsoft.

## 1.124 Ensure 'Enforce Bing SafeSearch' is set to 'Enabled: Configure moderate search restrictions in Bing' (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to
Enabled: Configure moderate search restrictions in Bing:
Computer Configuration\Policies\Administrative Templates\Microsoft Edge\Enforce Bing
SafeSearch
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from: Download Microsoft Edge
for Business - Microsoft.

## 1.125 Ensure 'Enforce Google SafeSearch' is set to 'Enabled' (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to
Enabled:
Computer Configuration\Policies\Administrative Templates\Microsoft Edge\Enforce
Google SafeSearch
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from: Download Microsoft Edge
for Business - Microsoft.

## 1.126 Ensure 'Enhance the security state in Microsoft Edge' is set to 'Enabled: Balanced mode' or higher (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: Balanced mode or Enabled: Strict mode:
Computer Configuration\Policies\Administrative Templates\Microsoft Edge\Enhance the
security state in Microsoft Edge
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from: Download Microsoft Edge
for Business - Microsoft.

## 1.127 Ensure 'Enhanced Security Mode configuration for Intranet zone sites' is set to 'Disabled' (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to
Disabled:
Computer Configuration\Policies\Administrative Templates\Microsoft Edge\Enhanced
Security Mode configuration for Intranet zone sites
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from: Download Microsoft Edge
for Business - Microsoft.

## 1.128 Ensure 'Hide the First-run experience and splash screen' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:
Computer Configuration\Policies\Administrative Templates\Microsoft Edge\Hide the
First-run experience and splash screen
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from: Download Microsoft Edge
for Business - Microsoft.

## 1.129 Ensure 'In-app support Enabled' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:
Computer Configuration\Policies\Administrative Templates\Microsoft Edge\In-app
support Enabled
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from: Download Microsoft Edge
for Business - Microsoft.

## 1.130 Ensure 'Live captions allowed' is set to 'Disabled' (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to
Disabled:
Computer Configuration\Policies\Administrative Templates\Microsoft Edge\Live captions
allowed
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from Microsoft from Download
Edge for Business.

## 1.131 Ensure 'Manage exposure of local IP addressess by WebRTC' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:
Computer Configuration\Policies\Administrative Templates\Microsoft Edge\Manage
exposure of local IP addressess by WebRTC
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from: Download Microsoft Edge
for Business - Microsoft.

## 1.132 Ensure 'Notify a user that a browser restart is recommended or required for pending updates' is set to 'Enabled: Required - Show a recurring prompt to the user indicating that a restart is required' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: Required - Show a recurring prompt to the user
indicating that a restart is required:
Computer Configuration\Policies\Administrative Templates\Microsoft Edge\Notify a user
that a browser restart is recommended or required for pending updates
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from: Download Microsoft Edge
for Business - Microsoft.

## 1.133 Ensure 'Set disk cache size, in bytes' is set to 'Enabled: 250609664' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: 250609664:
Computer Configuration\Policies\Administrative Templates\Microsoft Edge\Set disk
cache size, in bytes
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from: Download Microsoft Edge
for Business - Microsoft.

## 1.134 Ensure 'Set the time period for update notifications' is set to 'Enabled: 86400000' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: 86400000:
Computer Configuration\Policies\Administrative Templates\Microsoft Edge\Set the time
period for update notifications
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from: Download Microsoft Edge
for Business - Microsoft.

## 1.135 Ensure 'Shopping in Microsoft Edge Enabled' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:
Computer Configuration\Policies\Administrative Templates\Microsoft Edge\Shopping in
Microsoft Edge Enabled
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from: Download Microsoft Edge
for Business - Microsoft.

## 1.136 Ensure 'Show an "Always open" checkbox in external protocol dialog' is set to 'Disabled' (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to
Disabled:
Computer Configuration\Policies\Administrative Templates\Microsoft Edge\Show an
"Always open" checkbox in external protocol dialog
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from: Download Microsoft Edge
for Business - Microsoft.

## 1.137 Ensure 'Show Microsoft Rewards experiences' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:
Computer Configuration\Policies\Administrative Templates\Microsoft Edge\Show
Microsoft Rewards experiences
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from: Download Microsoft Edge
for Business - Microsoft.

## 1.138 Ensure 'Show the Reload in Internet Explorer mode button in the toolbar' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:
Computer Configuration\Policies\Administrative Templates\Microsoft Edge\Show the
Reload in Internet Explorer mode button in the toolbar
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from: Download Microsoft Edge
for Business - Microsoft.

## 1.139 Ensure 'Specifies whether SharedArrayBuffers can be used in a non cross-origin-isolated context' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:
Computer Configuration\Policies\Administrative Templates\Microsoft Edge\Specifies
whether SharedArrayBuffers can be used in a non cross-origin-isolated context
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from: Download Microsoft Edge
for Business - Microsoft.

## 1.140 Ensure 'Specify if online OCSP/CRL checks are required for local trust anchors' is set to 'Enabled' (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to
Enabled:
Computer Configuration\Policies\Administrative Templates\Microsoft Edge\Specify if
online OCSP/CRL checks are required for local trust anchors
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from: Download Microsoft Edge
for Business - Microsoft.

## 1.141 Ensure 'Spell checking provided by Microsoft Editor' is set to 'Disabled' (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to
Disabled:
Computer Configuration\Policies\Administrative Templates\Microsoft Edge\Spell
checking provided by Microsoft Editor
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from Microsoft from Download
Edge for Business.

## 1.142 Ensure 'Standalone Sidebar Enabled' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:
Computer Configuration\Policies\Administrative Templates\Microsoft Edge\Standalone
Sidebar Enabled
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from: Download Microsoft Edge
for Business - Microsoft.

## 1.143 Ensure 'Suggest similar pages when a webpage can’t be found' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:
Computer Configuration\Policies\Administrative Templates\Microsoft Edge\Suggest
similar pages when a webpage can’t be found
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from: Download Microsoft Edge
for Business - Microsoft.

## 1.144 Ensure 'Suppress the unsupported OS warning' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path
to Disabled:
Computer Configuration\Polices\Administrative Templates\Microsoft Edge\Suppress the
unsupported OS warning
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from: Download Microsoft Edge
for Business - Microsoft.

## 1.145 Ensure 'Text prediction enabled by default' is set to 'Disabled' (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to
Disabled:
Computer Configuration\Policies\Administrative Templates\Microsoft Edge\Text
prediction enabled by default
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from: Download Microsoft Edge
for Business - Microsoft.

## 1.146 Ensure 'Wait for Internet Explorer mode tabs to completely unload before ending the browser session' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:
Computer Configuration\Policies\Administrative Templates\Microsoft Edge\Wait for
Internet Explorer mode tabs to completely unload before ending the browser session
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from: Download Microsoft Edge
for Business - Microsoft.

## 3.1.1 Ensure 'Update policy override default' is set to 'Enabled: Automatic silent updates only' or Higher (Automated)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path
to Enabled: Always allow updates (recommended) or Enabled:
Automatic silent updates only:
Computer Configuration\Polices\Administrative Templates\Microsoft Edge
Update\Applications\Update policy override default
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from: Download Microsoft Edge
for Business - Microsoft.

## 3.3.1 Ensure 'Auto-update check period override' is set to any value except '0' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to any
value except 0:
Computer Configuration\Policies\Administrative Templates\Microsoft Edge
Update\Preferences\Auto-update check period override
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSEdge.admx/adml that can be downloaded from: Download Microsoft Edge
for Business - Microsoft.
