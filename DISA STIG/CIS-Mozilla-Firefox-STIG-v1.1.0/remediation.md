# Remediation steps - CIS Mozilla Firefox STIG Benchmark v1.1.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 FFOX-00-000001 The installed version of Firefox must be supported. (Manual)

Level: CAT I

Upgrade the version of the browser to an approved version by obtaining software from
the vendor or other trusted source.

## 1.2 FFOX-00-000002 Firefox must be configured to allow only TLS 1.2 or above. (Automated)

Level: CAT I

Windows group policy:
1. Open the group policy editor tool with "gpedit.msc".
2. Navigate to Policy Path: Computer Configuration\Administrative
Templates\Mozilla\Firefox
Policy Name: Minimum SSL version enabled Policy State: Enabled Policy Value:
TLS 1.2 (or TLS 1.3)
macOS "plist" file: Add the following:

```text
<key>SSLVersionMin</key>
<string>tls1.2</string>   (or <string>tls1.3</string>)
```

Linux "policies.json" file: Add the following in the policies section:

```text
"SSLVersionMin": "tls1.2"   or ("SSLVersionMin": "tls1.3")
```

## 1.3 FFOX-00-000003 Firefox must be configured to ask which certificate to present to a website when a certificate is required. (Automated)

Level: CAT II

Windows group policy:
1. Open the group policy editor tool with "gpedit.msc".
2. Navigate to Policy Path: Computer Configuration\Administrative
Templates\Mozilla\Firefox
Policy Name: Preferences Policy State: Enabled Policy Value:

```text
{
  "security.default_personal_cert": {
    "Value": "Ask Every Time",
    "Status": "locked"
  }
}
```

macOS "plist" file: Add the following:

```text
<key>Preferences</key>
<dict>
  <key>security.default_personal_cert</key>
  <dict>
    <key>Value</key>
    <string>Ask Every Time</string>
    <key>Status</key>
    <string>locked</string>
  </dict>
</dict>
```

Linux "policies.json" file: Add the following in the policies section:

```text
"Preferences": {
  "security.default_personal_cert": {
    "Value": "Ask Every Time",
    "Status": "locked"
  }
}
```

## 1.4 FFOX-00-000004 Firefox must be configured to not automatically check for updated versions of installed search plugins. (Automated)

Level: CAT II

Windows group policy:
1. Open the group policy editor tool with "gpedit.msc".
2. Navigate to Policy Path: Computer Configuration\Administrative
Templates\Mozilla\Firefox
Policy Name: Preferences Policy State: Enabled Policy Value:

```text
{
  "browser.search.update": {
    "Value": false,
    "Status": "locked"
  }
}
```

macOS "plist" file: Add the following:

```text
<key>Preferences</key>
<dict>
  <key>browser.search.update</key>
  <dict>
    <key>Value</key>
    <false/>
    <key>Status</key>
    <string>locked</string>
  </dict>
</dict>
```

Linux "policies.json" file: Add the following in the policies section:

```text
"Preferences": {
  "browser.search.update": {
    "Value": false,
    "Status": "locked"
  }
}
```

## 1.5 FFOX-00-000005 Firefox must be configured to not automatically update installed add-ons and plugins. (Automated)

Level: CAT II

Windows group policy:
1. Open the group policy editor tool with "gpedit.msc".
2. Navigate to Policy Path: Computer Configuration\Administrative
Templates\Mozilla\Firefox\Extensions
Policy Name: Extension Update Policy State: Disabled
macOS "plist" file: Add the following:

```text
<key>ExtensionUpdate</key>
<false/>
```

Linux "policies.json" file: Add the following in the policies section:

```text
"ExtensionUpdate": false
```

## 1.6 FFOX-00-000006 Firefox must be configured to not automatically execute or download MIME types that are not authorized for auto-download. (Manual)

Level: CAT II

Remove any unauthorized extensions from the auto-download list.

## 1.7 FFOX-00-000007 Firefox must be configured to disable form fill assistance. (Automated)

Level: CAT II

Windows group policy:
1. Open the group policy editor tool with "gpedit.msc".
2. Navigate to Policy Path: Computer Configuration\Administrative
Templates\Mozilla\Firefox
Policy Name: Disable Form History Policy State: Enabled
macOS "plist" file: Add the following:

```text
<key>DisableFormHistory</key>
<true/>
```

Linux "policies.json" file: Add the following in the policies section:

```text
"DisableFormHistory": true
```

## 1.8 FFOX-00-000008 Firefox must be configured to not use a password store with or without a master password. (Automated)

Level: CAT II

Windows group policy:
1. Open the group policy editor tool with "gpedit.msc".
2. Navigate to Policy Path: Computer Configuration\Administrative
Templates\Mozilla\Firefox
Policy Name: PasswordManager Policy State: Disabled
macOS "plist" file: Add the following:

```text
<key>PasswordManagerEnabled</key>
<false/>
```

Linux "policies.json" file: Add the following in the policies section:

```text
"PasswordManagerEnabled": false
```

## 1.9 FFOX-00-000009 Firefox must be configured to block pop-up windows. (Automated)

Level: CAT II

Windows group policy:
1. Open the group policy editor tool with "gpedit.msc".
2. Navigate to Policy Path: Computer Configuration\Administrative
Templates\Mozilla\Firefox\Popups
Policy Name: Block pop-ups from websites Policy State: Enabled
Policy Name: Do not allow preferences to be changed Policy State: Enabled
Optional: Policy Name: Allowed Sites Policy State: Enabled Click "Show..." and enter a
list of websites to be allowlisted.
macOS "plist" file: Add the following:

```text
<key>PopupBlocking</key>
  <dict>
    <key>Allow</key>
    <array>
      <string>http://example.mil</string>
      <string>http://example.gov</string>
    </array>
    <key>Default</key>
    <true/>
    <key>Locked</key>
    <true/>
  </dict>
```

Linux "policies.json" file: Add the following in the policies section:

```text
"PopupBlocking": {
      "Allow": ["http://example.mil/",
                "http://example.gov/"],
      "Default": true,
      "Locked": true}
```

## 1.10 FFOX-00-000010 Firefox must be configured to prevent JavaScript from moving or resizing windows. (Automated)

Level: CAT II

Windows group policy:
1. Open the group policy editor tool with "gpedit.msc".
2. Navigate to Policy Path: Computer Configuration\Administrative
Templates\Mozilla\Firefox
Policy Name: Preferences Policy State: Enabled Policy Value:

```text
{
  "dom.disable_window_move_resize": {
    "Value": true,
    "Status": "locked"
  }
}
```

macOS "plist" file: Add the following:

```text
<key>Preferences</key>
<dict>
  <key>dom.disable_window_move_resize</key>
  <dict>
    <key>Value</key>
    <true/>
    <key>Status</key>
    <string>locked</string>
  </dict>
</dict>
```

Linux "policies.json" file: Add the following in the policies section:

```text
"Preferences": {
  "dom.disable_window_move_resize": {
    "Value": true,
    "Status": "locked"
  }
}
```

## 1.11 FFOX-00-000011 Firefox must be configured to prevent JavaScript from raising or lowering windows. (Automated)

Level: CAT II

Windows group policy:
1. Open the group policy editor tool with "gpedit.msc".
2. Navigate to Policy Path: Computer Configuration\Administrative
Templates\Mozilla\Firefox
Policy Name: Preferences Policy State: Enabled Policy Value:

```text
{
  "dom.disable_window_flip": {
    "Value": true,
    "Status": "locked"
  }
}
```

macOS "plist" file: Add the following:

```text
<key>Preferences</key>
<dict>
  <key>dom.disable_window_flip</key>
  <dict>
    <key>Value</key>
    <true/>
    <key>Status</key>
    <string>locked</string>
  </dict>
</dict>
```

Linux "policies.json" file: Add the following in the policies section:

```text
"Preferences": {
  "dom.disable_window_flip": {
    "Value": true,
    "Status": "locked"
  }
}
```

## 1.12 FFOX-00-000013 Firefox must be configured to disable the installation of extensions. (Automated)

Level: CAT II

