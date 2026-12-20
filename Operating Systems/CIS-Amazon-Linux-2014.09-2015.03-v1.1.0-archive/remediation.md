# Remediation steps - CIS Amazon Linux 2014.09-2015.03 Benchmark v1.1.0 (archived)

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1.1 Create Separate Partition for /tmp (Scored)

Level: L1

For new installations, check the box to "Review and modify partitioning" and create a
separate partition for /tmp.
For systems that were previously installed, use the Logical Volume Manager (LVM) to
create partitions.

## 1.1.2 Set nodev option for /tmp Partition (Scored)

Level: L1

Edit the /etc/fstab file and add nodev to the fourth field (mounting options). See the
fstab(5) manual page for more information.

```text
# mount -o remount,nodev /tmp
```

## 1.1.3 Set nosuid option for /tmp Partition (Scored)

Level: L1

Edit the /etc/fstab file and add nosuid to the fourth field (mounting options). See the
fstab(5) manual page for more information.

## 1.1.4 Set noexec option for /tmp Partition (Scored)

Level: L1

Edit the /etc/fstab file and add noexec to the fourth field (mounting options). See the
fstab(5) manual page for more information.

```text
# mount -o remount,noexec /tmp
```

## 1.1.5 Create Separate Partition for /var (Scored)

Level: L1

For new installations, check the box to "Review and modify partitioning" and create a
separate partition for /var.
For systems that were previously installed, use the Logical Volume Manager (LVM) to
create partitions.

## 1.1.6 Bind Mount the /var/tmp directory to /tmp (Scored)

Level: L1

```text
# mount --bind /tmp /var/tmp
```

and edit the /etc/fstab file to contain the following line:

```text
/tmp /var/tmp none bind 0 0
```

## 1.1.7 Create Separate Partition for /var/log (Scored)

Level: L1

For new installations, check the box to "Review and modify partitioning" and create a
separate partition for /var/log.
For systems that were previously installed, use the Logical Volume Manager (LVM) to
create partitions.

## 1.1.8 Create Separate Partition for /var/log/audit (Scored)

Level: L1

For new installations, check the box to "Review and modify partitioning" and create a
separate partition for /var/log/audit. For systems that were previously installed, use the
Logical Volume Manager (LVM) to create partitions.

## 1.1.9 Create Separate Partition for /home (Scored)

Level: L1

For new installations, check the box to "Review and modify partitioning" and create a
separate partition for /home.
For systems that were previously installed, use the Logical Volume Manager (LVM) to
create partitions.

## 1.1.10 Add nodev Option to /home (Scored)

Level: L1

Edit the /etc/fstab file and add nodev to the fourth field (mounting options). See the
fstab(5) manual page for more information.

```text
# mount -o remount,nodev /home
```

## 1.1.11 Add nodev Option to Removable Media Partitions (Not Scored)

Level: L1

Edit the /etc/fstab file and add "nodev" to the fourth field (mounting options). Look for
entries that have mount points that contain words such as floppy or cdrom. See the
fstab(5) manual page for more information.

## 1.1.12 Add noexec Option to Removable Media Partitions (Not Scored)

Level: L1

Edit the /etc/fstab file and add noexec to the fourth field (mounting options). Look for
entries that have mount points that contain words such as floppy or cdrom. See the
fstab(5) manual page for more information.

## 1.1.13 Add nosuid Option to Removable Media Partitions (Not Scored)

Level: L1

Edit the /etc/fstab file and add nosuid to the fourth field (mounting options). Look for
entries that have mount points that contain words such as floppy or cdrom. See the
fstab(5) manual page for more information.

## 1.1.14 Add nodev Option to /dev/shm Partition (Scored)

Level: L1

