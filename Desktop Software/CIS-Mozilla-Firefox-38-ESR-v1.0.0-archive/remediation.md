# Remediation steps - CIS Mozilla Firefox 38 ESR Benchmark v1.0.0 (archived)

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 Create local-settings.js file (Scored)

Level: L1

Perform the following procedure:
1. Navigate to the defaults/pref directory inside the Firefox installation directory
and create a file called local-settings.js.
2. Include the following lines in local-settings.js:
pref("general.config.obscure_value", 0);
pref("general.config.filename", "mozilla.cfg");

## 1.2 Set permissions on local-settings.js (Scored)

Level: L1

Deny non-administrators the ability to write to local-settings.js.

## 1.3 Create mozilla.cfg file (Scored)

Level: L1

Perform the following procedure:
1. Navigate to the Firefox installation directory and create a file called mozilla.cfg.
2. The first line of the file must be a comment:

```text
//
```

## 1.4 Set permissions on mozilla.cfg (Scored)

Level: L1

Deny non-administrators the ability to write to mozilla.cfg.

## 1.5 Protect Firefox Binaries (Not Scored)

Level: L1

Install Firefox into a shared location that can be accessed by users but modified only by
Administrators.

## 2.1 Enable Automatic Updates (Scored)

Level: L1

Perform the following procedure:
1. Open the mozilla.cfg file in the installation directory with a text editor
2. Add the following lines to mozilla.cfg:

```text
lockPref("app.update.enabled", true);
lockPref("app.update.auto", true);
lockPref("app.update.staging.enabled", true);
```

## 2.2 Enable Auto-Notification of Outdated Plugins (Scored)

Level: L1

Perform the following procedure:
1. Open the mozilla.cfg file in the installation directory with a text editor
2. Add the following lines to mozilla.cfg:

```text
lockPref("plugins.update.notifyUser", true);
```

## 2.3 Enable Information Bar for Outdated Plugins (Scored)

Level: L1

Perform the following procedure:
1. Open the mozilla.cfg file in the installation directory with a text editor
2. Add the following lines to mozilla.cfg:

```text
lockPref("plugins.hide_infobar_for_outdated_plugin", false);
```

## 2.4 Set Update Interval Time Checks (Scored)

Level: L1

Perform the following procedure:
1. Open the mozilla.cfg file in the installation directory with a text editor
2. Add the following lines to mozilla.cfg:

```text
lockPref("app.update.interval", 43200);
```

## 2.5 Set Update Wait Time Prompt (Scored)

Level: L1

Perform the following procedure:
1. Open the mozilla.cfg file in the installation directory with a text editor
2. Add the following lines to mozilla.cfg:

```text
lockPref("app.update.promptWaitTime", 172800);
```

## 2.6 Ensure Update-related UI Components are Displayed (Scored)

Level: L1

Perform the following procedure:
1. Open the mozilla.cfg file in the installation directory with a text editor
2. Add the following lines to mozilla.cfg:

```text
lockPref("app.update.silent", false);
```

## 2.7 Set Search Provider Update Behavior (Scored)

Level: L1

Perform the following procedure:
1. Open the mozilla.cfg file in the installation directory with a text editor
2. Add the following lines to mozilla.cfg:

```text
lockPref("browser.search.update", true);
```

## 3.1 Validate Proxy Settings (Not Scored)

Level: L1

Perform the following procedure:
1. Drop down the Firefox menu
2. Click on Options
3. Select Options from the list
4. Click on the Advanced Button in the Options window
5. Click on Network Tab
6. Click on Settings Button
7. Ensure that the proxy listed (if any) is the one configured and approved by the
enterprise.

## 3.2 Do Not Send Cross SSL/TLS Referrer Header (Scored)

Level: L2

Perform the following procedure:
1. Open the mozilla.cfg file in the installation directory with a text editor
2. Add the following lines to mozilla.cfg:

```text
lockPref("network.http.sendSecureXSiteReferrer", false);
```

## 3.3 Disable NTLM v1 (Scored)

Level: L1

Perform the following procedure:
1. Open the mozilla.cfg file in the installation directory with a text editor
2. Add the following lines to mozilla.cfg:

```text
lockPref("network.auth.force-generic-ntlm-v1", false);
```

## 3.4 Enable Warning For "Phishy" URLs (Scored)

Level: L1

Perform the following procedure:
1. Open the mozilla.cfg file in the installation directory with a text editor
2. Add the following lines to mozilla.cfg:

```text
lockPref("network.http.phishy-userpass-length", 1);
```

## 3.5 Enable IDN Show Punycode (Scored)

Level: L2

Perform the following procedure:
1. Open the mozilla.cfg file in the installation directory with a text editor
2. Add the following lines to mozilla.cfg:

```text
lockPref("network.IDN_show_punycode", true);
```

## 3.6 Set File URI Origin Policy (Scored)

Level: L1

