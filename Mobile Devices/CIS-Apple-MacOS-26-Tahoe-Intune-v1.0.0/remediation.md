# Remediation steps - CIS Apple MacOS 26 Tahoe Intune Benchmark v1.0.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 2.1.1.1 Ensure "Disable Guest Account" is set to "True" (Manual)

Level: L1

From the Microsoft Intune admin center:
1. Select Devices
2. Select Configuration
3. Select the profile which applies to the macOS device
4. Click edit, next to Configuration settings
5. Click Add settings
6. Select Accounts then Accounts
7. Check Disable Guest Account
8. On the left side of the page set Disable Guest Account to True
9. Click Review + save
10. Verify that Disable Guest Account is present and set to True
11. Click Save

## 2.2.1 Ensure "Restrict Store Software Update Only" is set to "True" (Manual)

Level: L2

From the Microsoft Intune admin center:
1. Select Devices
2. Select Configuration
3. Select the profile which applies to the macOS device
4. Click edit, next to Configuration settings
5. Click Add settings
6. Select App Store
7. Check Restrict Store Software Update Only
8. On the left side of the page set Restrict Store Software Update Only to
True
9. Click Review + save
10. Verify that Restrict Store Software Update Only is present and set to True
11. Click Save

## 2.3.1.1 Ensure "User Enters Missing Info" is set to "True" (Manual)

Level: L1

From the Microsoft Intune admin center:
1. Select Devices
2. Select Configuration
3. Select the profile which applies to the macOS device
4. Click edit, next to Configuration settings
5. Click Add settings
6. Select Full Disk Encryption then FileVault
7. Check User Enters Missing Info
8. On the left side of the page set User Enters Missing Info to True
9. Click Review + save
10. Verify that User Enters Missing Info is present and set to True
11. Click Save

## 2.3.1.2 Ensure "Enable" is set to "On" (Manual)

Level: L1

From the Microsoft Intune admin center:
1. Select Devices
2. Select Configuration
3. Select the profile which applies to the macOS device
4. Click edit, next to Configuration settings
5. Click Add settings
6. Select Full Disk Encryption then FileVault
7. Check Enable
8. On the left side of the page set Enable to On
9. Click Review + save
10. Verify that Enable is present and set to On
11. Click Save

## 2.3.1.3 Ensure "Defer Force At User Login Max Bypass Attempts" is set to "0" (Manual)

Level: L1

From the Microsoft Intune admin center:
1. Select Devices
2. Select Configuration
3. Select the profile which applies to the macOS device
4. Click edit, next to Configuration settings
5. Click Add settings
6. Select Full Disk Encryption then FileVault
7. Check Defer Force At User Login Max Bypass Attempts
8. On the left side of the page set Defer Force At User Login Max Bypass
Attempts to 0
9. Click Review + save
10. Verify that Defer Force At User Login Max Bypass Attempts is present
and set to 0
11. Click Save

## 2.3.1.4 Ensure "Show Recovery Key" is set to "Disabled" (Manual)

Level: L1

1. Select Devices
2. Select Configuration
3. Select the profile which applies to the macOS device
4. Click edit, next to Configuration settings
5. Click Add settings
6. Select Full Disk Encryption then FileVault
7. Check Show Recovery Key
8. On the left side of the page set Show Recovery Key to Disabled
9. Click Review + save
10. Verify that Show Recovery Key is present and set to Disabled
11. Click Save

## 2.3.1.5 Ensure "Force Enable In Setup Assistant" is set to "True" (Manual)

Level: L1

From the Microsoft Intune admin center:
1. Select Devices
2. Select Configuration
3. Select the profile which applies to the macOS device
4. Click edit, next to Configuration settings
5. Click Add settings
6. Select Full Disk Encryption then FileVault
7. Check Force Enable In Setup Assistant
8. On the left side of the page set Force Enable In Setup Assistant to True
9. Click Review + save
10. Verify that Force Enable In Setup Assistant is present and set to True
11. Click Save

## 2.3.1.6 Ensure "Defer" is set to "Enabled" (Manual)

Level: L1

From the Microsoft Intune admin center:
1. Select Devices
2. Select Configuration
3. Select the profile which applies to the macOS device
4. Click edit, next to Configuration settings
5. Click Add settings
6. Select Full Disk Encryption then FileVault
7. Check Defer
8. On the left side of the page set Defer to Enabled
9. Click Review + save
10. Verify that Defer is present and set to Enabled
11. Click Save

## 2.3.2.1 Ensure "Prevent FileVault From Being Disabled" is set to "True" (Manual)

Level: L1

From the Microsoft Intune admin center:
1. Select Devices
2. Select Configuration
3. Select the profile which applies to the macOS device
4. Click edit, next to Configuration settings
5. Click Add settings
6. Select Full Disk Encryption then FileVault Options
7. Check Prevent FileVault From Being Disabled
8. On the left side of the page set Prevent FileVault From Being Disabled to
True
9. Click Review + save
10. Verify that Prevent FileVault From Being Disabled is present and set to
True
11. Click Save

## 2.4.1.1 Ensure "Show Full Name" is set to "True" (Manual)

Level: L1

From the Microsoft Intune admin center:
1. Select Devices
2. Select Configuration
3. Select the profile which applies to the macOS device
4. Click edit, next to Configuration settings
5. Click Add settings
6. Select Login then Login Window Behavior
7. Check Show Full Name
8. On the left side of the page set Show Full Name to True
9. Click Review + save
10. Verify that Show Full Name is present and set to True
11. Click Save

## 2.4.2.1 Ensure "Disable Login Items Suppression" is set to "True" (Manual)

Level: L1

From the Microsoft Intune admin center:
1. Select Devices
2. Select Configuration
3. Select the profile which applies to the macOS device
4. Click edit, next to Configuration settings
5. Click Add settings
6. Select Login then Login Window Login Items
7. Check Disable Login Items Suppression
8. On the left side of the page set Disable Login Items Suppression to True
9. Click Review + save
10. Verify that Disable Login Items Suppression is present and set to True
11. Click Save

## 2.5.1.1 Ensure "Activation Lock Allowed While Supervised" is set appropriately (Manual)

Level: L2

From the Microsoft Intune admin center:
1. Select Devices
2. Select Configuration
3. Select the profile which applies to the macOS device
4. Click edit, next to Configuration settings
5. Click Add settings
6. Select Managed Settings then MDM Options
7. Check Activation Lock Allowed While Supervised
8. On the left side of the page set Activation Lock Allowed While Supervised
to Allowed or Blocked
9. Click Review + save
10. Verify that Activation Lock Allowed While Supervised is set to your
organization's requirements
11. Click Save

## 2.6.1.1 Ensure "Auto Activation" is set to "False" (Manual)

Level: L2

From the Microsoft Intune admin center:
1. Select Devices
2. Select Configuration
3. Select the profile which applies to the macOS device
4. Click edit, next to Configuration settings
5. Click Add settings
6. Select Networking then Content Caching
7. Check Auto Activation
8. On the left side of the page set Auto Activation to False
9. Click Review + save
10. Verify that Auto Activation is present and set to False
11. Click Save

