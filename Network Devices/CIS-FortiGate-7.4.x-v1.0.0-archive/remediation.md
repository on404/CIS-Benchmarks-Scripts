# Remediation steps - CIS FortiGate 7.4.x Benchmark v1.0.0 (archived)

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 Ensure DNS server is configured (Automated)

Level: L1

In this example, we will assign 8.8.8.8 as primary DNS and 8.8.4.4 as secondary DNS.
In CLI:

```text
FGT1 # config system dns
FGT1 (dns) # set primary 8.8.8.8
FGT1 (dns) # set secondary 8.8.4.4
FGT1 (dns) # end
FGT1 #
```

In the GUI, go to Networks \> DNS. Click on "Specify" and put in 8.8.8.8 as "Primary
DNS Server" and 8.8.4.4 as "Secondary DNS Server"

## 1.2 Ensure intra-zone traffic is not always allowed (Manual)

Level: L1

In this example, we'll turn off intra-zone traffic in the zone DMZ. In CLI:

```text
FGT1 # config system zone
FGT1 (zone) # edit DMZ
FGT1 (DMZ) # set intrazone deny
FGT1 (DMZ) # end
FGT1 #
```

In the GUI, click on Network -\> Interfaces, select the zone and click on "Edit" and turn
on "Block intra-zone traffic"

## 1.3 Disable all management related services on WAN port (Manual)

Level: L1

On GUI:

```text
Go to "Network" > "Interfaces".
```

Review WAN interface and disable HTTPS, HTTP, ping, SSH, SNMP, and Radius
services.
On CLI:

```text
FGT1 # config system interface
FGT1 (interface) # edit "port1"
FGT1 (port1) # unselect allowaccess ping https ssh snmp http radius-acct
```

Note:
1. Interface name may differ based on deployment. For this example, port1 is
deployed as WAN interface.
2. "unselect allowaccess" will only show services that you have enabled. If you
have not enabled snmp on that interface, then snmp option will not be available.

## 2.1.1 Ensure 'Pre-Login Banner' is set (Automated)

Level: L1

Run the following command in the CLI to enable the pre-login-banner:

```text
FG1 # config system global
FG1 (global) # set pre-login-banner enable
FG1 (global) # end
FG1 #
```

In the GUI, to edit the content of the pre-login disclaimer message:
1. Go to 'System' -\> 'Replacement Messages' -\> 'Extended View' -\> 'Pre-login
Disclaimer Message'. The edit screen is on the bottom right corner of the page.
Click on "Save" after the editing is done.

## 2.1.2 Ensure 'Post-Login-Banner' is set (Automated)

Level: L1

Run the following command in the CLI to enable the post-login-banner:

```text
FG1 # config system global
FG1 (global) # set post-login-banner enable
FG1 (global) # end
FG1 #
```

In the GUI, to edit the content of the post-login disclaimer message, go to

```text
System -> Replace Messages -> Extended View -> "Post-login Disclaimer Message". The edit screen is on the bottom right corner of the page. Click on "Save" after the editing is done.
```

## 2.1.3 Ensure timezone is properly configured (Manual)

Level: L1

In this example, we will set Eastern Timezone (GMT-5:00) for the Fortigate. Each
timezone will have its corresponding ID. To find the correct ID, when you type in the
command "set timezone ", also type the question mark '?' to list all of the available
timezones and their IDs. The ID of the Eastern Timezone is 12 In the CLI:

```text
FGT1 # config system global
FGT1 (global) # set timezone 12
FGT1 (global) # end
FGT1 #
```

In the GUI, do the following:

```text
1) After login to fortigate, go to 'System' -> 'Settings'
2) Select '(GMT-5:00) Eastern Time (US & Canada)' under 'System Time'
```

## 2.1.4 Ensure correct system time is configured through NTP (Manual)

Level: L1

You can only customize NTP setting using CLI. In this example, we'll assign
pool.ntp.org as primary NTP server and 1.1.1.1 as secondary NTP server.

```text
FGT1 # config system ntp
FGT1 (ntp) # set type custom
FGT1 (ntp) # config ntpserver
FGT1 (ntpserver) # edit 1
FGT1 (1) # set server pool.ntp.org
FGT1 (1) # next
FGT1 (ntpserver) # edit 2
FGT1 (2) # set server 1.1.1.1
FGT1 (2) # end
FGT1 (ntp) # end
FGT1 #
```

## 2.1.5 Ensure hostname is set (Automated)

Level: L1

In CLI, set the hostname to 'New_FGT1' as follows:

```text
FGT1 # config system global
FGT1 (global) # set hostname "New_FGT1"
FGT1 (global) # end
New_FGT1 #
```

In GUI

```text
1) Go to 'System' > 'Settings'
2) Update the field 'Hostname' with the new hostname
3) click 'Apply'
```

## 2.1.6 Ensure the latest firmware is installed (Manual)

Level: L2

