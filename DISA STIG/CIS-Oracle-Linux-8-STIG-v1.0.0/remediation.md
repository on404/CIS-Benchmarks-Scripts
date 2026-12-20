# Remediation steps - CIS Oracle Linux 8 STIG Benchmark v1.0.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 OL08-00-010000 OL 8 must be a vendor-supported release. (Manual)

Level: CAT I

Upgrade to a supported version of the operating system.

## 1.2 OL08-00-010010 OL 8 vendor-packaged system security patches and updates must be installed and up to date. (Manual)

Level: CAT II

Install the operating system patches or updated packages available from Oracle within
30 days or sooner as local policy dictates.

## 1.3 OL08-00-010019 OL 8 must ensure cryptographic verification of vendor software packages. (Manual)

Level: CAT II

Install Oracle package-signing key on the system and verify its fingerprint matches
vendor value.
Insert OL 8 installation disc or attach OL 8 installation image to the system. Mount the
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

## 1.4 OL08-00-010020 OL 8 must implement NIST FIPS-validated cryptography for the following: To provision digital signatures, to generate cryptographic hashes, and to protect data requiring data-at-rest protections in accordance with applicable federal laws, Executive Orders, directives, policies, regulations, and standards. (Manual)

Level: CAT I

Configure the operating system to implement DOD-approved encryption by following the
steps below:
To enable strict FIPS compliance, the fips=1 kernel option must be added to the kernel
boot parameters during system installation so key generation is done with FIPS-
approved algorithms and continuous monitoring tests in place.
Enable FIPS mode after installation (not strict FIPS-compliant) with the following
command:

```text
$ sudo fips-mode-setup --enable
```

Reboot the system for the changes to take effect.

## 1.5 OL08-00-010030 All OL 8 local disk partitions must implement cryptographic mechanisms to prevent unauthorized disclosure or modification of all information that requires at-rest protection. (Manual)

Level: CAT I

Configure OL 8 to prevent unauthorized modification of all information at rest by using
disk encryption.
Encrypting a partition in an already-installed system is more difficult because existing
partitions will need to be resized and changed.
To encrypt an entire partition, dedicate a partition for encryption in the partition layout.

## 1.6 OL08-00-010040 OL 8 must display the Standard Mandatory DOD Notice and Consent Banner before granting local or remote access to the system via an SSH logon. (Manual)

Level: CAT II

Configure OL 8 to display the Standard Mandatory DOD Notice and Consent Banner
before granting access to the system via the SSH.
Edit the "/etc/ssh/sshd_config" file to uncomment the banner keyword and configure it to
point to a file that will contain the logon banner (this file may be named differently or be
in a different location if using a version of SSH that is provided by a third-party vendor).
An example configuration line is:

```text
banner /etc/issue
```

Either create the file containing the banner or replace the text in the file with the
Standard Mandatory DOD Notice and Consent Banner. The DOD-required text is:

```text
"You are accessing a U.S. Government (USG) Information System (IS) that is provided for USG-authorized use only. By using this IS (which includes any device attached to this IS), you consent to the following conditions:
-The USG routinely intercepts and monitors communications on this IS for purposes including, but not limited to, penetration testing, COMSEC monitoring, network operations and defense, personnel misconduct (PM), law enforcement (LE), and counterintelligence (CI) investigations.
-At any time, the USG may inspect and seize data stored on this IS. -Communications using, or data stored on, this IS are not private, are subject to routine monitoring, interception, and search, and may be disclosed or used for any USG-authorized purpose.
-This IS includes security measures (e.g., authentication and access controls) to protect USG interests--not for your personal benefit or privacy. -Notwithstanding the above, using this IS does not constitute consent to PM, LE or CI investigative searching or monitoring of the content of privileged communications, or work product, related to personal representation or services by attorneys, psychotherapists, or clergy, and their assistants. Such communications and work product are private and confidential. See User Agreement for details."
```

The SSH service must be restarted for changes to take effect.

## 1.7 OL08-00-010050 OL 8 must display the Standard Mandatory DoD Notice and Consent Banner before granting local or remote access to the system via a graphical user logon. (Manual)

Level: CAT II

Configure OL 8 to display the Standard Mandatory DoD Notice and Consent Banner
before granting access to the system.
Note: If the system does not have a graphical user interface installed, this requirement
is Not Applicable.
Add the following lines to the [org/gnome/login-screen] section of the
"/etc/dconf/db/local.d/01-banner-message":

```text
banner-message-text='You are accessing a U.S. Government (USG) Information System (IS) that is provided for USG-authorized use only.\nBy using this IS (which includes any device attached to this IS), you consent to the following conditions:\n-The USG routinely intercepts and monitors communications on this IS for purposes including, but not limited to, penetration testing, COMSEC monitoring, network operations and defense, personnel misconduct (PM), law enforcement (LE), and counterintelligence (CI) investigations.\n-At any time, the USG may inspect and seize data stored on this IS.\n-Communications using, or data stored on, this IS are not private, are subject to routine monitoring, interception, and search, and may be disclosed or used for any USG-authorized purpose.\n-This IS includes security measures (e.g., authentication and access controls) to protect USG interests--not for your personal benefit or privacy.\n-Notwithstanding the above, using this IS does not constitute consent to PM, LE or CI investigative searching or monitoring of the content of privileged communications, or work product, related to personal representation or services by attorneys, psychotherapists, or clergy, and their assistants. Such communications and work product are private and confidential. See User Agreement for details. '
```

Note: The "\n" characters are for formatting only. They will not be displayed on the
graphical interface.
Run the following command to update the database:

```text
$ sudo dconf update
```

## 1.8 OL08-00-010049 OL 8 must display a banner before granting local or remote access to the system via a graphical user logon. (Manual)

Level: CAT II

Configure the operating system to display a banner before granting access to the
system.
Note: If the system does not have a graphical user interface installed, this requirement
is Not Applicable.
Create a database to contain the system-wide graphical user logon settings (if it does
not already exist) with the following command:

```text
$ sudo touch /etc/dconf/db/local.d/01-banner-message
```

Add the following lines to the [org/gnome/login-screen] section of the
"/etc/dconf/db/local.d/01-banner-message":

```text
[org/gnome/login-screen]
banner-message-enable=true
```

Run the following command to update the database:

```text
$ sudo dconf update
```

## 1.9 OL08-00-010060 OL 8 must display the Standard Mandatory DoD Notice and Consent Banner before granting local or remote access to the system via a command line user logon. (Manual)

Level: CAT II

Configure OL 8 to display the Standard Mandatory DoD Notice and Consent Banner
before granting access to the system via command line logon.
Edit the "/etc/issue" file to replace the default text with the Standard Mandatory DoD
Notice and Consent Banner. The DoD-required text is:

```text
"You are accessing a U.S. Government (USG) Information System (IS) that is provided for USG-authorized use only.
By using this IS (which includes any device attached to this IS), you consent to the following conditions:
-The USG routinely intercepts and monitors communications on this IS for purposes including, but not limited to, penetration testing, COMSEC monitoring, network operations and defense, personnel misconduct (PM), law enforcement (LE), and counterintelligence (CI) investigations.
-At any time, the USG may inspect and seize data stored on this IS. -Communications using, or data stored on, this IS are not private, are subject to routine monitoring, interception, and search, and may be disclosed or used for any USG-authorized purpose.
-This IS includes security measures (e.g., authentication and access controls) to protect USG interests -- not for your personal benefit or privacy.
-Notwithstanding the above, using this IS does not constitute consent to PM, LE or CI investigative searching or monitoring of the content of privileged communications, or work product, related to personal representation or services by attorneys, psychotherapists, or clergy, and their assistants. Such communications and work product are private and confidential. See User Agreement for details."
```

## 1.10 OL08-00-010070 All OL 8 remote access methods must be monitored. (Manual)

Level: CAT II

Configure OL 8 to monitor all remote access methods by installing rsyslog with the
following command:

```text
$ sudo yum install rsyslog
```

Add or update the following lines to the "/etc/rsyslog.conf" file:

```text
auth.*;authpriv.*;daemon.* /var/log/secure
```

The "rsyslog" service must be restarted for the changes to take effect. To restart the
"rsyslog" service, run the following command:

```text
$ sudo systemctl restart rsyslog.service
```

## 1.11 OL08-00-010090 OL 8, for PKI-based authentication, must validate certificates by constructing a certification path (which includes status information) to an accepted trust anchor. (Manual)

Level: CAT II

Configure OL 8, for PKI-based authentication, to validate certificates by constructing a
certification path (which includes status information) to an accepted trust anchor.
Obtain a valid copy of the DOD root CA file from the PKI CA certificate bundle at
cyber.mil and copy it into the following file:

```text
/etc/sssd/pki/sssd_auth_ca_db.pem
```

## 1.12 OL08-00-010100 OL 8, for certificate-based authentication, must enforce authorized access to the corresponding private key. (Manual)

Level: CAT II

Create a new private and public key pair that uses a passcode with the following
command:

```text
$ sudo ssh-keygen -n [passphrase]
```

## 1.13 OL08-00-010110 OL 8 must encrypt all stored passwords with a FIPS 140-2 approved cryptographic hashing algorithm. (Manual)

Level: CAT II

Configure OL 8 to encrypt all stored passwords.
Edit/modify the following line in the "/etc/login.defs" file and set "[ENCRYPT_METHOD]"
to SHA512:

```text
ENCRYPT_METHOD SHA512
```

## 1.14 OL08-00-010120 OL 8 must employ FIPS 140-2 approved cryptographic hashing algorithms for all stored passwords. (Manual)

Level: CAT II

Lock all interactive user accounts not using SHA-512 hashing until the passwords can
be regenerated with SHA-512.

## 1.15 OL08-00-010121 The OL 8 operating system must not have accounts configured with blank or null passwords. (Manual)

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

## 1.16 OL08-00-010130 The OL 8 shadow password suite must be configured to use a sufficient number of hashing rounds. (Manual)

Level: CAT II

Configure OL 8 to encrypt all stored passwords with a strong cryptographic hash.
Edit/modify the following line in the "/etc/login.defs" file and set
"SHA_CRYPT_MIN_ROUNDS" to a value no lower than "100000":

```text
SHA_CRYPT_MIN_ROUNDS 100000
```

## 1.17 OL08-00-010140 OL 8 operating systems booted with United Extensible Firmware Interface (UEFI) must require authentication upon booting into single-user mode and maintenance. (Manual)

Level: CAT I

Configure the system to require an encrypted grub bootloader password for the grub
superusers account with the grub2-setpassword command, which creates/overwrites
the "/boot/efi/EFI/redhat/user.cfg" file.
Generate an encrypted grub2 password for the grub superusers account with the
following command:

```text
$ sudo grub2-setpassword
Enter password:
Confirm password:
```

## 1.18 OL08-00-010141 OL 8 operating systems booted with United Extensible Firmware Interface (UEFI) must have a unique name for the grub superusers account when booting into single-user mode and maintenance. (Manual)

Level: CAT II

Configure the system to replace "root" with a unique name for the grub superusers
account.
Edit the /etc/grub.d/01_users file and add or modify the following lines:

```text
set superusers="[someuniqueUserNamehere]"
export superusers
password_pbkdf2 [someuniqueUserNamehere] ${GRUB2_PASSWORD}
```

Generate a new grub.cfg file with the following command:

```text
$ sudo grub2-mkconfig -o /boot/efi/EFI/redhat/grub.cfg
```

## 1.19 OL08-00-010149 OL 8 operating systems booted with a BIOS must have a unique name for the grub superusers account when booting into single-user and maintenance modes. (Manual)

Level: CAT II

Configure the system to replace "root" with a unique name for the grub superusers
account.
Edit the /etc/grub.d/01_users file and add or modify the following lines:

```text
set superusers="[someuniqueUserNamehere]"
export superusers
password_pbkdf2 [someuniqueUserNamehere] ${GRUB2_PASSWORD}
```

Generate a new grub.cfg file with the following command:

```text
$ sudo grub2-mkconfig -o /boot/grub2/grub.cfg
```

## 1.20 OL08-00-010150 OL 8 operating systems booted with a BIOS must require authentication upon booting into single-user and maintenance modes. (Manual)

Level: CAT I

Configure the system to require a grub bootloader password for the grub superusers
account with the grub2-setpassword command, which creates/overwrites the
"/boot/grub2/user.cfg" file.
Generate an encrypted grub2 password for the grub superusers account with the
following command:

```text
$ sudo grub2-setpassword
Enter password:
Confirm password:
```

## 1.21 OL08-00-010151 OL 8 operating systems must require authentication upon booting into rescue mode. (Manual)

Level: CAT II

Configure the system to require authentication upon booting into rescue mode by
adding the following line to the "/usr/lib/systemd/system/rescue.service" file:

```text
ExecStart=-/usr/lib/systemd/systemd-sulogin-shell rescue
```

## 1.22 OL08-00-010152 OL 8 operating systems must require authentication upon booting into emergency mode. (Manual)

Level: CAT II

Configure the system to require authentication upon booting into emergency mode by
adding the following line to the "/usr/lib/systemd/system/emergency.service" file:

```text
ExecStart=-/usr/lib/systemd/systemd-sulogin-shell emergency
```

## 1.23 OL08-00-010159 The OL 8 "pam_unix.so" module must be configured in the system-auth file to use a FIPS 140-2 approved cryptographic hashing algorithm for system authentication. (Manual)

Level: CAT II

Configure OL 8 to use a FIPS 140-2 approved cryptographic hashing algorithm for
system authentication.
Edit/modify the following line in the "/etc/pam.d/system-auth" file to include the sha512
option for pam_unix.so:

```text
password sufficient pam_unix.so sha512
```

## 1.24 OL08-00-010160 The OL 8 "pam_unix.so" module must be configured in the password-auth file to use a FIPS 140-2 approved cryptographic hashing algorithm for system authentication. (Manual)

Level: CAT II

Configure OL 8 to use a FIPS 140-2 approved cryptographic hashing algorithm for
system authentication.
Edit/modify the following line in the "/etc/pam.d/password-auth" file to include the
sha512 option for pam_unix.so:

```text
password sufficient pam_unix.so sha512
```

## 1.25 OL08-00-010161 OL 8 must prevent system daemons from using Kerberos for authentication. (Manual)

Level: CAT II

Configure OL 8 to prevent system daemons from using Kerberos for authentication.
Remove any files with the .keytab extension from the operating system.

## 1.26 OL08-00-010162 The krb5-workstation package must not be installed on OL 8. (Manual)

Level: CAT II

Document the krb5-workstation package with the ISSO as an operational requirement
or remove it from the system with the following command:

```text
$ sudo yum remove krb5-workstation
```

## 1.27 OL08-00-010163 The krb5-server package must not be installed on OL 8. (Manual)

Level: CAT II

Document the krb5-server package with the ISSO as an operational requirement or
remove it from the system with the following command:

```text
$ sudo yum remove krb5-server
```

## 1.28 OL08-00-010170 OL 8 must use a Linux Security Module configured to enforce limits on system services. (Manual)

Level: CAT II

Configure OL 8 to verify correct operation of all security functions.
Set "SELinux" to "Enforcing" mode by modifying the "/etc/selinux/config" file with the
following line:

```text
SELINUX=enforcing
```

A reboot is required for the changes to take effect.

## 1.29 OL08-00-010171 OL 8 must have the "policycoreutils" package installed. (Manual)

Level: CAT III

Install the "policycoreutil" package, if it is not already installed, by running the following
command:

```text
$ sudo yum install policycoreutils
```

## 1.30 OL08-00-010190 A sticky bit must be set on all OL 8 public directories to prevent unauthorized and unintended information transferred via shared system resources. (Manual)

Level: CAT II

Configure all world-writable directories to have the sticky bit set to prevent unauthorized
and unintended information transferred via shared system resources.
Set the sticky bit on all world-writable directories using the command, replace "[World-
Writable Directory]" with any directory path missing the sticky bit:

```text
$ sudo chmod 1777 [World-Writable Directory]
```

## 1.31 OL08-00-010200 OL 8 must be configured so that all network connections associated with SSH traffic terminate after becoming unresponsive. (Manual)

Level: CAT II

Note: This setting must be applied in conjunction with OL08-00-010201 to function
correctly.
Configure the SSH server to terminate a user session automatically after the SSH client
has become unresponsive.
Modify or append the following line in the "/etc/ssh/sshd_config" file:

```text
ClientAliveCountMax 1
```

For the changes to take effect, the SSH daemon must be restarted.

```text
$ sudo systemctl restart sshd.service
```

## 1.32 OL08-00-010201 OL 8 must be configured so that all network connections associated with SSH traffic are terminated after 10 minutes of becoming unresponsive. (Manual)

Level: CAT II

Note: This setting must be applied in conjunction with OL08-00-010200 to function
correctly.
Configure the SSH server to terminate a user session automatically after the SSH client
has been unresponsive for 10 minutes.
Modify or append the following lines in the "/etc/ssh/sshd_config" file to have a product
value of "600" or less:

```text
ClientAliveInterval 600
```

The SSH daemon must be restarted for changes to take effect.

```text
$ sudo systemctl restart sshd.service
```

## 1.33 OL08-00-010210 The OL 8 "/var/log/messages" file must have mode 0640 or less permissive. (Manual)

Level: CAT II

Change the permissions of the file "/var/log/messages" to "0640" by running the
following command:

```text
$ sudo chmod 0640 /var/log/messages
```

## 1.34 OL08-00-010220 The OL 8 "/var/log/messages" file must be owned by root. (Manual)

Level: CAT II

Change the owner of the file /var/log/messages to root by running the following
command:

```text
$ sudo chown root /var/log/messages
```

## 1.35 OL08-00-010230 The OL 8 "/var/log/messages" file must be group-owned by root. (Manual)

Level: CAT II

Change the group of the file "/var/log/messages" to "root" by running the following
command:

```text
$ sudo chgrp root /var/log/messages
```

## 1.36 OL08-00-010240 The OL 8 "/var/log" directory must have mode 0755 or less permissive. (Manual)

Level: CAT II

Change the permissions of the directory "/var/log" to "0755" by running the following
command:

```text
$ sudo chmod 0755 /var/log
```

## 1.37 OL08-00-010250 The OL 8 "/var/log" directory must be owned by root. (Manual)

Level: CAT II

Change the owner of the directory /var/log to root by running the following command:

```text
$ sudo chown root /var/log
```

## 1.38 OL08-00-010260 The OL 8 "/var/log" directory must be group-owned by root. (Manual)

Level: CAT II

Change the group of the directory "/var/log" to "root" by running the following command:

```text
$ sudo chgrp root /var/log
```

## 1.39 OL08-00-010287 The OL 8 SSH daemon must be configured to use system-wide crypto policies. (Manual)

Level: CAT II

Configure the OL 8 SSH daemon to use system-wide crypto policies by adding the
following line to /etc/sysconfig/sshd:

```text
# CRYPTO_POLICY=
```

A reboot is required for the changes to take effect.

## 1.40 OL08-00-010290 The OL 8 SSH server must be configured to use only Message Authentication Codes (MACs) employing FIPS 140-2 validated cryptographic hash algorithms. (Manual)

Level: CAT II

Configure the OL 8 SSH server to use only MACs employing FIPS 140-2 approved
algorithms:
Update the "/etc/crypto-policies/back-ends/opensshserver.config" file to include these
MACs employing FIPS 140-2 approved algorithms:

```text
-oMACS=hmac-sha2-512,hmac-sha2-256,hmac-sha2-512-etm@openssh.com,hmac-sha2-256-etm@openssh.com
```

A reboot is required for the changes to take effect.

## 1.41 OL08-00-010291 The OL 8 SSH server must be configured to use only ciphers employing FIPS 140-2 validated cryptographic algorithms. (Manual)

Level: CAT II

Configure the OL 8 SSH server to use only ciphers employing FIPS 140-2 approved
algorithms:
Update the "/etc/crypto-policies/back-ends/opensshserver.config" file to include these
ciphers employing FIPS 140-2-approved algorithms:

```text
CRYPTO_POLICY='-oCiphers=aes256-ctr,aes192-ctr,aes128-ctr,aes256-gcm@openssh.com,aes128-gcm@openssh.com'
```

A reboot is required for the changes to take effect.

## 1.42 OL08-00-010292 The OL 8 SSH server must be configured to use strong entropy. (Manual)

Level: CAT III

Configure the operating system SSH server to use strong entropy.
Add or modify the following line in the "/etc/sysconfig/sshd" file.

```text
SSH_USE_STRONG_RNG=32
```

The SSH service must be restarted for changes to take effect.

## 1.43 OL08-00-010293 The OL 8 operating system must implement DoD-approved encryption in the OpenSSL package. (Manual)

Level: CAT II

Configure the OL 8 OpenSSL library to use only ciphers employing FIPS 140-2
approved algorithms with the following command:

```text
$ sudo fips-mode-setup --enable
```

A reboot is required for the changes to take effect.

## 1.44 OL08-00-010294 The OL 8 operating system must implement DoD-approved TLS encryption in the OpenSSL package. (Manual)

Level: CAT II

Configure the OL 8 OpenSSL library to use only DoD-approved TLS encryption by
editing the following line in the "/etc/crypto-policies/back-ends/opensslcnf.config" file:
For versions prior to crypto-policies-20210617-1.gitc776d3e.el8.noarch:

```text
MinProtocol = TLSv1.2
```

For version crypto-policies-20210617-1.gitc776d3e.el8.noarch and newer:
• TLS.MinProtocol = TLSv1.2
• DTLS.MinProtocol = DTLSv1.2
A reboot is required for the changes to take effect.

## 1.45 OL08-00-010295 The OL 8 operating system must implement DoD-approved TLS encryption in the GnuTLS package. (Manual)

Level: CAT II

Configure the OL 8 GnuTLS library to use only DoD-approved encryption by adding the
following line to "/etc/crypto-policies/back-ends/gnutls.config":