## 2.6.2.1 Ensure "Enable Stealth Mode" is set to "True" (Manual)

Level: L1

From the Microsoft Intune admin center:
1. Select Devices
2. Select Configuration
3. Select the profile which applies to the macOS device
4. Click edit, next to Configuration settings
5. Click Add settings
6. Select Networking then Firewall
7. Check Enable Stealth Mode
8. On the left side of the page set Enable Stealth Mode to True
9. Click Review + save
10. Verify that Enable Stealth Mode is present and set to True
11. Click Save

## 2.6.2.2 Ensure "Enable Firewall" is set to "True" (Manual)

Level: L1

From the Microsoft Intune admin center:
1. Select Devices
2. Select Configuration
3. Select the profile which applies to the macOS device
4. Click edit, next to Configuration settings
5. Click Add settings
6. Select Networking then Firewall
7. Check Enable Firewall
8. On the left side of the page set Enable Firewall to True
9. Click Review + save
10. Verify that Enable Firewall is present and set to True
11. Click Save

## 2.7.1 Ensure "Removal Password" is absent or is securely configured with restricted access (Manual)

Level: L1

From the Microsoft Intune admin center:
1. Select Devices
2. Select Configuration
3. Select the profile which applies to the macOS device
4. Click edit, next to Configuration settings
5. Click Add settings
6. Select Profile Removal Password
7. Uncheck/Check Removal Password
8. If configuring, on the left side of the page set Removal Password to a secure
password
9. Click Review + save
10. Verify that Removal Password is absent or is securely configured
11. Click Save

## 2.8.1 Ensure "Allow Bluetooth Sharing Modification" is set to "False" (Manual)

Level: L1

From the Microsoft Intune admin center:
1. Select Devices
2. Select Configuration
3. Select the profile which applies to the macOS device
4. Click edit, next to Configuration settings
5. Click Add settings
6. Select Restrictions
7. Check Allow Bluetooth Sharing Modification
8. On the left side of the page set Allow Bluetooth Sharing Modification to
False
9. Click Review + save
10. Verify that Allow Bluetooth Sharing Modification is present and set to
False
11. Click Save

## 2.8.2 Ensure "Allow Password Sharing" is set to "False" (Manual)

Level: L1

From the Microsoft Intune admin center:
1. Select Devices
2. Select Configuration
3. Select the profile which applies to the macOS device
4. Click edit, next to Configuration settings
5. Click Add settings
6. Select Restrictions
7. Check Allow Password Sharing
8. On the left side of the page set Allow Password Sharing to False
9. Click Review + save
10. Verify that Allow Password Sharing is present and set to False
11. Click Save

## 2.8.3 Ensure "Allow File Sharing Modification" is set to "False" (Manual)

Level: L1

From the Microsoft Intune admin center:
1. Select Devices
2. Select Configuration
3. Select the profile which applies to the macOS device
4. Click edit, next to Configuration settings
5. Click Add settings
6. Select Restrictions
7. Check Allow File Sharing Modification
8. On the left side of the page set Allow File Sharing Modification to False
9. Click Review + save
10. Verify that Allow File Sharing Modification is present and set to False
11. Click Save

## 2.8.4 Ensure "Allow Erase Content And Settings" is set to "False" (Manual)

Level: L1

From the Microsoft Intune admin center:
1. Select Devices
2. Select Configuration
3. Select the profile which applies to the macOS device
4. Click edit, next to Configuration settings
5. Click Add settings
6. Select Restrictions
7. Check Allow Erase Content And Settings
8. On the left side of the page set Allow Erase Content And Settings to False
9. Click Review + save
10. Verify that Allow Erase Content And Settings is present and set to False
11. Click Save

## 2.8.5 Ensure "Allow Air Play Incoming Requests" is set to "False" (Manual)

Level: L1

From the Microsoft Intune admin center:
1. Select Devices
2. Select Configuration
3. Select the profile which applies to the macOS device
4. Click edit, next to Configuration settings
5. Click Add settings
6. Select Restrictions
7. Check Allow Air Play Incoming Requests
8. On the left side of the page set Allow Air Play Incoming Requests to False
9. Click Review + save
10. Verify that Allow Air Play Incoming Requests is present and set to False
11. Click Save

## 2.8.6 Ensure "Allow Media Sharing Modification" is set to "False" (Manual)

Level: L1

From the Microsoft Intune admin center:
1. Select Devices
2. Select Configuration
3. Select the profile which applies to the macOS device
4. Click edit, next to Configuration settings
5. Click Add settings
6. Select Restrictions
7. Check Allow Media Sharing Modification
8. On the left side of the page set Allow Media Sharing Modification to False
9. Click Review + save
10. Verify that Allow Media Sharing Modification is present and set to False
11. Click Save

## 2.8.7 Ensure "Allow Cloud Photo Library" is set to "False" (Manual)

Level: L1

From the Microsoft Intune admin center:
1. Select Devices
2. Select Configuration
3. Select the profile which applies to the macOS device
4. Click edit, next to Configuration settings
5. Click Add settings
6. Select Restrictions
7. Check Allow Cloud Photo Library
8. On the left side of the page set Allow Cloud Photo Library to False
9. Click Review + save
10. Verify that Allow Cloud Photo Library is present and set to False
11. Click Save

## 2.8.8 Ensure "Allow Cloud Document Sync" is set to "False" (Manual)

Level: L1

From the Microsoft Intune admin center:
1. Select Devices
2. Select Configuration
3. Select the profile which applies to the macOS device
4. Click edit, next to Configuration settings
5. Click Add settings
6. Select Restrictions
7. Check Allow Cloud Document Sync
8. On the left side of the page set Allow Cloud Document Sync to False
9. Click Review + save
10. Verify that Allow Cloud Document Sync is present and set to False
11. Click Save

## 2.8.9 Ensure "Allow Activity Continuation" is set to "False" (Manual)

Level: L1

From the Microsoft Intune admin center:
1. Select Devices
2. Select Configuration
3. Select the profile which applies to the macOS device
4. Click edit, next to Configuration settings
5. Click Add settings
6. Select Restrictions
7. Check Allow Activity Continuation
8. On the left side of the page set Allow Activity Continuation to False
9. Click Review + save
10. Verify that Allow Activity Continuation is present and set to False
11. Click Save

## 2.8.10 Ensure "Allow Cloud Bookmarks" is set to "False" (Manual)

Level: L1

From the Microsoft Intune admin center:
1. Select Devices
2. Select Configuration
3. Select the profile which applies to the macOS device
4. Click edit, next to Configuration settings
5. Click Add settings
6. Select Restrictions
7. Check Allow Cloud Bookmarks
8. On the left side of the page set Allow Cloud Bookmarks to False
9. Click Review + save
10. Verify that Allow Cloud Bookmarks is present and set to False
11. Click Save

