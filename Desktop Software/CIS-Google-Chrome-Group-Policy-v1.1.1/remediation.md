# Remediation steps - CIS Google Chrome Group Policy Benchmark v1.1.1

The scripts in this folder set registry values. This file has the steps for every recommendation, including password policy, user rights, audit policy and the other settings the scripts leave out.

## 2.1.1 Ensure 'Enable Translate' is set to 'Disabled' (Automated)

Level: L2

To establish the recommended configuration via Group Policy, set the following UI path
to Disabled:
Computer Configuration\Policies\Administrative Templates\Google\Google
Chrome\Accessibility\Enable Translate

## 2.2.1 Ensure 'Allow or deny screen capture' is set to 'Disabled' (Automated)

Level: L2

To establish the recommended configuration via Group Policy, set the following UI path
to Disabled:
Computer Configuration\Policies\Administrative Templates\Google\Google
Chrome\Allow or deny screen capture\Allow or deny screen capture

## 2.3.1 Ensure 'Allow clipboard for these sites' Is Configured (Manual)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path
to Enabled and set Show to the approved URLs:
Computer Configuration\Policies\Administrative Templates\Google\Google
Chrome\Content settings\Allow clipboard on these sites

## 2.3.2 Ensure 'Block clipboard on these sites' Is Configured (Manual)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path
to Enabled and set Show to the blocked URLs:
Computer Configuration\Policies\Administrative Templates\Google\Google
Chrome\Content settings\Block clipboard on these sites

## 2.3.3 Ensure 'Default clipboard setting' Is 'Enabled' to 'Deny Permissions' (Automated)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path
to Enabled: Do not allow any site to use the clipboard site
permission:
Computer Configuration\Policies\Administrative Templates\Google\Google
Chrome\Content settings\Default clipboard setting

## 2.3.4 Ensure 'Default cookies setting' is set to 'Enabled: Keep cookies for the duration of the session' (Automated)

Level: L2

To establish the recommended configuration via Group Policy, set the following UI path
to Enabled: Keep cookies for the duration of the session:
Computer Configuration\Policies\Administrative Templates\Google\Google
Chrome\Content Settings\Default cookies setting

## 2.3.5 Ensure 'Control use of the File System API for reading' is set to 'Enabled: Do not allow any site to request read access to files and directories via the File System API' (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to
Enabled: Do not allow any site to request read access to files
and directories via the File System API:
Computer Configuration\Policies\Administrative Templates\Google\Google
Chrome\Content settings\Control use of the File System API for reading

## 2.3.6 Ensure 'Default geolocation setting' is set to 'Enabled: Do not allow any site to track the users' physical location' (Automated)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path
to Enabled: Do not allow any site to track the users' physical
location:
Computer Configuration\Policies\Administrative Templates\Google\Google
Chrome\Content Settings\Default geolocation setting

## 2.3.7 Ensure 'Control use of insecure content exceptions' is set to 'Enabled: Do not allow any site to load mixed content' (Automated)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path
to Enabled: Do not allow any site to load mixed content:
Computer Configuration\Policies\Administrative Templates\Google\Google
Chrome\Content Settings\Control use of insecure content exceptions

## 2.3.8 Ensure 'Control use of JavaScript JIT' is set to 'Enabled: Do not allow any site to run JavaScript JIT' (Automated)

Level: L2

To establish the recommended configuration via Group Policy, set the following UI path
to Enabled: Do not allow any site to run JavaScript JIT:
Computer Configuration\Policies\Administrative Templates\Google\Google
Chrome\Content settings\Control use of JavaScript JIT

## 2.3.9 Ensure 'Default notification setting' is set to 'Enabled: Do not allow any site to show desktop notifications' (Automated)

Level: L2

To establish the recommended configuration via Group Policy, set the following UI path
to Enabled: Do not allow any site to show desktop notifications:
Computer Configuration\Policies\Administrative Templates\Google\Google
Chrome\Content Settings\Default notification setting

## 2.3.10 Ensure 'Default Sensors Setting' is set to 'Enabled: Do not allow any site to access sensors' (Automated)

Level: L2

To establish the recommended configuration via Group Policy, set the following UI path
to Enabled: Do not allow any site to access sensors:
Computer Configuration\Policies\Administrative Templates\Google\Google
Chrome\Content settings\Default sensors setting

## 2.3.11 Ensure 'Control use of the Serial API' is set to 'Enabled: Do not allow any site to request access to serial ports via the Serial API' (Automated)

Level: L2

To establish the recommended configuration via Group Policy, set the following UI path
to Enabled: Do not allow any site to request access to serial
ports via the Serial API:
Computer Configuration\Policies\Administrative Templates\Google\Google
Chrome\Content settings\Control use of the Serial API

## 2.3.12 Ensure 'Control use of the Web Bluetooth API' is set to 'Enabled: Do not allow any site to request access to Bluetooth devices via the Web Bluetooth API' (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to
Enabled: Do not allow any site to request access to Bluetooth
devices via the Web Bluetooth API:
Computer Configuration\Policies\Administrative Templates\Google\Google
Chrome\Content settings\Control use of the Web Bluetooth API

