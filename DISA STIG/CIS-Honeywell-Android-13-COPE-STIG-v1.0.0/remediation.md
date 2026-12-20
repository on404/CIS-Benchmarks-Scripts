# Remediation steps - CIS Honeywell Android 13 COPE STIG Benchmark v1.0.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 HONW-13-002800 Honeywell Android 13 must be configured to enable audit logging. (Manual)

Level: CAT II

Configure the Honeywell Android 13 device to enable audit logging.
On the EMM console:
COBO and COPE:
1. Open "Device owner management" section.
2. Toggle "Enable security logging" to "ON".

## 1.2 HONW-13-006000 Honeywell Android 13 must be configured to enforce a minimum password length of six characters. (Manual)

Level: CAT II

Configure the Honeywell Android 13 device to enforce a minimum password length of
six characters.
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

## 1.3 HONW-13-006100 Honeywell Android 13 must be configured to not allow passwords that include more than four repeating or sequential characters. (Manual)

Level: CAT II

Configure the Honeywell Android 13 device to prevent passwords from containing more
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
Note: "Alphabetic", "Alphanumeric", and "Complex" are also acceptable selections, but
these selections will cause the user to select a complex password, which is not required
by the STIG.

## 1.4 HONW-13-006300 Honeywell Android 13 must be configured to lock the display after 15 minutes (or less) of inactivity. (Manual)

Level: CAT II

Configure the Honeywell Android 13 device to enable a screen-lock policy of 15 minutes
for the max period of inactivity.
Note: Honeywell Android 13 does not support the 15-minute increment. The available
allowable selection is 10 minutes and then increases to 30 minutes. Therefore, the
control must be set to 10 minutes.
On the EMM console:
COBO:
1. Open "Lock screen restrictions".
2. Set "Max time to screen lock" to "600".
3. Note: The units are in seconds.
COPE:
1. Open "Lock screen restrictions".
2. Select "Personal Profile".
3. Set "Max time to screen lock" to "600".
4. Note: The units are in seconds.

## 1.5 HONW-13-006400 Honeywell Android 13 must be configured to not allow more than 10 consecutive failed authentication attempts. (Manual)

Level: CAT II

Configure the Honeywell Android 13 device to allow only 10 or fewer consecutive failed
authentication attempts.
On the EMM console:
COBO:
1. Open "Lock screen" settings.
2. Open "Lock screen restrictions".
3. Set "Max password failures for local wipe" to a number between 1 and 10.
COPE:
1. Open "Lock screen" settings.
2. Open "Lock screen restrictions".
3. Select "Personal Profile".
4. Set "Max password failures for local wipe" to a number between 1 and 10.

## 1.6 HONW-13-006500 Honeywell Android 13 must be configured to enforce an application installation policy by specifying one or more authorized application repositories, including [selection: DOD-approved commercial app repository, MDM server, mobile application store]. (Manual)

Level: CAT II

Configure the Honeywell Android 13 device to disable unauthorized application
repositories.
On the EMM console:
COBO and COPE:
1. Open "Set user restrictions".
2. Toggle "Disallow install unknown sources" to "ON".
3. Toggle "Disallow installs from unknown sources globally" to "ON".

## 1.7 HONW-13-006600 Honeywell Android 13 must be configured to enforce an application installation policy by specifying an application allowlist that restricts applications by the following characteristics: [selection: list of digital signatures, cryptographic hash values, names, application version]. (Manual)

Level: CAT II

Configure the Honeywell Android 13 device to use an application allowlist.
On the EMM console:
COBO and COPE:
1. Go to the Android app catalog for managed Google Play.
2. Select apps to be available (only approved apps).
3. Push updated policy to the device.
Note: Managed Google Play is an allowed App Store.

## 1.8 HONW-13-006700 (Manual)

Level: CAT II

Configure the Honeywell Android 13 device application allowlist to exclude applications
with the following characteristics:
• Backs up MD data to non-DOD cloud servers (including user and application
access to cloud backup services);
• Transmits MD diagnostic data to non-DOD servers;
• Voice assistant application if available when MD is locked;
• Voice dialing application if available when MD is locked;
• Allows synchronization of data or applications between devices associated with
user;
• Payment processing; and
• Allows unencrypted (or encrypted but not FIPS 140-3 validated) data sharing with
other MDs, display screens (screen mirroring), or printers.
On the EMM console:
1. Go to the Android app catalog for managed Google Play.
2. Before selecting an app, review the app details and privacy policy to ensure the
app does not include prohibited characteristics.

