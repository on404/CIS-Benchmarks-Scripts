# Remediation steps - CIS Okta Identity as a Service (IDaaS) STIG Benchmark v1.0.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 OKTA-APP-000020 Okta must log out a session after a 15-minute period of inactivity. (Manual)

Level: CAT II

From the Admin Console:
1. Go to Security \>\> Global Session Policy.
2. Select the Default Policy.
3. In the Rules table, make these updates:
o Click "Add rule".
o Set "Maximum Okta global session idle time" to 15 minutes.

## 1.2 OKTA-APP-000025 The Okta Admin Console must log out a session after a 15-minute period of inactivity. (Manual)

Level: CAT II

From the Admin Console:
1. Select Applications \>\> Applications \>\> Okta Admin Console.
2. In the Sign On tab, under "Okta Admin Console session", set the "Maximum app
session idle time" to 15 minutes.

## 1.3 OKTA-APP-000090 Okta must automatically disable accounts after a 35-day period of account inactivity. (Manual)

Level: CAT II

From the Admin Console:
1. Go to Workflow \>\> Automations and select "Add Automation".
2. Create a name for the Automation (e.g., "User Inactivity").
3. Click "Add Condition" and select "User Inactivity in Okta".
4. In the duration field, enter 35 days and click "Save".
5 Click the edit button next to "Select Schedule".
5. Configure the "Schedule" field for "Run Daily" and set the "Time" field to an
organizationally defined time to run this automation. Click "Save".
6. Click the edit button next to "Select group membership".
7. In the "Applies to" field, select the group "Everyone" by typing it into the field.
Click "Save".
8. Click "Add Action" and select "Change User lifecycle state in Okta".
9. In the "Change user state to" field, select "Suspended" and click "Save".
10. Click the "Inactive" button near the top of the section screen and select
"Activate".

## 1.4 OKTA-APP-000170 Okta must enforce the limit of three consecutive invalid login attempts by a user during a 15-minute time period. (Manual)

Level: CAT II

From the Admin Console:
1. Go to Security \>\> Authenticators.
2. Click the "Actions" button next to "Password" and select "Edit".
3. For each Password Policy, ensure the "Lock Out" section has the following
values:
o "Lock out after 3 unsuccessful attempts" is checked.
o The value is set to "3".

## 1.5 OKTA-APP-000180 The Okta Dashboard application must be configured to allow authentication only via non-phishable authenticators. (Manual)

Level: CAT II

From the Admin Console:
1. Go to Security \>\> Authentication Policies.
2. Click the "Okta Dashboard" policy.
3. Click the "Actions" button next to the top rule and select "Edit".
4. In the "Possession factor constraints are" section, ensure the "Phishing resistant"
box is checked.

## 1.6 OKTA-APP-000190 The Okta Admin Console application must be configured to allow authentication only via non-phishable authenticators. (Manual)

Level: CAT II

From the Admin Console:
1. Go to Security \>\> Authentication Policies.
2. Click the "Okta Admin Console" policy.
3. Click the "Actions" button next to the top rule and select "Edit".
4. In the "Possession factor constraints are" section, ensure the "Phishing resistant"
box is checked.

## 1.7 OKTA-APP-000200 Okta must display the Standard Mandatory DOD Notice and Consent Banner before granting access to the application. (Manual)

Level: CAT II

Follow the supplemental instructions in the "Okta DOD Warning Banner Configuration
Guide" provided with this STIG package.

## 1.8 OKTA-APP-000560 The Okta Admin Console application must be configured to use multifactor authentication. (Manual)

Level: CAT I

From the Admin Console:
1. Go to Security \>\> Authentication Policies.
2. Click the "Okta Admin Console" policy.
3. Click the "Actions" button next to the top rule and select "Edit".
4. In the "User must authenticate with" field, select either "Password/IdP + Another
factor" or "Any 2 factor types".

## 1.9 OKTA-APP-000570 The Okta Dashboard application must be configured to use multifactor authentication. (Manual)

Level: CAT I

From the Admin Console:
1. Go to Security \>\> Authentication Policies.
2. Click the "Okta Dashboard" policy.
3. Click the "Actions" button next to the top rule and select "Edit".
4. In the "User must authenticate with" field, select either "Password/IdP + Another
factor" or "Any 2 factor types".

## 1.10 OKTA-APP-000650 Okta must enforce a minimum 15-character password length. (Manual)

Level: CAT II

From the Admin Console:
1. Select Security \>\> Authenticators.
2. Click the "Actions" button next to the "Password" row and select "Edit".
3. For each listed policy:
o Click "Edit".
o Set the "Minimum Length" field to at least "15" characters.

## 1.11 OKTA-APP-000670 Okta must enforce password complexity by requiring that at least one uppercase character be used. (Manual)

Level: CAT II

From the Admin Console:
1. Select Security \>\> Authenticators.
2. Click the "Actions" button next to the "Password" row and select "Edit".
3. For each listed policy:
o Click "Edit".
o Set "Upper case letter" to checked.

## 1.12 OKTA-APP-000680 Okta must enforce password complexity by requiring that at least one lowercase character be used. (Manual)

Level: CAT II

From the Admin Console:
1. Select Security \>\> Authenticators.
2. Click the "Actions" button next to the "Password" row and select "Edit".
3. For each listed policy:
o Click "Edit".
o Set "Lower case letter" to checked.

