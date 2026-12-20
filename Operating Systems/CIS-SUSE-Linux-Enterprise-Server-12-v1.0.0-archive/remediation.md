# Remediation steps - CIS SUSE Linux Enterprise Server 12 Benchmark v1.0.0 (archived)

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 Install Updates, Patches and Additional Security Software (Not Scored)

Level: L1

Run the following command to update all packages on the system:

```text
# zypper update
```

2 Filesystem Configuration
Directories that are used for system-wide functions can be further protected by placing
them on separate partitions. This provides protection for resource exhaustion and enables
the use of mounting options that are applicable to the directory's intended use. User's data
can be stored on separate partitions and have stricter mount options. A user partition is a
filesystem that has been established for use by the users and does not contain software for
system operations. The directives in this section are easier to perform during initial system
installation. If the system is already installed, it is recommended that a full backup be
performed before repartitioning the system.
Note: If you are repartitioning a system that has already been installed, make sure the data
has been copied over to the new partition, unmount it and then remove the data from the
directory that was in the old partition. Otherwise it will still consume space in the old
partition that will be masked when the new filesystem is mounted. For example, if a system
is in single-user mode with no filesystems mounted and the administrator adds a lot of data
to the /tmp directory, this data will still consume space in / once the /tmp filesystem is
mounted unless it is removed first.

## 2.1 Create Separate Partition for /tmp (Scored)

Level: L2

For new installations, during installation create a custom partition setup and specify a
separate partition for /tmp.
For systems that were previously installed, use the Logical Volume Manager (LVM) to
create partitions.

## 2.2 Set nodev option for /tmp Partition (Scored)

Level: L2

Edit the /etc/fstab file and add nodev to the fourth field (mounting options). See the
fstab(5) manual page for more information.

```text
# mount -o remount,nodev /tmp
```

## 2.3 Set nosuid option for /tmp Partition (Scored)

Level: L2

Edit the /etc/fstab file and add nosuid to the fourth field (mounting options). See the
fstab(5) manual page for more information.

## 2.4 Set noexec option for /tmp Partition (Scored)

Level: L2

Edit the /etc/fstab file and add noexec to the fourth field (mounting options). See the
fstab(5) manual page for more information.

```text
# mount -o remount,noexec /tmp
```

## 2.5 Create Separate Partition for /var (Scored)

Level: L2

For new installations, during installation create a custom partition setup and specify a
separate partition for /var.
For systems that were previously installed, use the Logical Volume Manager (LVM) to
create partitions.

## 2.6 Bind Mount the /var/tmp directory to /tmp (Scored)

Level: L1

```text
# mount --bind /tmp /var/tmp
```

and edit the /etc/fstab file to contain the following line:

```text
/tmp /var/tmp none bind 0 0
```

## 2.7 Create Separate Partition for /var/log (Scored)

Level: L2

For new installations, during installation create a custom partition setup and specify a
separate partition for /var/log.
For systems that were previously installed, use the Logical Volume Manager (LVM) to
create partitions.

## 2.8 Create Separate Partition for /var/log/audit (Scored)

Level: L2

For new installations, during installation create a custom partition setup and specify a
separate partition for /var/log/audit.
For systems that were previously installed, use the Logical Volume Manager (LVM) to
create partitions.

## 2.9 Create Separate Partition for /home (Scored)

Level: L2

For new installations, during installation create a custom partition setup and specify a
separate partition for /home.
For systems that were previously installed, use the Logical Volume Manager (LVM) to
create partitions.

## 2.10 Add nodev Option to /home (Scored)

Level: L2

Edit the /etc/fstab file and add nodev to the fourth field (mounting options). See the
fstab(5) manual page for more information.

```text
# mount -o remount,nodev /home
```

## 2.11 Add nodev Option to Removable Media Partitions (Not Scored)

Level: L1

Edit the /etc/fstab file and add "nodev" to the fourth field (mounting options). Look for
entries that have mount points that contain words such as floppy or cdrom. See the
fstab(5) manual page for more information.

## 2.12 Add noexec Option to Removable Media Partitions (Not Scored)

Level: L1

Edit the /etc/fstab file and add noexec to the fourth field (mounting options). Look for
entries that have mount points that contain words such as floppy or cdrom. See the
fstab(5) manual page for more information.

## 2.13 Add nosuid Option to Removable Media Partitions (Not Scored)

Level: L1

Edit the /etc/fstab file and add nosuid to the fourth field (mounting options). Look for
entries that have mount points that contain words such as floppy or cdrom. See the
fstab(5) manual page for more information.

## 2.14 Add nodev Option to /dev/shm Partition (Scored)

Level: L1

