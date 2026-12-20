# Remediation steps - CIS SUSE Linux Enterprise Server 15 STIG Benchmark v1.0.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 SLES-15-010000 The SUSE operating system must be a vendor-supported release. (Manual)

Level: CAT I

Upgrade the SUSE operating system to a version supported by the vendor. If the
system is not registered with the SUSE Customer Center, register the system against
the correct subscription.
If the system requires Long-Term Service Pack Support (LTSS), obtain the correct
LTSS subscription for the system.

## 1.2 SLES-15-010010 Vendor-packaged SUSE operating system security patches and updates must be installed and up to date. (Manual)

Level: CAT II

Install the applicable SUSE operating system patches available from SUSE by running
the following command:

```text
sudo zypper patch
```

## 1.3 SLES-15-010020 The SUSE operating system must display the Standard Mandatory DOD Notice and Consent Banner before granting access via local console. (Manual)

Level: CAT II

Configure the SUSE operating system to display the Standard Mandatory DOD Notice
and Consent Banner before granting access to the system via local console by
performing the following tasks:
Edit the "motd" file and replace the default text inside with the Standard Mandatory DOD
banner text:

```text
"You are accessing a U.S. Government (USG) Information System (IS) that is provided for USG-authorized use only.
By using this IS (which includes any device attached to this IS), you consent to the following conditions:
-The USG routinely intercepts and monitors communications on this IS for purposes including, but not limited to, penetration testing, COMSEC monitoring, network operations and defense, personnel misconduct (PM), law enforcement (LE), and counterintelligence (CI) investigations.
-At any time, the USG may inspect and seize data stored on this IS. -Communications using, or data stored on, this IS are not private, are subject to routine monitoring, interception, and search, and may be disclosed or used for any USG-authorized purpose.
-This IS includes security measures (e.g., authentication and access controls) to protect USG interests--not for your personal benefit or privacy. -Notwithstanding the above, using this IS does not constitute consent to PM, LE or CI investigative searching or monitoring of the content of privileged communications, or work product, related to personal representation or services by attorneys, psychotherapists, or clergy, and their assistants. Such communications and work product are private and confidential. See User Agreement for details."
```

## 1.4 SLES-15-010030 The SUSE operating system must not have the vsftpd package installed if not required for operational support. (Manual)

Level: CAT I

Document the "vsftpd" package with the ISSO as an operational requirement or remove
it from the system with the following command:

```text
sudo zypper remove vsftpd
```

## 1.5 SLES-15-010040 The SUSE operating system must display the Standard Mandatory DOD Notice and Consent Banner before granting access via SSH. (Manual)

Level: CAT II

Configure the SUSE operating system to display the Standard Mandatory DOD Notice
and Consent Banner before granting access to the system by running the following
commands:
Edit the "sshd_config" file and edit the Banner flag to be the following:

```text
Banner /etc/issue/
```

Restart the sshd daemon:

```text
sudo systemctl restart sshd.service
```

To configure the system logon banner, edit the "/etc/issue" file. Replace the default text
inside with the Standard Mandatory DOD banner text:

```text
"You are accessing a U.S. Government (USG) Information System (IS) that is provided for USG-authorized use only.
By using this IS (which includes any device attached to this IS), you consent to the following conditions:
-The USG routinely intercepts and monitors communications on this IS for purposes including, but not limited to, penetration testing, COMSEC monitoring, network operations and defense, personnel misconduct (PM), law enforcement (LE), and counterintelligence (CI) investigations.
-At any time, the USG may inspect and seize data stored on this IS. -Communications using, or data stored on, this IS are not private, are subject to routine monitoring, interception, and search, and may be disclosed or used for any USG-authorized purpose.
-This IS includes security measures (e.g., authentication and access controls) to protect USG interests--not for your personal benefit or privacy. -Notwithstanding the above, using this IS does not constitute consent to PM, LE or CI investigative searching or monitoring of the content of privileged communications, or work product, related to personal representation or services by attorneys, psychotherapists, or clergy, and their assistants. Such communications and work product are private and confidential. See User Agreement for details."
```

## 1.6 SLES-15-010050 The SUSE operating system must display the Standard Mandatory DoD Notice and Consent Banner until users acknowledge the usage conditions and take explicit actions to log on for further access to the local graphical user interface (GUI). (Manual)

Level: CAT II

Configure the SUSE operating system to display the Standard Mandatory DoD Notice
and Consent Banner until users acknowledge the usage conditions and take explicit
actions to log on for further access.
Note: If a graphical user interface is not installed, this requirement is Not Applicable.
Edit the file "/etc/gdm/Xsession".
Add the following content to the file "/etc/gdm/Xsession" below the line #!/bin/sh:

```text
if ! zenity --text-info \
--title "Consent" \
--filename=/etc/gdm/banner \
--no-markup \
--checkbox="Accept." 10 10; then
sleep 1;
exit 1;
fi
```

Save the file "/etc/gdm/Xsession".

## 1.7 SLES-15-010080 The SUSE operating system must display a banner before granting local or remote access to the system via a graphical user logon. (Manual)

Level: CAT II

Note: If the system does not have a graphical user interface installed, this requirement
is Not Applicable.
Configure the SUSE operating system to display a banner before local or remote
access to the system via a graphical user logon.
Create a database that will contain the system-wide graphical user logon settings (if it
does not already exist) with the following command:

```text
sudo mkdir -p /etc/dconf/db/gdm.d
sudo touch /etc/dconf/db/gdm.d/01-banner-message
```

Add the following content into /etc/dconf/profile/gdm:

```text
user-db:user
system-db:gdm
file-db:/usr/share/gdm/greeter-dconf-defaults
```

Add the following line to the "[org/gnome/login-screen]" section of the
"/etc/dconf/db/gdm.d/01-banner-message" file:

```text
[org/gnome/login-screen]
banner-message-enable=true
```

Update the system databases:

```text
sudo dconf update
```

Users must log out and back in again before the system-wide settings take effect.

## 1.8 SLES-15-010090 The SUSE operating system must display the approved Standard Mandatory DoD Notice before granting local or remote access to the system via a graphical user logon. (Manual)

Level: CAT II

Note: If the system does not have a graphical user interface installed, this requirement
is Not Applicable.
Configure the SUSE operating system to display the approved Standard Mandatory
DoD Notice before granting local or remote access to the system via a graphical user
logon.
Create a database to contain the system wide graphical user logon settings (if it does
not already exist) by performing the following command:

```text
sudo touch /etc/dconf/db/gdm.d/01-banner-message
```

Add the following lines to the "[org/gnome/login-screen]" section of the
"dconf/db/gdm.d/01-banner-message" file:

```text
[org/gnome/login-screen]
banner-message-text="You are accessing a U.S. Government (USG) Information System (IS) that is provided for USG-authorized use only.\nBy using this IS (which includes any device attached to this IS), you consent to the following conditions:\n-The USG routinely intercepts and monitors communications on this IS for purposes including, but not limited to, penetration testing, COMSEC monitoring, network operations and defense, personnel misconduct (PM), law enforcement (LE), and counterintelligence (CI) investigations.\n-At any time, the USG may inspect and seize data stored on this IS.\n-Communications using, or data stored on, this IS are not private, are subject to routine monitoring, interception, and search, and may be disclosed or used for any USG-authorized purpose.\n-This IS includes security measures (e.g., authentication and access controls) to protect USG interests--not for your personal benefit or privacy.\n-Notwithstanding the above, using this IS does not constitute consent to PM, LE or CI investigative searching or monitoring of the content of privileged communications, or work product, related to personal representation or services by attorneys, psychotherapists, or clergy, and their assistants. Such communications and work product are private and confidential. See User Agreement for details."
```

Note: The "\n" characters are for formatting only. They will not be displayed on the GUI.
Run the following command to update the database:

```text
sudo dconf update
```

## 1.9 SLES-15-010060 The SUSE operating system file /etc/gdm/banner must contain the Standard Mandatory DoD Notice and Consent banner text. (Manual)

Level: CAT II

Note: If the system does not have a graphical user interface installed, this requirement
is Not Applicable.
Configure the SUSE operating system file "/etc/gdm/banner" to contain the Standard
Mandatory DoD Notice and Consent Banner by running the following commands:

```text
sudo vi /etc/gdm/banner
```

Add the following information to the file:

```text
"You are accessing a U.S. Government (USG) Information System (IS) that is provided for USG-authorized use only.
By using this IS (which includes any device attached to this IS), you consent to the following conditions:
-The USG routinely intercepts and monitors communications on this IS for purposes including, but not limited to, penetration testing, COMSEC monitoring, network operations and defense, personnel misconduct (PM), law enforcement (LE), and counterintelligence (CI) investigations.
-At any time, the USG may inspect and seize data stored on this IS. -Communications using, or data stored on, this IS are not private, are subject to routine monitoring, interception, and search, and may be disclosed or used for any USG-authorized purpose.
-This IS includes security measures (e.g., authentication and access controls) to protect USG interests--not for your personal benefit or privacy. -Notwithstanding the above, using this IS does not constitute consent to PM, LE or CI investigative searching or monitoring of the content of privileged communications, or work product, related to personal representation or services by attorneys, psychotherapists, or clergy, and their assistants. Such communications and work product are private and confidential. See User Agreement for details."
```

## 1.10 SLES-15-010100 The SUSE operating system must be able to lock the graphical user interface (GUI). (Manual)

Level: CAT II

Note: If the system does not have a graphical user interface installed, this requirement
is Not Applicable. This command must be run from an X11 session; otherwise, the
command will not work correctly.
Configure the SUSE operating system to allow the user to lock the GUI.
Run the following command to configure the SUSE operating system to allow the user
to lock the GUI:

```text
sudo gsettings set org.gnome.desktop.lockdown disable-lock-screen false
```

## 1.11 SLES-15-010110 The SUSE operating system must utilize vlock to allow for session locking. (Manual)

Level: CAT III

Allow users to lock the console by installing the "kbd" package using zypper:

```text
sudo zypper install kbd
```

## 1.12 SLES-15-010120 The SUSE operating system must initiate a session lock after a 15-minute period of inactivity for the graphical user interface (GUI). (Manual)

Level: CAT II

Configure the SUSE operating system to initiate a session lock after a 15-minute period
of inactivity of the GUI by running the following command:
Note: If the system does not have a graphical user interface installed, this requirement
is Not Applicable. This command must be run from an X11 session, otherwise the
command will not work correctly.

```text
sudo gsettings set org.gnome.desktop.session idle-delay 900
```

## 1.13 SLES-15-010130 The SUSE operating system must initiate a session lock after a 10-minute period of inactivity. (Manual)

Level: CAT II

Configure the SUSE operating system to initiate a session lock after a 10-minute period
of inactivity by modifying or creating (if it does not already exist) the
"/etc/profile.d/autologout.sh" file and add the following lines to it:

```text
TMOUT=600
readonly TMOUT
export TMOUT
```

Set the proper permissions for the "/etc/profile.d/autologout.sh" file with the following
command:

```text
sudo chmod +x /etc/profile.d/autologout.sh
```

## 1.14 SLES-15-010140 The SUSE operating system must conceal, via the session lock, information previously visible on the display with a publicly viewable image in the graphical user interface (GUI). (Manual)

Level: CAT III

Note: If the system does not have X Windows installed, this requirement is Not
Applicable.
Configure the SUSE operating system to use a publically viewable image by finding the
Settings menu and then navigate to the Background selection section:
• Click "Activities" on the top left.
• Click "Show Applications" at the bottom of the Activities menu.
• Click the "Settings" icon.
• Click "Background" from left hand menu.
• Select image and set the Lock Screen image to the user's choice.
• Exit Settings Dialog.

## 1.15 SLES-15-010150 The SUSE operating system must log SSH connection attempts and failures to the server. (Manual)

Level: CAT II

Configure SSH to verbosely log connection attempts and failed logon attempts to the
SUSE operating system.
Add or update the following line in the "/etc/ssh/sshd_config" file:

```text
LogLevel VERBOSE
```

The SSH service will need to be restarted in order for the changes to take effect.

## 1.16 SLES-15-010160 The SUSE operating system must implement DOD-approved encryption to protect the confidentiality of SSH remote connections. (Manual)

Level: CAT II

Edit the SSH daemon configuration (/etc/ssh/sshd_config) and remove any ciphers not
starting with "aes" and remove any ciphers ending with "cbc". If necessary, add a
"Ciphers" line:

```text
Ciphers aes256-ctr,aes192-ctr,aes128-ctr
```

Restart the SSH daemon:

```text
sudo systemctl restart sshd.service
```

## 1.17 SLES-15-010170 The SUSE operating system, for PKI-based authentication, must validate certificates by constructing a certification path (which includes status information) to an accepted trust anchor. (Manual)

Level: CAT II

Configure the SUSE operating system for PKI-based authentication to validate
certificates by constructing a certification path (which includes status information) to an
accepted trust anchor.
Modify all of the cert_policy lines in "/etc/pam_pkcs11/pam_pkcs11.conf" to include "ca":

```text
cert_policy = ca,signature,oscp_on;
```

Note: Additional certificate validation polices are permitted.
Additional information on the configuration of multifactor authentication on the SUSE
operating system can be found at https://www.suse.com/communities/blog/configuring-
smart-card-authentication-suse-linux-enterprise/.

## 1.18 SLES-15-010180 The SUSE operating system must not have the telnet-server package installed. (Manual)

Level: CAT I

Remove the telnet-server package from the SUSE operating system by running the
following command:

```text
sudo zypper remove telnet-server
```

## 1.19 SLES-15-010190 SUSE operating systems with a basic input/output system (BIOS) must require authentication upon booting into single-user and maintenance modes. (Manual)

Level: CAT I

Note: If the system does not use a BIOS this requirement is Not Applicable.
Configure the SUSE operating system to encrypt the boot password.
Generate an encrypted (GRUB2) password for root with the following command:

```text
grub2-mkpasswd-pbkdf2
Enter Password:
Reenter Password:
PBKDF2 hash of your password is grub.pbkdf2.sha512.10000.MFU48934NJD84NF8NSD39993JDHF84NG
```

Using the hash from the output, modify the "/etc/grub.d/40_custom" file and add the
following two lines to add a boot password for the root entry:

```text
set superusers="root"
password_pbkdf2 root grub.pbkdf2.sha512.VeryLongString
```

Generate an updated "grub.conf" file with the new password using the following
commands:

```text
sudo grub2-mkconfig --output=/tmp/grub2.cfg
sudo mv /tmp/grub2.cfg /boot/grub2/grub.cfg
```

## 1.20 SLES-15-010200 SUSE operating systems with Unified Extensible Firmware Interface (UEFI) implemented must require authentication upon booting into single-user mode and maintenance. (Manual)

Level: CAT I

Note: If the system does not use UEFI, this requirement is Not Applicable.
Configure the SUSE operating system to encrypt the boot password.
Generate an encrypted (GRUB2) password for root with the following command:

```text
grub2-mkpasswd-pbkdf2
Enter Password:
Reenter Password:
PBKDF2 hash of your password is grub.pbkdf2.sha512.10000.MFU48934NJD84NF8NSD39993JDHF84NG
```

Using the hash from the output, modify the "/etc/grub.d/40_custom" file and add the
following two lines to add a boot password for the root entry:

```text
set superusers="root"
password_pbkdf2 root grub.pbkdf2.sha512.VeryLongString
```

Generate an updated "grub.conf" file with the new password using the following
commands:

```text
sudo grub2-mkconfig --output=/tmp/grub2.cfg
sudo mv /tmp/grub2.cfg /boot/efi/EFI/sles/grub.cfg
```

## 1.21 SLES-15-010220 The SUSE operating system must be configured to prohibit or restrict the use of functions, ports, protocols, and/or services as defined in the Ports, Protocols, and Services Management (PPSM) Category Assignments List (CAL) and vulnerability assessments. (Manual)

Level: CAT II

Configure the SUSE operating system is configured to prohibit or restrict the use of
functions, ports, protocols, and/or services as defined in the PPSM CAL and
vulnerability assessments.
Add/modify /etc/firewalld configuration files to comply with the PPSM CAL.
Enable the "firewalld.service" by running the following command:

```text
sudo systemctl enable firewalld.service
```

Start the "firewalld.service" by running the following command:

```text
sudo systemctl start firewalld.service
```

## 1.22 SLES-15-010230 The SUSE operating system must not have duplicate User IDs (UIDs) for interactive users. (Manual)

Level: CAT II

Configure the SUSE operating system to contain no duplicate UIDs for interactive users.
Edit the file "/etc/passwd" and provide each interactive user account that has a duplicate
UID with a unique UID.

## 1.23 SLES-15-010240 The SUSE operating system must disable the file system automounter unless required. (Manual)

Level: CAT II

Configure the SUSE operating system to disable the ability to automount devices.
Turn off the automount service with the following command:

```text
systemctl stop autofs
systemctl disable autofs
```

If "autofs" is required for Network File System (NFS), it must be documented with the
ISSO.

## 1.24 SLES-15-010260 The SUSE operating system must employ FIPS 140-2 approved cryptographic hashing algorithm for system authentication (login.defs). (Manual)

Level: CAT II

Configure the SUSE operating system to require "ENCRYPT_METHOD" of "SHA512".
Edit the "/etc/login.defs" file with the following line:

```text
ENCRYPT_METHOD SHA512
```

## 1.25 SLES-15-010270 The SUSE operating system SSH daemon must be configured to only use Message Authentication Codes (MACs) employing FIPS 140-2 approved cryptographic hash algorithms. (Manual)

Level: CAT II

Configure the SUSE operating system SSH daemon to only use MACs that employ
FIPS 140-2 approved hashes.
Edit the "/etc/ssh/sshd_config" file to uncomment or add the line for the "MACs"
keyword and set its value to "hmac-sha2-512" and/or "hmac-sha2-256" (The file might
be named differently or be in a different location):

```text
MACs hmac-sha2-512,hmac-sha2-256
```

## 1.26 SLES-15-010280 The SUSE operating system SSH daemon must be configured with a timeout interval. (Manual)

Level: CAT II

Configure the SUSE operating system SSH daemon to timeout idle sessions.
Add or modify (to match exactly) the following line in the "/etc/ssh/sshd_config" file:

```text
ClientAliveInterval 600
```

The SSH daemon must be restarted for any changes to take effect.

## 1.27 SLES-15-010300 The sticky bit must be set on all SUSE operating system world-writable directories. (Manual)

Level: CAT II

Configure the SUSE operating system shared system resources to prevent any
unauthorized and unintended information transfer by setting the sticky bit for all world-
writable directories.
An example of a world-writable directory is "/tmp" directory. Set the sticky bit on all of
the world-writable directories (using the "/tmp" directory as an example) with the
following command:

```text
sudo chmod 1777 /tmp
```

For every world-writable directory, replace "/tmp" in the command above with the world-
writable directory that does not have the sticky bit set.

## 1.28 SLES-15-010310 The SUSE operating system must be configured to use TCP syncookies. (Manual)

Level: CAT II

Configure the SUSE operating system to use IPv4 TCP syncookies by running the
following command as an administrator:

```text
sudo sysctl -w net.ipv4.tcp_syncookies=1
```

If "1" is not the system's default value, add or update the following line in
"/etc/sysctl.d/99-stig.conf":

```text
sudo sh -c 'echo "net.ipv4.tcp_syncookies=1" >> /etc/sysctl.d/99-stig.conf' sudo sysctl --system
```

## 1.29 SLES-15-010320 The SUSE operating system for all network connections associated with SSH traffic must immediately terminate at the end of the session or after 10 minutes of inactivity. (Manual)

Level: CAT II

Configure the SUSE operating system to automatically terminate all network
connections associated with SSH traffic at the end of a session or after a 10-minute
period of inactivity.
Modify or append the following lines in the "/etc/ssh/sshd_config" file:

```text
ClientAliveCountMax 1
```

For the changes to take effect, the SSH daemon must be restarted.

```text
sudo systemctl restart sshd.service
```

## 1.30 SLES-15-010330 All SUSE operating system persistent disk partitions must implement cryptographic mechanisms to prevent unauthorized disclosure or modification of all information that requires at-rest protection. (Manual)

Level: CAT I

Configure the SUSE operating system to prevent unauthorized modification of all
information at rest by using disk encryption.
Encrypting a partition in an already-installed system is more difficult because of the
need to resize and change existing partitions. To encrypt an entire partition, dedicate a
partition for encryption in the partition layout. The standard partitioning proposal as
suggested by YaST (installation and configuration tool for Linux) does not include an
encrypted partition by default. Add it manually in the partitioning dialog.
Refer to the document "SUSE Linux Enterprise Server 15 SP1 - Security Guide",
Section 12.1.2, for a detailed disk encryption guide:
https://documentation.suse.com/sles/15-SP1/html/SLES-all/cha-security-
cryptofs.html#sec-security-cryptofs-y2-part-run

## 1.31 SLES-15-010340 The SUSE operating system must generate error messages that provide information necessary for corrective actions without revealing information that could be exploited by adversaries. (Manual)

Level: CAT II

Configure the SUSE operating system to set permissions of all log files under /var/log
directory to "640" or more restricted, by using the following command:
Note: The btmp, wtmp, and lastlog files are excluded. Refer to the Discussion for
details.

```text
sudo find /var/log -perm /137 ! -name '*[bw]tmp' ! -name '*lastlog' -type f -exec chmod 640 '{}' \;
```

## 1.32 SLES-15-010350 The SUSE operating system must prevent unauthorized users from accessing system error messages. (Manual)

Level: CAT II

Configure the SUSE operating system to prevent unauthorized users from accessing
system error messages.
Add or update the following rules in "/etc/permissions.local":

```text
/var/log/messages root:root 640
```

Set the correct permissions with the following command:

```text
sudo chkstat --set --system
```

## 1.33 SLES-15-010351 The SUSE operating system library files must have mode 0755 or less permissive. (Manual)

Level: CAT II

Configure the library files to be protected from unauthorized access. Run the following
command:

```text
sudo find /lib /lib64 /usr/lib /usr/lib64 -perm /022 -type f -exec chmod 755 '{}' \;
```

## 1.34 SLES-15-010352 The SUSE operating system library directories must have mode 0755 or less permissive. (Manual)

Level: CAT II

Configure the shared library directories to be protected from unauthorized access. Run
the following command:

```text
sudo find /lib /lib64 /usr/lib /usr/lib64 -perm /022 -type d -exec chmod 755 '{}' \;
```

## 1.35 SLES-15-010353 The SUSE operating system library files must be owned by root. (Manual)

Level: CAT II

Configure the system library files to be protected from unauthorized access. Run the
following command:

```text
sudo find /lib /lib64 /usr/lib /usr/lib64 ! -user root -type f -exec chown root '{}' \;
```

## 1.36 SLES-15-010354 The SUSE operating system library directories must be owned by root. (Manual)

Level: CAT II

Configure the library files and their respective parent directories to be protected from
unauthorized access. Run the following command:

```text
sudo find /lib /lib64 /usr/lib /usr/lib64 ! -user root -type d -exec chown root '{}' \;
```

## 1.37 SLES-15-010355 The SUSE operating system library files must be group-owned by root. (Manual)

Level: CAT II

Configure the system library files to be protected from unauthorized access. Run the
following command:

```text
sudo find /lib /lib64 /usr/lib /usr/lib64 ! -group root -type f -exec chgrp root '{}' \;
```

## 1.38 SLES-15-010356 The SUSE operating system library directories must be group-owned by root. (Manual)

Level: CAT II

Configure the system library directories to be protected from unauthorized access. Run
the following command:

```text
sudo find /lib /lib64 /usr/lib /usr/lib64 ! -group root -type d -exec chgrp root '{}' \;
```

## 1.39 SLES-15-010357 The SUSE operating system must have system commands set to a mode of 0755 or less permissive. (Manual)

Level: CAT II

Configure the system commands to be protected from unauthorized access. Run the
following command:

```text
sudo find -L /bin /sbin /usr/bin /usr/sbin /usr/local/bin /usr/local/sbin -perm /022 -type f -exec chmod 755 '{}' \;
```

## 1.40 SLES-15-010358 The SUSE operating system must have directories that contain system commands set to a mode of 0755 or less permissive. (Manual)

Level: CAT II

Configure the system commands directories to be protected from unauthorized access.
Run the following command:

```text
sudo find -L /bin /sbin /usr/bin /usr/sbin /usr/local/bin /usr/local/sbin -perm /022 -type d -exec chmod -R 755 '{}' \;
```

## 1.41 SLES-15-010359 The SUSE operating system must have system commands owned by root. (Manual)

Level: CAT II

Configure the system commands - and their respective parent directories - to be
protected from unauthorized access. Run the following command:

```text
sudo find -L /bin /sbin /usr/bin /usr/sbin /usr/local/bin /usr/local/sbin ! -user root -type f -exec chown root '{}' \;
```

## 1.42 SLES-15-010360 The SUSE operating system must have directories that contain system commands owned by root. (Manual)

Level: CAT II

Configure the system commands directories to be protected from unauthorized access.
Run the following command:

```text
sudo find -L /bin /sbin /usr/bin /usr/sbin /usr/local/bin /usr/local/sbin ! -user root -type d -exec chown root '{}' \;
```

## 1.43 SLES-15-010361 The SUSE operating system must have system commands group-owned by root or a system account. (Manual)

Level: CAT II

Configure the system commands to be protected from unauthorized access. Run the
following command, replacing "[FILE]" with any system command file not group-owned
by "root" or a required system account.

```text
sudo chgrp root [FILE]
```

## 1.44 SLES-15-010362 The SUSE operating system must have directories that contain system commands group-owned by root. (Manual)

Level: CAT II

Configure the system commands directories to be protected from unauthorized access.
Run the following command:

```text
sudo find -L /bin /sbin /usr/bin /usr/sbin /usr/local/bin /usr/local/sbin ! -group root -type d -exec chgrp root '{}' \;
```

## 1.45 SLES-15-010370 The SUSE operating system must have a firewall system installed to immediately disconnect or disable remote access to the whole operating system. (Manual)

Level: CAT II

Configure the SUSE operating system to enable the firewall service. This is needed to
be able to immediately disconnect or disable remote access to the whole system.
Enable the "firewalld.service" by running the following command:

```text
sudo systemctl enable firewalld.service
```

Start the "firewalld.service" by running the following command:

```text
sudo systemctl start firewalld.service
```

To immediately disconnect or disable remote access the firewall needs to be set into
panic mode.

```text
sudo firewall-cmd --panic-on
```

To enable remote connection again, panic mode needs to be disabled.

```text
sudo firewall-cmd --panic-off
```

## 1.46 SLES-15-010375 The SUSE operating system must restrict access to the kernel message buffer. (Manual)

Level: CAT III

Configure the operating system to restrict access to the kernel message buffer.
Set the system to the required kernel parameter by adding or modifying the following
line in /etc/sysctl.conf or a config file in the /etc/sysctl.d/ directory:

```text
kernel.dmesg_restrict = 1
```

Remove any configurations that conflict with the above from the following locations:

```text
/run/sysctl.d/
/etc/sysctl.d/
/usr/local/lib/sysctl.d/
/usr/lib/sysctl.d/
/lib/sysctl.d/
/etc/sysctl.conf
```

Reload settings from all system configuration files with the following command:

```text
$ sudo sysctl --system
```

## 1.47 SLES-15-010380 The SUSE operating system wireless network adapters must be disabled unless approved and documented. (Manual)

Level: CAT II

Configure the SUSE operating system to disable all wireless network interfaces with the
following command:
For each interface of type wireless, bring the interface into "down" state:

```text
sudo wicked ifdown wlan0
```

For each interface of type wireless with a configuration type of "compat:suse:", remove
the associated file:

```text
sudo rm /etc/sysconfig/network/ifcfg-wlan0
```

For each interface of type wireless, for each configuration of type "wicked:xml:", remove
the associated file or remove the interface configuration from the file.

```text
sudo rm /etc/wicked/ifconfig/wlan0.xml
```

## 1.48 SLES-15-010390 SUSE operating system AppArmor tool must be configured to control whitelisted applications and user home directory access control. (Manual)