## 2.8.11 Ensure "Allow Cloud Freeform" is set to "False" (Manual)

Level: L1

From the Microsoft Intune admin center:
1. Select Devices
2. Select Configuration
3. Select the profile which applies to the macOS device
4. Click edit, next to Configuration settings
5. Click Add settings
6. Select Restrictions
7. Check Allow Cloud Freeform
8. On the left side of the page set Allow Cloud Freeform to False
9. Click Review + save
10. Verify that Allow Cloud Freeform is present and set to False
11. Click Save

## 2.8.12 Ensure "Allow Cloud Calendar" is set to "False" (Manual)

Level: L1

From the Microsoft Intune admin center:
1. Select Devices
2. Select Configuration
3. Select the profile which applies to the macOS device
4. Click edit, next to Configuration settings
5. Click Add settings
6. Select Restrictions
7. Check Allow Cloud Calendar
8. On the left side of the page set Allow Cloud Calendar to False
9. Click Review + save
10. Verify that Allow Cloud Calendar is present and set to False
11. Click Save

## 2.8.13 Ensure "Allow ARD Remote Management Modification" is set to "False" (Manual)

Level: L1

From the Microsoft Intune admin center:
1. Select Devices
2. Select Configuration
3. Select the profile which applies to the macOS device
4. Click edit, next to Configuration settings
5. Click Add settings
6. Select Restrictions
7. Check Allow ARD Remote Management Modification
8. On the left side of the page set Allow ARD Remote Management Modification
to False
9. Click Review + save
10. Verify that Allow ARD Remote Management Modification is present and set
to False
11. Click Save

## 2.8.14 Ensure "Allow Game Center" is set to "False" (Manual)

Level: L2

From the Microsoft Intune admin center:
1. Select Devices
2. Select Configuration
3. Select the profile which applies to the macOS device
4. Click edit, next to Configuration settings
5. Click Add settings
6. Select Restrictions
7. Check Allow Game Center
8. On the left side of the page set Allow Game Center to False
9. Click Review + save
10. Verify that Allow Game Center is present and set to False
11. Click Save

## 2.8.15 Ensure "Allow Auto Unlock" is set to "False" (Manual)

Level: L1

From the Microsoft Intune admin center:
1. Select Devices
2. Select Configuration
3. Select the profile which applies to the macOS device
4. Click edit, next to Configuration settings
5. Click Add settings
6. Select Restrictions
7. Check Allow Auto Unlock
8. On the left side of the page set Allow Auto Unlock to False
9. Click Review + save
10. Verify that Allow Auto Unlock is present and set to False
11. Click Save

## 2.8.16 Ensure "Allow Startup Disk Modification" is set to "False" (Manual)

Level: L1

From the Microsoft Intune admin center:
1. Select Devices
2. Select Configuration
3. Select the profile which applies to the macOS device
4. Click edit, next to Configuration settings
5. Click Add settings
6. Select Restrictions
7. Check Allow Startup Disk Modification
8. On the left side of the page set Allow Startup Disk Modification to False
9. Click Review + save
10. Verify that Allow Startup Disk Modification is present and set to False
11. Click Save

## 2.8.17 Ensure "Allow UI Configuration Profile Installation" is set to "False" (Manual)

Level: L1

From the Microsoft Intune admin center:
1. Select Devices
2. Select Configuration
3. Select the profile which applies to the macOS device
4. Click edit, next to Configuration settings
5. Click Add settings
6. Select Restrictions
7. Check Allow UI Configuration Profile Installation
8. On the left side of the page set Allow UI Configuration Profile
Installation to False
9. Click Review + save
10. Verify that Allow UI Configuration Profile Installation is present and
set to False
11. Click Save

## 2.8.18 Ensure "Allow Device Name Modification" is set to "False" (Manual)

Level: L1

From the Microsoft Intune admin center:
1. Select Devices
2. Select Configuration
3. Select the profile which applies to the macOS device
4. Click edit, next to Configuration settings
5. Click Add settings
6. Select Restrictions
7. Check Allow Device Name Modification
8. On the left side of the page set Allow Device Name Modification to False
9. Click Review + save
10. Verify that Allow Device Name Modification is present and set to False
11. Click Save

## 2.8.19 Ensure "Allow Internet Sharing Modification" is set to "False" (Manual)

Level: L1

From the Microsoft Intune admin center:
1. Select Devices
2. Select Configuration
3. Select the profile which applies to the macOS device
4. Click edit, next to Configuration settings
5. Click Add settings
6. Select Restrictions
7. Check Allow Internet Sharing Modification
8. On the left side of the page set Allow Internet Sharing Modification to
False
9. Click Review + save
10. Verify that Allow Internet Sharing Modification is present and set to
False
11. Click Save

## 2.8.20 Ensure "Allow Content Caching" is set to "False" (Manual)

Level: L2

From the Microsoft Intune admin center:
1. Select Devices
2. Select Configuration
3. Select the profile which applies to the macOS device
4. Click edit, next to Configuration settings
5. Click Add settings
6. Select Restrictions
7. Check Allow Content Caching
8. On the left side of the page set Allow Content Caching to False
9. Click Review + save
10. Verify that Allow Content Caching is present and set to False
11. Click Save

## 2.8.21 Ensure "Allow Find My Friends" is set to "False" (Manual)

Level: L1

From the Microsoft Intune admin center:
1. Select Devices
2. Select Configuration
3. Select the profile which applies to the macOS device
4. Click edit, next to Configuration settings
5. Click Add settings
6. Select Restrictions
7. Check Allow Find My Friends
8. On the left side of the page set Allow Find My Friends to False
9. Click Review + save
10. Verify that Allow Find My Friends is present and set to False
11. Click Save

## 2.8.22 Ensure "Allow AirDrop" is set to "False" (Manual)

Level: L1

From the Microsoft Intune admin center:
1. Select Devices
2. Select Configuration
3. Select the profile which applies to the macOS device
4. Click edit, next to Configuration settings
5. Click Add settings
6. Select Restrictions
7. Check Allow AirDrop
8. On the left side of the page set Allow AirDrop to False
9. Click Review + save
10. Verify that Allow AirDrop is present and set to False
11. Click Save

## 2.8.23 Ensure "Allow Password Auto Fill" is set to "False" (Manual)

Level: L2

From the Microsoft Intune admin center:
1. Select Devices
2. Select Configuration
3. Select the profile which applies to the macOS device
4. Click edit, next to Configuration settings
5. Click Add settings
6. Select Restrictions
7. Check Allow Password Auto Fill
8. On the left side of the page set Allow Password Auto Fill to False
9. Click Review + save
10. Verify that Allow Password Auto Fill is present and set to False
11. Click Save

## 2.8.24 Ensure "Allow Cloud Notes" is set to "False" (Manual)

Level: L1

From the Microsoft Intune admin center:
1. Select Devices
2. Select Configuration
3. Select the profile which applies to the macOS device
4. Click edit, next to Configuration settings
5. Click Add settings
6. Select Restrictions
7. Check Allow Cloud Notes
8. On the left side of the page set Allow Cloud Notes to False
9. Click Review + save
10. Verify that Allow Cloud Notes is present and set to False
11. Click Save

