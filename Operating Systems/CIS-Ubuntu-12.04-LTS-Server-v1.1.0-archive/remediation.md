# Remediation steps - CIS Ubuntu 12.04 LTS Server Benchmark v1.1.0 (archived)

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 Install Updates, Patches and Additional Security Software (Not Scored)

Level: L1

Run the following command to update all packages on the system:

```text
# apt-get upgrade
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

Level: L1

For new installations, during installation create a custom partition setup and specify a
separate partition for /tmp.
For systems that were previously installed, use the Logical Volume Manager (LVM) to create
partitions.

## 2.2 Set nodev option for /tmp Partition (Scored)

Level: L1

Edit the /etc/fstab file and add nodev to the fourth field (mounting options). See the
fstab(5) manual page for more information.

```text
# mount -o remount,nodev /tmp
```

## 2.3 Set nosuid option for /tmp Partition (Scored)

Level: L1

Edit the /etc/fstab file and add nosuid to the fourth field (mounting options). See the
fstab(5) manual page for more information.

```text
# mount -o remount,nosuid /tmp
```

## 2.4 Set noexec option for /tmp Partition (Scored)

Level: L1

Edit the /etc/fstab file and add noexec to the fourth field (mounting options). See the
fstab(5) manual page for more information.

```text
# mount -o remount,noexec /tmp
```

## 2.5 Create Separate Partition for /var (Scored)

Level: L1

For new installations, during installation create a custom partition setup and specify a
separate partition for /var.
For systems that were previously installed, use the Logical Volume Manager (LVM) to create
partitions.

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

Level: L1

For new installations, during installation create a custom partition setup and specify a
separate partition for /var/log.
For systems that were previously installed, use the Logical Volume Manager (LVM) to create
partitions.

## 2.8 Create Separate Partition for /var/log/audit (Scored)

Level: L1

For new installations, during installation create a custom partition setup and specify a
separate partition for /var/log/audit.
For systems that were previously installed, use the Logical Volume Manager (LVM) to create
partitions.

## 2.9 Create Separate Partition for /home (Scored)

Level: L1

For new installations, during installation create a custom partition setup and specify a
separate partition for /home.
For systems that were previously installed, use the Logical Volume Manager (LVM) to create
partitions.

## 2.10 Add nodev Option to /home (Scored)

Level: L1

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

## 2.14 Add nodev Option to /run/shm Partition (Scored)

Level: L1

Edit the /etc/fstab file and add nodev to the fourth field (mounting options of entries
that have mount points that contain /run/shm. See the fstab(5) manual page for more
information.

```text
# mount -o remount,nodev /run/shm
```

## 2.15 Add nosuid Option to /run/shm Partition (Scored)

Level: L1

Edit the /etc/fstab file and add nosuid to the fourth field (mounting options). Look for
entries that have mount points that contain /run/shm. See the fstab(5) manual page for
more information.

```text
# mount -o remount,nosuid /run/shm
```

## 2.16 Add noexec Option to /run/shm Partition (Scored)

Level: L1

Edit the /etc/fstab file and add noexec to the fourth field (mounting options). Look for
entries that have mount points that contain /run/shm. See the fstab(5) manual page for
more information.

```text
# mount -o remount,noexec /run/shm
```

## 2.17 Set Sticky Bit on All World-Writable Directories (Scored)

Level: L1

```text
# df --local -P | awk {'if (NR!=1) print $6'} | xargs -I '{}' find '{}' -xdev -type d
-perm -0002 2>/dev/null | xargs chmod a+t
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

Remove or comment out start lines in /etc/init/autofs.conf:

```text
#start on runlevel [2345]
```

3 Secure Boot Settings

## 3.1 Set User/Group Owner on bootloader config (Scored)

Level: L1

Run the following to change ownership of /boot/grub/grub.cfg:

```text
# chown root:root /boot/grub/grub.cfg
```

## 3.2 Set Permissions on bootloader config (Scored)

Level: L1

Run the following to set the permissions fro /boot/grub/grub.cfg:

```text
# chmod og-rwx /boot/grub/grub.cfg
```

## 3.3 Set Boot Loader Password (Scored)

Level: L1

Create an encrypted password with grub-md5-crypt:

```text
# grub-mkpasswd-pbkdf2
Enter password: <password>
Reenter password: <password>
Your PBKDF2 is <encrypted-password>
```

Add the following into /etc/grub.d/00_header or a custom /etc/grub.d configuration
file:
cat \<\<EOF set
superusers="\<user-list\>"
password_pbkdf2 \<user\> \<encrypted-password\> EOF
Run the following to update the grub configuration:

```text
# update-grub
```

## 3.4 Require Authentication for Single-User Mode (Scored)

Level: L1

Run the following command and follow the prompts to set a password for the root user:

```text
# passwd root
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

Uninstall the apport and whoopsie packages or comment out any start lines in
/etc/init/apport.conf and /etc/init/whoopsie.conf files:

```text
#start on runlevel [2345]
```

## 4.2 Enable XD/NX Support on 32-bit x86 Systems (Not Scored)

Level: L1

On 32 bit systems install a kernel with PAE support, no installation is required on 64 bit
systems:
If necessary configure your bootloader to load the new kernel and reboot the system.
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
# apt-get purge prelink
```

## 4.5 Activate AppArmor (Scored)