## 2.3.13 Ensure 'Control use of the WebHID API' is set to 'Enabled: Do not allow any site to request access to HID devices via the WebHID API' (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to
Enabled: Do not allow any site to request access to HID devices
via the WebHID API:
Computer Configuration\Policies\Administrative Templates\Google\Google
Chrome\Content settings\Control use of the WebHID API

## 2.3.14 Ensure 'Control use of the WebUSB API' is set to 'Enabled: Do not allow any site to request access to USB devices via the WebUSB API' (Automated)

Level: L2

To establish the recommended configuration via Group Policy, set the following UI path
to Enabled: Do not allow any site to request access to USB devices
via the WebUSB API:
Computer Configuration\Policies\Administrative Templates\Google\Google
Chrome\Content Settings\Control use of the WebUSB API

## 2.3.15 Ensure 'Default Window Management permissions setting' Is 'Enabled' to 'Deny Permission' (Automated)

Level: L2

To establish the recommended configuration via Group Policy, set the following UI path
to Enabled and Denies the Window Management permission on all sites
by default:
Computer Configuration\Policies\Administrative Templates\Google\Google
Chrome\Content settings\Default Window Management permission setting

## 2.3.16 Ensure 'Allow read access via the File System API on these sites' is set to 'Disabled' (Automated)

Level: L2

To establish the recommended configuration via Group Policy, set the following UI path
to Disabled:
Computer Configuration\Policies\Administrative Templates\Google\Google
Chrome\Content settings\Allow read access via the File System API on these sites

## 2.3.17 Ensure 'Allow local file access to file: // URLs on these sites in the PDF Viewer' Is Disabled (Automated)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path
to Disabled:
Computer Configuration\Policies\Administrative Templates\Google\Google
Chrome\Content settings\Allow local file access to file: // URLs on these sites in
the PDF Viewer

## 2.3.18 Ensure 'Block Window Management permission on these sites' Is Configured (Manual)

Level: L2

To establish the recommended configuration via Group Policy, set the following UI path
to Enabled and set Show to the blocked URLs:
Computer Configuration\Policies\Administrative Templates\Google\Google
Chrome\Content settings\Block Window Management permission on these sites

## 2.3.19 Ensure 'Allow Window Management permission on these sites' Is Configured (Manual)

Level: L2

To establish the recommended configuration via Group Policy, set the following UI path
to Enabled and set Show to the approved URLs:
Computer Configuration\Policies\Administrative Templates\Google\Google
Chrome\Content settings\Allow Window Management permission on these sites

## 2.3.20 Ensure 'Allow write access via the File System API on these sites' is set to 'Disabled' (Automated)

Level: L2

To establish the recommended configuration via Group Policy, set the following UI path
to Disabled:
Computer Configuration\Policies\Administrative Templates\Google\Google
Chrome\Content settings\Allow write access via the File System API on these sites

## 2.3.21 Ensure 'Control use of the File System API for writing' is set to 'Enabled: Do not allow any site to request write access to files and directories via the File System API' (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to
Enabled: Do not allow any site to request write access to files
and directories via the File System API:
Computer Configuration\Policies\Administrative Templates\Google\Google
Chrome\Content settings\Control use of the File System API for writing

## 2.4.1 Ensure 'Blocks external extensions from being installed' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path
to Enabled:
Computer Configuration\Policies\Administrative Templates\Google\Google
Chrome\Extensions\Blocks external extensions from being installed

## 2.4.2 Ensure 'Configure allowed app/extension types' is set to 'Enabled: extension, hosted_app, platform_app, theme' (Automated)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path
to Enabled: extension, hosted_app, platform_app, theme:
Computer Configuration\Policies\Administrative Templates\Google\Google
Chrome\Extensions\Configure allowed app/extension types

## 2.4.3 Ensure 'Configure extension installation blocklist' is set to 'Enabled: *' (Automated)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path
to Enabled and a value of * for Extension IDs the user should be prevented from
installing:
Computer Configuration\Policies\Administrative Templates\Google\Google
Chrome\Extensions\Configure extension installation blocklist

## 2.4.4 Ensure 'Extension management settings' is set to 'Enabled: { "*": {"installation_mode": "blocked" }}' (Automated)

Level: L2

To establish the recommended configuration via Group Policy, set the following UI path
to Enabled: { "*": {"installation_mode": "blocked" }}:
Computer Configuration\Policies\Administrative Templates\Google\Google
Chrome\Extensions\Extension management settings

## 2.4.5 Ensure 'Control availability of extensions unpublished on the Chrome Web Store' Is Set to 'Enabled: Disable unpublished extensions' (Automated)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path
to Enabled: Disable unpublished extensions:
Computer Configuration\Policies\Administrative Templates\Google\Google
Chrome\Extensions\Control availability of extensions unpublished on the Chrome Web
Store.

