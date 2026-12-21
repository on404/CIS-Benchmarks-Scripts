# Remediation steps - CIS Mozilla Firefox ESR GPO Benchmark v1.0.1

The scripts in this folder set registry values. This file has the steps for every recommendation, including password policy, user rights, audit policy and the other settings the scripts leave out.

## 1.1.1.1 Ensure 'Allow add-on installs from websites' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:
Computer Configuration\Policies\Administrative
Templates\Mozilla\Firefox\Addons\Allow add-on installs from websites
Note: This Group Policy path does not exist by default. An additional Group Policy
template (firefox.admx/adml) is required - it is available to download at this link.

## 1.1.2.1 Ensure 'NTLM' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:
Computer Configuration\Policies\Administrative
Templates\Mozilla\Firefox\Authentication\NTLM
Note: This Group Policy path does not exist by default. An additional Group Policy
template (firefox.admx/adml) is required - it is available to download at this link.

## 1.1.5.1 Ensure 'Active Logins’ is set to ‘Disabled’ (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:
Computer Configuration\Policies\Administrative Templates\Mozilla\Firefox\Clear data
when browser is closed\Active Logins
Note: This Group Policy path does not exist by default. An additional Group Policy
template (firefox.admx/adml) is required - it is available to download at this link.

## 1.1.5.2 Ensure 'Browsing History' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:
Computer Configuration\Policies\Administrative Templates\Mozilla\Firefox\Clear data
when browser is closed\Browsing History
Note: This Group Policy path does not exist by default. An additional Group Policy
template (firefox.admx/adml) is required - it is available to download at this link.

## 1.1.5.3 Ensure 'Download History' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:
Computer Configuration\Policies\Administrative Templates\Mozilla\Firefox\Clear data
when browser is closed\Download History
Note: This Group Policy path does not exist by default. An additional Group Policy
template (firefox.admx/adml) is required - it is available to download at this link.

## 1.1.5.4 Ensure 'Form & Search History' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:
Computer Configuration\Policies\Administrative Templates\Mozilla\Firefox\Clear data
when browser is closed\Form & Search History
Note: This Group Policy path does not exist by default. An additional Group Policy
template (firefox.admx/adml) is required - it is available to download at this link.

## 1.1.5.5 Ensure 'Locked' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:
Computer Configuration\Policies\Administrative Templates\Mozilla\Firefox\Clear data
when browser is closed\Locked
Note: This Group Policy path does not exist by default. An additional Group Policy
template (firefox.admx/adml) is required - it is available to download at this link.

## 1.1.6.1 Ensure 'Cookie Behavior' is set to 'Enabled: Reject cookies for known trackers and partition third-party cookies' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: Reject cookies for known trackers and partition third-
party cookies:
Computer Configuration\Policies\Administrative
Templates\Mozilla\Firefox\Cookies\Cookie Behavior
Note: This Group Policy path does not exist by default. An additional Group Policy
template (firefox.admx/adml) is required - it is available to download at this link.

## 1.1.6.2 Ensure 'Cookie Behavior in private browsing' is set to 'Enabled: Reject cookies for known trackers and partition third- party cookies' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: Reject cookies for known trackers and partition third-
party cookies:
Computer Configuration\Policies\Administrative
Templates\Mozilla\Firefox\Cookies\Cookie Behavior in private browsing
Note: This Group Policy path does not exist by default. An additional Group Policy
template (firefox.admx/adml) is required - it is available to download at this link.

## 1.1.7.1 Ensure 'TLS_RSA_WITH_3DES_EDE_CBC_SHA ' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:
Computer Configuration\Policies\Administrative Templates\Mozilla\Firefox\Disabled
Ciphers\TLS_RSA_WITH_3DES_EDE_CBC_SHA
Note: This Group Policy path does not exist by default. An additional Group Policy
template (firefox.admx/adml) is required - it is available to download at this link.

## 1.1.9.1 Ensure 'Lock Encrypted Media Extensions’ is set to ‘Enabled’ (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:
Computer Configuration\Policies\Administrative Templates\Mozilla\Firefox\Encrypted
Media Extensions\Lock Encrypted Media Extensions
Note: This Group Policy path does not exist by default. An additional Group Policy
template (firefox.admx/adml) is required - it is available to download at this link.

## 1.1.10.1 Ensure 'Extension Update' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:
Computer Configuration\Policies\Administrative
Templates\Mozilla\Firefox\Extensions\Extension Update
Note: This Group Policy path does not exist by default. An additional Group Policy
template (firefox.admx/adml) is required - it is available to download at this link.

