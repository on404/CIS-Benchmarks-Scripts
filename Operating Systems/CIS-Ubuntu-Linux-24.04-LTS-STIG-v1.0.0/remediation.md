# Remediation steps - CIS Ubuntu Linux 24.04 LTS STIG Benchmark v1.0.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 UBTU-24-90890 The operating system must use cryptographic mechanisms to protect the integrity of audit tools. (Automated)

Level: CAT II

Configure AIDE to protect the integrity of audit tools:
Add or modify the following lines in the "/etc/aide/aide.conf" file:

```text
# Audit Tools
/sbin/auditctl p+i+n+u+g+s+b+acl+xattrs+sha512
/sbin/auditd p+i+n+u+g+s+b+acl+xattrs+sha512
/sbin/ausearch p+i+n+u+g+s+b+acl+xattrs+sha512
/sbin/aureport p+i+n+u+g+s+b+acl+xattrs+sha512
/sbin/autrace p+i+n+u+g+s+b+acl+xattrs+sha512
/sbin/augenrules p+i+n+u+g+s+b+acl+xattrs+sha512
```

## 1.2 UBTU-24-100010 The operating system must not have the "systemd-timesyncd" package installed. (Automated)

Level: CAT III

The "systemd-timesyncd" package will be uninstalled as part of the "chrony" package
install. The remaining configuration files for "systemd-timesyncd" must be purged from
the operating system:

```text
$ sudo apt-get purge systemd-timesyncd
```

## 1.3 UBTU-24-100020 The operating system must not have the "ntp" package installed. (Automated)

Level: CAT III

Uninstall the "ntp" package by using the following command:

```text
$ sudo apt-get purge ntp
```

## 1.4 UBTU-24-100030 The operating system must not have the "telnet" package installed. (Automated)

Level: CAT I

Remove the "telnetd" package by using the following command:

```text
$ sudo apt-get remove telnetd
```

## 1.5 UBTU-24-100040 The operating system must not have the "rsh-server" package installed. (Automated)

Level: CAT I

Remove the "rsh-server" package by using the following command:

```text
$ sudo apt-get remove rsh-server
```

## 1.6 UBTU-24-100100 The operating system must use a file integrity tool to verify correct operation of all security functions. (Automated)

Level: CAT II

Install the "aide" package:

```text
$ sudo apt install aide
```

## 1.7 UBTU-24-100110 The operating system must configure AIDE to perform file integrity checking on the file system. (Manual)

Level: CAT II

Initialize AIDE (this will take a few minutes):

```text
$ sudo aideinit
Running aide --init..
```

The new database will need to be renamed to be read by AIDE:

```text
$ sudo cp -p /var/lib/aide/aide.db.new /var/lib/aide/aide.db
```

Perform a manual check:

```text
$ sudo aide -c /etc/aide/aide.conf --check
```

Example output:

```text
...
Start timestamp: 2024-10-30 14:22:38 -0400 (AIDE 0.18.6)
AIDE found differences between database and filesystem!!
...
Done.
```

## 1.8 UBTU-24-100120 The operating system must be configured so that the script that runs each 30 days or less to check file integrity is the default. (Manual)

Level: CAT II

The cron file for AIDE is fairly complex as it creates the report. This file is installed with
the "aide-common" package, and the default can be restored by copying it from the
package:
Download the original package to the /tmp dir:

```text
$ cd /tmp; apt download aide-common
```

Extract the aide script to its original place:

```text
$ dpkg-deb --fsys-tarfile /tmp/aide-common_*.deb | sudo tar -x --wildcards ./usr/share/aide/config/cron.daily/dailyaidecheck* -C /
```

Copy it to the cron.daily directory:

```text
$  sudo cp -f /usr/share/aide/config/cron.daily/aide /etc/cron.daily/dailyaidecheck*
```

## 1.9 UBTU-24-100130 The operating system must notify designated personnel if baseline configurations are changed in an unauthorized manner. The file integrity tool must notify the system administrator when changes to the baseline configuration or anomalies in the operation of any security functions are discovered. (Automated)

Level: CAT II

Configure AIDE to notify designated personnel if baseline configurations are changed in
an unauthorized manner.
Add or modify the following line in the "/etc/default/aide" file:

```text
SILENTREPORTS=no
```

## 1.10 UBTU-24-100200 The operating system must be configured to preserve log records from failure events. (Automated)

Level: CAT II

Install the log service by using the following command:

```text
$ sudo apt-get install rsyslog
```

Enable and activate the log service by using the following command:

```text
$ sudo systemctl enable rsyslog.service --now
```

## 1.11 UBTU-24-100300 The operating system must have an application firewall installed in order to control remote access methods. (Automated)

Level: CAT II

Install the Uncomplicated Firewall by using the following command:

```text
$ sudo apt install -y ufw
```

## 1.12 UBTU-24-100310 The operating system must enable and run the Uncomplicated Firewall (ufw). (Automated)

Level: CAT II

Enable the ufw by using the following command:

```text
$ sudo ufw enable
```

## 1.13 UBTU-24-100400 The operating system must have the "auditd" package installed. (Automated)

Level: CAT II

Install the "auditd" package by using the following command:

```text
$ sudo apt-get install auditd
```

## 1.14 UBTU-24-100410 The operating system must produce audit records and reports containing information to establish when, where, what type, the source, and the outcome for all DOD-defined auditable events and actions in near real time. (Automated)

Level: CAT II

Verify the "auditd.service" is enabled and active by using the following commands:

```text
$ systemctl is-enabled auditd.service
enabled
$ systemctl is-active auditd.service
active
```

If the "auditd.service" is not enabled and active, this is a finding.
Enable and start the "auditd.service" by using the following command:

```text
$ sudo systemctl enable auditd.service --now
```

## 1.15 UBTU-24-100450 The operating system audit event multiplexor must be configured to offload audit logs onto a different system from the system being audited. (Automated)

Level: CAT III

Configure the audit event multiplexor to offload audit records to a different system from
the system being audited.
Install the "audisp-plugins" package by using the following command:

```text
$ sudo apt-get install audispd-plugins
```

Set the audisp-remote plugin as active by editing the "/etc/audit/plugins.d/au-
remote.conf" file:

```text
$ sudo sed -i -E 's/active\s*=\s*no/active = yes/' /etc/audit/plugins.d/au-remote.conf
```

Set the IP address of the remote system by editing the "/etc/audit/audisp-remote.conf"
file:

```text
$ sudo sed -i -E 's/(remote_server\s*=).*/\1 <remote_server_ip_address>/' /etc/audit/audisp-remote.conf
```

Restart the "auditd.service" for the changes to take effect:

```text
$ sudo systemctl restart auditd.service
```

## 1.16 UBTU-24-100500 The operating system must have the "apparmor" package installed. (Automated)

Level: CAT II

Install the "appArmor" package by using the following command:

```text
$ sudo apt-get install apparmor
```

## 1.17 UBTU-24-100510 The operating system must be configured to use AppArmor. (Automated)

Level: CAT II

Enable and start "apparmor.service" by using the following command:

```text
$ sudo systemctl enable apparmor.service --now
```

Note: AppArmor must have properly configured profiles for applications and home
directories. All configurations will be based on the actual system setup and organization
and normally are on a per role basis. See the AppArmor documentation for more
information on configuring profiles.

## 1.18 UBTU-24-100600 The operating system must have the "libpam-pwquality" package installed. (Automated)

Level: CAT II

Install the "pam_pwquality" package by using the following command:

```text
$ sudo apt install -y libpam-pwquality
```

## 1.19 UBTU-24-100650 The operating system must have the "SSSD" package installed. (Automated)

Level: CAT II

Install the sssd.service and the required pam packages with the following commands:

```text
$ sudo apt install -y sssd
$ sudo apt install -y libpam-sss
$ sudo apt install -y libnss-sss
```

## 1.20 UBTU-24-100660 The operating system must use the "SSSD" package for multifactor authentication services. (Automated)

Level: CAT II

Enable the "sssd.service to start automatically on reboot with the following command:

```text
$ sudo systemctl enable sssd.service
```

ensure the "sssd" service is running

```text
$ sudo systemctl start sssd.service
```

## 1.21 UBTU-24-100700 The operating system must have the "chrony" package installed. (Automated)

Level: CAT III

Install the "chrony" network time protocol package using the following command:

```text
$ sudo apt install -y chrony
```

## 1.22 UBTU-24-100800 The operating system must have SSH installed. (Automated)

Level: CAT I

Install the "ssh" meta-package by using the following command:

```text
$ sudo apt install ssh
```

## 1.23 UBTU-24-100810 The operating system must use SSH to protect the confidentiality and integrity of transmitted information. (Automated)

Level: CAT I

Enable and start the "ssh.service" by using the following command:

```text
$ sudo systemctl enable ssh.service --now
```

ensure the "ssh" service is running

```text
$ sudo systemctl start ssh.service
```

## 1.24 UBTU-24-100820 The operating system must configure the SSH daemon to use FIPS 140-3-approved ciphers to prevent the unauthorized disclosure of information and/or detect changes to information during transmission. (Automated)

Level: CAT II

Configure the SSH server to only implement FIPS-approved ciphers.
Add or modify the following line in the "/etc/ssh/sshd_config" file:

```text
Ciphers aes256-gcm@openssh.com,aes128-gcm@openssh.com,aes256-ctr,aes128-ctr
```

Restart the SSH server for the changes to take effect:

```text
$ sudo systemctl restart sshd.service
```

## 1.25 UBTU-24-100830 The operating system must configure the SSH daemon to use Message Authentication Codes (MACs) employing FIPS 140-3-approved cryptographic hashes to prevent the unauthorized disclosure of information and/or detect changes to information during transmission. (Automated)

Level: CAT II

Configure the SSH server to only use MACs that employ FIPS 140-3 approved hashes.
Add or modify the following line in the "/etc/ssh/sshd_config" file:

```text
MACs hmac-sha2-512-etm@openssh.com,hmac-sha2-256-etm@openssh.com,hmac-sha2-512,hmac-sha2-256
```

Restart the SSH server for the changes to take effect:

```text
$ sudo systemctl reload sshd.service
```

## 1.26 UBTU-24-100840 The operating system SSH server must be configured to use only FIPS-validated key exchange algorithms. (Automated)

Level: CAT II

Configure the SSH server to use only FIPS-validated key exchange algorithms.
Add or modify the following line in the "/etc/ssh/sshd_config" file:

```text
KexAlgorithms ecdh-sha2-nistp521,ecdh-sha2-nistp384,ecdh-sha2-nistp256,diffie-hellman-group-exchange-sha256,diffie-hellman-group16-sha512,diffie-hellman-group14-sha256
```

Restart the SSH server for changes to take effect:

```text
$ sudo systemctl restart sshd.service
```

## 1.27 UBTU-24-100850 The operating system must configure the SSH client to use FIPS 140-3 approved ciphers to prevent the unauthorized disclosure of information and/or detect changes to information during transmission. (Automated)

Level: CAT II

Configure the operating system SSH client to use only ciphers employing FIPS 140-3
approved algorithms by updating the "/etc/ssh/ssh_config" file with the following line:

```text
Ciphers aes256-gcm@openssh.com,aes128-gcm@openssh.com,aes256-ctr,aes128-ctr
```

Restart the "ssh" service for changes to take effect:

```text
$ sudo systemctl restart ssh
```

## 1.28 UBTU-24-100860 The operating system's SSH client must be configured to use only Message Authentication Codes (MACs) employing FIPS 140-3 validated cryptographic hash algorithms. (Automated)

Level: CAT II

Configure the operating system's SSH client to use only MACs employing FIPS 140-3
approved algorithms by updating the "/etc/ssh/ssh_config" file with the following line:

```text
MACs hmac-sha2-512-etm@openssh.com,hmac-sha2-256-etm@openssh.com,hmac-sha2-512,hmac-sha2-256
```

Restart the "ssh" service for changes to take effect:

```text
$ sudo systemctl restart ssh
```

## 1.29 UBTU-24-100900 The operating system must accept personal identity verification (PIV) credentials. (Automated)

Level: CAT II

Install the "opensc-pkcs11" package by using the following command:

```text
$ sudo apt-get install opensc-pkcs11
```