## 2.5.1 Ensure 'Settings for Chrome DevTools Generative AI Features' Is Set to 'Enabled: Allow Chrome DevTools Generative AI Features without improving AI models.' (Automated)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path
to Enabled: Allow Chrome DevTools Generative AI Features without
improving AI models. or Enabled: Do not allow Chrome DevTools
Generative AI Features.:
Computer Configuration\Policies\Administrative Templates\Google\Google
Chrome\Generative AI\Settings for Chrome DevTools Generative AI Features

## 2.5.2 Ensure 'Settings for Help Me Write' Is Set to 'Enabled: Allow help me write without improving AI models.' (Automated)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path
to Enabled: Allow help me write without improving AI models. or
Enabled: Do not allow Help Me Write.:
Computer Configuration\Policies\Administrative Templates\Google\Google
Chrome\Generative AI\Settings for Help Me Write

## 2.5.3 Ensure 'Settings for AI-powered History Search' Is Set to 'Enabled: Allow AI history search without improving AI models.' (Automated)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path
to Enabled: Allow AI history search without improving AI models. or
Enabled: Do not allow AI History Search.:
Computer Configuration\Policies\Administrative Templates\Google\Google
Chrome\Generative AI\Settings for AI-powered History Search

## 2.5.4 Ensure 'Tab compare settings' Is Set to 'Enabled: Allow Tab Compare without improving AI models.' (Automated)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path
to Enabled: Allow Tab Compare without improving AI models. or
Enabled: Do not allow Tab Compare.:
Computer Configuration\Policies\Administrative Templates\Google\Google
Chrome\Generative AI\Tab compare settings

## 2.5.5 Ensure 'Configure GenAI local foundational model settings' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path
to Enabled: Do not download model:
Computer Configuration\Policies\Administrative Templates\Google\Google
Chrome\Generative AI\Configure GenAI local foundational model settings

## 2.6.1 Ensure 'Enable Google Cast' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path
to Disabled:
Computer Configuration\Policies\Administrative Templates\Google\Google
Chrome\Google Cast\Enable Google Cast

## 2.6.2 Ensure 'Allow Google Cast to connect to Cast devices on all IP addresses' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path
to Disabled:
Computer Configuration\Policies\Administrative Templates\Google\Google
Chrome\Google Cast\Allow Google Cast to connect to Cast devices on all IP
addresses.

## 2.7.1 Ensure 'Cross-origin HTTP Authentication prompts' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path
to Disabled:
Computer Configuration\Policies\Administrative Templates\Google\Google Chrome\HTTP
authentication\Cross-origin HTTP Authentication prompts

## 2.7.2 Ensure 'Allow Basic authentication for HTTP' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:
Computer Configuration\Policies\Administrative Templates\Google\Google Chrome\HTTP
authentication\Allow Basic authentication for HTTP

## 2.7.3 Ensure 'Supported authentication schemes' is set to 'Enabled: ntlm, negotiate' (Automated)

Level: L2

To establish the recommended configuration via Group Policy, set the following UI path
to Enabled: ntlm, negotiate:
Computer Configuration\Policies\Administrative Templates\Google\Google Chrome\HTTP
Authentication\Supported authentication schemes

## 2.8.1 L2 - Ensure 'Allow Local Network Access (LNA) requests in subframes without explicit delegation' is set to 'Disabled' (Automated)

Level: L2

To establish the recommended configuration via Group Policy, set the following UI path
to Disabled:
Computer Configuration\Policies\Administrative Templates\Google\Google
Chrome\Local Network Access settings\Allow Local Network Access (LNA) requests in
subframes without explicit delegation

## 2.9.1 Ensure 'Allow automatic sign-in to Microsoft cloud identity providers' Is Enabled (Manual)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path
to Enabled: Enable Microsoft® cloud authentication:
Computer Configuration\Policies\Administrative Templates\Google\Google
Chrome\Microsoft® Active Directory® management settings\Allow automatic sign-in to
Microsoft® cloud identity providers

## 2.10.1 Ensure 'Configure native messaging blocklist' is set to 'Enabled: *' (Automated)

Level: L2

To establish the recommended configuration via Group Policy, set the following UI path
to Enabled and a value of * to block all native messaging hosts.
Computer Configuration\Policies\Administrative Templates\Google\Google
Chrome\Native Messaging\Configure native messaging blocklist

## 2.11.1 Ensure 'Enable leak detection for entered credentials' Is Set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path
to Enabled:
Computer Configuration\Policies\Administrative Templates\Google\Google
Chrome\Password Manager\Enable leak detection for entered credentials

## 2.11.2 Ensure 'Enable saving passwords to the password manager' is Explicitly Configured (Manual)

Level: L1

To establish the recommended configuration via Group Policy, configure the following
setting to either Enabled or Disabled:
Computer Configuration\Policies\Administrative Templates\Google\Google
Chrome\Password manager\Enable saving passwords to the password manager
Note: Leaving the policy to Not Configured removes the auditable artifact and is a
fail.

## 2.11.3 Ensure 'Enable saving passkeys to the password manager' is Explicitly Configured (Manual)

Level: L1