First, determine the upgrade path recommended by Fortinet. If you have not upgraded
the system for a long time, it is not recommended to upgrade straight to the latest
version, as the configuration could be lost. Fortinet provides a tool to recommend an
upgrade path for all of its products.
Go to https://docs.fortinet.com/upgrade-tool. Choose your product from the "Current
Product" drop-down menu, the "current FortiOS version", and the latest firmware
version available for that model from "Upgrade to FortiOS Version". Click "Go". Write
down the path and then click on "Download" to download all the necessary versions.
The second step is to download the required FortiOS firmware/s. Go to
https://support.fortinet.com and login. Go to Support -\> Firmware Download. Once
there, select the product and click on "Upgrade Path". Choose the specific model of the
hardware, the current firmware version and the latest firmware version available for that
model. Click "Go". Write down the path and then click on "Download" to download all
the necessary versions.
The last step is to install the new firmwares in the order provided by the "Upgrade tool".
It is recommended to use GUI to perform this task as it would be much easier.
In the GUI

```text
1. Go to System > Fabric Management
2. Right click on device that needs to be upgraded.
3. Then click on "Upgrade". You might have to perform this step multiple times if you follow the upgrade path.
```

## 2.1.7 Disable USB Firmware and configuration installation (Manual)

Level: L2

CLI:

```text
config system auto-install
    set auto-install-config disable
    set auto-install-image disable
end
```

## 2.1.8 Disable static keys for TLS (Automated)

Level: L2

CLI:

```text
config system global
set ssl-static-key-ciphers disable
end
```

## 2.1.9 Enable Global Strong Encryption (Automated)

Level: L2

CLI:

```text
config system global
set strong-crypto enable
end
```

## 2.1.10 Ensure management GUI listens on secure TLS version (Manual)

Level: L1

CLI:

```text
config system global
set admin-https-ssl-versions tlsv1-3
```

## 2.1.11 Ensure CDN is enabled for improved GUI performance (Manual)

Level: L2

On CLI:

```text
config system global
    set gui-cdn-usage enable
end
```

## 2.1.12 Ensure single CPU core overloaded event is logged (Manual)

Level: L1

On CLI:

```text
config system global
    set log-single-cpu-high enable
end
```

## 2.1.13 Ensure Hostname is Not Displayed On Login GUI (Manual)

Level: L1 , L2

To disable "gui-display-hostname"
In the CLI:
FGT1 # config system global FGT1 (global) # set gui-display-hostname disable FGT1
(global) # end FGT1 #

## 2.2.1 Ensure 'Password Policy' is enabled (Automated)

Level: L1

Can be modified from CLI or GUI.
From CLI, do the following:

```text
config system password-policy
        set status enable
        set apply-to admin-password ipsec-preshared-key
        set minimum-length 14
end
```

Or from GUI, do the following:

```text
1) Log in to FortiGate as Super Admin
2) Go to 'System' > 'Settings'
3) Find the 'Password Policy' section
4) Default 'Password scope' is 'Off', change it to 'Both'
5) set 'Minimum length' to '14'
```

## 2.2.2 Ensure administrator password retries and lockout time are configured (Automated)

Level: L1

To configure the lockout options, from CLI:

```text
config system global
        set admin-lockout-threshold 3
        set admin-lockout-duration 900
end
```

Lockout affects the offending IP address, not the entire account.

## 2.3.1 Ensure only SNMPv3 is enabled (Automated)

Level: L1

To enable SNMP agent in CLI:

```text
FGT1 # config system snmp sysinfo
FGT1 (sysinfo) # set status enable
FGT1 (sysinfo) # end
```

In GUI, go to System \> SNMP and enable SNMP Agent.
To delete SNMPv1/2c communities. In this example, we'll delete community "public" in
CLI:
First, to identify the community, run

```text
FGT1 # config system snmp community
FGT1 (community) # show
config system snmp community
    edit 1
        set name "public"
        config hosts
            edit 1
            next
        end
    next
end
```

This shows that the community public has ID 1

```text
FGT1 # config system snmp community
FGT1 (community) # delete 1
FGT1 (community) # end
FGT #
```

In the GUI, go to:

```text
System > SNMP, select the community and click on the Delete button.
```

To add SNMPv3 user in CLI:

```text
FGT1 # config system snmp user
FGT1 (user) # edit "snmp_test"
FGT1 (snmp_test) # set security-level auth-priv
FGT1 (snmp_test) # set auth-proto sha256
FGT1 (snmp_test) # set auth-pwd xxxx
FGT1 (snmp_test) # set priv-proto aes256
FGT1 (snmp_test) # set priv_pwd xxxx
FGT1 (snmp_test) # end
FGT1 #
```

In the GUI, go to:

```text
1. System > SNMP, under SNMPv3, click on "Create New" button.
2. Select "Authentication" and choose SHA256 as Authentication algorithm.
3. Click "Change" to type in the password.
4. Also select option "Private", choose AES256 as Encryption Algorithm.
5. Click on "Change" to change the password. Click "OK" to add the new user. 6. Click apply to apply the new setting into the current config.
```

## 2.3.2 Allow only trusted hosts in SNMPv3 (Manual)