## 1.30 UBTU-24-100910 The operating system must accept Personal Identity Verification (PIV) credentials managed through the Privileged Access Management (PAM) framework. (Automated)

Level: CAT II

Install the "libpam-pkcs11" package by using the following command:

```text
$ sudo apt-get install libpam-pkcs11
```

## 1.31 UBTU-24-101000 The operating system must allow users to directly initiate a session lock for all connection types. (Automated)

Level: CAT II

Install the "vlock" package by using the following command:

```text
$ sudo apt-get install vlock
```

## 1.32 UBTU-24-102000 The operating system, when booted, must require authentication upon booting into single-user and maintenance modes. (Automated)

Level: CAT I

Configure the operating system to require a password for authentication upon booting
into single-user and maintenance modes.
Generate an encrypted (grub) password for root by using the following command:

```text
$ grub-mkpasswd-pbkdf2
Enter Password:
Reenter Password:
PBKDF2 hash of your password is grub.pbkdf2.sha512.10000.03255F190F0E2F7B4F0D1C3216012309162F022A7A636771
```

Using the hash from the output, modify the "/etc/grub.d/40_custom" file by using the
following command to add a boot password:

```text
$ sudo sed -i '$i set superusers=\"root\"\npassword_pbkdf2 root <hash>' /etc/grub.d/40_custom
```

where is the hash generated by grub-mkpasswd-pbkdf2 command.
Generate an updated "grub.conf" file with the new password by using the following
command:

```text
$ sudo update-grub
```

## 1.33 UBTU-24-102010 The operating system must initiate session audits at system startup. (Automated)

Level: CAT II

Configure the operating system to produce audit records at system startup.
Edit the "/etc/default/grub" file and add "audit=1" to the "GRUB_CMDLINE_LINUX"
option.

```text
GRUB_CMDLINE_LINUX="audit=1"
```

To update the grub config file, run:

```text
$ sudo update-grub
```

## 1.34 UBTU-24-200000 The operating system must limit the number of concurrent sessions to ten for all accounts and/or account types. (Automated)

Level: CAT III

Configure the operating system to limit the number of concurrent sessions to 10 for all
accounts and/or account types.
Add or modify the following line at the top of the "/etc/security/limits.conf" file or in a
".conf" file defined in /etc/security/limits.d/:

```text
* hard maxlogins 10
```

## 1.35 UBTU-24-200020 The operating system must initiate a graphical session lock after 15 minutes of inactivity. (Automated)

Level: CAT II

Configure the operating system to lock the current graphical user interface session after
10 minutes of inactivity.
Set the following settings to allow graphical user interface session lock to initiate after
10 minutes of inactivity:

```text
$ gsettings set org.gnome.desktop.screensaver lock-enabled true
$ gsettings set org.gnome.desktop.screensaver lock-delay 0
$ gsettings set org.gnome.desktop.session idle-delay 600
```

## 1.36 UBTU-24-200040 The operating system must retain a user's session lock until that user reestablishes access using established identification and authentication procedures. (Automated)

Level: CAT II

Configure the operating system to allow a user to lock the current graphical user
interface session.
Set the "lock-enabled" setting to allow graphical user interface session locks with the
following command:

```text
$ gsettings set org.gnome.desktop.screensaver lock-enabled true
```

## 1.37 UBTU-24-200060 The operating system must automatically terminate a user session after inactivity timeouts have expired. (Automated)

Level: CAT II

Configure the operating system to automatically terminate a user session after inactivity
timeouts have expired or at shutdown.
Create the file "/etc/profile.d/99-terminal_tmout.sh" file if it does not exist.
Modify or append the following line in the "/etc/profile.d/99-terminal_tmout.sh " file:

```text
TMOUT=600
```

This will set a timeout value of 10 minutes for all future sessions.
To set the timeout for the current sessions, execute the following command over the
terminal session:

```text
$ export TMOUT=600
```

## 1.38 UBTU-24-200090 The operating system must monitor remote access methods. (Automated)

Level: CAT II

Configure the operating system to monitor all remote access methods.
Add or modify the following line in the "/etc/rsyslog.d/50-default.conf" file:

```text
auth.*,authpriv.* /var/log/secure
daemon.* /var/log/messages
```

Restart "rsyslog.service" for the changes to take effect by using the following command:

```text
$ sudo systemctl restart rsyslog.service
```

## 1.39 UBTU-24-200250 The operating system must automatically expire temporary accounts within 72 hours. (Manual)

Level: CAT II

Configure the operating system to expire temporary accounts after 72 hours by using
the following command:

```text
$ sudo chage -E $(date -d +3days +%Y-%m-%d) <temporary_account_name>
```

## 1.40 UBTU-24-200260 The operating system must disable account identifiers (individuals, groups, roles, and devices) after 35 days of inactivity. (Automated)

Level: CAT II

Configure the operating system to disable account identifiers after 35 days of inactivity
after the password expiration.
Run the following command to change the configuration for adduser:

```text
$ sudo useradd -D -f 35
```

Note: DOD recommendation is 35 days, but a lower value is acceptable. The value "0"
will disable the account immediately after the password expires.

## 1.41 UBTU-24-200280 The operating system must generate audit records for all account creations, modifications, disabling, and termination events that affect /etc/passwd. (Automated)

Level: CAT II

Configure the audit system to generate audit records for all account creations,
modifications, disabling, and termination events that affect "/etc/passwd".
Add or modify the following line to "/etc/audit/rules.d/stig.rules":

```text
-w /etc/passwd -p wa -k usergroup_modification
```

To reload the rules file, issue the following command:

```text
$ sudo augenrules --load
```

Note: The "-k " at the end of the line gives the rule a unique meaning to help during an
audit investigation. The does not need to match the example above.

## 1.42 UBTU-24-200290 The operating system must generate audit records for all account creations, modifications, disabling, and termination events that affect /etc/group. (Automated)

Level: CAT II

Configure the operating system to generate audit records for all account creations,
modifications, disabling, and termination events that affect "/etc/group".
Add or modify the following line to "/etc/audit/rules.d/stig.rules":

```text
-w /etc/group -p wa -k usergroup_modification
```

To reload the rules file, issue the following command:

```text
$ sudo augenrules --load
```

Note: The "-k " at the end of the line gives the rule a unique meaning to help during an
audit investigation. The does not need to match the example above.

## 1.43 UBTU-24-200300 The operating system must generate audit records for all account creations, modifications, disabling, and termination events that affect /etc/shadow. (Automated)

Level: CAT II

Configure the audit system to generate audit records for all account creations,
modifications, disabling, and termination events that affect "/etc/shadow".
Add or modify the following line to "/etc/audit/rules.d/stig.rules":

```text
-w /etc/shadow -p wa -k usergroup_modification
```

To reload the rules file, issue the following command:

```text
$ sudo augenrules --load
```

Note: The "-k " at the end of the line gives the rule a unique meaning to help during an
audit investigation. The does not need to match the example above.

## 1.44 UBTU-24-200310 The operating system must generate audit records for all account creations, modifications, disabling, and termination events that affect /etc/gshadow. (Automated)

Level: CAT II

Configure the audit system to generate audit records for all account creations,
modifications, disabling, and termination events that affect "/etc/gshadow".
Add or modify the following line to "/etc/audit/rules.d/stig.rules":

```text
-w /etc/gshadow -p wa -k usergroup_modification
```

To reload the rules file, issue the following command:

```text
$ sudo augenrules --load
```

Note: The "-k " at the end of the line gives the rule a unique meaning to help during an
audit investigation. The does not need to match the example above.

## 1.45 UBTU-24-200320 The operating system must generate audit records for all account creations, modifications, disabling, and termination events that affect /etc/opasswd. (Automated)

Level: CAT II

Configure the audit system to generate audit records for all account creations,
modifications, disabling, and termination events that affect "/etc/security/opasswd".
Add or modify the following line to "/etc/audit/rules.d/stig.rules":

```text
-w /etc/security/opasswd -p wa -k usergroup_modification
```

To reload the rules file, issue the following command:

```text
$ sudo augenrules --load
```

Note: The "-k " at the end of the line gives the rule a unique meaning to help during an
audit investigation. The does not need to match the example above.

## 1.46 UBTU-24-200580 The operating system must prevent all software from executing at higher privilege levels than users executing the software and the audit system must be configured to audit the execution of privileged functions. (Automated)

Level: CAT II

Configure the audit system to audit the execution of all privileged functions.
Add or modify the following lines in the "/etc/audit/rules.d/stig.rules" file:

```text
-a always,exit -F arch=b64 -S execve -C uid!=euid -F euid=0 -k execpriv
-a always,exit -F arch=b64 -S execve -C gid!=egid -F egid=0 -k execpriv
-a always,exit -F arch=b32 -S execve -C uid!=euid -F euid=0 -k execpriv
-a always,exit -F arch=b32 -S execve -C gid!=egid -F egid=0 -k execpriv
```

To reload the rules file, issue the following command:

```text
$ sudo augenrules --load
```

Note: The "-k " at the end of the line gives the rule a unique meaning to help during an
audit investigation. The does not need to match the example above.

## 1.47 UBTU-24-200610 The operating system must automatically lock an account until the locked account is released by an administrator when three unsuccessful logon attempts have been made. (Automated)

Level: CAT III

Configure the operating system to utilize the "pam_faillock" module.
Add or modify the following lines in the "/etc/pam.d/common-auth" file, below the "auth"
definition for "pam_unix.so":

```text
auth     [default=die]  pam_faillock.so authfail
auth     sufficient          pam_faillock.so authsucc
```

Configure the "pam_faillock" module to use the following options.
Add or modify the following lines in the "/etc/security/faillock.conf" file:

```text
audit
silent
deny = 3
fail_interval = 900
unlock_time = 0
```

## 1.48 UBTU-24-200640 The operating system must display the Standard Mandatory DOD Notice and Consent Banner before granting local access to the system via a graphical user logon. (Manual)

Level: CAT II

Configure the operating system to display the Standard Mandatory DOD Notice and
Consent Banner before granting access via an SSH logon.
Set the parameter Banner in "/etc/ssh/sshd_config" to point to the "/etc/issue.net" file:

```text
$ sudo sed -i '/^Banner/d' /etc/ssh/sshd_config
$ sudo sed -i '$aBanner /etc/issue.net' /etc/ssh/sshd_config
```

Either create the file containing the banner or replace the text in the file with the
Standard Mandatory DOD Notice and Consent Banner. The DOD required text is:

```text
"You are accessing a U.S. Government (USG) Information System (IS) that is provided for USG-authorized use only.
By using this IS (which includes any device attached to this IS), you consent to the following conditions:
-The USG routinely intercepts and monitors communications on this IS for purposes including, but not limited to, penetration testing, COMSEC monitoring, network operations and defense, personnel misconduct (PM), law enforcement (LE), and counterintelligence (CI) investigations.
-At any time, the USG may inspect and seize data stored on this IS. -Communications using, or data stored on, this IS are not private, are subject to routine monitoring, interception, and search, and may be disclosed or used for any USG-authorized purpose.
-This IS includes security measures (e.g., authentication and access controls) to protect USG interests--not for your personal benefit or privacy. -Notwithstanding the above, using this IS does not constitute consent to PM, LE or CI investigative searching or monitoring of the content of privileged communications, or work product, related to personal representation or services by attorneys, psychotherapists, or clergy, and their assistants. Such communications and work product are private and confidential. See User Agreement for details."
```

Restart the SSH daemon for the changes to take effect and then signal the SSH server
to reload the configuration file:

```text
$ sudo systemctl -s SIGHUP kill sshd
```

## 1.49 UBTU-24-200650 The operating system must enable the graphical user logon banner to display the Standard Mandatory DOD Notice and Consent Banner before granting local access to the system via a graphical user logon. (Automated)

Level: CAT II

Configure the operating system to display the Standard Mandatory DOD Notice and
Consent Banner before granting access to the operating system via a graphical user
logon.
Add or modify the following line in the "/etc/gdm3/greeter.dconf-defaults" file:

```text
[org/gnome/login-screen]
banner-message-enable=true
```

Update GDM with the new configuration by using the following commands:

```text
$ sudo dconf update
$ sudo systemctl restart gdm3
```

