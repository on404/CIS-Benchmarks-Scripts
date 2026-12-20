# Remediation steps - CIS Apple iOS iPadOS 18 STIG Benchmark v1.0.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 AIOS-18-001000 Apple iOS/iPadOS 18 must allow the administrator (MDM) to perform the following management function: enable/disable VPN protection across the device and [selection: on a per-app basis, on a per-group of applications processes basis]. (Manual)

Level: CAT III

If a third-party unmanaged VPN app is installed on the iOS 18 device, do not configure
the VPN app with a DOD network VPN profile.

## 1.2 AIOS-18-003000 Apple iOS/iPadOS 18 must not allow backup to remote systems (iCloud). (Manual)

Level: CAT II

Install a configuration profile to disable iCloud backup.

## 1.3 AIOS-18-003200 Apple iOS/iPadOS 18 must not allow backup to remote systems (iCloud document and data synchronization). (Manual)

Level: CAT II

Install a configuration profile to disable iCloud documents and data. This a supervised-
only control.

## 1.4 AIOS-18-003300 Apple iOS/iPadOS 18 must not allow backup to remote systems (iCloud Keychain). (Manual)

Level: CAT II

Install a configuration profile to disable iCloud keychain. This a supervised-only control.

## 1.5 AIOS-18-003450 Apple iOS/iPadOS 18 must not allow backup to remote systems (Cloud Photo Library). (Manual)

Level: CAT II

Install a configuration profile to disable Cloud Photo Library. This a supervised-only
control.

## 1.6 AIOS-18-003500 Apple iOS/iPadOS 18 must not allow backup to remote systems (iCloud Photo Sharing, also known as Shared Stream or Shared Photo Stream). (Manual)

Level: CAT II

Install a configuration profile to disable "Allow Shared PhotoStream". This a supervised-
only control.

## 1.7 AIOS-18-003600 Apple iOS/iPadOS 18 must not allow backup to remote systems (managed applications data stored in iCloud). (Manual)

Level: CAT II

Install a configuration profile to prevent DOD applications from storing data in iCloud.

## 1.8 AIOS-18-003700 Apple iOS/iPadOS 18 must not allow backup to remote systems (enterprise books). (Manual)

Level: CAT II

Install a configuration profile to prevent backup of enterprise books that could contain
DOD sensitive information.

## 1.9 AIOS-18-006500 Apple iOS/iPadOS 18 must be configured to enforce a minimum password length of six characters. (Manual)

Level: CAT II

Install a configuration profile to enforce a minimum passcode length value of six or
greater.

## 1.10 AIOS-18-006600 Apple iOS/iPadOS 18 must be configured to not allow passwords that include more than four repeating or sequential characters. (Manual)

Level: CAT II

Install a configuration profile to disallow more than four sequential or repeating numbers
or letters in the device unlock password.

## 1.11 AIOS-18-006800 Apple iOS/iPadOS 18 must be configured to lock the display after 15 minutes (or less) of inactivity. (Manual)

Level: CAT II

Install a configuration profile to lock the device display after 15 minutes (or less) of
inactivity. This is done by setting "Maximum Auto-Lock time" and "Grace Period for
device lock" so the sum of their values is between 1 and 15 minutes.

## 1.12 AIOS-18-006900 Apple iOS/iPadOS 18 must be configured to not allow more than 10 consecutive failed authentication attempts. (Manual)

Level: CAT II

Install a configuration profile to allow only 10 or fewer consecutive failed authentication
attempts.

## 1.13 AIOS-18-006950 Apple iOS/iPadOS 18 must be configured to enforce a passcode reuse prohibition of at least two generations. (Manual)

Level: CAT I

Install a configuration profile to enforce a passcode reuse prohibition of at least two
generations (passcode history).

## 1.14 AIOS-18-007000 Apple iOS/iPadOS 18 must be configured to enforce an application installation policy by specifying one or more authorized application repositories, including [selection: DOD-approved commercial app repository, MDM server, mobile application store]. (Manual)

Level: CAT II

Install a configuration profile to disable "Allow Trusting New Enterprise App Authors".

## 1.15 AIOS-18-007200 Apple iOS/iPadOS 18 must not include applications with the following characteristics: access to Siri when the device is locked. (Manual)

Level: CAT II

