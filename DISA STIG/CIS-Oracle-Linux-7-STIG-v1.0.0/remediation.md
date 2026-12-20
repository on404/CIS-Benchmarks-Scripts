# Remediation steps - CIS Oracle Linux 7 STIG Benchmark v1.0.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 OL07-00-010010 The Oracle Linux operating system must be configured so that the file permissions, ownership, and group membership of system files and commands match the vendor values. (Manual)

Level: CAT I

Run the following command to determine which package owns the file:

```text
# rpm -qf <filename>
```

Reset the user and group ownership of files within a package with the following
command:

```text
# rpm --setugids <packagename>
```

Reset the permissions of files within a package with the following command:

```text
# rpm --setperms <packagename>
```

## 1.2 OL07-00-010019 The Oracle Linux operating system must ensure cryptographic verification of vendor software packages. (Manual)

Level: CAT II

Install Oracle package-signing key on the system and verify its fingerprint matches
vendor value.
Insert OL 7 installation disc or attach OL 7 installation image to the system. Mount the
disc or image to make the contents accessible inside the system.
Assuming the mounted location is "/media/cdrom", use the following command to copy
Oracle GPG key file onto the system:

```text
$ sudo cp /media/cdrom/RPM-GPG-KEY-oracle /etc/pki/rpm-gpg/
```

Import Oracle GPG keys from key file into system keyring:

```text
$ sudo rpm --import /etc/pki/rpm-gpg/RPM-GPG-KEY-oracle
```

Using the steps listed in the Check Text, confirm the newly imported key shows as
installed on the system and verify its fingerprint matches vendor value.

## 1.3 OL07-00-010020 The Oracle Linux operating system must be configured so that the cryptographic hash of system files and commands matches vendor values. (Manual)

Level: CAT I

Run the following command to determine which package owns the file:

```text
# rpm -qf <filename>
```

The package can be reinstalled from a yum repository using the command:

```text
# sudo yum reinstall <packagename>
```

Alternatively, the package can be reinstalled from trusted media using the command:

```text
# sudo rpm -Uvh <packagename>
```

## 1.4 OL07-00-010030 The Oracle Linux operating system must display the Standard Mandatory DoD Notice and Consent Banner before granting local or remote access to the system via a graphical user logon. (Manual)

Level: CAT II

Configure the operating system to display the Standard Mandatory DoD Notice and
Consent Banner before granting access to the system.
Note: If the system does not have GNOME installed, this requirement is Not Applicable.
Create a database to contain the system-wide graphical user logon settings (if it does
not already exist) with the following command:

```text
# touch /etc/dconf/db/local.d/01-banner-message
```

Add the following line to the [org/gnome/login-screen] section of the
"/etc/dconf/db/local.d/01-banner-message":

```text
[org/gnome/login-screen]
banner-message-enable=true
```

Update the system databases:

```text
# dconf update
```

Users must log out, and then log in again before the system-wide settings take effect.

## 1.5 OL07-00-010040 The Oracle Linux operating system must display the approved Standard Mandatory DoD Notice and Consent Banner before granting local or remote access to the system via a graphical user logon. (Manual)

Level: CAT II

Configure the operating system to display the approved Standard Mandatory DoD
Notice and Consent Banner before granting access to the system.
Note: If the system does not have a Graphical User Interface installed, this requirement
is Not Applicable.
Create a database to contain the system-wide graphical user logon settings (if it does
not already exist) with the following command:

```text
# touch /etc/dconf/db/local.d/01-banner-message
```

Add the following line to the [org/gnome/login-screen] section of the
"/etc/dconf/db/local.d/01-banner-message":

```text
[org/gnome/login-screen]
banner-message-enable=true
banner-message-text='You are accessing a U.S. Government (USG) Information System (IS) that is provided for USG-authorized use only.\nBy using this IS (which includes any device attached to this IS), you consent to the following conditions:\n-The USG routinely intercepts and monitors communications on this IS for purposes including, but not limited to, penetration testing, COMSEC monitoring, network operations and defense, personnel misconduct (PM), law enforcement (LE), and counterintelligence (CI) investigations.\n-At any time, the USG may inspect and seize data stored on this IS.\n-Communications using, or data stored on, this IS are not private, are subject to routine monitoring, interception, and search, and may be disclosed or used for any USG-authorized purpose.\n-This IS includes security measures (e.g., authentication and access controls) to protect USG interests--not for your personal benefit or privacy.\n-Notwithstanding the above, using this IS does not constitute consent to PM, LE or CI investigative searching or monitoring of the content of privileged communications, or work product, related to personal representation or services by attorneys, psychotherapists, or clergy, and their assistants. Such communications and work product are private and confidential. See User Agreement for details.'
```

Note: The "\n" characters are for formatting only. They will not be displayed on the
Graphical User Interface.
Run the following command to update the database:

```text
# dconf update
```

## 1.6 OL07-00-010050 The Oracle Linux operating system must display the Standard Mandatory DoD Notice and Consent Banner before granting local or remote access to the system via a command line user logon. (Manual)

Level: CAT II

Configure the operating system to display the Standard Mandatory DoD Notice and
Consent Banner before granting access to the system via the command line by editing
the "/etc/issue" file.
Replace the default text with the Standard Mandatory DoD Notice and Consent Banner.
The DoD required text is:

```text
"You are accessing a U.S. Government (USG) Information System (IS) that is provided for USG-authorized use only.
By using this IS (which includes any device attached to this IS), you consent to the following conditions:
-The USG routinely intercepts and monitors communications on this IS for purposes including, but not limited to, penetration testing, COMSEC monitoring, network operations and defense, personnel misconduct (PM), law enforcement (LE), and counterintelligence (CI) investigations.
-At any time, the USG may inspect and seize data stored on this IS. -Communications using, or data stored on, this IS are not private, are subject to routine monitoring, interception, and search, and may be disclosed or used for any USG-authorized purpose.
-This IS includes security measures (e.g., authentication and access controls) to protect USG interests--not for your personal benefit or privacy. -Notwithstanding the above, using this IS does not constitute consent to PM, LE or CI investigative searching or monitoring of the content of privileged communications, or work product, related to personal representation or services by attorneys, psychotherapists, or clergy, and their assistants. Such communications and work product are private and confidential. See User Agreement for details."
```

## 1.7 OL07-00-010060 The Oracle Linux operating system must enable a user session lock until that user re-establishes access using established identification and authentication procedures. (Manual)

Level: CAT II

Configure the operating system to enable a user's session lock until that user re-
establishes access using established identification and authentication procedures.
Create a database to contain the system-wide screensaver settings (if it does not
already exist) with the following example:

```text
# touch /etc/dconf/db/local.d/00-screensaver
```

Edit the "[org/gnome/desktop/screensaver]" section of the database file and add or
update the following lines:

```text
# Set this to true to lock the screen when the screensaver activates
lock-enabled=true
```

Update the system databases:

```text
# dconf update
```

Users must log out and then log in again before the system-wide settings take effect.

## 1.8 OL07-00-010062 The Oracle Linux operating system must prevent a user from overriding the screensaver lock-enabled setting for the graphical user interface. (Manual)

Level: CAT II

Configure the operating system to prevent a user from overriding a screensaver lock
after a 15-minute period of inactivity for graphical user interfaces.
Create a database to contain the system-wide screensaver settings (if it does not
already exist) with the following command:
Note: The example below is using the database "local" for the system, so if the system
is using another database in "/etc/dconf/profile/user", the file should be created under
the appropriate subdirectory.

```text
# touch /etc/dconf/db/local.d/locks/session
```

Add the setting to lock the screensaver lock-enabled setting:

```text
/org/gnome/desktop/screensaver/lock-enabled
```

## 1.9 OL07-00-010061 The Oracle Linux operating system must uniquely identify and must authenticate users using multifactor authentication via a graphical user logon. (Manual)

Level: CAT II

Configure the operating system to uniquely identify and authenticate users using
multifactor authentication via a graphical user logon.
Note: If the system does not have GNOME installed, this requirement is Not Applicable.
Create a database to contain the system-wide screensaver settings (if it does not
already exist) with the following command:
Note: The example is using the local system database, so if the system is using another
database in "/etc/dconf/profile/user", create the file under the appropriate subdirectory.

```text
# touch /etc/dconf/db/local.d/00-defaults
```

Edit "[org/gnome/login-screen]" and add or update the following line:

```text
enable-smartcard-authentication=true
```

Update the system databases:

```text
# dconf update
```

## 1.10 OL07-00-010063 The Oracle Linux operating system must disable the login screen user list for graphical user interfaces. (Manual)

Level: CAT II

Configure the operating system to disable the login screen user list for graphical user
interfaces.
Create or edit the gdm profile in "/etc/dconf/profile/" to contain the following lines:

```text
$ sudo vi /etc/dconf/profile/gdm
user-db:user
system-db:gdm
file-db:/usr/share/gdm/greeter-dconf-defaults
```

Create or edit the gdm database for machine-wide settings in "/etc/dconf/db/gdm.d/"
with the following lines:

```text
$ sudo vi /etc/dconf/db/gdm.d/00-login-screen
[org/gnome/login-screen]
disable-user-list=true
```

Update the system databases by updating the dconf utility:

```text
$ sudo dconf update
```

If the login screen user list persists after updating the system databases, you can restart
the GNOME Desktop without rebooting the system:

```text
$ sudo systemctl restart gdm
```

## 1.11 OL07-00-010070 The Oracle Linux operating system must initiate a screensaver after a 15-minute period of inactivity for graphical user interfaces. (Manual)

Level: CAT II

Configure the operating system to initiate a screensaver after a 15-minute period of
inactivity for graphical user interfaces.
Create a database to contain the system-wide screensaver settings (if it does not
already exist) with the following command:

```text
# touch /etc/dconf/db/local.d/00-screensaver
```

Edit /etc/dconf/db/local.d/00-screensaver and add or update the following lines:

```text
[org/gnome/desktop/session]
# Set the lock time out to 900 seconds before the session is considered idle idle-delay=uint32 900
```

You must include the "uint32" along with the integer key values as shown.
Update the system databases:

```text
# dconf update
```

Users must log out and then log in again before the system-wide settings take effect.

## 1.12 OL07-00-010081 The Oracle Linux operating system must prevent a user from overriding the screensaver lock-delay setting for the graphical user interface. (Manual)

Level: CAT II

Configure the operating system to prevent a user from overriding a screensaver lock
after a 15-minute period of inactivity for graphical user interfaces.
Create a database to contain the system-wide screensaver settings (if it does not
already exist) with the following command:
Note: The example below is using the database "local" for the system, so if the system
is using another database in "/etc/dconf/profile/user", the file should be created under
the appropriate subdirectory.

```text
# touch /etc/dconf/db/local.d/locks/session
```

Add the setting to lock the screensaver lock delay:

```text
/org/gnome/desktop/screensaver/lock-delay
```

## 1.13 OL07-00-010082 The Oracle Linux operating system must prevent a user from overriding the session idle-delay setting for the graphical user interface. (Manual)

Level: CAT II

Configure the operating system to prevent a user from overriding a session lock after a
15-minute period of inactivity for graphical user interfaces.
Create a database to contain the system-wide screensaver settings (if it does not
already exist) with the following command:
Note: The example below is using the database "local" for the system, so if the system
is using another database in /etc/dconf/profile/user, the file should be created under the
appropriate subdirectory.

```text
# touch /etc/dconf/db/local.d/locks/session
```

Add the setting to lock the session idle delay:

```text
/org/gnome/desktop/session/idle-delay
```

## 1.14 OL07-00-010100 The Oracle Linux operating system must initiate a session lock for the screensaver after a period of inactivity for graphical user interfaces. (Manual)

Level: CAT II

Configure the operating system to initiate a session lock after a 15-minute period of
inactivity for graphical user interfaces.
Create a database to contain the system-wide screensaver settings (if it does not
already exist) with the following command:

```text
# touch /etc/dconf/db/local.d/00-screensaver
```

Add the setting to enable screensaver locking after 15 minutes of inactivity:

```text
[org/gnome/desktop/screensaver]
idle-activation-enabled=true
```

Update the system databases:

```text
# dconf update
```

Users must log out and back in again before the system-wide settings take effect.

## 1.15 OL07-00-010101 The Oracle Linux operating system must prevent a user from overriding the screensaver idle-activation-enabled setting for the graphical user interface. (Manual)

Level: CAT II

Configure the operating system to prevent a user from overriding a screensaver lock
after a 15-minute period of inactivity for graphical user interfaces.
Create a database to contain the system-wide screensaver settings (if it does not
already exist) with the following command:
Note: The example below is using the database "local" for the system, so if the system
is using another database in "/etc/dconf/profile/user", the file should be created under
the appropriate subdirectory.

```text
# touch /etc/dconf/db/local.d/locks/session
```

Add the setting to lock the screensaver idle-activation-enabled setting:

```text
/org/gnome/desktop/screensaver/idle-activation-enabled
```

## 1.16 OL07-00-010110 The Oracle Linux operating system must initiate a session lock for graphical user interfaces when the screensaver is activated. (Manual)

Level: CAT II

Configure the operating system to initiate a session lock for graphical user interfaces
when a screensaver is activated.
Create a database to contain the system-wide screensaver settings (if it does not
already exist) with the following command:

```text
# touch /etc/dconf/db/local.d/00-screensaver
```

Add the setting to enable session locking when a screensaver is activated:

```text
[org/gnome/desktop/screensaver]
lock-delay=uint32 5
```

The "uint32" must be included along with the integer key values as shown.
Update the system databases:

```text
# dconf update
```

Users must log out and then log in again before the system-wide settings take effect.

## 1.17 OL07-00-010118 The Oracle Linux operating system must be configured so that /etc/pam.d/passwd implements /etc/pam.d/system-auth when changing passwords. (Manual)

Level: CAT II

Configure PAM to utilize /etc/pam.d/system-auth when changing passwords.
Add the following line to "/etc/pam.d/passwd" (or modify the line to have the required
value):

```text
password substack system-auth
```

## 1.18 OL07-00-010119 The Oracle Linux operating system must be configured so that when passwords are changed or new passwords are established, pwquality must be used. (Manual)

Level: CAT II

Configure the operating system to use "pwquality" to enforce password complexity
rules.
Add the following line to "/etc/pam.d/system-auth" (or modify the line to have the
required value):

```text
password requisite pam_pwquality.so retry=3
```

Note: The value of "retry" should be between "1" and "3".

## 1.19 OL07-00-010120 The Oracle Linux operating system must be configured so that when passwords are changed or new passwords are established, the new password must contain at least one upper-case character. (Manual)

Level: CAT II

Configure the operating system to enforce password complexity by requiring that at
least one upper-case character be used by setting the "ucredit" option.
Add the following line to "/etc/security/pwquality.conf" (or modify the line to have the
required value):

```text
ucredit = -1
```

## 1.20 OL07-00-010130 The Oracle Linux operating system must be configured so that when passwords are changed or new passwords are established, the new password must contain at least one lower-case character. (Manual)

Level: CAT II

Configure the system to require at least one lower-case character when creating or
changing a password.
Add or modify the following line
in "/etc/security/pwquality.conf":

```text
lcredit = -1
```

## 1.21 OL07-00-010140 The Oracle Linux operating system must be configured so that when passwords are changed or new passwords are assigned, the new password must contain at least one numeric character. (Manual)

Level: CAT II

Configure the operating system to enforce password complexity by requiring that at
least one numeric character be used by setting the "dcredit" option.
Add the following line to /etc/security/pwquality.conf (or modify the line to have the
required value):

