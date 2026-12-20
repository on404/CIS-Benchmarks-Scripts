# Remediation steps - CIS FreeBSD 14 Benchmark v1.0.1

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1.1.1 Ensure ext2fs kernel module is not available (Manual)

Level: L1

Run the following script to disable the ext2fs module:
-IF- the module is available in the running kernel:
• Disable loading the kernel module
• Unload ext2fs from the kernel

```text
# kldunload -f ext2fs
# printf "ext2fs_load=\"NO\"\n" >> /boot/loader.conf
```

## 1.1.1.2 Ensure msdosfs kernel module is not available (Manual)

Level: L1

Run the following script to disable the msdosfs module:
-IF- the module is available in the running kernel:
• Disable loading the kernel module
• Unload msdosfs from the kernel

```text
# kldunload -f msdosfs
# printf "msdosfs_load=\"NO\"\n" >> /boot/loader.conf
```

## 1.1.1.3 Ensure zfs kernel module is not available (Manual)

Level: L1

Run the following script to disable the zfs module:
-IF- the module is available in the running kernel:
• Stop the zfs service
• Disable the zfs service
• Disable loading the kernel module
• Unload zfs from the kernel

```text
# service zfs stop
# sysrc zfs_enable="NO"
# kldunload -f zfs
# printf "zfs_load=\"NO\"\n" >> /boot/loader.conf
```

## 1.1.2.1.1 Ensure /tmp is a separate partition (Manual)

Level: L1

-If- tmpfs is being used First ensure that system will create a tmpfs file system at
startup.

```text
# sysrc tmpmfs="YES"
# sysrc tmpsize="2g"
```

For specific configuration requirements of the /tmp mount for your environment, modify
/etc/fstab rather than utilizing sysrc.
Example of using tmpfs with specific mount options:

```text
tmpfs /tmp tmpfs     rw,nosuid,noatime,size=2g  0 0
```

Note: the size=2g is an example of setting a specific size for tmpfs.
Example of using a volume or disk with specific mount options. The source location of
the volume or disk will vary depending on your environment:

```text
<device> /tmp    <fstype>    rw,nosuid,noatime   0 0
```

## 1.1.2.1.2 Ensure nosuid option set on /tmp partition (Manual)

Level: L1

- IF - a separate partition exists for /tmp without the type tmpfs.
Edit the /etc/fstab file and add nosuid to the fourth field (mounting options) for the
/tmp partition.
Example:

```text
<device> /tmp    <fstype>     rw,nosuid,noexec  0 0
```

Run the following command to remount /tmp with the configured options:

```text
# mount -u -o nosuid /tmp
```

## 1.1.2.1.3 Ensure noexec option set on /tmp partition (Manual)

Level: L1

- IF - a separate partition exists for /tmp without the type tmpfs.
Edit the /etc/fstab file and add noexec to the fourth field (mounting options) for the
/tmp partition.
Example:

```text
<device> /tmp    <fstype>     rw,nosuid,noexec  0 0
```

Run the following command to remount /tmp with the configured options:

```text
# mount -u -o noexec /tmp
```

## 1.1.2.2.1 Ensure separate partition exists for /home (Manual)

Level: L2

For new installations, during installation create a custom partition setup and specify a
separate partition for /home.
For systems that were previously installed, create a new partition and configure
/etc/fstab as appropriate.

## 1.1.2.2.2 Ensure nosuid option set on /home partition (Manual)

Level: L1

- IF - a separate partition exists for /home.
Edit the /etc/fstab file and add nosuid to the fourth field (mounting options) for the
/home partition.
Example:

```text
<device> /home    <fstype>     rw,nosuid,noexec  0 0
```

Run the following command to remount /home with the configured options:

```text
# mount -u -o nosuid /home
```

## 1.1.2.3.1 Ensure separate partition exists for /var (Manual)

Level: L2

For new installations, during installation create a custom partition setup and specify a
separate partition for /var.
For systems that were previously installed, create a new partition and configure
/etc/fstab as appropriate.

## 1.1.2.3.2 Ensure nosuid option set on /var partition (Manual)

Level: L1

- IF - a separate partition exists for /var.
Edit the /etc/fstab file and add nosuid to the fourth field (mounting options) for the
/var partition.
Example:

```text
<device> /var    <fstype>     rw,nosuid,noexec  0 0
```

Run the following command to remount /var with the configured options:

```text
# mount -u -o nosuid /var
```

## 1.1.2.4.1 Ensure separate partition exists for /var/tmp (Manual)

Level: L2

For new installations, during installation create a custom partition setup and specify a
separate partition for /var/tmp.
For systems that were previously installed, create a new partition and configure
/etc/fstab as appropriate.

## 1.1.2.4.2 Ensure nosuid option set on /var/tmp partition (Manual)

Level: L1

- IF - a separate partition exists for /var/tmp.
Edit the /etc/fstab file and add nosuid to the fourth field (mounting options) for the
/var/tmp partition.
Example:

```text
<device> /var/tmp    <fstype>     rw,nosuid,noexec  0 0
```

Run the following command to remount /var/tmp with the configured options:

```text
# mount -u -o nosuid /var/tmp
```

## 1.1.2.4.3 Ensure noexec option set on /var/tmp partition (Manual)

Level: L1

- IF - a separate partition exists for /var/tmp.
Edit the /etc/fstab file and add noexec to the fourth field (mounting options) for the
/var/tmp partition.
Example:

```text
<device> /var/tmp    <fstype>     rw,nosuid,noexec  0 0
```

Run the following command to remount /var/tmp with the configured options:

```text
# mount -u -o noexec /var/tmp
```

## 1.1.2.5.1 Ensure separate partition exists for /var/log (Manual)

Level: L2

For new installations, during installation create a custom partition setup and specify a
separate partition for /var/log .
For systems that were previously installed, create a new partition and configure
/etc/fstab as appropriate.

## 1.1.2.5.2 Ensure nosuid option set on /var/log partition (Manual)

Level: L1

- IF - a separate partition exists for /var/log.
Edit the /etc/fstab file and add nosuid to the fourth field (mounting options) for the
/var/log partition.
Example:

```text
<device> /var/log    <fstype>     rw,nosuid,noexec  0 0
```

Run the following command to remount /var/log with the configured options:

```text
# mount -u -o nosuid /var/log
```

## 1.1.2.5.3 Ensure noexec option set on /var/log partition (Manual)

Level: L1

- IF - a separate partition exists for /var/log.
Edit the /etc/fstab file and add noexec to the fourth field (mounting options) for the
/var/log partition.
Example:

```text
<device> /var/log    <fstype>     rw,nosuid,noexec  0 0
```

Run the following command to remount /var/log with the configured options:

```text
# mount -u -o noexec /var/log
```

## 1.1.2.6.1 Ensure separate partition exists for /var/audit (Manual)

Level: L2

For new installations, during installation create a custom partition setup and specify a
separate partition for /var/audit.
For systems that were previously installed, create a new partition and configure
/etc/fstab as appropriate.

## 1.1.2.6.2 Ensure nosuid option set on /var/audit partition (Manual)

Level: L1

- IF - a separate partition exists for /var/audit.
Edit the /etc/fstab file and add nosuid to the fourth field (mounting options) for the
/var/audit partition.
Example:

```text
<device> /var/audit    <fstype>     rw,nosuid,noexec  0 0
```

Run the following command to remount /var/audit with the configured options:

```text
# mount -u -o nosuid /var/audit
```

## 1.1.2.6.3 Ensure noexec option set on /var/audit partition (Manual)

Level: L1

- IF - a separate partition exists for /var/audit.
Edit the /etc/fstab file and add noexec to the fourth field (mounting options) for the
/var/audit partition.
Example:

```text
<device> /var/audit    <fstype>     rw,nosuid,noexec  0 0
```

Run the following command to remount /var/audit with the configured options:

```text
# mount -u -o noexec /var/audit
```

## 1.2.1 Ensure update server certificate key fingerprints are configured (Manual)

Level: L1

If the previous outputs of the commands are not identical, there is a high possibility that
something is wrong with the system. The verification of certificates might fail for various
reasons, but the most common issue is improper date and time. Or in case the version
of FreeBSD is too old and the specific running version has not been updated for a long
time. Check the date and time before proceeding further.

## 1.2.2 Ensure package manager repositories are configured (Manual)

Level: L1

Configure your package manager repositories according to site policy.

## 1.2.3 Ensure updates, patches, and additional security software are installed (Manual)

Level: L1

Use your package manager to update all packages on the system according to site
policy.
The following command will install all available updates for the base system:

```text
# freebsd-update fetch install
```

Once the update process is complete, verify if reboot is required to load changes or not.
The system will prompt for reboot.
The following command will install all available updates for the third party softwares:

```text
# pkg update
# pkg upgrade
```

## 1.3.1 Ensure bootloader password is set (Automated)

Level: L1

Add password to the /boot/loader.conf file by having an entry like the following:

```text
password=Jmklvqqq8MCqg91L
```

## 1.3.2 Ensure permissions on bootloader config are configured (Manual)

Level: L1

Run the following to update the mode, ownership, and group ownership of the
/boot/loader.conf configuration file:

```text
# [ -f /boot/loader.conf ] && chown root:wheel /boot/loader.conf
# [ -f /boot/loader.conf ] && chmod u-x,go-rwx /boot/loader.conf
# [ -e /boot/loader.conf.local ] && chown root:wheel /boot/loader.conf.local
# [ -e /boot/loader.conf.local ] && chmod u-x,go-rwx /boot/loader.conf.local
```

## 1.4.1 Ensure address space layout randomization (ASLR) is enabled (Manual)

Level: L1

Set the following parameter in /etc/sysctl.conf:
• kern.elf64.aslr.enable=1
Example:

```text
# printf "
kern.elf64.aslr.enable=1
" >> /etc/sysctl.conf
```

Run the following command to set the active kernel parameter:

```text
# sysctl kern.elf64.aslr.enable=1
```

Note: If these settings appear in a canonically later file, or later in the same file, these
settings will be overwritten

## 1.4.2 Ensure core dump backtraces are disabled (Manual)

Level: L1

Disable the service using service

```text
# service savecore onestop
# service savecore disable
```

## 1.4.3 Ensure core dump storage is disabled (Manual)

Level: L1

Disable the dumpdev by setting it to NO.

```text
sysrc dumpdev=NO
```

## 1.6.1 Ensure message of the day is configured properly (Manual)

Level: L1

Edit the /etc/motd file with the appropriate contents according to your site policy,
remove any references to the OS platform.
-OR-
-IF- the motd is not used, this file can be removed.
Run the following command to disable the motd service:

```text
# rm -f /etc/motd
# service motd stop
# service motd disable
# cat /etc/mot
```

Add the default template without any version-specific information:

```text
# cp /etc/motd.template /etc/motd
```

-OR-
Edit the file /etc/motd with content that is appropriate to your site policy.

## 1.6.2 Ensure local login warning banner is configured properly (Manual)

Level: L1

Edit the /etc/issue file with the appropriate contents according to your site policy,
remove any references to the OS platform
Example:

```text
# echo "Authorized users only. All activity may be monitored and reported." > /etc/issue
```

## 1.6.3 Ensure remote login warning banner is configured properly (Manual)

Level: L1

Edit the /etc/issue.net file with the appropriate contents according to your site policy,
remove any references to the OS platform.
Example:

```text
# echo "Authorized users only. All activity may be monitored and reported." > /etc/issue.net
```

## 1.6.4 Ensure access to /etc/motd is configured (Manual)

Level: L1

Run the following commands to set mode, owner, and group on /etc/motd:

```text
# chown root:wheel $(readlink -f /etc/motd)
# chmod u-x,go-wx $(readlink -f /etc/motd)
```

-OR-
Run the following command to remove the /etc/motd file:

```text
# rm /etc/motd
```

## 1.6.5 Ensure access to /etc/issue is configured (Manual)

Level: L1

Run the following commands to set mode, owner, and group on /etc/issue:

```text
# chown root:root $(readlink -e /etc/issue)
# chmod u-x,go-wx $(readlink -e /etc/issue)
```

## 2.1.1 Ensure time synchronization is in use (Manual)

Level: L1

Run the following command to enable and start ntpd service:

```text
# service ntpd enable
# sysrc ntpd_sync_on_start="YES"
# service ntpd start
```

## 2.2.1 Ensure autofs services are not in use (Manual)

Level: L1

Run the following commands to stop automount and disable automount service:

```text
# service automount onestop
# service automount onedisable
```

## 2.2.2 Ensure ftp server services are not in use (Manual)

Level: L1

Run the following commands to stop vsftpd / vsftpd6 and remove vsftpd packages:

```text
# service onestop vsftpd
# service onestop vsftpd6
# pkg remove -g 'vsftpd*'
```

-OR-
-IF- the packages is required as a dependency:
Run the following commands to stop and disable the vsftpd or vsftpd6 service:

```text
# service vsftpd onestop
# service vsftpd6 onestop
# service vsftpd onedisable
# service vsftpd6 onedisable
```

Note: Other ftp server packages may exist. If not required and authorized by local site
policy, they should also be removed. If the package is required for a dependency, the
service should be stopped and disabled.

## 2.2.3 Ensure message access server services are not in use (Manual)

Level: L1

Run the following commands to stop dovecot and cyrus_imapd, and remove dovecot
and cyrus-imapd packages:

```text
# service dovecot onestop
# service cyrus_imapd onestop
# pkg remove -g 'dovecot*' 'cyrus-imap*'
```

-OR-
-IF- a package is installed and is required for dependencies:
Run the following commands to stop and disable dovecot and cyrus_imapd:

```text
# service dovecot onestop
# service cyrus_imapd onestop
# service dovecot onedisable
# service cyrus_imapd onedisable
```

## 2.2.4 Ensure network file system services are not in use (Manual)

Level: L1

Run the following command to stop and disable the nfsd service:

```text
# service nfsd onestop
# service nfsd onedisable
```

## 2.2.5 Ensure nis server services are not in use (Manual)

Level: L1

Run the following commands to stop ypserv and disable ypserv:

```text
# service ypserv onestop
# service ypserv onedisable
```

## 2.2.6 Ensure rpcbind services are not in use (Manual)

Level: L1

Run the following commands to stop and disable rpcbind:

```text
# service rpcbind onestop
# service rpcbind onedisable
```