Level: CAT II

Configure the SUSE operating system to blacklist all applications by default and permit
by whitelist.
Install "pam_apparmor" (if it is not installed) with the following command:

```text
sudo zypper in pam_apparmor
```

Enable/activate "Apparmor" (if it is not already active) with the following command:

```text
sudo systemctl enable apparmor.service
```

Start "Apparmor" with the following command:

```text
sudo systemctl start apparmor.service
```

Note: "pam_apparmor" must have properly configured profiles. All configurations will be
based on the actual system setup and organization. See the "pam_apparmor"
documentation for more information on configuring profiles.

## 1.49 SLES-15-010400 The SUSE operating system clock must, for networked systems, be synchronized to an authoritative DOD time source at least every 24 hours. (Manual)

Level: CAT II

The SUSE operating system clock must be configured to synchronize to an authoritative
DOD time source when the time difference is greater than one second.
To configure the system clock to synchronize to an authoritative DOD time source at
least every 24 hours, edit the file "/etc/chrony.conf". Add or correct the following lines by
replacing "[time_source]" with an authoritative DOD time source:

```text
server [time_source] maxpoll 16
```

## 1.50 SLES-15-010410 The SUSE operating system must be configured to use Coordinated Universal Time (UTC) or Greenwich Mean Time (GMT). (Manual)

Level: CAT III

Configure the SUSE operating system is configured to use UTC or GMT.
To configure the system time zone to use UTC or GMT, run the following command,
replacing [ZONE] with "UTC" or "GMT".

```text
sudo timedatectl set-timezone [ZONE]
```

## 1.51 SLES-15-010418 The SUSE operating system must be configured to allow sending email notifications of unauthorized configuration changes to designated personnel. (Manual)

Level: CAT II

Install the "mailx" package on the system:

```text
sudo zypper install mailx
```

## 1.52 SLES-15-010419 The SUSE operating system must use a file integrity tool to verify correct operation of all security functions. (Manual)

Level: CAT II

Install AIDE, initialize it, and perform a manual check.
Install AIDE:

```text
$ sudo zipper in aide
```

Initialize it (this may take a few minutes):

```text
$ sudo aide -i
```

The new database will need to be renamed to be read by AIDE:

```text
$ sudo mv /var/lib/aide/aide.db.new /var/lib/aide/aide.db
```

Perform a manual check:``

```text
$ sudo aide --check
```

Example output:

```text
 Summary:
       Total number of files:        140621
       Added files:                  1
       Removed files:                1
       Changed files:                0
Done.
```

## 1.53 SLES-15-010420 Advanced Intrusion Detection Environment (AIDE) must verify the baseline SUSE operating system configuration at least weekly. (Manual)

Level: CAT II

Configure the SUSE operating system to check the baseline configuration for
unauthorized changes at least once weekly.
If the "aide" package is not installed, install it with the following command:

```text
sudo zypper in aide
```

Configure the file integrity tool to automatically run on the system at least weekly. The
following example output is generic. It will set cron to run AIDE weekly, but other file
integrity tools may be used:

```text
cat /etc/cron.weekly/aide
0 0 * * * /usr/sbin/aide --check | /bin/mail -s "$HOSTNAME - Daily AIDE integrity check run" root@example_server_name.mil
```

Note: Per requirement SLES-15-010418, the "mailx" package must be installed on the
system to enable email functionality.

## 1.54 SLES-15-010430 The SUSE operating system tool zypper must have gpgcheck enabled. (Manual)

Level: CAT I

Configure that the SUSE operating system tool zypper to enable gpgcheck by editing or
adding the following line to "/etc/zypp/zypp.conf":

```text
gpgcheck = 1
```

## 1.55 SLES-15-010450 The SUSE operating system must reauthenticate users when changing authenticators, roles, or escalating privileges. (Manual)

Level: CAT I

Configure the SUSE operating system to remove any occurrence of "NOPASSWD" or
"!authenticate" found in the "/etc/sudoers" file. If the system does not use passwords for
authentication, the "NOPASSWD" tag may exist in the file.

## 1.56 SLES-15-010460 The SUSE operating system must have the packages required for multifactor authentication to be installed. (Manual)

Level: CAT II

Configure the SUSE operating system to implement multifactor authentication by
installing the required packages.
Install the packages required to support multifactor authentication with the following
commands:

```text
zypper install pam_pkcs11
zypper install mozilla-nss
zypper install mozilla-nss-tools
zypper install pcsc-ccid
zypper install pcsc-lite
zypper install pcsc-tools
zypper install opensc
zypper install coolkey
```

Additional information on the configuration of multifactor authentication on the SUSE
operating system can be found at https://www.suse.com/communities/blog/configuring-
smart-card-authentication-suse-linux-enterprise/.

## 1.57 SLES-15-010470 The SUSE operating system must implement certificate status checking for multifactor authentication. (Manual)

Level: CAT II

Configure the SUSE operating system to certificate status checking for PKI
authentication.
Modify all of the cert_policy lines in "/etc/pam_pkcs11/pam_pkcs11.conf" to include
"ocsp_on".
Note: OCSP allows sending request for certificate status information. Additional
certificate validation polices are permitted.
Additional information on the configuration of multifactor authentication on the SUSE
operating system can be found at https://www.suse.com/communities/blog/configuring-
smart-card-authentication-suse-linux-enterprise/.

## 1.58 SLES-15-010480 The SUSE operating system must disable the USB mass storage kernel module. (Manual)

Level: CAT II

Configure the SUSE operating system to prevent USB mass storage devices from
automounting when connected to the host.
Add or update the following line to the "/etc/modprobe.d/50-blacklist.conf" file:

```text
blacklist usb-storage
```

## 1.59 SLES-15-010490 If Network Security Services (NSS) is being used by the SUSE operating system it must prohibit the use of cached authentications after one day. (Manual)

Level: CAT II

Configure NSS, if used by the SUSE operating system, to prohibit the use of cached
authentications after one day.
Add or change the following line in "/etc/sssd/sssd.conf" just below the line "[nss]":

```text
memcache_timeout = 86400
```

## 1.60 SLES-15-010500 The SUSE operating system must configure the Linux Pluggable Authentication Modules (PAM) to prohibit the use of cached offline authentications after one day. (Manual)

Level: CAT II

Configure the SUSE operating system PAM to prohibit the use of cached
authentications after one day.
Add or change the following line in "/etc/sssd/sssd.conf" just below the line "[pam]":

```text
offline_credentials_expiration = 1
```

## 1.61 SLES-15-010510 FIPS 140-2 mode must be enabled on the SUSE operating system. (Manual)

Level: CAT I

To configure the SUSE operating system to run in FIPS mode, add "fips=1" to the kernel
parameter during the SUSE operating system install.
Enabling FIPS mode on a preexisting system involves a number of modifications to the
SUSE operating system. Refer to section 9.1, "Crypto Officer Guidance", of the
following document for installation guidance:
http://csrc.nist.gov/groups/STM/cmvp/documents/140-1/140sp/140sp2435.pdf

## 1.62 SLES-15-010530 All networked SUSE operating systems must have and implement SSH to protect the confidentiality and integrity of transmitted and received information, as well as information during preparation for transmission. (Manual)

Level: CAT I

Note: If the system is not networked, this requirement is Not Applicable.
Configure the SUSE operating system to implement SSH to protect the confidentiality
and integrity of transmitted and received information, as well as information during
preparation for transmission.
Install the OpenSSH package on the SUSE operating system with the following
command:

```text
sudo zypper in openssh
```

Enable the OpenSSH service to start automatically on reboot with the following
command:

```text
sudo systemctl enable sshd.service
```

For the changes to take effect immediately, start the service with the following
command:

```text
sudo systemctl restart sshd.service
```

## 1.63 SLES-15-010540 The SUSE operating system must implement kptr-restrict to prevent the leaking of internal kernel addresses. (Manual)

Level: CAT II

Configure the SUSE operating system to prevent leaking of internal kernel addresses by
running the following command:

```text
sudo sysctl -w kernel.kptr_restrict=1
```

If "1" is not the system's default value, add or update the following line in
"/etc/sysctl.d/99-stig.conf":

```text
sudo sh -c 'echo "kernel.kptr_restrict=1" >> /etc/sysctl.d/99-stig.conf' sudo sysctl --system
```

## 1.64 SLES-15-010550 Address space layout randomization (ASLR) must be implemented by the SUSE operating system to protect memory from unauthorized code execution. (Manual)

Level: CAT II

Configure the SUSE operating system to implement ASLR by running the following
command as an administrator:

```text
sudo sysctl -w kernel.randomize_va_space=2
```

If "2" is not the system's default value, add or update the following line in
"/etc/sysctl.d/99-stig.conf":

```text
sudo sh -c 'echo "kernel.randomize_va_space=2" >> /etc/sysctl.d/99-stig.conf' sudo sysctl --system
```

## 1.65 SLES-15-010560 The SUSE operating system must remove all outdated software components after updated versions have been installed. (Manual)

Level: CAT II

Configure the SUSE operating system to remove all outdated software components
after an update by editing the following line in "/etc/zypp/zypp.conf" to match the one
provided below:

```text
solver.upgradeRemoveDroppedPackages = true
```

## 1.66 SLES-15-010570 The SUSE operating system must notify the System Administrator (SA) when Advanced Intrusion Detection Environment (AIDE) discovers anomalies in the operation of any security functions. (Manual)

Level: CAT II

Configure the SUSE operating system to notify the SA when AIDE discovers anomalies
in the operation of any security functions.
Create the aide crontab file in "/etc/cron.daily" and add following command replacing the
"[E-MAIL]" parameter with a proper email address for the SA:

```text
0 0 * * * /usr/sbin/aide --check | /bin/mail -s "$HOSTNAME - Daily AIDE integrity check run" root@example_server_name.mil
```

Note: Per requirement SLES-15-010418, the "mailx" package must be installed on the
system to enable email functionality.

## 1.67 SLES-15-010580 The SUSE operating system must off-load rsyslog messages for networked systems in real time and off-load standalone systems at least weekly. (Manual)

Level: CAT II

Configure the SUSE operating system to off-load rsyslog messages for networked
systems in real time.
For stand-alone systems establish a procedure to off-load log messages at least once a
week.
For networked systems add a "@[Log_Server_IP_Address]" option to every active
message label in "/etc/rsyslog.conf" or in a file in "/etc/rsyslog.d/ that does not have one.
Some examples are listed below:

```text
*.*;mail.none;news.none -/var/log/messages
*.*;mail.none;news.none @192.168.1.101:514
```

An additional option is to capture all of the log messages and send them to a remote log
host:

```text
*.* @@loghost:514
```

## 1.68 SLES-15-020000 The SUSE operating system must provision temporary accounts with an expiration date for 72 hours. (Manual)

Level: CAT II

In the event temporary accounts are required, configure the SUSE operating system to
terminate them after "72" hours.
For every temporary account, run the following command to set an expiration date on it,
substituting "system_account_name" with the appropriate value:

```text
sudo chage -E `date -d "+3 days" +%Y-%m-%d` system_account_name
date -d "+3 days" +%Y-%m-%d
```

sets the 72-hour expiration date for the account at the time the command is run.

## 1.69 SLES-15-020010 The SUSE operating system must lock an account after three consecutive invalid access attempts. (Manual)

Level: CAT II

Configure the operating system to lock an account when three unsuccessful access
attempts occur.
Modify the first line of the auth section "/etc/pam.d/common-auth" file to match the
following lines:

```text
auth required pam_tally2.so onerr=fail silent audit deny=3
```

Add or modify the following line in the /etc/pam.d/common-account file:

```text
account required pam_tally2.so
```

Note: Manual changes to the listed files may be overwritten by the "pam-config"
program. The "pam-config" program should not be used to update the configurations
listed in this requirement.

## 1.70 SLES-15-020020 The SUSE operating system must limit the number of concurrent sessions to 10 for all accounts and/or account types. (Manual)

Level: CAT III

Configure the SUSE operating system to limit the number of concurrent sessions to "10"
or less for all accounts and/or account types.
Add the following line to the file "/etc/security/limits.conf":

```text
* hard maxlogins 10
```

## 1.71 SLES-15-020030 The SUSE operating system must implement multifactor authentication for access to privileged accounts via pluggable authentication modules (PAM). (Manual)

Level: CAT II

Configure the SUSE operating system to implement multifactor authentication for
remote access to privileged accounts via PAM.
Add or update "pam_pkcs11.so" in "/etc/pam.d/common-auth" to match the following
line:

```text
auth sufficient pam_pkcs11.so
```

## 1.72 SLES-15-020040 The SUSE operating system must deny direct logons to the root account using remote access via SSH. (Manual)

Level: CAT II

Configure the SUSE operating system to deny direct logons to the root account using
remote access via SSH.
Edit the appropriate "/etc/ssh/sshd_config" file, add or uncomment the line for
"PermitRootLogin" and set its value to "no" (this file may be named differently or be in a
different location):

```text
PermitRootLogin no
```

## 1.73 SLES-15-020050 The SUSE operating system must disable account identifiers (individuals, groups, roles, and devices) after 35 days of inactivity after password expiration. (Manual)

Level: CAT II

Configure the SUSE operating system to disable account identifiers after 35 days of
inactivity since the password expiration.
Run the following command to change the configuration for "useradd" to disable the
account identifier after 35 days:

```text
sudo useradd -D -f 35
```

DOD recommendation is 35 days, but a lower value greater than "0" is acceptable.

## 1.74 SLES-15-020060 The SUSE operating system must never automatically remove or disable emergency administrator accounts. (Manual)

Level: CAT II

Configure the SUSE operating system to never automatically remove or disable
emergency administrator accounts.
Replace "[Emergency_Administrator]" in the following command with the correct
emergency administrator account. Run the following command as an administrator:

```text
sudo chage -I -1 -M 99999 [Emergency_Administrator]
```

## 1.75 SLES-15-020061 The SUSE operating system must automatically expire temporary accounts within 72 hours. (Manual)

Level: CAT II

Configure the operating system to expire temporary accounts after 72 hours with the
following command:

```text
sudo chage -E $(date -d +3days +%Y-%m-%d) <temporary_account_name>
```