## 1.9 HONW-13-006800 Honeywell Android 13 must be configured to not display the following (work profile) notifications when the device is locked: [selection: a. email notifications b. calendar appointments c. contact associated with phone call notification d. text message notification e. other application-based notifications f. all notifications]. (Manual)

Level: CAT II

Configure the Honeywell Android 13 device to not display (work profile) notifications
when the device is locked.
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

## 1.10 HONW-13-007200 Honeywell Android 13 must be configured to disable trust agents. (Manual)

Level: CAT II

Configure the Honeywell Android 13 device to disable trust agents.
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

## 1.11 HONW-13-007400 Honeywell Android 13 must be configured to disable developer modes. (Manual)

Level: CAT II

Configure the Honeywell Android 13 device to disable developer modes.
On the EMM console:
COBO:
1. Open "Set user restrictions".
2. Toggle "Disallow debugging features" to "ON".
COPE:
1. Open "Set user restrictions".
2. Toggle "Disallow debugging features" to "ON".
3. Open "Set user restrictions on parent".
4. Toggle "Disallow debugging features" to "ON".

## 1.12 HONW-13-007700 Honeywell Android 13 must be configured to display the DOD advisory warning message at startup or each time the user unlocks the device. (Manual)

Level: CAT III

Configure the DOD warning banner by either of the following methods (required text is
found in the Discussion):
1. By placing the DOD warning banner text in the user agreement signed by each
Honeywell Android 13 device user (preferred method).
2. By configuring the warning banner text on the EMM console and installing the
banner on each Honeywell Android 13 mobile device.
On the EMM console:
COBO:
1. Open "Lock screen restrictions".
2. Select "Lock screen message".
3. Enter in message.
COPE:
1. Open "Lock screen restrictions".
2. Select "Personal Profile".
3. Select "Lock screen message".
4. Enter in message.

## 1.13 HONW-13-007800 Honeywell Android 13 must be configured to generate audit records for the following auditable events: Detected integrity violations. (Manual)

Level: CAT II

Configure the Honeywell Android 13 device to generate audit records for the following
auditable events: Detected integrity violations.
On the EMM console:
COBO and COPE:
1. Open "Device owner management" section.
2. Toggle "Enable security logging" to "ON".

## 1.14 HONW-13-008400 Honeywell Android 13 must be configured to disable USB mass storage mode. (Manual)

Level: CAT II

Configure the Honeywell Android 13 device to disable USB mass storage mode.
On the EMM console:
COBO:
1. Open "User restrictions".
2. Open "Set user restrictions".
3. Toggle "Disallow USB file transfer" to "ON".
COPE:
1. Open "User restrictions".
2. Open "Set user restrictions on parent".
3. Toggle "Disallow USB file transfer" to "ON".

## 1.15 HONW-13-008500 Honeywell Android 13 must be configured to not allow backup of [all applications, configuration data] to locally connected systems. (Manual)

Level: CAT II

Configure the Honeywell Android 13 device to disable backup to locally connected
systems.
On the EMM console:
COBO and COPE:
1. Open "Device owner management".
2. Toggle "Enable backup service" to "OFF".

## 1.16 HONW-13-008600 Honeywell Android 13 must be configured to not allow backup of [all applications, configuration data] to remote systems. (Manual)

Level: CAT II

Configure the Honeywell Android 13 device to disable backup to remote systems
(including commercial clouds).
On the EMM console:
COBO and COPE:
1. Open "Device owner management".
2. Toggle "Enable backup service" to "OFF".
Note: Because personal accounts cannot be added to the work profile (HONW-13-
009800), this control only impacts personal profile accounts. The site can allow backup
based on local policy.

## 1.17 HONW-13-008700 Honeywell Android 13 must be configured to enable authentication of personal hotspot connections to the device using a preshared key. (Manual)

Level: CAT II