## 1.1.12.1 Ensure 'Activate Flash on websites' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:
Computer Configuration\Policies\Administrative
Templates\Mozilla\Firefox\Flash\Activate Flash on websites
Note: This Group Policy path does not exist by default. An additional Group Policy
template (firefox.admx/adml) is required - it is available to download at this link.

## 1.1.15.3.1 Ensure 'Block new requests asking to access location' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:
Computer Configuration\Policies\Administrative
Templates\Mozilla\Firefox\Permissions\Location\Block new requests asking to access
location
Note: This Group Policy path does not exist by default. An additional Group Policy
template (firefox.admx/adml) is required - it is available to download at this link.

## 1.1.15.3.2 Ensure 'Do not allow preferences to be changed' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:
Computer Configuration\Policies\Administrative
Templates\Mozilla\Firefox\Permissions\Location\Do not allow preferences to be
changed
Note: This Group Policy path does not exist by default. An additional Group Policy
template (firefox.admx/adml) is required - it is available to download at this link.

## 1.1.17.1 Ensure 'Block pop-ups from websites' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:
Computer Configuration\Policies\Administrative
Templates\Mozilla\Firefox\Popups\Block pop-ups from websites
Note: This Group Policy path does not exist by default. An additional Group Policy
template (firefox.admx/adml) is required - it is available to download at this link.

## 1.1.17.2 Ensure 'Do not allow preferences to be changed' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:
Computer Configuration\Policies\Administrative Templates\Mozilla\Firefox\Popups\Do
not allow preferences to be changed
Note: This Group Policy path does not exist by default. An additional Group Policy
template (firefox.admx/adml) is required - it is available to download at this link.

## 1.1.18.1 Ensure 'browser.safebrowsing.malware.enabled' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:
Computer Configuration\Policies\Administrative
Templates\Mozilla\Firefox\Preferences
(Deprecated)\browser.safebrowsing.malware.enabled
Note: This Group Policy path does not exist by default. An additional Group Policy
template (firefox.admx/adml) is required - it is available to download at this link.

## 1.1.18.2 Ensure 'browser.safebrowsing.phishing.enabled' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:
Computer Configuration\Policies\Administrative
Templates\Mozilla\Firefox\Preferences (Deprecated)\browser.safebrowsing.phishing
Note: This Group Policy path does not exist by default. An additional Group Policy
template (firefox.admx/adml) is required - it is available to download at this link.

## 1.1.18.3 Ensure 'browser.search.update' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:
Computer Configuration\Policies\Administrative
Templates\Mozilla\Firefox\Preferences (Deprecated)\browser.search.update
Note: This Group Policy path does not exist by default. An additional Group Policy
template (firefox.admx/adml) is required - it is available to download at this link.

## 1.1.18.4 Ensure 'dom.allow_scripts_to_close_windows' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:
Computer Configuration\Policies\Administrative
Templates\Mozilla\Firefox\Preferences
(Deprecated)\dom.allow_scripts_to_close_windows
Note: This Group Policy path does not exist by default. An additional Group Policy
template (firefox.admx/adml) is required - it is available to download at this link.

## 1.1.18.5 Ensure 'dom.disable_window_flip' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:
Computer Configuration\Policies\Administrative
Templates\Mozilla\Firefox\Preferences (Deprecated)\dom.disable_window_flip
Note: This Group Policy path does not exist by default. An additional Group Policy
template (firefox.admx/adml) is required - it is available to download at this link.

## 1.1.18.6 Ensure 'dom.disable_window_move_resize' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:
Computer Configuration\Policies\Administrative
Templates\Mozilla\Firefox\Preferences (Deprecated)\dom.disable_window_move_resize
Note: This Group Policy path does not exist by default. An additional Group Policy
template (firefox.admx/adml) is required - it is available to download at this link.

## 1.1.18.7 Ensure 'extensions.blocklist.enabled' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:
Computer Configuration\Policies\Administrative
Templates\Mozilla\Firefox\Preferences (Deprecated)\extensions.blocklist.enabled
Note: This Group Policy path does not exist by default. An additional Group Policy
template (firefox.admx/adml) is required - it is available to download at this link.

## 1.1.18.8 Ensure 'media.peerconnection.enabled' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:
Computer Configuration\Policies\Administrative
Templates\Mozilla\Firefox\Preferences (Deprecated)\media.peerconnection.enabled
Note: This Group Policy path does not exist by default. An additional Group Policy
template (firefox.admx/adml) is required - it is available to download at this link.

## 1.1.18.9 Ensure 'network.IDN_show_punycode' is set to 'Enabled' (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to
Enabled:
Computer Configuration\Policies\Administrative
Templates\Mozilla\Firefox\Preferences (Deprecated)\network.IDN_show_punycode
Note: This Group Policy path does not exist by default. An additional Group Policy
template (firefox.admx/adml) is required - it is available to download at this link.