Level: L2 , L1

Install apparmor and apparmor-utils if missing (additional profiles can be found in the
apparmor-profiles package):

```text
# apt-get install apparmor apparmor-utils
```

Remove apparmor=0 from all kernels in /boot/grub/menu.lst:

```text
kernel /boot/vmlinuz-3.0.80-0.7-ec2 root=/dev/sda1 xencons=xvc0 console=xvc0
splash=silent showopts
```

Set all profiles to enforce mode:

```text
# aa-enforce /etc/apparmor.d/*
```

Any unconfined processes may need to have a profile created or activated for them and then
be restarted.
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
Note: The audit items in the section check to see if the packages are listed in the package
management database and installed. It could be argued that someone may have installed
them separately. However, this is also true for any other type of rogue software. It is beyond
the scope of this benchmark to address software that is installed using nonstandard
methods and installation directories. 5.1.1 Ensure NIS is not installed (Scored)
Uninstall the nis package:

```text
# apt-get purge nis
```

## 5.1.2 Ensure rsh server is not enabled (Scored)

Level: L1

Remove or comment out any shell, login, or exec lines in /etc/inetd.conf:

```text
#shell           stream  tcp     nowait  root    /usr/sbin/tcpd  /usr/sbin/in.rshd
#login           stream  tcp     nowait  root    /usr/sbin/tcpd  /usr/sbin/in.rlogind
#exec            stream  tcp     nowait  root    /usr/sbin/tcpd  /usr/sbin/in.rexecd
```

## 5.1.3 Ensure rsh client is not installed (Scored)

Level: L1

Uninstall the rsh-client and rsh-reload-client packages:

```text
# apt-get purge rsh-client rsh-reload-client
```

## 5.1.4 Ensure talk server is not enabled (Scored)

Level: L1

Remove or comment out any talk or ntalk lines in /etc/inetd.conf:

```text
#talk            dgram   udp     wait    nobody.tty      /usr/sbin/in.talkd      in.ta
lkd
#ntalk           dgram   udp     wait    nobody.tty      /usr/sbin/in.ntalkd     in.nt
alkd
```

## 5.1.5 Ensure talk client is not installed (Scored)

Level: L1

Uninstall the talk package:

```text
# apt-get purge talk
```

## 5.1.6 Ensure telnet server is not enabled (Scored)

Level: L1

Remove or comment out any telnet lines in /etc/inetd.conf:

```text
#telnet stream tcp nowait telnetd /usr/sbin/tcpd /usr/sbin/in.telnetd
```

## 5.1.7 Ensure tftp-server is not enabled (Scored)

Level: L1

Remove or comment out any tftp lines in /etc/inetd.conf:
#tftp stream tcp nowait root internal

## 5.1.8 Ensure xinetd is not enabled (Scored)

Level: L1

Remove or comment out start lines in /etc/init/xinetd.conf:

```text
#start on runlevel [2345]
```

## 5.2 Ensure chargen is not enabled (Scored)

Level: L1

Remove or comment out any chargen lines in /etc/inetd.conf:
#chargen stream tcp nowait root internal

## 5.3 Ensure daytime is not enabled (Scored)

Level: L1

Remove or comment out any daytime lines in /etc/inetd.conf:
#daytime stream tcp nowait root internal 5.4
Ensure echo is not enabled (Scored)
Remove or comment out any echo lines in /etc/inetd.conf:
#echo stream tcp nowait root internal

## 5.5 Ensure discard is not enabled (Scored)

Level: L1

Remove or comment out any discard lines in /etc/inetd.conf:
#discard stream tcp nowait root internal 5.6
Ensure time is not enabled (Scored)
Remove or comment out any time lines in /etc/inetd.conf:
#time stream tcp nowait root internal
6 Special Purpose Services
This section describes services that are installed on servers that specifically need to run
these services. If any of these services are not required, it is recommended that they be
disabled or deleted from the system to reduce the potential attack surface.
Note: This section lists common packages for different services however there are alternate
packages which provide many of these services which should also be disabled or deleted if
not required.

## 6.1 Ensure the X Window system is not installed (Scored)

Level: L1

Uninstall X Windows:

```text
# apt-get purge xserver-xorg-core*
```

## 6.2 Ensure Avahi Server is not enabled (Scored)

Level: L1

Remove or comment out start lines in /etc/init/avahi-daemon.conf:

```text
#start on (filesystem
#         and started dbus)
```

## 6.3 Ensure print server is not enabled (Not Scored)

Level: L1

Remove or comment out start lines in /etc/init/cups.conf:

```text
#start on (filesystem
#          and (started dbus or runlevel [2345]))
```

## 6.4 Ensure DHCP Server is not enabled (Scored)

Level: L1

Remove or comment out start lines in /etc/init/isc-dhcp-server.conf and
/etc/init/isc-dhcp-server6.conf:

```text
#start on runlevel [2345]
```

## 6.5 Configure Network Time Protocol (NTP) (Scored)

Level: L1

Install ntp:

```text
# apt-get install ntp
```

Ensure the following lines are in /etc/ntp.conf:

```text
restrict -4 default kod nomodify notrap nopeer noquery restrict
-6 default kod nomodify notrap nopeer noquery
```

Also, make sure /etc/ntp.conf has at least one NTP server specified:

```text
server <ntp-server>
```

Note: \<ntp-server\> is the IP address or hostname of a trusted time server. Configuring an
NTP server is outside the scope of this benchmark.

## 6.6 Ensure LDAP is not enabled (Not Scored)

Level: L1

Uninstall the slapd package:

```text
# apt-get purge slapd
```

## 6.7 Ensure NFS and RPC are not enabled (Not Scored)

Level: L1

Remove or comment out start lines in /etc/init/rpcbind-boot.conf:

```text
#start on virtual-filesystems and net-device-up IFACE=lo
```

Remove any start links for nfs-kernel-server from /etc/rc*.d:

```text
# rm /etc/rc*.d/S*nfs-kernel-server
```

## 6.8 Ensure DNS Server is not enabled (Not Scored)

Level: L1

Remove any start links for bind9 from /etc/rc*.d:

```text
# rm /etc/rc*.d/S*bind9
```

## 6.9 Ensure FTP Server is not enabled (Not Scored)

Level: L1

Remove or comment out start lines in /etc/init/vsftpd.conf:

```text
#start on runlevel [2345] or net-device-up IFACE!=lo
```

## 6.10 Ensure HTTP Server is not enabled (Not Scored)

Level: L1

Remove any start links for apache2 from /etc/rc*.d:

```text
# rm /etc/rc*.d/S*apache2
```

## 6.11 Ensure IMAP and POP server is not enabled (Not Scored)

Level: L1

Remove or comment out start lines in /etc/init/dovecot.conf:

```text
#start on runlevel [2345]
```

## 6.12 Ensure Samba is not enabled (Not Scored)

Level: L1

Remove or comment out start lines in /etc/init/smbd.conf:

```text
#start on (local-filesystems and net-device-up)
```

## 6.13 Ensure HTTP Proxy Server is not enabled (Not Scored)

Level: L1

Remove or comment out start lines in /etc/init/squid3.conf:

```text
#start on runlevel [2345]
```

## 6.14 Ensure SNMP Server is not enabled (Not Scored)

Level: L1

Remove any start links for snmpd from /etc/rc*.d:

```text
# rm /etc/rc*.d/S*snmpd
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

Set RSYNC_ENABLE to false in /etc/default/rsync:

```text
RSYNC_ENABLE=false
```

## 6.17 Ensure Biosdevname is not enabled (Scored)

Level: L1

Uninstall the biosdevname package:

```text
# apt-get purge biosdevname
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

Set the net.ipv4.conf.all.send_redirects and net.ipv4.conf.default.send_redirects
parameters to 0 in /etc/sysctl.conf:

```text
net.ipv4.conf.all.send_redirects=0 net.ipv4.conf.default.send_redirects=0
```

Modify active kernel parameters to match:

```text
# /sbin/sysctl -w net.ipv4.conf.all.send_redirects=0
# /sbin/sysctl -w net.ipv4.conf.default.send_redirects=0 # /sbin/sysctl
-w net.ipv4.route.flush=1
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
net.ipv4.conf.all.accept_source_route=0 net.ipv4.conf.default.accept_source_route=0
```

Modify active kernel parameters to match:

```text
# /sbin/sysctl -w net.ipv4.conf.all.accept_source_route=0
# /sbin/sysctl -w net.ipv4.conf.default.accept_source_route=0 #
/sbin/sysctl -w net.ipv4.route.flush=1
```

## 7.2.2 Disable ICMP Redirect Acceptance (Scored)

Level: L1

Set the net.ipv4.conf.all.accept_redirects and
net.ipv4.conf.default.accept_redirects parameters to 0 in /etc/sysctl.conf:

```text
net.ipv4.conf.all.accept_redirects=0 net.ipv4.conf.default.accept_redirects=0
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
net.ipv4.conf.all.secure_redirects=0 net.ipv4.conf.default.secure_redirects=0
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
net.ipv4.conf.all.log_martians=1 net.ipv4.conf.default.log_martians=1
```

Modify active kernel parameters to match:

```text
# /sbin/sysctl -w net.ipv4.conf.all.log_martians=1
# /sbin/sysctl -w net.ipv4.conf.default.log_martians=1 # /sbin/sysctl -
w net.ipv4.route.flush=1
```

## 7.2.5 Enable Ignore Broadcast Requests (Scored)

Level: L1

Set the net.ipv4.icmp_echo_ignore_broadcasts parameter to 1 in /etc/sysctl.conf:

```text
net.ipv4.icmp_echo_ignore_broadcasts=1
```

Modify active kernel parameters to match:

```text
# /sbin/sysctl -w net.ipv4.icmp_echo_ignore_broadcasts=1 #
/sbin/sysctl -w net.ipv4.route.flush=1
```

## 7.2.6 Enable Bad Error Message Protection (Scored)

Level: L1

Set the net.ipv4.icmp_ignore_bogus_error_responses parameter to
1 in /etc/sysctl.conf:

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
net.ipv4.conf.all.rp_filter=1 net.ipv4.conf.default.rp_filter=1
```

Modify active kernel parameters to match:

```text
# /sbin/sysctl -w net.ipv4.conf.all.rp_filter=1
# /sbin/sysctl -w net.ipv4.conf.default.rp_filter=1 # /sbin/sysctl -w
net.ipv4.route.flush=1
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

