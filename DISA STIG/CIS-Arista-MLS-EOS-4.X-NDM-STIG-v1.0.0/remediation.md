# Remediation steps - CIS Arista MLS EOS 4.X NDM STIG Benchmark v1.0.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 ARST-ND-000010 The Arista network device must limit the number of concurrent sessions to an organization-defined number for each administrator account and/or administrator account type. (Manual)

Level: CAT II

Configure the switch to limit SSH concurrent connections to the device with the
following commands:

```text
switch#configure
switch(config)#management ssh
switch(config-mgmt-ssh)#connection limit 5
switch(config-mgmt-ssh)#exit
switch#wr
!
```

## 1.2 ARST-ND-000110 The Arista network device must enforce approved authorizations for controlling the flow of management information within the network device based on information flow control policies. (Manual)

Level: CAT II

Step 1: Configure an ACL for SSH access using the following commands:

```text
switch(config)#ip access-list MGMT_NETWORK
switch(config-acl-MGMT_NETWORK)#10 permit ip 10.1.12.0/24 any
switch(config-acl-MGMT_NETWORK)#20 deny ip any any log
switch(config-acl-MGMT_NETWORK)#exit
```

Step 2: Apply the ACL to management ssh.

```text
switch(config)#management ssh
switch(config-mgmt-ssh)#ip access-group MGMT_NETWORK in
switch(config-mgmt-ssh)#exit
```

## 1.3 ARST-ND-000120 The Arista network device must be configured to enforce the limit of three consecutive invalid logon attempts, after which time it must block any login attempt for 15 minutes. (Manual)

Level: CAT II

Configure the account lockout policy using the following commands:

```text
switch(config)#aaa authentication policy lockout failure 3
switch(config)#duration 900
switch(config)#exit
```

## 1.4 ARST-ND-000130 The Arista network device must display the Standard Mandatory DOD Notice and Consent Banner before granting access to the device. (Manual)

Level: CAT II

Configure the Arista network device to display the Standard Mandatory DOD Notice and
Consent Banner before granting access to the device.

```text
switch(config)#banner login
Enter TEXT message.
<Insert banner here>
Type 'EOF' on its own line to end.
```

## 1.5 ARST-ND-000150 The Arista network device must be configured to audit all administrator activity. (Manual)

Level: CAT II

Configure the Arista network device to audit all administrator activity.
Configure the AAA settings to capture administrator activity events.

```text
switch(config)#aaa authentication policy on-success log
switch(config)#aaa authentication policy on-failure log
switch(config)#aaa accounting exec default start-stop group radius logging
switch(config)#aaa accounting system default start-stop group radius logging
switch(config)#aaa accounting commands all default start-stop logging group radius
```

## 1.6 ARST-ND-000340 The Arista network device must be configured to prohibit the use of all unnecessary and/or nonsecure functions, ports, protocols, and/or services. (Manual)

Level: CAT I

Configure the Arista network device to prohibit the use of all unnecessary and/or
nonsecure functions, ports, protocols, and/or services.
Step 1: Disable telnet with the following command:

```text
switch#config
switch(config)#management telnet
switch(config-mgmt-telnet)#shutdown
switch(config-mgmt-telnet)#exit
switch(config)#exit
```

Step 2: Disable https with the following command:

```text
switch#config
switch(config)#management api http-commands
switch(config-mgmt-api-http-commands)#shutdown
switch(config-mgmt-api-http-commands)#exit
switch(config)#exit
```

## 1.7 ARST-ND-000350 The Arista network device must be configured with only one local account to be used as the account of last resort in the event the authentication server is unavailable. (Manual)

Level: CAT II

Step 1: Configure the Arista network device for a username "Emergency-Admin"
account of last resort using the following command:

```text
switch#configure
switch(config)#username Emergency-Admin privilege 15 role network-admin secret 0  <plain-text password>
```

Step 2: Ensure the Arista network device default account has been overwritten with the
local account of last resort.

```text
switch#sh running-config | section username
username Emergency-Admin privilege 15 role network-admin secret sha512 $6$ObuWg.Eu7DwGD8k/$EgT0uI.hLrStrmxUvJijecxDXr.Zy.imi1UrDzDP38q8Erqgkfe0IhHzIhYmR3ekW74XdAFf7I6SgzAoUFd0
!
```

Use the following command to remove the default admin account if necessary:

```text
switch(config)#no username admin
```

Step 3: As a final step in the case all administrative accounts are locked out of the
device, ensure the username and password created for the account of last resort is
contained within a sealed envelope and kept in a safe or secure network location.

