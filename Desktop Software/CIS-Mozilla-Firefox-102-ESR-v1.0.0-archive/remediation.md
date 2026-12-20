# Remediation steps - CIS Mozilla Firefox 102 ESR Benchmark v1.0.0 (archived)

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 Create local-settings.js file (Automated)

Level: L1

Perform the following procedure:
1. Navigate to the defaults/pref directory inside the Firefox installation directory
and create a file called local-settings.js.
2. Include the following lines in local-settings.js:

```text
pref("general.config.obscure_value", 0);
pref("general.config.filename", "mozilla.cfg");
```

## 1.2 Create mozilla.cfg file (Automated)

Level: L1

Perform the following procedure:
1. Navigate to the Firefox installation directory and create a file called mozilla.cfg.
2. The first line of the file must be a comment:

```text
//
```

## 1.3 Protect Firefox Binaries (Manual)

Level: L1

Install Firefox into a shared location that can be accessed by users but modified only by
Administrators.

## 1.4 Set permissions on local-settings.js (Automated)

Level: L1

Deny non-administrators the ability to write to local-settings.js.

## 1.5 Set permissions on mozilla.cfg (Automated)

Level: L1

Deny non-administrators the ability to write to mozilla.cfg.

## 2.1 Enable Automatic Updates (Automated)

Level: L1

To establish the recommended configuration, set the following values to true:
• app.update.enabled
• app.update.auto
• app.update.staging.enabled
1. Type about:config in the address bar
2. Type app.update.enabled in the filter
3. Configure the setting as prescribed.
4. Type app.update.auto in the filter
5. Configure the setting as prescribed.
6. Type app.update.staging.enabled in the filter
7. Configure the setting as prescribed.
OR
1. Open the mozilla.cfg file in the installation directory with a text editor
2. Add the following lines to mozilla.cfg:

```text
lockPref("app.update.enabled", true);
lockPref("app.update.auto", true);
lockPref("app.update.staging.enabled", true);
```

## 2.2 Set Search Provider Update Behavior (Automated)

Level: L1

To establish the recommended configuration, set browser.search.update to true:
1. Type about:config in the address bar
2. Type browser.search.update in the filter
3. Configure the setting as prescribed.
OR
1. Open the mozilla.cfg file in the installation directory with a text editor
2. Add the following lines to mozilla.cfg:

```text
lockPref("browser.search.update", true);
```

## 2.3 Set Update Interval Time Checks (Automated)

Level: L1

To establish the recommended configuration, set app.update.interval to 43200:
1. Type about:config in the address bar
2. Type app.update.interval in the filter
3. Configure the setting as prescribed.
OR
1. Open the mozilla.cfg file in the installation directory with a text editor
2. Add the following lines to mozilla.cfg:

```text
lockPref("app.update.interval", 43200);
```

## 2.4 Set Update Wait Time Prompt (Automated)

Level: L1

To establish the recommended configuration, set app.update.promptWaitTime to
172800:
1. Type about:config in the address bar
2. Type app.update.promptWaitTime in the filter
3. Configure the setting as prescribed.
OR
1. Open the mozilla.cfg file in the installation directory with a text editor
2. Add the following lines to mozilla.cfg:

```text
lockPref("app.update.promptWaitTime", 172800);
```

## 3.1 Disable Network Prefetch (Manual)

Level: L1

To establish the recommended configuration, set Network.dns.disablePrefetch to
true:
1. Type about:config in the address bar
2. Type Network.dns.disablePrefetch in the filter
3. Ensure the setting is set as prescribed.
OR
1. Open the mozilla.cfg file in the installation directory with a text editor
2. Add the following lines to mozilla.cfg:

```text
lockPref("Network.dns.disablePrefetch", true);
```

## 3.2 Disable NTLM v1 (Automated)

Level: L1

To establish the recommended configuration, set network.auth.force-generic-ntlm-v1
to false:
1. Type about:config in the address bar
2. Type network.auth.force-generic-ntlm-v1 in the filter
3. Configure the setting as prescribed.
OR
1. Open the mozilla.cfg file in the installation directory with a text editor
2. Add the following lines to mozilla.cfg:

```text
lockPref("network.auth.force-generic-ntlm-v1", false)
```