This is a UBE control.
Train users to not change the default Wi-Fi hotspot security setting: 15-character
complex Wi-Fi hotspot preshared key (password) ("WPA2/WPA3-Personal" or WPA3-
Personal"). (Refer to HONW-13-009800.)
If the required preshared key is not set up, train users to use the following procedure to
set up the required setting:
1. Go to Settings \>\> Network & Internet \>\> Hotspot & tethering.
2. Enable "Wi-Fi hotspot".
3. On the left of the slide, tap on "Wi-Fi Hotspot" to bring up the configuration
options.
4. Click on the "Security" link and select either "WPA2/WPA3-Personal" or "WPA3-
Personal".

## 1.18 HONW-13-008900 Honeywell Android 13 must be configured to disable exceptions to the access control policy that prevent [selection: application processes, groups of application processes] from accessing [selection: all, private] data stored by other [selection: application processes, groups of application processes]. (Manual)

Level: CAT II

Configure the Honeywell Android 13 device to enable the access control policy that
prevents [selection: application processes, groups of application processes]  from
accessing [selection: all, private] data stored by other [selection: application processes,
groups of application processes].
Note: All application data is inherently sandboxed and isolated from other applications.
To disable copy/paste on the EMM console:
COPE:
1. Open "User restrictions".
2. Open "Set user restrictions".
3. Toggle "Disallow cross profile copy/paste" to "ON".
4. Toggle "Disallow sharing data into the profile" to "ON".

## 1.19 HONW-13-009000 Honeywell Android 13 must be configured to disable multiuser modes. (Manual)

Level: CAT II

Configure the Honeywell Android 13 device to disable multiuser modes.
On the EMM console:
COBO, COPE, and BYOAD:
1. Open "User restrictions".
2. Open "Set user restrictions".
3. Toggle "Disallow modify accounts" to "ON".
Note: This only applies to the work profile for BYOAD. A user can modify accounts in
the personal profile.

## 1.20 HONW-13-009400 Honeywell Android 13 must be configured to disable Bluetooth or configured via User-Based Enforcement (UBE) to allow Bluetooth for only Headset Profile (HSP), Hands-Free Profile (HFP), and Serial Port Profile (SPP). (Manual)

Level: CAT III

Configure the Honeywell Android 13 device to disable Bluetooth, or if the AO has
approved the use of Bluetooth (for example, for car hands-free use), train the user to
connect to only authorized Bluetooth devices using only HSP, HFP, or SPP Bluetooth-
capable devices (UBE).
To disable Bluetooth, use the following procedure:
On the EMM console:
COBO:
1. Open "User restrictions" section.
2. Toggle "Disallow Bluetooth" to "ON".
COPE:
1. Open "User restrictions on parent" section.
2. Toggle "Disallow Bluetooth" to "ON".
The user training requirement is satisfied in requirement HONW-13-009800.

## 1.21 HONW-13-009500 Honeywell Android 13 must be configured to disable ad hoc wireless client-to-client connection capability. (Manual)

Level: CAT II

Configure the Honeywell Android devices to disallow Wi-Fi Direct.
On the management tool, in the user restrictions, set "Wi-Fi Direct" to "Disallow".
Wi-Fi Direct connections and pairing between devices will become unavailable.

## 1.22 HONW-13-009600 All mobile Honeywell cryptography must be configured to be in FIPS 140-3 validated mode. (Manual)

Level: CAT I

On the MDM console (for SDM660 only):
1. Ask the MDM administrator to edit the following item in DeviceConfig.xml:
2. Modify item: DeviceConfig \>\> HoneywellSetting \>\> EnforceOSFipsMode
3. Value sample: 1: Enable OS FIPS mode; 0: Disable OS FIPS mode.
4. In the MDM console, the MDM administrator will package this DeviceConfig.xml
and push this package to the CN80G device.
On the Honeywell Android 13 device (SDM660 only):
1. Open Settings \>\> Honeywell Settings \>\> FIPS Enforce Mode.
2. Enable "FIPS Enforce Mode".

## 1.23 HONW-13-009800 Honeywell Android 13 users must complete required training. (Manual)

Level: CAT II

All Honeywell Android 13 device users must complete training on the following training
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
devices that contain private keys and report any loss of control so the credentials
can be revoked. Upon device retirement, turn-in, or reassignment, ensure that a
factory data reset is performed prior to device hand-off. Follow mobility service
provider decommissioning procedures as applicable.
• How to configure the following UBE controls (users must configure the control)
on the Honeywell device:
• **Secure use of Calendar Alarm.
• **Local screen mirroring and mirroring procedures (authorized/not authorized for
use).
• **Do not upload DOD contacts via smart call and caller ID services.
• **Do not configure a DOD network (work) VPN profile on any third-party VPN
client installed in the personal space.
• **If Bluetooth connections are approved for mobile device, types of allowed
connections (for example, car hands-free, but not Bluetooth wireless keyboard).
• **How to perform a full device wipe.
• **Use default Wi-Fi hotspot password: 15-character complex Wi-Fi hotspot
preshared password enabled ("WPA2/WPA3-personal").
• AO guidance on acceptable use and restrictions, if any, on downloading and
installing personal apps and data (music, photos, etc.) in the Honeywell device
personal space.

## 1.24 HONW-13-009900 Honeywell Android 13 must be configured to enforce that Wi-Fi Sharing is disabled. (Manual)

Level: CAT II

Configure the Honeywell Android 13 device to disable Wi-Fi Sharing.
Mobile Hotspot must be enabled to enable Wi-Fi Sharing. If the AO has not approved
Mobile Hotspot, and it has been disabled on the EMM console, no further action is
needed.
If Mobile Hotspot is being used, use the following procedure to disable Wi-Fi Sharing:
On the EMM console:
COBO:
1. Open "Set user restrictions".
2. Toggle "Disallow sharing admin configured Wi-Fi" to "ON".
COPE:
1. Open "Set user restrictions on parent".
2. Toggle "Disallow sharing admin configured Wi-Fi" to "ON".

## 1.25 HONW-13-010000 Honeywell Android 13 must have the DOD root and intermediate PKI certificates installed. (Manual)

Level: CAT II

Configure the Honeywell Android 13 device to install DOD root and intermediate
certificates.
On the EMM console, upload DOD root and intermediate certificates as part of a device
and/or work profile.
The current DOD root and intermediate PKI certificates may be obtained in self-
extracting zip files at https://cyber.mil/pki-pke (for NIPRNet).

## 1.26 HONW-13-010100 The Honeywell Android 13 work profile must be configured to prevent users from adding personal email accounts to the work email app. (Manual)

Level: CAT II

Configure the Honeywell Android 13 device to prevent users from adding personal email
accounts to the work email app.
On the EMM console:
COPE:
1. Open "Set user restrictions".
2. Toggle "Disallow modify accounts" to "ON".
Refer to the EMM documentation to determine how to provision users' work email
accounts for the work email app.

## 1.27 HONW-13-010200 The Honeywell Android 13 work profile must be configured to enforce the system application disable list. (Manual)

Level: CAT II

Configure the Honeywell Android 13 device to enforce the system application disable
list.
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
Configure a list of approved Honeywell core and preinstalled apps in the core app
allowlist.

## 1.28 HONW-13-010300 Honeywell Android 13 must be provisioned as a fully managed device and configured to create a work profile. (Manual)

Level: CAT II

Configure the Honeywell Android 13 device as corporate owned with a work profile.
On the EMM console, configure the default enrollment as Corporate Owned and select
"Use for Work & Personal".
Refer to the EMM documentation to determine how to configure the device.

## 1.29 HONW-13-010400 The Honeywell Android 13 work profile must be configured to disable automatic completion of workspace internet browser text input. (Manual)

Level: CAT II

Configure the Chrome browser on the Honeywell Android 13 device work profile to
disable autofill.
On the EMM console:
COPE:
1. Open "Managed Configurations" section.
2. Select the Chrome Browser version from the work profile.
3. Ensure "SearchSuggestEnabled" is turned "OFF".
Refer to the EMM documentation to determine how to configure Chrome Browser
Settings.

## 1.30 HONW-13-010500 The Honeywell Android 13 work profile must be configured to disable the autofill services. (Manual)

Level: CAT II

Configure the Honeywell Android 13 device work profile to disable the autofill services.
On the EMM console:
COPE:
1. Open "Set user restrictions".
2. Toggle "Disable autofill" to "ON".

## 1.31 HONW-13-010600 Honeywell Android 13 must be configured to disallow configuration of date and time. (Manual)

Level: CAT II

Configure the Honeywell Android 13 device to set auto network time.
On the EMM console:
COBO:
1. Open "Set user restrictions".
2. Toggle "Disallow config date time" to "ON".
COPE:
1. Open "Set user restrictions on parent".
2. Toggle "Disallow config date time" to "ON".

## 1.32 HONW-13-010800 Android 13 devices must have the latest available Honeywell Android 13 operating system installed. (Manual)

Level: CAT I

Install the latest released version of the Honeywell Android 13 operating system on all
managed Honeywell devices.
Note: Honeywell Android device operating system updates are released directly by
Honeywell or can be distributed via the EMM. Check each device manufacturer and/or
carriers for current updates.

## 1.33 HONW-13-010900 Android 13 devices must be configured to disable the use of third-party keyboards. (Manual)

Level: CAT III

Configure the Honeywell Android 13 device to disallow the use of third-party keyboards.
On the EMM console:
COBO and COPE:
1. Open "Input methods".
2. Tap "Set input methods".
3. Select only the approved keyboard.
Additionally, administrators can configure application allowlists for Honeywell Play that
do not have any third-party keyboards for user installation.

## 1.34 HONW-13-011000 Android 13 devices must be configured to enable Common Criteria (CC) mode. (Manual)

Level: CAT III

Configure the Honeywell Android 13 device to implement CC mode.
On the EMM console:
COBO and COPE:
1. Open "Device owner management".
2. Toggle "Enable Common Criteria mode" to "ON".

## 1.35 HONW-13-012200 Honeywell Android 13 must be configured to disable all data signaling over [assignment: list of externally accessible hardware ports (for example, USB)]. (Manual)

Level: CAT II

Configure the Honeywell Android 13 device to disable the USB port (except for charging
the device).
COPE and COBO:
On the EMM console:
1. Open "Set user restrictions".
2. Toggle "Enable USB" to "OFF".

## 1.36 HONW-13-012300 Honeywell Android 13 must allow only the administrator (EMM) to install/remove DOD root and intermediate PKI certificates. (Manual)

Level: CAT II

Configure the Honeywell Android 13 device to prevent a user from removing DOD root
and intermediate PKI certificates.
On the EMM console:
1. Open "Set user restrictions".
2. Toggle "Disallow config credentials" to "ON".
Appendix: Summary Table
CIS Benchmark Recommendation Set
Correctly
Yes No
1 STIG RULES
1.1 HONW-13-002800 (Manual)  
1.2 HONW-13-006000 (Manual)  
 1.3 HONW-13-006100 (Manual)
1.4 HONW-13-006300 (Manual)  
1.5 HONW-13-006400 (Manual)  
1.6 HONW-13-006500 (Manual)  
 1.7 HONW-13-006600 (Manual)
1.8 HONW-13-006700 (Manual)  
1.9 HONW-13-006800 (Manual)  
1.10 HONW-13-007200 (Manual)  
1.11 HONW-13-007400 (Manual)  
 1.12 HONW-13-007700 (Manual)
1.13 HONW-13-007800 (Manual)  
1.14 HONW-13-008400 (Manual)  
1.15 HONW-13-008500 (Manual)  
 1.16 HONW-13-008600 (Manual)
1.17 HONW-13-008700 (Manual)  
1.18 HONW-13-008900 (Manual)  
1.19 HONW-13-009000 (Manual)  
CIS Benchmark Recommendation Set
Correctly
Yes No
1.20 HONW-13-009400 (Manual)  
1.21 HONW-13-009500 (Manual)  
1.22 HONW-13-009600 (Manual)  
 1.23 HONW-13-009800 (Manual)
1.24 HONW-13-009900 (Manual)  
1.25 HONW-13-010000 (Manual)  
1.26 HONW-13-010100 (Manual)  
 1.27 HONW-13-010200 (Manual)
1.28 HONW-13-010300 (Manual)  
1.29 HONW-13-010400 (Manual)  
1.30 HONW-13-010500 (Manual)  
1.31 HONW-13-010600 (Manual)  
1.32 HONW-13-010800 (Manual)  
1.33 HONW-13-010900 (Manual)  
1.34 HONW-13-011000 (Manual)  
1.35 HONW-13-012200 (Manual)  
 1.36 HONW-13-012300 (Manual)
Appendix: Change History
Date Version Changes for this version
08/27/2025 1.0.0 Initial CIS Release