Install a configuration profile to disable Siri while the device is locked.

## 1.16 AIOS-18-007400 (Manual)

Level: CAT II

Install a configuration profile with an allow list of approved apps
(allowlistedAppBundleIDs). Ensure the allow list does not include apps with the
following characteristics:
• Backs up MD data to non-DOD cloud servers (including user and application
access to cloud backup services);
• Transmits MD diagnostic data to non-DOD servers;
• Allows synchronization of data or applications between devices associated with
user;
• Allows unencrypted (or encrypted but not FIPS 140-3 validated) data sharing with
other MDs or printers;
• Backs up its own data to a remote system; and
• Uses AI, which processes data in the cloud (off device). Exception: Apple
Intelligence Private Cloud Compute (PCC).

## 1.17 AIOS-18-007500 Apple iOS/iPadOS 18 must be configured to not display notifications when the device is locked. (Manual)

Level: CAT II

Install a configuration profile to disable the display of notifications when the device is
locked.
Install a configuration profile to disable Notification Center from the device Lock screen.

## 1.18 AIOS-18-007600 Apple iOS/iPadOS 18 must not display notifications (calendar information) when the device is locked. (Manual)

Level: CAT II

Install a configuration profile to disable "Show Today view in Lock screen" from the
device Lock screen.

## 1.19 AIOS-18-008400 Apple iOS/iPadOS 18 must be configured to display the DOD advisory warning message at startup or each time the user unlocks the device. (Manual)

Level: CAT III

Configure the DOD warning banner by either of the following methods (required text is
found in the Vulnerability Discussion):
1. By placing the DOD warning banner text in the user agreement signed by each
iOS device user.
2. By installing a Lock Screen Message payload with the required text (preferred
method).

## 1.20 AIOS-18-009200 Apple iOS/iPadOS 18 must be configured to not allow backup of [all applications, configuration data] to locally connected systems. (Manual)

Level: CAT II

Install a configuration profile to disable backup of managed apps.

## 1.21 AIOS-18-009700 Apple iOS/iPadOS 18 must not allow non-DOD applications to access DOD data. (Manual)

Level: CAT II

Install a configuration profile to prevent non-DOD applications from accessing DOD
data.

## 1.22 AIOS-18-009800 Apple iPadOS 18 must be configured to disable multiuser modes. (Manual)

Level: CAT II

Disable multiuser mode (shared iPad) in the MDM console for iPadOS devices.

## 1.23 AIOS-18-009900 Apple iOS/iPadOS 18 must be configured to [selection: wipe protected data, wipe sensitive data] upon unenrollment from MDM. (Manual)

Level: CAT II

Install a configuration profile to delete all managed apps upon device unenrollment.

## 1.24 AIOS-18-010000 Apple iOS/iPadOS 18 must be configured to [selection: remove Enterprise applications, remove all noncore applications (any nonfactory-installed application)] upon unenrollment from MDM. (Manual)

Level: CAT II

Install a configuration profile to delete all managed apps upon device unenrollment.

## 1.25 AIOS-18-010200 Apple iOS/iPadOS 18 must be configured to disable ad hoc wireless client-to-client connection capability. (Manual)

Level: CAT II

Install a configuration profile to disable the AllowAirDrop control in the management
tool. This is a supervised-only control.

## 1.26 AIOS-18-010400 Apple iOS/iPadOS 18 must require a valid password be successfully entered before the mobile device data is unencrypted. (Manual)

Level: CAT I

Install a configuration profile to require a password to unlock the device.

## 1.27 AIOS-18-010500 Apple iOS/iPadOS 18 must implement the management setting: limit Ad Tracking. (Manual)

Level: CAT III

Install a configuration profile to limit advertisers' ability to track the user's web browsing
preferences.

## 1.28 AIOS-18-010600 Apple iOS/iPadOS 18 must implement the management setting: not allow automatic completion of Safari browser passcodes. (Manual)

Level: CAT III

Install a configuration profile to disable the AutoFill capability in the Safari app.

## 1.29 AIOS-18-010700 Apple iOS/iPadOS 18 must implement the management setting: encrypt backups/Encrypt local backup. (Manual)

Level: CAT II

Install a configuration profile to force encrypted backups to iCloud.