## 1.76 SLES-15-020080 The SUSE operating system must display the date and time of the last successful account logon upon logon. (Manual)

Level: CAT III

Configure the SUSE operating system to provide users with feedback on when account
accesses last occurred by setting the required configuration options in
"/etc/pam.d/login".
Add the following line to the top of "/etc/pam.d/login":

```text
session required pam_lastlog.so showfailed
```

## 1.77 SLES-15-020090 The SUSE operating system must not have unnecessary accounts. (Manual)

Level: CAT II

Configure the SUSE operating system so all accounts on the system are assigned to an
active system, application, or user account.
Remove accounts that do not support approved system activities or that allow for a
normal user to perform administrative-level actions.
Document all authorized accounts on the system.

## 1.78 SLES-15-020091 The SUSE operating system must not have unnecessary account capabilities. (Manual)

Level: CAT II

Configure the SUSE operating system so that all non-interactive accounts on the
system have no interactive shell assigned to them.
Run the following command to disable the interactive shell for a specific non-interactive
user account:

```text
sudo usermod --shell /sbin/nologin nobody
```

## 1.79 SLES-15-020099 The SUSE operating system must specify the default "include" directory for the /etc/sudoers file. (Manual)

Level: CAT II

Configure the /etc/sudoers file to only include the /etc/sudoers.d directory.
Edit the /etc/sudoers file with the following command:

```text
sudo visudo
```

Add or modify the following line:

```text
@includedir /etc/sudoers.d
```

## 1.80 SLES-15-020100 The SUSE operating system root account must be the only account with unrestricted access to the system. (Manual)

Level: CAT I

Change the UID of any account on the SUSE operating system, other than the root
account, that has a UID of "0".
If the account is associated with system commands or applications, the UID should be
changed to one greater than "0" but less than "1000". Otherwise, assign a UID of
greater than "1000" that has not already been assigned.

## 1.81 SLES-15-020101 The SUSE operating system must restrict privilege elevation to authorized personnel. (Manual)

Level: CAT II

Remove the following entries from the sudoers file:

```text
ALL     ALL=(ALL) ALL
ALL     ALL=(ALL:ALL) ALL
```

## 1.82 SLES-15-020102 The SUSE operating system must require reauthentication when using the "sudo" command. (Manual)

Level: CAT II

Configure the "sudo" command to require reauthentication.
Edit the /etc/sudoers file:

```text
sudo visudo
```

Add or modify the following line:

```text
Defaults timestamp_timeout=[value]
```

Note: The "[value]" must be a number that is greater than or equal to "0".

## 1.83 SLES-15-020103 The SUSE operating system must use the invoking user's password for privilege escalation when using "sudo". (Manual)

Level: CAT II

Define the following in the Defaults section of the /etc/sudoers file or a configuration file
in the /etc/sudoers.d/ directory:

```text
Defaults !targetpw
Defaults !rootpw
Defaults !runaspw
```

## 1.84 SLES-15-020104 The SUSE operating system must not be configured to bypass password requirements for privilege escalation. (Manual)

Level: CAT II

Configure the operating system to require users to supply a password for privilege
escalation.
Check the configuration of the "/etc/ pam.d/sudo" file with the following command:

```text
$ sudo vi /etc/pam.d/sudo
```

Remove any occurrences of "pam_succeed_if" in the file.

## 1.85 SLES-15-020110 All SUSE operating system local interactive user accounts, upon creation, must be assigned a home directory. (Manual)

Level: CAT II

Configure the SUSE operating system to assign home directories to all new local
interactive users by setting the "CREATE_HOME" parameter in "/etc/login.defs" to "yes"
as follows.

```text
CREATE_HOME yes
```

## 1.86 SLES-15-020120 The SUSE operating system must display the date and time of the last successful account logon upon an SSH logon. (Manual)

Level: CAT II

Configure the SUSE operating system to provide users with feedback on when account
accesses last occurred.
Add or edit the following lines in the "/etc/ssh/sshd_config" file:

```text
PrintLastLog yes
```

## 1.87 SLES-15-020130 The SUSE operating system must enforce passwords that contain at least one uppercase character. (Manual)

Level: CAT II

Configure the SUSE operating system to enforce password complexity by requiring at
least one uppercase character.
Edit "/etc/pam.d/common-password" and edit the line containing "pam_cracklib.so" to
contain the option "ucredit=-1" after the third column.

## 1.88 SLES-15-020140 The SUSE operating system must enforce passwords that contain at least one lowercase character. (Manual)

Level: CAT II

Configure the SUSE operating system to enforce password complexity by requiring at
least one lowercase character.
Edit "/etc/pam.d/common-password" and edit the line containing "pam_cracklib.so" to
contain the option "lcredit=-1" after the third column.

## 1.89 SLES-15-020150 The SUSE operating system must enforce passwords that contain at least one numeric character. (Manual)

Level: CAT II

Configure the SUSE operating system to enforce password complexity by requiring at
least one numeric character.
Edit "/etc/pam.d/common-password" and edit the line containing "pam_cracklib.so" to
contain the option "dcredit=-1" after the third column.

## 1.90 SLES-15-020160 The SUSE operating system must require the change of at least eight of the total number of characters when passwords are changed. (Manual)

Level: CAT II

Configure the SUSE operating system to require at least eight characters be changed
between the old and new passwords during a password change with the following
command:
Edit "/etc/pam.d/common-password" and edit the line containing "pam_cracklib.so" to
contain the option "difok=8" after the third column.

## 1.91 SLES-15-020170 The SUSE operating system must configure the Linux Pluggable Authentication Modules (PAM) to only store encrypted representations of passwords. (Manual)

Level: CAT II

Configure the SUSE operating system Linux PAM to only store encrypted
representations of passwords. All account passwords must be hashed with SHA512
encryption strength.
Edit "/etc/pam.d/common-password" and edit the line containing "pam_unix.so" to
contain the SHA512 keyword after third column. Remove the "nullok" option.

## 1.92 SLES-15-020180 The SUSE operating system must employ FIPS 140-2-approved cryptographic hashing algorithms for all stored passwords. (Manual)

Level: CAT II

Configure the SUSE operating system to encrypt all stored passwords with a strong
cryptographic hash.
Edit/modify the following line in the "/etc/login.defs" file and set "ENCRYPT_METHOD"
to have a value of "SHA512".

```text
ENCRYPT_METHOD SHA512
```

Lock all interactive user accounts not using SHA512 hashing until the passwords can be
regenerated.

## 1.93 SLES-15-020181 The SUSE operating system must not have accounts configured with blank or null passwords. (Manual)

Level: CAT I

Configure all accounts on the system to have a password or lock the account with the
following commands:
Perform a password reset:

```text
$ sudo passwd [username]
```

Lock an account:

```text
$ sudo passwd -l [username]
```

## 1.94 SLES-15-020190 The SUSE operating system must employ FIPS 140-3 approved cryptographic hashing algorithms for all stored passwords. (Manual)

Level: CAT II

Configure the SUSE operating system to encrypt all stored passwords with a strong
cryptographic hash.
Edit/modify the following line in the "/etc/login.defs" file and set
"SHA_CRYPT_MIN_ROUNDS" to a value no lower than "100000":

```text
SHA_CRYPT_MIN_ROUNDS 100000
```

## 1.95 SLES-15-020200 The SUSE operating system must be configured to create or update passwords with a minimum lifetime of 24 hours (one day). (Manual)

Level: CAT II

Configure the SUSE operating system to enforce 24 hours/one day or greater as the
minimum password age.
Edit the file "/etc/login.defs" and add or correct the following line. Replace [DAYS] with
the appropriate amount of days:

```text
PASS_MIN_DAYS [DAYS]
```

The DOD requirement is "1" but a greater value is acceptable.

## 1.96 SLES-15-020210 The SUSE operating system must employ user passwords with a minimum lifetime of 24 hours (one day). (Manual)

Level: CAT II

Configure the SUSE operating system to enforce 24 hours/one day or greater as the
minimum password age for user accounts.
Change the minimum time period between password changes for each [USER] account
to "1" day with the command, replacing [USER] with the user account that must be
changed:

```text
sudo passwd -n 1 [USER]
```

## 1.97 SLES-15-020220 The SUSE operating system must be configured to create or update passwords with a maximum lifetime of 60 days. (Manual)

Level: CAT II

Configure the SUSE operating system to enforce a maximum password age of 60 days
or less.
Edit the file "/etc/login.defs" and add or correct the following line. Replace [DAYS] with
the appropriate amount of days:

```text
PASS_MAX_DAYS [DAYS]
```

The DOD requirement is 60 days or less (greater than zero, as zero days will lock the
account immediately).

## 1.98 SLES-15-020230 The SUSE operating system must employ user passwords with a maximum lifetime of 60 days. (Manual)

Level: CAT II

Configure the SUSE operating system to enforce a maximum password age of each
[USER] account to 60 days. The command in the check text will give a list of users that
need to be updated to be in compliance:

```text
sudo passwd -x 60 [USER]
```

The DOD requirement is 60 days.

## 1.99 SLES-15-020260 The SUSE operating system must employ passwords with a minimum of 15 characters. (Manual)

Level: CAT II

Configure the SUSE operating system to enforce a minimum 15-character password
length.
Edit "/etc/pam.d/common-password" and edit the line containing "pam_cracklib.so" to
contain the option "minlen=15" after the third column.
The DOD standard requires a minimum 15-character password length.

## 1.100 SLES-15-020270 The SUSE operating system must enforce passwords that contain at least one special character. (Manual)

Level: CAT II

Configure the SUSE operating system to enforce password complexity by requiring at
least one special character.
Edit "/etc/pam.d/common-password" and edit the line containing "pam_cracklib.so" to
contain the option "ocredit=-1" after the third column.

## 1.101 SLES-15-020290 The SUSE operating system must prevent the use of dictionary words for passwords. (Manual)

Level: CAT II

Configure the SUSE operating system to prevent the use of dictionary words for
passwords.
Edit "/etc/pam.d/common-password" and add the following line:

```text
password requisite pam_cracklib.so
```

## 1.102 SLES-15-020300 The SUSE operating system must not be configured to allow blank or null passwords. (Manual)

Level: CAT I

Configure the SUSE operating system to not allow blank or null passwords.
Remove any instances of the "nullok" option in "/etc/pam.d/common-auth" and
"/etc/pam.d/common-password" to prevent logons with empty passwords.

## 1.103 SLES-15-030000 The SUSE operating system must generate audit records for all account creations, modifications, disabling, and termination events that affect /etc/passwd. (Manual)

Level: CAT II

Configure the SUSE operating system to generate an audit record when all
modifications to the "/etc/passwd" file occur.
Add or update the following rule to "/etc/audit/rules.d/audit.rules":

```text
-w /etc/passwd -p wa -k account_mod
```

To reload the rules file, restart the audit daemon:

```text
sudo systemctl restart auditd.service
```

or issue the following command:

```text
sudo augenrules --load
```

## 1.104 SLES-15-030010 The SUSE operating system must generate audit records for all account creations, modifications, disabling, and termination events that affect /etc/group. (Manual)

Level: CAT II

Configure the SUSE operating system to generate an audit record when all
modifications to the "/etc/group" file occur.
Add or update the following rule to "/etc/audit/rules.d/audit.rules":

```text
-w /etc/group -p wa -k account_mod
```

To reload the rules file, restart the audit daemon:

```text
sudo systemctl restart auditd.service
```

or issue the following command:

```text
sudo augenrules --load
```

## 1.105 SLES-15-030020 The SUSE operating system must generate audit records for all account creations, modifications, disabling, and termination events that affect /etc/shadow. (Manual)

Level: CAT II

Configure the SUSE operating system to generate an audit record when all
modifications to the "/etc/shadow" file occur.
Add or update the following rule to "/etc/audit/rules.d/audit.rules":

```text
-w /etc/shadow -p wa -k account_mod
```

To reload the rules file, restart the audit daemon:

```text
sudo systemctl restart auditd.service
```

or issue the following command:

```text
sudo augenrules --load
```

## 1.106 SLES-15-030030 The SUSE operating system must generate audit records for all account creations, modifications, disabling, and termination events that affect /etc/security/opasswd. (Manual)

Level: CAT II

Configure the SUSE operating system to generate an audit record when all
modifications to the "/etc/security/opasswd" file occur.
Add or update the following rule to "/etc/audit/rules.d/audit.rules":

```text
-w /etc/security/opasswd -p wa -k account_mod
```

To reload the rules file, restart the audit daemon:

```text
sudo systemctl restart auditd.service
```

or issue the following command:

```text
sudo augenrules --load
```

## 1.107 SLES-15-030040 The SUSE operating system must generate audit records for all account creations, modifications, disabling, and termination events that affect /etc/gshadow. (Manual)

Level: CAT II

Configure the SUSE operating system to generate an audit record when all
modifications to the "/etc/gshadow" file occur.
Add or update the following rule to "/etc/audit/rules.d/audit.rules":

```text
-w /etc/gshadow -p wa -k account_mod
```

To reload the rules file, restart the audit daemon

```text
sudo systemctl restart auditd.service
```

or issue the following command:

```text
sudo augenrules --load
```

## 1.108 SLES-15-030050 SUSE operating system audit records must contain information to establish what type of events occurred, the source of events, where events occurred, and the outcome of events. (Manual)

Level: CAT II

Enable the SUSE operating system auditd service by performing the following
commands:

```text
sudo systemctl enable auditd.service
sudo systemctl start auditd.service
```

## 1.109 SLES-15-030060 The SUSE operating system must generate audit records for all uses of the ssh-keysign command. (Manual)

Level: CAT III

Configure the SUSE operating system to generate an audit record for all uses of the
"ssh-keysign" command.
Add or update the following rules in the "/etc/audit/rules.d/audit.rules" file:

```text
-a always,exit -F path=/usr/lib/ssh/ssh-keysign -F perm=x -F auid>=1000 -F auid!=4294967295 -k privileged-ssh-keysign
```

To reload the rules file, restart the audit daemon

```text
sudo systemctl restart auditd.service
```

or issue the following command:

```text
sudo augenrules --load
```

## 1.110 SLES-15-030070 The SUSE operating system must generate audit records for all uses of the passwd command. (Manual)

