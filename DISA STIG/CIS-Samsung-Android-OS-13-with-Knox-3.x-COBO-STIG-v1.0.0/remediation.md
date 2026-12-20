# Remediation steps - CIS Samsung Android OS 13 with Knox 3.x COBO STIG Benchmark v1.0.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 KNOX-13-110010 Samsung Android must be enrolled as a COBO device. (Manual)

Level: CAT II

Enroll the Samsung Android devices in a DOD-approved use case.
On the management tool, configure the default enrollment as "Fully managed".
Refer to the management tool documentation to determine how to configure the device
enrollment.

## 1.2 KNOX-13-110020 Samsung Android must be configured to display the DOD advisory warning message at startup or each time the user unlocks the device. (Manual)

Level: CAT III

Configure the DOD warning banner by either of the following methods (required text is
found in the Vulnerability Description):
Method #1: Place the DOD warning banner in the user agreement signed by each
Samsung Android device user (preferred method).
Method #2: Configure the warning banner text in the lock screen message on each
managed mobile device.
On the management tool, in the device restrictions section, set "Lock Screen Message"
to the DOD-mandated warning banner text.

## 1.3 KNOX-13-110030 Samsung Android must be configured to not allow passwords that include more than four repeating or sequential characters. (Manual)

Level: CAT II

Configure the Samsung Android devices to disallow passwords containing more than
four repeating or sequential characters.
On the management tool, in the device password policies, set "minimum password
quality" to "Numeric(Complex)" or better.
If the management tool does not support "Numeric(Complex)" but does support
"Numeric", KPE can be used to achieve STIG compliance. In this case, configure this
policy with value "Numeric" and use an additional KPE policy (innately by the
management tool or via KSP) "Maximum Numeric Sequence Length" with value "4".

## 1.4 KNOX-13-110040 Samsung Android must be configured to enable a screen-lock policy that will lock the display after a period of inactivity. (Manual)

Level: CAT II

Implement a "minimum password quality" (see requirement KNOX-13-110030).

## 1.5 KNOX-13-110050 Samsung Android must be configured to enforce a minimum password length of six characters. (Manual)

Level: CAT II

Configure the Samsung Android devices to enforce a minimum password length of six
characters.
On the management tool, in the device password policies, set "minimum password
length" to "6".

## 1.6 KNOX-13-110060 Samsung Android must be configured to not allow more than 10 consecutive failed authentication attempts. (Manual)

Level: CAT II

Configure the Samsung Android devices to allow only 10 or fewer consecutive failed
authentication attempts.
On the management tool, in the device password policies, set "max password failures
for local wipe" to "10" attempts or less.
A device password must be set for "max password failures for local wipe" to become
active.

## 1.7 KNOX-13-110070 Samsung Android must be configured to lock the display after 15 minutes (or less) of inactivity. (Manual)

Level: CAT II

Configure the Samsung Android devices to lock the device display after 15 minutes (or
less) of inactivity.
On the management tool, in the device password policies, set "max time to screen lock"
to "15 minutes" or less.
A device password must be set for "max time to screen lock" to become active.

## 1.8 KNOX-13-110080 Samsung Android must be configured to disable authentication mechanisms providing user access to protected data other than a Password Authentication Factor, including face recognition. (Manual)

Level: CAT II

Configure the Samsung Android devices to disable Face Recognition.
This policy is included to allow a Samsung Android device to be deployed without an
activated KPE premium license. If a license is activated, Facial Recognition will be
automatically disabled. In this case, this policy does not need to be configured for STIG
compliance, as Face as a biometric will be disabled.
On the management tool, in the device restrictions, set "Face recognition" to "Disable".

## 1.9 KNOX-13-110090 Samsung Android must be configured to enable a screen-lock policy that will lock the display after a period of inactivity - Disable trust agents. (Manual)

Level: CAT II

Configure the Samsung Android devices to disable Trust Agents.
On the management tool, in the device restrictions, set "Trust Agents" to "Disable".

## 1.10 KNOX-13-110100 Samsung Android must be configured to not allow backup of all applications and configuration data to remote systems. • Disable Backup Services. (Manual)

Level: CAT II

Configure the Samsung Android devices to disable backup to remote systems (including
commercial clouds).
On the management tool, in the device restrictions, set "Backup service" to "Disable".

## 1.11 KNOX-13-110110 Samsung Android must be configured to disable developer modes. (Manual)

Level: CAT II

Configure the Samsung Android devices to disable developer modes.
On the management tool, in the device restrictions, set "Debugging Features" to
"Disallow".