## 3.3 Disable WebRTC (Automated)

Level: L1

To establish the recommended configuration, set the following values to false:
• media.peerconnection
• media.peerconnection.use_document_iceservers
1. Type about:config in the address bar
2. Type media.peerconnection in the filter
3. Ensure the setting is set as prescribed.
4. Type media.peerconnection.use_document_iceservers in the filter
5. Ensure the setting is set as prescribed.
OR
1. Open the mozilla.cfg file in the installation directory with a text editor
2. Add the following lines to mozilla.cfg:

```text
lockPref("media.peerconnection.enabled", false); lockPref("media.peerconnection.use_document_iceservers", false);
```

## 3.4 Enable IDN Show Punycode (Automated)

Level: L2

To establish the recommended configuration, set network.IDN_show_punycode to true:
1. Type about:config in the address bar
2. Type network.IDN_show_punycode in the filter
3. Configure the setting as prescribed.
OR
1. Open the mozilla.cfg file in the installation directory with a text editor
2. Add the following lines to mozilla.cfg:

```text
lockPref("network.IDN_show_punycode", true);
```

## 3.5 Set File URI Origin Policy (Automated)

Level: L1

To establish the recommended configuration, set
security.fileuri.strict_origin_policy to true:
1. Type about:config in the address bar
2. Type security.fileuri.strict_origin_policy in the filter
3. Configure the setting as prescribed.
OR
1. Open the mozilla.cfg file in the installation directory with a text editor
2. Add the following lines to mozilla.cfg:

```text
lockPref("security.fileuri.strict_origin_policy", true);
```

## 3.6 Validate Proxy Settings (Manual)

Level: L1

Perform the following procedure:
1. Drop down the Firefox menu
2. Click on Settings
3. Scroll down to the Network Settings section
4. Click on Settings Button
5. Ensure that the proxy listed (if any) is the one configured and approved by the
enterprise.

## 4.1 Block Mixed Active Content (Automated)

Level: L1

To establish the recommended configuration, set
security.mixed_content.block_active_content to true:
1. Type about:config in the address bar
2. Type security.mixed_content.block_active_content in the filter
3. Ensure the setting is set as prescribed.
OR
1. Open the mozilla.cfg file in the installation directory with a text editor
2. Add the following lines to mozilla.cfg:

```text
lockPref("security.mixed_content.block_active_content", true);
```

## 4.2 Set OCSP Response Policy (Automated)

Level: L2

To establish the recommended configuration, set security.ocsp.require to true:
1. Type about:config in the address bar
2. Type security.ocsp.require in the filter
3. Ensure the setting is set as prescribed.
OR
1. Open the mozilla.cfg file in the installation directory with a text editor
2. Add the following lines to mozilla.cfg:

```text
lockPref("security.ocsp.require", true);
```

## 4.3 Set OCSP Use Policy (Automated)

Level: L2

To establish the recommended configuration, set security.OCSP.enabled to 1:
1. Type about:config in the address bar
2. Type security.OCSP.enabled in the filter
3. Ensure the setting is set as prescribed.
OR
1. Open the mozilla.cfg file in the installation directory with a text editor
2. Add the following lines to mozilla.cfg:

```text
lockPref("security.OCSP.enabled", 1);
```

Note: Configuring this setting to 2 also conforms with this benchmark.

## 4.4 Set Security TLS Version Maximum (Automated)

Level: L1

To establish the recommended configuration, set security.tls.version.max to 3:
1. Type about:config in the address bar
2. Type security.tls.version.max in the filter
3. Ensure the setting is set as prescribed.
OR
1. Open the mozilla.cfg file in the installation directory with a text editor
2. Add the following lines to mozilla.cfg:

```text
lockPref("security.tls.version.max", 3);
```

## 4.5 Set Security TLS Version Minimum (Automated)

Level: L1

To establish the recommended configuration, set security.tls.version.min to 3:
1. Type about:config in the address bar
2. Type security.tls.version.min in the filter
3. Ensure the setting is set as prescribed.
OR
1. Open the mozilla.cfg file in the installation directory with a text editor
2. Add the following lines to mozilla.cfg:

```text
lockPref("security.tls.version.min", 3);
```

## 4.6 Set SSL Override Behavior (Automated)