Set the net.ipv6.conf.all.accept_ra and net.ipv6.conf.default.accept_ra parameter
to 0 in /etc/sysctl.conf:

```text
net.ipv6.conf.all.accept_ra=0 net.ipv6.conf.default.accept_ra=0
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
net.ipv6.conf.all.accept_redirects=0 net.ipv6.conf.default.accept_redirects=0
```

Modify active kernel parameters to match:

```text
# /sbin/sysctl -w net.ipv6.conf.all.accept_redirects=0
# /sbin/sysctl -w net.ipv6.conf.default.accept_redirects=0
# /sbin/sysctl -w net.ipv6.route.flush=1
```

## 7.3.3 Disable IPv6 (Not Scored)

Level: L1

Create or edit the file /etc/sysctl.conf and add the following lines:

```text
net.ipv6.conf.all.disable_ipv6=1
net.ipv6.conf.default.disable_ipv6=1 net.ipv6.conf.lo.disable_ipv6=1
```

Run the following command or reboot to apply the changes:

```text
# sysctl -p
```

7.4 Install TCP Wrappers

## 7.4.1 Install TCP Wrappers (Scored)

Level: L1

Install tcpd:

```text
# apt-get install tcpd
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

Use the following command to disable wireless:

```text
# nmcli nm wifi off
```

## 7.7 Ensure Firewall is active (Scored)

Level: L1

Activate ufw:

```text
# ufw enable
```

Ensure that any needed ports, such as ssh access, are configured properly first.
8 Logging and Auditing
The items in this section describe how to configure logging, log monitoring, and auditing,
using tools included in most distributions.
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
Note: For 64 bit systems that have arch as a rule parameter, you will need two rules: one for
64 bit and one for 32 bit systems. For 32 bit systems, only one rule is needed.
8.1.1 Configure Data Retention
When auditing, it is important to carefully configure the storage requirements for audit
logs. By default, auditd will max out the log files at 5MB and retain only 4 copies of them.
Older versions will be deleted. It is possible on a system that the 20 MBs of audit logs may
fill up the system causing loss of audit data. While the recommendations here provide
guidance, check your site policy for audit storage requirements.
Note: Items in this section configure auditd, ensure it is installed per 8.1.2 Install and
Enable auditd Service.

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
space_left_action = email action_mail_acct
= root admin_space_left_action = halt
```

## 8.1.1.3 Keep All Auditing Information (Scored)

Level: L2

Add the following line to the /etc/audit/auditd.conf file.

```text
max_log_file_action = keep_logs
```

## 8.1.2 Install and Enable auditd Service (Scored)

Level: L2

Install auditd:

```text
# apt-get install auditd
```

If needed create proper start links for auditd in /etc/rc*.d by running the following command
from each of the relevant directories:

```text
# ln -s ../init.d/auditd S37auditd
```

Start links should be created for run levels 2, 3, 4, and 5.

## 8.1.3 Enable Auditing for Processes That Start Prior to auditd (Scored)

Level: L2

Edit /etc/default/grub to include audit=1 as part of GRUB_CMDLINE_LINUX:

```text
GRUB_CMDLINE_LINUX="audit=1"
```

And run the following command to update the grub configuration:

```text
# update-grub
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
# Execute the following command to restart auditd #
pkill -P 1-HUP auditd
```

For 32 bit systems, add the following lines to the /etc/audit/audit.rules file.

```text
-a always,exit -F arch=b32 -S adjtimex -S settimeofday -S stime -k time-change
-a always,exit -F arch=b32 -S clock_settime -k time-change
-w /etc/localtime -p wa -k time-change
# Execute the following command to restart auditd #
pkill -P 1-HUP auditd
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
-w /etc/network -p wa -k system-locale
# Execute the following command to restart auditd #
pkill -P 1-HUP auditd
```

For 32 bit systems, add the following lines to the /etc/audit/audit.rules file.

```text
-a exit,always -F arch=b32 -S sethostname -S setdomainname -k system-locale
-w /etc/issue -p wa -k system-locale
-w /etc/issue.net -p wa -k system-locale
-w /etc/hosts -p wa -k system-locale
-w /etc/network -p wa -k system-locale
# Execute the following command to restart auditd
# pkill -P 1-HUP auditd
```

## 8.1.7 Record Events That Modify the System's Mandatory Access Controls (Scored)

Level: L2

Add the following lines to the /etc/audit/audit.rules file.

```text
Add the following lines to /etc/audit/audit.rules
-w /etc/selinux/ -p wa -k MAC-policy
# Execute the following command to restart auditd # pkill -P 1-HUP auditd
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
-a always,exit -F arch=b64 -S chmod -S fchmod -S fchmodat -F auid>=500 \ -F
auid!=4294967295 -k perm_mod
-a always,exit -F arch=b32 -S chmod -S fchmod -S fchmodat -F auid>=500 \
-F auid!=4294967295 -k perm_mod
-a always,exit -F arch=b64 -S chown -S fchown -S fchownat -S lchown -F auid>=500 \ -F auid!=4294967295 -k perm_mod
-a always,exit -F arch=b32 -S chown -S fchown -S fchownat -S lchown -F auid>=500 \ -F auid!=4294967295 -k perm_mod
-a always,exit -F arch=b64 -S setxattr -S lsetxattr -S fsetxattr -S removexattr -S \
lremovexattr -S fremovexattr -F auid>=500 -F auid!=4294967295 -k perm_mod
-a always,exit -F arch=b32 -S setxattr -S lsetxattr -S fsetxattr -S removexattr -S \
lremovexattr -S fremovexattr -F auid>=500 -F auid!=4294967295 -k perm_mod
# Execute the following command to restart auditd #
pkill -HUP -P 1 auditd
```