## 1.12 KNOX-13-110120 Samsung Android must be configured to disable all Bluetooth profiles except for HSP (Headset Profile), HFP (Hands-Free Profile), SPP (Serial Port Profile), A2DP (Advanced Audio Distribution Profile), AVRCP (Audio/Video Remote Control Profile), and PBAP (Phone Book Access Profile). (Manual)

Level: CAT III

Configure the Samsung Android devices to disable Bluetooth, or if the AO has approved
the use of Bluetooth (for example, for hands-free use), train users to only pair devices
which support HSP, HFP, SPP, A2DP, AVRCP, PBAP profiles.
On the management tool, in the device restrictions section, set "Bluetooth" to the AO-
approved selection; "Allow" - if the AO has approved the use of Bluetooth - or
"Disallow", if not.
The user training requirement is satisfied in requirement KNOX-13-110300.

## 1.13 KNOX-13-110130 Samsung Android must be configured to enable encryption for data at rest on removable storage media or, alternately, the use of removable storage media must be disabled. (Manual)

Level: CAT I

Configure the Samsung Android devices to enable data at rest protection for removable
media, or alternatively, disable their use.
This requirement is not applicable for devices that do not support removable storage
media.
On the management tool, in the device restrictions, set "Mount physical media" to
"Disallow".
This disables the use of all removable storage, e.g., micro SD cards, USB thumb drives,
etc.
If the deployment requires the use of micro SD cards, KPE can be used to allow its
usage in a STIG-approved configuration. In this case, do not configure the policy above,
and instead:
On the management tool, in the device restrictions, set "Enforce external storage
encryption" to "enable".

## 1.14 KNOX-13-110140 Samsung Android must be configured to disable USB mass storage mode. (Manual)

Level: CAT II

Configure the Samsung Android devices to disable USB mass storage mode.
On the management tool, in the device restrictions, set "USB file transfer" to "Disallow".
DeX drag and drop file transfer capabilities will be prohibited, but all other DeX
capabilities remain useable.

## 1.15 KNOX-13-110150 Samsung Android must be configured to not allow backup of all applications and configuration data to locally connected systems. (Manual)

Level: CAT II

Verify "USB file transfer" has been "Disallowed" (see requirement KNOX-13-110140).

## 1.16 KNOX-13-110160 Samsung Android must be configured to enable authentication of personal hotspot connections to the device using a pre-shared key. (Manual)

Level: CAT II

Configure the Samsung Android devices to enable authentication of personal hotspot
connections to the device using a pre-shared key.
On the management tool, in the device restrictions, set "Configure tethering" to
"Disallow".
If the deployment requires the use of Mobile Hotspot and Tethering, KPE policy can be
used to allow its usage in a STIG-approved configuration. In this case, do not configure
the policy above, and instead:
On the management tool, in the device Wi-Fi section, set "Unsecured hotspot" to
"Disallow" and add Training Topic "Don't use Wi-Fi Sharing" (see supplemental
document for additional information).

## 1.17 KNOX-13-110170 Samsung Android must be configured to disallow configuration of the device's date and time. (Manual)

Level: CAT II

Configure the Samsung Android devices to disallow users from changing the date and
time.
On the management tool, in the device restrictions, set "Configure Date/Time" to
"Disallow".

## 1.18 KNOX-13-110180 Samsung Android must have the DOD root and intermediate PKI certificates installed. (Manual)

Level: CAT II

Install the DOD root and intermediate PKI certificates into the Samsung Android
devices.
The current DOD root and intermediate PKI certificates may be obtained in self-
extracting zip files at https://cyber.mil/pki-pke (for NIPRNet).
On the management tool, in the device policy management, install the DOD root and
intermediate PKI certificates.

## 1.19 KNOX-13-110190 Samsung Android must be configured to enforce an application installation policy by specifying an application allowlist that restricts applications by the following characteristics: Names. (Manual)

Level: CAT II

Configure Samsung Android devices to allow users to install only applications that have
been approved by the AO.
In addition to any local policy, the AO must not approve applications that have certain
prohibited characteristics, these are covered in KNOX-13-110200.
On the management tool, in the app catalog for managed Google Play, add each AO-
approved app to be available.
Note: Managed Google Play is an allowed App Store.

## 1.20 KNOX-13-110200 Samsung Android must be configured to not allow installation of applications with the following characteristics: • Back up MD data to non-DOD cloud servers (including user and application access to cloud backup services); • Transmit MD diagnostic data to non-DOD servers; • Voice assistant application if available when MD is locked; • Voice dialing application if available when MD is locked; • Allows synchronization of data or applications between devices associated with user; and • Allows unencrypted (or encrypted but not FIPS 140-2 validated) data sharing with other MDs or printers. (Manual)

