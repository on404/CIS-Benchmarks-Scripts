# Remediation steps - CIS ExtremeNetworks SLX-OS-20.X.X Benchmark v1.0.1

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 Ensure the system is on a supported Network Operating System (Manual)

Level: L1

Update to the latest stable release

## 1.2 Configure Host Name (Automated)

Level: L1

```text
SLX#config terminal
SLX(config)#switch-attributes host-name new_switch
SLX(config)#end
```

## 1.3 Ensure that the Default Chassis Name is changed (Manual)

Level: L1

```text
SLX#config terminal
SLX(config)#switch-attributes chassis-name new_switch
SLX(config)#end
```

## 2.1.1 Login Banner (Automated)

Level: L1

```text
SLX(config)# banner login “Please do not disturb the setup on this switch”
```

## 2.2.1 Change default username and password (Manual)

Level: L1

```text
password_digest = ^username.admin.(*).encryption-level
```

## 2.2.2 Ensure Password complexity is configured (Automated)

Level: L1

```text
SLX(config)# password-attributes min-length 8
SLX(config)# password-attributes max-retry 4
SLX(config)# password-attributes character-restriction upper 1
SLX(config)# password-attributes character-restriction lower 2
SLX(config)# password-attributes character-restriction numeric 1
SLX(config)# password-attributes character-restriction special-char 1
```

## 2.3.1 Ensure system is running TLS 1.2 or later (Manual)

Level: L1

## 2.4.1 Ensure multiple NTP servers are configured (Automated)

Level: L1

```text
SLX(config)# ntp server 192.168.0.10 source-interface-type management source-interface-number 0
```

## 2.4.2 Enable NTP Server Authentication (Automated)

Level: L1

Configure the NTP Server configuration and authentication

```text
SLX(config)# ntp authenticate
```

## 2.5.1 Syslog Server Configuration (Automated)

Level: L1

```text
SLX(config)# logging syslog-server 192.168.0.10 use-vrf mgmt-vrf source-interface management 0
```

## 2.5.2 Syslog Facility Configuration (Automated)

Level: L1

```text
SLX(config)# logging syslog-facility local LOG_LOCAL7
```

## 2.5.3 Syslog Audit Class Configuration (Automated)

Level: L1

```text
SLX(config)# logging auditlog class SECURITY
SLX(config)# logging auditlog class CONFIGURATION
SLX(config)# logging auditlog class FIRMWARE
```

## 2.6.1 Enable Local Login Authentication (Automated)

Level: L1

```text
SLX(config)# aaa authentication login local
```

## 2.6.2 Enable Accounting (Automated)

Level: L1

```text
SLX(config)# aaa authentication login local
SLX(config)# aaa accounting exec default start-stop none
SLX(config)# aaa accounting commands default start-stop none
SLX(config)# aaa authorization command none
```

## 3.1.1 Disable Unused Interfaces (Manual)

Level: L1

```text
SLX(config)# interface ethernet 1-32
SLX(config)# shutdown
```

## 3.1.2 Disable Proxy Arp (Manual)

Level: L1

```text
SLX(config)# interface ethernet 1-32
SLX(config)# shutdown
```

## 4.1.1 Ensure BGP Configuration (Automated)

Level: BGP Enabled

```text
SLX(config)# router bgp
SLX(config)# write
```

## 4.1.2 Ensure AS number configuration (Automated)

Level: BGP Enabled

```text
SLX(config)# router bgp
SLX(bgp)# local-as 65512
SLX(bgp)# capability as4-enable
SLX(bgp)# fast-external-fallover
SLX(bgp)# end
```

## 5.1.1 Check V3 host configuration (Automated)

Level: L1

```text
SLX(config)# snmp-server v3host 10.18.120.110 efav3User
```