For 32 bit systems, add the following lines to the /etc/audit/audit.rules file.

```text
-a always,exit -F arch=b32 -S chmod -S fchmod -S fchmodat -F auid>=500 \
-F auid!=4294967295 -k perm_mod
-a always,exit -F arch=b32 -S chown -S fchown -S fchownat -S lchown -F auid>=500 \ -F auid!=4294967295 -k perm_mod
-a always,exit -F arch=b32 -S setxattr -S lsetxattr -S fsetxattr -S removexattr -S \
lremovexattr -S fremovexattr -F auid>=500 -F auid!=4294967295 -k perm_mod
# Execute the following command to restart auditd #
pkill -HUP -P 1 auditd
```

## 8.1.11 Collect Unsuccessful Unauthorized Access Attempts to Files (Scored)

Level: L2

For 64 bit systems, add the following lines to the /etc/audit/audit.rules file.

```text
-a always,exit -F arch=b64 -S creat -S open -S openat -S truncate -S ftruncate \ -F
exit=-EACCES -F auid>=500 -F auid!=4294967295 -k access
-a always,exit -F arch=b32 -S creat -S open -S openat -S truncate -S ftruncate \ -F
exit=-EACCES -F auid>=500 -F auid!=4294967295 -k access
-a always,exit -F arch=b64 -S creat -S open -S openat -S truncate -S ftruncate \ -F
exit=-EPERM -F auid>=500 -F auid!=4294967295 -k access
-a always,exit -F arch=b32 -S creat -S open -S openat -S truncate -S ftruncate \
-F exit=-EPERM -F auid>=500 -F auid!=4294967295 -k access
# Execute the following command to restart auditd #
pkill -HUP -P 1 auditd
```

For 32 bit systems, add the following lines to the /etc/audit/audit.rules file.

```text
-a always,exit -F arch=b32 -S creat -S open -S openat -S truncate -S ftruncate \
-F exit=-EACCES -F auid>=500 -F auid!=4294967295 -k access
-a always,exit -F arch=b32 -S creat -S open -S openat -S truncate -S ftruncate \
-F exit=-EPERM -F auid>=500 -F auid!=4294967295 -k access
# Execute the following command to restart auditd #
pkill -HUP -P 1 auditd
```

## 8.1.12 Collect Use of Privileged Commands (Scored)

Level: L2

To remediate this issue, the system administrator will have to execute a find command to
locate all the privileged programs and then add an audit line for each one of them. The audit
parameters associated with this are as follows:
-F path=" $1 " - will populate each file name found through the find command and
processed by awk.
-F perm=x - will write an audit record if the file is executed.
-F auid\>=500 - will write a record if the user executing the command is not a privileged
user.
-F auid!= 4294967295 - will ignore Daemon events
All audit records will be tagged with the identifier "privileged."

```text
# find PART -xdev \( -perm -4000 -o -perm -2000 \) -type f | awk '{print \
"-a always,exit -F path=" $1 " -F perm=x -F auid>=500 -F auid!=4294967295 \ -k
privileged" }'
```

Next, add those lines to the /etc/audit/audit.rules file. 8.1.13
Collect Successful File System Mounts (Scored)
For 64 bit systems, add the following lines to the /etc/audit/audit.rules file.

```text
-a always,exit -F arch=b64 -S mount -F auid>=500 -F auid!=4294967295 -k mounts
-a always,exit -F arch=b32 -S mount -F auid>=500 -F auid!=4294967295 -k mounts
# Execute the following command to restart auditd #
pkill -HUP -P 1 auditd
```

For 32 bit systems, add the following lines to the /etc/audit/audit.rules file.

```text
-a always,exit -F arch=b32 -S mount -F auid>=500 -F auid!=4294967295 -k mounts
# Execute the following command to restart auditd #
pkill -HUP -P 1 auditd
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
# Execute the following command to restart auditd #
pkill -HUP -P 1 auditd
```

For 32 bit systems, add the following to the /etc/audit/audit.rules file.

