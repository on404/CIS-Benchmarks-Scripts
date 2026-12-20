# Remediation steps - CIS Debian Linux 10 Benchmark v1.0.0 (archived)

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1.1.1 Ensure mounting of freevxfs filesystems is disabled (Scored)

Level: L1

Edit or create a file in the /etc/modprobe.d/ directory ending in .conf
Example: vi /etc/modprobe.d/freevxfs.conf
and add the following line:

```text
install freevxfs /bin/true
```

Run the following command to unload the freevxfs module:

```text
rmmod freevxfs
```

## 1.1.1.2 Ensure mounting of jffs2 filesystems is disabled (Scored)

Level: L1

Edit or create a file in the /etc/modprobe.d/ directory ending in .conf
Example: vi /etc/modprobe.d/jffs2.conf
and add the following line:

```text
install jffs2 /bin/true
```

Run the following command to unload the jffs2 module:

```text
# rmmod jffs2
```

## 1.1.1.3 Ensure mounting of hfs filesystems is disabled (Scored)

Level: L1

Edit or create a file in the /etc/modprobe.d/ directory ending in .conf
Example: vi /etc/modprobe.d/hfs.conf
and add the following line:

```text
install hfs /bin/true
```

Run the following command to unload the hfs module:

```text
# rmmod hfs
```

## 1.1.1.4 Ensure mounting of hfsplus filesystems is disabled (Scored)

Level: L1

Edit or create a file in the /etc/modprobe.d/ directory ending in .conf
Example: vi /etc/modprobe.d/hfsplus.conf
and add the following line:

```text
install hfsplus /bin/true
```

Run the following command to unload the hfsplus module:

```text
# rmmod hfsplus
```

## 1.1.1.5 Ensure mounting of squashfs filesystems is disabled (Scored)

Level: L1

Edit or create a file in the /etc/modprobe.d/ directory ending in .conf
Example: vi /etc/modprobe.d/squashfs.conf
and add the following line:

```text
install squashfs /bin/true
```

Run the following command to unload the squashfs module:

```text
# rmmod squashfs
```

## 1.1.1.6 Ensure mounting of udf filesystems is disabled (Scored)

Level: L1

Edit or create a file in the /etc/modprobe.d/ directory ending in .conf
Example: vi /etc/modprobe.d/udf.conf
and add the following line:

```text
install udf /bin/true
```

Run the following command to unload the udf module:

```text
# rmmod udf
```

## 1.1.1.7 Ensure mounting of FAT filesystems is limited (Not Scored)

Level: L2

Edit or create a file in the /etc/modprobe.d/ directory ending in .conf
Example: vi /etc/modprobe.d/vfat.conf

```text
install vfat /bin/true
```

Run the following command to unload the vfat module:

```text
# rmmod vfat
```

## 1.1.2 Ensure /tmp is configured (Scored)

Level: L1

Configure /etc/fstab as appropriate.

```text
example:
tmpfs /tmp tmpfs     defaults,rw,nosuid,nodev,noexec,relatime  0 0
```

OR
Run the following commands to enable systemd /tmp mounting:

```text
systemctl unmask tmp.mount
systemctl enable tmp.mount
```

Edit /etc/systemd/system/local-fs.target.wants/tmp.mount to configure the /tmp
mount:

```text
[Mount]
What=tmpfs
Where=/tmp
Type=tmpfs
Options=mode=1777,strictatime,noexec,nodev,nosuid
```

## 1.1.3 Ensure nodev option set on /tmp partition (Scored)

Level: L1

Edit the /etc/fstab file and add nodev to the fourth field (mounting options) for the /tmp
partition. See the fstab(5) manual page for more information.
Run the following command to remount /tmp :

```text
# mount -o remount,nodev /tmp
```

OR
Edit /etc/systemd/system/local-fs.target.wants/tmp.mount to add nodev to the /tmp
mount options:

```text
[Mount]
Options=mode=1777,strictatime,noexec,nodev,nosuid
```

Run the following command to remount /tmp :

```text
# mount -o remount,nodev /tmp
```

## 1.1.4 Ensure nosuid option set on /tmp partition (Scored)

Level: L1

Edit the /etc/fstab file and add nosuid to the fourth field (mounting options) for the /tmp
partition. See the fstab(5) manual page for more information.
Run the following command to remount /tmp :

```text
# mount -o remount,nosuid /tmp
```

OR
Edit /etc/systemd/system/local-fs.target.wants/tmp.mount to add nosuid to the /tmp
mount options:

```text
[Mount]
Options=mode=1777,strictatime,noexec,nodev,nosuid
```

Run the following command to remount /tmp :

```text
# mount -o remount,nosuid /tmp
```

## 1.1.5 Ensure noexec option set on /tmp partition (Scored)

Level: L1

Edit the /etc/fstab file and add noexec to the fourth field (mounting options) for the /tmp
partition. See the fstab(5) manual page for more information.
Run the following command to remount /tmp :

```text
# mount -o remount,noexec /tmp
```

OR
Edit /etc/systemd/system/local-fs.target.wants/tmp.mount to add noexec to the /tmp
mount options:

```text
[Mount]
Options=mode=1777,strictatime,noexec,nodev,nosuid
```

Run the following command to remount /tmp :

```text
# mount -o remount,noexec /tmp
```

## 1.1.6 Ensure separate partition exists for /var (Scored)

Level: L2

For new installations, during installation create a custom partition setup and specify a
separate partition for /var .
For systems that were previously installed, create a new partition and configure
/etc/fstab as appropriate.

## 1.1.7 Ensure separate partition exists for /var/tmp (Scored)

Level: L2

For new installations, during installation create a custom partition setup and specify a
separate partition for /var/tmp .
For systems that were previously installed, create a new partition and configure
/etc/fstab as appropriate.

## 1.1.8 Ensure nodev option set on /var/tmp partition (Scored)

Level: L1

Edit the /etc/fstab file and add nodev to the fourth field (mounting options) for the
/var/tmp partition. See the fstab(5) manual page for more information.
Run the following command to remount /var/tmp :

```text
# mount -o remount,nodev /var/tmp
```

## 1.1.9 Ensure nosuid option set on /var/tmp partition (Scored)

Level: L1

Edit the /etc/fstab file and add nosuid to the fourth field (mounting options) for the
/var/tmp partition. See the fstab(5) manual page for more information.
Run the following command to remount /var/tmp :

```text
# mount -o remount,nosuid /var/tmp
```

## 1.1.10 Ensure noexec option set on /var/tmp partition (Scored)

Level: L1

Edit the /etc/fstab file and add noexec to the fourth field (mounting options) for the
/var/tmp partition. See the fstab(5) manual page for more information.
Run the following command to remount /var/tmp :

```text
# mount -o remount,noexec /var/tmp
```

## 1.1.11 Ensure separate partition exists for /var/log (Scored)

Level: L2

For new installations, during installation create a custom partition setup and specify a
separate partition for /var/log .
For systems that were previously installed, create a new partition and configure
/etc/fstab as appropriate.

## 1.1.12 Ensure separate partition exists for /var/log/audit (Scored)

Level: L2

For new installations, during installation create a custom partition setup and specify a
separate partition for /var/log/audit .
For systems that were previously installed, create a new partition and configure
/etc/fstab as appropriate.

## 1.1.13 Ensure separate partition exists for /home (Scored)

Level: L2

For new installations, during installation create a custom partition setup and specify a
separate partition for /home .
For systems that were previously installed, create a new partition and configure
/etc/fstab as appropriate.

## 1.1.14 Ensure nodev option set on /home partition (Scored)

Level: L1

Edit the /etc/fstab file and add nodev to the fourth field (mounting options) for the /home
partition. See the fstab(5) manual page for more information.

```text
# mount -o remount,nodev /home
```

Notes:
The actions in this recommendation refer to the /homepartition, which is the default user
partition that is defined in many distributions. If you have created other user partitions, it
is recommended that the Remediation and Audit steps be applied to these partitions as
well.

## 1.1.15 Ensure nodev option set on /dev/shm partition (Scored)

Level: L1

Edit the /etc/fstab file and add nodev to the fourth field (mounting options) for the
/dev/shm partition. See the fstab(5) manual page for more information.
Run the following command to remount /dev/shm :

```text
# mount -o remount,nodev /dev/shm
```

## 1.1.16 Ensure nosuid option set on /dev/shm partition (Scored)

Level: L1

Edit the /etc/fstab file and add nosuid to the fourth field (mounting options) for the
/dev/shm partition. See the fstab(5) manual page for more information.
Run the following command to remount /dev/shm :

```text
# mount -o remount,nosuid /dev/shm
```

Notes:
The setting in /etc/default/rcS, if present, will still be used, but the setting in
/etc/default/tmpfs will take precedence if enabled. If desired, the defaults may also be
overridden with an entry in in /etc/fstab
/run/shm was previously /dev/shm, and a compatibility symlink or bind mount will be
created to allow the old path to continue to function. If an fstab entry for /dev/shm exists
instead of /run/shm, then /dev/shm will continue to be used.

## 1.1.17 Ensure noexec option set on /dev/shm partition (Scored)

Level: L1

Edit the /etc/fstab file and add noexec to the fourth field (mounting options) for the
/dev/shm partition. See the fstab(5) manual page for more information.
Run the following command to remount /dev/shm:

```text
# mount -o remount,noexec /dev/shm
```

Notes:
The setting in /etc/default/rcS, if present, will still be used, but the setting in
/etc/default/tmpfs will take precedence if enabled. If desired, the defaults may also be
overridden with an entry in in /etc/fstab
/run/shm was previously /dev/shm, and a compatibility symlink or bind mount will be
created to allow the old path to continue to function. If an fstab entry for /dev/shm exists
instead of /run/shm, then /dev/shm will continue to be used.

## 1.1.18 Ensure nodev option set on removable media partitions (Not Scored)

Level: L1

Edit the /etc/fstab file and add nodev to the fourth field (mounting options) of all
removable media partitions. Look for entries that have mount points that contain words
such as floppy or cdrom. See the fstab(5) manual page for more information.

## 1.1.19 Ensure nosuid option set on removable media partitions (Not Scored)

Level: L1

Edit the /etc/fstab file and add nosuid to the fourth field (mounting options) of all
removable media partitions. Look for entries that have mount points that contain words
such as floppy or cdrom. See the fstab(5) manual page for more information.

## 1.1.20 Ensure noexec option set on removable media partitions (Not Scored)

Level: L1

Edit the /etc/fstab file and add noexec to the fourth field (mounting options) of all
removable media partitions. Look for entries that have mount points that contain words
such as floppy or cdrom. See the fstab(5) manual page for more information.

## 1.1.21 Ensure sticky bit is set on all world-writable directories (Scored)

Level: L1

Run the following command to set the sticky bit on all world writable directories:

```text
# df --local -P | awk '{if (NR!=1) print $6}' | xargs -I '{}' find '{}' -xdev -type d \( -perm -0002 -a ! -perm -1000 \) 2>/dev/null | xargs -I '{}' chmod a+t '{}'
```

Notes:
Some distributions may not support the --local option to df.

## 1.1.22 Disable Automounting (Scored)

Level: L1 Server , L2 Workstation

Run one of the following commands:
Run the following command to disable autofs :

```text
# systemctl --now disable autofs
```

OR
Run the following command to remove autofs

```text
# apt purge autofs
```

## 1.1.23 Disable USB Storage (Scored)

Level: L1 Server , L2 Workstation

Edit or create a file in the /etc/modprobe.d/ directory ending in .conf
Example: vi /etc/modprobe.d/usb_storage.conf
and add the following line:

```text
install usb-storage /bin/true
```

Run the following command to unload the usb-storage module:

```text
rmmod usb-storage
```

Notes:
An alternative solution to disabling the usb-storage module may be found in USBGuard.
Use of USBGuard and construction of USB device policies should be done in alignment with
site policy.

## 1.2.1 Ensure package manager repositories are configured (Not Scored)

Level: L1

Configure your package manager repositories according to site policy.

## 1.2.2 Ensure GPG keys are configured (Not Scored)