## 2.8.25 Ensure "Allow Multiplayer Gaming" is set to "False" (Manual)

Level: L1

From the Microsoft Intune admin center:
1. Select Devices
2. Select Configuration
3. Select the profile which applies to the macOS device
4. Click edit, next to Configuration settings
5. Click Add settings
6. Select Restrictions
7. Check Allow Multiplayer Gaming
8. On the left side of the page set Allow Multiplayer Gaming to False
9. Click Review + save
10. Verify that Allow Multiplayer Gaming is present and set to False
11. Click Save

## 2.8.26 Ensure "Allow Local User Creation" is set to "False" (Manual)

Level: L1

From the Microsoft Intune admin center:
1. Select Devices
2. Select Configuration
3. Select the profile which applies to the macOS device
4. Click edit, next to Configuration settings
5. Click Add settings
6. Select Restrictions
7. Check Allow Local User Creation
8. On the left side of the page set Allow Local User Creation to False
9. Click Review + save
10. Verify that Allow Local User Creation is present and set to False
11. Click Save

## 2.8.27 Ensure "Allow Apple Personalized Advertising" is set to "False" (Manual)

Level: L1

From the Microsoft Intune admin center:
1. Select Devices
2. Select Configuration
3. Select the profile which applies to the macOS device
4. Click edit, next to Configuration settings
5. Click Add settings
6. Select Restrictions
7. Check Allow Apple Personalized Advertising
8. On the left side of the page set Allow Apple Personalized Advertising to
False
9. Click Review + save
10. Verify that Allow Apple Personalized Advertising is present and set to
False
11. Click Save

## 2.8.28 Ensure "Allow Printer Sharing Modification" is set to "False" (Manual)

Level: L1

From the Microsoft Intune admin center:
1. Select Devices
2. Select Configuration
3. Select the profile which applies to the macOS device
4. Click edit, next to Configuration settings
5. Click Add settings
6. Select Restrictions
7. Check Allow Printer Sharing Modification
8. On the left side of the page set Allow Printer Sharing Modification to
False
9. Click Review + save
10. Verify that Allow Printer Sharing Modification is present and set to False
11. Click Save

## 2.8.29 Ensure "Allow Fingerprint For Unlock" is set appropriately (Manual)

Level: L2

From the Microsoft Intune admin center:
1. Select Devices
2. Select Configuration
3. Select the profile which applies to the macOS device
4. Click edit, next to Configuration settings
5. Click Add settings
6. Select Restrictions
7. Check Allow Fingerprint For Unlock
8. On the left side of the page set Allow Fingerprint For Unlock to True or
False depending on organizational security guidelines
9. Click Review + save
10. Verify that Allow Fingerprint For Unlock is present and set to True or
False
11. Click Save

## 2.8.30 Ensure "Allow Diagnostic Submission" is set to "False" (Manual)

Level: L1

From the Microsoft Intune admin center:
1. Select Devices
2. Select Configuration
3. Select the profile which applies to the macOS device
4. Click edit, next to Configuration settings
5. Click Add settings
6. Select Restrictions
7. Check Allow Diagnostic Submission
8. On the left side of the page set Allow Diagnostic Submission to False
9. Click Review + save
10. Verify that Allow Diagnostic Submission is present and set to False
11. Click Save

## 2.8.31 Ensure "Allow Cloud Reminders" is set to "False" (Manual)

Level: L1

From the Microsoft Intune admin center:
1. Select Devices
2. Select Configuration
3. Select the profile which applies to the macOS device
4. Click edit, next to Configuration settings
5. Click Add settings
6. Select Restrictions
7. Check Allow Cloud Reminders
8. On the left side of the page set Allow Cloud Reminders to False
9. Click Review + save
10. Verify that Allow Cloud Reminders is present and set to False
11. Click Save

## 2.8.32 Ensure "Allow Password Proximity Requests" is set to "False" (Manual)

Level: L1

From the Microsoft Intune admin center:
1. Select Devices
2. Select Configuration
3. Select the profile which applies to the macOS device
4. Click edit, next to Configuration settings
5. Click Add settings
6. Select Restrictions
7. Check Allow Password Proximity Requests
8. On the left side of the page set Allow Password Proximity Requests to
False
9. Click Review + save
10. Verify that Allow Password Proximity Requests is present and set to False
11. Click Save

## 2.8.33 Ensure "Allow iPhone Mirroring" is set to "False" (Manual)

Level: L1

From the Microsoft Intune admin center:
1. Select Devices
2. Select Configuration
3. Select the profile which applies to the macOS device
4. Click edit, next to Configuration settings
5. Click Add settings
6. Select Restrictions
7. Check Allow iPhone Mirroring
8. On the left side of the page set Allow iPhone Mirroring to False
9. Click Review + save
10. Verify that Allow iPhone Mirroring is present and set to False
11. Click Save

## 2.8.34 Ensure "Allow Cloud Mail" is set to "False" (Manual)

Level: L1

From the Microsoft Intune admin center:
1. Select Devices
2. Select Configuration
3. Select the profile which applies to the macOS device
4. Click edit, next to Configuration settings
5. Click Add settings
6. Select Restrictions
7. Check Allow Cloud Mail
8. On the left side of the page set Allow Cloud Mail to False
9. Click Review + save
10. Verify that Allow Cloud Mail is present and set to False
11. Click Save

## 2.8.35 Ensure "Allow Universal Control" is set to "False" (Manual)

Level: L1

From the Microsoft Intune admin center:
1. Select Devices
2. Select Configuration
3. Select the profile which applies to the macOS device
4. Click edit, next to Configuration settings
5. Click Add settings
6. Select Restrictions
7. Check Allow Universal Control
8. On the left side of the page set Allow Universal Control to False
9. Click Review + save
10. Verify that Allow Universal Control is present and set to False
11. Click Save

## 2.8.36 Ensure "Allow Cloud Address Book" is set to "False" (Manual)

Level: L1

From the Microsoft Intune admin center:
1. Select Devices
2. Select Configuration
3. Select the profile which applies to the macOS device
4. Click edit, next to Configuration settings
5. Click Add settings
6. Select Restrictions
7. Check Allow Cloud Address Book
8. On the left side of the page set Allow Cloud Address Book to False
9. Click Review + save
10. Verify that Allow Cloud Address Book is present and set to False
11. Click Save

## 2.8.37 Ensure "Allow Cloud Desktop And Documents" is set to "False" (Manual)

Level: L1

From the Microsoft Intune admin center:
1. Select Devices
2. Select Configuration
3. Select the profile which applies to the macOS device
4. Click edit, next to Configuration settings
5. Click Add settings
6. Select Restrictions
7. Check Allow Cloud Desktop And Documents
8. On the left side of the page set Allow Cloud Desktop And Documents to
False
9. Click Review + save
10. Verify that Allow Cloud Desktop And Documents is present and set to False
11. Click Save

