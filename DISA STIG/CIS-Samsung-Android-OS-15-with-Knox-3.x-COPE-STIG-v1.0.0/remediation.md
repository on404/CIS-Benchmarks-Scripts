# Remediation steps - CIS Samsung Android OS 15 with Knox 3.x COPE STIG Benchmark v1.0.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 KNOX-15-000700 Samsung Android must not accept the certificate when it cannot establish a connection to determine the validity of a certificate. (Manual)

Level: CAT III

Implement "Common Criteria mode". Refer to requirement KNOX-15-009300.

## 1.2 KNOX-15-004900 Samsung Android must be configured to enforce a minimum password length of six characters. (Manual)

Level: CAT II

Configure the Samsung Android devices to enforce a minimum password length of six
characters.
On the management tool, in the device password policies, set "minimum password
length" to 6.

## 1.3 KNOX-15-005000 Samsung Android must be configured to not allow passwords that include more than four repeating or sequential characters. (Manual)

Level: CAT II

Configure the Samsung Android devices to disallow passwords containing more than
four repeating or sequential characters.
On the management tool, in the device password policies, set "minimum password
quality" to "Numeric(Complex)" or better.
If the management tool does not support "Numeric(Complex)" but does support
"Numeric", Knox Platform for Enterprise (KPE) can be used to achieve STIG
compliance. In this case, configure this policy with value "Numeric" and use an
additional KPE policy (innately by the management tool or via KSP) "Maximum Numeric
Sequence Length" with value 4.

## 1.4 KNOX-15-005100 Samsung Android must be configured to lock the display after 15 minutes (or less) of inactivity. (Manual)

Level: CAT II

Configure the Samsung Android devices to lock the device display after 15 minutes (or
less) of inactivity.
On the management tool, in the device password policies, set "max time to screen lock"
to "15 minutes" or less.
A device password must be set for "max time to screen lock" to become active.

## 1.5 KNOX-15-005200 Samsung Android must be configured to enable a screen-lock policy that will lock the display after a period of inactivity - Disable trust agents. (Manual)

Level: CAT II

Configure the Samsung Android devices to disable Trust Agents.
On the management tool, in the device restrictions, set "Trust Agents" to "Disable".

## 1.6 KNOX-15-005300 Samsung Android must be configured to not allow more than 10 consecutive failed authentication attempts. (Manual)

Level: CAT II

Configure the Samsung Android devices to allow only 10 or fewer consecutive failed
authentication attempts.
On the management tool, in the device password policies, set "max password failures
for local wipe" to 10 attempts or fewer.
A device password must be set for "max password failures for local wipe" to become
active.

## 1.7 KNOX-15-005400 Samsung Android must be configured to enforce an application installation policy by specifying one or more authorized application repositories, including DOD-approved commercial app repository, management tool server, or mobile application store. (Manual)

Level: CAT II

Configure the Samsung Android devices to disable unauthorized application
repositories.
COPE:
On the management tool, in the Work profile restrictions, set "installs from unknown
sources globally" to "Disallow".
COBO:
On the management tool, in the device restrictions, set "installs from unknown sources
globally" to "Disallow".
Note: Google Play must not be disabled. Disabling Google Play will cause system
instability and critical updates will not be received.

## 1.8 KNOX-15-005500 Samsung Android's Work environment must be configured to enforce an application installation policy by specifying an application allowlist that restricts applications by the following characteristics: Names. (Manual)

Level: CAT II

COPE:
Configure the Work profile on Samsung Android devices to allow users to install only
applications that have been approved by the AO.
COBO:
Configure Samsung Android devices to allow users to install only applications that have
been approved by the AO.
In addition to any local policy, the AO must not approve applications that have certain
prohibited characteristic; these are covered in KNOX-15-005600.
On the management tool, in the app catalog for managed Google Play, add each AO-
approved app to be available.
Note: Managed Google Play is an allowed App Store.

## 1.9 KNOX-15-005600 (Manual)

Level: CAT II