Level: CAT II

Configure the SUSE operating system to generate an audit record for all uses of the
"passwd" command.
Add or update the following rules in the "/etc/audit/rules.d/audit.rules" file:

```text
-a always,exit -F path=/usr/bin/passwd -F perm=x -F auid>=1000 -F auid!=4294967295 -k privileged-passwd
```

To reload the rules file, restart the audit daemon

```text
sudo systemctl restart auditd.service
```

or issue the following command:

```text
sudo augenrules --load
```

## 1.111 SLES-15-030080 The SUSE operating system must generate audit records for all uses of the gpasswd command. (Manual)

Level: CAT III

Configure the SUSE operating system to generate an audit record for all uses of the
"gpasswd" command.
Add or update the following rules in the "/etc/audit/rules.d/audit.rules" file:

```text
-a always,exit -F path=/usr/bin/gpasswd -F perm=x -F auid>=1000 -F auid!=4294967295 -k privileged-gpasswd
```

To reload the rules file, restart the audit daemon

```text
sudo systemctl restart auditd.service
```

or issue the following command:

```text
sudo augenrules --load
```

## 1.112 SLES-15-030090 The SUSE operating system must generate audit records for all uses of the newgrp command. (Manual)

Level: CAT III

Configure the SUSE operating system to generate an audit record for all uses of the
"newgrp" command.
Add or update the following rules in the "/etc/audit/rules.d/audit.rules" file:

```text
-a always,exit -F path=/usr/bin/newgrp -F perm=x -F auid>=1000 -F auid!=4294967295 -k privileged-newgrp
```

To reload the rules file, restart the audit daemon

```text
sudo systemctl restart auditd.service
```

or issue the following command:

```text
sudo augenrules --load
```

## 1.113 SLES-15-030100 The SUSE operating system must generate audit records for a uses of the chsh command. (Manual)

Level: CAT III

Configure the SUSE operating system to generate an audit record for all uses of the
"chsh" command.
Add or update the following rules in the "/etc/audit/rules.d/audit.rules" file:

```text
-a always,exit -F path=/usr/bin/chsh -F perm=x -F auid>=1000 -F auid!=4294967295 -k privileged-chsh
```

To reload the rules file, restart the audit daemon

```text
sudo systemctl restart auditd.service
```

or issue the following command:

```text
sudo augenrules --load
```

## 1.114 SLES-15-030110 The SUSE operating system must generate audit records for all uses of the unix_chkpwd or unix2_chkpwd commands. (Manual)

Level: CAT II

Configure the SUSE operating system to generate an audit record for all uses of the
"unix_chkpwd" and "unix2_chkpwd" commands.
Add or update the following rules in the "/etc/audit/rules.d/audit.rules" file:

```text
-a always,exit -F path=/sbin/unix_chkpwd -F perm=x -F auid>=1000 -F auid!=4294967295 -k privileged-unix-chkpwd
-a always,exit -F path=/sbin/unix2_chkpwd -F perm=x -F auid>=1000 -F auid!=4294967295 -k privileged-unix2-chkpwd
```

To reload the rules file, restart the audit daemon

```text
sudo systemctl restart auditd.service
```

or issue the following command:

```text
sudo augenrules --load
```

## 1.115 SLES-15-030120 The SUSE operating system must generate audit records for all uses of the chage command. (Manual)

Level: CAT II

Configure the SUSE operating system to generate an audit record for all uses of the
"chage" command.
Add or update the following rules in the "/etc/audit/rules.d/audit.rules" file:

```text
-a always,exit -F path=/usr/bin/chage -F perm=x -F auid>=1000 -F auid!=4294967295 -k privileged-chage
```

To reload the rules file, restart the audit daemon

```text
sudo systemctl restart auditd.service
```

or issue the following command:

```text
sudo augenrules --load
```

## 1.116 SLES-15-030130 The SUSE operating system must generate audit records for all uses of the crontab command. (Manual)

Level: CAT II

Configure the SUSE operating system to generate an audit record for all uses of the
"crontab" command.
Add or update the following rules in the "/etc/audit/rules.d/audit.rules" file:

```text
-a always,exit -F path=/usr/bin/crontab -F perm=x -F auid>=1000 -F auid!=4294967295 -k privileged-crontab
```

To reload the rules file, restart the audit daemon

```text
sudo systemctl restart auditd.service
```

or issue the following command:

```text
sudo augenrules --load
```

## 1.117 SLES-15-030140 The SUSE operating system must audit all uses of the sudoers file and all files in the /etc/sudoers.d/ directory. (Manual)

Level: CAT II

Configure the SUSE operating system to generate audit records when
successful/unsuccessful attempts to access the "/etc/sudoers" file and files in the
"/etc/sudoers.d/" directory.
Add or update the following rule in "/etc/audit/rules.d/audit.rules":

```text
-w /etc/sudoers -p wa -k privileged-actions
-w /etc/sudoers.d -p wa -k privileged-actions
```

To reload the rules file, restart the audit daemon

```text
sudo systemctl restart auditd.service
```

or issue the following command:

```text
sudo augenrules --load
```

## 1.118 SLES-15-030150 The SUSE operating system must generate audit records for all uses of the creat, open, openat, open_by_handle_at, truncate, and ftruncate system calls. (Manual)

Level: CAT II

Configure the SUSE operating system to generate an audit record for all uses of the
"creat", "open", "openat", "open_by_handle_at", "truncate", and "ftruncate" system calls.
Add or update the following rules to "/etc/audit/rules.d/audit.rules":

```text
-a always,exit -F arch=b32 -S creat,open,openat,open_by_handle_at,truncate,ftruncate -F exit=-EPERM -F
auid>=1000 -F auid!=4294967295 -k perm_access
-a always,exit -F arch=b64 -S creat,open,openat,open_by_handle_at,truncate,ftruncate -F exit=-EPERM -F
auid>=1000 -F auid!=4294967295 -k perm_access
-a always,exit -F arch=b32 -S creat,open,openat,open_by_handle_at,truncate,ftruncate -F exit=-EACCES -F
auid>=1000 -F auid!=4294967295 -k perm_access
-a always,exit -F arch=b64 -S creat,open,openat,open_by_handle_at,truncate,ftruncate -F exit=-EACCES -F
auid>=1000 -F auid!=4294967295 -k perm_access
```

To reload the rules file, restart the audit daemon:

```text
sudo systemctl restart auditd.service
```

or issue the following command:

```text
sudo augenrules --load
```

## 1.119 SLES-15-030190 The SUSE operating system must generate audit records for all uses of the setxattr, fsetxattr, lsetxattr, removexattr, fremovexattr, and lremovexattr system calls. (Manual)

Level: CAT II

Configure the SUSE operating system to generate an audit record for all uses of the
"setxattr", "fsetxattr", "lsetxattr","removexattr", "fremovexattr", and "lremovexattr" system
calls.
Add or update the following rules to "/etc/audit/rules.d/audit.rules":

```text
-a always,exit -F arch=b32 -S setxattr,fsetxattr,lsetxattr,removexattr,fremovexattr,lremovexattr -F
auid>=1000 -F auid!=4294967295 -k perm_mod
-a always,exit -F arch=b64 -S setxattr,fsetxattr,lsetxattr,removexattr,fremovexattr,lremovexattr -F
auid>=1000 -F auid!=4294967295 -k perm_mod
```

To reload the rules file, restart the audit daemon:

```text
sudo systemctl restart auditd.service
```

or issue the following command:

```text
sudo augenrules --load
```

## 1.120 SLES-15-030250 The SUSE operating system must generate audit records for all uses of the chown, fchown, fchownat, and lchown system calls. (Manual)

Level: CAT II

Configure the SUSE operating system to generate an audit record for all uses of the
"chown", "fchown", "fchownat", and "lchown" system calls.
Add or update the following rules to "/etc/audit/rules.d/audit.rules":

```text
-a always,exit -F arch=b32 -S chown,fchown,fchownat,lchown -F auid>=1000 -F auid!=4294967295 -k perm_mod
-a always,exit -F arch=b64 -S chown,fchown,fchownat,lchown -F auid>=1000 -F auid!=4294967295 -k perm_mod
```

To reload the rules file, restart the audit daemon:

```text
sudo systemctl restart auditd.service
```

or issue the following command:

```text
sudo augenrules --load
```

## 1.121 SLES-15-030290 The SUSE operating system must generate audit records for all uses of the chmod, fchmod, and fchmodat system calls. (Manual)

Level: CAT II

Configure the SUSE operating system to generate an audit record for all uses of the
"chmod", "fchmod", and "fchmodat" system calls.
Add or update the following rules to "/etc/audit/rules.d/audit.rules":

```text
-a always,exit -F arch=b32 -S chmod,fchmod,fchmodat -F auid>=1000 -F auid!=4294967295 -k perm_mod
-a always,exit -F arch=b64 -S chmod,fchmod,fchmodat -F auid>=1000 -F auid!=4294967295 -k perm_mod
```

To reload the rules file, restart the audit daemon:

```text
sudo systemctl restart auditd.service
```

or issue the following command:

```text
sudo augenrules --load
```

## 1.122 SLES-15-030330 The SUSE operating system must generate audit records for all uses of the sudoedit command. (Manual)

Level: CAT II

Configure the SUSE operating system to generate an audit record for all uses of the
"sudoedit" command.
Add or update the following rules in the "/etc/audit/rules.d/audit.rules" file:

```text
-a always,exit -F path=/usr/bin/sudoedit -F perm=x -F auid>=1000 -F auid!=4294967295 -k privileged-sudoedit
```

To reload the rules file, restart the audit daemon

```text
sudo systemctl restart auditd.service
```

or issue the following command:

```text
sudo augenrules --load
```

## 1.123 SLES-15-030340 The SUSE operating system must generate audit records for all uses of the chfn command. (Manual)

Level: CAT III

Configure the SUSE operating system to generate an audit record for all uses of the
"chfn" command.
Add or update the following rules in the "/etc/audit/rules.d/audit.rules" file:

```text
-a always,exit -F path=/usr/bin/chfn -F perm=x -F auid>=1000 -F auid!=4294967295 -k privileged-chfn
```

To reload the rules file, restart the audit daemon

```text
sudo systemctl restart auditd.service
```

or issue the following command:

```text
sudo augenrules --load
```

## 1.124 SLES-15-030350 The SUSE operating system must generate audit records for all uses of the mount system call. (Manual)

Level: CAT III

Configure the SUSE operating system to generate an audit record for all uses of the
"mount" system call.
Add or update the following rules to "/etc/audit/rules.d/audit.rules":

```text
-a always,exit -F arch=b32 -S mount -F auid>=1000 -F auid!=4294967295 -k privileged-mount
-a always,exit -F arch=b64 -S mount -F auid>=1000 -F auid!=4294967295 -k privileged-mount
```

To reload the rules file, restart the audit daemon

```text
sudo systemctl restart auditd.service
```

or issue the following command:

```text
sudo augenrules --load
```

## 1.125 SLES-15-030360 The SUSE operating system must generate audit records for all uses of the umount system call. (Manual)

Level: CAT III

Configure the SUSE operating system to generate an audit record for all uses of the
"umount" and "umount2" system calls.
Add or update the following rules to "/etc/audit/rules.d/audit.rules":

```text
-a always,exit -F arch=b32 -S umount -F auid>=1000 -F auid!=4294967295 -k privileged-umount
-a always,exit -F arch=b32 -S umount2 -F auid>=1000 -F auid!=4294967295 -k privileged-umount
-a always,exit -F arch=b64 -S umount2 -F auid>=1000 -F auid!=4294967295 -k privileged-umount
```

To reload the rules file, restart the audit daemon

```text
sudo systemctl restart auditd.service
```

or issue the following command:

```text
sudo augenrules --load
```

## 1.126 SLES-15-030370 The SUSE operating system must generate audit records for all uses of the ssh-agent command. (Manual)

Level: CAT III

Configure the SUSE operating system to generate an audit record for all uses of the
"ssh-agent" command.
Add or update the following rules in the "/etc/audit/rules.d/audit.rules" file:

```text
-a always,exit -F path=/usr/bin/ssh-agent -F perm=x -F auid>=1000 -F auid!=4294967295 -k privileged-ssh-agent
```

To reload the rules file, restart the audit daemon

```text
sudo systemctl restart auditd.service
```

or issue the following command:

```text
sudo augenrules --load
```

## 1.127 SLES-15-030380 The SUSE operating system must generate audit records for all uses of the insmod command. (Manual)

Level: CAT II

Configure the SUSE operating system to audit the execution of the module
management program "insmod" by adding the following line to
"/etc/audit/rules.d/audit.rules":

```text
-w /sbin/insmod -p x -k modules
```

To reload the rules file, restart the audit daemon

```text
sudo systemctl restart auditd.service
```

or issue the following command:

```text
sudo augenrules --load
```

## 1.128 SLES-15-030390 The SUSE operating system must generate audit records for all uses of the rmmod command. (Manual)

Level: CAT II

Configure the SUSE operating system to audit the execution of the module
management program "rmmod" by adding the following line to
"/etc/audit/rules.d/audit.rules":

```text
-w /sbin/rmmod -p x -k modules
```

To reload the rules file, restart the audit daemon

```text
sudo systemctl restart auditd.service
```

or issue the following command:

```text
sudo augenrules --load
```

## 1.129 SLES-15-030400 The SUSE operating system must generate audit records for all uses of the modprobe command. (Manual)

Level: CAT II

Configure the SUSE operating system to audit the execution of the module
management program "modprobe" by adding the following line to
"/etc/audit/rules.d/audit.rules":

```text
-w /sbin/modprobe -p x -k modules
```

To reload the rules file, restart the audit daemon

```text
sudo systemctl restart auditd.service
```

or issue the following command:

```text
sudo augenrules --load
```

## 1.130 SLES-15-030410 The SUSE operating system must generate audit records for all uses of the kmod command. (Manual)

Level: CAT II

Configure the SUSE operating system to audit the execution of the module
management program "kmod" by adding the following line to
"/etc/audit/rules.d/audit.rules":

```text
-w /usr/bin/kmod -p x -k modules
```

