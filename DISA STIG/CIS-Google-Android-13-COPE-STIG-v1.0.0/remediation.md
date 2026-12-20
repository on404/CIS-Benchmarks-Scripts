# Remediation steps - CIS Google Android 13 COPE STIG Benchmark v1.0.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 GOOG-13-002800 Google Android 13 must be configured to enable audit logging. (Manual)

Level: CAT II

Configure the Google Android 13 device to enable audit logging.
On the EMM console:
COBO and COPE:
1. Open "Device owner management" section.
2. Toggle "Enable security logging" to "ON".

## 1.2 GOOG-13-006000 Google Android 13 must be configured to enforce a minimum password length of six characters. (Manual)

Level: CAT II

Configure the Google Android 13 device to enforce a minimum password length of six
characters.
On the EMM console:
COBO:
1. Open "Lock screen" settings.
2. Open "Password constraints".
3. Open "Minimum password quality".
4. Choose Numeric Complex, Alphabetic, Alphanumeric, or Complex.
5. Open "Minimum password length".
6. Enter in the number of characters as "6".
COPE:
1. Open "Lock screen" settings.
2. Open "Password constraints".
3. Select "Personal Profile".
4. Open "Minimum password quality".
5. Choose Numeric Complex, Alphabetic, Alphanumeric, or Complex.
6. Open "Minimum password length".
7. Enter in the number of characters as "6".

## 1.3 GOOG-13-006100 Google Android 13 must be configured to not allow passwords that include more than four repeating or sequential characters. (Manual)

Level: CAT II

Configure the Google Android 13 device to prevent passwords from containing more
than four repeating or sequential characters.
On the EMM console:
COBO:
1. Open "Lock screen" settings.
2. Open "Password constraints".
3. Set password quality to "Numeric (Complex)".
COPE:
1. Open "Password constraints".
2. Select "Personal Profile".
3. Set password quality to "Numeric (Complex)".
Note: Alphabetic, Alphanumeric, and Complex are also acceptable selections, but these
selections will cause the user to select a complex password, which is not required by
the STIG.

## 1.4 GOOG-13-006200 Google Android 13 must be configured to enable a screen-lock policy that will lock the display after a period of inactivity. (Manual)

Level: CAT II

Configure the Google Android 13 device to enable a screen-lock policy that will lock the
display after a period of inactivity.
On the EMM Console:
COBO:
1. Open "Lock screen" settings.
2. Open "Lock screen restrictions".
3. Set "Max time to screen lock" to any number desired.
4. Note: The units are in seconds.
COPE:
1. Open "Lock screen" settings.
2. Open "Lock screen restrictions".
3. Select "Personal Profile".
4. Set "Max time to screen lock" to any number desired.
5. Note: The units are in seconds.

## 1.5 GOOG-13-006300 Google Android 13 must be configured to lock the display after 15 minutes (or less) of inactivity. (Manual)

Level: CAT II

Configure the Google Android 13 device to enable a screen-lock policy of 15 minutes for
the max period of inactivity.
Note: Google Android 13 does not support the 15 minute increment. The available
allowable selection is 10 mins then increases to 30 minutes. Therefore, the control will
be set to 10 minutes.
On the EMM Console:
COBO:
1. Open "Lock screen restrictions".
2. Set "Max time to screen lock" to "600".
3. Note: The units are in seconds.
COPE:
1. Open "Lock screen restrictions".
2. Select "Personal Profile".
3. Set "Max time to screen lock" to "600".
4. Note: The units are in seconds.

## 1.6 GOOG-13-006400 Google Android 13 must be configured to not allow more than 10 consecutive failed authentication attempts. (Manual)

Level: CAT II

Configure the Google Android 13 device to allow only 10 or fewer consecutive failed
authentication attempts.
On the EMM Console:
COBO:
1. Open "Lock screen" settings.
2. Open "Lock screen restrictions".
3. Set "Max password failures for local wipe" to a number between 1 and 10.
COPE:
1. Open "Lock screen" settings.
2. Open "Lock screen restrictions".
3. Select "Personal Profile".
4. Set "Max password failures for local wipe" to a number between 1 and 10.