## 2.2.7 Ensure snmp services are not in use (Manual)

Level: L1

Run the following commands to stop snmpd and remove net-snmp package:

```text
# service snmpd onestop
# pkg remove net-snmp
```

-OR- If the package is required for dependencies:
Run the following commands to stop and disable the snmpd:

```text
# service snmpd onestop
# service snmpd onedisable
```

## 2.2.8 Ensure telnet server services are not in use (Manual)

Level: L1

Run the following commands to stop and disable telnet:

```text
# sed -i '' -e 's|^telnet|#telnet|g' /etc/inetd.conf
# service inetd restart
```

-AND-
-IF- a package is installed and is required for dependencies:
Run the following commands to remove the freebsd-telnetd package:

```text
# pkg remove freebsd-telnetd
```

## 2.2.9 Ensure tftp server services are not in use (Manual)

Level: L1

Run the following commands to stop and disable tftp:

```text
# sed -i '' -e 's|^tftp|#tftp|g' /etc/inetd.conf
# service inetd restart
```

## 2.2.10 Ensure web proxy server services are not in use (Manual)

Level: L1

Run the following commands to stop squid and remove the squid package:

```text
# service squid onestop
# pkg remove squid
```

-OR- If the squid package is required as a dependency:
Run the following commands to stop and disable the squid:

```text
# service squid onestop
# service squid onedisable
```

## 2.2.11 Ensure mail transfer agents are configured for local-only mode (Automated)

Level: L1

Edit /usr/local/etc/postfix/main.cf and add the following line to the RECEIVING
MAIL section. If the line already exists, change it to look like the line below:

```text
inet_interfaces = localhost
```

Run the following command to restart postfix:

```text
# service restart postfix
```

Note:
• This remediation is designed around the postfix mail server.
• Depending on your environment you may have an alternative MTA installed such
as sendmail. If this is the case consult the documentation for your installed MTA
to configure the recommended state.

## 2.2.12 Ensure only approved services are listening on a network interface (Manual)

Level: L1

Run the following commands to stop the service and remove the package containing
the service:

```text
# service <service_name> stop
# pkg remove <service_name>
```

-OR- If required packages have a dependency:
Run the following commands to stop and mask the service and socket:

```text
# service <service_name> stop
# service <service_name> disable
```

Note: replace \<service_name\> with the appropriate service name.

## 3.1.1 Ensure IPv6 status is identified (Manual)

Level: L1

Enable or disable IPv6 in accordance with system requirements and local site policy

## 3.2.1 Ensure sctp kernel module is not available (Manual)

Level: L2

Run the following script to disable the sctp module:

```text
# printf 'module_blacklist="sctp"\n' >> /boot/loader.conf
```

A system reboot is preferred to make sure that sctp kernel was not loaded and active.

## 3.3.1 Ensure ip forwarding is disabled (Manual)

Level: L1

FreeBSD ships with default disabled. Stop and disable the gateway and ipv6_gateway
services.
Example:

```text
# service gateway stop
# service gateway disable
```

-IF- IPv6 is enabled on the system:
Example:

```text
# service ipv6_gateway stop
# service ipv6_gateway disable
```

Note: If these settings appear in a canonically later file, or later in the same file, these
settings will be overwritten

## 3.3.2 Ensure packet redirect sending is disabled (Manual)

Level: L1

Set the following parameters in /etc/sysctl.conf:
• net.inet.ip.redirect=0
• net.inet6.ip6.redirect=0
Example:

```text
# printf "
net.inet.ip.redirect=0
net.inet6.ip6.redirect=0
" >> /etc/sysctl.conf
```

Run the following command to set the active kernel parameters:

```text
# {
   sysctl net.inet.ip.redirect=0
   sysctl net.inet6.ip6.redirect=0
}
```

Note: If these settings appear in a canonically later file, or later in the same file, these
settings will be overwritten

## 3.3.3 Ensure broadcast & multicast icmp requests are ignored (Manual)

Level: L1

Set the following parameter in /etc/sysctl.conf:
• net.inet.icmp.bmcastecho=0
• net.inet.icmp.tstamprepl=0
Example:

```text
# printf "
net.inet.icmp.bmcastecho=0
net.inet.icmp.tstamprepl=0
" >> /etc/sysctl.conf
```

Run the following command to set the active kernel parameters:

```text
# sysctl net.inet.icmp.bmcastecho=0
# sysctl net.inet.icmp.tstamprepl=0
```

Note: If these settings appear in a canonically later file, or later in the same file, these
settings will be overwritten

## 3.3.4 Ensure icmp redirects are not accepted (Manual)

Level: L1

Set the following parameters in /etc/sysctl.conf:
• net.inet.icmp.drop_redirect=1
Example:

```text
# printf "
net.inet.icmp.drop_redirect: 1
" >> /etc/sysctl.conf
```

Run the following command to set the active kernel parameters:

```text
# sysctl net.inet.icmp.drop_redirect=1
```

-IF- IPv6 is enabled on the system:
Set the following parameters in /etc/sysctl.conf:
• net.inet6.ip6.redirect=0
Example:

```text
# printf "
net.inet6.icmp6.rediraccept: 0
" >> /etc/sysctl.conf
```

Run the following command to set the active kernel parameters:

```text
# sysctl net.inet6.icmp6.rediraccept=0
```

Note: If these settings appear in a canonically later file, or later in the same file, these
settings will be overwritten

## 3.3.5 Ensure source routed packets are not accepted (Manual)

Level: L1

Set the following parameters in /etc/sysctl.conf:
• net.inet.ip.accept_sourceroute=0
Example:

```text
# printf "net.inet.ip.accept_sourceroute=0\n" >> /etc/sysctlconf
```

Run the following command to set the active kernel parameters:

```text
# sysctl net.inet.ip.accept_sourceroute=0
```

Note: If these settings appear in a canonically later file, or later in the same file, these
settings will be overwritten

## 3.3.6 Ensure tcp syn cookies is enabled (Manual)

Level: L1

Set the following parameter in /etc/sysctl.conf:
• net.inet.tcp.syncookies=1
Example:

```text
# printf "net.inet.tcp.syncookies=1\n" >> /etc/sysctl.conf
```

Run the following command to set the active kernel parameters:

```text
# sysctl net.inet.tcp_syncookies=1
```

Note: If these settings appear in a canonically later file, or later in the same file, these
settings will be overwritten

## 3.3.7 Ensure ipv6 router advertisements are not accepted (Manual)

Level: L1

-IF- IPv6 is enabled on the system:
Set the following parameters in /etc/sysctl.conf:

```text
net.inet6.ip6.accept_rtadv=0
```

Example:

```text
# printf "net.inet6.ip6.accept_rtadv=0\n" >> /etc/sysctl.conf
```

Run the following command to set the active kernel parameters:

```text
# sysctl net.inet6.ip6.accept_rtadv=0
```

Note: If these settings appear in a canonically later file, or later in the same file, these
settings will be overwritten

## 3.4.1.1 Ensure ipfw is enabled and configured (Manual)

Level: L1

Run the following command to install and enable ipfw. The firewall profile workstation
comes with sane and secure configurations for a single host.

```text
# sysrc firewall_enable="YES"
# sysrc firewall_type="workstation"
# firewall_myservices+="22/tcp"
# firewall_allowservices="any"
```