## 1.1.18.10 Ensure 'security.mixed_content.block_active_content' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:
Computer Configuration\Policies\Administrative
Templates\Mozilla\Firefox\Preferences
(Deprecated)\security.mixed_content.block_active_content
Note: This Group Policy path does not exist by default. An additional Group Policy
template (firefox.admx/adml) is required - it is available to download at this link.

## 1.1.19.1 Ensure 'Connection Type' is set to 'Enabled: No Proxy' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: No Proxy:
Computer Configuration\Policies\Administrative Templates\Mozilla\Firefox\Proxy
Settings\Connection Type
Note: This Group Policy path does not exist by default. An additional Group Policy
template (firefox.admx/adml) is required - it is available to download at this link.

## 1.1.19.2 Ensure 'Do not allow proxy settings to be changed' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:
Computer Configuration\Policies\Administrative Templates\Mozilla\Firefox\Proxy
Settings\Do not allow proxy settings to be changed
Note: This Group Policy path does not exist by default. An additional Group Policy
template (firefox.admx/adml) is required - it is available to download at this link.

## 1.1.20.1 Ensure 'Search Suggestions' is set to 'Disabled' (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to
Disabled:
Computer Configuration\Policies\Administrative
Templates\Mozilla\Firefox\Search\Search Suggestions
Note: This Group Policy path does not exist by default. An additional Group Policy
template (firefox.admx/adml) is required - it is available to download at this link.

## 1.1.22.1 Ensure 'Cryptomining' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:
Computer Configuration\Policies\Administrative Templates\Mozilla\Firefox\Tracking
Protection\Cryptomining
Note: This Group Policy path does not exist by default. An additional Group Policy
template (firefox.admx/adml) is required - it is available to download at this link.

## 1.1.22.2 Ensure 'Do not allow tracking protection preferences to be changed' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:
Computer Configuration\Policies\Administrative Templates\Mozilla\Firefox\Tracking
Protection\Do not allow tracking protection preferences to be changed
Note: This Group Policy path does not exist by default. An additional Group Policy
template (firefox.admx/adml) is required - it is available to download at this link.

## 1.1.22.3 Ensure 'Email Tracking' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:
Computer Configuration\Policies\Administrative Templates\Mozilla\Firefox\Tracking
Protection\Email Tracking
Note: This Group Policy path does not exist by default. An additional Group Policy
template (firefox.admx/adml) is required - it is available to download at this link.

## 1.1.22.4 Ensure 'Enabled' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:
Computer Configuration\Policies\Administrative Templates\Mozilla\Firefox\Tracking
Protection\Enabled
Note: This Group Policy path does not exist by default. An additional Group Policy
template (firefox.admx/adml) is required - it is available to download at this link.

## 1.1.22.5 Ensure 'Fingerprinting' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:
Computer Configuration\Policies\Administrative Templates\Mozilla\Firefox\Tracking
Protection\Fingerprinting
Note: This Group Policy path does not exist by default. An additional Group Policy
template (firefox.admx/adml) is required - it is available to download at this link.

## 1.1.23.1 Ensure 'Extension Recommendations' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:
Computer Configuration\Policies\Administrative
Templates\Mozilla\Firefox\UserMessaging\Extension Recommendations
Note: This Group Policy path does not exist by default. An additional Group Policy
template (firefox.admx/adml) is required - it is available to download at this link.

## 1.1.24 Ensure 'Application Autoupdate' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:
Computer Configuration\Policies\Administrative
Templates\Mozilla\Firefox\Application Autoupdate
Note: This Group Policy path does not exist by default. An additional Group Policy
template (firefox.admx/adml) is required - it is available to download at this link.

## 1.1.25 Ensure 'Background updater' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:
Computer Configuration\Policies\Administrative Templates\Mozilla\Firefox\Background
updater
Note: This Group Policy path does not exist by default. An additional Group Policy
template (firefox.admx/adml) is required - it is available to download at this link.

## 1.1.26 Ensure 'Disable Developer Tools' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:
Computer Configuration\Policies\Administrative Templates\Mozilla\Firefox\Disable
Developer Tools
Note: This Group Policy path does not exist by default. An additional Group Policy
template (firefox.admx/adml) is required - it is available to download at this link.

## 1.1.27 Ensure 'Disable Feedback Commands' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:
Computer Configuration\Policies\Administrative Templates\Mozilla\Firefox\Disable
Feedback Commands
Note: This Group Policy path does not exist by default. An additional Group Policy
template (firefox.admx/adml) is required - it is available to download at this link.