Perform the following procedure:
1. Open the mozilla.cfg file in the installation directory with a text editor
2. Add the following lines to mozilla.cfg:

```text
lockPref("security.fileuri.strict_origin_policy", true)
```

## 3.7 Disable Cloud Sync (Scored)

Level: L1

Perform the following procedure:
1. Open the mozilla.cfg file in the installation directory with a text editor
2. Add the following lines to mozilla.cfg:

```text
lockPref("services.sync.enabled", false);
```

## 3.8 Disable WebRTC (Scored)

Level: L1

Perform the following procedure:
1. Open the mozilla.cfg file in the installation directory with a text editor
2. Add the following lines to mozilla.cfg:

```text
lockPref("media.peerconnection.enabled", false); lockPref("media.peerconnection.use_document_iceservers", false);
```

## 4.1 Set SSL Override Behavior (Scored)

Level: L2

Perform the following procedure:
1. Open the mozilla.cfg file in the installation directory with a text editor
2. Add the following lines to mozilla.cfg:

```text
lockPref("browser.ssl_override_behavior", 0);
```

## 4.2 Set Security TLS Version Maximum (Scored)

Level: L1

Perform the following procedure:
1. Open the mozilla.cfg file in the installation directory with a text editor
2. Add the following lines to mozilla.cfg:

```text
lockPref("security.tls.version.max", 3)
```

## 4.3 Set Security TLS Version Minimum (Scored)

Level: L1

Perform the following procedure:
1. Open the mozilla.cfg file in the installation directory with a text editor
2. Add the following lines to mozilla.cfg:

```text
lockPref("security.tls.version.min", 1)
```

## 4.4 Set OCSP Use Policy (Scored)

Level: L2

Perform the following procedure:
1. Open the mozilla.cfg file in the installation directory with a text editor
2. Add the following lines to mozilla.cfg:

```text
lockPref("security.OCSP.enabled", 1)
```

## 4.5 Block Mixed Active Content (Scored)

Level: L1

Perform the following procedure:
1. Open the mozilla.cfg file in the installation directory with a text editor
2. Add the following lines to mozilla.cfg:

```text
lockPref("security.mixed_content.block_active_content", true)
```

## 4.6 Set OCSP Response Policy (Scored)

Level: L2

Perform the following procedure:
1. Open the mozilla.cfg file in the installation directory with a text editor
2. Add the following lines to mozilla.cfg:

```text
lockPref("security.ocsp.require", true);
```

## 5.1 Disallow JavaScript's Ability to Change the Status Bar Text (Scored)

Level: L1

Perform the following procedure:
1. Open the mozilla.cfg file in the installation directory with a text editor
2. Add the following lines to mozilla.cfg:

```text
lockPref("dom.disable_window_status_change", true);
```

## 5.2 Disable Scripting of Plugins by JavaScript (Scored)

Level: L1

Perform the following procedure:
1. Open the mozilla.cfg file in the installation directory with a text editor
2. Add the following lines to mozilla.cfg:

```text
lockPref("security.xpconnect.plugin.unrestricted", false);
```

## 5.3 Disallow JavaScript's Ability to Hide the Address Bar (Scored)

Level: L1

Perform the following procedure:
1. Open the mozilla.cfg file in the installation directory with a text editor
2. Add the following lines to mozilla.cfg:

```text
lockPref("dom.disable_window_open_feature.location", true);
```

## 5.4 Disallow JavaScript's Ability to Hide the Status Bar (Scored)

Level: L1

Perform the following procedure:
1. Open the mozilla.cfg file in the installation directory with a text editor
2. Add the following lines to mozilla.cfg:

```text
lockPref("dom.disable_window_open_feature.status", true);
```

## 5.5 Disable Closing of Windows via Scripts (Scored)

Level: L1

Perform the following procedure:
1. Open the mozilla.cfg file in the installation directory with a text editor
2. Add the following lines to mozilla.cfg:

```text
lockPref("dom.allow_scripts_to_close_windows", false);
```

## 5.6 Block Pop-up Windows (Scored)

Level: L1

Perform the following procedure:
1. Open the mozilla.cfg file in the installation directory with a text editor
2. Add the following lines to mozilla.cfg:

```text
lockPref("privacy.popups.policy", 1);
```

## 5.7 Disable Displaying JavaScript in History URLs (Scored)

Level: L1

Perform the following procedure:
1. Open the mozilla.cfg file in the installation directory with a text editor
2. Add the following lines to mozilla.cfg:

```text
lockPref("browser.urlbar.filter.javascript", true);
```

## 6.1 Disallow Credential Storage (Scored)

Level: L1

Perform the following procedure:
1. Open the mozilla.cfg file in the installation directory with a text editor
2. Add the following lines to mozilla.cfg:

```text
lockPref("signon.rememberSignons", false);
```

## 6.2 Do Not Accept Third Party Cookies (Scored)

Level: L1