To reload the rules file, restart the audit daemon

```text
sudo systemctl restart auditd.service
```

or issue the following command:

```text
sudo augenrules --load
```

## 1.131 SLES-15-030420 The SUSE operating system must generate audit records for all uses of the chmod command. (Manual)

Level: CAT II

Configure the SUSE operating system to generate an audit record for all uses of the
"chmod" command.
Add or update the following rules in the "/etc/audit/rules.d/audit.rules" file:

```text
-a always,exit -F path=/usr/bin/chmod -F perm=x -F auid>=1000 -F auid!=4294967295 -k prim_mod
```

To reload the rules file, restart the audit daemon

```text
sudo systemctl restart auditd.service
```

or issue the following command:

```text
sudo augenrules --load
```

## 1.132 SLES-15-030430 The SUSE operating system must generate audit records for all uses of the setfacl command. (Manual)

Level: CAT II

Configure the SUSE operating system to generate an audit record for all uses of the
"setfacl" command.
Add or update the following rules in the "/etc/audit/rules.d/audit.rules" file:

```text
-a always,exit -F path=/usr/bin/setfacl -F perm=x -F auid>=1000 -F auid!=4294967295 -k prim_mod
```

To reload the rules file, restart the audit daemon

```text
sudo systemctl restart auditd.service
```

or issue the following command:

```text
sudo augenrules --load
```

## 1.133 SLES-15-030440 The SUSE operating system must generate audit records for all uses of the chacl command. (Manual)

Level: CAT II

Configure the SUSE operating system to generate an audit record for all uses of the
"chacl" command.
Add or update the following rules in the "/etc/audit/rules.d/audit.rules" file:

```text
-a always,exit -F path=/usr/bin/chacl -F perm=x -F auid>=1000 -F auid!=4294967295 -k prim_mod
```

To reload the rules file, restart the audit daemon

```text
sudo systemctl restart auditd.service
```

or issue the following command:

```text
sudo augenrules --load
```

## 1.134 SLES-15-030450 The SUSE operating system must generate audit records for all uses of the chcon command. (Manual)

Level: CAT II

Configure the SUSE operating system to generate an audit record for all uses of the
"chcon" command.
Add or update the following rules in the "/etc/audit/rules.d/audit.rules" file:

```text
-a always,exit -F path=/usr/bin/chcon -F perm=x -F auid>=1000 -F auid!=4294967295 -k prim_mod
```

To reload the rules file, restart the audit daemon

```text
sudo systemctl restart auditd.service
```

or issue the following command:

```text
sudo augenrules --load
```

## 1.135 SLES-15-030460 The SUSE operating system must generate audit records for all uses of the rm command. (Manual)

Level: CAT II

Configure the SUSE operating system to generate an audit record for all uses of the
"rm" command.
Add or update the following rules in the "/etc/audit/rules.d/audit.rules" file:

```text
-a always,exit -F path=/usr/bin/rm -F perm=x -F auid>=1000 -F auid!=4294967295 -k prim_mod
```

To reload the rules file, restart the audit daemon

```text
sudo systemctl restart auditd.service
```

or issue the following command:

```text
sudo augenrules --load
```

## 1.136 SLES-15-030470 The SUSE operating system must generate audit records for all modifications to the tallylog file must generate an audit record. (Manual)

Level: CAT II

Configure the SUSE operating system to generate an audit record for any all
modifications to the "tallylog" file occur.
Add or update the following rule to "/etc/audit/rules.d/audit.rules":

```text
-w /var/log/tallylog -p wa -k logins
```

To reload the rules file, restart the audit daemon

```text
sudo systemctl restart auditd.service
```

or issue the following command:

```text
sudo augenrules --load
```

## 1.137 SLES-15-030480 The SUSE operating system must generate audit records for all modifications to the lastlog file. (Manual)

Level: CAT II

Configure the SUSE operating system to generate an audit record for any all
modifications to the "lastlog" file occur.
Add or update the following rule to "/etc/audit/rules.d/audit.rules":

```text
-w /var/log/lastlog -p wa -k logins
```

To reload the rules file, restart the audit daemon

```text
sudo systemctl restart auditd.service
```

or issue the following command:

```text
sudo augenrules --load
```

## 1.138 SLES-15-030490 The SUSE operating system must generate audit records for all uses of the passmass command. (Manual)

Level: CAT II

Configure the SUSE operating system to generate an audit record for all uses of the
"passmass" command.
Add or update the following rules in the "/etc/audit/rules.d/audit.rules" file:

```text
-a always,exit -F path=/usr/bin/passmass -F perm=x -F auid>=1000 -F auid!=4294967295 -k privileged-passmass
```

To reload the rules file, restart the audit daemon

```text
sudo systemctl restart auditd.service
```

or issue the following command:

```text
sudo augenrules --load
```

## 1.139 SLES-15-030500 The SUSE operating system must generate audit records for all uses of the usermod command. (Manual)

Level: CAT II

Configure the SUSE operating system to generate an audit record for all uses of the
"usermod" command.
Add or update the following rules in the "/etc/audit/rules.d/audit.rules" file:

```text
-a always,exit -F path=/usr/sbin/usermod -F perm=x -F auid>=1000 -F auid!=4294967295 -k privileged-usermod
```

To reload the rules file, restart the audit daemon

```text
sudo systemctl restart auditd.service
```

or issue the following command:

```text
sudo augenrules --load
```

## 1.140 SLES-15-030510 The SUSE operating system must generate audit records for all uses of the pam_timestamp_check command. (Manual)

Level: CAT II

Configure the SUSE operating system to generate an audit record for all uses of the
"pam_timestamp_check" command.
Add or update the following rules in the "/etc/audit/rules.d/audit.rules" file:

```text
-a always,exit -F path=/sbin/pam_timestamp_check -F perm=x -F auid>=1000 -F auid!=4294967295 -k privileged-pam_timestamp_check
```

To reload the rules file, restart the audit daemon

```text
sudo systemctl restart auditd.service
```

or issue the following command:

```text
sudo augenrules --load
```

## 1.141 SLES-15-030520 The SUSE operating system must generate audit records for all uses of the delete_module system call. (Manual)

Level: CAT II

Configure the SUSE operating system to generate an audit record for all uses of the
"delete_module" system call.
Add or update the following rules to "/etc/audit/rules.d/audit.rules":

```text
-a always,exit -F arch=b32 -S delete_module -F auid>=1000 -F auid!=4294967295 -k unload_module
-a always,exit -F arch=b64 -S delete_module -F auid>=1000 -F auid!=4294967295 -k unload_module
```

To reload the rules file, restart the audit daemon

```text
sudo systemctl restart auditd.service
```

or issue the following command:

```text
sudo augenrules --load
```

## 1.142 SLES-15-030530 The SUSE operating system must generate audit records for all uses of the init_module and finit_module system calls. (Manual)

Level: CAT II

Configure the SUSE operating system to generate an audit record for all uses of the
"init_module" and "finit_module" system calls.
Add or update the following rules to "/etc/audit/rules.d/audit.rules":

```text
-a always,exit -F arch=b32 -S init_module,finit_module -F auid>=1000 -F auid!=4294967295 -k moduleload
-a always,exit -F arch=b64 -S init_module,finit_module -F auid>=1000 -F auid!=4294967295 -k moduleload
```

To reload the rules file, restart the audit daemon:

```text
sudo systemctl restart auditd.service
```

or issue the following command:

```text
sudo augenrules --load
```

## 1.143 SLES-15-030550 The SUSE operating system must generate audit records for all uses of the su command. (Manual)

Level: CAT II

Configure the SUSE operating system to generate an audit record for all uses of the
"su" command.
Add or update the following rules in the "/etc/audit/rules.d/audit.rules" file:

```text
-a always,exit -F path=/usr/bin/su -F perm=x -F auid>=1000 -F auid!=4294967295 -k privileged-priv_change
```

To reload the rules file, restart the audit daemon

```text
sudo systemctl restart auditd.service
```

or issue the following command:

```text
sudo augenrules --load
```

## 1.144 SLES-15-030560 The SUSE operating system must generate audit records for all uses of the sudo command. (Manual)

Level: CAT III

Configure the SUSE operating system to generate an audit record for all uses of the
"sudo" command.
Add or update the following rules in the "/etc/audit/rules.d/audit.rules" file:

```text
-a always,exit -F path=/usr/bin/sudo -F perm=x -F auid>=1000 -F auid!=4294967295 -k privileged-sudo
```

To reload the rules file, restart the audit daemon

```text
sudo systemctl restart auditd.service
```

or issue the following command:

```text
sudo augenrules --load
```

## 1.145 SLES-15-030570 The Information System Security Officer (ISSO) and System Administrator (SA), at a minimum, must be alerted of a SUSE operating system audit processing failure event. (Manual)

Level: CAT II

Configure the auditd service to notify the administrators in the event of a SUSE
operating system audit processing failure.
Edit the following line in "/etc/audit/auditd.conf" to ensure that administrators are notified
via email for those situations:

```text
action_mail_acct = root
```

## 1.146 SLES-15-030580 The Information System Security Officer (ISSO) and System Administrator (SA), at a minimum, must have mail aliases to be notified of a SUSE operating system audit processing failure. (Manual)

Level: CAT II

Configure the auditd service to notify the administrators in the event of a SUSE
operating system audit processing failure.
Configure an alias value for the postmaster with the following command:

```text
sudo sh -c 'echo "postmaster: root" >> /etc/aliases'
```

Configure an alias for root that forwards to a monitored email address with the following
command:

```text
sudo sh -c 'echo "root: box@server.mil" >> /etc/aliases'
```

The following command must be run to implement changes to the /etc/aliases file:

```text
sudo newaliases
```

## 1.147 SLES-15-030590 The SUSE operating system audit system must take appropriate action when the audit storage volume is full. (Manual)

Level: CAT II

Configure the SUSE operating system to shut down by default upon audit failure (unless
availability is an overriding concern).
Add or update the following line (depending on configuration "disk_full_action" can be
set to "SYSLOG", "SINGLE", or "HALT" depending on configuration) in
"/etc/audit/auditd.conf" file:

```text
disk_full_action = HALT
```

## 1.148 SLES-15-030600 The SUSE operating system must protect audit rules from unauthorized modification. (Manual)

Level: CAT II

Configure the SUSE operating system to protect audit rules from unauthorized
modification.
Add or update the following rules in "/etc/permissions.local":

```text
/var/log/audit root:root 600
/var/log/audit/audit.log root:root 600
/etc/audit/audit.rules root:root 640
/etc/audit/rules.d/audit.rules root:root 640
```

Set the correct permissions with the following command:

```text
sudo chkstat --set /etc/permissions.local
```

## 1.149 SLES-15-030620 The SUSE operating system audit tools must have the proper permissions configured to protect against unauthorized access. (Manual)

Level: CAT II

Configure the SUSE operating system audit tools to have proper permissions set in the
permissions profile to protect from unauthorized access.
Edit the file "/etc/permissions.local" and insert the following text:

```text
/usr/sbin/audispd root:root 0750
/usr/sbin/auditctl root:root 0750
/usr/sbin/auditd root:root 0750
/usr/sbin/ausearch root:root 0755
/usr/sbin/aureport root:root 0755
/usr/sbin/autrace root:root 0750
/usr/sbin/augenrules root:root 0750
```

Set the correct permissions with the following command:

```text
sudo chkstat --set /etc/permissions.local
```

## 1.150 SLES-15-030630 The SUSE operating system file integrity tool must be configured to protect the integrity of the audit tools. (Manual)

Level: CAT II

Configure the SUSE operating system file integrity tool to protect the integrity of the
audit tools.
Add or update the following lines to "/etc/aide.conf" to protect the integrity of the audit
tools:

```text
# audit tools
/usr/sbin/auditctl p+i+n+u+g+s+b+acl+selinux+xattrs+sha512
/usr/sbin/auditd p+i+n+u+g+s+b+acl+selinux+xattrs+sha512
/usr/sbin/ausearch p+i+n+u+g+s+b+acl+selinux+xattrs+sha512 /usr/sbin/aureport p+i+n+u+g+s+b+acl+selinux+xattrs+sha512
/usr/sbin/autrace p+i+n+u+g+s+b+acl+selinux+xattrs+sha512
/usr/sbin/audispd p+i+n+u+g+s+b+acl+selinux+xattrs+sha512 /usr/sbin/augenrules p+i+n+u+g+s+b+acl+selinux+xattrs+sha512
```

## 1.151 SLES-15-030640 The SUSE operating system must generate audit records for all uses of the privileged functions. (Manual)

Level: CAT III

Configure the SUSE operating system to generate an audit record for any privileged use
of the "execve" system call.
Add or update the following rules in "/etc/audit/rules.d/audit.rules":

```text
-a always,exit -F arch=b32 -S execve -C uid!=euid -F euid=0 -k setuid
-a always,exit -F arch=b64 -S execve -C uid!=euid -F euid=0 -k setuid
-a always,exit -F arch=b32 -S execve -C gid!=egid -F egid=0 -k setgid
-a always,exit -F arch=b64 -S execve -C gid!=egid -F egid=0 -k setgid
```

To reload the rules file, restart the audit daemon:

```text
sudo systemctl restart auditd.service
```

or issue the following command:

```text
sudo augenrules --load
```

## 1.152 SLES-15-030650 The SUSE operating system must have the auditing package installed. (Manual)

Level: CAT II

The SUSE operating system auditd package must be installed on the system. If it is not
installed, use the following command to install it:

```text
sudo zypper in audit
```

## 1.153 SLES-15-030670 The audit-audispd-plugins must be installed on the SUSE operating system. (Manual)

Level: CAT II

Install the "audit-audispd-plugins" package on the SUSE operating system by running
the following command:

```text
sudo zypper install audit-audispd-plugins
```

## 1.154 SLES-15-030680 The SUSE operating system audit event multiplexor must be configured to use Kerberos. (Manual)

Level: CAT III

Configure the SUSE operating system audit event multiplexor to use Kerberos by
editing the "/etc/audit/audisp-remote.conf" file.
Edit or add the following line to match the text below:

```text
transport = krb5
```