```text
-a always,exit -F arch=b32 -S unlink -S unlinkat -S rename -S renameat -F auid>=500 \
-F auid!=4294967295 -k delete
# Execute the following command to restart auditd #
pkill -P 1-HUP auditd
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

Note: The system must be configured with su disabled (See Item 9.5 Restrict Access to the
su Command) to force all command execution through sudo. This will not be effective on the
console, as administrators can log in as root.

## 8.1.17 Collect Kernel Module Loading and Unloading (Scored)

Level: L2

Add the following lines to the /etc/audit/audit.rules file.

```text
-w /sbin/insmod -p x -k modules
-w /sbin/rmmod -p x -k modules
-w /sbin/modprobe -p x -k modules
For 32 bit systems, add
-a always,exit -F arch=b32 -S init_module -S delete_module -k modules For 64 bit
systems, add
-a always,exit -F arch=b64 -S init_module -S delete_module -k modules
```

## 8.1.18 Make the Audit Configuration Immutable (Scored)

Level: L2

Add the following lines to the /etc/audit/audit.rules file.

```text
-e 2
```

Note: This must be the last line in the /etc/audit/audit.rules file
8.2 Configure rsyslog
The rsyslog software is recommended as a replacement for the default syslogd daemon and
provides improvements over syslogd, such as connection-oriented (i.e. TCP) transmission
of logs, the option to log to database formats, and the encryption of log data en route to a
central logging server.

## 8.2.1 Install the rsyslog package (Scored)

Level: L1

Install the rsyslog package:

```text
# apt-get install rsyslog
```

## 8.2.2 Ensure the rsyslog Service is activated (Scored)

Level: L1

Set the proper start conditions in /etc/init/rsyslog.conf:

```text
start on filesystem
```

## 8.2.3 Configure /etc/rsyslog.conf (Not Scored)

Level: L1

Edit the following lines in the /etc/rsyslog.conf or /etc/rsyslog.d/* file as appropriate
for your environment:

```text
*.emerg :omusrmsg:* mail.* -
/var/log/mail mail.info -
/var/log/mail.info mail.warning -
/var/log/mail.warn mail.err
/var/log/mail.err news.crit -
/var/log/news/news.crit news.err -
/var/log/news/news.err news.notice -
/var/log/news/news.notice
*.=warning;*.=err -/var/log/warn
*.crit /var/log/warn
*.*;mail.none;news.none -/var/log/messages
local0,local1.* -/var/log/localmessages local2,local3.*
-/var/log/localmessages local4,local5.* -
/var/log/localmessages local6,local7.* -
/var/log/localmessages
```

Execute the following command to restart rsyslogd

```text
# pkill -HUP rsyslogd
```

## 8.2.4 Create and Set Permissions on rsyslog Log Files (Scored)

Level: L1

For sites that have not implemented a secure admin group:
Create the /var/log/ directory and for each \<logfile\> listed in the /etc/rsyslog.conf or
/etc/rsyslog.d/* files, perform the following commands:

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
# chown root:<securegrp> <logfile> # chmod g-wx,o-
rwx<logfile>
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

For hosts that are designated as log hosts, edit the /etc/rsyslog.conf file and uncomment
the following lines:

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

Install AIDE:

```text
# apt-get install aide
```

Initialize AIDE:

```text
# aideinit
# cp /var/lib/aide/aide.db.new /var/lib/aide/aide.db
```

Note: The prelinking feature can interfere with AIDE because it alters binaries to speed up
their start up times.  Run /usr/sbin/prelink -ua to restore the binaries to their prelinked
state, thus avoiding false positives from AIDE.

## 8.3.2 Implement Periodic Execution of File Integrity (Scored)

Level: L2 , L1

Execute the following command:

```text
# crontab -u root -e
```

Add the following line to the crontab:

```text
0 5 * * * /usr/sbin/aide --check
```

Note: The checking in this instance occurs every day at 5am. Alter the frequency and time
of the checks in compliance with site policy. 8.4 Configure logrotate (Not Scored)
Edit the /etc/logrotate.d/rsyslog file to include appropriate system logs according to
your site policy.
9 System Access, Authentication and Authorization
9.1 Configure cron

## 9.1.1 Enable cron Daemon (Scored)

Level: L1

Edit  start lines in /etc/init/cron.conf to match the following:

```text
start on runlevel [2345]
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
# chown root:root /etc/cron.allow # chown root:root /etc/at.allow
```

9.2 Configure PAM
PAM (Pluggable Authentication Modules) is a service that implements modular
authentication modules on UNIX systems. PAM is implemented as a set of shared objects
that are loaded and executed when a program needs to authenticate a user. Files for PAM
are typically located in the /etc/pam.d directory. PAM must be carefully configured to
secure system authentication. While this section covers some of PAM, please consult other
PAM resources to fully understand the configuration capabilities.

## 9.2.1 Set Password Creation Requirement Parameters Using pam_cracklib (Scored)

Level: L1

Set the pam_cracklib.so parameters as follows in /etc/pam.d/common-password:

```text
password required pam_cracklib.so retry=3 minlen=14 dcredit=-1 ucredit=-1 ocredit=-1
lcredit=-1
```

## 9.2.2 Set Lockout for Failed Password Attempts (Not Scored)

Level: L1

Edit the /etc/pam.d/login file and add the auth line below:

```text
auth required pam_tally2.so onerr=fail audit silent deny=5 unlock_time=900
```

Note: If a user has been locked out because they have reached the maximum consecutive
failure count defined by deny= in the pam_tally2.so module, the user can be unlocked by
issuing the command /sbin/pam_tally2 -u \<username\> --reset. This command sets the
failed count to 0, effectively unlocking the user.

## 9.2.3 Limit Password Reuse (Scored)

Level: L1

Set the pam_unix.so remember parameter to 5 in /etc/pam.d/common-password:

```text
password sufficient pam_unix.so remember=5
```

Note: The default password setting in this document is the last 5 passwords. Change this
number to conform to your site's password policy.
9.3 Configure SSH
Description: SSH is a secure, encrypted replacement for common login services such as
telnet, ftp, rlogin, rsh, and rcp.
Rationale: It is strongly recommended that sites abandon older clear-text login protocols
and use SSH to prevent session hijacking and sniffing of sensitive data off the network.
If the ssh server is not installed the contents of this section are not required.  You can check
the install status of the ssh server with the following command:

```text
# dpkg -s openssh-server
```

## 9.3.1 Set SSH Protocol to 2 (Scored)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
Protocol 2
```

