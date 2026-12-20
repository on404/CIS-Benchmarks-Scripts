# Remediation steps - CIS Samsung Android 15 BYOAD STIG Benchmark v1.0.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 KNOX-15-800200 The EMM system supporting the Samsung Android 15 BYOAD must be configured for autonomous monitoring, compliance, and validation to ensure security/configuration settings of mobile devices do not deviate from the approved configuration baseline. (Manual)

Level: CAT II

Configure the EMM system supporting the Samsung Android 15 BYOAD to conduct
autonomous monitoring, compliance, and validation to ensure security/configuration
settings of mobile devices do not deviate from the approved configuration baseline. The
exact procedure will depend on the EMM system used at the site.

## 1.2 KNOX-15-800300 The EMM system supporting the Samsung Android 15 BYOAD must be configured to initiate autonomous monitoring, compliance, and validation prior to granting the Samsung Android 15 BYOAD access to DOD information and IT resources. (Manual)

Level: CAT II

Configure the EMM system supporting the Samsung Android 15 BYOAD to initiate
autonomous monitoring, compliance, and validation prior to granting the BYOAD access
to DOD information and IT resources. The exact procedure will depend on the EMM
system used at the site.

## 1.3 KNOX-15-800400 The EMM system supporting the Samsung Android 15 BYOAD must be configured to detect if the Samsung Android 15 BYOAD native security controls are disabled. (Manual)

Level: CAT II

Configure the EMM system supporting the Samsung Android 15 BYOAD to detect if the
BYOAD native security controls are disabled. The exact procedure will depend on the
EMM system used at the site.

## 1.4 KNOX-15-800500 The EMM system supporting the Samsung Android 15 BYOAD must be configured to detect if known malicious applications, blocked, or prohibited applications are installed on the Samsung Android 15 BYOAD (DOD-managed segment only). (Manual)

Level: CAT II

Implement an app vetting process before work profile apps are placed in the MDM app
repository.

## 1.5 KNOX-15-800700 The EMM detection/monitoring system must use continuous monitoring of enrolled Samsung Android 15 BYOAD. (Manual)

Level: CAT II

Configure the EMM detection/monitoring system to use continuous monitoring of
enrolled Samsung Android 15 BYOAD. The exact procedure will depend on the EMM
system used at the site.

## 1.6 KNOX-15-800800 The Samsung Android 15 BYOAD must be configured to either disable access to DOD data and IT systems and user accounts or wipe the work profile if the EMM system detects native security controls are disabled. (Manual)

Level: CAT II

Configure the EMM to either disable access to DOD data and IT systems and user
accounts on the Samsung Android 15 BYOAD or wipe the work profile if it has been
detected that native BYOAD security controls are disabled (e.g., jailbroken/rooted). The
exact procedure will depend on the EMM system used at the site.

## 1.7 KNOX-15-800900 The Samsung Android 15 BYOAD must be configured to either disable access to DOD data and IT systems and user accounts or wipe the work profile if the EMM system detects the Samsung Android 15 BYOAD device has known malicious, blocked, or prohibited applications, or configured to access nonapproved third-party applications stores in the work profile. (Manual)

Level: CAT II

Configure the EMM system to either disable access to DOD data and IT systems and
user accounts or wipe the work profile if it has detected the Samsung Android 15
BYOAD device has known malicious, blocked, or prohibited managed applications, or
configured to access nonapproved third-party applications stores for managed apps.
The exact procedure will depend on the EMM system used at the site.

## 1.8 KNOX-15-801000 The Samsung Android 15 BYOAD must be configured so that the work profile is removed if the device is no longer receiving security or software updates. (Manual)

Level: CAT II

Configure the EMM system so the work profile is removed if the Samsung Android 15
BYOAD is no longer receiving security or software updates. The exact procedure will
depend on the EMM system used at the site.

## 1.9 KNOX-15-801100 The Samsung Android 15 BYOAD and DOD enterprise must be configured to limit access to only AO-approved, corporate-owned enterprise IT resources. (Manual)

Level: CAT I

Configure the EMM system and DOD enterprise to limit the Samsung Android 15
BYOAD access to only AO-approved enterprise IT resources. The exact procedure will
depend on the EMM system used and IT resources at the site.

## 1.10 KNOX-15-802000 The EMM system supporting the Samsung Android 15 BYOAD must be NIAP validated (included on the NIAP list of compliant products or products in evaluation) unless the DOD CIO has granted an Approved Exception to Policy (E2P). (Manual)

Level: CAT I

Only use an EMM system supporting the Samsung Android 15 BYOAD that is NIAP-
validated (included on the NIAP list of compliant products or products in evaluation),
unless the DOD CIO has granted an Approved Exception to Policy (E2P).
Note: For a VMI solution, both the client and server components must be NIAP
compliant.

## 1.11 KNOX-15-802100 The user agreement must include a description of what personal data and information is being monitored, collected, or managed by the EMM system or deployed agents or tools. (Manual)

Level: CAT III

Include a description of what personal data and information is being monitored,
collected, or managed by the EMM system or deployed agents or tools in the user
agreement.

## 1.12 KNOX-15-802200 The DOD Mobile Service Provider must not allow Samsung Android 15 BYOADs in facilities where personally owned mobile devices are prohibited. (Manual)

Level: CAT II

Do not allow BYOADs in facilities where personally owned mobile devices are
prohibited.

## 1.13 KNOX-15-802300 The Samsung Android 15 BYOAD must be configured to disable device cameras and/or microphones when brought into DOD facilities where mobile phone cameras and/or microphones are prohibited. (Manual)

Level: CAT II

It is not possible to disable phone cameras and/or microphones when in BYOD mode.
Therefore, do not allow Samsung Android 15 BYOADs in DOD facilities where mobile
phone cameras and/or microphones are prohibited.

## 1.14 KNOX-15-802800 The mobile device used for BYOAD must be NIAP validated. (Manual)

Level: CAT I

Use only mobile devices for BYOAD that are NIAP-validated (included on the NIAP list
of compliant products or products in evaluation).