```text
+VERS-ALL:-VERS-DTLS0.9:-VERS-SSL3.0:-VERS-TLS1.0:-VERS-TLS1.1:-VERS-DTLS1.0
```

A reboot is required for the changes to take effect.

## 1.46 OL08-00-010300 OL 8 system commands must have mode 755 or less permissive. (Manual)

Level: CAT II

Configure the system commands to be protected from unauthorized access.
Run the following command, replacing "[FILE]" with any system command with a mode
more permissive than "755".

```text
$ sudo chmod 755 [FILE]
```

## 1.47 OL08-00-010310 OL 8 system commands must be owned by root. (Manual)

Level: CAT II

Configure the system commands to be protected from unauthorized access.
Run the following command, replacing "[FILE]" with any system command file not
owned by "root".

```text
$ sudo chown root [FILE]
```

## 1.48 OL08-00-010320 OL 8 system commands must be group-owned by root or a system account. (Manual)

Level: CAT II

Configure the system commands to be protected from unauthorized access.
Run the following command, replacing "[FILE]" with any system command file not
group-owned by "root" or a required system account.

```text
$ sudo chgrp root [FILE]
```

## 1.49 OL08-00-010330 OL 8 library files must have mode 755 or less permissive. (Manual)

Level: CAT II

Configure the library files to be protected from unauthorized access. Run the following
command, replacing "[FILE]" with any library file with a mode more permissive than 755.

```text
$ sudo chmod 755 [FILE]
```

## 1.50 OL08-00-010331 OL 8 library directories must have mode 755 or less permissive. (Manual)

Level: CAT II

Configure the library directories to be protected from unauthorized access. Run the
following command, replacing "[DIRECTORY]" with any library directory with a mode
more permissive than 755.

```text
$ sudo chmod 755 [DIRECTORY]
```

## 1.51 OL08-00-010340 OL 8 library files must be owned by root. (Manual)

Level: CAT II

Configure the system-wide shared library files (/lib, /lib64, /usr/lib, and /usr/lib64) to be
protected from unauthorized access.
Run the following command, replacing "[FILE]" with any library file not owned by "root".

```text
$ sudo chown root [FILE]
```

## 1.52 OL08-00-010341 OL 8 library directories must be owned by root. (Manual)

Level: CAT II

Configure the system-wide shared library directories within (/lib, /lib64, /usr/lib and
/usr/lib64) to be protected from unauthorized access.
Run the following command, replacing "[DIRECTORY]" with any library directory not
owned by "root".

```text
$ sudo chown root [DIRECTORY]
```

## 1.53 OL08-00-010350 OL 8 library files must be group-owned by root. (Manual)

Level: CAT II

Configure the system-wide shared library files (/lib, /lib64, /usr/lib, and /usr/lib64) to be
protected from unauthorized access.
Run the following command, replacing "[FILE]" with any library file not group-owned by
"root".

```text
$ sudo chgrp root [FILE]
```

## 1.54 OL08-00-010351 OL 8 library directories must be group-owned by root or a system account. (Manual)

Level: CAT II

Configure the system-wide shared library directories (/lib, /lib64, /usr/lib and /usr/lib64)
to be protected from unauthorized access.
Run the following command, replacing "[DIRECTORY]" with any library directory not
group-owned by "root".

```text
$ sudo chgrp root [DIRECTORY]
```

## 1.55 OL08-00-010358 OL 8 must be configured to allow sending email notifications of unauthorized configuration changes to designated personnel. (Manual)

Level: CAT II

Install the "mailx" package on the system:

```text
$ sudo yum install mailx
```

## 1.56 OL08-00-010359 The OL 8 operating system must use a file integrity tool to verify correct operation of all security functions. (Manual)

Level: CAT II

Install AIDE, initialize it, and perform a manual check.
Install AIDE:

```text
$ sudo yum install aide
```

Initialize it:

```text
$ sudo /usr/sbin/aide --init
```

Example output:
Number of entries: 48623

```text
---------------------------------------------------
The attributes of the (uncompressed) database(s): ---------------------------------------------------/var/lib/aide/aide.db.new.gz
  SHA1     : LTAVQ8tFJthsrf4m9gfRpnf1vyc=
  SHA256   : NJ9+uzRQKSwmLQ8A6IpKNvYjVKGbhSjt
             BeJBVcmOVrI=
  SHA512   : 7d8I/F6A1b07E4ZuGeilZjefRgJJ/F20
             eC2xoag1OsOVpctt3Mi7Jjjf3vFW4xoY
             5mdS6/ImQpm0xtlTLOPeQQ==
End timestamp: 2022-10-20 10:50:52 -0700 (run time: 0m 46s)
```

The new database will need to be renamed to be read by AIDE:

```text
$ sudo mv /var/lib/aide/aide.db.new.gz /var/lib/aide/aide.db.gz
```

Perform a manual check:

```text
$ sudo /usr/sbin/aide --check
```

Example output:

```text
Start timestamp: 2022-10-20 11:03:16 -0700 (AIDE 0.16)
AIDE found differences between database and filesystem!!
...
Done.
```

## 1.57 OL08-00-010360 The OL 8 file integrity tool must notify the system administrator (SA) when changes to the baseline configuration or anomalies in the operation of any security functions are discovered within an organizationally defined frequency. (Manual)

Level: CAT II

Configure the file integrity tool to run automatically on the system at least weekly and to
notify designated personnel if baseline configurations are changed in an unauthorized
manner. The AIDE tool can be configured to email designated personnel with the use of
the cron system.
The following example output is generic. It will set cron to run AIDE daily and to send an
email at the completion of the analysis. The file path in the more command is
exemplary. Common paths include /etc/cron.d/, /etc/cron.daily/, /etc/cron.hourly/,
/etc/cron.weekly/, or /etc/cron.monthly/.

```text
$ sudo more /etc/cron.d/aide
#!/bin/bash
/usr/sbin/aide --check |/bin/mail -s "$HOSTNAME - Daily AIDE integrity check run" root@example_server_name.mil
```

Note: Per requirement OL08-00-010358, the "mailx" package must be installed on the
system to enable email functionality.

## 1.58 OL08-00-010370 YUM must be configured to prevent the installation of patches, service packs, device drivers, or OL 8 system components that have not been digitally signed using a certificate that is recognized and approved by the organization. (Manual)

Level: CAT I

Configure OL 8 to verify the signature of packages from a repository prior to install by
setting the following option in the "/etc/yum.repos.d/[your_repo_name].repo" file:

```text
gpgcheck=1
```

## 1.59 OL08-00-010371 OL 8 must prevent the installation of software, patches, service packs, device drivers, or operating system components of local packages without verification they have been digitally signed using a certificate that is issued by a Certificate Authority (CA) that is recognized and approved by the organization. (Manual)

Level: CAT I

Configure the operating system to remove all software components after updated
versions have been installed.
Set the "localpkg_gpgcheck" option to "True" in the "/etc/dnf/dnf.conf" file:

```text
localpkg_gpgcheck=True
```

## 1.60 OL08-00-010372 OL 8 must prevent the loading of a new kernel for later execution. (Manual)

Level: CAT II

Configure OL 8 to disable kernel image loading.
Add or edit the following line in a system configuration file in the "/etc/sysctl.d/"
directory:

```text
kernel.kexec_load_disabled = 1
```

Remove any configurations that conflict with the above from the following locations:

```text
/run/sysctl.d/*.conf
/usr/local/lib/sysctl.d/*.conf
/usr/lib/sysctl.d/*.conf
/lib/sysctl.d/*.conf
/etc/sysctl.conf
/etc/sysctl.d/*.conf
```

Load settings from all system configuration files with the following command:

```text
$ sudo sysctl --system
```

## 1.61 OL08-00-010373 OL 8 must enable kernel parameters to enforce Discretionary Access Control (DAC) on symlinks. (Manual)

Level: CAT II

Configure OL 8 to enable DAC on symlinks.
Add or edit the following line in a system configuration file in the "/etc/sysctl.d/"
directory:

```text
fs.protected_symlinks = 1
```

Remove any configurations that conflict with the above from the following locations:

```text
/run/sysctl.d/*.conf
/usr/local/lib/sysctl.d/*.conf
/usr/lib/sysctl.d/*.conf
/lib/sysctl.d/*.conf
/etc/sysctl.conf
/etc/sysctl.d/*.conf
```

Load settings from all system configuration files with the following command:

```text
$ sudo sysctl --system
```

## 1.62 OL08-00-010375 OL 8 must restrict access to the kernel message buffer. (Manual)

Level: CAT III

Configure OL 8 to restrict access to the kernel message buffer.
Add or edit the following line in a system configuration file in the "/etc/sysctl.d/"
directory:

```text
kernel.dmesg_restrict = 1
```

Remove any configurations that conflict with the above from the following locations:

```text
/run/sysctl.d/*.conf
/usr/local/lib/sysctl.d/*.conf
/usr/lib/sysctl.d/*.conf
/lib/sysctl.d/*.conf
/etc/sysctl.conf
/etc/sysctl.d/*.conf
```

Load settings from all system configuration files with the following command:

```text
$ sudo sysctl --system
```

## 1.63 OL08-00-010376 OL 8 must prevent kernel profiling by unprivileged users. (Manual)

Level: CAT III

Configure OL 8 to prevent kernel profiling by unprivileged users.
Add or edit the following line in a system configuration file in the "/etc/sysctl.d/"
directory:

```text
kernel.perf_event_paranoid = 2
```

Remove any configurations that conflict with the above from the following locations:

```text
/run/sysctl.d/*.conf
/usr/local/lib/sysctl.d/*.conf
/usr/lib/sysctl.d/*.conf
/lib/sysctl.d/*.conf
/etc/sysctl.conf
/etc/sysctl.d/*.conf
```

Load settings from all system configuration files with the following command:

```text
$ sudo sysctl --system
```

## 1.64 OL08-00-010374 OL 8 must enable kernel parameters to enforce Discretionary Access Control (DAC) on hardlinks. (Manual)

Level: CAT II

Configure OL 8 to enable DAC on hardlinks.
Add or edit the following line in a system configuration file in the "/etc/sysctl.d/"
directory:

```text
fs.protected_hardlinks = 1
```

Remove any configurations that conflict with the above from the following locations:

```text
/run/sysctl.d/*.conf
/usr/local/lib/sysctl.d/*.conf
/usr/lib/sysctl.d/*.conf
/lib/sysctl.d/*.conf
/etc/sysctl.conf
/etc/sysctl.d/*.conf
```

Load settings from all system configuration files with the following command:

```text
$ sudo sysctl --system
```

## 1.65 OL08-00-010379 OL 8 must specify the default "include" directory for the /etc/sudoers file. (Manual)

Level: CAT II

Configure the /etc/sudoers file to only include the /etc/sudoers.d directory.
Edit the /etc/sudoers file with the following command:

```text
$ sudo visudo
```

Add or modify the following line:
#includedir /etc/sudoers.d

## 1.66 OL08-00-010380 OL 8 must require users to provide a password for privilege escalation. (Manual)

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

## 1.67 OL08-00-010381 OL 8 must require users to reauthenticate for privilege escalation and changing roles. (Manual)

Level: CAT II

Remove any occurrence of "!authenticate" found in the "/etc/sudoers" file or files in the
"/etc/sudoers.d" directory.

## 1.68 OL08-00-010382 OL 8 must restrict privilege elevation to authorized personnel. (Manual)

Level: CAT II

Remove the following entries from the sudoers file:

```text
ALL     ALL=(ALL) ALL
ALL     ALL=(ALL:ALL) ALL
```

## 1.69 OL08-00-010383 OL 8 must use the invoking user's password for privilege escalation when using "sudo". (Manual)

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

## 1.70 OL08-00-010384 OL 8 must require reauthentication when using the "sudo" command. (Manual)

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

## 1.71 OL08-00-010385 The OL 8 operating system must not be configured to bypass password requirements for privilege escalation. (Manual)

Level: CAT II

Configure the operating system to require users to supply a password for privilege
escalation.
Check the configuration of the "/etc/ pam.d/sudo" file with the following command:

```text
$ sudo vi /etc/pam.d/sudo
```

Remove any occurrences of " pam_succeed_if " in the file.

## 1.72 OL08-00-010390 OL 8 must have the package required for multifactor authentication installed. (Manual)

Level: CAT III

Configure OL 8 to implement multifactor authentication by installing the required
package with the following command:

```text
$ sudo yum install  openssl-pkcs11
```

## 1.73 OL08-00-010400 OL 8 must implement certificate status checking for multifactor authentication. (Manual)

Level: CAT II

Configure OL 8 to implement certificate status checking for multifactor authentication.
Review the "/etc/sssd/sssd.conf" file to determine if the system is configured to prevent
OCSP or certificate verification.
Add the following line to the [sssd] section of the "/etc/sssd/sssd.conf" file:

```text
certificate_verification = ocsp_dgst=sha1
```

The "sssd" service must be restarted for the changes to take effect. To restart the "sssd"
service, run the following command:

```text
$ sudo systemctl restart sssd.service
```

## 1.74 OL08-00-010410 OL 8 must accept Personal Identity Verification (PIV) credentials. (Manual)

Level: CAT II

Configure OL 8 to accept PIV credentials.
Install the "opensc" package using the following command:

```text
$ sudo yum install opensc
```

## 1.75 OL08-00-010420 OL 8 must implement non-executable data to protect its memory from unauthorized code execution. (Manual)

Level: CAT II

Enable the NX bit execute protection in the system BIOS.

## 1.76 OL08-00-010421 OL 8 must clear the page allocator to prevent use-after-free attacks. (Manual)

Level: CAT II

Configure OL 8 to enable page poisoning with the following commands:

```text
$ sudo grubby --update-kernel=ALL --args="page_poison=1"
```

Add or modify the following line in "/etc/default/grub" to ensure the configuration
survives kernel updates:

```text
GRUB_CMDLINE_LINUX="page_poison=1"
```

## 1.77 OL08-00-010422 OL 8 must disable virtual syscalls. (Manual)

Level: CAT II

Document the use of vsyscalls with the ISSO as an operational requirement or disable
them with the following command:

```text
$ sudo grubby --update-kernel=ALL --args="vsyscall=none"
```

Add or modify the following line in "/etc/default/grub" to ensure the configuration
survives kernel updates:

```text
GRUB_CMDLINE_LINUX="vsyscall=none"
```

## 1.78 OL08-00-010423 OL 8 must clear memory when it is freed to prevent use-after-free attacks. (Manual)

Level: CAT II

Configure OL 8 to enable init_on_free with the following command:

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

## 1.79 OL08-00-010424 OL 8 must not let Meltdown and Spectre exploit critical vulnerabilities in modern processors. (Manual)

Level: CAT II

Determine the default kernel:

```text
$ sudo grubby --default-kernel
/boot/vmlinuz-5.4.17-2011.1.2.el8uek.x86_64
```

Using the default kernel, remove the argument that sets the Meltdown mitigations to
"off":

```text
$ sudo grubby --update-kernel=<path-to-default-kernel>  --remove-args=mitigations=off
```

Reboot the system for the change to take effect.

## 1.80 OL08-00-010430 OL 8 must implement address space layout randomization (ASLR) to protect its memory from unauthorized code execution. (Manual)

Level: CAT II

Configure OL 8 to implement virtual address space randomization.
Set the system to the required kernel parameter by adding the following line to
"/etc/sysctl.d/*.conf" (or modify the line to have the required value):

```text
kernel.randomize_va_space=2
```

Remove any configurations that conflict with the above from the following locations:

```text
/run/sysctl.d/*.conf
/usr/local/lib/sysctl.d/*.conf
/usr/lib/sysctl.d/*.conf
/lib/sysctl.d/*.conf
/etc/sysctl.conf
/etc/sysctl.d/*.conf
```

Issue the following command to make the changes take effect:

```text
$ sudo sysctl --system
```

## 1.81 OL08-00-010440 YUM must remove all software components after updated versions have been installed on OL 8. (Manual)

Level: CAT III

Configure OL 8 to remove all software components after updated versions have been
installed.
Set the "clean_requirements_on_remove" option to "True" in the "/etc/yum.conf" file:

```text
clean_requirements_on_remove=True
```

## 1.82 OL08-00-010450 OL 8 must enable the SELinux targeted policy. (Manual)

Level: CAT II

Configure OL 8 to verify correct operation of all security functions.
Set the "SELinuxtype" to the "targeted" policy by modifying the "/etc/selinux/config" file
to have the following line:

```text
SELINUXTYPE=targeted
```

A reboot is required for the changes to take effect.

## 1.83 OL08-00-010460 There must be no "shosts.equiv" files on the OL 8 operating system. (Manual)

Level: CAT I

Remove any found "shosts.equiv" files from the system.

```text
$ sudo rm /etc/ssh/shosts.equiv
```

## 1.84 OL08-00-010470 There must be no ".shosts" files on the OL 8 operating system. (Manual)

Level: CAT I

Remove any found ".shosts" files from the system.

```text
$ sudo rm /[path]/[to]/[file]/.shosts
```

## 1.85 OL08-00-010472 OL 8 must have the packages required to use the hardware random number generator entropy gatherer service. (Manual)

Level: CAT III

Install the packages required to enabled the hardware random number generator
entropy gatherer service with the following command:

```text
$ sudo yum install rng-tools
```

## 1.86 OL08-00-010473 OL 8 must enable the hardware random number generator entropy gatherer service. (Manual)

Level: CAT III

Start the rngd service and enable it with the following commands:

```text
$ sudo systemctl start rngd.service
$ sudo systemctl enable rngd.service
```

## 1.87 OL08-00-010480 The OL 8 SSH public host key files must have mode "0644" or less permissive. (Manual)

Level: CAT II

Change the mode of public host key files under "/etc/ssh" to "0644" with the following
command:

```text
$ sudo chmod 0644 /etc/ssh/*key.pub
```

The SSH daemon must be restarted for the changes to take effect. To restart the SSH
daemon, run the following command:

```text
$ sudo systemctl restart sshd.service
```

## 1.88 OL08-00-010490 The OL 8 SSH private host key files must have mode "0640" or less permissive. (Manual)

Level: CAT II

Configure the mode of SSH private host key files under "/etc/ssh" to "0640" with the
following command:

```text
$ sudo chmod 0640 /etc/ssh/ssh_host*key
```

The SSH daemon must be restarted for the changes to take effect. To restart the SSH
daemon, run the following command:

```text
$ sudo systemctl restart sshd.service
```

## 1.89 OL08-00-010500 The OL 8 SSH daemon must perform strict mode checking of home directory configuration files. (Manual)

Level: CAT II

Configure SSH to perform strict mode checking of home directory configuration files.
Uncomment the "StrictModes" keyword in "/etc/ssh/sshd_config" and set the value to
"yes":

```text
StrictModes yes
```

The SSH daemon must be restarted for the changes to take effect. To restart the SSH
daemon, run the following command:

```text
$ sudo systemctl restart sshd.service
```

## 1.90 OL08-00-010520 The OL 8 SSH daemon must not allow authentication using known host's authentication. (Manual)

Level: CAT II

Configure the SSH daemon to not allow authentication using known host’s
authentication.
Add the following line in "/etc/ssh/sshd_config", or uncomment the line and set the value
to "yes":

```text
IgnoreUserKnownHosts yes
```

The SSH daemon must be restarted for the changes to take effect. To restart the SSH
daemon, run the following command:

```text
$ sudo systemctl restart sshd.service
```

## 1.91 OL08-00-010521 The OL 8 SSH daemon must not allow Kerberos authentication, except to fulfill documented and validated mission requirements. (Manual)

Level: CAT II

Configure the SSH daemon to not allow Kerberos authentication.
Add the following line in "/etc/ssh/sshd_config", or uncomment the line and set the value
to "no":

```text
KerberosAuthentication no
```

The SSH daemon must be restarted for the changes to take effect. To restart the SSH
daemon, run the following command:

```text
$ sudo systemctl restart sshd.service
```

## 1.92 OL08-00-010522 The OL 8 SSH daemon must not allow GSSAPI authentication, except to fulfill documented and validated mission requirements. (Manual)

Level: CAT II

Configure the SSH daemon to not allow GSSAPI authentication.
Add the following line in "/etc/ssh/sshd_config", or uncomment the line and set the value
to "no":

```text
GSSAPIAuthentication no
```

The SSH daemon must be restarted for the changes to take effect. To restart the SSH
daemon, run the following command:

```text
$ sudo systemctl restart sshd.service
```

## 1.93 OL08-00-010540 OL 8 must use a separate file system for "/var". (Manual)

Level: CAT III

Migrate the "/var" path onto a separate file system.

## 1.94 OL08-00-010541 OL 8 must use a separate file system for "/var/log". (Manual)

Level: CAT III

Migrate the "/var/log" path onto a separate file system.

## 1.95 OL08-00-010542 OL 8 must use a separate file system for the system audit data path. (Manual)

Level: CAT III

Migrate the system audit data path onto a separate file system.

## 1.96 OL08-00-010543 OL 8 must use a separate file system for "/tmp". (Manual)

Level: CAT II

Migrate the "/tmp" directory onto a separate file system/partition.

## 1.97 OL08-00-010544 OL 8 must use a separate file system for /var/tmp. (Manual)

Level: CAT II

Migrate the "/var/tmp" path onto a separate file system.

## 1.98 OL08-00-010550 OL 8 must not permit direct logons to the root account using remote access via SSH. (Manual)

Level: CAT II

Configure OL 8 to stop users from logging on remotely as the "root" user via SSH.
Edit the appropriate "/etc/ssh/sshd_config" file to uncomment or add the line for the
"PermitRootLogin" keyword and set its value to "no":

```text
PermitRootLogin no
```

The SSH daemon must be restarted for the changes to take effect. To restart the SSH
daemon, run the following command:

```text
$ sudo systemctl restart sshd.service
```

## 1.99 OL08-00-010561 OL 8 must have the rsyslog service enabled and active. (Manual)

Level: CAT II

Start and enable the rsyslog service with the following commands:

```text
$ sudo systemctl start rsyslog.service
$ sudo systemctl enable rsyslog.service
```

## 1.100 OL08-00-010570 OL 8 must prevent files with the setuid and setgid bit set from being executed on file systems that contain user home directories. (Manual)

Level: CAT II

Configure "/etc/fstab" to use the "nosuid" option on file systems that contain user home
directories for interactive users.

## 1.101 OL08-00-010571 OL 8 must prevent files with the setuid and setgid bit set from being executed on the /boot directory. (Manual)

Level: CAT II

Configure the "/etc/fstab" to use the "nosuid" option on the /boot directory.

## 1.102 OL08-00-010572 OL 8 must prevent files with the setuid and setgid bit set from being executed on the /boot/efi directory. (Manual)

Level: CAT II

Configure the "/etc/fstab" to use the "nosuid" option on the /boot/efi directory.

## 1.103 OL08-00-010580 OL 8 must prevent special devices on non-root local partitions. (Manual)

Level: CAT II

Configure the "/etc/fstab" to use the "nodev" option on all non-root local partitions.

## 1.104 OL08-00-010590 OL 8 file systems that contain user home directories must not execute binary files. (Manual)

Level: CAT II

Configure the "/etc/fstab" to use the "noexec" option on file systems that contain user
home directories for interactive users.

## 1.105 OL08-00-010600 OL 8 file systems must not interpret character or block special devices from untrusted file systems. (Manual)

Level: CAT II

Configure the "/etc/fstab" to use the "nodev" option on file systems that are associated
with removable media.

## 1.106 OL08-00-010610 OL 8 file systems must not execute binary files on removable media. (Manual)

Level: CAT II

Configure the "/etc/fstab" to use the "noexec" option on file systems that are associated
with removable media.

## 1.107 OL08-00-010620 OL 8 must prevent files with the setuid and setgid bit set from being executed on file systems that are used with removable media. (Manual)

Level: CAT II

Configure the "/etc/fstab" to use the "nosuid" option on file systems that are associated
with removable media.

## 1.108 OL08-00-010630 OL 8 file systems must not execute binary files that are imported via Network File System (NFS). (Manual)

Level: CAT II

Configure the "/etc/fstab" to use the "noexec" option on file systems that are being
imported via NFS.

## 1.109 OL08-00-010640 OL 8 file systems must not interpret character or block special devices that are imported via NFS. (Manual)

Level: CAT II

Configure the "/etc/fstab" to use the "nodev" option on file systems that are being
imported via NFS.

## 1.110 OL08-00-010650 OL 8 must prevent files with the setuid and setgid bit set from being executed on file systems that are imported via Network File System (NFS). (Manual)

Level: CAT II

Configure the "/etc/fstab" to use the "nosuid" option on file systems that are being
imported via NFS.

## 1.111 OL08-00-010660 Local OL 8 initialization files must not execute world-writable programs. (Manual)

Level: CAT II

Set the mode on files being executed by the local initialization files with the following
command:

```text
$ sudo chmod 0755 <file>
```

## 1.112 OL08-00-010670 OL 8 must disable kernel dumps unless needed. (Manual)

Level: CAT II

If kernel core dumps are not required, disable the "kdump" service with the following
command:

```text
$ sudo systemctl disable kdump.service
```

If kernel core dumps are required, document the need with the ISSO.

## 1.113 OL08-00-010671 OL 8 must disable the "kernel.core_pattern". (Manual)

Level: CAT II

Configure OL 8 to disable storing core dumps by adding the following line to a file in the
"/etc/sysctl.d" directory:

```text
kernel.core_pattern = |/bin/false
```

Remove any configurations that conflict with the above from the following locations:

```text
/run/sysctl.d/*.conf
/usr/local/lib/sysctl.d/*.conf
/usr/lib/sysctl.d/*.conf
/lib/sysctl.d/*.conf
/etc/sysctl.conf
/etc/sysctl.d/*.conf
```

The system configuration files must be reloaded for the changes to take effect. To
reload the contents of the files, run the following command:

```text
$ sudo sysctl --system
```

## 1.114 OL08-00-010672 OL 8 must disable acquiring, saving, and processing core dumps. (Manual)

Level: CAT II

Configure the system to disable the "systemd-coredump.socket" with the following
commands:

```text
$ sudo systemctl disable --now systemd-coredump.socket
$ sudo systemctl mask systemd-coredump.socket
Created symlink /etc/systemd/system/systemd-coredump.socket -> /dev/null
```

## 1.115 OL08-00-010673 OL 8 must disable core dumps for all users. (Manual)

Level: CAT II

Configure OL 8 to disable core dumps for all users.
Add the following line to the top of "/etc/security/limits.conf" or in a ".conf" file defined in
"/etc/security/limits.d/":

```text
* hard core 0
```

## 1.116 OL08-00-010674 OL 8 must disable storing core dumps. (Manual)

Level: CAT II

Configure OL 8 to disable storing core dumps for all users.
Add or modify the following line in "/etc/systemd/coredump.conf":

```text
Storage=none
```

## 1.117 OL08-00-010675 OL 8 must disable core dump backtraces. (Manual)

Level: CAT II

Configure OL 8 to disable core dump backtraces.
Add or modify the following line in "/etc/systemd/coredump.conf":

```text
ProcessSizeMax=0
```

## 1.118 OL08-00-010680 For OL 8 systems using Domain Name Servers (DNS) resolution, at least two name servers must be configured. (Manual)

Level: CAT II

Configure OL 8 to use two or more name servers for DNS resolution.
By default, "NetworkManager" on OL 8 dynamically updates the "/etc/resolv.conf" file
with the DNS settings from active "NetworkManager" connection profiles. However, this
feature can be disabled to allow manual configurations.
If manually configuring DNS, edit the "/etc/resolv.conf" file to uncomment or add the two
or more "nameserver" option lines with the IP address of local authoritative name
servers.
If local host resolution is being performed, the "/etc/resolv.conf" file must be empty. An
empty "/etc/resolv.conf" file can be created as follows:

```text
$ sudo echo -n > /etc/resolv.conf
```

## 1.119 OL08-00-010690 Executable search paths within the initialization files of all local interactive OL 8 users must only contain paths that resolve to the system default or the user's home directory. (Manual)

Level: CAT II

Edit the local interactive user initialization files to change any PATH variable statements
that reference directories other than their home directory.
If a local interactive user requires path variables to reference a directory owned by the
application, it must be documented with the ISSO.

## 1.120 OL08-00-010700 All OL 8 world-writable directories must be owned by root, sys, bin, or an application user. (Manual)

Level: CAT II

Investigate any world-writable directories that are not owned by a system account and
then delete the files or assign them to an appropriate group.

## 1.121 OL08-00-010710 All OL 8 world-writable directories must be group-owned by root, sys, bin, or an application group. (Manual)

Level: CAT II

Investigate any world-writable directories that are not group-owned by a system account
and then delete the files or assign them to an appropriate group.

## 1.122 OL08-00-010720 All OL 8 local interactive users must have a home directory assigned in the "/etc/passwd" file. (Manual)

Level: CAT II

Assign home directories to all local interactive users on OL 8 that currently do not have
a home directory assigned.

## 1.123 OL08-00-010730 All OL 8 local interactive user home directories must have mode "0750" or less permissive. (Manual)

Level: CAT II

Change the mode of interactive users' home directories to "0750" using the following
command.
Note: The example will be for the user "smithj".

```text
$ sudo chmod 0750 /home/smithj
```

## 1.124 OL08-00-010731 All OL 8 local interactive user home directory files must have mode "0750" or less permissive. (Manual)

Level: CAT II

Set the mode on files and directories in the local interactive user home directory with the
following command:
Note: The example will be for the user smithj, who has a home directory of
"/home/smithj" and is a member of the users group.

```text
$ sudo chmod 0750 /home/smithj/<file or directory>
```

## 1.125 OL08-00-010740 All OL 8 local interactive user home directories must be group-owned by the home directory owner's primary group. (Manual)

Level: CAT II

Change the group owner of a local interactive user’s home directory to the group found
in "/etc/passwd" using the following command.
Note: The example will be for the user "smithj", who has a home directory of
"/home/smithj" and has a primary group of users.

```text
$ sudo chgrp users /home/smithj
```

## 1.126 OL08-00-010760 All OL 8 local interactive user accounts must be assigned a home directory upon creation. (Manual)

Level: CAT II

Configure OL 8 to assign home directories to all new local interactive users by setting
the "CREATE_HOME" parameter in "/etc/login.defs" to "yes" as follows.

```text
CREATE_HOME yes
```

## 1.127 OL08-00-010750 All OL 8 local interactive user home directories defined in the "/etc/passwd" file must exist. (Manual)

Level: CAT II

Create home directories to all local interactive users that currently do not have a home
directory assigned. Use the following commands to create the user home directory
assigned in "/etc/ passwd".
Note: The example will be for the user smithj, who has a home directory of
"/home/smithj", a UID of "smithj", and a Group Identifier (GID) of "users assigned" in
"/etc/passwd".

```text
$ sudo mkdir /home/smithj
$ sudo chown smithj /home/smithj
$ sudo chgrp users /home/smithj
$ sudo chmod 0750 /home/smithj
```

## 1.128 OL08-00-010741 OL 8 must be configured so that all files and directories contained in local interactive user home directories are group-owned by a group of which the home directory owner is a member. (Manual)

Level: CAT II

Change the group of a local interactive user's files and directories to a group that the
interactive user is a member. To change the group owner of a local interactive user's
files and directories, use the following command:
Note: The example will be for the user smithj, who has a home directory of
"/home/smithj" and is a member of the users group.

```text
$ sudo chgrp smithj /home/smithj/<file or directory>
```

## 1.129 OL08-00-010780 All OL 8 files and directories must have a valid owner. (Manual)

Level: CAT II

Either remove all files and directories from the system that do not have a valid user or
assign a valid user to all unowned files and directories on OL 8 with the "chown"
command:

```text
$ sudo chown <user> <file>
```

## 1.130 OL08-00-010790 All OL 8 files and directories must have a valid group owner. (Manual)

Level: CAT II

Either remove all files and directories from OL 8 that do not have a valid group, or
assign a valid group to all files and directories on the system with the "chgrp" command:

```text
$ sudo chgrp <group> <file>
```

## 1.131 OL08-00-010770 All OL 8 local initialization files must have mode "0740" or less permissive. (Manual)

Level: CAT II

Set the mode of the local initialization files to "0740" with the following command:
Note: The example will be for the smithj user, who has a home directory of
"/home/smithj".

```text
$ sudo chmod 0740 /home/smithj/.<INIT_FILE>
```

## 1.132 OL08-00-010820 Unattended or automatic logon via the OL 8 graphical user interface must not be allowed. (Manual)

Level: CAT I

Configure OL 8 to not allow an unattended or automatic logon to the system via a
graphical user interface.
Add or edit the line for the "AutomaticLoginEnable" parameter in the [daemon] section
of the "/etc/gdm/custom.conf" file to "false":

```text
[daemon]
AutomaticLoginEnable=false
```

## 1.133 OL08-00-010800 A separate OL 8 filesystem must be used for user home directories (such as "/home" or an equivalent). (Manual)

Level: CAT II

Migrate the "/home" directory onto a separate file system.

## 1.134 OL08-00-010830 OL 8 must not allow users to override SSH environment variables. (Manual)

Level: CAT I

Configure OL 8 to allow the SSH daemon to not allow unattended or automatic login to
the system.
Add or edit the following line in the "/etc/ssh/sshd_config" file:

```text
PermitUserEnvironment no
```

The SSH daemon must be restarted for the changes to take effect. To restart the SSH
daemon, run the following command:

```text
$ sudo systemctl restart sshd.service
```

## 1.135 OL08-00-020000 OL 8 temporary user accounts must be provisioned with an expiration time of 72 hours or less. (Manual)

Level: CAT II

If a temporary account must be created, configure the system to terminate the account
after a 72-hour time period with the following command to set an expiration date on it.
Substitute "system_account_name" with the account to be created.

```text
$ sudo chage -E `date -d "+3 days" +%Y-%m-%d` system_account_name
```

## 1.136 OL08-00-020010 OL 8 systems below version 8.2 must automatically lock an account when three unsuccessful logon attempts occur. (Manual)

Level: CAT II

Add/modify the appropriate sections of the "/etc/pam.d/system-auth" and
"/etc/pam.d/password-auth" files to match the following lines:

```text
auth required pam_faillock.so preauth dir=/var/log/faillock silent audit deny=3 even_deny_root fail_interval=900 unlock_time=0
auth required pam_faillock.so authfail dir=/var/log/faillock unlock_time=0 account required pam_faillock.so
```

The "sssd" service must be restarted for the changes to take effect. To restart the "sssd"
service, run the following command:

```text
$ sudo systemctl restart sssd.service
```

## 1.137 OL08-00-020011 OL 8 systems, versions 8.2 and above, must automatically lock an account when three unsuccessful logon attempts occur. (Manual)

Level: CAT II

Configure OL 8 to lock an account when three unsuccessful logon attempts occur.
Add/modify the "/etc/security/faillock.conf" file to match the following line:

```text
deny = 3
```

## 1.138 OL08-00-020012 OL 8 systems below version 8.2 must automatically lock an account when three unsuccessful logon attempts occur during a 15-minute time period. (Manual)

Level: CAT II

Configure the operating system to lock an account when three unsuccessful logon
attempts occur in 15 minutes.
Add/modify the appropriate sections of the "/etc/pam.d/system-auth" and
"/etc/pam.d/password-auth" files to match the following lines:

```text
auth required pam_faillock.so preauth dir=/var/log/faillock silent audit deny=3 even_deny_root fail_interval=900 unlock_time=0
auth required pam_faillock.so authfail dir=/var/log/faillock unlock_time=0 account required pam_faillock.so
```

The "sssd" service must be restarted for the changes to take effect. To restart the "sssd"
service, run the following command:

```text
$ sudo systemctl restart sssd.service
```

## 1.139 OL08-00-020013 OL 8 systems, versions 8.2 and above, must automatically lock an account when three unsuccessful logon attempts occur during a 15-minute time period. (Manual)

Level: CAT II

Configure OL 8 to lock an account when three unsuccessful logon attempts occur.
Add/modify the "/etc/security/faillock.conf" file to match the following line:

```text
fail_interval = 900
```

## 1.140 OL08-00-020014 OL 8 systems below version 8.2 must automatically lock an account until the locked account is released by an administrator when three unsuccessful logon attempts occur during a 15-minute time period. (Manual)

Level: CAT II

Configure the operating system to lock an account until released by an administrator
when three unsuccessful logon attempts occur in 15 minutes.
Add/modify the appropriate sections of the "/etc/pam.d/system-auth" and
"/etc/pam.d/password-auth" files to match the following lines:

```text
auth required pam_faillock.so preauth dir=/var/log/faillock silent audit deny=3 even_deny_root fail_interval=900 unlock_time=0
auth required pam_faillock.so authfail dir=/var/log/faillock unlock_time=0 account required pam_faillock.so
```

The "sssd" service must be restarted for the changes to take effect. To restart the "sssd"
service, run the following command:

```text
$ sudo systemctl restart sssd.service
```

## 1.141 OL08-00-020015 OL 8 systems, versions 8.2 and above, must automatically lock an account until the locked account is released by an administrator when three unsuccessful logon attempts occur during a 15-minute time period. (Manual)

Level: CAT II

Configure OL 8 to lock an account until released by an administrator when three
unsuccessful logon attempts occur in 15 minutes.
Add/modify the "/etc/security/faillock.conf" file to match the following line:

```text
unlock_time = 0
```

## 1.142 OL08-00-020016 OL 8 systems below version 8.2 must ensure account lockouts persist. (Manual)

Level: CAT II

Configure the operating system maintain the contents of the faillock directory after a
reboot.
Add/modify the appropriate sections of the "/etc/pam.d/system-auth" and
"/etc/pam.d/password-auth" files to match the following lines.
Note: Using the default faillock directory of "/var/run/faillock" will result in the contents
being cleared in the event of a reboot.

```text
auth required pam_faillock.so preauth dir=/var/log/faillock silent audit deny=3 even_deny_root fail_interval=900 unlock_time=0
auth required pam_faillock.so authfail dir=/var/log/faillock unlock_time=0 account required pam_faillock.so
```

The "sssd" service must be restarted for the changes to take effect. To restart the "sssd"
service, run the following command:

```text
$ sudo systemctl restart sssd.service
```

## 1.143 OL08-00-020017 OL 8 systems, versions 8.2 and above, must ensure account lockouts persist. (Manual)

Level: CAT II

Configure OL 8 to maintain the contents of the faillock directory after a reboot.
Add/modify the "/etc/security/faillock.conf" file to match the following line:

```text
dir = /var/log/faillock
```

## 1.144 OL08-00-020018 OL 8 systems below version 8.2 must prevent system messages from being presented when three unsuccessful logon attempts occur. (Manual)

Level: CAT II

Configure the operating system to prevent informative messages from being presented
at logon attempts.
Add/modify the appropriate sections of the "/etc/pam.d/system-auth" and
"/etc/pam.d/password-auth" files to match the following lines:

```text
auth required pam_faillock.so preauth dir=/var/log/faillock silent audit deny=3 even_deny_root fail_interval=900 unlock_time=0
auth required pam_faillock.so authfail dir=/var/log/faillock unlock_time=0 account required pam_faillock.so
```

The "sssd" service must be restarted for the changes to take effect. To restart the "sssd"
service, run the following command:

```text
$ sudo systemctl restart sssd.service
```

## 1.145 OL08-00-020019 OL 8 systems, versions 8.2 and above, must prevent system messages from being presented when three unsuccessful logon attempts occur. (Manual)

Level: CAT II

Configure the operating system to prevent informative messages from being presented
at logon attempts.
Add/modify the "/etc/security/faillock.conf" file to match the following line:

```text
silent
```

## 1.146 OL08-00-020020 OL 8 systems below version 8.2 must log user name information when unsuccessful logon attempts occur. (Manual)

Level: CAT II

Configure the operating system to log user name information when unsuccessful logon
attempts occur.
Add/modify the appropriate sections of the "/etc/pam.d/system-auth" and
"/etc/pam.d/password-auth" files to match the following lines:

```text
auth required pam_faillock.so preauth dir=/var/log/faillock silent audit deny=3 even_deny_root fail_interval=900 unlock_time=0
auth required pam_faillock.so authfail dir=/var/log/faillock unlock_time=0 account required pam_faillock.so
```

The "sssd" service must be restarted for the changes to take effect. To restart the "sssd"
service, run the following command:

```text
$ sudo systemctl restart sssd.service
```

## 1.147 OL08-00-020021 OL 8 systems, versions 8.2 and above, must log user name information when unsuccessful logon attempts occur. (Manual)

Level: CAT II

Configure the operating system to log user name information when unsuccessful logon
attempts occur.
Add/modify the "/etc/security/faillock.conf" file to match the following line:

```text
audit
```

## 1.148 OL08-00-020022 OL 8 systems below version 8.2 must include root when automatically locking an account until the locked account is released by an administrator when three unsuccessful logon attempts occur during a 15-minute time period. (Manual)

Level: CAT II

Configure the operating system to include root when locking an account after three
unsuccessful logon attempts occur in 15 minutes.
Add/modify the appropriate sections of the "/etc/pam.d/system-auth" and
"/etc/pam.d/password-auth" files to match the following lines:

```text
auth required pam_faillock.so preauth dir=/var/log/faillock silent audit deny=3 even_deny_root fail_interval=900 unlock_time=0
auth required pam_faillock.so authfail dir=/var/log/faillock unlock_time=0 account required pam_faillock.so
```

The "sssd" service must be restarted for the changes to take effect. To restart the "sssd"
service, run the following command:

```text
$ sudo systemctl restart sssd.service
```

## 1.149 OL08-00-020023 OL 8 systems, versions 8.2 and above, must include root when automatically locking an account until the locked account is released by an administrator when three unsuccessful logon attempts occur during a 15-minute time period. (Manual)

Level: CAT II

Configure the operating system to include root when locking an account after three
unsuccessful logon attempts occur in 15 minutes.
Add/modify the "/etc/security/faillock.conf" file to match the following line:

```text
even_deny_root
```

## 1.150 OL08-00-020024 OL 8 must limit the number of concurrent sessions to 10 for all accounts and/or account types. (Manual)

Level: CAT III

Configure OL 8 to limit the number of concurrent sessions to 10 for all accounts and/or
account types.
Add the following line to the top of "/etc/security/limits.conf" or in a ".conf" file defined in
"/etc/security/limits.d/":

```text
* hard maxlogins 10
```

## 1.151 OL08-00-020025 OL 8 must configure the use of the pam_faillock.so module in the /etc/pam.d/system-auth file. (Manual)

Level: CAT II

Configure the operating system to include the use of the pam_faillock.so module in the
/etc/pam.d/system-auth file.
Add/Modify the appropriate sections of the "/etc/pam.d/system-auth" file to match the
following lines:
Note: The "preauth" line must be listed before pam_unix.so.

```text
auth required pam_faillock.so preauth
auth required pam_faillock.so authfail
account required pam_faillock.so
```

## 1.152 OL08-00-020026 OL 8 must configure the use of the pam_faillock.so module in the /etc/pam.d/password-auth file. (Manual)

Level: CAT II

Configure the operating system to include the use of the pam_faillock.so module in the
/etc/pam.d/password-auth file.
Add/Modify the appropriate sections of the "/etc/pam.d/password-auth" file to match the
following lines:
Note: The "preauth" line must be listed before pam_unix.so.