This configuration will allow incoming connections on tcp port 22 or ssh from any IPv4
or IPv6 addresses.
If this is the first time configuration, and the system is on a remote location, it is best to
reboot the system to load the kernel modules properly:

```text
# reboot
```

Or in case new rules are added run the following commands to restart the ipfw service:

```text
# service ipfw restart
```

For an example if we want to allow incoming traffic for tcp port 443 or https run the
following commands:

```text
# firewall_myservices+="443/tcp"
firewall_myservices: 22/tcp -> 22/tcp 443/tcp
# service ipfw restart
Flushed all rules.
00100 allow ip from any to any via lo0
00200 deny ip from any to 127.0.0.0/8
00300 deny ip from 127.0.0.0/8 to any
00400 deny ip from any to ::1
00500 deny ip from ::1 to any
00600 allow ipv6-icmp from :: to ff02::/16
00700 allow ipv6-icmp from fe80::/10 to fe80::/10
00800 allow ipv6-icmp from fe80::/10 to ff02::/16
00900 allow ipv6-icmp from any to any icmp6types 1
01000 allow ipv6-icmp from any to any icmp6types 2,135,136
00000 check-state :default
01200 allow tcp from me to any established
00000 allow tcp from me to any setup keep-state :default
00000 allow udp from me to any keep-state :default
00000 allow icmp from me to any keep-state :default
00000 allow ipv6-icmp from me to any keep-state :default
01700 allow udp from 0.0.0.0 68 to 255.255.255.255 67 out
01800 allow udp from any 67 to me 68 in
01900 allow udp from any 67 to 255.255.255.255 68 in
02000 allow udp from fe80::/10 to me 546 in
02100 allow icmp from any to any icmptypes 8
02200 allow ipv6-icmp from any to any icmp6types 128,129
02300 allow icmp from any to any icmptypes 3,4,11
02400 allow ipv6-icmp from any to any icmp6types 3
02600 allow tcp from any to me 22
02700 allow tcp from any to me 443
65000 count ip from any to any
65100 deny { tcp or udp } from any to any 135-139,445 in
65200 deny { tcp or udp } from any to any 1026,1027 in
65300 deny { tcp or udp } from any to any 1433,1434 in
65400 deny ip from any to 255.255.255.255
65500 deny ip from any to 224.0.0.0/24 in
65500 deny udp from any to any 520 in
65500 deny tcp from any 80,443 to any 1024-65535 in
65500 deny ip from any to any
Firewall rules loaded.
```

## 3.4.1.2 Ensure a single firewall utility is in use (Manual)

Level: L1

Run the following script to ensure that a single firewall utility is in use on the system. If
more than one firewall utility was found to be running then all other services except the
desired one should be stopped and disabled.
For ipfilter run:

```text
# service ipfilter stop
# service ipfilter disable
```

For ipfw run:

```text
# service firewall stop
# service firewall disable
```

For pf run:

```text
# service pf stop
# service pf disable
```

## 4.1.1.1 Ensure permissions on /etc/crontab are configured (Automated)

Level: L1

Run the following commands to set ownership and permissions on /etc/crontab:

```text
# chown root:wheel /etc/crontab
# chmod og-rwx /etc/crontab
```

## 4.1.1.2 Ensure permissions on /etc/cron.d are configured (Automated)

Level: L1

Run the following commands to set ownership and permissions on the /etc/cron.d
directory:

```text
# chown root:wheel /etc/cron.d/
# chmod og-rwx /etc/cron.d/
```

## 4.1.1.3 Ensure crontab is restricted to authorized users (Manual)

Level: L1

-IF- cron is installed on the system:
Run the following commands to:
• Create /var/cron/allow if it doesn't exist
• Change owner or user root
• Change group owner to group wheel
• Change mode to 640 or more restrictive

```text
# [ ! -e "/var/cron/allow" ] && touch /var/cron/allow
# chown root:wheel /var/cron/allow
# chmod u-x,g-wx,o-rwx /var/cron/allow
```

Run the following commands to:
-IF- /var/cron/deny exists:
• Change owner or user root
• Change group owner to group wheel
• Change mode to 640 or more restrictive

```text
# [ -e "/var/cron/deny" ] && chown root:wheel /var/cron/deny
# [ -e "/var/cron/deny" ] && chmod u-x,g-wx,o-rwx /var/cron/deny
```

## 4.1.2.1 Ensure at is restricted to authorized users (Manual)

Level: L1

Run the following script to:
• /var/at/at.allow:
o Create the file if it doesn't exist
o Change owner or user root or daemon
o Change group to wheel
o Change mode to 640 or more restrictive
• -IF- /var/at/at.deny exists:
o Change owner or user root
o Change group to wheel
o Change mode to 640 or more restrictive

```text
#!/bin/sh
{
   [ ! -e "/var/at/at.allow" ] && touch /var/at/at.allow
   chown root:wheel /var/at/at.allow
   chmod u-x,g-wx,o-rwx /var/at/at.allow
   [ -e "/var/at/at.deny" ] && chown root:wheel /var/at/at.deny
   [ -e "/var/at/at.deny" ] && chmod u-x,g-wx,o-rwx /var/at/at.deny
}
```

## 4.2.1 Ensure permissions on /etc/ssh/sshd_config are configured (Manual)

Level: L1

Run the following script to set ownership and permissions on /etc/ssh/sshd_config:

```text
# chmod u-x,og-rwx /etc/ssh/sshd_config
# chown root:wheel /etc/ssh/sshd_config
```

## 4.2.2 Ensure permissions on SSH private host key files are configured (Manual)

Level: L1

Run the following script to set mode, ownership, and group on the private SSH host key
files:

```text
# find /etc/ssh  -type f -name "ssh_host_*_key" -exec sh -c "chown -vv root:wheel {}; chmod -vv 600 {}" \;
```

## 4.2.3 Ensure permissions on SSH public host key files are configured (Manual)

Level: L1

Run the following script to set mode, ownership, and group on the public SSH host key
files:

```text
# find /etc/ssh  -type f -name "ssh_host_*_key.pub" -exec sh -c "chown -vv root:wheel {}; chmod -vv 644 {}" \;
```

## 4.2.4 Ensure sshd access is configured (Manual)

Level: L1

Edit the /etc/ssh/sshd_config file to set one or more of the parameter above any
Include entries as follows:

```text
AllowUsers <userlist>
-OR-
AllowGroups <grouplist>
-OR-
DenyUsers <userlist>
-OR-
DenyGroups <grouplist>
```

## 4.2.5 Ensure sshd Banner is configured (Manual)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter above any Include entries
as follows:

```text
Banner /etc/issue.net
```

## 4.2.6 Ensure sshd Ciphers are configured (Manual)

Level: L1

Edit the /etc/ssh/sshd_config file and add/modify the Ciphers line to contain a comma
separated list of the site unapproved (weak) Ciphers preceded with a - above any
Include entries:
Example:

```text
Ciphers -3des-cbc,aes128-cbc,aes192-cbc,aes256-cbc,rijndael-cbc@lysator.liu.se
```

## 4.2.7 Ensure sshd ClientAliveInterval and ClientAliveCountMax are configured (Manual)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameters above any Include entries
according to site policy.
Example:

```text
ClientAliveInterval 15
ClientAliveCountMax 3
```

## 4.2.8 Ensure sshd DisableForwarding is enabled (Manual)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter above any Include entries
as follows:

```text
DisableForwarding yes
```

## 4.2.9 Ensure sshd HostbasedAuthentication is disabled (Manual)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter above any Include entries
as follows:

```text
HostbasedAuthentication no
```

## 4.2.10 Ensure sshd IgnoreRhosts is enabled (Manual)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter above any Include entries as
follows:

```text
IgnoreRhosts yes
```

## 4.2.11 Ensure sshd KexAlgorithms is configured (Manual)

Level: L1

Edit the /etc/ssh/sshd_config file and add/modify the KexAlgorithms line to contain
a comma-separated list of the site unapproved (weak) KexAlgorithms preceded with a -
above any Include entries:
Example:

```text
KexAlgorithms -diffie-hellman-group1-sha1,diffie-hellman-group14-sha1,diffie-hellman-group-exchange-sha1
```

## 4.2.12 Ensure sshd LoginGraceTime is configured (Manual)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter above any Include entries
as follows:

```text
LoginGraceTime 60
```

## 4.2.13 Ensure sshd LogLevel is configured (Manual)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter above any Include entries
as follows:

```text
LogLevel VERBOSE
-OR-
LogLevel INFO
```

## 4.2.14 Ensure sshd MACs are configured (Manual)

Level: L1

Edit the /etc/ssh/sshd_config file and add/modify the MACs line to contain a comma
separated list of the site unapproved (weak) MACs preceded with a - above any
Include entries:
Example:

```text
MACs -hmac-md5,hmac-md5-96,hmac-ripemd160,hmac-sha1-96,umac-64@openssh.com,hmac-md5-etm@openssh.com,hmac-md5-96-etm@openssh.com,hmac-ripemd160-etm@openssh.com,hmac-sha1-96-etm@openssh.com,umac-64-etm@openssh.com
```

## 4.2.15 Ensure sshd MaxAuthTries is configured (Manual)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter above any Include entries
as follows:

```text
MaxAuthTries 4
```

## 4.2.16 Ensure sshd MaxSessions is configured (Manual)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter above any Include entries
as follows:

```text
MaxSessions 10
```

## 4.2.17 Ensure sshd MaxStartups is configured (Manual)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter above any Include entries
as follows:

```text
MaxStartups 10:30:60
```

## 4.2.18 Ensure sshd PermitEmptyPasswords is disabled (Manual)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter above any Include entries
as follows:

```text
PermitEmptyPasswords no
```

## 4.2.19 Ensure sshd PermitRootLogin is disabled (Manual)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter above any Include entries
as follows:

```text
PermitRootLogin no
```

## 4.2.20 Ensure sshd PermitUserEnvironment is disabled (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter above any Include entries as
follows:

```text
sed -i '' 's|^#PermitUserEnvironment.*|PermitUserEnvironment no' /etc/ssh/sshd_config
```