```text
dcredit = -1
```

## 1.22 OL07-00-010150 The Oracle Linux operating system must be configured so that when passwords are changed or new passwords are established, the new password must contain at least one special character. (Manual)

Level: CAT II

Configure the operating system to enforce password complexity by requiring that at
least one special character be used by setting the "ocredit" option.
Add the following line to "/etc/security/pwquality.conf" (or modify the line to have the
required value):

```text
ocredit = -1
```

## 1.23 OL07-00-010160 The Oracle Linux operating system must be configured so that when passwords are changed a minimum of eight of the total number of characters must be changed. (Manual)

Level: CAT II

Configure the operating system to require the change of at least eight of the total
number of characters when passwords are changed by setting the "difok" option.
Add the following line to "/etc/security/pwquality.conf" (or modify the line to have the
required value):

```text
difok = 8
```

## 1.24 OL07-00-010170 The Oracle Linux operating system must be configured so that when passwords are changed a minimum of four character classes must be changed. (Manual)

Level: CAT II

Configure the operating system to require the change of at least four character classes
when passwords are changed by setting the "minclass" option.
Add the following line to "/etc/security/pwquality.conf conf" (or modify the line to have
the required value):

```text
minclass = 4
```

## 1.25 OL07-00-010180 The Oracle Linux operating system must be configured so that when passwords are changed the number of repeating consecutive characters must not be more than three characters. (Manual)

Level: CAT II

Configure the operating system to require the change of the number of repeating
consecutive characters when passwords are changed by setting the "maxrepeat"
option.
Add the following line to "/etc/security/pwquality.conf conf" (or modify the line to have
the required value):

```text
maxrepeat = 3
```

## 1.26 OL07-00-010190 The Oracle Linux operating system must be configured so that when passwords are changed the number of repeating characters of the same character class must not be more than four characters. (Manual)

Level: CAT II

Configure the operating system to require the change of the number of repeating
characters of the same character class when passwords are changed by setting the
"maxclassrepeat" option.
Add the following line to "/etc/security/pwquality.conf" conf (or modify the line to have
the required value):

```text
maxclassrepeat = 4
```

## 1.27 OL07-00-010199 The Oracle Linux operating system must be configured to prevent overwriting of custom authentication configuration settings by the authconfig utility. (Manual)

Level: CAT II

Create custom configuration files and their corresponding symbolic links:
Rename the existing configuration files (skip this step if symbolic links are already
present):

```text
$ sudo mv /etc/pam.d/system-auth /etc/pam.d/system-auth-ac
$ sudo mv /etc/pam.d/password-auth /etc/pam.d/password-auth-ac
```

Create custom system-auth configuration file:

```text
$ sudo vi /etc/pam.d/system-auth-local
```

The new file, at minimum, must contain the following lines:

```text
auth        required      pam_faillock.so preauth silent audit deny=3 even_deny_root fail_interval=900 unlock_time=900
auth        include       system-auth-ac
auth        sufficient    pam_unix.so try_first_pass
auth        [default=die] pam_faillock.so authfail audit deny=3 even_deny_root fail_interval=900 unlock_time=900
account     required      pam_faillock.so
account     include       system-auth-ac
password    requisite     pam_pwhistory.so remember=5 retry=3
password    requisite     pam_pwquality.so retry=3
password    include       system-auth-ac
password    sufficient    pam_unix.so sha512 shadow try_first_pass use_authtok
session     include       system-auth-ac
```

Create custom password-auth configuration file:

```text
$ sudo vi /etc/pam.d/password-auth-local
```

The new file, at minimum, must contain the following lines:

```text
auth        required      pam_faillock.so preauth silent audit deny=3 even_deny_root fail_interval=900 unlock_time=900
auth        include       password-auth-ac
auth        sufficient    pam_unix.so try_first_pass
auth        [default=die] pam_faillock.so authfail audit deny=3 even_deny_root fail_interval=900 unlock_time=900
account     required      pam_faillock.so
account     include       password-auth-ac
password    requisite     pam_pwhistory.so use_authtok remember=5 retry=3 password    requisite     pam_pwquality.so retry=3
password    include       password-auth-ac
password    sufficient    pam_unix.so sha512 shadow try_first_pass use_authtok
session     include       password-auth-ac
```

Create new or move existing symbolic links to the new custom configuration files:

```text
$ sudo ln -sf /etc/pam.d/system-auth-local /etc/pam.d/system-auth
$ sudo ln -sf /etc/pam.d/password-auth-local /etc/pam.d/password-auth
```

Once finished, the following file structure should be present:

```text
$ sudo ls -1 /etc/pam.d/{password,system}-auth*
/etc/pam.d/password-auth
/etc/pam.d/password-auth-ac
/etc/pam.d/password-auth-local
/etc/pam.d/system-auth
/etc/pam.d/system-auth-ac
/etc/pam.d/system-auth-local
```

Note: With this solution in place, any custom settings to "system-auth" and "password-
auth" will be retained and not overwritten by the use of the authconfig utility. The
authconfig utility will write its settings to "system-auth-ac" and "password-auth-ac" and
continue to function as expected.

## 1.28 OL07-00-010200 The Oracle Linux operating system must be configured so that the PAM system service is configured to store only encrypted representations of passwords. (Manual)

Level: CAT II

Configure the operating system to store only SHA512 encrypted representations of
passwords.
Add the following line in "/etc/pam.d/system-auth":

```text
password    sufficient    pam_unix.so sha512 shadow try_first_pass use_authtok
```

Add the following line in "/etc/pam.d/password-auth":

```text
password    sufficient    pam_unix.so sha512 shadow try_first_pass use_authtok
```

Note: Per requirement OL07-00-010199, Oracle Linux 7 must be configured to not
overwrite custom authentication configuration settings while using the authconfig utility;
otherwise, manual changes to the listed files will be overwritten whenever the
authconfig utility is used.

## 1.29 OL07-00-010210 The Oracle Linux operating system must be configured to use the shadow file to store only encrypted representations of passwords. (Manual)

Level: CAT II

Configure the operating system to store only SHA512 encrypted representations of
passwords.
Add or update the following line in "/etc/login.defs":

```text
ENCRYPT_METHOD SHA512
```

## 1.30 OL07-00-010220 The Oracle Linux operating system must be configured so that user and group account administration utilities are configured to store only encrypted representations of passwords. (Manual)

Level: CAT II

Configure the operating system to store only SHA512 encrypted representations of
passwords.
Add or update the following line in "/etc/libuser.conf" in the [defaults] section:

```text
crypt_style = sha512
```

## 1.31 OL07-00-010230 The Oracle Linux operating system must be configured so that passwords for new users are restricted to a 24 hours/1 day minimum lifetime. (Manual)

Level: CAT II

Configure the operating system to enforce 24 hours/1 day as the minimum password
lifetime.
Add the following line in "/etc/login.defs" (or modify the line to have the required value):

```text
PASS_MIN_DAYS 1
```

## 1.32 OL07-00-010250 The Oracle Linux operating system must be configured so that passwords for new users are restricted to a 60-day maximum lifetime. (Manual)

Level: CAT II

Configure the operating system to enforce a 60-day maximum password lifetime
restriction.
Add the following line in "/etc/login.defs" (or modify the line to have the required value):

```text
PASS_MAX_DAYS 60
```

## 1.33 OL07-00-010240 The Oracle Linux operating system must be configured so that passwords are restricted to a 24 hours/1 day minimum lifetime. (Manual)

Level: CAT II

Configure non-compliant accounts to enforce a 24 hours/1 day minimum password
lifetime:

```text
# chage -m 1 [user]
```

## 1.34 OL07-00-010260 The Oracle Linux operating system must be configured so that existing passwords are restricted to a 60-day maximum lifetime. (Manual)

Level: CAT II

Configure non-compliant accounts to enforce a 60-day maximum password lifetime
restriction.

```text
# chage -M 60 [user]
```

## 1.35 OL07-00-010271 The Oracle Linux operating system must automatically expire temporary accounts within 72 hours. (Manual)

Level: CAT II

Configure the operating system to expire temporary accounts after 72 hours with the
following command:

```text
$ sudo chage -E $(date -d +3days +%Y-%m-%d) <temporary_account_name>
```

## 1.36 OL07-00-010280 The Oracle Linux operating system must be configured so that passwords are a minimum of 15 characters in length. (Manual)

Level: CAT II

Configure operating system to enforce a minimum 15-character password length.
Add the following line to "/etc/security/pwquality.conf" (or modify the line to have the
required value):

```text
minlen = 15
```

## 1.37 OL07-00-010290 The Oracle Linux operating system must not allow accounts configured with blank or null passwords. (Manual)

Level: CAT I

If an account is configured for password authentication but does not have an assigned
password, it may be possible to log on to the account without authenticating.
Remove any instances of the "nullok" option in "/etc/pam.d/system-auth" and
"/etc/pam.d/password-auth" to prevent logons with empty passwords.
Note: Per requirement OL07-00-010199, Oracle Linux 7 must be configured to not
overwrite custom authentication configuration settings while using the authconfig utility,
otherwise manual changes to the listed files will be overwritten whenever the authconfig
utility is used.

## 1.38 OL07-00-010291 The Oracle Linux operating system must not have accounts configured with blank or null passwords. (Manual)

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

## 1.39 OL07-00-010300 The Oracle Linux operating system must be configured so that the SSH daemon does not allow authentication using an empty password. (Manual)

Level: CAT I

To explicitly disallow remote logon from accounts with empty passwords, add or correct
the following line in "/etc/ssh/sshd_config":

```text
PermitEmptyPasswords no
```

The SSH service must be restarted for changes to take effect. Any accounts with empty
passwords should be disabled immediately, and PAM configuration should prevent
users from being able to assign themselves empty passwords.

## 1.40 OL07-00-010310 The Oracle Linux operating system must disable account identifiers (individuals, groups, roles, and devices) if the password expires. (Manual)

Level: CAT II

Configure the operating system to disable account identifiers (individuals, groups, roles,
and devices) 35 days after the password has expired.
Add the following line to "/etc/default/useradd" (or modify the line to have the required
value):

```text
INACTIVE=35
```

DOD recommendation is 35 days, but a lower value is acceptable. The value "-1" will
disable this feature, and "0" will disable the account immediately after the password
expires.

## 1.41 OL07-00-010320 The Oracle Linux operating system must be configured to lock accounts for a minimum of 15 minutes after three unsuccessful logon attempts within a 15-minute timeframe. (Manual)

Level: CAT II

Configure the operating system to lock an account for the maximum period when three
unsuccessful logon attempts in 15 minutes are made.
Add/Modify the appropriate sections of the "/etc/pam.d/system-auth" and
"/etc/pam.d/password-auth" files to match the following lines:

```text
auth        required      pam_faillock.so preauth silent audit deny=3 even_deny_root fail_interval=900 unlock_time=900
auth        sufficient    pam_unix.so try_first_pass
auth        [default=die] pam_faillock.so authfail audit deny=3 even_deny_root fail_interval=900 unlock_time=900
account     required      pam_faillock.so
```

Note: Per requirement OL07-00-010199, Oracle Linux 7 must be configured to not
overwrite custom authentication configuration settings while using the authconfig utility,
otherwise manual changes to the listed files will be overwritten whenever the authconfig
utility is used.

## 1.42 OL07-00-010330 The Oracle Linux operating system must lock the associated account after three unsuccessful root logon attempts are made within a 15-minute period. (Manual)

Level: CAT II

Configure the operating system to automatically lock the root account, for a minimum of
15 minutes, when three unsuccessful logon attempts in 15 minutes are made.
Modify the first three lines of the auth section and the first line of the account section of
the "/etc/pam.d/system-auth" and "/etc/pam.d/password-auth" files to match the
following lines:

```text
auth        required      pam_faillock.so preauth silent audit deny=3 even_deny_root fail_interval=900 unlock_time=900
auth        sufficient    pam_unix.so try_first_pass
auth        [default=die] pam_faillock.so authfail audit deny=3 even_deny_root fail_interval=900 unlock_time=900
account     required      pam_faillock.so
```

Note: Per requirement OL07-00-010199, Oracle Linux 7 must be configured to not
overwrite custom authentication configuration settings while using the authconfig utility,
otherwise manual changes to the listed files will be overwritten whenever the authconfig
utility is used.

## 1.43 OL07-00-010339 The Oracle Linux operating system must specify the default "include" directory for the /etc/sudoers file. (Manual)

Level: CAT II

Configure the /etc/sudoers file to only include the /etc/sudoers.d directory.
Edit the /etc/sudoers file with the following command:

```text
$ sudo visudo
```

Add or modify the following line:

```text
#includedir /etc/sudoers.d
```

## 1.44 OL07-00-010340 The Oracle Linux operating system must be configured so that users must provide a password for privilege escalation. (Manual)

Level: CAT II

Configure the operating system to require users to supply a password for privilege
escalation.
Check the configuration of the "/etc/sudoers" file with the following command:

```text
$ sudo visudo
```