## 1.8 ARST-ND-000380 The Arista network device must enforce a minimum 15-character password length. (Manual)

Level: CAT II

Configure the Arista device to enforce a minimum password 15-character length.

```text
 switch#configure
switch(config)#management security
switch(config-mgmt-security)#password minimum length 15
switch(config-mgmt-security)#exit
switch(config)#
!
```

## 1.9 ARST-ND-000470 The Arista network device must use FIPS 140-2 approved algorithms for authentication to a cryptographic module. (Manual)

Level: CAT I

Configure the Arista network device to use FIPS 140-2 approved algorithms for
authentication to a cryptographic module.
Step 1: Configure the Arista network device to ensure hardware or software entropy is
enabled and FIPS restrictions are used in accordance with NIST-specified validated
cryptographic requirements.

```text
switch(config)#management security
   switch(config-mgmt-security)#entropy source hardware
OR (only set one or the other, not both)
   switch(config-mgmt-security)#entropy source haveged
!
```

Step 2: Configure the Arista network device to ensure the old RSA key pairs are
zeroized and a new FIPS-approved hostkey is generated. It is extremely important to
complete this step after hardware or software entropy is configured.

```text
switch#reset ssh hostkey rsa
!
```

IMPORTANT part of Step 2 Review the Arista network device configuration new key
has been generated.

```text
switch#show management ssh hostkey rsa public
ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAABAQCz8vDiTWYcGuVrv04fwPj8YYBaHU+UFFl5zrFjeYiVl/dvswsiRSophF98aLjnRdJJ0NcjovjEEUnP0Q39UCoSYQRjrUzK2nzRMMD2IKxZyNhx9+/OT60lgh4M//kwxq0vMI1nk1pUO/wRaN1B4IzDizcyP9jY28bSdz8Y5TyLgrca6Ja4v99Io+lkHG0bj6X8s+VnBsFWMrlabw1s4bUPr9PzMfUHx9gLHCVR+DFZvPHMR4sSK14F949IJgOKsXj chassisAddr=84:73:cf:6f:6c:55
```

Step 3: Enable FIPS restrictions for SSH and so the device can only use FIPS-approved
algorithms.
switch(config)management ssh
switch(config-mgmt-ssh)#fips restrictions

## 1.10 ARST-ND-000490 The Arista network device must terminate all network connections associated with a device management session at the end of the session, or the session must be terminated after 10 minutes of inactivity except to fulfill documented and validated mission requirements. (Manual)

Level: CAT I

Configure the Arista network device to terminate the connections after 10 minutes of
inactivity.
Step 1: Configure the settings for the console.

```text
switch(config)#management console
switch(config-mgmt-console)#idle-timeout 10
switch(config-mgmt-console)#exit
switch(config)#
!
```

Step 2: Configure the settings for SSH.

```text
switch(config)#management ssh
switch(config-mgmt-ssh)#idle-timeout 10
switch(config-mgmt-console)#exit
switch(config)#
!
```

## 1.11 ARST-ND-000550 If the Arista network device uses role-based access control, the network device must enforce organization-defined role-based access control policies over defined subjects and objects. (Manual)

Level: CAT II

Configure the network device and its associated authentication server to enforce role-
based access control policy over defined subjects and objects.

```text
switch(config)#
role network-admin
   10 permit command .*
!
role operator
   10 permit command show running-config [all|detail] sanitized
   20 deny command >|>>|extension|\||session|do|delete|copy|rmdir|mkdir|python-shell|bash|platform|scp|append|redirect|tee|more|less|who|show run.*
   30 deny mode config command (no |default )?(username|role|aaa|tcpdump|schedule|event.*)
   40 permit command .*
!
role tester
   10 permit command show running-config [all|detail] sanitized
   20 deny command >|>>|extension|\||session|do|delete|copy|rmdir|mkdir|python-shell|bash|platform|scp|append|redirect|tee|more|less|who|show run.*
   30 deny mode config command (no |default )(username|role|aaa|tcpdump|schedule|event.*)
   40 permit command .*
```

## 1.12 ARST-ND-000600 The Arista network device must be configured to synchronize internal system clocks using redundant authenticated time sources. (Manual)

Level: CAT II

Configure the Arista network device for at least two trusted time sources and to use
cryptographic authentication with the following command example:

```text
switch#config
switch(config)#ntp authentication-key 12 sha1 0 <key>
switch(config)#ntp trusted-key 12
switch(config)#ntp authenticate servers
switch(config)#ntp local-interface Management1
switch(config)#ntp server 192.168.16.36 prefer key 12
switch(config)#ntp server 192.168.16.37 key 12
switch(config)#exit
```