## 4.2.21 Ensure sshd UsePAM is enabled (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
sed -i '' -e 's|^#UsePAM.*yes|UsePAM yes|g' /etc/ssh/sshd_config
```

## 4.3.1 Ensure sudo is installed (Manual)

Level: L1

Run the following command to install sudo

```text
# pkg install -y sudo
```

## 4.3.2 Ensure sudo commands use pty (Automated)

Level: L1

Edit the file /usr/local/etc/sudoers with visudo or a file in
/usr/local/etc/sudoers.d/ with visudo -f \<PATH_TO_FILE\> and add the
following line:

```text
Defaults use_pty
```

Note:
• sudo will read each file in /usr/local/etc/sudoers.d, skipping file names that
end in ~ or contain a . character to avoid causing problems with package
manager or editor temporary/backup files.
• Files are parsed in sorted lexical order. That is,
/usr/local/etc/sudoers.d/01_first will be parsed before
/usr/local/etc/sudoers.d/10_second.
• Be aware that because the sorting is lexical, not numeric,
/usr/local/etc/sudoers.d/1_whoops would be loaded after
/usr/local/etc/sudoers.d/10_second.
• Using a consistent number of leading zeroes in the file names can be used to
avoid such problems.

## 4.3.3 Ensure sudo log file exists (Manual)

Level: L1

Edit the file /usr/local/etc/sudoers or a file in /usr/local/etc/sudoers.d/ with
visudo or visudo -f \<PATH TO FILE\> and add the following line:

```text
Defaults  logfile="<PATH TO CUSTOM LOG FILE>"
```

Example

```text
Defaults logfile="/var/log/sudo.log"
```

Note:
• sudo will read each file in /usr/local/etc/sudoers.d, skipping file names that
end in ~ or contain a . character to avoid causing problems with the package
manager or editor temporary/backup files.
• Files are parsed in sorted lexical order. That is,
/usr/local/etc/sudoers.d/01_first will be parsed before
/usr/local/etc/sudoers.d/10_second.
• Be aware that because the sorting is lexical, not numeric,
/usr/local/etc/sudoers.d/1_whoops would be loaded after
/usr/local/etc/sudoers.d/10_second.
• A consistent number of leading zeroes in the file names can be used to avoid
such problems.

## 4.3.4 Ensure users must provide password for escalation (Manual)

Level: L2

Based on the outcome of the audit procedure, use visudo -f \<PATH TO FILE\> to edit
the relevant sudoers file.
Remove any line with occurrences of NOPASSWD tags in the file.

## 4.3.5 Ensure re-authentication for privilege escalation is not disabled globally (Manual)

Level: L1

Configure the operating system to require users to reauthenticate for privilege
escalation.
Based on the outcome of the audit procedure, use visudo -f \<PATH TO FILE\> to edit
the relevant sudoers file.
Remove any occurrences of !authenticate tags in the file(s).

## 4.3.6 Ensure sudo authentication timeout is configured correctly (Manual)

Level: L1

If the currently configured timeout is larger than 15 minutes, edit the file listed in the
audit section with visudo -f \<PATH TO FILE\> and modify the entry
timestamp_timeout= to 15 minutes or less as per your site policy. The value is in
minutes. This particular entry may appear on its own, or on the same line as
env_reset. See the following two examples:

```text
Defaults    env_reset, timestamp_timeout=15
Defaults    timestamp_timeout=15
Defaults    env_reset
```

## 4.3.7 Ensure access to the su command is restricted (Manual)

Level: L1

Create an empty group that will be specified for use of the su command. The group
should be named according to site policy.
Example:

```text
# pw groupadd sugroup
```

Add the following line to the /etc/pam.d/su file, specifying the empty group:

```text
auth requisite pam_group.so no_warn group=sugroup root_only fail_safe ruser
```

## 4.4.1.1.1 Ensure password length is configured (Manual)

Level: L1

Create or modify the file /etc/pam.d/passwd and add or modify the following line to set
the password length of 14 or more characters. Ensure that password length conforms to
local site policy:
Example:

```text
password requisite pam_passwdqc.so  enforce=everyone minlen=disabled,14,12,8,6
```

## 4.4.1.1.2 Ensure password quality is enforced for the root user (Manual)

Level: L1

Create or modify the file /etc/pam.d/passwd and add or modify the following line to
ensure that password quality is enforced for everyone including root user:
Example:

```text
password requisite pam_passwdqc.so  enforce=everyone minlen=disabled,14,12,8,6
```

## 4.4.1.2.1 Ensure pam_unix does not include nullok (Manual)

Level: L1

Run the following script to verify that the system and password files don't include the
nullok option on the pam_unix.so module:

```text
#  grep -E --'^\s*(auth|account|password|session)\s+(requisite|required|sufficient)\s+pam_unix\.so\b' /etc/pam.d/{passwd,system} | grep -E -- '\bnullok\b'
```

Example output:

```text
/etc/pam.d/passwd:password required pam_unix.so no_warn try_first_pass nullok
/etc/pam.d/system:auth  required pam_unix.so no_warn try_first_pass nullok
```

- IF - any line is returned with nullok, run the following script:

```text
# find /etc/pam.d -type f -exec sed -i '' -E 's|[[:space:]]?nullok||g' {} \;
```

## 4.5.1.1 Ensure strong password hashing algorithm is configured (Manual)

Level: L1

Set password hashing algorithm to sha512.
Edit /etc/login.conf and edit or add a line like the following for the default
configuration:

```text
:passwd_format=sha512:
```

After editing the file regenerate the login.conf.db with the command:

```text
# cap_mkdb /etc/login.conf
```

Note: This only effects local users and passwords created after updating the files to use
sha512. If it is determined that the password algorithm being used is not sha512, once it
is changed, it is recommended that all group passwords be updated to use the stronger
hashing algorithm.

## 4.5.1.2 Ensure password expiration is 365 days or less (Automated)

Level: L1

Set the passwordtime parameter to conform to site policy in /etc/login.conf and
add something similar to the following in the default class :

```text
:passwordtime=365d:
```

After editing the file regenerate the login.conf.db with the command:

```text
# cap_mkdb /etc/login.conf
```

Modify user parameters for all users with a password set to match:

```text
# # for i in $(awk -F: '($3>=1000)&&($1!="nobody"){print $1}' /etc/passwd); do pw usermod -n $i -p +365d; done
```

## 4.5.1.3 Ensure password expiration warning days is 7 or more (Manual)

Level: L1

Set the warnpassword parameter to 7d in /etc/login.conf for the default class:

```text
:warnpassword=7d:
```

## 4.5.2.1 Ensure default group for the root account is GID 0 (Manual)

Level: L1

Run the following command to set the root user's default group ID to 0:

```text
# pw usermod -g 0 root
```

## 4.5.2.2 Ensure root user umask is configured (Manual)

Level: L1

Edit /root/.profile and /root/.shrc and remove, comment out, or update any line
with umask to be 0027 or more restrictive.

## 4.5.2.3 Ensure system accounts are secured (Manual)

Level: L1

System accounts
Set the shell for any accounts returned by the audit to nologin:

```text
# pw usermod -s $(command -v nologin) <user>
```

Disabled accounts
Lock any non-root accounts returned by the audit:

```text
# pw lock <user>
```

## 4.5.3.1 Ensure nologin is not listed in /etc/shells (Manual)

Level: L2

Edit /etc/shells and remove any lines that include nologin

## 4.5.3.2 Ensure default user umask is configured (Manual)

Level: L1

In case proper umask is not configured system-wide necessary measurements should
be taken to define them in /etc/login.conf or system-wide shell configurations like a
file in /etc/profile.d/*.sh or /etc/csh.cshrc.
Note:
• This method only applies to Bourne Again shell and C Shell. If other shells are
supported on the system, it is recommended that their configuration files also be
checked

## 5.1.1.1 Ensure syslog is installed (Manual)

Level: L1

Run the following command to activate and start the syslogd service in the highly
unlikely case that the service was disabled:

```text
# service syslogd start
```

## 5.1.1.2 Ensure syslogd service is enabled (Manual)

Level: L1

Run the following command to enable syslogd:

```text
# service syslogd enable
```

## 5.1.1.3 Ensure syslogd default file permissions are configured (Manual)

Level: L1

Edit either /etc/newsyslog.conf or a dedicated .conf file in
/etc/newsyslog.conf.d/ and set the mode of the specific file to 644 or more
restrictive.
Restart the service:

```text
# service syslogd restart
```

## 5.1.1.4 Ensure logging is configured (Manual)

Level: L1

Edit the following lines in the /etc/syslog.conf and /etc/syslog.d/*.conf files as
appropriate for your environment.
Note: The below configuration is shown for example purposes only. Due care should be
given to how the organization wishes to store log data.

```text
*.err;kern.warning;auth.notice;mail.crit /dev/console *.notice;authpriv.none;kern.debug;lpr.info;mail.crit;news.err
        /var/log/messages
security.* /var/log/security auth.info;authpriv.info /var/log/auth.log mail.info /var/log/maillog
cron.*  /var/log/cron
!-devd
*.=debug /var/log/debug.log
*.emerg  *
daemon.info /var/log/daemon.log
# uncomment this to log all writes to /dev/console to /var/log/console.log
# touch /var/log/console.log and chmod it to mode 600 before it will work
#console.info  /var/log/console.log
# uncomment this to enable logging of all log messages to /var/log/all.log
# touch /var/log/all.log and chmod it to mode 600 before it will work
#*.* /var/log/all.log
# uncomment this to enable logging to a remote loghost named loghost
#*.* @loghost
# uncomment these if you're running inn
# news.crit /var/log/news/news.crit
# news.err /var/log/news/news.err
# news.notice  /var/log/news/news.notice
# Uncomment this if you wish to see messages produced by devd
# !devd
# *.>=notice /var/log/devd.log
!*
include  /etc/syslog.d
include  /usr/local/etc/syslog.d
```

Run the following command to reload the syslogd configuration:

```text
# service syslogd restart
```

## 5.1.1.5 Ensure syslog is configured to send logs to a remote log host (Manual)

Level: L1

Edit the /etc/syslog.conf and /etc/syslog.d/*.conf files and add the following
line (where loghost.example.com is the name of your central log host). The target
directive may either be a fully qualified domain name or an IP address.

```text
*.* @loghost.example.com
```

Run the following command to reload the syslogd configuration:

```text
# service syslogd restart
```

## 5.1.1.6 Ensure rsyslog is not configured to receive logs from a remote client (Manual)

Level: L1

If the result does not include -s flag, then the following commands will fix this:

```text
# sysrc syslogd_flags+=" -s"
```

## 5.1.2 Ensure newsyslog is configured (Manual)

Level: L1

Edit /etc/newsyslog.conf, /etc/newsyslog.conf.d/*.conf and
/usr/local/etc/newsyslog.conf.d/*.conf to ensure logs are rotated according to
site policy.

## 5.1.3 Ensure all logfiles have appropriate access configured (Manual)

Level: L1

Run the following script to update permissions and ownership on files in /var/log.
Although the script is not destructive, ensure that the output is captured if the
remediation causes issues.

```text
#!/bin/sh
# Define the list of log files, their expected permissions, user, and group log_files="
/var/log/messages:640:root:wheel
/var/log/cron:640:root:wheel
/var/log/auth.log:640:root:wheel
/var/log/maillog:640:root:wheel
/var/log/xferlog:640:root:wheel
/var/log/debug.log:640:root:wheel
/var/log/console.log:640:root:wheel
/var/log/dmesg:640:root:wheel
/var/log/security:640:root:wheel
/var/log/all.log:640:root:wheel
"
# Iterate over each log file, its expected permissions, user, and group
echo "$log_files" | while IFS=: read -r file expected_perms expected_user expected_group; do
    if [ -f "$file" ]; then
        # Get current permissions, user, and group of the file
        current_perms=$(stat -f "%Lp" "$file")
        current_user=$(stat -f "%Su" "$file")
        current_group=$(stat -f "%Sg" "$file")
        # Check if permissions are correct
        if [ "$current_perms" -ne "$expected_perms" ]; then
            echo "Fixing permissions for $file from $current_perms to $expected_perms"
            chmod "$expected_perms" "$file"
        fi
        # Check if user ownership is correct
        if [ "$current_user" != "$expected_user" ]; then
            echo "Fixing user ownership for $file from $current_user to $expected_user"
            chown "$expected_user" "$file"
        fi
        # Check if group ownership is correct
        if [ "$current_group" != "$expected_group" ]; then
            echo "Fixing group ownership for $file from $current_group to $expected_group"
            chgrp "$expected_group" "$file"
        fi
    else
        echo "File $file does not exist."
    fi