## 1.30 AIOS-18-010800 Apple iOS/iPadOS 18 must implement the management setting: not allow use of Handoff. (Manual)

Level: CAT III

Install a configuration profile to disable continuation of activities among devices and
workstations. This a supervised-only control.

## 1.31 AIOS-18-010850 Apple iOS/iPadOS 18 must implement the management setting: not allow use of iPhone widgets on Mac. (Manual)

Level: CAT III

Install a configuration profile to disable the installation of iPhone widgets on Mac. This a
supervised-only control.

## 1.32 AIOS-18-010900 Apple iOS/iPadOS 18 must implement the management setting: require the user to enter a password when connecting to an AirPlay-enabled device. (Manual)

Level: CAT III

Install a configuration profile to require the user to enter a password when connecting to
an AirPlay-enabled device.

## 1.33 AIOS-18-010950 Apple iOS/iPadOS 18 must implement the management setting: require passcode for incoming Airplay connection requests. (Manual)

Level: CAT III

Install a configuration profile to require that incoming AirPlay connection requests enter
a password when connecting to a DOD iOS/iPadOS device.

## 1.34 AIOS-18-011000 Apple iOS/iPadOS 18 must implement the management setting: disable Allow MailDrop. (Manual)

Level: CAT II

Configure the Apple iOS/iPadOS configuration profile to disable "Allow MailDrop".

## 1.35 AIOS-18-011200 iPhone and iPad must have the latest available iOS/iPadOS operating system installed. (Manual)

Level: CAT I

Install the latest release version of Apple iOS/iPadOS on all managed iOS devices.

## 1.36 AIOS-18-011300 Apple iOS/iPadOS 18 must implement the management setting: use SSL for Exchange ActiveSync. (Manual)

Level: CAT II

Install a configuration profile to use SSL for Exchange ActiveSync incoming mail.

## 1.37 AIOS-18-011400 Apple iOS/iPadOS 18 must implement the management setting: not allow messages in an ActiveSync Exchange account to be forwarded or moved to other accounts in the Apple iOS/iPadOS 18 Mail app. (Manual)

Level: CAT II

Install a configuration profile to prevent Exchange messages from being moved or
forwarded between email accounts.

## 1.38 AIOS-18-011500 Apple iOS/iPadOS 18 must implement the management setting: treat AirDrop as an unmanaged destination. (Manual)

Level: CAT II

Install a configuration profile to treat AirDrop as an unmanaged destination.

## 1.39 AIOS-18-011600 Apple iOS/iPadOS 18 must implement the management setting: not have any Family Members in Family Sharing. (Manual)

Level: CAT III

The user must either remove all members from the Family Group on the iPhone and
iPad or associate the device with an Apple ID that is not a member of a Family Group.

## 1.40 AIOS-18-011700 Apple iOS/iPadOS 18 must implement the management setting: not share location data through iCloud. (Manual)

Level: CAT II

The user must configure Apple iOS/iPadOS to disable location sharing through iCloud.

## 1.41 AIOS-18-011800 Apple iOS/iPadOS 18 must implement the management setting: force Apple Watch wrist detection. (Manual)

Level: CAT III

Install a configuration profile to force Apple Watch wrist detection.

## 1.42 AIOS-18-011900 Apple iOS/iPadOS 18 users must complete required training. (Manual)

Level: CAT II

Have all iPhone and iPad users complete training on the following topics. Users must
acknowledge receipt of training via a signed User Agreement or similar written record.
Training topics:
• Operational security concerns introduced by unmanaged applications, including
applications using global positioning system (GPS) tracking.
• Must ensure no DOD data is saved in an unmanaged app or transmitted from a
personal app (for example, from personal email).
• If the Purebred key management app is used, users are responsible for
maintaining positive control of their credentialed device at all times. The DOD
PKI certificate policy requires subscribers to maintain positive control of the
devices that contain private keys and report any loss of control so the credentials
can be revoked. Upon device retirement, turn in, or reassignment, ensure a
factory data reset is performed prior to device handoff. Follow mobility service
provider decommissioning procedures as applicable.
• How to configure the following UBE controls (users must configure the control)
and other controls on the iPhone and iPad:
o Remove Family Sharing.
o Disable Shared Location.
o Disable Wi-Fi Assist.
o Use AirPrint only with AO-approved printers and print servers (see the
Multifunction Device and Network Printers STIG for requirements).
o Turn off "Apps" under "Automatic Downloads" in the "iTunes & App Store"
section of the Settings app on the iPhone and iPad.
o Secure use of Calendar Alarm.
o Do not configure a DOD network (work) VPN profile on any third-party
unmanaged VPN app.
o Disable iPhone and iPad radios using controls under "Settings" instead of
"Control Center".
• AO guidance on acceptable use and restrictions, if any, on downloading and
installing personal apps and data (music, photos, etc.).

