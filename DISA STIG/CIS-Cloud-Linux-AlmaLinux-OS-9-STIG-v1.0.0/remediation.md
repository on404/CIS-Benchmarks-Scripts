# Remediation steps - CIS Cloud Linux AlmaLinux OS 9 STIG Benchmark v1.0.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 ALMA-09-001010 AlmaLinux OS 9 must limit the number of concurrent sessions to ten for all accounts and/or account types.

Level: CAT III

Configure AlmaLinux OS 9 to limit the number of concurrent sessions to "10" for all
accounts and/or account types.
Add the following line to the top of the /etc/security/limits.conf or in a ".conf" file defined
in /etc/security/limits.d/:
• hard maxlogins 10

## 1.2 ALMA-09-001120 AlmaLinux OS 9 must automatically lock graphical user sessions after 15 minutes of inactivity.

Level: CAT II

Configure AlmaLinux OS 9 to initiate a screensaver after a 10-minute period of inactivity
for graphical user interfaces.
Create a database to contain the systemwide screensaver settings (if it does not
already exist) with the following command:

```text
$ touch /etc/dconf/db/local.d/00-screensaver
```

Edit /etc/dconf/db/local.d/00-screensaver and add or update the following lines:

```text
[org/gnome/desktop/session]
# Set the lock time out to 600 seconds before the session is considered idle idle-delay=uint32 600
```

Update the system databases:

```text
$ dconf update
```

## 1.3 ALMA-09-001230 AlmaLinux OS 9 must conceal, via the session lock, information previously visible on the display with a publicly viewable image.

Level: CAT II

Configure AlmaLinux OS 9 to prevent a user from overriding the picture-uri setting for
graphical user interfaces.
First, in the file "/etc/dconf/db/local.d/00-security-settings" add or update the following
lines:
[org/gnome/desktop/screensaver] picture-uri=''
Then, prevent user modification by adding the following line to
"/etc/dconf/db/local.d/locks/00-security-settings-lock":
/org/gnome/desktop/screensaver/picture-uri
Update the dconf system databases:

```text
$ dconf update
```

## 1.4 ALMA-09-001340 AlmaLinux OS 9 must prevent a user from overriding the session idle-delay setting for the graphical user interface.

Level: CAT II

Configure AlmaLinux OS 9 to prevent a user from overriding settings for graphical user
interfaces.
Create a database to contain the systemwide screensaver settings (if it does not
already exist) with the following command:
Note: The example below is using the database "local" for the system, so if the system
is using another database in "/etc/dconf/profile/user", the file should be created under
the appropriate subdirectory.

```text
$ touch /etc/dconf/db/local.d/locks/session
```

Add the following setting to prevent nonprivileged users from modifying it:
/org/gnome/desktop/session/idle-delay
Update the system databases:

```text
$ dconf update
```

## 1.5 ALMA-09-001450 AlmaLinux OS 9 must initiate a session lock for graphical user interfaces when the screensaver is activated.

Level: CAT II

Configure AlmaLinux OS 9 to initiate a session lock for graphical user interfaces when a
screensaver is activated.
Create a database to contain the systemwide screensaver settings (if it does not
already exist) with the following command:
Note: The example below is using the database "local" for the system, so if the system
is using another database in "/etc/dconf/profile/user", the file should be created under
the appropriate subdirectory.

```text
$ touch /etc/dconf/db/local.d/00-screensaver
```

[org/gnome/desktop/screensaver] lock-delay=uint32 5
The "uint32" must be included along with the integer key values as shown.
Update the system databases:

```text
$ dconf update
```

## 1.6 ALMA-09-001560 AlmaLinux OS 9 must prevent a user from overriding the session lock-delay setting for the graphical user interface.

Level: CAT II

Configure AlmaLinux OS 9 to prevent a user from overriding settings for graphical user
interfaces.
Create a database to contain the systemwide screensaver settings (if it does not
already exist) with the following command:
Note: The example below is using the database "local" for the system, so if the system
is using another database in "/etc/dconf/profile/user", the file should be created under
the appropriate subdirectory.

```text
$ touch /etc/dconf/db/local.d/locks/session
```

Add the following setting to prevent nonprivileged users from modifying it:
/org/gnome/desktop/screensaver/lock-delay
Update the system databases:

```text
$ dconf update
```

## 1.7 ALMA-09-001890 AlmaLinux OS 9 must automatically exit interactive command shell user sessions after 10 minutes of inactivity.

Level: CAT II

Configure AlmaLinux OS 9 to exit interactive command shell user sessions after 10
minutes of inactivity using the following command:
echo "declare -xr TMOUT=600" \> /etc/profile.d/tmout.sh

## 1.8 ALMA-09-002000 AlmaLinux OS 9 must be able to directly initiate a session lock for all connection types using smart card when the smart card is removed.

Level: CAT II

Configure AlmaLinux OS 9 to enable a user's session lock until that user re-establishes
access using established identification and authentication procedures.
Select or create an authselect profile and incorporate the "with-smartcard-lock-on-
removal" feature with the following example:

```text
$ authselect select sssd with-smartcard with-smartcard-lock-on-removal
```