## 2.8.38 Ensure "Allow iTunes File Sharing" is set to "False" (Manual)

Level: L1

From the Microsoft Intune admin center:
1. Select Devices
2. Select Configuration
3. Select the profile which applies to the macOS device
4. Click edit, next to Configuration settings
5. Click Add settings
6. Select Restrictions
7. Check Allow iTunes File Sharing
8. On the left side of the page set Allow iTunes File Sharing to False
9. Click Review + save
10. Verify that Allow iTunes File Sharing is present and set to False
11. Click Save

## 2.8.39 Ensure "Allow Cloud Keychain Sync" is set to "False" (Manual)

Level: L1

From the Microsoft Intune admin center:
1. Select Devices
2. Select Configuration
3. Select the profile which applies to the macOS device
4. Click edit, next to Configuration settings
5. Click Add settings
6. Select Restrictions
7. Check Allow Cloud Keychain Sync
8. On the left side of the page set Allow Cloud Keychain Sync to False
9. Click Review + save
10. Verify that Allow Cloud Keychain Sync is present and set to False
11. Click Save

## 2.9.1.1 Ensure "Maximum Passcode Age In Days" is set to "365" or less, but not 0 (Manual)

Level: L1

From the Microsoft Intune admin center:
1. Select Devices
2. Select Configuration
3. Select the profile which applies to the macOS device
4. Click edit, next to Configuration settings
5. Click Add settings
6. Select Declarative Device Management (DDM) then Passcode
7. Check Maximum Passcode Age In Days
8. On the left side of the page set Maximum Passcode Age In Days to 365 or less,
but not 0
9. Click Review + save
10. Verify that Maximum Passcode Age In Days is present and set to 365 or less,
but not 0
11. Click Save

## 2.9.1.2 Ensure "Maximum Grace Period" is set to "0" (Manual)

Level: L1

From the Microsoft Intune admin center:
1. Select Devices
2. Select Configuration
3. Select the profile which applies to the macOS device
4. Click edit, next to Configuration settings
5. Click Add settings
6. Select Declarative Device Management (DDM) then Passcode
7. Check Maximum Grace Period
8. On the left side of the page set Maximum Grace Period to 0
9. Click Review + save
10. Verify that Maximum Grace Period is present and set to 0
11. Click Save

## 2.9.1.3 Ensure "Automatic Device Lock" is set to "15" or less, but not 0 (Manual)

Level: L1

From the Microsoft Intune admin center:
1. Select Devices
2. Select Configuration
3. Select the profile which applies to the macOS device
4. Click edit, next to Configuration settings
5. Click Add settings
6. Select Declarative Device Management (DDM) then Passcode
7. Check Automatic Device Lock
8. On the left side of the page set Automatic Device Lock to 15 or less, but not 0
9. Click Review + save
10. Verify that Automatic Device Lock is present and set to 15 or less, but not 0
11. Click Save

## 2.9.1.4 Ensure "Minimum Complex Characters" is set to "1" or more (Manual)

Level: L2

From the Microsoft Intune admin center:
1. Select Devices
2. Select Configuration
3. Select the profile which applies to the macOS device
4. Click edit, next to Configuration settings
5. Click Add settings
6. Select Declarative Device Management (DDM) then Passcode
7. Check Minimum Complex Characters
8. On the left side of the page set Minimum Complex Characters to 1 or more
9. Click Review + save
10. Verify that Minimum Complex Characters is present and set to 1 or more
11. Click Save

## 2.9.1.5 Ensure "Passcode Reuse Limit" is set to "24" or more (Manual)

Level: L1

From the Microsoft Intune admin center:
1. Select Devices
2. Select Configuration
3. Select the profile which applies to the macOS device
4. Click edit, next to Configuration settings
5. Click Add settings
6. Select Declarative Device Management (DDM) then Passcode
7. Check Passcode Reuse Limit
8. On the left side of the page set Passcode Reuse Limit to 24 or more
9. Click Review + save
10. Verify that Passcode Reuse Limit is present and set to 24 or more
11. Click Save

## 2.9.1.6 Ensure "Require Passcode on Device" is set to "True" (Manual)

Level: L1

From the Microsoft Intune admin center:
1. Select Devices
2. Select Configuration
3. Select the profile which applies to the macOS device
4. Click edit, next to Configuration settings
5. Click Add settings
6. Select Declarative Device Management (DDM) then Passcode
7. Check Require Passcode on Device
8. On the left side of the page set Require Passcode on Device to True
9. Click Review + save
10. Verify that Require Passcode on Device is present and set to True
11. Click Save

## 2.9.1.7 Ensure "Regex" is defined (Manual)

Level: L1

From the Microsoft Intune admin center:
1. Select Devices
2. Select Configuration
3. Select the profile which applies to the macOS device
4. Click edit, next to Configuration settings
5. Click Add settings
6. Select Declarative Device Management (DDM) then Passcode
7. Check Custom Regex
8. On the left side of the page set Regex to
(?i)^(?!.*(password|cis|example)).* substituting and adding words as
appropriate.
9. Click Review + save
10. Verify that Regex is present and set to
(?i)^(?!.*(password|cis|example)).* (with defined appropriate words
being contained within this regular expression)
11. Click Save

## 2.9.1.8 Ensure "Maximum Number of Failed Attempts" is set to "5" or less, but not 0 (Manual)

Level: L1

From the Microsoft Intune admin center:
1. Select Devices
2. Select Configuration
3. Select the profile which applies to the macOS device
4. Click edit, next to Configuration settings
5. Click Add settings
6. Select Declarative Device Management (DDM) then Passcode
7. Check Maximum Number of Failed Attempts
8. On the left side of the page set Maximum Number of Failed Attempts to 5 or
less, but not 0
9. Click Review + save
10. Verify that Maximum Number of Failed Attempts is present and set to 5 or
less, but not 0
11. Click Save

## 2.9.1.9 Ensure "Require Complex Passcode" is set to "True" (Manual)

Level: L2

From the Microsoft Intune admin center:
1. Select Devices
2. Select Configuration
3. Select the profile which applies to the macOS device
4. Click edit, next to Configuration settings
5. Click Add settings
6. Select Declarative Device Management (DDM) then Passcode
7. Check Require Complex Passcode
8. On the left side of the page set Require Complex Passcode to True
9. Click Review + save
10. Verify that Require Complex Passcode is present and set to True
11. Click Save

## 2.9.1.10 Ensure "Failed Attempts Reset In Minutes" is set to "15" or more (Manual)

Level: L1

From the Microsoft Intune admin center:
1. Select Devices
2. Select Configuration
3. Select the profile which applies to the macOS device
4. Click edit, next to Configuration settings
5. Click Add settings
6. Select Declarative Device Management (DDM) then Passcode
7. Check Failed Attempts Reset In Minutes
8. On the left side of the page set Failed Attempts Reset In Minutes to 15 or
more
9. Click Review + save
10. Verify that Failed Attempts Reset In Minutes is present and set to 15 or
more
11. Click Save