## 1.43 AIOS-18-012000 A managed photo app must be used to take and store work-related photos. (Manual)

Level: CAT II

Install a managed photos app to take and manage work-related photos.

## 1.44 AIOS-18-012200 Apple iOS/iPadOS 18 must implement the management setting: enable USB Restricted Mode. (Manual)

Level: CAT II

Install a configuration profile to configure "Allow USB Restricted Mode" to "True" in the
management tool. This a supervised-only control.
Note: The default configuration setting for "allow USB Restricted Mode" is "True" in
most MDM products. This is the required setting. When set correctly, nothing will be
listed in the Restrictions profile, and the user will be able to toggle USB accessories
on/off.
Note: This control is called "Allow USB accessories while device is locked" in Apple
Configurator, and the control logic is opposite to what is listed here. Ensure the MDM
policy rule is set correctly (to disable USB accessory connections when the device is
locked).

## 1.45 AIOS-18-012300 Apple iOS/iPadOS 18 must not allow managed apps to write contacts to unmanaged contacts accounts. (Manual)

Level: CAT III

Install a configuration profile to prevent managed apps from writing contacts to
unmanaged contacts accounts.

## 1.46 AIOS-18-012400 Apple iOS/iPadOS 18 must not allow unmanaged apps to read contacts from managed contacts accounts. (Manual)

Level: CAT III

Install a configuration profile to prevent unmanaged apps from reading contacts from
managed contacts accounts.

## 1.47 AIOS-18-012600 Apple iOS/iPadOS 18 must implement the management setting: disable paired Apple Watch. (Manual)

Level: CAT II

Install a configuration profile to disable the Apple Watch control in the management tool.
This a supervised-only control.

## 1.48 AIOS-18-012500 Apple iOS/iPadOS 18 must implement the management setting: disable AirDrop. (Manual)

Level: CAT II

Install a configuration profile to disable the AllowAirDrop control in the management
tool. This is a supervised-only control.

## 1.49 AIOS-18-012650 Apple iOS/iPadOS 18 must implement the management setting: approved Apple Watches must be managed by an MDM. (Manual)

Level: CAT II

If the AO has not approved the use of Apple Watch with DOD-owned iPhones, this
requirement is not applicable.
If the AO has approved the use of Apple Watch with DOD-owned iPhones, enroll the
Apple Watch in MDM management.
Note: The iPhone paired to the Apple Watch must be supervised for the MDM to
manage the Apple Watch.

## 1.50 AIOS-18-012700 Apple iOS/iPadOS 18 must disable "Password AutoFill" in browsers and applications. (Manual)

Level: CAT II

Install a configuration profile to disable allow Password AutoFill in the management tool.
This a supervised-only control.

## 1.51 AIOS-18-012800 Apple iOS/iPadOS 18 must disable "Allow setting up new nearby devices". (Manual)

Level: CAT II

Install a configuration profile to disable allow setting up new nearby devices in the
management tool. This a supervised-only control.

## 1.52 AIOS-18-012900 Apple iOS/iPadOS 18 must disable password proximity requests. (Manual)

Level: CAT II

Install a configuration profile to disable "allow password proximity requests" in the
management tool. This a supervised-only control.

## 1.53 AIOS-18-013000 Apple iOS/iPadOS 18 must disable password sharing. (Manual)

Level: CAT II

Install a configuration profile to disable allow password proximity sharing in the
management tool. This a supervised-only control.

## 1.54 AIOS-18-013100 Apple iOS/iPadOS 18 must disable "Find My Friends" in the "Find My" app. (Manual)

Level: CAT III

Install a configuration profile to disable "Find My Friends" in the Find My app and "Allow
modifying Find My Friends" in the management tool. This a supervised-only control.