Level: L1

Update your package manager GPG keys in accordance with site policy.

## 1.3.1 Ensure sudo is installed (Scored)

Level: L1

Install sudo using the following command.

```text
# apt install sudo
```

OR

```text
# apt install sudo-ldap
```

## 1.3.2 Ensure sudo commands use pty (Scored)

Level: L1

edit the file /etc/sudoers or a file in /etc/sudoers.d/ with visudo -f and add the following
line:

```text
Defaults use_pty
```

## 1.3.3 Ensure sudo log file exists (Scored)

Level: L1

edit the file /etc/sudoers or a file in /etc/sudoers.d/ with visudo -f and add the following
line: and add the following line:

```text
Defaults  logfile="<PATH TO CUSTOM LOG FILE>"
```

Example

```text
Defaults  logfile="/var/log/sudo.log"
```

Notes:
visudo edits the sudoers file in a safe fashion, analogous to vipw(8). visudo locks the
sudoers file against multiple simultaneous edits, provides basic sanity checks, and checks
or parse errors. If the sudoers file is currently being edited you will receive a message to try
again later.

## 1.4.1 Ensure AIDE is installed (Scored)

Level: L1

Install AIDE using the appropriate package manager or manual installation:

```text
# apt install aide aide-common
```

Configure AIDE as appropriate for your environment. Consult the AIDE documentation for
options.
Initialize AIDE:

```text
# aideinit
```

Notes:
The prelinking feature can interfere with AIDE because it alters binaries to speed up their
start up times. Run prelink -ua to restore the binaries to their prelinked state, thus
avoiding false positives from AIDE.

## 1.4.2 Ensure filesystem integrity is regularly checked (Scored)

Level: L1

If cron will be used to schedule and run aide check
Run the following command:

```text
# crontab -u root -e
```

Add the following line to the crontab:

```text
0 5 * * * /usr/bin/aide.wrapper --config /etc/aide/aide.conf --check
```

OR
If aidecheck.service and aidecheck.timer will be used to schedule and run aide check:
Create or edit the file /etc/systemd/system/aidecheck.service and add the following
lines:

```text
[Unit]
Description=Aide Check
[Service]
Type=simple
ExecStart=/usr/bin/aide.wrapper --config /etc/aide/aide.conf --check [Install]
WantedBy=multi-user.target
```

Create or edit the file /etc/systemd/system/aidecheck.timer and add the following lines:

```text
[Unit]
Description=Aide check every day at 5AM
[Timer]
OnCalendar=*-*-* 05:00:00
Unit=aidecheck.service
[Install]
WantedBy=multi-user.target
```

Run the following commands:

```text
# chown root:root /etc/systemd/system/aidecheck.*
# chmod 0644 /etc/systemd/system/aidecheck.*
# systemctl daemon-reload
# systemctl enable aidecheck.service
# systemctl --now enable aidecheck.timer
```

## 1.5.1 Ensure permissions on bootloader config are configured (Scored)

Level: L1

Run the following commands to set permissions on your grub configuration:

```text
# chown root:root /boot/grub/grub.cfg
# chmod og-rwx /boot/grub/grub.cfg
```

Notes:
This recommendation is designed around the grub bootloader, if LILO or another
bootloader is in use in your environment enact equivalent settings.
Replace /boot/grub/grub.cfg with the appropriate grub configuration file for your
environment

## 1.5.2 Ensure bootloader password is set (Scored)

Level: L1

Create an encrypted password with grub-mkpasswd-pbkdf2:

```text
# grub-mkpasswd-pbkdf2
Enter password: <password>
Reenter password: <password>
PBKDF2 hash of your password is <encrypted-password>
```

Add the following into a custom /etc/grub.d configuration file:

```text
cat <<EOF
set superusers="<username>"
password_pbkdf2 <username> <encrypted-password>
EOF
```

The superuser/user information and password should not be contained in the
/etc/grub.d/00_header file as this file could be overwritten in a package update.
If there is a requirement to be able to boot/reboot without entering the password, edit
/etc/grub.d/10_linux and add --unrestricted to the line CLASS=
Example:

```text
CLASS="--class gnu-linux --class gnu --class os --unrestricted"
```

Run the following command to update the grub2 configuration:

```text
# update-grub
```

## 1.5.3 Ensure authentication required for single user mode (Scored)

Level: L1

Run the following command and follow the prompts to set a password for the root user:

```text
# passwd root
```

## 1.6.1 Ensure XD/NX support is enabled (Scored)

Level: L1

On 32 bit systems install a kernel with PAE support, no installation is required on 64 bit
systems:
If necessary configure your bootloader to load the new kernel and reboot the system.
You may need to enable NX or XD support in your bios.
Notes:
Ensure your system supports the XD or NX bit and has PAE support before implementing
this recommendation as this may prevent it from booting if these are not supported by
your hardware.

## 1.6.2 Ensure address space layout randomization (ASLR) is enabled (Scored)

Level: L1