```text
auth required pam_faillock.so preauth
auth required pam_faillock.so authfail
account required pam_faillock.so
```

## 1.153 OL08-00-020027 OL 8 systems, versions 8.2 and above, must configure SELinux context type to allow the use of a non-default faillock tally directory. (Manual)

Level: CAT II

Configure OL 8 to allow the use of a non-default faillock tally directory while SELinux
enforces a targeted policy.
Create a non-default faillock tally directory (if it does not already exist) with the following
example:

```text
$ sudo mkdir /var/log/faillock
```

Update the /etc/selinux/targeted/contexts/files/file_contexts.local with "faillog_t" context
type for the non-default faillock tally directory with the following command:

```text
$ sudo semanage fcontext -a -t faillog_t "/var/log/faillock(/.*)?"
```

Next, update the context type of the non-default faillock directory/subdirectories and
files with the following command:

```text
$ sudo restorecon -R -v /var/log/faillock
```

## 1.154 OL08-00-020028 OL 8 systems below version 8.2 must configure SELinux context type to allow the use of a non-default faillock tally directory. (Manual)

Level: CAT II

Configure OL 8 to allow the use of a non-default faillock tally directory while SELinux
enforces a targeted policy.
Update the /etc/selinux/targeted/contexts/files/file_contexts.local with "faillog_t" context
type for the non-default faillock tally directory with the following command:

```text
$ sudo semanage fcontext -a -t faillog_t "/var/log/faillock(/.*)?"
```

Next, update the context type of the non-default faillock directory/subdirectories and
files with the following command:

```text
$ sudo restorecon -R -v /var/log/faillock
```

## 1.155 OL08-00-020030 OL 8 must enable a user session lock until that user reestablishes access using established identification and authentication procedures for graphical user sessions. (Manual)

Level: CAT II

Configure OL 8 to enable a user's session lock until that user reestablishes access
using established identification and authentication procedures.
Create a database to contain the system-wide screensaver settings (if it does not
already exist) with the following example:

```text
$ sudo vi /etc/dconf/db/local.d/00-screensaver
```

Edit the "[org/gnome/desktop/screensaver]" section of the database file and add or
update the following lines:

```text
# Set this to true to lock the screen when the screensaver activates
lock-enabled=true
```

Update the system databases:

```text
$ sudo dconf update
```

## 1.156 OL08-00-020031 OL 8 must initiate a session lock for graphical user interfaces when the screensaver is activated. (Manual)

Level: CAT II

Configure the operating system to initiate a session lock for graphical user interfaces
when a screensaver is activated.
Create a database to contain the system-wide screensaver settings (if it does not
already exist) with the following command:
Note: The example below is using the database "local" for the system, so if the system
is using another database in "/etc/dconf/profile/user", the file should be created under
the appropriate subdirectory.

```text
$ sudo touch /etc/dconf/db/local.d/00-screensaver [org/gnome/desktop/screensaver]
lock-delay=uint32 5
```

The "uint32" must be included along with the integer key values as shown.
Update the system databases:

```text
$ sudo dconf update
```

## 1.157 OL08-00-020032 OL 8 must disable the user list at logon for graphical user interfaces. (Manual)

Level: CAT II

Configure the operating system to disable the user list at logon for graphical user
interfaces.
Create a database to contain the system-wide screensaver settings (if it does not
already exist) with the following command:
Note: The example below is using the database "local" for the system, so if the system
is using another database in "/etc/dconf/profile/user", the file should be created under
the appropriate subdirectory.

```text
$ sudo touch /etc/dconf/db/local.d/02-login-screen
[org/gnome/login-screen]
disable-user-list=true
```

Update the system databases:

```text
$ sudo dconf update
```

## 1.158 OL08-00-020035 OL 8 must terminate idle user sessions. (Manual)

Level: CAT II

Configure OL 8 to log out idle sessions by editing the /etc/systemd/logind.conf file with
the following line:

```text
StopIdleSessionSec=900
```

The "logind" service must be restarted for the changes to take effect. To restart the
"logind" service, run the following command:

```text
$ sudo systemctl restart systemd-logind
```

## 1.159 OL08-00-020043 OL 8 must enable a user session lock until that user reestablishes access using established identification and authentication procedures for command line sessions. (Manual)

Level: CAT II

Install the "vlock" package, if it is not already installed, by running the following
command:

```text
$ sudo yum install kbd.x86_64
```

## 1.160 OL08-00-020050 OL 8 must be able to initiate directly a session lock for all connection types using smartcard when the smartcard is removed. (Manual)

Level: CAT II

Configure OL 8 to enable a user's session lock until that user reestablishes access
using established identification and authentication procedures.
Select/create an "authselect" profile and incorporate the "with-smartcard-lock-on-
removal" feature as in the following example:

```text
$ sudo authselect select sssd with-smartcard with-smartcard-lock-on-removal
```

Alternatively, the "dconf" settings can be edited in the "/etc/dconf/db/*" location.
Edit or add the "[org/gnome/settings-daemon/peripherals/smartcard]" section of the
database file and add or update the following line:

```text
removal-action='lock-screen'
```

Update the system databases:

```text
$ sudo dconf update
```

## 1.161 OL08-00-020060 OL 8 must automatically lock graphical user sessions after 15 minutes of inactivity. (Manual)

Level: CAT II

Configure OL 8 to initiate a screensaver after a 15-minute period of inactivity for
graphical user interfaces.
Create a database to contain the system-wide screensaver settings (if it does not
already exist) with the following command:

```text
$ sudo touch /etc/dconf/db/local.d/00-screensaver
```

Edit "/etc/dconf/db/local.d/00-screensaver" and add or update the following lines:

```text
[org/gnome/desktop/session]
# Set the lock time out to 900 seconds before the session is considered idle idle-delay=uint32 900
```

Update the system databases:

```text
$ sudo dconf update
```

## 1.162 OL08-00-020080 OL 8 must prevent a user from overriding the session lock-delay setting for the graphical user interface. (Manual)

Level: CAT II

Configure OL 8 to prevent a user from overriding settings for graphical user interfaces.
Create a database to contain the system-wide screensaver settings (if it does not
already exist) with the following command.
Note: The example below is using the database "local" for the system, so if the system
is using another database in "/etc/dconf/profile/user", the file should be created under
the appropriate subdirectory.

```text
$ sudo touch /etc/dconf/db/local.d/locks/session
```

Add the following setting to prevent non-privileged users from modifying it:

```text
/org/gnome/desktop/screensaver/lock-delay
```

## 1.163 OL08-00-020081 OL 8 must prevent a user from overriding the session idle-delay setting for the graphical user interface. (Manual)

Level: CAT II

Configure OL 8 to prevent a user from overriding settings for graphical user interfaces.
Create a database to contain the system-wide screensaver settings (if it does not
already exist) with the following command.
Note: The example below is using the database "local" for the system, so if the system
is using another database in "/etc/dconf/profile/user", the file should be created under
the appropriate subdirectory.

```text
$ sudo touch /etc/dconf/db/local.d/locks/session
```

Add the following setting to prevent non-privileged users from modifying it:

```text
/org/gnome/desktop/screensaver/idle-delay
```

## 1.164 OL08-00-020082 OL 8 must prevent a user from overriding the session lock-enabled setting for the graphical user interface. (Manual)

Level: CAT II

Configure OL 8 to prevent a user from overriding settings for graphical user interfaces.
Create a database to contain the system-wide screensaver settings (if it does not
already exist) with the following command.
Note: The example below is using the database "local" for the system, so if the system
is using another database in "/etc/dconf/profile/user", the file should be created under
the appropriate subdirectory.

```text
$ sudo touch /etc/dconf/db/local.d/locks/session
```

Add the following setting to prevent non-privileged users from modifying it:

```text
/org/gnome/desktop/screensaver/lock-enabled
```

## 1.165 OL08-00-020090 OL 8 must map the authenticated identity to the user or group account for PKI-based authentication. (Manual)

Level: CAT II

Configure OL 8 to map the authenticated identity to the user or group account by adding
or modifying the "certmap" section of the "/etc/sssd/sssd.conf" file based on the
following example:

```text
[certmap/testing.test/rule_name]
matchrule =<SAN>.*EDIPI@mil
maprule = (userCertificate;binary={cert!bin})
domains = testing.test
```

The "sssd" service must be restarted for the changes to take effect. To restart the "sssd"
service, run the following command:

```text
$ sudo systemctl restart sssd.service
```

## 1.166 OL08-00-020100 OL 8 must ensure the password complexity module is enabled in the password-auth file. (Manual)

Level: CAT II

Configure the operating system to use "pwquality" to enforce password complexity
rules.
Add the following line to the "/etc/pam.d/password-auth" file (or modify the line to have
the required value):

```text
password requisite pam_pwquality.so
```

## 1.167 OL08-00-020101 OL 8 must ensure the password complexity module is enabled in the system-auth file. (Manual)

Level: CAT II

Configure the operating system to use "pwquality" to enforce password complexity
rules.
Add the following line to the "/etc/pam.d/system-auth" file (or modify the line to have the
required value):

```text
password requisite pam_pwquality.so
```

## 1.168 OL08-00-020102 OL 8 systems below version 8.4 must ensure the password complexity module in the system-auth file is configured for three retries or less. (Manual)

Level: CAT II

Configure the operating system to limit the "pwquality" retry option to 3.
Add the following line to the "/etc/pam.d/system-auth" file (or modify the line to have the
required value):

```text
password requisite pam_pwquality.so retry=3
```

## 1.169 OL08-00-020103 OL 8 systems below version 8.4 must ensure the password complexity module in the password-auth file is configured for three retries or less. (Manual)

Level: CAT II

Configure the operating system to limit the "pwquality" retry option to 3.
Add the following line to the "/etc/pam.d/password-auth" file (or modify the line to have
the required value):

```text
password requisite pam_pwquality.so retry=3
```

## 1.170 OL08-00-020104 OL 8 systems, version 8.4 and above, must ensure the password complexity module is configured for three retries or less. (Manual)

Level: CAT II

Configure the operating system to limit the "pwquality" retry option to 3.
Add the following line to the "/etc/security/pwquality.conf" file(or modify the line to have
the required value):

```text
retry = 3
```

Remove any configurations that conflict with the above value.

## 1.171 OL08-00-020110 OL 8 must enforce password complexity by requiring that at least one uppercase character be used. (Manual)

Level: CAT III

Configure OL 8 to enforce password complexity by requiring that at least one uppercase
character be used by setting the "ucredit" option.
Add or update the following line in the "/etc/security/pwquality.conf" file or a
configuration file in the "/etc/security/pwquality.conf.d/" directory:

```text
ucredit = -1
```

Remove any configurations that conflict with the above value.

## 1.172 OL08-00-020120 OL 8 must enforce password complexity by requiring that at least one lowercase character be used. (Manual)

Level: CAT III

Configure OL 8 to enforce password complexity by requiring that at least one lowercase
character be used by setting the "lcredit" option.
Add or update the following line in the "/etc/security/pwquality.conf" file or a
configuration file in the "/etc/security/pwquality.conf.d/" directory:

```text
lcredit = -1
```

Remove any configurations that conflict with the above value.

## 1.173 OL08-00-020130 OL 8 must enforce password complexity by requiring that at least one numeric character be used. (Manual)

Level: CAT III

Configure OL 8 to enforce password complexity by requiring that at least one numeric
character be used by setting the "dcredit" option.
Add or update the following line in the "/etc/security/pwquality.conf" file or a
configuration file in the "/etc/security/pwquality.conf.d/" directory:

```text
dcredit = -1
```

Remove any configurations that conflict with the above value.

## 1.174 OL08-00-020140 OL 8 must require the maximum number of repeating characters of the same character class be limited to four when passwords are changed. (Manual)

Level: CAT II

Configure OL 8 to require the change of the number of repeating characters of the same
character class when passwords are changed by setting the "maxclassrepeat" option.
Add or update the following line in the "/etc/security/pwquality.conf" file or a
configuration file in the "/etc/security/pwquality.conf.d/" directory:

```text
maxclassrepeat = 4
```

Remove any configurations that conflict with the above value.

## 1.175 OL08-00-020150 OL 8 must require the maximum number of repeating characters be limited to three when passwords are changed. (Manual)

Level: CAT II

Configure OL 8 to require the change of the number of repeating consecutive
characters when passwords are changed by setting the "maxrepeat" option.
Add or update the following line in the "/etc/security/pwquality.conf" file or a
configuration file in the "/etc/security/pwquality.conf.d/" directory:

```text
maxrepeat = 3
```

Remove any configurations that conflict with the above value.

## 1.176 OL08-00-020160 OL 8 must require the change of at least four character classes when passwords are changed. (Manual)

Level: CAT II

Configure OL 8 to require the change of at least four character classes when passwords
are changed by setting the "minclass" option.
Add or update the following line in the "/etc/security/pwquality.conf" file or a
configuration file in the "/etc/security/pwquality.conf.d/" directory:

```text
minclass = 4
```

Remove any configurations that conflict with the above value.

## 1.177 OL08-00-020170 OL 8 must require the change of at least eight characters when passwords are changed. (Manual)

Level: CAT III

Configure OL 8 to require the change of at least eight of the total number of characters
when passwords are changed by setting the "difok" option.
Add or update the following line in the "/etc/security/pwquality.conf" file or a
configuration file in the "/etc/security/pwquality.conf.d/" directory:

```text
difok = 8
```

Remove any configurations that conflict with the above value.

## 1.178 OL08-00-020180 OL 8 passwords for new users or password changes must have a 24 hours/one day minimum password lifetime restriction in "/etc/shadow". (Manual)

Level: CAT II

Configure non-compliant accounts to enforce a 24 hours/one day minimum password
lifetime:

```text
$ sudo chage -m 1 [user]
```

## 1.179 OL08-00-020190 OL 8 passwords for new users or password changes must have a 24 hours/one day minimum password lifetime restriction in "/etc/login.defs". (Manual)

Level: CAT II

Configure OL 8 to enforce 24 hours/one day as the minimum password lifetime.
Add the following line in "/etc/login.defs" (or modify the line to have the required value):

```text
PASS_MIN_DAYS 1
```

## 1.180 OL08-00-020200 OL 8 user account passwords must have a 60-day maximum password lifetime restriction. (Manual)

Level: CAT II

Configure OL 8 to enforce a 60-day maximum password lifetime.
Add or modify the following line in the "/etc/login.defs" file:

```text
PASS_MAX_DAYS 60
```

## 1.181 OL08-00-020210 OL 8 user account passwords must be configured so that existing passwords are restricted to a 60-day maximum lifetime. (Manual)

Level: CAT II

Configure non-compliant accounts to enforce a 60-day maximum password lifetime
restriction.

```text
$ sudo chage -M 60 [user]
```

## 1.182 OL08-00-020230 OL 8 passwords must have a minimum of 15 characters. (Manual)

Level: CAT II

Configure OL 8 to enforce a minimum 15-character password length.
Add or update the following line in the "/etc/security/pwquality.conf" file or a
configuration file in the "/etc/security/pwquality.conf.d/" directory:

```text
minlen = 15
```

Remove any configurations that conflict with the above value.

## 1.183 OL08-00-020231 OL 8 passwords for new users must have a minimum of 15 characters. (Manual)

Level: CAT II

Configure operating system to enforce a minimum 15-character password length for
new user accounts.
Add or modify the following line in the "/etc/login.defs" file:

```text
PASS_MIN_LEN 15
```

## 1.184 OL08-00-020240 OL 8 duplicate User IDs (UIDs) must not exist for interactive users. (Manual)

Level: CAT II

Edit the file "/etc/passwd" and provide each interactive user account that has a duplicate
UID with a unique UID.

## 1.185 OL08-00-020250 OL 8 must implement multifactor authentication for access to interactive accounts. (Manual)

Level: CAT II

Configure OL 8 to use multifactor authentication for local access to accounts.
Add or update the "pam_cert_auth" setting in the "/etc/sssd/sssd.conf" file to match the
following line:

```text
[pam]
pam_cert_auth = True
```

Add or update "pam_sss.so" with "try_cert_auth" or "require_cert_auth" in the
"/etc/pam.d/system-auth" and "/etc/pam.d/smartcard-auth" files based on the following
examples:

```text
 /etc/pam.d/smartcard-auth:auth sufficient pam_sss.so try_cert_auth
 /etc/pam.d/system-auth:auth [success=done authinfo_unavail=ignore ignore=ignore default=die] pam_sss.so try_cert_auth
```

The "sssd" service must be restarted for the changes to take effect. To restart the "sssd"
service, run the following command:

```text
$ sudo systemctl restart sssd.service
```

## 1.186 OL08-00-020260 The OL 8 system-auth file must disable access to the system for account identifiers (individuals, groups, roles, and devices) with 35 days of inactivity. (Manual)

Level: CAT II

Configure OL 8 to disable access to the system for account identifiers with 35 days of
inactivity.
Add/Modify the following line to "/etc/pam.d/system-auth" above the "pam_unix.so"
statement:

```text
auth      required      pam_lastlog.so inactive=35
```

Note: The DOD recommendation is 35 days, but a lower value is acceptable.

## 1.187 OL08-00-020261 The OL 8 password-auth file must disable access to the system for account identifiers (individuals, groups, roles, and devices) with 35 days of inactivity. (Manual)

Level: CAT II

Configure OL 8 to disable access to the system for account identifiers with 35 days of
inactivity.
Add/Modify the following line to "/etc/pam.d/password-auth" above the "pam_unix.so"
statement:

```text
auth      required      pam_lastlog.so inactive=35
```

Note: The DOD recommendation is 35 days, but a lower value is acceptable.

## 1.188 OL08-00-020262 The OL 8 lastlog command must have a mode of "0750" or less permissive. (Manual)

Level: CAT II

Configure the mode of the "lastlog" command for OL 8 to "0750" with the following
command:

```text
$ sudo chmod 0750 /usr/bin/lastlog
```

## 1.189 OL08-00-020263 The OL 8 lastlog command must be owned by root. (Manual)

Level: CAT II

Configure the "lastlog" command for OL 8 to be owned by root with the following
command:

```text
$ sudo chown root /usr/bin/lastlog
```

## 1.190 OL08-00-020264 The OL 8 lastlog command must be group-owned by root. (Manual)

Level: CAT II

Configure the "lastlog" command for OL 8 to be group-owned by root with the following
command:

```text
$ sudo chgrp root /usr/bin/lastlog
```

## 1.191 OL08-00-020270 OL 8 must automatically expire temporary accounts within 72 hours. (Manual)

Level: CAT II

Configure the operating system to expire temporary accounts after 72 hours with the
following command:

```text
$ sudo chage -E $(date -d +3days +%Y-%m-%d) <temporary_account_name>
```

## 1.192 OL08-00-020280 All OL 8 passwords must contain at least one special character. (Manual)

Level: CAT III

Configure OL 8 to enforce password complexity by requiring that at least one special
character be used by setting the "ocredit" option.
Add or update the following line in the "/etc/security/pwquality.conf" file or a
configuration file in the "/etc/security/pwquality.conf.d/" directory:

```text
ocredit = -1
```

Remove any configurations that conflict with the above value.

## 1.193 OL08-00-020290 OL 8 must prohibit the use of cached authentications after one day. (Manual)

Level: CAT II

Configure the SSSD to prohibit the use of cached authentications after one day.
Add or change the following line in "/etc/sssd/sssd.conf" just below the line "[pam]".

```text
offline_credentials_expiration = 1
```

## 1.194 OL08-00-020300 OL 8 must prevent the use of dictionary words for passwords. (Manual)

Level: CAT II

Configure OL 8 to prevent the use of dictionary words for passwords.
Add or update the following line in the "/etc/security/pwquality.conf" file or a
configuration file in the "/etc/security/pwquality.conf.d/" directory:

```text
dictcheck=1
```

Remove any configurations that conflict with the above value.

## 1.195 OL08-00-020310 OL 8 must enforce a delay of at least four seconds between logon prompts following a failed logon attempt. (Manual)

Level: CAT II

Configure OL 8 to enforce a delay of at least four seconds between logon prompts
following a failed console logon attempt.
Modify the "/etc/login.defs" file to set the "FAIL_DELAY" parameter to "4" or greater:

```text
FAIL_DELAY 4
```

## 1.196 OL08-00-020320 OL 8 must not have unnecessary accounts. (Manual)

Level: CAT II

Configure the system so all accounts on the system are assigned to an active system,
application, or user account.
Remove accounts that do not support approved system activities or that allow for a
normal user to perform administrative-level actions.
Document all authorized accounts on the system.

## 1.197 OL08-00-020330 OL 8 must not allow accounts configured with blank or null passwords. (Manual)

Level: CAT I

Edit the following line in "etc/ssh/sshd_config" to prevent logons with empty passwords.
PermitEmptyPasswords no
The SSH daemon must be restarted for the changes to take effect. To restart the SSH
daemon, run the following command:

```text
$ sudo systemctl restart sshd.service
```

## 1.198 OL08-00-020331 OL 8 must not allow blank or null passwords in the system-auth file. (Manual)

Level: CAT I

Remove any instances of the "nullok" option in the "/etc/pam.d/system-auth" file to
prevent logons with empty passwords.
Note: Manual changes to the listed file may be overwritten by the "authselect" program.

## 1.199 OL08-00-020332 OL 8 must not allow blank or null passwords in the password-auth file. (Manual)

Level: CAT I

Remove any instances of the "nullok" option in the "/etc/pam.d/password-auth" file to
prevent logons with empty passwords.
Note: Manual changes to the listed file may be overwritten by the "authselect" program.

## 1.200 OL08-00-020340 OL 8 must display the date and time of the last successful account logon upon logon. (Manual)

Level: CAT III

Configure OL 8 to provide users with feedback on when account accesses last occurred
by setting the required configuration options in "/etc/pam.d/postlogin".
Add the following line to the top of "/etc/pam.d/postlogin":