## 1.55 AIOS-18-013200 The Apple iOS/iPadOS 18 must be supervised by the MDM. (Manual)

Level: CAT II

Use one of the following methods to supervise iOS and iPadOS devices managed by
the DOD mobile service provider.
Method 1:
• Register all current and new iOS and iPadOS devices in the DOD mobile service
provider's Automated Device Management/Apple Business Manager (ABM)
account.
• Enable supervision of managed iOS/iPadOS devices in the MDM.
Method 2:
• Configure each iOS/iPadOS device using the Apple Configurator tool for
Supervision.
• This method is usually only appropriate when MDM management of the DOD
Apple device is not appropriate or an older device cannot be registered in ABM.

## 1.56 AIOS-18-013300 Apple iOS/iPadOS 18 must disable "Allow USB drive access in Files app" if the authorizing official (AO) has not approved the use of DOD-approved USB storage drives with iOS/iPadOS devices. (Manual)

Level: CAT II

If the AO has not approved the use of USB drives to load files to Apple devices, install a
configuration profile to disable "Allow USB drive access in Files app".

## 1.57 AIOS-18-013400 The Apple iOS must be configured to disable automatic transfer of diagnostic data to an external device other than an MDM service with which the device has enrolled. (Manual)

Level: CAT III

Install a configuration profile to disable sending diagnostic data to an organization other
than DOD.

## 1.58 AIOS-18-013500 Apple iOS must implement the management setting: not allow a user to remove Apple iOS configuration profiles that enforce DOD security requirements. (Manual)

Level: CAT II

Configure the Apple iOS configuration profile so that it can never be removed.
The procedure for implementing this control will vary depending on the MDM/EMM used
by the mobile service provider.
When using Apple Configurator, under "General Security", configure "Security" to
"Never" and "Automatically Remove Profile" to "Never".

## 1.59 AIOS-18-014300 Apple iOS/iPadOS 18 must disable "Allow network drive access in Files access". (Manual)

Level: CAT II

Install a configuration profile to disable "Allow network drive access in Files access".

## 1.60 AIOS-18-014400 Apple iOS/iPadOS 18 must disable connections to Siri servers for the purpose of dictation. (Manual)

Level: CAT II

Configure the Apple iOS configuration profile to disable connections to Siri servers for
the purpose of dictation. This a supervised-only control.
The procedure for implementing this control will vary depending on the MDM/EMM used
by the mobile service provider.
In the MDM console, select "disable connections to Siri servers for the purpose of
dictation".

## 1.61 AIOS-18-014500 Apple iOS/iPadOS 18 must disable connections to Siri servers for the purpose of translation. (Manual)

Level: CAT II

Configure the Apple iOS configuration profile to disable connections to Siri servers for
the purpose of translation.
The procedure for implementing this control will vary depending on the MDM/EMM used
by the mobile service provider.
In the MDM console, select "disable connections to Siri servers for the purpose of
translation".

## 1.62 AIOS-18-014600 Apple iOS/iPadOS 18 must disable copy/paste of data from managed to unmanaged applications. (Manual)

Level: CAT II

Configure the Apple iOS configuration profile to disable copy/paste of data from
managed to unmanaged applications.
The procedure for implementing this control will vary depending on the MDM/EMM used
by the mobile service provider.
In the MDM console, set "Require managed pasteboard" to "True".

## 1.63 AIOS-18-014700 Apple iOS/iPadOS 18 must have DOD root and intermediate PKI certificates installed. (Manual)

Level: CAT II

Install DOD intermediate and root certificates on managed mobile devices using the
MDM.

## 1.64 AIOS-18-014800 Apple iOS/iPadOS 18 must be configured to disable "Auto Unlock" of the iPhone by an Apple Watch. (Manual)

Level: CAT II

If the AO has not approved the use of Apple Watch with DOD-owned iPhones, configure
the Apple iOS configuration profile to disable "Allow auto unlock".
The procedure for implementing this control will vary depending on the MDM/EMM used
by the mobile service provider.
In the MDM console, set "Allow auto unlock" to "False".
This requirement will become "Supervised only" in a future iOS/iPadOS release.

## 1.65 AIOS-18-014900 Apple iOS/iPadOS 18 must disable the installation of alternative marketplace apps. (Manual)

Level: CAT II