The authorizing official (AO) must not approve applications with the following
characteristics for installation by users in the Work profile:
• Backs up MD data to non-DOD cloud servers (including user and application
access to cloud backup services);
• Transmits MD diagnostic data to non-DOD servers;
• Voice assistant application if available when MD is locked;
• Voice dialing application if available when MD is locked;
• Allows synchronization of data or applications between devices associated with
user;
• Payment processing;
• Allows unencrypted (or encrypted but not FIPS 140-2/140-3 validated) data
sharing with other MDs or printers; and
• Backs up its own data to a remote system.
Implement managed Google Play (refer to requirement KNOX-15-005500).

## 1.10 KNOX-15-005700 Samsung Android 15 allowlist must be configured to not include artificial intelligence (AI) applications that process device data in the cloud, including Google Gemini. (Manual)

Level: CAT II

On the EMM console:
1. Review the list of selected Managed Google Play apps.
2. Verify no AI applications that process device data in the cloud, including Google
Gemini, are included.
Note: This restriction does not include Galaxy on device AI. Galaxy on device API is a
"built-in" capability of Android 15 and processes device data on the device.
Disallow modify accounts (refer to requirement KNOX-15-009200).
Apply the "Disallow Intelligence Online Processing" using the KPE API or KSP. The
KPE API is allowIntelligenceOnlineProcessing(false), and the KSP restriction is "Allow
process data only on device", which should be set to "true".

## 1.11 KNOX-15-005800 Samsung Android must be configured to not display the following (Work Environment) notifications when the device is locked: All notifications. (Manual)

Level: CAT II

Configure the Samsung Android devices to not display (Work Environment) notifications
when the device is locked.
On the management tool, in the Work profile restrictions section, set "Unredacted
Notifications" to "Disallow".

## 1.12 KNOX-15-006000 Samsung Android must be configured to enable encryption for data at rest on removable storage media or, alternately, the use of removable storage media must be disabled. (Manual)

Level: CAT I

Configure the Samsung Android devices to enable data-at-rest protection for removable
media, or alternatively, disable their use.
This requirement is not applicable for devices that do not support removable storage
media.
On the management tool, in the device restrictions, set "Mount physical media" to
"Disallow".
This disables the use of all removable storage, e.g., microSD cards, USB thumb drives,
etc.
If the deployment requires the use of microSD cards, Knox Platform for Enterprise
(KPE) can be used to allow them in a STIG-approved configuration. In this case, do not
configure this policy, and instead replace with KPE policy (innately by the management
tool or via Knox Service Plugin [KSP]) "Enforce external storage encryption" with value
"enable".

## 1.13 KNOX-15-006100 Samsung Android must be configured to disable authentication mechanisms providing user access to protected data other than a Password Authentication Factor: Face recognition. (Manual)

Level: CAT II

Note: This requirement is not applicable for specific biometric authentication factors
included in the product's Common Criteria evaluation.
Configure the Samsung Android devices to disable Face Recognition.
On the management tool, in the device restrictions, set "Face Recognition" to "Disable".

## 1.14 KNOX-15-006400 Samsung Android must be configured to disable developer modes. (Manual)

Level: CAT II

Configure the Samsung Android devices to disable developer modes.
On the management tool, in the device restrictions, set "Debugging Features" to
"Disallow".

## 1.15 KNOX-15-006700 Samsung Android must be configured to display the DOD advisory warning message at startup or each time the user unlocks the device. (Manual)

Level: CAT III

Configure the DOD warning banner by either of the following methods (required text is
found in the Vulnerability Description):
Method #1: Place the DOD warning banner in the user agreement signed by each
Samsung Android device user.
Method #2 (preferred method): Configure the warning banner text in the Lock screen
message on each managed mobile device.
On the management tool, in the device restrictions section, set "Lock Screen Message"
to the DOD-mandated warning banner text.

## 1.16 KNOX-15-007200 Samsung Android must be configured to disable USB mass storage mode. (Manual)

Level: CAT II