## 2.9.1.11 Ensure "Require Alphanumeric Passcode" is set to "Enabled" (Manual)

Level: L1

From the Microsoft Intune admin center:
1. Select Devices
2. Select Configuration
3. Select the profile which applies to the macOS device
4. Click edit, next to Configuration settings
5. Click Add settings
6. Select Declarative Device Management (DDM) then Passcode
7. Check Require Alphanumeric Passcode
8. On the left side of the page set Require Alphanumeric Passcode to Enabled
9. Click Review + save
10. Verify that Require Alphanumeric Passcode is present and set to Enabled
11. Click Save

## 2.9.1.12 Ensure "Minimum Passcode Length" is set to "15" or more (Manual)

Level: L1

From the Microsoft Intune admin center:
1. Select Devices
2. Select Configuration
3. Select the profile which applies to the macOS device
4. Click edit, next to Configuration settings
5. Click Add settings
6. Select Declarative Device Management (DDM) then Passcode
7. Check Minimum Passcode Length
8. On the left side of the page set Minimum Passcode Length to 15 or more
9. Click Review + save
10. Verify that Minimum Passcode Length is present and set to 15 or more
11. Click Save

## 2.9.1.13 Ensure "Change At Next Auth" is set to "Enabled" (Manual)

Level: L1

From the Microsoft Intune admin center:
1. Select Devices
2. Select Configuration
3. Select the profile which applies to the macOS device
4. Click edit, next to Configuration settings
5. Click Add settings
6. Select Declarative Device Management (DDM) then Passcode
7. Check Change At Next Auth
8. On the left side of the page set Change At Next Auth to Enabled
9. Click Review + save
10. Verify that Change At Next Auth is present and set to Enabled
11. Click Save

## 2.10.1.1 Ensure "Enforce Latest Software Update Version" is set to "True" (Manual)

Level: L1

From the Microsoft Intune admin center:
1. Select Devices
2. Select Configuration
3. Select the profile which applies to the macOS device
4. Click edit, next to Configuration settings
5. Click Add settings
6. Select Declarative Device Management (DDM) then Software Update
Enforce Latest
7. Check Enforce Latest Software Update Version
8. On the left side of the page set Enforce Latest Software Update Version to
True
9. Click Review + save
10. Verify that Enforce Latest Software Update Version is present and set to
True
11. Click Save

## 2.10.2.1 Ensure "Download" is set to "AlwaysOn" (Manual)

Level: L1

From the Microsoft Intune admin center:
1. Select Devices
2. Select Configuration
3. Select the profile which applies to the macOS device
4. Click edit, next to Configuration settings
5. Click Add settings
6. Select Declarative Device Management (DDM) then Software Update
Settings
7. Expand Automatic Actions
8. Check Download
9. On the left side of the page set Download to AlwaysOn
10. Click Review + save
11. Verify that Download is present and set to AlwaysOn
12. Click Save

## 2.10.2.2 Ensure "Install OS Updates" is set to "Always On" (Manual)

Level: L1

From the Microsoft Intune admin center:
1. Select Devices
2. Select Configuration
3. Select the profile which applies to the macOS device
4. Click edit, next to Configuration settings
5. Click Add settings
6. Select Declarative Device Management (DDM) then Software Update
Settings
7. Expand Automatic Actions
8. Check Install OS Updates
9. On the left side of the page set Install OS Updates to Always On
10. Click Review + save
11. Verify that Install OS Updates is present and set to Always On
12. Click Save

## 2.10.2.3 Ensure "Install Security Update" is set to "AlwaysOn" (Manual)

Level: L1

From the Microsoft Intune admin center:
1. Select Devices
2. Select Configuration
3. Select the profile which applies to the macOS device
4. Click edit, next to Configuration settings
5. Click Add settings
6. Select Declarative Device Management (DDM) then Software Update
Settings
7. Expand Automatic Actions
8. Check Install Security Update
9. On the left side of the page set Install Security Update to AlwaysOn
10. Click Review + save
11. Verify that Install Security Update is present and set to AlwaysOn
12. Click Save

## 2.10.3.1 Ensure "Enable" is set to "True" (Manual)

Level: L1

From the Microsoft Intune admin center:
1. Select Devices
2. Select Configuration
3. Select the profile which applies to the macOS device
4. Click edit, next to Configuration settings
5. Click Add settings
6. Select Declarative Device Management (DDM) then Software Update
Settings
7. Expand Background Security Improvement Settings
8. Check Enable
9. On the left side of the page set Enable to True
10. Click Review + save
11. Verify that Enable is present and set to True
12. Click Save

## 2.10.3.2 Ensure "Enable Rollback" is set to "False" (Manual)

Level: L1

From the Microsoft Intune admin center:
1. Select Devices
2. Select Configuration
3. Select the profile which applies to the macOS device
4. Click edit, next to Configuration settings
5. Click Add settings
6. Select Declarative Device Management (DDM) then Software Update
Settings
7. Expand Background Security Improvement Settings
8. Check Enable Rollback
9. On the left side of the page set Enable Rollback to False
10. Click Review + save
11. Verify that Enable Rollback is present and set to False
12. Click Save

## 2.10.4 Ensure "Allow Standard User OS Updates" is set to "Allowed" (Manual)

Level: L1

From the Microsoft Intune admin center:
1. Select Devices
2. Select Configuration
3. Select the profile which applies to the macOS device
4. Click edit, next to Configuration settings
5. Click Add settings
6. Select Declarative Device Management (DDM) then Software Update
Settings
7. Check Allow Standard User OS Updates
8. On the left side of the page set Allow Standard User OS Updates to Allowed
9. Click Review + save
10. Verify that Allow Standard User OS Updates is present and set to Allowed
11. Click Save

## 2.11.1.1 Ensure "Display Sleep Timer" is set to "10" or less, but not 0 (Manual)

Level: L1

From the Microsoft Intune admin center:
1. Select Devices
2. Select Configuration
3. Select the profile which applies to the macOS device
4. Click edit, next to Configuration settings
5. Click Add settings
6. Select System Configuration then Energy Saver
7. Expand Desktop Power
8. Check Display Sleep Timer
9. Expand Laptop Battery Power
10. Check Display Sleep Timer
11. Expand Laptop Power Power
12. Check Display Sleep Timer
13. On the left side of the page set all instances of Display Sleep Timer to 10 or
less, but not 0
14. Click Review + save
15. Verify that Display Sleep Timer is present three times and is set to 10 or less,
but not 0
16. Click Save

## 2.11.1.2 Ensure "System Sleep Timer" is set to "15" or less, but not 0 (Manual)

Level: L1