## 1.50 UBTU-24-200660 The operating system must display the Standard Mandatory DOD Notice and Consent Banner before granting local access to the system via a graphical user logon. (Manual)

Level: CAT II

Configure the operating system to display the Standard Mandatory DOD Notice and
Consent Banner before granting access to the operating system via a graphical user
logon.
Edit the "/etc/gdm3/greeter.dconf-defaults" file.
Set the "banner-message-text" line to contain the appropriate banner message text as
shown below:

```text
banner-message-text='You are accessing a U.S. Government (USG) Information System (IS) that is provided for USG-authorized use only.\n\nBy using this IS (which includes any device attached to this IS), you consent to the following conditions:\n\n-The USG routinely intercepts and monitors communications on this IS for purposes including, but not limited to, penetration testing, COMSEC monitoring, network operations and defense, personnel misconduct (PM), law enforcement (LE), and counterintelligence (CI) investigations.\n\n-At any time, the USG may inspect and seize data stored on this IS.\n\n-Communications using, or data stored on, this IS are not private, are subject to routine monitoring, interception, and search, and may be disclosed or used for any USG-authorized purpose.\n\n-This IS includes security measures (e.g., authentication and access controls) to protect USG interests--not for your personal benefit or privacy.\n\n-Notwithstanding the above, using this IS does not constitute consent to PM, LE or CI investigative searching or monitoring of the content of privileged communications, or work product, related to personal representation or services by attorneys, psychotherapists, or clergy, and their assistants. Such communications and work product are private and confidential. See User Agreement for details.'
```

Update the GDM with the new configuration:

```text
$ sudo dconf update
$ sudo systemctl restart gdm3
```

## 1.51 UBTU-24-200680 Ubuntu 24.04 LTS must be configured to enforce the acknowledgement of the Standard Mandatory DOD Notice and Consent Banner for all SSH connections. (Manual)

Level: CAT II

Configure Ubuntu 24.04 LTS to prompt a user to acknowledge the Standard Mandatory
DOD Notice and Consent Banner before granting access:

```text
$ sudo vi /etc/profile.d/ssh_confirm.sh
#!/bin/bash
if [ -n "$SSH_CLIENT" ] || [ -n "$SSH_TTY" ]; then
        while true; do
                read -p "
You are accessing a U.S. Government (USG) Information System (IS) that is provided for USG-authorized use only.
By using this IS (which includes any device attached to this IS), you consent to the following conditions:
-The USG routinely intercepts and monitors communications on this IS for purposes including, but not limited to, penetration testing, COMSEC monitoring, network operations and defense, personnel misconduct (PM), law enforcement (LE), and counterintelligence (CI) investigations.
-At any time, the USG may inspect and seize data stored on this IS. -Communications using, or data stored on, this IS are not private, are subject to routine monitoring, interception, and search, and may be disclosed or used for any USG-authorized purpose.
-This IS includes security measures (e.g., authentication and access controls) to protect USG interests--not for your personal benefit or privacy. -Notwithstanding the above, using this IS does not constitute consent to PM, LE or CI investigative searching or monitoring of the content of privileged communications, or work product, related to personal representation or services by attorneys, psychotherapists, or clergy, and their assistants. Such communications and work product are private and confidential. See User Agreement for details.
Do you agree? [y/N] " yn
                case $yn in
                        [Yy]* ) break ;;
                        [Nn]* ) exit 1 ;;
                esac
        done
fi
```

Note: The "ssh_confirm.sh" script is provided as a supplemental file to this document.

## 1.52 UBTU-24-300001 The operating system must be configured so that the Advance Package Tool (APT) prevents the installation of patches, service packs, device drivers, or operating system components without verification they have been digitally signed using a certificate that is recognized and approved by the organization. (Automated)

Level: CAT III

Configure APT to prevent the installation of patches, service packs, device drivers, or
Ubuntu 24.04 LTS components without verification they have been digitally signed using
a certificate recognized and approved by the organization.
Remove/update any APT configuration files that contain the variable
"AllowUnauthenticated" to "false" or remove "AllowUnauthenticated" entirely from each
file. Below is an example of setting the "AllowUnauthenticated" variable to "false":

```text
APT::Get::AllowUnauthenticated "false";
```

## 1.53 UBTU-24-300006 The operating system library files must have mode "755" or less permissive. (Automated)

Level: CAT II

Configure the library files to be protected from unauthorized access. Run the following
command:

```text
$ sudo find /lib /lib64 /usr/lib -perm /022 -type f -exec chmod 755 '{}' \;
```

## 1.54 UBTU-24-300007 The operating system library files must be owned by "root". (Automated)

Level: CAT II

Configure the operating system library files to be protected from unauthorized access.
Run the following command:

```text
$ sudo find /lib /usr/lib /lib64 ! -user root -type f -exec chown root '{}' \;
```

## 1.55 UBTU-24-300008 The operating system library directories must be owned by "root". (Automated)

Level: CAT II

Configure the library files and their respective parent directories to be protected from
unauthorized access. Run the following command:

```text
$ sudo find /lib /usr/lib /lib64 ! -user root -type d -exec chown root '{}' \;
```

## 1.56 UBTU-24-300009 The operating system library files must be group-owned by "root". (Automated)

Level: CAT II

Configure the operating system library files to be protected from unauthorized access.
Run the following command, replacing "[FILE]" with any system command file not
group-owned by "root" or a required system account:

```text
$ sudo chgrp root [FILE]
```

## 1.57 UBTU-24-300010 The operating system library directories must be group-owned by "root". (Automated)

Level: CAT II

Configure the operating system library directories to be protected from unauthorized
access. Run the following command:

```text
$ sudo find /lib /usr/lib /lib64 ! -group root -type d -exec chgrp root '{}' \;
```

## 1.58 UBTU-24-300011 The operating system must have system commands set to a mode of "755" or less permissive. (Automated)

Level: CAT II

Configure the operating system commands to be protected from unauthorized access.
Run the following command:

```text
$ sudo find /bin /sbin /usr/bin /usr/sbin /usr/local/bin /usr/local/sbin -perm /022 -type f -exec chmod 755 '{}' \;
```

## 1.59 UBTU-24-300012 The operating system must have system commands owned by "root" or a system account. (Automated)

Level: CAT II

Configure the system commands and their respective parent directories to be protected
from unauthorized access. Run the following command, replacing "[FILE]" with any
system command file not owned by "root" or a required system account:

```text
$ sudo chown root [FILE]
```

## 1.60 UBTU-24-300013 The operating system must have system commands group-owned by "root" or a system account. (Automated)

Level: CAT II

Configure the operating system commands to be protected from unauthorized access.
Run the following command, replacing "[FILE]" with any system command file not
group-owned by "root" or a required system account:

```text
$ sudo chgrp root [SYSTEMACCOUNT] [FILE]
```

## 1.61 UBTU-24-300014 The operating system must prevent the use of dictionary words for passwords. (Automated)

Level: CAT II

Configure the operating system to prevent the use of dictionary words for passwords.
Add or modify the following line in the "/etc/security/pwquality.conf" file:

```text
dictcheck = 1
```

## 1.62 UBTU-24-300016 The operating system must be configured so that when passwords are changed or new passwords are established, pwquality must be used. (Automated)

Level: CAT II

Configure the operating system to use "pwquality" to enforce password complexity
rules.
Add or modify the following line in the "/etc/security/pwquality.conf" file:

```text
enforcing = 1
```

Add or modify the following line in the "/etc/pam.d/common-password" file:

```text
password requisite pam_pwquality.so retry=3
```

Note: The value of "retry" should be between "1" and "3".

## 1.63 UBTU-24-300017 The operating system must enforce a delay of at least four seconds between logon prompts following a failed logon attempt. (Automated)

Level: CAT III

Configure the operating system to enforce a delay of at least four seconds between
logon prompts following a failed logon attempt.
Add or modify the following line in the "/etc/pam.d/common-auth" file:

```text
auth     required     pam_faildelay.so     delay=4000000
```

## 1.64 UBTU-24-300021 The operating system must require users to reauthenticate for privilege escalation or when changing roles. (Automated)

Level: CAT II

Remove any occurrence of "NOPASSWD" or "!authenticate" found in "/etc/sudoers" file
or files in the "/etc/sudoers.d" directory.

## 1.65 UBTU-24-300022 The operating system must be configured so that remote X connections are disabled, unless to fulfill documented and validated mission requirements. (Automated)

Level: CAT I

Configure the SSH server to disable X11 forwarding.
Add or modify the following line in the "/etc/ssh/sshd_config" file:

```text
X11Forwarding no
```

Restart the SSH daemon for the changes to take effect:

```text
$ sudo systemctl restart sshd.service
```

## 1.66 UBTU-24-300023 The operating system SSH daemon must prevent remote hosts from connecting to the proxy display. (Automated)

Level: CAT II

Configure the SSH server to prevent remote hosts from connecting to the proxy display.
Add or modify the following line in the "/etc/ssh/sshd_config" file:

```text
X11UseLocalhost yes
```

Restart the SSH daemon for the changes to take effect:

```text
$ sudo systemctl restart sshd.service
```

## 1.67 UBTU-24-300024 Ubuntu 24.04 LTS must display the date and time of the last successful account logon upon logon. (Automated)

Level: CAT III

Configure Ubuntu 24.04 LTS to provide users with feedback on when account accesses
last occurred by setting the required configuration options in "/etc/pam.d/login".
Add the following line to the top of "/etc/pam.d/login":

```text
session     required      pam_lastlog.so showfailed
```

## 1.68 UBTU-24-300025 The operating system must disable the x86 Ctrl-Alt-Delete key sequence if a graphical user interface is installed. (Automated)

Level: CAT I

Configure the operating system to disable the Ctrl-Alt-Delete sequence when using a
graphical user interface:

```text
$ gsettings set org.gnome.settings-daemon.plugins.media-keys logout []
```

Update the dconf settings:

```text
$ sudo dconf update
```

## 1.69 UBTU-24-300026 The operating system must disable the x86 Ctrl-Alt-Delete key sequence. (Automated)

Level: CAT I

Configure the system to disable the Ctrl-Alt-Delete sequence for the command line with
the following commands:

```text
$ sudo systemctl disable ctrl-alt-del.target
[...]
$ sudo systemctl mask ctrl-alt-del.target
Created symlink /etc/systemd/system/ctrl-alt-del.target ? /dev/null.
```

Reload the daemon to take effect:

```text
$ sudo systemctl daemon-reload
```

## 1.70 UBTU-24-300027 The operating system must not have accounts configured with blank or null passwords. (Automated)

Level: CAT I

Configure all accounts on the system to have a password or lock the account by using
the following commands:
Set the account password:

```text
$ sudo passwd <username>
```

Or lock the account:

```text
$ sudo passwd -l <username>
```

## 1.71 UBTU-24-300028 The operating system must not allow accounts configured in Pluggable Authentication Modules (PAM) with blank or null passwords. (Automated)

Level: CAT I

If an account is configured for password authentication but does not have an assigned
password, it is possible to log on to the account without authenticating.
Remove any instances of the "nullok" option in "/etc/pam.d/common-password" to
prevent logons with empty passwords.

## 1.72 UBTU-24-300029 The operating system must generate audit records for all events that affect the systemd journal files. (Automated)

Level: CAT II

Configure the audit system to generate audit records for events that affect
"/var/log/journal".
Add or modify the following line to "/etc/audit/rules.d/stig.rules":

```text
-w /var/log/journal -p wa -k systemd_journal
```

To reload the rules file, issue the following command:

```text
$ sudo augenrules --load
```

Note: The "-k " at the end of the line gives the rule a unique meaning to help during an
audit investigation. The does not need to match the example above.

## 1.73 UBTU-24-300030 The operating system default filesystem permissions must be defined in such a way that all authenticated users can read and modify only their own files. (Automated)

Level: CAT II

Configure the operating system to define the default permissions for all authenticated
users in such a way that the user can read and modify only their own files.
Add or modify the following line in the "/etc/login.defs" file:

```text
UMASK 077
```

## 1.74 UBTU-24-300031 The operating system must not allow unattended or automatic login via SSH. (Automated)

Level: CAT I