To establish the recommended configuration via Group Policy, configure the following
setting to either Enabled or Disabled:
Computer Configuration\Policies\Administrative Templates\Google\Google
Chrome\Password manager\Enable saving passkeys to the password manager
Note: Leaving the policy to Not Configured removes the auditable artifact and is a
fail.

## 2.11.4 Ensure 'Enable sharing user credentials with other users' is Disabled (Manual)

Level: L1

To establish the recommended configuration via Group Policy, configure the following
setting to Disabled:
Computer Configuration\Policies\Administrative Templates\Google\Google
Chrome\Password manager\Enable sharing user credentials with other users

## 2.12.1 Ensure 'Enable Google Cloud Print Proxy' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path
to Disabled:
Computer Configuration\Policies\Administrative Templates\Google\Google
Chrome\Printing\Enable Google Cloud Print Proxy

## 2.13.1 Ensure 'Enable Related Website Sets' Is Disabled (Manual)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:
Computer Configuration\Policies\Administrative Templates\Google\Google
Chrome\Related Website Sets Settings\Enable Related Website Sets

## 2.14.1 Ensure 'Enable or disable PIN-less authentication for remote access hosts' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path
to Disabled:
Computer Configuration\Policies\Administrative Templates\Google\Google
Chrome\Remote access\Enable or disable PIN-less authentication for remote access
hosts

## 2.14.2 Ensure 'Enable the use of relay servers by the remote access host' is set to 'Disabled'. (Automated)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path
to Disabled:
Computer Configuration\Policies\Administrative Templates\Google\Google
Chrome\Remote access\Enable the use of relay servers by the remote access host

## 2.14.3 Ensure 'Allow remote access connections to this machine' is set to 'Disabled' (Manual)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path
to Disabled:
Computer Configuration\Policies\Administrative Templates\Google\Google
Chrome\Remote Access\Allow remote access connections to this machine

## 2.14.4 Ensure 'Allow remote users to interact with elevated windows in remote assistance sessions' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path
to Disabled:
Computer Configuration\Policies\Administrative Templates\Google\Google
Chrome\Remote access\Allow remote users to interact with elevated windows in
remote assistance sessions

## 2.14.5 Ensure 'Configure the required domain names for remote access clients' is set to 'Enabled' with a domain defined (Manual)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path
to Enabled and enter an organizational specific domain(s) (e.g. nodomain.local):
Computer Configuration\Policies\Administrative Templates\Google\Google
Chrome\Remote access\Configure the required domain names for remote access clients

## 2.14.6 Ensure 'Enable firewall traversal from remote access host' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path
to Disabled:
Computer Configuration\Policies\Administrative Templates\Google\Google
Chrome\Remote access\Enable firewall traversal from remote access host

## 2.14.7 Ensure 'Enable curtaining of remote access hosts' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path
to Disabled:
Computer Configuration\Policies\Administrative Templates\Google\Google
Chrome\Remote access\Enable curtaining of remote access hosts

## 2.15.1 Ensure 'Configure the list of domains on which Safe Browsing will not trigger warnings' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path
to Disabled:
Computer Configuration\Policies\Administrative Templates\Google\Google Chrome\Safe
Browsing settings\Configure the list of domains on which Safe Browsing will not
trigger warnings.

## 2.15.2 Ensure 'Safe Browsing Protection Level' is set to 'Enabled: Safe Browsing is active in the standard mode.' or higher (Manual)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path
to Enabled: Safe Browsing is active in the standard mode.:
Computer Configuration\Policies\Administrative Templates\Google\Google Chrome\Safe
Browsing settings\Safe Browsing Protection Level

## 2.15.3 Ensure 'Disable proceeding from the Safe Browsing warning page' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path
to Enabled:
Computer Configuration\Policies\Administrative Templates\Google\Google Chrome\Safe
Browsing settings\Disable proceeding from the Safe Browsing warning page

## 2.16.1 Ensure 'Bind Google credentials to a device' Is Disabled (Automated)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path
to Enabled: Enables Device Bound Session Credentials:
Computer Configuration\Policies\Administrative Templates\Google\Google
Chrome\Sign-in Settings\Bind Google credentials to a device

## 2.17 Ensure 'Ads setting for sites with intrusive ads' is set to 'Enabled: Do not allow ads on sites with intrusive ads' (Automated)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path
to Enabled: Do not allow ads on sites with intrusive ads:
Computer Configuration\Policies\Administrative Templates\Google\Google Chrome\Ads
setting for sites with intrusive ads

## 2.18 Ensure 'Enable additional protections for users enrolled in the Advanced Protection program' Is Set to 'Enabled' (Automated)

Level: L2

To establish the recommended configuration via Group Policy, set the following UI path
to Enabled:
Computer Configuration\Policies\Administrative Templates\Google\Google
Chrome\Enable additional protections for users enrolled in the Advanced Protection
program

## 2.19 Ensure 'Enable deleting browser and download history' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path
to Disabled:
Computer Configuration\Policies\Administrative Templates\Google\Google
Chrome\Enable deleting browser and download history

