# Remediation steps - CIS Apple MacOS 15.0 Sequoia Intune Benchmark v1.1.0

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

## 2.3.3.1 Ensure There is a Disk Encryption FileVault Policy (Manual)

Level: L1

From the Microsoft Intune admin center:
1. Select Endpoint security
2. Select Disk encryption
3. Select Create Policy
4. Select MacOS for the Platform, and MacOS Filevault for the Profile, click Create
5. Give the policy an appropriate name and description.
6. Expand the File Disk Encryption section
7. Under the FileVault heading
8. Set Defer to Not Configured
9. Set Defer Dont Ask At User Logout to Disabled
10. Toggle Defer Force At User Login Max Bypass Attempts to Configured
then give it a value of 0
11. Set Enable to On
12. Set Recovery Key Rotation In Months to Not Configured or as per
organizational policy
13. Set Use Recovery Key to Not Configured
14. A Location is required before proceeding, this is a piece of information
displayed to users in the case of a different FileVault configuration.
15. Click Next
16. Ensure that the policy is assigned to the appropriate group of users/devices.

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

## 2.8.9 Ensure "Enforced Software Update Delay" is absent or less than or equal to 30 days (Manual)

Level: L1

From the Microsoft Intune admin center:
1. Select Devices
2. Select Configuration
3. Select the profile which applies to the macOS device
4. Click edit, next to Configuration settings
5. Click Add settings
6. Select Restrictions
7. Uncheck/Check Enforced Software Update Delay
8. If configuring, on the left side of the page set Enforced Software Update
Delay to a value less than or equal to 20
9. Click Review + save
10. Verify that Enforced Software Update Delay is absent or is set to less than or
equal to 30
11. Click Save

## 2.8.10 Ensure "Allow Activity Continuation" is set to "False" (Manual)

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

## 2.8.11 Ensure "Allow Cloud Bookmarks" is set to "False" (Manual)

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

## 2.8.12 Ensure "Allow Cloud Freeform" is set to "False" (Manual)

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

## 2.8.13 Ensure "Allow Cloud Calendar" is set to "False" (Manual)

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

## 2.8.14 Ensure "Allow ARD Remote Management Modification" is set to "False" (Manual)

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

## 2.8.15 Ensure "Allow Assistant" is set to "False" (Manual)

Level: L1

From the Microsoft Intune admin center:
1. Select Devices
2. Select Configuration
3. Select the profile which applies to the macOS device
4. Click edit, next to Configuration settings
5. Click Add settings
6. Select Restrictions
7. Check Allow Assistant
8. On the left side of the page set Allow Assistant to False
9. Click Review + save
10. Verify that Allow Assistant is present and set to False
11. Click Save

## 2.8.16 Ensure "Allow Game Center" is set to "False" (Manual)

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

## 2.8.17 Ensure "Allow Auto Unlock" is set to "False" (Manual)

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

## 2.8.18 Ensure "Allow Startup Disk Modification" is set to "False" (Manual)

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

## 2.8.19 Ensure "Allow UI Configuration Profile Installation" is set to "False" (Manual)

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

## 2.8.20 Ensure "Allow Device Name Modification" is set to "False" (Manual)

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

## 2.8.21 Ensure "Allow Internet Sharing Modification" is set to "False" (Manual)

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

## 2.8.22 Ensure "Allow Content Caching" is set to "False" (Manual)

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

## 2.8.23 Ensure "Allow Find My Friends" is set to "False" (Manual)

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

## 2.8.24 Ensure "Allow AirDrop" is set to "False" (Manual)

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

## 2.8.25 Ensure "Allow Password Auto Fill" is set to "False" (Manual)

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

## 2.8.26 Ensure "Allow Cloud Notes" is set to "False" (Manual)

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

## 2.8.27 Ensure "Allow Multiplayer Gaming" is set to "False" (Manual)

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

## 2.8.28 Ensure "Allow Local User Creation" is set to "False" (Manual)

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

## 2.8.29 Ensure "Allow Apple Personalized Advertising" is set to "False" (Manual)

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

## 2.8.30 Ensure "Allow Printer Sharing Modification" is set to "False" (Manual)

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

## 2.8.31 Ensure "Allow Fingerprint For Unlock" is set appropriately (Manual)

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

## 2.8.32 Ensure "Allow Diagnostic Submission" is set to "False" (Manual)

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

## 2.8.33 Ensure "Allow Cloud Reminders" is set to "False" (Manual)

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

## 2.8.34 Ensure "Allow Password Proximity Requests" is set to "False" (Manual)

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

## 2.8.35 Ensure "Force On Device Only Dictation" is set to "True" (Manual)

Level: L1

From the Microsoft Intune admin center:
1. Select Devices
2. Select Configuration
3. Select the profile which applies to the macOS device
4. Click edit, next to Configuration settings
5. Click Add settings
6. Select Restrictions
7. Check Force On Device Only Dictation
8. On the left side of the page set Force On Device Only Dictation to True
9. Click Review + save
10. Verify that Force On Device Only Dictation is present and set to True
11. Click Save