From the Microsoft Intune admin center:
1. Select Devices
2. Select Configuration
3. Select the profile which applies to the macOS device
4. Click edit, next to Configuration settings
5. Click Add settings
6. Select System Configuration then Energy Saver
7. Expand Desktop Power
8. Check System Sleep Timer
9. Expand Laptop Battery Power
10. Check System Sleep Timer
11. Expand Laptop Power Power
12. Check System Sleep Timer
13. On the left side of the page set all instances of System Sleep Timer to 15 or
less, but not 0
14. Click Review + save
15. Verify that System Sleep Timer is present three times and is set to 15 or less,
but not 0
16. Click Save

## 2.11.1.3 Ensure "Wake on LAN" is set to "False" (Manual)

Level: L1

From the Microsoft Intune admin center:
1. Select Devices
2. Select Configuration
3. Select the profile which applies to the macOS device
4. Click edit, next to Configuration settings
5. Click Add settings
6. Select System Configuration then Energy Saver
7. Expand Desktop Power
8. Check Wake on LAN
9. Expand Laptop Battery Power
10. Check Wake on LAN
11. Expand Laptop Power Power
12. Check Wake on LAN
13. On the left side of the page set all instances of Wake on LAN to False
14. Click Review + save
15. Verify that Wake on LAN is present three times and is set to False
16. Click Save

## 2.11.1.4 Ensure "Wake On Modem Ring" is set to "False" (Manual)

Level: L1

From the Microsoft Intune admin center:
1. Select Devices
2. Select Configuration
3. Select the profile which applies to the macOS device
4. Click edit, next to Configuration settings
5. Click Add settings
6. Select System Configuration then Energy Saver
7. Expand Desktop Power
8. Check Wake on Modem Ring
9. Expand Laptop Battery Power
10. Check Wake on Modem Ring
11. Expand Laptop Power Power
12. Check Wake on Modem Ring
13. On the left side of the page set all instances of Wake on Modem Ring to False
14. Click Review + save
15. Verify that Wake on Modem Ring is present three times and is set to False
16. Click Save

## 2.11.1.5 Ensure "Destroy FV Key On Standby" is set to "True" (Manual)

Level: L1

From the Microsoft Intune admin center:
1. Select Devices
2. Select Configuration
3. Select the profile which applies to the macOS device
4. Click edit, next to Configuration settings
5. Click Add settings
6. Select System Configuration then Energy Saver
7. Check Destroy FV Key On Standby
8. On the left side of the page set Destroy FV Key On Standby to True
9. Click Review + save
10. Verify that Destroy FV Key On Standby is present and set to True
11. Click Save

## 2.11.2.1 Ensure "Ask For Password" is set to "True" and "Ask For Password Delay" is absent or set to "0" (Manual)

Level: L1

From the Microsoft Intune admin center:
1. Select Devices
2. Select Configuration
3. Select the profile which applies to the macOS device
4. Click edit, next to Configuration settings
5. Click Add settings
6. Select System Configuration then Screensaver
7. Check Ask For Password
8. On the left side of the page set Ask For Password to True (a module name
must also be provided)
9. Click Review + save
10. Verify that Ask For Password is present and set to True
11. Click Save

## 2.11.3.1 Ensure "Allow User Overrides" is set to "False" (Manual)

Level: L1

From the Microsoft Intune admin center:
1. Select Devices
2. Select Configuration
3. Select the profile which applies to the macOS device
4. Click edit, next to Configuration settings
5. Click Add settings
6. Select System Configuration then System Extensions
7. Check Allow User Overrides
8. On the left side of the page set Allow User Overrides to False
9. Click Review + save
10. Verify that Allow User Overrides is present and set to False
11. Click Save

## 2.12.1.1 Ensure "Enable XProtect Malware Upload" is set to "Disabled" (Manual)

Level: L1

From the Microsoft Intune admin center:
1. Select Devices
2. Select Configuration
3. Select the profile which applies to the macOS device
4. Click edit, next to Configuration settings
5. Click Add settings
6. Select System Policy Control then System Policy Control
7. Check Enable XProtect Malware Upload
8. On the left side of the page set Enable XProtect Malware Upload to
Disabled
9. Click Review + save
10. Verify that Enable XProtect Malware Upload is present and set to Disabled
11. Click Save

## 2.12.1.2 Ensure Gatekeeper is configured for application installs from Identified Developers only (Manual)

Level: L1

From the Microsoft Intune admin center:
1. Select Devices
2. Select Configuration
3. Select the profile which applies to the macOS device
4. Click edit, next to Configuration settings
5. Click Add settings
6. Select System Policy Control then System Policy Control
7. Check Enable Assessment
8. Check Allow Identified Developers
9. On the left side of the page set Enable Assessment to True
10. On the left side of the page set Allow Identified Developers to True
11. Click Review + save
12. Verify that Enable Assessment is present and set to True
13. Verify that Allow Identified Developers is present and set to True
14. Click Save

## 2.12.1.3 Ensure Gatekeeper is configured to block all user application installs (Manual)

Level: L2

From the Microsoft Intune admin center:
1. Select Devices
2. Select Configuration
3. Select the profile which applies to the macOS device
4. Click edit, next to Configuration settings
5. Click Add settings
6. Select System Policy Control then System Policy Control
7. Check Enable Assessment
8. Check Allow Identified Developers
9. On the left side of the page set Enable Assessment to True
10. On the left side of the page set Allow Identified Developers to False
11. Click Review + save
12. Verify that Enable Assessment is present and set to True
13. Verify that Allow Identified Developers is present and set to False
14. Click Save
For this to be effective, control (Ensure "Restrict Store Software Update Only" is set to
"True") must be set.

## 2.12.2.1 Ensure "Disable Override" is set to "True" (Manual)

Level: L1

From the Microsoft Intune admin center:
1. Select Devices
2. Select Configuration
3. Select the profile which applies to the macOS device
4. Click edit, next to Configuration settings
5. Click Add settings
6. Select System Policy Control then System Policy Managed
7. Check Disable Override
8. On the left side of the page set Disable Override to True
9. Click Review + save
10. Verify that Disable Override is present and set to True
11. Click Save

## 2.13.1 Ensure Configuration Profile Can Not be Removed by an End User (Manual)

Level: L1

From the Microsoft Intune admin center:
1. Select Devices
2. Select MacOS
3. Select Enrollment
4. Select Enrollment program tokens
5. If no token exists, select Create token and follow the ABM/ASM token creation
workflow
6. Select the token for your organization
7. Under the Manage heading, select Profiles
8. Either select an existing profile or select Create profile
9. Configure the profile and ensure Locked enrollment is set to Yes
10. Under Assignment, ensure the profile is assigned to appropriate device groups
11. Click Review + create
12. Click Create

## 2.14.1.1 Ensure "Allow Sign In" is set to "Blocked" (Manual)

Level: L1

From the Microsoft Intune admin center:
1. Select Devices
2. Select Configuration
3. Select the profile which applies to the macOS device
4. Click edit, next to Configuration settings
5. Click Add settings
6. Select Declarative Device Management (DDM) then External
Intelligence Settings
7. Check Allow Sign In
8. On the left side of the page set Allow Sign In to Blocked
9. Click Review + save
10. Verify that Allow Sign In is present and set to Blocked
11. Click Save