## 2.20 Ensure 'Allow invocation of file selection dialogs' is set to 'Disabled' (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to
Disabled:
Computer Configuration\Policies\Administrative Templates\Google\Google
Chrome\Allow invocation of file selection dialogs

## 2.21 Ensure 'Allow Web Authentication requests on sites with broken TLS certificates' Is Disabled (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:
Computer Configuration\Policies\Administrative Templates\Google\Google
Chrome\Allow Web Authentication requests on sites with broken TLS certificates.

## 2.22 Ensure 'Enable alternate error pages' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path
to Disabled:
Computer Configuration\Policies\Administrative Templates\Google\Google
Chrome\Enable alternate error pages

## 2.23 Ensure 'Allow or deny audio capture' is set to 'Disabled' (Automated)

Level: L2

To establish the recommended configuration via Group Policy, set the following UI path
to Disabled:
Computer Configuration\Policies\Administrative Templates\Google\Google
Chrome\Allow or deny audio capture

## 2.24 Ensure 'Allow the audio sandbox to run' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path
to Enabled:
Computer Configuration\Policies\Administrative Templates\Google\Google
Chrome\Allow the audio sandbox to run

## 2.25 Ensure 'Enable AutoFill for addresses' is set to 'Disabled' (Automated)

Level: L2

To establish the recommended configuration via Group Policy, set the following UI path
to Disabled:
Computer Configuration\Policies\Administrative Templates\Google\Google
Chrome\Enable AutoFill for addresses

## 2.26 Ensure 'Enable AutoFill for credit cards' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path
to Disabled:
Computer Configuration\Policies\Administrative Templates\Google\Google
Chrome\Enable AutoFill for credit cards

## 2.27 Ensure 'Continue running background apps when Google Chrome is closed' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path
to Disabled:
Computer Configuration\Policies\Administrative Templates\Google\Google
Chrome\Continue running background apps when Google Chrome is closed

## 2.28 Ensure 'Block third party cookies' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path
to Enabled:
Computer Configuration\Policies\Administrative Templates\Google\Google
Chrome\Block third party cookies

## 2.29 Ensure 'Enable guest mode in browser' is set to 'Disabled' (Automated)

Level: L2

To establish the recommended configuration via Group Policy, set the following UI path
to Disabled:
Computer Configuration\Policies\Administrative Templates\Google\Google
Chrome\Enable guest mode in browser

## 2.30 Ensure 'Allow queries to a Google time service' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path
to Enabled:
Computer Configuration\Policies\Administrative Templates\Google\Google
Chrome\Allow queries to a Google time service

## 2.31 Ensure 'Browser sign in settings' is set to 'Enabled: Disabled browser sign-in' (Automated)

Level: L2

To establish the recommended configuration via Group Policy, set the following UI path
to Enabled: Disable browser sign-in
Computer Configuration\Policies\Administrative Templates\Google\Google
Chrome\Browser sign in settings

## 2.32 Ensure 'Disable Certificate Transparency enforcement for a list of subjectPublicKeyInfo hashes' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path
to Disabled:
Computer Configuration\Policies\Administrative Templates\Google\Google
Chrome\Disable Certificate Transparency enforcement for a list of
subjectPublicKeyInfo hashes

## 2.33 Ensure 'Disable Certificate Transparency enforcement for a list of URLs' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path
to Disabled:
Computer Configuration\Policies\Administrative Templates\Google\Google
Chrome\Disable Certificate Transparency enforcement for a list of URLs

## 2.34 Ensure 'Determine the availability of variations' is set to 'Enabled: Enable all variations' (Manual)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path
to Enabled: Enable all variations:
Computer Configuration\Policies\Administrative Templates\Google\Google
Chrome\Determine the availability of variations

## 2.35 Ensure 'Clear Browsing Data on Exit' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path
to Disabled:
Computer Configuration\Policies\Administrative Templates\Google\Google
Chrome\Clear Browsing Data on Exit

## 2.36 Ensure 'Enable security warnings for command-line flags' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path
to Enabled:
Computer Configuration\Policies\Administrative Templates\Google\Google
Chrome\Enable security warnings for command-line flags

## 2.37 Ensure 'Enable component updates in Google Chrome' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path
to Enabled:
Computer Configuration\Policies\Administrative Templates\Google\Google
Chrome\Enable component updates in Google Chrome

## 2.38 Ensure 'DNS interception checks enabled' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path
to Enabled:
Computer Configuration\Policies\Administrative Templates\Google\Google Chrome\DNS
interception checks enabled

## 2.39 Ensure 'Set disk cache size, in bytes' is set to 'Enabled: 250609664' (Automated)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path
to Enabled: 250609664:
Computer Configuration\Policies\Administrative Templates\Google\Google Chrome\Set
disk cache size in bytes

## 2.40 Ensure 'Controls the mode of DNS-over-HTTPS' is set to 'Enabled: DNS-over-HTTPS without insecure fallback' (Automated)

Level: L2