## 1.13 OKTA-APP-000690 Okta must enforce password complexity by requiring that at least one numeric character be used. (Manual)

Level: CAT II

From the Admin Console:
1. Select Security \>\> Authenticators.
2. Click the "Actions" button next to the "Password" row and select "Edit".
3. For each listed policy:
o Click "Edit".
o Set "Number (0-9)" to checked.

## 1.14 OKTA-APP-000700 Okta must enforce password complexity by requiring that at least one special character be used. (Manual)

Level: CAT II

From the Admin Console:
1. Select Security \>\> Authenticators.
2. Click the "Actions" button next to the "Password" row and select "Edit".
3. For each listed policy:
o Click "Edit".
o Set "Symbol (e.g., !@#$%^&*)" to checked.

## 1.15 OKTA-APP-000740 Okta must enforce 24 hours/one day as the minimum password lifetime. (Manual)

Level: CAT II

From the Admin Console:
1. Select Security \>\> Authenticators.
2. Click the "Actions" button next to the "Password" row and select "Edit".
3. For each listed policy:
o Click "Edit".
o Set "Minimum password age is XX hours" to at least "24".

## 1.16 OKTA-APP-000745 Okta must enforce a 60-day maximum password lifetime restriction. (Manual)

Level: CAT II

From the Admin Console:
1. Select Security \>\> Authenticators.
2. Click the "Actions" button next to the "Password" row and select "Edit".
3. For each listed policy:
o Click "Edit".
o Set "Password expires after XX days" to "60".

## 1.17 OKTA-APP-001430 Okta must off-load audit records onto a central log server. (Manual)

Level: CAT I

From the Admin Console:
1. Go to Reports \>\> Log Streaming.
2. Select either "AWS EventBridge" or "Splunk Cloud" and click "Next".
3. Complete the necessary fields and click "Save".
If Log Streaming is not an option because the SIEM required is not an option,
customers can use the Okta Log API to export system logs in real time.

## 1.18 OKTA-APP-001665 Okta must be configured to limit the global session lifetime to 18 hours. (Manual)

Level: CAT II

From the Admin Console:
1. Go to Security \>\> Global Session Policy.
2. Select the Default Policy.
3. In the Rules table, make these updates:
o Click "Add rule".
o Set "Maximum Okta global session lifetime" to 18 hours.

## 1.19 OKTA-APP-001670 Okta must be configured to accept Personal Identity Verification (PIV) credentials. (Manual)

Level: CAT II

From the Admin Console:
1. Go to Security \>\> Authenticators.
2. In the "Setup" tab, click "Add authenticator".
3. Select the configured Smart Card Identity Provider and finish configuration.

## 1.20 OKTA-APP-001700 The Okta Verify application must be configured to connect only to FIPS-compliant devices. (Manual)

Level: CAT II

From the Admin Console:
1. Go to Security \>\> Authenticators.
2. From the "Setup" tab, select "Edit Okta Verify".
3. In the "FIPS Compliance" field, choose whether users enrolling in Okta Verify can
use FIPS-compliant devices only or any device.
4. Click "Save" after making any changes.

## 1.21 OKTA-APP-001710 Okta must be configured to disable persistent global session cookies. (Manual)

Level: CAT II

From the Admin Console:
1. Go to Security \>\> Global Session Policy.
2. Select the Default Policy.
3. In the "Rules" table, make these updates:
o Click "Add rule".
o Set "Okta global session cookies persist across browser sessions" to
Disable.

## 1.22 OKTA-APP-001920 Okta must be configured to use only DOD-approved certificate authorities. (Manual)

Level: CAT II

From the Admin Console:
1. Go to Security \>\> Identity Providers.
2. Click "Add identity provider."
3. Click "Smart Card IdP". Click "Next".
4. Enter the name of the identity provider.
5. Build a certificate chain:
o Click "Browse" to open a file explorer. Select the certificate file to add and
click "Open".
o To add another certificate, click "Add Another" and repeat step 1.
o Click "Build certificate chain". On success, the chain and its certificates
are shown. If the build failed, correct any issues and try again.
o Click "Reset certificate chain" if replacing the current chain with a new
one.
6. In "IdP username", select the "idpuser.subjectAltNameUpn" attribute. This is the
attribute that stores the Electronic Data Interchange Personnel Identifier (EDIPI)
on the CAC.
7. In the "Match Against" field, select the Okta Profile Attribute in which the EDIPI is
to be stored.

## 1.23 OKTA-APP-002980 Okta must validate passwords against a list of commonly used, expected, or compromised passwords. (Manual)

Level: CAT II

From the Admin Console:
1. Navigate to Security \>\> Authenticators.
2. Click the "Actions" button next to the Password authenticator and select "Edit".
3. Under the "Password Settings" section, check the "Common Password Check"
box.

## 1.24 OKTA-APP-003010 Okta must prohibit password reuse for a minimum of five generations. (Manual)

Level: CAT II

From the Admin Console:
1. Select Security \>\> Authenticators.
2. Click the "Actions" button next to the "Password" row and select "Edit".
3. For each listed policy:
o Click "Edit".
o Set "Enforce password history for last XX passwords" to "5".