Level: L2

To establish the recommended configuration, set browser.ssl_override_behavior to 0:
1. Type about:config in the address bar
2. Type browser.ssl_override_behavior in the filter
3. Ensure the setting is set as prescribed.
OR
1. Open the mozilla.cfg file in the installation directory with a text editor
2. Add the following lines to mozilla.cfg:

```text
lockPref("browser.ssl_override_behavior", 0);
```

## 5.1 Block Pop-up Windows (Automated)

Level: L1

To establish the recommended configuration, set privacy.popups.policy to 1:
1. Type about:config in the address bar
2. Type privacy.popups.policy in the filter
3. Ensure the setting is set as prescribed.
OR
1. Open the mozilla.cfg file in the installation directory with a text editor
2. Add the following lines to mozilla.cfg:

```text
lockPref("privacy.popups.policy", 1);
```

## 5.2 Disable Closing of Windows via Scripts (Automated)

Level: L1

To establish the recommended configuration, set dom.allow_scripts_to_close_windows
to false:
1. Type about:config in the address bar
2. Type dom.allow_scripts_to_close_windows in the filter
3. Ensure the setting is set as prescribed.
OR
1. Open the mozilla.cfg file in the installation directory with a text editor
2. Add the following lines to mozilla.cfg:

```text
lockPref("dom.allow_scripts_to_close_windows", false);
```

## 5.3 Disable Displaying JavaScript in History URLs (Automated)

Level: L1

To establish the recommended configuration, set browser.urlbar.filter.javascript
to true:
1. Type about:config in the address bar
2. Type browser.urlbar.filter.javascript in the filter
3. Ensure the setting is set as prescribed.
OR
1. Open the mozilla.cfg file in the installation directory with a text editor
2. Add the following lines to mozilla.cfg:

```text
lockPref("browser.urlbar.filter.javascript", true);
```

## 5.4 Disable Moving or Resizing of Windows via Scripts (Manual)

Level: L1

To establish the recommended configuration, set dom.disable_window_move_resize to
true:
1. Type about:config in the address bar
2. Type dom.disable_window_move_resize in the filter
3. Ensure the setting is set as prescribed.
OR
1. Open the mozilla.cfg file in the installation directory with a text editor
2. Add the following lines to mozilla.cfg:

```text
lockPref("dom.disable_window_move_resize", true);
```

## 5.5 Disable Raising or Lowering of Windows via Scripts (Manual)

Level: L1

To establish the recommended configuration, set dom.disable_window_flip to true:
1. Type about:config in the address bar
2. Type dom.disable_window_flip in the filter
3. Ensure the setting is set as prescribed.
OR
1. Open the mozilla.cfg file in the installation directory with a text editor
2. Add the following lines to mozilla.cfg:

```text
lockPref("dom.disable_window_flip", true);
```

## 6.1 Configure New Tab Page (Manual)

Level: L2

To establish the recommended configuration, set the following values to false:
• browser.urlbar.suggest.history
• browser.newtabpage.activity-stream.feeds.topsites
• browser.newtabpage.activity-stream.feeds.snippets
• browser.newtabpage.activity-stream.feeds.section.topstories
• browser.newtabpage.activity-stream.section.highlights.includePocket
• browser.newtabpage.activity-stream.feeds.section.highlights
1. Type about:config in the address bar
2. Type browser.urlbar.suggest.history in the filter
3. Configure the setting as prescribed.
4. Type browser.newtabpage.activity-stream.feeds.topsites in the filter
5. Configure the setting as prescribed.
6. Type browser.newtabpage.activity-stream.feeds.snippets in the filter
7. Configure the setting as prescribed.
8. Type browser.newtabpage.activity-stream.feeds.section.topstories in the
filter
9. Configure the setting as prescribed.
10. Type browser.newtabpage.activity-
stream.section.highlights.includePocket in the filter
11. Configure the setting as prescribed.
12. Type browser.newtabpage.activity-stream.feeds.section.highlights in the
filter
13. Configure the setting as prescribed.
OR
1. Open the mozilla.cfg file in the installation directory with a text editor
2. Add the following lines to mozilla.cfg:

```text
lockPref("browser.urlbar.suggest.history", false); lockPref("browser.newtabpage.activity-stream.feeds.topsites", false); lockPref("browser.newtabpage.activity-stream.feeds.snippets", false); lockPref("browser.newtabpage.activity-stream.feeds.section.topstories", false);
lockPref("browser.newtabpage.activity-stream.section.highlights.includePocket", false); lockPref("browser.newtabpage.activity-stream.feeds.section.highlights", false);
```

## 6.2 Disabled Browser Sign-ins (Manual)

Level: L1

To establish the recommended configuration, set identity.fxaccounts.enabled to
false:
1. Type about:config in the address bar
2. Type identity.fxaccounts.enabled in the filter
3. Ensure the setting is set as prescribed.
OR
1. Open the mozilla.cfg file in the installation directory with a text editor
2. Add the following lines to mozilla.cfg:

```text
lockPref("identity.fxaccounts.enabled", false);
```

## 6.3 Disable Firefox Shield Studies (Manual)

Level: L1

To establish the recommended configuration, set app.shield.optoutstudies.enabled
to true:
1. Type about:config in the address bar
2. Type app.shield.optoutstudies.enabled in the filter
3. Configure the setting as prescribed.
OR
1. Open the mozilla.cfg file in the installation directory with a text editor
2. Add the following lines to mozilla.cfg:

```text
lockPref("app.shield.optoutstudies.enabled", true)
```

## 6.4 Disable Form Fill Assistance (Manual)

Level: L2

To establish the recommended configuration, set browser.formfill.enable to false:
1. Type about:config in the address bar
2. Type browser.formfill.enable in the filter
3. Ensure the setting is set as prescribed.
OR
1. Open the mozilla.cfg file in the installation directory with a text editor
2. Add the following lines to mozilla.cfg:

```text
lockPref("browser.formfill.enable", false);
```

## 6.5 Disable Geolocation Serivces (Automated)

Level: L1

To establish the recommended configuration, set geo.enabled to false:
1. Type about:config in the address bar
2. Type geo.enabled in the filter
3. Ensure the setting is set as prescribed.
OR
1. Open the mozilla.cfg file in the installation directory with a text editor
2. Add the following lines to mozilla.cfg:

```text
lockPref("geo.enabled", false);
```

## 6.6 Disable Pocket (Manual)

Level: L1

To establish the recommended configuration, set extensions.pocket.enabled to false:
1. Type about:config in the address bar
2. Type extensions.pocket.enabled in the filter
3. Configure the setting as prescribed.
OR
1. Open the mozilla.cfg file in the installation directory with a text editor
2. Add the following lines to mozilla.cfg:

```text
lockPref("extensions.pocket.enabled", false)
```

## 6.7 Disable Sending Data (Manual)

Level: L1

To establish the recommended configuration, set app.normandy.enabled to false:
1. Type about:config in the address bar
2. Type app.normandy.enabled in the filter
3. Ensure the setting is set as prescribed.
OR
1. Open the mozilla.cfg file in the installation directory with a text editor
2. Add the following lines to mozilla.cfg:

```text
lockPref("app.normandy.enabled", false);
```

## 6.8 Disallow Credential Storage (Automated)

Level: L1

To establish the recommended configuration, set signon.rememberSignons to false:
1. Type about:config in the address bar
2. Type signon.rememberSignons in the filter
3. Ensure the setting is set as prescribed.
OR
1. Open the mozilla.cfg file in the installation directory with a text editor
2. Add the following lines to mozilla.cfg:

```text
lockPref("signon.rememberSignons", false);
```

## 6.9 Do Not Accept Third Party Cookies (Automated)

Level: L1

To establish the recommended configuration, set network.cookie.cookieBehavior to 1:
1. Type about:config in the address bar
2. Type network.cookie.cookieBehavior in the filter
3. Ensure the setting is set as prescribed.
OR
1. Open the mozilla.cfg file in the installation directory with a text editor
2. Add the following lines to mozilla.cfg:

```text
lockPref("network.cookie.cookieBehavior", 1);
```

## 6.10 Enable Enhanced Tracking Protection (Manual)

Level: L1

To establish the recommended configuration, set browser.contentblocking.category
to true:
1. Type about:config in the address bar
2. Type browser.contentblocking.category in the filter
3. Ensure the setting is set as prescribed.
OR
1. Open the mozilla.cfg file in the installation directory with a text editor
2. Add the following lines to mozilla.cfg:

```text
lockPref("browser.contentblocking.category", true);
```

## 6.11 Enable Tracking Protection (Automated)

Level: L1

To establish the recommended configuration, set the following values to true:
• privacy.donottrackheader.enabled
• privacy.trackingprotection.enabled
• privacy.trackingprotection.pbmode
1. Type about:config in the address bar
2. Type privacy.donottrackheader.enabled in the filter
3. Ensure the setting is set as prescribed.
4. Type privacy.trackingprotection.enabled in the filter
5. Ensure the setting is set as prescribed.
6. Type privacy.trackingprotection.pbmode in the filter
7. Ensure the setting is set as prescribed.
OR
1. Open the mozilla.cfg file in the installation directory with a text editor
2. Add the following lines to mozilla.cfg:

```text
lockPref("privacy.donottrackheader.enabled", true); lockPref("privacy.trackingprotection.enabled", true); lockPref("privacy.trackingprotection.pbmode", true);
```

## 6.12 Set Delay for Enabling Security Sensitive Dialog Boxes (Automated)

Level: L1

To establish the recommended configuration, set security.dialog_enable_delay to
2000:
1. Type about:config in the address bar
2. Type security.dialog_enable_delay in the filter
3. Ensure the setting is set as prescribed.
OR
1. Open the mozilla.cfg file in the installation directory with a text editor
2. Add the following lines to mozilla.cfg:

```text
lockPref("security.dialog_enable_delay", 2000);
```

## 6.13 Disabled Delete Data Upon Shutdown (Manual)

Level: L1

To establish the recommended configuration, set
Privacy.sanitize.SanitizeOnShutdown to false:
1. Type about:config in the address bar
2. Type Privacy.sanitize.SanitizeOnShutdown in the filter
3. Ensure the setting is set as prescribed.
OR
1. Open the mozilla.cfg file in the installation directory with a text editor
2. Add the following lines to mozilla.cfg:

```text
lockPref("Privacy.sanitize.SanitizeOnShutdown", false);
```

## 7.1 Disable Auto-Install of Add-ons (Automated)

Level: L1

To establish the recommended configuration, set xpinstall.whitelist.required to
true:
1. Type about:config in the address bar
2. Type xpinstall.whitelist.required in the filter
3. Ensure the setting is set as prescribed.
OR
1. Open the mozilla.cfg file in the installation directory with a text editor
2. Add the following lines to mozilla.cfg:

```text
lockPref("xpinstall.whitelist.required", true);
```

## 7.2 Disable Development Tools (Manual)

Level: L1

To establish the recommended configuration, set devtools.application.enabled to
false:
1. Type about:config in the address bar
2. Type devtools.application.enabled in the filter
3. Ensure the setting is set as prescribed.
OR
1. Open the mozilla.cfg file in the installation directory with a text editor
2. Add the following lines to mozilla.cfg:

```text
lockPref("devtools.application.enabled", false);
```

## 7.3 Disable Encrypted Media Extensions (Manual)

Level: L1

To establish the recommended configuration, set media.eme.enabled to false:
1. Type about:config in the address bar
2. Type media.eme.enabled in the filter
3. Ensure the setting is set as prescribed.
OR
1. Open the mozilla.cfg file in the installation directory with a text editor
2. Add the following lines to mozilla.cfg:

```text
lockPref("media.eme.enabled", false);
```

## 7.4 Disable Popups Initiated by Plugins (Automated)

Level: L1

To establish the recommended configuration, set
privacy.popups.disable_from_plugins to 2:
1. Type about:config in the address bar
2. Type privacy.popups.disable_from_plugins in the filter
3. Ensure the setting is set as prescribed.
OR
1. Open the mozilla.cfg file in the installation directory with a text editor
2. Add the following lines to mozilla.cfg:

```text
lockPref("privacy.popups.disable_from_plugins", 2)
```

## 7.5 Disabled Recommended Extensions (Manual)

Level: L1