## 2.8.36 Ensure "Allow iPhone Mirroring" is set to "False" (Manual)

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

## 2.8.37 Ensure "Allow Cloud Mail" is set to "False" (Manual)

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

## 2.8.38 Ensure "Allow Universal Control" is set to "False" (Manual)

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

## 2.8.39 Ensure "Allow Cloud Address Book" is set to "False" (Manual)

Level: L2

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

## 2.8.40 Ensure "Allow Cloud Desktop And Documents" is set to "False" (Manual)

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

## 2.8.41 Ensure "Allow iTunes File Sharing" is set to "False" (Manual)

Level: L2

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

## 2.8.42 Ensure "Allow Cloud Keychain Sync" is set to "False" (Manual)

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

## 2.9.1.1 Ensure "Max PIN Age In Days" is set to "365" or less (Manual)

Level: L1

From the Microsoft Intune admin center:
1. Select Devices
2. Select Configuration
3. Select the profile which applies to the macOS device
4. Click edit, next to Configuration settings
5. Click Add settings
6. Select Security then Passcode
7. Check Max PIN Age In Days
8. On the left side of the page set Max PIN Age In Days to 365 or less
9. Click Review + save
10. Verify that Max PIN Age In Days is present and set to 365 or less
11. Click Save

## 2.9.1.2 Ensure "Max Grace Period" is set to "0" (Manual)

Level: L1

From the Microsoft Intune admin center:
1. Select Devices
2. Select Configuration
3. Select the profile which applies to the macOS device
4. Click edit, next to Configuration settings
5. Click Add settings
6. Select Security then Passcode
7. Check Max Grace Period
8. On the left side of the page set Max Grace Period to 0
9. Click Review + save
10. Verify that Max Grace Period is present and set to 0
11. Click Save

## 2.9.1.3 Ensure "Max Inactivity" is set to "15" or less (Manual)

Level: L1

From the Microsoft Intune admin center:
1. Select Devices
2. Select Configuration
3. Select the profile which applies to the macOS device
4. Click edit, next to Configuration settings
5. Click Add settings
6. Select Security then Passcode
7. Check Max Inactivity
8. On the left side of the page set Max Inactivity to 15 or less
9. Click Review + save
10. Verify that Max Inactivity is present and set to 15 or less
11. Click Save

## 2.9.1.4 Ensure "Min Complex Characters" is set to "1" or more (Manual)

Level: L2

From the Microsoft Intune admin center:
1. Select Devices
2. Select Configuration
3. Select the profile which applies to the macOS device
4. Click edit, next to Configuration settings
5. Click Add settings
6. Select Security then Passcode
7. Check Min Complex Characters
8. On the left side of the page set Min Complex Characters to 1 or more
9. Click Review + save
10. Verify that Min Complex Characters is present and set to 1 or more
11. Click Save

## 2.9.1.5 Ensure "PIN History" is set to "24" or more (Manual)

Level: L1

From the Microsoft Intune admin center:
1. Select Devices
2. Select Configuration
3. Select the profile which applies to the macOS device
4. Click edit, next to Configuration settings
5. Click Add settings
6. Select Security then Passcode
7. Check PIN History
8. On the left side of the page set PIN History to 24 or more
9. Click Review + save
10. Verify that PIN History is present and set to 24 or more
11. Click Save

## 2.9.1.6 Ensure "Force PIN" is set to "True" (Manual)

Level: L1

From the Microsoft Intune admin center:
1. Select Devices
2. Select Configuration
3. Select the profile which applies to the macOS device
4. Click edit, next to Configuration settings
5. Click Add settings
6. Select Security then Passcode
7. Check Force PIN
8. On the left side of the page set Force PIN to True
9. Click Review + save
10. Verify that Force PIN is present and set to True
11. Click Save

## 2.9.1.7 Ensure "Password Content Regex" is defined (Manual)

Level: L1

From the Microsoft Intune admin center:
1. Select Devices
2. Select Configuration
3. Select the profile which applies to the macOS device
4. Click edit, next to Configuration settings
5. Click Add settings
6. Select Security then Passcode
7. Expand Custom Regex
8. Check Password Content Regex
9. On the left side of the page set Password Content Regex to
(?i)^(?!.*(password|cis|example)).* substituting and adding words as
appropriate.
10. Click Review + save
11. Verify that Password Content Regex is present and set to
(?i)^(?!.*(password|cis|example)).* (with defined appropriate words
being contained within this regex)
12. Click Save

## 2.9.1.8 Ensure "Max Failed Attempts" is set to "5" or less (Manual)

Level: L1