## 1.7 GOOG-13-006500 Google Android 13 must be configured to enforce an application installation policy by specifying one or more authorized application repositories, including [selection: DOD-approved commercial app repository, MDM server, mobile application store]. (Manual)

Level: CAT II

Configure the Google Android 13 device to disable unauthorized application
repositories.
On the EMM Console:
COBO and COPE:
1. Open "Set user restrictions".
2. Toggle "Disallow install unknown sources" to "ON".
3. Toggle "Disallow installs from unknown sources globally" to "ON".

## 1.8 GOOG-13-006600 Google Android 13 must be configured to enforce an application installation policy by specifying an application allowlist that restricts applications by the following characteristics: [selection: list of digital signatures, cryptographic hash values, names, application version]. (Manual)

Level: CAT II

Configure the Google Android 13 device to use an application allowlist.
On the EMM Console:
COBO and COPE:
1. Go to the Android app catalog for managed Google Play.
2. Select apps to be available (only approved apps).
3. Push updated policy to the device.
Note: Managed Google Play is an allowed App Store.

## 1.9 GOOG-13-006700 (Manual)

Level: CAT II

Configure the Google Android 13 device application allowlist to exclude applications
with the following characteristics:
• Back up MD data to non-DOD cloud servers (including user and application
access to cloud backup services);
• Transmit MD diagnostic data to non-DOD servers;
• Voice assistant application if available when MD is locked;
• Voice dialing application if available when MD is locked;
• Allows synchronization of data or applications between devices associated with
user;
• Payment processing; and
• Allows unencrypted (or encrypted but not FIPS 140-2 validated) data sharing with
other MDs, display screens (screen mirroring), or printers.
On the EMM Console:
1. Go to the Android app catalog for managed Google Play.
2. Before selecting an app, review the app details and privacy policy to ensure the
app does not include prohibited characteristics.

## 1.10 GOOG-13-006800 Google Android 13 must be configured to not display the following (work profile) notifications when the device is locked: [selection: a. email notifications b. calendar appointments c. contact associated with phone call notification d. text message notification e. other application-based notifications f. all notifications]. (Manual)

Level: CAT II

Configure the Google Android 13 device to not display (work profile) notifications when
the device is locked.
On the EMM console:
COBO:
1. Open "Lock screen" settings.
2. Open "Lock screen restrictions".
3. Toggle "Disable unredacted notifications".
COPE:
1. Open "Lock screen" settings.
2. Open "Lock screen restrictions".
3. Select "Work Profile".
4. Toggle "Disable unredacted notifications".

## 1.11 GOOG-13-007200 Google Android 13 must be configured to disable trust agents. (Manual)

Level: CAT II

Configure the Google Android 13 device to disable trust agents.
On the EMM console:
COBO:
1. Open "Lock screen restrictions".
2. Toggle "Disable trust agents" to "ON".
COPE:
1. Open "Lock screen restrictions".
2. Select "Personal Profile".
3. Toggle "Disable trust agents" to "ON".
4. Select "Work Profile".
5. Toggle "Disable trust agents" to "ON".

## 1.12 GOOG-13-007400 Google Android 13 must be configured to disable developer modes. (Manual)

Level: CAT II

Configure the Google Android 13 device to disable developer modes.
On the EMM Console:
COBO:
1. Open "Set user restrictions".
2. Toggle "Disallow debugging features" to "ON".
COPE:
1. Open "Set user restrictions".
2. Toggle "Disallow debugging features" to "ON".
3. Open "Set user restrictions on parent".
4. Toggle "Disallow debugging features" to "ON".

## 1.13 GOOG-13-007700 Google Android 13 must be configured to display the DOD advisory warning message at startup or each time the user unlocks the device. (Manual)

Level: CAT III

Configure the DOD warning banner by either of the following methods (required text is
found in the Vulnerability Discussion):
1. By placing the DOD warning banner text in the user agreement signed by each
Google Android 13 device user (preferred method).
2. By configuring the warning banner text on the EMM console and installing the
banner on each Google Android 13 mobile device.
On the EMM Console:
COBO:
1. Open "Lock screen restrictions".
2. Select "Lock screen message".
3. Enter in message.
COPE:
1. Open "Lock screen restrictions".
2. Select "Personal Profile".
3. Select "Lock screen message".
4. Enter in message.