Set the following parameter in /etc/sysctl.conf or a /etc/sysctl.d/* file:

```text
kernel.randomize_va_space = 2
```

Run the following command to set the active kernel parameter:

```text
# sysctl -w kernel.randomize_va_space=2
```

## 1.6.3 Ensure prelink is disabled (Scored)

Level: L1

Run the following command to restore binaries to normal:

```text
# prelink -ua
```

Uninstall prelink using the appropriate package manager or manual installation:

```text
# apt purge prelink
```

## 1.6.4 Ensure core dumps are restricted (Scored)

Level: L1

Add the following line to /etc/security/limits.conf or a /etc/security/limits.d/*
file:

```text
* hard core 0
```

Set the following parameter in /etc/sysctl.conf or a /etc/sysctl.d/* file:

```text
fs.suid_dumpable = 0
```

Run the following command to set the active kernel parameter:

```text
# sysctl -w fs.suid_dumpable=0
```

If systemd-coredump is installed:
edit /etc/systemd/coredump.conf and add/modify the following lines:

```text
Storage=none
ProcessSizeMax=0
```

Run the command:

```text
systemctl daemon-reload
```

## 1.7.1.1 Ensure AppArmor is installed (Scored)

Level: L1

Install Apparmor.

```text
# apt install apparmor
# apt install apparmor-utils
```

## 1.7.1.2 Ensure AppArmor is enabled in the bootloader configuration (Scored)

Level: L1

edit /etc/default/grub and add the appermor=1 and security=apparmor parameters to
the GRUB_CMDLINE_LINUX= line

```text
GRUB_CMDLINE_LINUX="apparmor=1 security=apparmor"
```

Run the following command to update the grub2 configuration:

```text
# update-grub
```

Notes:
This recommendation is designed around the grub bootloader, if LILO or another
bootloader is in use in your environment enact equivalent settings.

## 1.7.1.3 Ensure all AppArmor Profiles are in enforce or complain mode (Scored)

Level: L1

Run the following command to set all profiles to enforce mode:

```text
# aa-enforce /etc/apparmor.d/*
```

OR
Run the following command to set all profiles to complain mode:

```text
# aa-complain /etc/apparmor.d/*
```

Any unconfined processes may need to have a profile created or activated for them and
then be restarted.

## 1.7.1.4 Ensure all AppArmor Profiles are enforcing (Scored)

Level: L2

Run the following command to set all profiles to enforce mode:

```text
# aa-enforce /etc/apparmor.d/*
```

Any unconfined processes may need to have a profile created or activated for them and
then be restarted.

## 1.8.1.1 Ensure message of the day is configured properly (Scored)

Level: L1

Edit the /etc/motd file with the appropriate contents according to your site policy, remove
any instances of \m , \r , \s , \v or references to the OS platform
OR
If the motd is not used, this file can be removed.
Run the following command to remove the motd file:

```text
# rm /etc/motd
```

## 1.8.1.2 Ensure local login warning banner is configured properly (Scored)

Level: L1

Edit the /etc/issue file with the appropriate contents according to your site policy,
remove any instances of \m , \r , \s , \v or references to the OS platform

```text
# echo "Authorized uses only. All activity may be monitored and reported." > /etc/issue
```

## 1.8.1.3 Ensure remote login warning banner is configured properly (Scored)

Level: L1

Edit the /etc/issue.net file with the appropriate contents according to your site policy,
remove any instances of \m , \r , \s , \v or references to the OS platform

```text
# echo "Authorized uses only. All activity may be monitored and reported." > /etc/issue.net
```

## 1.8.1.4 Ensure permissions on /etc/motd are configured (Scored)

Level: L1

Run the following commands to set permissions on /etc/motd :

```text
# chown root:root /etc/motd
# chmod u-x,go-wx /etc/motd
```

## 1.8.1.5 Ensure permissions on /etc/issue are configured (Scored)

Level: L1

Run the following commands to set permissions on /etc/issue :

```text
# chown root:root /etc/issue
# chmod u-x,go-wx /etc/issue
```

## 1.8.1.6 Ensure permissions on /etc/issue.net are configured (Scored)

Level: L1

Run the following commands to set permissions on /etc/issue.net :

```text
# chown root:root /etc/issue.net
# chmod u-x,go-wx /etc/issue.net
```

## 1.8.2 Ensure GDM login banner is configured (Scored)

Level: L1

Edit or create the file /etc/gdm3/greeter.dconf-defaults and add the following:

```text
[org/gnome/login-screen]
banner-message-enable=true
banner-message-text='Authorized uses only. All activity may be monitored and reported.'
```

Notes:
Additional options and sections may appear in the /etc/dconf/db/gdm.d/01-banner-
message file.
If a different GUI login service is in use, consult your documentation and apply an
equivalent banner.

## 1.9 Ensure updates, patches, and additional security software are installed (Not Scored)

Level: L1

Use your package manager to update all packages on the system according to site policy.
Run the following command to update all packages following local site policy guidance on
applying updates and patches:

```text
# apt upgrade
```

OR

```text
# apt dist-upgrade
```

Notes:
Site policy may mandate a testing period before install onto production systems for
available updates.
upgrade: upgrade is used to install the newest versions of all packages currently installed
on the system from the sources enumerated in /etc/apt/sources.list. Packages currently
installed with new versions available are retrieved and upgraded; under no circumstances
are currently installed packages removed, or packages not already installed retrieved and
installed. New versions of currently installed packages that cannot be upgraded without
changing the install status of another package will be left at their current version. An
update must be performed first so that apt knows that new versions of packages are
available.
dist-upgrade: dist-upgrade in addition to performing the function of upgrade, also
intelligently handles changing dependencies with new versions of packages; apt has a
"smart" conflict resolution system, and it will attempt to upgrade the most important
packages at the expense of less important ones if necessary. So, dist-upgrade command
may remove some packages. The /etc/apt/sources.list file contains a list of locations from
which to retrieve desired package files. See also apt_preferences(5) for a mechanism for
overriding the general settings for individual packages.

## 2.1.1 Ensure xinetd is not installed (Scored)

Level: L1

Run the following commands to remove xinetd:

```text
# apt purge xinetd
```

Notes:
Additional methods of disabling a service exist. Consult your distribution documentation
for appropriate methods.

## 2.1.2 Ensure openbsd-inetd is not installed (Scored)

Level: L1

Run the following command to uninstall openbsd-inetd:

```text
apt purge openbsd-inetd
```

## 2.2.1.1 Ensure time synchronization is in use (Scored)

Level: L1

On systems where host based time synchronization is not available, configure systemd-
timesyncd. If "full featured" and/or encrypted time synchronization is required, install
chrony or NTP.
To install chrony:

```text
# atp install chrony
```

To install ntp:

```text
# apt install ntp
```

On virtual systems where host based time synchronization is available consult your
virtualization software documentation and setup host based synchronization.
Notes:
systemd-timesyncd is part of systemd. Some versions of systemd have been compiled
without systemd-timesycnd. On these distributions, chrony or NTP should be used instead
of systemd-timesycnd.

## 2.2.1.2 Ensure systemd-timesyncd is configured (Not Scored)

Level: L1

Run the following command to enable systemd-timesyncd

```text
# systemctl enable systemd-timesyncd.service
```

edit the file /etc/systemd/timesyncd.conf and add/modify the following lines:

```text
NTP=0.debian.pool.ntp.org 1.debian.pool.ntp.org #Servers listed should be In Accordence With Local Policy
FallbackNTP=2.debian.pool.ntp.org 3.debian.pool.ntp.org #Servers listed should be In Accordence With Local Policy
RootDistanceMax=1 #should be In Accordence With Local Policy
```

Run the following commands to start systemd-timesyncd.service

```text
# systemctl start systemd-timesyncd.service
# timedatectl set-ntp true
```

Notes:
some versions of systemd have been compiled without systemd-timesycnd. On these
distributions, chrony or NTP should be used instead of systemd-timesycnd.
Not all options are avalible on all versions of systemd-timesyncd

## 2.2.1.3 Ensure chrony is configured (Scored)

Level: L1

Add or edit server or pool lines to /etc/chrony.conf as appropriate:

```text
server <remote-server>
```

Configure chrony to run as the chrony user by configuring the appropriate startup script
for your distribution. Startup scripts are typically stored in /etc/init.d or /etc/systemd.

## 2.2.1.4 Ensure ntp is configured (Scored)

Level: L1

Add or edit restrict lines in /etc/ntp.conf to match the following:

```text
restrict -4 default kod nomodify notrap nopeer noquery
restrict -6 default kod nomodify notrap nopeer noquery
```

Add or edit server or pool lines to /etc/ntp.conf as appropriate:

```text
server <remote-server>
```

Configure ntp to run as the ntp user by adding or editing the /etc/init.d/ntp file:

```text
RUNASUSER=ntp
```

## 2.2.2 Ensure X Window System is not installed (Scored)

Level: L1

Remove the X Windows System packages:

```text
apt purge xserver-xorg*
```

## 2.2.3 Ensure Avahi Server is not enabled (Scored)

Level: L1

Run the following command to disable avahi-daemon:

```text
# systemctl --now disable avahi-daemon
```

Notes:
Additional methods of disabling a service exist. Consult your distribution documentation
for appropriate methods.

## 2.2.4 Ensure CUPS is not enabled (Scored)

Level: L1 Server , L2 Workstation

Run one of the following commands to disable cups :

```text
# systemctl --now disable cups
```

## 2.2.5 Ensure DHCP Server is not enabled (Scored)

Level: L1

Run one of the following commands to disable dhcpd:

```text
# systemctl --now disable isc-dhcp-server
# systemctl --now disable isc-dhcp-server6
```

## 2.2.6 Ensure LDAP server is not enabled (Scored)

Level: L1

Run one of the following commands to disable slapd:

```text
# systemctl --now disable slapd
```

## 2.2.7 Ensure NFS and RPC are not enabled (Scored)

Level: L1

Run the following commands to disable nfs and rpcbind:

```text
# systemctl --now disable nfs-server
# systemctl --now disable rpcbind
```

Notes:
Additional methods of disabling a service exist. Consult your distribution documentation
for appropriate methods.

## 2.2.8 Ensure DNS Server is not enabled (Scored)

Level: L1

Run the following commands to disable DNS server:

```text
# systemctl --now disable bind9
```

Notes:
Additional methods of disabling a service exist. Consult your distribution documentation
for appropriate methods.

## 2.2.9 Ensure FTP Server is not enabled (Scored)

Level: L1

Run the following command to disable vsftpd:

```text
# systemctl --now disable vsftpd
```

Notes:
Additional methods of disabling a service exist. Consult your distribution documentation
for appropriate methods.
Additional FTP servers also exist and should be audited.

## 2.2.10 Ensure HTTP server is not enabled (Scored)

Level: L1

Run the following command to disable apache:

```text
# systemctl --now disable apache2
```

Notes:
Additional methods of disabling a service exist. Consult your distribution documentation
for appropriate methods.
Several httpd servers exist and can use other service names. apache, apache2, lighttpd,
and nginx are example services that provide an HTTP server. These and other services
should also be audited.

## 2.2.11 Ensure email services are not enabled (Scored)

Level: L1

Run one of the following commands to disable dovecot :

```text
# systemctl --now disable dovecot
```

Notes:
Additional methods of disabling a service exist. Consult your distribution documentation
for appropriate methods.
Several IMAP/POP3 servers exist and can use other service names. courier-imap and
cyrus-imap are example services that provide a mail server. These and other services
should also be audited.

## 2.2.12 Ensure Samba is not enabled (Scored)

Level: L1

Run the following command to disable Samba:

```text
# systemctl --now disable smbd
```

Notes:
Additional methods of disabling a service exist. Consult your distribution documentation
for appropriate methods.

## 2.2.13 Ensure HTTP Proxy Server is not enabled (Scored)

Level: L1

Run the following command to disable squid:

```text
# systemctl --now disable squid
```

Notes:
Additional methods of disabling a service exist. Consult your distribution documentation
for appropriate methods.
On some distributions the squid service is known as squid3, not squid. Several HTTP proxy
servers exist. These and other services should be checked.

## 2.2.14 Ensure SNMP Server is not enabled (Scored)

Level: L1

Run the following command to disable snmpd:

```text
# systemctl --now disable snmpd
```

Notes:
Additional methods of disabling a service exist. Consult your distribution documentation
for appropriate methods.

## 2.2.15 Ensure mail transfer agent is configured for local-only mode (Scored)

Level: L1

Edit /etc/exim4/update-exim4.conf.conf and and or modify following lines
to look like the lines below:

```text
dc_eximconfig_configtype='local'
dc_local_interfaces='127.0.0.1 ; ::1'
dc_readhost=''
dc_relay_domains=''
dc_minimaldns='false'
dc_relay_nets=''
dc_smarthost=''
dc_use_split_config='false'
dc_hide_mailname=''
dc_mailname_in_oh='true'
dc_localdelivery='mail_spool'
```

Restart exim4:

```text
# systemctl restart exim4
```

Notes:
This recommendation is designed around the exim4 mail server, depending on your
environment you may have an alternative MTA installed such as sendmail. If this is the case
consult the documentation for your installed MTA to configure the recommended state.

## 2.2.16 Ensure rsync service is not enabled (Scored)

Level: L1

Run the following command to disable rsync:

```text
# systemctl --now disable rsync
```

Notes:
Additional methods of disabling a service exist. Consult your distribution documentation
for appropriate methods.

## 2.2.17 Ensure NIS Server is not enabled (Scored)

Level: L1

Run the following command to disable nis:

```text
# systemctl --now disable nis
```

Notes:
Additional methods of disabling a service exist. Consult your distribution documentation
for appropriate methods.

## 2.3.1 Ensure NIS Client is not installed (Scored)

Level: L1

Uninstall nis:

```text
apt purge nis
```

## 2.3.2 Ensure rsh client is not installed (Scored)

Level: L1

Uninstall rsh:

```text
apt purge rsh-client
```

## 2.3.3 Ensure talk client is not installed (Scored)

Level: L1

Uninstall talk:

```text
apt purge talk
```

## 2.3.4 Ensure telnet client is not installed (Scored)

Level: L1

Uninstall telnet:

```text
# apt purge telnet
```

## 2.3.5 Ensure LDAP client is not installed (Scored)

Level: L1

Uninstall ldap-utils:

```text
# apt purge ldap-utils
```

## 3.1.1 Disable IPv6 (Not Scored)

Level: L2

Edit /etc/default/grub and add ipv6.disable=1 to the GRUB_CMDLINE_LINUX parameters:

```text
GRUB_CMDLINE_LINUX="ipv6.disable=1"
```

Run the following command to update the grub2 configuration:

```text
# update-grub
```

## 3.1.2 Ensure wireless interfaces are disabled (Scored)

Level: L1 Server , L2 Workstation

Run the following command to disable any wireless interfaces:

```text
# nmcli radio all off
```

## 3.2.1 Ensure packet redirect sending is disabled (Scored)

Level: L1

Set the following parameters in /etc/sysctl.conf or a /etc/sysctl.d/* file:

```text
net.ipv4.conf.all.send_redirects = 0
net.ipv4.conf.default.send_redirects = 0
```

Run the following commands to set the active kernel parameters:

```text
# sysctl -w net.ipv4.conf.all.send_redirects=0
# sysctl -w net.ipv4.conf.default.send_redirects=0
# sysctl -w net.ipv4.route.flush=1
```

## 3.2.2 Ensure IP forwarding is disabled (Scored)

Level: L1

Run the following command to restore the default parameter and set the active kernel
parameter:

```text
# grep -Els "^\s*net\.ipv4\.ip_forward\s*=\s*1" /etc/sysctl.conf /etc/sysctl.d/*.conf /usr/lib/sysctl.d/*.conf /run/sysctl.d/*.conf | while read filename; do sed -ri "s/^\s*(net\.ipv4\.ip_forward\s*)(=)(\s*\S+\b).*$/# *REMOVED* \1/" $filename; done; sysctl -w net.ipv4.ip_forward=0; sysctl -w net.ipv4.route.flush=1
```

IF IPv6 is enabled:
Run the following command to restore the default parameter and set the active kernel
parameter:

```text
# grep -Els "^\s*net\.ipv6\.conf\.all\.forwarding\s*=\s*1" /etc/sysctl.conf /etc/sysctl.d/*.conf /usr/lib/sysctl.d/*.conf /run/sysctl.d/*.conf | while read filename; do sed -ri "s/^\s*(net\.ipv6\.conf\.all\.forwarding\s*)(=)(\s*\S+\b).*$/# *REMOVED* \1/" $filename; done; sysctl -w net.ipv6.conf.all.forwarding=0; sysctl -w net.ipv6.route.flush=1
```

## 3.3.1 Ensure source routed packets are not accepted (Scored)

Level: L1

Set the following parameters in /etc/sysctl.conf or a /etc/sysctl.d/* file:

```text
net.ipv4.conf.all.accept_source_route = 0 net.ipv4.conf.default.accept_source_route = 0
```

Run the following commands to set the active kernel parameters:

```text
# sysctl -w net.ipv4.conf.all.accept_source_route=0
# sysctl -w net.ipv4.conf.default.accept_source_route=0
# sysctl -w net.ipv4.route.flush=1
```

IF IPv6 is enabled:
Set the following parameters in /etc/sysctl.conf or a /etc/sysctl.d/* file:

```text
net.ipv6.conf.all.accept_source_route = 0 net.ipv6.conf.default.accept_source_route = 0
```

Run the following commands to set the active kernel parameters:

```text
# sysctl -w net.ipv6.conf.all.accept_source_route=0
# sysctl -w net.ipv6.conf.default.accept_source_route=0
# sysctl -w net.ipv6.route.flush=1
```

## 3.3.2 Ensure ICMP redirects are not accepted (Scored)

Level: L1

Set the following parameters in /etc/sysctl.conf or a /etc/sysctl.d/* file:

```text
net.ipv4.conf.all.accept_redirects = 0
net.ipv4.conf.default.accept_redirects = 0
```

Run the following commands to set the active kernel parameters:

```text
# sysctl -w net.ipv4.conf.all.accept_redirects=0
# sysctl -w net.ipv4.conf.default.accept_redirects=0
# sysctl -w net.ipv4.route.flush=1
```

IF IPv6 is enabled:
Set the following parameters in /etc/sysctl.conf or a /etc/sysctl.d/* file:

```text
net.ipv6.conf.all.accept_redirects = 0
net.ipv6.conf.default.accept_redirects = 0
```

Run the following commands to set the active kernel parameters:

```text
# sysctl -w net.ipv6.conf.all.accept_redirects=0
# sysctl -w net.ipv6.conf.default.accept_redirects=0
# sysctl -w net.ipv6.route.flush=1
```

## 3.3.3 Ensure secure ICMP redirects are not accepted (Scored)

Level: L1

Set the following parameters in /etc/sysctl.conf or a /etc/sysctl.d/* file:

```text
net.ipv4.conf.all.secure_redirects = 0
net.ipv4.conf.default.secure_redirects = 0
```

Run the following commands to set the active kernel parameters:

```text
# sysctl -w net.ipv4.conf.all.secure_redirects=0
# sysctl -w net.ipv4.conf.default.secure_redirects=0
# sysctl -w net.ipv4.route.flush=1
```

## 3.3.4 Ensure suspicious packets are logged (Scored)

Level: L1

Set the following parameters in /etc/sysctl.conf or a /etc/sysctl.d/* file:

```text
net.ipv4.conf.all.log_martians = 1
net.ipv4.conf.default.log_martians = 1
```

Run the following commands to set the active kernel parameters:

```text
# sysctl -w net.ipv4.conf.all.log_martians=1
# sysctl -w net.ipv4.conf.default.log_martians=1
# sysctl -w net.ipv4.route.flush=1
```

## 3.3.5 Ensure broadcast ICMP requests are ignored (Scored)

Level: L1

Set the following parameters in /etc/sysctl.conf or a /etc/sysctl.d/* file:

```text
net.ipv4.icmp_echo_ignore_broadcasts = 1
```

Run the following commands to set the active kernel parameters:

```text
# sysctl -w net.ipv4.icmp_echo_ignore_broadcasts=1
# sysctl -w net.ipv4.route.flush=1
```

## 3.3.6 Ensure bogus ICMP responses are ignored (Scored)

Level: L1

Set the following parameter in /etc/sysctl.conf or a /etc/sysctl.d/* file:

```text
net.ipv4.icmp_ignore_bogus_error_responses = 1
```

Run the following commands to set the active kernel parameters:

```text
# sysctl -w net.ipv4.icmp_ignore_bogus_error_responses=1
# sysctl -w net.ipv4.route.flush=1
```

## 3.3.7 Ensure Reverse Path Filtering is enabled (Scored)

Level: L1

Set the following parameters in /etc/sysctl.conf or a /etc/sysctl.d/* file:

```text
net.ipv4.conf.all.rp_filter = 1
net.ipv4.conf.default.rp_filter = 1
```

Run the following commands to set the active kernel parameters:

```text
# sysctl -w net.ipv4.conf.all.rp_filter=1
# sysctl -w net.ipv4.conf.default.rp_filter=1
# sysctl -w net.ipv4.route.flush=1
```

## 3.3.8 Ensure TCP SYN Cookies is enabled (Scored)

Level: L1

Set the following parameters in /etc/sysctl.conf or a /etc/sysctl.d/* file:

```text
net.ipv4.tcp_syncookies = 1
```

Run the following commands to set the active kernel parameters:

```text
# sysctl -w net.ipv4.tcp_syncookies=1
# sysctl -w net.ipv4.route.flush=1
```

## 3.3.9 Ensure IPv6 router advertisements are not accepted (Scored)

Level: L1

IF IPv6 is enabled:
Set the following parameters in /etc/sysctl.conf or a /etc/sysctl.d/* file:

```text
net.ipv6.conf.all.accept_ra = 0
net.ipv6.conf.default.accept_ra = 0
```

Run the following commands to set the active kernel parameters:

```text
# sysctl -w net.ipv6.conf.all.accept_ra=0
# sysctl -w net.ipv6.conf.default.accept_ra=0
# sysctl -w net.ipv6.route.flush=1
```

## 3.4.1 Ensure DCCP is disabled (Scored)

Level: L2

Edit or create a file in the /etc/modprobe.d/ directory ending in .conf
Example: vi /etc/modprobe.d/dccp.conf
and add the following line:

```text
install dccp /bin/true
```

## 3.4.2 Ensure SCTP is disabled (Scored)

Level: L2

Edit or create a file in the /etc/modprobe.d/ directory ending in .conf
Example: vi /etc/modprobe.d/sctp.conf
and add the following line:

```text
install sctp /bin/true
```

## 3.4.3 Ensure RDS is disabled (Scored)

Level: L2

Edit or create a file in the /etc/modprobe.d/ directory ending in .conf
Example: vi /etc/modprobe.d/rds.conf
and add the following line:

```text
install rds /bin/true
```

## 3.4.4 Ensure TIPC is disabled (Scored)

Level: L2

Edit or create a file in the /etc/modprobe.d/ directory ending in .conf
Example: vi /etc/modprobe.d/tipc.conf
and add the following line:

```text
install tipc /bin/true
```

## 3.5.1.1 Ensure a Firewall package is installed (Scored)

Level: L1

Run one of the following commands to install the Firewall package that follows local site
policy:
To install UFW, run the following command:

```text
# apt install ufw
```

To install nftables, run the following command:

```text
# apt install nftables
```

To install iptables, run the following command:

```text
# apt install iptables
```

## 3.5.2.1 Ensure ufw service is enabled (Scored)

Level: L1

Run the following command to enable ufw:

```text
# ufw enable
```

## 3.5.2.2 Ensure default deny firewall policy (Scored)

Level: L1

Run the following commands to implement a default deny policy:

```text
# ufw default deny incoming
# ufw default deny outgoing
# ufw default deny routed
```

## 3.5.2.3 Ensure loopback traffic is configured (Scored)

Level: L1

Run the following commands to implement the loopback rules:

```text
# ufw allow in on lo
# ufw allow out from lo
# sudo ufw deny in from 127.0.0.0/8
# sudo ufw deny in from ::1
```

## 3.5.2.4 Ensure outbound connections are configured (Not Scored)

Level: L1

Configure ufw in accordance with site policy. The following commands will implement a
policy to allow all outbound connections on all interfaces:

```text
# ufw allow out on all
```

Notes:
Changing firewall settings while connected over network can result in being locked out of
the system. Unlike iptables, when a new outbound rule is added, ufw automatically takes
care of associated established connections, so no rules for the latter kind are required.

## 3.5.2.5 Ensure firewall rules exist for all open ports (Scored)

Level: L1

For each port identified in the audit which does not have a firewall rule establish a proper
rule for accepting inbound connections:

```text
# ufw allow in <port>/<tcp or udp protocol>
```

Notes:
Changing firewall settings while connected over network can result in being locked out of
the system.
The remediation command opens up the port to traffic from all sources. Consult ufw
documentation and set any restrictions in compliance with site policy.

## 3.5.3.1 Ensure iptables are flushed (Not Scored)

Level: L1

Run the following commands to flush iptables:
For iptables:

```text
# iptables -F
```

For ip6tables

```text
# ip6tables -F
```

## 3.5.3.2 Ensure a table exists (Scored)

Level: L1

Run the following command to create a table in nftables

```text
# nft create table inet <table name>
```

Example:

```text
# nft create table inet filter
```

## 3.5.3.3 Ensure base chains exist (Scored)

Level: L1

Run the following command to create the base chains:

```text
# nft create chain inet <table name> <base chain name> { type filter hook <(input|forward|output)> priority 0 \; }
```

Example:

```text
# nft create chain inet filter input { type filter hook input priority 0 \; }
# nft create chain inet filter forward { type filter hook forward priority 0 \; }
# nft create chain inet filter output { type filter hook output priority 0 \;
}
```

## 3.5.3.4 Ensure loopback traffic is configured (Scored)

Level: L1

Run the following commands to implement the loopback rules:

```text
# nft add rule inet filter input iif lo accept
# nft create rule inet filter input ip saddr 127.0.0.0/8 counter drop
```

IF IPv6 is enabled on the system, run the following command to implement the IPv6
loopback rule:

```text
# nft add rule inet filter input ip6 saddr ::1 counter drop
```

## 3.5.3.5 Ensure outbound and established connections are configured (Not Scored)

Level: L1

Configure nftables in accordance with site policy. The following commands will implement
a policy to allow all outbound connections and all established connections:

```text
# nft add rule inet filter input ip protocol tcp ct state established accept
# nft add rule inet filter input ip protocol udp ct state established accept
# nft add rule inet filter input ip protocol icmp ct state established accept
# nft add rule inet filter output ip protocol tcp ct state new,related,established accept
# nft add rule inet filter output ip protocol udp ct state new,related,established accept
# nft add rule inet filter output ip protocol icmp ct state new,related,established accept
```

## 3.5.3.6 Ensure default deny firewall policy (Scored)

Level: L1

Run the following command for the base chains with the input, forward, and output hooks
to implement a default DROP policy:

```text
# nft chain <table family> <table name> <chain name> { policy drop \; }
```

Example:

```text
# nft chain inet filter input { policy drop \; }
# nft chain inet filter forward { policy drop \; }
# nft chain inet filter output { policy drop \; }
```

## 3.5.3.7 Ensure nftables service is enabled (Scored)

Level: L1

Run the following command to enable the nftables service:

```text
# systemctl enable nftables
```

## 3.5.3.8 Ensure nftables rules are permanent (Scored)

Level: L1

Edit the /etc/nftables.conf file and un-comment or add a line with include \<Absolute
path to nftables rules file\> for each nftables file you want included in the nftables
ruleset on boot
example:

```text
# vi /etc/nftables.conf
```

Add the line:

```text
include "/etc/nftables.rules"
```

## 3.5.4.1.1 Ensure default deny firewall policy (Scored)

Level: L1

Run the following commands to implement a default DROP policy:

```text
# iptables -P INPUT DROP
# iptables -P OUTPUT DROP
# iptables -P FORWARD DROP
```

Notes:
Changing firewall settings while connected over network can result in being locked out of
the system.
Remediation will only affect the active system firewall, be sure to configure the default
policy in your firewall management to apply on boot as well.

## 3.5.4.1.2 Ensure loopback traffic is configured (Scored)

Level: L1

Run the following commands to implement the loopback rules:

```text
# iptables -A INPUT -i lo -j ACCEPT
# iptables -A OUTPUT -o lo -j ACCEPT
# iptables -A INPUT -s 127.0.0.0/8 -j DROP
```

Notes:
Changing firewall settings while connected over network can result in being locked out of
the system.
Remediation will only affect the active system firewall, be sure to configure the default
policy in your firewall management to apply on boot as well.

## 3.5.4.1.3 Ensure outbound and established connections are configured (Not Scored)

Level: L1

Configure iptables in accordance with site policy. The following commands will implement
a policy to allow all outbound connections and all established connections:

```text
# iptables -A OUTPUT -p tcp -m state --state NEW,ESTABLISHED -j ACCEPT
# iptables -A OUTPUT -p udp -m state --state NEW,ESTABLISHED -j ACCEPT
# iptables -A OUTPUT -p icmp -m state --state NEW,ESTABLISHED -j ACCEPT
# iptables -A INPUT -p tcp -m state --state ESTABLISHED -j ACCEPT
# iptables -A INPUT -p udp -m state --state ESTABLISHED -j ACCEPT
# iptables -A INPUT -p icmp -m state --state ESTABLISHED -j ACCEPT
```

Notes:
Changing firewall settings while connected over network can result in being locked out of
the system.
Remediation will only affect the active system firewall, be sure to configure the default
policy in your firewall management to apply on boot as well.

## 3.5.4.1.4 Ensure firewall rules exist for all open ports (Scored)

Level: L1

For each port identified in the audit which does not have a firewall rule establish a proper
rule for accepting inbound connections:

```text
# iptables -A INPUT -p <protocol> --dport <port> -m state --state NEW -j ACCEPT
```

Notes:
Changing firewall settings while connected over network can result in being locked out of
the system.
Remediation will only affect the active system firewall, be sure to configure the default
policy in your firewall management to apply on boot as well.
The remediation command opens up the port to traffic from all sources. Consult iptables
documentation and set any restrictions in compliance with site policy.

## 3.5.4.2.1 Ensure IPv6 default deny firewall policy (Scored)

Level: L1

Run the following commands to implement a default DROP policy:

```text
# ip6tables -P INPUT DROP
# ip6tables -P OUTPUT DROP
# ip6tables -P FORWARD DROP
```

Notes:
Changing firewall settings while connected over network can result in being locked out of
the system.
Remediation will only affect the active system firewall, be sure to configure the default
policy in your firewall management to apply on boot as well.

## 3.5.4.2.2 Ensure IPv6 loopback traffic is configured (Scored)

Level: L1

Run the following commands to implement the loopback rules:

```text
# ip6tables -A INPUT -i lo -j ACCEPT
# ip6tables -A OUTPUT -o lo -j ACCEPT
# ip6tables -A INPUT -s ::1 -j DROP
```

Notes:
Changing firewall settings while connected over network can result in being locked out of
the system.
Remediation will only affect the active system firewall, be sure to configure the default
policy in your firewall management to apply on boot as well.

## 3.5.4.2.3 Ensure IPv6 outbound and established connections are configured (Not Scored)

Level: L1

Configure iptables in accordance with site policy. The following commands will implement
a policy to allow all outbound connections and all established connections:

```text
# ip6tables -A OUTPUT -p tcp -m state --state NEW,ESTABLISHED -j ACCEPT
# ip6tables -A OUTPUT -p udp -m state --state NEW,ESTABLISHED -j ACCEPT
# ip6tables -A OUTPUT -p icmp -m state --state NEW,ESTABLISHED -j ACCEPT
# ip6tables -A INPUT -p tcp -m state --state ESTABLISHED -j ACCEPT
# ip6tables -A INPUT -p udp -m state --state ESTABLISHED -j ACCEPT
# ip6tables -A INPUT -p icmp -m state --state ESTABLISHED -j ACCEPT
```

Notes:
Changing firewall settings while connected over network can result in being locked out of
the system.
Remediation will only affect the active system firewall, be sure to configure the default
policy in your firewall management to apply on boot as well.

## 3.5.4.2.4 Ensure IPv6 firewall rules exist for all open ports (Not Scored)

Level: L1

For each port identified in the audit which does not have a firewall rule establish a proper
rule for accepting inbound connections:

```text
# ip6tables -A INPUT -p <protocol> --dport <port> -m state --state NEW -j ACCEPT
```

Notes:
Changing firewall settings while connected over network can result in being locked out of
the system.
Remediation will only affect the active system firewall, be sure to configure the default
policy in your firewall management to apply on boot as well.
The remediation command opens up the port to traffic from all sources. Consult iptables
documentation and set any restrictions in compliance with site policy.

## 4.1.1.1 Ensure auditd is installed (Scored)

Level: L2

Run the following command to Install auditd

```text
# apt install auditd audispd-plugins
```

## 4.1.1.2 Ensure auditd service is enabled (Scored)

Level: L2

Run the following command to enable auditd :

```text
# systemctl --now enable auditd
```

Notes:
Additional methods of enabling a service exist. Consult your distribution documentation for
appropriate methods.

## 4.1.1.3 Ensure auditing for processes that start prior to auditd is enabled (Scored)

Level: L2

Edit /etc/default/grub and add audit=1 to GRUB_CMDLINE_LINUX:

```text
GRUB_CMDLINE_LINUX="audit=1"
```

Run the following command to update the grub2 configuration:

```text
# update-grub
```

Notes:
This recommendation is designed around the grub bootloader, if LILO or another
bootloader is in use in your environment enact equivalent settings.
Replace /boot/grub/grub.cfg with the appropriate grub configuration file for your
environment.

## 4.1.1.4 Ensure audit_backlog_limit is sufficient (Scored)

Level: L2

Edit /etc/default/grub and add audit_backlog_limit=\<BACKLOG SIZE\> to
GRUB_CMDLINE_LINUX:
Example:

```text
GRUB_CMDLINE_LINUX="audit_backlog_limit=8192"
```

Run the following command to update the grub2 configuration:

```text
# update-grub
```

## 4.1.2.1 Ensure audit log storage size is configured (Scored)

Level: L2

Set the following parameter in /etc/audit/auditd.conf in accordance with site policy:

```text
max_log_file = <MB>
```

Notes:
The max_log_file parameter is measured in megabytes.
Other methods of log rotation may be appropriate based on site policy. One example is
time-based rotation strategies which don't have native support in auditd configurations.
Manual audit of custom configurations should be evaluated for effectiveness and
completeness.

## 4.1.2.2 Ensure audit logs are not automatically deleted (Scored)

Level: L2

Set the following parameter in /etc/audit/auditd.conf:

```text
max_log_file_action = keep_logs
```

## 4.1.2.3 Ensure system is disabled when audit logs are full (Scored)

Level: L2

Set the following parameters in /etc/audit/auditd.conf:

```text
space_left_action = email
action_mail_acct = root
admin_space_left_action = halt
```

## 4.1.3 Ensure events that modify date and time information are collected (Scored)

Level: L2

For 32 bit systems Edit or create a file in the /etc/audit/rules.d/ directory ending in

```text
.rules
```

Example: vi /etc/audit/rules.d/time-change.rules
and add the following lines:

```text
-a always,exit -F arch=b32 -S adjtimex -S settimeofday -S stime -k time-change
-a always,exit -F arch=b32 -S clock_settime -k time-change
-w /etc/localtime -p wa -k time-change
```

For 64 bit systems Edit or create a file in the /etc/audit/rules.d/ directory ending in

```text
.rules
```

Example: vi /etc/audit/rules.d/time-change.rules
and add the following lines:

```text
-a always,exit -F arch=b64 -S adjtimex -S settimeofday -k time-change
-a always,exit -F arch=b32 -S adjtimex -S settimeofday -S stime -k time-change
-a always,exit -F arch=b64 -S clock_settime -k time-change
-a always,exit -F arch=b32 -S clock_settime -k time-change
-w /etc/localtime -p wa -k time-change
```

Notes:
Reloading the auditd config to set active settings requires the auditd service to be restarted,
and may require a system reboot.

## 4.1.4 Ensure events that modify user/group information are collected (Scored)

Level: L2

Edit or create a file in the /etc/audit/rules.d/ directory ending in .rules
Example: vi /etc/audit/rules.d/identity.rules
and add the following lines:

```text
-w /etc/group -p wa -k identity
-w /etc/passwd -p wa -k identity
-w /etc/gshadow -p wa -k identity
-w /etc/shadow -p wa -k identity
-w /etc/security/opasswd -p wa -k identity
```

Notes:
Reloading the auditd config to set active settings requires the auditd service to be restarted,
and may require a system reboot.

## 4.1.5 Ensure events that modify the system's network environment are collected (Scored)

Level: L2

For 32 bit systems Edit or create a file in the /etc/audit/rules.d/ directory ending in

```text
.rules
```

Example: vi /etc/audit/rules.d/system-locale.rules
and add the following lines:

```text
-a always,exit -F arch=b32 -S sethostname -S setdomainname -k system-locale -w /etc/issue -p wa -k system-locale
-w /etc/issue.net -p wa -k system-locale
-w /etc/hosts -p wa -k system-locale
-w /etc/network -p wa -k system-locale
```

For 64 bit systems Edit or create a file in the /etc/audit/rules.d/ directory ending in

```text
.rules
```

Example: vi /etc/audit/rules.d/system-locale.rules
and add the following lines:

```text
-a always,exit -F arch=b64 -S sethostname -S setdomainname -k system-locale -a always,exit -F arch=b32 -S sethostname -S setdomainname -k system-locale -w /etc/issue -p wa -k system-locale
-w /etc/issue.net -p wa -k system-locale
-w /etc/hosts -p wa -k system-locale
-w /etc/network -p wa -k system-locale
```

Notes:
Reloading the auditd config to set active settings requires the auditd service to be restarted,
and may require a system reboot.

## 4.1.6 Ensure events that modify the system's Mandatory Access Controls are collected (Scored)

Level: L2

Edit or create a file in the /etc/audit/rules.d/ directory ending in .rules
Example: vi /etc/audit/rules.d/MAC-policy.rules
and add the following lines:

```text
-w /etc/apparmor/ -p wa -k MAC-policy
-w /etc/apparmor.d/ -p wa -k MAC-policy
```

Notes:
Reloading the auditd config to set active settings requires the auditd service to be restarted,
and may require a system reboot.

## 4.1.7 Ensure login and logout events are collected (Scored)

Level: L2

Edit or create a file in the /etc/audit/rules.d/ directory ending in .rules
Example: vi /etc/audit/rules.d/logins.rules
and add the following lines:

```text
-w /var/log/faillog -p wa -k logins
-w /var/log/lastlog -p wa -k logins
-w /var/log/tallylog -p wa -k logins
```

Notes:
Reloading the auditd config to set active settings requires the auditd service to be restarted,
and may require a system reboot.

## 4.1.8 Ensure session initiation information is collected (Scored)

Level: L2

Edit or create a file in the /etc/audit/rules.d/ directory ending in .rules
Example: vi /etc/audit/rules.d/session.rules
and add the following lines:

```text
-w /var/run/utmp -p wa -k session
-w /var/log/wtmp -p wa -k logins
-w /var/log/btmp -p wa -k logins
```

Notes:
The last command can be used to read /var/log/wtmp (last with no parameters) and
/var/run/utmp (last -f /var/run/utmp)
Reloading the auditd config to set active settings requires the auditd service to be restarted,
and may require a system reboot.

## 4.1.9 Ensure discretionary access control permission modification events are collected (Scored)

Level: L2

For 32 bit systems Edit or create a file in the /etc/audit/rules.d/ directory ending in

```text
.rules
```

Example: vi /etc/audit/rules.d/perm_mod.rules
and add the following lines:

```text
-a always,exit -F arch=b32 -S chmod -S fchmod -S fchmodat -F auid>=1000 -F auid!=4294967295 -k perm_mod
-a always,exit -F arch=b32 -S chown -S fchown -S fchownat -S lchown -F
auid>=1000 -F auid!=4294967295 -k perm_mod
-a always,exit -F arch=b32 -S setxattr -S lsetxattr -S fsetxattr -S removexattr -S lremovexattr -S fremovexattr -F auid>=1000 -F auid!=4294967295 -k perm_mod
```

For 64 bit systems Edit or create a file in the /etc/audit/rules.d/ directory ending in

```text
.rules
```

Example: vi /etc/audit/rules.d/perm_mod.rules
and add the following lines:

```text
-a always,exit -F arch=b64 -S chmod -S fchmod -S fchmodat -F auid>=1000 -F auid!=4294967295 -k perm_mod
-a always,exit -F arch=b32 -S chmod -S fchmod -S fchmodat -F auid>=1000 -F auid!=4294967295 -k perm_mod
-a always,exit -F arch=b64 -S chown -S fchown -S fchownat -S lchown -F
auid>=1000 -F auid!=4294967295 -k perm_mod
-a always,exit -F arch=b32 -S chown -S fchown -S fchownat -S lchown -F
auid>=1000 -F auid!=4294967295 -k perm_mod
-a always,exit -F arch=b64 -S setxattr -S lsetxattr -S fsetxattr -S removexattr -S lremovexattr -S fremovexattr -F auid>=1000 -F auid!=4294967295 -k perm_mod
-a always,exit -F arch=b32 -S setxattr -S lsetxattr -S fsetxattr -S removexattr -S lremovexattr -S fremovexattr -F auid>=1000 -F auid!=4294967295 -k perm_mod
```

Notes:
Reloading the auditd config to set active settings requires the auditd service to be restarted,
and may require a system reboot.

## 4.1.10 Ensure unsuccessful unauthorized file access attempts are collected (Scored)

Level: L2

For 32 bit systems Edit or create a file in the /etc/audit/rules.d/ directory ending in

```text
.rules
```

Example: vi /etc/audit/rules.d/audit.rules
and add the following lines:

```text
-a always,exit -F arch=b32 -S creat -S open -S openat -S truncate -S ftruncate -F exit=-EACCES -F auid>=1000 -F auid!=4294967295 -k access
-a always,exit -F arch=b32 -S creat -S open -S openat -S truncate -S ftruncate -F exit=-EPERM -F auid>=1000 -F auid!=4294967295 -k access
```

For 64 bit systems Edit or create a file in the /etc/audit/rules.d/ directory ending in

```text
.rules
```

Example: vi /etc/audit/rules.d/access.rules
and add the following lines:

```text
-a always,exit -F arch=b64 -S creat -S open -S openat -S truncate -S ftruncate -F exit=-EACCES -F auid>=1000 -F auid!=4294967295 -k access
-a always,exit -F arch=b32 -S creat -S open -S openat -S truncate -S ftruncate -F exit=-EACCES -F auid>=1000 -F auid!=4294967295 -k access
-a always,exit -F arch=b64 -S creat -S open -S openat -S truncate -S ftruncate -F exit=-EPERM -F auid>=1000 -F auid!=4294967295 -k access
-a always,exit -F arch=b32 -S creat -S open -S openat -S truncate -S ftruncate -F exit=-EPERM -F auid>=1000 -F auid!=4294967295 -k access
```

Notes:
Reloading the auditd config to set active settings requires the auditd service to be restarted,
and may require a system reboot.

## 4.1.11 Ensure use of privileged commands is collected (Scored)

Level: L2

To remediate this issue, the system administrator will have to execute a find command to
locate all the privileged programs and then add an audit line for each one of them. The
audit parameters associated with this are as follows:
-F path=" $1 " - will populate each file name found through the find command and
processed by awk. -F perm=x - will write an audit record if the file is executed. -F
auid\>=1000 - will write a record if the user executing the command is not a privileged user.
-F auid!= 4294967295 - will ignore Daemon events
All audit records should be tagged with the identifier "privileged".
Run the following command replacing with a list of partitions where programs can be
executed from on your system:

```text
# find <partition> -xdev \( -perm -4000 -o -perm -2000 \) -type f | awk '{print \
"-a always,exit -F path=" $1 " -F perm=x -F auid>=1000 -F auid!=4294967295 \
-k privileged" }'
```

Edit or create a file in the /etc/audit/rules.d/ directory ending in .rules
Example: vi /etc/audit/rules.d/privileged.rules
And add all resulting lines to the file.
Notes:
Reloading the auditd config to set active settings requires the auditd service to be restarted,
and may require a system reboot.

## 4.1.12 Ensure successful file system mounts are collected (Scored)

Level: L2

For 32 bit systems Edit or create a file in the /etc/audit/rules.d/ directory ending in

```text
.rules
```

Example: vi /etc/audit/rules.d/audit.rules
and add the following lines:

```text
-a always,exit -F arch=b32 -S mount -F auid>=1000 -F auid!=4294967295 -k mounts
```

For 64 bit systems Edit or create a file in the /etc/audit/rules.d/ directory ending in

```text
.rules
```

Example: vi /etc/audit/rules.d/mounts.rules
and add the following lines:

```text
-a always,exit -F arch=b64 -S mount -F auid>=1000 -F auid!=4294967295 -k mounts
-a always,exit -F arch=b32 -S mount -F auid>=1000 -F auid!=4294967295 -k mounts
```

Notes:
This tracks successful and unsuccessful mount commands. File system mounts do not have
to come from external media and this action still does not verify write (e.g. CD ROMS).
Reloading the auditd config to set active settings requires the auditd service to be restarted,
and may require a system reboot.

## 4.1.13 Ensure file deletion events by users are collected (Scored)

Level: L2

For 32 bit systems Edit or create a file in the /etc/audit/rules.d/ directory ending in

```text
.rules
```

Example: vi /etc/audit/rules.d/audit.rules
and add the following lines:

```text
-a always,exit -F arch=b32 -S unlink -S unlinkat -S rename -S renameat -F
auid>=1000 -F auid!=4294967295 -k delete
```

For 64 bit systems Edit or create a file in the /etc/audit/rules.d/ directory ending in

```text
.rules
```

Example: vi /etc/audit/rules.d/delete.rules
and add the following lines:

```text
-a always,exit -F arch=b64 -S unlink -S unlinkat -S rename -S renameat -F
auid>=1000 -F auid!=4294967295 -k delete
-a always,exit -F arch=b32 -S unlink -S unlinkat -S rename -S renameat -F
auid>=1000 -F auid!=4294967295 -k delete
```

Notes:
At a minimum, configure the audit system to collect file deletion events for all users and
root.
Reloading the auditd config to set active settings requires the auditd service to be restarted,
and may require a system reboot.

## 4.1.14 Ensure changes to system administration scope (sudoers) is collected (Scored)

Level: L2

Edit or create a file in the /etc/audit/rules.d/ directory ending in .rules
Example: vi /etc/audit/rules.d/scope.rules
and add the following lines:

```text
-w /etc/sudoers -p wa -k scope
-w /etc/sudoers.d/ -p wa -k scope
```

Notes:
Reloading the auditd config to set active settings requires the auditd service to be restarted,
and may require a system reboot.

## 4.1.15 Ensure system administrator actions (sudolog) are collected (Scored)

Level: L2

Edit or create a file in the /etc/audit/rules.d/ directory ending in .rules and add the
following line:

```text
-w <Path to sudo logfile> -p wa -k actions
```

Example: vi /etc/audit/rules.d/actions.rules
and add the following line:

```text
-w /var/log/sudo.log -p wa -k actions
```

Notes:
The system must be configured with su disabled (See Item 5.6 Ensure access to the su
command is restricted) to force all command execution through sudo. This will not be
effective on the console, as administrators can log in as root.
Reloading the auditd config to set active settings requires the auditd service to be restarted,
and may require a system reboot.

## 4.1.16 Ensure kernel module loading and unloading is collected (Scored)

Level: L2

For 32 bit systems Edit or create a file in the /etc/audit/rules.d/ directory ending in

```text
.rules
```

Example: vi /etc/audit/rules.d/modules.rules
and add the following lines:

```text
-w /sbin/insmod -p x -k modules
-w /sbin/rmmod -p x -k modules
-w /sbin/modprobe -p x -k modules
-a always,exit -F arch=b32 -S init_module -S delete_module -k modules
```

For 64 bit systems Edit or create a file in the /etc/audit/rules.d/ directory ending in

```text
.rules
```

Example: vi /etc/audit/rules.d/modules.rules
and add the following lines:

```text
-w /sbin/insmod -p x -k modules
-w /sbin/rmmod -p x -k modules
-w /sbin/modprobe -p x -k modules
-a always,exit -F arch=b64 -S init_module -S delete_module -k modules
```

Notes:
Reloading the auditd config to set active settings requires the auditd service to be restarted,
and may require a system reboot.

## 4.1.17 Ensure the audit configuration is immutable (Scored)

Level: L2

Edit or create the file /etc/audit/rules.d/99-finalize.rules and add the line

```text
-e 2
```

at the end of the file
Notes:
This setting will ensure reloading the auditd config to set active settings requires a system
reboot.

## 4.2.1.1 Ensure rsyslog is installed (Scored)

Level: L1

Install rsyslog:

```text
# apt install rsyslog
```

## 4.2.1.2 Ensure rsyslog Service is enabled (Scored)

Level: L1

Run the following commands to enable rsyslog:

```text
# systemctl --now enable rsyslog
```

Notes:
Additional methods of enabling a service exist. Consult your distribution documentation for
appropriate methods.

## 4.2.1.3 Ensure logging is configured (Not Scored)

Level: L1

Edit the following lines in the /etc/rsyslog.conf and /etc/rsyslog.d/*.conf files as
appropriate for your environment:

```text
*.emerg                                  :omusrmsg:*
auth,authpriv.*                          /var/log/auth.log
mail.*                                  -/var/log/mail
mail.info                               -/var/log/mail.info
mail.warning                            -/var/log/mail.warn
mail.err                                 /var/log/mail.err
news.crit                               -/var/log/news/news.crit
news.err                                -/var/log/news/news.err
news.notice                             -/var/log/news/news.notice *.=warning;*.=err                       -/var/log/warn
*.crit                                   /var/log/warn *.*;mail.none;news.none                 -/var/log/messages
local0,local1.*                         -/var/log/localmessages local2,local3.*                         -/var/log/localmessages local4,local5.*                         -/var/log/localmessages local6,local7.*                         -/var/log/localmessages
```

Run the following command to reload the rsyslog configuration:

```text
# systemctl reload rsyslog
```

## 4.2.1.4 Ensure rsyslog default file permissions configured (Scored)

Level: L1

Edit the /etc/rsyslog.conf and /etc/rsyslog.d/*.conf files and set $FileCreateMode to
0640 or more restrictive:

```text
$FileCreateMode 0640
```

## 4.2.1.5 Ensure rsyslog is configured to send logs to a remote log host (Scored)

Level: L1

Edit the /etc/rsyslog.conf and /etc/rsyslog.d/*.conf files and add one of the following
lines:
Newer syntax:

```text
<files to sent to the remote log server> action(type="omfwd" target="<FQDN or ip of loghost>" port="<port number>" protocol="tcp" action.resumeRetryCount="<number of re-tries>"
                                                queue.type="linkList" queue.size=<number of messages to queue>")
```

Example:

```text
*.* action(type="omfwd" target="192.168.2.100" port"514" protocol="tcp"
           action.resumeRetryCount="100"
           queue.type="linkList" queue.size="1000")
```

Older syntax:

```text
*.* @@<FQDN or ip of loghost>
```

Example:

```text
*.* @@192.168.2.100
```

Run the following command to reload the rsyslog configuration:

```text
# systemctl reload rsyslog
```

## 4.2.1.6 Ensure remote rsyslog messages are only accepted on designated log hosts. (Not Scored)

Level: L1

For hosts that are designated as log hosts, edit the /etc/rsyslog.conf file and un-
comment or add the following lines:

```text
$ModLoad imtcp
$InputTCPServerRun 514
```

For hosts that are not designated as log hosts, edit the /etc/rsyslog.conf file and
comment or remove the following lines:

```text
# $ModLoad imtcp
# $InputTCPServerRun 514
```

Run the following command to reload the rsyslogd configuration:

```text
# systemctl restart rsyslog
```

## 4.2.2.1 Ensure journald is configured to send logs to rsyslog (Scored)

Level: L1

Edit the /etc/systemd/journald.conf file and add the following line:

```text
ForwardToSyslog=yes
```

## 4.2.2.2 Ensure journald is configured to compress large log files (Scored)

Level: L1

Edit the /etc/systemd/journald.conf file and add the following line:

```text
Compress=yes
```

## 4.2.2.3 Ensure journald is configured to write logfiles to persistent disk (Scored)

Level: L1

Edit the /etc/systemd/journald.conf file and add the following line:

```text
Storage=persistent
```

## 4.2.3 Ensure permissions on all logfiles are configured (Scored)

Level: L1

Run the following commands to set permissions on all existing log files:

```text
find /var/log -type f -exec chmod g-wx,o-rwx "{}" + -o -type d -exec chmod g-w,o-rwx "{}" +
```

Notes:
You may also need to change the configuration for your logging software or services for any
logs that had incorrect permissions.

## 4.3 Ensure logrotate is configured (Not Scored)

Level: L1

Edit /etc/logrotate.conf and /etc/logrotate.d/rsyslog to ensure logs are rotated
according to site policy.
Notes:
If no maxage setting is set for logrotate a situation can occur where logrotate is interrupted
and fails to delete rotated logfiles. It is recommended to set this to a value greater than the
longest any log file should exist on your system to ensure that any such logfile is removed
but standard rotation settings are not overridden.

## 4.4 Ensure logrotate assigns appropriate permissions (Scored)

Level: L1

Edit /etc/logrotate.conf and update the create line to read 0640 or more restrictive,
following local site policy
Example

```text
create 0640 root utmp
```

## 5.1.1 Ensure cron daemon is enabled (Scored)

Level: L1

Based on your system configuration, run the appropriate one of the following commands to
enable cron:

```text
# systemctl --now enable cron
```

Notes:
Additional methods of enabling a service exist. Consult your distribution documentation for
appropriate methods.

## 5.1.2 Ensure permissions on /etc/crontab are configured (Scored)

Level: L1

Run the following commands to set ownership and permissions on /etc/crontab :

```text
# chown root:root /etc/crontab
# chmod og-rwx /etc/crontab
```

## 5.1.3 Ensure permissions on /etc/cron.hourly are configured (Scored)

Level: L1

Run the following commands to set ownership and permissions on /etc/cron.hourly :

```text
# chown root:root /etc/cron.hourly
# chmod og-rwx /etc/cron.hourly
```

## 5.1.4 Ensure permissions on /etc/cron.daily are configured (Scored)

Level: L1

Run the following commands to set ownership and permissions on /etc/cron.daily :

```text
# chown root:root /etc/cron.daily
# chmod og-rwx /etc/cron.daily
```

## 5.1.5 Ensure permissions on /etc/cron.weekly are configured (Scored)

Level: L1

Run the following commands to set ownership and permissions on /etc/cron.weekly :

```text
# chown root:root /etc/cron.weekly
# chmod og-rwx /etc/cron.weekly
```

## 5.1.6 Ensure permissions on /etc/cron.monthly are configured (Scored)

Level: L1

Run the following commands to set ownership and permissions on /etc/cron.monthly :

```text
# chown root:root /etc/cron.monthly
# chmod og-rwx /etc/cron.monthly
```

## 5.1.7 Ensure permissions on /etc/cron.d are configured (Scored)

Level: L1

Run the following commands to set ownership and permissions on /etc/cron.d :

```text
# chown root:root /etc/cron.d
# chmod og-rwx /etc/cron.d
```

## 5.1.8 Ensure at/cron is restricted to authorized users (Scored)

Level: L1

Run the following commands to remove /etc/cron.deny, create /etc/cron.allow, and set
permissions and ownership for /etc/cron.allow:

```text
# rm /etc/cron.deny
# touch /etc/cron.allow
# chown root:root /etc/cron.allow
# chmod g-wx,o-rwx /etc/cron.allow
```

If at is installed on the system:
Run the following commands to remove /etc/at.deny; create /etc/at.allow, and set
ownership and permissions on/etc/at.allow`:

```text
# rm /etc/at.deny
# touch /etc/at.allow
# chown root:root /etc/at.allow
# chmod g-wx,o-rwx /etc/at.allow
```

## 5.2.1 Ensure permissions on /etc/ssh/sshd_config are configured (Scored)

Level: L1

Run the following commands to set ownership and permissions on /etc/ssh/sshd_config:

```text
# chown root:root /etc/ssh/sshd_config
# chmod og-rwx /etc/ssh/sshd_config
```

## 5.2.2 Ensure permissions on SSH private host key files are configured (Scored)

Level: L1

Run the following commands to set ownership and permissions on the private SSH host key
files

```text
# find /etc/ssh -xdev -type f -name 'ssh_host_*_key' -exec chown root:root {} \;
# find /etc/ssh -xdev -type f -name 'ssh_host_*_key' -exec chmod 0600 {} \;
```

## 5.2.3 Ensure permissions on SSH public host key files are configured (Scored)

Level: L1

Run the following commands to set permissions and ownership on the SSH host public key
files

```text
# find /etc/ssh -xdev -type f -name 'ssh_host_*_key.pub' -exec chmod go-wx {} \;
# find /etc/ssh -xdev -type f -name 'ssh_host_*_key.pub' -exec chown root:root {} \;
```

## 5.2.4 Ensure SSH Protocol is not set to 1 (Scored)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
Protocol 2
```

Notes:
This command not longer exists in newer versions of SSH. This check is still being included
for systems that may be running an older version of SSH. As of openSSH version 7.4 this
parameter will not cause an issue when included.

## 5.2.5 Ensure SSH LogLevel is appropriate (Scored)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
LogLevel VERBOSE
```

OR

```text
LogLevel INFO
```

## 5.2.6 Ensure SSH X11 forwarding is disabled (Scored)

Level: L1 Workstation , L2 Server

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
X11Forwarding no
```

## 5.2.7 Ensure SSH MaxAuthTries is set to 4 or less (Scored)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
MaxAuthTries 4
```

## 5.2.8 Ensure SSH IgnoreRhosts is enabled (Scored)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
IgnoreRhosts yes
```

## 5.2.9 Ensure SSH HostbasedAuthentication is disabled (Scored)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
HostbasedAuthentication no
```

## 5.2.10 Ensure SSH root login is disabled (Scored)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
PermitRootLogin no
```

## 5.2.11 Ensure SSH PermitEmptyPasswords is disabled (Scored)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
PermitEmptyPasswords no
```

## 5.2.12 Ensure SSH PermitUserEnvironment is disabled (Scored)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
PermitUserEnvironment no
```

## 5.2.13 Ensure only strong Ciphers are used (Scored)

Level: L1

Edit the /etc/ssh/sshd_config file add/modify the Ciphers line to contain a comma
separated list of the site approved ciphers
Example:

```text
Ciphers chacha20-poly1305@openssh.com,aes256-gcm@openssh.com,aes128-gcm@openssh.com,aes256-ctr,aes192-ctr,aes128-ctr
```

## 5.2.14 Ensure only strong MAC algorithms are used (Scored)

Level: L1

Edit the /etc/ssh/sshd_config file and add/modify the MACs line to contain a comma
separated list of the site approved MACs
Example:

```text
MACs hmac-sha2-512-etm@openssh.com,hmac-sha2-256-etm@openssh.com,hmac-sha2-512,hmac-sha2-256
```

## 5.2.15 Ensure only strong Key Exchange algorithms are used (Scored)

Level: L1

Edit the /etc/ssh/sshd_config file add/modify the KexAlgorithms line to contain a comma
separated list of the site approved key exchange algorithms
Example:

```text
KexAlgorithms curve25519-sha256,curve25519-sha256@libssh.org,diffie-hellman-group14-sha256,diffie-hellman-group16-sha512,diffie-hellman-group18-sha512,ecdh-sha2-nistp521,ecdh-sha2-nistp384,ecdh-sha2-nistp256,diffie-hellman-group-exchange-sha256
```

## 5.2.16 Ensure SSH Idle Timeout Interval is configured (Scored)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameters according to site policy:

```text
ClientAliveInterval 300
ClientAliveCountMax 0
```

## 5.2.17 Ensure SSH LoginGraceTime is set to one minute or less (Scored)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
LoginGraceTime 60
```

## 5.2.18 Ensure SSH access is limited (Scored)

Level: L1

Edit the /etc/ssh/sshd_config file to set one or more of the parameter as follows:

```text
AllowUsers <userlist>
AllowGroups <grouplist>
DenyUsers <userlist>
DenyGroups <grouplist>
```

## 5.2.19 Ensure SSH warning banner is configured (Scored)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
Banner /etc/issue.net
```

## 5.2.20 Ensure SSH PAM is enabled (Scored)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
UsePAM yes
```

## 5.2.21 Ensure SSH AllowTcpForwarding is disabled (Scored)

Level: L2

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
AllowTcpForwarding no
```

## 5.2.22 Ensure SSH MaxStartups is configured (Scored)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
maxstartups 10:30:60
```

Notes:
Local site policy may be more restrictive

## 5.2.23 Ensure SSH MaxSessions is limited (Scored)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
MaxSessions 10
```

## 5.3.1 Ensure password creation requirements are configured (Scored)

Level: L1

Run the following command to install the pam_pwquality module:

```text
apt install libpam-pwquality
```

Edit the file /etc/security/pwquality.conf and add or modify the following line for
password length to conform to site policy

```text
minlen = 14
```

Edit the file /etc/security/pwquality.conf and add or modify the following line for
password complexity to conform to site policy

```text
minclass = 4
```

OR

```text
dcredit = -1
ucredit = -1
ocredit = -1
lcredit = -1
```

Edit the /etc/pam.d/common-password file to include the appropriate options for
pam_pwquality.so and to conform to site policy:

```text
password requisite pam_pwquality.so retry=3
```

Notes:
Additional module options may be set, recommendation requirements only cover including
try_first_pass and minlen set to 14 or more.
Settings in /etc/security/pwquality.conf must use spaces around the = symbol.

## 5.3.2 Ensure lockout for failed password attempts is configured (Scored)

Level: L1

Edit the /etc/pam.d/common-auth file and add the auth line below:

```text
auth required pam_tally2.so onerr=fail audit silent deny=5 unlock_time=900
```

Edit the /etc/pam.d/common-account file and add the account lines bellow:

```text
account     requisite    pam_deny.so
account     required     pam_tally2.so
```

Note: If a user has been locked out because they have reached the maximum consecutive
failure count defined by deny= in the pam_tally2.so module, the user can be unlocked by
issuing the command /sbin/pam_tally2 -u \<username\> --reset. This command sets the
failed count to 0, effectively unlocking the user.
Notes:
BUG In pam_tally2.so
To work around this issue you have to add pam_tally2 to the account section account
required pam_tally2.so for the counter to reset to 0 when using sudo
Use of the "audit" keyword may log credentials in the case of user error during
authentication. This risk should be evaluated in the context of the site policies of your
organization.

## 5.3.3 Ensure password reuse is limited (Scored)

Level: L1

Edit the /etc/pam.d/common-password file to include the remember option and conform to
site policy as shown:

```text
password required pam_pwhistory.so remember=5
```

Notes:
Additional module options may be set, recommendation only covers those listed here.

## 5.3.4 Ensure password hashing algorithm is SHA-512 (Scored)

Level: L1

Edit the /etc/pam.d/common-password file to include the sha512 option for pam_unix.so as
shown:

```text
password [success=1 default=ignore] pam_unix.so sha512
```

Notes:
Consult your documentation for the appropriate PAM file and module.
Additional module options may be set, recommendation only covers those listed here.
If it is determined that the password algorithm being used is not SHA-512, once it is
changed, it is recommended that all user ID's be immediately expired and forced to change
their passwords on next login. To accomplish that, the following commands can be used.
Any system accounts that need to be expired should be carefully done separately by the
system administrator to prevent any potential problems.

```text
# awk -F: '( $3 >= $(awk '/^\s*UID_MIN/{print $2}' /etc/login.defs) && $1 != "nfsnobody" ) { print $1 }' /etc/passwd | xargs -n 1 chage -d 0
```

## 5.4.1.1 Ensure password expiration is 365 days or less (Scored)

Level: L1

Set the PASS_MAX_DAYS parameter to conform to site policy in /etc/login.defs :

```text
PASS_MAX_DAYS 365
```

Modify user parameters for all users with a password set to match:

```text
# chage --maxdays 365 <user>
```

Notes:
You can also check this setting in /etc/shadow directly. The 5th field should be 365 or less
for all users with a password.
Note: A value of -1 will disable password expiration. Additionally the password expiration
must be greater than the minimum days between password changes or users will be unable
to change their password.

## 5.4.1.2 Ensure minimum days between password changes is configured (Scored)

Level: L1

Set the PASS_MIN_DAYS parameter to 1 in /etc/login.defs :

```text
PASS_MIN_DAYS 1
```

Modify user parameters for all users with a password set to match:

```text
# chage --mindays 1 <user>
```

Notes:
You can also check this setting in /etc/shadow directly. The 4th field should be 1 or more
for all users with a password.

## 5.4.1.3 Ensure password expiration warning days is 7 or more (Scored)

Level: L1

Set the PASS_WARN_AGE parameter to 7 in /etc/login.defs :

```text
PASS_WARN_AGE 7
```

Modify user parameters for all users with a password set to match:

```text
# chage --warndays 7 <user>
```

Notes:
You can also check this setting in /etc/shadow directly. The 6th field should be 7 or more
for all users with a password.

## 5.4.1.4 Ensure inactive password lock is 30 days or less (Scored)

Level: L1

Run the following command to set the default password inactivity period to 30 days:

```text
# useradd -D -f 30
```

Modify user parameters for all users with a password set to match:

```text
# chage --inactive 30 <user>
```

Notes:
You can also check this setting in /etc/shadow directly. The 7th field should be 30 or less
for all users with a password.
Note: A value of -1 would disable this setting.

## 5.4.1.5 Ensure all users last password change date is in the past (Scored)

Level: L1

Investigate any users with a password change date in the future and correct them. Locking
the account, expiring the password, or resetting the password manually may be
appropriate.

## 5.4.2 Ensure system accounts are secured (Scored)

Level: L1

Run the commands appropriate for your distribution:
Set the shell for any accounts returned by the audit to nologin:

```text
# usermod -s $(which nologin) <user>
```

Lock any non root accounts returned by the audit:

```text
# usermod -L <user>
```

The following command will set all system accounts to a non login shell:

```text
awk -F: '($1!="root" && $1!="sync" && $1!="shutdown" && $1!="halt" && $1!~/^\+/ && $3<'"$(awk '/^\s*UID_MIN/{print $2}' /etc/login.defs)"' && $7!="'"$(which nologin)"'" && $7!="/bin/false") {print $1}' /etc/passwd | while read -r user; do usermod -s "$(which nologin)" "$user"; done
```

The following command will automatically lock not root system accounts:

```text
awk -F: '($1!="root" && $1!~/^\+/ && $3<'"$(awk '/^\s*UID_MIN/{print $2}' /etc/login.defs)"') {print $1}' /etc/passwd | xargs -I '{}' passwd -S '{}' | awk '($2!="L" && $2!="LK") {print $1}' | while read -r user; do usermod -L "$user"; done
```

Notes:
The root, sync, shutdown, and halt users are exempted from requiring a non-login shell.

## 5.4.3 Ensure default group for the root account is GID 0 (Scored)

Level: L1

Run the following command to set the root user default group to GID 0 :

```text
# usermod -g 0 root
```

## 5.4.4 Ensure default user umask is 027 or more restrictive (Scored)

Level: L1

Edit the /etc/bash.bashrc, /etc/profile and /etc/profile.d/*.sh files (and the
appropriate files for any other shell supported on your system) and add or edit any umask
parameters as follows:

```text
umask 027
```

Notes:
The audit and remediation in this recommendation apply to bash and shell. If other shells
are supported on the system, it is recommended that their configuration files also are
checked.
Other methods of setting a default user umask exist however the shell configuration files
are the last run and will override other settings if they exist therefor our recommendation
is to configure in the shell configuration files. If other methods are in use in your
environment they should be audited and the shell configs should be verified to not
override.

## 5.4.5 Ensure default user shell timeout is 900 seconds or less (Scored)

Level: L1

Edit the /etc/bash.bashrc, /etc/profile and /etc/profile.d/*.sh files (and the
appropriate files for any other shell supported on your system) and add or edit any TMOUT
parameters in accordance with site policy:

```text
readonly TMOUT=900 ; export TMOUT
```

Note: setting the value to readonly prevents unwanted modification during runtime.
Notes:
The audit and remediation in this recommendation apply to bash and shell. If other shells
are supported on the system, it is recommended that their configuration files also are
checked. Other methods of setting a timeout exist for other shells not covered here.
Ensure that the timeout conforms to your local policy.

## 5.5 Ensure root login is restricted to system console (Not Scored)

Level: L1

Remove entries for any consoles that are not in a physically secure location.

## 5.6 Ensure access to the su command is restricted (Scored)

Level: L1

Create an empty group that will be specified for use of the su command. The group should
be named according to site policy.
Example

```text
# groupadd sugroup
```

Add the following line to the /etc/pam.d/su file, specifying the empty group:

```text
auth required pam_wheel.so use_uid group=sugroup
```

## 6.1.1 Audit system file permissions (Not Scored)

Level: L2

Correct any discrepancies found and rerun the audit until output is clean or risk is
mitigated or accepted.
Notes:
Since packages and important files may change with new updates and releases, it is
recommended to verify everything, not just a finite list of files. This can be a time
consuming task and results may depend on site policy therefore it is not a scorable
benchmark item, but is provided for those interested in additional security measures.
Some of the recommendations of this benchmark alter the state of files audited by this
recommendation. The audit command will alert for all changes to a file permissions even if
the new state is more secure than the default.

## 6.1.2 Ensure permissions on /etc/passwd are configured (Scored)

Level: L1

Run the following command to set permissions on /etc/passwd:

```text
# chown root:root /etc/passwd
# chmod 644 /etc/passwd
```

## 6.1.3 Ensure permissions on /etc/gshadow- are configured (Scored)

Level: L1

Run the one of the following chown commands as appropriate and the chmod to set
permissions on /etc/gshadow- :

```text
# chown root:root /etc/gshadow-
# chown root:shadow /etc/gshadow-
# chmod o-rwx,g-wx /etc/gshadow-
```

## 6.1.4 Ensure permissions on /etc/shadow are configured (Scored)

Level: L1

Run the one following commands to set permissions on /etc/shadow:

```text
# chmod o-rwx,g-wx /etc/shadow
# chown root:shadow /etc/shadow
```

## 6.1.5 Ensure permissions on /etc/group are configured (Scored)

Level: L1

Run the following command to set permissions on /etc/group :

```text
# chown root:root /etc/group
# chmod 644 /etc/group
```

## 6.1.6 Ensure permissions on /etc/passwd- are configured (Scored)

Level: L1

Run the following command to set permissions on /etc/passwd- :

```text
# chown root:root /etc/passwd-
# chmod u-x,go-rwx /etc/passwd-
```

## 6.1.7 Ensure permissions on /etc/shadow- are configured (Scored)

Level: L1

Run the following commands to set permissions on /etc/shadow-:

```text
# chown root:shadow /etc/shadow-
# chmod u-x,go-rwx /etc/shadow-
```

## 6.1.8 Ensure permissions on /etc/group- are configured (Scored)

Level: L1

Run the following command to set permissions on /etc/group- :

```text
# chown root:root /etc/group-
# chmod u-x,go-rwx /etc/group-
```

## 6.1.9 Ensure permissions on /etc/gshadow are configured (Scored)

Level: L1

Run the following commands to set permissions on /etc/gshadow:

```text
# chown root:shadow /etc/gshadow
# chmod o-rwx,g-wx /etc/gshadow
```

## 6.1.10 Ensure no world writable files exist (Scored)

Level: L1

Removing write access for the "other" category ( chmod o-w \<filename\> ) is advisable, but
always consult relevant vendor documentation to avoid breaking any application
dependencies on a given file.

## 6.1.11 Ensure no unowned files or directories exist (Scored)

Level: L1

Locate files that are owned by users or groups not listed in the system configuration files,
and reset the ownership of these files to some active user on the system as appropriate.

## 6.1.12 Ensure no ungrouped files or directories exist (Scored)

Level: L1

Locate files that are owned by users or groups not listed in the system configuration files,
and reset the ownership of these files to some active user on the system as appropriate.

## 6.1.13 Audit SUID executables (Not Scored)

Level: L1

Ensure that no rogue SUID programs have been introduced into the system. Review the
files returned by the action in the Audit section and confirm the integrity of these binaries.

## 6.1.14 Audit SGID executables (Not Scored)

Level: L1

Ensure that no rogue SGID programs have been introduced into the system. Review the
files returned by the action in the Audit section and confirm the integrity of these binaries.

## 6.2.1 Ensure password fields are not empty (Scored)

Level: L1

If any accounts in the /etc/shadow file do not have a password, run the following command
to lock the account until it can be determined why it does not have a password:

```text
# passwd -l <username>
```

Also, check to see if the account is logged in and investigate what it is being used for to
determine if it needs to be forced off.

## 6.2.2 Ensure no legacy "+" entries exist in /etc/passwd (Scored)

Level: L1

Remove any legacy '+' entries from /etc/passwd if they exist.

## 6.2.3 Ensure all users' home directories exist (Scored)

Level: L1

If any users' home directories do not exist, create them and make sure the respective user
owns the directory. Users without an assigned home directory should be removed or
assigned a home directory as appropriate.
Notes:
The audit script checks all users with interactive shells except halt, sync, shutdown, and
nfsnobody.

## 6.2.4 Ensure no legacy "+" entries exist in /etc/shadow (Scored)

Level: L1

Remove any legacy '+' entries from /etc/shadow if they exist.

## 6.2.5 Ensure no legacy "+" entries exist in /etc/group (Scored)

Level: L1

Remove any legacy '+' entries from /etc/group if they exist.

## 6.2.6 Ensure root is the only UID 0 account (Scored)

Level: L1

Remove any users other than root with UID 0 or assign them a new UID if appropriate.

## 6.2.7 Ensure root PATH Integrity (Scored)

Level: L1

Correct or justify any items discovered in the Audit step.

## 6.2.8 Ensure users' home directories permissions are 750 or more restrictive (Scored)

Level: L1

Making global modifications to user home directories without alerting the user community
can result in unexpected outages and unhappy users. Therefore, it is recommended that a
monitoring policy be established to report user file permissions and determine the action
to be taken in accordance with site policy.
Notes:
On some distributions the /sbin/nologin should be replaced with /usr/sbin/nologin.

## 6.2.9 Ensure users own their home directories (Scored)

Level: L1

Change the ownership of any home directories that are not owned by the defined user to
the correct user.
Notes:
On some distributions the /sbin/nologin should be replaced with /usr/sbin/nologin.

## 6.2.10 Ensure users' dot files are not group or world writable (Scored)

Level: L1

Making global modifications to users' files without alerting the user community can result
in unexpected outages and unhappy users. Therefore, it is recommended that a monitoring
policy be established to report user dot file permissions and determine the action to be
taken in accordance with site policy.
Notes:
On some distributions the /sbin/nologin should be replaced with /usr/sbin/nologin.

## 6.2.11 Ensure no users have .forward files (Scored)

Level: L1

Making global modifications to users' files without alerting the user community can result
in unexpected outages and unhappy users. Therefore, it is recommended that a monitoring
policy be established to report user .forward files and determine the action to be taken in
accordance with site policy.
Notes:
On some distributions the /sbin/nologin should be replaced with /usr/sbin/nologin.

## 6.2.12 Ensure no users have .netrc files (Scored)

Level: L1

Making global modifications to users' files without alerting the user community can result
in unexpected outages and unhappy users. Therefore, it is recommended that a monitoring
policy be established to report user .netrc files and determine the action to be taken in
accordance with site policy.
Notes:
On some distributions the /sbin/nologin should be replaced with /usr/sbin/nologin.

## 6.2.13 Ensure users' .netrc Files are not group or world accessible (Scored)

Level: L1

Making global modifications to users' files without alerting the user community can result
in unexpected outages and unhappy users. Therefore, it is recommended that a monitoring
policy be established to report user .netrc file permissions and determine the action to be
taken in accordance with site policy.
Notes:
While the complete removal of .netrc files is recommended if any are required on the
system secure permissions must be applied.

## 6.2.14 Ensure no users have .rhosts files (Scored)

Level: L1

Making global modifications to users' files without alerting the user community can result
in unexpected outages and unhappy users. Therefore, it is recommended that a monitoring
policy be established to report user .rhosts files and determine the action to be taken in
accordance with site policy.
Notes:
On some distributions the /sbin/nologin should be replaced with /usr/sbin/nologin.

## 6.2.15 Ensure all groups in /etc/passwd exist in /etc/group (Scored)

Level: L1

Analyze the output of the Audit step above and perform the appropriate action to correct
any discrepancies found.

## 6.2.16 Ensure no duplicate UIDs exist (Scored)

Level: L1

Based on the results of the audit script, establish unique UIDs and review all files owned by
the shared UIDs to determine which UID they are supposed to belong to.

## 6.2.17 Ensure no duplicate GIDs exist (Scored)

Level: L1

Based on the results of the audit script, establish unique GIDs and review all files owned by
the shared GID to determine which group they are supposed to belong to.
Notes:
You can also use the grpck command to check for other inconsistencies in the /etc/group
file.

## 6.2.18 Ensure no duplicate user names exist (Scored)

Level: L1

Based on the results of the audit script, establish unique user names for the users. File
ownerships will automatically reflect the change as long as the users have unique UIDs.

## 6.2.19 Ensure no duplicate group names exist (Scored)

Level: L1

Based on the results of the audit script, establish unique names for the user groups. File
group ownerships will automatically reflect the change as long as the groups have unique
GIDs.

## 6.2.20 Ensure shadow group is empty (Scored)

Level: L1

Remove all users from the shadow group, and change the primary group of any users with
shadow as their primary group.
