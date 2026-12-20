# Remediation steps - CIS Tanium 7.x Operating System on TanOS STIG Benchmark v1.0.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 TANS-OS-000070 The Tanium Operating System (TanOS) must enforce the limit of three consecutive invalid logon attempts by a user during a 15 minute time period. (Manual)

Level: CAT II

1. Access the Tanium Server interactively.
2. Log on to the TanOS server with the tanadmin role.
3. Press "C" for "User Administration Menu," and then press "Enter".
4. Press "L" for "Local Tanium User Management," and then press "Enter".
5. Press "B" for "Security Policy Local Authentication Service," and then press
"Enter".
6. Type "yes," and then press "Enter".
7. Input the following settings pressing "Enter" after every value:
8. a) Minimum Password Lifetime: Configure an appropriate value
9. b) Maximum Password Lifetime: Configure an appropriate value
10. c) Minimum Password Length: Configure an appropriate value
11. d) Minimum Password History: Configure an appropriate value
12. e) Password Lockout: Configure an appropriate value
13. f) Password Maximum Failure: 3
14. Type "yes" to accept the new password policy.

## 1.2 TANS-OS-000075 The Tanium Operating System (TanOS) must display the Standard Mandatory DOD Notice and Consent Banner before granting access to the system. (Manual)

Level: CAT II

1. Create a .txt file composed of the DOD-authorized warning banner verbiage.
"You are accessing a U.S. Government (USG) Information System (IS) that is provided
for USG-authorized use only.
By using this IS (which includes any device attached to this IS), you consent to the
following conditions:
-The USG routinely intercepts and monitors communications on this IS for purposes
including, but not limited to, penetration testing, COMSEC monitoring, network
operations and defense, personnel misconduct (PM), law enforcement (LE), and
counterintelligence (CI) investigations.
-At any time, the USG may inspect and seize data stored on this IS.
-Communications using, or data stored on, this IS are not private, are subject to routine
monitoring, interception, and search, and may be disclosed or used for any USG-
authorized purpose.
-This IS includes security measures (e.g., authentication and access controls) to protect
USG interests--not for your personal benefit or privacy.
-Notwithstanding the above, using this IS does not constitute consent to PM, LE or CI
investigative searching or monitoring of the content of privileged communications, or
work product, related to personal representation or services by attorneys,
psychotherapists, or clergy, and their assistants. Such communications and work
product are private and confidential. See User Agreement for details."
2. Name the file "banner_ssh.txt".
3. Use SFTP to upload the HTML banner file to the /incoming folder.
4. Access the Tanium Server interactively.
5. Log on to the TanOS server with the tanadmin role, or any additional user with
administrative privileges.
6. Enter A: Appliance Configuration Menu \>\> A: Security \>\> 3: Configure SSH
Banner and follow the prompts.
7. Log off and back on to the Tanium Server to confirm application.

## 1.3 TANS-OS-000095 The Tanium Operating System (TanOS) must limit the number of concurrent sessions to an organization-defined number for all accounts and/or account types. (Manual)

Level: CAT II

1. Access the Tanium Server interactively.
2. Log on to the TanOS server with the tanadmin role.
3. Press "A" for "Appliance Configuration Menu," and press "Enter".
4. Press "A" for "Security," and then press "Enter".
5. Press P for "Security Policy," and then press "Enter".
6. Press "M" for "Maximum Concurrent Logins," and then press "Enter".
7. Work with the Tanium Administrator to set the number of maximum concurrent
users.

## 1.4 TANS-OS-000165 The Tanium operating system (TanOS) must alert the ISSO and SA (at a minimum) in the event of an audit processing failure. (Manual)

Level: CAT II

1. Access the TanOS interactively.
2. Press A for "Appliance Configuration Menu," and then press "Enter".
3. Press "4" for "Syslog Configuration," and then press "Enter".
4. Press 5 for "Configure syslog forwarding," and then press "Enter".
5. Enter the destination host (IP address or hostname) provided by the SIEM
administrator, and then press "Enter".
6. Enter the destination port number and press "Enter".
7. If TLS is required for this syslog destination, enter "Yes", otherwise enter "No",
and then press "Enter".
8. Enter the destination protocol, "udp" or "tcp", and then press "Enter".
9. Work with the SIEM administrator to validate events are being received, and to
configure notifications for audit processing failure events.