## 1.14 GOOG-13-007800 Google Android 13 must be configured to generate audit records for the following auditable events: Detected integrity violations. (Manual)

Level: CAT II

Configure the Google Android 13 device to generate audit records for the following
auditable events: Detected integrity violations.
On the EMM console:
COBO and COPE:
1. Open "Device owner management" section.
2. Toggle "Enable security logging" to "ON".

## 1.15 GOOG-13-008400 Google Android 13 must be configured to disable USB mass storage mode. (Manual)

Level: CAT II

Configure the Google Android 13 device to disable USB mass storage mode.
On the EMM console:
COBO:
1. Open "User restrictions".
2. Open "Set user restrictions".
3. Toggle "Disallow USB file transfer" to "ON".
COPE:
1. Open "User restrictions".
2. Open "Set user restrictions on parent".
3. Toggle "Disallow USB file transfer" to "ON".

## 1.16 GOOG-13-008500 Google Android 13 must be configured to not allow backup of [all applications, configuration data] to locally connected systems. (Manual)

Level: CAT II

Configure the Google Android 13 device to disable backup to locally connected
systems.
On the EMM console:
COBO and COPE:
1. Open "Device owner management".
2. Toggle "Enable backup service" to "OFF".

## 1.17 GOOG-13-008600 Google Android 13 must be configured to not allow backup of [all applications, configuration data] to remote systems. (Manual)

Level: CAT II

Configure the Google Android 13 device to disable backup to remote systems (including
commercial clouds).
On the EMM console:
COBO and COPE:
1. Open "Device owner management".
2. Toggle "Enable backup service" to "OFF".
Note: Since personal accounts cannot be added to the work profile (GOOG-13-009800),
this control only impacts personal profile accounts. Site can allow backup based on
local policy.

## 1.18 GOOG-13-008900 Google Android 13 must be configured to disable exceptions to the access control policy that prevent [selection: application processes, groups of application processes] from accessing [selection: all, private] data stored by other [selection: application processes, groups of application processes]. (Manual)

Level: CAT II

Configure the Google Android 13 device to enable the access control policy that
prevents [selection: application processes, groups of application processes] from
accessing [selection: all, private] data stored by other [selection: application processes,
groups of application processes].
Note: All application data is inherently sandboxed and isolated from other applications.
In order to disable copy/paste on the EMM Console:
COPE:
1. Open "User restrictions".
2. Open "Set user restrictions".
3. Toggle "Disallow cross profile copy/paste" to "ON".
4. Toggle "Disallow sharing data into the profile" to "ON".

## 1.19 GOOG-13-009000 Google Android 13 must be configured to disable multiuser modes. (Manual)

Level: CAT II

Configure the Google Android 13 device to disable multi-user modes.
On the EMM console:
COBO and COPE:
1. Open "User restrictions".
2. Open "Set user restrictions".
3. Toggle "Disallow modify accounts" to "ON".

## 1.20 GOOG-13-009400 Google Android 13 must be configured to disable Bluetooth or configured via User Based Enforcement (UBE) to allow Bluetooth for only Headset Profile (HSP), Hands-Free Profile (HFP), and Serial Port Profile (SPP). (Manual)

Level: CAT III

Configure the Google Android 13 device to disable Bluetooth or if the AO has approved
the use of Bluetooth (for example, for car hands-free use), train the user to connect to
only authorized Bluetooth devices using only HSP, HFP, or SPP Bluetooth capable
devices (UBE).
To disable Bluetooth use the following procedure:
On the EMM Console:
COBO:
1. Open "User restrictions" section.
2. Toggle "Disallow Bluetooth" to "ON".
COPE:
1. Open "User restrictions on parent" section.
2. Toggle "Disallow Bluetooth" to "ON".
The user training requirement is satisfied in requirement GOOG-13-009800.

## 1.21 GOOG-13-009500 Google Android 13 must be configured to disable ad hoc wireless client-to-client connection capability. (Manual)

Level: CAT II