## 2.14.1.2 Ensure "Enabled" is set to "Disabled" (Manual)

Level: L1

From the Microsoft Intune admin center:
1. Select Devices
2. Select Configuration
3. Select the profile which applies to the macOS device
4. Click edit, next to Configuration settings
5. Click Add settings
6. Select Declarative Device Management (DDM) then External
Intelligence Settings
7. Check Enabled
8. On the left side of the page set Enabled to Disabled
9. Click Review + save
10. Verify that Enabled is present and set to Disabled
11. Click Save

## 2.14.2.1.1.1 Ensure "Allow Smart Replies" is set to "Blocked" (Manual)

Level: L1

From the Microsoft Intune admin center:
1. Select Devices
2. Select Configuration
3. Select the profile which applies to the macOS device
4. Click edit, next to Configuration settings
5. Click Add settings
6. Select Declarative Device Management (DDM) then Intelligence
Settings
7. Expand Apps then expand Mail
8. Check Allow Smart Replies
9. On the left side of the page set Allow Smart Replies to Blocked
10. Click Review + save
11. Verify that Allow Smart Replies is present and set to Blocked
12. Click Save

## 2.14.2.1.1.2 Ensure "Allow Summary" is set to "Blocked" (Manual)

Level: L1

From the Microsoft Intune admin center:
1. Select Devices
2. Select Configuration
3. Select the profile which applies to the macOS device
4. Click edit, next to Configuration settings
5. Click Add settings
6. Select Declarative Device Management (DDM) then Intelligence
Settings
7. Expand Apps then expand Mail
8. Check Allow Summary
9. On the left side of the page set Allow Summary to Blocked
10. Click Review + save
11. Verify that Allow Summary is present and set to Blocked
12. Click Save

## 2.14.2.1.2.1 Ensure "Allow Transcription" is set to "Blocked" (Manual)

Level: L1

From the Microsoft Intune admin center:
1. Select Devices
2. Select Configuration
3. Select the profile which applies to the macOS device
4. Click edit, next to Configuration settings
5. Click Add settings
6. Select Declarative Device Management (DDM) then Intelligence
Settings
7. Expand Apps then expand Notes
8. Check Allow Transcription
9. On the left side of the page set Allow Transcription to Blocked
10. Click Review + save
11. Verify that Allow Transcription is present and set to Blocked
12. Click Save

## 2.14.2.1.2.2 Ensure "Allow Transcription Summary" is set to "Blocked" (Manual)

Level: L1

From the Microsoft Intune admin center:
1. Select Devices
2. Select Configuration
3. Select the profile which applies to the macOS device
4. Click edit, next to Configuration settings
5. Click Add settings
6. Select Declarative Device Management (DDM) then Intelligence
Settings
7. Expand Apps then expand Notes
8. Check Allow Transcription Summary
9. On the left side of the page set Allow Transcription Summary to Blocked
10. Click Review + save
11. Verify that Allow Transcription Summary is present and set to Blocked
12. Click Save

## 2.14.2.1.3.1 Ensure "Allow Summary" is set to "Blocked" (Manual)

Level: L1

From the Microsoft Intune admin center:
1. Select Devices
2. Select Configuration
3. Select the profile which applies to the macOS device
4. Click edit, next to Configuration settings
5. Click Add settings
6. Select Declarative Device Management (DDM) then Intelligence
Settings
7. Expand Apps then expand Safari
8. Check Allow Summary
9. On the left side of the page set Allow Summary to Blocked
10. Click Review + save
11. Verify that Allow Summary is present and set to Blocked
12. Click Save

## 2.14.2.2 Ensure "Allow Writing Tools" is set to "Blocked" (Manual)

Level: L1

From the Microsoft Intune admin center:
1. Select Devices
2. Select Configuration
3. Select the profile which applies to the macOS device
4. Click edit, next to Configuration settings
5. Click Add settings
6. Select Declarative Device Management (DDM) then Intelligence
Settings
7. Check Allow Writing Tools
8. On the left side of the page set Allow Writing Tools to Blocked
9. Click Review + save
10. Verify that Allow Writing Tools is present and set to Blocked
11. Click Save

## 2.14.2.3 Ensure "Allow Image Playground" is set to "Blocked" (Manual)

Level: L1

From the Microsoft Intune admin center:
1. Select Devices
2. Select Configuration
3. Select the profile which applies to the macOS device
4. Click edit, next to Configuration settings
5. Click Add settings
6. Select Declarative Device Management (DDM) then Intelligence
Settings
7. Check Allow Image Playground
8. On the left side of the page set Allow Image Playground to Blocked
9. Click Review + save
10. Verify that Allow Image Playground is present and set to Blocked
11. Click Save

## 2.14.2.4 Ensure "Allow Apple Intelligence Report" is set to "Blocked" (Manual)

Level: L1

From the Microsoft Intune admin center:
1. Select Devices
2. Select Configuration
3. Select the profile which applies to the macOS device
4. Click edit, next to Configuration settings
5. Click Add settings
6. Select Declarative Device Management (DDM) then Intelligence
Settings
7. Check Allow Apple Intelligence Report
8. On the left side of the page set Allow Apple Intelligence Report to
Blocked
9. Click Review + save
10. Verify that Allow Apple Intelligence Report is present and set to Blocked
11. Click Save

## 2.14.2.5 Ensure "Force On Device Only Dictation" is set to "Enabled" (Manual)

Level: L1

From the Microsoft Intune admin center:
1. Select Devices
2. Select Configuration
3. Select the profile which applies to the macOS device
4. Click edit, next to Configuration settings
5. Click Add settings
6. Select Declarative Device Management (DDM) then Intelligence
Settings
7. Check Force On Device Only Dictation
8. On the left side of the page set Force On Device Only Dictation to Enabled
9. Click Review + save
10. Verify that Force On Device Only Dictation is present and set to Enabled
11. Click Save

## 2.14.2.6 Ensure "Allow Genmoji" is set to "Blocked" (Manual)

Level: L1

From the Microsoft Intune admin center:
1. Select Devices
2. Select Configuration
3. Select the profile which applies to the macOS device
4. Click edit, next to Configuration settings
5. Click Add settings
6. Select Declarative Device Management (DDM) then Intelligence
Settings
7. Check Allow Genmoji
8. On the left side of the page set Allow Genmoji to Blocked
9. Click Review + save
10. Verify that Allow Genmoji is present and set to Blocked
11. Click Save

## 2.14.3.1 Ensure "Enabled" is set to "Disabled" (Manual)

Level: L1

From the Microsoft Intune admin center:
1. Select Devices
2. Select Configuration
3. Select the profile which applies to the macOS device
4. Click edit, next to Configuration settings
5. Click Add settings
6. Select Declarative Device Management (DDM) then Siri Settings
7. Check Enabled
8. On the left side of the page set Enabled to Disabled
9. Click Review + save
10. Verify that Enabled is present and set to Disabled
11. Click Save