Windows group policy:
1. Open the group policy editor tool with "gpedit.msc".
2. Navigate to Policy Path: Computer Configuration\Administrative
Templates\Mozilla\Firefox\Addons
Policy Name: Allow add-on installs from websites Policy State: Disabled
macOS "plist" file: Add the following:

```text
<key>InstallAddonsPermission</key>
<false/>
```

Linux "policies.json" file: Add the following in the policies section:

```text
"InstallAddonsPermission": {
      "Default": false
}
```

## 1.13 FFOX-00-000014 Background submission of information to Mozilla must be disabled. (Automated)

Level: CAT II

Windows group policy:
1. Open the group policy editor tool with "gpedit.msc".
2. Navigate to Policy Path: Computer Configuration\Administrative
Templates\Mozilla\Firefox
Policy Name: Disable Telemetry Policy State: Enabled
macOS "plist" file: Add the following:

```text
<key>DisableTelemetry</key>
<true/>
```

Linux "policies.json" file: Add the following in the policies section:

```text
"DisableTelemetry": true
```

## 1.14 FFOX-00-000015 Firefox development tools must be disabled. (Automated)

Level: CAT III

Windows group policy:
1. Open the group policy editor tool with "gpedit.msc".
2. Navigate to Policy Path: Computer Configuration\Administrative
Templates\Mozilla\Firefox
Policy Name: Disable Developer Tools Policy State: Enabled
macOS "plist" file: Add the following:

```text
<key>DisableDeveloperTools</key>
<true/>
```

Linux "policies.json" file: Add the following in the policies section:

```text
"DisableDeveloperTools": true
```

## 1.15 FFOX-00-000016 Firefox must have the DOD root certificates installed. (Manual)

Level: CAT II

Install the DOD root certificates. Other AO-approved certificates may also be used.
Certificates designed for SIPRNet may be used as appropriate.
On Windows, import certificates from the operating system by using Certificates \>\>
Import Enterprise Roots (Certificates) via policy or Group Policy Object (GPO).

## 1.16 FFOX-00-000017 Firefox must be configured to not delete data upon shutdown. (Automated)

Level: CAT II

Windows group policy:
1. Open the group policy editor tool with "gpedit.msc".
2. Navigate to Policy Path: Computer Configuration\Administrative
Templates\Mozilla\Firefox\Clear data when browser is closed
Policy Name: Cache, Cookies, Download History, Form & Search History,
Browsing History, Active Logins, Site Preferences, Offline Website Data Policy
State: Disabled Policy Name: Locked Policy State: Enabled
macOS "plist" file: Add the following:

```text
<key>SanitizeOnShutdown</key>
<dict>
  <key>Cache</key>
  <false/>
  <key>Cookies</key>
  <false/>
  <key>Downloads</key>
  <false/>
  <key>FormData</key>
  <false/>
  <key>History</key>
  <false/>
  <key>Sessions</key>
  <false/>
  <key>SiteSettings</key>
  <false/>
  <key>OfflineApps</key>
  <false/>
  <key>Locked</key>
  <true/>
</dict>
```

Linux "policies.json" file: Add the following in the policies section:

```text
"SanitizeOnShutdown": {
  "Cache": false,
  "Cookies": false,
  "Downloads": false,
  "FormData": false,
  "History": false,
  "Sessions": false,
  "SiteSettings": false,
  "OfflineApps": false,
  "Locked": true
}
```

## 1.17 FFOX-00-000018 Firefox must prevent the user from quickly deleting data. (Automated)

Level: CAT II

Windows group policy:
1. Open the group policy editor tool with "gpedit.msc".
2. Navigate to Policy Path: Computer Configuration\Administrative
Templates\Mozilla\Firefox
Policy Name: Disable Forget Button Policy State: Enabled
macOS "plist" file: Add the following:

```text
<key>DisableForgetButton</key>
<true/>
```

Linux "policies.json" file: Add the following in the policies section:

```text
"DisableForgetButton": true
```

## 1.18 FFOX-00-000019 Firefox private browsing must be disabled. (Automated)

Level: CAT II

Windows group policy:
1. Open the group policy editor tool with "gpedit.msc".
2. Navigate to Policy Path: Computer Configuration\Administrative
Templates\Mozilla\Firefox
Policy Name: Disable Private Browsing Policy State: Enabled
macOS "plist" file: Add the following:

```text
<key>DisablePrivateBrowsing</key>
<true/>
```

Linux "policies.json" file: Add the following in the policies section:

```text
"DisablePrivateBrowsing": true
```

## 1.19 FFOX-00-000020 Firefox search suggestions must be disabled. (Automated)

Level: CAT II

Windows group policy:
1. Open the group policy editor tool with "gpedit.msc".
2. Navigate to Policy Path: Computer Configuration\Administrative
Templates\Mozilla\Firefox\Search
Policy Name: Search Suggestions Policy State: Disabled
macOS "plist" file: Add the following:

```text
<key>SearchSuggestEnabled</key>
<false/>
```

Linux "policies.json" file: Add the following in the policies section:

```text
"SearchSuggestEnabled": false
```

## 1.20 FFOX-00-000021 Firefox autoplay must be disabled. (Automated)

Level: CAT III

Windows group policy:
1. Open the group policy editor tool with "gpedit.msc".
2. Navigate to Policy Path: Computer Configuration\Administrative
Templates\Mozilla\Firefox\Permissions\Autoplay
Policy Name: Default autoplay level Policy State: Enabled Policy Value: Block
Audio and Video
macOS "plist" file: Add the following:

```text
<key>Permissions</key>
<dict>
  <key>Autoplay</key>
  <dict>
    <string>block-audio-video</string>
  </dict>
</dict>
```

Linux "policies.json" file: Add the following in the policies section:

```text
"Permissions": {
  "Autoplay": {
    "Default": "block-audio-video"
  }
}
```

## 1.21 FFOX-00-000022 Firefox network prediction must be disabled. (Automated)

Level: CAT II

Windows group policy:
1. Open the group policy editor tool with "gpedit.msc".
2. Navigate to Policy Path: Computer Configuration\Administrative
Templates\Mozilla\Firefox
Policy Name: Network Prediction Policy State: Disabled
macOS "plist" file: Add the following:

```text
<key>NetworkPrediction</key>
<false/>
```

Linux "policies.json" file: Add the following in the policies section:

```text
"NetworkPrediction": false
```

## 1.22 FFOX-00-000023 Firefox fingerprinting protection must be enabled. (Automated)

Level: CAT II

Windows group policy:
1. Open the group policy editor tool with "gpedit.msc".
2. Navigate to Policy Path: Computer Configuration\Administrative
Templates\Mozilla\Firefox\Tracking Protection
Policy Name: Fingerprinting Policy State: Enabled
macOS "plist" file: Add the following:

```text
<key>EnableTrackingProtection</key>
  <dict>
    <key>Fingerprinting</key>
 <true/>
  </dict>
```

Linux "policies.json" file: Add the following in the policies section:

```text
"EnableTrackingProtection": {
  "Fingerprinting": true
}
```

## 1.23 FFOX-00-000024 Firefox cryptomining protection must be enabled. (Automated)

Level: CAT II

Windows group policy:
1. Open the group policy editor tool with "gpedit.msc".
2. Navigate to Policy Path: Computer Configuration\Administrative
Templates\Mozilla\Firefox\Tracking Protection
Policy Name: Cryptomining Policy State: Enabled
macOS "plist" file: Add the following:

```text
<key>EnableTrackingProtection</key>
  <dict>
    <key>Cryptomining</key>
 <true/>
  </dict>
```

Linux "policies.json" file: Add the following in the policies section:

```text
"EnableTrackingProtection": {
  "Cryptomining": true
}
```

## 1.24 FFOX-00-000025 Firefox Enhanced Tracking Protection must be enabled. (Manual)

Level: CAT II

Windows group policy:
1. Open the group policy editor tool with "gpedit.msc".
2. Navigate to Policy Path: Computer Configuration\Administrative
Templates\Mozilla\Firefox
Policy Name: Preferences Policy State: Enabled Policy Value:

```text
{
  "browser.contentblocking.category": {
    "Value": "strict",
    "Status": "locked"
  }
}
```

macOS "plist" file: Add the following:

```text
<key>Preferences</key>
<dict>
  <key>browser.contentblocking.category</key>
  <dict>
    <key>Value</key>
    <string>strict</string>
    <key>Status</key>
    <string>locked</string>
  </dict>
</dict>
```

Linux "policies.json" file: Add the following in the policies section:

```text
"Preferences": {
  "browser.contentblocking.category": {
    "Value": "strict",
    "Status": "locked"
  }
}
```

## 1.25 FFOX-00-000026 Firefox extension recommendations must be disabled. (Automated)

Level: CAT II

Windows group policy:
1. Open the group policy editor tool with "gpedit.msc".
2. Navigate to Policy Path: Computer Configuration\Administrative
Templates\Mozilla\Firefox
Policy Name: Preferences Policy State: Enabled Policy Value:

```text
{
  "extensions.htmlaboutaddons.recommendations.enabled": {
    "Value": false,
    "Status": "locked"
  }
}
```

macOS "plist" file: Add the following:

```text
<key>Preferences</key>
<dict>
  <key>extensions.htmlaboutaddons.recommendations.enabled</key>
  <dict>
    <key>Value</key>
    <false/>
    <key>Status</key>
    <string>locked</string>
  </dict>
</dict>
```

Linux "policies.json" file: Add the following in the policies section:

```text
"Preferences": {
"extensions.htmlaboutaddons.recommendations.enabled": {
"Value": false,
"Status": "locked"
},
```

## 1.26 FFOX-00-000027 Firefox deprecated ciphers must be disabled. (Automated)

Level: CAT II

Windows group policy:
1. Open the group policy editor tool with "gpedit.msc".
2. Navigate to Policy Path: Computer Configuration\Administrative
Templates\Mozilla\Firefox\Disabled Ciphers
Policy Name: TLS_RSA_WITH_3DES_EDE_CBC_SHA Policy State: Enabled
macOS "plist" file: Add the following:

```text
<key>DisabledCiphers</key>
  <dict>
    <key>TLS_RSA_WITH_3DES_EDE_CBC_SHA</key>
    <true/>
  </dict>
```

Linux "policies.json" file: Add the following in the policies section:

```text
"DisabledCiphers": {
  "TLS_RSA_WITH_3DES_EDE_CBC_SHA": true
}
```

## 1.27 FFOX-00-000028 Firefox must not recommend extensions as the user is using the browser. (Automated)

Level: CAT II

Windows group policy:
1. Open the group policy editor tool with "gpedit.msc".
2. Navigate to Policy Path: Computer Configuration\Administrative
Templates\Mozilla\Firefox\User Messaging
Policy Name: Extension Recommendations Policy State: Disabled
macOS "plist" file: Add the following:

```text
<key>UserMessaging</key>
<dict>
  <key>ExtensionRecommendations</key>
  <false/>
</dict>
```

Linux "policies.json" file: Add the following in the policies section:

```text
"UserMessaging": {
  "ExtensionRecommendations": false
}
```

## 1.28 FFOX-00-000029 The Firefox New Tab page must not show Top Sites, Sponsored Top Sites, Pocket Recommendations, Sponsored Pocket Stories, Searches, Highlights, or Snippets. (Automated)

Level: CAT II

Windows group policy:
1. Open the group policy editor tool with "gpedit.msc".
2. Navigate to Policy Path: Computer Configuration\Administrative
Templates\Mozilla\Firefox
• Policy Name: Customize Firefox Home
• Policy State: Enabled
• Policy Value: Uncheck "Search"
• Policy Value: Uncheck "Top Sites"
• Policy Value: Uncheck "Sponsored Top Sites"
• Policy Value: Uncheck "Recommended by Pocket"
• Policy Value: Uncheck "Sponsored Pocket Stories"
• Policy Value: Uncheck "Download History"
• Policy Value: Uncheck "Snippets"
• Policy Value: Check "Do not allow settings to be changed"
macOS "plist" file: Add the following:

```text
<key>FirefoxHome</key>
<dict>
<key>Search</key>
  <false/>
<key>TopSites</key>
  <false/>
<key>SponsoredTopSites</key>
  <false/>
<key>Pocket</key>
  <false/>
<key>SponsoredPocket</key>
  <false/>
<key>Highlights</key>
  <false/>
<key>Snippets</key>
  <false/>
<key>Locked</key>
  <true/>
</dict>
```