Configure the Google Android devices to disallow Wi-Fi Direct.
On the management tool, in the user restrictions, set "Wi-Fi Direct" to "Disallow".
Wi-Fi Direct connections and pairing between devices will become unavailable.

## 1.22 GOOG-13-009800 Google Android 13 users must complete required training. (Manual)

Level: CAT II

All Google Android 13 device users must complete training on the following training
topics (users must acknowledge that they have reviewed training via a signed User
Agreement or similar written record):
• Operational security concerns introduced by unmanaged
applications/unmanaged personal space, including applications using global
positioning system (GPS) tracking.
• Need to ensure no DOD data is saved to the personal space or transmitted from
a personal app (for example, from personal email).
• If the Purebred key management app is used, users are responsible for
maintaining positive control of their credentialed device at all times. The DOD
PKI certificate policy requires subscribers to maintain positive control of the
devices that contain private keys and to report any loss of control so the
credentials can be revoked. Upon device retirement, turn-in, or reassignment,
ensure that a factory data reset is performed prior to device handoff. Follow
mobility service provider decommissioning procedures as applicable.
• How to configure the following UBE controls (users must configure the control)
on the Google device:
• **Secure use of Calendar Alarm.
• **Local screen mirroring and Mirroring procedures (authorized/not authorized for
use).
• **Do not upload DOD contacts via smart call and caller ID services.
• **Do not remove DOD intermediate and root PKI digital certificates.
• **Disable Wi-Fi Sharing.
• **Do not configure a DOD network (work) VPN profile on any third-party VPN
client installed in the personal space.
• **If Bluetooth connections are approved for mobile device, types of allowed
connections (for example car hands-free, but not Bluetooth wireless keyboard).
• **How to perform a full device wipe.
• **Use default Wi-Fi hotspot password: 15-character complex Wi-Fi hotspot
preshared password enabled ("WPA2/WPA3-personal").
• AO guidance on acceptable use and restrictions, if any, on downloading and
installing personal apps and data (music, photos, etc.) in the Google device
personal space.

## 1.23 GOOG-13-009900 Google Android 13 must be configured to enforce that Wi-Fi Sharing is disabled. (Manual)

Level: CAT II

Configure the Google Android 13 device to disable Wi-Fi Sharing.
Mobile Hotspot must be enabled to enable Wi-Fi Sharing. If the AO has not approved
Mobile Hotspot, and it has been disabled on the EMM console, no further action is
needed.
If Mobile Hotspot is being used, use the following procedure to disable Wi-Fi Sharing:
On the EMM console:
COBO:
1. Open "Set user restrictions".
2. Toggle "Disallow config tethering" to "ON".
COPE:
1. Open "Set user restrictions on parent".
2. Toggle "Disallow config tethering" to "ON".

## 1.24 GOOG-13-010000 Google Android 13 must have the DOD root and intermediate PKI certificates installed. (Manual)

Level: CAT II

Configure the Google Android 13 device to install DOD root and intermediate
certificates.
On the EMM console upload DOD root and intermediate certificates as part of a device
and/or work profile.
The current DOD root and intermediate PKI certificates may be obtained in self-
extracting zip files at http://cyber.mil/pki-pke (for NIPRNet).

## 1.25 GOOG-13-010100 The Google Android 13 work profile must be configured to prevent users from adding personal email accounts to the work email app. (Manual)

Level: CAT II

Configure the Google Android 13 device to prevent users from adding personal email
accounts to the work email app.
On the EMM console:
COPE:
1. Open "Set user restrictions".
2. Toggle "Disallow modify accounts" to "ON".
Refer to the EMM documentation to determine how to provision users' work email
accounts for the work email app.

## 1.26 GOOG-13-010200 The Google Android 13 work profile must be configured to enforce the system application disable list. (Manual)

Level: CAT II

Configure the Google Android 13 device to enforce the system application disable list.
The required configuration is the default configuration when the device is enrolled. If the
device configuration is changed, use the following procedure to bring the device back
into compliance:
On the EMM console:
COBO:
1. Open "Apps management" section.
2. Select "Hide apps".
3. Enter package names of apps to hide.
COPE:
1. Open "Apps management" section.
2. Select "Hide apps on parent".
3. Enter package names of apps to hide.
Configure a list of approved Google core and preinstalled apps in the core app allowlist.