Configure the local time zone for the device.

```text
switch#config
switch(config)#clock timezone <timezone>
switch(config)#exit
```

## 1.13 ARST-ND-000660 The Arista network device must be configured to authenticate SNMP messages using a FIPS-validated Keyed-Hash Message Authentication Code (HMAC). (Manual)

Level: CAT II

Configure the network device to authenticate SNMP messages using a FIPS-validated
HMAC.
Configure the Arista network device following the example SNMP parameters to ensure
messages are authenticated using FIPS-validated HMAC:

```text
switch(config)#snmp-server engineID local f5717f444ca880dbb200
switch(config)#snmp-server chassis-id ID CC-7050X3
switch(config)#snmp-server contact FedSE
switch(config)#snmp-server location JITC
switch(config)#snmp-server view snmpview system included
switch(config)#snmp-server group testers v3 priv read snmpview
switch(config)#snmp-server user jitc-sw testers v3 localized f8527f444ca990dcc200 auth sha 7b65225a6abf5111cd951e6cb7e105aef5bcd734 priv aes a1aedb1986642e766d4c8032d58e73b72bc3528b
switch(config)#snmp-server host 192.168.10.31 version 3 priv jitc-sw
switch(config)#snmp-server enable traps snmp authentication
switch(config)#snmp-server enable traps snmp link-down
switch(config)#snmp-server enable traps snmp link-up
```

## 1.14 ARST-ND-000690 The Arista network devices must use FIPS-validated Keyed-Hash Message Authentication Code (HMAC) to protect the integrity of remote maintenance sessions. (Manual)

Level: CAT I

Configure the Arista network device to use FIPS-validated HMAC to protect the integrity
of remote maintenance sessions.

```text
switch(config)#management ssh
switch(config-mgmt-ssh)#mac hmac-sha2-256 hmac-sha2-512
switch(config-mgmt-ssh)#exit
```

## 1.15 ARST-ND-000700 The Arista network device must be configured to implement cryptographic mechanisms using a FIPS 140-2 approved algorithm to protect the confidentiality of remote maintenance sessions. (Manual)

Level: CAT I

Configure the Arista network device to use FIPS-approved algorithms to protect the
confidentiality of remote maintenance sessions.

```text
switch(config)#management ssh
switch(config-mgmt-ssh)#cipher aes256-ctr aes512-ctr aes128-ctr
```

## 1.16 ARST-ND-000790 The Arista network device must be configured to capture all DOD auditable events. (Manual)

Level: CAT II

Configure a logging level sufficient to capture all DOD auditable events.

```text
switch(config)#logging buffered informational
switch(config)#logging trap informational
```

NOTE: Acceptable settings include debugging, informational, and notifications to adjust
syslog server traffic impact. Setting to higher severity levels can cause necessary lower-
level events to be missed.

## 1.17 ARST-ND-000810 The network device must be configured to use an authentication server to authenticate users prior to granting administrative access. (Manual)

Level: CAT I

Configure the Arista network device to use an authentication server.
Step 1: Configure the Arista network device to use RADIUS server using the following
commands:

```text
switch#config
switch(config)#radius-server host 192.168.10.101 key 7 106D1A182224E12AZ
aaa group server radius RADIUS_1
   server 192.168.10.101
```

Step 2: Configure all network connections associated with device management to use
an authentication server for login authentication.

```text
switch(config)#aaa authentication login default group radius local
aaa authentication login console group radius local
aaa authentication dot1x default group radius
aaa authentication policy on-success log
aaa authentication policy on-failure log
aaa authorization console
aaa authorization commands all default local
aaa accounting exec default start-stop group radius logging
aaa accounting system default start-stop group radius logging
aaa accounting commands all default start-stop logging group radius
switch(config)#exit
```

## 1.18 ARST-ND-000820 The network device must be configured to conduct backups of system level information contained in the information system when changes occur. (Manual)

Level: CAT II

Configure the Arista network device with an “event-handler” to complete an incremental
backup of the running configuration, which can be maintained in the switch flash
memory stored in /mnt/flash/startup-config_directory (filetime):

```text
switch#config
switch(config)#event-handler CFG_BACKUP
switch(config-handler-CFG_BACKUP)#trigger on-startup-config
switch(config-handler-CFG_BACKUP)#action bash buf () { filetime=$(date +%Y%m%d); cp /mnt/flash/startup-config /mnt/flash/startup-config_${filetime}; }; buf
switch(config-handler-CFG_BACKUP)#exit
switch(config)#exit
!
```