To establish the recommended configuration, set
extensions.htmlaboutaddons.recommendations.enabled to false:
1. Type about:config in the address bar
2. Type extensions.htmlaboutaddons.recommendations.enabled in the filter
3. Ensure the setting is set as prescribed.
OR
1. Open the mozilla.cfg file in the installation directory with a text editor
2. Add the following lines to mozilla.cfg:

```text
lockPref("extensions.htmlaboutaddons.recommendations.enabled", false);
```

## 7.6 Enable Extension Auto Update (Automated)

Level: L1

To establish the recommended configuration, set
extensions.update.autoUpdateDefault to true:
1. Type about:config in the address bar
2. Type extensions.update.autoUpdateDefault in the filter
3. Ensure the setting is set as prescribed.
OR
1. Open the mozilla.cfg file in the installation directory with a text editor
2. Add the following lines to mozilla.cfg:

```text
lockPref("extensions.update.autoUpdateDefault", true);
```

## 7.7 Enable Extension Block List (Automated)

Level: L1

To establish the recommended configuration, set extensions.blocklist.enabled to
true:
1. Type about:config in the address bar
2. Type extensions.blocklist.enabled in the filter
3. Ensure the setting is set as prescribed.
OR
1. Open the mozilla.cfg file in the installation directory with a text editor
2. Add the following lines to mozilla.cfg:

```text
lockPref("extensions.blocklist.enabled", true);
```

## 7.8 Enable Extension Update (Automated)

Level: L1

To establish the recommended configuration, set extensions.update.enabled to true:
1. Type about:config in the address bar
2. Type extensions.update.enabled in the filter
3. Ensure the setting is set as prescribed.
OR
1. Open the mozilla.cfg file in the installation directory with a text editor
2. Add the following lines to mozilla.cfg:

```text
lockPref("extensions.update.enabled", true);
```

## 7.9 Enable Warning for External Protocol Handler (Automated)

Level: L1

To establish the recommended configuration, set network.protocol-handler.warn-
external-default to true:
1. Type about:config in the address bar
2. Type network.protocol-handler.warn-external-default in the filter
3. Ensure the setting is set as prescribed.
OR
1. Open the mozilla.cfg file in the installation directory with a text editor
2. Add the following lines to mozilla.cfg:

```text
lockPref("network.protocol-handler.warn-external-default", true);
```

## 7.10 Set Extension Update Interval Time Checks (Automated)

Level: L1

To establish the recommended configuration, set extensions.update.interval to
86400:
1. Type about:config in the address bar
2. Type extensions.update.interval in the filter
3. Ensure the setting is set as prescribed.
OR
1. Open the mozilla.cfg file in the installation directory with a text editor
2. Add the following lines to mozilla.cfg:

```text
lockPref("extensions.update.interval", 86400);
```

Note: Configuring this setting to a value less than 86400 also conforms with this
benchmark.

## 8.1 Block Reported Attack Sites (Automated)

Level: L1

To establish the recommended configuration, set
browser.safebrowsing.malware.enabled to true:
1. Type about:config in the address bar
2. Type browser.safebrowsing.malware.enabled in the filter
3. Ensure the setting is set as prescribed.
OR
1. Open the mozilla.cfg file in the installation directory with a text editor
2. Add the following lines to mozilla.cfg:

```text
lockPref("browser.safebrowsing.malware.enabled", true);
```

## 8.2 Block Reported Web Forgeries (Automated)

Level: L1

To establish the recommended configuration, set
browser.safebrowsing.phishing.enabled to true:
1. Type about:config in the address bar
2. Type browser.safebrowsing.phishing.enabled in the filter
3. Ensure the setting is set as prescribed.
OR
1. Open the mozilla.cfg file in the installation directory with a text editor
2. Add the following lines to mozilla.cfg:

```text
lockPref("browser.safebrowsing.phishing.enabled", true);
```

## 8.3 Enable Cryptomining Protection (Manual)

Level: L1

To establish the recommended configuration, set
privacy.trackingprotection.cryptomining.enabled to true:
1. Type about:config in the address bar
2. Type privacy.trackingprotection.cryptomining.enabled in the filter
3. Ensure the setting is set as prescribed.
OR
1. Open the mozilla.cfg file in the installation directory with a text editor
2. Add the following lines to mozilla.cfg:

```text
lockPref("privacy.trackingprotection.cryptomining.enabled", true);
```