Level: L2

To remove 0.0.0.0 from trusted hosts in CLI:

```text
FGT1 # config system snmp user
FGT1 (user) # edit "snmp_test"
FGT1 (snmp_test) # unselect notify-hosts 0.0.0.0
FGT1 (snmp_test) # end
FGT1 #
```

From GUI:

```text
1. System > SNMP.
2. On SNMPv3 section, double click on the configured SNMPv3 settings.
3. Remove 0.0.0.0 from "Hosts" option.
```

## 2.3.3 Disable SNMPv3 Query Per User (Manual)

Level: L1 , L2

To disable Queries for a specific SNMPv3 User in CLI:
{snmp_test is the example SNMPv3 username}
FGT1 # config system snmp user FGT1 (user) # edit snmp_test FGT1 (snmp_test) # set
queries disable FGT1 (snmp_test) # next FGT1 (user) # end
To disable Queries for a specific SNMPv3 User in GUI:
1. System \> SNMP
2. Under the SNMPv3 section select the specific user and double click or single
click and select edit
3. Under the Queries section click the slider for "Enabled" so it is turned off

## 2.3.4 Enabling SNMP trap for memory usage (Manual)

Level: L1

To configure SNMP trap trap-free-memory-threshold and trap-freeable-memory-
threshold. From CLI:

```text
FGT1 # config system snmp sysinfo
FGT1 (sysinfo) # show
config system snmp sysinfo
    set status enable
    set trap-free-memory-threshold 20
    set trap-freeable-memory-threshold 50
end
```

## 2.4.1 Remove default admin user and create one with other name (Manual)

Level: L1

First create an other local admin account, for example mycompanyadmin.

```text
#if VDOM enabled
config global
#configure new admin
config system admin
     edit "mycompanyadmin"
         set password
         set accprofile "super_admin"
     next
end
```

Verify if the newly created login works by opening another CLI session, do not logout of
your current session.
Once validated, logout with the default local admin account and use the CLI session
with mycompanyadmin to delete the default local admin account.
Please make sure there are no references in the configuration to the account (groups,
etc.)

```text
#if VDOM enabled
config global
 config system admin
     delete "admin"
 end
```

To change the default password in the GUI:

```text
Global (if VDOM enabled) > System > Administrators
```

Create New admin account (mycompanyadmin) Verify if you can login with that account
via another browser session (eg. incognito mode).
Remove default admin

```text
System > Administrators menu
```

## 2.4.2 Ensure all the login accounts having specific trusted hosts enabled (Manual)

Level: L1

To remove a trusted host item from the list in CLI:

```text
FG1 # config system admin
FG1 (admin) # edit "test_admin"
FG1 (test_admin) # unset trusthost1
FG1 (test_admin) # end
FG1 #
```

To add a trusted host into the list in CLI:

```text
FG1 # config system admin
FG1 (admin) # edit "test_admin"
FG1 (test_admin) # set trusthost6 1.1.1.1 255.255.255.255
FG1 (test_admin) # end
FG1 #
```

Before adding an item, please make sure that it does not already exist. For example, if
trusthost3 is already in the list, using it again will override the existing host/network.
In the Web GUI:

```text
1. System > Administrators.
2. select the account and click on edit.
3. In the account setting page, make sure that "Restrict login to trusted hosts" is enabled and all the allowed hosts / subnets are in the list of trusted host.
```

Please take note that certain versions of FortiOS will only show the first 3 trusted hosts
in the list. If you want to see more, you have to click on the "+" sign as if you're adding a
new item into the list. Keep clicking until you see an empty field of trusted host. That's
when you know that you have reached the bottom of the list. To add another trusted
host, fill in the empty field of the new "Trusted Host". To remove a trusted host, simply
erase everything in the field of that corresponding host.

## 2.4.3 Ensure admin accounts with different privileges have their correct profiles assigned (Manual)

Level: L1

In this example, the goal is to provide the profile "tier_1" the ability to view and modify
address objects. This sub-privilege is under fwgrp privilege.
In CLI:

```text
FGT1 # config system accprofile
FGT1 (accprofile) # edit "tier_1"
FGT1 (tier_1) # set fwgrp custom
FGT1 (tier_1) # config fwgrp-permission
FGT1 (fwgrp-permission) # set address read-write
FGT1 (fwgrp-permission) # end
FGT1 (tier_1) # end
FGT1 #
```

For the GUI, go to:

```text
1. System > Admin Profiles, select "tier_1" and click "Edit".
2. On "Firewall", click on "Custom".
3. Click on "Read/Write" option for "Address".
```

In the next example, assign the profile "tier_1" to the account "support1".
In the CLI:

```text
FGT1 # config system admin
FGT1 (admin) # edit "support1"
FGT1 (support1) # set accprofile "tier_1"
FGT1 (support1) # end
FGT1 #
```

For the GUI, go to:

```text
1. System > Administrators.
2. Select "support1" and click "Edit".
3. Under "Administrator Profile", select "tier_1".
```