Level: CAT II

The Authorizing Official (AO) must not approve applications with the following
characteristics for installation by users in the Device:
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
Implement "managed Google Play" (see requirement KNOX-13-110190).

## 1.21 KNOX-13-110210 Samsung Android must be configured to not display the following (Work Environment) notifications when the device is locked: All notifications. (Manual)

Level: CAT II

Configure the Samsung Android devices to not display (Work Environment) notifications
when the device is locked.
On the management tool, in the device restrictions section, set "Unredacted
Notifications" to "Disallow".

## 1.22 KNOX-13-110220 Samsung Android must be configured to enable audit logging. (Manual)

Level: CAT II

Configure the Samsung Android devices to enable audit logging.
On the management tool, in the device restrictions section, set "Security logging" to
"Enable".

## 1.23 KNOX-13-110230 Samsung Android must be configured to prevent users from adding personal email accounts to the work email app. (Manual)

Level: CAT II

Configure the Samsung Android devices to prevent users from adding personal email
accounts to the work email app.
On the management tool, in the device restrictions, set "Modify accounts" to "Disallow".

## 1.24 KNOX-13-110240 Samsung Android must be configured to not allow backup of all applications, configuration data to remote systems. • Disable Data Sync Framework. (Manual)

Level: CAT II

Implement "Disallow modify accounts" (see requirement KNOX-13-110230).

## 1.25 KNOX-13-110260 Samsung Android must allow only the Administrator (management tool) to perform the following management function: Install/remove DOD root and intermediate PKI certificates. (Manual)

Level: CAT II

Configure the Samsung Android devices to prevent users from removing DOD root and
intermediate PKI certificates.
On the management tool, in the device restrictions, set "Configure credentials" to
"Disallow".

## 1.26 KNOX-13-110270 Samsung Android must be configured to enforce an application installation policy by specifying one or more authorized application repositories, including DOD-approved commercial app repository, management tool server, or mobile application store. (Manual)

Level: CAT II

Configure the Samsung Android devices to disable unauthorized application
repositories.
On the management tool, in the device restrictions, set "installs from unknown sources
globally" to "Disallow".
Note: Google Play must not be disabled. Disabling Google Play will cause system
instability and critical updates will not be received.

## 1.27 KNOX-13-110280 Samsung Android must be configured to enable Common Criteria (CC) mode. (Manual)

Level: CAT III

Configure the Samsung Android devices to enable CC mode.
On the management tool, in the device restrictions, set "Common Criteria mode" to
"Enable".

## 1.28 KNOX-13-110290 Samsung Android must not accept the certificate when it cannot establish a connection to determine the validity of a certificate. (Manual)

Level: CAT III

Implement "Common Criteria mode" (see requirement KNOX-13-110280).

## 1.29 KNOX-13-110300 Samsung Android device users must complete required training. (Manual)

Level: CAT II

Have all Samsung device users’ complete training on the following topics. Users should
acknowledge they have reviewed training via a signed User Agreement or similar
written record.
Training topics:
• Operational security concerns introduced by unmanaged
applications/unmanaged personal space including applications using global
positioning system (GPS) tracking.
• Need to ensure no DOD data is saved to the personal space or transmitted from
a personal app (for example, from personal email).
• If the Purebred key management app is used, users are responsible for
maintaining positive control of their credentialed device at all times. The DOD
PKI certificate policy requires subscribers to maintain positive control of the
devices that contain private keys and to report any loss of control so the
credentials can be revoked. Upon device retirement, turn-in, or reassignment,
ensure a factory data reset is performed prior to device hand-off. Follow Mobility
service provider decommissioning procedures as applicable.
• How to configure the following UBE controls (users must configure the control)
on the Samsung device:
1. Secure use of Calendar Alarm.
2. Local screen mirroring and MirrorLink procedures (authorized/not authorized for
use).
3. Do not connect Samsung devices (via either DeX Station or dongle) to any DOD
network via Ethernet connection.
4. Do not upload DOD contacts via smart call and caller ID services.
5. Disable Wi-Fi Sharing.
6. Do not configure a DOD network (work) VPN profile on any third-party VPN client
installed in the personal space.
• AO guidance on acceptable use and restrictions, if any, on downloading and
installing personal apps and data (music, photos, etc.) in the Samsung device
personal space.

## 1.30 KNOX-13-110310 The Samsung Android device must have the latest available Samsung Android operating system (OS) installed. (Manual)

Level: CAT I

Install the latest released version of Samsung Android OS on all managed Samsung
devices.
Note: In most cases, OS updates are released by the wireless carrier (for example,
Sprint, T-Mobile, Verizon Wireless, and ATT).