Remove any occurrences of "NOPASSWD" tags in the file.
Check the configuration of the /etc/sudoers.d/* files with the following command:

```text
$ sudo grep -ir nopasswd /etc/sudoers.d
```

Remove any occurrences of "NOPASSWD" tags in the file.

## 1.45 OL07-00-010341 The Oracle Linux operating system must restrict privilege elevation to authorized personnel. (Manual)

Level: CAT II

Remove the following entries from the sudoers file:

```text
ALL     ALL=(ALL) ALL
ALL     ALL=(ALL:ALL) ALL
```

## 1.46 OL07-00-010342 The Oracle Linux operating system must use the invoking user's password for privilege escalation when using "sudo". (Manual)

Level: CAT II

Define the following in the Defaults section of the /etc/sudoers file or a configuration file
in the /etc/sudoers.d/ directory:

```text
Defaults !targetpw
Defaults !rootpw
Defaults !runaspw
```

Remove any configurations that conflict with the above from the following locations:

```text
/etc/sudoers
/etc/sudoers.d/
```

## 1.47 OL07-00-010343 The Oracle Linux operating system must require re-authentication when using the "sudo" command. (Manual)

Level: CAT II

Configure the "sudo" command to require re-authentication.
Edit the /etc/sudoers file:

```text
$ sudo visudo
```

Add or modify the following line:

```text
Defaults timestamp_timeout=[value]
```

Note: The "[value]" must be a number that is greater than or equal to "0".
Remove any duplicate or conflicting lines from /etc/sudoers and /etc/sudoers.d/ files.

## 1.48 OL07-00-010344 The Oracle Linux operating system must not be configured to bypass password requirements for privilege escalation. (Manual)

Level: CAT II

Configure the operating system to require users to supply a password for privilege
escalation.
Check the configuration of the "/etc/ pam.d/sudo" file with the following command:

```text
$ sudo vi /etc/pam.d/sudo
```

Remove any occurrences of "pam_succeed_if" in the file.

## 1.49 OL07-00-010350 The Oracle Linux operating system must be configured so users must re-authenticate for privilege escalation. (Manual)

Level: CAT II

Configure the operating system to require users to reauthenticate for privilege
escalation.
Check the configuration of the "/etc/sudoers" file with the following command:

```text
# visudo
```

Remove any occurrences of "!authenticate" tags in the file.
Check the configuration of the "/etc/sudoers.d/*" files with the following command:

```text
# grep -i authenticate /etc/sudoers /etc/sudoers.d/*
```

Remove any occurrences of "!authenticate" tags in the file(s).

## 1.50 OL07-00-010375 The Oracle Linux operating system must restrict access to the kernel message buffer. (Manual)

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

## 1.51 OL07-00-010430 The Oracle Linux operating system must be configured so that the delay between logon prompts following a failed console logon attempt is at least four seconds. (Manual)

Level: CAT II

Configure the operating system to enforce a delay of at least four seconds between
logon prompts following a failed console logon attempt.
Modify the "/etc/login.defs" file to set the "FAIL_DELAY" parameter to "4" or greater:

```text
FAIL_DELAY 4
```

## 1.52 OL07-00-010440 The Oracle Linux operating system must not allow an unattended or automatic logon to the system via a graphical user interface. (Manual)

Level: CAT I

Configure the operating system not to allow an unattended or automatic logon to the
system via a graphical user interface.
Note: If the system does not have GNOME installed, this requirement is Not Applicable.
Add or edit the line for the "AutomaticLoginEnable" parameter in the [daemon] section
of the "/etc/gdm/custom.conf" file to "false":

```text
[daemon]
AutomaticLoginEnable=false
```

## 1.53 OL07-00-010450 The Oracle Linux operating system must not allow an unrestricted logon to the system. (Manual)

Level: CAT I

Configure the operating system not to allow an unrestricted account to log on to the
system via a graphical user interface.
Note: If the system does not have GNOME installed, this requirement is Not Applicable.
Add or edit the line for the "TimedLoginEnable" parameter in the [daemon] section of
the "/etc/gdm/custom.conf" file to "false":

```text
[daemon]
TimedLoginEnable=false
```

## 1.54 OL07-00-010460 The Oracle Linux operating system must not allow users to override SSH environment variables. (Manual)

Level: CAT II

Configure the operating system not to allow users to override environment variables to
the SSH daemon.
Edit the "/etc/ssh/sshd_config" file to uncomment or add the line for
"PermitUserEnvironment" keyword and set the value to "no":

```text
PermitUserEnvironment no
```

The SSH service must be restarted for changes to take effect.

## 1.55 OL07-00-010470 The Oracle Linux operating system must not allow a non-certificate trusted host SSH logon to the system. (Manual)

Level: CAT II

Configure the operating system not to allow a non-certificate trusted host SSH logon to
the system.
Edit the "/etc/ssh/sshd_config" file to uncomment or add the line for
"HostbasedAuthentication" keyword and set the value to "no":

```text
HostbasedAuthentication no
```

The SSH service must be restarted for changes to take effect.

## 1.56 OL07-00-010481 The Oracle Linux operating system must require authentication upon booting into single-user and maintenance modes. (Manual)

Level: CAT II

Configure the operating system to require authentication upon booting into single-user
and maintenance modes.
Add or modify the "ExecStart" line in "/usr/lib/systemd/system/rescue.service" to include
"/usr/sbin/sulogin":

```text
ExecStart=-/bin/sh -c "/usr/sbin/sulogin; /usr/bin/systemctl --fail --no-block default"
```

## 1.57 OL07-00-010482 Oracle Linux operating systems version 7.2 or newer with a Basic Input/Output System (BIOS) must require authentication upon booting into single-user and maintenance modes. (Manual)

Level: CAT I

Configure the system to encrypt the boot password for the grub superusers account
with the grub2-setpassword command, which creates/overwrites the
/boot/grub2/user.cfg file.
Generate an encrypted grub2 password for the grub superusers account with the
following command:

```text
$ sudo grub2-setpassword
Enter password:
Confirm password:
```

## 1.58 OL07-00-010483 Oracle Linux operating systems version 7.2 or newer booted with a BIOS must have a unique name for the grub superusers account when booting into single-user and maintenance modes. (Manual)

Level: CAT II

Configure the system to have a unique name for the grub superusers account.
Edit the /etc/grub.d/01_users file and add or modify the following lines:

```text
set superusers="[someuniquestringhere]"
export superusers
password_pbkdf2 [someuniquestringhere] ${GRUB2_PASSWORD}
```

Generate a new grub.cfg file with the following command:

```text
$ sudo grub2-mkconfig -o /boot/grub2/grub.cfg
```

## 1.59 OL07-00-010491 Oracle Linux operating systems version 7.2 or newer using Unified Extensible Firmware Interface (UEFI) must require authentication upon booting into single-user and maintenance modes. (Manual)

Level: CAT I

Configure the system to encrypt the boot password for the grub superusers account
with the grub2-setpassword command, which creates/overwrites the
/boot/efi/EFI/redhat/user.cfg file.
Generate an encrypted grub2 password for the grub superusers account with the
following command:

```text
$ sudo grub2-setpassword
Enter password:
Confirm password:
```

## 1.60 OL07-00-010492 Oracle Linux operating systems version 7.2 or newer booted with United Extensible Firmware Interface (UEFI) must have a unique name for the grub superusers account when booting into single-user mode and maintenance. (Manual)

Level: CAT II

Configure the system to require a grub bootloader password for the grub superusers
account.
Edit the /etc/grub.d/01_users file and add or modify the following lines:

```text
set superusers="[someuniquestringhere]"
export superusers
password_pbkdf2 [someuniquestringhere] ${GRUB2_PASSWORD}
```

Generate a new grub.cfg file with the following command:

```text
$ sudo grub2-mkconfig -o /boot/efi/EFI/redhat/grub.cfg
```

## 1.61 OL07-00-010500 The Oracle Linux operating system must uniquely identify and must authenticate organizational users (or processes acting on behalf of organizational users) using multifactor authentication. (Manual)

Level: CAT II

Configure the operating system to require individuals to be authenticated with a
multifactor authenticator.
Enable smartcard logons with the following commands:

```text
# authconfig --enablesmartcard --smartcardaction=0 --update
# authconfig --enablerequiresmartcard -update
```

Modify the "/etc/pam_pkcs11/pkcs11_eventmgr.conf" file to uncomment the following
line:

```text
#/usr/X11R6/bin/xscreensaver-command -lock
```

Modify the "/etc/pam_pkcs11/pam_pkcs11.conf" file to use the cackey module if
required.

## 1.62 OL07-00-020000 The Oracle Linux operating system must not have the rsh-server package installed. (Manual)

Level: CAT I

Configure the operating system to disable non-essential capabilities by removing the
rsh-server package from the system with the following command:

```text
# yum remove rsh-server
```

## 1.63 OL07-00-020010 The Oracle Linux operating system must not have the ypserv package installed. (Manual)

Level: CAT I

Configure the operating system to disable non-essential capabilities by removing the
"ypserv" package from the system with the following command:

```text
# yum remove ypserv
```

## 1.64 OL07-00-020020 The Oracle Linux operating system must prevent nonprivileged users from executing privileged functions to include disabling, circumventing, or altering implemented security safeguards/countermeasures. (Manual)

Level: CAT II

Configure the operating system to prevent nonprivileged users from executing privileged
functions to include disabling, circumventing, or altering implemented security
safeguards/countermeasures.
Use the following command to map a new user to the "staff_u" SELinux user:

```text
$ sudo semanage login -a -s staff_u <username>
```

Use the following command to map an existing user to the "staff_u" SELinux user:

```text
$ sudo semanage login -m -s staff_u <username>
```

Use the following command to map a new user to the "user_u" SELinux user:

```text
$ sudo semanage login -a -s user_u <username>
```

Use the following command to map an existing user to the "user_u" SELinux user:

```text
$ sudo semanage login -m -s user_u <username>
```

## 1.65 OL07-00-020021 The Oracle Linux operating system must confine SELinux users to roles that conform to least privilege. (Manual)

Level: CAT II

Configure the operating system to confine SELinux users to roles that conform to least
privilege.
Use the following command to map the "staff_u" SELinux user to the "staff_r" and
"sysadm_r" roles:

```text
$ sudo semanage user -m staff_u -R staff_r -R sysadm_r
```

Use the following command to map the "user_u" SELinux user to the "user_r" role:

```text
$ sudo semanage -m user_u -R user_r
```

## 1.66 OL07-00-020022 The Oracle Linux operating system must not allow privileged accounts to utilize SSH. (Manual)

Level: CAT II

Configure the operating system to prevent privileged accounts from utilizing SSH.
Use the following command to set the "ssh_sysadm_login" boolean to "off":

```text
$ sudo setsebool -P ssh_sysadm_login off
```

Note: SELinux confined users mapped to sysadm_u are not allowed to login to the
system over SSH, by default. If this is a required function, it can be configured by setting
the ssh_sysadm_login SELinux boolean to "on" with the following command:

```text
$ sudo setsebool -P ssh_sysadm_login on
```

This must be documented with the ISSO as an operational requirement.

## 1.67 OL07-00-020023 The Oracle Linux operating system must elevate the SELinux context when an administrator calls the sudo command. (Manual)

Level: CAT II

Configure the operating system to elevate the SELinux context when an administrator
calls the sudo command.
Edit a file in the "/etc/sudoers.d" directory with the following command:

```text
$ sudo visudo -f /etc/sudoers.d/<customfile>
```

Use the following example to build the in the /etc/sudoers.d directory to allow any
administrator belonging to a designated sudoers admin group to elevate their SELinux
context with the use of the sudo command:

```text
%{designated_group_or_user_name} ALL=(ALL) TYPE=sysadm_t ROLE=sysadm_r ALL
```

Remove any configurations that conflict with the above from the following locations:

```text
/etc/sudoers
/etc/sudoers.d/
```

## 1.68 OL07-00-020028 The Oracle Linux operating system must be configured to allow sending email notifications of unauthorized configuration changes to designated personnel. (Manual)

Level: CAT II

Install the "mailx" package on the system:

```text
$ sudo yum install mailx
```

## 1.69 OL07-00-020029 The Oracle Linux operating system must use a file integrity tool to verify correct operation of all security functions. (Manual)

Level: CAT II

Install AIDE, initialize it, and perform a manual check.
Install AIDE:

```text
$ sudo yum install aide
```

Initialize it:

```text
$ sudo /usr/sbin/aide --init
AIDE, version 0.15.1
### AIDE database at /var/lib/aide/aide.db.new.gz initialized.
```

The new database will need to be renamed to be read by AIDE:

```text
$ sudo mv /var/lib/aide/aide.db.new.gz /var/lib/aide/aide.db.gz
```

Perform a manual check:

```text
$ sudo /usr/sbin/aide --check
AIDE, version 0.15.1
### All files match AIDE database. Looks okay!
```

Done.

## 1.70 OL07-00-020030 The Oracle Linux operating system must be configured so that a file integrity tool verifies the baseline operating system configuration at least weekly. (Manual)

Level: CAT II

Configure the file integrity tool to run automatically on the system at least weekly. The
following example output is generic. It will set cron to run AIDE daily, but other file
integrity tools may be used:

```text
 # more /etc/cron.daily/aide
 #!/bin/bash
 /usr/sbin/aide --check | /bin/mail -s "$HOSTNAME - Daily AIDE integrity check run" root@example_server_name.mil
```

Note: Per requirement OL07-00-020028, the "mailx" package must be installed on the
system to enable email functionality.

## 1.71 OL07-00-020040 The Oracle Linux operating system must be configured so that designated personnel are notified if baseline configurations are changed in an unauthorized manner. (Manual)

Level: CAT II

Configure the operating system to notify designated personnel if baseline configurations
are changed in an unauthorized manner. The AIDE tool can be configured to email
designated personnel with the use of the cron system.
The following example output is generic. It will set cron to run AIDE daily and to send
email at the completion of the analysis.

```text
 # more /etc/cron.daily/aide
 /usr/sbin/aide --check | /bin/mail -s "$HOSTNAME - Daily AIDE integrity check run" root@example_server_name.mil
```

Note: Per requirement OL07-00-020028, the "mailx" package must be installed on the
system to enable email functionality.

## 1.72 OL07-00-020050 The Oracle Linux operating system must prevent the installation of software, patches, service packs, device drivers, or operating system components from a repository without verification they have been digitally signed using a certificate that is issued by a Certificate Authority (CA) that is recognized and approved by the organization. (Manual)

Level: CAT I

Configure the operating system to verify the signature of packages from a repository
prior to install by setting the following option in the "/etc/yum.conf" file:

```text
gpgcheck=1
```

## 1.73 OL07-00-020060 The Oracle Linux operating system must prevent the installation of software, patches, service packs, device drivers, or operating system components of local packages without verification they have been digitally signed using a certificate that is issued by a Certificate Authority (CA) that is recognized and approved by the organization. (Manual)

Level: CAT I

Configure the operating system to verify the signature of local packages prior to install
by setting the following option in the "/etc/yum.conf" file:

```text
localpkg_gpgcheck=1
```

## 1.74 OL07-00-020100 The Oracle Linux operating system must be configured to disable USB mass storage. (Manual)

Level: CAT II

Configure the operating system to disable the ability to use the USB Storage kernel
module.
Create a file under "/etc/modprobe.d" with the following command:

```text
# touch /etc/modprobe.d/usb-storage.conf
```

Add the following line to the created file:

```text
install usb-storage /bin/false
```

Configure the operating system to disable the ability to use USB mass storage devices.

```text
# vi /etc/modprobe.d/blacklist.conf
```

Add or update the line:

```text
blacklist usb-storage
```

## 1.75 OL07-00-020101 The Oracle Linux operating system must be configured so that the Datagram Congestion Control Protocol (DCCP) kernel module is disabled unless required. (Manual)

Level: CAT II

Configure the operating system to disable the ability to use the DCCP kernel module.
Create a file under "/etc/modprobe.d" with the following command:

```text
# touch /etc/modprobe.d/dccp.conf
```

Add the following line to the created file:

```text
install dccp /bin/false
```

Ensure that the DCCP module is blacklisted:

```text
# vi /etc/modprobe.d/blacklist.conf
```

Add or update the line:

```text
blacklist dccp
```

## 1.76 OL07-00-020110 The Oracle Linux operating system must disable the file system automounter unless required. (Manual)

Level: CAT II

Configure the operating system to disable the ability to automount devices.
Turn off the automount service with the following commands:

```text
# systemctl stop autofs
# systemctl disable autofs
```

If "autofs" is required for Network File System (NFS), it must be documented with the
ISSO.

## 1.77 OL07-00-020111 The Oracle Linux operating system must disable the graphical user interface automounter unless required. (Manual)

Level: CAT II

Configure the graphical user interface to disable the ability to automount devices.
Note: The example below is using the database "local" for the system, so the path is
"/etc/dconf/db/local.d". This path must be modified if a database other than "local" is
being used.
Create or edit the /etc/dconf/db/local.d/00-No-Automount file and add the following:

```text
[org/gnome/desktop/media-handling]
automount=false
automount-open=false
autorun-never=true
```

Create or edit the /etc/dconf/db/local.d/locks/00-No-Automount file and add the
following:

```text
/org/gnome/desktop/media-handling/automount
/org/gnome/desktop/media-handling/automount-open
/org/gnome/desktop/media-handling/autorun-never
```

Run the following command to update the database:

```text
# dconf update
```

## 1.78 OL07-00-020200 The Oracle Linux operating system must remove all software components after updated versions have been installed. (Manual)

Level: CAT III

Configure the operating system to remove all software components after updated
versions have been installed.
Set the "clean_requirements_on_remove" option to "1" in the "/etc/yum.conf" file:

```text
clean_requirements_on_remove=1
```

## 1.79 OL07-00-020210 The Oracle Linux operating system must enable SELinux. (Manual)

Level: CAT II

Configure the operating system to verify correct operation of all security functions.
Set the "SELinux" status and the "Enforcing" mode by modifying the "/etc/selinux/config"
file to have the following line:

```text
SELINUX=enforcing
```

A reboot is required for the changes to take effect.

## 1.80 OL07-00-020220 The Oracle Linux operating system must enable the SELinux targeted policy. (Manual)

Level: CAT II

Configure the operating system to verify correct operation of all security functions.
Set the "SELinuxtype" to the "targeted" policy by modifying the "/etc/selinux/config" file
to have the following line:

```text
SELINUXTYPE=targeted
```

A reboot is required for the changes to take effect.

## 1.81 OL07-00-020230 The Oracle Linux operating system must be configured so that the x86 Ctrl-Alt-Delete key sequence is disabled on the command line. (Manual)

Level: CAT I

Configure the system to disable the Ctrl-Alt-Delete sequence for the command line with
the following commands:

```text
$ sudo systemctl disable ctrl-alt-del.target
$ sudo systemctl mask ctrl-alt-del.target
```

## 1.82 OL07-00-020231 The Oracle Linux operating system must be configured so the x86 Ctrl-Alt-Delete key sequence is disabled in the Graphical User Interface. (Manual)

Level: CAT I

Configure the system to disable the Ctrl-Alt-Delete sequence for the graphical user
interface with the following command:

```text
# touch /etc/dconf/db/local.d/00-disable-CAD
```

Add the setting to disable the Ctrl-Alt-Delete sequence for the graphical user interface:

```text
[org/gnome/settings-daemon/plugins/media-keys]
logout=''
```

## 1.83 OL07-00-020240 The Oracle Linux operating system must define default permissions for all authenticated users in such a way that the user can only read and modify their own files. (Manual)

Level: CAT II

Configure the operating system to define default permissions for all authenticated users
in such a way that the user can only read and modify their own files.
Add or edit the line for the "UMASK" parameter in "/etc/login.defs" file to "077":

```text
UMASK 077
```

## 1.84 OL07-00-020250 The Oracle Linux operating system must be a vendor supported release. (Manual)

Level: CAT I

Upgrade to a supported version of the operating system.

## 1.85 OL07-00-020260 The Oracle Linux operating system security patches and updates must be installed and up to date. (Manual)

Level: CAT II

Install the operating system patches or updated packages available from Oracle within
30 days or sooner as local policy dictates.

## 1.86 OL07-00-020270 The Oracle Linux operating system must not have unnecessary accounts. (Manual)

Level: CAT II

Configure the system so all accounts on the system are assigned to an active system,
application, or user account.
Remove accounts that do not support approved system activities or that allow for a
normal user to perform administrative-level actions.
Document all authorized accounts on the system.

## 1.87 OL07-00-020300 The Oracle Linux operating system must be configured so that all Group Identifiers (GIDs) referenced in the /etc/passwd file are defined in the /etc/group file. (Manual)

Level: CAT III

Configure the system to define all GIDs found in the "/etc/passwd" file by modifying the
"/etc/group" file to add any non-existent group referenced in the "/etc/passwd" file, or
change the GIDs referenced in the "/etc/passwd" file to a group that exists in
"/etc/group".

## 1.88 OL07-00-020310 The Oracle Linux operating system must be configured so that the root account must be the only account having unrestricted access to the system. (Manual)

Level: CAT I

Change the UID of any account on the system, other than root, that has a UID of "0".
If the account is associated with system commands or applications, the UID should be
changed to one greater than "0" but less than "1000". Otherwise, assign a UID of
greater than "1000" that has not already been assigned.

## 1.89 OL07-00-020320 The Oracle Linux operating system must be configured so that all files and directories have a valid owner. (Manual)

Level: CAT II

Either remove all files and directories from the system that do not have a valid user, or
assign a valid user to all unowned files and directories on the system with the "chown"
command:

```text
# chown <user> <file>
```

## 1.90 OL07-00-020330 The Oracle Linux operating system must be configured so that all files and directories have a valid group owner. (Manual)

Level: CAT II

Either remove all files and directories from the system that do not have a valid group, or
assign a valid group to all files and directories on the system with the "chgrp" command:

```text
# chgrp <group> <file>
```

## 1.91 OL07-00-020610 The Oracle Linux operating system must be configured so that all local interactive user accounts, upon creation, are assigned a home directory. (Manual)

Level: CAT II

Configure the operating system to assign home directories to all new local interactive
users by setting the "CREATE_HOME" parameter in "/etc/login.defs" to "yes" as follows.

```text
CREATE_HOME yes
```

## 1.92 OL07-00-020620 The Oracle Linux operating system must be configured so that all local interactive users have a home directory assigned and defined in the /etc/passwd file. (Manual)

Level: CAT II

Create home directories to all local interactive users that currently do not have a home
directory assigned. Use the following commands to create the user home directory
assigned in "/etc/ passwd":
Note: The example will be for the user smithj, who has a home directory of
"/home/smithj", a UID of "smithj", and a Group Identifier (GID) of "users" assigned in
"/etc/passwd".

```text
# mkdir /home/smithj
# chown smithj /home/smithj
# chgrp users /home/smithj
# chmod 0750 /home/smithj
```

## 1.93 OL07-00-020630 The Oracle Linux operating system must be configured so that all local interactive user home directories have mode 0750 or less permissive. (Manual)

Level: CAT II

Change the mode of interactive user's home directories to "0750". To change the mode
of a local interactive user's home directory, use the following command:
Note: The example will be for the user "smithj".

```text
# chmod 0750 /home/smithj
```

## 1.94 OL07-00-020640 The Oracle Linux operating system must be configured so that all local interactive user home directories are owned by their respective users. (Manual)

Level: CAT II

Change the owner of a local interactive user's home directories to that owner. To
change the owner of a local interactive user's home directory, use the following
command:
Note: The example will be for the user smithj, who has a home directory of
"/home/smithj".

```text
# chown smithj /home/smithj
```

## 1.95 OL07-00-020650 The Oracle Linux operating system must be configured so that all local interactive user home directories are group-owned by the home directory owners primary group. (Manual)

Level: CAT II

Change the group owner of a local interactive user's home directory to the group found
in "/etc/passwd". To change the group owner of a local interactive user's home
directory, use the following command:
Note: The example will be for the user "smithj", who has a home directory of
"/home/smithj", and has a primary group of users.

```text
# chgrp users /home/smithj
```

## 1.96 OL07-00-020660 The Oracle Linux operating system must be configured so that all files and directories contained in local interactive user home directories have a valid owner. (Manual)

Level: CAT II

Either remove all files and directories from the system that do not have a valid user, or
assign a valid user to all unowned files and directories on OL 7 with the "chown"
command:
Note: The example will be for the user smithj, who has a home directory of
"/home/smithj".

```text
$ sudo chown smithj /home/smithj/<file or directory>
```

## 1.97 OL07-00-020670 The Oracle Linux operating system must be configured so that all files and directories contained in local interactive user home directories are group-owned by a group of which the home directory owner is a member. (Manual)

Level: CAT II

Change the group of a local interactive user's files and directories to a group that the
interactive user is a member of. To change the group owner of a local interactive user's
files and directories, use the following command:
Note: The example will be for the user smithj, who has a home directory of
"/home/smithj" and is a member of the users group.

```text
# chgrp users /home/smithj/<file>
```

## 1.98 OL07-00-020680 The Oracle Linux operating system must be configured so that all files and directories contained in local interactive user home directories have a mode of 0750 or less permissive. (Manual)

Level: CAT II

Set the mode on files and directories in the local interactive user home directory with the
following command:
Note: The example will be for the user smithj, who has a home directory of
"/home/smithj" and is a member of the users group.

```text
# chmod 0750 /home/smithj/<file>
```

## 1.99 OL07-00-020690 The Oracle Linux operating system must be configured so that all local initialization files for interactive users are owned by the home directory user or root. (Manual)

Level: CAT II

Set the owner of the local initialization files for interactive users to either the directory
owner or root with the following command:
Note: The example will be for the smithj user, who has a home directory of
"/home/smithj".

```text
# chown smithj /home/smithj/.[^.]*
```

## 1.100 OL07-00-020700 The Oracle Linux operating system must be configured so that all local initialization files for local interactive users are be group-owned by the users primary group or root. (Manual)

Level: CAT II

Change the group owner of a local interactive user's files to the group found in
"/etc/passwd" for the user. To change the group owner of a local interactive user's home
directory, use the following command:
Note: The example will be for the user smithj, who has a home directory of
"/home/smithj" and has a primary group of users.

```text
# chgrp users /home/smithj/.[^.]*
```

## 1.101 OL07-00-020710 The Oracle Linux operating system must be configured so that all local initialization files have mode 0740 or less permissive. (Manual)

Level: CAT II

Set the mode of the local initialization files to "0740" with the following command:
Note: The example will be for the "smithj" user, who has a home directory of
"/home/smithj".

```text
# chmod 0740 /home/smithj/.[^.]*
```

## 1.102 OL07-00-020720 The Oracle Linux operating system must be configured so that all local interactive user initialization files executable search paths contain only paths that resolve to the users home directory. (Manual)

Level: CAT II

Edit the local interactive user initialization files to change any PATH variable statements
that reference directories other than their home directory.
If a local interactive user requires path variables to reference a directory owned by the
application, it must be documented with the ISSO.

## 1.103 OL07-00-020730 The Oracle Linux operating system must be configured so that local initialization files do not execute world-writable programs. (Manual)

Level: CAT II

Set the mode on files being executed by the local initialization files with the following
command:

```text
# chmod 0755 <file>
```

## 1.104 OL07-00-020900 The Oracle Linux operating system must be configured so that all system device files are correctly labeled to prevent unauthorized modification. (Manual)

Level: CAT II

Run the following command to determine which package owns the device file:

```text
# rpm -qf <filename>
```

The package can be reinstalled from a yum repository using the command:

```text
# sudo yum reinstall <packagename>
```

Alternatively, the package can be reinstalled from trusted media using the command:

```text
# sudo rpm -Uvh <packagename>
```

## 1.105 OL07-00-021000 The Oracle Linux operating system must be configured so that file systems containing user home directories are mounted to prevent files with the setuid and setgid bit set from being executed. (Manual)

Level: CAT II

Configure the "/etc/fstab" to use the "nosuid" option on file systems that contain user
home directories.

## 1.106 OL07-00-021010 The Oracle Linux operating system must prevent files with the setuid and setgid bit set from being executed on file systems that are used with removable media. (Manual)

Level: CAT II

Configure the "/etc/fstab" to use the "nosuid" option on file systems that are associated
with removable media.

## 1.107 OL07-00-021020 The Oracle Linux operating system must prevent files with the setuid and setgid bit set from being executed on file systems that are being imported via Network File System (NFS). (Manual)

Level: CAT II

Configure the "/etc/fstab" to use the "nosuid" option on file systems that are being
imported via NFS.

## 1.108 OL07-00-021021 The Oracle Linux operating system must prevent binary files from being executed on file systems that are being imported via Network File System (NFS). (Manual)

Level: CAT II

Configure the "/etc/fstab" to use the "noexec" option on file systems that are being
imported via NFS.

## 1.109 OL07-00-021024 The Oracle Linux operating system must mount /dev/shm with secure options. (Manual)

Level: CAT III

Configure the system so that /dev/shm is mounted with the "nodev", "nosuid", and
"noexec" options by adding /modifying the /etc/fstab with the following line:

```text
tmpfs /dev/shm tmpfs defaults,nodev,nosuid,noexec 0 0
```

## 1.110 OL07-00-021030 The Oracle Linux operating system must be configured so that all world-writable directories are group-owned by root, sys, bin, or an application group. (Manual)

Level: CAT II

All directories in local partitions which are world-writable should be group-owned by root
or another system account. If any world-writable directories are not group-owned by a
system account, this should be investigated. Following this, the directories should be
deleted or assigned to an appropriate group.

## 1.111 OL07-00-021031 The Oracle Linux operating system must be configured so that all world-writable directories are owned by root, sys, bin, or an application user. (Manual)

Level: CAT II

All directories in local partitions which are world-writable should be owned by root or
another system account. If any world-writable directories are not owned by a system
account, this should be investigated. Following this, the files should be deleted or
assigned to an appropriate group.

## 1.112 OL07-00-021040 The Oracle Linux operating system must set the umask value to 077 for all local interactive user accounts. (Manual)

Level: CAT II

Remove the umask statement from all local interactive user's initialization files.
If the account is for an application, the requirement for a umask less restrictive than
"077" can be documented with the Information System Security Officer, but the user
agreement for access to the account must specify that the local interactive user must
log on to their account first and then switch the user to the application account with the
correct option to gain the account's environment variables.

## 1.113 OL07-00-021100 The Oracle Linux operating system must have cron logging implemented. (Manual)

Level: CAT II

Configure "rsyslog" to log all cron messages by adding or updating the following line to
"/etc/rsyslog.conf" or a configuration file in the /etc/rsyslog.d/ directory:

```text
cron.* /var/log/cron
```

The rsyslog daemon must be restarted for the changes to take effect:

```text
$ sudo systemctl restart rsyslog.service
```

## 1.114 OL07-00-021110 The Oracle Linux operating system must be configured so that the cron.allow file, if it exists, is owned by root. (Manual)

Level: CAT II

Set the owner on the "/etc/cron.allow" file to root with the following command:

```text
# chown root /etc/cron.allow
```

## 1.115 OL07-00-021120 The Oracle Linux operating system must be configured so that the cron.allow file, if it exists, is group-owned by root. (Manual)

Level: CAT II

Set the group owner on the "/etc/cron.allow" file to root with the following command:

```text
# chgrp root /etc/cron.allow
```

## 1.116 OL07-00-021300 The Oracle Linux operating system must disable Kernel core dumps unless needed. (Manual)

Level: CAT II

If kernel core dumps are not required, disable the "kdump" service with the following
command:

```text
# systemctl disable kdump.service
```

If kernel core dumps are required, document the need with the ISSO.

## 1.117 OL07-00-021310 The Oracle Linux operating system must be configured so that a separate file system is used for user home directories (such as /home or an equivalent). (Manual)

Level: CAT III

Migrate the "/home" directory onto a separate file system/partition.

## 1.118 OL07-00-021320 The Oracle Linux operating system must use a separate file system for /var. (Manual)

Level: CAT III

Migrate the "/var" path onto a separate file system.

## 1.119 OL07-00-021330 The Oracle Linux operating system must use a separate file system for the system audit data path large enough to hold at least one week of audit data. (Manual)

Level: CAT III

Migrate the system audit data path onto an appropriately sized separate file system to
store at least one week of audit records.

## 1.120 OL07-00-021340 The Oracle Linux operating system must use a separate file system for /tmp (or equivalent). (Manual)

Level: CAT III

Start the "tmp.mount" service with the following command:

```text
# systemctl enable tmp.mount
```

OR
Edit the "/etc/fstab" file and ensure the "/tmp" directory is defined in the fstab with a
device and mount point.

## 1.121 OL07-00-021350 The Oracle Linux operating system must implement NIST FIPS-validated cryptography for the following: to provision digital signatures, to generate cryptographic hashes, and to protect data requiring data-at-rest protections in accordance with applicable federal laws, Executive Orders, directives, policies, regulations, and standards. (Manual)

Level: CAT I

Configure the operating system to implement DoD-approved encryption by installing the
dracut-fips package.
To enable strict FIPS compliance, the fips=1 kernel option needs to be added to the
kernel command line during system installation so key generation is done with FIPS-
approved algorithms and continuous monitoring tests in place.
Configure the operating system to implement DoD-approved encryption by following the
steps below:
The fips=1 kernel option needs to be added to the kernel command line during system
installation so that key generation is done with FIPS-approved algorithms and
continuous monitoring tests in place. Users should also ensure that the system has
plenty of entropy during the installation process by moving the mouse around, or if no
mouse is available, ensuring that many keystrokes are typed. The recommended
amount of keystrokes is 256 and more. Less than 256 keystrokes may generate a non-
unique key.
Install the dracut-fips package with the following command:

```text
# yum install dracut-fips
```

Recreate the "initramfs" file with the following command:
Note: This command will overwrite the existing "initramfs" file.

```text
# dracut -f
```

Modify the kernel command line of the current kernel in the "grub.cfg" file by adding the
following option to the GRUB_CMDLINE_LINUX key in the "/etc/default/grub" file and
then rebuild the "grub.cfg" file:

```text
fips=1
```

Changes to "/etc/default/grub" require rebuilding the "grub.cfg" file as follows:
On BIOS-based machines, use the following command:

```text
# grub2-mkconfig -o /boot/grub2/grub.cfg
```

On UEFI-based machines, use the following command:

```text
# grub2-mkconfig -o /boot/efi/EFI/redhat/grub.cfg
```

If /boot or /boot/efi reside on separate partitions, the kernel parameter boot=\<partition of
/boot or /boot/efi\> must be added to the kernel command line. You can identify a
partition by running the df /boot or df /boot/efi command:

```text
# df /boot
Filesystem 1K-blocks Used Available Use% Mounted on
/dev/sda1 495844 53780 416464 12% /boot
```

To ensure the "boot=" configuration option will work even if device naming changes
occur between boots, identify the universally unique identifier (UUID) of the partition
with the following command:

```text
# blkid /dev/sda1
/dev/sda1: UUID="05c000f1-a213-759e-c7a2-f11b7424c797" TYPE="ext4"
```

For the example above, append the following string to the kernel command line:

```text
boot=UUID=05c000f1-a213-759e-c7a2-f11b7424c797
```

If the file /etc/system-fips does not exists, recreate it:

```text
# touch /etc/ system-fips
```

Reboot the system for the changes to take effect.

## 1.122 OL07-00-021600 The Oracle Linux operating system must be configured so that the file integrity tool is configured to verify Access Control Lists (ACLs). (Manual)

Level: CAT III

Configure the file integrity tool to check file and directory ACLs.
If AIDE is installed, ensure the "acl" rule is present on all uncommented file and
directory selection lists.

## 1.123 OL07-00-021610 The Oracle Linux operating system must be configured so that the file integrity tool is configured to verify extended attributes. (Manual)

Level: CAT III

Configure the file integrity tool to check file and directory extended attributes.
If AIDE is installed, ensure the "xattrs" rule is present on all uncommented file and
directory selection lists.

## 1.124 OL07-00-021620 The Oracle Linux operating system must use a file integrity tool that is configured to use FIPS 140-2 approved cryptographic hashes for validating file contents and directories. (Manual)

Level: CAT II

Configure the file integrity tool to use FIPS 140-2 cryptographic hashes for validating file
and directory contents.
If AIDE is installed, ensure the "sha512" rule is present on all uncommented file and
directory selection lists. Exclude any log files, or files expected to change frequently, to
reduce unnecessary notifications.

## 1.125 OL07-00-021700 The Oracle Linux operating system must not allow removable media to be used as the boot loader unless approved. (Manual)

Level: CAT II

Remove alternate methods of booting the system from removable media or document
the configuration to boot from removable media with the ISSO.

## 1.126 OL07-00-021710 The Oracle Linux operating system must not have the telnet-server package installed. (Manual)

Level: CAT I

Configure the operating system to disable non-essential capabilities by removing the
telnet-server package from the system with the following command:

```text
# yum remove telnet-server
```

## 1.127 OL07-00-030000 The Oracle Linux operating system must be configured so that auditing is configured to produce records containing information to establish what type of events occurred, where the events occurred, the source of the events, and the outcome of the events. These audit records must also identify individual identities of group account users. (Manual)

Level: CAT II

Configure the operating system to produce audit records containing information to
establish when (date and time) the events occurred.
Enable the auditd service with the following command:

```text
# systemctl start auditd.service
```

## 1.128 OL07-00-030010 The Oracle Linux operating system must shut down upon audit processing failure, unless availability is an overriding concern. If availability is a concern, the system must alert the designated staff (System Administrator [SA] and Information System Security Officer [ISSO] at a minimum) in the event of an audit processing failure. (Manual)

Level: CAT II

Configure the operating system to shut down in the event of an audit processing failure.
Add or correct the option to shut down the operating system with the following
command:

```text
# auditctl -f 2
```

Edit the "/etc/audit/rules.d/audit.rules" file and add the following line:

```text
-f 2
```

If availability has been determined to be more important, and this decision is
documented with the ISSO, configure the operating system to notify system
administration staff and ISSO staff in the event of an audit processing failure with the
following command:

```text
# auditctl -f 1
```

Edit the "/etc/audit/rules.d/audit.rules" file and add the following line:

```text
-f 1
```

Kernel log monitoring must also be configured to properly alert designated staff.
The audit daemon must be restarted for the changes to take effect.

## 1.129 OL07-00-030201 The Oracle Linux operating system must be configured to off-load audit logs onto a different system or storage media from the system being audited. (Manual)

Level: CAT II

Edit the /etc/audisp/plugins.d/au-remote.conf file and add or update the following
values:

```text
active = yes
direction = out
path = /sbin/audisp-remote
type = always
```

The audit daemon must be restarted for changes to take effect:

```text
# service auditd restart
```

## 1.130 OL07-00-030210 The Oracle Linux operating system must take appropriate action when the remote logging buffer is full. (Manual)

Level: CAT II

Edit the /etc/audisp/audispd.conf file and add or update the "overflow_action" option:

```text
overflow_action = syslog
```

The audit daemon must be restarted for changes to take effect:

```text
# service auditd restart
```

## 1.131 OL07-00-030211 The Oracle Linux operating system must label all off-loaded audit logs before sending them to the central log server. (Manual)

Level: CAT II

Edit the /etc/audisp/audispd.conf file and add or update the "name_format" option:

```text
name_format = hostname
```

The audit daemon must be restarted for changes to take effect:

```text
# service auditd restart
```

## 1.132 OL07-00-030300 The Oracle Linux operating system must off-load audit records onto a different system or media from the system being audited. (Manual)

Level: CAT II

Configure the operating system to off-load audit records onto a different system or
media from the system being audited.
Set the remote server option in "/etc/audisp/audisp-remote.conf" with the IP address of
the log aggregation server.

## 1.133 OL07-00-030310 The Oracle Linux operating system must encrypt the transfer of audit records off-loaded onto a different system or media from the system being audited. (Manual)

Level: CAT II

Configure the operating system to encrypt the transfer of off-loaded audit records onto a
different system or media from the system being audited.
Uncomment the "enable_krb5" option in "/etc/audisp/audisp-remote.conf" and set it with
the following line:

```text
enable_krb5 = yes
```

## 1.134 OL07-00-030320 The Oracle Linux operating system must be configured so that the audit system takes appropriate action when the audit storage volume is full. (Manual)

Level: CAT II

Configure the action the operating system takes if the disk the audit records are written
to becomes full.
Uncomment or edit the "disk_full_action" option in "/etc/audisp/audisp-remote.conf" and
set it to "syslog", "single", or "halt", such as the following line:

```text
disk_full_action = single
```

## 1.135 OL07-00-030321 The Oracle Linux operating system must be configured so that the audit system takes appropriate action when there is an error sending audit records to a remote system. (Manual)

Level: CAT II

Configure the action the operating system takes if there is an error sending audit
records to a remote system.
Uncomment the "network_failure_action" option in "/etc/audisp/audisp-remote.conf" and
set it to "syslog", "single", or "halt".

```text
network_failure_action = syslog
```

## 1.136 OL07-00-030330 The Oracle Linux operating system must initiate an action to notify the System Administrator (SA) and Information System Security Officer (ISSO), at a minimum, when allocated audit record storage volume reaches 75 percent of the repository maximum audit record storage capacity. (Manual)

Level: CAT II

Configure the operating system to initiate an action to notify the SA and ISSO (at a
minimum) when allocated audit record storage volume reaches 75 percent of the
repository maximum audit record storage capacity.
Set the value of the "space_left" keyword in "/etc/audit/auditd.conf" to 25 percent of the
partition size.

```text
space_left = 25%
```

Reload the auditd daemon to apply changes made to the "/etc/audit/auditd.conf" file.

```text
$ sudo service auditd restart
```

## 1.137 OL07-00-030340 The Oracle Linux operating system must immediately notify the System Administrator (SA) and Information System Security Officer (ISSO) (at a minimum) via email when the threshold for the repository maximum audit record storage capacity is reached. (Manual)

Level: CAT II

Configure the operating system to immediately notify the SA and ISSO (at a minimum)
when the threshold for the repository maximum audit record storage capacity is
reached.
Uncomment or edit the "space_left_action" keyword in "/etc/audit/auditd.conf" and set it
to "email".

```text
space_left_action = email
```

## 1.138 OL07-00-030350 The Oracle Linux operating system must immediately notify the System Administrator (SA) and Information System Security Officer (ISSO) (at a minimum) when the threshold for the repository maximum audit record storage capacity is reached. (Manual)

Level: CAT II

Configure the operating system to immediately notify the SA and ISSO (at a minimum)
when the threshold for the repository maximum audit record storage capacity is
reached.
Uncomment or edit the "action_mail_acct" keyword in "/etc/audit/auditd.conf" and set it
to root and any other accounts associated with security personnel.

```text
action_mail_acct = root
```

## 1.139 OL07-00-030360 The Oracle Linux operating system must audit all executions of privileged functions. (Manual)

Level: CAT II

Configure the operating system to audit the execution of privileged functions.
Add or update the following rules in "/etc/audit/rules.d/audit.rules":

```text
-a always,exit -F arch=b32 -S execve -C uid!=euid -F euid=0 -k setuid
-a always,exit -F arch=b64 -S execve -C uid!=euid -F euid=0 -k setuid
-a always,exit -F arch=b32 -S execve -C gid!=egid -F egid=0 -k setgid
-a always,exit -F arch=b64 -S execve -C gid!=egid -F egid=0 -k setgid
```

The audit daemon must be restarted for the changes to take effect.

## 1.140 OL07-00-030370 The Oracle Linux operating system must audit all uses of the chown, fchown, fchownat, and lchown syscalls. (Manual)

Level: CAT II

Add or update the following rule in "/etc/audit/rules.d/audit.rules":

```text
-a always,exit -F arch=b32 -S chown,fchown,fchownat,lchown -F auid>=1000 -F auid!=unset -k perm_mod
-a always,exit -F arch=b64 -S chown,fchown,fchownat,lchown -F auid>=1000 -F auid!=unset -k perm_mod
```

The audit daemon must be restarted for the changes to take effect.

## 1.141 OL07-00-030410 The Oracle Linux operating system must audit all uses of the chmod, fchmod, and fchmodat syscalls. (Manual)

Level: CAT II

Configure the operating system to generate audit records upon successful/unsuccessful
attempts to use the "chmod", "fchmod", and "fchmodat" syscalls.
Add or update the following rule in "/etc/audit/rules.d/audit.rules":

```text
-a always,exit -F arch=b32 -S chmod,fchmod,fchmodat -F auid>=1000 -F auid!=unset -k perm_mod
-a always,exit -F arch=b64 -S chmod,fchmod,fchmodat -F auid>=1000 -F auid!=unset -k perm_mod
```

The audit daemon must be restarted for the changes to take effect.

## 1.142 OL07-00-030440 The Oracle Linux operating system must audit all uses of the setxattr, fsetxattr, lsetxattr, removexattr, fremovexattr, and lremovexattr syscalls. (Manual)

Level: CAT II

Configure the operating system to generate audit records upon successful/unsuccessful
attempts to use the "setxattr", "fsetxattr", "lsetxattr", "removexattr", "fremovexattr", and
"lremovexattr" syscalls.
Add or update the following rule in "/etc/audit/rules.d/audit.rules":

```text
-a always,exit -F arch=b32 -S setxattr,fsetxattr,lsetxattr,removexattr,fremovexattr,lremovexattr -F
auid>=1000 -F auid!=unset -k perm_mod
-a always,exit -F arch=b64 -S setxattr,fsetxattr,lsetxattr,removexattr,fremovexattr,lremovexattr -F
auid>=1000 -F auid!=unset -k perm_mod
```

The audit daemon must be restarted for the changes to take effect.

## 1.143 OL07-00-030510 The Oracle Linux operating system must audit all uses of the creat, open, openat, open_by_handle_at, truncate, and ftruncate syscalls. (Manual)

Level: CAT II

Configure the operating system to generate audit records upon successful/unsuccessful
attempts to use the "creat", "open", "openat", "open_by_handle_at", "truncate", and
"ftruncate" syscalls.
Add or update the following rules in "/etc/audit/rules.d/audit.rules":

```text
-a always,exit -F arch=b32 -S creat,open,openat,open_by_handle_at,truncate,ftruncate -F exit=-EPERM -F
auid>=1000 -F auid!=unset -k access
-a always,exit -F arch=b32 -S creat,open,openat,open_by_handle_at,truncate,ftruncate -F exit=-EACCES -F
auid>=1000 -F auid!=unset -k access
-a always,exit -F arch=b64 -S creat,open,openat,open_by_handle_at,truncate,ftruncate -F exit=-EPERM -F
auid>=1000 -F auid!=unset -k access
-a always,exit -F arch=b64 -S creat,open,openat,open_by_handle_at,truncate,ftruncate -F exit=-EACCES -F
auid>=1000 -F auid!=unset -k access
```

The audit daemon must be restarted for the changes to take effect.

## 1.144 OL07-00-030560 The Oracle Linux operating system must audit all uses of the semanage command. (Manual)

Level: CAT II

Configure the operating system to generate audit records when successful/unsuccessful
attempts to use the "semanage" command occur.
Add or update the following rule in "/etc/audit/rules.d/audit.rules":

```text
-a always,exit -F path=/usr/sbin/semanage -F perm=x -F auid>=1000 -F auid!=unset -k privileged-priv_change
```

The audit daemon must be restarted for the changes to take effect.

## 1.145 OL07-00-030570 The Oracle Linux operating system must audit all uses of the setsebool command. (Manual)

Level: CAT II

Configure the operating system to generate audit records when successful/unsuccessful
attempts to use the "setsebool" command occur.
Add or update the following rule in "/etc/audit/rules.d/audit.rules":

```text
-a always,exit -F path=/usr/sbin/setsebool -F perm=x -F auid>=1000 -F auid!=unset -k privileged-priv_change
```

The audit daemon must be restarted for the changes to take effect.

## 1.146 OL07-00-030580 The Oracle Linux operating system must audit all uses of the chcon command. (Manual)

Level: CAT II

Configure the operating system to generate audit records when successful/unsuccessful
attempts to use the "chcon" command occur.
Add or update the following rule in "/etc/audit/rules.d/audit.rules":

```text
-a always,exit -F path=/usr/bin/chcon -F perm=x -F auid>=1000 -F auid!=unset -k privileged-priv_change
```

The audit daemon must be restarted for the changes to take effect.

## 1.147 OL07-00-030590 The Oracle Linux operating system must audit all uses of the setfiles command. (Manual)

Level: CAT II

Configure the operating system to generate audit records when successful/unsuccessful
attempts to use the "setfiles" command occur.
Add or update the following rule in "/etc/audit/rules.d/audit.rules":

```text
-a always,exit -F path=/usr/sbin/setfiles -F perm=x -F auid>=1000 -F auid!=unset -k privileged-priv_change
```

The audit daemon must be restarted for the changes to take effect.

## 1.148 OL07-00-030610 The Oracle Linux operating system must generate audit records for all unsuccessful account access events. (Manual)

Level: CAT II

Configure the operating system to generate audit records when unsuccessful account
access events occur.
Add or update the following rule in "/etc/audit/rules.d/audit.rules":

```text
-w /var/run/faillock -p wa -k logins
```

The audit daemon must be restarted for the changes to take effect.

## 1.149 OL07-00-030620 The Oracle Linux operating system must generate audit records for all successful account access events. (Manual)

Level: CAT II

Configure the operating system to generate audit records when successful account
access events occur.
Add or update the following rule in "/etc/audit/rules.d/audit.rules":

```text
-w /var/log/lastlog -p wa -k logins
```

The audit daemon must be restarted for the changes to take effect.

## 1.150 OL07-00-030630 The Oracle Linux operating system must audit all uses of the passwd command. (Manual)

Level: CAT II

Configure the operating system to generate audit records when successful/unsuccessful
attempts to use the "passwd" command occur.
Add or update the following rule in "/etc/audit/rules.d/audit.rules":

```text
-a always,exit -F path=/usr/bin/passwd -F perm=x -F auid>=1000 -F auid!=unset -k privileged-passwd
```

The audit daemon must be restarted for the changes to take effect.

## 1.151 OL07-00-030640 The Oracle Linux operating system must audit all uses of the unix_chkpwd command. (Manual)

Level: CAT II

Configure the operating system to generate audit records when successful/unsuccessful
attempts to use the "unix_chkpwd" command occur.
Add or update the following rule in "/etc/audit/rules.d/audit.rules":

```text
-a always,exit -F path=/usr/sbin/unix_chkpwd -F perm=x -F auid>=1000 -F auid!=unset -k privileged-passwd
```

The audit daemon must be restarted for the changes to take effect.

## 1.152 OL07-00-030650 The Oracle Linux operating system must audit all uses of the gpasswd command. (Manual)

Level: CAT II

Configure the operating system to generate audit records when successful/unsuccessful
attempts to use the "gpasswd" command occur.
Add or update the following rule in "/etc/audit/rules.d/audit.rules":

```text
-a always,exit -F path=/usr/bin/gpasswd -F perm=x -F auid>=1000 -F auid!=unset -k privileged-passwd
```

The audit daemon must be restarted for the changes to take effect.

## 1.153 OL07-00-030660 The Oracle Linux operating system must audit all uses of the chage command. (Manual)

Level: CAT II

Configure the operating system to generate audit records when successful/unsuccessful
attempts to use the "chage" command occur.
Add or update the following rule in "/etc/audit/rules.d/audit.rules":

```text
-a always,exit -F path=/usr/bin/chage -F perm=x -F auid>=1000 -F auid!=unset -k privileged-passwd
```

The audit daemon must be restarted for the changes to take effect.

## 1.154 OL07-00-030670 The Oracle Linux operating system must audit all uses of the userhelper command. (Manual)

Level: CAT II

Configure the operating system to generate audit records when successful/unsuccessful
attempts to use the "userhelper" command occur.
Add or update the following rule in "/etc/audit/rules.d/audit.rules":

```text
-a always,exit -F path=/usr/sbin/userhelper -F perm=x -F auid>=1000 -F auid!=unset -k privileged-passwd
```

The audit daemon must be restarted for the changes to take effect.

## 1.155 OL07-00-030680 The Oracle Linux operating system must audit all uses of the su command. (Manual)

Level: CAT II

Configure the operating system to generate audit records when successful/unsuccessful
attempts to use the "su" command occur.
Add or update the following rule in "/etc/audit/rules.d/audit.rules":

```text
-a always,exit -F path=/usr/bin/su -F perm=x -F auid>=1000 -F auid!=unset -k privileged-priv_change
```

The audit daemon must be restarted for the changes to take effect.

## 1.156 OL07-00-030690 The Oracle Linux operating system must audit all uses of the sudo command. (Manual)

Level: CAT II

Configure the operating system to generate audit records when successful/unsuccessful
attempts to use the "sudo" command occur.
Add or update the following rule in "/etc/audit/rules.d/audit.rules":

```text
-a always,exit -F path=/usr/bin/sudo -F perm=x -F auid>=1000 -F auid!=unset -k privileged-priv_change
```

The audit daemon must be restarted for the changes to take effect.

## 1.157 OL07-00-030700 The Oracle Linux operating system must audit all uses of the sudoers file and all files in the /etc/sudoers.d/ directory. (Manual)

Level: CAT II

Configure the operating system to generate audit records when successful/unsuccessful
attempts to access the "/etc/sudoers" file and files in the "/etc/sudoers.d/" directory.
Add or update the following rule in "/etc/audit/rules.d/audit.rules":

```text
-w /etc/sudoers -p wa -k privileged-actions
-w /etc/sudoers.d/ -p wa -k privileged-actions
```

The audit daemon must be restarted for the changes to take effect.

## 1.158 OL07-00-030710 The Oracle Linux operating system must audit all uses of the newgrp command. (Manual)

Level: CAT II

Configure the operating system to generate audit records when successful/unsuccessful
attempts to use the "newgrp" command occur.
Add or update the following rule in "/etc/audit/rules.d/audit.rules":

```text
-a always,exit -F path=/usr/bin/newgrp -F perm=x -F auid>=1000 -F auid!=unset -k privileged-priv_change
```

The audit daemon must be restarted for the changes to take effect.

## 1.159 OL07-00-030720 The Oracle Linux operating system must audit all uses of the chsh command. (Manual)

Level: CAT II

Configure the operating system to generate audit records when successful/unsuccessful
attempts to use the "chsh" command occur.
Add or update the following rule in "/etc/audit/rules.d/audit.rules":

```text
-a always,exit -F path=/usr/bin/chsh -F perm=x -F auid>=1000 -F auid!=unset -k privileged-priv_change
```

The audit daemon must be restarted for the changes to take effect.

## 1.160 OL07-00-030740 The Oracle Linux operating system must audit all uses of the mount command and syscall. (Manual)

Level: CAT II

Configure the operating system to generate audit records when successful/unsuccessful
attempts to use the "mount" command and syscall occur.
Add or update the following rules in "/etc/audit/rules.d/audit.rules":

```text
-a always,exit -F arch=b32 -S mount -F auid>=1000 -F auid!=unset -k privileged-mount
-a always,exit -F arch=b64 -S mount -F auid>=1000 -F auid!=unset -k privileged-mount
-a always,exit -F path=/usr/bin/mount -F perm=x -F auid>=1000 -F auid!=unset -k privileged-mount
```

The audit daemon must be restarted for the changes to take effect.

## 1.161 OL07-00-030750 The Oracle Linux operating system must audit all uses of the umount command. (Manual)

Level: CAT II

Configure the operating system to generate audit records when successful/unsuccessful
attempts to use the "umount" command occur.
Add or update the following rule in "/etc/audit/rules.d/audit.rules":

```text
-a always,exit -F path=/usr/bin/umount -F perm=x -F auid>=1000 -F auid!=unset -k privileged-mount
```

The audit daemon must be restarted for the changes to take effect.

## 1.162 OL07-00-030760 The Oracle Linux operating system must audit all uses of the postdrop command. (Manual)

Level: CAT II

Configure the operating system to generate audit records when successful/unsuccessful
attempts to use the "postdrop" command occur.
Add or update the following rule in "/etc/audit/rules.d/audit.rules":

```text
-a always,exit -F path=/usr/sbin/postdrop -F perm=x -F auid>=1000 -F auid!=unset -k privileged-postfix
```

The audit daemon must be restarted for the changes to take effect.

## 1.163 OL07-00-030770 The Oracle Linux operating system must audit all uses of the postqueue command. (Manual)

Level: CAT II

Configure the operating system to generate audit records when successful/unsuccessful
attempts to use the "postqueue" command occur.
Add or update the following rule in "/etc/audit/rules.d/audit.rules":

```text
-a always,exit -F path=/usr/sbin/postqueue -F perm=x -F auid>=1000 -F auid!=unset -k privileged-postfix
```

The audit daemon must be restarted for the changes to take effect.

## 1.164 OL07-00-030780 The Oracle Linux operating system must audit all uses of the ssh-keysign command. (Manual)

Level: CAT II

Configure the operating system to generate audit records when successful/unsuccessful
attempts to use the "ssh-keysign" command occur.
Add or update the following rule in "/etc/audit/rules.d/audit.rules":

```text
-a always,exit -F path=/usr/libexec/openssh/ssh-keysign -F perm=x -F
auid>=1000 -F auid!=unset -k privileged-ssh
```

The audit daemon must be restarted for the changes to take effect.

## 1.165 OL07-00-030800 The Oracle Linux operating system must audit all uses of the crontab command. (Manual)

Level: CAT II

Configure the operating system to generate audit records when successful/unsuccessful
attempts to use the "crontab" command occur.
Add or update the following rule in "/etc/audit/rules.d/audit.rules":

```text
-a always,exit -F path=/usr/bin/crontab -F perm=x -F auid>=1000 -F auid!=unset -k privileged-cron
```

The audit daemon must be restarted for the changes to take effect.

## 1.166 OL07-00-030805 OL 7 must audit any script or executable called by cron as root or by any privileged user. (Manual)

Level: CAT II

Configure OL 7 to audit the execution of any system call made by cron as root or as any
privileged user.
Add or update the following file system rules to "/etc/audit/rules.d/audit.rules":

```text
auditctl -w /etc/cron.d/ -p wa -k cronjobs
auditctl -w /var/spool/cron/ -p wa -k cronjobs
```

To load the rules to the kernel immediately, use the following command:

```text
$ sudo augenrules --load
```

## 1.167 OL07-00-030810 The Oracle Linux operating system must audit all uses of the pam_timestamp_check command. (Manual)

Level: CAT II

Configure the operating system to generate audit records when successful/unsuccessful
attempts to use the "pam_timestamp_check" command occur.
Add or update the following rule in "/etc/audit/rules.d/audit.rules":

```text
-a always,exit -F path=/usr/sbin/pam_timestamp_check -F perm=x -F auid>=1000 -F auid!=unset -k privileged-pam
```

The audit daemon must be restarted for the changes to take effect.

## 1.168 OL07-00-030819 The Oracle Linux operating system must audit all uses of the create_module syscall. (Manual)

Level: CAT II

Configure the operating system to generate audit records when successful/unsuccessful
attempts to use the "create_module" syscall occur.
Add or update the following rules in "/etc/audit/rules.d/audit.rules":

```text
-a always,exit -F arch=b32 -S create_module -F auid>=1000 -F auid!=unset -k module-change
-a always,exit -F arch=b64 -S create_module -F auid>=1000 -F auid!=unset -k module-change
```

The audit daemon must be restarted for the changes to take effect.

## 1.169 OL07-00-030820 The Oracle Linux operating system must audit all uses of the init_module and finit_module syscalls. (Manual)

Level: CAT II

Configure the operating system to generate audit records upon successful/unsuccessful
attempts to use the "init_module" and "finit_module" syscalls.
Add or update the following rules in "/etc/audit/rules.d/audit.rules":
Note: The rules are duplicated to cover both 32-bit and 64-bit architectures. Only the
lines appropriate for the system architecture must be configured.

```text
-a always,exit -F arch=b32 -S init_module,finit_module -F auid>=1000 -F auid!=unset -k modulechange
-a always,exit -F arch=b64 -S init_module,finit_module -F auid>=1000 -F auid!=unset -k modulechange
```

The audit daemon must be restarted for the changes to take effect.

## 1.170 OL07-00-030830 The Oracle Linux operating system must audit all uses of the delete_module syscall. (Manual)

Level: CAT II

Configure the operating system to generate audit records when successful/unsuccessful
attempts to use the "delete_module" syscall occur.
Add or update the following rules in "/etc/audit/rules.d/audit.rules":
Note: The rules are duplicated to cover both 32-bit and 64-bit architectures. Only the
lines appropriate for the system architecture must be configured.

```text
-a always,exit -F arch=b32 -S delete_module -F auid>=1000 -F auid!=unset -k module-change
-a always,exit -F arch=b64 -S delete_module -F auid>=1000 -F auid!=unset -k module-change
```

The audit daemon must be restarted for the changes to take effect.

## 1.171 OL07-00-030840 The Oracle Linux operating system must audit all uses of the kmod command. (Manual)

Level: CAT II

Configure the operating system to generate audit records when successful/unsuccessful
attempts to use the "kmod" command occur.
Add or update the following rule in "/etc/audit/rules.d/audit.rules":

```text
-a always,exit -F path=/usr/bin/kmod -F perm=x -F auid>=1000 -F auid!=unset -k modules
```

The audit daemon must be restarted for the changes to take effect.

## 1.172 OL07-00-030870 The Oracle Linux operating system must generate audit records for all account creations, modifications, disabling, and termination events that affect /etc/passwd. (Manual)

Level: CAT II

Configure the operating system to generate audit records for all account creations,
modifications, disabling, and termination events that affect "/etc/passwd".
Add or update the following rule "/etc/audit/rules.d/audit.rules":

```text
-w /etc/passwd -p wa -k identity
```

The audit daemon must be restarted for the changes to take effect.

## 1.173 OL07-00-030871 The Oracle Linux operating system must generate audit records for all account creations, modifications, disabling, and termination events that affect /etc/group. (Manual)

Level: CAT II

Configure the operating system to generate audit records for all account creations,
modifications, disabling, and termination events that affect "/etc/group".
Add or update the following rule in "/etc/audit/rules.d/audit.rules":

```text
-w /etc/group -p wa -k identity
```

The audit daemon must be restarted for the changes to take effect.

## 1.174 OL07-00-030872 The Oracle Linux operating system must generate audit records for all account creations, modifications, disabling, and termination events that affect /etc/gshadow. (Manual)

Level: CAT II

Configure the operating system to generate audit records for all account creations,
modifications, disabling, and termination events that affect "/etc/gshadow".
Add or update the following rule in "/etc/audit/rules.d/audit.rules":

```text
-w /etc/gshadow -p wa -k identity
```

The audit daemon must be restarted for the changes to take effect.

## 1.175 OL07-00-030873 The Oracle Linux operating system must generate audit records for all account creations, modifications, disabling, and termination events that affect /etc/shadow. (Manual)

Level: CAT II

Configure the operating system to generate audit records for all account creations,
modifications, disabling, and termination events that affect /etc/shadow.
Add or update the following file system rule in "/etc/audit/rules.d/audit.rules":

```text
-w /etc/shadow -p wa -k identity
```

The audit daemon must be restarted for the changes to take effect.

## 1.176 OL07-00-030874 The Oracle Linux operating system must generate audit records for all account creations, modifications, disabling, and termination events that affect /etc/security/opasswd. (Manual)

Level: CAT II

Configure the operating system to generate audit records for all account creations,
modifications, disabling, and termination events that affect /etc/security/opasswd.
Add or update the following file system rule in "/etc/audit/rules.d/audit.rules":

```text
-w /etc/security/opasswd -p wa -k identity
```

The audit daemon must be restarted for the changes to take effect:

```text
# systemctl restart auditd
```

## 1.177 OL07-00-030910 The Oracle Linux operating system must audit all uses of the unlink, unlinkat, rename, renameat, and rmdir syscalls. (Manual)

Level: CAT II

Configure the operating system to generate audit records upon successful/unsuccessful
attempts to use the "unlink", "unlinkat", "rename", "renameat", and "rmdir" syscalls.
Add the following rules in "/etc/audit/rules.d/audit.rules":

```text
-a always,exit -F arch=b32 -S unlink,unlinkat,rename,renameat,rmdir -F
auid>=1000 -F auid!=unset -k delete
-a always,exit -F arch=b64 -S unlink,unlinkat,rename,renameat,rmdir -F
auid>=1000 -F auid!=unset -k delete
```

The audit daemon must be restarted for the changes to take effect.

## 1.178 OL07-00-031000 The Oracle Linux operating system must send rsyslog output to a log aggregation server. (Manual)

Level: CAT II

Modify the "/etc/rsyslog.conf" or an "/etc/rsyslog.d/*.conf" file to contain a configuration
line to send all "rsyslog" output to a log aggregation server:
For UDP:

```text
*.* @[logaggregationserver.example.mil]:[port]
```

For TCP:

```text
*.* @@[logaggregationserver.example.mil]:[port]
```

## 1.179 OL07-00-031010 The Oracle Linux operating system must be configured so that the rsyslog daemon does not accept log messages from other servers unless the server is being used for log aggregation. (Manual)

Level: CAT II

Modify the "/etc/rsyslog.conf" file to remove the "ModLoad imtcp", "ModLoad imudp",
and "ModLoad imrelp" configuration lines, or document the system as being used for log
aggregation.

## 1.180 OL07-00-032000 The Oracle Linux operating system must use a virus scan program. (Manual)

Level: CAT I

Install an antivirus solution on the system.

## 1.181 OL07-00-040000 The Oracle Linux operating system must limit the number of concurrent sessions to 10 for all accounts and/or account types. (Manual)

Level: CAT III

Configure the operating system to limit the number of concurrent sessions to "10" for all
accounts and/or account types.
Add the following line to the top of the /etc/security/limits.conf or in a ".conf" file defined
in /etc/security/limits.d/ :

```text
* hard maxlogins 10
```

## 1.182 OL07-00-040100 The Oracle Linux operating system must be configured to prohibit or restrict the use of functions, ports, protocols, and/or services, as defined in the Ports, Protocols, and Services Management Component Local Service Assessment (PPSM CLSA) and vulnerability assessments. (Manual)

Level: CAT II

Update the host's firewall settings and/or running services to comply with the PPSM
CLSA for the site or program and the PPSM CAL.

## 1.183 OL07-00-040110 The Oracle Linux 7 operating system must implement DoD-approved encryption to protect the confidentiality of SSH connections. (Manual)

Level: CAT II

Configure SSH to use FIPS 140-2 approved cryptographic algorithms.
Add the following line (or modify the line to have the required value) to the
"/etc/ssh/sshd_config" file (this file may be named differently or be in a different location
if using a version of SSH that is provided by a third-party vendor).

```text
Ciphers aes256-ctr,aes192-ctr,aes128-ctr
```

The SSH service must be restarted for changes to take effect.

## 1.184 OL07-00-040160 The Oracle Linux operating system must be configured so that all network connections associated with a communication session are terminated at the end of the session or after 15 minutes of inactivity from the user at a command prompt, except to fulfill documented and validated mission requirements. (Manual)

Level: CAT II

Configure the operating system to terminate all network connections associated with a
communications session at the end of the session or after a period of inactivity.
Create a script to enforce the inactivity timeout (for example /etc/profile.d/tmout.sh) such
as:

```text
#!/bin/bash
declare -xr TMOUT=600
```

## 1.185 OL07-00-040170 The Oracle Linux operating system must display the Standard Mandatory DoD Notice and Consent Banner immediately prior to, or as part of, remote access logon prompts. (Manual)

Level: CAT II

Configure the operating system to display the Standard Mandatory DoD Notice and
Consent Banner before granting access to the system via the ssh.
Edit the "/etc/ssh/sshd_config" file to uncomment the banner keyword and configure it to
point to a file that will contain the logon banner (this file may be named differently or be
in a different location if using a version of SSH that is provided by a third-party vendor).
An example configuration line is:

```text
banner /etc/issue
```

Either create the file containing the banner or replace the text in the file with the
Standard Mandatory DoD Notice and Consent Banner. The DoD required text is:

```text
"You are accessing a U.S. Government (USG) Information System (IS) that is provided for USG-authorized use only.
By using this IS (which includes any device attached to this IS), you consent to the following conditions:
-The USG routinely intercepts and monitors communications on this IS for purposes including, but not limited to, penetration testing, COMSEC monitoring, network operations and defense, personnel misconduct (PM), law enforcement (LE), and counterintelligence (CI) investigations.
-At any time, the USG may inspect and seize data stored on this IS. -Communications using, or data stored on, this IS are not private, are subject to routine monitoring, interception, and search, and may be disclosed or used for any USG-authorized purpose.
-This IS includes security measures (e.g., authentication and access controls) to protect USG interests--not for your personal benefit or privacy. -Notwithstanding the above, using this IS does not constitute consent to PM, LE or CI investigative searching or monitoring of the content of privileged communications, or work product, related to personal representation or services by attorneys, psychotherapists, or clergy, and their assistants. Such communications and work product are private and confidential. See User Agreement for details."
```

The SSH service must be restarted for changes to take effect.

## 1.186 OL07-00-040180 The Oracle Linux operating system must implement cryptography to protect the integrity of Lightweight Directory Access Protocol (LDAP) authentication communications. (Manual)

Level: CAT II

Configure the operating system to implement cryptography to protect the integrity of
LDAP authentication sessions.
Add or modify the following line in "/etc/sssd/sssd.conf":

```text
ldap_id_use_start_tls = true
```

## 1.187 OL07-00-040190 The Oracle Linux operating system must implement cryptography to protect the integrity of Lightweight Directory Access Protocol (LDAP) communications. (Manual)

Level: CAT II

Configure the operating system to implement cryptography to protect the integrity of
LDAP remote access sessions.
Add or modify the following line in "/etc/sssd/sssd.conf":

```text
ldap_tls_reqcert = demand
```

## 1.188 OL07-00-040200 The Oracle Linux operating system must implement cryptography to protect the integrity of Lightweight Directory Access Protocol (LDAP) communications. (Manual)

Level: CAT II

Configure the operating system to implement cryptography to protect the integrity of
LDAP remote access sessions.
Add or modify the following line in "/etc/sssd/sssd.conf":

```text
ldap_tls_cacert = /etc/pki/tls/certs/ca-bundle.crt
```

## 1.189 OL07-00-040201 The Oracle Linux operating system must implement virtual address space randomization. (Manual)

Level: CAT II

Configure the operating system implement virtual address space randomization.
Set the system to the required kernel parameter by adding the following line to
"/etc/sysctl.conf" or a config file in the /etc/sysctl.d/ directory (or modify the line to have
the required value):

```text
kernel.randomize_va_space = 2
```

Issue the following command to make the changes take effect:

```text
# sysctl --system
```

## 1.190 OL07-00-040300 The Oracle Linux operating system must be configured so that all networked systems have SSH installed. (Manual)

Level: CAT II

Install SSH packages onto the host with the following commands:

```text
# yum install openssh-server.x86_64
```

## 1.191 OL07-00-040310 The Oracle Linux operating system must be configured so that all networked systems use SSH for confidentiality and integrity of transmitted and received information as well as information during preparation for transmission. (Manual)

Level: CAT II

Configure the SSH service to automatically start after reboot with the following
command:

```text
# systemctl enable sshd.service
```

## 1.192 OL07-00-040320 The Oracle Linux operating system must be configured so that all network connections associated with SSH traffic are terminated after 10 minutes of becoming unresponsive. (Manual)

Level: CAT II

Note: This setting must be applied in conjunction with OL07-00-040340 to function
correctly.
Configure the SSH server to terminate a user session automatically after the SSH client
has become unresponsive.
Add the following line (or modify the line to have the required value) to the
"/etc/ssh/sshd_config" file (this file may be named differently or be in a different location
if using a version of SSH that is provided by a third-party vendor):

```text
ClientAliveInterval 600
```

The SSH service must be restarted for changes to take effect.

## 1.193 OL07-00-040330 The Oracle Linux operating system must be configured so that the SSH daemon does not allow authentication using RSA rhosts authentication. (Manual)

Level: CAT II

Configure the SSH daemon to not allow authentication using RSA rhosts authentication.
Add the following line in "/etc/ssh/sshd_config", or uncomment the line and set the value
to "no":

```text
RhostsRSAAuthentication no
```

The SSH service must be restarted for changes to take effect.

## 1.194 OL07-00-040340 The Oracle Linux operating system must be configured so that all network connections associated with SSH traffic terminate after becoming unresponsive. (Manual)

Level: CAT II

Note: This setting must be applied in conjunction with OL07-00-040320 to function
correctly.
Configure the SSH server to terminate a user session automatically after the SSH client
has become unresponsive.
Add the following line (or modify the line to have the required value) to the
"/etc/ssh/sshd_config" file (this file may be named differently or be in a different location
if using a version of SSH that is provided by a third-party vendor):

```text
ClientAliveCountMax 0
```

The SSH service must be restarted for changes to take effect.

## 1.195 OL07-00-040350 The Oracle Linux operating system must be configured so that the SSH daemon does not allow authentication using rhosts authentication. (Manual)

Level: CAT II

Configure the SSH daemon to not allow authentication using known hosts
authentication.
Add the following line in "/etc/ssh/sshd_config", or uncomment the line and set the value
to "yes":

```text
IgnoreRhosts yes
```

## 1.196 OL07-00-040360 The Oracle Linux operating system must display the date and time of the last successful account logon upon an SSH logon. (Manual)

Level: CAT II

Configure SSH to provide users with feedback on when account accesses last occurred
by setting the required configuration options in "/etc/pam.d/sshd" or in the "sshd_config"
file used by the system ("/etc/ssh/sshd_config" will be used in the example) (this file
may be named differently or be in a different location if using a version of SSH that is
provided by a third-party vendor).
Modify the "PrintLastLog" line in "/etc/ssh/sshd_config" to match the following:

```text
PrintLastLog yes
```

The SSH service must be restarted for changes to "sshd_config" to take effect.

## 1.197 OL07-00-040370 The Oracle Linux operating system must not permit direct logons to the root account using remote access via SSH. (Manual)

Level: CAT II

Configure SSH to stop users from logging on remotely as the root user.
Edit the appropriate "/etc/ssh/sshd_config" file to uncomment or add the line for the
"PermitRootLogin" keyword and set its value to "no" (this file may be named differently
or be in a different location if using a version of SSH that is provided by a third-party
vendor):

```text
PermitRootLogin no
```

The SSH service must be restarted for changes to take effect.

## 1.198 OL07-00-040380 The Oracle Linux operating system must be configured so that the SSH daemon does not allow authentication using known hosts authentication. (Manual)

Level: CAT II

Configure the SSH daemon to not allow authentication using known hosts
authentication.
Add the following line in "/etc/ssh/sshd_config", or uncomment the line and set the value
to "yes":

```text
IgnoreUserKnownHosts yes
```

The SSH service must be restarted for changes to take effect.

## 1.199 OL07-00-040390 The Oracle Linux operating system must be configured so that the SSH daemon is configured to only use the SSHv2 protocol. (Manual)

Level: CAT I

Remove all Protocol lines that reference version "1" in "/etc/ssh/sshd_config" (this file
may be named differently or be in a different location if using a version of SSH that is
provided by a third-party vendor). The "Protocol" line must be as follows:

```text
Protocol 2
```

The SSH service must be restarted for changes to take effect.

## 1.200 OL07-00-040400 The Oracle Linux operating system must be configured so that the SSH daemon is configured to only use Message Authentication Codes (MACs) employing FIPS 140-2 approved cryptographic hash algorithms. (Manual)

Level: CAT II

Edit the "/etc/ssh/sshd_config" file to uncomment or add the line for the "MACs"
keyword and set its value to "hmac-sha2-512" and/or "hmac-sha2-256" (this file may be
named differently or be in a different location if using a version of SSH that is provided
by a third-party vendor):

```text
MACs hmac-sha2-512,hmac-sha2-256
```

The SSH service must be restarted for changes to take effect.

## 1.201 OL07-00-040410 The Oracle Linux operating system must be configured so that the SSH public host key files have mode 0644 or less permissive. (Manual)

Level: CAT II

Note: SSH public key files may be found in other directories on the system depending
on the installation.
Change the mode of public host key files under "/etc/ssh" to "0644" with the following
command:

```text
# chmod 0644 /etc/ssh/*.key.pub
```

## 1.202 OL07-00-040420 The Oracle Linux operating system must be configured so the SSH private host key files have mode 0640 or less permissive. (Manual)

Level: CAT II

Configure the mode of SSH private host key files under "/etc/ssh" to "0640" with the
following command:

```text
# chmod 0640 /path/to/file/ssh_host*key
```

## 1.203 OL07-00-040430 The Oracle Linux operating system must be configured so that the SSH daemon does not permit Generic Security Service Application Program Interface (GSSAPI) authentication unless needed. (Manual)

Level: CAT II

Uncomment the "GSSAPIAuthentication" keyword in "/etc/ssh/sshd_config" (this file
may be named differently or be in a different location if using a version of SSH that is
provided by a third-party vendor) and set the value to "no":

```text
GSSAPIAuthentication no
```

The SSH service must be restarted for changes to take effect.
If GSSAPI authentication is required, it must be documented, to include the location of
the configuration file, with the ISSO.

## 1.204 OL07-00-040440 The Oracle Linux operating system must be configured so that the SSH daemon does not permit Kerberos authentication unless needed. (Manual)

Level: CAT II

Uncomment the "KerberosAuthentication" keyword in "/etc/ssh/sshd_config" (this file
may be named differently or be in a different location if using a version of SSH that is
provided by a third-party vendor) and set the value to "no":

```text
KerberosAuthentication no
```

The SSH service must be restarted for changes to take effect.
If Kerberos authentication is required, it must be documented, to include the location of
the configuration file, with the ISSO.

## 1.205 OL07-00-040450 The Oracle Linux operating system must be configured so that the SSH daemon performs strict mode checking of home directory configuration files. (Manual)

Level: CAT II

Uncomment the "StrictModes" keyword in "/etc/ssh/sshd_config" (this file may be
named differently or be in a different location if using a version of SSH that is provided
by a third-party vendor) and set the value to "yes":

```text
StrictModes yes
```

The SSH service must be restarted for changes to take effect.

## 1.206 OL07-00-040460 The Oracle Linux operating system must be configured so that the SSH daemon uses privilege separation. (Manual)

Level: CAT II

Uncomment the "UsePrivilegeSeparation" keyword in "/etc/ssh/sshd_config" (this file
may be named differently or be in a different location if using a version of SSH that is
provided by a third-party vendor) and set the value to "sandbox" or "yes":

```text
UsePrivilegeSeparation sandbox
```

The SSH service must be restarted for changes to take effect.

## 1.207 OL07-00-040470 The Oracle Linux operating system must be configured so that the SSH daemon does not allow compression or only allows compression after successful authentication. (Manual)

Level: CAT II

Uncomment the "Compression" keyword in "/etc/ssh/sshd_config" (this file may be
named differently or be in a different location if using a version of SSH that is provided
by a third-party vendor) on the system and set the value to "delayed" or "no":

```text
Compression no
```

The SSH service must be restarted for changes to take effect.

## 1.208 OL07-00-040500 The Oracle Linux operating system must, for networked systems, synchronize clocks with a server that is synchronized to one of the redundant United States Naval Observatory (USNO) time servers, a time server designated for the appropriate DoD network (NIPRNet/SIPRNet), and/or the Global Positioning System (GPS). (Manual)

Level: CAT II

Edit the "/etc/ntp.conf" or "/etc/chrony.conf" file and add or update an entry to define
"maxpoll" to "16" as follows:

```text
server 0.rhel.pool.ntp.org iburst maxpoll 16
```

If NTP was running and "maxpoll" was updated, the NTP service must be restarted:

```text
# systemctl restart ntpd
```

If NTP was not running, it must be started:

```text
# systemctl start ntpd
```

If "chronyd" was running and "maxpoll" was updated, the service must be restarted:

```text
# systemctl restart chronyd.service
```

If "chronyd" was not running, it must be started:

```text
# systemctl start chronyd.service
```

## 1.209 OL07-00-040510 The Oracle Linux operating system must protect against or limit the effects of Denial of Service (DoS) attacks by validating the operating system is implementing rate-limiting measures on impacted network interfaces. (Manual)

Level: CAT II

Set the system to implement rate-limiting measures by adding the following line to
"/etc/sysctl.conf" or a configuration file in the /etc/sysctl.d/ directory (or modify the line to
have the required value):

```text
net.ipv4.tcp_invalid_ratelimit = 500
```

Issue the following command to make the changes take effect:

```text
# sysctl --system
```

## 1.210 OL07-00-040520 The Oracle Linux operating system must enable an application firewall, if available. (Manual)

Level: CAT II

Ensure the operating system's application firewall is enabled.
Install the "firewalld" package, if it is not on the system, with the following command:

```text
# yum install firewalld
```

Start the firewall via "systemctl" with the following command:

```text
# systemctl start firewalld
```

## 1.211 OL07-00-040530 The Oracle Linux operating system must display the date and time of the last successful account logon upon logon. (Manual)

Level: CAT III

Configure the operating system to provide users with feedback on when account
accesses last occurred by setting the required configuration options in
"/etc/pam.d/postlogin".
Add the following line to the top of "/etc/pam.d/postlogin":

```text
session required pam_lastlog.so showfailed
```

## 1.212 OL07-00-040540 The Oracle Linux operating system must not contain .shosts files. (Manual)

Level: CAT I

Remove any found ".shosts" files from the system.

```text
# rm /[path]/[to]/[file]/.shosts
```

## 1.213 OL07-00-040550 The Oracle Linux operating system must not contain shosts.equiv files. (Manual)

Level: CAT I

Remove any found "shosts.equiv" files from the system.

```text
# rm /[path]/[to]/[file]/shosts.equiv
```

## 1.214 OL07-00-040600 For Oracle Linux operating systems using DNS resolution, at least two name servers must be configured. (Manual)

Level: CAT III

Configure the operating system to use two or more name servers for DNS resolution.
Edit the "/etc/resolv.conf" file to uncomment or add the two or more "nameserver" option
lines with the IP address of local authoritative name servers. If local host resolution is
being performed, the "/etc/resolv.conf" file must be empty. An empty "/etc/resolv.conf"
file can be created as follows:

```text
# echo -n > /etc/resolv.conf
```

And then make the file immutable with the following command:

```text
# chattr +i /etc/resolv.conf
```

If the "/etc/resolv.conf" file must be mutable, the required configuration must be
documented with the Information System Security Officer (ISSO) and the file must be
verified by the system file integrity tool.

## 1.215 OL07-00-040610 The Oracle Linux operating system must not forward Internet Protocol version 4 (IPv4) source-routed packets. (Manual)

Level: CAT II

Set the system to the required kernel parameter by adding the following line to
"/etc/sysctl.conf" or a configuration file in the /etc/sysctl.d/ directory (or modify the line to
have the required value):

```text
net.ipv4.conf.all.accept_source_route = 0
```

Issue the following command to make the changes take effect:

```text
# sysctl -system
```

## 1.216 OL07-00-040611 The Oracle Linux operating system must use a reverse-path filter for IPv4 network traffic when possible on all interfaces. (Manual)

Level: CAT II

Set the system to the required kernel parameter by adding the following line to
"/etc/sysctl.conf" or a configuration file in the /etc/sysctl.d/ directory (or modify the line to
have the required value):

```text
net.ipv4.conf.all.rp_filter = 1
```

Issue the following command to make the changes take effect:

```text
# sysctl --system
```

## 1.217 OL07-00-040612 The Oracle Linux operating system must use a reverse-path filter for IPv4 network traffic when possible by default. (Manual)

Level: CAT II

Set the system to the required kernel parameter by adding the following line to
"/etc/sysctl.conf" or a configuration file in the /etc/sysctl.d/ directory (or modify the line to
have the required value):

```text
net.ipv4.conf.default.rp_filter = 1
```

Issue the following command to make the changes take effect:

```text
# sysctl --system
```

## 1.218 OL07-00-040620 The Oracle Linux operating system must not forward Internet Protocol version 4 (IPv4) source-routed packets by default. (Manual)

Level: CAT II

Set the system to the required kernel parameter by adding the following line to
"/etc/sysctl.conf" or a configuration file in the /etc/sysctl.d/ directory (or modify the line to
have the required value):

```text
net.ipv4.conf.default.accept_source_route = 0
```

Issue the following command to make the changes take effect:

```text
# sysctl --system
```

## 1.219 OL07-00-040630 The Oracle Linux operating system must not respond to Internet Protocol version 4 (IPv4) Internet Control Message Protocol (ICMP) echoes sent to a broadcast address. (Manual)

Level: CAT II

Set the system to the required kernel parameter by adding the following line to
"/etc/sysctl.conf" or a configuration file in the /etc/sysctl.d/ directory (or modify the line to
have the required value):

```text
net.ipv4.icmp_echo_ignore_broadcasts = 1
```

Issue the following command to make the changes take effect:

```text
# sysctl --system
```

## 1.220 OL07-00-040640 The Oracle Linux operating system must prevent Internet Protocol version 4 (IPv4) Internet Control Message Protocol (ICMP) redirect messages from being accepted. (Manual)

Level: CAT II

Set the system to not accept IPv4 ICMP redirect messages by adding the following line
to "/etc/sysctl.conf" or a configuration file in the /etc/sysctl.d/ directory (or modify the line
to have the required value):

```text
net.ipv4.conf.default.accept_redirects = 0
```

Issue the following command to make the changes take effect:

```text
# sysctl --system
```

## 1.221 OL07-00-040641 The Oracle Linux operating system must ignore Internet Protocol version 4 (IPv4) Internet Control Message Protocol (ICMP) redirect messages. (Manual)

Level: CAT II

Set the system to ignore IPv4 ICMP redirect messages by adding the following line to
"/etc/sysctl.conf" or a configuration file in the /etc/sysctl.d/ directory (or modify the line to
have the required value):

```text
net.ipv4.conf.all.accept_redirects = 0
```

Issue the following command to make the changes take effect:

```text
# sysctl --system
```

## 1.222 OL07-00-040650 The Oracle Linux operating system must not allow interfaces to perform Internet Protocol version 4 (IPv4) Internet Control Message Protocol (ICMP) redirects by default. (Manual)

Level: CAT II

Configure the system not to allow interfaces to perform IPv4 ICMP redirects by default.
Set the system to the required kernel parameter by adding the following line to
"/etc/sysctl.conf" or a configuration file in the /etc/sysctl.d/ directory (or modify the line to
have the required value):

```text
net.ipv4.conf.default.send_redirects = 0
```

Issue the following command to make the changes take effect:

```text
# sysctl --system
```

## 1.223 OL07-00-040660 The Oracle Linux operating system must not send Internet Protocol version 4 (IPv4) Internet Control Message Protocol (ICMP) redirects. (Manual)

Level: CAT II

Configure the system not to allow interfaces to perform IPv4 ICMP redirects.
Set the system to the required kernel parameter by adding the following line to
"/etc/sysctl.conf" or a configuration file in the /etc/sysctl.d/ directory (or modify the line to
have the required value):

```text
net.ipv4.conf.all.send_redirects = 0
```

Issue the following command to make the changes take effect:

```text
# sysctl --system
```

## 1.224 OL07-00-040670 Network interfaces configured on The Oracle Linux operating system must not be in promiscuous mode. (Manual)

Level: CAT II

Configure network interfaces to turn off promiscuous mode unless approved by the
ISSO and documented.
Set the promiscuous mode of an interface to off with the following command:

```text
#ip link set dev <devicename> multicast off promisc off
```

## 1.225 OL07-00-040680 The Oracle Linux operating system must be configured to prevent unrestricted mail relaying. (Manual)

Level: CAT II

If "postfix" is installed, modify the "/etc/postfix/main.cf" file to restrict client connections
to the local network with the following command:

```text
# postconf -e 'smtpd_client_restrictions = permit_mynetworks,reject'
```

## 1.226 OL07-00-040690 The Oracle Linux operating system must not have a File Transfer Protocol (FTP) server package installed unless needed. (Manual)

Level: CAT I

Document the "vsftpd" package with the ISSO as an operational requirement or remove
it from the system with the following command:

```text
# yum remove vsftpd
```

## 1.227 OL07-00-040700 The Oracle Linux operating system must not have the Trivial File Transfer Protocol (TFTP) server package installed if not required for operational support. (Manual)

Level: CAT I

Remove the TFTP package from the system with the following command:

```text
# yum remove tftp-server
```

## 1.228 OL07-00-040710 The Oracle Linux operating system must be configured so that remote X connections are disabled, unless to fulfill documented and validated mission requirements. (Manual)

Level: CAT II

Edit the "/etc/ssh/sshd_config" file to uncomment or add the line for the
"X11Forwarding" keyword and set its value to "no" (this file may be named differently or
be in a different location if using a version of SSH that is provided by a third-party
vendor):

```text
X11Forwarding no
```

The SSH service must be restarted for changes to take effect:

```text
# systemctl restart sshd
```

## 1.229 OL07-00-040711 The Oracle Linux operating system SSH daemon must prevent remote hosts from connecting to the proxy display. (Manual)

Level: CAT II

Configure the SSH daemon to prevent remote hosts from connecting to the proxy
display.
Edit the "/etc/ssh/sshd_config" file to uncomment or add the line for the
"X11UseLocalhost" keyword and set its value to "yes" (this file may be named differently
or be in a different location if using a version of SSH that is provided by a third-party
vendor):

```text
X11UseLocalhost yes
```

## 1.230 OL07-00-040712 The Oracle Linux operating system SSH server must be configured to use only FIPS-validated key exchange algorithms. (Manual)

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

## 1.231 OL07-00-040720 The Oracle Linux operating system must be configured so that if the Trivial File Transfer Protocol (TFTP) server is required, the TFTP daemon is configured to operate in secure mode. (Manual)

Level: CAT II

Configure the TFTP daemon to operate in secure mode by adding the following line to
"/etc/xinetd.d/tftp" (or modify the line to have the required value):

```text
server_args = -s /var/lib/tftpboot
```

## 1.232 OL07-00-040730 The Oracle Linux operating system must not have a graphical display manager installed unless approved. (Manual)

Level: CAT II

Document the requirement for a graphical user interface with the ISSO or reinstall the
operating system without the graphical user interface. If reinstallation is not feasible,
then continue with the following procedure:
Open an SSH session and enter the following commands:

```text
$ sudo systemctl set-default multi-user.target
$ sudo yum remove xorg-x11-server-Xorg xorg-x11-server-common xorg-x11-server-utils
```

A reboot is required for the changes to take effect.

## 1.233 OL07-00-040740 The Oracle Linux operating system must not be performing packet forwarding unless the system is a router. (Manual)

Level: CAT II

Set the system to the required kernel parameter by adding the following line to
"/etc/sysctl.conf" or a configuration file in the /etc/sysctl.d/ directory (or modify the line to
have the required value):

```text
net.ipv4.ip_forward = 0
```

Issue the following command to make the changes take effect:

```text
# sysctl --system
```

## 1.234 OL07-00-040750 The Oracle Linux operating system must be configured so that the Network File System (NFS) is configured to use RPCSEC_GSS. (Manual)

Level: CAT II

Update the "/etc/fstab" file so the option "sec" is defined for each NFS mounted file
system and the "sec" option does not have the "sys" setting.
Ensure the "sec" option is defined as "krb5:krb5i:krb5p".

## 1.235 OL07-00-040800 SNMP community strings on the Oracle Linux operating system must be changed from the default. (Manual)

Level: CAT I

If the "/etc/snmp/snmpd.conf" file exists, modify any lines that contain a community
string value of "public" or "private" to another string value.

## 1.236 OL07-00-040810 The Oracle Linux operating system access control program must be configured to grant or deny system access to specific hosts and services. (Manual)

Level: CAT II

If "firewalld" is installed and active on the system, configure rules for allowing specific
services and hosts.
If "firewalld" is not "active", enable "tcpwrappers" by configuring "/etc/hosts.allow" and
"/etc/hosts.deny" to allow or deny access to specific hosts.

## 1.237 OL07-00-040820 The Oracle Linux operating system must not have unauthorized IP tunnels configured. (Manual)

Level: CAT II

Remove all unapproved tunnels from the system, or document them with the ISSO.

## 1.238 OL07-00-040830 The Oracle Linux operating system must not forward IPv6 source-routed packets. (Manual)

Level: CAT II

Set the system to the required kernel parameter, if IPv6 is enabled, by adding the
following line to "/etc/sysctl.conf" or a configuration file in the /etc/sysctl.d/ directory (or
modify the line to have the required value):

```text
net.ipv6.conf.all.accept_source_route = 0
```

Issue the following command to make the changes take effect:

```text
# sysctl --system
```

## 1.239 OL07-00-041001 The Oracle Linux operating system must have the required packages for multifactor authentication installed. (Manual)

Level: CAT II

Configure the operating system to implement multifactor authentication by installing the
required packages.
Install the "pam_pkcs11" package with the following command:

```text
# yum install pam_pkcs11
```

## 1.240 OL07-00-041002 The Oracle Linux operating system must implement multifactor authentication for access to privileged accounts via pluggable authentication modules (PAM). (Manual)

Level: CAT II

Configure the operating system to implement multifactor authentication for remote
access to privileged accounts via pluggable authentication modules (PAM).
Modify all of the services lines in "/etc/sssd/sssd.conf" or in configuration files found
under "/etc/sssd/conf.d" to include pam.

## 1.241 OL07-00-041003 The Oracle Linux operating system must implement certificate status checking for PKI authentication. (Manual)

Level: CAT II

Configure the operating system to do certificate status checking for PKI authentication.
Modify all of the "cert_policy" lines in "/etc/pam_pkcs11/pam_pkcs11.conf" to include
"ocsp_on".

## 1.242 OL07-00-041010 The Oracle Linux operating system must be configured so that all wireless network adapters are disabled. (Manual)

Level: CAT II

Configure the system to disable all wireless network interfaces with the following
command:

```text
#nmcli radio wifi off
```

## 1.243 OL07-00-910055 The Oracle Linux operating system must protect audit information from unauthorized read, modification, or deletion. (Manual)

Level: CAT II

Change the mode of the audit log files with the following command:

```text
# chmod 0600 [audit_file]
```

Change the owner and group owner of the audit log files with the following command:

```text
# chown root:root [audit_file]
```