To establish the recommended configuration via Group Policy, set the following UI path
to Enabled: Enable DNS-over-HTTPS without insecure fallback:
Computer Configuration\Policies\Administrative Templates\Google\Google
Chrome\Controls the mode of DNS-over-HTTPS

## 2.41 Ensure 'Allow reporting of domain reliability related data' Is Disabled (Automated)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path
to Disabled:
Computer Configuration\Policies\Administrative Templates\Google\Google
Chrome\Allow reporting of domain reliability related data

## 2.42 Ensure 'Allow download restrictions' is set to 'Enabled: Block malicious downloads' (Automated)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path
to Enabled: Block malicious downloads. Recommended.:
Computer Configuration\Policies\Administrative Templates\Google\Google
Chrome\Allow download restrictions

## 2.43 Ensure 'Enable online OCSP/CRL checks' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path
to Disabled:
Computer Configuration\Policies\Administrative Templates\Google\Google
Chrome\Enable online OCSP/CRL checks

## 2.44 Ensure 'Enable TLS Encrypted ClientHello' Is Enabled (Automated)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path
to Enabled:
Computer Configuration\Policies\Administrative Templates\Google\Google
Chrome\Enable TLS Encrypted ClientHello

## 2.45 Ensure 'Enables managed extensions to use the Enterprise Hardware Platform API' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path
to Disabled:
Computer Configuration\Policies\Administrative Templates\Google\Google
Chrome\Enables managed extensions to use the Enterprise Hardware Platform API

## 2.46 Ensure 'Keep browsing data when creating enterprise profile by default' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path
to Enabled:
Computer Configuration\Policies\Administrative Templates\Google\Google Chrome\Keep
browsing data when creating enterprise profile by default

## 2.47 Ensure 'Show an "Always open" checkbox in external protocol dialog' is set to 'Disabled' (Automated)

Level: L2

To establish the recommended configuration via Group Policy, set the following UI path
to Disabled:
Computer Configuration\Policies\Administrative Templates\Google\Google Chrome\Show
an "Always open" checkbox in external protocol dialog.

## 2.48 Ensure 'Allow file or directory picker APIs to be called without prior user gesture' Is Disabled (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:
Computer Configuration\Policies\Administrative Templates\Google\Google
Chrome\Allow file or directory picker APIs to be called without prior user gesture

## 2.49 Ensure 'Ephemeral profile' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path
to Disabled:
Computer Configuration\Policies\Administrative Templates\Google\Google
Chrome\Ephemeral profile

## 2.50 Ensure 'Force Google SafeSearch' is set to 'Enabled' (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to
Enabled:
Computer Configuration\Policies\Administrative Templates\Google\Google
Chrome\Force Google SafeSearch

## 2.51 Ensure 'Enable globally scoped HTTP auth cache' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path
to Disabled:
Computer Configuration\Policies\Administrative Templates\Google\Google
Chrome\Enable globally scoped HTTP auth cache

## 2.52 Ensure 'Enable Google Search Side Panel' Is Disabled (Automated)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path
to Disabled:
Computer Configuration\Policies\Administrative Templates\Google\Google
Chrome\Enable Google Search Side Panel

## 2.53 Ensure 'List of names that will bypass the HSTS policy check' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path
to Disabled:
Computer Configuration\Policies\Administrative Templates\Google\Google Chrome\List
of names that will bypass the HSTS policy check

## 2.54 Ensure 'Http Allowlist' Is Properly Configured (Manual)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path
to Enabled and set Show to the approved URLs:
Computer Configuration\Policies\Administrative Templates\Google\Google Chrome\HTTP
Allowlist

## 2.55 Ensure 'Enable automatic HTTPS upgrades' Is Enabled (Automated)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path
to Enabled:
Computer Configuration\Policies\Administrative Templates\Google\Google
Chrome\Enable automatic HTTPS upgrades

## 2.56 Ensure 'Import autofill form data from default browser on first run' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path
to Disabled:
Computer Configuration\Policies\Administrative Templates\Google\Google
Chrome\Import autofill form data from default browser on first run

## 2.57 Ensure 'Import of homepage from default browser on first run' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path
to Disabled:
Computer Configuration\Policies\Administrative Templates\Google\Google
Chrome\Import of homepage from default browser on first run

## 2.58 Ensure 'Import saved passwords from default browser on first run' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path
to Disabled:
Computer Configuration\Policies\Administrative Templates\Google\Google
Chrome\Import saved passwords from default browser on first run

## 2.59 Ensure 'Import search engines from default browser on first run' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path
to Disabled:
Computer Configuration\Policies\Administrative Templates\Google\Google
Chrome\Import search engines from default browser on first run

## 2.60 Ensure 'Incognito mode availability' is set to 'Enabled: Incognito mode disabled' (Automated)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path
to Enabled: Incognito mode disabled:
Computer Configuration\Policies\Administrative Templates\Google\Google
Chrome\Incognito mode availability

## 2.61 Ensure 'Suppress lookalike domain warnings on domains' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path
to Disabled:
Computer Configuration\Policies\Administrative Templates\Google\Google
Chrome\Suppress lookalike domain warnings on domains