## 1.19 ARST-ND-000840 The Arista network device must obtain its public key certificates from an appropriate certificate policy through an approved service provider. (Manual)

Level: CAT II

Configure the Arista network device to obtain its public key certificates from an
appropriate certificate policy through an approved service provider.
Step 1: Configure the Arista network device by following the steps outlined in the Arista
Military Unique Deployment Guide to generate the DOD PKI certificate signing request
[switch.csr] for submission to DOD PKI CA. Example configuration:

```text
switch#security pki certificate generate signing-request key rsa1.key
Common Name for use in subject: 192.168.25.26
Two-Letter Country Code for use in subject: US
State for use in subject: AZ
Locality Name for use in subject: Ft Huachuca
Organization Name for use in subject: CONTRACTOR,PKI,DOD
Organization Unit Name for use in subject: U.S. GOVERNMENT
Email address for use in subject:
IP addresses (space separated) for use in subject-alternative-name: 192.168.25.26
DNS names (space separated) for use in subject-alternative-name:
Email addresses (space separated) for use in subject-alternative-name: -----BEGIN CERTIFICATE REQUEST-----MIIC6DCCAdACAQAwgYAxCzAJBgNVBAYTAlVTMQswCQYDVQQIDAJBWjEUMBIGA1UE BwwLRnQgSHVhY2h1Y2ExGzAZBgNVBAoMEkNPTlRSQUNUT1IsUEtJLERvRDEYMBYG A1UECwwPVS5TLiBHT1ZFUk5NRU5UMRcwFQYDVQQDDA4xOTIuMTY4LjI0MC4yMzCC i7TGBvhm5PTbfAzBma8/hSlsBGJ0qnOteb1Zaw== <Abbreviated Output Due to Size> -----END CERTIFICATE REQUEST-----
```

Step 2: Once the DOD PKI signed certificates are received, CA Root Certificate and
Intermediate Certificates obtained from CA must be uploaded onto the Arista network
device directory of /certificate: The certificate's transfer can be accomplished by SCP or
USB. The detail configuration can be found in the Arista Military Unique Deployment
Guide in the section "Configuring RSA SecureID with OTP Management".
The following commands copy the certificates using device USB1: to directory of the
certificate:

```text
switch#copy usb1:Arista-23.pem certificate:
Copy completed successfully.
switch#copy usb1: CA-60.crt certificate:
Copy completed successfully.
switch#copy usb1: DODDISASWCA_60.crt certificate:
Copy completed successfully.
!
```

The following commands verify all three certificates are correctly copied to the certificate
directory:

```text
switch#directory certificate
switch#dir certificate:
Directory of certificate:/
       -rw-        2025           Aug 11 10:52  CA-60.crt
       -rw-        2110           Aug 11 10:52  ARISTA_SIGNING_CA.crt
       -rw-        1724            Aug 9 14:35  DODDISASWCA_60.crt
       -rw-        1722           Aug 12 09:38  arista-b64.cer
       -rw-        1696           Aug 12 14:35  Arista-23.pem
       -rw-        1696           Aug 12 14:36  intCert.pem
!
```

The following commands configure the SSL-profile using the PKI certificates on the
switch with the RSA SecureID server and trust chain:

```text
switch(config)#management security
switch(config-mgmt-security)#ssl profile RSA01
switch(config-mgmt-sec-ssl-profile-RSA01)#tls versions 1.2
switch(config-mgmt-sec-ssl-profile-RSA01)#certificate Arista-23.pem key rsa1.key
switch(config-mgmt-sec-ssl-profile-RSA01)#trust certificate Arista-23.pem
switch(config-mgmt-sec-ssl-profile-RSA01)#trust certificate DODDISASWCA_60.crt
switch(config-mgmt-sec-ssl-profile-RSA01)#chain certificate CA-60.cer
switch(config-mgmt-sec-ssl-profile-RSA01)#show active
management security
   ssl profile RSA01
      tls versions 1.2
      certificate Arista-23.pem.pem key rsa1.key
      trust certificate certificate Arista-23.pem
      trust certificate CA-60.cer
      trust certificate DODDISASWCA_60.crt
      chain certificate CA-60.crt
radius-server tls ssl-profile RSA01
!
```

Step 3: Configure the switch RadSec Proxy server and RSA SecureID server IP
address and RADIUS attribute configuration for ssl-profile RSA01.