## 1.1.28 Ensure 'Disable Firefox Accounts' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:
Computer Configuration\Policies\Administrative Templates\Mozilla\Firefox\Disable
Firefox Accounts
Note: This Group Policy path does not exist by default. An additional Group Policy
template (firefox.admx/adml) is required - it is available to download at this link.

## 1.1.29 Ensure 'Disable Firefox Studies' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:
Computer Configuration\Policies\Administrative Templates\Mozilla\Firefox\Disable
Firefox Studies
Note: This Group Policy path does not exist by default. An additional Group Policy
template (firefox.admx/adml) is required - it is available to download at this link.

## 1.1.30 Ensure 'Disable Forget Button' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
`Enabled:
Computer Configuration\Policies\Administrative Templates\Mozilla\Firefox\Disable
Forget Button
Note: This Group Policy path does not exist by default. An additional Group Policy
template (firefox.admx/adml) is required - it is available to download at this link.

## 1.1.31 Ensure 'Disable Form History' is set to 'Enabled' (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to
Disabled:
Computer Configuration\Policies\Administrative Templates\Mozilla\Firefox\Disable
Form History
Note: This Group Policy path does not exist by default. An additional Group Policy
template (firefox.admx/adml) is required - it is available to download at this link.

## 1.1.32 Ensure 'Disable Pocket' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:
Computer Configuration\Policies\Administrative Templates\Mozilla\Firefox\Disable
Pocket
Note: This Group Policy path does not exist by default. An additional Group Policy
template (firefox.admx/adml) is required - it is available to download at this link.

## 1.1.33 Ensure 'Disable Private Browsing' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:
Computer Configuration\Policies\Administrative Templates\Mozilla\Firefox\Disable
Private Browsing
Note: This Group Policy path does not exist by default. An additional Group Policy
template (firefox.admx/adml) is required - it is available to download at this link.

## 1.1.34 Ensure 'Disable System Addon Updates' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:
Computer Configuration\Policies\Administrative Templates\Mozilla\Firefox\Disable
System Addon Updates
Note: This Group Policy path does not exist by default. An additional Group Policy
template (firefox.admx/adml) is required - it is available to download at this link.

## 1.1.35 Ensure 'Disable Telemetry' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:
Computer Configuration\Policies\Administrative Templates\Mozilla\Firefox\Disable
Telemetry
Note: This Group Policy path does not exist by default. An additional Group Policy
template (firefox.admx/adml) is required - it is available to download at this link.

## 1.1.36 Ensure 'Disable Update' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:
Computer Configuration\Policies\Administrative Templates\Mozilla\Firefox\Disable
Update
Note: This Group Policy path does not exist by default. An additional Group Policy
template (firefox.admx/adml) is required - it is available to download at this link.

## 1.1.37 Ensure 'Maximum SSL version enabled' is set to 'Enabled: TLS 1.3' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:TLS 1.3:
Computer Configuration\Policies\Administrative Templates\Mozilla\Firefox\Maximum
SSL version enabled
Note: This Group Policy path does not exist by default. An additional Group Policy
template (firefox.admx/adml) is required - it is available to download at this link.

## 1.1.38 Ensure 'Minimum SSL version enabled' is set to 'Enabled: TLS 1.2' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:TLS 1.2:
Computer Configuration\Policies\Administrative Templates\Mozilla\Firefox\Minimum
SSL version enabled
Note: This Group Policy path does not exist by default. An additional Group Policy
template (firefox.admx/adml) is required - it is available to download at this link.

## 1.1.39 Ensure 'Network Prediction' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:
Computer Configuration\Policies\Administrative Templates\Mozilla\Firefox\Network
Prediction
Note: This Group Policy path does not exist by default. An additional Group Policy
template (firefox.admx/adml) is required - it is available to download at this link.

## 1.1.40 Ensure 'New Tab Page' is set to 'Disabled' (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to
Disabled:
Computer Configuration\Policies\Administrative Templates\Mozilla\Firefox\New Tab
Page
Note: This Group Policy path does not exist by default. An additional Group Policy
template (firefox.admx/adml) is required - it is available to download at this link.

## 1.1.41 Ensure 'Offer to save logins' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:
Computer Configuration\Policies\Administrative Templates\Mozilla\Firefox\Offer to
save logins
Note: This Group Policy path does not exist by default. An additional Group Policy
template (firefox.admx/adml) is required - it is available to download at this link.

## 1.1.42 Ensure 'Password Manager' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:
Computer Configuration\Policies\Administrative Templates\Mozilla\Firefox\Password
Manager
Note: This Group Policy path does not exist by default. An additional Group Policy
template (firefox.admx/adml) is required - it is available to download at this link.