## 2.62 Ensure 'Enable reporting of usage and crash-related data' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path
to Disabled:
Computer Configuration\Policies\Administrative Templates\Google\Google
Chrome\Enable reporting of usage and crash-related data

## 2.63 Ensure 'Enable network prediction' is set to 'Enabled: Do not predict actions on any network connection' (Automated)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path
to Enabled: Do not predict network actions on any network
connection:
Computer Configuration\Policies\Administrative Templates\Google\Google
Chrome\Enable network prediction

## 2.64 Ensure 'Origins or hostname patterns for which restrictions on insecure origins should not apply' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path
to Disabled:
Computer Configuration\Policies\Administrative Templates\Google\Google
Chrome\Origins or hostname patterns for which restrictions on
insecure origins should not apply
Note: The UI path defined in the chrome.adml includes a line break between the on
and the insecure. In some views, the line break is correctly rendered, in others not.

## 2.65 Ensure 'Allow websites to query for available payment methods' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path
to Disabled:
Computer Configuration\Policies\Administrative Templates\Google\Google
Chrome\Allow websites to query for available payment methods.

## 2.66 Ensure 'Proxy settings' is set to 'Enabled' and does not contain "ProxyMode": "auto_detect" (Automated)

Level: L1

To establish the recommended configuration via Group Policy, make sure the following
UI path is set to 'Enabled' and the value must not contain "ProxySettings":
"auto_detect":
Computer Configuration\Polices\Administrative Templates\Google\Google Chrome\Proxy
settings

## 2.67 Ensure 'Notify a user that a browser relaunch or device restart is recommended or required' is set to 'Enabled: Show a recurring prompt to the user indication that a relaunch is required' (Automated)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path
to Enabled: Show a recurring prompt to the user indicating that a
relaunch is required:
Computer Configuration\Policies\Administrative Templates\Google\Google
Chrome\Notify a user that a browser relaunch or device restart is recommended or
required

## 2.68 Ensure 'Set the time period for update notifications' is set to 'Enabled: 86400000' (Automated)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path
to Enabled: 5265C00 (86400000 in Hexadecimal):
Computer Configuration\Policies\Administrative Templates\Google\Google Chrome\Set
the time period for update notifications

## 2.69 Ensure 'Allow remote debugging' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path
to Disabled:
Computer Configuration\Policies\Administrative Templates\Google\Google
Chrome\Allow remote debugging
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template google.admx/adml that can be downloaded from: Download Chrome
Browser for Your Business - Chrome Enterprise.

## 2.70 Ensure 'Enable Renderer App Container' Is Enabled (Automated)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path
to Enabled:
Computer Configuration\Policies\Administrative Templates\Google\Google
Chrome\Enable Renderer App Container

## 2.71 Ensure 'Require online OCSP/CRL checks for local trust anchors' is set to 'Enabled' (Automated)

Level: L2

To establish the recommended configuration via Group Policy, set the following UI path
to Enabled:
Computer Configuration\Policies\Administrative Templates\Google\Google
Chrome\Require online OCSP/CRL checks for local trust anchors

## 2.72 Ensure 'Allow proceeding from the SSL warning page' is set to 'Disabled' (Automated)

Level: L2

To establish the recommended configuration via Group Policy, set the following UI path
to Disabled:
Computer Configuration\Policies\Administrative Templates\Google\Google
Chrome\Allow proceeding from the SSL warning page

## 2.73 Ensure 'Enable Safe Browsing for trusted sources' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path
to Disabled:
Computer Configuration\Policies\Administrative Templates\Google\Google
Chrome\Enable Safe Browsing for trusted sources

## 2.74 Ensure 'Control SafeSites adult content filtering' is set to 'Enabled: Filter top level sites (but not embedded iframes) for adult content' (Automated)

Level: L2

To establish the recommended configuration via Group Policy, set the following UI path
to Enabled: Filter top level sites (but not embedded iframes) for
adult content:
Computer Configuration\Policies\Administrative Templates\Google\Google
Chrome\Control SafeSites adult content filtering.

## 2.75 Ensure 'Disable saving browser history' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path
to Disabled:
Computer Configuration\Policies\Administrative Templates\Google\Google
Chrome\Disable saving browser history

## 2.76 Ensure 'Enable search suggestions' is set to 'Disabled' (Automated)

Level: L2

To establish the recommended configuration via Group Policy, set the following UI path
to Disabled:
Computer Configuration\Policies\Administrative Templates\Google\Google
Chrome\Enable search suggestions

## 2.77 Ensure 'Specifies whether SharedArrayBuffers can be used in a non cross-origin-isolated context' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path
to Disabled:
Computer Configuration\Policies\Administrative Templates\Google\Google
Chrome\Specifies whether SharedArrayBuffers can be used in a non cross-origin-
isolated context

## 2.78 Ensure 'Require Site Isolation for every site' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path
to Enabled:
Computer Configuration\Policies\Administrative Templates\Google\Google
Chrome\Require Site Isolation for every site