Configure the SSH server to not allow unattended or automatic login to the system.
Add or modify the following lines in the "/etc/ssh/sshd_config" file:

```text
PermitEmptyPasswords no
PermitUserEnvironment no
```

Restart the SSH daemon for the changes to take effect:

```text
$ sudo systemctl restart sshd.service
```

## 1.75 UBTU-24-300039 The operating system must disable automatic mounting of Universal Serial Bus (USB) mass storage driver. (Automated)

Level: CAT II

Configure the operating system to disable using the USB storage kernel module.
Create and/or append a custom file under "/etc/modprobe.d/" to contain the following:

```text
$ sudo su -c "echo install usb-storage /bin/true >> /etc/modprobe.d/DISASTIG.conf"
```

Configure the operating system to disable the ability to use USB mass storage devices.

```text
$ sudo su -c "echo blacklist usb-storage >> /etc/modprobe.d/DISASTIG.conf"
```

## 1.76 UBTU-24-300041 The operating system must be configured to prohibit or restrict the use of functions, ports, protocols, and/or services, as defined in the PPSM CAL and vulnerability assessments. (Manual)

Level: CAT II

Add all ports, protocols, or services allowed by the PPSM CLSA by using the following
command:

```text
$ sudo ufw allow <direction> <port/protocol/service>
```

Where the direction is "in" or "out" and the port is the one corresponding to the protocol
or service allowed.
To deny access to ports, protocols, or services, use:

```text
$ sudo ufw deny <direction> <port/protocol/service>
```

## 1.77 UBTU-24-400000 The operating system must uniquely identify interactive users. (Automated)

Level: CAT II

Edit the file "/etc/passwd" and provide each interactive user account that has a duplicate
UID with a unique UID.

## 1.78 UBTU-24-400020 Ubuntu 24.04 LTS must implement smart card logins for multifactor authentication for local and network access to privileged and nonprivileged accounts. (Automated)

Level: CAT II

Configure Ubuntu 24.04 LTS to use multifactor authentication for access to accounts.
Add or update "pam_pkcs11.so" in "/etc/pam.d/common-auth" to match the following
line:

```text
auth    [success=2 default=ignore] pam_pkcs11.so
```

## 1.79 UBTU-24-400030 The operating system must implement smart card logins for multifactor authentication for local and network access to privileged and nonprivileged accounts over SSH. (Automated)

Level: CAT II

Configure the operating system to use multifactor authentication for access to accounts.
Set the sshd option "PubkeyAuthentication" to "yes" in the "/etc/ssh/sshd_config" file.

```text
PubkeyAuthentication yes
```

## 1.80 UBTU-24-400060 The operating system must electronically verify personal identity verification (PIV) credentials. (Automated)

Level: CAT II

Configure the operating system to do certificate status checking for multifactor
authentication.
Add or modify all "cert_policy" lines in the "/etc/pam_pkcs11/pam_pkcs11.conf" file with
the following:

```text
ocsp_on
```

## 1.81 UBTU-24-400110 The operating system must prevent direct login into the root account. (Automated)

Level: CAT II

Configure the operating system to prevent direct logins to the root account by using the
following command:

```text
$ sudo passwd -l root
```

## 1.82 UBTU-24-400220 The operating system must store only encrypted representations of passwords. (Automated)

Level: CAT II

Configure the operating system to store encrypted representations of passwords.
Add or modify the following line in the "/etc/pam.d/common-password" file:

```text
password [success=1 default=ignore] pam_unix.so obscure sha512 shadow remember=5 rounds=100000
```

## 1.83 UBTU-24-400260 The operating system must enforce password complexity by requiring at least one uppercase character be used. (Automated)

Level: CAT II

Configure the operating system to enforce password complexity by requiring that at
least one uppercase character be used.
Add or modify the following line in the "/etc/security/pwquality.conf" file:

```text
ucredit = -1
```

## 1.84 UBTU-24-400270 The operating system must enforce password complexity by requiring at least one lowercase character be used. (Automated)

Level: CAT II

Configure the operating system to enforce password complexity by requiring that at
least one lowercase character be used.
Add or modify the following line in the "/etc/security/pwquality.conf" file:

```text
lcredit = -1
```

## 1.85 UBTU-24-400280 The operating system must enforce password complexity by requiring that at least one numeric character be used. (Automated)

Level: CAT II

Configure the operating system to enforce password complexity by requiring that at
least one numeric character be used.
Add or modify the following line in the "/etc/security/pwquality.conf" file:

```text
dcredit = -1
```

## 1.86 UBTU-24-400290 The operating system must require the change of at least eight characters when passwords are changed. (Automated)

Level: CAT II

Configure the operating system to require the change of at least eight characters when
passwords are changed.
Add or modify the following line in the "/etc/security/pwquality.conf" file:

```text
difok = 8
```

## 1.87 UBTU-24-400300 The operating system must enforce 24 hours/one day as the minimum password lifetime. Passwords for new users must have a 24 hours/one day minimum password lifetime restriction. (Automated)

Level: CAT II

Configure the operating system to enforce a 24 hours/one day minimum password
lifetime.
Add or modify the following line in the "/etc/login.defs" file:

```text
PASS_MIN_DAYS    1
```

## 1.88 UBTU-24-400310 The operating system must enforce a 60-day maximum password lifetime restriction. Passwords for new users must have a 60-day maximum password lifetime restriction. (Automated)

Level: CAT II

Configure the operating system to enforce a 60-day maximum password lifetime.
Add or modify the following line in the "/etc/login.defs" file:

```text
PASS_MAX_DAYS    60
```

## 1.89 UBTU-24-400320 The operating system must enforce a minimum 15-character password length. (Automated)

Level: CAT II

Configure the operating system to enforce a minimum 15-character password length.
Add or modify the following line in the "/etc/security/pwquality.conf" file:

```text
minlen = 15
```

## 1.90 UBTU-24-400330 The operating system must enforce password complexity by requiring that at least one special character be used. (Automated)

Level: CAT II

Configure the operating system to enforce password complexity by requiring that at
least one special character be used.
Add or modify the following line in the "/etc/security/pwquality.conf" file:

```text
ocredit = -1
```

## 1.91 UBTU-24-400340 The operating system must be configured such that Pluggable Authentication Module (PAM) prohibits the use of cached authentications after one day. (Automated)

Level: CAT III

Configure PAM to prohibit the use of cached authentications after one day.
Add or modify the following line in the "/etc/sssd/sssd.conf" file, just below the line
"[pam]":

```text
offline_credentials_expiration = 1
```

Note: It is valid for this configuration to be in a file with a name that ends with ".conf"
and does not begin with a "." in the "/etc/sssd/conf.d/" directory instead of the
"/etc/sssd/sssd.conf" file.

## 1.92 UBTU-24-400360 Ubuntu 24.04 LTS, for PKI-based authentication, SSSD must validate certificates by constructing a certification path (which includes status information) to an accepted trust anchor. (Automated)

Level: CAT II

Configure Ubuntu 24.04 LTS, for PKI-based authentication, to validate certificates by
constructing a certification path to an accepted trust anchor.
Add or update the /etc/sssd/sssd.conf so that the following entries are in the correct
sections of the file:

```text
$ sudo vi /etc/sssd/sssd.conf
[sssd]
services = nss,pam,ssh
config_file_version = 2
[pam]
pam_cert_auth = True
[domain/example.com]
ldap_user_certificate = usercertificate;binary
certificate_verification = ca_cert,ocsp
ca_cert = /etc/ssl/certs/ca-certificates.crt
```

## 1.93 UBTU-24-400370 The operating system must map the authenticated identity to the user or group account for PKI-based authentication. (Manual)

Level: CAT I

Configure sssd to map authenticated certificates to the appropriate user group by
adding the following line to the "/etc/sssd/sssd.conf" file:

```text
ldap_user_certificate=userCertificate;binary
```

## 1.94 UBTU-24-400375 The operating system, for PKI-based authentication, Privileged Access Management (PAM) must validate certificates by constructing a certification path (which includes status information) to an accepted trust anchor. (Automated)

Level: CAT II

Configure the operating system for PKI-based authentication, to validate certificates by
constructing a certification path to an accepted trust anchor.
Add or modify all "cert_policy" lines in the "/etc/pam_pkcs11/pam_pkcs11.conf" file with
the following:

```text
cert_policy = ca,signature,ocsp_on;
```

Note: If the system is missing an "/etc/pam_pkcs11/" directory and an
"/etc/pam_pkcs11/pam_pkcs11.conf", find an example to copy into place and modify
accordingly at "/usr/share/doc/libpam-pkcs11/examples/pam_pkcs11.conf.example.gz".

## 1.95 UBTU-24-400380 The operating system for PKI-based authentication, must implement a local cache of revocation data in case of the inability to access revocation information via the network. (Automated)

Level: CAT II

Configure the operating system, for PKI-based authentication, to use local revocation
data when unable to access the network to obtain it remotely.
Add or update the "cert_policy" option in "/etc/pam_pkcs11/pam_pkcs11.conf" to include
"crl_auto" or "crl_offline".

```text
cert_policy = ca,signature,ocsp_on, crl_auto;
```

If the system is missing an "/etc/pam_pkcs11/" directory and an
"/etc/pam_pkcs11/pam_pkcs11.conf", find an example to copy into place and modify
accordingly at "/usr/share/doc/libpam-pkcs11/examples/pam_pkcs11.conf.example.gz".

## 1.96 UBTU-24-400400 The operating system must encrypt all stored passwords with a FIPS 140-3-approved cryptographic hashing algorithm. (Automated)

Level: CAT II

Configure the operating system to encrypt all stored passwords.
Add or modify the following line in the "/etc/login.defs" file:

```text
ENCRYPT_METHOD SHA512
```

## 1.97 UBTU-24-500010 The operating system must generate audit records for privileged activities, nonlocal maintenance, diagnostic sessions and other system-level access. (Automated)

Level: CAT II

Configure the audit system to audit activities performed during nonlocal maintenance
and diagnostic sessions.
Add or modify the following line in the "/etc/audit/rules.d/stig.rules" file:

```text
-w /var/log/sudo.log -p wa -k maintenance
```

To reload the rules file, issue the following command:

```text
$ sudo augenrules --load
```

Note: The "-k " at the end of the line gives the rule a unique meaning to help during an
audit investigation. The does not need to match the example above.

## 1.98 UBTU-24-500050 The operating system must use strong authenticators in establishing nonlocal maintenance and diagnostic sessions. (Automated)

Level: CAT II

Configure the operating system to use strong authentication when establishing nonlocal
maintenance and diagnostic sessions.
Add or modify the following line to /etc/ssh/sshd_config:

```text
UsePAM yes
```

Restart the SSH server for changes to take effect:

```text
$ sudo systemctl restart sshd.service
```

## 1.99 UBTU-24-600000 The operating system must immediately terminate all network connections associated with SSH traffic after a period of inactivity. (Automated)

Level: CAT II

Configure the SSH server to terminate a user session automatically after the SSH client
has become unresponsive.
Note: This setting must be applied in conjunction with UBTU-22-255040 to function
correctly.
Add or modify the following line in the "/etc/ssh/sshd_config" file:

```text
ClientAliveCountMax 1
```

Restart the SSH daemon for the changes to take effect:

```text
$ sudo systemctl restart sshd.service
```

## 1.100 UBTU-24-600010 The operating system must immediately terminate all network connections associated with SSH traffic at the end of the session or after 10 minutes of inactivity. (Automated)

Level: CAT II

Configure the SSH server to terminate a user session automatically after the SSH client
has been unresponsive for 10 minutes.
Note: This setting must be applied in conjunction with UBTU-22-255040 to function
correctly.
Add or modify the following line in the "/etc/ssh/sshd_config" file:

```text
ClientAliveInterval 600
```

Restart the SSH daemon for the changes to take effect:

```text
$ sudo systemctl restart sshd.service
```

## 1.101 UBTU-24-600030 The operating system must implement NIST FIPS-validated cryptography to protect classified information and for the following: To provision digital signatures, to generate cryptographic hashes, and to protect unclassified information requiring confidentiality and cryptographic protection in accordance with applicable federal laws, Executive Orders, directives, policies, regulations, and standards. (Automated)

Level: CAT I