## 1.27 GOOG-13-010300 Google Android 13 must be provisioned as a fully managed device and configured to create a work profile. (Manual)

Level: CAT II

Configure the Google Android 13 device as corporate owned with a work profile.
On the EMM console, configure the default enrollment as Corporate Owned, and select
"Use for Work & Personal".
Refer to the EMM documentation to determine how to configure the device.

## 1.28 GOOG-13-010400 The Google Android 13 work profile must be configured to disable automatic completion of work space internet browser text input. (Manual)

Level: CAT II

Configure the Chrome browser on the Google Android 13 device work profile to disable
autofill.
On the EMM console:
COPE:
1. Open "Managed Configurations" section.
2. Select the Chrome Browser version from the work profile.
3. Ensure "SearchSuggestEnabled" is turned "OFF".
Refer to the EMM documentation to determine how to configure Chrome Browser
Settings.

## 1.29 GOOG-13-010500 The Google Android 13 work profile must be configured to disable the autofill services. (Manual)

Level: CAT II

Configure the Google Android 13 device work profile to disable the autofill services.
On the EMM console:
COPE:
1. Open "Set user restrictions".
2. Toggle "Disable autofill" to "ON".

## 1.30 GOOG-13-010600 Google Android 13 must be configured to disallow configuration of date and time. (Manual)

Level: CAT II

Configure the Google Android 13 device to set auto network time.
On the EMM console:
COBO:
1. Open "Set user restrictions".
2. Toggle "Disallow config date time" to "ON".
COPE:
1. Open "Set user restrictions on parent".
2. Toggle "Disallow config date time" to "ON".

## 1.31 GOOG-13-010800 Android 13 devices must have the latest available Google Android 13 operating system installed. (Manual)

Level: CAT I

Install the latest released version of the Google Android 13 operating system on all
managed Google devices.
Note: Google Android device operating system updates are released directly by Google
or can be distributed via the EMM. Check each device manufacturer and/or Carriers for
current updates.

## 1.32 GOOG-13-010900 Android 13 devices must be configured to disable the use of third-party keyboards. (Manual)

Level: CAT III

Configure the Google Android 13 device to disallow the use of third-party keyboards.
On the EMM console:
COBO and COPE:
1. Open "Input methods".
2. Tap "Set input methods".
3. Select only the approved keyboard.
Additionally, Admins can configure application allowlists for Google Play that do not
have any third-party keyboards for user installation.

## 1.33 GOOG-13-011000 Android 13 devices must be configured to enable Common Criteria Mode (CC Mode). (Manual)

Level: CAT III

Configure the Google Android 13 device to implement CC Mode.
On the EMM console:
COBO and COPE:
1. Open Device owner management.
2. Toggle "Enable Common Criteria mode" to "ON".

## 1.34 GOOG-13-012200 Google Android 13 must be configured to disable all data signaling over [assignment: list of externally accessible hardware ports (for example, USB)]. (Manual)

Level: CAT II

Configure Google Android 13 device to disable the USB port (except for charging the
device).
COPE and COBO:
On the EMM console:
1. Open "Set user restrictions".
2. Toggle "Enable USB" to "OFF".

## 1.35 GOOG-13-012300 The Google Android 13 must allow only the administrator (EMM) to install/remove DOD root and intermediate PKI certificates. (Manual)

Level: CAT II

Configure Google Android 13 device to prevent a user from removing DOD root and
intermediate PKI certificates.
On the EMM console:
1. Open "Set user restrictions".
2. Toggle "Disallow config credentials" to "ON".

## 1.36 GOOG-13-012400 Google Android 13 must allow only the Administrator (MDM) to perform the following management function: Disable Phone Hub. (Manual)

Level: CAT III

Configure Google Android 13 device to disable the nearby notification streaming policy
to disable Phone Hub.
COPE and COBO:
On the EMM console:
1. Open "Set user restrictions".
2. Toggle "Nearby Streaming Policy" to "NEARBY_STREAMING_DISABLED".