## 1.5 TANS-OS-000270 The Tanium Operating System (TanOS) must enforce 24 hours/one day as the maximum password lifetime. (Manual)

Level: CAT II

1. Access the Tanium Server interactively.
2. Log on to the TanOS server with the tanadmin role.
3. Press "C" for "User Administration Menu".
4. Press "L" for "Local Tanium User Management".
5. Press "B" for "Security Policy Local Authentication Service".
6. Type "Yes".
7. Set the value for "Define the minimum password in days [0 - 20]" to "1".
8. Press "Enter" to accept the current values for the rest of the options.
9. Type "Yes" to apply the new security policy.

## 1.6 TANS-OS-000275 The Tanium Operating System (TanOS) must enforce a 60-day maximum password lifetime restriction. (Manual)

Level: CAT II

1. Access the Tanium Server interactively.
2. Log on to the TanOS server with the tanadmin role.
3. Press "C" for "User Administration Menu".
4. Press "L" for "Local Tanium User Management".
5. Press "B" for "Security Policy Local Authentication Service".
6. Type "Yes".
7. Press "Enter" to accept the current value for "Define the minimum password in
days [0 - 20]".
8. Set the value of "Define the maximum password lifetime in days [0-300]" to "60".
9. Press "Enter" to accept the current values for the rest of the options.
10. Type "Yes" to apply the new security policy.

## 1.7 TANS-OS-000285 The Tanium Operating System (TanOS) must enforce a minimum 15-character password length. (Manual)

Level: CAT II

1. Access the Tanium Server interactively.
2. Log on to the TanOS server with the tanadmin role.
3. Press "C" for "User Administration Menu".
4. Press "L" for "Local Tanium User Management".
5. Press "B" for "Security Policy Local Authentication Service".
6. Type "Yes".
7. Press "Enter" to accept the current value for "Minimum password lifetime in days
[0 - 20]:".
8. Press "Enter" to accept the current value for "Maximum password lifetime in days
[MinAge - 360]:".
9. Set the value for "Minimum password length in characters [0 - 30]:" to "15".
10. Press "Enter" to accept the current values for the rest of the options.
11. Type "Yes" to apply the new security policy.

## 1.8 TANS-OS-000325 The Tanium Operating System (TanOS) must use multifactor authentication for network access to privileged accounts. (Manual)

Level: CAT I

1. Sign in to the TanOS console as a user with the tanadmin role.
2. Enter "C" to go to the "User Administration" menu.
3. Enter "M" to go to the "Multi-Factor Global Settings" menu.
4. Enter "M" to "Require Multi-Factor Authentication".
5. Enter "E" to "Enable Require Multi-factor Authentication".

## 1.9 TANS-OS-000330 The Tanium Operating System (TanOS) must use multifactor authentication for network access to nonprivileged accounts. (Manual)

Level: CAT II

1. Sign in to the TanOS console as a user with the tanadmin role.
2. Enter "C" to go to the "User Administration" menu.
3. Enter "M" to go to the "Multi-Factor Global Settings" menu.
4. Enter "M" to "Require Multi-Factor Authentication".
5. Enter "E" to "Enable Require Multi-factor Authentication".

## 1.10 TANS-OS-000385 The Tanium Operating System (TanOS) must use FIPS-validated SHA-2 or higher hash function to protect the integrity of hash message authentication code (HMAC), Key Derivation Functions (KDFs), Random Bit Generation, and hash-only applications. (Manual)

Level: CAT II

1. Access the Tanium Server interactively.
2. Log on to the TanOS server with the tanadmin role.
3. Press "A" for "Appliance Configuration Menu," and then press "Enter".
4. Press "A" for "Security," and then press "Enter".
5. Press "X" for "Advanced Security," and then press "Enter".
6. Press "1" for "FIPS 140-2 mode (disabled/enabled)".
7. Type "yes" to confirm enabling FIPS 140-2 Mode and then press "Enter".
8. Press "Enter" at the confirmation prompt that instructs the user to reboot the
appliance.
9. Type "RR" and press "Enter" to return to the root menu.
10. Press "B" for "Appliance Maintenance," and then press "Enter".
11. Press "B" for "Reboot/Shutdown," and then press "Enter".
12. Press "1" for "Reboot the appliance," and then press "Enter".
13. Type "Yes", and then press "Enter" to reboot the appliance and complete the
configuration.