```text
switch(config)#radius-server tls ssl-profile RSA01
switch(config)#radius-server host 192.168.16.102 key 7 09595D080D0C1453
switch(config)#radius-server host 192.168.16.55 key 7 120C161606020F45
switch(config)#radius-server host 192.168.16.55 tls
switch(config)#aaa group server radius RADsecProxy
   server 192.168.16.55 tls
!
```

Step 4: Configure the AAA authentication and authorization parameters for SSL-profile
and RadSec Proxy Server.

```text
switch(config)#no aaa root
switch(config)#aaa authorization policy local default-role aristaadmin
switch(config)#logging level AAA informational
switch(config)#aaa group server radius RADsecProxy
   server 192.168.16.55 tls
switch(config)#aaa group server radius TIC1
   server 192.168.16.103
switch(config)#aaa authentication login default local group RADsecProxy
switch(config)#aaa authentication login console local
switch(config)#aaa authentication policy on-success log
switch(config)#aaa authentication policy on-failure log
switch(config)#aaa authorization exec default local group RADsecProxy
switch(config)#aaa authorization commands all default local
switch(config)#aaa accounting commands all default start-stop logging group radius
switch(config)#write
!
```

Step 5: Verify the AAA configuration to ensure all parameters from the previous step are
accurate with the following command:

```text
switch(config)#show running-config | section aaa
no aaa root
aaa authorization policy local default-role aristaadmin
logging level AAA informational
aaa group server radius RADsecProxy
   server 192.168.16.55 tls
aaa group server radius TIC1
   server 192.168.16.103
aaa authentication login default local group RADsecProxy
aaa authentication login console local
aaa authentication policy on-success log
aaa authentication policy on-failure log
aaa authorization exec default local group RADsecProxy
aaa authorization commands all default local
aaa accounting commands all default start-stop logging group radius
!
switch#show aaa methods authentication
Authentication method lists for LOGIN:
  name=default methods=local, group RADsecProxy
  name=login methods=local
Authentication method list for ENABLE:
  name=default methods=local
Authentication method list for DOT1X:
  name=default methods=
!
switch##sh radius
RADIUS server             : 192.168.16.45, authentication port 1812, accounting port 1813
             Messages sent:          10
         Messages received:      10
         Requests accepted:      9
         Requests rejected:        1
          Requests timeout:       0
    Requests retransmitted:  0
             Bad responses:           0
         Connection errors:        0
                DNS errors:              0
      CoA request received:     0
       DM request received:    0
              CoA ack sent:            0
               DM ack sent:           0
              CoA Nak sent:           0
               DM Nak sent:          0
RADIUS server-group: RSA1
     0: 192.168.16.45, authentication port 1812, accounting port 1813
RADIUS server-group: TIC1
     0: 192.168.16.103, authentication port 1812, accounting port 1813
Last time counters were cleared: never
!
trust certificate Arista-23.pem
switch#(config-mgmt-sec-ssl-profile-RSA1)#Aug 24 15:56:41 switch SuperServer: %SECURITY-3-SSL_PROFILE_VALID: SSL profile 'RSA01' is valid.
```

## 1.20 ARST-ND-000850 The Arista network Arista device must be configured to send log data to a central log server for the purpose of forwarding alerts to the administrators and the ISSO. (Manual)

Level: CAT I

The Arista network device must be configured for Syslog server for auditing data by
using the following commands:

```text
switch(config)#logging host 192.168.16.30 514
```

## 1.21 ARST-ND-000860 The Arista network device must be running an operating system release that is currently supported by the vendor. (Manual)

Level: CAT I

Upgrade the Arista network device to an operating system that is supported by the
vendor.
Step 1: The Administrator would log on to www.arista.com/support/software-download
website and choose EOS/Active Releases and choose appropriate version of EOS to
download.
Step 2: Transfer the EOS-4.x.yz.swi.sha512sum to Arista network device directory
"flash:".
Step 3: From the EOS CLI, type dir flash: to verify the file EOS-4.x.yz.swi.sha512sum is
in the directory "flash:".

```text
switch#directory flash:
EOS-4.x.yz.swi.sha512sum
```

Step 4: Use the command verify to verify the checksum sha512sum:

```text
switch#verify flash: /sha512 flash:EOS-4.x.yz
checksum should match
```

Step 5: The file can also be verified from bash.

```text
switch#bash
#bash
# sha512sum  /mnt/flash/EOS-4.x.yz
```

*note the Arista network device would not run an invalid version of EOS and if the
checksum does not match, contact an Arista Representative for assistance.