## 2.4.4 Ensure Admin idle timeout time is configured (Automated)

Level: L1

To change the idle timeout in the GUI:

```text
1) Login to FortiGate with Super Admin privileges
2) Go to 'System' > 'Settings'.
3) In the 'Administration Settings' section, set the 'Idle timeout' value to five minutes by typing 5.
4) Click Apply.
```

To change the idle timeout in the CLI:

```text
config system global
        set admintimeout 5
end
```

## 2.4.5 Ensure only encrypted access channels are enabled (Manual)

Level: L1

If HTTP or Telnet is in the allowaccess list, you will have to set that list again with the
same elements except for http or telnet.
On CLI:

```text
FG1 # config system interface
FG1 (interface) # edit port1
FG1 (port1) # set allowaccess ssh https ping snmp
FG1 (port1) # end
FG1 #
```

In the web GUI, click on:

```text
1. Network > Interfaces, select the interface and click "Edit".
2. In the interface setting page, uncheck HTTP and Telnet in the section "Administrative Access".
```

## 2.4.6 Apply Local-in Policies (Manual)

Level: L1

Local-in Policies can only be configured through the CLI:

```text
config firewall {local-in-policy | local-in-policy6}
    edit <policy_number>
        set intf <interface>
        set srcaddr <source_address> [source_address] ...
        set dstaddr <destination_address> [destination_address] ...
        set action {accept | deny}
        set service <service_name> [service_name] ...
        set schedule <schedule_name>
        set comments <string>
    next
end
```

For example, to prevent the source subnet 10.10.10.0/24 from pinging port1, but allow
administrative access for PING on port1:

```text
config firewall address
    edit "10.10.10.0"
        set subnet 10.10.10.0 255.255.255.0
    next
end
config firewall local-in-policy
    edit 1
        set intf "port1"
        set srcaddr "10.10.10.0"
        set dstaddr "all"
        set service "PING"
        set schedule "always"
    next
end
```

## 2.4.7 Ensure default Admin ports are changed (Manual)

Level: L1

```text
config system global
    set admin-https-redirect disable
    set admin-port 8082 **(or any other uncommon port)**
    set admin-server-cert "self-sign"
    set admin-sport 4343 **(or any other uncommon port)**
end
```

OR
From Web GUI:

```text
1. System > Settings
2. Change the ports/settings under 'Administration Settings' section.
```

NOTE: https redirection must be turned off as well as changing port 80. This is due to
the nature of how browser port redirection works. The browser will be redirected from
port 80 to port 443 or whichever 'admin-sport' is configured, meaning that it will still
listen on port 80 even when the port has been reconfigured.

## 2.4.8 Virtual patching on the local-in management interface (Manual)

Level: L1

On CLI:

```text
config firewall local-in-policy
    edit <id>
        set virtual-patch enable
    next
end
```

## 2.5.1 Remove default admin user and create one with other name (Manual)

Level: L1

First create an other local admin account, for example mycompanyadmin.

```text
#if VDOM enabled
config global
#configure new admin
config system admin
     edit "mycompanyadmin"
         set password
         set accprofile "super_admin"
     next
end
```

Verify if the newly created login works by opening another CLI session, do not logout of
your current session.
Once validated, logout with the default local admin account and use the CLI session
with mycompanyadmin to delete the default local admin account.
Please make sure there are no references in the configuration to the account (groups,
etc.)

```text
#if VDOM enabled
config global
 config system admin
     delete "admin"
 end
```

To change the default password in the GUI:

```text
Global (if VDOM enabled) > System > Administrators
```

Create New admin account (mycompanyadmin) Verify if you can login with that account
via another browser session (eg. incognito mode).
Remove default admin

```text
System > Administrators menu
```

## 2.5.2 Ensure all the login accounts having specific trusted hosts enabled (Manual)

Level: L1

To remove a trusted host item from the list in CLI:

```text
FG1 # config system admin
FG1 (admin) # edit "test_admin"
FG1 (test_admin) # unset trusthost1
FG1 (test_admin) # end
FG1 #
```

To add a trusted host into the list in CLI:

```text
FG1 # config system admin
FG1 (admin) # edit "test_admin"
FG1 (test_admin) # set trusthost6 1.1.1.1 255.255.255.255
FG1 (test_admin) # end
FG1 #
```

Before adding an item, please make sure that it does not already exist. For example, if
trusthost3 is already in the list, using it again will override the existing host/network.
In the Web GUI:

```text
1. System > Administrators.
2. select the account and click on edit.
3. In the account setting page, make sure that "Restrict login to trusted hosts" is enabled and all the allowed hosts / subnets are in the list of trusted host.
```

Please take note that certain versions of FortiOS will only show the first 3 trusted hosts
in the list. If you want to see more, you have to click on the "+" sign as if you're adding a
new item into the list. Keep clicking until you see an empty field of trusted host. That's
when you know that you have reached the bottom of the list. To add another trusted
host, fill in the empty field of the new "Trusted Host". To remove a trusted host, simply
erase everything in the field of that corresponding host.