## 1.11 TANS-OS-000455 The Tanium Operating System (TanOS) must manage excess capacity, bandwidth, or other redundancy to limit the effects of information flooding types of denial-of-service (DoS) attacks. (Manual)

Level: CAT II

1. Sign in to the TanOS console as a user with the tanadmin role.
2. Enter "A" to go to the "Appliance Configuration" menu.
3. Enter "A" to go to the "Security" menu.
4. Enter "X" to go to the "Advanced Security" menu.
5. Enter "6" to enable DoS protection. The screen updates with an enabled status.

## 1.12 TANS-OS-000465 Tanium Operating System (TanOS) must terminate all network connections associated with a communications session at the end of the session, or as follows: For in-band management sessions (privileged sessions), the session must be terminated after 10 minutes of inactivity; for user sessions (nonprivileged session), the session must be terminated after 15 minutes of inactivity, except to fulfill documented and validated mission requirements. (Manual)

Level: CAT II

1. Access the Tanium Server interactively.
2. Log on to the TanOS server with the tanadmin role.
3. Press "A" for "Appliance Configuration Menu," and then press "Enter".
4. Press "A" for "Security," and then press "Enter".
5. Press "X" for "Advanced Security," and then press "Enter".
6. Press "5" for "Set Menu Timeout," and then press "Enter".
7. Enter a timeout value no greater than "600" seconds, and then press "Enter".
The timeout is not applied until a new login session is started.
8. Type "RR" and press "Enter" to return to the root menu.
9. Press "Z" for "Log out," and then press Enter.
The session will disconnect and the menu timeout will be active at next sign in.

## 1.13 TANS-OS-000515 The Tanium Operating System (TanOS) must use FIPS-validated encryption and hashing algorithms to protect the confidentiality and integrity of operating system configuration and user-generated data stored on the host. (Manual)

Level: CAT II

1. Access the Tanium Server interactively.
2. Log on to the TanOS server with the tanadmin role.
3. Press "A" for "Appliance Configuration Menu," and then press "Enter".
4. Press "A" for "Security," and then press "Enter".
5. Press "X" for "Advanced Security," and then press "Enter".
6. Press "1" for "FIPS 140-2 mode (disabled/enabled).
7. Type "yes" to confirm enabling FIPS 140-2 Mode, and then press "Enter".
8. Press "Enter" at the confirmation prompt that instructs the user to reboot the
appliance.
9. Type "RR" and press "Enter" to return to the root menu.
10. Press "B" for "Appliance Maintenance," and then press "Enter".
11. Press "B" for "Reboot/Shutdown," and then press "Enter".
12. Press "1" for "Reboot the appliance," and then press "Enter".
13. Type "Yes" and press "Enter" to reboot the appliance and complete the
configuration.

## 1.14 TANS-OS-000535 The Tanium Operating System (TanOS) must notify the ISSO and ISSM of failed security verification tests. (Manual)

Level: CAT II

1. Access the TanOS interactively.
2. Press "A" for "Appliance Configuration Menu," and then press "Enter".
3. Press "4" for "Syslog Configuration," and then press "Enter".
4. Press "5" for "Configure syslog forwarding," and then press "Enter".
5. Enter the destination host (IP address or hostname) provided by the SIEM
administrator, and press "Enter".
6. Enter the destination port number, and then press "Enter".
7. If TLS is required for this syslog destination, enter "Yes", otherwise enter "No",
and then press "Enter".
8. Enter the destination protocol, "udp" or "tcp", and then press "Enter".
9. Work with the SIEM administrator to validate events are being received, and to
configure notifications for failure events.

## 1.15 TANS-OS-000605 The publicly accessible Tanium Operating System (TanOS) must display the Standard Mandatory DOD Notice and Consent Banner before granting access to the system. (Manual)

Level: CAT II

1. Use SFTP to copy a file named "banner_ssh.txt" containing the Standard
Mandatory DOD Notice and Consent Banner to the /incoming folder.
2. Access the TanOS interactively.
3. Enter "A" to go to the "Appliance Configuration" menu.
4. Enter "A" to go to the "Security" menu.
5. Enter "3" to add the banner file.