Perform the following procedure:
1. Open the mozilla.cfg file in the installation directory with a text editor
2. Add the following lines to mozilla.cfg:

```text
lockPref("network.cookie.cookieBehavior", 1);
```

## 6.3 Tracking Protection (Scored)

Level: L1

Perform the following procedure:
1. Open the mozilla.cfg file in the installation directory with a text editor
2. Add the following lines to mozilla.cfg:
lockPref("privacy.donottrackheader.enabled", true);
lockPref("privacy.donottrackheader.value", 1);
lockPref("privacy.trackingprotection.enabled ", true);
lockPref("privacy.trackingprotection.pbmode", true);

## 6.4 Set Delay for Enabling Security Sensitive Dialog Boxes (Scored)

Level: L1

Perform the following procedure:
1. Open the mozilla.cfg file in the installation directory with a text editor
2. Add the following lines to mozilla.cfg:

```text
lockPref("security.dialog_enable_delay", 2000);
```

## 6.5 Disable Geolocation Serivces (Scored)

Level: L1

Perform the following procedure:
1. Open the mozilla.cfg file in the installation directory with a text editor
2. Add the following lines to mozilla.cfg:

```text
lockPref("geo.enabled", false);
```

## 7.1 Secure Application Plug-ins (Scored)

Level: L1

Perform the following procedure:
1. Open the mozilla.cfg file in the installation directory with a text editor
2. Add the following lines to mozilla.cfg:

```text
lockPref("browser.helperApps.alwaysAsk.force", true);
```

## 7.2 Disabling Auto-Install of Add-ons (Scored)

Level: L1

Perform the following procedure:
1. Open the mozilla.cfg file in the installation directory with a text editor
2. Add the following lines to mozilla.cfg:

```text
lockPref("xpinstall.whitelist.required", true);
```

## 7.3 Enable Extension Block List (Scored)

Level: L1

Perform the following procedure:
1. Open the mozilla.cfg file in the installation directory with a text editor
2. Add the following lines to mozilla.cfg:

```text
lockPref("extensions.blocklist.enabled", true);
```

## 7.4 Set Extension Block List Interval (Scored)

Level: L1

Perform the following procedure:
1. Open the mozilla.cfg file in the installation directory with a text editor
2. Add the following lines to mozilla.cfg:

```text
lockPref("extensions.blocklist.interval", 86400);
```

## 7.5 Enable Warning for External Protocol Handler (Scored)

Level: L1

Perform the following procedure:
1. Open the mozilla.cfg file in the installation directory with a text editor
2. Add the following lines to mozilla.cfg:

```text
lockPref("network.protocol-handler.warn-external-default", true);
```

## 7.6 Disable Popups Initiated by Plugins (Scored)

Level: L1

Perform the following procedure:
1. Open the mozilla.cfg file in the installation directory with a text editor
2. Add the following lines to mozilla.cfg:

```text
lockPref("privacy.popups.disable_from_plugins", 2)
```

## 7.7 Enable Extension Auto Update (Scored)

Level: L1

Perform the following procedure:
1. Open the mozilla.cfg file in the installation directory with a text editor
2. Add the following lines to mozilla.cfg:

```text
lockPref("extensions.update.autoUpdateDefault", true)
```

## 7.8 Enable Extension Update (Scored)

Level: L1

Perform the following procedure:
1. Open the mozilla.cfg file in the installation directory with a text editor
2. Add the following lines to mozilla.cfg:

```text
lockPref("extensions.update.enabled", true)
```

## 7.9 Set Extension Update Interval Time Checks (Scored)

Level: L1

Perform the following procedure:
1. Open the mozilla.cfg file in the installation directory with a text editor
2. Add the following lines to mozilla.cfg:

```text
lockPref("extensions.update.interval", 86400)
```

## 8.1 Enable Virus Scanning for Downloads (Scored)

Level: L1

Perform the following procedure:
1. Open the mozilla.cfg file in the installation directory with a text editor
2. Add the following lines to mozilla.cfg:

```text
lockPref("browser.download.manager.scanWhenDone", true);
```

## 8.2 Disable JAR from Opening Unsafe File Types (Scored)

Level: L1

Perform the following procedure:
1. Open the mozilla.cfg file in the installation directory with a text editor
2. Add the following lines to mozilla.cfg:

```text
lockPref("network.jar.open-unsafe-types", false);
```

## 8.3 Block Reported Web Forgeries (Scored)

Level: L1

Perform the following procedure:
1. Open the mozilla.cfg file in the installation directory with a text editor
2. Add the following lines to mozilla.cfg:

```text
lockPref("browser.safebrowsing.enabled", true);
```

## 8.4 Block Reported Attack Sites (Scored)

Level: L1

Perform the following procedure:
1. Open the mozilla.cfg file in the installation directory with a text editor
2. Add the following lines to mozilla.cfg:

```text
lockPref("browser.safebrowsing.malware.enabled", true);
```