Alternatively, the dconf settings can be edited in the /etc/dconf/db/* location.
Add or update the [org/gnome/settings-daemon/peripherals/smartcard] section of the
/etc/dconf/db/local.d/00-security-settings" database file and add or update the following
lines:
[org/gnome/settings-daemon/peripherals/smartcard] removal-action='lock-screen'
Then update the dconf system databases:

```text
$ dconf update
```

## 1.9 ALMA-09-002110 AlmaLinux OS 9 must prevent a user from overriding the disabling of the graphical user smart card removal action.

Level: CAT II

Add the following line to "/etc/dconf/db/local.d/locks/00-security-settings-lock" to prevent
user override of the smart card removal action:
/org/gnome/settings-daemon/peripherals/smartcard/removal-action
Then, update the dconf system databases:

```text
$ dconf update
```

## 1.10 ALMA-09-002770 AlmaLinux OS 9 must log SSH connection attempts and failures to the server.

Level: CAT II

Configure AlmaLinux OS 9 to log SSH connection attempts by running the following
command:

```text
$ echo "LogLevel VERBOSE" > /etc/ssh/sshd_config.d/40-loglevel.conf
```

## 1.11 ALMA-09-002880 All AlmaLinux OS 9 remote access methods must be monitored.

Level: CAT II

Add or update the following line to the "/etc/rsyslog.conf" file or a .conf file within
/etc/rsyslog.d/:
auth.;authpriv.;daemon.* /var/log/secure

## 1.12 ALMA-09-002990 AlmaLinux OS 9 SSH client must be configured to use only encryption ciphers employing FIPS 140-3-validated cryptographic hash algorithms to protect the confidentiality of SSH client connections.

Level: CAT I

Configure the AlmaLinux OS 9 SSH client to use only ciphers employing FIPS 140-3-
approved algorithms.
Reinstall crypto-policies with the following command:

```text
$ sudo dnf -y reinstall crypto-policies
```

Set the crypto-policy to FIPS with the following command:

```text
$ sudo update-crypto-policies --set FIPS
```

Setting system policy to FIPS

## 1.13 ALMA-09-003100 AlmaLinux OS 9 must implement DOD-approved encryption ciphers to protect the confidentiality of SSH connections.

Level: CAT I

Configure the AlmaLinux OS 9 SSH daemon to use systemwide crypto policies by
running the following commands:

```text
$ sudo dnf reinstall openssh-server
```

## 1.14 ALMA-09-003210 AlmaLinux OS 9 SSH client must be configured to use only Message Authentication Codes (MACs) employing FIPS 140-3-validated cryptographic hash algorithms.

Level: CAT I

Configure the SSH client to use only MACs employing FIPS 140-3-approved algorithms.
Reinstall crypto-policies with the following command:

```text
$ sudo dnf -y reinstall crypto-policies
```

Set the crypto-policy to FIPS with the following command:

```text
$ sudo update-crypto-policies --set FIPS
```

Setting system policy to FIPS

## 1.15 ALMA-09-003320 The AlmaLinux 9 SSH server must be configured to use only DOD-approved encryption ciphers employing FIPS 140-3-validated cryptographic hash algorithms to protect the confidentiality of SSH server connections.

Level: CAT I

Configure the Alma Linux 9 SSH server to use only ciphers employing FIPS 140-3-
approved algorithms.
Reinstall crypto-policies with the following command:

```text
$ sudo dnf -y reinstall crypto-policies
```

Set the crypto-policy to FIPS with the following command:

```text
$ sudo update-crypto-policies --set FIPS
```

Setting system policy to FIPS

## 1.16 ALMA-09-003430 AlmaLinux OS 9 must implement DOD-approved systemwide cryptographic policies to protect the confidentiality of SSH server connections.

Level: CAT II

Configure the AlmaLinux OS 9 SSH daemon to use systemwide crypto policies by
running the following commands:

```text
$ sudo dnf reinstall openssh-server
```

## 1.17 ALMA-09-003540 The AlmaLinux OS 9 SSH server must be configured to use only Message Authentication Codes (MACs) employing FIPS 140-3-validated cryptographic hash algorithms to protect the confidentiality of SSH server connections.

Level: CAT I

Configure the AlmaLinux OS 9 SSH server to use only MACs employing FIPS 140-3-
approved algorithms.
Reinstall crypto-policies with the following command:

```text
$ sudo dnf -y reinstall crypto-policies
```

Set the crypto-policy to FIPS with the following command:

```text
$ sudo update-crypto-policies --set FIPS
```

Setting system policy to FIPS

## 1.18 ALMA-09-003650 AlmaLinux OS 9 must force a frequent session key renegotiation for SSH connections to the server.

Level: CAT II

Configure AlmaLinux OS 9 to force a frequent session key renegotiation for SSH
connections to the server by running the following command:

```text
$ echo "RekeyLimit 1G 1h" > /etc/ssh/sshd_config.d/40-rekeylimit.conf
```

## 1.19 ALMA-09-003870 AlmaLinux OS 9 IP tunnels must use FIPS 140-3 approved cryptographic algorithms.

Level: CAT I

Configure Libreswan to use the systemwide cryptographic policy.
Add the following line to "/etc/ipsec.conf":
include /etc/crypto-policies/back-ends/libreswan.config

## 1.20 ALMA-09-004320 AlmaLinux OS 9 must use the TuxCare FIPS packages and not the default encryption packages.

Level: CAT I

Ensure FIPS-validated packages are in use instead of OS defaults using the following
commands:

```text
$ dnf -y upgrade
$ reboot
```

After rebooting into a FIPS kernel, remove the OS default kernel packages, using for
example:

```text
$ dnf remove kernel-5.14.0-284.11.1.el9_2.x86_64 kernel-5.14.0-284.30.1.el9_2.x86_64
$ dnf autoremove
```

## 1.21 ALMA-09-004310 AlmaLinux OS 9 must use the TuxCare ESU repository.

Level: CAT I

FIPS-validated packages are available from TuxCare as part of the Enterprise Support
for AlmaLinux product line. Access the packages by purchasing an ESU license key.
Configure the operating system to implement FIPS mode with the following commands
(replace 9.2 with 9.6 if using that version of ESU):

```text
$ dnf -y install https://repo.tuxcare.com/tuxcare/tuxcare-release-latest-9.2.noarch.rpm
$ tuxctl --license-key ESU-XXXXXXXXXXXXXXXXXXX
$ dnf -y upgrade
$ fips-mode-setup --enable
$ reboot
```

## 1.22 ALMA-09-003980 AlmaLinux OS 9 must implement DOD-approved encryption in the OpenSSL package.

Level: CAT I

Configure the AlmaLinux OS 9 OpenSSL library to use the system cryptographic policy.
Edit the "/etc/pki/tls/openssl.cnf" and add or modify the following line:
.include = /etc/crypto-policies/back-ends/opensslcnf.config

## 1.23 ALMA-09-004420 AlmaLinux OS 9 must enable FIPS mode.

Level: CAT I

FIPS-validated packages are available from TuxCare as part of the Enterprise Support
for AlmaLinux product line. An ESU license key must be purchased.
Configure the operating system to implement FIPS mode with the following commands
(replace 9.2 with 9.6 if using that version of ESU):

```text
$ dnf install -y https://repo.tuxcare.com/tuxcare/tuxcare-release-latest-9.2.noarch.rpm
$ tuxctl --license-key ESU-XXXXXXXXXXXXXXXXXXX
$ dnf -y upgrade
$ fips-mode-setup --enable
$ reboot
```

## 1.24 ALMA-09-004750 AlmaLinux OS 9 must automatically expire temporary accounts within 72 hours.

Level: CAT II

Configure automatic account expiration after 72 hours by running the following
command for each temporary account:

```text
$ chage -E $(date -d +3days +%Y-%m-%d) <account_name>
```

## 1.25 ALMA-09-004970 AlmaLinux OS 9 must generate audit records for all account creations, modifications, disabling, and termination events that affect /etc/sudoers.

Level: CAT II

Configure AlmaLinux OS 9 to generate audit records for all account creations,
modifications, disabling, and termination events that affect "/etc/sudoers.
Add the following to the "/etc/audit/rules.d/audit.rules" file:
-w /etc/sudoers -p wa -k identity
Merge the rules into /etc/audit/audit.rules:

```text
$ augenrules --load
```

Reboot the server so the changes to take effect.

## 1.26 ALMA-09-005080 AlmaLinux OS 9 must generate audit records for all account creations, modifications, disabling, and termination events that affect /etc/group.

Level: CAT II

Configure AlmaLinux OS 9 to generate audit records for all account creations,
modifications, disabling, and termination events that affect "/etc/group".
Add the following to the "/etc/audit/rules.d/audit.rules" file:
-w /etc/group -p wa -k identity
Merge the rules into /etc/audit/audit.rules:

```text
$ augenrules --load
```

Reboot the server so the changes to take effect.

## 1.27 ALMA-09-005190 AlmaLinux OS 9 must generate audit records for all account creations, modifications, disabling, and termination events that affect /etc/gshadow.

Level: CAT II

Configure AlmaLinux OS 9 to generate audit records for all account creations,
modifications, disabling, and termination events that affect "/etc/gshadow".
Add the following to the "/etc/audit/rules.d/audit.rules" file:
-w /etc/gshadow -p wa -k identity
Merge the rules into /etc/audit/audit.rules:

```text
$ augenrules --load
```

Reboot the server so the changes to take effect.

## 1.28 ALMA-09-005300 AlmaLinux OS 9 must generate audit records for all account creations, modifications, disabling, and termination events that affect /etc/security/opasswd.

Level: CAT II

Configure AlmaLinux OS 9 to generate audit records for all account creations,
modifications, disabling, and termination events that affect "/etc/security/opasswd".
Add the following to the "/etc/audit/rules.d/audit.rules" file:
-w /etc/security/opasswd -p wa -k identity
Merge the rules into /etc/audit/audit.rules:

```text
$ augenrules --load
```

Reboot the server so the changes to take effect.

## 1.29 ALMA-09-005410 AlmaLinux OS 9 must generate audit records for all account creations, modifications, disabling, and termination events that affect /etc/passwd.

Level: CAT II

Configure AlmaLinux OS 9 to generate audit records for all account creations,
modifications, disabling, and termination events that affect "/etc/passwd".
Add the following to the "/etc/audit/rules.d/audit.rules" file:
-w /etc/passwd -p wa -k identity
Merge the rules into /etc/audit/audit.rules:

```text
$ augenrules --load
```

Reboot the server so the changes to take effect.

## 1.30 ALMA-09-005960 AlmaLinux OS 9 must generate audit records for all account creations, modifications, disabling, and termination events that affect /etc/shadow.

Level: CAT II

Configure AlmaLinux OS 9 to generate audit records for all account creations,
modifications, disabling, and termination events that affect "/etc/shadow" using the
following command.
Add the following to the "/etc/audit/rules.d/audit.rules" file:
-w /etc/shadow -p wa -k identity
Merge the rules into /etc/audit/audit.rules:

```text
$ augenrules --load
```

Reboot the server so the changes to take effect.

## 1.31 ALMA-09-006070 AlmaLinux OS 9 must generate audit records for all account creations, modifications, disabling, and termination events that affect the files within /etc/sudoers.d/

Level: CAT II

Configure AlmaLinux OS 9 to generate audit records for all account creations,
modifications, disabling, and termination events that affect "/etc/sudoers.d/.
Add the following to the "/etc/audit/rules.d/audit.rules" file:
-w /etc/sudoers.d/ -p wa -k identity
Merge the rules into /etc/audit/audit.rules:

```text
$ augenrules --load
```

Reboot the server so the changes to take effect.

## 1.32 ALMA-09-006180 AlmaLinux OS 9 must require authentication to access emergency mode.

Level: CAT II

Configure AlmaLinux OS 9 to require authentication for emergency mode.
Add or modify the following line in the "/usr/lib/systemd/system/emergency.service" file:
ExecStart=-/usr/lib/systemd/systemd-sulogin-shell emergency
"sudo systemctl edit emergency.service" can also be used to create a
"/etc/systemd/system/emergency.service.d/override.conf" file.

## 1.33 ALMA-09-006290 AlmaLinux OS 9 must require a boot loader password.

Level: CAT II

Configure AlmaLinux OS 9 to require a grub bootloader password for the grub
superuser account.
Generate an encrypted grub2 password for the grub superuser account with the
following command:

```text
$ grub2-setpassword
```

Enter password: Confirm password:

## 1.34 ALMA-09-006400 AlmaLinux OS 9 must require a unique superuser's name upon booting into single-user and maintenance modes.

Level: CAT II

Configure AlmaLinux OS 9 to have a unique username for the grub superuser account
using the following commands:

```text
$ sed -ri 's/root/superman/' /etc/grub.d/01_users
$ grub2-mkconfig -o /boot/grub2/grub.cfg
```

## 1.35 ALMA-09-006510 AlmaLinux OS 9 must require authentication to access single-user mode.

Level: CAT II

Configure AlmaLinux OS 9 to require authentication for single-user mode.
Add or modify the following line in the "/usr/lib/systemd/system/rescue.service" file:
ExecStart=-/usr/lib/systemd/systemd-sulogin-shell rescue
"sudo systemctl edit rescue.service" can also be used to create a
"/etc/systemd/system/rescue.service.d/override.conf" file.

## 1.36 ALMA-09-006620 The systemd Ctrl-Alt-Delete burst key sequence in AlmaLinux OS 9 must be disabled.

Level: CAT I

Configure the system to disable the CtrlAltDelBurstAction by added or modifying the
following line in the "/etc/systemd/system.conf" configuration file:
CtrlAltDelBurstAction=none
Reload the daemon for this change to take effect.

```text
$ systemctl daemon-reexec
```

## 1.37 ALMA-09-006950 The AlmaLinux OS 9 debug-shell systemd service must be disabled.

Level: CAT II

Configure AlmaLinux OS 9 to mask the debug-shell systemd service with the following
command:

```text
$ systemctl mask --now debug-shell.service
```

## 1.38 ALMA-09-007060 AlmaLinux OS 9 must enable kernel parameters to enforce discretionary access control on hardlinks.

Level: CAT II

Configure AlmaLinux OS 9 to enable DAC on hardlinks with the following command:

```text
$ echo "fs.protected_hardlinks = 1" > /etc/sysctl.d/60-hardlinks.conf
```

Load settings from all system configuration files with the following command:

```text
$ sysctl –system
```

## 1.39 ALMA-09-006730 The Ctrl-Alt-Delete key sequence must be disabled on AlmaLinux OS 9.

Level: CAT I

Configure AlmaLinux OS 9 to disable the ctrl-alt-del.target with the following command:

```text
$ systemctl disable --now ctrl-alt-del.target
$ systemctl mask --now ctrl-alt-del.target
```

## 1.40 ALMA-09-006840 AlmaLinux OS 9 must have the sudo package installed.

Level: CAT II

The sudo package can be installed with the following command:

```text
$ dnf install sudo
```

## 1.41 ALMA-09-006845 AlmaLinux OS 9 must have the postfix package installed.

Level: CAT II

Install the postfix package with the following command:

```text
$ sudo dnf install postfix
```

## 1.42 ALMA-09-007170 AlmaLinux OS 9 must enable kernel parameters to enforce discretionary access control (DAC) on symlinks.

Level: CAT II

Configure AlmaLinux OS 9 to enable DAC on symlinks with the following command:

```text
$ echo "fs.protected_symlinks = 1" > /etc/sysctl.d/60-symlinks.conf
```

Load settings from all system configuration files with the following command:

```text
$ sysctl --system
```

## 1.43 ALMA-09-007280 AlmaLinux OS 9 must audit uses of the "execve" system call.

Level: CAT II

Configure AlmaLinux OS 9 to generate audit records upon successful/unsuccessful
attempts to use the "sudo" command.
Add the following to the "/etc/audit/rules.d/audit.rules" file:
-a always,exit -F arch=b32 -S execve -C uid!=euid -F euid=0 -k execpriv -a always,exit -
F arch=b64 -S execve -C uid!=euid -F euid=0 -k execpriv -a always,exit -F arch=b32 -S
execve -C gid!=egid -F egid=0 -k execpriv -a always,exit -F arch=b64 -S execve -C
gid!=egid -F egid=0 -k execpriv
Merge the rules into /etc/audit/audit.rules:

```text
$ augenrules --load
```

## 1.44 ALMA-09-007500 AlmaLinux OS 9 must automatically lock an account when three unsuccessful logon attempts occur.

Level: CAT II

Configure AlmaLinux OS 9 to lock an account when three unsuccessful logon attempts
occur using pam_faillock.
First, enable the feature using the following command:

```text
$ authselect enable-feature with-faillock
```

Then, add or update the following line in the "/etc/security/faillock.conf" file:
deny = 3

## 1.45 ALMA-09-007610 AlmaLinux OS 9 must automatically lock the root account until the root account is released by an administrator when three unsuccessful logon attempts occur during a 15-minute time period.

Level: CAT II

Configure AlmaLinux OS 9 to lock the root account after a number of incorrect login
attempts using pam_faillock.
First, enable the feature using the following command:

```text
$ authselect enable-feature with-faillock
```

Then, add or uncomment the following line in the "/etc/security/faillock.conf" file:
even_deny_root

## 1.46 ALMA-09-007720 AlmaLinux OS 9 must automatically lock an account when three unsuccessful logon attempts occur during a 15-minute time period.

Level: CAT II

Configure AlmaLinux OS 9 to lock an account after a number of incorrect login attempts
within 15 minutes using pam_faillock.
First, enable the feature using the following command:

```text
$ authselect enable-feature with-faillock
```

Then, add or uncomment the following line in the "/etc/security/faillock.conf" file:
fail_interval = 900

## 1.47 ALMA-09-007940 AlmaLinux OS 9 must configure the use of the pam_faillock.so module in the /etc/pam.d/password-auth file.

Level: CAT II

Configure AlmaLinux OS 9 to include the use of the pam_faillock.so module in the
/etc/pam.d/password-auth file.
Add/modify the appropriate sections of the "/etc/pam.d/password-auth" file to match the
following lines, ensuring that the "preauth" line is listed before pam_unix.so.
auth required pam_faillock.so preauth auth required pam_faillock.so authfail account
required pam_faillock.so
Note: Do not simply copy these three lines into the file; their location/order is important.

## 1.48 ALMA-09-007830 AlmaLinux OS 9 must configure the use of the pam_faillock.so module in the /etc/pam.d/system-auth file.

Level: CAT II

Configure AlmaLinux OS 9 to include the use of the pam_faillock.so module in the
/etc/pam.d/system-auth file.
Add/modify the appropriate sections of the "/etc/pam.d/system-auth" file to match the
following lines, ensuring that the "preauth" line is listed before pam_unix.so.
auth required pam_faillock.so preauth auth required pam_faillock.so authfail account
required pam_faillock.so
Note: Do not simply copy these three lines into the file; their location/order is important.

## 1.49 ALMA-09-008050 AlmaLinux OS 9 must log username information when unsuccessful logon attempts occur.

Level: CAT II

Configure AlmaLinux OS 9 to log username information when unsuccessful logon
attempts occur.
Add/modify the "/etc/security/faillock.conf" file to match the following line:
audit

## 1.50 ALMA-09-008160 AlmaLinux OS 9 must maintain an account lock until the locked account is manually released by an administrator; and not automatically after a set time.

Level: CAT II

Configure AlmaLinux OS 9 to lock accounts until released by an administrator using
pam_faillock.
First, enable the feature using the following command:

```text
$ authselect enable-feature with-faillock
```

Then, add or uncomment the following line in the "/etc/security/faillock.conf" file:
unlock_time = 0

## 1.51 ALMA-09-008270 AlmaLinux OS 9 must ensure account locks persist across reboots.

Level: CAT II

Configure AlmaLinux OS 9 to maintain the contents of the faillock directory after a
reboot.
Add/modify the "/etc/security/faillock.conf" file to match the following line:
dir = /var/log/faillock

## 1.52 ALMA-09-008380 AlmaLinux OS 9 must configure the appropriate SELinux context on the nondefault faillock tally directory.

Level: CAT II

Configure AlmaLinux OS 9 to allow the use of a nondefault faillock tally directory while
SELinux enforces a targeted policy.
Create a nondefault faillock tally directory (if it does not already exist) using the
following command:

```text
$ mkdir /var/log/faillock
```

Update the /etc/selinux/targeted/contexts/files/file_contexts.local file with the "faillog_t"
context type for the nondefault faillock tally directory using the following command:

```text
$ semanage fcontext -a -t faillog_t "/var/log/faillock(/.*)?"
```

Update the context type of the nondefault faillock directory and files within using the
following command:

```text
$ restorecon -RFv /var/log/faillock
```

## 1.53 ALMA-09-008490 AlmaLinux OS 9 must prevent users from disabling the Standard Mandatory DOD Notice and Consent Banner for graphical user interfaces.

Level: CAT II

Configure AlmaLinux OS 9 to prevent a user being able to override the GNOME banner
setting by running the following commands:

```text
$ echo "banner-message-enable" | tee /etc/dconf/db/local.d/locks/00-banner > /dev/null
$ dconf update
```

## 1.54 ALMA-09-008600 AlmaLinux OS 9 must display the Standard Mandatory DOD Notice and Consent Banner before granting local or remote access to the system via a graphical user logon.

Level: CAT II

Configure AlmaLinux OS 9 to display the Standard Mandatory DOD Notice and Consent
Banner before granting access to the system via a graphical user logon.
Create a database to contain the systemwide graphical user logon settings (if it does
not already exist) with the following command:

```text
$ touch /etc/dconf/db/local.d/01-banner-message
```

Add the following lines to the [org/gnome/login-screen] section of the
"/etc/dconf/db/local.d/01-banner-message":
[org/gnome/login-screen] banner-message-enable=true banner-message-text='You are
accessing a U.S. Government (USG) Information System (IS) that is provided for USG-
authorized use only.\nBy using this IS (which includes any device attached to this IS),
you consent to the following conditions:\n-The USG routinely intercepts and monitors
communications on this IS for purposes including, but not limited to, penetration testing,
COMSEC monitoring, network operations and defense, personnel misconduct (PM), law
enforcement (LE), and counterintelligence (CI) investigations.\n-At any time, the USG
may inspect and seize data stored on this IS.\n-Communications using, or data stored
on, this IS are not private, are subject to routine monitoring, interception, and search,
and may be disclosed or used for any USG-authorized purpose.\n-This IS includes
security measures (e.g., authentication and access controls) to protect USG interests--
not for your personal benefit or privacy.\n-Notwithstanding the above, using this IS does
not constitute consent to PM, LE or CI investigative searching or monitoring of the
content of privileged communications, or work product, related to personal
representation or services by attorneys, psychotherapists, or clergy, and their
assistants. Such communications and work product are private and confidential. See
User Agreement for details.'
Run the following command to update the database:

```text
$ dconf update
```

## 1.55 ALMA-09-008710 AlmaLinux OS 9 must display the Standard Mandatory DOD Notice and Consent Banner before granting local or remote access to the system via a command line user logon.

Level: CAT II

Configure AlmaLinux OS 9 to display the Standard Mandatory DOD Notice and Consent
Banner before granting access to the system via command line logon by running the
command:

```text
$ cat << EOF | tee /etc/issue
```

You are accessing a U.S. Government (USG) Information System (IS) that is provided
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
product are private and confidential. See User Agreement for details.
EOF

## 1.56 ALMA-09-008820 AlmaLinux OS 9 must display the Standard Mandatory DOD Notice and Consent Banner before granting local or remote access to the system via an SSH user logon.

Level: CAT II

Configure AlmaLinux OS 9 to display the Standard Mandatory DOD Notice and Consent
Banner before granting access to the system via command line logon by running the
command:
cat \<\< EOF | tee /etc/issue.net You are accessing a U.S. Government (USG)
Information System (IS) that is provided for USG-authorized use only.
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
product are private and confidential. See User Agreement for details.
EOF

## 1.57 ALMA-09-009260 AlmaLinux OS 9 must have the s-nail package installed.

Level: CAT II

The s-nail package can be installed with the following command:

```text
$ dnf install s-nail
```

## 1.58 ALMA-09-009370 AlmaLinux OS 9 SSH daemon must not allow Generic Security Service Application Program Interface (GSSAPI) authentication.

Level: CAT II

Configure the SSH daemon to not allow GSSAPI authentication.
Add the following line to "/etc/ssh/sshd_config", or uncomment the line and set the value
to "no":
GSSAPIAuthentication no
Alternatively, add the setting to an included file if the line "Include
/etc/ssh/sshd_config.d/*.conf" is found at the top of the "/etc/ssh/sshd_config" file:
GSSAPIAuthentication no
Restart the SSH daemon for the settings to take effect:

```text
$ systemctl restart sshd.service
```

## 1.59 ALMA-09-009480 AlmaLinux OS 9 SSH daemon must not allow Kerberos authentication.

Level: CAT II

Configure the SSH daemon to not allow Kerberos authentication.
Add the following line to "/etc/ssh/sshd_config", or uncomment the line and set the value
to "no":
KerberosAuthentication no
Alternatively, add the setting to an included file if the line "Include
/etc/ssh/sshd_config.d/*.conf" is found at the top of the "/etc/ssh/sshd_config" file:
KerberosAuthentication no
Restart the SSH daemon for the settings to take effect:

```text
$ systemctl restart sshd.service
```

## 1.60 ALMA-09-009590 AlmaLinux OS 9 must check the GPG signature of software packages originating from external software repositories before installation.

Level: CAT I

Configure dnf to always check the GPG signature of software packages originating from
external software repositories before installation.
Add or update the following line in the [main] section of the /etc/dnf/dnf.conf file:
gpgcheck=1

## 1.61 ALMA-09-009700 AlmaLinux OS 9 must ensure cryptographic verification of vendor software packages.

Level: CAT I

Install AlmaLinux and TuxCare package-signing keys on the system and verify their
fingerprints match vendor values.

```text
$ curl https://repo.almalinux.org/almalinux/RPM-GPG-KEY-AlmaLinux-9 -o /etc/pki/rpm-gpg/RPM-GPG-KEY-AlmaLinux-9
$ curl https://repo.tuxcare.com/tuxcare/RPM-GPG-KEY-TuxCare -o /etc/pki/rpm-gpg/RPM-GPG-KEY-TuxCare
$ rpm --import https://repo.almalinux.org/almalinux/RPM-GPG-KEY-AlmaLinux-9
$ rpm --import https://repo.tuxcare.com/tuxcare/RPM-GPG-KEY-TuxCare
```

Using the steps listed in the Check, confirm the newly imported keys show as installed
on the system and verify their fingerprints match vendor values.

## 1.62 ALMA-09-009810 AlmaLinux OS 9 must check the GPG signature of locally installed software packages before installation.

Level: CAT I

Configure dnf to always check the GPG signature of local software packages before
installation.
Add or update the following line in the [main] section of the /etc/dnf/dnf.conf file:
localpkg_gpgcheck=1

## 1.63 ALMA-09-009920 AlmaLinux OS 9 must check the GPG signature of repository metadata before package installation.

Level: CAT I

Configure dnf to always check the GPG signature of repository metadata.
Add or update the following line in the [main] section of the /etc/dnf/dnf.conf file:
repo_gpgcheck=1
Remove any instances of "repo_gpgcheck=0" from any "/etc/yum.repos.d/*.repo" files.

## 1.64 ALMA-09-010030 AlmaLinux OS 9 must have GPG signature verification enabled for all software repositories.

Level: CAT I

Configure all software repositories defined in "/etc/yum.repos.d/" to have "gpgcheck"
enabled:

```text
$ sed -i 's/gpgcheck\s*=.*/gpgcheck=1/g' /etc/yum.repos.d/*
```

## 1.65 ALMA-09-010140 AlmaLinux OS 9 must prevent the loading of a new kernel for later execution.

Level: CAT II

Add or edit the following line in a system configuration file in the "/etc/sysctl.d/"
directory:
kernel.kexec_load_disabled = 1
Load settings from all system configuration files with the following command:

```text
$ sysctl –system
```

## 1.66 ALMA-09-010250 AlmaLinux OS 9 system commands must be group-owned by root or a system account.

Level: CAT II

Configure the system commands to be protected from unauthorized access.
Run the following command, replacing "[FILE]" with any system command file not
group-owned by "root" or a required system account.

```text
$ chgrp root [FILE]
```

## 1.67 ALMA-09-010360 AlmaLinux OS 9 system commands must be owned by root.

Level: CAT II

Configure the system commands to be protected from unauthorized access.
Run the following command, replacing "[FILE]" with any system command file not
owned by "root".

```text
$ chown root [FILE]
```

## 1.68 ALMA-09-010470 AlmaLinux OS 9 system commands must have mode 755 or less permissive.

Level: CAT II

Configure the system commands to be protected from unauthorized access.
Run the following command, replacing "[FILE]" with any system command with a mode
more permissive than "755".

```text
$ chmod 755 [FILE]
```

## 1.69 ALMA-09-010580 AlmaLinux OS 9 library directories must be group-owned by root or a system account.

Level: CAT II

Configure the systemwide shared library directories (/lib, /lib64, /usr/lib and /usr/lib64) to
be protected from unauthorized access.
Run the following command, replacing "[DIRECTORY]" with any library directory not
group-owned by "root".

```text
$ chgrp root [DIRECTORY]
```

## 1.70 ALMA-09-010690 AlmaLinux OS 9 library directories must be owned by root.

Level: CAT II

Configure the systemwide shared library directories within (/lib, /lib64, /usr/lib and
/usr/lib64) to be protected from unauthorized access.
Run the following command, replacing "[DIRECTORY]" with any library directory not
owned by "root".

```text
$ chown root [DIRECTORY]
```

## 1.71 ALMA-09-010800 AlmaLinux OS 9 library directories must have mode 755 or less permissive.

Level: CAT II

Configure the systemwide shared library directories (/lib, /lib64, /usr/lib and /usr/lib64) to
be protected from unauthorized access.
Run the following command, replacing "[DIRECTORY]" with any library directory with a
mode more permissive than 755.

```text
$ chmod 755 [DIRECTORY]
```

## 1.72 ALMA-09-010910 AlmaLinux OS 9 library files must be group-owned by root or a system account.

Level: CAT II

Configure the systemwide shared library files contained in the directories "/lib", "/lib64",
"/usr/lib", and "/usr/lib64" are group owned by root with the following command:

```text
$ sudo find /lib /lib64 /usr/lib /usr/lib64 -type f -name '*.so*' ! -group root -exec chown :root {} +
```

## 1.73 ALMA-09-011020 AlmaLinux OS 9 library files must be owned by root.

Level: CAT II

Configure the systemwide shared library files contained in the directories "/lib", "/lib64",
"/usr/lib", and "/usr/lib64" to be owned by root with the following command:

```text
$ sudo find /lib /lib64 /usr/lib /usr/lib64 -type f -name '*.so*' ! -user root -exec chown root {} +
```

## 1.74 ALMA-09-011130 AlmaLinux OS 9 library files must have mode 755 or less permissive.

Level: CAT II

Configure the systemwide shared library files contained in the directories "/lib", "/lib64",
"/usr/lib", and "/usr/lib64" have mode 0755 or less permissive with the following
command.

```text
$ sudo find /lib /lib64 /usr/lib /usr/lib64 -type f -name '*.so*' -perm /022 -exec chmod go-w {} +
```

## 1.75 ALMA-09-011240 AlmaLinux OS 9 must disable core dumps for all users.

Level: CAT II

Configure the operating system to disable core dumps for all users.
Add the following line to the top of the /etc/security/limits.conf or in a single ".conf" file
defined in /etc/security/limits.d/:
• hard core 0
Remove or comment out any entries for users or groups with a value set to anything
other than "0".

## 1.76 ALMA-09-011350 AlmaLinux OS 9 must disable acquiring, saving, and processing core dumps.

Level: CAT II

Configure the system to disable the systemd-coredump.socket with the following
command:

```text
$ systemctl mask --now systemd-coredump.socket
```

Create symlink /etc/systemd/system/systemd-coredump.socket -\> /dev/null
Reload the daemon for this change to take effect.

```text
$ systemctl daemon-reload
```

## 1.77 ALMA-09-011460 AlmaLinux OS 9 must disable storing core dumps.

Level: CAT II

Configure the operating system to disable storing core dumps for all users.
Add or modify the following line in the [Coredump} section of
/etc/systemd/coredump.conf:
Storage=none

## 1.78 ALMA-09-011570 AlmaLinux OS 9 must disable core dump backtraces.

Level: CAT II

Configure the operating system to disable core dump backtraces.
Add or modify the following line in the [Coredump} section of
/etc/systemd/coredump.conf:
ProcessSizeMax=0

## 1.79 ALMA-09-011680 AlmaLinux OS 9 must disable the kernel.core_pattern.

Level: CAT II

Configure AlmaLinux OS 9 to disable storing core dumps.
Create a numbered *.conf file in /etc/sysctl.d/ with the following content:
kernel.core_pattern = |/bin/false
The system configuration files need to be reloaded for the changes to take effect. To
reload the contents of the files, run the following command:

```text
$ sysctl –system
```

## 1.80 ALMA-09-011790 AlmaLinux OS 9 cron configuration files directory must be group-owned by root.

Level: CAT II

Configure any cron configuration not group-owned by root with the following command:

```text
$ chgrp root [cron config file]
```

## 1.81 ALMA-09-011900 AlmaLinux OS 9 cron configuration files directory must be owned by root.

Level: CAT II

Configure any cron configuration not owned by root with the following command:

```text
$ chown root [cron config file]
```

## 1.82 ALMA-09-012010 AlmaLinux OS 9 cron configuration directories must have a mode of 0700 or less permissive.

Level: CAT II

Configure any AlmaLinux OS 9 cron configuration directory with a mode more
permissive than "0700" as follows:
chmod 0700 [cron configuration directory]

## 1.83 ALMA-09-012120 AlmaLinux OS 9 /etc/crontab file must have mode 0600.

Level: CAT II

Configure the AlmaLinux OS 9 file /etc/crontab with mode 600.

```text
$ chmod 0600 /etc/crontab
```

## 1.84 ALMA-09-012230 AlmaLinux OS 9 must disable the ability of a user to accidentally press Ctrl-Alt-Del and cause a system to shut down or reboot.

Level: CAT II

Configure AlmaLinux OS 9 to ignore the Ctrl-Alt-Del sequence in the GNOME desktop.
Add or update the [org/gnome/settings-daemon/plugins/media-keys] section of the
/etc/dconf/db/local.d/00-security-settings database file and add or update the following
lines:
[org/gnome/settings-daemon/plugins/media-keys] logout=['']
Run the following command to update the database:

```text
$ dconf update
```

## 1.85 ALMA-09-012340 AlmaLinux OS 9 must prevent a user from overriding the Ctrl-Alt-Del sequence settings for the graphical user interface.

Level: CAT II

Configure AlmaLinux OS 9 to disallow the user changing the Ctrl-Alt-Del sequence in
the GNOME desktop.
Create a database to contain systemwide graphical user logon settings (if it does not
already exist) with the following command:

```text
$ touch /etc/dconf/db/local.d/locks/session
```

Add the following line to the session locks file to prevent nonprivileged users from
modifying the Ctrl-Alt-Del setting:
/org/gnome/settings-daemon/plugins/media-keys/logout
Run the following command to update the database:

```text
$ dconf update
```

## 1.86 ALMA-09-012450 All AlmaLinux OS 9 local files and directories must have a valid group owner.

Level: CAT II

Either remove all files and directories from AlmaLinux OS 9 that do not have a valid
group, or assign a valid group to all files and directories on the system with the "chgrp"
command:

```text
$ chgrp <group> <file>
```

## 1.87 ALMA-09-012560 All AlmaLinux OS 9 local files and directories must have a valid owner.

Level: CAT II

Either remove all files and directories from the system that do not have a valid user, or
assign a valid user to all unowned files and directories on AlmaLinux OS 9 with the
"chown" command:

```text
$ chown <user> <file>
```

## 1.88 ALMA-09-012670 AlmaLinux OS 9 /etc/group- file must be group owned by root.

Level: CAT II

Change the group of the file /etc/group- to root by running the following command:

```text
$ chgrp root /etc/group-
```

## 1.89 ALMA-09-012780 AlmaLinux OS 9 /etc/group- file must be owned by root.

Level: CAT II

Change the owner of the file /etc/group- to root by running the following command:

```text
$ chown root /etc/group-
```

## 1.90 ALMA-09-012890 AlmaLinux OS 9 /etc/group- file must have mode 0644 or less permissive to prevent unauthorized access.

Level: CAT II

Change the mode of the file "/etc/group-" to "0644" by running the following command:

```text
$ chmod 0644 /etc/group-
```

## 1.91 ALMA-09-013000 AlmaLinux OS 9 /etc/group file must be group owned by root.

Level: CAT II

Change the group of the file /etc/group to root by running the following command:

```text
$ chgrp root /etc/group
```

## 1.92 ALMA-09-013110 AlmaLinux OS 9 /etc/group file must be owned by root.

Level: CAT II

Change the owner of the file /etc/group to root by running the following command:

```text
$ chown root /etc/group
```

## 1.93 ALMA-09-013220 AlmaLinux OS 9 /etc/group file must have mode 0644 or less permissive to prevent unauthorized access.

Level: CAT II

Change the mode of the file "/etc/group" to "0644" by running the following command:

```text
$ chmod 0644 /etc/group
```

## 1.94 ALMA-09-013330 The /boot/grub2/grub.cfg file must be group-owned by root.

Level: CAT II

Change the group of the file /boot/grub2/grub.cfg to root by running the following
command:

```text
$ chgrp root /boot/grub2/grub.cfg
```

## 1.95 ALMA-09-013440 The /boot/grub2/grub.cfg file must be owned by root.

Level: CAT II

Change the owner of the file /boot/grub2/grub.cfg to root by running the following
command:

```text
$ chown root /boot/grub2/grub.cfg
```

## 1.96 ALMA-09-013550 AlmaLinux OS 9 must disable the ability of systemd to spawn an interactive boot process.

Level: CAT II

Configure AlmaLinux OS 9 to disable the ability of systemd to spawn an interactive boot
process with the following command:

```text
$ grubby --update-kernel=ALL --remove-args="systemd.confirm_spawn"
```

## 1.97 ALMA-09-013660 AlmaLinux OS 9 /etc/gshadow- file must be group-owned by root.

Level: CAT II

Change the group of the file /etc/gshadow- to root by running the following command:

```text
$ chgrp root /etc/gshadow-
```

## 1.98 ALMA-09-013770 AlmaLinux OS 9 /etc/gshadow- file must be owned by root.

Level: CAT II

Change the owner of the file /etc/gshadow- to root by running the following command:

```text
$ chown root /etc/gshadow-
```

## 1.99 ALMA-09-013880 AlmaLinux OS 9 /etc/gshadow- file must have mode 0000 or less permissive to prevent unauthorized access.

Level: CAT II

Change the mode of the file "/etc/gshadow-" to "0000" by running the following
command:

```text
$ chmod 0000 /etc/gshadow-
```

## 1.100 ALMA-09-013990 AlmaLinux OS 9 /etc/gshadow file must be group-owned by root.

Level: CAT II

Change the group of the file /etc/gshadow to root by running the following command:

```text
$ chgrp root /etc/gshadow
```

## 1.101 ALMA-09-014100 AlmaLinux OS 9 /etc/gshadow file must be owned by root.

Level: CAT II

Change the owner of the file /etc/gshadow to root by running the following command:

```text
$ chown root /etc/gshadow
```

## 1.102 ALMA-09-014210 AlmaLinux OS 9 /etc/gshadow file must have mode 0000 or less permissive to prevent unauthorized access.

Level: CAT II

Change the mode of the file "/etc/gshadow" to "0000" by running the following
command:

```text
$ chmod 0000 /etc/gshadow
```

## 1.103 ALMA-09-014320 The graphical display manager must not be the default target on AlmaLinux OS 9 unless approved.

Level: CAT II

Document the requirement for a graphical user interface with the ISSO or set the default
target to multi-user with the following command:

```text
$ systemctl set-default multi-user.target
```

## 1.104 ALMA-09-014430 AlmaLinux OS 9 must disable the user list at logon for graphical user interfaces.

Level: CAT II

Configure AlmaLinux OS 9 to disable the user list at logon for graphical user interfaces.
Create a database to contain the systemwide screensaver settings (if it does not
already exist) with the following command:
Note: The example below is using the database "local" for the system, so if the system
is using another database in "/etc/dconf/profile/user", the file should be created under
the appropriate subdirectory.

```text
$ touch /etc/dconf/db/local.d/02-login-screen
```

[org/gnome/login-screen] disable-user-list=true
Update the system databases:

```text
$ dconf update
```

## 1.105 ALMA-09-014540 All AlmaLinux OS 9 local interactive user accounts must be assigned a home directory upon creation.

Level: CAT II

Configure AlmaLinux OS 9 to assign home directories to all new local interactive users
by setting the "CREATE_HOME" parameter in "/etc/login.defs" to "yes" as follows:
CREATE_HOME yes

## 1.106 ALMA-09-014650 All AlmaLinux OS 9 local interactive user home directories defined in the /etc/passwd file must exist.

Level: CAT II

Create home directories to all local interactive users that currently do not have a home
directory assigned. Use the following commands to create the user home directory
assigned in "/etc/ passwd":
Note: The example will be for the user testdupe, who has a home directory of
"/home/testdupe", a UID of "testdupe", and a GID of "testdupe" in "/etc/passwd":

```text
$ mkdir /home/testdupe
$ chown testdupe /home/testdupe
$ chgrp testdupe /home/testdupe
$ chmod 0700 /home/testdupe
```

## 1.107 ALMA-09-014760 All AlmaLinux OS 9 local interactive user home directories must be group-owned by the home directory owner's primary group.

Level: CAT II

Change the group owner of a local interactive user's home directory to the group found
in "/etc/passwd". To change the group owner of a local interactive user's home
directory, use the following command:
Note: The example will be for the user "test", who has a home directory of "/home/test",
and has a primary group of "test".

```text
$ chgrp test /home/test
```

## 1.108 ALMA-09-014870 AlmaLinux OS 9 must prevent code from being executed on file systems that contain user home directories.

Level: CAT II

Modify "/etc/fstab" to use the "noexec" option on the "/home" directory.

## 1.109 ALMA-09-014980 A separate file system must be used for user home directories (such as /home or an equivalent).

Level: CAT II

Migrate the "/home" directory onto a separate file system/partition.

## 1.110 ALMA-09-015090 All AlmaLinux OS 9 local interactive users must have a home directory assigned in the /etc/passwd file.

Level: CAT II

Create and assign home directories to all local interactive users on AlmaLinux OS 9 that
currently do not have a home directory assigned.

## 1.111 ALMA-09-015200 Executable search paths within the initialization files of all local interactive AlmaLinux OS 9 users must only contain paths that resolve to the system default or the users home directory.

Level: CAT II

Edit the local interactive user initialization files to change any PATH variable statements
that reference directories other than their home directory.
If a local interactive user requires path variables to reference a directory owned by the
application, it must be documented with the ISSO.

## 1.112 ALMA-09-015310 All AlmaLinux OS 9 local interactive user home directories must have mode 0750 or less permissive.

Level: CAT II

Change the mode of interactive user's home directories to "0750". To change the mode
of a local interactive user's home directory, use the following command:
Note: The example will be for the user "test".

```text
$ chmod 0750 /home/test
```

## 1.113 ALMA-09-015420 AlmaLinux OS 9 must not allow unattended or automatic logon via the graphical user interface.

Level: CAT I

Configure the GNOME desktop display manager to disable automatic login.
Set AutomaticLoginEnable to false in the [daemon] section in /etc/gdm/custom.conf. For
example:
[daemon] AutomaticLoginEnable=false

## 1.114 ALMA-09-015640 AlmaLinux OS 9 must enforce a delay of at least four seconds between logon prompts following a failed logon attempt.

Level: CAT II

Configure the AlmaLinux OS 9 to enforce a delay of at least four seconds between
logon prompts following a failed console logon attempt.
Modify the "/etc/login.defs" file to set the "FAIL_DELAY" parameter to 4 or greater:
FAIL_DELAY 4

## 1.115 ALMA-09-015750 AlmaLinux OS 9 must not allow blank or null passwords.

Level: CAT II

Remove any instances of the "nullok" option in the "/etc/pam.d/password-auth" and
"/etc/pam.d/system-auth" files to prevent logons with empty passwords.
Note: Manual changes to the listed file may be overwritten by the "authselect" program.

## 1.116 ALMA-09-015860 AlmaLinux OS 9 must not have accounts configured with blank or null passwords.

Level: CAT II

Configure all accounts on AlmaLinux OS 9 to have a password or lock the account with
the following commands:
Perform a password reset:

```text
$ passwd [username]
```

To lock an account:

```text
$ passwd -l [username]
```

## 1.117 ALMA-09-015970 AlmaLinux OS 9 /etc/passwd- file must be group-owned by root.

Level: CAT II

Change the group of the file /etc/passwd- to root by running the following command:

```text
$ chgrp root /etc/passwd-
```

## 1.118 ALMA-09-016080 AlmaLinux OS 9 /etc/passwd- file must be owned by root.

Level: CAT II

Change the owner of the file /etc/passwd- to root by running the following command:

```text
$ chown root /etc/passwd-
```

## 1.119 ALMA-09-016190 AlmaLinux OS 9 /etc/passwd- file must have mode 0644 or less permissive to prevent unauthorized access.

Level: CAT II

Change the mode of the file "/etc/passwd-" to "0644" by running the following command:

```text
$ chmod 0644 /etc/passwd-
```

## 1.120 ALMA-09-016300 AlmaLinux OS 9 /etc/passwd file must be group-owned by root.

Level: CAT II

Change the group of the file /etc/passwd to root by running the following command:

```text
$ chgrp root /etc/passwd
```

## 1.121 ALMA-09-016410 AlmaLinux OS 9 /etc/passwd file must be owned by root.

Level: CAT II

Change the owner of the file /etc/passwd to root by running the following command:

```text
$ chown root /etc/passwd
```

## 1.122 ALMA-09-016520 AlmaLinux OS 9 /etc/passwd file must have mode 0644 or less permissive to prevent unauthorized access.

Level: CAT II

Change the mode of the file "/etc/passwd" to "0644" by running the following command:

```text
$ chmod 0644 /etc/passwd
```

## 1.123 ALMA-09-016630 AlmaLinux OS 9 /etc/shadow- file must be group-owned by root.

Level: CAT II

Change the group of the file /etc/shadow- to root by running the following command:

```text
$ chgrp root /etc/shadow-
```

## 1.124 ALMA-09-016740 AlmaLinux OS 9 /etc/shadow- file must be owned by root.

Level: CAT II

Change the owner of the file /etc/shadow- to root by running the following command:

```text
$ chown root /etc/shadow-
```

## 1.125 ALMA-09-016850 AlmaLinux OS 9 /etc/shadow- file must have mode 0000 or less permissive to prevent unauthorized access.

Level: CAT II

Change the mode of the file "/etc/shadow-" to "0000" by running the following command:

```text
$ chmod 0000 /etc/shadow-
```

## 1.126 ALMA-09-016960 AlmaLinux OS 9 /etc/shadow file must be group-owned by root.

Level: CAT II

Change the group of the file /etc/shadow to root by running the following command:

```text
$ chgrp root /etc/shadow
```

## 1.127 ALMA-09-017070 AlmaLinux OS 9 /etc/shadow file must be owned by root.

Level: CAT II

Change the owner of the file /etc/shadow to root by running the following command:

```text
$ chown root /etc/shadow
```

## 1.128 ALMA-09-017180 AlmaLinux OS 9 /etc/shadow file must have mode 0000 to prevent unauthorized access.

Level: CAT II

Change the mode of the file "/etc/shadow" to "0000" by running the following command:

```text
$ chmod 0000 /etc/shadow
```

## 1.129 ALMA-09-017290 AlmaLinux OS 9 must restrict privilege elevation to authorized personnel.

Level: CAT II

Remove the following entries from the /etc/sudoers file or configuration files under
/etc/sudoers.d/ (including NOPASSWD equivalents):
ALL ALL=(ALL) ALL ALL ALL=(ALL:ALL) ALL

## 1.130 ALMA-09-017400 AlmaLinux OS 9 must use the invoking user's password for privilege escalation when using "sudo".

Level: CAT II

Define the following in the Defaults section of the /etc/sudoers file or a single
configuration file in the /etc/sudoers.d/ directory:
Defaults !targetpw Defaults !rootpw Defaults !runaspw

## 1.131 ALMA-09-017510 AlmaLinux OS 9 must set the umask value to 077 for all local interactive user accounts.

Level: CAT II

Remove the umask statement from all local interactive user's initialization files.
If the account is for an application, the requirement for a umask less restrictive than
"077" can be documented with the information system security officer (ISSO), but the
user agreement for access to the account must specify that the local interactive user
must first log on to their account and then switch the user to the application account with
the correct option to gain the account's environment variables.

## 1.132 ALMA-09-017620 AlmaLinux OS 9 must define default permissions for all authenticated users in such a way that the user can only read and modify their own files.

Level: CAT II

Configure AlmaLinux OS 9 to define default permissions for all authenticated users in
such a way that the user can only read and modify their own files.
Add or edit the lines for the "UMASK" parameter in the "/etc/login.defs" file to "077":
UMASK 077

## 1.133 ALMA-09-017730 AlmaLinux OS 9 must define default permissions for PAM users.

Level: CAT II

Configure AlmaLinux OS 9 to define default permissions for all authenticated users so
the user can only read and modify their own files.
Add or edit the following line at the top of /etc/pam.d/postlogin:
session optional pam_umask.so silent

## 1.134 ALMA-09-017840 AlmaLinux OS 9 must define default permissions for logon and nonlogon shells.

Level: CAT II

Configure AlmaLinux OS 9 to define default permissions for all authenticated users in
such a way that the user can only read and modify their own files.
Change any found "umask" parameters in the "/etc/bashrc*", "/etc/csh*", and
"/etc/profile*" files to "077":
umask 077

## 1.135 ALMA-09-017950 AlmaLinux OS 9 must not have unauthorized accounts.

Level: CAT II

Remove unauthorized local interactive user accounts with the following command
where \<unauthorized_user\> is the unauthorized account:

```text
$ userdel  -rf <unauthorized_user>
```

## 1.136 ALMA-09-018060 AlmaLinux OS 9 must be configured so that the file integrity tool verifies Access Control Lists (ACLs).

Level: CAT II

Configure the file integrity tool to check file and directory ACLs.
If AIDE is installed, ensure the "acl" rule is present on all uncommented file and
directory selection lists.

## 1.137 ALMA-09-018170 AlmaLinux OS 9 must use a file integrity tool that is configured to use FIPS 140-3-approved cryptographic hashes for validating file contents and directories.

Level: CAT II

Configure the file integrity tool to use FIPS 140-3 cryptographic hashes for validating file
and directory contents.
If AIDE is installed, ensure the "sha512" rule is present on all uncommented file and
directory selection lists. Exclude any log files, or files expected to change frequently, to
reduce unnecessary notifications.

## 1.138 ALMA-09-018280 AlmaLinux OS 9 must be configured so that the file integrity tool verifies extended attributes.

Level: CAT II

Configure the file integrity tool to check file and directory extended attributes.
If AIDE is installed, ensure the "xattrs" rule is present on all uncommented file and
directory selection lists.

## 1.139 ALMA-09-018390 AlmaLinux OS 9 must prevent the use of dictionary words for passwords.

Level: CAT II

Configure AlmaLinux OS 9 to prevent the use of dictionary words for passwords.
Add or update the following line in the "/etc/security/pwquality.conf" file or a
configuration file in the "/etc/security/pwquality.conf.d/" directory:
dictcheck = 1
Remove any configurations that conflict with the above value.

## 1.140 ALMA-09-018500 AlmaLinux OS 9 must not accept router advertisements on all IPv6 interfaces.

Level: CAT II

Configure AlmaLinux OS 9 to not accept router advertisements on all IPv6 interfaces
unless the system is a router.
Create a numbered *.conf file in /etc/sysctl.d/ with the following content:
net.ipv6.conf.all.accept_ra = 0 net.ipv6.conf.default.accept_ra = 0
net.ipv6.conf.lo.accept_ra = 0
The system configuration files need to be reloaded for the changes to take effect. To
reload the contents of the files, run the following command:

```text
$ sysctl –system
```

## 1.141 ALMA-09-018610 AlmaLinux OS 9 must ignore Internet Control Message Protocol (ICMP) redirect messages.

Level: CAT II

Configure AlmaLinux OS 9 to ignore ICMP redirect messages.
Create a numbered *.conf file in /etc/sysctl.d/ with the following content:
net.ipv4.conf.all.accept_redirects = 0 net.ipv4.conf.default.accept_redirects = 0
net.ipv4.conf.lo.accept_redirects = 0 net.ipv6.conf.all.accept_redirects = 0
net.ipv6.conf.default.accept_redirects = 0 net.ipv6.conf.lo.accept_redirects = 0
The system configuration files need to be reloaded for the changes to take effect. To
reload the contents of the files, run the following command:

```text
$ sysctl –system
```

## 1.142 ALMA-09-018720 The firewalld service on AlmaLinux OS 9 must be active.

Level: CAT II

Enable the firewalld service using the following command:

```text
$ systemctl enable --now firewalld
```

## 1.143 ALMA-09-018830 AlmaLinux OS 9 firewall must employ a deny-all, allow-by-exception policy for allowing connections to other systems.

Level: CAT II

Configure the "firewalld" daemon to employ a deny-all, allow-by-exception.
Start by adding the exceptions that are required for mission functionality to the "drop"
zone. If SSH access on port 22 is needed for example, run the following command:

```text
$ firewall-cmd --permanent --add-service=ssh --zone=drop
```

Set the default zone to the "drop" zone:

```text
$ firewall-cmd --set-default-zone=drop
```

Note: This is a runtime and a permanent change.
Add any interfaces to the newly modified "drop" zone:

```text
$ firewall-cmd --permanent --zone=drop --change-interface=enp1s0
```

Reload the firewall rules for changes to take effect:

```text
$ firewall-cmd --reload
```

Check zones and interfaces:

```text
$ firewall-cmd --get-active-zones
```

drop interfaces: enp1s0
Check new default zone's target is set to "DROP":

```text
$ firewall-cmd --permanent --info-zone=drop | grep target
```

target: DROP
The same outcome is achieved by creating a new zone, for example:

```text
$ firewall-cmd --permanent --new-zone=stig
$ firewall-cmd --reload
$ firewall-cmd --permanent --change-interface=enp1s0 --zone=stig
$ firewall-cmd --permanent --add-service=ssh --zone=stig
$ firewall-cmd --permanent --set-target=DROP --zone=stig
$ firewall-cmd --set-default-zone=stig
```

## 1.144 ALMA-09-018940 AlmaLinux OS 9 must limit the number of bogus Internet Control Message Protocol (ICMP) response errors logs.

Level: CAT II

Configure AlmaLinux OS 9 to use reverse path filtering on all IP interfaces.
Create a numbered *.conf file in /etc/sysctl.d/ with the following content:
net.ipv4.icmp_ignore_bogus_error_responses = 1
The system configuration files need to be reloaded for the changes to take effect. To
reload the contents of the files, run the following command:

```text
$ sysctl --system
```

## 1.145 ALMA-09-019050 AlmaLinux OS 9 must not respond to Internet Control Message Protocol (ICMP) echoes sent to a broadcast address.

Level: CAT II

Configure AlmaLinux OS 9 to use reverse path filtering on all IP interfaces.
Create a numbered *.conf file in /etc/sysctl.d/ with the following content:
net.ipv4.icmp_echo_ignore_broadcasts = 1
The system configuration files need to be reloaded for the changes to take effect. To
reload the contents of the files, run the following command:

```text
$ sysctl –system
```

## 1.146 ALMA-09-019160 AlmaLinux OS 9 must not enable IP packet forwarding unless the system is a router.

Level: CAT II

Configure AlmaLinux OS 9 to not allow IP packet forwarding, unless the system is a
router.
Create a numbered *.conf file in /etc/sysctl.d/ with the following content:
net.ipv4.conf.all.forwarding = 0 net.ipv4.conf.default.forwarding = 0
net.ipv4.conf.lo.forwarding = 0 net.ipv6.conf.all.forwarding = 0
net.ipv6.conf.default.forwarding = 0 net.ipv6.conf.lo.forwarding = 0
The system configuration files need to be reloaded for the changes to take effect. To
reload the contents of the files, run the following command:

```text
$ sysctl –system
```

## 1.147 ALMA-09-019270 AlmaLinux OS 9 must not have unauthorized IP tunnels configured.

Level: CAT II

Remove all unapproved tunnels from the system, or document them with the ISSO.

## 1.148 ALMA-09-019380 AlmaLinux OS 9 must log packets with impossible addresses.

Level: CAT II

Configure AlmaLinux OS 9 to log martian packets.
Create a numbered *.conf file in /etc/sysctl.d/ with the following content:
net.ipv4.conf.all.log_martians = 1 net.ipv4.conf.default.log_martians = 1
net.ipv4.conf.lo.log_martians = 1
The system configuration files need to be reloaded for the changes to take effect. To
reload the contents of the files, run the following command:

```text
$ sysctl --system
```

## 1.149 ALMA-09-019490 AlmaLinux OS 9 must be configured to prevent unrestricted mail relaying.

Level: CAT II

Modify the postfix configuration file to restrict client connections to the local network with
the following command:

```text
$ postconf -e 'smtpd_client_restrictions = permit_mynetworks,reject'
```

## 1.150 ALMA-09-019600 AlmaLinux OS 9 must have the nss-tools package installed.

Level: CAT II

The nss-tools package can be installed with the following command:

```text
$ dnf install nss-tools
```

## 1.151 ALMA-09-019710 AlmaLinux OS 9 network interfaces must not be in promiscuous mode.

Level: CAT II

Configure network interfaces to turn off promiscuous mode unless approved by the
ISSO and documented.
Set the promiscuous mode of an interface to off with the following command:

```text
$ ip link set dev <devicename> multicast off promisc off
```

## 1.152 ALMA-09-019820 AlmaLinux OS 9 must use reverse path filtering on all IP interfaces.

Level: CAT II

Configure AlmaLinux OS 9 to use reverse path filtering on all IP interfaces.
Create a numbered *.conf file in /etc/sysctl.d/ with the following content:
net.ipv4.conf.all.rp_filter = 1 net.ipv4.conf.default.rp_filter = 1 net.ipv4.conf.lo.rp_filter =
1
The system configuration files need to be reloaded for the changes to take effect. To
reload the contents of the files, run the following command:

```text
$ sysctl --system
```

## 1.153 ALMA-09-019930 AlmaLinux OS 9 must not send Internet Control Message Protocol (ICMP) redirects.

Level: CAT II

Configure AlmaLinux OS 9 to not allow interfaces to perform ICMP redirects.
Create a numbered *.conf file in /etc/sysctl.d/ with the following content:
net.ipv4.conf.all.send_redirects = 0 net.ipv4.conf.default.send_redirects = 0
net.ipv4.conf.lo.send_redirects = 0 EOF
The system configuration files need to be reloaded for the changes to take effect. To
reload the contents of the files, run the following command:

```text
$ sysctl –system
```

## 1.154 ALMA-09-020040 There must be no .shosts files on AlmaLinux OS 9.

Level: CAT II

Remove any found ".shosts" files from the system.

```text
$ rm /[path]/[to]/[file]/.shosts
```

## 1.155 ALMA-09-020150 There must be no shosts.equiv files on AlmaLinux OS 9.

Level: CAT II

Remove any found "shosts.equiv" files from the system.

```text
$ rm /[path]/[to]/[file]/shosts.equiv
```

## 1.156 ALMA-09-020260 Alma Linux OS 9 must not accept IPv4 source-routed packets by default.

Level: CAT II

Configure AlmaLinux OS 9 to ignore source-routed packets.
Create a numbered *.conf file in /etc/sysctl.d/ with the following content:
net.ipv4.conf.all.accept_source_route = 0 net.ipv4.conf.default.accept_source_route = 0
net.ipv4.conf.lo.accept_source_route = 0 net.ipv6.conf.all.accept_source_route = 0
net.ipv6.conf.default.accept_source_route = 0 net.ipv6.conf.lo.accept_source_route = 0
The system configuration files must be reloaded for the changes to take effect. To
reload the contents of the files, run the following command:

```text
$ sysctl --system
```

## 1.157 ALMA-09-020370 AlmaLinux OS 9 SSH daemon must not allow compression or must only allow compression after successful authentication.

Level: CAT II

Configure the SSH daemon to not allow compression.
Add the following line to "/etc/ssh/sshd_config", or uncomment the line and set the value
to "delayed" or preferably "no":
Compression no
Alternatively, add the setting to an include file if the line "Include
/etc/ssh/sshd_config.d/*.conf" is found at the top of the "/etc/ssh/sshd_config" file:

```text
$ echo 'Compression no' > /etc/ssh/sshd_config.d/40-compression.conf
```

Restart the SSH daemon for the settings to take effect:

```text
$ systemctl restart sshd.service
```

## 1.158 ALMA-09-020480 The AlmaLinux OS 9 SSH server configuration file must be group-owned by root.

Level: CAT II

Configure the SSHD config files to be group-owned by root with the following command:

```text
$ chgrp root /etc/ssh/sshd_config /etc/ssh/sshd_config.d/*.conf
```

## 1.159 ALMA-09-020590 The AlmaLinux OS 9 SSH server configuration file must be owned by root.

Level: CAT II

Configure the SSHD config files to be owned by root with the following command:

```text
$ chown root /etc/ssh/sshd_config /etc/ssh/sshd_config.d/*.conf
```

## 1.160 ALMA-09-020700 AlmaLinux OS 9 SSH server configuration files must have mode 0600 or less permissive.

Level: CAT II

Configure the SSHD config files to have "0600" permissions with the following
command:

```text
$ chmod 0600 /etc/ssh/sshd_config /etc/ssh/sshd_config.d/*.conf
```

## 1.161 ALMA-09-020810 AlmaLinux OS 9 must not allow a noncertificate trusted host SSH logon to the system.

Level: CAT II

Configure the AlmaLinux OS 9 SSH daemon to not allow a noncertificate trusted host
SSH logon to the system with the following command:
Add the following line to "/etc/ssh/sshd_config", or uncomment the line and set the value
to "no":
HostbasedAuthentication no
Alternatively, add the setting to an include file if the line "Include
/etc/ssh/sshd_config.d/*.conf" is found at the top of the "/etc/ssh/sshd_config" file:

```text
$ echo 'HostbasedAuthentication no' > /etc/ssh/sshd_config.d/40-hostbasedauthentication.conf
```

Restart the SSH daemon for the settings to take effect:

```text
$ systemctl restart sshd.service
```

## 1.162 ALMA-09-020920 AlmaLinux OS 9 SSH private host key files must have mode 0640 or less permissive.

Level: CAT II

Configure the mode of SSH private host key files under "/etc/ssh" to "0640" with the
following command:

```text
$ chmod 0640 /etc/ssh/ssh_host*key
```

Restart the SSH daemon for the changes to take effect:

```text
$ systemctl restart sshd.service
```

## 1.163 ALMA-09-021030 AlmaLinux OS 9 SSH public host key files must have mode 0644 or less permissive.

Level: CAT II

Change the mode of public host key files under "/etc/ssh" to "0644" with the following
command:

```text
$ chmod 0644 /etc/ssh/*key.pub
```

Restart the SSH daemon for the changes to take effect:

```text
$ systemctl restart sshd.service
```

## 1.164 ALMA-09-021140 AlmaLinux OS 9 SSH daemon must not allow known hosts authentication.

Level: CAT II

Configure the SSH daemon to not allow known hosts authentication.
Add the following line to "/etc/ssh/sshd_config", or uncomment the line and set the value
to "yes":
IgnoreUserKnownHosts yes
Alternatively, add the setting to an include file if the line "Include
/etc/ssh/sshd_config.d/*.conf" is found at the top of the "/etc/ssh/sshd_config" file:

```text
$ echo 'IgnoreUserKnownHosts yes' > /etc/ssh/sshd_config.d/40-knownhosts.conf
```

Restart the SSH daemon for the settings to take effect:

```text
$ systemctl restart sshd.service
```

## 1.165 ALMA-09-021250 AlmaLinux OS 9 SSH daemon must display the date and time of the last successful account logon upon an SSH logon.

Level: CAT II

Configure the SSH daemon to provide users with feedback on when account accesses
last occurred.
Add the following line to "/etc/ssh/sshd_config", or uncomment the line and set the value
to "yes":
PrintLastLog yes
Alternatively, add the setting to an include file if the line "Include
/etc/ssh/sshd_config.d/*.conf" is found at the top of the "/etc/ssh/sshd_config" file:

```text
$ echo 'PrintLastLog yes' > /etc/ssh/sshd_config.d/40-lastlog.conf
```

Restart the SSH daemon for the settings to take effect:

```text
$ systemctl restart sshd.service
```

## 1.166 ALMA-09-021360 AlmaLinux OS 9 SSH daemon must not allow rhosts authentication.

Level: CAT II

Configure the SSH daemon to not allow rhosts authentication.
Add the following line to "/etc/ssh/sshd_config", or uncomment the line and set the value
to "yes":
IgnoreRhosts yes
Alternatively, add the setting to an include file if the line "Include
/etc/ssh/sshd_config.d/*.conf" is found at the top of the "/etc/ssh/sshd_config" file:

```text
$ echo 'IgnoreRhosts yes' > /etc/ssh/sshd_config.d/40-rhosts.conf
```

Restart the SSH daemon for the settings to take effect:

```text
$ systemctl restart sshd.service
```

## 1.167 ALMA-09-021470 AlmaLinux OS 9 SSH daemon must disable remote X connections for interactive users.

Level: CAT II

Configure the SSH daemon to not allow X11 forwarding.
Add the following line to "/etc/ssh/sshd_config", or uncomment the line and set the value
to "no":
X11forwarding no
Alternatively, add the setting to an include file if the line "Include
/etc/ssh/sshd_config.d/*.conf" is found at the top of the "/etc/ssh/sshd_config" file:

```text
$ echo 'X11forwarding no' > /etc/ssh/sshd_config.d/40-x11forwarding.conf
```

Restart the SSH daemon for the settings to take effect:

```text
$ systemctl restart sshd.service
```

## 1.168 ALMA-09-021580 AlmaLinux OS 9 SSH daemon must prevent remote hosts from connecting to the proxy display.

Level: CAT II

Configure the SSH daemon to prevent remote hosts from connecting to the proxy
display.
Add the following line to "/etc/ssh/sshd_config", or uncomment the line and set the value
to "yes":
X11UseLocalhost yes
Alternatively, add the setting to an include file if the line "Include
/etc/ssh/sshd_config.d/*.conf" is found at the top of the "/etc/ssh/sshd_config" file:

```text
$ echo 'X11UseLocalhost yes' > /etc/ssh/sshd_config.d/40-x11local.conf
```

Restart the SSH daemon for the settings to take effect:

```text
$ systemctl restart sshd.service
```

## 1.169 ALMA-09-021690 If the Trivial File Transfer Protocol (TFTP) server is required, the TFTP daemon must be configured to operate in secure mode.

Level: CAT II

Configure the TFTP daemon to operate in secure mode with the following command:

```text
$ systemctl edit tftp.service
```

Insert the following between the two sets of comments, making sure to add the "-s"
option with a nonroot ("/") directory.
[Service] ExecStart= ExecStart=/usr/sbin/in.tftpd -s /tftp

## 1.170 ALMA-09-021800 AlmaLinux OS 9 must enable hardening for the Berkeley Packet Filter (BPF) just-in-time (JIT) compiler.

Level: CAT II

Configure AlmaLinux OS 9 to enable hardening for the BPF JIT compiler.
Create a numbered *.conf file in /etc/sysctl.d/ with the following content:
net.core.bpf_jit_harden = 2
The system configuration files must be reloaded for the changes to take effect. To
reload the contents of the files, run the following command:

```text
$ sysctl –system
```

## 1.171 ALMA-09-021910 AlmaLinux OS 9 effective dconf policy must match the policy keyfiles.

Level: CAT II

Update the dconf databases by running the following command:

```text
$ dconf update
```

## 1.172 ALMA-09-022020 AlmaLinux OS 9 must be configured so that all system device files are correctly labeled to prevent unauthorized modification.

Level: CAT II

Restore the SELinux policy for the affected device file from the system policy database
using the following command:

```text
$ restorecon -v <device_path>
```

Substituting "\<device_path\>" with the path to the affected device file (from the output of
the previous commands). An example device file path would be "/dev/ttyUSB0". If the
output of the above command does not indicate that the device was relabeled to a more
specific SELinux type label, then the SELinux policy of the system must be updated with
more specific policy for the device class specified. If a package was used to install
support for a device class, that package could be reinstalled using the following
command:

```text
$ dnf reinstall <package_name>
```

If a package was not used to install the SELinux policy for a given device class, then it
must be generated manually and provide specific type labels.

## 1.173 ALMA-09-022130 All AlmaLinux OS 9 local initialization files must have mode 0740 or less permissive.

Level: CAT II

Set the mode of the local initialization files to "0740" with the following command:
Note: The example will be for the "testuser" account, who has a home directory of
"/home/testuser".

```text
$ chmod 0740 /home/testuser/.<INIT_FILE>
```

## 1.174 ALMA-09-022240 AlmaLinux OS 9 must have the gnutls-utils package installed.

Level: CAT II

The gnutls-utils package can be installed with the following command:

```text
$ dnf install gnutls-utils
```

## 1.175 ALMA-09-022350 The kdump service on AlmaLinux OS 9 must be disabled.

Level: CAT II

Disable the kdump service with the following command:

```text
$ systemctl mask --now kdump
```

## 1.176 ALMA-09-022460 AlmaLinux OS 9 must disable the ability of a user to restart the system from the login screen.

Level: CAT II

Configure AlmaLinux OS 9 to disable a user's ability to restart the system.
Add or update the [org/gnome/settings-daemon/] section of the /etc/dconf/db/local.d/00-
security-settings" database file and add or update the following lines:
[org/gnome/login-screen] disable-restart-buttons=true
Then update the dconf system databases:

```text
$ dconf update
```

## 1.177 ALMA-09-022570 AlmaLinux OS 9 must prevent a user from overriding the disable-restart-buttons setting for the graphical user interface.

Level: CAT II

Configure AlmaLinux OS 9 to prevent a user from overriding the disable-restart-buttons
setting for graphical user interfaces.
Create a database to contain the systemwide graphical user logon settings (if it does
not already exist) with the following command:

```text
$ touch /etc/dconf/db/local.d/locks/session
```

Add the following line to prevent nonprivileged users from modifying it:
/org/gnome/login-screen/disable-restart-buttons
Run the following command to update the database:

```text
$ dconf update
```

## 1.178 ALMA-09-022680 AlmaLinux OS 9 must prevent special devices on file systems that are used with removable media.

Level: CAT II

Configure the "/etc/fstab" to use the "nodev" option on file systems that are associated
with removable media.

## 1.179 ALMA-09-022790 AlmaLinux OS 9 must prevent code from being executed on file systems that are used with removable media.

Level: CAT II

Configure the "/etc/fstab" to use the "noexec" option on file systems that are associated
with removable media.

## 1.180 ALMA-09-022900 AlmaLinux OS 9 must prevent files with the setuid and setgid bit set from being executed on file systems that are used with removable media.

Level: CAT II

Configure the "/etc/fstab" to use the "nosuid" option on file systems that are associated
with removable media.

## 1.181 ALMA-09-023010 AlmaLinux OS 9 must disable the use of user namespaces.

Level: CAT II

Configure AlmaLinux OS 9 to disable the use of user namespaces by adding the
following line to a file, in the "/etc/sysctl.d" directory:
user.max_user_namespaces = 0
The system configuration files need to be reloaded for the changes to take effect. To
reload the contents of the files, run the following command:

```text
$ sudo sysctl --system
```

## 1.182 ALMA-09-023120 AlmaLinux OS 9 must prevent special devices on file systems that are imported via Network File System (NFS).

Level: CAT II

Update each NFS mounted file system to use the "nodev" option on file systems that
are being imported via NFS.

## 1.183 ALMA-09-023230 AlmaLinux OS 9 must prevent code execution on file systems that are imported via Network File System (NFS).

Level: CAT II

Update each NFS mounted file system to use the "noexec" option on file systems that
are being imported via NFS.

## 1.184 ALMA-09-023450 AlmaLinux OS 9 must prevent files with the setuid and setgid bit set from being executed on file systems that are imported via Network File System (NFS).

Level: CAT II

Update each NFS mounted file system to use the "nosuid" option on file systems that
are being imported via NFS.

## 1.185 ALMA-09-023560 AlmaLinux OS 9 must configure a DNS processing mode set be Network Manager.

Level: CAT II

Configure NetworkManager in AlmaLinux OS 9 to use a DNS mode.
In "/etc/NetworkManager/NetworkManager.conf" add the following line in the "[main]"
section:
dns = none
NetworkManager must be reloaded for the change to take effect.

```text
$ systemctl reload NetworkManager
```

## 1.186 ALMA-09-023670 AlmaLinux OS 9 systems using Domain Name Servers (DNS) resolution must have at least two name servers configured.

Level: CAT II

Configure the operating system to use two or more name servers for DNS resolution
based on the DNS mode of the system.
If the NetworkManager DNS mode is set to "none" in the [main] section of
/etc/NetworkManager/NetworkManager.conf, then add the following lines to
"/etc/resolv.conf":
nameserver [name server 1] nameserver [name server 2]
Replace [name server 1] and [name server 2] with the IPs of two different DNS
resolvers.
If the NetworkManager DNS mode is set to "default", then add two DNS servers to a
NetworkManager connection using the following commands:

```text
$ nmcli connection modify [connection name] ipv4.dns [name server 1]
$ nmcli connection modify [connection name] ipv4.dns [name server 2]
```

Replace [name server 1] and [name server 2] with the IPs of two different DNS
resolvers. Replace [connection name] with a valid NetworkManager connection name
on the system. Replace "ipv4" with "ipv6" if IPv6 DNS servers are used.

## 1.187 ALMA-09-023780 AlmaLinux OS 9 must prevent special devices on nonroot local partitions.

Level: CAT II

Configure the "/etc/fstab" to use the "nodev" option on all nonroot local partitions.

## 1.188 ALMA-09-023890 The root account must be the only account having unrestricted access to an AlmaLinux OS 9 system.

Level: CAT II

Change the UID of any account on the system, other than root which has a UID of "0".
If the account is associated with system commands or applications, the UID should be
changed to one greater than "0" but less than "1000". Otherwise, assign a UID of
greater than "1000" that has not already been assigned.

## 1.189 ALMA-09-024000 AlmaLinux OS 9 must be configured so that the cryptographic hashes of system files match vendor values.

Level: CAT II

Given the output from the check command, identify the package that provides the
output and reinstall it.
The following trimmed example output shows a package that has failed verification,
been identified, reinstalled, and then passed re-verification:

```text
$ rpm -Va --noconfig | awk '$1 ~ /..5/ && $2 != "c"'
```

S.5....T. /usr/bin/tar

```text
$ dnf whatprovides /usr/bin/tar
```

tar-2:1.34-6.el9_1.x86_64 : GNU file archiving program

```text
$ dnf reinstall tar
$ rpm -Va --noconfig | awk '$1 ~ /..5/ && $2 != "c"'
```

[no output]

## 1.190 ALMA-09-024110 AlmaLinux OS 9 must clear the page allocator to prevent use-after-free attacks.

Level: CAT II

Configure AlmaLinux OS 9 to enable page poisoning with the following commands:

```text
$ grubby --update-kernel=ALL --args="page_poison=1"
```

Add or modify the following line in "/etc/default/grub" to ensure the configuration
survives kernel updates:
GRUB_CMDLINE_LINUX="page_poison=1"

## 1.191 ALMA-09-024330 AlmaLinux OS 9 security patches and updates must be installed and up to date.

Level: CAT II

Install AlmaLinux OS 9 security patches and updates at the organizationally defined
frequency. If system updates are installed via a centralized repository that is configured
on the system, all updates can be installed with the following command:

```text
$ dnf upgrade
```

## 1.192 ALMA-09-024440 AlmaLinux OS 9 policycoreutils-python-utils package must be installed.

Level: CAT II

Install the policycoreutils-python-utils package with the following command:

```text
$ dnf install policycoreutils-python-utils
```

## 1.193 ALMA-09-024550 AlmaLinux OS 9 must enable the hardware random number generator entropy gatherer service.

Level: CAT II

Install the rng-tools package with the following command:

```text
$ dnf install rng-tools
```

Then enable the rngd service run the following command:

```text
$ systemctl enable --now rngd
```

## 1.194 ALMA-09-024660 AlmaLinux OS 9 must have the rng-tools package installed.

Level: CAT II

The rng-tools package can be installed with the following command:

```text
$ dnf install rng-tools
```

## 1.195 ALMA-09-024770 The SSH daemon must perform strict mode checking of home directory configuration files.

Level: CAT II

To configure the SSH daemon to perform strict mode checking of home directory
configuration files, add or modify the following line in "/etc/ssh/sshd_config", or
uncomment the line and set the value to "yes":
StrictModes yes
Alternatively, add the setting to an include file if the line "Include
/etc/ssh/sshd_config.d/*.conf" is found at the top of the "/etc/ssh/sshd_config" file:

```text
$ echo "StrictModes yes" > /etc/ssh/sshd_config.d/strictmodes.conf
```

Restart the SSH daemon for the settings to take effect:

```text
$ systemctl restart sshd.service
```

## 1.196 ALMA-09-024990 AlmaLinux OS 9 system accounts must not have an interactive login shell.

Level: CAT II

Configure AlmaLinux OS 9 so that all noninteractive accounts on the system do not
have an interactive shell assigned to them.
If the system account needs a shell assigned for mission operations, document the
need with the ISSO.
Run the following command to disable the interactive shell for a specific noninteractive
user account, replacing \<user\> with the user that has a login shell.

```text
$ usermod --shell /sbin/nologin <user>
```

Do not perform the steps in this section on the root account. Doing so will cause the
system to become inaccessible.

## 1.197 ALMA-09-025100 AlmaLinux OS 9 must use a separate file system for /tmp.

Level: CAT II

Migrate the "/tmp" path onto a separate file system.

## 1.198 ALMA-09-025320 AlmaLinux OS 9 must use a separate file system for /var/log.

Level: CAT II

Migrate the "/var/log" path onto a separate file system.

## 1.199 ALMA-09-025430 AlmaLinux OS 9 must use a separate file system for /var.

Level: CAT II

Migrate the "/var" path onto a separate file system.

## 1.200 ALMA-09-025540 AlmaLinux OS 9 must use a separate file system for /var/tmp.

Level: CAT II

Migrate the "/var/tmp" path onto a separate file system.

## 1.201 ALMA-09-025650 AlmaLinux OS 9 must disable virtual system calls.

Level: CAT II

Document the use of virtual system calls with the ISSO as an operational requirement,
or disable them with the following command:

```text
$ grubby --update-kernel=ALL --args="vsyscall=none"
```

Add or modify the following line in "/etc/default/grub" to ensure the configuration
survives kernel updates:
GRUB_CMDLINE_LINUX="vsyscall=none"

## 1.202 ALMA-09-025760 AlmaLinux OS 9 must use cron logging.

Level: CAT II

Configure "rsyslog" to log all cron messages by adding or updating the following line to
"/etc/rsyslog.conf" or a configuration file in the /etc/rsyslog.d/ directory:
cron.* /var/log/cron
The rsyslog daemon must be restarted for the changes to take effect:

```text
$ systemctl restart rsyslog.service
```

## 1.203 ALMA-09-025870 AlmaLinux OS 9 must be configured so that the rsyslog daemon does not accept log messages from other servers unless the server is being used for log aggregation.

Level: CAT II

Configure AlmaLinux OS 9 to not receive remote logs using rsyslog.
Remove the lines in /etc/rsyslog.conf and any files in the /etc/rsyslog.d directory that
match any of the following: InputTCPServerRun UDPServerRun RELPServerRun
module(load="imtcp") module(load="imudp") module(load="imrelp") input(type="imudp"
port="514") input(type="imtcp" port="514") input(type="imrelp" port="514")
The rsyslog daemon must be restarted for the changes to take effect:

```text
$ sudo systemctl restart rsyslog.service
```

## 1.204 ALMA-09-025980 AlmaLinux OS 9 must prevent files with the setuid and setgid bit set from being executed on file systems that contain user home directories.

Level: CAT II

Modify "/etc/fstab" to use the "nosuid" option on the "/home" directory.

## 1.205 ALMA-09-026090 AlmaLinux OS 9 must prevent device files from being interpreted on file systems that contain user home directories.

Level: CAT II

Modify "/etc/fstab" to use the "nodev" option on the "/home" directory.

## 1.206 ALMA-09-026200 AlmaLinux OS 9 must prevent files with the setuid and setgid bit set from being executed on the /boot/efi directory.

Level: CAT II

Modify "/etc/fstab" to use the "nosuid" option on the "/boot/efi" directory.

## 1.207 ALMA-09-026310 AlmaLinux OS 9 must mount /boot with the nodev option.

Level: CAT II

Modify "/etc/fstab" to use the "nodev" option on the "/boot" directory.

## 1.208 ALMA-09-026420 AlmaLinux OS 9 must prevent files with the setuid and setgid bit set from being executed on the /boot directory.

Level: CAT II

Modify "/etc/fstab" to use the "nosuid" option on the "/boot" directory.

## 1.209 ALMA-09-026530 AlmaLinux OS 9 must mount /dev/shm with the nodev option.

Level: CAT II

Modify "/etc/fstab" to use the "nodev" option on the "/dev/shm" file system.

## 1.210 ALMA-09-026640 AlmaLinux OS 9 must mount /dev/shm with the noexec option.

Level: CAT II

Modify "/etc/fstab" to use the "noexec" option on the "/dev/shm" file system.

## 1.211 ALMA-09-026750 AlmaLinux OS 9 must mount /dev/shm with the nosuid option.

Level: CAT II

Modify "/etc/fstab" to use the "nosuid" option on the "/dev/shm" file system.

## 1.212 ALMA-09-026860 AlmaLinux OS 9 must mount /tmp with the nodev option.

Level: CAT II

Modify "/etc/fstab" to use the "nodev" option on the "/tmp" directory.

## 1.213 ALMA-09-026970 AlmaLinux OS 9 must mount /tmp with the noexec option.

Level: CAT II

Modify "/etc/fstab" to use the "noexec" option on the "/tmp" directory.

## 1.214 ALMA-09-027080 AlmaLinux OS 9 must mount /tmp with the nosuid option.

Level: CAT II

Modify "/etc/fstab" to use the "nosuid" option on the "/tmp" directory.

## 1.215 ALMA-09-027190 AlmaLinux OS 9 must mount /var/log/audit with the nodev option.

Level: CAT II

Modify "/etc/fstab" to use the "nodev" option on the "/var/log/audit" directory.

## 1.216 ALMA-09-027300 AlmaLinux OS 9 must mount /var/log/audit with the noexec option.

Level: CAT II

Modify "/etc/fstab" to use the "noexec" option on the "/var/log/audit" directory.

## 1.217 ALMA-09-027410 AlmaLinux OS 9 must mount /var/log/audit with the nosuid option.

Level: CAT II

Modify "/etc/fstab" to use the "nosuid" option on the "/var/log/audit" directory.

## 1.218 ALMA-09-027520 AlmaLinux OS 9 must mount /var/log with the nodev option.

Level: CAT II

Modify "/etc/fstab" to use the "nodev" option on the "/var/log" directory.

## 1.219 ALMA-09-027630 AlmaLinux OS 9 must mount /var/log with the noexec option.

Level: CAT II

Modify "/etc/fstab" to use the "noexec" option on the "/var/log" directory.

## 1.220 ALMA-09-027740 AlmaLinux OS 9 must mount /var/log with the nosuid option.

Level: CAT II

Modify "/etc/fstab" to use the "nosuid" option on the "/var/log" directory.

## 1.221 ALMA-09-027850 AlmaLinux OS 9 must mount /var with the nodev option.

Level: CAT II

Modify "/etc/fstab" to use the "nodev" option on the "/var" directory.

## 1.222 ALMA-09-027960 AlmaLinux OS 9 must mount /var/tmp with the nodev option.

Level: CAT II

Modify "/etc/fstab" to use the "nodev" option on the "/var/tmp" directory.

## 1.223 ALMA-09-028070 AlmaLinux OS 9 must mount /var/tmp with the noexec option.

Level: CAT II

Modify "/etc/fstab" to use the "noexec" option on the "/var/tmp" directory.

## 1.224 ALMA-09-028180 AlmaLinux OS 9 must mount /var/tmp with the nosuid option.

Level: CAT II

Modify "/etc/fstab" to use the "nosuid" option on the "/var/tmp" directory.

## 1.225 ALMA-09-028290 AlmaLinux OS 9 fapolicy module must be enabled.

Level: CAT II

Enable the fapolicyd with the following command:

```text
$ systemctl enable --now fapolicyd
```

## 1.226 ALMA-09-028400 AlmaLinux OS 9 fapolicy module must be installed.

Level: CAT II

Install the fapolicyd package with the following command:

```text
$ dnf install fapolicyd
```

## 1.227 ALMA-09-028510 AlmaLinux OS 9 must disable remote management of the chrony daemon.

Level: CAT II

Configure AlmaLinux OS 9 to disable remote management of the chrony daemon by
adding/modifying the following line in the /etc/chrony.conf file:
cmdport 0

## 1.228 ALMA-09-028620 AlmaLinux OS 9 must prevent the chrony daemon from acting as a server.

Level: CAT II

Configure AlmaLinux OS 9 to disable the chrony daemon from acting as a server by
adding/modifying the following line in the /etc/chrony.conf file:
port 0

## 1.229 ALMA-09-028730 AlmaLinux OS 9 must not have the iprutils package installed.

Level: CAT II

Remove the iprutils package with the following command:

```text
$ dnf remove iprutils
```

## 1.230 ALMA-09-028840 AlmaLinux OS 9 must not have the quagga package installed.

Level: CAT II

Remove the quagga package with the following command:

```text
$ dnf remove quagga
```

## 1.231 ALMA-09-028950 AlmaLinux OS 9 must not have the sendmail package installed.

Level: CAT II

Remove the sendmail package with the following command:

```text
$ dnf remove sendmail
```

## 1.232 ALMA-09-029170 AlmaLinux OS 9 must not have a Trivial File Transfer Protocol (TFTP) client package installed.

Level: CAT II

Remove the tftp package with the following command:

```text
$ dnf remove tftp
```

## 1.233 ALMA-09-029390 AlmaLinux OS 9 must not have the cups package installed.

Level: CAT II

Remove the cups package with the following command:

```text
$ dnf remove cups
```

## 1.234 ALMA-09-029500 AlmaLinux OS 9 must not have the gssproxy package installed.

Level: CAT II

Remove the gssproxy package with the following command:

```text
$ dnf remove gssproxy
```

## 1.235 ALMA-09-029610 AlmaLinux OS 9 must disable the Asynchronous Transfer Mode (ATM) kernel module.

Level: CAT II

To configure the system to prevent the atm kernel module from being loaded, run the
following command:

```text
$ cat << EOF | tee /etc/modprobe.d/atm.conf
```

install atm /bin/false blacklist atm EOF

## 1.236 ALMA-09-029720 AlmaLinux OS 9 must be configured to disable Bluetooth.

Level: CAT II

To configure the system to prevent the Bluetooth kernel module from being loaded, run
the following command:

```text
$ cat << EOF | tee  /etc/modprobe.d/bluetooth.conf
```

install bluetooth /bin/false blacklist bluetooth EOF

## 1.237 ALMA-09-029830 AlmaLinux OS 9 must disable the Controller Area Network (CAN) kernel module.

Level: CAT II

To configure the system to prevent the can kernel module from being loaded, run the
following command:

```text
$ cat << EOF | tee /etc/modprobe.d/can.conf
```

install can /bin/false blacklist can EOF

## 1.238 ALMA-09-029940 AlmaLinux OS 9 must disable mounting of cramfs.

Level: CAT II

To configure the system to prevent the cramfs kernel module from being loaded, create
a *.conf file in /etc/modprobe.d/ with the following content:
install cramfs /bin/false blacklist cramfs

## 1.239 ALMA-09-030050 AlmaLinux OS 9 must disable the Stream Control Transmission Protocol (SCTP) kernel module.

Level: CAT II

To configure the system to prevent the SCTP kernel module from being loaded, run the
following command:

```text
$ cat << EOF | tee /etc/modprobe.d/sctp.conf
```

install sctp /bin/false blacklist sctp EOF

## 1.240 ALMA-09-030160 AlmaLinux OS 9 must disable mounting of squashfs.

Level: CAT II

To configure the system to prevent the squashfs kernel module from being loaded,
create a *.conf file in /etc/modprobe.d/ with the following content:
install squashfs /bin/false blacklist squashfs

## 1.241 ALMA-09-030270 AlmaLinux OS 9 must disable the Transparent Inter Process Communication (TIPC) kernel module.

Level: CAT II

To configure the system to prevent the TIPC kernel module from being loaded, run the
following command:

```text
$ cat << EOF | tee /etc/modprobe.d/tipc.conf
```

install tipc /bin/false blacklist tipc EOF

## 1.242 ALMA-09-030380 AlmaLinux OS 9 must disable mounting of udf.

Level: CAT II

To configure the system to prevent the udf kernel module from being loaded, create a
*.conf file in /etc/modprobe.d/ with the following content:
install udf /bin/false blacklist udf

## 1.243 ALMA-09-030490 Cameras must be disabled or covered when not in use.

Level: CAT II

To configure the system to prevent the uvcvideo kernel module from being loaded, run
the following command:

```text
$ cat << EOF | tee /etc/modprobe.d/uvcvideo.conf
```

install uvcvideo /bin/false blacklist uvcvideo EOF

## 1.244 ALMA-09-030600 AlmaLinux OS 9 must not have the nfs-utils package installed.

Level: CAT II

Remove the nfs-utils package with the following command:

```text
$ dnf remove nfs-utils
```

## 1.245 ALMA-09-030710 AlmaLinux OS 9 must not have the rsh package installed.

Level: CAT II

Remove the rsh package with the following command:

```text
$ dnf remove rsh
```

## 1.246 ALMA-09-030820 AlmaLinux OS 9 must not install packages from the Extra Packages for Enterprise Linux (EPEL) repository.

Level: CAT II

The repo package can be manually removed with the following command:

```text
$ sudo dnf remove epel-release
```

Configure AlmaLinux 9 to disable use of the EPEL repository with the following
command:

```text
$ sudo dnf config-manager --set-disabled epel
```

## 1.247 ALMA-09-030930 AlmaLinux OS 9 must not have the tuned package installed.

Level: CAT II

Remove the tuned package with the following command:

```text
$ dnf remove tuned
```

## 1.248 ALMA-09-031040 A graphical display manager must not be installed on AlmaLinux OS 9 unless approved.

Level: CAT II

Document the requirement for a graphical user interface with the ISSO or remove all
xorg packages with the following command:
Warning: If accessing the system through the graphical user interface, change to the
multi-user.target with the following command:

```text
$ systemctl isolate multi-user.target
```

Warning: Removal of the graphical user interface will immediately render it useless. The
following commands must not be run from a virtual terminal emulator in the graphical
interface.

```text
$ dnf remove "xorg*"
$ systemctl set-default multi-user.target
```

## 1.249 ALMA-09-031150 AlmaLinux OS 9 must not have the ypserv package installed.

Level: CAT II

Remove the ypserv package with the following command:

```text
$ dnf remove ypserv
```

## 1.250 ALMA-09-031260 AlmaLinux OS 9 must not have the avahi package installed.

Level: CAT II

Remove the avahi package with the following command:

```text
$ dnf remove avahi
```

## 1.251 ALMA-09-031370 AlmaLinux OS 9 must be configured to disable USB mass storage.

Level: CAT II

To configure the system to prevent the usb-storage kernel module from being loaded,
run the following command:

```text
$ cat << EOF | tee /etc/modprobe.d/usb-storage.conf
```

install usb-storage /bin/false blacklist usb-storage EOF

## 1.252 ALMA-09-031700 AlmaLinux OS 9 must have the firewalld package installed.

Level: CAT II

Install the "firewalld" package using the following command:

```text
$ dnf install firewalld
```

## 1.253 ALMA-09-031920 AlmaLinux OS 9 must require users to provide authentication for privilege escalation.

Level: CAT II

Configure AlmaLinux OS 9 to not allow users to execute privileged actions without
authenticating.
Remove any occurrence of "!authenticate" found in the "/etc/sudoers" file or files in the
"/etc/sudoers.d" directory with the following command:

```text
$ sed -i '/\!authenticate/ s/^/# /g' /etc/sudoers /etc/sudoers.d/*
```

## 1.254 ALMA-09-032030 AlmaLinux OS 9 must require users to provide a password for privilege escalation.

Level: CAT II

Configure AlmaLinux OS 9 to not allow users to execute privileged actions without
authenticating with a password.
Remove any occurrence of "NOPASSWD" found in the "/etc/sudoers" file or files in the
"/etc/sudoers.d" directory using the following command:

```text
$ sed -i '/NOPASSWD/ s/^/# /g' /etc/sudoers /etc/sudoers.d/*
```

## 1.255 ALMA-09-032140 AlmaLinux OS 9 must not be configured to bypass password requirements for privilege escalation.

Level: CAT II

Configure the operating system to require users to supply a password for privilege
escalation.
Remove any occurrences of " pam_succeed_if " in the "/etc/pam.d/sudo" file.

## 1.256 ALMA-09-032250 AlmaLinux OS 9 must require reauthentication when using the "sudo" command.

Level: CAT II

Configure AlmaLinux OS 9 to reauthenticate "sudo" commands after the specified
timeout:
Add the following line to "/etc/sudoers" or a file within "/etc/sudoers.d/":
Defaults timestamp_timeout=0

## 1.257 ALMA-09-032470 AlmaLinux OS 9 must restrict the use of the "su" command.

Level: CAT II

Configure AlmaLinux OS 9 to require users to be in the "wheel" group to run "su"
command.
In the "/etc/pam.d/su" file, uncomment the "pam_wheel.so" line as per the instructions in
the file:
Uncomment the following line to require a user to be in the "wheel" group.
#auth required pam_wheel.so use_uid
If necessary, create a "wheel" group and add administrative users to the group.

## 1.258 ALMA-09-032910 Groups must have unique Group IDs (GIDs).

Level: CAT II

Provide each group that has a duplicate GID with a unique GID using the "groupmod"
command, for example:

```text
$ groupmod -g 1002 mygroup
```

## 1.259 ALMA-09-033020 Duplicate User IDs (UIDs) must not exist for interactive users.

Level: CAT II

Provide each interactive user that has a duplicate UID with a unique UID using the
"usermod" command, for example:

```text
$ usermod -u 1002 myuser
```

## 1.260 ALMA-09-033130 All AlmaLinux OS 9 interactive users must have a primary group that exists.

Level: CAT II

Configure the system so that all GIDs referenced in "/etc/passwd" are defined in
"/etc/group".

## 1.261 ALMA-09-033240 AlmaLinux OS 9 SSHD must accept public key authentication.

Level: CAT II

Configure the SSH daemon to accept public key encryption.
Add the following line to "/etc/ssh/sshd_config", or uncomment the line and set the value
to "yes":
PubkeyAuthentication yes
Alternatively, add the setting to an include file if the line "Include
/etc/ssh/sshd_config.d/*.conf" is found at the top of the "/etc/ssh/sshd_config" file:

```text
$ cat << EOF | tee /etc/ssh/sshd_config.d/pubkey.conf
```

PubkeyAuthentication yes EOF
Restart the SSH daemon for the settings to take effect:

```text
$ systemctl restart sshd.service
```

## 1.262 ALMA-09-033350 AlmaLinux OS 9 must have the opensc package installed.

Level: CAT II

The opensc package can be installed with the following command:

```text
$ dnf install opensc
```

## 1.263 ALMA-09-033460 The pcscd socket on AlmaLinux OS 9 must be active.

Level: CAT II

To enable pcscd run the following command:

```text
$ systemctl enable --now pcscd.socket
$ systemctl enable --now pcscd.service
```

The pcscd service will be enabled when software tries to access the socket.

## 1.264 ALMA-09-033570 AlmaLinux OS 9 must have the pcsc-lite package installed.

Level: CAT II

The pcsc-lite package can be installed with the following command:

```text
$ dnf install pcsc-lite
```

## 1.265 ALMA-09-033680 AlmaLinux OS 9 must implement certificate status checking for multifactor authentication.

Level: CAT II

Edit the file "/etc/sssd/sssd.conf" or a "*.conf" file within the "/etc/sssd/conf.d/" directory
and add or edit the following line within the [sssd] section:
certificate_verification = ocsp_dgst=sha512

## 1.266 ALMA-09-033790 AlmaLinux OS 9 must enable certificate based smart card authentication.

Level: CAT II

Edit the file "/etc/sssd/sssd.conf" or a "*.conf" file within the "/etc/sssd/conf.d/" directory
and add or edit the following line within the [pam] section:
pam_cert_auth = True

## 1.267 ALMA-09-034010 AlmaLinux OS 9 must have the openssl-pkcs11 package installed.

Level: CAT II

The openssl-pkcs11 package can be installed with the following command:

```text
$ dnf install openssl-pkcs11
```

## 1.268 ALMA-09-034120 AlmaLinux OS 9 SSHD must not allow blank passwords.

Level: CAT II

Configure the SSH daemon to prevent users logging in with blank passwords.
Add the following line to "/etc/ssh/sshd_config", or uncomment the line and set the value
to "yes":
PermitEmptyPasswords no
Alternatively, add the setting to an include file if the line "Include
/etc/ssh/sshd_config.d/*.conf" is found at the top of the "/etc/ssh/sshd_config" file:

```text
$ cat << EOF | tee /etc/ssh/sshd_config.d/emptypasswords.conf
```

PermitEmptyPasswords no EOF
Restart the SSH daemon for the settings to take effect:

```text
$ systemctl restart sshd.service
```

## 1.269 ALMA-09-034340 AlmaLinux OS 9 must use the CAC smart card driver.

Level: CAT II

Configure AlmaLinux OS 9 to load the CAC driver.
Add or modify the following line in the "/etc/opensc.conf" file:
card_drivers = cac;

## 1.270 ALMA-09-034780 AlmaLinux OS 9 must not permit direct logons to the root account using remote access via SSH.

Level: CAT II

To configure the system to prevent users from logging on directly as root over SSH, add
or modify the following line in "/etc/ssh/sshd_config":
PermitRootLogin no
Alternatively, add the setting to an include file if the line "Include
/etc/ssh/sshd_config.d/*.conf" is found at the top of the "/etc/ssh/sshd_config" file:

```text
$ echo "PermitRootLogin no" > /etc/ssh/sshd_config.d/root.conf
```

Restart the SSH daemon for the settings to take effect:

```text
$ systemctl restart sshd.service
```

## 1.271 ALMA-09-034890 AlmaLinux OS 9 must disable the graphical user interface automount function unless required.

Level: CAT II

Configure the GNOME desktop to disable automated mounting of removable media.
The dconf settings can be edited in the /etc/dconf/db/* location.
Update the [org/gnome/desktop/media-handling] section of the "/etc/dconf/db/local.d/00-
security-settings" database file and add or update the following lines:
[org/gnome/desktop/media-handling] automount-open=false
Then update the dconf system databases:

```text
$ dconf update
```

## 1.272 ALMA-09-035000 AlmaLinux OS 9 must prevent a user from overriding the disabling of the graphical user interface automount function.

Level: CAT II

Configure the GNOME desktop to not allow a user to change the setting that disables
automated mounting of removable media.
Add the following line to "/etc/dconf/db/local.d/locks/00-security-settings-lock" to prevent
user modification:
/org/gnome/desktop/media-handling/automount-open
Then update the dconf system databases:

```text
$ dconf update
```

## 1.273 ALMA-09-035110 AlmaLinux OS 9 must prevent a user from overriding the disabling of the graphical user interface autorun function.

Level: CAT II

Configure the GNOME desktop to not allow a user to change the setting that disables
autorun on removable media.
Add the following line to "/etc/dconf/db/local.d/locks/00-security-settings-lock" to prevent
user modification:
/org/gnome/desktop/media-handling/autorun-never
Then update the dconf system databases:

```text
$ dconf update
```

## 1.274 ALMA-09-035210 AlmaLinux OS 9 must have the USBGuard package installed.

Level: CAT II

Install the usbguard package with the following command:

```text
$ dnf install usbguard
```

## 1.275 ALMA-09-035220 AlmaLinux OS 9 must have the USBGuard package enabled.

Level: CAT II

To enable the USBGuard service run the following command:

```text
$ systemctl enable --now usbguard
```

## 1.276 ALMA-09-035440 AlmaLinux OS 9 must block unauthorized peripherals before establishing a connection.

Level: CAT II

Configure the operating system to enable the blocking of unauthorized peripherals with
the following command:
Note: This command will create an allow list for any USB devices currently connect to
the system.

```text
$ usbguard generate-policy --no-hashes | tee /etc/usbguard/rules.conf
```

Note: Enabling and starting USBGuard without properly configuring it for an individual
system will immediately prevent any access over a USB device such as a keyboard or
mouse.

## 1.277 ALMA-09-035550 AlmaLinux OS 9 must not have the autofs package installed.

Level: CAT II

Remove the autofs package with the following command:

```text
$ dnf remove autofs
```

## 1.278 ALMA-09-035660 AlmaLinux OS 9 must disable account identifiers (individuals, groups, roles, and devices) after 35 days of inactivity.

Level: CAT II

Configure AlmaLinux OS 9 to disable account identifiers after 35 days of inactivity after
the password expiration.
Run the following command to change the configuration for useradd:

```text
$ useradd -D -f 35
```

The recommendation is 35 days, but a lower value is acceptable.

## 1.279 ALMA-09-035770 AlmaLinux OS 9 must enforce password complexity by requiring that at least one lowercase character be used.

Level: CAT II

Configure AlmaLinux OS 9 to enforce password complexity by requiring at least one
lowercase character be used by setting the "lcredit" option.
Add or update the following line in the "/etc/security/pwquality.conf" file or a
configuration file in the "/etc/security/pwquality.conf.d/" directory:
lcredit = -1
Remove any configurations that conflict with the above value.

## 1.280 ALMA-09-035880 AlmaLinux OS 9 must ensure the password complexity module is enabled in the password-auth file.

Level: CAT II

Configure AlmaLinux OS 9 to use "pwquality" to enforce password complexity rules.
Add the following line to the "/etc/pam.d/system-auth" and "/etc/pam.d/password-auth"
files (or modify the line to have the required value):
password required pam_pwquality.so retry=3

## 1.281 ALMA-09-035990 AlmaLinux OS 9 must ensure the password complexity module in the system-auth file is configured for three retries or less.

Level: CAT II

Configure AlmaLinux OS 9 to limit the "pwquality" retry option to "3".
Add the following line to the "/etc/pam.d/system-auth" and "/etc/pam.d/password-auth"
files (or modify the line to have the required value):
password required pam_pwquality.so retry=3

## 1.282 ALMA-09-036100 AlmaLinux OS 9 must enforce password complexity rules for the root account.

Level: CAT II

Configure AlmaLinux OS 9 to enforce password complexity on the root account.
Add or update the following line in /etc/security/pwquality.conf:
enforce_for_root
Note: Unlike most Linux tools, pam_pwquality does not override its defaults with those
in a drop-in file, so edit /etc/security/pwquality.conf and not use a file in
/etc/security/pwquality.conf.d/ or comment out the setting in /etc/security/pwquality.conf
if using a drop-in file.

## 1.283 ALMA-09-036210 AlmaLinux OS 9 must enforce password complexity by requiring that at least one uppercase character be used.

Level: CAT II

Configure AlmaLinux OS 9 to enforce password complexity by requiring at least one
uppercase character be used by setting the "ucredit" option.
Add or update the following line in the "/etc/security/pwquality.conf" file or a
configuration file in the "/etc/security/pwquality.conf.d/" directory:
ucredit = -1
Remove any configurations that conflict with the above value.

## 1.284 ALMA-09-036320 AlmaLinux OS 9 must enforce password complexity by requiring that at least one special character be used.

Level: CAT II

Configure AlmaLinux OS 9 to enforce password complexity by requiring at least one
special character be used by setting the "ocredit" option.
Add or update the following line in the "/etc/security/pwquality.conf" file or a
configuration file in the "/etc/security/pwquality.conf.d/" directory:
ocredit = -1
Remove any configurations that conflict with the above value.

## 1.285 ALMA-09-036540 AlmaLinux OS 9 passwords must be created with a minimum of 15 characters.

Level: CAT II

Configure AlmaLinux OS 9 to require a minimum 15-character password length by
setting the "minlen" option.
Add or update the following line in the "/etc/security/pwquality.conf" file or a
configuration file in the "/etc/security/pwquality.conf.d/" directory:
minlen = 15
Remove any configurations that conflict with the above value.

## 1.286 ALMA-09-036650 AlmaLinux OS 9 must enforce password complexity by requiring that at least one numeric character be used.

Level: CAT II

Configure AlmaLinux OS 9 to enforce password complexity by requiring at least one
numeric character be used by setting the "dcredit" option.
Add or update the following line in the "/etc/security/pwquality.conf" file or a
configuration file in the "/etc/security/pwquality.conf.d/" directory:
dcredit = -1
Remove any configurations that conflict with the above value.

## 1.287 ALMA-09-036760 AlmaLinux OS 9 must require the change of at least four character classes when passwords are changed.

Level: CAT II

Configure AlmaLinux OS 9 to require the change of at least four character classes when
passwords are changed by setting the "minclass" option.
Add the following line to "/etc/security/pwquality.conf" (or modify the line to have the
required value):
minclass = 4

## 1.288 ALMA-09-036870 AlmaLinux OS 9 must require the maximum number of repeating characters be limited to three when passwords are changed.

Level: CAT II

Configure AlmaLinux OS 9 to require the change of the number of repeating
consecutive characters when passwords are changed by setting the "maxrepeat"
option.
Add the following line to "/etc/security/pwquality.conf" (or modify the line to have the
required value):
maxrepeat = 3

## 1.289 ALMA-09-036980 AlmaLinux OS 9 must require the maximum number of repeating characters of the same character class be limited to four when passwords are changed.

Level: CAT II

Configure AlmaLinux OS 9 to require the change of the number of repeating characters
of the same character class when passwords are changed by setting the
"maxclassrepeat" option.
Add the following line to "/etc/security/pwquality.conf" conf (or modify the line to have
the required value):
maxclassrepeat = 4

## 1.290 ALMA-09-037090 AlmaLinux OS 9 must require the change of at least eight characters when passwords are changed.

Level: CAT II

Configure AlmaLinux OS 9 to require the change of at least eight of the total number of
characters when passwords are changed by setting the "difok" option.
Add or update the following line in the "/etc/security/pwquality.conf" file or a
configuration file in the "/etc/security/pwquality.conf.d/" directory:
difok = 8
Remove any configurations that conflict with the above value.

## 1.291 ALMA-09-037200 AlmaLinux OS 9 PAM must be configured to use a sufficient number of password hashing rounds.

Level: CAT I

Configure AlmaLinux OS 9 to use at least 100000 hashing rounds for hashing
passwords.
Add or modify the following line in "/etc/pam.d/password-auth" and "/etc/pam.d/system-
auth" and set "rounds" to "100000" or higher:
password sufficient pam_unix.so sha512 rounds=100000

## 1.292 ALMA-09-037310 AlmaLinux OS 9 must be configured so that libuser is configured to store only encrypted representations of passwords.

Level: CAT I

Configure AlmaLinux OS 9 to use the SHA-512 algorithm for password hashing.
Add or change the following line in the "[defaults]" section of the "/etc/libuser.conf" file:
crypt_style = sha512

## 1.293 ALMA-09-037420 AlmaLinux OS 9 must be configured so that the system's shadow file is configured to store only encrypted representations of passwords.

Level: CAT I

Configure AlmaLinux OS 9 to use the SHA-512 algorithm for password hashing.
Add or update the following line in the "/etc/login.defs" file:
ENCRYPT_METHOD SHA512

## 1.294 ALMA-09-037530 AlmaLinux OS 9 must be configured so that the Pluggable Authentication Module is configured to store only encrypted representations of passwords.

Level: CAT I

Configure AlmaLinux OS 9 to use the SHA-512 algorithm for password hashing.
Edit/modify the following line in the "/etc/pam.d/password-auth" file to include the
sha512 option for pam_unix.so:
password sufficient pam_unix.so sha512 shadow rounds=100000 use_authtok

## 1.295 ALMA-09-037640 AlmaLinux OS 9 must be configured so that interactive user account passwords are using strong password hashes.

Level: CAT I

Lock all interactive user accounts not using SHA-512 hashing until the passwords can
be regenerated with SHA-512.

## 1.296 ALMA-09-037750 AlmaLinux OS 9 must not have any File Transfer Protocol (FTP) packages installed.

Level: CAT I

Remove the default FTP client and server packages using the following command:

```text
$ dnf remove vsftpd ftp
```

## 1.297 ALMA-09-037860 AlmaLinux OS 9 must not have any telnet packages installed.

Level: CAT I

Remove the default telnet client and server packages using the following command:

```text
$ dnf remove telnet-server telnet
```

## 1.298 ALMA-09-037970 Passwords for existing users must have a 60-day maximum password lifetime restriction in /etc/shadow.

Level: CAT II

Configure noncompliant accounts to enforce a 60-day maximum password lifetime
restriction using the following command, substituting in the username:

```text
$ chage -M 60 [user]
```

## 1.299 ALMA-09-038080 Passwords for new users or password changes must have a 60-day maximum password lifetime restriction in /etc/login.defs.

Level: CAT II

Configure AlmaLinux OS 9 to enforce a 60-day maximum password lifetime.
Modify the "/etc/login.defs" file to set the "PASS_MAX_DAYS" parameter to 60 or
greater:
PASS_MAX_DAYS 60

## 1.300 ALMA-09-038190 Passwords for existing users must have a 24-hour minimum password lifetime restriction in /etc/shadow.

Level: CAT II

Configure noncompliant accounts to enforce a 24 hours/one day minimum password
lifetime using the following command, substituting in the username:

```text
$ chage -m 1 [user]
```

## 1.301 ALMA-09-038300 Passwords for new users or password changes must have a 24-hour minimum password lifetime restriction in /etc/login.defs.

Level: CAT II

Configure AlmaLinux OS 9 to enforce 24 hours as the minimum password lifetime.
Modify the "/etc/login.defs" file to set the "PASS_MIN_DAYS" parameter to 1 or greater:
PASS_MIN_DAYS 1

## 1.302 ALMA-09-038630 AlmaLinux OS 9 must prohibit the use of cached authenticators after one day.

Level: CAT II

Configure the SSSD to prohibit the use of cached authentications after one day.
Add/modify the following line in "/etc/sssd/sssd.conf" (or a conf file in /etc/sssd/conf.d/)
just below the line [pam]:
offline_credentials_expiration = 1

## 1.303 ALMA-09-038850 For PKI-based authentication, AlmaLinux OS 9 must enforce authorized access to the corresponding private key.

Level: CAT II

Create a new private and public key pair that uses a passcode, as the correct user, with
the following command:

```text
$ ssh-keygen -n [passphrase]
```

## 1.304 ALMA-09-038960 AlmaLinux OS 9 must map the authenticated identity to the user or group account for PKI-based authentication.

Level: CAT II

Configure AlmaLinux OS 9 to map the authenticated identity to the user or group
account by adding or modifying the certmap section of the "/etc/sssd/sssd.conf" file or a
"*.conf" file within the "/etc/sssd/conf.d/" directory, based on the following example:
[certmap/testing.test/rule_name] matchrule = .*EDIPI@mil maprule =
(userCertificate;binary={cert!bin}) domains = testing.test
The "sssd" service must be restarted for the changes to take effect. To restart the "sssd"
service, run the following command:

```text
$ systemctl restart sssd.service
```

## 1.305 ALMA-09-039070 AlmaLinux OS 9, for PKI-based authentication, must validate certificates by constructing a certification path (which includes status information) to an accepted trust anchor.

Level: CAT II

Configure AlmaLinux OS 9, for PKI-based authentication, to validate certificates by
constructing a certification path (which includes status information) to an accepted trust
anchor.
Obtain a valid copy of the DOD root CA file from the PKI CA certificate bundle from
cyber.mil and copy the DOD_PKE_CA_chain.pem into the
/etc/sssd/pki/sssd_auth_ca_db.pem file (or pam_cert_db_path).

## 1.306 ALMA-09-039290 AlmaLinux 9 cryptographic policy must not be overridden.

Level: CAT I

Configure AlmaLinux 9 to correctly implement the systemwide cryptographic policies by
reinstalling the crypto-policies package contents.
Reinstall crypto-policies with the following command:

```text
$ sudo dnf -y reinstall crypto-policies
```

Set the crypto-policy to FIPS with the following command:

```text
$ sudo update-crypto-policies --set FIPS
```

Setting system policy to FIPS

## 1.307 ALMA-09-039510 The libreswan package must be installed.

Level: CAT II

Install the libreswan package with the following command:

```text
$ dnf install libreswan
```

## 1.308 ALMA-09-039620 AlmaLinux OS 9 must have the packages required for encrypting offloaded audit logs installed.

Level: CAT II

Install the rsyslog-gnutls package with the following command:

```text
$ dnf install rsyslog-gnutls
```

## 1.309 ALMA-09-039840 AlmaLinux OS 9 must have the crypto-policies package installed.

Level: CAT I

Install the crypto-policies package with the following command:

```text
$ dnf install crypto-policies
```

## 1.310 ALMA-09-040060 AlmaLinux OS 9 must implement a FIPS 140-3-compliant systemwide cryptographic policy.

Level: CAT I

Configure AlmaLinux OS 9 to use a FIPS 140-3-compliant systemwide cryptographic
policy.
Create a subpolicy for enhancements to the base systemwide crypto-policy by creating
the file /etc/crypto-policies/policies/modules/STIG.pmod with the following content:
Define ciphers and MACs for OpenSSH and libssh
cipher@SSH=AES-256-GCM AES-256-CTR AES-128-GCM AES-128-CTR
mac@SSH=HMAC-SHA2-512 HMAC-SHA2-256
Apply the policy enhancements to the FIPS systemwide cryptographic policy level with
the following command:

```text
$ sudo update-crypto-policies --set FIPS:STIG
```

Note: If additional subpolicies are being employed, they should be added to the update-
crypto-policies command.
To make the cryptographic settings effective for already running services and
applications, restart the system:

```text
$ sudo reboot
```

## 1.311 ALMA-09-040170 AlmaLinux OS 9 must be configured so that all network connections associated with SSH traffic are terminated after 10 minutes of becoming unresponsive.

Level: CAT II

To configure the SSH server to terminate a user session automatically after the SSH
client has become unresponsive, add or modify the following lines in
"/etc/ssh/sshd_config":
ClientAliveInterval 600 ClientAliveCountMax 1
Alternatively, add the settings to an include file if the line "Include
/etc/ssh/sshd_config.d/*.conf" is found at the top of the "/etc/ssh/sshd_config" file:

```text
$ cat << EOF | tee /etc/ssh/sshd_config.d/clientalive.conf
```

ClientAliveInterval 600 ClientAliveCountMax 1 EOF
Restart the SSH daemon for the settings to take effect:

```text
$ systemctl restart sshd.service
```

## 1.312 ALMA-09-040390 AlmaLinux OS 9 must enable the Pluggable Authentication Module (PAM) interface for SSHD.

Level: CAT I

Configure the SSH daemon to use PAM.
Add the following line to "/etc/ssh/sshd_config", or uncomment the line and set the value
to "yes":
UsePAM yes
Alternatively, add the setting to an include file if the line "Include
/etc/ssh/sshd_config.d/*.conf" is found at the top of the "/etc/ssh/sshd_config" file:

```text
$ cat << EOF | tee /etc/ssh/sshd_config.d/pam.conf
```

UsePAM yes EOF
Restart the SSH daemon for the settings to take effect:

```text
$ systemctl restart sshd.service
```

## 1.313 ALMA-09-040500 AlmaLinux OS 9 must terminate idle user sessions.

Level: CAT II

Configure AlmaLinux OS 9 to log out idle sessions.
Create the directory if necessary:

```text
$ mkdir -p /etc/systemd/logind.conf.d/
```

Create a *.conf file in /etc/systemd/logind.conf.d/ with the following content:
[Login] StopIdleSessionSec=600 KillUserProcesses=no
Restart systemd-logind:

```text
$ systemctl restart systemd-logind
```

## 1.314 ALMA-09-040720 AlmaLinux OS 9 must disable access to network bpf system call from nonprivileged processes.

Level: CAT II

Configure AlmaLinux OS 9 to prevent privilege escalation through the kernel by
disabling access to the bpf syscall with the following command:

```text
$ echo "kernel.unprivileged_bpf_disabled = 1" > /etc/sysctl.d/60-bpf.conf
```

Load settings from all system configuration files with the following command:

```text
$ sysctl --system
```

## 1.315 ALMA-09-040830 AlmaLinux OS 9 must restrict exposed kernel pointer addresses access.

Level: CAT II

Configure AlmaLinux OS 9 to restrict exposed kernel pointer addresses access with the
following command:

```text
$ echo "kernel.kptr_restrict = 1" > /etc/sysctl.d/60-kptr.conf
```

Load settings from all system configuration files with the following command:

```text
$ sysctl --system
```

## 1.316 ALMA-09-040940 AlmaLinux OS 9 must restrict usage of ptrace to descendant processes.

Level: CAT II

Configure AlmaLinux OS 9 to restrict usage of ptrace to with the following command:

```text
$ echo "kernel.yama.ptrace_scope = 1" > /etc/sysctl.d/60-ptrace.conf
```

Load settings from all system configuration files with the following command:

```text
$ sysctl --system
```

## 1.317 ALMA-09-041050 AlmaLinux OS 9 must restrict access to the kernel message buffer.

Level: CAT II

Configure AlmaLinux OS 9 to restrict access to the kernel message buffer with the
following command:

```text
$ echo "kernel.dmesg_restrict = 1 > /etc/sysctl.d/60-dmesg.conf"
```

Load settings from all system configuration files with the following command:

```text
$ sysctl --system
```

## 1.318 ALMA-09-041160 AlmaLinux OS 9 must prevent kernel profiling by nonprivileged users.

Level: CAT II

Configure AlmaLinux OS 9 to prevent kernel profiling by nonprivileged users with the
following command:

```text
$ echo "kernel.perf_event_paranoid = 2" > /etc/sysctl.d/60-perf.conf
```

Load settings from all system configuration files with the following command:

```text
$ sysctl --system
```

## 1.319 ALMA-09-041270 AlmaLinux OS 9 must only allow the use of DOD PKI-established certificate authorities for authentication in the establishment of protected sessions to the operating system.

Level: CAT II

Configure AlmaLinux OS 9 to only allow the use of DOD PKI-established certificate
authorities.
For each untrusted CA, export the certificate to a file and add it to the blocklist:

```text
$ trust dump --filter "pkcs11:id=%7C%42%96%AE%DE%4B%48%3B%FA%92%F8%9E%8C%CF%6D%8B%A9%72%37%95;type=cert" > /etc/pki/ca-trust/source/blocklist/ISRGRootX2
$ update-ca-trust
```

Verify that the certificate is in the blocklist:

```text
$ trust list --filter=blocklist
```

p11-kit: overriding trust for anchor in blocklist: ISRGRootX2
pkcs11:id=%7C%42%96%AE%DE%4B%48%3B%FA%92%F8%9E%8C%CF%6D%8B
%A9%72%37%95;type=cert type: certificate label: ISRG Root X2 trust: distrusted
category: authority
pkcs11:id=%88%68%BF%E0%8E%35%C4%3B%38%6B%62%F7%28%3B%84%81%
C8%0C%D7%4D;type=cert type: certificate label: Explicitly Distrust DigiNotar Root CA
trust: distrusted category: authority

## 1.320 ALMA-09-041490 AlmaLinux OS 9 systemd-journald service must be enabled.

Level: CAT II

To enable the systemd-journald service, run the following command:

```text
$ systemctl enable --now systemd-journald
```

## 1.321 ALMA-09-041600 AlmaLinux OS 9 local disk partitions must implement cryptographic mechanisms to prevent unauthorized disclosure or modification of all information that requires at rest protection.

Level: CAT I

Configure AlmaLinux OS 9 to prevent unauthorized modification of all information at rest
by using disk encryption.
Encrypting a partition in an already installed system is more difficult, because existing
partitions will need to be resized and changed.
To encrypt an entire partition, dedicate a partition for encryption in the partition layout.

## 1.322 ALMA-09-041930 AlmaLinux OS 9 must use a Linux Security Module configured to enforce limits on system services.

Level: CAT II

Configure AlmaLinux OS 9 to verify correct operation of security functions.
Edit the file "/etc/selinux/config" and add or modify the following line:
SELINUX=enforcing
Update the grub bootloader settings:

```text
$ grubby --args="selinux=1 enforcing=1" --update-kernel=ALL
```

A reboot is required for the changes to take effect.

## 1.323 ALMA-09-042040 AlmaLinux OS 9 must have the policycoreutils package installed.

Level: CAT II

The policycoreutils package can be installed with the following command:

```text
$ dnf install policycoreutils
```

## 1.324 ALMA-09-042150 Any AlmaLinux OS 9 world-writable directories must be owned by root, sys, bin, or an application user.

Level: CAT II

Configure all public directories to be owned by root or a system account to prevent
unauthorized and unintended information transferred via shared system resources.
Set the owner of all public directories as root or a system account using the command,
replace "[Public Directory]" with any directory path not owned by root or a system
account:

```text
$ chown root [Public Directory]
```

## 1.325 ALMA-09-042260 A sticky bit must be set on all AlmaLinux OS 9 public directories.

Level: CAT II

Configure all world-writable directories to have the sticky bit set to prevent unauthorized
and unintended information transferred via shared system resources.
Set the sticky bit on all world-writable directories using the command, replace "[World-
Writable Directory]" with any directory path missing the sticky bit:

```text
$ chmod a+t [World-Writable Directory]
```

## 1.326 ALMA-09-042370 AlmaLinux OS 9 must protect against or limit the effects of denial-of-service (DoS) attacks by ensuring rate-limiting measures on impacted network interfaces are implemented.

Level: CAT II

Configure "nftables" to be the default "firewallbackend" for "firewalld" by adding or
editing the following line in "etc/firewalld/firewalld.conf":
FirewallBackend=nftables
Establish rate-limiting rules based on organization-defined types of DoS attacks on
impacted network interfaces.

## 1.327 ALMA-09-042480 AlmaLinux OS 9 must be configured to use TCP syncookies.

Level: CAT II

Configure AlmaLinux OS 9 to use TCP syncookies using the following command:

```text
$ echo 'net.ipv4.tcp_syncookies = 1' > /etc/sysctl.d/60-syncookies.conf
```

Load settings from all system configuration files with the following command:

```text
$ sysctl --system
```

## 1.328 ALMA-09-042700 All AlmaLinux OS 9 networked systems must have the OpenSSH client installed.

Level: CAT I

The openssh client package can be installed with the following command:

```text
$ dnf install openssh
```

## 1.329 ALMA-09-042810 All AlmaLinux OS 9 networked systems must implement SSH to protect the confidentiality and integrity of transmitted and received information, including information being prepared for transmission.

Level: CAT II

To enable the sshd service run the following command:

```text
$ systemctl enable --now sshd
```

## 1.330 ALMA-09-042920 All AlmaLinux OS 9 networked systems must have the OpenSSH server installed.

Level: CAT II

The openssh-server package can be installed with the following command:

```text
$ dnf install openssh-server
```

## 1.331 ALMA-09-043030 AlmaLinux OS 9 must not allow users to override SSH environment variables.

Level: CAT II

To configure the system to prevent users from overriding SSH environment variables,
add or modify the following line in "/etc/ssh/sshd_config":
PermitUserEnvironment no
Alternatively, add the setting to an include file if the line "Include
/etc/ssh/sshd_config.d/*.conf" is found at the top of the "/etc/ssh/sshd_config" file:

```text
$ echo "PermitUserEnvironment no" > /etc/ssh/sshd_config.d/environment.conf
```

Restart the SSH daemon for the settings to take effect:

```text
$ systemctl restart sshd.service
```

## 1.332 ALMA-09-043140 AlmaLinux OS 9 must implement DOD-approved encryption in the bind package.

Level: CAT I

Configure BIND to use the systemwide crypto policy.
Add the following line to the "options" section in "/etc/named.conf":
include "/etc/crypto-policies/back-ends/bind.config";

## 1.333 ALMA-09-043250 AlmaLinux OS 9 wireless network adapters must be disabled.

Level: CAT II

Configure the system to disable all wireless network interfaces with the following
command:

```text
$ nmcli radio all off
```

## 1.334 ALMA-09-043800 AlmaLinux OS 9 must not show boot up messages.

Level: CAT II

Configure the grub bootloader to use the "quiet" parameter using the following
command:

```text
$ grubby --update-kernel=ALL --args=quiet
```

## 1.335 ALMA-09-043910 AlmaLinux OS 9 /var/log directory must be group-owned by root.

Level: CAT II

Configure the group-owner of the directory "/var/log" to "root" by running the following
command:

```text
$ chgrp root /var/log
```

## 1.336 ALMA-09-044020 AlmaLinux OS 9 /var/log/messages file must be group-owned by root.

Level: CAT II

Change the group-owner of the "/var/log/messages" file to "root" by running the
following command:

```text
$ chgrp root /var/log/messages
```

## 1.337 ALMA-09-044130 AlmaLinux OS 9 /var/log/messages file must be owned by root.

Level: CAT II

Change the owner of the "/var/log/messages" file to "root" by running the following
command:

```text
$ chown root /var/log/messages
```

## 1.338 ALMA-09-044240 AlmaLinux OS 9 /var/log/messages file must have mode 0640 or less permissive.

Level: CAT II

Configure the "/var/log/messages" file to have a mode of "0640" by running the following
command:

```text
$ chmod 0640 /var/log/messages
```

## 1.339 ALMA-09-044350 AlmaLinux OS 9 /var/log directory must be owned by root.

Level: CAT II

Configure the owner of the directory "/var/log" to "root" by running the following
command:

```text
$ chown root /var/log
```

## 1.340 ALMA-09-044460 AlmaLinux OS 9 /var/log directory must have mode 0755 or less permissive.

Level: CAT II

Configure the "/var/log" directory to a mode of "0755" by running the following
command:

```text
$ chmod 0755 /var/log
```

## 1.341 ALMA-09-044570 AlmaLinux OS 9 must implement nonexecutable data to protect its memory from unauthorized code execution.

Level: CAT II

Update the GRUB 2 bootloader configuration to ensure the noexec kernel parameter is
not enabled using the following command:

```text
$ grubby --update-kernel=ALL --remove-args=noexec
```

Enable the NX bit execute protection in the system BIOS.

## 1.342 ALMA-09-044680 AlmaLinux OS 9 must enable mitigations against processor-based vulnerabilities.

Level: CAT II

Configure AlmaLinux OS 9 to enable kernel page-table isolation with the following
command:

```text
$ grubby --update-kernel=ALL --args="pti=on"
```

Add or modify the following line in "/etc/default/grub" to ensure the configuration
survives kernel updates:
GRUB_CMDLINE_LINUX="pti=on"

## 1.343 ALMA-09-044790 AlmaLinux OS 9 must clear memory when it is freed to prevent use-after-free attacks.

Level: CAT II

Configure AlmaLinux OS 9 to enable init_on_free with the following command:

```text
$ sudo grubby --update-kernel=ALL --args="init_on_free=1"
```

Regenerate the GRUB configuration:

```text
$ sudo grub2-mkconfig -o /boot/grub2/grub.cfg
```

Reboot the system:

```text
$ sudo reboot
```

## 1.344 ALMA-09-044900 AlmaLinux OS 9 must implement address space layout randomization (ASLR) to protect its memory from unauthorized code execution.

Level: CAT II

Configure the system to enable ASLR with the following command:

```text
$ echo 'kernel.randomize_va_space = 2' > /etc/sysctl.d/60-aslr.conf
```

Reload settings from all system configuration files with the following command:

```text
$ sysctl --system
```

## 1.345 ALMA-09-045120 AlmaLinux OS 9 must remove all software components after updated versions have been installed.

Level: CAT II

Configure AlmaLinux OS 9 to remove all software components after updated versions
have been installed.
Run the following command to change the configuration of DNF:

```text
$ dnf config-manager --setopt clean_requirements_on_remove=1 --save
```

## 1.346 ALMA-09-045125 AlmaLinux OS 9 must be a supported release.

Level: CAT I

Extended vendor support is available from TuxCare as part of the Enterprise Support for
AlmaLinux product line. Access this (and the FIPS packages) by purchasing an ESU
license key.

## 1.347 ALMA-09-045230 AlmaLinux OS 9 must enable the SELinux targeted policy.

Level: CAT II

Configure AlmaLinux OS 9 to use the targeted SELINUX policy.
Edit the file "/etc/selinux/config" and add or modify the following line:
SELINUXTYPE=targeted
A reboot is required for the changes to take effect.

## 1.348 ALMA-09-045340 AlmaLinux OS 9 must have the Advanced Intrusion Detection Environment (AIDE) package installed.

Level: CAT II

Install AIDE, initialize it, and perform a manual check.
Install AIDE:

```text
$ dnf install aide
```

Initialize AIDE:

```text
$ /usr/sbin/aide --init
```

Example output:
Start timestamp: 2024-01-26 09:59:41 +0000 (AIDE 0.16) AIDE initialized database at
/var/lib/aide/aide.db.new.gz
Number of entries: 27922
The attributes of the (uncompressed) database(s):
/var/lib/aide/aide.db.new.gz MD5 : p2o2MgLyXqLfsHGmHWR9nQ== SHA1 :
C5R2JcZCSv3KRz0dMrcQ0JZdZV4= SHA256 :
tUAG19G4gskBEfN+Z9pyVJi13rHA9f7P d9R5OivGk40= SHA512 :
u26Um0w9hzsMmwZHNssCsmuxVqr9kBx+
Qx+9UBNQCBXlmWFCbq2Yx88BPCU5s/qy njPIODmPRg4I09jxs5KYjw==
End timestamp: 2024-01-26 09:59:49 +0000 (run time: 0m 8s)
The new database will need to be renamed to be read by AIDE:

```text
$ mv /var/lib/aide/aide.db.new.gz /var/lib/aide/aide.db.gz
```

Perform a manual check:

```text
$ /usr/sbin/aide --check
```

Example output:
Start timestamp: 2024-01-26 10:00:50 +0000 (AIDE 0.16) AIDE found NO differences
between database and filesystem. Looks okay!!

## 1.349 ALMA-09-045450 AlmaLinux OS 9 must routinely check the baseline configuration for unauthorized changes and notify the system administrator when anomalies in the operation of any security functions are discovered.

Level: CAT II

Configure the file integrity tool to run automatically on the system at least weekly and to
notify designated personnel if baseline configurations are changed in an unauthorized
manner. The AIDE tool can be configured to email designated personnel with the use of
the cron system.
The following example output is generic. It will set cron to run AIDE daily and to send
email at the completion of the analysis:

```text
$ more /etc/cron.d/0aide
```

/usr/sbin/aide --check | echo "Subject: $HOSTNAME - Daily aide integrity check run" |
/bin/mail -t root

## 1.350 ALMA-09-045670 AlmaLinux OS 9 audit system must audit local events.

Level: CAT II

Configure AlmaLinux OS 9 to generate audit records for local events by adding or
updating the following line in "/etc/audit/auditd.conf":
local_events = yes
The audit daemon must be restarted for the changes to take effect.

## 1.351 ALMA-09-045780 AlmaLinux OS 9 /etc/audit/auditd.conf file must have 0640 or less permissive to prevent unauthorized access.

Level: CAT II

Set the mode of /etc/audit/auditd.conf file to 0640 with the command:

```text
$ chmod 0640 /etc/audit/auditd.conf
```

## 1.352 ALMA-09-045890 AlmaLinux OS 9 must allow only the information system security manager (ISSM) (or individuals or roles appointed by the ISSM) to select which auditable events are to be audited.

Level: CAT II

Configure the "/etc/audit/rules.d/*.rules", "/etc/audit/audit.rules" and
"/etc/audit/auditd.conf" files to have a mode of "0640" with the following command:

```text
$ chmod 0640 /etc/audit/rules.d/*.rules /etc/audit/auditd.conf /etc/audit/audit.rules
```

## 1.353 ALMA-09-046000 Successful/unsuccessful uses of the init command in AlmaLinux OS 9 must generate an audit record.

Level: CAT II

Configure AlmaLinux OS 9 to generate audit records upon successful/unsuccessful
attempts to use the "init" command.
Add the following lines to the "/etc/audit/rules.d/audit.rules" file:
-a always,exit -F path=/usr/sbin/init -F perm=x -F auid\>=1000 -F auid!=unset -k
privileged-init
Merge the rules into /etc/audit/audit.rules:

```text
$ augenrules --load
```

## 1.354 ALMA-09-046220 AlmaLinux OS 9 must generate audit records for any use of the "poweroff" command.

Level: CAT II

Configure AlmaLinux OS 9 to generate audit records upon successful/unsuccessful
attempts to use the "poweroff" command.
Add the following to the "/etc/audit/rules.d/audit.rules" file:
-a always,exit -F path=/usr/sbin/poweroff -F perm=x -F auid\>=1000 -F auid!=unset -k
privileged-poweroff
Merge the rules into /etc/audit/audit.rules:

```text
$ augenrules --load
```

## 1.355 ALMA-09-046330 AlmaLinux OS 9 must generate audit records for any use of the "reboot" command.

Level: CAT II

Configure AlmaLinux OS 9 to generate audit records upon successful/unsuccessful
attempts to use the "reboot" command.
Add the following to the "/etc/audit/rules.d/audit.rules" file:
-a always,exit -F path=/usr/sbin/reboot -F perm=x -F auid\>=1000 -F auid!=unset -k
privileged-reboot
Merge the rules into /etc/audit/audit.rules:

```text
$ augenrules --load
```

## 1.356 ALMA-09-046440 AlmaLinux must generate audit records for any use of the "shutdown" command.

Level: CAT II

Configure AlmaLinux OS 9 to generate audit records upon successful/unsuccessful
attempts to use the "shutdown" command.
Add the following to the "/etc/audit/rules.d/audit.rules" file:
-a always,exit -F path=/usr/sbin/shutdown -F perm=x -F auid\>=1000 -F auid!=unset -k
privileged-shutdown
Merge the rules into /etc/audit/audit.rules:

```text
$ augenrules --load
```

## 1.357 ALMA-09-046550 AlmaLinux OS 9 must enable Linux audit logging for the USBGuard daemon.

Level: CAT II

Configure AlmaLinux OS 9 to enable Linux audit logging of the USBGuard daemon by
adding or modifying the following line in "/etc/usbguard/usbguard-daemon.conf":
AuditBackend=LinuxAudit

## 1.358 ALMA-09-046660 AlmaLinux OS 9 must audit all uses of the delete_module, init_module and finit_module system calls.

Level: CAT II

Configure AlmaLinux OS 9 to generate an audit event for any successful/unsuccessful
use of the "delete_module", "init_module" and "finit_module" system calls.
Add the following lines to the "/etc/audit/rules.d/audit.rules" file:
-a always,exit -F arch=b32 -S init_module,finit_module -F auid\>=1000 -F auid!=unset -k
module_chng -a always,exit -F arch=b64 -S init_module,finit_module -F auid\>=1000 -F
auid!=unset -k module_chng -a always,exit -F arch=b32 -S delete_module -F
auid\>=1000 -F auid!=unset -k module_chng -a always,exit -F arch=b64 -S
delete_module -F auid\>=1000 -F auid!=unset -k module_chng
Merge the rules into /etc/audit/audit.rules:

```text
$ augenrules --load
```

## 1.359 ALMA-09-046770 AlmaLinux OS 9 must generate audit records for all account creations, modifications, disabling, and termination events that affect /var/log/tallylog.

Level: CAT II

Configure AlmaLinux OS 9 to generate audit records for all account creations,
modifications, disabling, and termination events that affect "/var/log/tallylog".
Add the following to the "/etc/audit/rules.d/audit.rules" file:
-w /var/log/tallylog -p wa -k logins
Merge the rules into /etc/audit/audit.rules:

```text
$ augenrules --load
```

Reboot the server so the changes to take effect.

## 1.360 ALMA-09-046880 AlmaLinux OS 9 must produce audit records containing information to establish the identity of any individual or process associated with the event.

Level: CAT II

Edit the /etc/audit/auditd.conf file and add or update the "log_format" option:
log_format = ENRICHED
The audit daemon must be restarted for changes to take effect.

## 1.361 ALMA-09-047100 The audit package must be installed on AlmaLinux OS 9.

Level: CAT II

Install the AlmaLinux OS 9 audit package with the following command:

```text
$ dnf install audit
```

## 1.362 ALMA-09-047540 AlmaLinux OS 9 must generate audit records for all account creations, modifications, disabling, and termination events that affect /var/log/lastlog.

Level: CAT II

Configure AlmaLinux OS 9 to generate audit records for all account creations,
modifications, disabling, and termination events that affect "/var/log/lastlog".
Add the following to the "/etc/audit/rules.d/audit.rules" file:
-w /var/log/lastlog -p wa -k logins
Merge the rules into /etc/audit/audit.rules:

```text
$ augenrules --load
```

Reboot the server so the changes to take effect.

## 1.363 ALMA-09-047650 AlmaLinux OS 9 must generate audit records for any use of the "mount" command.

Level: CAT II

Configure AlmaLinux OS 9 to generate audit records upon successful/unsuccessful
attempts to use the "umount" command.
Add the following to the "/etc/audit/rules.d/audit.rules" file:
-a always,exit -F path=/usr/bin/mount -F perm=x -F auid\>=1000 -F auid!=unset -k
privileged-mount
Merge the rules into /etc/audit/audit.rules:

```text
$ augenrules --load
```

## 1.364 ALMA-09-047760 AlmaLinux OS 9 must generate audit records for any use of the "umount" command.

Level: CAT II

Configure AlmaLinux OS 9 to generate audit records upon successful/unsuccessful
attempts to use the "umount" command.
Add the following to the "/etc/audit/rules.d/audit.rules" file:
-a always,exit -F path=/usr/bin/umount -F perm=x -F auid\>=1000 -F auid!=unset -k
privileged-mount
Merge the rules into /etc/audit/audit.rules:

```text
$ augenrules --load
```

## 1.365 ALMA-09-047870 Successful/unsuccessful uses of the umount2 system call in AlmaLinux OS 9 must generate an audit record.

Level: CAT II

Configure AlmaLinux OS 9 to generate audit records upon successful/unsuccessful
attempts to use the "umount2" syscall.
Add the following to the "/etc/audit/rules.d/audit.rules" file:
-a always,exit -F arch=b32 -S umount2 -F auid\>=1000 -F auid!=unset -k perm_mod -a
always,exit -F arch=b64 -S umount2 -F auid\>=1000 -F auid!=unset -k perm_mod
Merge the rules into /etc/audit/audit.rules:

```text
$ augenrules --load
```

## 1.366 ALMA-09-047980 AlmaLinux OS 9 must enable auditing of processes that start prior to the audit daemon.

Level: CAT II

Enable auditing of processes that start prior to the audit daemon with the following
command:

```text
$ grubby --update-kernel=ALL --args="audit=1"
```

## 1.367 ALMA-09-048090 AlmaLinux OS 9 must audit all uses of the truncate, ftruncate, creat, open, openat, and open_by_handle_at system calls.

Level: CAT II

Configure AlmaLinux OS 9 to generate audit records upon successful/unsuccessful
attempts to use the "truncate", "ftruncate", "creat", "open", "openat", and
"open_by_handle_at" syscalls.
Add the following to the "/etc/audit/rules.d/audit.rules" file:
-a always,exit -F arch=b64 -S creat,open,openat,truncate,ftruncate,open_by_handle_at
-F exit=-EACCES -F auid\>=1000 -F auid!=unset -k access -a always,exit -F arch=b64 -
S creat,open,openat,truncate,ftruncate,open_by_handle_at -F exit=-EPERM -F
auid\>=1000 -F auid!=unset -k access -a always,exit -F arch=b32 -S
creat,open,openat,truncate,ftruncate,open_by_handle_at -F exit=-EACCES -F
auid\>=1000 -F auid!=unset -k access -a always,exit -F arch=b32 -S
creat,open,openat,truncate,ftruncate,open_by_handle_at -F exit=-EPERM -F
auid\>=1000 -F auid!=unset -k access
Merge the rules into /etc/audit/audit.rules:

```text
$ augenrules --load
```

## 1.368 ALMA-09-048200 AlmaLinux OS 9 must generate audit records for any use of the "chacl" command.

Level: CAT II

Configure AlmaLinux OS 9 to generate audit records upon successful/unsuccessful
attempts to use the "chacl" command.
Add the following to the "/etc/audit/rules.d/audit.rules" file:
-a always,exit -F path=/usr/bin/chacl -F perm=x -F auid\>=1000 -F auid!=unset -k
perm_mod
Merge the rules into /etc/audit/audit.rules:

```text
$ augenrules --load
```

## 1.369 ALMA-09-048310 AlmaLinux OS 9 must generate audit records for any use of the "chage" command.

Level: CAT II

Configure AlmaLinux OS 9 to generate audit records upon successful/unsuccessful
attempts to use the "chage" command.
Add the following to the "/etc/audit/rules.d/audit.rules" file:
-a always,exit -F path=/usr/bin/chage -F perm=x -F auid\>=1000 -F auid!=unset -k
privileged
Merge the rules into /etc/audit/audit.rules:

```text
$ augenrules --load
```

## 1.370 ALMA-09-048420 AlmaLinux OS 9 must generate audit records for any use of the "chcon" command.

Level: CAT II

Configure AlmaLinux OS 9 to generate audit records upon successful/unsuccessful
attempts to use the "chcon" command.
Add the following to the "/etc/audit/rules.d/audit.rules" file:
-a always,exit -F path=/usr/bin/chcon -F perm=x -F auid\>=1000 -F auid!=unset -k
perm_mod
Merge the rules into /etc/audit/audit.rules:

```text
$ augenrules --load
```

## 1.371 ALMA-09-048530 AlmaLinux OS 9 must audit all uses of the chmod, fchmod, and fchmodat system calls.

Level: CAT II

Configure AlmaLinux OS 9 to generate audit records upon successful/unsuccessful
attempts to use the "chmod", "fchmod", and "fchmodat" syscalls.
Add the following lines to the "/etc/audit/rules.d/audit.rules" file:
-a always,exit -F arch=b32 -S chmod,fchmod,fchmodat -F auid\>=1000 -F auid!=unset -k
perm_mod -a always,exit -F arch=b64 -S chmod,fchmod,fchmodat -F auid\>=1000 -F
auid!=unset -k perm_mod
Merge the rules into /etc/audit/audit.rules:

```text
$ augenrules --load
```

## 1.372 ALMA-09-048640 AlmaLinux OS 9 must audit all uses of the chown, fchown, fchownat, and lchown system calls.

Level: CAT II

Configure AlmaLinux OS 9 to generate audit records upon successful/unsuccessful
attempts to use the "chown", "fchown", and "fchownat" and "lchown" syscalls.
Add the following to the "/etc/audit/rules.d/audit.rules" file:
-a always,exit -F arch=b32 -S chown,fchown,fchownat,lchown -F auid\>=1000 -F
auid!=unset -k perm_mod -a always,exit -F arch=b64 -S chown,fchown,fchownat,lchown
-F auid\>=1000 -F auid!=unset -k perm_mod
Merge the rules into /etc/audit/audit.rules:

```text
$ augenrules --load
```

## 1.373 ALMA-09-048750 AlmaLinux OS 9 must generate audit records for any use of the "chsh" command.

Level: CAT II

Configure AlmaLinux OS 9 to generate audit records upon successful/unsuccessful
attempts to use the "chsh" command.
Add the following to the "/etc/audit/rules.d/audit.rules" file:
-a always,exit -F path=/usr/bin/chsh -F perm=x -F auid\>=1000 -F auid!=unset -k
priv_cmd
Merge the rules into /etc/audit/audit.rules:

```text
$ augenrules --load
```

## 1.374 ALMA-09-048860 AlmaLinux OS 9 must generate audit records for any use of the "crontab" command.

Level: CAT II

Configure AlmaLinux OS 9 to generate audit records upon successful/unsuccessful
attempts to use the "crontab" command.
Add the following to the "/etc/audit/rules.d/audit.rules" file:
-a always,exit -F path=/usr/bin/crontab -F perm=x -F auid\>=1000 -F auid!=unset -k
privileged-crontab
Merge the rules into /etc/audit/audit.rules:

```text
$ augenrules --load
```

## 1.375 ALMA-09-048865 AlmaLinux OS 9 must audit any script or executable called by cron as root or by any privileged user.

Level: CAT II

Configure AlmaLinux OS 9 to audit the execution of any system call made by cron as
root or as any privileged user.
Add or update the following file system rules to "/etc/audit/rules.d/audit.rules": auditctl -w
/etc/cron.d/ -p wa -k cronjobs auditctl -w /var/spool/cron/ -p wa -k cronjobs
To load the rules to the kernel immediately, use the following command:

```text
$ sudo augenrules --load
```

## 1.376 ALMA-09-048970 AlmaLinux OS 9 must audit all uses of the rename, unlink, rmdir, renameat, and unlinkat system calls.

Level: CAT II

Configure AlmaLinux OS 9 to generate audit records upon successful/unsuccessful
attempts to use the "rename", "unlink", "rmdir", "renameat", and "unlinkat" syscalls.
Add the following to the "/etc/audit/rules.d/audit.rules" file:
-a always,exit -F arch=b64 -S rename,unlink,rmdir,unlinkat,renameat -F auid\>=1000 -F
auid!=unset -F key=delete -a always,exit -F arch=b32 -S
rename,unlink,rmdir,unlinkat,renameat -F auid\>=1000 -F auid!=unset -F key=delete
Merge the rules into /etc/audit/audit.rules:

```text
$ augenrules --load
```

## 1.377 ALMA-09-049080 AlmaLinux OS 9 must generate audit records for all account creations, modifications, disabling, and termination events that affect /var/log/faillock.

Level: CAT II

Configure AlmaLinux OS 9 to generate audit records for all account creations,
modifications, disabling, and termination events that affect "/var/log/faillock".
Add the following to the "/etc/audit/rules.d/audit.rules" file:
-w /var/log/faillock -p wa -k logins
Merge the rules into /etc/audit/audit.rules:

```text
$ augenrules --load
```

Reboot the server so the changes to take effect.

## 1.378 ALMA-09-049190 AlmaLinux OS 9 must generate audit records for any use of the "gpasswd" command.

Level: CAT II

Configure AlmaLinux OS 9 to generate audit records upon successful/unsuccessful
attempts to use the "gpasswd" command.
Add the following to the "/etc/audit/rules.d/audit.rules" file:
-a always,exit -F path=/usr/bin/gpasswd -F perm=x -F auid\>=1000 -F auid!=unset -k
privileged-gpasswd
Merge the rules into /etc/audit/audit.rules:

```text
$ augenrules --load
```

## 1.379 ALMA-09-049300 AlmaLinux OS 9 must audit all uses of the kmod command.

Level: CAT II

Configure AlmaLinux OS 9 to generate audit records upon successful/unsuccessful
attempts to use the "kmod" command.
Add the following lines to the "/etc/audit/rules.d/audit.rules" file:
-a always,exit -F path=/usr/bin/kmod -F perm=x -F auid\>=1000 -F auid!=unset -k
modules
Merge the rules into /etc/audit/audit.rules:

```text
$ augenrules --load
```

## 1.380 ALMA-09-049410 AlmaLinux OS 9 must generate audit records for any use of the "newgrp" command.

Level: CAT II

Configure AlmaLinux OS 9 to generate audit records upon successful/unsuccessful
attempts to use the "newgrp" command.
Add the following to the "/etc/audit/rules.d/audit.rules" file:
-a always,exit -F path=/usr/bin/newgrp -F perm=x -F auid\>=1000 -F auid!=unset -k
priv_cmd
Merge the rules into /etc/audit/audit.rules:

```text
$ augenrules --load
```

## 1.381 ALMA-09-049520 AlmaLinux OS 9 must generate audit records for any use of the "passwd" command.

Level: CAT II

Configure AlmaLinux OS 9 to generate audit records upon successful/unsuccessful
attempts to use the "passwd" command.
Add the following to the "/etc/audit/rules.d/audit.rules" file:
-a always,exit -F path=/usr/bin/passwd -F perm=x -F auid\>=1000 -F auid!=unset -k
privileged-passwd
Merge the rules into /etc/audit/audit.rules:

```text
$ augenrules --load
```

## 1.382 ALMA-09-049630 AlmaLinux OS 9 must generate audit records for any use of the "postdrop" command.

Level: CAT II

Configure AlmaLinux OS 9 to generate audit records upon successful/unsuccessful
attempts to use the "postdrop" command.
Add the following to the "/etc/audit/rules.d/audit.rules" file:
-a always,exit -F path=/usr/sbin/postdrop -F perm=x -F auid\>=1000 -F auid!=unset -k
privileged-unix-update
Merge the rules into /etc/audit/audit.rules:

```text
$ augenrules --load
```

## 1.383 ALMA-09-049740 AlmaLinux OS 9 must generate audit records for any use of the "postqueue" command.

Level: CAT II

Configure AlmaLinux OS 9 to generate audit records upon successful/unsuccessful
attempts to use the "postqueue" command.
Add the following to the "/etc/audit/rules.d/audit.rules" file:
-a always,exit -F path=/usr/sbin/postqueue -F perm=x -F auid\>=1000 -F auid!=unset -k
privileged-unix-update
Merge the rules into /etc/audit/audit.rules:

```text
$ augenrules --load
```

## 1.384 ALMA-09-049850 AlmaLinux OS 9 must generate audit records for any use of the "su" command.

Level: CAT II

Configure AlmaLinux OS 9 to generate audit records upon successful/unsuccessful
attempts to use the "su" command.
Add the following to the "/etc/audit/rules.d/audit.rules" file:
-a always,exit -S all -F path=/usr/bin/su -F perm=x -F auid\>=1000 -F auid!=unset -F
key=privileged-priv_change
Merge the rules into /etc/audit/audit.rules:

```text
$ augenrules --load
```

## 1.385 ALMA-09-049960 AlmaLinux OS 9 must generate audit records for any use of the "sudo" command.

Level: CAT II

Configure AlmaLinux OS 9 to generate audit records upon successful/unsuccessful
attempts to use the "sudo" command.
Add the following to the "/etc/audit/rules.d/audit.rules" file:
-a always,exit -S all -F path=/usr/bin/sudo -F perm=x -F auid\>=1000 -F auid!=unset -F
key=priv_cmd
Merge the rules into /etc/audit/audit.rules:

```text
$ augenrules --load
```

## 1.386 ALMA-09-050070 AlmaLinux OS 9 must generate audit records for any use of the "semanage" command.

Level: CAT II

Configure AlmaLinux OS 9 to generate audit records upon successful/unsuccessful
attempts to use the "semanage" command.
Add the following to the "/etc/audit/rules.d/audit.rules" file:
-a always,exit -F path=/usr/sbin/semanage -F perm=x -F auid\>=1000 -F auid!=unset -k
privileged-unix-update"
Merge the rules into /etc/audit/audit.rules:

```text
$ augenrules --load
```

## 1.387 ALMA-09-050180 AlmaLinux OS 9 must generate audit records for any use of the "setfacl" command.

Level: CAT II

Configure AlmaLinux OS 9 to generate audit records upon successful/unsuccessful
attempts to use the "setfacl" command.
Add the following to the "/etc/audit/rules.d/audit.rules" file:
-a always,exit -F path=/usr/bin/setfacl -F perm=x -F auid\>=1000 -F auid!=unset -k
perm_mod
Merge the rules into /etc/audit/audit.rules:

```text
$ augenrules --load
```

## 1.388 ALMA-09-050290 AlmaLinux OS 9 must generate audit records for any use of the "setfiles" command.

Level: CAT II

Configure AlmaLinux OS 9 to generate audit records upon successful/unsuccessful
attempts to use the "setfiles" command.
Add the following to the "/etc/audit/rules.d/audit.rules" file:
-a always,exit -F path=/usr/sbin/setfiles -F perm=x -F auid\>=1000 -F auid!=unset -k
privileged-unix-update
Merge the rules into /etc/audit/audit.rules:

```text
$ augenrules --load
```

## 1.389 ALMA-09-050400 AlmaLinux OS 9 must generate audit records for any use of the "setsebool" command.

Level: CAT II

Configure AlmaLinux OS 9 to generate audit records upon successful/unsuccessful
attempts to use the "setsebool" command.
Add the following to the "/etc/audit/rules.d/audit.rules" file:
-a always,exit -F path=/usr/sbin/setsebool -F perm=x -F auid\>=1000 -F auid!=unset -F
key=privileged
Merge the rules into /etc/audit/audit.rules:

```text
$ augenrules --load
```

## 1.390 ALMA-09-050510 AlmaLinux OS 9 must generate audit records for any use of the "ssh-agent" command.

Level: CAT II

Configure AlmaLinux OS 9 to generate audit records upon successful/unsuccessful
attempts to use the "ssh-agent" command.
Add the following to the "/etc/audit/rules.d/audit.rules" file:
-a always,exit -F path=/usr/bin/ssh-agent -F perm=x -F auid\>=1000 -F auid!=unset -k
privileged-ssh
Merge the rules into /etc/audit/audit.rules:

```text
$ augenrules --load
```

## 1.391 ALMA-09-050620 AlmaLinux OS 9 must generate audit records for any use of the "ssh-keysign" command.

Level: CAT II

Configure AlmaLinux OS 9 to generate audit records upon successful/unsuccessful
attempts to use the "ssh-keysign" command.
Add the following to the "/etc/audit/rules.d/audit.rules" file:
-a always,exit -F path=/usr/libexec/openssh/ssh-keysign -F perm=x -F auid\>=1000 -F
auid!=unset -k privileged-ssh
Merge the rules into /etc/audit/audit.rules:

```text
$ augenrules --load
```

## 1.392 ALMA-09-050730 AlmaLinux OS 9 must generate audit records for any use of the "sudoedit" command.

Level: CAT II

Configure AlmaLinux OS 9 to generate audit records upon successful/unsuccessful
attempts to use the "sudoedit" command.
Add the following to the "/etc/audit/rules.d/audit.rules" file:
-a always,exit -F path=/usr/bin/sudoedit -F perm=x -F auid\>=1000 -F auid!=unset -k
priv_cmd
Merge the rules into /etc/audit/audit.rules:

```text
$ augenrules --load
```

## 1.393 ALMA-09-050840 AlmaLinux OS 9 must generate audit records for any use of the "pam_timestamp_check" command.

Level: CAT II

Configure AlmaLinux OS 9 to generate audit records upon successful/unsuccessful
attempts to use the "pam_timestamp_check" command.
Add the following to the "/etc/audit/rules.d/audit.rules" file:
-a always,exit -F path=/usr/sbin/pam_timestamp_check -F perm=x -F auid\>=1000 -F
auid!=unset -k privileged-pam_timestamp_check
Merge the rules into /etc/audit/audit.rules:

```text
$ augenrules --load
```

## 1.394 ALMA-09-050950 AlmaLinux OS 9 must generate audit records for any use of the "unix_chkpwd" command.

Level: CAT II

Configure AlmaLinux OS 9 to generate audit records upon successful/unsuccessful
attempts to use the "unix_chkpwd" command.
Add the following to the "/etc/audit/rules.d/audit.rules" file:
-a always,exit -F path=/usr/sbin/unix_chkpwd -F perm=x -F auid\>=1000 -F auid!=unset -
k privileged-unix-update
Merge the rules into /etc/audit/audit.rules:

```text
$ augenrules --load
```

## 1.395 ALMA-09-051060 AlmaLinux OS 9 must generate audit records for any use of the "unix_update" command.

Level: CAT II

Configure AlmaLinux OS 9 to generate audit records upon successful/unsuccessful
attempts to use the "unix_update" command.
Add the following to the "/etc/audit/rules.d/audit.rules" file:
-a always,exit -F path=/usr/sbin/unix_update -F perm=x -F auid\>=1000 -F auid!=unset -
k privileged-unix-update
Merge the rules into /etc/audit/audit.rules:

```text
$ augenrules --load
```

## 1.396 ALMA-09-051170 AlmaLinux OS 9 must generate audit records for any use of the "userhelper" command.

Level: CAT II

Configure AlmaLinux OS 9 to generate audit records upon successful/unsuccessful
attempts to use the "userhelper" command.
Add the following to the "/etc/audit/rules.d/audit.rules" file:
-a always,exit -F path=/usr/sbin/userhelper -F perm=x -F auid\>=1000 -F auid!=unset -k
privileged-unix-update
Merge the rules into /etc/audit/audit.rules:

```text
$ augenrules --load
```

## 1.397 ALMA-09-051280 AlmaLinux OS 9 must generate audit records for any use of the "usermod" command.

Level: CAT II

Configure AlmaLinux OS 9 to generate audit records upon successful/unsuccessful
attempts to use the "usermod" command.
Add the following to the "/etc/audit/rules.d/audit.rules" file:
-a always,exit -F path=/usr/sbin/usermod -F perm=x -F auid\>=1000 -F auid!=unset -k
privileged-usermod
Merge the rules into /etc/audit/audit.rules:

```text
$ augenrules --load
```

## 1.398 ALMA-09-051390 AlmaLinux OS 9 must audit all uses of the setxattr, fsetxattr, lsetxattr, removexattr, fremovexattr, and lremovexattr system calls.

Level: CAT II

Configure AlmaLinux OS 9 to generate audit records upon successful/unsuccessful
attempts to use the "setxattr", "fsetxattr", "lsetxattr", "removexattr", "fremovexattr", and
"lremovexattr" syscalls.
Add the following to the "/etc/audit/rules.d/audit.rules" file:
-a always,exit -F arch=b32 -S
setxattr,fsetxattr,lsetxattr,removexattr,fremovexattr,lremovexattr -F auid\>=1000 -F
auid!=unset -k perm_mod -a always,exit -F arch=b64 -S
setxattr,fsetxattr,lsetxattr,removexattr,fremovexattr,lremovexattr -F auid\>=1000 -F
auid!=unset -k perm_mod -a always,exit -F arch=b32 -S
setxattr,fsetxattr,lsetxattr,removexattr,fremovexattr,lremovexattr -F auid=0 -k perm_mod
-a always,exit -F arch=b64 -S
setxattr,fsetxattr,lsetxattr,removexattr,fremovexattr,lremovexattr -F auid=0 -k perm_mod
Merge the rules into /etc/audit/audit.rules:

```text
$ augenrules --load
```

## 1.399 ALMA-09-051830 AlmaLinux OS 9 must allocate an audit_backlog_limit of sufficient size to capture processes that start prior to the audit daemon.

Level: CAT III

Configure AlmaLinux OS 9 to allocate sufficient audit_backlog_limit to capture
processes that start prior to the audit daemon with the following command:

```text
$ grubby --update-kernel=ALL --args=audit_backlog_limit=8192
```

## 1.400 ALMA-09-051940 AlmaLinux OS 9 must use a separate file system for the system audit data path.

Level: CAT III

Migrate the system audit data path onto a separate file system.

## 1.401 ALMA-09-052050 AlmaLinux OS 9 must allocate audit record storage capacity to store at least one week's worth of audit records.

Level: CAT II

Allocate enough storage capacity for at least one week of audit records when audit
records are not immediately sent to a central audit record storage facility.
If audit records are stored on a partition made specifically for audit records, resize the
partition with sufficient space to contain one week of audit records.
If audit records are not stored on a partition made specifically for audit records, a new
partition with sufficient space will need be to be created.

## 1.402 ALMA-09-052160 AlmaLinux OS 9 audispd-plugins package must be installed.

Level: CAT II

The audispd-plugins package can be installed with the following command:

```text
$ dnf install audispd-plugins
```

## 1.403 ALMA-09-052270 AlmaLinux OS 9 must label all offloaded audit logs before sending them to the central log server.

Level: CAT II

Edit the /etc/audit/auditd.conf file and add or update the "name_format" option:
name_format = HOSTNAME
The audit daemon must be restarted for changes to take effect.

## 1.404 ALMA-09-052380 AlmaLinux OS 9 must take appropriate action when the internal event queue is full.

Level: CAT II

Edit the /etc/audit/auditd.conf file and add or update the "overflow_action" option:
overflow_action = SYSLOG
The audit daemon must be restarted for changes to take effect.

## 1.405 ALMA-09-052490 AlmaLinux OS 9 must be configured to offload audit records onto a different system from the system being audited via syslog.

Level: CAT II

Edit the /etc/audit/plugins.d/syslog.conf file and add or update the "active" option:
active = yes
The audit daemon must be restarted for changes to take effect.

## 1.406 ALMA-09-052600 AlmaLinux OS 9 must authenticate the remote logging server for offloading audit logs via rsyslog.

Level: CAT II

Configure AlmaLinux OS 9 to authenticate the remote logging server for offloading audit
logs by setting the following option in "/etc/rsyslog.conf" or
"/etc/rsyslog.d/[customfile].conf":
$ActionSendStreamDriverAuthMode x509/name

## 1.407 ALMA-09-052710 AlmaLinux OS 9 must encrypt the transfer of audit records offloaded onto a different system or media from the system being audited via rsyslog.

Level: CAT II

Configure AlmaLinux OS 9 to encrypt offloaded audit records via rsyslog by setting the
following options in "/etc/rsyslog.conf" or "/etc/rsyslog.d/[customfile].conf":
$ActionSendStreamDriverMode 1

## 1.408 ALMA-09-052820 AlmaLinux OS 9 must encrypt, via the gtls driver, the transfer of audit records offloaded onto a different system or media from the system being audited via rsyslog.

Level: CAT II

Configure AlmaLinux OS 9 to use the gtls driver to encrypt offloaded audit records by
setting the following options in "/etc/rsyslog.conf" or "/etc/rsyslog.d/[customfile].conf":
$DefaultNetstreamDriver gtls

## 1.409 ALMA-09-052930 AlmaLinux OS 9 must have the rsyslog package installed.

Level: CAT II

The rsyslog package can be installed with the following command:

```text
$ dnf install rsyslog
```

## 1.410 ALMA-09-053040 AlmaLinux OS 9 must be configured to forward audit records via TCP to a different system or media from the system being audited via rsyslog.

Level: CAT III

Configure AlmaLinux OS 9 to offload audit records onto a different system or media
from the system being audited via TCP using rsyslog by specifying the remote logging
server in "/etc/rsyslog.conf"" or "/etc/rsyslog.d/[customfile].conf" with the name or IP
address of the log aggregation server.
. @@[server]:[port]"

## 1.411 ALMA-09-053150 The rsyslog service on AlmaLinux OS 9 must be active.

Level: CAT II

To enable the rsyslog service, run the following command:

```text
$ systemctl enable --now rsyslog
```

## 1.412 ALMA-09-053260 AlmaLinux OS 9 must take action when allocated audit record storage volume reaches 95 percent of the audit record storage capacity.

Level: CAT II

Configure AlmaLinux OS 9 to initiate an action when allocated audit record storage
volume reaches 95 percent of the repository maximum audit record storage capacity by
adding/modifying the following line in the /etc/audit/auditd.conf file.
admin_space_left = 5%

## 1.413 ALMA-09-053370 AlmaLinux OS 9 must take action when allocated audit record storage volume reaches 95 percent of the repository maximum audit record storage capacity.

Level: CAT II

Configure the "auditd" service to take action in the event of allocated audit record
storage volume reaches 95 percent of the repository maximum audit record storage
capacity.
Edit the following line in "/etc/audit/auditd.conf" to ensure that the system is forced into
single user mode in the event the audit record storage volume is about to reach
maximum capacity:
admin_space_left_action = single
The audit daemon must be restarted for changes to take effect.

## 1.414 ALMA-09-053480 AlmaLinux OS 9 must take action when allocated audit record storage volume reaches 75 percent of the repository maximum audit record storage capacity.

Level: CAT II

Configure AlmaLinux OS 9 to initiate an action to notify the SA and ISSO (at a
minimum) when allocated audit record storage volume reaches (at most) 75 percent of
the repository maximum audit record storage capacity by adding/modifying the following
line in the /etc/audit/auditd.conf file.
space_left = 25%

## 1.415 ALMA-09-053590 AlmaLinux OS 9 must notify the system administrator (SA) and information system security officer (ISSO) (at a minimum) when allocated audit record storage volume reaches 75 percent usage.

Level: CAT II

Configure AlmaLinux OS 9 to initiate an action to notify the SA and ISSO (at a
minimum) when allocated audit record storage volume reaches 75 percent of the
repository maximum audit record storage capacity by adding/modifying the following line
in the /etc/audit/auditd.conf file.
space_left_action = email

## 1.416 ALMA-09-053810 AlmaLinux OS 9 System Administrator (SA) and/or information system security officer (ISSO) (at a minimum) must be alerted of an audit processing failure event.

Level: CAT II

Configure the "auditd" service to notify the SA and ISSO in the event of an audit
processing failure.
Edit the following line in "/etc/audit/auditd.conf" to ensure that administrators are notified
via email for those situations:
action_mail_acct = root

## 1.417 ALMA-09-053920 AlmaLinux OS 9 must have mail aliases to notify the information system security officer (ISSO) and system administrator (SA) (at a minimum) in the event of an audit processing failure.

Level: CAT II

Edit the aliases map file (by default /etc/aliases) used by Postfix and configure a root
alias (using the user isso as an example):
root: isso
Update the aliases database with the command:

```text
$ newaliases
```

## 1.418 ALMA-09-054030 AlmaLinux OS 9 audit system must take appropriate action when an error writing to the audit storage volume occurs.

Level: CAT II

Configure AlmaLinux OS 9 to shut down by default upon audit failure (unless availability
is an overriding concern).
Add or update the following line ("disk_error_action" can be set to "HALT" or "SINGLE"
depending on configuration) in the "/etc/audit/auditd.conf" file:
disk_error_action = HALT
If availability has been determined to be more important, and this decision is
documented with the information system security officer (ISSO), configure AlmaLinux
OS 9 to notify system administration staff and ISSO staff in the event of an audit
processing failure by setting the "disk_error_action" to "SYSLOG".

## 1.419 ALMA-09-054140 AlmaLinux OS 9 audit system must take appropriate action when the audit storage volume is full.

Level: CAT II

Configure AlmaLinux OS 9 to shut down by default upon audit failure (unless availability
is an overriding concern).
Add or update the following line ("disk_full_action" can be set to "HALT" or "SINGLE"
depending on configuration) in the "/etc/audit/auditd.conf" file:
disk_full_action = HALT
If availability has been determined to be more important, and this decision is
documented with the information system security officer (ISSO), configure AlmaLinux
OS 9 to notify system administration staff and ISSO staff in the event of an audit
processing failure by setting the "disk_full_action" to "SYSLOG".

## 1.420 ALMA-09-054250 AlmaLinux OS 9 must take appropriate action when a critical audit processing failure occurs.

Level: CAT II

Configure AlmaLinux OS 9 to halt the system when auditing failures occur.
Add the following line to the /etc/audit/audit.rules file:
-f 2
Reload the audit rules with the following command:
auditctl -R /etc/audit/audit.rules

## 1.421 ALMA-09-054360 AlmaLinux OS 9 audit system must make full use of the audit storage space.

Level: CAT II

Configure AlmaLinux OS 9 to make full use of the auditd storage volume with rotation
enabled.
Add or update the following line in the "/etc/audit/auditd.conf" file to a value large
enough to make efficient use of the auditd storage volume:
max_log_file = 100

## 1.422 ALMA-09-054470 AlmaLinux OS 9 audit system must take appropriate action when the audit files have reached maximum size.

Level: CAT II

Configure AlmaLinux OS 9 to rotate the audit log when it reaches maximum size.
Add or update the following line ("max_log_file_action" can be set to "ROTATE" or
"KEEP_LOGS" depending on configuration) in the "/etc/audit/auditd.conf" file:
max_log_file_action = ROTATE

## 1.423 ALMA-09-054580 AlmaLinux OS 9 audit system must retain an optimal number of audit records.

Level: CAT II

Configure AlmaLinux OS 9 to make full use of the auditd storage volume with rotation
enabled.
Add or update the following line ("num_logs" can be set to a number between 2 and 99)
in the "/etc/audit/auditd.conf" file:
num_logs = 5

## 1.424 ALMA-09-054690 AlmaLinux OS 9 must periodically flush audit records to disk to prevent the loss of audit records.

Level: CAT II

Configure AlmaLinux OS 9 to flush audit to disk by adding or updating the following rule
in "/etc/audit/auditd.conf":
freq = 100
The audit daemon must be restarted for the changes to take effect.

## 1.425 ALMA-09-054910 The auditd service must be enabled on AlmaLinux OS 9.

Level: CAT II

To enable the auditd service run the following command:

```text
$ systemctl enable --now auditd
```

## 1.426 ALMA-09-055130 The chronyd service must be enabled.

Level: CAT II

To enable the chronyd service run the following command:

```text
$ systemctl enable --now chronyd
```

## 1.427 ALMA-09-055240 AlmaLinux OS 9 must have the chrony package installed.

Level: CAT II

The chrony package can be installed with the following command:

```text
$ dnf install chrony
```

## 1.428 ALMA-09-055350 AlmaLinux OS 9 must securely compare internal information system clocks at least every 24 hours.

Level: CAT II

Configure AlmaLinux OS 9 to securely compare internal information system clocks at
least every 24 hours with an NTP server by adding/modifying the following line in the
/etc/chrony.conf file.
server \<ntp.server.name\> iburst maxpoll 16

## 1.429 ALMA-09-055680 AlmaLinux OS 9 audit log directory must be owned by root to prevent unauthorized read access.

Level: CAT II

Change the audit directory to be owned by the root user and group:

```text
$ chown root:root /var/log/audit
```

## 1.430 ALMA-09-055790 AlmaLinux OS 9 audit log directory must have 0700 permissions to prevent unauthorized read access.

Level: CAT II

Change the audit directory to have 0700 permissions:

```text
$ chmod 0700 /var/log/audit
```

## 1.431 ALMA-09-055900 AlmaLinux OS 9 audit logs must be owned by the root group to prevent unauthorized read access.

Level: CAT II

Change the audit logs to be owned by the root group:

```text
$ chgrp root /var/log/audit/audit.log
```

Then set the group to root in /etc/audit/auditd.conf by adding or updating the following
line:
log_group = root

## 1.432 ALMA-09-056010 AlmaLinux OS 9 audit logs must be owned by root to prevent unauthorized read access.

Level: CAT II

Change the audit logs to be owned by the root user:

```text
$ chown root /var/log/audit/*
```

## 1.433 ALMA-09-056120 AlmaLinux OS 9 audit logs must have 0600 permissions to prevent unauthorized read access.

Level: CAT II

Change the audit logs to have 0600 permissions:

```text
$ chmod 0600 /var/log/audit/*
```

## 1.434 ALMA-09-056230 AlmaLinux OS 9 audit tools must be group-owned by root.

Level: CAT II

Configure the audit tools to be group-owned by "root" by running the following
command:

```text
$ chgrp root [audit_tool]
```

Replace "[audit_tool]" with each audit tool not group-owned by "root".

## 1.435 ALMA-09-056340 AlmaLinux OS 9 audit tools must be owned by root.

Level: CAT II

Configure the audit tools to be owned by "root" by running the following command:

```text
$ chown root [audit_tool]
```

Replace "[audit_tool]" with each audit tool not owned by "root".

## 1.436 ALMA-09-056560 AlmaLinux OS 9 audit tools must have a mode of 0755 or less permissive.

Level: CAT II

Configure the audit tools to have a mode of "0755" by running the following command:

```text
$ chmod 0755 [audit_tool]
```

Replace "[audit_tool]" with each audit tool that has a more permissive mode than 0755.

## 1.437 ALMA-09-056780 AlmaLinux OS 9 audit system must protect logon UIDs from unauthorized change.

Level: CAT II

Configure AlmaLinux OS 9 auditing to prevent modification of login UIDs once they are
set by adding the following line to /etc/audit/rules.d/audit.rules:
--loginuid-immutable

## 1.438 ALMA-09-056890 AlmaLinux OS 9 must use cryptographic mechanisms to protect the integrity of audit tools.

Level: CAT II

Add or update the following lines to "/etc/aide.conf", to protect the integrity of the audit
tools:
/usr/sbin/auditctl p+i+n+u+g+s+b+acl+xattrs+sha512 /usr/sbin/auditd
p+i+n+u+g+s+b+acl+xattrs+sha512 /usr/sbin/ausearch
p+i+n+u+g+s+b+acl+xattrs+sha512 /usr/sbin/aureport
p+i+n+u+g+s+b+acl+xattrs+sha512 /usr/sbin/autrace
p+i+n+u+g+s+b+acl+xattrs+sha512 /usr/sbin/augenrules
p+i+n+u+g+s+b+acl+xattrs+sha512

## 1.439 ALMA-09-057110 AlmaLinux OS 9 audit system must protect auditing rules from unauthorized change.

Level: CAT II

Configure the audit system to set the audit rules to be immutable by adding the
following line to the end of "/etc/audit/rules.d/audit.rules"
-e 2