Configure the operating system to run in FIPS mode. Add "fips=1" to the kernel
parameter during the operating system install.
Enabling a FIPS mode on a pre-existing system involves a number of modifications to
the operating system. Refer to the Ubuntu Pro security certification documentation for
instructions.
A subscription to the "Ubuntu Pro" plan is required to obtain the FIPS Kernel
cryptographic modules and enable FIPS.
Note: Ubuntu Pro security certification instructions can be found at:
https://ubuntu.com/security/certifications/docs/fips-enablement
The basic steps use the following commands:

```text
$ sudo pro attach <token>
$ sudo pro enable fips-updates
```

## 1.102 UBTU-24-600060 The operating system must use DOD PKI-established certificate authorities for verification of the establishment of protected sessions. (Automated)

Level: CAT II

Configure the operating system to use of DOD PKI-established certificate authorities for
verification of the establishment of protected sessions.
Edit the "/etc/ca-certificates.conf" file, adding the character "!" to the beginning of all
uncommented lines that do not start with the "!" character with the following command:

```text
$ sudo sed -i -E 's/^([^!#]+)/!\1/' /etc/ca-certificates.conf
```

Add at least one CA to the "/usr/local/share/ca-certificates" directory in the PEM format.
Update the "/etc/ssl/certs" directory with the following command:

```text
$ sudo update-ca-certificates
```

## 1.103 UBTU-24-600070 The operating system must disable kernel core dumps so that it can fail to a secure state if system initialization fails, shutdown fails or aborts fail. (Automated)

Level: CAT II

If kernel core dumps are not required, disable the "kdump" service with the following
command:

```text
$ sudo systemctl disable kdump.service
```

If kernel core dumps are required, document the need with the ISSO.

## 1.104 UBTU-24-600090 The operating system must implement cryptographic mechanisms to prevent unauthorized disclosure and modification of all information that requires protection at rest. (Manual)

Level: CAT II

To encrypt an entire partition, dedicate a partition for encryption in the partition layout.
Note: Encrypting a partition in an already-installed system is more difficult because it will
need to be resized and existing partitions changed.

## 1.105 UBTU-24-600130 The operating system must ensure only users who need access to security functions are part of sudo group. (Manual)

Level: CAT I

Configure the sudo group with only members requiring access to security functions.
To remove a user from the sudo group, run:

```text
$ sudo gpasswd -d <username> sudo
```

## 1.106 UBTU-24-600140 The operating system must restrict access to the kernel message buffer. (Automated)

Level: CAT III

Configure the operating system to restrict access to the kernel message buffer.
Add or modify the following line in the "/etc/sysctl.conf" file:

```text
kernel.dmesg_restrict = 1
```

Remove any configurations that conflict with the above from the following locations:
/run/sysctl.d/
/etc/sysctl.d/
/usr/local/lib/sysctl.d/
/usr/lib/sysctl.d/
/lib/sysctl.d/
/etc/sysctl.conf
Reload settings from all system configuration files by using the following command:

```text
$ sudo sysctl --system
```

## 1.107 UBTU-24-600150 The operating system must set a sticky bit on all public directories to prevent unauthorized and unintended information transferred via shared system resources. (Automated)

Level: CAT II

Configure all public directories to have the sticky bit set to prevent unauthorized and
unintended information transferred via shared system resources.
Set the sticky bit on all public directories using the following command, replacing
"\<public_directory_name\>" with any directory path missing the sticky bit:

```text
$ sudo chmod +t  <public_directory_name>
```

## 1.108 UBTU-24-600160 The operating system must compare internal information system clocks at least every 24 hours with an authoritative time server. (Automated)

Level: CAT III

Configure the operating system to compare the system clock at least every 24 hours to
the authoritative time source.
Add or modify the following line in the "/etc/chrony/chrony.conf" file:

```text
server [source] iburst maxpoll = 16
```

Restart "chrony.service" for the changes to take effect by using the following command:

```text
$ sudo systemctl restart chrony.service
```

## 1.109 UBTU-24-600180 The operating system must synchronize internal information system clocks to the authoritative time source when the time difference is greater than one second. (Automated)

Level: CAT III

Configure chrony to synchronize the internal system clocks to the authoritative source
when the time difference is greater than one second by doing the following:
Edit the "/etc/chrony/chrony.conf" file and add:

```text
makestep 1 -1
```

Restart the chrony service:

```text
$ sudo systemctl restart chrony.service
```

## 1.110 UBTU-24-600190 The operating system must be configured to use TCP syncookies. (Automated)

Level: CAT II

Configure the operating system to use TCP syncookies by using the following
command:

```text
$ sudo sysctl -w net.ipv4.tcp_syncookies=1
```

If "1" is not the system's default value, add or update the following line in
"/etc/sysctl.conf":

```text
net.ipv4.tcp_syncookies = 1
```

## 1.111 UBTU-24-600200 The operating system must configure the Uncomplicated Firewall (ufw) to rate-limit impacted network interfaces. (Manual)

Level: CAT II

Configure the application firewall to protect against or limit the effects of DoS attacks by
ensuring the operating system is implementing rate-limiting measures on impacted
network interfaces.
For each service with a port listening to connections, run the following command,
replacing "\<service_name\>" with the service that needs to be rate limited.
To change the Status of ufw to "active" use the following command:

```text
$ sudo ufw enable
```

Check all the services listening to the ports with the following command:

```text
$ sudo ss -l46ut
Netid               State                Recv-Q                Send-Q
Local Address:Port                               Peer Address:Port
Process
tcp                 LISTEN               0                     128
[::]:ssh                                        [::]:*
```

For each service with a port listening to connections, run the following command,
replacing "[service]" with the service that needs to be rate limited.

```text
$ sudo ufw limit <service_name>
```

Rate-limiting can also be done on an interface. An example of adding a rate limit on the
"ens160" interface follows:

```text
$ sudo ufw limit in on ens160
```

## 1.112 UBTU-24-600230 The operating system must disable all wireless network adapters. (Automated)

Level: CAT II

List all the wireless interfaces with the following command:

```text
$ ls -L -d /sys/class/net/*/wireless | xargs dirname | xargs basename
```

For each interface, configure the system to disable wireless network interfaces with the
following command:

```text
$ sudo ifdown <interface name>
```

For each interface listed, find their respective module with the following command:

```text
$ basename $(readlink -f /sys/class/net/<interface name>/device/driver)
```

where must be substituted by the actual interface name.
Create a file in the "/etc/modprobe.d" directory and for each module, add the following
line:

```text
install <module name> /bin/true
```

For each module from the system, execute the following command to remove it:

```text
$ sudo modprobe -r <module name>
```

## 1.113 UBTU-24-700010 The operating system must generate error messages that provide information necessary for corrective actions without revealing information that could be exploited by adversaries. (Automated)

Level: CAT II

Configure the operating system to set permissions of all log files under the "/var/log"
directory to "640" or more restricted by using the following command:
Note: The btmp, wtmp, and lastlog files are excluded. Refer to the Discussion for
details.

```text
$ sudo find /var/log -perm /137 ! -name '*[bw]tmp' ! -name '*lastlog' -type f -exec chmod 640 '{}' \;
```

## 1.114 UBTU-24-700020 The operating system must generate system journal entries without revealing information that could be exploited by adversaries. (Automated)

Level: CAT II

Configure the operating system to set the appropriate permissions to the files and
directories used by the systemd journal:
Add or modify the following lines in the "/usr/lib/tmpfiles.d/systemd.conf" file:

```text
z /run/log/journal 2750 root systemd-journal - -
Z /run/log/journal/%m ~2750 root systemd-journal - -
z /var/log/journal 2750 root systemd-journal - -
z /var/log/journal/%m 2750 root systemd-journal - -
z /var/log/journal/%m/system.journal 0750 root systemd-journal - -
```

Restart the system for the changes to take effect.

## 1.115 UBTU-24-700030 The operating system must be configured so that the "journalctl" command is not accessible by unauthorized users. (Automated)

Level: CAT II

Configure "journalctl" to have a permission set of "740":

```text
$ sudo chmod 740 /usr/bin/journalctl
```

## 1.116 UBTU-24-700040 The operating system must be configured so that the "journalctl" command is owned by "root". (Automated)

Level: CAT II

Configure "journalctl" to be owned by "root":

```text
$ sudo chown root /usr/bin/journalctl
```

## 1.117 UBTU-24-700050 The operating system must be configured so that the "journalctl" command is group-owned by "root". (Automated)

Level: CAT II

Configure "journalctl" to be group-owned by "root":

```text
$ sudo chown :root /usr/bin/journalctl
```

## 1.118 UBTU-24-700060 The operating system must configure the directories used by the system journal to be group-owned by "systemd-journal". (Automated)

Level: CAT II

Configure the operating system to set the appropriate group-ownership to the
directories used by the systemd journal:
Add or modify the following lines in the "/usr/lib/tmpfiles.d/systemd.conf" file:

```text
z /run/log/journal 2640 root systemd-journal - -
z /var/log/journal 2640 root systemd-journal - -
```

Restart the system for the changes to take effect.

## 1.119 UBTU-24-700070 The operating system must configure the files used by the system journal to be group-owned by "systemd-journal". (Automated)

Level: CAT II

Configure the operating system to set the appropriate group-ownership to the files used
by the systemd journal:
Add or modify the following line in the "/usr/lib/tmpfiles.d/systemd.conf" file:

```text
Z /run/log/journal/%m ~2640 root systemd-journal - -
z /var/log/journal/%m 2640 root systemd-journal - -
z /var/log/journal/%m/system.journal 0640 root systemd-journal - -
```

Restart the system for the changes to take effect.

## 1.120 UBTU-24-700080 The operating system must configure the directories used by the system journal to be owned by "root". (Automated)

Level: CAT II

Configure the operating system to set the appropriate ownership to the directories used
by the systemd journal:
Add or modify the following lines in the "/usr/lib/tmpfiles.d/systemd.conf" file:

```text
z /run/log/journal 2640 root systemd-journal - -
z /var/log/journal 2640 root systemd-journal - -
```

Restart the system for the changes to take effect.

## 1.121 UBTU-24-700090 The operating system must configure the files used by the system journal to be owned by "root". (Automated)

Level: CAT II

Configure the operating system to set the appropriate ownership to the files used by the
systemd journal:
Add or modify the following lines in the "/usr/lib/tmpfiles.d/systemd.conf" file:

```text
Z /run/log/journal/%m ~2640 root systemd-journal - -
z /var/log/journal/%m 2640 root systemd-journal - -
z /var/log/journal/%m/system.journal 0640 root systemd-journal - -
```

Restart the system for the changes to take effect.

## 1.122 UBTU-24-700100 The operating system must configure the "/var/log" directory to be group-owned by "syslog". (Automated)

Level: CAT II

Configure the operating system to have syslog group-own the "/var/log" directory by
using the following command:

```text
$ sudo chgrp syslog /var/log
```

## 1.123 UBTU-24-700110 The operating system must configure the "/var/log" directory to be owned by "root". (Automated)

Level: CAT II

Configure the operating system to have root own the "/var/log" directory by using the
following command:

```text
$ sudo chown root /var/log
```

## 1.124 UBTU-24-700120 (Automated)

Level: CAT II

Configure the "/var/log" directory to have permissions of "0755" by using the following
command:

```text
$ sudo chmod 0755 /var/log
```

## 1.125 UBTU-24-700130 The operating system must configure the "/var/log/syslog" file to be group-owned by "adm". (Automated)

Level: CAT II

Configure the operating system to have adm group-own the "/var/log/syslog" file by
using the following command:

```text
$ sudo chgrp adm /var/log/syslog
```

## 1.126 UBTU-24-700140 The operating system must configure "/var/log/syslog" file to be owned by "syslog". (Automated)

Level: CAT II

Configure the operating system to have syslog own the "/var/log/syslog" file by using the
following command:

```text
$ sudo chown syslog /var/log/syslog
```

## 1.127 UBTU-24-700150 The operating system must configure "/var/log/syslog" file with mode "640" or less permissive. (Automated)

Level: CAT II

Configure the operating system to have permissions of "640" for the "/var/log/syslog" file
by using the following command:

```text
$ sudo chmod 0640 /var/log/syslog
```