## 1.16 TANS-OS-000710 The Tanium Operating System (TanOS) must notify system administrators (SAs) and information system security officers (ISSOs) when accounts are created. (Manual)

Level: CAT II

1. Access the TanOS interactively.
2. Press "A" for "Appliance Configuration Menu," and then press "Enter".
3. Press "4" for "Syslog Configuration," and then press "Enter".
4. Press "5" for "Configure syslog forwarding," and then press "Enter".
5. Enter the destination host (IP address or hostname) provided by the SIEM
administrator, and then press "Enter".
6. Enter the destination port number, and then press "Enter".
7. If TLS is required for this syslog destination, enter "Yes", otherwise enter "No",
and then press "Enter".
8. Enter the destination protocol, "udp" or "tcp", and press "Enter".
9. Work with the SIEM administrator to validate events are being received, and to
configure notifications for account creation events.

## 1.17 TANS-OS-000715 The Tanium Operating System (TanOS) must audit and notify system administrators (SAs) and information system security officers (ISSOs) when accounts are modified. (Manual)

Level: CAT II

1. Access the TanOS interactively.
2. Press "A" for "Appliance Configuration Menu," and then press "Enter".
3. Press "4" for "Syslog Configuration," and then press "Enter".
4. Press "5" for "Configure syslog forwarding," and then press "Enter".
5. Enter the destination host (IP address or hostname) provided by the SIEM
administrator, and then press "Enter".
6. Enter the destination port number, and then press "Enter".
7. If TLS is required for this syslog destination, enter "Yes", otherwise enter "No",
and then press "Enter".
8. Enter the destination protocol, "udp" or "tcp", and then press "Enter".
9. Work with the SIEM administrator to validate events are being received, and to
configure notifications for account modification events.

## 1.18 TANS-OS-000725 The Tanium Operating System (TanOS) must notify system administrators (SAs) and information system security officers (ISSOs) when accounts are removed. (Manual)

Level: CAT II

1. Access the TanOS interactively.
2. Press "A" for "Appliance Configuration Menu," and then press "Enter".
3. Press "4" for "Syslog Configuration," and then press "Enter".
4. Press "5" for "Configure syslog forwarding," and press then "Enter".
5. Enter the destination host (IP address or hostname) provided by the SIEM
administrator, and then press "Enter".
6. Enter the destination port number and press "Enter".
7. If TLS is required for this syslog destination, enter "Yes", otherwise enter "No",
and then press "Enter".
8. Enter the destination protocol, "udp" or "tcp", and press "Enter".
9. Work with the SIEM administrator to validate events are being received, and to
configure notifications for account removal/deletion events.

## 1.19 TANS-OS-000735 Tanium Operating System (TanOS) must automatically terminate a user session after organization-defined conditions or trigger events requiring session disconnect. (Manual)

Level: CAT II

1. Sign in to the TanOS console as a user with the tanadmin role.
2. Enter "A" to go to the "Appliance Configuration" menu.
3. Enter "A" to go to the "" menu.
4. Enter "X" to go to the "Advanced Security" menu.
5. Enter "5" to go to "Set Menu Timeout".
6. Enter the correct Timeout in seconds, and then press "Enter" to set the setting.

## 1.20 TANS-OS-000860 Tanium must audit and notify system administrators (SAs) and information system security officers (ISSOs) when accounts are enabled. (Manual)

Level: CAT II

1. Access the TanOS interactively.
2. Press "A" for "Appliance Configuration Menu," and then press "Enter".
3. Press "4" for "Syslog Configuration," and then press "Enter".
4. Press "5" for "Configure syslog forwarding," and then press "Enter".
5. Enter the destination host (IP address or hostname) provided by the SIEM
administrator, and then press "Enter".
6. Enter the destination port number and then press "Enter".
7. If TLS is required for this syslog destination, enter "Yes", otherwise enter "No",
and then press "Enter".
8. Enter the destination protocol, "udp" or "tcp", and then press "Enter".
9. Work with the SIEM administrator to validate events are being received, and to
configure notifications for account removal/deletion events.

## 1.21 TANS-OS-000985 Tanium must automatically lock accounts and require them be unlocked by an administrator when three unsuccessful login attempts in 15 minutes are exceeded. (Manual)