Edit the /etc/fstab file and add nodev to the fourth field (mounting options of entries
that have mount points that contain /dev/shm. See the fstab(5) manual page for more
information.

```text
# mount -o remount,nodev /dev/shm
```

## 2.15 Add nosuid Option to /dev/shm Partition (Scored)

Level: L1

Edit the /etc/fstab file and add nosuid to the fourth field (mounting options). Look for
entries that have mount points that contain /dev/shm. See the fstab(5) manual page for
more information.

```text
# mount -o remount,nosuid /dev/shm
```

## 2.16 Add noexec Option to /dev/shm Partition (Scored)

Level: L1

Edit the /etc/fstab file and add noexec to the fourth field (mounting options). Look for
entries that have mount points that contain /dev/shm. See the fstab(5) manual page for
more information.

```text
# mount -o remount,noexec /dev/shm
```

## 2.17 Set Sticky Bit on All World-Writable Directories (Scored)

Level: L1

```text
# df --local -P | awk {'if (NR!=1) print $6'} | xargs -I '{}' find '{}' -xdev -type d
-perm -0002 2>/dev/null | chmod a+t
```

## 2.18 Disable Mounting of cramfs Filesystems (Not Scored)

Level: L2

Edit or create the file /etc/modprobe.d/CIS.conf and add the following line:

```text
install cramfs /bin/true
```

## 2.19 Disable Mounting of freevxfs Filesystems (Not Scored)

Level: L2

Edit or create the file /etc/modprobe.d/CIS.conf and add the following line:

```text
install freevxfs /bin/true
```

## 2.20 Disable Mounting of jffs2 Filesystems (Not Scored)

Level: L2

Edit or create the file /etc/modprobe.d/CIS.conf and add the following line:

```text
install jffs2 /bin/true
```

## 2.21 Disable Mounting of hfs Filesystems (Not Scored)

Level: L2

Edit or create the file /etc/modprobe.d/CIS.conf and add the following line:

```text
install hfs /bin/true
```

## 2.22 Disable Mounting of hfsplus Filesystems (Not Scored)

Level: L2

Edit or create the file /etc/modprobe.d/CIS.conf and add the following line:

```text
install hfsplus /bin/true
```

## 2.23 Disable Mounting of squashfs Filesystems (Not Scored)

Level: L2

Edit or create the file /etc/modprobe.d/CIS.conf and add the following line:

```text
install squashfs /bin/true
```

## 2.24 Disable Mounting of udf Filesystems (Not Scored)

Level: L2

Edit or create the file /etc/modprobe.d/CIS.conf and add the following line:

```text
install udf /bin/true
```

## 2.25 Disable Automounting (Scored)

Level: L1

```text
# systemctl disable autofs
```

3 Secure Boot Settings

## 3.1 Set User/Group Owner on bootloader config (Scored)

Level: L1

Run the following to change ownership of /boot/grub2/grub.cfg:

```text
# chown root:root /boot/grub2/grub.cfg
```

## 3.2 Set Permissions on bootloader config (Scored)

Level: L1

Run the following to set the permissions fro /boot/grub2/grub.cfg:

```text
# chmod og-rwx /boot/grub2/grub.cfg
```

## 3.3 Set Boot Loader Password (Scored)

Level: L1

Create an encrypted password with grub2-mkpasswd-pbkdf2:

```text
# grub2-mkpasswd-pbkdf2
Enter password: <password>
Reenter password: <password>
Your PBKDF2 is <encrypted-password>
```

Add the following into /etc/grub.d/00_header or a custom /etc/grub.d configuration
file:
cat \<\<EOF
set superusers="\<user-list\>"
password_pbkdf2 \<user\> \<encrypted-password\>
EOF
Run the following to update the grub configuration:

```text
# grub2-mkconfig -o /boot/grub2/grub.cfg
```

4 Additional Process Hardening

## 4.1 Restrict Core Dumps (Scored)

Level: L1

Add the following line to the /etc/security/limits.conf file.

```text
* hard core 0
```

Add the following line to the /etc/sysctl.conf file.

```text
fs.suid_dumpable = 0
```

## 4.2 Enable XD/NX Support on 32-bit x86 Systems (Not Scored)

Level: L1

On 32 bit systems install the kernel-pae package, no installation is required on 64 bit
systems:

```text
# zypper install kernel-pae
```

If necessary configure /boot/grub2/grub.cfg to load the new kernel and reboot the
system.
You may need to enable NX or XD support in your bios.

## 4.3 Enable Randomized Virtual Memory Region Placement (Scored)

Level: L1

Add the following line to the /etc/sysctl.conf file.

```text
kernel.randomize_va_space = 2
```

## 4.4 Disable Prelink (Scored)

Level: L1

Run the command:

```text
# /usr/sbin/prelink -ua
```

to restore binaries to a normal, non-prelinked state, then remove prelink:

```text
# zypper remove prelink
```

## 4.5 Activate AppArmor (Scored)

Level: L2

Install apparmor if missing:

```text
# zypper install -t pattern apparmor
```

Remove apparmor=0 from all kernels in /boot/grub2/grub.cfg:

```text
linux /boot/vmlinuz-3.12.28-4-default root=UUID=00d6581e-e4cb-439e-903f-6e90169bf7b6 root=/dev/hda1 disk=/dev/hda resume=swap console=ttyS0,115200n8 multipath=off
net.ifnames=0 NON_PERSISTENT_DEVICE_NAMES=1 quiet
```

Set all profiles to enforce mode:

```text
# enforce /etc/apparmor.d/*
```

Any unconfined processes may need to have a profile created or activated for them and
then be restarted.
5 OS Services
While applying system updates and patches helps correct known vulnerabilities, one of the
best ways to protect the system against as yet unreported vulnerabilities is to disable all
services that are not required for normal system operation.  This prevents the exploitation
of vulnerabilities discovered at a later date. If a service is not enabled, it cannot be
exploited.  The actions in this section of the document provide guidance on what services
can be safely disabled and under which circumstances, greatly reducing the number of
possible threats to the resulting system.
5.1 Ensure Legacy Services are Not Enabled
The items in this section are intended to ensure that legacy services are not active on the
system.  This guidance recommends disabling the software however removal is also an
acceptable remediation.
Note: The audit items in the section check to see if the packages are listed in the yast
database and installed using rpm. It could be argued that someone may have installed them
separately. However, this is also true for any other type of rogue software. It is beyond the
scope of this benchmark to address software that is installed using non-standard methods
and installation directories.

## 5.1.1 Ensure NIS Server is not enabled (Scored)

Level: L1

```text
# systemctl disable ypserv
```

## 5.1.2 Ensure NIS Client is not installed (Scored)

Level: L1

Uninstall the ypbind package:

```text
# zypper remove ypbind
```

## 5.1.3 Ensure rsh server is not enabled (Scored)

Level: L1

Disable the rsh server:

```text
# chkconfig rsh off
```

## 5.1.4 Ensure rsh client is not installed (Scored)

Level: L1

Uninstalled the rsh package:

```text
# zypper remove rsh
```

## 5.1.5 Ensure talk server is not enabled (Scored)

Level: L1

Disable talk server:

```text
# chkconfig talk off
```

## 5.1.6 Ensure talk client is not installed (Scored)

Level: L1

Uninstall talk client:

```text
# zypper remove talk
```

## 5.1.7 Ensure telnet server is not enabled (Scored)

Level: L1

Disable telnet server if enabled:

```text
# chkconfig telnet off
```

## 5.1.8 Ensure tftp-server is not enabled (Scored)

Level: L1

Disable TFPT servers:

```text
# chkconfig tftp off
# chkconfig atftpd off
```

## 5.1.9 Ensure xinetd is not enabled (Scored)

Level: L1

Disable xinetd:

```text
# chkconfig xinetd off
```

## 5.2 Ensure chargen-udp is not enabled (Scored)

Level: L1

```text
# chkconfig chargen-udp off
```

## 5.3 Ensure chargen is not enabled (Scored)

Level: L1

```text
# chkconfig chargen off
```

## 5.4 Ensure daytime-udp is not enabled (Scored)

Level: L1

```text
# chkconfig daytime-udp off
```

## 5.5 Ensure daytime is not enabled (Scored)

Level: L1

```text
# chkconfig daytime off
```

## 5.6 Ensure echo-udp is not enabled (Scored)

Level: L1

```text
# chkconfig echo-udp off
```

## 5.7 Ensure echo is not enabled (Scored)

Level: L1

```text
# chkconfig echo off
```

## 5.8 Ensure discard-udp is not enabled (Scored)

Level: L1

```text
chkconfig discard-udp off
```

## 5.9 Ensure discard is not enabled (Scored)

Level: L1

```text
chkconfig discard off
```

## 5.10 Ensure time-udp is not enabled (Scored)

Level: L1

```text
chkconfig time-udp off
```

## 5.11 Ensure time is not enabled (Scored)

Level: L1

```text
chkconfig time off
```

6 Special Purpose Services
This section describes services that are installed on servers that specifically need to run
these services. If any of these services are not required, it is recommended that they be
disabled or deleted from the system to reduce the potential attack surface.

## 6.1 Ensure X Windows is not installed (Scored)

Level: L1

Uninstall X Windows:

```text
# zypper remove xorg-x11*
```

## 6.2 Ensure Avahi Server is not enabled (Scored)

Level: L1

Disable Avahi server:

```text
# systemctl disable avahi-daemon
```

In addition, edit the /etc/sysconfig/network/config file and set LINKLOCAL_INTERFACES
to "".

## 6.3 Ensure print server is not enabled (Not Scored)

Level: L1

```text
# systemctl disabled cups
```

## 6.4 Ensure DHCP Server is not enabled (Scored)

Level: L1

```text
# systemctl disable dhcpd
```

## 6.5 Configure Network Time Protocol (NTP) (Scored)

Level: L1

Ensure the following lines are in /etc/ntp.conf:

```text
restrict default kod nomodify notrap nopeer noquery
restrict -6 default kod nomodify notrap nopeer noquery
```

Also, make sure /etc/ntp.conf has at least one NTP server specified:

```text
server <ntp-server>
```

Note: \<ntp-server\> is the IP address or hostname of a trusted time server. Configuring an
NTP server is outside the scope of this benchmark.
Modify NTPD_OPTIONS in /etc/sysconfig/ntp to include '-u ntp:ntp':

```text
NTPD_OPTIONS="-g -u ntp:ntp"
```

## 6.6 Ensure LDAP is not enabled (Not Scored)

Level: L1

Uninstall openldap:

```text
# zypper remove openldap2 openldap2-client
```

## 6.7 Ensure NFS and RPC are not enabled (Not Scored)

Level: L1

Disable NFS and RPC:

```text
# systemctl disable nfsserver
# systemctl disable rpcbind
```

## 6.8 Ensure DNS Server is not enabled (Not Scored)

Level: L1

Disable DNS Server:

```text
# chkconfig named off
```

## 6.9 Ensure FTP Server is not enabled (Not Scored)

Level: L1

```text
# systemctl disable vsftpd
```

## 6.10 Ensure HTTP Server is not enabled (Not Scored)

Level: L1

```text
# systemctl disable apache2
```

## 6.11 Ensure IMAP and POP server is not enabled (Not Scored)

Level: L1

```text
# systemctl disable dovecot
```

## 6.12 Ensure Samba is not enabled (Not Scored)

Level: L1

```text
# systemctl disable smb
```

## 6.13 Ensure HTTP Proxy Server is not enabled (Not Scored)

Level: L1

```text
# systemctl disable squid
```

## 6.14 Ensure SNMP Server is not enabled (Not Scored)

Level: L1

Disable SNMP Server:

```text
# chkconfig snmpd off
```

## 6.15 Configure Mail Transfer Agent for Local-Only Mode (Scored)

Level: L1

Edit /etc/postfix/main.cf and add the following line to the RECEIVING MAIL section. If
the line already exists, change it to look like the line below.

```text
inet_interfaces = localhost
```

Restart postfix:

```text
# service postfix restart
```

## 6.16 Ensure rsync service is not enabled (Scored)

Level: L1

```text
# systemctl disable rsyncd
```

## 6.17 Ensure Biosdevname is not enabled (Scored)

Level: L1

Uninstall the biosdevname package:

```text
# zypper remove biosdevname
```

7 Network Configuration and Firewalls
This section provides guidance for secure network and firewall configuration.
7.1 Modify Network Parameters (Host Only)
The following network parameters determine if the system is to act as a host only. A system
is considered host only if the system has a single interface, or has multiple interfaces but
will not be configured as a router.

## 7.1.1 Disable IP Forwarding (Scored)

Level: L1

Set the net.ipv4.ip_forward parameter to 0 in /etc/sysctl.conf:

```text
net.ipv4.ip_forward=0
```

Modify active kernel parameters to match:

```text
# /sbin/sysctl -w net.ipv4.ip_forward=0
# /sbin/sysctl -w net.ipv4.route.flush=1
```

## 7.1.2 Disable Send Packet Redirects (Scored)

Level: L1

Set the net.ipv4.conf.all.send_redirects and
net.ipv4.conf.default.send_redirects parameters to 0 in /etc/sysctl.conf:

```text
net.ipv4.conf.all.send_redirects=0
net.ipv4.conf.default.send_redirects=0
```

Modify active kernel parameters to match:

```text
# /sbin/sysctl -w net.ipv4.conf.all.send_redirects=0
# /sbin/sysctl -w net.ipv4.default.all.send_redirects=0
# /sbin/sysctl -w net.ipv4.route.flush=1
```

7.2 Modify Network Parameters (Host and Router)
The following network parameters determine if the system is to act as a router. A system
acts as a router if it has at least two interfaces and is configured to perform routing
functions.

## 7.2.1 Disable Source Routed Packet Acceptance (Scored)

Level: L1

Set the net.ipv4.conf.all.accept_source_route and
net.ipv4.conf.default.accept_source_route parameters to 0 in /etc/sysctl.conf:

```text
 net.ipv4.conf.all.accept_source_route=0
net.ipv4.conf.default.accept_source_route=0
```

Modify active kernel parameters to match:

```text
# /sbin/sysctl -w net.ipv4.conf.all.accept_source_route=0
# /sbin/sysctl -w net.ipv4.conf.default.accept_source_route=0
# /sbin/sysctl -w net.ipv4.route.flush=1
```

## 7.2.2 Disable ICMP Redirect Acceptance (Scored)

Level: L1

Set the net.ipv4.conf.all.accept_redirects and
net.ipv4.conf.default.accept_redirects parameters to 0 in /etc/sysctl.conf:

```text
net.ipv4.conf.all.accept_redirects=0
net.ipv4.conf.default.accept_redirects=0
```

Modify active kernel parameters to match:

```text
# /sbin/sysctl -w net.ipv4.conf.all.accept_redirects=0
# /sbin/sysctl -w net.ipv4.conf.default.accept_redirects=0
# /sbin/sysctl -w net.ipv4.route.flush=1
```

## 7.2.3 Disable Secure ICMP Redirect Acceptance (Scored)

Level: L1

Set the net.ipv4.conf.all.secure_redirects and
net.ipv4.conf.default.secure_redirects parameters to 0 in /etc/sysctl.conf:

```text
net.ipv4.conf.all.secure_redirects=0
net.ipv4.conf.default.secure_redirects=0
```

Modify active kernel parameters to match:

```text
# /sbin/sysctl -w net.ipv4.conf.all.secure_redirects=0
# /sbin/sysctl -w net.ipv4.conf.default.secure_redirects=0
# /sbin/sysctl -w net.ipv4.route.flush=1
```

## 7.2.4 Log Suspicious Packets (Scored)

Level: L1

Set
the net.ipv4.conf.all.log_martians and net.ipv4.conf.default.log_martians parameters to
1 in /etc/sysctl.conf:

```text
net.ipv4.conf.all.log_martians=1
net.ipv4.conf.default.log_martians=1
```

Modify active kernel parameters to match:

```text
# /sbin/sysctl -w net.ipv4.conf.all.log_martians=1
# /sbin/sysctl -w net.ipv4.conf.default.log_martians=1
# /sbin/sysctl -w net.ipv4.route.flush=1
```

## 7.2.5 Enable Ignore Broadcast Requests (Scored)

Level: L1

Set the net.ipv4.icmp_echo_ignore_broadcasts parameter to 1 in /etc/sysctl.conf:

```text
net.ipv4.icmp_echo_ignore_broadcasts=1
```

Modify active kernel parameters to match:

```text
# /sbin/sysctl -w net.ipv4.icmp_echo_ignore_broadcasts=1
# /sbin/sysctl -w net.ipv4.route.flush=1
```

## 7.2.6 Enable Bad Error Message Protection (Scored)

Level: L1

Set the net.ipv4.icmp_ignore_bogus_error_responses parameter
to 1 in /etc/sysctl.conf:

```text
net.ipv4.icmp_ignore_bogus_error_responses=1
```

Modify active kernel parameters to match:

```text
# /sbin/sysctl -w net.ipv4.icmp_ignore_bogus_error_responses=1
# /sbin/sysctl -w net.ipv4.route.flush=1
```

## 7.2.7 Enable RFC-recommended Source Route Validation (Scored)

Level: L1

Set the net.ipv4.conf.all.rp_filter and net.ipv4.conf.default.rp_filter
parameters to 1 in /etc/sysctl.conf:

```text
net.ipv4.conf.all.rp_filter=1
net.ipv4.conf.default.rp_filter=1
```

Modify active kernel parameters to match:

```text
# /sbin/sysctl -w net.ipv4.conf.all.rp_filter=1
# /sbin/sysctl -w net.ipv4.conf.default.rp_filter=1
# /sbin/sysctl -w net.ipv4.route.flush=1
```

## 7.2.8 Enable TCP SYN Cookies (Scored)

Level: L1

Set the net.ipv4.tcp_syncookies parameter to 1 in /etc/sysctl.conf:

```text
net.ipv4.tcp_syncookies=1
```

Modify active kernel parameters to match:

```text
# /sbin/sysctl -w net.ipv4.tcp_syncookies=1
# /sbin/sysctl -w net.ipv4.route.flush=1
```

7.3 Configure IPv6
IPv6 is a networking protocol that supersedes IPv4. It has more routable addresses and has
built in security.  If IPv6 is to be used, follow this section of the benchmark to configure
IPv6, otherwise disable IPv6.

## 7.3.1 Disable IPv6 Router Advertisements (Not Scored)

Level: L1

Set the net.ipv6.conf.all.accept_ra and net.ipv6.conf.default.accept_ra
parameter to 0 in /etc/sysctl.conf:

```text
net.ipv6.conf.all.accept_ra=0
net.ipv6.conf.default.accept_ra=0
```

Modify active kernel parameters to match:

```text
# /sbin/sysctl -w net.ipv6.conf.all.accept_ra=0
# /sbin/sysctl -w net.ipv6.conf.default.accept_ra=0
# /sbin/sysctl -w net.ipv6.route.flush=1
```

## 7.3.2 Disable IPv6 Redirect Acceptance (Not Scored)

Level: L1

Set the net.ipv6.conf.all.accept_redirects and
net.ipv6.conf.default.accept_redirects parameters to 0 in /etc/sysctl.conf:

```text
net.ipv6.conf.all.accept_redirects=0
net.ipv6.conf.default.accept_redirects=0
```

Modify active kernel parameters to match:

```text
# /sbin/sysctl -w net.ipv6.conf.all.accept_redirects=0
# /sbin/sysctl -w net.ipv6.conf.default.accept_redirects=0
# /sbin/sysctl -w net.ipv6.route.flush=1
```

## 7.3.3 Disable IPv6 (Not Scored)

Level: L1

Create the file /etc/modprobe.d/ipv6.conf and add the following lines:

```text
options ipv6 disable=1
```

Perform the following command to turn ip6tables off:

```text
# /sbin/chkconfig ip6tables off
```

7.4 Install TCP Wrappers

## 7.4.1 Install TCP Wrappers (Scored)

Level: L1

```text
# zypper install tcpd
```

To verify if a service supports TCP Wrappers, run the following command:

```text
# ldd <path-to-daemon> | grep libwrap.so
```

If there is any output, then the service supports TCP Wrappers.

## 7.4.2 Create /etc/hosts.allow (Not Scored)

Level: L1

Create /etc/hosts.allow:

```text
# echo "ALL: <net>/<mask>, <net>/<mask>, …" >/etc/hosts.allow
```

where each \<net\>/\<mask\> combination  (for example, "192.168.1.0/255.255.255.0")
represents one network block in use by your organization that requires access to this
system.

## 7.4.3 Verify Permissions on /etc/hosts.allow (Scored)

Level: L1

If the permissions of the /etc/hosts.allow file are incorrect, run the following command
to correct them:

```text
# /bin/chmod 644 /etc/hosts.allow
```

## 7.4.4 Create /etc/hosts.deny (Not Scored)

Level: L1

Create /etc/hosts.deny:

```text
# echo "ALL: ALL" >> /etc/hosts.deny
```

## 7.4.5 Verify Permissions on /etc/hosts.deny (Scored)

Level: L1

If the permissions of the /etc/hosts.deny file are incorrect, run the following command to
correct them:

```text
# /bin/chmod 644 /etc/hosts.deny
```

7.5 Uncommon Network Protocols
The Linux kernel modules support several network protocols that are not commonly used.
If these protocols are not needed, it is recommended that they be disabled in the kernel.

## 7.5.1 Disable DCCP (Not Scored)

Level: L1

```text
# echo "install dccp /bin/true" >> /etc/modprobe.d/CIS.conf
```

## 7.5.2 Disable SCTP (Not Scored)

Level: L1

```text
# echo "install sctp /bin/true" >> /etc/modprobe.d/CIS.conf
```

## 7.5.3 Disable RDS (Not Scored)

Level: L1

```text
# echo "install rds /bin/true" >> /etc/modprobe.d/CIS.conf
```

## 7.5.4 Disable TIPC (Not Scored)

Level: L1

```text
# echo "install tipc /bin/true" >> /etc/modprobe.d/CIS.conf
```

## 7.6 Deactivate Wireless Interfaces (Not Scored)

Level: L1

Use the following commands to list all interfaces and identify devices with wireless
interfaces. Once identified, shutdown the interface and disable it.

```text
# ifconfig -a
# iwconfig
# ifdown interface
```

Set STARTMODE to off in the matching /etc/sysconfig/network/ifcfg-* file:

```text
STARTMODE="off"
```

## 7.7 SuSEfirewall2 is active (Scored)

Level: L1

```text
# systemctl enable SuSEfirewall2
# systemctl enable SuSEfirewall2_init
```

Ensure that any needed ports, such as ssh access, are configured prior to starting
SuSEfirewall2.

## 7.8 Limit access to trusted networks (Not Scored)

Level: L1

Add trusted networks to the FW_TRUSTED_NETS variable in section 10 of the firewall
configuration file /etc/sysconfig/SuSEfirewall2.
8 Logging and Auditing
The items in this section describe how to configure logging, log monitoring, and auditing,
using tools included In SUSE Linux Enterprise Server.
It is recommended that rsyslog be used for logging (with logwatch providing
summarization) and auditd be used for auditing (with aureport providing
summarization) to automatically monitor logs for intrusion attempts and other suspicious
system behavior.
In addition to the local log files created by the steps in this section, it is also recommended
that sites collect copies of their system logs on a secure, centralized log server via an
encrypted connection. Not only does centralized logging help sites correlate events that
may be occurring on multiple systems, but having a second copy of the system log
information may be critical after a system compromise where the attacker has modified the
local log files on the affected system(s). If a log correlation system is deployed, configure it
to process the logs described in this section.
Because it is often necessary to correlate log information from many different systems
(particularly after a security incident) it is recommended that the time be synchronized
among systems and devices connected to the local network. The standard Internet protocol
for time synchronization is the Network Time Protocol (NTP), which is supported by most
network-ready devices. See the ntpd(8) manual page for more information on configuring
NTP.
It is important that all logs described in this section be monitored on a regular basis and
correlated to determine trends. A seemingly innocuous entry in one log could be more
significant when compared to an entry in another log.
Note on log file permissions: There really isn't a "one size fits all" solution to the
permissions on log files. Many sites utilize group permissions so that administrators who
are in a defined security group, such as "wheel" do not have to elevate privileges to root in
order to read log files. Also, if a third party log aggregation tool is used, it may need to have
group permissions to read the log files, which is preferable to having it run setuid to root.
Therefore, there are two remediation and audit steps for log file permissions. One is for
systems that do not have a secured group method implemented that only permits root to
read the log files (root:root 600). The other is for sites that do have such a setup and are
designated as root:securegrp 640 where securegrp is the defined security group (in
some cases wheel).
8.1 Configure System Accounting (auditd)
System auditing, through auditd, allows system administrators to monitor their systems
such that they can detect unauthorized access or modification of data. By default, auditd
will audit SELinux AVC denials, system logins, account modifications, and authentication
events. Events will be logged to /var/log/audit/audit.log. The recording of these events
will use a modest amount of disk space on a system. If significantly more events are
captured, additional on system or off system storage may need to be allocated.
Note: For 64 bit systems that have arch as a rule parameter, you will need two rules: one
for 64 bit and one for 32 bit systems. For 32 bit systems, only one rule is needed.
8.1.1 Configure Data Retention
When auditing, it is important to carefully configure the storage requirements for audit
logs. By default, auditd will max out the log files at 5MB and retain only 4 copies of them.
Older versions will be deleted. It is possible on a system that the 20 MBs of audit logs may
fill up the system causing loss of audit data. While the recommendations here provide
guidance, check your site policy for audit storage requirements.

## 8.1.1.1 Configure Audit Log Storage Size (Not Scored)

Level: L2

Set the max_log_file parameter in /etc/audit/auditd.conf

```text
max_log_file = <MB>
```

Note: MB is the number of MegaBytes the file can be.

## 8.1.1.2 Disable System on Audit Log Full (Not Scored)

Level: L2

Add the following lines to the /etc/audit/auditd.conf file.

```text
space_left_action = email
action_mail_acct = root
admin_space_left_action = halt
```

## 8.1.1.3 Keep All Auditing Information (Scored)

Level: L2

Add the following line to the /etc/audit/auditd.conf file.

```text
max_log_file_action = keep_logs
```

## 8.1.2 Enable auditd Service (Scored)

Level: L2

```text
# systemctl enable auditd
```

## 8.1.3 Enable Auditing for Processes That Start Prior to auditd (Scored)

Level: L2

Edit /etc/default/grub to include audit=1 as part of GRUB_CMDLINE_LINUX:

```text
GRUB_CMDLINE_LINUX="audit=1"
```

And run the following command to update the grub configuration:

```text
# grub2-mkconfig -o /boot/grub2/grub.cfg
```

## 8.1.4 Record Events That Modify Date and Time Information (Scored)

Level: L2

For 64 bit systems, add the following lines to the /etc/audit/audit.rules file.

```text
-a always,exit -F arch=b64 -S adjtimex -S settimeofday -k time-change
-a always,exit -F arch=b32 -S adjtimex -S settimeofday -S stime -k time-change
-a always,exit -F arch=b64 -S clock_settime -k time-change
-a always,exit -F arch=b32 -S clock_settime -k time-change
-w /etc/localtime -p wa -k time-change
# Execute the following command to restart auditd
# pkill -P 1-HUP auditd
```

For 32 bit systems, add the following lines to the /etc/audit/audit.rules file.

```text
-a always,exit -F arch=b32 -S adjtimex -S settimeofday -S stime -k time-change
-a always,exit -F arch=b32 -S clock_settime -k time-change
-w /etc/localtime -p wa -k time-change
# Execute the following command to restart auditd
# pkill -P 1-HUP auditd
```

## 8.1.5 Record Events That Modify User/Group Information (Scored)

Level: L2

Add the following lines to the /etc/audit/audit.rules file.

```text
-w /etc/group -p wa -k identity
-w /etc/passwd -p wa -k identity
-w /etc/gshadow -p wa -k identity
-w /etc/shadow -p wa -k identity
-w /etc/security/opasswd -p wa -k identity
# Execute the following command to restart auditd
# pkill -P 1-HUP auditd
```

## 8.1.6 Record Events That Modify the System's Network Environment (Scored)

Level: L2

For 64 bit systems, add the following lines to the /etc/audit/audit.rules file.

```text
-a exit,always -F arch=b64 -S sethostname -S setdomainname -k system-locale
-a exit,always -F arch=b32 -S sethostname -S setdomainname -k system-locale
-w /etc/issue -p wa -k system-locale
-w /etc/issue.net -p wa -k system-locale
-w /etc/hosts -p wa -k system-locale
-w /etc/sysconfig/network -p wa -k system-locale
# Execute the following command to restart auditd
# pkill -P 1-HUP auditd
```

For 32 bit systems, add the following lines to the /etc/audit/audit.rules file.

```text
-a exit,always -F arch=b32 -S sethostname -S setdomainname -k system-locale
-w /etc/issue -p wa -k system-locale
-w /etc/issue.net -p wa -k system-locale
-w /etc/hosts -p wa -k system-locale
-w /etc/sysconfig/network -p wa -k system-locale
# Execute the following command to restart auditd
# pkill -P 1-HUP auditd
```

## 8.1.7 Record Events That Modify the System's Mandatory Access Controls (Scored)

Level: L2

Add the following lines to the /etc/audit/audit.rules file.

```text
Add the following lines to /etc/audit/audit.rules
-w /etc/selinux/ -p wa -k MAC-policy
# Execute the following command to restart auditd
# pkill -P 1-HUP auditd
```

## 8.1.8 Collect Login and Logout Events (Scored)

Level: L2

Add the following lines to the /etc/audit/audit.rules file.

```text
-w /var/log/faillog -p wa -k logins
-w /var/log/lastlog -p wa -k logins
-w /var/log/tallylog -p wa -k logins
# Execute the following command to restart auditd
# pkill -HUP -P 1 auditd
```

## 8.1.9 Collect Session Initiation Information (Scored)

Level: L2

Add the following lines to the /etc/audit/audit.rules file.

```text
-w /var/run/utmp -p wa -k session
-w /var/log/wtmp -p wa -k session
-w /var/log/btmp -p wa -k session
# Execute the following command to restart auditd
# pkill -HUP -P 1 auditd
```

Note: Use the last command to read /var/log/wtmp (last with no parameters) and
/var/run/utmp (last -f /var/run/utmp)

## 8.1.10 Collect Discretionary Access Control Permission Modification Events (Scored)

Level: L2

For 64 bit systems, add the following lines to the /etc/audit/audit.rules file.

```text
-a always,exit -F arch=b64 -S chmod -S fchmod -S fchmodat -F auid>=500 \
-F auid!=4294967295 -k perm_mod
-a always,exit -F arch=b32 -S chmod -S fchmod -S fchmodat -F auid>=500 \
-F auid!=4294967295 -k perm_mod
-a always,exit -F arch=b64 -S chown -S fchown -S fchownat -S lchown -F auid>=500 \
-F auid!=4294967295 -k perm_mod
-a always,exit -F arch=b32 -S chown -S fchown -S fchownat -S lchown -F auid>=500 \
-F auid!=4294967295 -k perm_mod
-a always,exit -F arch=b64 -S setxattr -S lsetxattr -S fsetxattr -S removexattr -S \
lremovexattr -S fremovexattr -F auid>=500 -F auid!=4294967295 -k perm_mod
-a always,exit -F arch=b32 -S setxattr -S lsetxattr -S fsetxattr -S removexattr -S \
lremovexattr -S fremovexattr -F auid>=500 -F auid!=4294967295 -k perm_mod
# Execute the following command to restart auditd
# pkill -HUP -P 1 auditd
```

For 32 bit systems, add the following lines to the /etc/audit/audit.rules file.

```text
-a always,exit -F arch=b32 -S chmod -S fchmod -S fchmodat -F auid>=500 \
-F auid!=4294967295 -k perm_mod
-a always,exit -F arch=b32 -S chown -S fchown -S fchownat -S lchown -F auid>=500 \
-F auid!=4294967295 -k perm_mod
-a always,exit -F arch=b32 -S setxattr -S lsetxattr -S fsetxattr -S removexattr -S \
lremovexattr -S fremovexattr -F auid>=500 -F auid!=4294967295 -k perm_mod
# Execute the following command to restart auditd
# pkill -HUP -P 1 auditd
```

## 8.1.11 Collect Unsuccessful Unauthorized Access Attempts to Files (Scored)

Level: L2

For 64 bit systems, add the following lines to the /etc/audit/audit.rules file.

```text
-a always,exit -F arch=b64 -S creat -S open -S openat -S truncate -S ftruncate \
-F exit=-EACCES -F auid>=500 -F auid!=4294967295 -k access
-a always,exit -F arch=b32 -S creat -S open -S openat -S truncate -S ftruncate \
-F exit=-EACCES -F auid>=500 -F auid!=4294967295 -k access
-a always,exit -F arch=b64 -S creat -S open -S openat -S truncate -S ftruncate \
-F exit=-EPERM -F auid>=500 -F auid!=4294967295 -k access
-a always,exit -F arch=b32 -S creat -S open -S openat -S truncate -S ftruncate \
-F exit=-EPERM -F auid>=500 -F auid!=4294967295 -k access
# Execute the following command to restart auditd
# pkill -HUP -P 1 auditd
```

For 32 bit systems, add the following lines to the /etc/audit/audit.rules file.

```text
-a always,exit -F arch=b32 -S creat -S open -S openat -S truncate -S ftruncate \
-F exit=-EACCES -F auid>=500 -F auid!=4294967295 -k access
-a always,exit -F arch=b32 -S creat -S open -S openat -S truncate -S ftruncate \
-F exit=-EPERM -F auid>=500 -F auid!=4294967295 -k access
# Execute the following command to restart auditd
# pkill -HUP -P 1 auditd
```

## 8.1.12 Collect Use of Privileged Commands (Scored)

Level: L2

To remediate this issue, the system administrator will have to execute a find command to
locate all the privileged programs and then add an audit line for each one of them. The
audit parameters associated with this are as follows:
-F path=" $1 " - will populate each file name found through the find command and
processed by awk.
-F perm=x - will write an audit record if the file is executed.
-F auid\>=500 - will write a record if the user executing the command is not a privileged
user.
-F auid!= 4294967295 - will ignore Daemon events
All audit records will be tagged with the identifier "privileged."

```text
# find PART -xdev \( -perm -4000 -o -perm -2000 \) -type f | awk '{print \
"-a always,exit -F path=" $1 " -F perm=x -F auid>=500 -F auid!=4294967295 \
-k privileged" }'
```

Next, add those lines to the /etc/audit/audit.rules file.

## 8.1.13 Collect Successful File System Mounts (Scored)

Level: L2

For 64 bit systems, add the following lines to the /etc/audit/audit.rules file.

```text
-a always,exit -F arch=b64 -S mount -F auid>=500 -F auid!=4294967295 -k mounts
-a always,exit -F arch=b32 -S mount -F auid>=500 -F auid!=4294967295 -k mounts
# Execute the following command to restart auditd
# pkill -HUP -P 1 auditd
```

For 32 bit systems, add the following lines to the /etc/audit/audit.rules file.

```text
-a always,exit -F arch=b32 -S mount -F auid>=500 -F auid!=4294967295 -k mounts
# Execute the following command to restart auditd
# pkill -HUP -P 1 auditd
```

## 8.1.14 Collect File Deletion Events by User (Scored)

Level: L2

At a minimum, configure the audit system to collect file deletion events for all users and
root.
For 64 bit systems, add the following to the /etc/audit/audit.rules file.

```text
-a always,exit -F arch=b64 -S unlink -S unlinkat -S rename -S renameat -F auid>=500 \
-F auid!=4294967295 -k delete
-a always,exit -F arch=b32 -S unlink -S unlinkat -S rename -S renameat -F auid>=500 \
-F auid!=4294967295 -k delete
# Execute the following command to restart auditd
# pkill -HUP -P 1 auditd
```

For 32 bit systems, add the following to the /etc/audit/audit.rules file.

```text
-a always,exit -F arch=b32 -S unlink -S unlinkat -S rename -S renameat -F auid>=500 \
-F auid!=4294967295 -k delete
# Execute the following command to restart auditd
# pkill -P 1-HUP auditd
```

## 8.1.15 Collect Changes to System Administration Scope (sudoers) (Scored)

Level: L2

Add the following lines to the /etc/audit/audit.rules file.

```text
-w /etc/sudoers -p wa -k scope
# Execute the following command to restart auditd
# pkill -HUP -P 1 auditd
```

## 8.1.16 Collect System Administrator Actions (sudolog) (Scored)

Level: L2

Add the following lines to the /etc/audit/audit.rules file.

```text
-w /var/log/sudo.log -p wa -k actions
# Execute the following command to restart auditd
# pkill -HUP -P 1 auditd
```

Note: The system must be configured with su disabled (See Item 7.6 Restrict Access to the
su Command) to force all command execution through sudo. This will not be effective on
the console, as administrators can log in as root.

## 8.1.17 Collect Kernel Module Loading and Unloading (Scored)

Level: L2

Add the following lines to the /etc/audit/audit.rules file.

```text
-w /sbin/insmod -p x -k modules
-w /sbin/rmmod -p x -k modules
-w /sbin/modprobe -p x -k modules
For 32 bit systems, add
-a always,exit arch=b32 -S init_module -S delete_module -k modules
For 64 bit systems, add
-a always,exit arch=b64 -S init_module -S delete_module -k modules
```

## 8.1.18 Make the Audit Configuration Immutable (Scored)

Level: L2

Add the following lines to the /etc/audit/audit.rules file.

```text
-e 2
```

Note: This must be the last entry in the /etc/audit/audit.rules file
8.2 Configure rsyslog
The rsyslog software is recommended as a replacement for the default syslogd daemon and
provides improvements over syslogd, such as connection-oriented (i.e. TCP) transmission
of logs, the option to log to database formats, and the encryption of log data en route to a
central logging server.

## 8.2.1 Install the rsyslog package (Scored)

Level: L1

```text
# zypper install rsyslog
```

## 8.2.2 Ensure the rsyslog Service is activated (Scored)

Level: L1

```text
# systemctl enable rsyslog
```

## 8.2.3 Configure /etc/rsyslog.conf (Not Scored)

Level: L1

Edit the following lines in the /etc/rsyslog.conf file as appropriate for your
environment:

```text
*.emerg :omusrmsg:*
mail.* -/var/log/mail
mail.info -/var/log/mail.info
mail.warning -/var/log/mail.warn
mail.err /var/log/mail.err
news.crit -/var/log/news/news.crit
news.err -/var/log/news/news.err
news.notice -/var/log/news/news.notice
*.=warning;*.=err -/var/log/warn
*.crit /var/log/warn
*.*;mail.none;news.none -/var/log/messages
local0,local1.* -/var/log/localmessages
local2,local3.* -/var/log/localmessages
local4,local5.* -/var/log/localmessages
local6,local7.* -/var/log/localmessages
```

Execute the following command to restart rsyslogd

```text
# pkill -HUP rsyslogd
```

## 8.2.4 Create and Set Permissions on rsyslog Log Files (Scored)

Level: L1

For sites that have not implemented a secure admin group:
Create the /var/log/ directory and for each \<logfile\> listed in the /etc/rsyslog.conf file,
perform the following commands:

```text
# touch <logfile>
# chown root:root <logfile>
# chmod og-rwx <logfile>
```

For sites that have implemented a secure admin group:
Create the /var/log/ directory and for each \<logfile\> listed in the /etc/rsyslog.conf file,
perform the following commands (where is the name of the security group):

```text
# touch <logfile>
# chown root:<securegrp> <logfile>
# chmod g-wx,o-rwx<logfile>
```

## 8.2.5 Configure rsyslog to Send Logs to a Remote Log Host (Scored)

Level: L1

Edit the /etc/rsyslog.conf file and add the following line (where logfile.example.com is
the name of your central log host).

```text
*.* @@loghost.example.com
# Execute the following command to restart rsyslogd
# pkill -HUP rsyslogd
```

Note: The double "at" sign (@@) directs rsyslog to use TCP to send log messages to the
server, which is a more reliable transport mechanism than the default UDP protocol.

## 8.2.6 Accept Remote rsyslog Messages Only on Designated Log Hosts (Not Scored)

Level: L1

For hosts that are designated as log hosts, edit the /etc/rsyslog.conf file and un-
comment the following lines:

```text
$ModLoad imtcp.so
$InputTCPServerRun 514
```

Execute the following command to restart rsyslogd:

```text
# pkill -HUP rsyslogd
```

## 8.3.1 Install AIDE (Scored)

Level: L2

Use yum to install AIDE (-y option may be used to assume yes at all prompts):

```text
# zypper install aide
<Output messages from zypper install>
Installing: aide-<version>....................[done]
```

Initialize AIDE:

```text
# /usr/bin/aide --init
```

Note: The prelinking feature can interfere with AIDE because it alters binaries to speed up
their start up times.  Run /usr/sbin/prelink -ua to restore the binaries to their
prelinked state, thus avoiding false positives from AIDE.

## 8.3.2 Implement Periodic Execution of File Integrity (Scored)

Level: L2

Execute the following command:

```text
# crontab -u root -e
```

Add the following line to the crontab:

```text
0 5 * * * /usr/sbin/aide --check
```

Note: The checking in this instance occurs every day at 5am. Alter the frequency and time
of the checks in compliance with site policy.

## 8.4 Configure logrotate (Not Scored)

Level: L1

Edit the /etc/logrotate.d/syslog file to include appropriate system logs according to
your site policy:

```text
/var/log/warn /var/log/messages /var/log/allmessages /var/log/localmessages
/var/log/firewall /var/log/acpid /var/log/NetworkManager {
/var/log/mail /var/log/mail.info /var/log/mail.warn /var/log/mail.err { /var/log/news/news.crit /var/log/news/news.err /var/log/news/news.notice {
```

9 System Access, Authentication and Authorization
9.1 Configure cron

## 9.1.1 Enable cron Daemon (Scored)

Level: L1

```text
# systemctl enable cron
```

## 9.1.2 Set User/Group Owner and Permission on /etc/crontab (Scored)

Level: L1

```text
# chown root:root /etc/crontab
# chmod og-rwx /etc/crontab
```

## 9.1.3 Set User/Group Owner and Permission on /etc/cron.hourly (Scored)

Level: L1

```text
# chown root:root /etc/cron.hourly
# chmod og-rwx /etc/cron.hourly
```

## 9.1.4 Set User/Group Owner and Permission on /etc/cron.daily (Scored)

Level: L1

```text
# chown root:root /etc/cron.daily
# chmod og-rwx /etc/cron.daily
```

## 9.1.5 Set User/Group Owner and Permission on /etc/cron.weekly (Scored)

Level: L1

```text
# chown root:root /etc/cron.weekly
# chmod og-rwx /etc/cron.weekly
```

## 9.1.6 Set User/Group Owner and Permission on /etc/cron.monthly (Scored)

Level: L1

```text
# chown root:root /etc/cron.monthly
# chmod og-rwx /etc/cron.monthly
```

## 9.1.7 Set User/Group Owner and Permission on /etc/cron.d (Scored)

Level: L1

```text
# chown root:root /etc/cron.d
# chmod og-rwx /etc/cron.d
```

## 9.1.8 Restrict at/cron to Authorized Users (Scored)

Level: L1

```text
# /bin/rm /etc/cron.deny
# /bin/rm /etc/at.deny
# touch /etc/cron.allow
# touch /etc/at.allow
# chmod og-rwx /etc/cron.allow
# chmod og-rwx /etc/at.allow
# chown root:root /etc/cron.allow
# chown root:root /etc/at.allow
```

9.2 Configure SSH
Description: SSH is a secure, encrypted replacement for common login services such as
telnet, ftp, rlogin, rsh, and rcp.
Rationale: It is strongly recommended that sites abandon older clear-text login protocols
and use SSH to prevent session hijacking and sniffing of sensitive data off the network.

## 9.2.1 Set SSH Protocol to 2 (Scored)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
Protocol 2
```

## 9.2.2 Set LogLevel to INFO (Scored)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
LogLevel INFO
```

## 9.2.3 Set Permissions on /etc/ssh/sshd_config (Scored)

Level: L1

If the user and group ownership of the /etc/ssh/sshd_config file are incorrect, run the
following command to correct them:

```text
# chown root:root /etc/ssh/sshd_config
```

If the permissions are incorrect, run the following command to correct them:

```text
# chmod 600 /etc/ssh/sshd_config
```

## 9.2.4 Disable SSH X11 Forwarding (Scored)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
X11Forwarding no
```

## 9.2.5 Set SSH MaxAuthTries to 4 or Less (Scored)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
MaxAuthTries 4
```

## 9.2.6 Set SSH IgnoreRhosts to Yes (Scored)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
IgnoreRhosts yes
```

## 9.2.7 Set SSH HostbasedAuthentication to No (Scored)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
HostbasedAuthentication no
```

## 9.2.8 Disable SSH Root Login (Scored)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
PermitRootLogin no
```

## 9.2.9 Set SSH PermitEmptyPasswords to No (Scored)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
PermitEmptyPasswords no
```

## 9.2.10 Do Not Allow Users to Set Environment Options (Scored)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
PermitUserEnvironment no
```

## 9.2.11 Use Only Approved Cipher in Counter Mode (Scored)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
Ciphers aes128-ctr,aes192-ctr,aes256-ctr
```

## 9.2.12 Set Idle Timeout Interval for User Login (Scored)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
ClientAliveInterval 300
ClientAliveCountMax 0
```

## 9.2.13 Limit Access via SSH (Scored)

Level: L1

Edit the /etc/ssh/sshd_config file to set one or more of the parameter as follows:

```text
AllowUsers <userlist>
AllowGroups <grouplist>
DenyUsers <userlist>
DenyGroups <grouplist>
```

## 9.2.14 Set SSH Banner (Scored)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
Banner /etc/issue.net
```

9.3 Configure PAM
PAM (Pluggable Authentication Modules) is a service that implements modular
authentication modules on UNIX systems. PAM is implemented as a set of shared objects
that are loaded and executed when a program needs to authenticate a user. Files for PAM
are typically located in the /etc/pam.d directory. PAM must be carefully configured to
secure system authentication. While this section covers some of PAM, please consult other
PAM resources to fully understand the configuration capabilities.

## 9.3.1 Set Password Creation Requirement Parameters Using pam_cracklib (Scored)

Level: L1

```text
# pam-config -a --cracklib --cracklib-retry=3 --cracklib-minlen=14 --cracklib-
dcredit=-1 --cracklib-ucredit=-1 --cracklib-ocredit=-1 --cracklib-lcredit=-1
```

## 9.3.2 Set Lockout for Failed Password Attempts (Not Scored)

Level: L1

Edit the /etc/pam.d/login file and add the auth line below:

```text
auth required pam_tally2.so onerr=fail audit silent deny=5 unlock_time=900
```

Note: If a user has been locked out because they have reached the maximum consecutive
failure count defined by deny= in the pam_tally2.so module, the user can be unlocked by
issuing the command /sbin/pam_tally2 -u \<username\> --reset. This command sets the
failed count to 0, effectively unlocking the user.

## 9.3.3 Limit Password Reuse (Scored)

Level: L1

```text
# pam-config -a --pwhistory --pwhistory-remember=5
```

Note: The default password setting in this document is the last 5 passwords. Change this
number to conform to your site's password policy.

## 9.4 Restrict root Login to System Console (Not Scored)

Level: L1

Remove entries for any consoles that are not in a physically secure location.

## 9.5 Restrict Access to the su Command (Scored)

Level: L1

ad the following line to the /etc/pam.d/su file.

```text
auth required pam_wheel.so use_uid
```

Once this is done, create a comma separated list of users in the wheel statement in the
/etc/group file.
10 User Accounts and Environment
This section provides guidance on setting up secure defaults for system and user accounts
and their environment. Guidance for monitoring these settings and others that may change
over time is provided in Section 10 System Maintenance.
10.1 Set Shadow Password Suite Parameters (/etc/login.defs)
While a majority of the password control parameters have been moved to PAM, some
parameters are still available through the shadow password suite. Any changes made to
/etc/login.defs will only be applied if the usermod command is used. If userIDs are
added a different way, use the chage command to effect changes to individual userIDs.

## 10.1.1 Set Password Expiration Days (Scored)

Level: L1

Set the PASS_MAX_DAYS parameter to 90 in /etc/login.defs:

```text
PASS_MAX_DAYS 90
```

Modify active user parameters to match:
# chage --maxdays 90 \<user\>

## 10.1.2 Set Password Change Minimum Number of Days (Scored)

Level: L1

Set the PASS_MIN_DAYS parameter to 7 in /etc/login.defs:

```text
PASS_MIN_DAYS 7
```

Modify active user parameters to match:
# chage --mindays 7 \<user\>

## 10.1.3 Set Password Expiring Warning Days (Scored)

Level: L1

Set the PASS_WARN_AGE parameter to 7 in /etc/login.defs:

```text
PASS_WARN_AGE 7
```

Modify active user parameters to match:
# chage --warndays 7 \<user\>

## 10.2 Disable System Accounts (Scored)

Level: L1

Accounts that have been locked are prohibited from running commands on the
system.  Such accounts are not able to login to the system nor are they able to use
scheduled execution facilities such as cron.  To make sure system accounts cannot be
accessed, using the following script:

```text
#!/bin/bash
for user in `awk -F: '($3 < 500) {print $1 }' /etc/passwd`; do
   if [ $user != "root" ]
   then
      /usr/sbin/usermod -L $user
      if [ $user != "sync" ] && [ $user != "shutdown" ] && [ $user != "halt" ]
      then
         /usr/sbin/usermod -s /sbin/nologin $user
      fi
   fi
done
```

## 10.3 Set Default Group for root Account (Scored)

Level: L1

```text
# usermod -g 0 root
```

## 10.4 Set Default umask for Users (Scored)

Level: L1

Run the following to set the umask parameter as shown:

```text
pam-config -a --umask --umask-umask=0077
```

## 10.5 Lock Inactive User Accounts (Scored)

Level: L1

```text
# useradd -D -f 35
```

11 Warning Banners
Presenting a warning message prior to the normal user login may assist the prosecution of
trespassers on the computer system. Changing some of these login banners also has the
side effect of hiding OS version information and other detailed system information from
attackers attempting to target specific exploits at a system.
Guidelines published by the US Department of Defense require that warning messages
include at least the name of the organization that owns the system, the fact that the system
is subject to monitoring and that such monitoring is in compliance with local statutes, and
that use of the system implies consent to such monitoring. It is important that the
organization's legal counsel review the content of all messages before any system
modifications are made, as these warning messages are inherently site-specific. More
information (including citations of relevant case law) can be found at
http://www.justice.gov/criminal/cybercrime/
Note: The text provided in the remediation actions for these items is intended as an
example only. Please edit to include the specific text for your organization as approved by
your legal department.

## 11.1 Set Warning Banner for Standard Login Services (Scored)

Level: L1

```text
# touch /etc/motd
# echo "Authorized uses only. All activity may be \
monitored and reported." > /etc/issue
# echo "Authorized uses only. All activity may be \
monitored and reported." > /etc/issue.net
# chown root:root /etc/motd
# chmod 644 /etc/motd
# chown root:root /etc/issue
# chmod 644 /etc/issue
# chown root:root /etc/issue.net
# chmod 644 /etc/issue.net
```

## 11.2 Remove OS Information from Login Warning Banners (Scored)

Level: L1

Edit the /etc/motd, /etc/issue and /etc/issue.net files and remove any lines
containing \m, \r, \s or \v.

## 11.3 Set Graphical Warning Banner (Not Scored)

Level: L1

Set the GreetString parameter under the [X-*-Greeter] section in
/usr/share/kde4/config/kdm/kdmrc file:

```text
GreetString=Authorized users only. All activity may be monitored and reported.
```

Set GDM warning banner:

```text
# /bin/su -s /bin/sh gdm
# gconftool-2 -direct -config-source=xml:readwrite:$HOME/.gconf -type bool -set /apps/gdm/simple-greeter/banner_message_enable true
# gconftool-2 -direct -config-source=xml:readwrite:$HOME/.gconf -t string -s
/apps/gdm/simple-greeter/banner_message_text "Authorized uses only. All activity may
be monitored and reported."
```

Restart gdm for these settings to take effect.
12 Verify System File Permissions

## 12.1 Verify System File Permissions (Not Scored)

Level: L2

Correct any discrepancies found and rerun the command until output is clean or risk is
mitigated or accepted.

## 12.2 Verify Permissions on /etc/passwd (Scored)

Level: L1

If the permissions of the /etc/passwd file are incorrect, run the following command to
correct them:

```text
# /bin/chmod 644 /etc/passwd
```

## 12.3 Verify Permissions on /etc/shadow (Scored)

Level: L1

If the permissions of the /etc/shadow file are incorrect, run the following commands to
correct them:

```text
# /bin/chmod o-rwx,g-rw /etc/shadow
```

## 12.4 Verify Permissions on /etc/group (Scored)

Level: L1

If the permissions of the /etc/group file are incorrect, run the following command to
correct them:

```text
# /bin/chmod 644 /etc/group
```

## 12.5 Verify User/Group Ownership on /etc/passwd (Scored)

Level: L1

If the user and group ownership of the /etc/passwd file are incorrect, run the following
command to correct them:

```text
# /bin/chown root:root /etc/passwd
```

## 12.6 Verify User/Group Ownership on /etc/shadow (Scored)

Level: L1

If the ownership of the /etc/shadow file are incorrect, run the following command to
correct them:

```text
# /bin/chown root:shadow /etc/shadow
```

## 12.7 Verify User/Group Ownership on /etc/group (Scored)

Level: L1

If the ownership of the /etc/group file are incorrect, run the following command to
correct them:

```text
# /bin/chown root:root /etc/group
```

## 12.8 Find World Writable Files (Not Scored)

Level: L1

Removing write access for the "other" category (chmod o-w \<filename\>) is advisable, but
always consult relevant vendor documentation to avoid breaking any application
dependencies on a given file.

## 12.9 Find Un-owned Files and Directories (Scored)

Level: L1

Locate files that are owned by users or groups not listed in the system configuration files,
and reset the ownership of these files to some active user on the system as appropriate.

## 12.10 Find Un-grouped Files and Directories (Scored)

Level: L1

Locate files that are owned by users or groups not listed in the system configuration files,
and reset the ownership of these files to some active user on the system as appropriate.

## 12.11 Find SUID System Executables (Not Scored)

Level: L1

Ensure that no rogue set-UID programs have been introduced into the system. Review the
files returned by the action in the Audit section and confirm the the integrity of these
binaries with the rpm -V command.  Details on the rpm -V command is described in more
detail in 12.1 and in the RPM documentation.

## 12.12 Find SGID System Executables (Not Scored)

Level: L1

Ensure that no rogue set-GID programs have been introduced into the system. Review the
files returned by the action in the Audit section and confirm the the integrity of these
binaries with the rpm -V command.  Details on the rpm -V command is described in more
detail in 12.1 and in the RPM documentation.
13 Review User and Group Settings
This section provides guidance on securing aspects of the users and groups.

## 13.1 Ensure Password Fields are Not Empty (Scored)

Level: L1

If any accounts in the /etc/shadow file do not have a password, run the following
command to lock the account until it can be determined why it does not have a password:

```text
# /usr/bin/passwd -l <username>
```

Also, check to see if the account is logged in and investigate what it is being used for to
determine if it needs to be forced off.

## 13.2 Verify No Legacy "+" Entries Exist in /etc/passwd File (Scored)

Level: L1

Delete these entries if they exist.

## 13.3 Verify No Legacy "+" Entries Exist in /etc/shadow File (Scored)

Level: L1

Delete these entries if they exist.

## 13.4 Verify No Legacy "+" Entries Exist in /etc/group File (Scored)

Level: L1

Delete these entries if they exist.

## 13.5 Verify No UID 0 Accounts Exist Other Than root (Scored)

Level: L1

Delete any other entries that are displayed.

## 13.6 Ensure root PATH Integrity (Scored)

Level: L1

Correct or justify any items discovered in the Audit step.

## 13.7 Check Permissions on User Home Directories (Scored)

Level: L1

Making global modifications to user home directories without alerting the user community
can result in unexpected outages and unhappy users. Therefore, it is recommended that a
monitoring policy be established to report user file permissions and determine the action
to be taken in accordance with site policy.

## 13.8 Check User Dot File Permissions (Scored)

Level: L1

Making global modifications to users' files without alerting the user community can result
in unexpected outages and unhappy users. Therefore, it is recommended that a monitoring
policy be established to report user dot file permissions and determine the action to be
taken in accordance with site policy.

## 13.9 Check Permissions on User .netrc Files (Scored)

Level: L1

Making global modifications to users' files without alerting the user community can result
in unexpected outages and unhappy users. Therefore, it is recommended that a monitoring
policy be established to report user .netrc file permissions and determine the action to be
taken in accordance with site policy.

## 13.10 Check for Presence of User .rhosts Files (Scored)

Level: L1

If any users have .rhosts files determine why they have them.

## 13.11 Check Groups in /etc/passwd (Scored)

Level: L1

Analyze the output of the Audit step above and perform the appropriate action to correct
any discrepancies found.

## 13.12 Check That Users Are Assigned Valid Home Directories (Scored)

Level: L1

If any users' home directories do not exist, create them and make sure the respective user
owns the directory.  Users without assigned should be removed or assigned a home
directory as appropriate.

## 13.13 Check User Home Directory Ownership (Scored)

Level: L1

Change the ownership any home directories that are not owned by the defined user to the
correct user.

## 13.14 Check for Duplicate UIDs (Scored)

Level: L1

Based on the results of the script, establish unique UIDs and review all files owned by the
shared UID to determine which UID they are supposed to belong to.

## 13.15 Check for Duplicate GIDs (Scored)

Level: L1

Based on the results of the script, establish unique GIDs and review all files owned by the
shared GID to determine which group they are supposed to belong to.

## 13.16 Check for Duplicate User Names (Scored)

Level: L1

Based on the results of the script, establish unique user names for the users. File
ownerships will automatically reflect the change as long as the users have unique UIDs.

## 13.17 Check for Duplicate Group Names (Scored)

Level: L1

Based on the results of the script, establish unique names for the user groups. File group
ownerships will automatically reflect the change as long as the groups have unique GIDs.

## 13.18 Check for Presence of User .netrc Files (Scored)

Level: L1

Making global modifications to users' files without alerting the user community can result
in unexpected outages and unhappy users. Therefore, it is recommended that a monitoring
policy be established to report user .netrc files and determine the action to be taken in
accordance with site policy.

## 13.19 Check for Presence of User .forward Files (Scored)

Level: L1

```text
Making global modifications to users' files without alerting the user community can
result in unexpected outages and unhappy users. Therefore, it is recommended that a
monitoring policy be established to report user .forward files and determine the
action to be taken in accordance with site policy.
```

## 13.20 Ensure shadow group is empty (Scored)

Level: L1

```text
Remove all users from the shadow group, and change the primary group of any users with
shadow as their primary group.
```

Control Set
Correctly
Yes No
1 Patching and Software Updates
1.1 Install Updates, Patches and Additional Security Software (Not
 
Scored)
2 Filesystem Configuration
2.1 Create Separate Partition for /tmp (Scored)  
 2.2 Set nodev option for /tmp Partition (Scored)
 2.3 Set nosuid option for /tmp Partition (Scored)
 2.4 Set noexec option for /tmp Partition (Scored)
 2.5 Create Separate Partition for /var (Scored)
2.6 Bind Mount the /var/tmp directory to /tmp (Scored)  
2.7 Create Separate Partition for /var/log (Scored)  
2.8 Create Separate Partition for /var/log/audit (Scored)  
2.9 Create Separate Partition for /home (Scored)  
2.10 Add nodev Option to /home (Scored)  
2.11 Add nodev Option to Removable Media Partitions (Not Scored)  
2.12 Add noexec Option to Removable Media Partitions (Not Scored)  
2.13 Add nosuid Option to Removable Media Partitions (Not Scored)  
2.14 Add nodev Option to /dev/shm Partition (Scored)  
2.15 Add nosuid Option to /dev/shm Partition (Scored)  
2.16 Add noexec Option to /dev/shm Partition (Scored)  
2.17 Set Sticky Bit on All World-Writable Directories (Scored)  
2.18 Disable Mounting of cramfs Filesystems (Not Scored)  
2.19 Disable Mounting of freevxfs Filesystems (Not Scored)  
2.20 Disable Mounting of jffs2 Filesystems (Not Scored)  
2.21 Disable Mounting of hfs Filesystems (Not Scored)  
2.22 Disable Mounting of hfsplus Filesystems (Not Scored)  
2.23 Disable Mounting of squashfs Filesystems (Not Scored)  
2.24 Disable Mounting of udf Filesystems (Not Scored)  
2.25 Disable Automounting (Scored)  
3 Secure Boot Settings
3.1 Set User/Group Owner on bootloader config (Scored)  
3.2 Set Permissions on bootloader config (Scored)  
3.3 Set Boot Loader Password (Scored)  
4 Additional Process Hardening
4.1 Restrict Core Dumps (Scored)  
4.2 Enable XD/NX Support on 32-bit x86 Systems (Not Scored)  
4.3 Enable Randomized Virtual Memory Region Placement (Scored)  
4.4 Disable Prelink (Scored)  
4.5 Activate AppArmor (Scored)  
5 OS Services
5.1 Ensure Legacy Services are Not Enabled
5.1.1 Ensure NIS Server is not enabled (Scored)  
5.1.2 Ensure NIS Client is not installed (Scored)  
5.1.3 Ensure rsh server is not enabled (Scored)  
5.1.4 Ensure rsh client is not installed (Scored)  
5.1.5 Ensure talk server is not enabled (Scored)  
5.1.6 Ensure talk client is not installed (Scored)  
5.1.7 Ensure telnet server is not enabled (Scored)  
5.1.8 Ensure tftp-server is not enabled (Scored)  
5.1.9 Ensure xinetd is not enabled (Scored)  
5.2 Ensure chargen-udp is not enabled (Scored)  
5.3 Ensure chargen is not enabled (Scored)  
5.4 Ensure daytime-udp is not enabled (Scored)  
5.5 Ensure daytime is not enabled (Scored)  
5.6 Ensure echo-udp is not enabled (Scored)  
5.7 Ensure echo is not enabled (Scored)  
5.8 Ensure discard-udp is not enabled (Scored)  
5.9 Ensure discard is not enabled (Scored)  
5.10 Ensure time-udp is not enabled (Scored)  
5.11 Ensure time is not enabled (Scored)  
6 Special Purpose Services
 6.1 Ensure X Windows is not installed (Scored)
6.2 Ensure Avahi Server is not enabled (Scored)  
 6.3 Ensure print server is not enabled (Not Scored)
 6.4 Ensure DHCP Server is not enabled (Scored)
 6.5 Configure Network Time Protocol (NTP) (Scored)
 6.6 Ensure LDAP is not enabled (Not Scored)
6.7 Ensure NFS and RPC are not enabled (Not Scored)  
6.8 Ensure DNS Server is not enabled (Not Scored)  
6.9 Ensure FTP Server is not enabled (Not Scored)  
6.10 Ensure HTTP Server is not enabled (Not Scored)  
6.11 Ensure IMAP and POP server is not enabled (Not Scored)  
6.12 Ensure Samba is not enabled (Not Scored)  
6.13 Ensure HTTP Proxy Server is not enabled (Not Scored)  
6.14 Ensure SNMP Server is not enabled (Not Scored)  
6.15 Configure Mail Transfer Agent for Local-Only Mode (Scored)  
6.16 Ensure rsync service is not enabled (Scored)  
6.17 Ensure Biosdevname is not enabled (Scored)  
7 Network Configuration and Firewalls
7.1 Modify Network Parameters (Host Only)
7.1.1 Disable IP Forwarding (Scored)  
7.1.2 Disable Send Packet Redirects (Scored)  
7.2 Modify Network Parameters (Host and Router)
7.2.1 Disable Source Routed Packet Acceptance (Scored)  
7.2.2 Disable ICMP Redirect Acceptance (Scored)  
7.2.3 Disable Secure ICMP Redirect Acceptance (Scored)  
7.2.4 Log Suspicious Packets (Scored)  
7.2.5 Enable Ignore Broadcast Requests (Scored)  
7.2.6 Enable Bad Error Message Protection (Scored)  
7.2.7 Enable RFC-recommended Source Route Validation (Scored)  
7.2.8 Enable TCP SYN Cookies (Scored)  
7.3 Configure IPv6
7.3.1 Disable IPv6 Router Advertisements (Not Scored)  
7.3.2 Disable IPv6 Redirect Acceptance (Not Scored)  
7.3.3 Disable IPv6 (Not Scored)  
7.4 Install TCP Wrappers
7.4.1 Install TCP Wrappers (Scored)  
7.4.2 Create /etc/hosts.allow (Not Scored)  
7.4.3 Verify Permissions on /etc/hosts.allow (Scored)  
7.4.4 Create /etc/hosts.deny (Not Scored)  
7.4.5 Verify Permissions on /etc/hosts.deny (Scored)  
7.5 Uncommon Network Protocols
7.5.1 Disable DCCP (Not Scored)  
 7.5.2 Disable SCTP (Not Scored)
7.5.3 Disable RDS (Not Scored)  
 7.5.4 Disable TIPC (Not Scored)
 7.6 Deactivate Wireless Interfaces (Not Scored)
 7.7 SuSEfirewall2 is active (Scored)
 7.8 Limit access to trusted networks (Not Scored)
8 Logging and Auditing
8.1 Configure System Accounting (auditd)
8.1.1 Configure Data Retention
8.1.1.1 Configure Audit Log Storage Size (Not Scored)  
8.1.1.2 Disable System on Audit Log Full (Not Scored)  
8.1.1.3 Keep All Auditing Information (Scored)  
8.1.2 Enable auditd Service (Scored)  
8.1.3 Enable Auditing for Processes That Start Prior to auditd (Scored)  
8.1.4 Record Events That Modify Date and Time Information (Scored)  
8.1.5 Record Events That Modify User/Group Information (Scored)  
8.1.6 Record Events That Modify the System's Network Environment
 
(Scored)
8.1.7 Record Events That Modify the System's Mandatory Access
 
Controls (Scored)
8.1.8 Collect Login and Logout Events (Scored)  
8.1.9 Collect Session Initiation Information (Scored)  
8.1.10 Collect Discretionary Access Control Permission Modification
 
Events (Scored)
8.1.11 Collect Unsuccessful Unauthorized Access Attempts to Files
 
(Scored)
8.1.12 Collect Use of Privileged Commands (Scored)  
8.1.13 Collect Successful File System Mounts (Scored)  
 8.1.14 Collect File Deletion Events by User (Scored)
8.1.15 Collect Changes to System Administration Scope (sudoers)
 
(Scored)
8.1.16 Collect System Administrator Actions (sudolog) (Scored)  
8.1.17 Collect Kernel Module Loading and Unloading (Scored)  
8.1.18 Make the Audit Configuration Immutable (Scored)  
8.2 Configure rsyslog
8.2.1 Install the rsyslog package (Scored)  
8.2.2 Ensure the rsyslog Service is activated (Scored)  
8.2.3 Configure /etc/rsyslog.conf (Not Scored)  
8.2.4 Create and Set Permissions on rsyslog Log Files (Scored)  
8.2.5 Configure rsyslog to Send Logs to a Remote Log Host (Scored)  
8.2.6 Accept Remote rsyslog Messages Only on Designated Log Hosts
 
(Not Scored)
8.3 Advanced Intrusion Detection Environment (AIDE)
8.3.1 Install AIDE (Scored)  
8.3.2 Implement Periodic Execution of File Integrity (Scored)  
8.4 Configure logrotate (Not Scored)  
9 System Access, Authentication and Authorization
9.1 Configure cron
9.1.1 Enable cron Daemon (Scored)  
9.1.2 Set User/Group Owner and Permission on /etc/crontab (Scored)  
9.1.3 Set User/Group Owner and Permission on /etc/cron.hourly
 
(Scored)
9.1.4 Set User/Group Owner and Permission on /etc/cron.daily
 
(Scored)
9.1.5 Set User/Group Owner and Permission on /etc/cron.weekly
 
(Scored)
9.1.6 Set User/Group Owner and Permission on /etc/cron.monthly
 
(Scored)
9.1.7 Set User/Group Owner and Permission on /etc/cron.d (Scored)  
9.1.8 Restrict at/cron to Authorized Users (Scored)  
9.2 Configure SSH
9.2.1 Set SSH Protocol to 2 (Scored)  
9.2.2 Set LogLevel to INFO (Scored)  
9.2.3 Set Permissions on /etc/ssh/sshd_config (Scored)  
9.2.4 Disable SSH X11 Forwarding (Scored)  
9.2.5 Set SSH MaxAuthTries to 4 or Less (Scored)  
9.2.6 Set SSH IgnoreRhosts to Yes (Scored)  
9.2.7 Set SSH HostbasedAuthentication to No (Scored)  
9.2.8 Disable SSH Root Login (Scored)  
9.2.9 Set SSH PermitEmptyPasswords to No (Scored)  
9.2.10 Do Not Allow Users to Set Environment Options (Scored)  
9.2.11 Use Only Approved Cipher in Counter Mode (Scored)  
9.2.12 Set Idle Timeout Interval for User Login (Scored)  
9.2.13 Limit Access via SSH (Scored)  
9.2.14 Set SSH Banner (Scored)  
9.3 Configure PAM
9.3.1 Set Password Creation Requirement Parameters Using
 
pam_cracklib (Scored)
9.3.2 Set Lockout for Failed Password Attempts (Not Scored)  
9.3.3 Limit Password Reuse (Scored)  
9.4 Restrict root Login to System Console (Not Scored)  
9.5 Restrict Access to the su Command (Scored)  
10 User Accounts and Environment
10.1 Set Shadow Password Suite Parameters (/etc/login.defs)
10.1.1 Set Password Expiration Days (Scored)  
10.1.2 Set Password Change Minimum Number of Days (Scored)  
10.1.3 Set Password Expiring Warning Days (Scored)  
10.2 Disable System Accounts (Scored)  
10.3 Set Default Group for root Account (Scored)  
10.4 Set Default umask for Users (Scored)  
10.5 Lock Inactive User Accounts (Scored)  
11 Warning Banners
11.1 Set Warning Banner for Standard Login Services (Scored)  
11.2 Remove OS Information from Login Warning Banners (Scored)  
11.3 Set Graphical Warning Banner (Not Scored)  
12 Verify System File Permissions
12.1 Verify System File Permissions (Not Scored)  
12.2 Verify Permissions on /etc/passwd (Scored)  
12.3 Verify Permissions on /etc/shadow (Scored)  
 12.4 Verify Permissions on /etc/group (Scored)
12.5 Verify User/Group Ownership on /etc/passwd (Scored)  
 12.6 Verify User/Group Ownership on /etc/shadow (Scored)
 12.7 Verify User/Group Ownership on /etc/group (Scored)
 12.8 Find World Writable Files (Not Scored)
 12.9 Find Un-owned Files and Directories (Scored)
12.10 Find Un-grouped Files and Directories (Scored)  
12.11 Find SUID System Executables (Not Scored)  
12.12 Find SGID System Executables (Not Scored)  
13 Review User and Group Settings
13.1 Ensure Password Fields are Not Empty (Scored)  
13.2 Verify No Legacy "+" Entries Exist in /etc/passwd File (Scored)  
13.3 Verify No Legacy "+" Entries Exist in /etc/shadow File (Scored)  
13.4 Verify No Legacy "+" Entries Exist in /etc/group File (Scored)  
13.5 Verify No UID 0 Accounts Exist Other Than root (Scored)  
13.6 Ensure root PATH Integrity (Scored)  
13.7 Check Permissions on User Home Directories (Scored)  
13.8 Check User Dot File Permissions (Scored)  
13.9 Check Permissions on User .netrc Files (Scored)  
13.10 Check for Presence of User .rhosts Files (Scored)  
13.11 Check Groups in /etc/passwd (Scored)  
13.12 Check That Users Are Assigned Valid Home Directories (Scored)  
13.13 Check User Home Directory Ownership (Scored)  
13.14 Check for Duplicate UIDs (Scored)  
13.15 Check for Duplicate GIDs (Scored)  
13.16 Check for Duplicate User Names (Scored)  
13.17 Check for Duplicate Group Names (Scored)  
13.18 Check for Presence of User .netrc Files (Scored)  
13.19 Check for Presence of User .forward Files (Scored)  
13.20 Ensure shadow group is empty (Scored)  
Appendix: Change History
Date Version Changes for this version
07-06-2015 1.0.0 Initial Release