Linux "policies.json" file: Add the following in the policies section:

```text
"FirefoxHome": {
  "Search": false,
  "TopSites": false,
  "SponsoredTopSites": false,
  "Pocket": false,
  "SponsoredPocket": false,
  "Highlights": false,
  "Snippets": false,
  "locked": true
}
```

## 1.29 FFOX-00-000033 Firefox must be configured so that DNS over HTTPS is disabled. (Automated)

Level: CAT II

Windows group policy:
1. Open the group policy editor tool with "gpedit.msc".
2. Navigate to Policy Path: Computer Configuration\Administrative
Templates\Mozilla\Firefox\DNS Over HTTPS
Policy Name: Enabled Policy State: Disabled
macOS "plist" file:

```text
<key>DNSOverHTTPS</key>
  <dict>
    <key>Enabled</key>
    <false/>
```

Linux "policies.json" file: Add the following in the policies section:

```text
"DNSOverHTTPS": {"Enabled": false}
```

## 1.30 FFOX-00-000034 Firefox accounts must be disabled. (Automated)

Level: CAT II

Windows group policy:
1. Open the group policy editor tool with "gpedit.msc".
2. Navigate to Policy Path: Computer Configuration\Administrative
Templates\Mozilla\Firefox
Policy Name: Disable Firefox Accounts Policy State: Enabled
macOS "plist" file:

```text
<key>DisableFirefoxAccounts</key>
  <true/>
```

Linux "policies.json" file: Add the following in the policies section:

```text
"DisableFirefoxAccounts": true
```

## 1.31 FFOX-00-000036 Firefox feedback reporting must be disabled. (Automated)

Level: CAT II

Windows group policy:
1. Open the group policy editor tool with "gpedit.msc".
2. Navigate to Policy Path: Computer Configuration\Administrative
Templates\Mozilla\Firefox
Policy Name: Disable Feedback Commands Policy State: Enabled
macOS "plist" file:

```text
<key>DisableFeedbackCommands</key>
  <true/>
```

Linux "policies.json" file: Add the following in the policies section:

```text
"DisableFeedbackCommands": true
```

## 1.32 FFOX-00-000037 Firefox encrypted media extensions must be disabled. (Automated)

Level: CAT II

Windows group policy:
1. Open the group policy editor tool with "gpedit.msc".
2. Navigate to Policy Path: Computer Configuration\Administrative
Templates\Mozilla\Firefox\Encrypted Media Extensions
Policy Name: Enable Encrypted Media Extensions Policy State: Disabled Policy
Name: Lock Encrypted Media Extensions Policy State: Enabled
macOS "plist" file:

```text
<key>EncryptedMediaExtensions</key>
  <dict>
    <key>Enabled</key>
    <false/>
    <key>Locked</key>
    <true/>
```

Linux "policies.json" file: Add the following in the policies section:

```text
"EncryptedMediaExtensions": {
  "Enabled": false,
  "Locked": true
}
```

## 1.33 FFOX-00-000038 Pocket must be disabled. (Automated)

Level: CAT II

Windows group policy:
1. Open the group policy editor tool with "gpedit.msc".
2. Navigate to Policy Path: Computer Configuration\Administrative
Templates\Mozilla\Firefox
Policy Name: Disable Pocket Policy State: Enabled
macOS "plist" file:

```text
<key>DisablePocket</key>
 <true/>
```

Linux "policies.json" file: Add the following in the policies section:

```text
"DisablePocket": true
```

## 1.34 FFOX-00-000039 Firefox Studies must be disabled. (Automated)

Level: CAT II

Windows group policy:
1. Open the group policy editor tool with "gpedit.msc".
2. Navigate to Policy Path: Computer Configuration\Administrative
Templates\Mozilla\Firefox
Policy Name: Disable Firefox Studies Policy State: Enabled
macOS "plist" file:

```text
<key>DisableFirefoxStudies</key>
 <true/>
```

Linux "policies.json" file: Add the following in the policies section:

```text
"DisableFirefoxStudies": true
```