Level: CAT II

1. Log in to Tanium interactively as a TanAdmin user.
2. Type "A" for "Appliance Configuration Menu".
3. Type "A" for "Security".
4. Type "P" for "Security Policy".
5. Type "L" for "Account Lockout Time".
6. Set the account lockout time to "0".
Note: The time range for the three failures to occur is 15 minutes by default and cannot
be configured otherwise.

## 1.22 TANS-OS-001030 The Tanium operating system (TanOS) must offload audit records onto a different system or media than the system being audited. (Manual)

Level: CAT II

1. Access the TanOS interactively.
2. Press "A" for "Appliance Configuration Menu," and then press "Enter".
3. Press "4" for "Syslog Configuration," and then press "Enter".
4. Press "5" for "Configure syslog forwarding," and then press "Enter".
5. Enter the destination host (IP address or hostname) provided by the SIEM
administrator, and then press "Enter".
6. Enter the destination port number and press "Enter".
7. If TLS is required for this syslog destination, enter "Yes", otherwise enter "No",
and then press "Enter".
8. Enter the destination protocol, "udp" or "tcp", and then press "Enter".
9. Work with the SIEM administrator to validate events are being received.

## 1.23 TANS-OS-001035 The Tanium operating system (TanOS) must provide an immediate warning to the SA and ISSO (at a minimum) when allocated audit record storage volume reaches 75 percent of repository maximum audit record storage capacity. (Manual)

Level: CAT II

1. Access the TanOS interactively.
2. Press "A" for "Appliance Configuration Menu," and then press "Enter".
3. Press "5" for "SNMP Configuration," and then press "Enter".
4. Press "S" for "Set Password and Start the SNMP Service," and then press
"Enter".
5. Enter the desired SNMP password and press "Enter".
6. Press "Enter" to continue and return to the SNMP configuration menu and verify
the state is now "Enabled".
Work with the SNMP monitoring system administrator to enable warning alerts for low
free space.

## 1.24 TANS-OS-001040 The Tanium operating system (TanOS) must provide an immediate real-time alert to the SA and ISSO, at a minimum, of all audit failure events requiring real-time alerts. (Manual)

Level: CAT II

1. Access the TanOS interactively.
2. Press "A" for "Appliance Configuration Menu," and then press "Enter".
3. Press "4" for "Syslog Configuration," and then press "Enter".
4. Press "5" for "Configure syslog forwarding," and then press "Enter".
5. Enter the destination host (IP address or hostname) provided by the SIEM
administrator, and then press "Enter".
6. Enter the destination port number and press "Enter".
7. If TLS is required for this syslog destination, enter "Yes", otherwise enter "No",
and press "Enter".
8. Enter the destination protocol, "udp" or "tcp", and press "Enter".
9. Work with the SIEM administrator to validate events are being received, and to
configure notifications for audit failure events.

## 1.25 TANS-OS-001095 The Tanium operating system (TanOS) must, for networked systems, compare internal information system clocks at least every 24 hours with a server synchronized to one of the redundant United States Naval Observatory (USNO) time servers or a time server designated for the appropriate DOD network (NIPRNet/SIPRNet), and/or the Global Positioning System (GPS). (Manual)

Level: CAT II

1. Access the Tanium Server interactively.
2. Log on to the TanOS server with the tanadmin role.
3. Press "A" for "Appliance Configuration Menu," and then press "Enter".
4. Press "3" for "NTP Configuration," and then press "Enter".
5. Type "Yes" to "Remove the current NTP servers and enter new information?" and
then press "Enter".
6. Type the first NTP server address and then press "Enter".
7. Type "Yes" to provide a second NTP Server, and then press "Enter".
8. Type the second NTP server address and then press "Enter".
9. Press "Enter" to return to the "Appliance Configuration" menu.

## 1.26 TANS-OS-001100 The Tanium Operating System (TanOS) must synchronize internal information system clocks to the authoritative time source when the time difference is greater than the organization-defined time period. (Manual)

Level: CAT II