## 9.3.2 Set LogLevel to INFO (Scored)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
LogLevel INFO
```

## 9.3.3 Set Permissions on /etc/ssh/sshd_config (Scored)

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

## 9.3.4 Disable SSH X11 Forwarding (Scored)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
X11Forwarding no
```

## 9.3.5 Set SSH MaxAuthTries to 4 or Less (Scored)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
MaxAuthTries 4
```

## 9.3.6 Set SSH IgnoreRhosts to Yes (Scored)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
IgnoreRhosts yes
```

## 9.3.7 Set SSH HostbasedAuthentication to No (Scored)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
HostbasedAuthentication no
```

## 9.3.8 Disable SSH Root Login (Scored)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
PermitRootLogin no
```

## 9.3.9 Set SSH PermitEmptyPasswords to No (Scored)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
PermitEmptyPasswords no
```

## 9.3.10 Do Not Allow Users to Set Environment Options (Scored)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
PermitUserEnvironment no
```

## 9.3.11 Use Only Approved Cipher in Counter Mode (Scored)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
Ciphers aes128-ctr,aes192-ctr,aes256-ctr
```

## 9.3.12 Set Idle Timeout Interval for User Login (Scored)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
ClientAliveInterval 300
ClientAliveCountMax 0
```

## 9.3.13 Limit Access via SSH (Scored)

Level: L1

Edit the /etc/ssh/sshd_config file to set one or more of the parameter as follows:

```text
AllowUsers <userlist>
AllowGroups <grouplist>
DenyUsers <userlist>
DenyGroups <grouplist>
```

## 9.3.14 Set SSH Banner (Scored)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
Banner /etc/issue.net
```

## 9.4 Restrict root Login to System Console (Not Scored)

Level: L1

Remove entries for any consoles that are not in a physically secure location.

## 9.5 Restrict Access to the su Command (Scored)

Level: L1

add the following line to the /etc/pam.d/su file.

```text
auth required pam_wheel.so use_uid
```

Once this is done, create a comma separated list of users in the wheel statement in the
/etc/group file.
10 User Accounts and Environment
This section provides guidance on setting up secure defaults for system and user accounts
and their environment.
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

```text
# chage --maxdays 90 <user>
```

## 10.1.2 Set Password Change Minimum Number of Days (Scored)

Level: L1

Set the PASS_MIN_DAYS parameter to 7 in /etc/login.defs:

```text
PASS_MIN_DAYS 7
```

Modify active user parameters to match:

```text
# chage --mindays 7 <user>
```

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

Accounts that have been locked are prohibited from running commands on the system.
Such accounts are not able to login to the system nor are they able to use scheduled
execution facilities such as cron.  To make sure system accounts cannot be accessed,
using the following script:

```text
#!/bin/bash
for user in `awk -F: '($3 < 500) {print $1 }' /etc/passwd`; do
if [ $user != "root" ]    then
      /usr/sbin/usermod -L $user
      if [ $user != "sync" ] && [ $user != "shutdown" ] && [ $user != "halt" ]
then
         /usr/sbin/usermod -s /usr/sbin/nologin $user
fi    fi done
```

## 10.3 Set Default Group for root Account (Scored)

Level: L1

```text
# usermod -g 0 root
```

## 10.4 Set Default umask for Users (Scored)

Level: L1

Edit the /etc/login.defs file (and the appropriate files for any other shell supported on
your system as necessary) and set the UMASK parameter as shown:

```text
UMASK 077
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
# echo "Authorized uses only. All activity may be \ monitored and reported." >
/etc/issue
# echo "Authorized uses only. All activity may be \ monitored and reported." >
/etc/issue.net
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

Set a banner for the display manager in use consistent with your organizations policy.  This
process depends on the specific Display Manager and theme in use, consult your
documentation for more details.
12 Verify System File Permissions

## 12.1 Verify Permissions on /etc/passwd (Scored)

Level: L1

If the permissions of the /etc/passwd file are incorrect, run the following command to
correct them:

```text
# /bin/chmod 644 /etc/passwd
```

## 12.2 Verify Permissions on /etc/shadow (Scored)

Level: L1

If the permissions of the /etc/shadow file are incorrect, run the following commands to
correct them:

```text
# /bin/chmod o-rwx,g-rw /etc/shadow
```

## 12.3 Verify Permissions on /etc/group (Scored)

Level: L1

If the permissions of the /etc/group file are incorrect, run the following command to
correct them:

```text
# /bin/chmod 644 /etc/group
```

## 12.4 Verify User/Group Ownership on /etc/passwd (Scored)

Level: L1

If the user and group ownership of the /etc/passwd file are incorrect, run the following
command to correct them:

```text
# /bin/chown root:root /etc/passwd
```

## 12.5 Verify User/Group Ownership on /etc/shadow (Scored)

Level: L1

If the ownership of the /etc/shadow file are incorrect, run the following command to
correct them:

```text
# /bin/chown root:shadow /etc/shadow
```