done
echo "Log file permissions, user, and group ownership check and fix completed."
```

Note: You may also need to change the configuration for your logging software or
services for any logs that have incorrect permissions.
If there are services that log to other locations, ensure that those log files have the
appropriate access configured.

## 5.2.1.1 Ensure auditd service is enabled (Manual)

Level: L2

Run the following command to enable auditd:

```text
# service auditd enable
auditd enabled in /etc/rc.conf
```

Run the following command to start auditd:

```text
# service auditd start
```

## 5.2.2.1 Ensure audit log storage size is configured (Manual)

Level: L2

Set the following parameter in /etc/security/audit_control by site policy:

```text
filesz:2M
```

## 5.2.2.2 Ensure audit logs are not automatically deleted (Manual)

Level: L2

Based on local site policy either remove the expire-after directive or set it to a larger
value to retain older logs. The directive can be set in /etc/security/audit_control

```text
expire-after:10M
```

The expiration specification can be one value or two values with the logical conjunction
of AND/OR between them. Values for the audit log file age are numbers with the
following suffixes:
s Log file age in seconds.
h Log file age in hours.
d Log file age in days.
y Log file age in years.
Values for the disk space used are numbers with the following suffixes:
(space) or
B Disk space used in Bytes.
K Disk space used in Kilobytes.
M Disk space used in Megabytes.
G Disk space used in Gigabytes.
The suffixes on the values are case-sensitive. If both an age and disk space value are
used they are separated by AND or OR and both values are used to determine when
audit log files expire. In the case of AND, both the age and disk space conditions must
be met before the log file is removed. In the case of OR, either condition may expire the
log file. For example:

```text
expire-after: 60d AND 1G
```

will expire files that are older than 60 days but only if 1 gigabyte of disk space total is
being used by the audit logs.

## 5.2.3.1 Ensure actions as another user are always logged (Manual)

Level: L2

Create audit rules
Edit the file /etc/security/audit_event and add the flag aa in the line starting with
flags:. The file should contain a line similar to:

```text
flags:aa
```

## 5.2.3.2 Ensure events that modify the sudo log file are collected (Manual)

Level: L2

Edit the file /etc/security/audit_control, with the relevant rules to monitor events
that modify files.
Modify the flags directive to match the following:

```text
flags:fa,fc,fd,fm,fr,fw
```

These flags should be added if there were other flags previously configured rather than
replacing the entire line.

## 5.2.3.3 Ensure use of privileged commands are collected (Manual)

Level: L2

Edit the file /etc/security/audit_control, with the relevant rules to monitor events
that modify files.
Modify the flags directive to match the following:

```text
flags:pc
```

These flags should be added if there were other flags previously configured rather than
replacing the entire line.

## 5.2.3.4 Ensure discretionary access control permission modification events are collected (Manual)

Level: L2

Edit the file /etc/security/audit_control, with the relevant rules to monitor events
that modify file attributes.
Modify the flags directive to match the following:

```text
flags:fm
```

These flags should be added if there were other flags previously configured rather than
replacing the entire line.

## 5.2.3.5 Ensure successful file system mounts are collected (Manual)

Level: L2

Edit the file /etc/security/audit_control, with the relevant rules to monitor events
that perform administrative actions as a whole.
Modify the flags directive to match the following:

```text
flags:ad
```

This flag should be added if there were other flags previously configured rather than
replacing the entire line.

## 5.2.3.6 Ensure login and logout events are collected (Manual)

Level: L2

Edit the file /etc/security/audit_control, with the relevant rules to monitor events
like login/logout.
Modify the flags directive to match the following:

```text
flags:lo
```

This flag should be added if there were other flags previously configured rather than
replacing the entire line.

## 5.2.3.7 Ensure file deletion events by users are collected (Manual)

Level: L2

Edit the file /etc/security/audit_control, with the relevant rules to monitor system
calls related to file deletion.
Modify the flags directive to match the following:

```text
flags:fd
```

This flag should be added if there were other flags previously configured rather than
replacing the entire line.

## 5.2.3.8 Ensure successful and unsuccessful attempts to use the usermod command are recorded (Manual)

Level: L2

Edit the file /etc/security/audit_control, with the relevant rules to monitor events
like usermod.
Modify the flags directive to match the following:

```text
flags:ad
```

This flag should be added if there were other flags previously configured rather than
replacing the entire line.

## 5.2.4.1 Ensure the audit log directory is 0750 or more restrictive (Manual)

Level: L2

Run the following command to configure the audit log directory to have a mode of
"0750" or less permissive:

```text
# chmod g-w,o-rwx "$(awk -F":" '/^dir/ {print $2}' /etc/security/audit_control)"
```

## 5.2.4.2 Ensure audit log files are mode 0640 or less permissive (Manual)

Level: L2

Run the following command to remove more permissive mode than 0640 from audit log
files:

```text
# [ -f /etc/security/audit_control ] && find "$(awk -F ":" '/^dir/ {print $2}' /etc/security/audit_control | xargs)" -type f \( ! -perm 600 -a ! -perm 0400 -a ! -perm 0200 -a ! -perm 0000 -a ! -perm 0640 -a ! -perm 0440 -a ! -perm 0040 \) -exec chmod u-x,g-wx,o-rwx {} +
```

## 5.2.4.3 Ensure only authorized users own audit log files (Manual)

Level: L2

Run the following command to configure the audit log files to be owned by the root
user:

```text
# [ -f /etc/security/audit_control ] && find "$(awk -F ":" '/^dir/ {print $2}' /etc/security/audit_control | xargs)" -type f ! -user root -exec chown root {} +
```

## 5.2.4.4 Ensure only authorized groups are assigned ownership of audit log files (Manual)

Level: L2

Run the following command to configure the audit log files to be owned by the audit
group:

```text
# chgrp audit /var/audit
```

## 5.2.4.5 Ensure audit configuration files are restrictive (Manual)

Level: L2

Run the following command to remove more permissive mode from the audit
configuration files:

```text
# chmod 444 /etc/security/audit_event /etc/security/audit_class
# chmod 500 /etc/security/audit_warn
# chmod 600 /etc/security/audit_control /etc/security/audit_user
```

## 5.2.4.6 Ensure audit configuration files are owned by root (Manual)

Level: L2

Run the following command to change ownership to root user:

```text
# find /etc/security -type f -name 'audit*' -user root -exec chown root {} +
```

## 5.2.4.7 Ensure audit configuration files belong to group wheel (Manual)

Level: L2

Run the following command to change group to wheel:

```text
# find /etc/security -type f -name 'audit*' ! -group wheel chgrp wheel {} +
```

## 5.2.4.8 Ensure audit tools are 555 or more restrictive (Manual)

Level: L2

Run the following command to remove more permissive mode from the audit tools:

```text
# chmod 555 /usr/sbin/*audit*
```

## 5.2.4.9 Ensure audit tools are owned by root (Manual)

Level: L2

Run the following command to change the owner of the audit tools to the root user:

```text
# chown root /usr/sbin/*audit*
```

## 5.2.4.10 Ensure audit tools belong to group wheel (Manual)

Level: L2

Run the following command to remove more permissive mode from the audit tools:

```text
# chmod 555 /usr/sbin/*audit*
```

Run the following command to change owner and group of the audit tools to root user
and wheel group:

```text
# chown root:wheel /usr/sbin/*audit*
```

## 5.3.1 Ensure AIDE is installed (Manual)

Level: L1

Run the following command to install aide:

```text
# pkg install aide
```

Configure aide as appropriate for your environment. Consult the aide documentation
for options.
Initialize aide:
Run the following commands:

```text
# aide --init
# mv /var/lib/aide/aide.db.new.gz /var/lib/aide/aide.db.gz
```

## 5.3.2 Ensure filesystem integrity is regularly checked (Manual)

Level: L1

Run the following command:

```text
# crontab -u root -e
```

Add the following line to the crontab:

```text
@daily /usr/bin/lockf -s -t 0 /var/run/aide.lock /usr/local/bin/aide --check
```

## 6.1.1 Ensure permissions on /etc/passwd are configured (Manual)

Level: L1

Run the following commands to remove excess permissions, set owner, and set group
on /etc/passwd:

```text
# chmod u-x,go-wx /etc/passwd
# chown root:root /etc/passwd
```

## 6.1.2 Ensure permissions on /etc/group are configured (Manual)

Level: L1

Run the following commands to remove excess permissions, set owner, and set group
on /etc/group:

```text
# chmod u-x,go-wx /etc/group
# chown root:wheel /etc/group
```

## 6.1.3 Ensure permissions on /etc/master.passwd are configured (Manual)

Level: L1

Run the following commands to set mode, owner, and group on /etc/master.passwd:

```text
# chown root:wheel /etc/master.passwd
# chmod 0000 /etc/master.passwd
```

## 6.1.4 Ensure permissions on /etc/shells are configured (Manual)

Level: L1

Run the following commands to remove excess permissions, set owner, and set group
on /etc/shells:

```text
# chmod u-x,go-wx /etc/shells
# chown root:wheel /etc/shells
```

## 6.1.5 Ensure world writable files and directories are secured (Automated)

Level: L1

• World Writable Files:
o It is recommended that write access is removed from other with the
command ( chmod o-w \<filename\> ), but always consult relevant vendor
documentation to avoid breaking any application dependencies on a given
file.
• World Writable Directories:
o Set the sticky bit on all world writable directories with the command (
chmod a+t \<directory_name\> )
Run the following script to:
• Remove other write permission from any world writable files
• Add the sticky bit to all world writable directories

```text
#!/bin/sh
# Define paths to exclude (space-separated)
a_path_exclusions="! -path '/tmp/*' ! -path '/proc/*'"
# Fix world-writable files by removing the write permission for "others" find / \( $a_path_exclusions \) -type f -perm -o=w -print -exec chmod o-w {} \;
# Fix world-writable directories without the sticky bit
find / \( $a_path_exclusions \) -type d -perm -o=w ! -perm -1000 -print -exec chmod +t,o-w {} \;
```

## 6.1.6 Ensure no unowned or ungrouped files or directories exist (Automated)

Level: L1

Remove or set ownership and group ownership of these files and/or directories to an
active user on the system as appropriate.

## 6.1.7 Ensure SUID and SGID files are reviewed (Manual)

Level: L1

Ensure that no rogue SUID or SGID programs have been introduced into the system.
Review the files returned by the action in the Audit section and confirm the integrity of
these binaries.

## 6.2.1 Ensure accounts in /etc/master.passwd use shadowed passwords (Manual)

Level: L1

Investigate to determine if the account is logged in, what it is being used for, and
whether it needs to be forced off.

## 6.2.2 Ensure /etc/master.passwd password fields are not empty (Manual)

Level: L1

If any accounts in the /etc/master.passwd file do not have a password, run the
following command to lock the account until it can be determined why it does not have a
password:

```text
# pw lock <username>
```

Also, check to see if the account is logged in and investigate what it is being used for to
determine if it needs to be forced off.

## 6.2.3 Ensure all groups in /etc/passwd exist in /etc/group (Manual)

Level: L1

Analyze the output of the Audit step above and perform the appropriate action to correct
any discrepancies found.

## 6.2.4 Ensure no duplicate UIDs exist (Manual)

Level: L1

Based on the audit script's results, establish unique UIDs and review all files owned by
the shared UIDs to determine which UID they are supposed to belong to.

## 6.2.5 Ensure no duplicate GIDs exist (Manual)

Level: L1

Based on the audit script's results, establish unique GIDs and review all files owned by
the shared GID to determine which group they are supposed to belong to.

## 6.2.6 Ensure no duplicate user names exist (Manual)

Level: L1

Establish unique user names for the users based on the audit script's results. As long as
the users have unique UIDs, file ownership will automatically reflect the change.

## 6.2.7 Ensure no duplicate group names exist (Manual)

Level: L1

Based on the results of the audit script, establish unique names for the user groups. File
group ownerships will automatically reflect the change as long as the groups have
unique GIDs.

## 6.2.8 Ensure root path integrity (Manual)

Level: L1

Correct or justify any:
• Locations that are not directories
• Empty directories (::)
• Trailing (:)
• Current working directory (.)
• Non root owned directories
• Directories that less restrictive than mode 0755

## 6.2.9 Ensure root is the only UID 0 account (Manual)

Level: L1

Remove any users other than root with UID 0 or assign them a new UID if appropriate.

## 6.2.10 Ensure local interactive user home directories are configured (Automated)

Level: L1

If a local interactive users' home directory is undefined and/or doesn't exist, follow local
site policy and perform one of the following:
• Lock the user account
• Remove the user from the system
• Create a directory for the user. If undefined, edit /etc/passwd and add the
absolute path to the directory to the last field of the user.

## 6.2.11 Ensure local interactive user dot files access is configured (Automated)

Level: L1

Making global modifications to users' files without alerting the user community can result
in unexpected outages and unhappy users. Therefore, it is recommended that a
monitoring policy be established to report user dot file permissions and determine the
action to be taken following site policy.