## 2.79 Ensure 'Enable or disable spell checking web service' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path
to Disabled:
Computer Configuration\Policies\Administrative Templates\Google\Google
Chrome\Enable or disable spell checking web service

## 2.80 Ensure 'Enable strict MIME type checking for worker scripts' Is Enabled (Automated)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path
to Enabled:
Computer Configuration\Policies\Administrative Templates\Google\Google
Chrome\Enable strict MIME type checking for worker scripts

## 2.81 Ensure 'Suppress the unsupported OS warning' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path
to Disabled:
Computer Configuration\Policies\Administrative Templates\Google\Google
Chrome\Suppress the unsupported OS warning

## 2.82 Ensure 'Disable synchronization of data with Google' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path
to Enabled:
Computer Configuration\Policies\Administrative Templates\Google\Google
Chrome\Disable synchronization of data with Google

## 2.83 Ensure 'List of types that should be excluded from synchronization' is set to 'Enabled: passwords' (Automated)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path
to Enabled: passwords (Case Sensitive):
Computer Configuration\Policies\Administrative Templates\Google\Google Chrome\List
of types that should be excluded from synchronization

## 2.84 Ensure 'Enable URL-keyed anonymized data collection' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path
to Disabled:
Computer Configuration\Policies\Administrative Templates\Google\Google
Chrome\Enable URL-keyed anonymized data collection

## 2.85 Ensure 'Allow user feedback' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path
to Disabled:
Computer Configuration\Policies\Administrative Templates\Google\Google
Chrome\Allow user feedback

## 2.86 Ensure 'Allow or deny video capture' is set to 'Disabled' (Automated)

Level: L2

To establish the recommended configuration via Group Policy, set the following UI path
to Disabled:
Computer Configuration\Policies\Administrative Templates\Google\Google
Chrome\Allow or deny video capture

## 2.87 Ensure 'URLs for which local IPs are exposed in WebRTC ICE candidates' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path
to Disabled:
Computer Configuration\Policies\Administrative Templates\Google\Google Chrome\URLs
for which local IPs are exposed in WebRTC ICE candidates

## 2.88 Ensure 'Enable Application-Bound Encryption' Is Set to Enabled (Automated)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path
to Enabled:
Computer Configuration\Policies\Administrative Templates\Google\Google
Chrome\Enable Application-Bound Encryption

## 2.89 Ensure 'Dynamic Code Settings' Is Enabled (Automated)

Level: L2

To establish the recommended configuration via Group Policy, set the following UI path
to Enabled: Prevent the browser process from creating dynamic
code:
Computer Configuration\Policies\Administrative Templates\Google\Google
Chrome\Dynamic Code Settings

## 2.90 Ensure 'Enable Live Translate' Is Disabled (Automated)

Level: L2

To establish the recommended configuration via Group Policy, set the following UI path
to Enabled: Disable Live Translate:
Computer Configuration\Policies\Administrative Templates\Google\Google
Chrome\Enable Live Translate

## 2.91 Ensure 'Allow Translator API' Is Disabled (Automated)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path
to Disabled: Disallows the use of Translator API:
Computer Configuration\Policies\Administrative Templates\Google\Google
Chrome\Allow Translator API.

## 2.92 Ensure 'Allow pages to use the built-in AI APIs' Is Disabled (Automated)

Level: L2

To establish the recommended configuration via Group Policy, set the following UI path
to Disabled:
Computer Configuration\Policies\Administrative Templates\Google\Google
Chrome\Enables Built-in AI API

## 2.93 L1 - Ensure 'Restrict Background Fetch API when called from a Service Worker' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path
to Enabled:
Computer Configuration\Policies\Administrative Templates\Google\Google
Chrome\Restrict Background Fetch API when called from a Service Worker

## 2.94 Ensure 'Allow socket pool size randomization for proxies' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path
to Enabled:
Computer Configuration\Policies\Administrative Templates\Google\Google
Chrome\Allow socket pool size randomization for proxies

## 2.95 Ensure 'Allow pages to use the built-in AI APIs' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path
to Disabled:
Computer Configuration\Policies\Administrative Templates\Google\Google
Chrome\Allow pages to use the built-in AI APIs

## 3.1 Ensure 'Enables origin-keyed process isolation by default' Is Enabled (Automated)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path
to Enabled:
Computer Configuration\Policies\Administrative Templates\Google\Google Chrome -
Default Settings (users can override)\Enable origin-keyed process isolation by
default

## 4.1 Ensure 'Auto-update check period override' is set to any value except `0` (Automated)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path
to any value except 0:
Computer Configuration\Policies\Administrative Templates\Google\Google\Google
Update\Preferences\Auto-update check period override

## 4.2 Ensure 'Update policy override' is set to 'Enabled: Always allow updates (recommended)' or 'Enabled: Automatic silent updates only' (Automated)

Level: L1

To establish the recommended configuration via Group Policy, set the following UI path
to Enabled: Always allow updates (recommended) or Enabled:
Automatic silent updates only:
Computer Configuration\Policies\Administrative Templates\Google\Google
Update\Applications\Google Chrome\Update policy override