## 12.6 Verify User/Group Ownership on /etc/group (Scored)

Level: L1

If the ownership of the /etc/group file are incorrect, run the following command to correct
them:

```text
# /bin/chown root:root /etc/group
```

## 12.7 Find World Writable Files (Not Scored)

Level: L1

Removing write access for the "other" category (chmod o-w \<filename\>) is advisable, but
always consult relevant vendor documentation to avoid breaking any application
dependencies on a given file.

## 12.8 Find Un-owned Files and Directories (Scored)

Level: L1

Locate files that are owned by users or groups not listed in the system configuration files,
and reset the ownership of these files to some active user on the system as appropriate.

## 12.9 Find Un-grouped Files and Directories (Scored)

Level: L1

Locate files that are owned by users or groups not listed in the system configuration files,
and reset the ownership of these files to some active user on the system as appropriate.

## 12.10 Find SUID System Executables (Not Scored)

Level: L1

Ensure that no rogue set-UID programs have been introduced into the system. Review the
files returned by the action in the Audit section and confirm the integrity of these binaries.

## 12.11 Find SGID System Executables (Not Scored)

Level: L1

Ensure that no rogue set-GID programs have been introduced into the system. Review the
files returned by the action in the Audit section and confirm the the integrity of these
binaries.
13 Review User and Group Settings
This section provides guidance on securing aspects of the users and groups.

## 13.1 Ensure Password Fields are Not Empty (Scored)

Level: L1

If any accounts in the /etc/shadow file do not have a password, run the following command
to lock the account until it can be determined why it does not have a password:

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

Delete any other entries that are displayed. 13.6
Ensure root PATH Integrity (Scored)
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
owns the directory.  Users without an assigned home directory should be removed or
assigned a home directory as appropriate.

## 13.13 Check User Home Directory Ownership (Scored)

Level: L1

Change the ownership of any home directories that are not owned by the defined user to
the correct user.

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

Making global modifications to users' files without alerting the user community can result
in unexpected outages and unhappy users. Therefore, it is recommended that a monitoring
policy be established to report user .forward files and determine the action to be taken in
accordance with site policy.

## 13.20 Ensure shadow group is empty (Scored)

Level: L1

Remove all users from the shadow group, and change the primary group of any users with
shadow as their primary group.
Appendix: Change History
Date  Version  Changes for this version
04-02-2014  1.0.0  Initial Release
01-06-2015  1.1.0  13.6 Ensure root PATH Integrity - Fixed typo
in description (Ticket #37)
01-06-2015  1.1.0  12.9 Find Un-grouped Files and Directories -
Fixed typo -group to -nogroup in audit
(Ticket #38)
01-06-2015  1.1.0  13.7 Check Permissions on User Home
Directories - Updated audit script (Ticket
#39)
01-06-2015  1.1.0  7.1.2 Disable Send Packet Redirects - Fixed
typo in parameter name (Ticket #57)
01-06-2015  1.1.0  10 User Accounts and Environment -
Removed reference to nonexistent section
(Ticket #58)
01-06-2015  1.1.0  8.1.4 Record Events That Modify Date and
Time Information - Removed auditd restart
from audit (Ticket #54)
01-06-2015  1.1.0  2.5 Create Separate Partition for /var -
Altered audit to match similar
recommendations (Ticket #44)
01-06-2015  1.1.0  2.6 Bind Mount the /var/tmp directory to
/tmp - Altered audit command to match
options (Ticket #45)
01-06-2015  1.1.0  2.7 Create Separate Partition for /var/log -
Altered audit to match similar
recommendations (Ticket #46)
01-06-2015  1.1.0  2.9 Create Separate Partition for /home -
Altered typo /var to /home in audit (Ticket
#56)
01-06-2015  1.1.0  13.12 Check That Users Are Assigned Valid
Home Directories - Exempted nobody user
from check (Ticket #36)
01-06-2015  1.1.0  2.10 Add nodev Option to /home - Updated
audit to match similar recommendations
(Ticket #48)
01-06-2015  1.1.0  6.2 Ensure Avahi Server is not enabled -
Removed reference to non-existent section
(Ticket #52)
01-06-2015  1.1.0  8.1.17 Collect Kernel Module Loading and
Unloading - Added missing option to audit
and remediation (Ticket #53)
01-06-2015  1.1.0  8.1.18 Make the Audit Configuration
Immutable - Changed audit to use tail instead
of grep (Ticket #41)
01-06-2015  1.1.0  8.1.4 Record Events That Modify Date and
Time Information - Fixed time_change to
time-change (Ticket #42)
01-06-2015  1.1.0  2.9 Create Separate Partition for /home -
Altered audit to match previous partition
recommendations (Ticket #55)
01-06-2015  1.1.0  2.17 Set Sticky Bit on All World-Writable
Directories - Added xargs to remediation
command (Ticket #31)
01-06-2015  1.1.0  7.3.1 Disable IPv6 Router Advertisements -
Removed extraneous net.ipv4 from
commands (Ticket #32)
01-06-2015  1.1.0  13.7, 13.8, 13.9, 13.10 - Changed
/sbin/nologin to /usr/sbin/nologin (Ticket
#34)
01-06-2015  1.1.0  2.8 Create Separate Partition for
/var/log/audit - Altered audit to match
similar recommendations (Ticket #47)