```text
session required pam_lastlog.so showfailed
```

## 1.201 OL08-00-020350 OL 8 must display the date and time of the last successful account logon upon an SSH logon. (Manual)

Level: CAT II

Configure SSH to provide users with feedback on when account accesses last occurred
by setting the required configuration options in "/etc/pam.d/sshd" or in the "sshd_config"
file used by the system ("/etc/ssh/sshd_config" will be used in the example). Note that
this file may be named differently or be in a different location if using a version of SSH
that is provided by a third-party vendor.
Modify the "PrintLastLog" line in "/etc/ssh/sshd_config" to match the following:

```text
PrintLastLog yes
```

The SSH service must be restarted for changes to "sshd_config" to take effect.

## 1.202 OL08-00-020351 OL 8 default permissions must be defined in such a way that all authenticated users can read and modify only their own files. (Manual)

Level: CAT II

Configure OL 8 to define the default permissions for all authenticated users in such a
way that the user can read and modify only their own files.
Edit the "UMASK" parameter in the "/etc/login.defs" file to match the example below:

```text
UMASK 077
```

## 1.203 OL08-00-020352 OL 8 must set the umask value to 077 for all local interactive user accounts. (Manual)

Level: CAT II

Remove the umask statement from all local interactive user's initialization files.
If the account is for an application, the requirement for a umask less restrictive than
"077" can be documented with the Information System Security Officer, but the user
agreement for access to the account must specify that the local interactive user must
log on to their account first and then switch the user to the application account with the
correct option to gain the account's environment variables.

## 1.204 OL08-00-020353 OL 8 must define default permissions for logon and non-logon shells. (Manual)

Level: CAT II

Configure the operating system to define default permissions for all authenticated users
in such a way that the user can only read and modify their own files.
Add or edit the lines for the "UMASK" parameter in the "/etc/bashrc", "etc/csh.cshrc",
and "/etc/profile" files to "077":

```text
UMASK 077
```

## 1.205 OL08-00-030000 The OL 8 audit system must be configured to audit the execution of privileged functions and prevent all software from executing at higher privilege levels than users executing the software. (Manual)

Level: CAT II

Configure OL 8 to audit the execution of the "execve" system call.
Add or update the following file system rules to "/etc/audit/rules.d/audit.rules":

```text
-a always,exit -F arch=b32 -S execve -C uid!=euid -F key=execpriv
-a always,exit -F arch=b64 -S execve -C uid!=euid -F key=execpriv
-a always,exit -F arch=b32 -S execve -C gid!=egid -F key=execpriv
-a always,exit -F arch=b64 -S execve -C gid!=egid -F key=execpriv
```

The audit daemon must be restarted for the changes to take effect. To restart the audit
daemon, run the following command:

```text
$ sudo service auditd restart
```

## 1.206 OL08-00-030010 Cron logging must be implemented in OL 8. (Manual)

Level: CAT II

Configure "rsyslog" to log all cron messages by adding or updating the following line to
"/etc/rsyslog.conf" or a configuration file in the "/etc/rsyslog.d/" directory:

```text
cron.* /var/log/cron
```

The rsyslog daemon must be restarted for the changes to take effect:

```text
$ sudo systemctl restart rsyslog.service
```

## 1.207 OL08-00-030020 The OL 8 System Administrator (SA) and Information System Security Officer (ISSO) (at a minimum) must be alerted of an audit processing failure event. (Manual)

Level: CAT II

Configure the "auditd" service to notify the SA and ISSO in the event of an audit
processing failure.
Edit the following line in "/etc/audit/auditd.conf" to ensure that administrators are notified
via email for those situations:

```text
action_mail_acct = root
```

## 1.208 OL08-00-030030 The OL 8 Information System Security Officer (ISSO) and System Administrator (SA) (at a minimum) must have mail aliases to be notified of an audit processing failure. (Manual)

Level: CAT II

Configure OL 8 to notify administrators in the event of an audit processing failure.
Add/update the following line in "/etc/aliases":

```text
postmaster: root
```

## 1.209 OL08-00-030040 The OL 8 System must take appropriate action when an audit processing failure occurs. (Manual)

Level: CAT II

Configure OL 8 to shut down by default upon audit failure (unless availability is an
overriding concern).
Add or update the following line ("disk_error_action" can be set to "SYSLOG" or
"SINGLE" depending on configuration) in the "/etc/audit/auditd.conf" file:

```text
disk_error_action = HALT
```

If availability has been determined to be more important, and this decision is
documented with the ISSO, configure OL 8 to notify system administration staff and
ISSO staff in the event of an audit processing failure by setting the "disk_error_action"
to "SYSLOG".

## 1.210 OL08-00-030060 The OL 8 audit system must take appropriate action when the audit storage volume is full. (Manual)

Level: CAT II

Configure OL 8 to shut down by default upon audit failure (unless availability is an
overriding concern).
Add or update the following line ("disk_full_action" can be set to "SYSLOG" or
"SINGLE" depending on configuration) in the "/etc/audit/auditd.conf" file:

```text
disk_full_action = HALT
```

If availability has been determined to be more important, and this decision is
documented with the ISSO, configure OL 8 to notify system administration staff and
ISSO staff in the event of an audit processing failure by setting the "disk_full_action" to
"SYSLOG".

## 1.211 OL08-00-030061 The OL 8 audit system must audit local events. (Manual)

Level: CAT II

Configure OL 8 to audit local events on the system.
Add or update the following line in "/etc/audit/auditd.conf" file:

```text
local_events = yes
```

## 1.212 OL08-00-030062 OL 8 must label all offloaded audit logs before sending them to the central log server. (Manual)

Level: CAT II

Edit the "/etc/audit/auditd.conf" file and add or update the "name_format" option:

```text
name_format = hostname
```

The audit daemon must be restarted for changes to take effect.

## 1.213 OL08-00-030063 OL 8 must resolve audit information before writing to disk. (Manual)

Level: CAT II

Configure OL 8 to resolve audit information before writing to disk by adding the following
line to the "/etc/audit/auditd.conf" file and add or update the "log_format" option:

```text
log_format = ENRICHED
```

The audit daemon must be restarted for changes to take effect.

## 1.214 OL08-00-030070 OL 8 audit logs must have a mode of "0600" or less permissive to prevent unauthorized read access. (Manual)

Level: CAT II

Configure the audit log to be protected from unauthorized read access by setting the
correct permissive mode with the following command:

```text
$ sudo chmod 0600 [audit_log_file]
```

Replace "[audit_log_file]" to the correct audit log path. By default, this location is
"/var/log/audit/audit.log".

## 1.215 OL08-00-030080 OL 8 audit logs must be owned by root to prevent unauthorized read access. (Manual)

Level: CAT II

Configure the audit log to be protected from unauthorized read access by setting the
correct owner as "root" with the following command:

```text
$ sudo chown root [audit_log_file]
```

Replace "[audit_log_file]" to the correct audit log path. By default, this location is
"/var/log/audit/audit.log".

## 1.216 OL08-00-030090 OL 8 audit logs must be group-owned by root to prevent unauthorized read access. (Manual)

Level: CAT II

Configure the audit log to be protected from unauthorized read access by setting the
correct group-owner as "root" with the following command:

```text
$ sudo chgrp root [audit_log_file]
```

Replace "[audit_log_file]" to the correct audit log path. By default, this location is
"/var/log/audit/audit.log".

## 1.217 OL08-00-030100 The OL 8 audit log directory must be owned by root to prevent unauthorized read access. (Manual)

Level: CAT II

Configure the audit log to be protected from unauthorized read access by setting the
correct owner as "root" with the following command:

```text
$ sudo chown root [audit_log_directory]
```

Replace "[audit_log_directory]" with the correct audit log directory path. By default, this
location is usually "/var/log/audit".

## 1.218 OL08-00-030110 The OL 8 audit log directory must be group-owned by root to prevent unauthorized read access. (Manual)

Level: CAT II

Configure the audit log to be protected from unauthorized read access by setting the
correct group-owner as "root" with the following command:

```text
$ sudo chgrp root [audit_log_directory]
```

Replace "[audit_log_directory]" with the correct audit log directory path. By default, this
location is usually "/var/log/audit".

## 1.219 OL08-00-030120 The OL 8 audit log directory must have a mode of 0700 or less permissive to prevent unauthorized read access. (Manual)

Level: CAT II

Configure the audit log directory to be protected from unauthorized read access by
setting the correct permissive mode with the following command:

```text
$ sudo chmod 0700 [audit_log_directory]
```

Replace "[audit_log_directory]" to the correct audit log directory path. By default, this
location is "/var/log/audit".

## 1.220 OL08-00-030121 The OL 8 audit system must protect auditing rules from unauthorized change. (Manual)

Level: CAT II

Configure the audit system to set the audit rules to be immutable by adding the
following line to "/etc/audit/rules.d/audit.rules":

```text
-e 2
```

Note: Once set, the system must be rebooted for auditing to be changed. It is
recommended to add this option as the last step in securing the system.

## 1.221 OL08-00-030122 The OL 8 audit system must protect logon UIDs from unauthorized change. (Manual)

Level: CAT II

Configure the audit system to set the logon UIDs to be immutable by adding the
following line to "/etc/audit/rules.d/audit.rules":

```text
--loginuid-immutable
```

## 1.222 OL08-00-030130 OL 8 must generate audit records for all account creation events that affect "/etc/shadow". (Manual)

Level: CAT II

Configure OL 8 to generate audit records for all account creations events that affect
"/etc/shadow".
Add or update the following file system rule to "/etc/audit/rules.d/audit.rules":

```text
-w /etc/shadow -p wa -k identity
```

The audit daemon must be restarted for the changes to take effect. To restart the audit
daemon, run the following command:

```text
$ sudo service auditd restart
```

## 1.223 OL08-00-030140 OL 8 must generate audit records for all account creation events that affect "/etc/security/opasswd". (Manual)

Level: CAT II

Configure OL 8 to generate audit records for all account creations events that affect
"/etc/security/opasswd".
Add or update the following file system rule to "/etc/audit/rules.d/audit.rules":

```text
-w /etc/security/opasswd -p wa -k identity
```

The audit daemon must be restarted for the changes to take effect. To restart the audit
daemon, run the following command:

```text
$ sudo service auditd restart
```

## 1.224 OL08-00-030150 OL 8 must generate audit records for all account creation events that affect "/etc/passwd". (Manual)

Level: CAT II

Configure OL 8 to generate audit records for all account creations events that affect
"/etc/passwd".
Add or update the following file system rule to "/etc/audit/rules.d/audit.rules":

```text
-w /etc/passwd -p wa -k identity
```

The audit daemon must be restarted for the changes to take effect. To restart the audit
daemon, run the following command:

```text
$ sudo service auditd restart
```

## 1.225 OL08-00-030160 OL 8 must generate audit records for all account creation events that affect "/etc/gshadow". (Manual)

Level: CAT II

Configure OL 8 to generate audit records for all account creations events that affect
"/etc/gshadow".
Add or update the following file system rule to "/etc/audit/rules.d/audit.rules":

```text
-w /etc/gshadow -p wa -k identity
```

The audit daemon must be restarted for the changes to take effect. To restart the audit
daemon, run the following command:

```text
$ sudo service auditd restart
```

## 1.226 OL08-00-030170 OL 8 must generate audit records for all account creation events that affect "/etc/group". (Manual)

Level: CAT II

Configure OL 8 to generate audit records for all account creations events that affect
"/etc/group".
Add or update the following file system rule to "/etc/audit/rules.d/audit.rules":

```text
-w /etc/group -p wa -k identity
```

The audit daemon must be restarted for the changes to take effect. To restart the audit
daemon, run the following command:

```text
$ sudo service auditd restart
```

## 1.227 OL08-00-030171 OL 8 must generate audit records for all account creations, modifications, disabling, and termination events that affect "/etc/sudoers". (Manual)

Level: CAT II

Configure OL 8 to generate audit records for all account creations, modifications,
disabling, and termination events that affect "/etc/sudoers".
Add or update the following file system rule to "/etc/audit/rules.d/audit.rules":

```text
-w /etc/sudoers -p wa -k identity
```

The audit daemon must be restarted for the changes to take effect.

```text
$ sudo service auditd restart
```

## 1.228 OL08-00-030172 OL 8 must generate audit records for all account creations, modifications, disabling, and termination events that affect "/etc/sudoers.d/". (Manual)

Level: CAT II

Configure OL 8 to generate audit records for all account creations, modifications,
disabling, and termination events that affect "/etc/sudoers.d/".
Add or update the following file system rule to "/etc/audit/rules.d/audit.rules":

```text
-w /etc/sudoers.d/ -p wa -k identity
```

The audit daemon must be restarted for the changes to take effect.

```text
$ sudo service auditd restart
```

## 1.229 OL08-00-030180 The OL 8 audit package must be installed. (Manual)

Level: CAT II

Configure the audit service to produce audit records containing the information needed
to establish when (date and time) an event occurred.
Install the audit service (if the audit service is not already installed) with the following
command:

```text
$ sudo yum install audit
```

## 1.230 OL08-00-030181 OL 8 audit records must contain information to establish what type of events occurred, the source of events, where events occurred, and the outcome of events. (Manual)

Level: CAT II

Configure the audit service to produce audit records containing the information needed
to establish when (date and time) an event occurred with the following commands:

```text
$ sudo systemctl enable auditd.service
$ sudo systemctl start auditd.service
```

## 1.231 OL08-00-030190 OL 8 must generate audit records for any use of the "su" command. (Manual)

Level: CAT II

Configure OL 8 to generate audit records for any use of the "su" command by adding or
updating the following rule in "/etc/audit/rules.d/audit.rules":

```text
-a always,exit -F path=/usr/bin/su -F perm=x -F auid>=1000 -F auid!=unset -k privileged-priv_change
```

The audit daemon must be restarted for the changes to take effect. To restart the audit
daemon, run the following command:

```text
$ sudo service auditd restart
```

## 1.232 OL08-00-030200 The OL 8 audit system must be configured to audit any use of the "setxattr", "fsetxattr", "lsetxattr", "removexattr", "fremovexattr", and "lremovexattr" system calls. (Manual)

Level: CAT II

Configure OL 8 to audit the execution of the "setxattr", "fsetxattr", "lsetxattr",
"removexattr", "fremovexattr", and "lremovexattr" system calls by adding or updating the
following lines to "/etc/audit/rules.d/audit.rules":

```text
-a always,exit -F arch=b32 -S setxattr,fsetxattr,lsetxattr,removexattr,fremovexattr,lremovexattr -F
auid>=1000 -F auid!=unset -k perm_mod
-a always,exit -F arch=b64 -S setxattr,fsetxattr,lsetxattr,removexattr,fremovexattr,lremovexattr -F
auid>=1000 -F auid!=unset -k perm_mod
-a always,exit -F arch=b32 -S setxattr,fsetxattr,lsetxattr,removexattr,fremovexattr,lremovexattr -F auid=0 -k perm_mod
-a always,exit -F arch=b64 -S setxattr,fsetxattr,lsetxattr,removexattr,fremovexattr,lremovexattr -F auid=0 -k perm_mod
```

The audit daemon must be restarted for the changes to take effect. To restart the audit
daemon, run the following command:

```text
$ sudo service auditd restart
```

## 1.233 OL08-00-030250 OL 8 must generate audit records for any use of the "chage" command. (Manual)

Level: CAT II

Configure the audit system to generate an audit event for any use of the "chage"
command by adding or updating the following rule in the "/etc/audit/rules.d/audit.rules"
file:

```text
-a always,exit -F path=/usr/bin/chage -F perm=x -F auid>=1000 -F auid!=unset -k privileged-chage
```

The audit daemon must be restarted for the changes to take effect. To restart the audit
daemon, run the following command:

```text
$ sudo service auditd restart
```

## 1.234 OL08-00-030260 OL 8 must generate audit records for any uses of the "chcon" command. (Manual)

Level: CAT II

Configure the audit system to generate an audit event for any use of the "chcon"
command by adding or updating the following rule in the "/etc/audit/rules.d/audit.rules"
file:

```text
-a always,exit -F path=/usr/bin/chcon -F perm=x -F auid>=1000 -F auid!=unset -k perm_chng
```

The audit daemon must be restarted for the changes to take effect. To restart the audit
daemon, run the following command:

```text
$ sudo service auditd restart
```

## 1.235 OL08-00-030280 OL 8 must generate audit records for any use of the "ssh-agent" command. (Manual)

Level: CAT II

Configure the audit system to generate an audit event for any use of the "ssh-agent"
command by adding or updating the following rule in the "/etc/audit/rules.d/audit.rules"
file:

```text
-a always,exit -F path=/usr/bin/ssh-agent -F perm=x -F auid>=1000 -F auid!=unset -k privileged-ssh
```

The audit daemon must be restarted for the changes to take effect. To restart the audit
daemon, run the following command:

```text
$ sudo service auditd restart
```

## 1.236 OL08-00-030290 OL 8 must generate audit records for any use of the "passwd" command. (Manual)

Level: CAT II

Configure the audit system to generate an audit event for any use of the "passwd"
command by adding or updating the following rule in the "/etc/audit/rules.d/audit.rules"
file:

```text
-a always,exit -F path=/usr/bin/passwd -F perm=x -F auid>=1000 -F auid!=unset -k privileged-passwd
```

The audit daemon must be restarted for the changes to take effect. To restart the audit
daemon, run the following command:

```text
$ sudo service auditd restart
```

## 1.237 OL08-00-030300 OL 8 must generate audit records for any use of the "mount" command. (Manual)

Level: CAT II

Configure the audit system to generate an audit event for any use of the "mount"
command by adding or updating the following rules in the "/etc/audit/rules.d/audit.rules"
file:

```text
-a always,exit -F path=/usr/bin/mount -F perm=x -F auid>=1000 -F auid!=unset -k privileged-mount
```

The audit daemon must be restarted for the changes to take effect. To restart the audit
daemon, run the following command:

```text
$ sudo service auditd restart
```

## 1.238 OL08-00-030301 OL 8 must generate audit records for any use of the "umount" command. (Manual)

Level: CAT II

Configure the audit system to generate an audit event for any use of the "umount"
command by adding or updating the following rules in the "/etc/audit/rules.d/audit.rules"
file:

```text
-a always,exit -F path=/usr/bin/umount -F perm=x -F auid>=1000 -F auid!=unset -k privileged-mount
```

The audit daemon must be restarted for the changes to take effect. To restart the audit
daemon, run the following command:

```text
$ sudo service auditd restart
```

## 1.239 OL08-00-030302 OL 8 must generate audit records for any use of the "mount" syscall. (Manual)

Level: CAT II

Configure the audit system to generate an audit event for any use of the "mount" syscall
by adding or updating the following rules in the "/etc/audit/rules.d/audit.rules" file:

```text
-a always,exit -F arch=b32 -S mount -F auid>=1000 -F auid!=unset -k privileged-mount
-a always,exit -F arch=b64 -S mount -F auid>=1000 -F auid!=unset -k privileged-mount
```

The audit daemon must be restarted for the changes to take effect. To restart the audit
daemon, run the following command:

```text
$ sudo service auditd restart
```

## 1.240 OL08-00-030310 OL 8 must generate audit records for any use of the "unix_update" command. (Manual)

Level: CAT II

Configure the audit system to generate an audit event for any use of the "unix_update"
command by adding or updating the following rule in the "/etc/audit/rules.d/audit.rules"
file:

```text
-a always,exit -F path=/usr/sbin/unix_update -F perm=x -F auid>=1000 -F auid!=unset -k privileged-unix-update
```

The audit daemon must be restarted for the changes to take effect. To restart the audit
daemon, run the following command:

```text
$ sudo service auditd restart
```

## 1.241 OL08-00-030311 OL 8 must generate audit records for any use of the "postdrop" command. (Manual)

Level: CAT II

Configure the audit system to generate an audit event for any use of the "postdrop"
command by adding or updating the following rule in the "/etc/audit/rules.d/audit.rules"
file:

```text
-a always,exit -F path=/usr/sbin/postdrop -F perm=x -F auid>=1000 -F auid!=unset -k privileged-unix-update
```

The audit daemon must be restarted for the changes to take effect. To restart the audit
daemon, run the following command:

```text
$ sudo service auditd restart
```

## 1.242 OL08-00-030312 OL 8 must generate audit records for any use of the "postqueue" command. (Manual)

Level: CAT II

Configure the audit system to generate an audit event for any use of the "postqueue"
command by adding or updating the following rule in the "/etc/audit/rules.d/audit.rules"
file:

```text
-a always,exit -F path=/usr/sbin/postqueue -F perm=x -F auid>=1000 -F auid!=unset -k privileged-unix-update
```

The audit daemon must be restarted for the changes to take effect. To restart the audit
daemon, run the following command:

```text
$ sudo service auditd restart
```

## 1.243 OL08-00-030313 OL 8 must generate audit records for any use of the "semanage" command. (Manual)

Level: CAT II

Configure OL 8 to audit the execution of the "semanage" command by adding or
updating the following lines to "/etc/audit/rules.d/audit.rules":

```text
a always,exit -F path=/usr/sbin/semanage -F perm=x -F auid>=1000 -F auid!=unset -k privileged-unix-update
```

The audit daemon must be restarted for the changes to take effect. To restart the audit
daemon, run the following command:

```text
$ sudo service auditd restart
```

## 1.244 OL08-00-030314 OL 8 must generate audit records for any use of the "setfiles" command. (Manual)

Level: CAT II

Configure OL 8 to audit the execution of the "setfiles" command by adding or updating
the following lines to "/etc/audit/rules.d/audit.rules":

```text
-a always,exit -F path=/usr/sbin/setfiles -F perm=x -F auid>=1000 -F auid!=unset -k privileged-unix-update
```

The audit daemon must be restarted for the changes to take effect. To restart the audit
daemon, run the following command:

```text
$ sudo service auditd restart
```

## 1.245 OL08-00-030315 OL 8 must generate audit records for any use of the "userhelper" command. (Manual)

Level: CAT II

Configure OL 8 to audit the execution of the "userhelper" command by adding or
updating the following lines to "/etc/audit/rules.d/audit.rules":

```text
-a always,exit -F path=/usr/sbin/userhelper -F perm=x -F auid>=1000 -F auid!=unset -k privileged-unix-update
```

The audit daemon must be restarted for the changes to take effect. To restart the audit
daemon, run the following command:

```text
$ sudo service auditd restart
```

## 1.246 OL08-00-030316 OL 8 must generate audit records for any use of the "setsebool" command. (Manual)

Level: CAT II

Configure OL 8 to audit the execution of the "setsebool" command by adding or
updating the following lines to "/etc/audit/rules.d/audit.rules":

```text
-a always,exit -F path=/usr/sbin/setsebool -F perm=x -F auid>=1000 -F auid!=unset -k privileged-unix-update
```

The audit daemon must be restarted for the changes to take effect. To restart the audit
daemon, run the following command:

```text
$ sudo service auditd restart
```

## 1.247 OL08-00-030317 OL 8 must generate audit records for any use of the "unix_chkpwd" command. (Manual)

Level: CAT II

Configure OL 8 to audit the execution of the "unix_chkpwd" command by adding or
updating the following lines to "/etc/audit/rules.d/audit.rules":

```text
-a always,exit -F path=/usr/sbin/unix_chkpwd -F perm=x -F auid>=1000 -F auid!=unset -k privileged-unix-update
```

The audit daemon must be restarted for the changes to take effect. To restart the audit
daemon, run the following command:

```text
$ sudo service auditd restart
```

## 1.248 OL08-00-030320 OL 8 must generate audit records for any use of the "ssh-keysign" command. (Manual)

Level: CAT II

Configure the audit system to generate an audit event for any use of "ssh-keysign" by
adding or updating the following rule in the "/etc/audit/rules.d/audit.rules" file:

```text
-a always,exit -F path=/usr/libexec/openssh/ssh-keysign -F perm=x -F
auid>=1000 -F auid!=unset -k privileged-ssh
```

The audit daemon must be restarted for the changes to take effect. To restart the audit
daemon, run the following command:

```text
$ sudo service auditd restart
```

## 1.249 OL08-00-030330 OL 8 must generate audit records for any use of the "setfacl" command. (Manual)

Level: CAT II

Configure the audit system to generate an audit event for any use of the "setfacl"
command by adding or updating the following rule in the "/etc/audit/rules.d/audit.rules"
file:

```text
-a always,exit -F path=/usr/bin/setfacl -F perm=x -F auid>=1000 -F auid!=unset -k perm_chng
```

The audit daemon must be restarted for the changes to take effect. To restart the audit
daemon, run the following command:

```text
$ sudo service auditd restart
```

## 1.250 OL08-00-030340 OL 8 must generate audit records for any use of the "pam_timestamp_check" command. (Manual)

Level: CAT II

Configure the audit system to generate an audit event for any use of the
"pam_timestamp_check" command by adding or updating the following rule in the
"/etc/audit/rules.d/audit.rules" file:

```text
-a always,exit -F path=/usr/sbin/pam_timestamp_check -F perm=x -F auid>=1000 -F auid!=unset -k privileged-pam_timestamp_check
```

The audit daemon must be restarted for the changes to take effect. To restart the audit
daemon, run the following command:

```text
$ sudo service auditd restart
```

## 1.251 OL08-00-030350 OL 8 must generate audit records for any use of the "newgrp" command. (Manual)

Level: CAT II

Configure the audit system to generate an audit event for any use of the "newgrp"
command by adding or updating the following rule in the "/etc/audit/rules.d/audit.rules"
file:

```text
-a always,exit -F path=/usr/bin/newgrp -F perm=x -F auid>=1000 -F auid!=unset -k priv_cmd
```

The audit daemon must be restarted for the changes to take effect. To restart the audit
daemon, run the following command:

```text
$ sudo service auditd restart
```

## 1.252 OL08-00-030360 OL 8 must generate audit records for any use of the "init_module" and "finit_module" system calls. (Manual)

Level: CAT II

Configure the audit system to generate an audit event for any use of the "init_module"
and "finit_module" system calls by adding or updating the following rules in the
"/etc/audit/rules.d/audit.rules" file:

```text
-a always,exit -F arch=b32 -S init_module,finit_module -F auid>=1000 -F auid!=unset -k module_chng
-a always,exit -F arch=b64 -S init_module,finit_module -F auid>=1000 -F auid!=unset -k module_chng
```

The audit daemon must be restarted for the changes to take effect. To restart the audit
daemon, run the following command:

```text
$ sudo service auditd restart
```

## 1.253 OL08-00-030361 OL 8 must generate audit records for any use of the "rename", "unlink", "rmdir", "renameat", and "unlinkat" system calls. (Manual)

Level: CAT II

Configure OL 8 to generate audit records for any use of the "rename", "unlink", "rmdir",
"renameat", and "unlinkat" system calls by adding or updating the following lines to
"/etc/audit/rules.d/audit.rules":

```text
-a always,exit -F arch=b32 -S rename,unlink,rmdir,renameat,unlinkat -F
auid>=1000 -F auid!=unset -k delete
-a always,exit -F arch=b64 -S rename,unlink,rmdir,renameat,unlinkat -F
auid>=1000 -F auid!=unset -k delete
```

The audit daemon must be restarted for the changes to take effect. To restart the audit
daemon, run the following command:

```text
$ sudo service auditd restart
```

## 1.254 OL08-00-030370 OL 8 must generate audit records for any use of the "gpasswd" command. (Manual)

Level: CAT II

Configure the audit system to generate an audit event for any use of the "gpasswd"
command by adding or updating the following rule in the "/etc/audit/rules.d/audit.rules"
file:

```text
-a always,exit -F path=/usr/bin/gpasswd -F perm=x -F auid>=1000 -F auid!=unset -k privileged-gpasswd
```

The audit daemon must be restarted for the changes to take effect. To restart the audit
daemon, run the following command:

```text
$ sudo service auditd restart
```

## 1.255 OL08-00-030390 OL 8 must generate audit records for any use of the delete_module syscall. (Manual)

Level: CAT II

Configure the audit system to generate an audit event for any use of the
"delete_module" syscall by adding or updating the following rules in the
"/etc/audit/rules.d/audit.rules" file:

```text
-a always,exit -F arch=b32 -S delete_module -F auid>=1000 -F auid!=unset -k module_chng
-a always,exit -F arch=b64 -S delete_module -F auid>=1000 -F auid!=unset -k module_chng
```

The audit daemon must be restarted for the changes to take effect. To restart the audit
daemon, run the following command:

```text
$ sudo service auditd restart
```

## 1.256 OL08-00-030400 OL 8 must generate audit records for any use of the "crontab" command. (Manual)

Level: CAT II

Configure the audit system to generate an audit event for any use of the "crontab"
command by adding or updating the following rule in the "/etc/audit/rules.d/audit.rules"
file:

```text
-a always,exit -F path=/usr/bin/crontab -F perm=x -F auid>=1000 -F auid!=unset -k privileged-crontab
```

The audit daemon must be restarted for the changes to take effect. To restart the audit
daemon, run the following command:

```text
$ sudo service auditd restart
```

## 1.257 OL08-00-030410 OL 8 must generate audit records for any use of the "chsh" command. (Manual)

Level: CAT II

Configure the audit system to generate an audit event for any use of the "chsh"
command by adding or updating the following rule in the "/etc/audit/rules.d/audit.rules"
file:

```text
-a always,exit -F path=/usr/bin/chsh -F perm=x -F auid>=1000 -F auid!=unset -k priv_cmd
```

The audit daemon must be restarted for the changes to take effect. To restart the audit
daemon, run the following command:

```text
$ sudo service auditd restart
```

## 1.258 OL08-00-030420 OL 8 must generate audit records for any use of the "truncate", "ftruncate", "creat", "open", "openat", and "open_by_handle_at" system calls. (Manual)

Level: CAT II

Configure the audit system to generate an audit event for any use of the "truncate",
"ftruncate", "creat", "open", "openat", and "open_by_handle_at" system calls by adding
or updating the following rules in the "/etc/audit/rules.d/audit.rules" file:

```text
-a always,exit -F arch=b32 -S truncate,ftruncate,creat,open,openat,open_by_handle_at -F exit=-EPERM -F
auid>=1000 -F auid!=unset -k perm_access
-a always,exit -F arch=b64 -S truncate,ftruncate,creat,open,openat,open_by_handle_at -F exit=-EPERM -F
auid>=1000 -F auid!=unset -k perm_access
-a always,exit -F arch=b32 -S truncate,ftruncate,creat,open,openat,open_by_handle_at -F exit=-EACCES -F
auid>=1000 -F auid!=unset -k perm_access
-a always,exit -F arch=b64 -S truncate,ftruncate,creat,open,openat,open_by_handle_at -F exit=-EACCES -F
auid>=1000 -F auid!=unset -k perm_access
```

The audit daemon must be restarted for the changes to take effect. To restart the audit
daemon, run the following command:

```text
$ sudo service auditd restart
```

## 1.259 OL08-00-030480 OL 8 must generate audit records for any use of the "chown", "fchown", "fchownat", and "lchown" system calls. (Manual)

Level: CAT II

Configure the audit system to generate an audit event for any use of the "chown",
"fchown", "fchownat", and "lchown" system calls by adding or updating the following line
to "/etc/audit/rules.d/audit.rules":

```text
-a always,exit -F arch=b32 -S chown,fchown,fchownat,lchown -F auid>=1000 -F auid!=unset -k perm_chng
-a always,exit -F arch=b64 -S chown,fchown,fchownat,lchown -F auid>=1000 -F auid!=unset -k perm_chng
```

The audit daemon must be restarted for the changes to take effect. To restart the audit
daemon, run the following command:

```text
$ sudo service auditd restart
```

## 1.260 OL08-00-030490 OL 8 must generate audit records for any use of the "chmod", "fchmod", and "fchmodat" system calls. (Manual)

Level: CAT II

Configure the audit system to generate an audit event for any use of the "chmod",
"fchmod", and "fchmodat" syscalls by adding or updating the following line to
"/etc/audit/rules.d/audit.rules":

```text
-a always,exit -F arch=b32 -S chmod,fchmod,fchmodat -F auid>=1000 -F auid!=unset -k perm_chng
-a always,exit -F arch=b64 -S chmod,fchmod,fchmodat -F auid>=1000 -F auid!=unset -k perm_chng
```

The audit daemon must be restarted for the changes to take effect. To restart the audit
daemon, run the following command:

```text
$ sudo service auditd restart
```

## 1.261 OL08-00-030550 OL 8 must generate audit records for any use of the "sudo" command. (Manual)

Level: CAT II

Configure the audit system to generate an audit event for any use of the "sudo"
command by adding or updating the following rule in the "/etc/audit/rules.d/audit.rules"
file:

```text
-a always,exit -F path=/usr/bin/sudo -F perm=x -F auid>=1000 -F auid!=unset -k priv_cmd
```

The audit daemon must be restarted for the changes to take effect. To restart the audit
daemon, run the following command:

```text
$ sudo service auditd restart
```

## 1.262 OL08-00-030560 OL 8 must generate audit records for any use of the "usermod" command. (Manual)

Level: CAT II

Configure the audit system to generate an audit event for any use of the "usermod"
command by adding or updating the following rule in the "/etc/audit/rules.d/audit.rules"
file:

```text
-a always,exit -F path=/usr/sbin/usermod -F perm=x -F auid>=1000 -F auid!=unset -k privileged-usermod
```

The audit daemon must be restarted for the changes to take effect. To restart the audit
daemon, run the following command:

```text
$ sudo service auditd restart
```

## 1.263 OL08-00-030570 OL 8 must generate audit records for any use of the "chacl" command. (Manual)

Level: CAT II

Configure the audit system to generate an audit event for any use of the "chacl"
command by adding or updating the following rule in the "/etc/audit/rules.d/audit.rules"
file:

```text
-a always,exit -F path=/usr/bin/chacl -F perm=x -F auid>=1000 -F auid!=unset -k perm_chng
```

The audit daemon must be restarted for the changes to take effect. To restart the audit
daemon, run the following command:

```text
$ sudo service auditd restart
```

## 1.264 OL08-00-030580 OL 8 must generate audit records for any use of the "kmod" command. (Manual)

Level: CAT II

Configure OL 8 to audit the execution of the module management program "kmod" by
adding or updating the following line to "/etc/audit/rules.d/audit.rules":

```text
-w /usr/bin/kmod -p x -k modules
```

The audit daemon must be restarted for the changes to take effect. To restart the audit
daemon, run the following command:

```text
$ sudo service auditd restart
```

## 1.265 OL08-00-030590 OL 8 must generate audit records for any attempted modifications to the "faillock" log file. (Manual)

Level: CAT II

Configure the audit system to generate an audit event for any attempted modifications
to the "faillock" file by adding or updating the following rules in the
"/etc/audit/rules.d/audit.rules" file:

```text
-w /var/log/faillock -p wa -k logins
```

The audit daemon must be restarted for the changes to take effect. To restart the audit
daemon, run the following command:

```text
$ sudo service auditd restart
```

## 1.266 OL08-00-030600 OL 8 must generate audit records for any attempted modifications to the "lastlog" file. (Manual)

Level: CAT II

Configure the audit system to generate an audit event for any attempted modifications
to the "lastlog" file by adding or updating the following rules in the
"/etc/audit/rules.d/audit.rules" file:

```text
-w /var/log/lastlog -p wa -k logins
```

The audit daemon must be restarted for the changes to take effect. To restart the audit
daemon, run the following command:

```text
$ sudo service auditd restart
```

## 1.267 OL08-00-030601 OL 8 must enable auditing of processes that start prior to the audit daemon. (Manual)

Level: CAT II

Configure OL 8 to audit processes that start prior to the audit daemon with the following
command:

```text
$ sudo grubby --update-kernel=ALL --args="audit=1"
```

Add or modify the following line in "/etc/default/grub" to ensure the configuration
survives kernel updates:

```text
GRUB_CMDLINE_LINUX="audit=1"
```

## 1.268 OL08-00-030602 OL 8 must allocate an "audit_backlog_limit" of sufficient size to capture processes that start prior to the audit daemon. (Manual)

Level: CAT III

Configure OL 8 to allocate sufficient "audit_backlog_limit" to capture processes that
start prior to the audit daemon with the following command:

```text
$ sudo grubby --update-kernel=ALL --args="audit_backlog_limit=8192"
```

Add or modify the following line in "/etc/default/grub" to ensure the configuration
survives kernel updates:

```text
GRUB_CMDLINE_LINUX="audit_backlog_limit=8192"
```

If audit records are not stored on a partition made specifically for audit records, a new
partition with sufficient space will need be to be created.

## 1.269 OL08-00-030603 OL 8 must enable Linux audit logging for the USBGuard daemon. (Manual)

Level: CAT II

Configure OL 8 to enable Linux audit logging of the USBGuard daemon by adding or
modifying the following line in "/etc/usbguard/usbguard-daemon.conf":

```text
AuditBackend=LinuxAudit
```

## 1.270 OL08-00-030610 OL 8 must allow only the Information System Security Manager (ISSM) (or individuals or roles appointed by the ISSM) to select which auditable events are to be audited. (Manual)

Level: CAT II

Configure the "/etc/audit/rules.d/*.rules" and "/etc/audit/auditd.conf" files to have a mode
of "0640" with the following commands:

```text
$ sudo chmod 0640 /etc/audit/rules.d/*.rules
$ sudo chmod 0640 /etc/audit/auditd.conf
```

## 1.271 OL08-00-030620 OL 8 audit tools must have a mode of "0755" or less permissive. (Manual)

Level: CAT II

Configure the audit tools to be protected from unauthorized access by setting the
correct permissive mode using the following command:

```text
$ sudo chmod 0755 [audit_tool]
```

Replace "[audit_tool]" with the audit tool that does not have the correct permissive
mode.

## 1.272 OL08-00-030630 OL 8 audit tools must be owned by root. (Manual)

Level: CAT II

Configure the audit tools to be owned by "root" by running the following command:

```text
$ sudo chown root [audit_tool]
```

Replace "[audit_tool]" with each audit tool not owned by "root".

## 1.273 OL08-00-030640 OL 8 audit tools must be group-owned by root. (Manual)

Level: CAT II

Configure the audit tools to be group-owned by "root" by running the following
command:

```text
$ sudo chgrp root [audit_tool]
```

Replace "[audit_tool]" with each audit tool not group-owned by "root".

## 1.274 OL08-00-030650 OL 8 must use cryptographic mechanisms to protect the integrity of audit tools. (Manual)

Level: CAT II

Add or update the following lines to "/etc/aide.conf" to protect the integrity of the audit
tools.

```text
# Audit Tools
/usr/sbin/auditctl p+i+n+u+g+s+b+acl+xattrs+sha512
/usr/sbin/auditd p+i+n+u+g+s+b+acl+xattrs+sha512
/usr/sbin/ausearch p+i+n+u+g+s+b+acl+xattrs+sha512
/usr/sbin/aureport p+i+n+u+g+s+b+acl+xattrs+sha512
/usr/sbin/autrace p+i+n+u+g+s+b+acl+xattrs+sha512
/usr/sbin/rsyslogd p+i+n+u+g+s+b+acl+xattrs+sha512
/usr/sbin/augenrules p+i+n+u+g+s+b+acl+xattrs+sha512
```

## 1.275 OL08-00-030660 OL 8 must allocate audit record storage capacity to store at least one week of audit records when audit records are not immediately sent to a central audit record storage facility. (Manual)

Level: CAT II

Allocate enough storage capacity for at least one week of audit records when audit
records are not immediately sent to a central audit record storage facility.
If audit records are stored on a partition made specifically for audit records, use the "X"
program to resize the partition with sufficient space to contain one week of audit
records.
If audit records are not stored on a partition made specifically for audit records, a new
partition with sufficient space will need be to be created.

## 1.276 OL08-00-030670 OL 8 must have the packages required for offloading audit logs installed. (Manual)

Level: CAT II

Configure the operating system to offload audit logs by installing the required packages
with the following command:

```text
$ sudo yum install rsyslog
```

## 1.277 OL08-00-030680 OL 8 must have the packages required for encrypting offloaded audit logs installed. (Manual)

Level: CAT II

Configure the operating system to encrypt offloaded audit logs by installing the required
packages with the following command:

```text
$ sudo yum install rsyslog-gnutls
```

## 1.278 OL08-00-030690 The OL 8 audit records must be offloaded onto a different system or storage media from the system being audited. (Manual)

Level: CAT II

Configure OL 8 to offload audit records onto a different system or media from the
system being audited by specifying the remote logging server in "/etc/rsyslog.conf" or
"/etc/rsyslog.d/[customfile].conf" with the name or IP address of the log aggregation
server.
For UDP:

```text
*.* @[logaggregationserver.example.mil]:[port]
```

For TCP:

```text
*.* @@[logaggregationserver.example.mil]:[port]
```

## 1.279 OL08-00-030700 OL 8 must take appropriate action when the internal event queue is full. (Manual)

Level: CAT II

Edit the "/etc/audit/auditd.conf" file and add or update the "overflow_action" option:

```text
overflow_action = syslog
```

The audit daemon must be restarted for changes to take effect.

## 1.280 OL08-00-030710 OL 8 must encrypt the transfer of audit records offloaded onto a different system or media from the system being audited. (Manual)

Level: CAT II

Configure the operating system to encrypt offloaded audit records by setting the
following options in "/etc/rsyslog.conf" or "/etc/rsyslog.d/[customfile].conf":

```text
$DefaultNetstreamDriver gtls
$ActionSendStreamDriverMode 1
```

## 1.281 OL08-00-030720 OL 8 must authenticate the remote logging server for offloading audit logs. (Manual)

Level: CAT II

Configure the operating system to authenticate the remote logging server for off-loading
audit logs by setting the following option in "/etc/rsyslog.conf" or
"/etc/rsyslog.d/[customfile].conf":

```text
$ActionSendStreamDriverAuthMode x509/name
```

## 1.282 OL08-00-030730 OL 8 must take action when allocated audit record storage volume reaches 75 percent of the repository maximum audit record storage capacity. (Manual)

Level: CAT II

Configure OL 8 to initiate an action to notify the SA and ISSO (at a minimum) when
allocated audit record storage volume reaches 75 percent of the repository maximum
audit record storage capacity by adding/modifying the following line in the
"/etc/audit/auditd.conf" file.

```text
space_left = 25%
```

## 1.283 OL08-00-030731 OL 8 must notify the System Administrator (SA) and Information System Security Officer (ISSO) (at a minimum) when allocated audit record storage volume 75 percent utilization. (Manual)

Level: CAT II

Configure the operating system to initiate an action to notify the SA and ISSO (at a
minimum) when allocated audit record storage volume reaches 75 percent of the
repository maximum audit record storage capacity by adding/modifying the following line
in the /etc/audit/auditd.conf file.

```text
space_left_action = email
```

Note: Option names and values in the auditd.conf file are case insensitive.

## 1.284 OL08-00-030740 OL 8 must compare internal information system clocks at least every 24 hours with a server synchronized to an authoritative time source, such as the United States Naval Observatory (USNO) time servers, or a time server designated for the appropriate DOD network (NIPRNet/SIPRNet), and/or the Global Positioning System (GPS). (Manual)

Level: CAT II

Configure OL 8 to compare internal information system clocks at least every 24 hours
with an NTP server by adding/modifying the following line in the "/etc/chrony.conf" file.

```text
server [ntp.server.name] iburst maxpoll 16
```