## 1.155 SLES-15-030660 The SUSE operating system must allocate audit record storage capacity to store at least one week of audit records when audit records are not immediately sent to a central audit record storage facility. (Manual)

Level: CAT II

Allocate enough storage capacity for at least one week of SUSE operating system audit
records when audit records are not immediately sent to a central audit record storage
facility.
If audit records are stored on a partition made specifically for audit records, use the
"YaST2 - Partitioner" program (installation and configuration tool for Linux) to resize the
partition with sufficient space to contain one week of audit records.
If audit records are not stored on a partition made specifically for audit records, a new
partition with sufficient amount of space will need be to be created. The new partition
can be created using the "YaST2 - Partitioner" program on the system.

## 1.156 SLES-15-030690 Audispd must off-load audit records onto a different system or media from the SUSE operating system being audited. (Manual)

Level: CAT III

Configure the SUSE operating system "/etc/audit/audisp-remote.conf" file to off-load
audit records onto a different system or media by adding or editing the following line
with the correct IP address:

```text
remote_server = [IP ADDRESS]
```

## 1.157 SLES-15-030700 The SUSE operating system auditd service must notify the System Administrator (SA) and Information System Security Officer (ISSO) immediately when audit storage capacity is 75 percent full. (Manual)

Level: CAT II

Check the system configuration to determine the partition to which the audit records are
written:

```text
sudo grep -iw log_file /etc/audit/auditd.conf
```

Determine the size of the partition to which audit records are written (e.g.,
"/var/log/audit/"):

```text
df -h /var/log/audit/
```

Set the value of the "space_left" keyword in "/etc/audit/auditd.conf" to 25 percent of the
partition size.

## 1.158 SLES-15-030760 The SUSE operating system must generate audit records for the /run/utmp file. (Manual)

Level: CAT II

Configure the SUSE operating system to generate an audit record for the "/run/utmp"
file.
Add or update the following rules to "/etc/audit/rules.d/audit.rules":

```text
-w /run/utmp -p wa -k login_mod
```

To reload the rules file, restart the audit daemon

```text
sudo systemctl restart auditd.service
```

or issue the following command:

```text
sudo augenrules --load
```

## 1.159 SLES-15-030740 The SUSE operating system must generate audit records for all uses of the unlink, unlinkat, rename, renameat, and rmdir system calls. (Manual)

Level: CAT II

Configure the SUSE operating system to generate an audit record for all uses of the
"unlink", "unlinkat", "rename", "renameat", and "rmdir" system calls.
Add or update the following rules to "/etc/audit/rules.d/audit.rules":

```text
-a always,exit -F arch=b32 -S unlink,unlinkat,rename,renameat,rmdir -F
auid>=1000 -F auid!=4294967295 -k perm_mod
-a always,exit -F arch=b64 -S unlink,unlinkat,rename,renameat,rmdir -F
auid>=1000 -F auid!=4294967295 -k perm_mod
```

To reload the rules file, restart the audit daemon:

```text
sudo systemctl restart auditd.service
```

or issue the following command:

```text
sudo augenrules --load
```

## 1.160 SLES-15-030770 The SUSE operating system must generate audit records for the /var/log/wtmp file. (Manual)

Level: CAT II

Configure the SUSE operating system to generate an audit record for the
"/var/log/wtmp" file.
Add or update the following rules to "/etc/audit/rules.d/audit.rules":

```text
-w /var/log/wtmp -p wa -k login_mod
```

To reload the rules file, restart the audit daemon

```text
sudo systemctl restart auditd.service
```

or issue the following command:

```text
sudo augenrules --load
```

## 1.161 SLES-15-030780 The SUSE operating system must generate audit records for the /var/log/btmp file. (Manual)

Level: CAT II

Configure the SUSE operating system to generate an audit record for the
"/var/log/btmp" file.
Add or update the following rules to "/etc/audit/rules.d/audit.rules":

```text
-w /var/log/btmp -p wa -k login_mod
```

To reload the rules file, restart the audit daemon

```text
sudo systemctl restart auditd.service
```

or issue the following command:

```text
sudo augenrules --load
```

## 1.162 SLES-15-030790 The SUSE operating system must off-load audit records onto a different system or media from the system being audited. (Manual)

Level: CAT II

Configure the SUSE operating system to take the appropriate action if it cannot off-load
audit records to a different system or storage media from the system being audited due
to a network failure.
Uncomment the "network_failure_action" option in "/etc/audit/audisp-remote.conf" and
set it to "syslog", "single", or "halt". See the example below:

```text
network_failure_action = syslog
```

## 1.163 SLES-15-030800 Audispd must take appropriate action when the SUSE operating system audit storage is full. (Manual)

Level: CAT II

Configure the SUSE operating system to take the appropriate action if the audit storage
is full.
Add, edit, or uncomment the "disk_full_action" option in "/etc/audit/audisp-remote.conf".
Set it to "syslog", "single" or "halt" as in the example below:

```text
disk_full_action = syslog
```

## 1.164 SLES-15-030810 The SUSE operating system must use a separate file system for the system audit data path. (Manual)

Level: CAT III

Migrate the SUSE operating system audit data path onto a separate file system.

## 1.165 SLES-15-030820 The SUSE operating system must not disable syscall auditing. (Manual)

Level: CAT II

Remove the "-a task,never" rule from the /etc/audit/rules.d/audit.rules file.
The audit daemon must be restarted for the changes to take effect.

```text
sudo systemctl restart auditd.service
```

## 1.166 SLES-15-040000 The SUSE operating system must enforce a delay of at least four seconds between logon prompts following a failed logon attempt. (Manual)

Level: CAT II

Configure the SUSE operating system to enforce a delay of at least four seconds
between logon prompts following a failed logon attempt.
Add or update the following variable in "/etc/login.defs" to match the line below
("FAIL_DELAY" must have a value of "4" or higher):

```text
FAIL_DELAY 4
```

## 1.167 SLES-15-040010 The SUSE operating system must enforce a delay of at least four seconds between logon prompts following a failed logon attempt. (Manual)

Level: CAT II

Configure the SUSE operating system to enforce a delay of at least four seconds
between logon prompts following a failed logon attempt.
Edit the file "/etc/pam.d/common-auth".
Add a parameter "pam_faildelay" and set it to:
delay is in micro seconds

```text
auth required pam_faildelay.so delay=4000000
```

## 1.168 SLES-15-040020 There must be no .shosts files on the SUSE operating system. (Manual)

Level: CAT I

Remove any ".shosts" files found on the SUSE operating system.

```text
sudo rm /[path]/[to]/[file]/.shosts
```

## 1.169 SLES-15-040030 There must be no shosts.equiv files on the SUSE operating system. (Manual)

Level: CAT I

Remove any "shosts.equiv" files found on the SUSE operating system.

```text
sudo rm /[path]/[to]/[file]/shosts.equiv
```

## 1.170 SLES-15-040040 The SUSE operating system file integrity tool must be configured to verify Access Control Lists (ACLs). (Manual)

Level: CAT III

Configure the SUSE operating system file integrity tool to check file and directory ACLs.
If AIDE is installed, ensure the "acl" rule is present on all file and directory selection
lists.

## 1.171 SLES-15-040050 The SUSE operating system file integrity tool must be configured to verify extended attributes. (Manual)

Level: CAT III

Configure the SUSE operating system file integrity tool to check file and directory
extended attributes.
If AIDE is installed, ensure the "xattrs" rule is present on all file and directory selection
lists.

## 1.172 SLES-15-040060 The SUSE operating system must disable the x86 Ctrl-Alt-Delete key sequence. (Manual)

Level: CAT I

Configure the system to disable the Ctrl-Alt-Delete sequence for the command line with
the following commands:

```text
sudo systemctl disable ctrl-alt-del.target
sudo systemctl mask ctrl-alt-del.target
```

And reload the daemon to take effect

```text
sudo systemctl daemon-reload
```

## 1.173 SLES-15-040061 The SUSE operating system must disable the x86 Ctrl-Alt-Delete key sequence for Graphical User Interfaces. (Manual)

Level: CAT I

Configure the system to disable the Ctrl-Alt-Delete sequence for the
graphical user interface.
Create a database to contain the system-wide setting (if it does not
already exist) with the following steps:
1. Create a user profile and with the listed content:

```text
/etc/dconf/profile/user
user-db:user
system-db:local
```

2. Create the following directories:

```text
sudo mkdir -p /etc/dconf/db/local.d/
sudo mkdir -p /etc/dconf/db/local.d/locks/
```

3. Add the following files with the listed content:

```text
/etc/dconf/db/local.d/01-fips-settings
[org/gnome/settings-daemon/plugins/media-keys]
logout=['']
/etc/dconf/db/local.d/locks/01-fips-locks
/org/gnome/settings-daemon/plugins/media-keys/logout
```

4. Update the dconf database:

```text
sudo dconf update
```

## 1.174 SLES-15-040062 The SUSE operating system must disable the systemd Ctrl-Alt-Delete burst key sequence. (Manual)

Level: CAT I

Configure the system to disable the CtrlAltDelBurstAction by added or modifying the
following line in the "/etc/systemd/system.conf" configuration file:

```text
CtrlAltDelBurstAction=none
```

Reload the daemon for this change to take effect

```text
sudo systemctl daemon-reload
```

## 1.175 SLES-15-040070 All SUSE operating system local interactive users must have a home directory assigned in the /etc/passwd file. (Manual)

Level: CAT II

Assign home directories to all SUSE operating system local interactive users that
currently do not have a home directory assigned.
Assign a home directory to users via the usermod command:

```text
sudo usermod -d /home/smithj smithj
```

## 1.176 SLES-15-040080 All SUSE operating system local interactive user home directories defined in the /etc/passwd file must exist. (Manual)

Level: CAT II

Create home directories to all SUSE operating system local interactive users that
currently do not have a home directory assigned. Use the following commands to create
the user home directory assigned in "/etc/ passwd":
Note: The example will be for the user smithj, who has a home directory of
"/home/smithj", a UID of "smithj", and a Group Identifier (GID) of "users assigned" in
"/etc/passwd".

```text
sudo mkdir /home/smithj
sudo chown smithj /home/smithj
sudo chgrp users /home/smithj
sudo chmod 0750 /home/smithj
```

## 1.177 SLES-15-040090 All SUSE operating system local interactive user home directories must have mode 0750 or less permissive. (Manual)

Level: CAT II

Change the mode of SUSE operating system local interactive user's home directories to
"0750". To change the mode of a local interactive user's home directory, use the
following command:
Note: The example will be for the user "smithj".

```text
sudo chmod 0750 /home/smithj
```

## 1.178 SLES-15-040100 All SUSE operating system local interactive user home directories must be group-owned by the home directory owner's primary group. (Manual)

Level: CAT II

Change the group owner of a SUSE operating system local interactive user's home
directory to the group found in "/etc/passwd". To change the group owner of a local
interactive user's home directory, use the following command:
Note: The example will be for the user "smithj", who has a home directory of
"/home/smithj", and has a primary group of users.

```text
sudo chgrp users /home/smithj
```

## 1.179 SLES-15-040110 All SUSE operating system local initialization files must have mode 0740 or less permissive. (Manual)

Level: CAT II

Set the mode of SUSE operating system local initialization files to "0740" with the
following command:
Note: The example will be for the smithj user, who has a home directory of
"/home/smithj".

```text
sudo chmod 0740 /home/smithj/.<INIT_FILE>
```

## 1.180 SLES-15-040120 All SUSE operating system local interactive user initialization files executable search paths must contain only paths that resolve to the users home directory. (Manual)

Level: CAT II

Edit the SUSE operating system local interactive user initialization files to change any
PATH variable statements for executables that reference directories other than their
home directory. If a local interactive user requires path variables to reference a directory
owned by the application, it must be documented with the ISSO.

## 1.181 SLES-15-040130 All SUSE operating system local initialization files must not execute world-writable programs. (Manual)

Level: CAT II

Remove the references to these files in the local initialization scripts or remove the
world-writable permission of files referenced by SUSE operating system local
initialization scripts with the following command:

```text
sudo chmod 0755 <file>
```

## 1.182 SLES-15-040140 SUSE operating system file systems that contain user home directories must be mounted to prevent files with the setuid and setgid bit set from being executed. (Manual)

Level: CAT II

Configure the SUSE operating system "/etc/fstab" file to use the "nosuid" option on file
systems that contain user home directories for interactive users.
Re-mount the filesystems.

```text
sudo mount -o remount /home
```

## 1.183 SLES-15-040150 SUSE operating system file systems that are used with removable media must be mounted to prevent files with the setuid and setgid bit set from being executed. (Manual)

Level: CAT II

Configure the SUSE operating system "/etc/fstab" file to use the "nosuid" option on file
systems that are associated with removable media.

## 1.184 SLES-15-040160 SUSE operating system file systems that are being imported via Network File System (NFS) must be mounted to prevent files with the setuid and setgid bit set from being executed. (Manual)

Level: CAT II

Configure the SUSE operating system "/etc/fstab" file to use the "nosuid" option on file
systems that are being exported via NFS.

## 1.185 SLES-15-040170 SUSE operating system file systems that are being imported via Network File System (NFS) must be mounted to prevent binary files from being executed. (Manual)

Level: CAT II

Configure the SUSE operating system "/etc/fstab" file to use the "noexec" option on file
systems that are being exported via NFS.

## 1.186 SLES-15-040180 All SUSE operating system world-writable directories must be group-owned by root, sys, bin, or an application group. (Manual)

Level: CAT II

Change the group of the SUSE operating system world-writable directories to root with
the following command:

```text
sudo chgrp root <directory>
```

## 1.187 SLES-15-040190 SUSE operating system kernel core dumps must be disabled unless needed. (Manual)

Level: CAT II

If SUSE operating system kernel core dumps are not required, disable the "kdump"
service with the following command:

```text
sudo systemctl disable kdump.service
```

If kernel core dumps are required, document the need with the ISSO.

## 1.188 SLES-15-040200 A separate file system must be used for SUSE operating system user home directories (such as /home or an equivalent). (Manual)

Level: CAT III

Create a separate file system/partition for SUSE operating system non-privileged local
interactive user home directories.
Migrate the non-privileged local interactive user home directories onto the separate file
system/partition.