From the Microsoft Intune admin center:
1. Select Devices
2. Select Configuration
3. Select the profile which applies to the macOS device
4. Click edit, next to Configuration settings
5. Click Add settings
6. Select Security then Passcode
7. Check Max Failed Attempts
8. On the left side of the page set Max Failed Attempts to 5 or less
9. Click Review + save
10. Verify that Max Failed Attempts is present and set to 5 or less
11. Click Save

## 2.9.1.9 Ensure "Allow Simple Passcode" is set to "False" (Manual)

Level: L2

From the Microsoft Intune admin center:
1. Select Devices
2. Select Configuration
3. Select the profile which applies to the macOS device
4. Click edit, next to Configuration settings
5. Click Add settings
6. Select Security then Passcode
7. Check Allow Simple Passcode
8. On the left side of the page set Allow Simple Passcode to False
9. Click Review + save
10. Verify that Allow Simple Passcode is present and set to False
11. Click Save

## 2.9.1.10 Ensure "Minutes Until Failed Login Reset" is set to "15" or more (Manual)

Level: L1

From the Microsoft Intune admin center:
1. Select Devices
2. Select Configuration
3. Select the profile which applies to the macOS device
4. Click edit, next to Configuration settings
5. Click Add settings
6. Select Security then Passcode
7. Check Minutes Until Failed Login Reset
8. On the left side of the page set Minutes Until Failed Login Reset to 15 or
more
9. Click Review + save
10. Verify that Minutes Until Failed Login Reset is present and set to 15 or
more
11. Click Save

## 2.9.1.11 Ensure "Require Alphanumeric Passcode" is set to "True" (Manual)

Level: L1

From the Microsoft Intune admin center:
1. Select Devices
2. Select Configuration
3. Select the profile which applies to the macOS device
4. Click edit, next to Configuration settings
5. Click Add settings
6. Select Security then Passcode
7. Check Require Alphanumeric Passcode
8. On the left side of the page set Require Alphanumeric Passcode to True
9. Click Review + save
10. Verify that Require Alphanumeric Passcode is present and set to True
11. Click Save

## 2.9.1.12 Ensure "Min Length" is set to "15" or more (Manual)

Level: L1

From the Microsoft Intune admin center:
1. Select Devices
2. Select Configuration
3. Select the profile which applies to the macOS device
4. Click edit, next to Configuration settings
5. Click Add settings
6. Select Security then Passcode
7. Check Min Length
8. On the left side of the page set Min Length to 15 or more
9. Click Review + save
10. Verify that Min Length is present and set to 15 or more
11. Click Save

## 2.10.1 Ensure "Automatically Install App Updates" is set to "True" (Manual)

Level: L1

From the Microsoft Intune admin center:
1. Select Devices
2. Select Configuration
3. Select the profile which applies to the macOS device
4. Click edit, next to Configuration settings
5. Click Add settings
6. Select Software Update
7. Check Automatically Install App Updates
8. On the left side of the page set Automatically Install App Updates to True
9. Click Review + save
10. Verify that Automatically Install App Updates is present and set to True
11. Click Save

## 2.10.2 Ensure "Automatically Install Mac OS Updates" is set to "True" (Manual)

Level: L1

From the Microsoft Intune admin center:
1. Select Devices
2. Select Configuration
3. Select the profile which applies to the macOS device
4. Click edit, next to Configuration settings
5. Click Add settings
6. Select Software Update
7. Check Automatically Install Mac OS Updates
8. On the left side of the page set Automatically Install Mac OS Updates to
True
9. Click Review + save
10. Verify that Automatically Install Mac OS Updates is present and set to
True
11. Click Save

## 2.10.3 Ensure "Automatic Check Enabled" is set to "True" (Manual)

Level: L1

From the Microsoft Intune admin center:
1. Select Devices
2. Select Configuration
3. Select the profile which applies to the macOS device
4. Click edit, next to Configuration settings
5. Click Add settings
6. Select Software Update
7. Check Automatic Check Enabled
8. On the left side of the page set Automatic Check Enabled to True
9. Click Review + save
10. Verify that Automatic Check Enabled is present and set to True
11. Click Save

## 2.10.4 Ensure "Critical Update Install" is set to "True" (Manual)

Level: L1

From the Microsoft Intune admin center:
1. Select Devices
2. Select Configuration
3. Select the profile which applies to the macOS device
4. Click edit, next to Configuration settings
5. Click Add settings
6. Select Software Update
7. Check Critical Update Install
8. On the left side of the page set Critical Update Install to True
9. Click Review + save
10. Verify that Critical Update Install is present and set to True
11. Click Save

## 2.10.5 Ensure "Automatic Download" is set to "True" (Manual)

Level: L1

From the Microsoft Intune admin center:
1. Select Devices
2. Select Configuration
3. Select the profile which applies to the macOS device
4. Click edit, next to Configuration settings
5. Click Add settings
6. Select Software Update
7. Check Automatic Download
8. On the left side of the page set Automatic Download to True
9. Click Review + save
10. Verify that Automatic Download is present and set to True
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