## 1.285 OL08-00-030741 OL 8 must disable the chrony daemon from acting as a server. (Manual)

Level: CAT III

Configure OL 8 to disable the chrony daemon from acting as a server by adding or
modifying the following line in the "/etc/chrony.conf" file.

```text
port 0
```

## 1.286 OL08-00-030742 OL 8 must disable network management of the chrony daemon. (Manual)

Level: CAT III

Configure OL 8 to disable network management of the chrony daemon by adding or
modifying the following line in the "/etc/chrony.conf" file.

```text
cmdport 0
```

## 1.287 OL08-00-040000 OL 8 must not have the telnet-server package installed. (Manual)

Level: CAT I

Configure OL 8 to disable non-essential capabilities by removing the telnet-server
package from the system with the following command:

```text
$ sudo yum remove telnet-server
```

## 1.288 OL08-00-040001 OL 8 must not have any automated bug reporting tools installed. (Manual)

Level: CAT II

Configure the operating system to disable non-essential capabilities by removing
automated bug reporting packages from the system with the following command:

```text
$ sudo yum remove abrt*
```

## 1.289 OL08-00-040002 OL 8 must not have the sendmail package installed. (Manual)

Level: CAT II

Configure the operating system to disable non-essential capabilities by removing the
sendmail package from the system with the following command:

```text
$ sudo yum remove sendmail
```

## 1.290 OL08-00-040004 OL 8 must enable mitigations against processor-based vulnerabilities. (Manual)

Level: CAT III

Configure OL 8 to enable kernel page-table isolation with the following command:

```text
$ sudo grubby --update-kernel=ALL --args="pti=on"
```

Add or modify the following line in "/etc/default/grub" to ensure the configuration
survives kernel updates:

```text
GRUB_CMDLINE_LINUX="pti=on"
```

## 1.291 OL08-00-040010 OL 8 must not have the rsh-server package installed. (Manual)

Level: CAT I

Configure the operating system to disable non-essential capabilities by removing the
rsh-server package from the system with the following command:

```text
$ sudo yum remove rsh-server
```

## 1.292 OL08-00-040020 OL 8 must cover or disable the built-in or attached camera when not in use. (Manual)

Level: CAT II

Configure OL 8 to disable the built-in or attached camera when not in use.
Build or modify the "/etc/modprobe.d/blacklist.conf" file by using the following example:

```text
install uvcvideo /bin/false
blacklist uvcvideo
```

Reboot the system for the settings to take effect.

## 1.293 OL08-00-040021 OL 8 must not have the asynchronous transfer mode (ATM) kernel module installed if not required for operational support. (Manual)

Level: CAT II

Configure OL 8 to disable the ability to use the "atm" kernel module.
Create a file under "/etc/modprobe.d" with the following command:

```text
$ sudo touch /etc/modprobe.d/atm.conf
```

Add the following line to the created file:

```text
install atm /bin/false
```

Configure OL 8 to disable the ability to use the atm kernel module.

```text
$ sudo vi /etc/modprobe.d/blacklist.conf
```

Add or update the line:

```text
blacklist atm
```

## 1.294 OL08-00-040022 OL 8 must not have the Controller Area Network (CAN) kernel module installed if not required for operational support. (Manual)

Level: CAT II

Configure OL 8 to disable the ability to use the "can" kernel module.
Create a file under "/etc/modprobe.d" with the following command:

```text
$ sudo touch /etc/modprobe.d/can.conf
```

Add the following line to the created file:

```text
install can /bin/false
```

Configure OL 8 to disable the ability to use the can kernel module.

```text
$ sudo vi /etc/modprobe.d/blacklist.conf
```

Add or update the line:

```text
blacklist can
```

## 1.295 OL08-00-040023 OL 8 must not have the stream control transmission protocol (SCTP) kernel module installed if not required for operational support. (Manual)

Level: CAT II

Configure OL 8 to disable the ability to use the "sctp" kernel module.
Create a file under "/etc/modprobe.d" with the following command:

```text
$ sudo touch /etc/modprobe.d/sctp.conf
```

Add the following line to the created file:

```text
install sctp /bin/false
```

Configure OL 8 to disable the ability to use the sctp kernel module.

```text
$ sudo vi /etc/modprobe.d/blacklist.conf
```

Add or update the line:

```text
blacklist sctp
```

## 1.296 OL08-00-040024 OL 8 must disable the transparent inter-process communication (TIPC) protocol. (Manual)

Level: CAT III

Configure the operating system to disable the ability to use the TIPC protocol kernel
module.
Add or update the following lines in the file "/etc/modprobe.d/blacklist.conf":

```text
install tipc /bin/false
blacklist tipc
```

Reboot the system for the settings to take effect.

## 1.297 OL08-00-040025 OL 8 must disable mounting of cramfs. (Manual)

Level: CAT III

Configure the operating system to disable the ability to use the cramfs kernel module.
Add or update the following lines in the file "/etc/modprobe.d/blacklist.conf":

```text
install cramfs /bin/false
blacklist cramfs
```

Reboot the system for the settings to take effect.

## 1.298 OL08-00-040026 OL 8 must disable IEEE 1394 (FireWire) Support. (Manual)

Level: CAT III

Configure the operating system to disable the ability to use the firewire-core kernel
module.
Add or update the following lines in the file "/etc/modprobe.d/blacklist.conf":

```text
install firewire-core /bin/false
blacklist firewire-core
```

Reboot the system for the settings to take effect.

## 1.299 OL08-00-040030 OL 8 must be configured to prohibit or restrict the use of functions, ports, protocols, and/or services as defined in the Ports, Protocols, and Services Management (PPSM) Category Assignments List (CAL) and vulnerability assessments. (Manual)

Level: CAT II

Update the host's firewall settings and/or running services to comply with the PPSM
CLSA for the site or program and the PPSM CAL.

## 1.300 OL08-00-040070 The OL 8 file system automounter must be disabled unless required. (Manual)

Level: CAT II

Configure OL 8 to disable the ability to automount devices.
Turn off the automount service with the following commands:

```text
$ sudo systemctl stop autofs
$ sudo systemctl disable autofs
```

If "autofs" is required for Network File System (NFS), it must be documented with the
ISSO.

## 1.301 OL08-00-040080 OL 8 must be configured to disable the ability to use USB mass storage devices. (Manual)

Level: CAT II

Configure OL 8 to disable the ability to use the USB Storage kernel module and to use
USB mass storage devices.

```text
$ sudo vi /etc/modprobe.d/blacklist.conf
```

Add or update the lines:

```text
install usb-storage /bin/false
blacklist usb-storage
```

Reboot the system for the settings to take effect.

## 1.302 OL08-00-040090 An OL 8 firewall must employ a deny-all, allow-by-exception policy for allowing connections to other systems. (Manual)

Level: CAT II

Configure the "firewalld" daemon to employ a deny-all, allow-by-exception policy with
the following commands:

```text
 $ sudo firewall-cmd --permanent --new-zone=[custom]
 $ sudo cp /usr/lib/firewalld/zones/drop.xml /etc/firewalld/zones/[custom].xml
```

This will provide a clean configuration file to work with that employs a deny-all
approach.
Note: Add the exceptions that are required for mission functionality and update the short
title in the xml file to match the [custom] zone name.
Reload the firewall rules to make the new [custom] zone available to load:

```text
$ sudo firewall-cmd --reload
```

Set the default zone to the new [custom] zone:

```text
$ sudo firewall-cmd --set-default-zone=[custom]
```

Note: This is a runtime and permanent change.
Add any interfaces to the new [custom] zone:

```text
$ sudo firewall-cmd --permanent --zone=[custom] --change-interface=ens33
```

Reload the firewall rules for changes to take effect:

```text
$ sudo firewall-cmd --reload
```

## 1.303 OL08-00-040100 A firewall must be installed on OL 8. (Manual)

Level: CAT II

Install "firewalld" with the following commands:

```text
$ sudo yum install firewalld.noarch
```

## 1.304 OL08-00-040101 A firewall must be active on OL 8. (Manual)

Level: CAT II

Configure "firewalld" to protect the operating system with the following commands:

```text
$ sudo systemctl enable firewalld
$ sudo systemctl start firewalld
```

## 1.305 OL08-00-040110 OL 8 wireless network adapters must be disabled. (Manual)

Level: CAT II

Configure the system to disable all wireless network interfaces with the following
command:

```text
$ sudo nmcli radio all off
```

## 1.306 OL08-00-040111 OL 8 Bluetooth must be disabled. (Manual)

Level: CAT II

Configure the operating system to disable the Bluetooth adapter when not in use.
Build or modify the "/etc/modprobe.d/bluetooth.conf" file with the following line:

```text
install bluetooth /bin/false
```

Disable the ability to use the Bluetooth kernel module.

```text
$ sudo vi /etc/modprobe.d/blacklist.conf
```

Add or update the line:

```text
blacklist bluetooth
```

Reboot the system for the settings to take effect.

## 1.307 OL08-00-040120 OL 8 must mount "/dev/shm" with the "nodev" option. (Manual)

Level: CAT II

Configure OL 8 so that "/dev/shm" is mounted with the "nodev" option by
adding/modifying "/etc/fstab" with the following line:

```text
tmpfs /dev/shm tmpfs defaults,nodev,nosuid,noexec 0 0
```

## 1.308 OL08-00-040121 OL 8 must mount "/dev/shm" with the "nosuid" option. (Manual)

Level: CAT II

Configure OL 8 so that "/dev/shm" is mounted with the "nosuid" option by
adding/modifying "/etc/fstab" with the following line:

```text
tmpfs /dev/shm tmpfs defaults,nodev,nosuid,noexec 0 0
```

## 1.309 OL08-00-040122 OL 8 must mount "/dev/shm" with the "noexec" option. (Manual)

Level: CAT II

Configure OL 8 so that "/dev/shm" is mounted with the "noexec" option by
adding/modifying "/etc/fstab" with the following line:

```text
tmpfs /dev/shm tmpfs defaults,nodev,nosuid,noexec 0 0
```

## 1.310 OL08-00-040123 OL 8 must mount "/tmp" with the "nodev" option. (Manual)

Level: CAT II

Configure the system so that /tmp is mounted with the "nodev" option by adding
/modifying the /etc/fstab with the following line:

```text
/dev/mapper/ol-tmp /tmp xfs defaults,nodev,nosuid,noexec 0 0
```

## 1.311 OL08-00-040124 OL 8 must mount "/tmp" with the "nosuid" option. (Manual)

Level: CAT II

Configure the system so that /tmp is mounted with the "nosuid" option by adding
/modifying the /etc/fstab with the following line:

```text
/dev/mapper/ol-tmp /tmp xfs defaults,nodev,nosuid,noexec 0 0
```

## 1.312 OL08-00-040125 OL 8 must mount "/tmp" with the "noexec" option. (Manual)

Level: CAT II

Configure the system so that /tmp is mounted with the "noexec" option by adding
/modifying the /etc/fstab with the following line:

```text
/dev/mapper/ol-tmp /tmp xfs defaults,nodev,nosuid,noexec 0 0
```

## 1.313 OL08-00-040126 OL 8 must mount "/var/log" with the "nodev" option. (Manual)

Level: CAT II

Configure the system so that /var/log is mounted with the "nodev" option by adding
/modifying the /etc/fstab with the following line:

```text
/dev/mapper/ol-var_log /var/log xfs defaults,nodev,nosuid,noexec 0 0
```

## 1.314 OL08-00-040127 OL 8 must mount "/var/log" with the "nosuid" option. (Manual)

Level: CAT II

Configure the system so that /var/log is mounted with the "nosuid" option by adding
/modifying the /etc/fstab with the following line:

```text
/dev/mapper/ol-var_log /var/log xfs defaults,nodev,nosuid,noexec 0 0
```

## 1.315 OL08-00-040128 OL 8 must mount "/var/log" with the "noexec" option. (Manual)

Level: CAT II

Configure the system so that /var/log is mounted with the "noexec" option by adding
/modifying the /etc/fstab with the following line:

```text
/dev/mapper/ol-var_log /var/log xfs defaults,nodev,nosuid,noexec 0 0
```

## 1.316 OL08-00-040129 OL 8 must mount "/var/log/audit" with the "nodev" option. (Manual)

Level: CAT II

Configure the system so that /var/log/audit is mounted with the "nodev" option by adding
/modifying the /etc/fstab with the following line:

```text
/dev/mapper/ol-var_log_audit /var/log/audit xfs defaults,nodev,nosuid,noexec 0 0
```

## 1.317 OL08-00-040130 OL 8 must mount "/var/log/audit" with the "nosuid" option. (Manual)

Level: CAT II

Configure the system so that /var/log/audit is mounted with the "nosuid" option by
adding /modifying the /etc/fstab with the following line:

```text
/dev/mapper/ol-var_log_audit /var/log/audit xfs defaults,nodev,nosuid,noexec 0 0
```

## 1.318 OL08-00-040131 OL 8 must mount "/var/log/audit" with the "noexec" option. (Manual)

Level: CAT II

Configure the system so that /var/log/audit is mounted with the "noexec" option by
adding /modifying the /etc/fstab with the following line:

```text
/dev/mapper/ol-var_log_audit /var/log/audit xfs defaults,nodev,nosuid,noexec 0 0
```

## 1.319 OL08-00-040132 OL 8 must mount "/var/tmp" with the "nodev" option. (Manual)

Level: CAT II

Configure the system so that /var/tmp is mounted with the "nodev" option by adding
/modifying the /etc/fstab with the following line:

```text
/dev/mapper/ol-var_tmp /var/tmp xfs defaults,nodev,nosuid,noexec 0 0
```

## 1.320 OL08-00-040133 OL 8 must mount "/var/tmp" with the "nosuid" option. (Manual)

Level: CAT II

Configure the system so that /var/tmp is mounted with the "nosuid" option by adding
/modifying the /etc/fstab with the following line:

```text
/dev/mapper/ol-var_tmp /var/tmp xfs defaults,nodev,nosuid,noexec 0 0
```

## 1.321 OL08-00-040134 OL 8 must mount "/var/tmp" with the "noexec" option. (Manual)

Level: CAT II

Configure the system so that /var/tmp is mounted with the "noexec" option by adding
/modifying the /etc/fstab with the following line:

```text
/dev/mapper/ol-var_tmp /var/tmp xfs defaults,nodev,nosuid,noexec 0 0
```

## 1.322 OL08-00-040135 The OL 8 "fapolicy" module must be installed. (Manual)

Level: CAT II

Install "fapolicyd" with the following command:

```text
$ sudo yum install fapolicyd.x86_64
```

## 1.323 OL08-00-040136 The OL 8 "fapolicy" module must be enabled. (Manual)

Level: CAT II

Enable "fapolicyd" using the following command:

```text
$ sudo systemctl enable --now fapolicyd
```

## 1.324 OL08-00-040137 The OL 8 fapolicy module must be configured to employ a deny-all, permit-by-exception policy to allow the execution of authorized software programs. (Manual)

Level: CAT II

Configure OL 8 to employ a deny-all, permit-by-exception application whitelisting policy
with "fapolicyd".
With the "fapolicyd" installed and enabled, configure the daemon to function in
permissive mode until the whitelist is built correctly to avoid system lockout. Do this by
editing the "/etc/fapolicyd/fapolicyd.conf" file with the following line:

```text
permissive = 1
```

For OL 8.4 systems and older:
Build the whitelist in the "/etc/fapolicyd/fapolicyd.rules" file ensuring the last rule is

```text
deny perm=any all : all
```

For OL 8.5 systems and newer:
Build the whitelist in a file within the "/etc/fapolicyd/rules.d" directory ensuring the last
rule is

```text
deny perm=any all : all
```

Once it is determined the whitelist is built correctly, set the fapolicyd to enforcing mode
by editing the "permissive" line in the /etc/fapolicyd/fapolicyd.conf file.

```text
permissive = 0
```

## 1.325 OL08-00-040139 OL 8 must have the USBGuard installed. (Manual)

Level: CAT II

Install the USBGuard package with the following command:

```text
$ sudo yum install usbguard.x86_64
```

## 1.326 OL08-00-040140 OL 8 must block unauthorized peripherals before establishing a connection. (Manual)

Level: CAT II

Configure the operating system to enable the blocking of unauthorized peripherals with
the following command:
This command must be run from a root shell and will create an allow list for any usb
devices currently connect to the system.

```text
# usbguard generate-policy > /etc/usbguard/rules.conf
```

Note: Enabling and starting usbguard without properly configuring it for an individual
system will immediately prevent any access over a usb device such as a keyboard or
mouse.

## 1.327 OL08-00-040141 OL 8 must enable the USBGuard. (Manual)

Level: CAT II

Configure the operating system to enable the blocking of unauthorized peripherals with
the following commands:

```text
$ sudo systemctl enable usbguard.service
$ sudo systemctl start usbguard.service
```

Note: Enabling and starting usbguard without properly configuring it for an individual
system will immediately prevent any access over a usb device such as a keyboard or
mouse.

## 1.328 OL08-00-040150 A firewall must be able to protect against or limit the effects of denial-of-service (DoS) attacks by ensuring OL 8 can implement rate-limiting measures on impacted network interfaces. (Manual)

Level: CAT II

Configure "nftables" to be the default "firewallbackend" for "firewalld" by adding or
editing the following line in "/etc/firewalld/firewalld.conf":

```text
FirewallBackend=nftables
```

Establish rate-limiting rules based on organization-defined types of DoS attacks on
impacted network interfaces.

## 1.329 OL08-00-040159 All OL 8 networked systems must have SSH installed. (Manual)

Level: CAT II

Install SSH packages onto the host with the following command:

```text
$ sudo yum install openssh-server.x86_64
```

## 1.330 OL08-00-040160 All OL 8 networked systems must have and implement SSH to protect the confidentiality and integrity of transmitted and received information, as well as information during preparation for transmission. (Manual)

Level: CAT II

Configure the SSH service to automatically start after reboot with the following
command:

```text
$ sudo systemctl enable sshd.service
```

## 1.331 OL08-00-040161 OL 8 must force a frequent session key renegotiation for SSH connections to the server. (Manual)

Level: CAT II

Configure the system to force a frequent session key renegotiation for SSH connections
to the server by adding or modifying the following line in the "/etc/ssh/sshd_config" file:

```text
RekeyLimit 1G 1h
```

The SSH daemon must be restarted for the settings to take effect.

```text
$ sudo systemctl restart sshd.service
```

## 1.332 OL08-00-040170 The x86 Ctrl-Alt-Delete key sequence must be disabled on OL 8. (Manual)

Level: CAT I

Configure the system to disable the Ctrl-Alt-Delete sequence for the command line with
the following commands:

```text
$ sudo systemctl disable ctrl-alt-del.target
$ sudo systemctl mask ctrl-alt-del.target
Created symlink /etc/systemd/system/ctrl-alt-del.target -> /dev/null
```

Reload the daemon to take effect:

```text
$ sudo systemctl daemon-reload
```

## 1.333 OL08-00-040171 The x86 Ctrl-Alt-Delete key sequence in OL 8 must be disabled if a graphical user interface is installed. (Manual)

Level: CAT I

Configure the system to disable the Ctrl-Alt-Delete sequence when using a graphical
user interface by creating or editing the "/etc/dconf/db/local.d/00-disable-CAD" file.
Add the setting to disable the Ctrl-Alt-Delete sequence for a graphical user interface:

```text
[org/gnome/settings-daemon/plugins/media-keys]
logout=''
```

Update the dconf settings:

```text
$ sudo dconf update
```

## 1.334 OL08-00-040172 OL 8 must disable the systemd Ctrl-Alt-Delete burst key sequence. (Manual)

Level: CAT II

Configure the system to disable the CtrlAltDelBurstAction by added or modifying the
following line in the "/etc/systemd/system.conf" configuration file:

```text
CtrlAltDelBurstAction=none
```

Reload the daemon for this change to take effect:

```text
$ sudo systemctl daemon-reload
```

## 1.335 OL08-00-040180 OL 8 must disable the debug-shell systemd service. (Manual)

Level: CAT III

Configure the system to mask the "debug-shell systemd" service with the following
command:

```text
$ sudo systemctl mask debug-shell.service
Created symlink /etc/systemd/system/debug-shell.service -> /dev/null
```

Reload the daemon to take effect:

```text
$ sudo systemctl daemon-reload
```

## 1.336 OL08-00-040190 The Trivial File Transfer Protocol (TFTP) server package must not be installed if not required for OL 8 operational support. (Manual)

Level: CAT I

Remove the TFTP package from the system with the following command:

```text
$ sudo yum remove tftp-server
```

## 1.337 OL08-00-040200 The root account must be the only account having unrestricted access to the OL 8 system. (Manual)

Level: CAT I

Change the UID of any account on the system, other than root, that has a UID of "0".
If the account is associated with system commands or applications, change the UID to
one greater than "0" but less than "1000". Otherwise, assign a UID of greater than
"1000" that has not already been assigned.

## 1.338 OL08-00-040209 OL 8 must prevent IPv4 Internet Control Message Protocol (ICMP) redirect messages from being accepted. (Manual)

Level: CAT II

Configure OL 8 to prevent IPv4 ICMP redirect messages from being accepted with the
following command:

```text
$ sudo sysctl -w net.ipv4.conf.default.accept_redirects=0
```

Remove any configurations that conflict with the above from the following locations:

```text
/run/sysctl.d/*.conf
/usr/local/lib/sysctl.d/*.conf
/usr/lib/sysctl.d/*.conf
/lib/sysctl.d/*.conf
/etc/sysctl.conf
/etc/sysctl.d/*.conf
```

If "0" is not the system's default value then add or update the following line in the
appropriate file under "/etc/sysctl.d":

```text
net.ipv4.conf.default.accept_redirects=0
```

## 1.339 OL08-00-040210 OL 8 must prevent IPv6 Internet Control Message Protocol (ICMP) redirect messages from being accepted. (Manual)