Install a configuration profile to disable the installation of alternative marketplace apps.
This a supervised-only control.

## 1.66 AIOS-18-015000 Apple iOS/iPadOS 18 must disable app installation from a website. (Manual)

Level: CAT II

Install a configuration profile to disable app installation from a website.

## 1.67 AIOS-18-015100 Apple iOS/iPadOS 18 must delete eSIM content when the device is erased. (Manual)

Level: CAT II

Install a configuration profile to delete eSIM content when the device is erased.

## 1.68 AIOS-18-015400 Apple iOS/iPadOS 18 must disable ChatGPT and other external AI app connections in Apple Intelligence. (Manual)

Level: CAT II

Install a configuration profile to disable ChatGPT and other external AI app connections
for Apple Intelligence. -Set allowExternalIntelligenceIntegrations to False -Set
allowExternalIntelligenceIntegrationsSignIn to False

## 1.69 AIOS-18-015500 Apple iOS/iPadOS 18 must disable the download of iOS/iPadOS beta updates. (Manual)

Level: CAT II

Install a configuration profile to disable the installation of new configuration profiles. This
will block the download and installation of beta iOS and iPadOS updates. This is a
supervised-only control.

## 1.70 AIOS-18-015600 Apple iOS/iPadOS 18 must disable the ability to hide apps. (Manual)

Level: CAT I

Install a configuration profile to disable hiding apps on iPhones and iPads.

## 1.71 AIOS-18-015700 Apple iOS/iPadOS 18 must disable recording cell phone calls on the iPhone. (Manual)

Level: CAT II

Install a configuration profile to disable recording cell phone calls.

## 1.72 AIOS-18-015800 Apple iOS/iPadOS 18 must disable iPhone Mirroring on Mac. (Manual)

Level: CAT II

Install a configuration profile to disable iPhone Mirroring on Mac. This is a supervised-
only control.

## 1.73 AIOS-18-016000 Apple iOS/iPadOS 18 must disable the ability of the user to wipe the device. (Manual)

Level: CAT II

Install a configuration profile to disable "Allow Erase All Content and Settings". This is a
supervised-only control.

## 1.74 AIOS-18-016100 Apple iOS/iPadOS 18 must disable the use of voice assistant (Siri) unless required to meet Section 508 compliance requirements. (Manual)

Level: CAT III

Install a configuration profile to disable "Allow Siri" unless required to meet Section 508
compliance requirements.

## 1.75 AIOS-18-016200 Apple iOS/iPadOS 18 must disable the use of voice assistant (Show user-generated content in Siri) unless required to meet Section 508 compliance requirements. (Manual)

Level: CAT III

Install a configuration profile to disable "Show user-generated content in Siri" unless
required to meet Section 508 compliance requirements. This is a supervised-only
control.
Note: This control may not be configurable by some MDM products when "Allow Siri" is
disabled.

## 1.76 AIOS-18-016300 Apple iOS/iPadOS 18 must disable the use of voice assistant (Siri suggestions) unless required to meet Section 508 compliance requirements. (Manual)

Level: CAT III

Install a configuration profile to disable "Allow Siri Suggestions" unless required to meet
Section 508 compliance requirements. This is a supervised-only control.
Note: This control may not be configurable by some MDM products when "Allow Siri" is
disabled.

## 1.77 AIOS-18-016400 Apple iOS/iPadOS 18 must disable automatic downloads of apps purchased on other Apple devices. (Manual)

Level: CAT II

Install a configuration profile to disable "Allow automatic app downloads". This is a
supervised-only control.

## 1.78 AIOS-18-016500 Apple iOS/iPadOS 18 must disable pairing with a host Mac or PC. (Manual)

Level: CAT II

Install a configuration profile to disable "Allow host pairing". This is a supervised-only
control.

## 1.79 AIOS-18-016600 Apple iOS/iPadOS 18 must disable AirPrint. (Manual)

Level: CAT III

Install a configuration profile to disable "Allow AirPrint". This is a supervised-only
control.

## 1.80 AIOS-18-016800 Apple iOS/iPadOS 18 must disable AirPrint: Allow storage of AirPrint credentials in Keychain. (Manual)

Level: CAT III

Install a configuration profile to disable "Allow storage of AirPrint credentials in
Keychain". This is a supervised-only control.
Note: This control may not be configurable by some MDM products when "Allow
AirPrint" is disabled.