## 1.128 UBTU-24-700300 The operating system must implement nonexecutable data to protect its memory from unauthorized code execution. (Manual)

Level: CAT II

Configure the operating system to enable NX.
If "nx" is not showing up in "/proc/cpuinfo", and the system's BIOS setup configuration
permits toggling the No Execution bit, set it to "enable".

## 1.129 UBTU-24-700310 The operating system must implement address space layout randomization to protect its memory from unauthorized code execution. (Automated)

Level: CAT II

Remove the "kernel.randomize_va_space" entry found in the "/etc/sysctl.conf" file or
any file located in the "/etc/sysctl.d/" directory.
After the line has been removed, the kernel settings from all system configuration files
must be reloaded before any of the changes will take effect. Run the following
command to reload all of the kernel system configuration files:

```text
$ sudo sysctl --system
```

## 1.130 UBTU-24-700320 The operating system must be configured so that the Advance Package Tool (APT) removes all software components after updated versions have been installed. (Automated)

Level: CAT II

Configure APT to remove all software components after updated versions have been
installed.
Add or modify the following lines in the "/etc/apt/apt.conf.d/50unattended-upgrades" file:

```text
Unattended-Upgrade::Remove-Unused-Kernel-Packages "true";
Unattended-Upgrade::Remove-Unused-Dependencies "true";
```

## 1.131 UBTU-24-700400 Ubuntu 24.04 LTS must be a vendor-supported release. (Manual)

Level: CAT II

Upgrade to a supported version of Ubuntu 24.04 LTS.

## 1.132 UBTU-24-900040 The operating system must be configured so that audit configuration files are not write-accessible by unauthorized users. (Automated)

Level: CAT II

Configure "/etc/audit/audit.rules", "/etc/audit/auditd.conf", and "/etc/audit/rules.d/*" files
to have a mode of "640" by using the following command:

```text
$ sudo chmod -R 0640 /etc/audit/audit*.{rules,conf} /etc/audit/rules.d/*
```

## 1.133 UBTU-24-900050 The operating system must permit only authorized accounts to own the audit configuration files. (Automated)

Level: CAT II

Configure "/etc/audit/audit.rules", "/etc/audit/rules.d/*", and "/etc/audit/auditd.conf" files
to be owned by root by using the following command:

```text
$ sudo chown root /etc/audit/audit*.{rules,conf} /etc/audit/rules.d/*
```

## 1.134 UBTU-24-900060 The operating system must permit only authorized groups to own the audit configuration files. (Automated)

Level: CAT II

Configure "/etc/audit/audit.rules", "/etc/audit/rules.d/*", and "/etc/audit/auditd.conf" files
to be owned by root group by using the following command:

```text
$ sudo chown :root /etc/audit/audit*.{rules,conf} /etc/audit/rules.d/*
```

## 1.135 UBTU-24-900070 The operating system must generate audit records for successful/unsuccessful uses of the su command. (Automated)

Level: CAT II

Configure the audit system to generate audit records when successful/unsuccessful
attempts to use the "su" command occur.
Add or modify the following line in the "/etc/audit/rules.d/stig.rules" file:

```text
-a always,exit -F path=/bin/su -F perm=x -F auid>=1000 -F auid!=-1 -k privileged-priv_change
```

To reload the rules file, issue the following command:

```text
$ sudo augenrules --load
```

Note: The "-k " at the end of the line gives the rule a unique meaning to help during an
audit investigation. The does not need to match the example above.

## 1.136 UBTU-24-900080 The operating system must generate audit records for successful/unsuccessful uses of the chfn command. (Automated)

Level: CAT II

Configure the audit system to generate an audit event for any successful/unsuccessful
uses of the "chfn" command.
Add or modify the following line in the "/etc/audit/rules.d/stig.rules" file:

```text
-a always,exit -F path=/usr/bin/chfn -F perm=x -F auid>=1000 -F auid!=-1 -k privileged-chfn
```

To reload the rules file, issue the following command:

```text
$ sudo augenrules --load
```

Note: The "-k " at the end of the line gives the rule a unique meaning to help during an
audit investigation. The does not need to match the example above.

## 1.137 UBTU-24-900090 The operating system must generate audit records for successful/unsuccessful uses of the mount command. (Automated)

Level: CAT II

Configure the audit system to generate an audit event for any successful/unsuccessful
use of the "mount" command.
Add or modify the following line in the "/etc/audit/rules.d/stig.rules" file:

```text
-a always,exit -F path=/usr/bin/mount -F perm=x -F auid>=1000 -F auid!=-1 -k privileged-mount
```

To reload the rules file, issue the following command:

```text
$ sudo augenrules --load
```

Note: The "-k " at the end of the line gives the rule a unique meaning to help during an
audit investigation. The does not need to match the example above.

## 1.138 UBTU-24-900100 The operating system must generate audit records for successful/unsuccessful uses of the umount command. (Automated)

Level: CAT II

Configure the audit system to generate an audit event for any successful/unsuccessful
use of the "umount" command.
Add or modify the following line in the "/etc/audit/rules.d/stig.rules" file:

```text
-a always,exit -F path=/usr/bin/umount -F perm=x -F auid>=1000 -F auid!=-1 -k privileged-umount
```

To reload the rules file, issue the following command:

```text
$ sudo augenrules --load
```

Note: The "-k " at the end of the line gives the rule a unique meaning to help during an
audit investigation. The does not need to match the example above.

## 1.139 UBTU-24-900110 The operating system must generate audit records for successful/unsuccessful uses of the ssh-agent command. (Automated)

Level: CAT II

Configure the audit system to generate an audit event for any successful/unsuccessful
use of the "ssh-agent" command.
Add or modify the following line in the "/etc/audit/rules.d/stig.rules" file:

```text
-a always,exit -F path=/usr/bin/ssh-agent -F perm=x -F auid>=1000 -F auid!=-1 -k privileged-ssh
```

To reload the rules file, issue the following command:

```text
$ sudo augenrules --load
```

Note: The "-k " at the end of the line gives the rule a unique meaning to help during an
audit investigation. The does not need to match the example above.

## 1.140 UBTU-24-900120 The operating system must generate audit records for successful/unsuccessful uses of the ssh-keysign command. (Automated)

Level: CAT II

Configure the audit system to generate an audit event for any successful/unsuccessful
use of the "ssh-keysign" command.
Add or modify the following line in the "/etc/audit/rules.d/stig.rules" file:

```text
-a always,exit -F path=/usr/lib/openssh/ssh-keysign -F perm=x -F auid>=1000 -F auid!=-1 -k privileged-ssh
```

To reload the rules file, issue the following command:

```text
$ sudo augenrules --load
```

Note: The "-k " at the end of the line gives the rule a unique meaning to help during an
audit investigation. The does not need to match the example above.

## 1.141 UBTU-24-900130 The operating system must generate audit records for any use of the setxattr, fsetxattr, lsetxattr, removexattr, fremovexattr, and lremovexattr system calls. (Automated)

Level: CAT II

Configure the audit system to generate an audit event for any successful/unsuccessful
use of the "setxattr", "fsetxattr", "lsetxattr", "removexattr", "fremovexattr", and
"lremovexattr" system calls.
Add or modify the following lines in the "/etc/audit/rules.d/stig.rules" file:

```text
-a always,exit -F arch=b32 -S setxattr,fsetxattr,lsetxattr,removexattr,fremovexattr,lremovexattr -F
auid>=1000 -F auid!=-1 -k perm_mod
-a always,exit -F arch=b32 -S setxattr,fsetxattr,lsetxattr,removexattr,fremovexattr,lremovexattr -F auid=0 -k perm_mod
-a always,exit -F arch=b64 -S setxattr,fsetxattr,lsetxattr,removexattr,fremovexattr,lremovexattr -F
auid>=1000 -F auid!=-1 -k perm_mod
-a always,exit -F arch=b64 -S setxattr,fsetxattr,lsetxattr,removexattr,fremovexattr,lremovexattr -F auid=0 -k perm_mod
```

To reload the rules file, issue the following command:

```text
$ sudo augenrules --load
```

Note: The "-k " at the end of the line gives the rule a unique meaning to help during an
audit investigation. The does not need to match the example above.

## 1.142 UBTU-24-900140 The operating system must generate audit records for successful/unsuccessful uses of the chown, fchown, fchownat, and lchown system calls. (Automated)

Level: CAT II

Configure the audit system to generate an audit event for any successful/unsuccessful
use of the "chown", "fchown", "fchownat", and "lchown" system calls.
Add or modify the following lines in the "/etc/audit/rules.d/stig.rules":

```text
-a always,exit -F arch=b32 -S chown,fchown,fchownat,lchown -F auid>=1000 -F auid!=-1 -k perm_chng
-a always,exit -F arch=b64 -S chown,fchown,fchownat,lchown -F auid>=1000 -F auid!=-1 -k perm_chng
```

To reload the rules file, issue the following command:

```text
$ sudo augenrules --load
```

Note: The "-k " at the end of the line gives the rule a unique meaning to help during an
audit investigation. The does not need to match the example above.

## 1.143 UBTU-24-900150 The operating system must generate audit records for successful/unsuccessful uses of the chmod, fchmod, and fchmodat system calls. (Automated)

Level: CAT II

Configure the audit system to generate an audit event for any successful/unsuccessful
use of the "chmod", "fchmod", and "fchmodat" system calls.
Add or modify the following lines in the "/etc/audit/rules.d/stig.rules":

```text
-a always,exit -F arch=b32 -S chmod,fchmod,fchmodat -F auid>=1000 -F auid!=-1 -k perm_chng
-a always,exit -F arch=b64 -S chmod,fchmod,fchmodat -F auid>=1000 -F auid!=-1 -k perm_chng
```

To reload the rules file, issue the following command:

```text
$ sudo augenrules --load
```

Note: The "-k " at the end of the line gives the rule a unique meaning to help during an
audit investigation. The does not need to match the example above.

## 1.144 UBTU-24-900160 The operating system must generate audit records for successful/unsuccessful uses of the creat, open, openat, open_by_handle_at, truncate, and ftruncate system calls. (Automated)

Level: CAT II

Configure the audit system to generate an audit event for any unsuccessful use of the
"creat", "open", "openat", "open_by_handle_at", "truncate", and "ftruncate" system calls.
Add or modify the following lines in the "/etc/audit/rules.d/stig.rules" file:

```text
-a always,exit -F arch=b32 -S creat,open,openat,open_by_handle_at,truncate,ftruncate -F exit=-EPERM -F
auid>=1000 -F auid!=-1 -k perm_access
-a always,exit -F arch=b32 -S creat,open,openat,open_by_handle_at,truncate,ftruncate -F exit=-EACCES -F
auid>=1000 -F auid!=-1 -k perm_access
-a always,exit -F arch=b64 -S creat,open,openat,open_by_handle_at,truncate,ftruncate -F exit=-EPERM -F
auid>=1000 -F auid!=-1 -k perm_access
-a always,exit -F arch=b64 -S creat,open,openat,open_by_handle_at,truncate,ftruncate -F exit=-EACCES -F
auid>=1000 -F auid!=-1 -k perm_access
```

To reload the rules file, issue the following command:

```text
$ sudo augenrules --load
```

Note: The "-k " at the end of the line gives the rule a unique meaning to help during an
audit investigation. The does not need to match the example above.

## 1.145 UBTU-24-900170 The operating system LTS must generate audit records for successful/unsuccessful uses of the sudo command. (Automated)

Level: CAT II

Configure the audit system to generate an audit event for any successful/unsuccessful
use of the "sudo" command.
Add or modify the following line in the "/etc/audit/rules.d/stig.rules" file:

```text
-a always,exit -F path=/usr/bin/sudo -F perm=x -F auid>=1000 -F auid!=-1 -k priv_cmd
```

To reload the rules file, issue the following command:

```text
$ sudo augenrules --load
```

Note: The "-k " at the end of the line gives the rule a unique meaning to help during an
audit investigation. The does not need to match the example above.

## 1.146 UBTU-24-900180 The operating system must generate audit records for successful/unsuccessful uses of the sudoedit command. (Automated)

Level: CAT II