## 2.5.3 Ensure admin accounts with different privileges have their correct profiles assigned (Manual)

Level: L1

In this example, the goal is to provide the profile "tier_1" the ability to view and modify
address objects. This sub-privilege is under fwgrp privilege.
In CLI:

```text
FGT1 # config system accprofile
FGT1 (accprofile) # edit "tier_1"
FGT1 (tier_1) # set fwgrp custom
FGT1 (tier_1) # config fwgrp-permission
FGT1 (fwgrp-permission) # set address read-write
FGT1 (fwgrp-permission) # end
FGT1 (tier_1) # end
FGT1 #
```

For the GUI, go to:

```text
1. System > Admin Profiles, select "tier_1" and click "Edit".
2. On "Firewall", click on "Custom".
3. Click on "Read/Write" option for "Address".
```

In the next example, assign the profile "tier_1" to the account "support1".
In the CLI:

```text
FGT1 # config system admin
FGT1 (admin) # edit "support1"
FGT1 (support1) # set accprofile "tier_1"
FGT1 (support1) # end
FGT1 #
```

For the GUI, go to:

```text
1. System > Administrators.
2. Select "support1" and click "Edit".
3. Under "Administrator Profile", select "tier_1".
```

## 2.5.4 Ensure Admin idle timeout time is configured (Automated)

Level: L1

To change the idle timeout in the GUI:

```text
1) Login to FortiGate with Super Admin privileges
2) Go to 'System' > 'Settings'.
3) In the 'Administration Settings' section, set the 'Idle timeout' value to five minutes by typing 5.
4) Click Apply.
```

To change the idle timeout in the CLI:

```text
config system global
        set admintimeout 5
end
```

## 2.5.5 Ensure only encrypted access channels are enabled (Manual)

Level: L1

If HTTP or Telnet is in the allowaccess list, you will have to set that list again with the
same elements except for http or telnet.
On CLI:

```text
FG1 # config system interface
FG1 (interface) # edit port1
FG1 (port1) # set allowaccess ssh https ping snmp
FG1 (port1) # end
FG1 #
```

In the web GUI, click on:

```text
1. Network > Interfaces, select the interface and click "Edit".
2. In the interface setting page, uncheck HTTP and Telnet in the section "Administrative Access".
```

## 2.5.6 Apply Local-in Policies (Manual)

Level: L1

Local-in Policies can only be configured through the CLI:

```text
config firewall {local-in-policy | local-in-policy6}
    edit <policy_number>
        set intf <interface>
        set srcaddr <source_address> [source_address] ...
        set dstaddr <destination_address> [destination_address] ...
        set action {accept | deny}
        set service <service_name> [service_name] ...
        set schedule <schedule_name>
        set comments <string>
    next
end
```

For example, to prevent the source subnet 10.10.10.0/24 from pinging port1, but allow
administrative access for PING on port1:

```text
config firewall address
    edit "10.10.10.0"
        set subnet 10.10.10.0 255.255.255.0
    next
end
config firewall local-in-policy
    edit 1
        set intf "port1"
        set srcaddr "10.10.10.0"
        set dstaddr "all"
        set service "PING"
        set schedule "always"
    next
end
```

## 2.5.7 Ensure default Admin ports are changed (Manual)

Level: L1

```text
config system global
    set admin-https-redirect disable
    set admin-port 8082 **(or any other uncommon port)**
    set admin-server-cert "self-sign"
    set admin-sport 4343 **(or any other uncommon port)**
end
```

OR
From Web GUI:

```text
1. System > Settings
2. Change the ports/settings under 'Administration Settings' section.
```

NOTE: https redirection must be turned off as well as changing port 80. This is due to
the nature of how browser port redirection works. The browser will be redirected from
port 80 to port 443 or whichever 'admin-sport' is configured, meaning that it will still
listen on port 80 even when the port has been reconfigured.

## 2.5.8 Virtual patching on the local-in management interface (Manual)

Level: L1

On CLI:

```text
config firewall local-in-policy
    edit <id>
        set virtual-patch enable
    next
end
```

## 2.6.1 Ensure High Availability configuration is enabled (Automated)

Level: L2

In GUI:

```text
1. Navigate to "System" and then "HA"
2. Ensure "Mode" is set to proper setting "Active-Active" or "Active-Passive" 3. Review Configuration settings:
        - "Cluster Name" must match on devices
        - "Password" Must match on devices
        - "Heartbeat Interfaces" need to be defined on devices
4. Click "OK" to save changes and exit
```

In CLI:

```text
FGT1 # config system ha
FGT1 (ha) # set mode a-p       ###(Active-Passive)
FGT1 (ha) # set group-name "FGT-HA"           ###(Set cluster name)
FGT1 (ha) # set password ******* ###(Set password)
FGT1 (ha) # set hbdev port10 50 ###(Set Heartbeat Interface and priority)
FGT1 (ha) # end
```

To review configuration in CLI:

```text
FGT1 # config system ha
FGT1 (ha) # show
config system ha
    set group-name "FGT-HA"
    set mode a-p
    set password ENC enrwD467hJmO6j6YW/l6FEOa1YNVYdo8Z5mCcTDEKUFpOVXcNYnPBmQDGX//ViXk6TkwNH0il5aJr/fZY25lq+husndQHZVWp2LIlXmCv/n81U43nkZUWaIKvqkellGFbhv0/IHoOLzQPCsVcBbyrsgoprYMvh6w7F06+nRriBtMNQxpOV5V+e388EcwsOOMsXBZOw==
    set hbdev "port10" 50
    set override disable
end
```

## 2.6.2 Ensure "Monitor Interfaces" for High Availability devices is enabled (Automated)

Level: L1

To remediate from GUI:

```text
1. Go to System > HA.
2. Under "Monitor Interfaces" select all applicable interfaces.
3. Select "OK".
```

To validate from CLI:

```text
FGT1 # config system ha
FGT1 (ha) # set monitor "port6" "port7"
FGT1 (ha) # show  ###To Review changes to monitored interfaces before applying
config system ha
    set group-name "FGT-HA"
    set mode a-p
    set password ENC enrwD467hJmO6j6YW/l6FEOa1YNVYdo8Z5mCcTDEKUFpOVXcNYnPBmQDGX//ViXk6TkwNH0il5aJr/fZY25lq+husndQHZVWp2LIlXmCv/n81U43nkZUWaIKvqkellGFbhv0/IHoOLzQPCsVcBbyrsgoprYMvh6w7F06+nRriBtMNQxpiTE+12xAHz7lA3EoYZzf8A==
    set override disable
    set monitor "port6" "port7"
end
```

## 2.6.3 Ensure HA Reserved Management Interface is configured (Manual)

Level: L1

Remediate through the GUI:

```text
1. Go to System > HA edit the "Master" device.
2. Enable "Management Interface Reservation" once this is enabled select an an interface, and configure the appropriate gateway.
```

Remediate through the CLI:

```text
FGT1 #config system ha
FGT1 (ha) # set ha-mgmt-status enable
FGT1 (ha) # config ha-mgmt-interfaces
FGT1 (ha-mgmt-interfaces) # edit 1
new entry '1' added
FGT1 (1) # set interface port6
FGT1 (1) # set gateway 10.10.10.1
FGT1 (1) # end
FGT1 (ha) # show
config system ha
    set group-name "FGT-HA"
    set mode a-p
    set password ENC enrwD467hJmO6j6YW/l6FEOa1YNVYdo8Z5mCcTDEKUFpOVXcNYnPBmQDGX//ViXk6TkwNH0il5aJr/fZY25lq+husndQHZVWp2LIlXmCv/n81U43nkZUWaIKvqkellGFbhv0/IHoOLzQPCsVcBbyrsgoprYMvh6w7F06+nRriBtMNQxpiTE+12xAHz7lA3EoYZzf8A==
    set ha-mgmt-status enable
    config ha-mgmt-interfaces
        edit 1
            set interface "port6"
            set gateway 10.10.10.1
        next
    end
    set override disable
end
FGT1 (ha) # end
```

## 2.6.4 Ensure High Availability Group-ID is configured (Manual)

Level: L1 , L2

To modify High Availability (HA) Group-ID
From the CLI:
FGT1 # config system ha FGT1 (ha) # set group-id 10 FGT1 (ha) # end FGT1 #
The Group ID can be any integer value from 0-1023
From the GUI:
1. System \> HA
2. Select Primary device and either double click or single click and select "Edit"
3. Under Cluster Settings enter a value in the "Group ID"
4. Click OK to apply
The Group ID can be any integer value from 0-1023

## 3.1 Ensure that unused policies are reviewed regularly (Manual)

Level: L2

The remediation is to review and decide if you should delete unused policies.

## 3.2 Ensure that policies do not use "ALL" as Service (Automated)

Level: L1

This is an example showing how to modify policy with ID of 2 to change the service from
"ALL" to FTP and SNMP.
In CLI:

```text
FGT1 # config firewall policy
FGT1 (policy) # edit 2
FGT1 (2) # set service "FTP" "SNMP"
FGT1 (2) # end
FGT1 #
```

In the GUI,

```text
1. Go to Policy & Objects.
2. Click on Firewall Policy.
3. Select the policy, click "Edit".
4. In the Service section, click on it and select FTP and SNMP. Click OK.
```

## 3.3 Ensure firewall policy denying all traffic to/from Tor, malicious server, or scanner IP addresses using ISDB (Manual)

Level: L1

Review firewall policies and ensure there are:
1. A firewall policy created to block inbound connections with these settings:

```text
From: Any
To: Any
Source: "Tor-Exit.Node", "Tor-Relay.Node", "Censys-Scanner", "Shodan-Scanner", "Botnet-C&C.Server", "Phishing-Phishing.Server", "Proxy-Proxy.Server", "Spam-Spamming.Server", "VPN-Anonymous.VPN", and "Malicious-Malicious.Server"
Destination: all
Schedule: Always
Services: All
Action: Deny
Log Violation Traffic: Enabled
Enable this policy: Enabled
```