1. Access the Tanium Server interactively.
2. Log on to the TanOS server with the tanadmin role.
3. Press "A" for "Appliance Configuration Menu," and then press "Enter".
4. Press "3" for "NTP Configuration," and then press "Enter".
5. Type "Yes" to "Remove the current NTP servers and enter new information?" and
then press "Enter".
6. Type the first NTP server address and then press "Enter".
7. Type "Yes" to provide a second NTP Server, and then press "Enter".
8. Type the second NTP server address and then press "Enter".
9. Press "Enter" to return to the "Appliance Configuration" menu.

## 1.27 TANS-OS-001105 The Tanium Operating System (TanOS) must be configured to synchronize internal information system clocks with the primary and secondary time sources located in different geographic regions using redundant authoritative time sources. (Manual)

Level: CAT II

1. Access the Tanium Server interactively.
2. Log on to the TanOS server with the tanadmin role.
3. Press "A" for "Appliance Configuration Menu," and then press "Enter".
4. Press "3" for "NTP Configuration," and then press "Enter".
5. Type "Yes" to "Remove the current NTP servers and enter new information?" and
press "Enter".
6. Type the first NTP server address and press "Enter".
7. Type "Yes" to provide a second NTP Server, and then press "Enter".
8. Type the second NTP server address, and then press "Enter".
9. Press "Enter" to return to the "Appliance Configuration" menu.

## 1.28 TANS-OS-001325 The Tanium operating system (TanOS) must perform data integrity verification on the name/address resolution responses the system receives from authoritative sources. (Manual)

Level: CAT II

1. Work with a systems administrator to determine a designated Name Server that
performs data integrity checks.
2. Sign in to the TanOS console as a user with the tanadmin role.
3. Enter "A" to go to the "Appliance Configuration" menu.
4. Enter "1" to go to the "Hostname/DNS Configuration" menu.
5. Enter "2" and follow the prompts to modify the DNS server configuration.

## 1.29 TANS-OS-001330 The Tanium operating system (TanOS) must perform data origin verification authentication on the name/address resolution responses the system receives from authoritative sources. (Manual)

Level: CAT II

1. Work with a systems administrator to determine a designated Name Server that
performs data origin authentic ion checks.
2. Sign in to the TanOS console as a user with the tanadmin role.
3. Enter "A" to go to the "Appliance Configuration" menu.
4. Enter "1" to go to the "Hostname/DNS Configuration" menu.
5. Enter "2" and follow the prompts to modify the DNS server configuration.

## 1.30 TANS-OS-001515 The Tanium operating system (TanOS) must install security-relevant software updates within the time period directed by an authoritative source (e.g., IAVM, CTOs, DTMs, and STIGs). (Manual)

Level: CAT II

1. Download the target TanOS upgrade file from Tanium.
2. Transfer the upgrade to the SFTP incoming folder on the TanOS appliance.
3. Access the Tanium Server interactively.
4. Press "B" for "Appliance Maintenance Menu," and then press "Enter".
5. Press "3" for "Upgrade TanOS," and then press "Enter".
5b. If this TanOS server is part of an appliance array, type "yes" and then press "Enter"
to choose to upgrade all appliances in the array.
6. Press "1" (or the appropriate number if there are multiple upgrade files to select
from) to choose the upgrade file to install.
7. Review the upgrade version confirmation and type "Yes" and then press "Enter"
to begin the upgrade.

## 1.31 TANS-OS-001760 The Tanium Operating System (TanOS) must use a FIPS-validated cryptographic module to provision digital signatures. (Manual)

Level: CAT I

1. Access the Tanium Server interactively.
2. Log on to the TanOS server with the tanadmin role.
3. Press "A" for "Appliance Configuration Menu," and then press "Enter".
4. Press "A" for "Security," and then press "Enter".
5. Press "X" for "Advanced Security," and then press "Enter".
6. Press "1" for "FIPS 140-2 mode (disabled/enabled)".
7. Type "yes" to confirm enabling FIPS 140-2 Mode, and then press "Enter".
8. Press "Enter" at the confirmation prompt that instructs the user to reboot the
appliance.
9. Type "RR" and press "Enter" to return to the root menu.
10. Press "B" for "Appliance Maintenance," and then press "Enter".
11. Press "B" for "Reboot/Shutdown," and then press "Enter".
12. Press "1" for "Reboot the appliance," and then press "Enter".
13. Type "Yes" and then press "Enter" to reboot the appliance and complete the
configuration.