Configure the audit system to generate an audit event for any successful/unsuccessful
use of the "sudoedit" command.
Add or modify the following line in the "/etc/audit/rules.d/stig.rules":

```text
-a always,exit -F path=/usr/bin/sudoedit -F perm=x -F auid>=1000 -F auid!=-1 -k priv_cmd
```

To reload the rules file, issue the following command:

```text
$ sudo augenrules --load
```

Note: The "-k " at the end of the line gives the rule a unique meaning to help during an
audit investigation. The does not need to match the example above.

## 1.147 UBTU-24-900190 The operating system must generate audit records for successful/unsuccessful uses of the chsh command. (Automated)

Level: CAT II

Configure the audit system to generate an audit event for any successful/unsuccessful
use of the "chsh" command.
Add or modify the following line in the "/etc/audit/rules.d/stig.rules" file:

```text
-a always,exit -F path=/usr/bin/chsh -F perm=x -F auid>=1000 -F auid!=-1 -k priv_cmd
```

To reload the rules file, issue the following command:

```text
$ sudo augenrules --load
```

Note: The "-k " at the end of the line gives the rule a unique meaning to help during an
audit investigation. The does not need to match the example above.

## 1.148 UBTU-24-900200 The operating system must generate audit records for successful/unsuccessful uses of the newgrp command. (Automated)

Level: CAT II

Configure the audit system to generate an audit event for any successful/unsuccessful
use of the "newgrp" command.
Add or modify the following line in the "/etc/audit/rules.d/stig.rules" file:

```text
-a always,exit -F path=/usr/bin/newgrp -F perm=x -F auid>=1000 -F auid!=-1 -k priv_cmd
```

To reload the rules file, issue the following command:

```text
$ sudo augenrules --load
```

Note: The "-k " at the end of the line gives the rule a unique meaning to help during an
audit investigation. The does not need to match the example above.

## 1.149 UBTU-24-900210 The operating system must generate audit records for successful/unsuccessful uses of the chcon command. (Automated)

Level: CAT II

Configure the audit system to generate an audit event for any successful/unsuccessful
use of the "chcon" command.
Add or modify the following line in the "/etc/audit/rules.d/stig.rules" file:

```text
-a always,exit -F path=/usr/bin/chcon -F perm=x -F auid>=1000 -F auid!=-1 -k perm_chng
```

To reload the rules file, issue the following command:

```text
$ sudo augenrules --load
```

Note: The "-k " at the end of the line gives the rule a unique meaning to help during an
audit investigation. The does not need to match the example above.

## 1.150 UBTU-24-900220 The operating system must generate audit records for successful/unsuccessful uses of the apparmor_parser command. (Automated)

Level: CAT II

Configure the audit system to generate an audit event for any successful/unsuccessful
use of the "apparmor_parser" command.
Add or modify the following line in the "/etc/audit/rules.d/stig.rules" file:

```text
-a always,exit -F path=/sbin/apparmor_parser -F perm=x -F auid>=1000 -F auid!=-1 -k perm_chng
```

To reload the rules file, issue the following command:

```text
$ sudo augenrules --load
```

Note: The "-k " at the end of the line gives the rule a unique meaning to help during an
audit investigation. The does not need to match the example above.

## 1.151 UBTU-24-900230 The operating system must generate audit records for successful/unsuccessful uses of the setfacl command. (Automated)

Level: CAT II

Configure the audit system to generate an audit event for any successful/unsuccessful
use of the "setfacl" command.
Add or modify the following line in the "/etc/audit/rules.d/stig.rules" file:

```text
-a always,exit -F path=/usr/bin/setfacl -F perm=x -F auid>=1000 -F auid!=-1 -k perm_chng
```

To reload the rules file, issue the following command:

```text
$ sudo augenrules --load
```

Note: The "-k " at the end of the line gives the rule a unique meaning to help during an
audit investigation. The does not need to match the example above.

## 1.152 UBTU-24-900240 The operating system must generate audit records for successful/unsuccessful uses of the chacl command. (Automated)

Level: CAT II

Configure the audit system to generate an audit event for any successful/unsuccessful
use of the "chacl" command.
Add or modify the following line in the "/etc/audit/rules.d/stig.rules" file:

```text
-a always,exit -F path=/usr/bin/chacl -F perm=x -F auid>=1000 -F auid!=-1 -k perm_chng
```

To reload the rules file, issue the following command:

```text
$ sudo augenrules --load
```

Note: The "-k " at the end of the line gives the rule a unique meaning to help during an
audit investigation. The does not need to match the example above.

## 1.153 UBTU-24-900250 The operating system must generate audit records for the use and modification of faillog file. (Automated)

Level: CAT II

Configure the audit system to generate an audit event for any successful/unsuccessful
modifications to the "faillog" file.
Add or modify the following line in the "/etc/audit/rules.d/stig.rules" file:

```text
-w /var/log/faillog -p wa -k logins
```

To reload the rules file, issue the following command:

```text
$ sudo augenrules --load
```

Note: The "-k " at the end of the line gives the rule a unique meaning to help during an
audit investigation. The does not need to match the example above.

## 1.154 UBTU-24-900260 The operating system must generate audit records for the use and modification of the lastlog file. (Automated)

Level: CAT II

Configure the audit system to generate an audit event for any successful/unsuccessful
modifications to the "lastlog" file.
Add or modify the following line in the "/etc/audit/rules.d/stig.rules" file:

```text
-w /var/log/lastlog -p wa -k logins
```

To reload the rules file, issue the following command:

```text
$ sudo augenrules --load
```

Note: The "-k " at the end of the line gives the rule a unique meaning to help during an
audit investigation. The does not need to match the example above.

## 1.155 UBTU-24-900270 The operating system must generate audit records for successful/unsuccessful uses of the passwd command. (Automated)

Level: CAT II

Configure the audit system to generate an audit event for any successful/unsuccessful
uses of the "passwd" command.
Add or modify the following line in the "/etc/audit/rules.d/stig.rules" file:

```text
-a always,exit -F path=/usr/bin/passwd -F perm=x -F auid>=1000 -F auid!=unset -k privileged-passwd
```

To reload the rules file, issue the following command:

```text
$ sudo augenrules --load
```

Note: The "-k " at the end of the line gives the rule a unique meaning to help during an
audit investigation. The does not need to match the example above.

## 1.156 UBTU-24-900280 The operating system must generate audit records for successful/unsuccessful uses of the unix_update command. (Automated)

Level: CAT II

Configure the audit system to generate an audit event for any successful/unsuccessful
uses of the "unix_update" command.
Add or modify the following line in the "/etc/audit/rules.d/stig.rules" file:

```text
-a always,exit -F path=/sbin/unix_update -F perm=x -F auid>=1000 -F auid!=-1 -k privileged-unix-update
```

To reload the rules file, issue the following command:

```text
$ sudo augenrules --load
```

Note: The "-k " at the end of the line gives the rule a unique meaning to help during an
audit investigation. The does not need to match the example above.

## 1.157 UBTU-24-900290 The operating system must generate audit records for successful/unsuccessful uses of the gpasswd command. (Automated)

Level: CAT II

Configure the audit system to generate an audit event for any successful/unsuccessful
uses of the "gpasswd" command.
Add or modify the following line in the "/etc/audit/rules.d/stig.rules" file:

```text
-a always,exit -F path=/usr/bin/gpasswd -F perm=x -F auid>=1000 -F auid!=-1 -k privileged-gpasswd
```

To reload the rules file, issue the following command:

```text
$ sudo augenrules --load
```

Note: The "-k " at the end of the line gives the rule a unique meaning to help during an
audit investigation. The does not need to match the example above.

## 1.158 UBTU-24-900300 The operating system must generate audit records for successful/unsuccessful uses of the chage command. (Automated)

Level: CAT II

Configure the audit system to generate an audit event for any successful/unsuccessful
uses of the "chage" command.
Add or modify the following line in the "/etc/audit/rules.d/stig.rules" file:

```text
-a always,exit -F path=/usr/bin/chage -F perm=x -F auid>=1000 -F auid!=-1 -k privileged-chage
```

To reload the rules file, issue the following command:

```text
$ sudo augenrules --load
```

Note: The "-k " at the end of the line gives the rule a unique meaning to help during an
audit investigation. The does not need to match the example above.

## 1.159 UBTU-24-900310 The operating system must generate audit records for successful/unsuccessful uses of the usermod command. (Automated)

Level: CAT II

Configure the audit system to generate an audit event for any successful/unsuccessful
uses of the "usermod" command.
Add or modify the following line in the "/etc/audit/rules.d/stig.rules" file:

```text
-a always,exit -F path=/usr/sbin/usermod -F perm=x -F auid>=1000 -F auid!=unset -k privileged-usermod
```

To reload the rules file, issue the following command:

```text
$ sudo augenrules --load
```

Note: The "-k " at the end of the line gives the rule a unique meaning to help during an
audit investigation. The does not need to match the example above.

## 1.160 UBTU-24-900320 The operating system must generate audit records for successful/unsuccessful uses of the crontab command. (Automated)

Level: CAT II

Configure the audit system to generate an audit event for any successful/unsuccessful
uses of the "crontab" command.
Add or modify the following line in the "/etc/audit/rules.d/stig.rules" file:

```text
-a always,exit -F path=/usr/bin/crontab -F perm=x -F auid>=1000 -F auid!=-1 -k privileged-crontab
```

To reload the rules file, issue the following command:

```text
$ sudo augenrules --load
```

Note: The "-k " at the end of the line gives the rule a unique meaning to help during an
audit investigation. The does not need to match the example above.

## 1.161 UBTU-24-900330 The operating system must generate audit records for successful/unsuccessful uses of the pam_timestamp_check command. (Automated)

Level: CAT II

Configure the audit system to generate an audit event for any successful/unsuccessful
uses of the "pam_timestamp_check" command.
Add or modify the following line in the "/etc/audit/rules.d/stig.rules" file:

```text
-a always,exit -F path=/usr/sbin/pam_timestamp_check -F perm=x -F auid>=1000 -F auid!=-1 -k privileged-pam_timestamp_check
```

To reload the rules file, issue the following command:

```text
$ sudo augenrules --load
```

Note: The "-k " at the end of the line gives the rule a unique meaning to help during an
audit investigation. The does not need to match the example above.

## 1.162 UBTU-24-900340 The operating system must generate audit records for successful/unsuccessful uses of the init_module and finit_module system calls. (Automated)

Level: CAT II

Configure the audit system to generate an audit event for any successful/unsuccessful
use of the "init_module" and "finit_module" syscalls.
Add or modify the following lines in the "/etc/audit/rules.d/stig.rules" file:

```text
-a always,exit -F arch=b32 -S init_module,finit_module -F auid>=1000 -F auid!=-1 -k module_chng
-a always,exit -F arch=b64 -S init_module,finit_module -F auid>=1000 -F auid!=-1 -k module_chng
```

To reload the rules file, issue the following command:

```text
$ sudo augenrules --load
```

Note: The "-k " at the end of the line gives the rule a unique meaning to help during an
audit investigation. The does not need to match the example above.

## 1.163 UBTU-24-900350 The operating system must generate audit records for successful/unsuccessful uses of the delete_module system call. (Automated)

Level: CAT II

Configure the audit system to generate an audit event for any successful/unsuccessful
use of the "delete_module" syscall.
Add or modify the following lines in the "/etc/audit/rules.d/stig.rules" file:

```text
-a always,exit -F arch=b32 -S delete_module -F auid>=1000 -F auid!=-1 -k module_chng
-a always,exit -F arch=b64 -S delete_module -F auid>=1000 -F auid!=-1 -k module_chng
```

To reload the rules file, issue the following command:

```text
$ sudo augenrules --load
```

Note: The "-k " at the end of the line gives the rule a unique meaning to help during an
audit investigation. The does not need to match the example above.

## 1.164 UBTU-24-900510 The operating system must generate audit records when successful/unsuccessful attempts to modify the /etc/sudoers file occur. (Automated)

Level: CAT II

Configure the audit system to generate audit records for all modifications that affect
"/etc/sudoers".
Add or modify the following line to "/etc/audit/rules.d/stig.rules":

```text
-w /etc/sudoers -p wa -k privilege_modification
```

To reload the rules file, issue the following command:

```text
$ sudo augenrules --load
```

Note: The "-k " at the end of the line gives the rule a unique meaning to help during an
audit investigation. The does not need to match the example above.

## 1.165 UBTU-24-900520 The operating system must generate audit records when successful/unsuccessful attempts to modify the /etc/sudoers.d directory occur. (Automated)

Level: CAT II

Configure the audit system to generate audit records for all modifications that affect
"/etc/sudoers.d" directory.
Add or modify the following line to "/etc/audit/rules.d/stig.rules":

```text
-w /etc/sudoers.d -p wa -k privilege_modification
```

To reload the rules file, issue the following command:

```text
$ sudo augenrules --load
```

Note: The "-k " at the end of the line gives the rule a unique meaning to help during an
audit investigation. he does not need to match the example above.

## 1.166 UBTU-24-900540 The operating system must generate audit records for any successful/unsuccessful use of unlink, unlinkat, rename, renameat, and rmdir system calls. (Automated)

Level: CAT II

Configure the audit system to generate audit events for any successful/unsuccessful
use of "unlink", "unlinkat", "rename", "renameat", and "rmdir" system calls.
Add or modify the following lines in the "/etc/audit/rules.d/stig.rules" file:

```text
-a always,exit -F arch=b64 -S unlink,unlinkat,rename,renameat,rmdir -F
auid>=1000 -F auid!=-1 -F key=delete
-a always,exit -F arch=b32 -S unlink,unlinkat,rename,renameat,rmdir -F
auid>=1000 -F auid!=-1 -F key=delete
```

To reload the rules file, issue the following command:

```text
$ sudo augenrules --load
```

Note: The "-k " at the end of the line gives the rule a unique meaning to help during an
audit investigation. The does not need to match the example above.

## 1.167 UBTU-24-900590 The operating system must generate audit records for the /var/log/wtmp file. (Automated)

Level: CAT II

Configure the audit system to generate audit events showing start and stop times for
user access via the "/var/log/wtmp" file.
Add or modify the following line in the "/etc/audit/rules.d/stig.rules" file:

```text
-w /var/log/wtmp -p wa -k logins
```

To reload the rules file, issue the following command:

```text
$ sudo augenrules --load
```

Note: The "-k " at the end of the line gives the rule a unique meaning to help during an
audit investigation. The does not need to match the example above.

## 1.168 UBTU-24-900600 The operating system must generate audit records for the /var/run/utmp file. (Automated)

Level: CAT II

Configure the audit system to generate audit events showing start and stop times for
user access via the "/var/run/utmp" file.
Add or modify the following line in the "/etc/audit/rules.d/stig.rules" file:

```text
-w /var/run/utmp -p wa -k logins
```

To reload the rules file, issue the following command:

```text
$ sudo augenrules --load
```

Note: The "-k " at the end of the line gives the rule a unique meaning to help during an
audit investigation. The does not need to match the example above.

## 1.169 UBTU-24-900610 The operating system must generate audit records for the /var/log/btmp file. (Automated)

Level: CAT II

Configure the audit system to generate audit events showing start and stop times for
user access via the "/var/log/btmp file".
Add or modify the following line in the "/etc/audit/rules.d/stig.rules" file:

```text
-w /var/log/btmp -p wa -k logins
```

To reload the rules file, issue the following command:

```text
$ sudo augenrules --load
```

Note: The "-k " at the end of the line gives the rule a unique meaning to help during an
audit investigation. The does not need to match the example above.

## 1.170 UBTU-24-900730 The operating system must generate audit records for successful/unsuccessful attempts to use modprobe command. (Automated)

Level: CAT II

Configure the operating system to audit the execution of the module management
program "modprobe".
Add or modify the following line in the "/etc/audit/rules.d/stig.rules" file:

```text
-w /sbin/modprobe -p x -k modules
```

To reload the rules file, issue the following command:

```text
$ sudo augenrules --load
```

Note: The "-k " at the end of the line gives the rule a unique meaning to help during an
audit investigation. The does not need to match the example above.

## 1.171 UBTU-24-900740 The operating system must generate audit records for successful/unsuccessful attempts to use the kmod command. (Automated)

Level: CAT II

Configure the operating system to audit the execution of the module management
program "kmod".
Add or modify the following line in the "/etc/audit/rules.d/stig.rules" file:

```text
-w /bin/kmod -p x -k modules
```

To reload the rules file, issue the following command:

```text
$ sudo augenrules --load
```

Note: The "-k " at the end of the line gives the rule a unique meaning to help during an
audit investigation. The does not need to match the example above.

## 1.172 UBTU-24-900750 The operating system must generate audit records for successful/unsuccessful attempts to use the fdisk command. (Automated)

Level: CAT II

Configure the audit system to audit the execution of the partition management program
"fdisk".
Add or modify the following line in the "/etc/audit/rules.d/stig.rules" file:

```text
-w /usr/sbin/fdisk -p x -k fdisk
```

To reload the rules file, issue the following command:

```text
$ sudo augenrules --load
```

Note: The "-k " at the end of the line gives the rule a unique meaning to help during an
audit investigation. The does not need to match the example above.

## 1.173 UBTU-24-900920 The operating system must allocate audit record storage capacity to store at least one weeks' worth of audit records, when audit records are not immediately sent to a central audit record storage facility. (Manual)

Level: CAT III

Allocate enough storage capacity for at least one week's worth of audit records when
audit records are not immediately sent to a central audit record storage facility.
If audit records are stored on a partition made specifically for audit records, use the
"parted" program to resize the partition with sufficient space to contain one week's worth
of audit records.
If audit records are not stored on a partition made specifically for audit records, a new
partition with sufficient amount of space will need be to be created.
Set the auditd server to point to the mount point where the audit records must be
located:

```text
$ sudo sed -i -E 's@^(log_file\s*=\s*).*@\1 <audit_partition_mountpoint>/audit.log@' /etc/audit/auditd.conf
```

where \<audit_partition_mountpoint\> is the aforementioned mount point.

## 1.174 UBTU-24-900950 The operating system must have a crontab script running weekly to offload audit events of standalone systems. (Manual)

Level: CAT III

Create a script that offloads audit logs to external media and runs weekly.
The script must be located in the "/etc/cron.weekly" directory.

## 1.175 UBTU-24-900960 The operating system must immediately notify the system administrator (SA) and information system security officer (ISSO) (at a minimum) when allocated audit record storage volume reaches 75 percent of the repository maximum audit record storage capacity. (Manual)

Level: CAT III

Edit "/etc/audit/auditd.conf" and set the "space_left_action" parameter to "exec" or
"email".
If the "space_left_action" parameter is set to "email", set the "action_mail_acct"
parameter to an email address for the SA and ISSO.
If the "space_left_action" parameter is set to "exec", ensure the command being
executed notifies the SA and ISSO.
Edit "/etc/audit/auditd.conf" and set the "space_left" parameter to be at least 25 percent
of the repository maximum audit record storage capacity.

## 1.176 UBTU-24-900980 The operating system must alert the information system security officer (ISSO) and system administrator (SA) in the event of an audit processing failure. (Automated)

Level: CAT III

Configure "auditd" service to notify the SA and ISSO in the event of an audit processing
failure.
Edit the following line in "/etc/audit/auditd.conf" to ensure administrators are notified via
email for those situations:

```text
action_mail_acct = <administrator_email_account>
```

Note: Change "administrator_email_account" to the email address of the SA and/or
ISSO.
Restart the "auditd" service for the changes take effect:

```text
$ sudo systemctl restart auditd.service
```

## 1.177 UBTU-24-901220 The operating system must record time stamps for audit records that can be mapped to Coordinated Universal Time (UTC). (Automated)

Level: CAT III

To Configure the operating system time zone to use UTC or GMT, run the following
command, replacing [ZONE] with UTC or GMT:

```text
$ sudo timedatectl set-timezone [ZONE]
```

## 1.178 UBTU-24-901230 The operating system must configure audit tools with a mode of "755" or less permissive. (Automated)

Level: CAT II

Configure the audit tools on the operating system to be protected from unauthorized
access by setting the correct permissive mode using the following command:

```text
$ sudo chmod 755 <audit_tool_name>
```

Replace "\<audit_tool_name\>" with the audit tool that does not have the correct
permissions.

## 1.179 UBTU-24-901240 The operating system must configure audit tools to be owned by "root". (Automated)

Level: CAT II

Configure the audit tools on the operating system to be protected from unauthorized
access by setting the file owner as root using the following command:

```text
$ sudo chown root <audit_tool_name>
```

Replace "\<audit_tool_name\>" with each audit tool not owned by "root".

## 1.180 UBTU-24-901250 The operating system must configure the audit tools to be group-owned by root. (Automated)

Level: CAT II

Configure the audit tools on the operating system to be protected from unauthorized
access by setting the file group as root using the following command:

```text
$ sudo chown :root [audit_tool]
```

Replace "[audit_tool]" with each audit tool not group-owned by root.

## 1.181 UBTU-24-901260 The operating system must have directories that contain system commands set to a mode of "755" or less permissive. (Automated)

Level: CAT II

Configure the operating system commands directories to be protected from
unauthorized access. Run the following command:

```text
$ sudo find /bin /sbin /usr/bin /usr/sbin /usr/local/bin /usr/local/sbin -perm /022 -type d -exec chmod -R 755 '{}' \;
```

## 1.182 UBTU-24-901270 The operating system must have directories that contain system commands owned by "root". (Automated)

Level: CAT II

Configure the operating system commands directories to be protected from
unauthorized access. Run the following command:

```text
$ sudo find /bin /sbin /usr/bin /usr/sbin /usr/local/bin /usr/local/sbin ! -user root -type d -exec chown root '{}' \;
```

## 1.183 UBTU-24-901280 The operating system must have directories that contain system commands group-owned by "root". (Automated)

Level: CAT II

Configure the operating system commands directories to be protected from
unauthorized access. Run the following command:

```text
$ sudo find /bin /sbin /usr/bin /usr/sbin /usr/local/bin /usr/local/sbin ! -group root -type d -exec chgrp root '{}' \;
```

## 1.184 UBTU-24-901300 The operating system must be configured so that audit log files are not read- or write-accessible by unauthorized users. (Automated)

Level: CAT II

Configure the audit log files to have a mode of "600" or less permissive.
Using the path of the directory containing the audit logs, configure the audit log files to
have a mode of "600" or less permissive by using the following command:

```text
$ sudo chmod 600 /var/log/audit/*
```

## 1.185 UBTU-24-901310 The operating system must be configured to permit only authorized users ownership of the audit log files. (Automated)

Level: CAT II

Configure the audit log directory and its underlying files to be owned by "root" user.
Using the path of the directory containing the audit logs, configure the audit log files to
be owned by "root" user by using the following command:

```text
$ sudo chown root /var/log/audit/*
```

## 1.186 UBTU-24-901350 The operating system must permit only authorized groups ownership of the audit log files. (Automated)

Level: CAT II

Configure the audit log directory and its underlying files to be owned by "root" group.
Set the "log_group" parameter of the audit configuration file to the "root" value so when
a new log file is created, its group owner is properly set:

```text
$ sudo sed -i '/^log_group/D' /etc/audit/auditd.conf
$ sudo sed -i /^log_file/a'log_group = root' /etc/audit/auditd.conf
```

Signal the audit daemon to reload the configuration file to update the group owners of
existing files:

```text
$ sudo systemctl kill auditd -s SIGHUP
```

## 1.187 UBTU-24-901380 The operating system must be configured so that the audit log directory is not write-accessible by unauthorized users. (Automated)

Level: CAT II

Configure the audit log directory to have a mode of "0750" or less permissive.
Determine where the audit logs are stored with the following command:

```text
$ sudo grep -iw ^log_file /etc/audit/auditd.conf
log_file = /var/log/audit/audit.log
```

Using the path of the directory containing the audit logs, configure the audit log directory
to have a mode of "0750" or less permissive by using the following command:

```text
$ sudo chmod -R  750 /var/log/audit
```

## 1.188 UBTU-24-909000 (Automated)

Level: CAT II

Configure the audit system to set the audit rules to be immutable by adding the
following line to the end of "/etc/audit/rules.d/audit.rules":

```text
-e 2
```