2. A firewall policy created to block outbound connections with these settings:

```text
From: Any
To: Any
Source: All
Destination: "Tor-Relay.Node", "Botnet-C&C.Server", "Phishing-Phishing.Server", "Proxy-Proxy.Server", "Spam-Spamming.Server", "VPN-Anonymous.VPN", and "Malicious-Malicious.Server"
Schedule: Always
Action: Deny
Log Violation Traffic: Enabled
Enable this policy: Enabled
```

## 3.4 Ensure logging is enabled on all firewall policies (Manual)

Level: L1

Review firewall policies and ensure that:
1. For allowed policies, "Log Allowed Traffic" is set on "All Sessions" option.
2. For denied policies, "Log Violation Traffic" is enabled.

## 4.1.1 Detect Botnet connections (Manual)

Level: L2

On GUI:

```text
1. Configure relevant IPS profiles with "Scan Outgoing Connections to Botnet Sites" set to "Block".
2. Apply relevant IPS profile on all firewall policies with traffic exiting the network to a "WAN" interface.
```

## 4.1.2 Apply IPS Security Profile to Policies (Manual)

Level: L1

Configure on all "Allowed" firewall policies to have an appropriate IPS security profile
applied to policies.

## 4.2.1 Ensure Antivirus Definition Push Updates are Configured (Manual)

Level: L2

On GUI:

```text
1. Access the FortiGate administrative web access page and go to System > FortiGuard.
2. Under "FortiGuard Updates" ensure that the "Scheduled updates" is set to "Automatic".
```

On CLI:

```text
config system autoupdate schedule
set status enable
set frequency automatic
end
```

## 4.2.2 Apply Antivirus Security Profile to Policies (Manual)

Level: L2

Review firewall policies and apply an appropriate antivirus security profile to policies.

## 4.2.3 Enable Outbreak Prevention Database (Manual)

Level: L2

Review Antivirus Security Profiles and validate that "Use FortiGuard outbreak
prevention database" is enabled.

## 4.2.4 Enable AI /heuristic based malware detection (Automated)

Level: L2

On CLI:

```text
FGT1 # config antivirus settings
FGT1 (settings) # set machine-learning-detection enable
```

## 4.2.5 Enable grayware detection on antivirus (Automated)

Level: L2

On CLI:

```text
FGT1 # config antivirus settings
FGT1 (settings) # set grayware enable
```

## 4.2.6 Ensure inline scanning with FortiGuard AI-Based Sandbox Service is enabled (Manual)

Level: L1

On GUI:
Enable the FortiGate Cloud feature visibility:

```text
1. Go to System > Feature Visibility.
2. In the Additional Features section, enable FortiGate Cloud Sandbox.
3. Click Apply.
```

Configure the Cloud Sandbox Fabric connector:

```text
1. Go to Security Fabric > Fabric Connectors and double-click the Cloud Sandbox card.
2. Set the Type to FortiGate Cloud.
3. Select a Region.
4. Enable Inline scan.
5. Click OK.
```

Configure the antivirus profile:

```text
1. Go to Security Profiles > AntiVirus and click Create New.
2. Set the Feature set to Proxy-based.
3. Enable the protocols to inspect.
4. Enable Send files to FortiSandbox for inspection.
5. Set the Scan strategy to Inline, and set the Action to Block.
6. Click OK.
```

On CLI: Disable FortiSandbox appliance and FortiSandbox Cloud:

```text
config system fortisandbox
    set status disable
end
```

Configure FortiGate Cloud Sandbox (example given is setting it as "Global" region):

```text
# execute forticloud-sandbox region
0  Global
1  Europe
2  Japan
3  US
Please select cloud sandbox region[0-3]:0
Cloud sandbox region is selected: Global
```

Enable inline scanning for FortiGate Cloud:

```text
config system fortiguard
    set sandbox-region "Global"
    set sandbox-inline-scan enable
end
Enforced on AV security profile:
```

config antivirus profile edit set feature-set proxy set fortisandbox-mode inline config http
set fortisandbox block end config ftp set fortisandbox block end config imap set
fortisandbox block ..... end

## 4.2.7 Enable CDR for proxy mode on XLSB, OpenOffice, and RTF files (Manual)

Level: L2

To configure antivirus CDR in the GUI:

```text
1. Go to Security Profiles > AntiVirus and click Create New.
2. Enable AntiVirus scan, and select Block.
3. Set Feature set to Proxy-based.
4. Under Inspected Protocols, enable one or more protocols that support proxy-based antivirus scanning.
5. Under APT Protection Options, enable Content Disarm and Reconstruction, and select Apply CDR to office files to disarm Microsoft Office and OpenOffice files, including RTF (Rich Text Format) and XLSB (Excel Binary Workbook) files.
```

## 4.3.1 Enable Botnet C&C Domain Blocking DNS Filter (Manual)

Level: L2

On GUI:

```text
1. Go to Security Profiles > DNS Filter.
2. On the relevant security profile name, double click. Enable "Redirect botnet C&C requests to Block Portal".
2. Ensure that firewall policies that have DNS traffic have a DNS Filter security profile applied with that option enabled.
```

## 4.3.2 Ensure DNS Filter logs all DNS queries and responses (Manual)

Level: L1

Review DNS Filter Security Profiles and validate that "Log all DNS queries and
responses" is enabled.

## 4.3.3 Apply DNS Filter Security Profile to Policies (Manual)

Level: L1

Configure on "Allowed" firewall policies that handle traffic outbound to Internet to have
an appropriate DNS Filter security profile applied to policies.

## 4.4.1 Create a Web Filtering Profile (Manual)

Level: L1

Apply Web Filter profile to the firewall policy or SD-WAN and ensure that the Security
Risk categories, including Malicious Websites, Phishing, and Spam URLs, are
configured to Block.

## 4.5.1 Block high risk categories on Application Control (Manual)

Level: L1

Review Application Control Security Profiles and validate that "P2P" and "Proxy"
category is blocked.

## 4.5.2 Block applications running on non-default ports (Manual)

Level: L2

GUI:

```text
1. Go to "Security Profiles" > "Application Control".
2. Select relevant App Control profile.
```

Enable "Block applications detected on non-default ports" option.
On CLI:

```text
FGT1 # config application list
FGT1 (list) # edit <profile name>
FGT1 (<profile name>) # set enforce-default-app-port enable
```

## 4.5.3 Ensure all Application Control related traffic is logged (Manual)

Level: L1

On GUI:

```text
1. Go to "Security Profiles" > "Application Control".
2. Select the relevant App Control profile.
3. Change any categories with "Allow" action to "Monitor".
```

## 4.5.4 Apply Application Control Security Profile to Policies (Manual)

Level: L1

Configure on all "Allowed" firewall policies to have an appropriate Application
Control security profile applied to policies.

## 5.1.1 Enable Compromised Host Quarantine (Manual)

Level: L1

GUI

```text
Security Fabric > Automation
```

Edit and change Disabled to Enabled
CLI

```text
config system automation-action
    edit "Quarantine on FortiSwitch + FortiAP"
        set description "Default automation action configuration for quarantining a MAC address on FortiSwitches and FortiAPs."
        set action-type quarantine
    next
    edit "Quarantine FortiClient EMS Endpoint"
        set description "Default automation action configuration for quarantining a FortiClient EMS endpoint device."
        set action-type quarantine-forticlient
    next
end
config system automation-trigger
    edit "Compromised Host - High"
        set description "Default automation trigger configuration for when a high severity compromised host is detected."
    next
end
config system automation-stitch
    edit "Compromised Host Quarantine"
        set description "Default automation stitch to quarantine a high severity compromised host on FortiAPs, FortiSwitches, and FortiClient EMS."
        set status enable
        set trigger "Compromised Host - High"
        config actions
            edit 1
                set action "Quarantine on FortiSwitch + FortiAP"
            next
            edit 2
                set action "Quarantine FortiClient EMS Endpoint"
            next
        end
    next
end
```

## 5.2.1.1 Ensure Security Fabric is Configured (Manual)

Level: L2

Remediation through the GUI:

```text
1. Go to "Security Fabric" -> Fabric Connectors and then select "Security Fabric Setup".
2. On the root FortiGate, set the status to enabled and the Security Fabric Role to "Serve as Fabric Root".
3. Configure FortiAnalyzer settings when prompted and define a Fabric name as well as interfaces that will "Allow other Security Fabric Devices to Join".
```

## 6.1.1 Apply a Trusted Signed Certificate for VPN Portal (Manual)

Level: L2

Import a signed certificate from a trusted CA through the GUI:

```text
1. Go to System > Certificates > Import.
2. Then assign the certificate to the SSL VPN portal by going to VPN > SSL-VPN Settings and selecting the proper certificate in the dropdown for "Server Certificate".
```

## 6.1.2 Enable Limited TLS Versions for SSL VPN (Manual)

Level: L2

CLI:

```text
config vpn ssl settings
set ssl-max-proto-ver tls1-3
set ssl-min-proto-ver tls1-2
set algorithm high
```

## 7.1.1 Enable Event Logging (Automated)

Level: L2

On GUI:

```text
1. Go to Log & Report > Log Settings.
2. Enable "All" Event Logging.
```

On CLI:

```text
config log eventfilter
set event enable
end
```

## 7.2.1 Encrypt Log Transmission to FortiAnalyzer / FortiManager (Manual)

Level: L1

Secure log transfer settings can only be configured on CLI:

```text
config log fortianalyzer setting
set reliable enable
set enc-algorithm high
end
```

## 7.3.1 Centralized Logging and Reporting (Manual)

Level: L2

Configure a remote server for logs to be sent to:

```text
1. Go to Log & Report > Log Settings.
2. Under "Syslog logging" configure a remote server to send logs to.
```