Configure the Samsung Android devices to disable USB mass storage mode.
On the management tool, in the device restrictions, set "USB file transfer" to "Disallow".
DeX drag and drop file transfer capabilities will be prohibited, but all other DeX
capabilities remain usable.

## 1.17 KNOX-15-007300 Samsung Android must be configured to not allow backup of all applications and configuration data to locally connected systems. (Manual)

Level: CAT II

Ensure "USB file transfer" has been disallowed (refer to requirement KNOX-15-
007200).

## 1.18 KNOX-15-007400 Samsung Android must be configured to not allow backup of all applications, configuration data to remote systems. (This requirement applies to the Work Profile for COPE.) • Disable Data Sync Framework. (Manual)

Level: CAT II

Disallow modify accounts (refer to requirement KNOX-15-009200).

## 1.19 KNOX-15-007700 Samsung Android must be configured to enable authentication of personal hotspot connections to the device using a preshared key. (Manual)

Level: CAT II

This is a "User-Based Enforcement (UBE)" control.
Train users to not change the default Wi-Fi hotspot security setting: 15-character
complex Wi-Fi hotspot preshared key (password) ("WPA2/WPA3-Personal" or WPA3-
Personal"). (KNOX-15-009400).
If the required preshared key is not set up, train users to use the following procedure to
set up the required setting:
1. Click Settings \>\> Network & Internet \>\> Hotspot & tethering.
2. Enable "WiFi hotspot".
3. Tap on the words to the left of the slide called "Wi-Fi Hotspot", to bring up the
configuration options.
4. Click the "Security" link and select "WPA2/WPA3-Personal" or "WPA3-Personal".

## 1.20 KNOX-15-007900 Samsung Android's Work profile must be configured to disable exceptions to the access control policy that prevent application processes and groups of application processes from accessing all data stored by other application processes and groups of application processes. (Manual)

Level: CAT II

Configure the Samsung Android devices to enable an access control policy that
prevents application processes and groups of application processes from accessing all
data stored by other application processes and groups of application processes.
On the management tool, in the Work profile restrictions section, set "Cross profile
copy/paste" to "Disallow".

## 1.21 KNOX-15-008300 Samsung Android must be configured to disable all Bluetooth profiles except for HSP (Headset Profile), HFP (Hands-Free Profile), SPP (Serial Port Profile), A2DP (Advanced Audio Distribution Profile), AVRCP (Audio/Video Remote Control Profile), and PBAP (Phone Book Access Profile). (Manual)

Level: CAT III

Configure the Samsung Android devices to disable Bluetooth, or if the AO has approved
the use of Bluetooth (for example, for hands-free use), train users to only pair devices
that support HSP, HFP, SPP, A2DP, AVRCP, and PBAP profiles.
On the management tool, in the device restrictions section, set "Bluetooth" to the AO-
approved selection: "Allow" if the AO has approved the use of Bluetooth or "Disallow" if
the AO has not approved its use.
The user training requirement is satisfied in requirement KNOX-15-009400.

## 1.22 KNOX-15-008400 Samsung Android must be configured to disable ad hoc wireless client-to-client connection capability. (Manual)

Level: CAT II

Configure the Samsung Android devices to disallow Wi-Fi Direct.
On the management tool, in the user restrictions, set "Wi-Fi Direct" to "Disallow".
Wi-Fi direct connections and pairing between devices will become unavailable.

## 1.23 KNOX-15-008600 Samsung Android's Work environment must allow only the Administrator (management tool) to perform the following management function: Install/remove DOD root and intermediate PKI certificates. (Manual)

Level: CAT II

COPE:
Configure the Samsung Android devices' Work profile to prevent users from removing
DOD root and intermediate PKI certificates.
On the management tool, in the Work profile restrictions, set "Configure credentials" to
"Disallow".
COBO:
Configure the Samsung Android devices to prevent users from removing DOD root and
intermediate PKI certificates.
On the management tool, in the device restrictions, set "Configure credentials" to
"Disallow".

## 1.24 KNOX-15-008800 Samsung Android must be enrolled as a COPE device. (Manual)

Level: CAT II

Enroll the Samsung Android devices in a DOD-approved use case.
On the management tool, configure the default enrollment as "Work profile for company-
owned devices".
Refer to the management tool documentation to determine how to configure the device
enrollment.

## 1.25 KNOX-15-008900 Samsung Android must be configured to disallow configuration of the device's date and time. (Manual)

Level: CAT II

Configure the Samsung Android devices to disallow users from changing the date and
time.
On the management tool, in the device restrictions, set "Configure Date/Time" to
"Disallow".

## 1.26 KNOX-15-009000 Samsung Android's Work profile must have the DOD root and intermediate PKI certificates installed. (Manual)

Level: CAT II

Install the DOD root and intermediate PKI certificates into the Samsung Android devices
(install in Work profile for COPE).
The current DOD root and intermediate PKI certificates may be obtained in self-
extracting zip files at https://cyber.mil/pki-pke (for NIPRNet).
On the management tool, in the device policy management (Work profile for COPE),
install the DOD root and intermediate PKI certificates.

## 1.27 KNOX-15-009100 Samsung Android's Work environment must be configured to enable audit logging. (Manual)

Level: CAT II

Configure the Samsung Android devices' Work profile to enable audit logging. (COPE)
Configure the Samsung Android devices to enable audit logging. (COBO)
On the management tool, in the Work profile restrictions section, set "Security logging"
to "Enable".

## 1.28 KNOX-15-009200 Samsung Android's Work environment must be configured to prevent users from adding personal email accounts to the work email app. (Manual)

Level: CAT II

Configure the Samsung Android devices to prevent users from adding personal email
accounts to the work email app.
On the management tool, in the Work profile restrictions, set "Modify accounts" to
"Disallow". (COPE)
On the management tool, in the device restrictions, set "Modify accounts" to "Disallow".
(COBO)

## 1.29 KNOX-15-009300 Samsung Android's Work profile must be configured to enable Common Criteria (CC) mode. (Manual)

Level: CAT III

Configure the Samsung Android devices to enable CC mode.
On the management tool, in the Work profile restrictions, set "Common Criteria mode"
to "Enable".

## 1.30 KNOX-15-009400 Samsung Android device users must complete required training. (Manual)

Level: CAT II

Have all Samsung device users complete training on the following topics. Users should
acknowledge they have reviewed training via a signed User Agreement or similar
written record.
Training topics:
• Operational security concerns introduced by unmanaged
applications/unmanaged personal space including applications using Global
Positioning System (GPS) tracking.
• Need to ensure no DOD data is saved to the personal space or transmitted from
a personal app (for example, from personal email).
• If the Purebred key management app is used, users are responsible for
maintaining positive control of their credentialed device at all times. The DOD
PKI certificate policy requires subscribers to maintain positive control of the
devices that contain private keys and report any loss of control so the credentials
can be revoked. Upon device retirement, turn-in, or reassignment, ensure a
factory data reset is performed prior to device handoff. Follow Mobility service
provider decommissioning procedures as applicable.
• How to configure the following UBE controls (users must configure the control)
on the Samsung device:
1. Secure use of Calendar Alarm.
2. Local screen mirroring and MirrorLink procedures (authorized/not
authorized for use).
3. Do not connect Samsung devices (via either DeX Station or dongle) to any
DOD network via Ethernet connection.
4. Do not upload DOD contacts via smart call and caller ID services.
5. Do not configure a DOD network (work) VPN profile on any third-party
VPN client installed in the personal space.
6. If Bluetooth connections are approved for mobile device, types of allowed
connections (for example car hands-free, but not Bluetooth wireless
keyboard).
7. How to perform a full device wipe.
8. Use default Wi-Fi hotspot password: 15-character complex Wi-Fi hotspot
preshared password enabled ("WPA2/WPA3-personal").
• AO guidance on acceptable use and restrictions, if any, on downloading and
installing personal apps and data (music, photos, etc.) in the Samsung device
personal space.

## 1.31 KNOX-15-009500 The Samsung Android device must have the latest available Samsung Android operating system (OS) installed. (Manual)

Level: CAT I

Install the latest released version of Samsung Android OS on all managed Samsung
devices.
Note: In most cases, OS updates are released by the wireless carrier (for example, T-
Mobile, Verizon Wireless, and ATT).

## 1.32 KNOX-15-009700 The Samsung Android device must be configured to enforce that Wi-Fi Sharing is disabled. (Manual)

Level: CAT II

Configure the Samsung Android 15 device to disable Wi-Fi Sharing.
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

## 1.33 KNOX-15-009800 The Samsung Android device work profile must be configured to enforce the system application disable list. (Manual)

Level: CAT II

Configure the Samsung Android 15 device to enforce the system application allow list.
The required configuration is the default configuration when the device is enrolled. If the
device configuration is changed, use the following procedure to bring the device back
into compliance:
On the management tool:
1. Open "Apps management" section.
2. Select "unhide apps".
3. Enter names of apps to unhide (allow).
Configure a list of approved Samsung core and preinstalled apps in the core app
allowlist.

## 1.34 KNOX-15-009600 The Samsung Android device must be configured to enable Certificate Revocation List (CRL) status checking. (Manual)

Level: CAT II

Configure the Samsung Android devices to enable CRL revocation checks for all
applications. These revocation checks must be enabled using the Knox KPE APIs.
On the management tool, in the Certificate Policy restrictions, enable "Revocation
Checks" for "All Applications".

## 1.35 KNOX-15-009900 The Samsung Android device must be provisioned as a fully managed device and configured to create a work profile. (Manual)

Level: CAT II

Implement "COPE enrollment" (refer to requirement KNOX-15-008800).

## 1.36 KNOX-15-010000 The Samsung Android device work profile must be configured to disable automatic completion of workspace internet browser text input. (Manual)

Level: CAT II

Configure the Samsung device to disable the autofill functionality.
The required configuration is the default configuration when the device is enrolled. If the
device configuration is changed, use the following procedure to bring the device back
into compliance:
On the management tool:
1. Open the "Managed configurations" section.
2. Select the Chrome Browser version from the work profile.
3. Ensure "PasswordManagerEnabled" is turned "OFF".
4. Ensure "AutofillAddressEnabled" is turned "OFF".
5. Ensure "AutofillCreditCardEnabled" is turned "OFF".

## 1.37 KNOX-15-010100 The Samsung Android device work profile must be configured to disable the autofill services. (Manual)

Level: CAT II

Configure the Samsung device to disable the autofill services.
On the management tool, in the Work profile User restrictions section, set "Disable
autofill" to "Enable".

## 1.38 KNOX-15-010200 The Samsung Android device must be configured to disable the use of third-party keyboards. (Manual)

Level: CAT III

Configure the Samsung device to disallow the use of third-party keyboards.
On the management tool:
1. Open "Input methods".
2. Tap "Set input methods".
3. Select only the approved keyboard.
Additionally, Administrators can configure application allowlists for Google Play that do
not have any third-party keyboards for user installation.

## 1.39 KNOX-15-010300 The Samsung Android device must be configured to disable all data signaling over [assignment: list of externally accessible hardware ports (for example, USB)]. (Manual)

Level: CAT II

Configure the Samsung device to disable the USB port (except for charging the device).
On the management tool: Toggle "Disallow usb file transfer" to "OFF".

## 1.40 KNOX-15-010400 The Samsung Android device must be configured to perform the following management function: Disable Phone Hub. (Manual)

Level: CAT III

Configure the Samsung device to disable the nearby notification and app streaming
policy to disable Phone Hub.
On the management tool:
1. Open "Nearby notification streaming policy".
2. Set "Nearby notification streaming policy" to "Disabled".
3. Open "Nearby app streaming policy".
4. Set "Nearby app streaming policy" to "Disabled".