Edit the /etc/fstab file and add nodev to the fourth field (mounting options of entries
that have mount points that contain /dev/shm. See the fstab(5) manual page for more
information.

```text
# mount -o remount,nodev /dev/shm
```

## 1.1.15 Add nosuid Option to /dev/shm Partition (Scored)

Level: L1

Edit the /etc/fstab file and add nosuid to the fourth field (mounting options). Look for
entries that have mount points that contain /dev/shm. See the fstab(5) manual page for
more information.

```text
# mount -o remount,nosuid /dev/shm
```

## 1.1.16 Add noexec Option to /dev/shm Partition (Scored)

Level: L1

Edit the /etc/fstab file and add noexec to the fourth field (mounting options). Look for
entries that have mount points that contain /dev/shm. See the fstab(5) manual page for
more information.

```text
# mount -o remount,noexec /dev/shm
```

## 1.1.17 Set Sticky Bit on All World-Writable Directories (Scored)

Level: L1

```text
# df --local -P | awk {'if (NR!=1) print $6'} | xargs -I '{}' find '{}' -xdev -type d
\( -perm -0002 -a ! -perm -1000 \) 2>/dev/null | xargs chmod a+t
```

## 1.1.18 Disable Mounting of cramfs Filesystems (Not Scored)

Level: L2

Edit or create the file /etc/modprobe.d/CIS.conf and add the following line:

```text
install cramfs /bin/true
```

## 1.1.19 Disable Mounting of freevxfs Filesystems (Not Scored)

Level: L2

Edit or create the file /etc/modprobe.d/CIS.conf and add the following line:

```text
install freevxfs /bin/true
```

## 1.1.20 Disable Mounting of jffs2 Filesystems (Not Scored)

Level: L2

Edit or create the file /etc/modprobe.d/CIS.conf and add the following line:

```text
install jffs2 /bin/true
```

## 1.1.21 Disable Mounting of hfs Filesystems (Not Scored)

Level: L2

Edit or create the file /etc/modprobe.d/CIS.conf and add the following line:

```text
install hfs /bin/true
```

## 1.1.22 Disable Mounting of hfsplus Filesystems (Not Scored)

Level: L2

Edit or create the file /etc/modprobe.d/CIS.conf and add the following line:

```text
install hfsplus /bin/true
```

## 1.1.23 Disable Mounting of squashfs Filesystems (Not Scored)

Level: L2

Edit or create the file /etc/modprobe.d/CIS.conf and add the following line:

```text
install squashfs /bin/true
```

## 1.1.24 Disable Mounting of udf Filesystems (Not Scored)

Level: L2

Edit or create the file /etc/modprobe.d/CIS.conf and add the following line:

```text
install udf /bin/true
```

1.2 Configure Software Updates
Amazon Linux uses the yum command line tool to install and update software packages.
Patch management procedures may vary widely between enterprises. Large enterprises
may choose to install a Amazon Linux update server that can be used in place of Amazon
Linux's servers, whereas a single deployment of a Amazon Linux system may prefer to get
updates from Amazon Linux's servers. Updates can be performed
automatically or manually, depending on the site's policy for patch management. Many
large enterprises prefer to test patches on a non-production system before rolling out to
production.
For the purpose of this benchmark, the requirement is to ensure that a patch management
system is configured and maintained. The specifics on patch update procedures are left to
the organization.

## 1.2.1 Verify Amazon GPG Key is Installed (Scored)

Level: L1

Compare the GPG key with the one from Amazon. The following command can be used to
print the installed release key's fingerprint, which is actually contained in the file
referenced below:

```text
# gpg --quiet --with-fingerprint /etc/pki/rpm-gpg/RPM-GPG-KEY-amazon-ga
```

## 1.2.2 Verify that gpgcheck is Globally Activated (Scored)

Level: L1

Edit the /etc/yum.conf file and set the gpgcheck to 1 as follows:

```text
gpgcheck=1
```

## 1.2.3 Obtain Software Package Updates with yum (Not Scored)

Level: L1

```text
# yum update
```

## 1.2.4 Verify Package Integrity Using RPM (Not Scored)

Level: L1

Address unexpected discrepancies identified in the audit step.
1.3 Advanced Intrusion Detection Environment (AIDE)
AIDE is a file integrity checking tool, similar in nature to Tripwire. While it cannot prevent
intrusions, it can detect unauthorized changes to configuration files by alerting when the
files are changed. When setting up AIDE, decide internally what the site policy will be
concerning integrity checking. Review the AIDE quick start guide and AIDE documentation
before proceeding.

## 1.3.1 Install AIDE (Scored)

Level: L2

Use yum to install AIDE (-y option may be used to assume yes at all prompts):

```text
# yum install aide
```

\<Output messages from Yum install\>
aide.\<hardware platform\> \<package version\> installed
Initialize AIDE:

```text
# /usr/sbin/aide --init -B 'database_out=file:/var/lib/aide/aide.db.gz'
```

Note: The prelinking feature can interfere with AIDE because it alters binaries to speed up
their start up times. Set PRELINKING=no in /etc/sysconfig/prelink and run
/usr/sbin/prelink -ua to restore the binaries to their prelinked state, thus avoiding false
positives from AIDE.

## 1.3.2 Implement Periodic Execution of File Integrity (Scored)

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
1.4 Configure SELinux
SELinux provides a Mandatory Access Control (MAC) system that greatly augments the
default Discretionary Access Control (DAC) model. Under SELinux, every process and every
object (files, sockets, pipes) on the system is assigned a security context, a label that
includes detailed type information about the object. The kernel allows processes to access
objects only if that access is explicitly allowed by the policy in effect. The policy defines
transitions, so that a user can be allowed to run software, but the software can run under a
different context than the user's default. This automatically limits the damage that the
software can do to files accessible by the calling user. The user does not need to take any
action to gain this benefit. For an action to occur, both the traditional DAC permissions
must be satisfied as well as the SELinux MAC rules. The action will not be allowed if either
one of these models does not permit the action. In this way, SELinux rules can only make a
system's permissions more restrictive and secure. SELinux requires a complex policy to
allow all the actions required of a system under normal operation. Two such policies have
been designed for use with Amazon Linux and are included with the system: targeted, and
mls. These are described as follows:
 targeted: consists mostly of Type Enforcement (TE) rules, and a small number of
Role-Based Access Control (RBAC) rules. Targeted restricts the actions of many
types of programs, but leaves interactive users largely unaffected.
 mls: implements Multi-Level Security (MLS), which introduces even more kinds of
labels (sensitivity and category) and rules that govern access based on these.
This section provides guidance for the configuration of the targeted policy.

## 1.4.1 Enable SELinux in /etc/grub.conf (Scored)

Level: L2

Remove all instances of selinux=0 and enforcing=0 from /etc/grub.conf.

## 1.4.2 Set the SELinux State (Scored)

Level: L2

Edit the /etc/selinux/config file to set the SELINUX parameter:

```text
SELINUX=enforcing
```

## 1.4.3 Set the SELinux Policy (Scored)

Level: L2

Edit the /etc/selinux/config file to set the SELINUXTYPE parameter:

```text
SELINUXTYPE=targeted
```

Note: If your organization requires stricter policies, make sure they are added to the
/etc/selinux/config file.

## 1.4.4 Remove SETroubleshoot (Scored)

Level: L2

```text
# yum erase setroubleshoot
```

## 1.4.5 Remove MCS Translation Service (mcstrans) (Scored)

Level: L2

```text
# yum erase mcstrans
```

## 1.4.6 Check for Unconfined Daemons (Scored)

Level: L2

Investigate any unconfined daemons found during the audit action.

## 1.4.7 Install SELinux (Scored)

Level: L2

Install the selinux packages:

```text
yum install libselinux libselinux-utils policycoreutils
```

You will also need at least one policy package:

```text
yum install selinux-policy-minimum
yum install selinux-policy-mls
yum install selinux-policy-targeted
```

1.5 Secure Boot Settings

## 1.5.1 Set User/Group Owner on /etc/grub.conf (Scored)

Level: L1

```text
# chown root:root /etc/grub.conf
```

## 1.5.2 Set Permissions on /etc/grub.conf (Scored)

Level: L1

```text
# chmod og-rwx /etc/grub.conf
```

## 1.5.3 Set Boot Loader Password (Scored)

Level: L1

Use grub-md5-crypt to produce an encrypted password:

```text
# grub-md5-crypt
Password:
Retype password:
[Encrypted Password]
```

Set the password parameter to[Encrypted Password] in /etc/grub.conf:

```text
password --md5 [Encrypted Password]
```

1.6 Additional Process Hardening

## 1.6.1 Restrict Core Dumps (Scored)

Level: L1

Add the following line to the /etc/security/limits.conf file.

```text
* hard core 0
```

Add the following line to the /etc/sysctl.conf file.

```text
fs.suid_dumpable = 0
```

## 1.6.2 Enable Randomized Virtual Memory Region Placement (Scored)

Level: L1

Add the following line to the /etc/sysctl.conf file.

```text
kernel.randomize_va_space = 2
```

## 1.7 Use the Latest OS Release (Not Scored)

Level: L1

Use the latest update when installing new systems and upgrade to or reinstall with the
latest update as appropriate for existing systems.
2 OS Services
While applying system updates and patches helps correct known vulnerabilities, one of the
best ways to protect the system against as yet unreported vulnerabilities is to disable all
services that are not required for normal system operation.  This prevents the exploitation
of vulnerabilities discovered at a later date. If a service is not enabled, it cannot be
exploited.  The actions in this section of the document provide guidance on what services
can be safely disabled and under which circumstances, greatly reducing the number of
possible threats to the resulting system.
2.1 Remove Legacy Services
The items in this section are intended to ensure that legacy services are not installed on the
system. Some guidance includes directives to both disable and remove the service. There is
no good reason to have these services on the system, even in a disabled state.
Note: The audit items in the section check to see if the packages are listed in the yum
database and installed using rpm. It could be argued that someone may have installed them
separately. However, this is also true for any other type of rogue software. It is beyond the
scope of this benchmark to address software that is installed using non-standard methods
and installation directories.

## 2.1.1 Remove telnet-server (Scored)

Level: L1

```text
# yum erase telnet-server
```

## 2.1.2 Remove telnet Clients (Scored)

Level: L1

```text
# yum erase telnet
```

## 2.1.3 Remove rsh-server (Scored)

Level: L1

```text
# yum erase rsh-server
```

## 2.1.4 Remove rsh (Scored)

Level: L1

```text
# yum erase rsh
```

## 2.1.5 Remove NIS Client (Scored)

Level: L1

```text
# yum erase ypbind
```

## 2.1.6 Remove NIS Server (Scored)

Level: L1

```text
# yum erase ypserv
```

## 2.1.7 Remove tftp (Scored)

Level: L1

```text
# yum erase tftp
```

## 2.1.8 Remove tftp-server (Scored)

Level: L1

```text
# yum erase tftp-server
```

## 2.1.9 Remove talk (Scored)

Level: L1

```text
# yum erase talk
```

## 2.1.10 Remove talk-server (Scored)

Level: L1

```text
# yum erase talk-server
```

## 2.1.11 Remove xinetd (Scored)

Level: L2

```text
# yum erase xinetd
```

## 2.1.12 Disable chargen-dgram (Scored)

Level: L1

Disable the chargen-dgram service by running the following command:

```text
# chkconfig chargen-dgram off
```

## 2.1.13 Disable chargen-stream (Scored)

Level: L1

Disable the chargen-stream service by running the following command:

```text
# chkconfig chargen-stream off
```

## 2.1.14 Disable daytime-dgram (Scored)

Level: L1

Disable the daytime-dgram service by running the following command:

```text
# chkconfig daytime-dgram off
```

## 2.1.15 Disable daytime-stream (Scored)

Level: L1

Disable the daytime-stream service by running the following command:

```text
# chkconfig daytime-stream off
```

## 2.1.16 Disable echo-dgram (Scored)

Level: L1

Disable the echo-dgram service by running the following command:

```text
# chkconfig echo-dgram off
```

## 2.1.17 Disable echo-stream (Scored)

Level: L1

Disable the echo-stream service by running the following command:

```text
# chkconfig echo-stream off
```

## 2.1.18 Disable tcpmux-server (Scored)

Level: L1

Disable the tcpmux-server service by running the following command:

```text
# chkconfig tcpmux-server off
```

3 Special Purpose Services
This section describes services that are installed on servers that specifically need to run
these services. If any of these services are not required, it is recommended that they be
disabled or deleted from the system to reduce the potential attack surface.

## 3.1 Set Daemon umask (Scored)

Level: L1

Add the following line to the /etc/sysconfig/init file.

```text
umask 027
```

## 3.2 Remove the X Window System (Scored)

Level: L1

Edit the /etc/inittab file to set the default runlevel as follows:

```text
id:3:initdefault
```

Uninstall the X Window Server:

```text
# yum remove xorg-x11-server-common
```

## 3.3 Disable Avahi Server (Scored)

Level: L1

```text
# chkconfig avahi-daemon off
```

In addition, edit the /etc/sysconfig/network file and remove zeroconf.

## 3.4 Disable Print Server - CUPS (Not Scored)

Level: L1

```text
# chkconfig cups off
```

## 3.5 Remove DHCP Server (Scored)

Level: L1

```text
# yum erase dhcp
```

## 3.6 Configure Network Time Protocol (NTP) (Scored)

Level: L1

Set the following restrict parameters in /etc/ntp.conf:

```text
restrict default kod nomodify notrap nopeer noquery
restrict -6 default kod nomodify notrap nopeer noquery
```

Also, make sure /etc/ntp.conf has an NTP server specified:

```text
server <ntp-server>
```

Note: \<ntp-server\> is the IP address or hostname of a trusted time server. Configuring an
NTP server is outside the scope of this benchmark.
Ensure -u ntp:ntp in options in /etc/sysconfig/ntpd:

```text
OPTIONS="-u ntp:ntp"
```

## 3.7 Remove LDAP (Not Scored)

Level: L1

If LDAP is running on the system and is not needed, remove it as follows:

```text
# yum erase openldap-servers
# yum erase openldap-clients
```

## 3.8 Disable NFS and RPC (Not Scored)

Level: L1

```text
# chkconfig nfslock off
# chkconfig rpcgssd off
# chkconfig rpcbind off
# chkconfig rpcidmapd off
# chkconfig rpcsvcgssd off
```

## 3.9 Remove DNS Server (Not Scored)

Level: L1

```text
# yum erase bind
```

## 3.10 Remove FTP Server (Not Scored)

Level: L1

```text
# yum erase vsftpd
```

## 3.11 Remove HTTP Server (Not Scored)

Level: L1

```text
# yum erase httpd
```

## 3.12 Remove Dovecot (IMAP and POP3 services) (Not Scored)

Level: L1

```text
# yum erase dovecot
```

## 3.13 Remove Samba (Not Scored)

Level: L1

```text
# yum erase samba
```

## 3.14 Remove HTTP Proxy Server (Not Scored)

Level: L1

```text
# yum erase squid
```

## 3.15 Remove SNMP Server (Not Scored)

Level: L1

```text
# yum erase net-snmp
```

## 3.16 Configure Mail Transfer Agent for Local-Only Mode (Scored)

Level: L1

Edit /etc/postfix/main.cf and add the following line to the RECEIVING MAIL section. If
the line already exists, change it to look like the line below.

```text
inet_interfaces = localhost
# Execute the following command to restart postfix
# service postfix restart
```

4 Network Configuration and Firewalls
This section provides guidance for secure network and firewall configuration.
4.1 Modify Network Parameters (Host Only)
The following network parameters determine if the system is to act as a host only. A system
is considered host only if the system has a single interface, or has multiple interfaces but
will not be configured as a router.

## 4.1.1 Disable IP Forwarding (Scored)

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

## 4.1.2 Disable Send Packet Redirects (Scored)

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
# /sbin/sysctl -w net.ipv4.conf.default.send_redirects=0
# /sbin/sysctl -w net.ipv4.route.flush=1
```

4.2 Modify Network Parameters (Host and Router)
The following network parameters determine if the system is to act as a router. A system
acts as a router if it has at least two interfaces and is configured to perform routing
functions.

## 4.2.1 Disable Source Routed Packet Acceptance (Scored)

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

## 4.2.2 Disable ICMP Redirect Acceptance (Scored)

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

## 4.2.3 Disable Secure ICMP Redirect Acceptance (Scored)

Level: L2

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

## 4.2.4 Log Suspicious Packets (Scored)

Level: L1

Set the net.ipv4.conf.all.log_martians and net.ipv4.conf.default.log_martians
parameters to 1 in /etc/sysctl.conf:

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

## 4.2.5 Enable Ignore Broadcast Requests (Scored)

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

## 4.2.6 Enable Bad Error Message Protection (Scored)

Level: L1

Set the net.ipv4.icmp_ignore_bogus_error_responses parameter to 1 in
/etc/sysctl.conf:

```text
net.ipv4.icmp_ignore_bogus_error_responses=1
```

Modify active kernel parameters to match:

```text
# /sbin/sysctl -w net.ipv4.icmp_ignore_bogus_error_responses=1
# /sbin/sysctl -w net.ipv4.route.flush=1
```

## 4.2.7 Enable RFC-recommended Source Route Validation (Scored)

Level: L2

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

## 4.2.8 Enable TCP SYN Cookies (Scored)

Level: L1

Set the net.ipv4.tcp_syncookies parameter to 1 in /etc/sysctl.conf:
net.ipv4.tcp_syncookies=1
Modify active kernel parameters to match:

```text
# /sbin/sysctl -w net.ipv4.tcp_syncookies=1
# /sbin/sysctl -w net.ipv4.route.flush=1
```

4.3 IPv6
IPv6 is a networking protocol that supersedes IPv4. It has more routable addresses and has
built in security
4.3.1 Configure IPv6
If IPv6 is to be used, follow this section of the benchmark to configure IPv6.

## 4.3.1.1 Disable IPv6 Router Advertisements (Not Scored)

Level: L1

Set the net.ipv6.conf.all.accept_ra and net.ipv6.conf.default.accept_ra parameter
to 0 in /etc/sysctl.conf:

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

## 4.3.1.2 Disable IPv6 Redirect Acceptance (Not Scored)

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

## 4.3.2 Disable IPv6 (Not Scored)

Level: L1

Ensure net.ipv6.conf.all.disable_ipv6 is set to 1 in /etc/sysctl.conf:

```text
net.ipv6.conf.all.disable_ipv6=1
```

Modify active kernel parameters to match:

```text
# /sbin/sysctl net.ipv6.conf.all.disable_ipv6=1
```

4.4 Install TCP Wrappers

## 4.4.1 Install TCP Wrappers (Not Scored)

Level: L1

```text
# yum install tcp_wrappers
```

To verify if a service supports TCP Wrappers, run the following command:

```text
# ldd <path-to-daemon> | grep libwrap.so
```

If there is any output, then the service supports TCP Wrappers.

## 4.4.2 Create /etc/hosts.allow (Not Scored)

Level: L1

Create /etc/hosts.allow:

```text
# echo "ALL: <net>/<mask>, <net>/<mask>, …" >/etc/hosts.allow
```

where each \<net\>/\<mask\> combination  (for example, "192.168.1.0/255.255.255.0")
represents one network block in use by your organization that requires access to this
system.

## 4.4.3 Verify Permissions on /etc/hosts.allow (Scored)

Level: L1

If the permissions of the /etc/hosts.allow file are incorrect, run the following command
to correct them:

```text
# /bin/chmod 644 /etc/hosts.allow
```

## 4.4.4 Create /etc/hosts.deny (Not Scored)

Level: L1

Create /etc/hosts.deny:

```text
# echo "ALL: ALL" >> /etc/hosts.deny
```

## 4.4.5 Verify Permissions on /etc/hosts.deny (Scored)

Level: L1

If the permissions of the /etc/hosts.deny file are incorrect, run the following command to
correct them:

```text
# /bin/chmod 644 /etc/hosts.deny
```

4.5 Uncommon Network Protocols
Amazon Linux supports several network protocols that are not commonly used. If these
protocols are not needed, it is recommended that they be disabled in the kernel.

## 4.5.1 Disable DCCP (Not Scored)

Level: L1

```text
# echo "install dccp /bin/true" >> /etc/modprobe.d/CIS.conf
```

## 4.5.2 Disable SCTP (Not Scored)

Level: L1

```text
# echo "install sctp /bin/true" >> /etc/modprobe.d/CIS.conf
```

## 4.5.3 Disable RDS (Not Scored)

Level: L1

```text
# echo "install rds /bin/true" >> /etc/modprobe.d/CIS.conf
```

## 4.5.4 Disable TIPC (Not Scored)

Level: L1

```text
# echo "install tipc /bin/true" >> /etc/modprobe.d/CIS.conf
```

## 4.6 Enable iptables (Scored)

Level: L1

```text
# service iptables restart
# chkconfig iptables on
```

5 Logging and Auditing
The items in this section describe how to configure logging, log monitoring, and auditing,
using tools included with Amazon Linux.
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
5.1 Configure rsyslog
The rsyslog software is recommended as a replacement for the default syslogd daemon and
provides improvements over syslogd, such as connection-oriented (i.e. TCP) transmission
of logs, the option to log to database formats, and the encryption of log data en route to a
central logging server.

## 5.1.1 Install the rsyslog package (Scored)

Level: L1

```text
# yum install rsyslog
```

## 5.1.2 Activate the rsyslog Service (Scored)

Level: L1

```text
# chkconfig syslog off
# chkconfig rsyslog on
```

## 5.1.3 Configure /etc/rsyslog.conf (Not Scored)

Level: L1

Edit the following lines in the /etc/rsyslog.conf file as appropriate for your
environment:

```text
auth,user.* /var/log/messages
kern.* /var/log/kern.log
daemon.* /var/log/daemon.log
syslog.* /var/log/syslog
lpr,news,uucp,local0,local1,local2,local3,local4,local5,local6.* /var/log/unused.log
# Execute the following command to restart rsyslogd
# pkill -HUP rsyslogd
```

## 5.1.4 Create and Set Permissions on rsyslog Log Files (Scored)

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

## 5.1.5 Configure rsyslog to Send Logs to a Remote Log Host (Scored)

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

## 5.1.6 Accept Remote rsyslog Messages Only on Designated Log Hosts (Not Scored)

Level: L1

On hosts that are designated as log hosts edit the /etc/rsyslog.conf file and un-comment
the following lines:

```text
$ModLoad imtcp.so
$InputTCPServerRun 514
```

Note: On hosts that are not designated log hosts these lines should be commented out
instead.
Execute the following command to restart rsyslogd:

```text
# pkill -HUP rsyslogd
```

## 5.2.1.1 Configure Audit Log Storage Size (Not Scored)

Level: L2

Set the max_log_file parameter in /etc/audit/auditd.conf

```text
max_log_file = <MB>
```

Note: MB is the number of MegaBytes the file can be.

## 5.2.1.2 Disable System on Audit Log Full (Not Scored)

Level: L2

Add the following lines to the /etc/audit/auditd.conf file.

```text
space_left_action = email
action_mail_acct = root
admin_space_left_action = halt
```

## 5.2.1.3 Keep All Auditing Information (Scored)

Level: L2

Add the following line to the /etc/audit/auditd.conf file.

```text
max_log_file_action = keep_logs
```

## 5.2.2 Enable auditd Service (Scored)

Level: L2

```text
# chkconfig auditd on
```

## 5.2.3 Enable Auditing for Processes That Start Prior to auditd (Scored)

Level: L2

Edit /etc/grub.conf to include audit=1 on each kernel line

## 5.2.4 Record Events That Modify Date and Time Information (Scored)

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

## 5.2.5 Record Events That Modify User/Group Information (Scored)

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

## 5.2.6 Record Events That Modify the System's Network Environment (Scored)

Level: L2

For 64 bit systems, add the following lines to the /etc/audit/audit.rules file.

```text
-a always,exit -F arch=b64 -S sethostname -S setdomainname -k system-locale
-a always,exit -F arch=b32 -S sethostname -S setdomainname -k system-locale
-w /etc/issue -p wa -k system-locale
-w /etc/issue.net -p wa -k system-locale
-w /etc/hosts -p wa -k system-locale
-w /etc/sysconfig/network -p wa -k system-locale
# Execute the following command to restart auditd
# pkill -P 1-HUP auditd
```

For 32 bit systems, add the following lines to the /etc/audit/audit.rules file.

```text
-a always,exit -F arch=b32 -S sethostname -S setdomainname -k system-locale
-w /etc/issue -p wa -k system-locale
-w /etc/issue.net -p wa -k system-locale
-w /etc/hosts -p wa -k system-locale
-w /etc/sysconfig/network -p wa -k system-locale
# Execute the following command to restart auditd
# pkill -P 1-HUP auditd
```

## 5.2.7 Record Events That Modify the System's Mandatory Access Controls (Scored)

Level: L2

Add the following lines to the /etc/audit/audit.rules file.

```text
-w /etc/selinux/ -p wa -k MAC-policy
```

Execute the following command to restart auditd:

```text
# pkill -P 1-HUP auditd
```

## 5.2.8 Collect Login and Logout Events (Scored)

Level: L2

Add the following lines to the /etc/audit/audit.rules file.

```text
-w /var/log/faillog -p wa -k logins
-w /var/log/lastlog -p wa -k logins
-w /var/log/tallylog -p wa -k logins
# Execute the following command to restart auditd
# pkill -HUP -P 1 auditd
```

## 5.2.9 Collect Session Initiation Information (Scored)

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

## 5.2.10 Collect Discretionary Access Control Permission Modification Events (Scored)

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

## 5.2.11 Collect Unsuccessful Unauthorized Access Attempts to Files (Scored)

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

## 5.2.12 Collect Use of Privileged Commands (Scored)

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

## 5.2.13 Collect Successful File System Mounts (Scored)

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

## 5.2.14 Collect File Deletion Events by User (Scored)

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

## 5.2.15 Collect Changes to System Administration Scope (sudoers) (Scored)

Level: L2

Add the following lines to the /etc/audit/audit.rules file.

```text
-w /etc/sudoers -p wa -k scope
# Execute the following command to restart auditd
# pkill -HUP -P 1 auditd
```

## 5.2.16 Collect System Administrator Actions (sudolog) (Scored)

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

## 5.2.17 Collect Kernel Module Loading and Unloading (Scored)

Level: L2

Add the following lines to the /etc/audit/audit.rules file.

```text
-w /sbin/insmod -p x -k modules
-w /sbin/rmmod -p x -k modules
-w /sbin/modprobe -p x -k modules
For 32 bit systems, add
-a always,exit -F arch=b32 -S init_module -S delete_module -k modules
For 64 bit systems, add
-a always,exit -F arch=b64 -S init_module -S delete_module -k modules
```

## 5.2.18 Make the Audit Configuration Immutable (Scored)

Level: L2

Add the following lines to the /etc/audit/audit.rules file.

```text
-e 2
```

Note: This must be the last entry in the /etc/audit/audit.rules file

## 5.3 Configure logrotate (Not Scored)

Level: L1

Edit the /etc/logrotate.d/syslog file to include appropriate system logs:

```text
/var/log/messages /var/log/secure /var/log/maillog /var/log/spooler /var/log/boot.log /var/log/cron {
```

6 System Access, Authentication and Authorization
6.1 Configure cron and anacron

## 6.1.1 Enable anacron Daemon (Scored)

Level: L1

```text
# yum install cronie-anacron
```

Note: NSA Guidance recommends disabling anacron for systems that are intended to be up
24X7, with the rationale that unnecessary software should be disabled to reduce risk.
However, even systems that are designed to be up at all times can experience downtime
that could prevent important system maintenance jobs from running. Review the
requirements for your site to determine your appropriate risk level.

## 6.1.2 Enable crond Daemon (Scored)

Level: L1

```text
# chkconfig crond on
```

## 6.1.3 Set User/Group Owner and Permission on /etc/anacrontab (Scored)

Level: L1

```text
# chown root:root /etc/anacrontab
# chmod og-rwx /etc/anacrontab
```

## 6.1.4 Set User/Group Owner and Permission on /etc/crontab (Scored)

Level: L1

```text
# chown root:root /etc/crontab
# chmod og-rwx /etc/crontab
```

## 6.1.5 Set User/Group Owner and Permission on /etc/cron.hourly (Scored)

Level: L1

```text
# chown root:root /etc/cron.hourly
# chmod og-rwx /etc/cron.hourly
```

## 6.1.6 Set User/Group Owner and Permission on /etc/cron.daily (Scored)

Level: L1

```text
# chown root:root /etc/cron.daily
# chmod og-rwx /etc/cron.daily
```

## 6.1.7 Set User/Group Owner and Permission on /etc/cron.weekly (Scored)

Level: L1

```text
# chown root:root /etc/cron.weekly
# chmod og-rwx /etc/cron.weekly
```

## 6.1.8 Set User/Group Owner and Permission on /etc/cron.monthly (Scored)

Level: L1

```text
# chown root:root /etc/cron.monthly
# chmod og-rwx /etc/cron.monthly
```

## 6.1.9 Set User/Group Owner and Permission on /etc/cron.d (Scored)

Level: L1

```text
# chown root:root /etc/cron.d
# chmod og-rwx /etc/cron.d
```

## 6.1.10 Restrict at Daemon (Scored)

Level: L1

```text
# rm /etc/at.deny
# touch /etc/at.allow
# chown root:root /etc/at.allow
# chmod og-rwx /etc/at.allow
```

## 6.1.11 Restrict at/cron to Authorized Users (Scored)

Level: L1

If /etc/cron.allow or /etc/at.allow do not exist on your system create them.
Run the following to ensure cron.deny and at.deny are removed and permissions are set
correctly:

```text
# /bin/rm /etc/cron.deny
# /bin/rm /etc/at.deny
# chmod og-rwx /etc/cron.allow
# chmod og-rwx /etc/at.allow
# chown root:root /etc/cron.allow
# chown root:root /etc/at.allow
```

6.2 Configure SSH
Description: SSH is a secure, encrypted replacement for common login services such as
telnet, ftp, rlogin, rsh, and rcp.
Rationale: It is strongly recommended that sites abandon older clear-text login protocols
and use SSH to prevent session hijacking and sniffing of sensitive data off the network.

## 6.2.1 Set SSH Protocol to 2 (Scored)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
Protocol 2
```

## 6.2.2 Set LogLevel to INFO (Scored)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
LogLevel INFO
```

## 6.2.3 Set Permissions on /etc/ssh/sshd_config (Scored)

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

## 6.2.4 Disable SSH X11 Forwarding (Scored)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
X11Forwarding no
```

## 6.2.5 Set SSH MaxAuthTries to 4 or Less (Scored)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
MaxAuthTries 4
```

## 6.2.6 Set SSH IgnoreRhosts to Yes (Scored)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
IgnoreRhosts yes
```

## 6.2.7 Set SSH HostbasedAuthentication to No (Scored)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
HostbasedAuthentication no
```

## 6.2.8 Disable SSH Root Login (Scored)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
PermitRootLogin no
```

## 6.2.9 Set SSH PermitEmptyPasswords to No (Scored)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
PermitEmptyPasswords no
```

## 6.2.10 Do Not Allow Users to Set Environment Options (Scored)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
PermitUserEnvironment no
```

## 6.2.11 Use Only Approved Cipher in Counter Mode (Scored)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
Ciphers aes128-ctr,aes192-ctr,aes256-ctr
```

## 6.2.12 Set Idle Timeout Interval for User Login (Scored)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
ClientAliveInterval 300
ClientAliveCountMax 0
```

## 6.2.13 Limit Access via SSH (Scored)

Level: L1

Edit the /etc/ssh/sshd_config file to set one or more of the parameter as follows:

```text
AllowUsers <userlist>
AllowGroups <grouplist>
DenyUsers <userlist>
DenyGroups <grouplist>
```

## 6.2.14 Set SSH Banner (Scored)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
Banner /etc/issue.net
```

6.3 Configure PAM
PAM (Pluggable Authentication Modules) is a service that implements modular
authentication modules on UNIX systems. PAM is implemented as a set of shared objects
that are loaded and executed when a program needs to authenticate a user. Files for PAM
are typically located in the /etc/pam.d directory. PAM must be carefully configured to
secure system authentication. While this section covers some of PAM, please consult other
PAM resources to fully understand the configuration capabilities.

## 6.3.1 Upgrade Password Hashing Algorithm to SHA-512 (Scored)

Level: L1

Perform the following to configure the system as recommended:

```text
# authconfig --passalgo=sha512 --update
```

Note: If it is determined that the password algorithm being used is not SHA-512, once it is
changed, it is recommended that all userID's be immediately expired and forced to change
their passwords on next login. To accomplish that, the following commands can be used.
Any system accounts that need to be expired should be carefully done separately by the
system administrator to prevent any potential problems.

```text
# cat /etc/passwd | awk -F: '( $3 >=500 && $1 != "nfsnobody" ) { print $1 }' | xargs -
n 1 chage -d 0
```

## 6.3.2 Set Password Creation Requirement Parameters Using pam_cracklib (Scored)

Level: L1

Set the pam_cracklib.so parameters as follows in /etc/pam.d/system-auth:

```text
password required pam_cracklib.so try_first_pass retry=3 minlen=14 dcredit=-1
ucredit=-1 ocredit=-1 lcredit=-1
```

## 6.3.3 Set Lockout for Failed Password Attempts (Not Scored)

Level: L1

Edit the /etc/pam.d/password-auth and /etc/pam.d/system-auth files and add the
"auth" lines as highlighted below:

```text
# cat /etc/pam.d/password-auth
#%PAM-1.0
# This file is auto-generated.
# User changes will be destroyed the next time authconfig is run.
auth required pam_env.so
auth required pam_faillock.so preauth audit silent deny=5 unlock_time=900
auth [success=1 default=bad] pam_unix.so
auth [default=die] pam_faillock.so authfail audit deny=5 unlock_time=900
auth sufficient pam_faillock.so authsucc audit deny=5 unlock_time=900
auth required pam_deny.so
# cat /etc/pam.d/system-auth
#%PAM-1.0
# This file is auto-generated.
# User changes will be destroyed the next time authconfig is run.
auth required pam_env.so
auth required pam_faillock.so preauth audit silent deny=5 unlock_time=900
auth [success=1 default=bad] pam_unix.so
auth [default=die] pam_faillock.so authfail audit deny=5 unlock_time=900
auth sufficient pam_faillock.so authsucc audit deny=5 unlock_time=900
auth required pam_deny.so
```

Note: If a user has been locked out because they have reached the maximum consecutive
failure count defined by deny= in the pam_faillock.so module, the user can be unlocked
by issuing the command /usr/sbin/faillock -u --reset. This command sets the failed
count to 0, effectively unlocking the userid.

## 6.3.4 Limit Password Reuse (Scored)

Level: L1

Set the pam_unix.so remember parameter to 5 in /etc/pam.d/system_auth:

```text
password sufficient pam_unix.so remember=5
```

## 6.4 Restrict root Login to System Console (Not Scored)

Level: L1

Remove entries for any consoles that are not in a physically secure location.

## 6.5 Restrict Access to the su Command (Scored)

Level: L1

Set the pam_wheel.so parameters as follows in /etc/pam.d/su:

```text
auth required pam_wheel.so use_uid
```

Set the proper list of users to be included in the wheel group in /etc/groups.
7 User Accounts and Environment
This section provides guidance on setting up secure defaults for system and user accounts
and their environment. Guidance for monitoring these settings and others that may change
over time is provided in Section 10 System Maintenance.
7.1 Set Shadow Password Suite Parameters (/etc/login.defs)
While a majority of the password control parameters have been moved to PAM, some
parameters are still available through the shadow password suite. Any changes made to
/etc/login.defs will only be applied if the usermod command is used. If userIDs are
added a different way, use the chage command to effect changes to individual userIDs.

## 7.1.1 Set Password Expiration Days (Scored)

Level: L1

Set the PASS_MAX_DAYS parameter to 90 in /etc/login.defs:

```text
PASS_MAX_DAYS 90
```

Modify active user parameters to match:

```text
# chage --maxdays 90 <user>
```

## 7.1.2 Set Password Change Minimum Number of Days (Scored)

Level: L1

Set the PASS_MIN_DAYS parameter to 7 in /etc/login.defs:

```text
PASS_MIN_DAYS 7
```

Modify active user parameters to match:

```text
# chage --mindays 7 <user>
```

## 7.1.3 Set Password Expiring Warning Days (Scored)

Level: L1

Set the PASS_WARN_AGE parameter to 7 in /etc/login.defs:

```text
PASS_WARN_AGE 7
```

Modify active user parameters to match:
# chage --warndays 7 \<user\>

## 7.2 Disable System Accounts (Scored)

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

## 7.3 Set Default Group for root Account (Scored)

Level: L1

```text
# usermod -g 0 root
```

## 7.4 Set Default umask for Users (Scored)

Level: L1

Edit the /etc/bashrc and /etc/profile.d/cis.sh files (and the appropriate files for any
other shell supported on your system) and add the following the UMASK parameter as
shown:

```text
umask 77
```

## 7.5 Lock Inactive User Accounts (Scored)

Level: L1

```text
# useradd -D -f 35
```

8 Warning Banners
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

## 8.1 Set Warning Banner for Standard Login Services (Scored)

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

## 8.2 Remove OS Information from Login Warning Banners (Scored)

Level: L1

Edit the /etc/motd, /etc/issue and /etc/issue.net files and remove any lines
containing \m, \r, \s or \v.

## 8.3 Set GNOME Warning Banner (Not Scored)

Level: L1

```text
# /bin/su -s /bin/sh gdm
# gconftool-2 --direct --config-source=xml:readwrite:$HOME/.gconf --type bool --set /apps/gdm/simple-greeter/banner_message_enable true
# gconftool-2 --direct --config-source=xml:readwrite:$HOME/.gconf --type string --set /apps/gdm/simple-greeter/banner_message_text "Your-Login-Banner"
```

Restart gdm for these settings to take effect.
9 System Maintenance
No matter how securely a system has been installed and hardened, administrator and user
activity over time can introduce security exposures. The section describes tasks to be
performed on a regular, ongoing basis - perhaps in an automated fashion via the cron
utility.
Note: unlike other sections, the items in this section specify an Audit action followed by a
Remediation action since it is necessary to determine what the current setting is before
determining remediation measures, which will vary depending on the site's policy.
9.1 Verify System File Permissions

## 9.1.1 Verify System File Permissions (Not Scored)

Level: L2

Correct any discrepancies found and rerun the command until output is clean or risk is
mitigated or accepted.

## 9.1.2 Verify Permissions on /etc/passwd (Scored)

Level: L1

If the permissions of the /etc/passwd file are incorrect, run the following command to
correct them:

```text
# /bin/chmod 644 /etc/passwd
```

## 9.1.3 Verify Permissions on /etc/shadow (Scored)

Level: L1

If the permissions of the /etc/shadow file are incorrect, run the following command to
correct them:

```text
# /bin/chmod 000 /etc/shadow
```

## 9.1.4 Verify Permissions on /etc/gshadow (Scored)

Level: L1

If the permissions of the /etc/gshadow file are incorrect, run the following command to
correct them:

```text
# /bin/chmod 000 /etc/gshadow
```

## 9.1.5 Verify Permissions on /etc/group (Scored)

Level: L1

If the permissions of the /etc/group file are incorrect, run the following command to
correct them:

```text
# /bin/chmod 644 /etc/group
```

## 9.1.6 Verify User/Group Ownership on /etc/passwd (Scored)

Level: L1

If the user and group ownership of the /etc/passwd file are incorrect, run the following
command to correct them:

```text
# /bin/chown root:root /etc/passwd
```

## 9.1.7 Verify User/Group Ownership on /etc/shadow (Scored)

Level: L1

If the ownership of the /etc/shadow file are incorrect, run the following command to
correct them:

```text
# /bin/chown root:root /etc/shadow
```

## 9.1.8 Verify User/Group Ownership on /etc/gshadow (Scored)

Level: L1

If the ownership of the /etc/gshadow file are incorrect, run the following command to
correct them:

```text
# /bin/chown root:root /etc/gshadow
```

## 9.1.9 Verify User/Group Ownership on /etc/group (Scored)

Level: L1

If the ownership of the /etc/group file are incorrect, run the following command to
correct them:

```text
# /bin/chown root:root /etc/group
```

## 9.1.10 Find World Writable Files (Not Scored)

Level: L1

Removing write access for the "other" category (chmod o-w \<filename\>) is advisable, but
always consult relevant vendor documentation to avoid breaking any application
dependencies on a given file.

## 9.1.11 Find Un-owned Files and Directories (Scored)

Level: L1

Locate files that are owned by users or groups not listed in the system configuration files,
and reset the ownership of these files to some active user on the system as appropriate.

## 9.1.12 Find Un-grouped Files and Directories (Scored)

Level: L1

Locate files that are owned by users or groups not listed in the system configuration files,
and reset the ownership of these files to some active user on the system as appropriate.

## 9.1.13 Find SUID System Executables (Not Scored)

Level: L1

Ensure that no rogue set-UID programs have been introduced into the system. Review the
files returned by the action in the Audit section and confirm the integrity of these binaries
as described below:

```text
# rpm -V `rpm -qf /usr/bin/sudo`
.......T /usr/bin/sudo
SM5....T /usr/bin/sudoedit
```

## 9.1.14 Find SGID System Executables (Not Scored)

Level: L1

Ensure that no rogue set-GID programs have been introduced into the system

```text
# /bin/rpm -V `/bin/rpm -qf sudo`
```

9.2 Review User and Group Settings
This section provides guidance on securing aspects of the users and groups.

## 9.2.1 Ensure Password Fields are Not Empty (Scored)

Level: L1

If any accounts in the /etc/shadow file do not have a password, run the following
command to lock the account until it can be determined why it does not have a password:

```text
# /usr/bin/passwd -l <username>
```

Also, check to see if the account is logged in and investigate what it is being used for to
determine if it needs to be forced off.

## 9.2.2 Verify No Legacy "+" Entries Exist in /etc/passwd File (Scored)

Level: L1

Delete these entries if they exist.

## 9.2.3 Verify No Legacy "+" Entries Exist in /etc/shadow File (Scored)

Level: L1

Delete these entries if they exist.

## 9.2.4 Verify No Legacy "+" Entries Exist in /etc/group File (Scored)

Level: L1

Delete these entries if they exist.

## 9.2.5 Verify No UID 0 Accounts Exist Other Than root (Scored)

Level: L1

Delete any other entries that are displayed.

## 9.2.6 Ensure root PATH Integrity (Scored)

Level: L1

Correct or justify any items discovered in the Audit step.

## 9.2.7 Check Permissions on User Home Directories (Scored)

Level: L1

Making global modifications to user home directories without alerting the user community
can result in unexpected outages and unhappy users. Therefore, it is recommended that a
monitoring policy be established to report user file permissions and determine the action
to be taken in accordance with site policy.

## 9.2.8 Check User Dot File Permissions (Scored)

Level: L1

Making global modifications to users' files without alerting the user community can result
in unexpected outages and unhappy users. Therefore, it is recommended that a monitoring
policy be established to report user dot file permissions and determine the action to be
taken in accordance with site policy.

## 9.2.9 Check Permissions on User .netrc Files (Scored)

Level: L1

Making global modifications to users' files without alerting the user community can result
in unexpected outages and unhappy users. Therefore, it is recommended that a monitoring
policy be established to report user .netrc file permissions and determine the action to be
taken in accordance with site policy.

## 9.2.10 Check for Presence of User .rhosts Files (Scored)

Level: L1

If any users have .rhosts files determine why they have them.

## 9.2.11 Check Groups in /etc/passwd (Scored)

Level: L1

Analyze the output of the Audit step above and perform the appropriate action to correct
any discrepancies found.

## 9.2.12 Check That Users Are Assigned Valid Home Directories (Scored)

Level: L1

If any users' home directories do not exist, create them and make sure the respective user
owns the directory.  Users without assigned should be removed or assigned a home
directory as appropriate.

## 9.2.13 Check User Home Directory Ownership (Scored)

Level: L1

Change the ownership any home directories that are not owned by the defined user to the
correct user.

## 9.2.14 Check for Duplicate UIDs (Scored)

Level: L1

Based on the results of the script, establish unique UIDs and review all files owned by the
shared UID to determine which UID they are supposed to belong to.

## 9.2.15 Check for Duplicate GIDs (Scored)

Level: L1

Based on the results of the script, establish unique GIDs and review all files owned by the
shared GID to determine which group they are supposed to belong to.

## 9.2.16 Check That Reserved UIDs Are Assigned to System Accounts (Scored)

Level: L1

Based on the results of the script, change any UIDs that are in the reserved range to one
that is in the user range. Review all files owned by the reserved UID to determine which
UID they are supposed to belong to.

## 9.2.17 Check for Duplicate User Names (Scored)

Level: L1

Based on the results of the script, establish unique user names for the users. File
ownerships will automatically reflect the change as long as the users have unique UIDs.

## 9.2.18 Check for Duplicate Group Names (Scored)

Level: L1

Based on the results of the script, establish unique names for the user groups. File group
ownerships will automatically reflect the change as long as the groups have unique GIDs.

## 9.2.19 Check for Presence of User .netrc Files (Scored)

Level: L1

Making global modifications to users' files without alerting the user community can result
in unexpected outages and unhappy users. Therefore, it is recommended that a monitoring
policy be established to report user .netrc files and determine the action to be taken in
accordance with site policy.

## 9.2.20 Check for Presence of User .forward Files (Scored)

Level: L1

Making global modifications to users' files without alerting the user community can result
in unexpected outages and unhappy users. Therefore, it is recommended that a monitoring
policy be established to report user .forward files and determine the action to be taken in
accordance with site policy.
Control Set
Correctly
Yes No
1 Install Updates, Patches and Additional Security Software
1.1 Filesystem Configuration
1.1.1 Create Separate Partition for /tmp (Scored)  
1.1.2 Set nodev option for /tmp Partition (Scored)  
1.1.3 Set nosuid option for /tmp Partition (Scored)  
1.1.4 Set noexec option for /tmp Partition (Scored)  
1.1.5 Create Separate Partition for /var (Scored)  
1.1.6 Bind Mount the /var/tmp directory to /tmp (Scored)  
1.1.7 Create Separate Partition for /var/log (Scored)  
1.1.8 Create Separate Partition for /var/log/audit (Scored)  
1.1.9 Create Separate Partition for /home (Scored)  
1.1.10 Add nodev Option to /home (Scored)  
1.1.11 Add nodev Option to Removable Media Partitions (Not Scored)  
1.1.12 Add noexec Option to Removable Media Partitions (Not Scored)  
1.1.13 Add nosuid Option to Removable Media Partitions (Not Scored)  
1.1.14 Add nodev Option to /dev/shm Partition (Scored)  
1.1.15 Add nosuid Option to /dev/shm Partition (Scored)  
1.1.16 Add noexec Option to /dev/shm Partition (Scored)  
1.1.17 Set Sticky Bit on All World-Writable Directories (Scored)  
1.1.18 Disable Mounting of cramfs Filesystems (Not Scored)  
1.1.19 Disable Mounting of freevxfs Filesystems (Not Scored)  
1.1.20 Disable Mounting of jffs2 Filesystems (Not Scored)  
1.1.21 Disable Mounting of hfs Filesystems (Not Scored)  
1.1.22 Disable Mounting of hfsplus Filesystems (Not Scored)  
1.1.23 Disable Mounting of squashfs Filesystems (Not Scored)  
1.1.24 Disable Mounting of udf Filesystems (Not Scored)  
1.2 Configure Software Updates
1.2.1 Verify Amazon GPG Key is Installed (Scored)  
1.2.2 Verify that gpgcheck is Globally Activated (Scored)  
1.2.3 Obtain Software Package Updates with yum (Not Scored)  
1.2.4 Verify Package Integrity Using RPM (Not Scored)  
1.3 Advanced Intrusion Detection Environment (AIDE)
1.3.1 Install AIDE (Scored)  
 1.3.2 Implement Periodic Execution of File Integrity (Scored)
1.4 Configure SELinux
 1.4.1 Enable SELinux in /etc/grub.conf (Scored)
 1.4.2 Set the SELinux State (Scored)
1.4.3 Set the SELinux Policy (Scored)  
1.4.4 Remove SETroubleshoot (Scored)  
1.4.5 Remove MCS Translation Service (mcstrans) (Scored)  
1.4.6 Check for Unconfined Daemons (Scored)  
1.4.7 Install SELinux (Scored)  
1.5 Secure Boot Settings
1.5.1 Set User/Group Owner on /etc/grub.conf (Scored)  
1.5.2 Set Permissions on /etc/grub.conf (Scored)  
1.5.3 Set Boot Loader Password (Scored)  
1.6 Additional Process Hardening
1.6.1 Restrict Core Dumps (Scored)  
1.6.2 Enable Randomized Virtual Memory Region Placement (Scored)  
1.7 Use the Latest OS Release (Not Scored)  
2 OS Services
2.1 Remove Legacy Services
2.1.1 Remove telnet-server (Scored)  
2.1.2 Remove telnet Clients (Scored)  
2.1.3 Remove rsh-server (Scored)  
2.1.4 Remove rsh (Scored)  
2.1.5 Remove NIS Client (Scored)  
2.1.6 Remove NIS Server (Scored)  
2.1.7 Remove tftp (Scored)  
2.1.8 Remove tftp-server (Scored)  
2.1.9 Remove talk (Scored)  
 2.1.10 Remove talk-server (Scored)
2.1.11 Remove xinetd (Scored)  
 2.1.12 Disable chargen-dgram (Scored)
 2.1.13 Disable chargen-stream (Scored)
 2.1.14 Disable daytime-dgram (Scored)
 2.1.15 Disable daytime-stream (Scored)
2.1.16 Disable echo-dgram (Scored)  
2.1.17 Disable echo-stream (Scored)  
2.1.18 Disable tcpmux-server (Scored)  
3 Special Purpose Services
3.1 Set Daemon umask (Scored)  
3.2 Remove the X Window System (Scored)  
3.3 Disable Avahi Server (Scored)  
3.4 Disable Print Server - CUPS (Not Scored)  
3.5 Remove DHCP Server (Scored)  
3.6 Configure Network Time Protocol (NTP) (Scored)  
3.7 Remove LDAP (Not Scored)  
3.8 Disable NFS and RPC (Not Scored)  
3.9 Remove DNS Server (Not Scored)  
3.10 Remove FTP Server (Not Scored)  
3.11 Remove HTTP Server (Not Scored)  
3.12 Remove Dovecot (IMAP and POP3 services) (Not Scored)  
3.13 Remove Samba (Not Scored)  
3.14 Remove HTTP Proxy Server (Not Scored)  
3.15 Remove SNMP Server (Not Scored)  
3.16 Configure Mail Transfer Agent for Local-Only Mode (Scored)  
4 Network Configuration and Firewalls
4.1 Modify Network Parameters (Host Only)
4.1.1 Disable IP Forwarding (Scored)  
4.1.2 Disable Send Packet Redirects (Scored)  
4.2 Modify Network Parameters (Host and Router)
4.2.1 Disable Source Routed Packet Acceptance (Scored)  
4.2.2 Disable ICMP Redirect Acceptance (Scored)  
4.2.3 Disable Secure ICMP Redirect Acceptance (Scored)  
4.2.4 Log Suspicious Packets (Scored)  
4.2.5 Enable Ignore Broadcast Requests (Scored)  
4.2.6 Enable Bad Error Message Protection (Scored)  
4.2.7 Enable RFC-recommended Source Route Validation (Scored)  
4.2.8 Enable TCP SYN Cookies (Scored)  
4.3 IPv6
4.3.1 Configure IPv6
4.3.1.1 Disable IPv6 Router Advertisements (Not Scored)  
 4.3.1.2 Disable IPv6 Redirect Acceptance (Not Scored)
4.3.2 Disable IPv6 (Not Scored)  
4.4 Install TCP Wrappers
 4.4.1 Install TCP Wrappers (Not Scored)
 4.4.2 Create /etc/hosts.allow (Not Scored)
 4.4.3 Verify Permissions on /etc/hosts.allow (Scored)
4.4.4 Create /etc/hosts.deny (Not Scored)  
4.4.5 Verify Permissions on /etc/hosts.deny (Scored)  
4.5 Uncommon Network Protocols
4.5.1 Disable DCCP (Not Scored)  
4.5.2 Disable SCTP (Not Scored)  
4.5.3 Disable RDS (Not Scored)  
4.5.4 Disable TIPC (Not Scored)  
4.6 Enable iptables (Scored)  
5 Logging and Auditing
5.1 Configure rsyslog
5.1.1 Install the rsyslog package (Scored)  
5.1.2 Activate the rsyslog Service (Scored)  
5.1.3 Configure /etc/rsyslog.conf (Not Scored)  
5.1.4 Create and Set Permissions on rsyslog Log Files (Scored)  
5.1.5 Configure rsyslog to Send Logs to a Remote Log Host (Scored)  
5.1.6 Accept Remote rsyslog Messages Only on Designated Log Hosts
 
(Not Scored)
5.2 Configure System Accounting (auditd)
5.2.1 Configure Data Retention
5.2.1.1 Configure Audit Log Storage Size (Not Scored)  
5.2.1.2 Disable System on Audit Log Full (Not Scored)  
5.2.1.3 Keep All Auditing Information (Scored)  
5.2.2 Enable auditd Service (Scored)  
5.2.3 Enable Auditing for Processes That Start Prior to auditd (Scored)  
5.2.4 Record Events That Modify Date and Time Information (Scored)  
5.2.5 Record Events That Modify User/Group Information (Scored)  
5.2.6 Record Events That Modify the System's Network Environment
 
(Scored)
5.2.7 Record Events That Modify the System's Mandatory Access
 
Controls (Scored)
5.2.8 Collect Login and Logout Events (Scored)  
5.2.9 Collect Session Initiation Information (Scored)  
5.2.10 Collect Discretionary Access Control Permission Modification
 
Events (Scored)
5.2.11 Collect Unsuccessful Unauthorized Access Attempts to Files
 
(Scored)
5.2.12 Collect Use of Privileged Commands (Scored)  
5.2.13 Collect Successful File System Mounts (Scored)  
5.2.14 Collect File Deletion Events by User (Scored)  
5.2.15 Collect Changes to System Administration Scope (sudoers)
 
(Scored)
 5.2.16 Collect System Administrator Actions (sudolog) (Scored)
5.2.17 Collect Kernel Module Loading and Unloading (Scored)  
5.2.18 Make the Audit Configuration Immutable (Scored)  
5.3 Configure logrotate (Not Scored)  
6 System Access, Authentication and Authorization
6.1 Configure cron and anacron
6.1.1 Enable anacron Daemon (Scored)  
6.1.2 Enable crond Daemon (Scored)  
6.1.3 Set User/Group Owner and Permission on /etc/anacrontab
 
(Scored)
 6.1.4 Set User/Group Owner and Permission on /etc/crontab (Scored)
6.1.5 Set User/Group Owner and Permission on /etc/cron.hourly
 
(Scored)
6.1.6 Set User/Group Owner and Permission on /etc/cron.daily
 
(Scored)
6.1.7 Set User/Group Owner and Permission on /etc/cron.weekly
 
(Scored)
6.1.8 Set User/Group Owner and Permission on /etc/cron.monthly
 
(Scored)
6.1.9 Set User/Group Owner and Permission on /etc/cron.d (Scored)  
6.1.10 Restrict at Daemon (Scored)  
6.1.11 Restrict at/cron to Authorized Users (Scored)  
6.2 Configure SSH
6.2.1 Set SSH Protocol to 2 (Scored)  
6.2.2 Set LogLevel to INFO (Scored)  
6.2.3 Set Permissions on /etc/ssh/sshd_config (Scored)  
6.2.4 Disable SSH X11 Forwarding (Scored)  
6.2.5 Set SSH MaxAuthTries to 4 or Less (Scored)  
6.2.6 Set SSH IgnoreRhosts to Yes (Scored)  
6.2.7 Set SSH HostbasedAuthentication to No (Scored)  
6.2.8 Disable SSH Root Login (Scored)  
6.2.9 Set SSH PermitEmptyPasswords to No (Scored)  
6.2.10 Do Not Allow Users to Set Environment Options (Scored)  
6.2.11 Use Only Approved Cipher in Counter Mode (Scored)  
6.2.12 Set Idle Timeout Interval for User Login (Scored)  
6.2.13 Limit Access via SSH (Scored)  
6.2.14 Set SSH Banner (Scored)  
6.3 Configure PAM
6.3.1 Upgrade Password Hashing Algorithm to SHA-512 (Scored)  
6.3.2 Set Password Creation Requirement Parameters Using
 
pam_cracklib (Scored)
6.3.3 Set Lockout for Failed Password Attempts (Not Scored)  
6.3.4 Limit Password Reuse (Scored)  
6.4 Restrict root Login to System Console (Not Scored)  
6.5 Restrict Access to the su Command (Scored)  
7 User Accounts and Environment
7.1 Set Shadow Password Suite Parameters (/etc/login.defs)
7.1.1 Set Password Expiration Days (Scored)  
7.1.2 Set Password Change Minimum Number of Days (Scored)  
7.1.3 Set Password Expiring Warning Days (Scored)  
7.2 Disable System Accounts (Scored)  
7.3 Set Default Group for root Account (Scored)  
7.4 Set Default umask for Users (Scored)  
7.5 Lock Inactive User Accounts (Scored)  
8 Warning Banners
8.1 Set Warning Banner for Standard Login Services (Scored)  
8.2 Remove OS Information from Login Warning Banners (Scored)  
8.3 Set GNOME Warning Banner (Not Scored)  
9 System Maintenance
9.1 Verify System File Permissions
9.1.1 Verify System File Permissions (Not Scored)  
9.1.2 Verify Permissions on /etc/passwd (Scored)  
9.1.3 Verify Permissions on /etc/shadow (Scored)  
9.1.4 Verify Permissions on /etc/gshadow (Scored)  
9.1.5 Verify Permissions on /etc/group (Scored)  
9.1.6 Verify User/Group Ownership on /etc/passwd (Scored)  
9.1.7 Verify User/Group Ownership on /etc/shadow (Scored)  
9.1.8 Verify User/Group Ownership on /etc/gshadow (Scored)  
9.1.9 Verify User/Group Ownership on /etc/group (Scored)  
9.1.10 Find World Writable Files (Not Scored)  
9.1.11 Find Un-owned Files and Directories (Scored)  
9.1.12 Find Un-grouped Files and Directories (Scored)  
9.1.13 Find SUID System Executables (Not Scored)  
9.1.14 Find SGID System Executables (Not Scored)  
9.2 Review User and Group Settings
9.2.1 Ensure Password Fields are Not Empty (Scored)  
9.2.2 Verify No Legacy "+" Entries Exist in /etc/passwd File (Scored)  
9.2.3 Verify No Legacy "+" Entries Exist in /etc/shadow File (Scored)  
9.2.4 Verify No Legacy "+" Entries Exist in /etc/group File (Scored)  
9.2.5 Verify No UID 0 Accounts Exist Other Than root (Scored)  
9.2.6 Ensure root PATH Integrity (Scored)  
 9.2.7 Check Permissions on User Home Directories (Scored)
9.2.8 Check User Dot File Permissions (Scored)  
 9.2.9 Check Permissions on User .netrc Files (Scored)
 9.2.10 Check for Presence of User .rhosts Files (Scored)
 9.2.11 Check Groups in /etc/passwd (Scored)
 9.2.12 Check That Users Are Assigned Valid Home Directories (Scored)
9.2.13 Check User Home Directory Ownership (Scored)  
9.2.14 Check for Duplicate UIDs (Scored)  
9.2.15 Check for Duplicate GIDs (Scored)  
9.2.16 Check That Reserved UIDs Are Assigned to System Accounts
 
(Scored)
9.2.17 Check for Duplicate User Names (Scored)  
9.2.18 Check for Duplicate Group Names (Scored)  
 9.2.19 Check for Presence of User .netrc Files (Scored)
9.2.20 Check for Presence of User .forward Files (Scored)  
Appendix: Change History
Date Version Changes for this version
01-06-2015 1.0.0 Initial Release
07-06-2015 1.1.0 Updated to cover 2015.03