## 1.189 SLES-15-040210 The SUSE operating system must use a separate file system for /var. (Manual)

Level: CAT III

Create a separate file system/partition on the SUSE operating system for "/var".
Migrate "/var" onto the separate file system/partition.

## 1.190 SLES-15-040220 The SUSE operating system must be configured to not overwrite Pluggable Authentication Modules (PAM) configuration on package changes. (Manual)

Level: CAT II

Copy the PAM configuration files to their static locations and remove the SUSE
operating system soft links for the PAM configuration files with the following command:

```text
sudo sh -c 'for X in /etc/pam.d/common-*-pc; do cp -ivp --remove-destination $X ${X:0:-3}; done'
```

Additional information on the configuration of multifactor authentication on the SUSE
operating system can be found at https://www.suse.com/communities/blog/configuring-
smart-card-authentication-suse-linux-enterprise/.

## 1.191 SLES-15-040230 The SUSE operating system SSH daemon must be configured to not allow authentication using known hosts authentication. (Manual)

Level: CAT II

Configure the SUSE operating system SSH daemon to not allow authentication using
"known hosts" authentication.
Add the following line in "/etc/ssh/sshd_config", or uncomment the line and set the value
to "yes":

```text
IgnoreUserKnownHosts yes
```

## 1.192 SLES-15-040240 The SUSE operating system SSH daemon public host key files must have mode 0644 or less permissive. (Manual)

Level: CAT II

Configure the SUSE operating system SSH daemon public host key files have mode
"0644" or less permissive.
Note: SSH public key files may be found in other directories on the system depending
on the installation.
Change the mode of public host key files under "/etc/ssh" to "0644" with the following
command:

```text
sudo chmod 0644 /etc/ssh/ssh_host*key.pub
```

## 1.193 SLES-15-040250 The SUSE operating system SSH daemon private host key files must have mode 0640 or less permissive. (Manual)

Level: CAT II

Configure the mode of the SUSE operating system SSH daemon private host key files
under "/etc/ssh" to "0640" with the following command:

```text
sudo chmod 0640 /etc/ssh/ssh_host*key
```

## 1.194 SLES-15-040260 The SUSE operating system SSH daemon must perform strict mode checking of home directory configuration files. (Manual)

Level: CAT II

Configure the SUSE operating system SSH daemon performs strict mode checking of
home directory configuration files.
Uncomment the "StrictModes" keyword in "/etc/ssh/sshd_config" and set the value to
"yes":

```text
StrictModes yes
```

## 1.195 SLES-15-040290 The SUSE operating system SSH daemon must disable forwarded remote X connections for interactive users, unless to fulfill documented and validated mission requirements. (Manual)

Level: CAT II

Configure the SUSE operating system SSH daemon to disable forwarded X connections
for interactive users.
Edit the "/etc/ssh/sshd_config" file to uncomment or add the line for the
"X11Forwarding" keyword and set its value to "no" (this file may be named differently or
be in a different location if using a version of SSH that is provided by a third-party
vendor):

```text
X11Forwarding no
```

## 1.196 SLES-15-040300 The SUSE operating system must not forward Internet Protocol version 4 (IPv4) source-routed packets. (Manual)

Level: CAT II

Configure the SUSE operating system to disable IPv4 source routing by running the
following command as an administrator:

```text
sudo sysctl -w net.ipv4.conf.all.accept_source_route=0
```

If "0" is not the system's default value, add or update the following line in
"/etc/sysctl.d/99-stig.conf":

```text
sudo sh -c 'echo "net.ipv4.conf.all.accept_source_route=0" >> /etc/sysctl.d/99-stig.conf'
sudo sysctl --system
```

## 1.197 SLES-15-040310 The SUSE operating system must not forward Internet Protocol version 6 (IPv6) source-routed packets. (Manual)

Level: CAT II

Configure the SUSE operating system to disable IPv6 source routing by running the
following command as an administrator:

```text
sudo sysctl -w net.ipv6.conf.all.accept_source_route=0
```

If "0" is not the system's default value, add or update the following line in
"/etc/sysctl.d/99-stig.conf":

```text
sudo sh -c 'echo "net.ipv6.conf.all.accept_source_route=0" >> /etc/sysctl.d/99-stig.conf'
sudo sysctl --system
```

## 1.198 SLES-15-040320 The SUSE operating system must not forward Internet Protocol version 4 (IPv4) source-routed packets by default. (Manual)

Level: CAT II

Configure the SUSE operating system to disable IPv4 default source routing by running
the following command as an administrator:

```text
sudo sysctl -w net.ipv4.conf.default.accept_source_route=0
```

If "0" is not the system's default value, add or update the following line in
"/etc/sysctl.d/99-stig.conf":

```text
sudo sh -c 'echo "net.ipv4.conf.default.accept_source_route=0" >> /etc/sysctl.d/99-stig.conf'
sudo sysctl --system
```

## 1.199 SLES-15-040321 The SUSE operating system must not forward Internet Protocol version 6 (IPv6) source-routed packets by default. (Manual)

Level: CAT II

Configure the SUSE operating system to disable IPv6 default source routing by running
the following command as an administrator:

```text
sudo sysctl -w net.ipv6.conf.default.accept_source_route=0
```

If "0" is not the system's default value, add or update the following line in
"/etc/sysctl.d/99-stig.conf":

```text
sudo sh -c 'echo "net.ipv6.conf.default.accept_source_route=0" >> /etc/sysctl.d/99-stig.conf'
sudo sysctl --system
```

## 1.200 SLES-15-040330 The SUSE operating system must prevent Internet Protocol version 4 (IPv4) Internet Control Message Protocol (ICMP) redirect messages from being accepted. (Manual)

Level: CAT II

Configure the SUSE operating system to not accept IPv4 ICMP redirect messages by
running the following command as an administrator:

```text
sudo sysctl -w net.ipv4.conf.all.accept_redirects=0
```

If "0" is not the system's default value, add or update the following line in
"/etc/sysctl.d/99-stig.conf":

```text
sudo sh -c 'echo "net.ipv4.conf.all.accept_redirects=0" >> /etc/sysctl.d/99-stig.conf'
sudo sysctl --system
```

## 1.201 SLES-15-040340 The SUSE operating system must not allow interfaces to accept Internet Protocol version 4 (IPv4) Internet Control Message Protocol (ICMP) redirect messages by default. (Manual)

Level: CAT II

Configure the SUSE operating system to not accept IPv4 ICMP redirect messages by
default by running the following command as an administrator:

```text
sudo sysctl -w net.ipv4.conf.default.accept_redirects=0
```

If "0" is not the system's default value, add or update the following line in
"/etc/sysctl.d/99-stig.conf":

```text
sudo sh -c 'echo "net.ipv4.conf.default.accept_redirects=0" >> /etc/sysctl.d/99-stig.conf'
sudo sysctl --system
```

## 1.202 SLES-15-040341 The SUSE operating system must prevent Internet Protocol version 6 (IPv6) Internet Control Message Protocol (ICMP) redirect messages from being accepted. (Manual)

Level: CAT II

Configure the SUSE operating system to not accept IPv6 ICMP redirect messages by
running the following command as an administrator:

```text
sudo sysctl -w net.ipv6.conf.all.accept_redirects=0
```

If "0" is not the system's default value, add or update the following line in
"/etc/sysctl.d/99-stig.conf":

```text
sudo sh -c 'echo "net.ipv6.conf.all.accept_redirects=0" >> /etc/sysctl.d/99-stig.conf'
sudo sysctl --system
```

## 1.203 SLES-15-040350 The SUSE operating system must not allow interfaces to accept Internet Protocol version 6 (IPv6) Internet Control Message Protocol (ICMP) redirect messages by default. (Manual)

Level: CAT II

Configure the SUSE operating system to not accept IPv6 ICMP redirect messages by
default by running the following command as an administrator:

```text
sudo sysctl -w net.ipv6.conf.default.accept_redirects=0
```

If "0" is not the system's default value, add or update the following line in
"/etc/sysctl.d/99-stig.conf":

```text
sudo sh -c 'echo "net.ipv6.conf.default.accept_redirects=0" >> /etc/sysctl.d/99-stig.conf'
sudo sysctl --system
```

## 1.204 SLES-15-040360 The SUSE operating system must not allow interfaces to send Internet Protocol version 4 (IPv4) Internet Control Message Protocol (ICMP) redirect messages by default. (Manual)

Level: CAT II

Configure the SUSE operating system to not allow interfaces to perform IPv4 ICMP
redirects by default by running the following command as an administrator:

```text
sudo sysctl -w net.ipv4.conf.default.send_redirects=0
```

If "0" is not the system's default value, add or update the following line in
"/etc/sysctl.d/99-stig.conf":

```text
sudo sh -c 'echo "net.ipv4.conf.default.send_redirects=0" >> /etc/sysctl.d/99-stig.conf'
sudo sysctl --system
```

## 1.205 SLES-15-040370 The SUSE operating system must not send Internet Protocol version 4 (IPv4) Internet Control Message Protocol (ICMP) redirects. (Manual)

Level: CAT II

Configure the SUSE operating system to not allow interfaces to perform IPv4 ICMP
redirects by running the following command as an administrator:

```text
sudo sysctl -w net.ipv4.conf.all.send_redirects=0
```

If "0" is not the system's default value, add or update the following line in
"/etc/sysctl.d/99-stig.conf":

```text
sudo sh -c 'echo "net.ipv4.conf.all.send_redirects=0" >> /etc/sysctl.d/99-stig.conf'
sudo sysctl --system
```

## 1.206 SLES-15-040380 The SUSE operating system must not be performing Internet Protocol version 4 (IPv4) packet forwarding unless the system is a router. (Manual)

Level: CAT II

Configure the SUSE operating system to not performing IPv4 packet forwarding by
running the following command as an administrator:

```text
sudo sysctl -w net.ipv4.ip_forward=0
```

If "0" is not the system's default value, add or update the following line in
"/etc/sysctl.d/99-stig.conf":

```text
sudo sh -c 'echo "net.ipv4.ip_forward=0" >> /etc/sysctl.d/99-stig.conf'
sudo sysctl --system
```

## 1.207 SLES-15-040381 The SUSE operating system must not be performing Internet Protocol version 6 (IPv6) packet forwarding unless the system is a router. (Manual)

Level: CAT II

Configure the SUSE operating system to not performing IPv6 packet forwarding by
running the following command as an administrator:

```text
sudo sysctl -w net.ipv6.conf.all.forwarding=0
```

If "0" is not the system's default value, add or update the following line in
"/etc/sysctl.d/99-stig.conf":

```text
sudo sh -c 'echo "net.ipv6.conf.all.forwarding=0" >> /etc/sysctl.d/99-stig.conf'
sudo sysctl --system
```

## 1.208 SLES-15-040382 The SUSE operating system must not be performing Internet Protocol version 6 (IPv6) packet forwarding by default unless the system is a router. (Manual)

Level: CAT II

Configure the SUSE operating system to not performing IPv6 packet forwarding by
default by running the following command as an administrator:

```text
sudo sysctl -w net.ipv6.conf.default.forwarding=0
```

If "0" is not the system's default value, add or update the following line in
"/etc/sysctl.d/99-stig.conf":

```text
sudo sh -c 'echo "net.ipv6.conf.default.forwarding=0" >> /etc/sysctl.d/99-stig.conf'
sudo sysctl --system
```

## 1.209 SLES-15-040390 The SUSE operating system must not have network interfaces in promiscuous mode unless approved and documented. (Manual)

Level: CAT II

Configure the SUSE operating system network interfaces to turn off promiscuous mode
unless approved by the ISSO and documented.
Set the promiscuous mode of an interface to off with the following command:

```text
sudo ip link set dev <devicename> promisc off
```

## 1.210 SLES-15-040400 All SUSE operating system files and directories must have a valid owner. (Manual)

Level: CAT II

Either remove all files and directories from the SUSE operating system that do not have
a valid user, or assign a valid user to all unowned files and directories on the system
with the "chown" command:

```text
sudo chown <user> <file>
```

## 1.211 SLES-15-040410 All SUSE operating system files and directories must have a valid group owner. (Manual)

Level: CAT II

Either remove all files and directories from the SUSE operating system that do not have
a valid group, or assign a valid group to all files and directories on the system with the
"chgrp" command:

```text
sudo chgrp <group> <file>
```

## 1.212 SLES-15-040420 The SUSE operating system default permissions must be defined in such a way that all authenticated users can only read and modify their own files. (Manual)

Level: CAT II

Configure the SUSE operating system to define the default permissions for all
authenticated users in such a way that the users can only read and modify their own
files.
Add or edit the "UMASK" parameter in the "/etc/login.defs" file to match the example
below:

```text
UMASK 077
```

## 1.213 SLES-15-040430 The SUSE operating system must not allow unattended or automatic logon via the graphical user interface (GUI). (Manual)

Level: CAT I

Note: If a graphical user interface is not installed, this requirement is Not Applicable.
Configure the SUSE operating system GUI to not allow unattended or automatic logon
to the system.
Add or edit the following lines in the "/etc/sysconfig/displaymanager"
configuration file:

```text
DISPLAYMANAGER_AUTOLOGIN=""
DISPLAYMANAGER_PASSWORD_LESS_LOGIN="no"
```

## 1.214 SLES-15-040440 The SUSE operating system must not allow unattended or automatic logon via SSH. (Manual)

Level: CAT I

Configure the SUSE operating system disables unattended or automatic logon via SSH.
Add or edit the following lines in the "/etc/ssh/sshd_config" file:

```text
PermitEmptyPasswords no
PermitUserEnvironment no
```

## 1.215 SLES-15-040450 The SUSE operating system SSH server must be configured to use only FIPS-validated key exchange algorithms. (Manual)

Level: CAT II

Configure the SSH server to use only FIPS-validated key exchange algorithms by
adding or modifying the following line in "/etc/ssh/sshd_config":

```text
KexAlgorithms ecdh-sha2-nistp256,ecdh-sha2-nistp384,ecdh-sha2-nistp521,diffie-hellman-group-exchange-sha256
```

Restart the "sshd" service for changes to take effect:

```text
$ sudo systemctl restart sshd
```