Level: CAT II

Configure OL 8 to prevent IPv6 ICMP redirect messages from being accepted with the
following command:

```text
$ sudo sysctl -w net.ipv6.conf.default.accept_redirects=0
```

Remove any configurations that conflict with the above from the following locations:

```text
/run/sysctl.d/*.conf
/usr/local/lib/sysctl.d/*.conf
/usr/lib/sysctl.d/*.conf
/lib/sysctl.d/*.conf
/etc/sysctl.conf
/etc/sysctl.d/*.conf
```

If "0" is not the system's default value, add or update the following line in
"/etc/sysctl.conf" or in the appropriate file under "/etc/sysctl.d":

```text
net.ipv6.conf.default.accept_redirects=0
```

## 1.340 OL08-00-040220 OL 8 must not send Internet Control Message Protocol (ICMP) redirects. (Manual)

Level: CAT II

Configure OL 8 to not allow interfaces to perform IPv4 ICMP redirects with the following
command:

```text
$ sudo sysctl -w net.ipv4.conf.all.send_redirects=0
```

Remove any configurations that conflict with the above from the following locations:

```text
/run/sysctl.d/*.conf
/usr/local/lib/sysctl.d/*.conf
/usr/lib/sysctl.d/*.conf
/lib/sysctl.d/*.conf
/etc/sysctl.conf
/etc/sysctl.d/*.conf
```

If "0" is not the system's default value, add or update the following line in
"/etc/sysctl.conf" or in the appropriate file under "/etc/sysctl.d":

```text
net.ipv4.conf.all.send_redirects=0
```

## 1.341 OL08-00-040230 OL 8 must not respond to Internet Control Message Protocol (ICMP) echoes sent to a broadcast address. (Manual)

Level: CAT II

Configure OL 8 to not respond to IPv4 ICMP echoes sent to a broadcast address with
the following command:

```text
$ sudo sysctl -w net.ipv4.icmp_echo_ignore_broadcasts=1
```

Remove any configurations that conflict with the above from the following locations:

```text
/run/sysctl.d/*.conf
/usr/local/lib/sysctl.d/*.conf
/usr/lib/sysctl.d/*.conf
/lib/sysctl.d/*.conf
/etc/sysctl.conf
/etc/sysctl.d/*.conf
```

If "1" is not the system's default value, add or update the following line in
"/etc/sysctl.conf" or in the appropriate file under "/etc/sysctl.d":

```text
net.ipv4.icmp_echo_ignore_broadcasts=1
```

## 1.342 OL08-00-040239 OL 8 must not forward IPv4 source-routed packets. (Manual)

Level: CAT II

Configure OL 8 to not forward IPv4 source-routed packets with the following command:

```text
$ sudo sysctl -w net.ipv4.conf.all.accept_source_route=0
```

Remove any configurations that conflict with the above from the following locations:

```text
/run/sysctl.d/*.conf
/usr/local/lib/sysctl.d/*.conf
/usr/lib/sysctl.d/*.conf
/lib/sysctl.d/*.conf
/etc/sysctl.conf
/etc/sysctl.d/*.conf
```

If "0" is not the system's all value then add or update the following line in the appropriate
file under "/etc/sysctl.d":

```text
net.ipv4.conf.all.accept_source_route=0
```

## 1.343 OL08-00-040240 OL 8 must not forward IPv6 source-routed packets. (Manual)

Level: CAT II

Configure OL 8 to not forward IPv6 source-routed packets with the following command:

```text
$ sudo sysctl -w net.ipv6.conf.all.accept_source_route=0
```

Remove any configurations that conflict with the above from the following locations:

```text
/run/sysctl.d/*.conf
/usr/local/lib/sysctl.d/*.conf
/usr/lib/sysctl.d/*.conf
/lib/sysctl.d/*.conf
/etc/sysctl.conf
/etc/sysctl.d/*.conf
```

If "0" is not the system's all value then add or update the following line in the appropriate
file under "/etc/sysctl.d":

```text
net.ipv6.conf.all.accept_source_route=0
```

## 1.344 OL08-00-040249 OL 8 must not forward IPv4 source-routed packets by default. (Manual)

Level: CAT II

Configure OL 8 to not forward IPv4 source-routed packets by default with the following
command:

```text
$ sudo sysctl -w net.ipv4.conf.default.accept_source_route=0
```

Remove any configurations that conflict with the above from the following locations:

```text
/run/sysctl.d/*.conf
/usr/local/lib/sysctl.d/*.conf
/usr/lib/sysctl.d/*.conf
/lib/sysctl.d/*.conf
/etc/sysctl.conf
/etc/sysctl.d/*.conf
```

If "0" is not the system's default value then add or update the following line in the
appropriate file under "/etc/sysctl.d":

```text
net.ipv4.conf.default.accept_source_route=0
```

## 1.345 OL08-00-040250 OL 8 must not forward IPv6 source-routed packets by default. (Manual)

Level: CAT II

Configure OL 8 to not forward IPv6 source-routed packets by default with the following
command:

```text
$ sudo sysctl -w net.ipv6.conf.default.accept_source_route=0
```

Remove any configurations that conflict with the above from the following locations:

```text
/run/sysctl.d/*.conf
/usr/local/lib/sysctl.d/*.conf
/usr/lib/sysctl.d/*.conf
/lib/sysctl.d/*.conf
/etc/sysctl.conf
/etc/sysctl.d/*.conf
```

If "0" is not the system's default value then add or update the following line in the
appropriate file under "/etc/sysctl.d":

```text
net.ipv6.conf.default.accept_source_route=0
```

## 1.346 OL08-00-040259 OL 8 must not enable IPv4 packet forwarding unless the system is a router. (Manual)

Level: CAT II

Configure OL 8 to not allow IPv4 packet forwarding unless the system is a router.
Add or edit the following line in a system configuration file, in the "/etc/sysctl.d/"
directory:

```text
net.ipv4.conf.all.forwarding=0
```

Remove any configurations that conflict with the above from the following locations:

```text
/run/sysctl.d/*.conf
/usr/local/lib/sysctl.d/*.conf
/usr/lib/sysctl.d/*.conf
/lib/sysctl.d/*.conf
/etc/sysctl.conf
/etc/sysctl.d/*.conf
```

Load settings from all system configuration files with the following command:

```text
$ sudo sysctl --system
```

## 1.347 OL08-00-040260 OL 8 must not enable IPv6 packet forwarding unless the system is a router. (Manual)

Level: CAT II

Configure OL 8 to not allow IPv6 packet forwarding unless the system is a router with
the following command:

```text
$ sudo sysctl -w net.ipv6.conf.all.forwarding=0
```

Remove any configurations that conflict with the above from the following locations:

```text
/run/sysctl.d/*.conf
/usr/local/lib/sysctl.d/*.conf
/usr/lib/sysctl.d/*.conf
/lib/sysctl.d/*.conf
/etc/sysctl.conf
/etc/sysctl.d/*.conf
```

If "0" is not the system's default value, add or update the following lines in
"/etc/sysctl.conf" or in the appropriate file under "/etc/sysctl.d":

```text
net.ipv6.conf.all.forwarding=0
```

## 1.348 OL08-00-040261 OL 8 must not accept router advertisements on all IPv6 interfaces. (Manual)

Level: CAT II

Configure the system to not accept router advertisements on all IPv6 interfaces unless
the system is a router with the following commands:

```text
$ sudo sysctl -w net.ipv6.conf.all.accept_ra=0
```

Remove any configurations that conflict with the above from the following locations:

```text
/run/sysctl.d/*.conf
/usr/local/lib/sysctl.d/*.conf
/usr/lib/sysctl.d/*.conf
/lib/sysctl.d/*.conf
/etc/sysctl.conf
/etc/sysctl.d/*.conf
```

If "0" is not the system's default value, add or update the following lines in the
appropriate file under "/etc/sysctl.d":

```text
net.ipv6.conf.all.accept_ra=0
```

## 1.349 OL08-00-040262 OL 8 must not accept router advertisements on all IPv6 interfaces by default. (Manual)

Level: CAT II

Configure the system to not accept router advertisements on all IPv6 interfaces by
default, unless the system is a router, with the following commands:

```text
$ sudo sysctl -w net.ipv6.conf.default.accept_ra=0
```

Remove any configurations that conflict with the above from the following locations:

```text
/run/sysctl.d/*.conf
/usr/local/lib/sysctl.d/*.conf
/usr/lib/sysctl.d/*.conf
/lib/sysctl.d/*.conf
/etc/sysctl.conf
/etc/sysctl.d/*.conf
```

If "0" is not the system's default value, add or update the following lines in the
appropriate file under "/etc/sysctl.d":

```text
net.ipv6.conf.default.accept_ra=0
```

## 1.350 OL08-00-040270 OL 8 must not allow interfaces to perform Internet Control Message Protocol (ICMP) redirects by default. (Manual)

Level: CAT II

Configure OL 8 to not allow interfaces to perform Internet Protocol version 4 (IPv4)
ICMP redirects by default with the following command:

```text
$ sudo sysctl -w net.ipv4.conf.default.send_redirects=0
```

Remove any configurations that conflict with the above from the following locations:

```text
/run/sysctl.d/*.conf
/usr/local/lib/sysctl.d/*.conf
/usr/lib/sysctl.d/*.conf
/lib/sysctl.d/*.conf
/etc/sysctl.conf
/etc/sysctl.d/*.conf
```

If "0" is not the system's default value, add or update the following line in
"/etc/sysctl.conf" or in the appropriate file under "/etc/sysctl.d":

```text
net.ipv4.conf.default.send_redirects=0
```

## 1.351 OL08-00-040279 OL 8 must ignore IPv4 Internet Control Message Protocol (ICMP) redirect messages. (Manual)

Level: CAT II

Configure OL 8 to ignore IPv4 ICMP redirect messages with the following command:

```text
$ sudo sysctl -w net.ipv4.conf.all.accept_redirects=0
```

Remove any configurations that conflict with the above from the following locations:

```text
/run/sysctl.d/*.conf
/usr/local/lib/sysctl.d/*.conf
/usr/lib/sysctl.d/*.conf
/lib/sysctl.d/*.conf
/etc/sysctl.conf
/etc/sysctl.d/*.conf
```

If "0" is not the system's default value then add or update the following line in the
appropriate file under "/etc/sysctl.d":

```text
net.ipv4.conf.all.accept_redirects = 0
```

## 1.352 OL08-00-040280 OL 8 must ignore IPv6 Internet Control Message Protocol (ICMP) redirect messages. (Manual)

Level: CAT II

Configure OL 8 to ignore IPv6 ICMP redirect messages with the following command:

```text
$ sudo sysctl -w net.ipv6.conf.all.accept_redirects=0
```

Remove any configurations that conflict with the above from the following locations:

```text
/run/sysctl.d/*.conf
/usr/local/lib/sysctl.d/*.conf
/usr/lib/sysctl.d/*.conf
/lib/sysctl.d/*.conf
/etc/sysctl.conf
/etc/sysctl.d/*.conf
```

If "0" is not the system's default value then add or update the following line in the
appropriate file under "/etc/sysctl.d":

```text
net.ipv6.conf.all.accept_redirects = 0
```

## 1.353 OL08-00-040281 OL 8 must disable access to the network "bpf" syscall from unprivileged processes. (Manual)

Level: CAT II

Configure the system to prevent privilege escalation through the kernel by disabling
access to the "bpf" syscall by adding the following line to a file in the "/etc/sysctl.d"
directory:

```text
kernel.unprivileged_bpf_disabled = 1
```

Remove any configurations that conflict with the above from the following locations:

```text
/run/sysctl.d/*.conf
/usr/local/lib/sysctl.d/*.conf
/usr/lib/sysctl.d/*.conf
/lib/sysctl.d/*.conf
/etc/sysctl.conf
/etc/sysctl.d/*.conf
```

The system configuration files must be reloaded for the changes to take effect. To
reload the contents of the files, run the following command:

```text
$ sudo sysctl --system
```

## 1.354 OL08-00-040282 OL 8 must restrict the use of "ptrace" to descendant processes. (Manual)

Level: CAT II

Configure the system to restrict the use of "ptrace" to descendant processes by adding
the following line to a file in the "/etc/sysctl.d" directory:

```text
kernel.yama.ptrace_scope = 1
```

Remove any configurations that conflict with the above from the following locations:

```text
/run/sysctl.d/*.conf
/usr/local/lib/sysctl.d/*.conf
/usr/lib/sysctl.d/*.conf
/lib/sysctl.d/*.conf
/etc/sysctl.conf
/etc/sysctl.d/*.conf
```

The system configuration files must be reloaded for the changes to take effect. To
reload the contents of the files, run the following command:

```text
$ sudo sysctl --system
```

## 1.355 OL08-00-040283 OL 8 must restrict exposed kernel pointer addresses access. (Manual)

Level: CAT II

Configure the system to restrict exposed kernel pointer addresses access by adding the
following line to a file in the "/etc/sysctl.d" directory:

```text
kernel.kptr_restrict = 1
```

Remove any configurations that conflict with the above from the following locations:

```text
/run/sysctl.d/*.conf
/usr/local/lib/sysctl.d/*.conf
/usr/lib/sysctl.d/*.conf
/lib/sysctl.d/*.conf
/etc/sysctl.conf
/etc/sysctl.d/*.conf
```

The system configuration files must be reloaded for the changes to take effect. To
reload the contents of the files, run the following command:

```text
$ sudo sysctl --system
```

## 1.356 OL08-00-040284 OL 8 must disable the use of user namespaces. (Manual)

Level: CAT II

Configure the system to disable the use of user namespaces by adding the following
line to a file in the "/etc/sysctl.d" directory:

```text
user.max_user_namespaces = 0
```

Remove any configurations that conflict with the above from the following locations:

```text
/run/sysctl.d/*.conf
/usr/local/lib/sysctl.d/*.conf
/usr/lib/sysctl.d/*.conf
/lib/sysctl.d/*.conf
/etc/sysctl.conf
/etc/sysctl.d/*.conf
```

The system configuration files must be reloaded for the changes to take effect. To
reload the contents of the files, run the following command:

```text
$ sudo sysctl --system
```

## 1.357 OL08-00-040285 OL 8 must use reverse path filtering on all IPv4 interfaces. (Manual)

Level: CAT II

Configure the system to use reverse path filtering on all IPv4 interfaces by adding the
following line to a file in the "/etc/sysctl.d" directory:

```text
net.ipv4.conf.all.rp_filter = 1
```

Remove any configurations that conflict with the above from the following locations:

```text
/run/sysctl.d/*.conf
/usr/local/lib/sysctl.d/*.conf
/usr/lib/sysctl.d/*.conf
/lib/sysctl.d/*.conf
/etc/sysctl.conf
/etc/sysctl.d/*.conf
```

The system configuration files must be reloaded for the changes to take effect. To
reload the contents of the files, run the following command:

```text
$ sudo sysctl --system
```

## 1.358 OL08-00-040286 OL 8 must enable hardening for the Berkeley Packet Filter Just-in-time compiler. (Manual)

Level: CAT II

Configure OL 8 to enable hardening for the BPF JIT compiler by adding the following
line to a file in the "/etc/sysctl.d" directory:

```text
net.core.bpf_jit_harden = 2
```

Remove any configurations that conflict with the above from the following locations:

```text
/run/sysctl.d/*.conf
/usr/local/lib/sysctl.d/*.conf
/usr/lib/sysctl.d/*.conf
/lib/sysctl.d/*.conf
/etc/sysctl.conf
/etc/sysctl.d/*.conf
```

The system configuration files need to be reloaded for the changes to take effect. To
reload the contents of the files, run the following command:

```text
$ sudo sysctl --system
```

## 1.359 OL08-00-040290 OL 8 must be configured to prevent unrestricted mail relaying. (Manual)

Level: CAT II

If "postfix" is installed, modify the "/etc/postfix/main.cf" file to restrict client connections
to the local network with the following command:

```text
$ sudo postconf -e 'smtpd_client_restrictions = permit_mynetworks,reject'
```

## 1.360 OL08-00-040300 The OL 8 file integrity tool must be configured to verify extended attributes. (Manual)

Level: CAT III

Configure the file integrity tool to check file and directory extended attributes.
If AIDE is installed, ensure the "xattrs" rule is present on all uncommented file and
directory selection lists.

## 1.361 OL08-00-040310 The OL 8 file integrity tool must be configured to verify Access Control Lists (ACLs). (Manual)

Level: CAT III

Configure the file integrity tool to check file and directory ACLs.
If AIDE is installed, ensure the "acl" rule is present on all file and directory selection
lists.

## 1.362 OL08-00-040320 The graphical display manager must not be installed on OL 8 unless approved. (Manual)

Level: CAT II

Document the requirement for a display server with the ISSO or remove the related
packages with the following example command:

```text
$ sudo rpm -e xorg-x11-server-common
```

## 1.363 OL08-00-040321 The graphical display manager must not be the default target on OL 8 unless approved. (Manual)

Level: CAT II

Document the requirement for a graphical user interface with the ISSO or reinstall the
operating system without the graphical user interface. If reinstallation is not feasible,
then continue with the following procedure:
Open an SSH session and enter the following commands:

```text
$ sudo systemctl set-default multi-user.target
```

A reboot is required for the changes to take effect.

## 1.364 OL08-00-040330 OL 8 network interfaces must not be in promiscuous mode. (Manual)

Level: CAT II

Configure network interfaces to turn off promiscuous mode unless approved by the
ISSO and documented.
Set the promiscuous mode of an interface to "off" with the following command:

```text
$ sudo ip link set dev <devicename> multicast off promisc off
```

## 1.365 OL08-00-040340 OL 8 remote X connections for interactive users must be disabled unless to fulfill documented and validated mission requirements. (Manual)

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
$ sudo systemctl restart sshd
```

## 1.366 OL08-00-040341 The OL 8 SSH daemon must prevent remote hosts from connecting to the proxy display. (Manual)

Level: CAT II

Configure the OL 8 SSH daemon to prevent remote hosts from connecting to the proxy
display.
Edit the "/etc/ssh/sshd_config" file to uncomment or add the line for the
"X11UseLocalhost" keyword and set its value to "yes" (this file may be named differently
or be in a different location if using a version of SSH that is provided by a third-party
vendor):

```text
X11UseLocalhost yes
```

## 1.367 OL08-00-040342 OL 8 SSH server must be configured to use only FIPS-validated key exchange algorithms. (Manual)

Level: CAT II

Configure the SSH server to use only FIPS-validated key exchange algorithms by
adding or modifying the following line in "/etc/crypto-policies/back-
ends/opensshserver.config":

```text
-oKexAlgorithms=ecdh-sha2-nistp256,ecdh-sha2-nistp384,ecdh-sha2-nistp521,diffie-hellman-group-exchange-sha256,diffie-hellman-group14-sha256,diffie-hellman-group16-sha512,diffie-hellman-group18-sha512
```

A reboot is required for the changes to take effect.

## 1.368 OL08-00-040350 If the Trivial File Transfer Protocol (TFTP) server is required, the OL 8 TFTP daemon must be configured to operate in secure mode. (Manual)

Level: CAT II

Configure the TFTP daemon to operate in secure mode by adding the following line to
"/etc/xinetd.d/tftp" (or modify the line to have the required value):

```text
server_args = -s /var/lib/tftpboot
```

## 1.369 OL08-00-040360 A File Transfer Protocol (FTP) server package must not be installed unless mission essential on OL 8. (Manual)

Level: CAT I

Document the FTP server package with the ISSO as an operational requirement or
remove it from the system with the following command:

```text
$ sudo yum remove vsftpd
```

## 1.370 OL08-00-040370 OL 8 must not have the "gssproxy" package installed if not required for operational support. (Manual)

Level: CAT II

Configure OL 8 to disable nonessential capabilities by removing the "gssproxy" package
from the system with the following command:

```text
$ sudo yum remove gssproxy
```

## 1.371 OL08-00-040380 OL 8 must not have the "iprutils" package installed if not required for operational support. (Manual)

Level: CAT II

Configure OL 8 to disable non-essential capabilities by removing the "iprutils" package
from the system with the following command:

```text
$ sudo yum remove iprutils
```

## 1.372 OL08-00-040390 OL 8 must not have the "tuned" package installed if not required for operational support. (Manual)

Level: CAT II

Configure OL 8 to disable non-essential capabilities by removing the "tuned" package
from the system with the following command:

```text
$ sudo yum remove tuned
```

## 1.373 OL08-00-040400 OL 8 must prevent nonprivileged users from executing privileged functions, including disabling, circumventing, or altering implemented security safeguards/countermeasures. (Manual)

Level: CAT II

Configure OL 8 to prevent nonprivileged users from executing privileged functions,
including disabling, circumventing, or altering implemented security
safeguards/countermeasures.
Use the following command to map a new user to the "sysadm_u" role:

```text
$ sudo semanage login -a -s sysadm_u <username>
```

Use the following command to map an existing user to the "sysadm_u" role:

```text
$ sudo semanage login -m -s sysadm_u <username>
```

Use the following command to map a new user to the "staff_u" role:

```text
$ sudo semanage login -a -s staff_u <username>
```

Use the following command to map an existing user to the "staff_u" role:

```text
$ sudo semanage login -m -s staff_u <username>
```

Use the following command to map a new user to the "user_u" role:

```text
$ sudo  semanage login -a -s user_u <username>
```

Use the following command to map an existing user to the "user_u" role:

```text
$ sudo semanage login -m -s user_u <username>
```

Note: SELinux confined users mapped to sysadm_u are not allowed to log in to the
system over SSH, by default. If this is a required function, it can be configured by setting
the ssh_sysadm_login SELinux boolean to "on" with the following command:

```text
$ sudo setsebool -P ssh_sysadm_login on
```

This must be documented with the information system security officer (ISSO) as an
operational requirement.