## 1.81 AIOS-18-016700 Apple iOS/iPadOS 18 must disable AirPrint: Allow discovery of AirPrint printers using iBeacons. (Manual)

Level: CAT III

Install a configuration profile to disable "Allow discovery of AirPrint printers using
iBeacons". This is a supervised-only control.
Note: This control may not be configurable by some MDM products when "Allow
AirPrint" is disabled.

## 1.82 AIOS-18-016900 Apple iOS/iPadOS 18 must enable AirPrint feature: Disallow AirPrint to destinations with untrusted certificates. (Manual)

Level: CAT III

Install a configuration profile to enable "Disallow AirPrint to destinations with untrusted
certificates". This is a supervised-only control.
Note: This control may not be configurable by some MDM products when "Allow
AirPrint" is disabled.

## 1.83 AIOS-18-017000 Apple iOS/iPadOS 18 must disable Allowed Content Ratings (Movies). (Manual)

Level: CAT III

Install a configuration profile to disable "Allowed Content Ratings (Movies)"
(ratingMovies key value = 0). This is a supervised-only control.

## 1.84 AIOS-18-017100 Apple iOS/iPadOS 18 must disable Allowed Content Ratings (TV Shows). (Manual)

Level: CAT III

Install a configuration profile to disable "Allowed Content Ratings (TV Shows)"
(ratingTVShows key value = 0). This is a supervised-only control.

## 1.85 AIOS-18-017200 Apple iOS/iPadOS 18 must disable the Apple Intelligence feature: Image Wand. (Manual)

Level: CAT III

Install a configuration profile to disable the Apple Intelligence feature: Image Wand. This
is a supervised-only control.
Note: This control is only applicable to Apple Intelligence-capable iPhones and iPads.

## 1.86 AIOS-18-017300 Apple iOS/iPadOS 18 must disable the Apple Intelligence feature: Image Generation. (Manual)

Level: CAT III

Install a configuration profile to disable the Apple Intelligence feature: Image
Generation. This is a supervised-only control.
Note: This control is only applicable to Apple Intelligence-capable iPhones and iPads.

## 1.87 AIOS-18-017400 Apple iOS/iPadOS 18 must disable the Apple Intelligence feature: generate new Genmoji. (Manual)

Level: CAT III

Install a configuration profile to disable the Apple Intelligence feature: generate new
Genmoji. This is a supervised-only control.
Note: This control is only applicable to Apple Intelligence-capable iPhones and iPads.

## 1.88 AIOS-18-017700 DOD Apple iOS/iPadOS 18 devices must have a Mobile Threat Detection (MTD) app installed. (Manual)

Level: CAT II

Deploy a site-approved MTD app via the MDM server to managed iPhones and iPads.

## 1.89 AIOS-18-017800 DOD Apple iOS/iPadOS 18 devices must disable FaceTime. (Manual)

Level: CAT II

Install a configuration profile to disable FaceTime. This a supervised-only control.

## 1.90 AIOS-18-017900 DOD Apple iOS/iPadOS 18 devices must disable eSIM transfers. (Manual)

Level: CAT II

Install a configuration profile to disable the transfer of an eSIM from one DOD phone to
another unless the service has been approved by the AO. This a supervised-only
control.

## 1.91 AIOS-18-018000 DOD Apple iOS/iPadOS 18 devices must disable screenshots and screen recordings. (Manual)

Level: CAT II

Install a configuration profile to disable the screenshot and screen recording.

## 1.92 AIOS-18-018100 Apple iOS/iPadOS 18 must implement the management setting: disable Camera. (Manual)

Level: CAT II

If the AO has not approved the use of Apple device cameras, install a configuration
profile to disable camera use. This a supervised-only control.

## 1.93 AIOS-18-018200 Apple iOS/iPadOS 18 must implement the management setting: disable the Bluetooth radio. (Manual)

Level: CAT II

If the AO has not approved the use of the Apple device Bluetooth radio, install a
configuration profile to disable Bluetooth use. This a supervised-only control.
There are two steps to this procedure:
1. MDM sends device command to device to disable Bluetooth.
2. Include the key "allowBluetoothModification" set to "false" in the configuration
profile installed on the device.
