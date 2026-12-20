# Remediation steps - CIS VMware vSphere 8.0 vCenter Appliance Photon OS 4.0 STIG Benchmark v1.0.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 PHTN-40-000003 The Photon operating system must audit all account creations. (Manual)

Level: CAT II

Navigate to and open:
/etc/audit/rules.d/audit.STIG.rules
Add or update the following lines:
-w /usr/sbin/useradd -p x -k useradd -w /usr/sbin/groupadd -p x -k groupadd
At the command line, run the following command to load the new audit rules:
/sbin/augenrules --load
Note: An "audit.STIG.rules" file is provided with this guidance for placement in
"/etc/audit/rules.d" that contains all rules needed for auditd.
Note: An older "audit.STIG.rules" may exist and may reference older "GEN" SRG IDs.
This file can be removed and replaced as necessary with an updated one.

## 1.2 PHTN-40-000004 The Photon operating system must enforce the limit of three consecutive invalid logon attempts by a user during a 15-minute time period. (Manual)

Level: CAT II

Navigate to and open:
/etc/security/faillock.conf
Add or update the following lines:
deny = 3 fail_interval = 900
Note: On vCenter appliances, the equivalent file must be edited under
"/etc/applmgmt/appliance", if one exists, for the changes to persist after a reboot.

## 1.3 PHTN-40-000007 The Photon operating system must limit the number of concurrent sessions to ten for all accounts and/or account types. (Manual)

Level: CAT III

Navigate to and open:
/etc/security/limits.conf
Add or update the following line:
•   hard    maxlogins       10
•

## 1.4 PHTN-40-000005 The Photon operating system must display the Standard Mandatory DOD Notice and Consent Banner before granting local or remote access to the system. (Manual)

Level: CAT II

Navigate to and open:
/etc/ssh/sshd_config
Ensure the "Banner" line is uncommented and set to the following:
Banner /etc/issue
Navigate to and open:
/etc/issue
Ensure the file contains the Standard Mandatory DOD Notice and Consent Banner.
"You are accessing a U.S. Government (USG) Information System (IS) that is provided
for USG-authorized use only. By using this IS (which includes any device attached to
this IS), you consent to the following conditions: -The USG routinely intercepts and
monitors communications on this IS for purposes including, but not limited to,
penetration testing, COMSEC monitoring, network operations and defense, personnel
misconduct (PM), law enforcement (LE), and counterintelligence (CI) investigations. -At
any time, the USG may inspect and seize data stored on this IS. -Communications
using, or data stored on, this IS are not private, are subject to routine monitoring,
interception, and search, and may be disclosed or used for any USG authorized
purpose. -This IS includes security measures (e.g., authentication and access controls)
to protect USG interests--not for your personal benefit or privacy. -Notwithstanding the
above, using this IS does not constitute consent to PM, LE or CI investigative searching
or monitoring of the content of privileged communications, or work product, related to
personal representation or services by attorneys, psychotherapists, or clergy, and their
assistants. Such communications and work product are private and confidential. See
User Agreement for details."
At the command line, run the following command:
systemctl restart sshd.service

## 1.5 PHTN-40-000012 The Photon operating system must monitor remote access logins. (Manual)

Level: CAT II

Navigate to and open:
/etc/rsyslog.conf
Add or update the following line:
auth.;authpriv.;daemon.* /var/log/audit/sshinfo.log
Note: The path can be substituted for another suitable log destination dedicated to
authentication logs.
At the command line, run the following command:
systemctl restart rsyslog.service

## 1.6 PHTN-40-000013 The Photon operating system must have the OpenSSL FIPS provider installed to protect the confidentiality of remote access sessions. (Manual)

Level: CAT I

At the command line, run the following command:
tdnf install openssl-fips-provider

## 1.7 PHTN-40-000014 The Photon operating system must configure auditd to log to disk. (Manual)

Level: CAT II

Navigate to and open:
/etc/audit/auditd.conf
Ensure the "write_logs" line is uncommented and set to the following:
write_logs = yes
At the command line, run the following command:
pkill -SIGHUP auditd

## 1.8 PHTN-40-000016 The Photon operating system must enable the auditd service. (Manual)

Level: CAT II

At the command line, run the following commands:
systemctl enable auditd systemctl start auditd

## 1.9 PHTN-40-000021 The Photon operating system must alert the ISSO and SA in the event of an audit processing failure. (Manual)

Level: CAT II

Navigate to and open:
/etc/audit/auditd.conf
Ensure the following lines are present, not duplicated, and not commented:
disk_full_action = SYSLOG disk_error_action = SYSLOG admin_space_left_action =
SYSLOG
At the command line, run the following command:
pkill -SIGHUP auditd

## 1.10 PHTN-40-000019 The Photon operating system must be configured to audit the execution of privileged functions. (Manual)

Level: CAT II

Navigate to and open:
/etc/audit/rules.d/audit.STIG.rules
Add or update the following lines:
-a always,exit -F arch=b32 -S execve -C uid!=euid -F euid=0 -F key=execpriv -a
always,exit -F arch=b64 -S execve -C uid!=euid -F euid=0 -F key=execpriv -a
always,exit -F arch=b32 -S execve -C gid!=egid -F egid=0 -F key=execpriv -a
always,exit -F arch=b64 -S execve -C gid!=egid -F egid=0 -F key=execpriv
At the command line, run the following command to load the new audit rules:
/sbin/augenrules --load
Note: An "audit.STIG.rules" file is provided with this guidance for placement in
"/etc/audit/rules.d" that contains all rules needed for auditd.
Note: An older "audit.STIG.rules" may exist and may reference older "GEN" SRG IDs.
This file can be removed and replaced as necessary with an updated one.

## 1.11 PHTN-40-000026 The Photon operating system must protect audit logs from unauthorized access. (Manual)

Level: CAT II

At the command line, run the following commands:
chmod 0600 chown root:root
Replace with the target log file.
Note: If "log_group" is configured in the auditd.conf file and set to something other than
"root", the permissions changes will not be persistent.

## 1.12 PHTN-40-000030 The Photon operating system must allow only authorized users to configure the auditd service. (Manual)

Level: CAT II

At the command line, run the following commands:
chmod 0640 chown root:root
Replace with the target file.

## 1.13 PHTN-40-000031 The Photon operating system must generate audit records when successful/unsuccessful attempts to access privileges occur. (Manual)

Level: CAT II

Navigate to and open:
/etc/audit/rules.d/audit.STIG.rules
Add or update the following lines:
-a always,exit -F arch=b64 -S
chmod,fchmod,chown,fchown,lchown,setxattr,lsetxattr,fsetxattr,removexattr,lremovexatt
r,fremovexattr,fchownat,fchmodat -F auid\>=1000 -F auid!=unset -F key=perm_mod -a
always,exit -F arch=b64 -S
chmod,fchmod,chown,fchown,lchown,setxattr,lsetxattr,fsetxattr,removexattr,lremovexatt
r,fremovexattr,fchownat,fchmodat -F auid=0 -F key=perm_mod -a always,exit -F
arch=b32 -S
chmod,lchown,fchmod,fchown,chown,setxattr,lsetxattr,fsetxattr,removexattr,lremovexatt
r,fremovexattr,fchownat,fchmodat -F auid\>=1000 -F auid!=unset -F key=perm_mod -a
always,exit -F arch=b32 -S
chmod,lchown,fchmod,fchown,chown,setxattr,lsetxattr,fsetxattr,removexattr,lremovexatt
r,fremovexattr,fchownat,fchmodat -F auid=0 -F key=perm_mod
At the command line, run the following command to load the new audit rules:
/sbin/augenrules --load
Note: An "audit.STIG.rules" file is provided with this guidance for placement in
"/etc/audit/rules.d" that contains all rules needed for auditd.
Note: An older "audit.STIG.rules" may exist and may reference older "GEN" SRG IDs.
This file can be removed and replaced as necessary with an updated one.

## 1.14 PHTN-40-000035 The Photon operating system must enforce password complexity by requiring that at least one uppercase character be used. (Manual)

Level: CAT II

Navigate to and open:
/etc/pam.d/system-password
Configure the pam_pwquality.so line to have the "ucredit" option set to "-1" as follows:
password requisite pam_pwquality.so dcredit=-1 ucredit=-1 lcredit=-1 ocredit=-1
minlen=15 difok=8 enforce_for_root dictcheck=1
Note: On vCenter appliances, the equivalent file must be edited under
"/etc/applmgmt/appliance", if one exists, for the changes to persist after a reboot.

## 1.15 PHTN-40-000036 The Photon operating system must enforce password complexity by requiring that at least one lowercase character be used. (Manual)

Level: CAT II

Navigate to and open:
/etc/pam.d/system-password
Configure the pam_pwquality.so line to have the "lcredit" option set to "-1" as follows:
password requisite pam_pwquality.so dcredit=-1 ucredit=-1 lcredit=-1 ocredit=-1
minlen=15 difok=8 enforce_for_root dictcheck=1
Note: On vCenter appliances, the equivalent file must be edited under
"/etc/applmgmt/appliance", if one exists, for the changes to persist after a reboot.

## 1.16 PHTN-40-000037 The Photon operating system must enforce password complexity by requiring that at least one numeric character be used. (Manual)

Level: CAT II

Navigate to and open:
/etc/pam.d/system-password
Configure the pam_pwquality.so line to have the "dcredit" option set to "-1" as follows:
password requisite pam_pwquality.so dcredit=-1 ucredit=-1 lcredit=-1 ocredit=-1
minlen=15 difok=8 enforce_for_root dictcheck=1
Note: On vCenter appliances, the equivalent file must be edited under
"/etc/applmgmt/appliance", if one exists, for the changes to persist after a reboot.

## 1.17 PHTN-40-000038 The Photon operating system must require the change of at least eight characters when passwords are changed. (Manual)

Level: CAT II

Navigate to and open:
/etc/pam.d/system-password
Configure the pam_pwquality.so line to have the "difok" option set to "8" as follows:
password requisite pam_pwquality.so dcredit=-1 ucredit=-1 lcredit=-1 ocredit=-1
minlen=15 difok=8 enforce_for_root dictcheck=1
Note: On vCenter appliances, the equivalent file must be edited under
"/etc/applmgmt/appliance", if one exists, for the changes to persist after a reboot.

## 1.18 PHTN-40-000039 The operating system must store only encrypted representations of passwords. (Manual)

Level: CAT I

Navigate to and open:
/etc/login.defs
Add or update the following line:
ENCRYPT_METHOD SHA512

## 1.19 PHTN-40-000040 The Photon operating system must not have the telnet package installed. (Manual)

Level: CAT I

At the command line, run the following command:
tdnf remove

## 1.20 PHTN-40-000041 The Photon operating system must enforce one day as the minimum password lifetime. (Manual)

Level: CAT II

Navigate to and open:
/etc/login.defs
Add or update the following line:
PASS_MIN_DAYS 1

## 1.21 PHTN-40-000042 The Photon operating systems must enforce a 90-day maximum password lifetime restriction. (Manual)

Level: CAT II

Navigate to and open:
/etc/login.defs
Add or update the following line:
PASS_MAX_DAYS 90

## 1.22 PHTN-40-000043 The Photon operating system must prohibit password reuse for a minimum of five generations. (Manual)

Level: CAT II

Navigate to and open:
/etc/pam.d/system-password
Configure the pam_pwhistory.so line to have the "remember" option set to 5 or greater
as follows:
password required pam_pwhistory.so remember=5 retry=3 enforce_for_root
use_authtok
Note: On vCenter appliances, the equivalent file must be edited under
"/etc/applmgmt/appliance", if one exists, for the changes to persist after a reboot.

## 1.23 PHTN-40-000044 The Photon operating system must enforce a minimum 15-character password length. (Manual)

Level: CAT II

Navigate to and open:
/etc/pam.d/system-password
Configure the pam_pwquality.so line to have the "minlen" option set to "15" as follows:
password requisite pam_pwquality.so dcredit=-1 ucredit=-1 lcredit=-1 ocredit=-1
minlen=15 difok=8 enforce_for_root dictcheck=1
Note: On vCenter appliances, the equivalent file must be edited under
"/etc/applmgmt/appliance", if one exists, for the changes to persist after a reboot.

## 1.24 PHTN-40-000046 The Photon operating system must require authentication upon booting into single-user and maintenance modes. (Manual)

Level: CAT II

Before proceeding, ensure a snapshot is taken to rollback if needed.
At the command line, run the following command to generate a grub password:
grub2-mkpasswd-pbkdf2
Enter a secure password and ensure this password is stored for break-glass situations.
Users will not be able to recover the root account without knowing this separate
password. Copy the resulting encrypted string.
An example string is below:
grub.pbkdf2.sha512.10000.983A13DF3C51BB2B5130F0B86DDBF0DEA1AAF766BD1
F16B7840F79CE3E35494C4B99F505C99C150071E563DF1D7FE1F45456D5960C4C
79DAB6C49298B02A5558.5B2C49E12D43CC5A876F6738462DE4EFC24939D4BE48
6CDB72CFBCD87FDE93FBAFCB817E01B90F23E53C2502C3230502BC3113BE4F80
B0AFC0EE956E735F7F86
Note: The grub2 package must be installed to generate a password for grub.
Navigate to and open:
/boot/grub2/grub.cfg
Find the line that begins with "set rootpartition". Below this line, paste the following on
its own line:
set superusers="root"
Note: The superusers name can be a value other than root and is not tied to an OS
account.
Below this paste the following, substituting the user's own encrypted string from the
steps above:
password_pbkdf2 root \<YOUR-LONG-STRING-FROM-ABOVE\>
Next edit the default Photon menuentry block with the "--unrestricted" parameter so that
it will continue to boot without prompting for credentials, for example:
menuentry "Photon" --unrestricted { linux /boot/$photon_linux root=$rootpartition
$photon_cmdline $systemd_cmdline audit=1 if [ -f /boot/$photon_initrd ]; then initrd
/boot/$photon_initrd fi }
When booting now, if users press "e" when the Photon splash screen appears, users
will be prompted for credentials before being presented the option to edit the boot
loader before system startup.
Note: Photon does not support building grub changes via grub2-mkconfig.

## 1.25 PHTN-40-000047 The Photon operating system must disable unnecessary kernel modules. (Manual)

Level: CAT II

Navigate to and open:
/etc/modprobe.d/modprobe.conf
Set the contents as follows:
install sctp /bin/false install dccp /bin/false install dccp_ipv4 /bin/false install dccp_ipv6
/bin/false install ipx /bin/false install appletalk /bin/false install decnet /bin/false install rds
/bin/false install tipc /bin/false install bluetooth /bin/false install usb_storage /bin/false
install ieee1394 /bin/false install cramfs /bin/false install freevxfs /bin/false install jffs2
/bin/false install hfs /bin/false install hfsplus /bin/false install squashfs /bin/false install
udf /bin/false

## 1.26 PHTN-40-000049 The Photon operating system must not have duplicate User IDs (UIDs). (Manual)

Level: CAT II

Navigate to and open:
/etc/passwd
Configure each user account that has a duplicate UID with a unique UID.

## 1.27 PHTN-40-000059 The Photon operating system must use mechanisms meeting the requirements of applicable federal laws, Executive orders, directives, policies, regulations, standards, and guidance for authentication to a cryptographic module. (Manual)

Level: CAT II

Navigate to and open:
/etc/pam.d/system-password
Add or update the following line:
password required pam_unix.so sha512 shadow use_authtok

## 1.28 PHTN-40-000067 The Photon operating system must restrict access to the kernel message buffer. (Manual)

Level: CAT II

Navigate to and open:
/etc/sysctl.d/zz-stig-hardening.conf
Add or update the following line:
kernel.dmesg_restrict = 1
At the command line, run the following command to load the new configuration:
/sbin/sysctl --load /etc/sysctl.d/zz-stig-hardening.conf
Note: If the file zz-stig-hardening.conf does not exist, it must be created.

## 1.29 PHTN-40-000068 The Photon operating system must be configured to use TCP syncookies. (Manual)

Level: CAT II

Navigate to and open:
/etc/sysctl.d/zz-stig-hardening.conf
Add or update the following line:
net.ipv4.tcp_syncookies = 1
At the command line, run the following command to load the new configuration:
/sbin/sysctl --load /etc/sysctl.d/zz-stig-hardening.conf
Note: If the file zz-stig-hardening.conf does not exist, it must be created.

## 1.30 PHTN-40-000069 The Photon operating system must terminate idle Secure Shell (SSH) sessions after 15 minutes. (Manual)

Level: CAT II

Navigate to and open:
/etc/ssh/sshd_config
Ensure the "ClientAliveInterval" line is uncommented and set to the following:
ClientAliveInterval 900
At the command line, run the following command:
systemctl restart sshd.service

## 1.31 PHTN-40-000073 The Photon operating system /var/log directory must be restricted. (Manual)

Level: CAT II

At the command line, run the following commands:
chown root:root /var/log chmod 0755 /var/log

## 1.32 PHTN-40-000074 The Photon operating system must reveal error messages only to authorized users. (Manual)

Level: CAT II

Navigate to and open:
/etc/rsyslog.conf
Add or update the following line:
$umask 0037
At the command line, run the following command:
systemctl restart rsyslog.service

## 1.33 PHTN-40-000076 The Photon operating system must audit all account modifications. (Manual)

Level: CAT II

Navigate to and open:
/etc/audit/rules.d/audit.STIG.rules
Add or update the following lines:
-w /usr/sbin/usermod -p x -k usermod -w /usr/sbin/groupmod -p x -k groupmod
At the command line, run the following command to load the new audit rules:
/sbin/augenrules --load
Note: An "audit.STIG.rules" file is provided with this guidance for placement in
"/etc/audit/rules.d" that contains all rules needed for auditd.
Note: An older "audit.STIG.rules" may exist and may reference older "GEN" SRG IDs.
This file can be removed and replaced as necessary with an updated one.

## 1.34 PHTN-40-000078 The Photon operating system must audit all account removal actions. (Manual)

Level: CAT II

Navigate to and open:
/etc/audit/rules.d/audit.STIG.rules
Add or update the following lines:
-w /usr/sbin/userdel -p x -k userdel -w /usr/sbin/groupdel -p x -k groupdel
At the command line, run the following command to load the new audit rules:
/sbin/augenrules --load
Note: An "audit.STIG.rules" file is provided with this guidance for placement in
"/etc/audit/rules.d" that contains all rules needed for auditd.
Note: An older "audit.STIG.rules" may exist and may reference older "GEN" SRG IDs.
This file can be removed and replaced as necessary with an updated one.

## 1.35 PHTN-40-000079 The Photon operating system must implement only approved ciphers to protect the integrity of remote access sessions. (Manual)

Level: CAT I

Navigate to and open:
/etc/ssh/sshd_config
Ensure the "Ciphers" line is uncommented and set to the following:
Ciphers aes256-gcm@openssh.com,aes128-gcm@openssh.com,aes256-ctr,aes192-
ctr,aes128-ctr
At the command line, run the following command:
systemctl restart sshd.service

## 1.36 PHTN-40-000080 The Photon operating system must initiate session audits at system startup. (Manual)

Level: CAT II

Navigate to and open:
/boot/grub2/grub.cfg
Locate the boot command line arguments. An example follows:
linux /boot/$photon_linux root=$rootpartition $photon_cmdline $systemd_cmdline
Add "audit=1" to the end of the line so it reads as follows:
linux /boot/$photon_linux root=$rootpartition $photon_cmdline $systemd_cmdline
audit=1
Note: Do not copy/paste in this example argument line. This may change in future
releases. Find the similar line and append "audit=1" to it.
Reboot the system for the change to take effect.

## 1.37 PHTN-40-000082 The Photon operating system must protect audit tools from unauthorized access. (Manual)

Level: CAT II

At the command line, run the following commands for each file returned:
chown root:root chmod 750
Note: Update permissions to match the target file as listed in the check text.

## 1.38 PHTN-40-000086 The Photon operating system must enforce password complexity by requiring that at least one special character be used. (Manual)

Level: CAT II

Navigate to and open:
/etc/pam.d/system-password
Configure the pam_pwquality.so line to have the "ocredit" option set to "-1" as follows:
password requisite pam_pwquality.so dcredit=-1 ucredit=-1 lcredit=-1 ocredit=-1
minlen=15 difok=8 enforce_for_root dictcheck=1
Note: On vCenter appliances, the equivalent file must be edited under
"/etc/applmgmt/appliance", if one exists, for the changes to persist after a reboot.

## 1.39 PHTN-40-000092 The Photon operating system must use cryptographic mechanisms to protect the integrity of audit tools. (Manual)

Level: CAT I

If the audit system binaries have been altered investigate the cause and then reinstall
the audit package to restore the integrity of the package.
If performed on a VMware reinstalling the audit tools is not supported. The appliance
should be restored from a backup or redeployed once the root cause is remediated.

## 1.40 PHTN-40-000093 The operating system must automatically terminate a user session after inactivity time-outs have expired. (Manual)

Level: CAT II

Navigate to and open:
/etc/profile.d/tmout.sh
Set its content to the following:
TMOUT=900 readonly TMOUT export TMOUT mesg n 2\>/dev/null

## 1.41 PHTN-40-000105 The Photon operating system must enable symlink access control protection in the kernel. (Manual)

Level: CAT I

Navigate to and open:
/etc/sysctl.d/zz-stig-hardening.conf
Add or update the following line:
fs.protected_symlinks = 1
At the command line, run the following command to load the new configuration:
/sbin/sysctl --load /etc/sysctl.d/zz-stig-hardening.conf
Note: If the file zz-stig-hardening.conf does not exist, it must be created.

## 1.42 PHTN-40-000107 The Photon operating system must audit the execution of privileged functions. (Manual)

Level: CAT II

Run the following steps for each file found in the check that does not have a
corresponding line in the audit rules:
Navigate to and open:
/etc/audit/rules.d/audit.STIG.rules
Add the following line:
-a always,exit -F path= -F perm=x -F auid\>=1000 -F auid!=unset -F key=privileged
Run the following command to load the new audit rules:
/sbin/augenrules --load
Note: An "audit.STIG.rules" file is provided with this guidance for placement in
"/etc/audit/rules.d" that contains all rules needed for auditd.
Note: An older "audit.STIG.rules" may exist and may reference older "GEN" SRG IDs.
This file can be removed and replaced as necessary with an updated one.

## 1.43 PHTN-40-000108 The Photon operating system must automatically lock an account until the locked account is released by an administrator when three unsuccessful logon attempts in 15 minutes occur. (Manual)

Level: CAT II

Navigate to and open:
/etc/security/faillock.conf
Add or update the following lines:
unlock_time = 0
Note: On vCenter appliances, the equivalent file must be edited under
"/etc/applmgmt/appliance", if one exists, for the changes to persist after a reboot.

## 1.44 PHTN-40-000110 The Photon operating system must allocate audit record storage capacity to store audit records when audit records are not immediately sent to a central audit record storage facility. (Manual)

Level: CAT III

Navigate to and open:
/etc/audit/auditd.conf
Ensure the following lines are present, not duplicated, and not commented:
num_logs = 5 max_log_file_action = ROTATE
At the command line, run the following command:
pkill -SIGHUP auditd

## 1.45 PHTN-40-000112 The Photon operating system must immediately notify the SA and ISSO when allocated audit record storage volume reaches 75 percent of the repository maximum audit record storage capacity. (Manual)

Level: CAT III

Navigate to and open:
/etc/audit/auditd.conf
Ensure the "space_left" and "space_left_action" lines are uncommented and set to the
following:
space_left = 25% space_left_action = SYSLOG
At the command line, run the following command:
pkill -SIGHUP auditd

## 1.46 PHTN-40-000130 The Photon operating system TDNF package management tool must cryptographically verify the authenticity of all software packages during installation. (Manual)

Level: CAT I

Navigate to and open:
/etc/tdnf/tdnf.conf
Add or update the following line:
gpgcheck=1

## 1.47 PHTN-40-000133 The Photon operating system must require users to reauthenticate for privilege escalation. (Manual)

Level: CAT II

Check the configuration of the "/etc/sudoers" and "/etc/sudoers.d/*" files with the
following command:
visudo
OR
visudo -f /etc/sudoers.d/
Remove any occurrences of "NOPASSWD" tags associated with user accounts with a
password hash.

## 1.48 PHTN-40-000160 The Photon operating system must implement address space layout randomization to protect its memory from unauthorized code execution. (Manual)

Level: CAT II

Navigate to and open:
/etc/sysctl.d/zz-stig-hardening.conf
Add or update the following line:
kernel.randomize_va_space=2
At the command line, run the following command to load the new configuration:
/sbin/sysctl --load /etc/sysctl.d/zz-stig-hardening.conf
Note: If the file zz-stig-hardening.conf does not exist, it must be created.

## 1.49 PHTN-40-000161 The Photon operating system must remove all software components after updated versions have been installed. (Manual)

Level: CAT II

Navigate to and open:
/etc/tdnf/tdnf.conf
Add or update the following line:
clean_requirements_on_remove=1

## 1.50 PHTN-40-000173 The Photon operating system must generate audit records when successful/unsuccessful logon attempts occur. (Manual)

Level: CAT II

Navigate to and open:
/etc/audit/rules.d/audit.STIG.rules
Add or update the following lines:
-w /var/log/faillog -p wa -k logons -w /var/log/lastlog -p wa -k logons -w /var/log/tallylog -
p wa -k logons
At the command line, run the following command to load the new audit rules:
/sbin/augenrules --load
Note: An "audit.STIG.rules" file is provided with this guidance for placement in
"/etc/audit/rules.d" that contains all rules needed for auditd.
Note: An older "audit.STIG.rules" may exist and may reference older "GEN" SRG IDs.
This file can be removed and replaced as necessary with an updated one.

## 1.51 PHTN-40-000182 The Photon operating system must implement NIST FIPS-validated cryptography for the following: to provision digital signatures, to generate cryptographic hashes, and to protect unclassified information requiring confidentiality and cryptographic protection in accordance with applicable federal laws, Executive Orders, directives, policies, regulations, and standards. (Manual)

Level: CAT I

Navigate to and open:
/boot/grub2/grub.cfg
Locate the boot command line arguments. An example follows:
linux /boot/$photon_linux root=$rootpartition $photon_cmdline $systemd_cmdline
Add "fips=1" to the end of the line so it reads as follows:
linux /boot/$photon_linux root=$rootpartition $photon_cmdline $systemd_cmdline fips=1
Note: Do not copy/paste in this example argument line. This may change in future
releases. Find the similar line and append "fips=1" to it.
Reboot the system for the change to take effect.

## 1.52 PHTN-40-000175 The Photon operating system must be configured to audit the loading and unloading of dynamic kernel modules. (Manual)

Level: CAT II

Navigate to and open:
/etc/audit/rules.d/audit.STIG.rules
Add or update the following lines:
-a always,exit -F arch=b32 -S init_module -F key=modules -a always,exit -F arch=b64 -
S init_module -F key=modules
At the command line, run the following command to load the new audit rules:
/sbin/augenrules --load
Note: An "audit.STIG.rules" file is provided with this guidance for placement in
"/etc/audit/rules.d" that contains all rules needed for auditd.
Note: An older "audit.STIG.rules" may exist and may reference older "GEN" SRG IDs.
This file can be removed and replaced as necessary with an updated one.

## 1.53 PHTN-40-000184 The Photon operating system must prevent the use of dictionary words for passwords. (Manual)

Level: CAT II

Navigate to and open:
/etc/pam.d/system-password
Configure the pam_pwquality.so line to have the "dictcheck" option set to "1" as follows:
password requisite pam_pwquality.so dcredit=-1 ucredit=-1 lcredit=-1 ocredit=-1
minlen=15 difok=8 enforce_for_root dictcheck=1
Note: On vCenter appliances, the equivalent file must be edited under
"/etc/applmgmt/appliance", if one exists, for the changes to persist after a reboot.

## 1.54 PHTN-40-000186 The Photon operating system must ensure audit events are flushed to disk at proper intervals. (Manual)

Level: CAT II

Navigate to and open:
/etc/audit/auditd.conf
Add or update the following lines:
flush = INCREMENTAL_ASYNC freq = 50
At the command line, run the following command:
pkill -SIGHUP auditd

## 1.55 PHTN-40-000185 The Photon operating system must enforce a delay of at least four seconds between logon prompts following a failed logon attempt in login.defs. (Manual)

Level: CAT II

Navigate to and open:
/etc/login.defs
Add or update the following line:
FAIL_DELAY 4

## 1.56 PHTN-40-000187 The Photon operating system must define default permissions for all authenticated users in such a way that the user can only read and modify their own files. (Manual)

Level: CAT II

Navigate to and open:
/etc/login.defs
Add or update the following line:
UMASK 077

## 1.57 PHTN-40-000188 The Photon operating system must configure Secure Shell (SSH) to disallow HostbasedAuthentication. (Manual)

Level: CAT I

Navigate to and open:
/etc/ssh/sshd_config
Ensure the "HostbasedAuthentication" line is uncommented and set to the following:
HostbasedAuthentication no
At the command line, run the following command:
systemctl restart sshd.service

## 1.58 PHTN-40-000192 The Photon operating system must be configured to use the pam_faillock.so module. (Manual)

Level: CAT II

Navigate to and open:
/etc/pam.d/system-auth
Add or update the following lines making sure to place the preauth line before the
pam_unix.so module:
auth required pam_faillock.so preauth auth required pam_faillock.so authfail
Navigate to and open:
/etc/pam.d/system-account
Add or update the following lines making sure to place the line before the pam_unix.so
module:
account required pam_faillock.so
Note: The lines shown assume the /etc/security/faillock.conf file is used to configure
pam_faillock.
Note: On vCenter appliances, the equivalent file must be edited under
"/etc/applmgmt/appliance", if one exists, for the changes to persist after a reboot.

## 1.59 PHTN-40-000193 The Photon operating system must prevent leaking information of the existence of a user account. (Manual)

Level: CAT II

Navigate to and open:
/etc/security/faillock.conf
Add or update the following lines:
silent
Note: On vCenter appliances, the equivalent file must be edited under
"/etc/applmgmt/appliance", if one exists, for the changes to persist after a reboot.

## 1.60 PHTN-40-000194 The Photon operating system must audit logon attempts for unknown users. (Manual)

Level: CAT II

Navigate to and open:
/etc/security/faillock.conf
Add or update the following lines:
audit
Note: On vCenter appliances, the equivalent file must be edited under
"/etc/applmgmt/appliance", if one exists, for the changes to persist after a reboot.

## 1.61 PHTN-40-000195 The Photon operating system must include root when automatically locking an account until the locked account is released by an administrator when three unsuccessful logon attempts occur during a 15-minute time period. (Manual)

Level: CAT II

Navigate to and open:
/etc/security/faillock.conf
Add or update the following lines:
even_deny_root
Note: On vCenter appliances, the equivalent file must be edited under
"/etc/applmgmt/appliance", if one exists, for the changes to persist after a reboot.

## 1.62 PHTN-40-000196 The Photon operating system must persist lockouts between system reboots. (Manual)

Level: CAT II

Navigate to and open:
/etc/security/faillock.conf
Add or update the following lines:
dir = /var/log/faillock
Note: On vCenter appliances, the equivalent file must be edited under
"/etc/applmgmt/appliance", if one exists, for the changes to persist after a reboot.

## 1.63 PHTN-40-000197 The Photon operating system must be configured to use the pam_pwquality.so module. (Manual)

Level: CAT II

Navigate to and open:
/etc/pam.d/system-password
Add or update the pam_pwquality.so module line as follows:
password requisite pam_pwquality.so dcredit=-1 ucredit=-1 lcredit=-1 ocredit=-1
minlen=15 difok=8 enforce_for_root dictcheck=1
Note: The line must be configured before pam_pwhistory.so.
Note: On vCenter appliances, the equivalent file must be edited under
"/etc/applmgmt/appliance", if one exists, for the changes to persist after a reboot.

## 1.64 PHTN-40-000199 The Photon operating system TDNF package management tool must cryptographically verify the authenticity of all software packages during installation for all repos. (Manual)

Level: CAT I

Open the file where "gpgcheck" is not set to 1 with a text editor.
Add or update the following line:
gpgcheck=1

## 1.65 PHTN-40-000200 The Photon operating system must configure the Secure Shell (SSH) SyslogFacility. (Manual)

Level: CAT II

Navigate to and open:
/etc/ssh/sshd_config
Ensure the "SyslogFacility" line is uncommented and set to the following:
SyslogFacility AUTHPRIV
At the command line, run the following command:
systemctl restart sshd.service

## 1.66 PHTN-40-000201 The Photon operating system must enable Secure Shell (SSH) authentication logging. (Manual)

Level: CAT II

Navigate to and open:
/etc/ssh/sshd_config
Ensure the "LogLevel" line is uncommented and set to the following:
LogLevel INFO
At the command line, run the following command:
systemctl restart sshd.service

## 1.67 PHTN-40-000203 The Photon operating system must terminate idle Secure Shell (SSH) sessions. (Manual)

Level: CAT II

Navigate to and open:
/etc/ssh/sshd_config
Ensure the "ClientAliveCountMax" line is uncommented and set to the following:
ClientAliveCountMax 0
At the command line, run the following command:
systemctl restart sshd.service

## 1.68 PHTN-40-000204 The Photon operating system must audit all account modifications. (Manual)

Level: CAT II

Navigate to and open:
/etc/audit/rules.d/audit.STIG.rules
Add or update the following lines:
-w /etc/passwd -p wa -k passwd -w /etc/shadow -p wa -k shadow -w /etc/group -p wa -k
group -w /etc/gshadow -p wa -k gshadow
At the command line, run the following command to load the new audit rules:
/sbin/augenrules --load
Note: An "audit.STIG.rules" file is provided with this guidance for placement in
"/etc/audit/rules.d" that contains all rules needed for auditd.
Note: An older "audit.STIG.rules" may exist and may reference older "GEN" SRG IDs.
This file can be removed and replaced as necessary with an updated one.

## 1.69 PHTN-40-000206 The Photon operating system must enforce a delay of at least four seconds between logon prompts following a failed logon attempt. (Manual)

Level: CAT II

Navigate to and open:
/etc/pam.d/system-auth
Add or update the following line:
auth optional pam_faildelay.so delay=4000000
Note: On vCenter appliances, the equivalent file must be edited under
"/etc/applmgmt/appliance", if one exists, for the changes to persist after a reboot.

## 1.70 PHTN-40-000207 The Photon operating system must configure Secure Shell (SSH) to disallow authentication with an empty password. (Manual)

Level: CAT I

Navigate to and open:
/etc/ssh/sshd_config
Ensure the "PermitEmptyPasswords" line is uncommented and set to the following:
PermitEmptyPasswords no
At the command line, run the following command:
systemctl restart sshd.service

## 1.71 PHTN-40-000208 The Photon operating system must configure Secure Shell (SSH) to disable user environment processing. (Manual)

Level: CAT I

Navigate to and open:
/etc/ssh/sshd_config
Ensure the "PermitUserEnvironment" line is uncommented and set to the following:
PermitUserEnvironment no
At the command line, run the following command:
systemctl restart sshd.service

## 1.72 PHTN-40-000209 The Photon operating system must create a home directory for all new local interactive user accounts. (Manual)

Level: CAT II

Navigate to and open:
/etc/login.defs
Add or update the following line:
CREATE_HOME yes

## 1.73 PHTN-40-000211 The Photon operating system must configure Secure Shell (SSH) to disallow Generic Security Service Application Program Interface (GSSAPI) authentication. (Manual)

Level: CAT II

Navigate to and open:
/etc/ssh/sshd_config
Ensure the "GSSAPIAuthentication" line is uncommented and set to the following:
GSSAPIAuthentication no
At the command line, run the following command:
systemctl restart sshd.service

## 1.74 PHTN-40-000210 The Photon operating system must disable the debug-shell service. (Manual)

Level: CAT II

At the command line, run the following commands:
systemctl stop debug-shell.service systemctl disable debug-shell.service

## 1.75 PHTN-40-000212 The Photon operating system must configure Secure Shell (SSH) to disable X11 forwarding. (Manual)

Level: CAT II

Navigate to and open:
/etc/ssh/sshd_config
Ensure the "X11Forwarding" line is uncommented and set to the following:
X11Forwarding no
At the command line, run the following command:
systemctl restart sshd.service

## 1.76 PHTN-40-000213 The Photon operating system must configure Secure Shell (SSH) to perform strict mode checking of home directory configuration files. (Manual)

Level: CAT II

Navigate to and open:
/etc/ssh/sshd_config
Ensure the "StrictModes" line is uncommented and set to the following:
StrictModes yes
At the command line, run the following command:
systemctl restart sshd.service

## 1.77 PHTN-40-000214 The Photon operating system must configure Secure Shell (SSH) to disallow Kerberos authentication. (Manual)

Level: CAT II

Navigate to and open:
/etc/ssh/sshd_config
Ensure the "KerberosAuthentication" line is uncommented and set to the following:
KerberosAuthentication no
At the command line, run the following command:
systemctl restart sshd.service

## 1.78 PHTN-40-000215 The Photon operating system must configure Secure Shell (SSH) to disallow compression of the encrypted session stream. (Manual)

Level: CAT II

Navigate to and open:
/etc/ssh/sshd_config
Ensure the "Compression" line is uncommented and set to the following:
Compression no
At the command line, run the following command:
systemctl restart sshd.service

## 1.79 PHTN-40-000216 The Photon operating system must configure Secure Shell (SSH) to display the last login immediately after authentication. (Manual)

Level: CAT II

Navigate to and open:
/etc/ssh/sshd_config
Ensure the "PrintLastLog" line is uncommented and set to the following:
PrintLastLog yes
At the command line, run the following command:
systemctl restart sshd.service

## 1.80 PHTN-40-000217 The Photon operating system must configure Secure Shell (SSH) to ignore user-specific trusted hosts lists. (Manual)

Level: CAT II

Navigate to and open:
/etc/ssh/sshd_config
Ensure the "IgnoreRhosts" line is uncommented and set to the following:
IgnoreRhosts yes
At the command line, run the following command:
systemctl restart sshd.service

## 1.81 PHTN-40-000218 The Photon operating system must configure Secure Shell (SSH) to ignore user-specific known_host files. (Manual)

Level: CAT II

Navigate to and open:
/etc/ssh/sshd_config
Ensure the "IgnoreUserKnownHosts" line is uncommented and set to the following:
IgnoreUserKnownHosts yes
At the command line, run the following command:
systemctl restart sshd.service

## 1.82 PHTN-40-000219 The Photon operating system must configure Secure Shell (SSH) to limit the number of allowed login attempts per connection. (Manual)

Level: CAT II

Navigate to and open:
/etc/ssh/sshd_config
Ensure the "MaxAuthTries" line is uncommented and set to the following:
MaxAuthTries 6
At the command line, run the following command:
systemctl restart sshd.service

## 1.83 PHTN-40-000220 The Photon operating system must configure Secure Shell (SSH) to restrict AllowTcpForwarding. (Manual)

Level: CAT II

Navigate to and open:
/etc/ssh/sshd_config
Ensure the "AllowTcpForwarding" line is uncommented and set to the following:
AllowTcpForwarding no
At the command line, run the following command:
systemctl restart sshd.service

## 1.84 PHTN-40-000221 The Photon operating system must configure Secure Shell (SSH) to restrict LoginGraceTime. (Manual)

Level: CAT II

Navigate to and open:
/etc/ssh/sshd_config
Ensure the "LoginGraceTime" line is uncommented and set to the following:
LoginGraceTime 30
At the command line, run the following command:
systemctl restart sshd.service

## 1.85 PHTN-40-000222 The Photon operating system must be configured so that the x86 Ctrl-Alt-Delete key sequence is disabled on the command line. (Manual)

Level: CAT II

At the command line, run the following commands:
systemctl disable ctrl-alt-del.target systemctl mask ctrl-alt-del.target systemctl daemon-
reload

## 1.86 PHTN-40-000223 The Photon operating system must not forward IPv4 or IPv6 source-routed packets. (Manual)

Level: CAT II

Navigate to and open:
/etc/sysctl.d/zz-stig-hardening.conf
Add or update the following lines:
net.ipv4.conf.all.accept_source_route = 0 net.ipv4.conf.default.accept_source_route = 0
net.ipv6.conf.all.accept_source_route = 0 net.ipv6.conf.default.accept_source_route = 0
At the command line, run the following command to load the new configuration:
/sbin/sysctl --load /etc/sysctl.d/zz-stig-hardening.conf
Note: If the file zz-stig-hardening.conf does not exist, it must be created.

## 1.87 PHTN-40-000224 The Photon operating system must not respond to IPv4 Internet Control Message Protocol (ICMP) echoes sent to a broadcast address. (Manual)

Level: CAT II

Navigate to and open:
/etc/sysctl.d/zz-stig-hardening.conf
Add or update the following line:
net.ipv4.icmp_echo_ignore_broadcasts = 1
At the command line, run the following command to load the new configuration:
/sbin/sysctl --load /etc/sysctl.d/zz-stig-hardening.conf
Note: If the file zz-stig-hardening.conf does not exist, it must be created.

## 1.88 PHTN-40-000225 The Photon operating system must prevent IPv4 Internet Control Message Protocol (ICMP) redirect messages from being accepted. (Manual)

Level: CAT II

Navigate to and open:
/etc/sysctl.d/zz-stig-hardening.conf
Add or update the following lines:
net.ipv4.conf.all.accept_redirects = 0 net.ipv4.conf.default.accept_redirects = 0
At the command line, run the following command to load the new configuration:
/sbin/sysctl --load /etc/sysctl.d/zz-stig-hardening.conf
Note: If the file zz-stig-hardening.conf does not exist, it must be created.

## 1.89 PHTN-40-000226 The Photon operating system must prevent IPv4 Internet Control Message Protocol (ICMP) secure redirect messages from being accepted. (Manual)

Level: CAT II

Navigate to and open:
/etc/sysctl.d/zz-stig-hardening.conf
Add or update the following lines:
net.ipv4.conf.all.secure_redirects = 0 net.ipv4.conf.default.secure_redirects = 0
At the command line, run the following command to load the new configuration:
/sbin/sysctl --load /etc/sysctl.d/zz-stig-hardening.conf
Note: If the file zz-stig-hardening.conf does not exist, it must be created.

## 1.90 PHTN-40-000227 The Photon operating system must not send IPv4 Internet Control Message Protocol (ICMP) redirects. (Manual)

Level: CAT II

Navigate to and open:
/etc/sysctl.d/zz-stig-hardening.conf
Add or update the following lines:
net.ipv4.conf.all.send_redirects = 0 net.ipv4.conf.default.send_redirects = 0
At the command line, run the following command to load the new configuration:
/sbin/sysctl --load /etc/sysctl.d/zz-stig-hardening.conf
Note: If the file zz-stig-hardening.conf does not exist, it must be created.

## 1.91 PHTN-40-000228 The Photon operating system must log IPv4 packets with impossible addresses. (Manual)

Level: CAT II

Navigate to and open:
/etc/sysctl.d/zz-stig-hardening.conf
Add or update the following lines:
net.ipv4.conf.all.log_martians = 1 net.ipv4.conf.default.log_martians = 1
At the command line, run the following command to load the new configuration:
/sbin/sysctl --load /etc/sysctl.d/zz-stig-hardening.conf
Note: If the file zz-stig-hardening.conf does not exist, it must be created.

## 1.92 PHTN-40-000229 The Photon operating system must use a reverse-path filter for IPv4 network traffic. (Manual)

Level: CAT II

Navigate to and open:
/etc/sysctl.d/zz-stig-hardening.conf
Add or update the following lines:
net.ipv4.conf.all.rp_filter = 1 net.ipv4.conf.default.rp_filter = 1
At the command line, run the following command to load the new configuration:
/sbin/sysctl --load /etc/sysctl.d/zz-stig-hardening.conf
Note: If the file zz-stig-hardening.conf does not exist, it must be created.

## 1.93 PHTN-40-000231 The Photon operating system must not perform IPv4 packet forwarding. (Manual)

Level: CAT II

Navigate to and open:
/etc/sysctl.d/zz-stig-hardening.conf
Add or update the following line:
net.ipv4.ip_forward = 0
At the command line, run the following command to load the new configuration:
/sbin/sysctl --load /etc/sysctl.d/zz-stig-hardening.conf
Note: If the file zz-stig-hardening.conf does not exist, it must be created.

## 1.94 PHTN-40-000232 The Photon operating system must send TCP timestamps. (Manual)

Level: CAT II

Navigate to and open:
/etc/sysctl.d/zz-stig-hardening.conf
Add or update the following line:
net.ipv4.tcp_timestamps = 1
At the command line, run the following command to load the new configuration:
/sbin/sysctl --load /etc/sysctl.d/zz-stig-hardening.conf
Note: If the file zz-stig-hardening.conf does not exist, it must be created.

## 1.95 PHTN-40-000233 The Photon operating system must be configured to protect the Secure Shell (SSH) public host key from unauthorized modification. (Manual)

Level: CAT II

At the command line, run the following commands for each returned file:
chmod 644 chown root:root systemctl restart sshd.service

## 1.96 PHTN-40-000234 The Photon operating system must be configured to protect the Secure Shell (SSH) private host key from unauthorized access. (Manual)

Level: CAT II

At the command line, run the following commands for each returned file:
chmod 600 chown root:root systemctl restart sshd.service

## 1.97 PHTN-40-000235 The Photon operating system must enforce password complexity on the root account. (Manual)

Level: CAT II

Navigate to and open:
/etc/pam.d/system-password
Configure the pam_pwquality.so line to have the "enforce_for_root" option present as
follows:
password requisite pam_pwquality.so dcredit=-1 ucredit=-1 lcredit=-1 ocredit=-1
minlen=15 difok=8 enforce_for_root dictcheck=1
Note: On vCenter appliances, the equivalent file must be edited under
"/etc/applmgmt/appliance", if one exists, for the changes to persist after a reboot.

## 1.98 PHTN-40-000236 The Photon operating system must disable systemd fallback DNS. (Manual)

Level: CAT II

Navigate to and open:
/etc/systemd/resolved.conf
Add or update the "FallbackDNS" entry to the following:
FallbackDNS=
Restart the Systemd resolved service by running the following command:
systemctl restart systemd-resolved
Note: If this option is not given, a compiled-in list of DNS servers is used instead, which
is undesirable.

## 1.99 PHTN-40-000237 The Photon operating system must configure AIDE to detect changes to baseline configurations. (Manual)

Level: CAT II

Update the /etc/aide.conf file with the template provided as a supplemental document.
At the command line, run the following commands to generate an AIDE database to use
for file monitoring:
aide --init cp /var/lib/aide/aide.db.new.gz /var/lib/aide/aide.db.gz
Note: It is recommended to run these fix steps after all other STIG configurations have
been completed so that the AIDE database includes those updates.

## 1.100 PHTN-40-000238 The Photon operating system must generate audit records for all access and modifications to the opasswd file. (Manual)

Level: CAT II

Navigate to and open:
/etc/audit/rules.d/audit.STIG.rules
Add or update the following lines:
-w /etc/security/opasswd -p wa -k opasswd
At the command line, run the following command to load the new audit rules:
/sbin/augenrules --load
Note: An "audit.STIG.rules" file is provided with this guidance for placement in
"/etc/audit/rules.d" that contains all rules needed for auditd.
Note: An older "audit.STIG.rules" may exist and may reference older "GEN" SRG IDs.
This file can be removed and replaced as necessary with an updated one.

## 1.101 PHTN-40-000239 The Photon operating system must implement only approved Message Authentication Codes (MACs) to protect the integrity of remote access sessions. (Manual)

Level: CAT I

Navigate to and open:
/etc/ssh/sshd_config
Ensure the "MACs" line is uncommented and set to the following:
MACs hmac-sha2-512,hmac-sha2-256
At the command line, run the following command:
systemctl restart sshd.service

## 1.102 PHTN-40-000242 The Photon operating system must enable the rsyslog service. (Manual)

Level: CAT II

At the command line, run the following commands:
systemctl enable rsyslog systemctl start rsyslog

## 1.103 PHTN-40-000243 The Photon operating system must be configured to use the pam_pwhistory.so module. (Manual)

Level: CAT II

Navigate to and open:
/etc/pam.d/system-password
Add or update the pam_pwhistory.so module line as follows:
password required pam_pwhistory.so remember=5 retry=3 enforce_for_root
use_authtok
Note: The line must be configured after pam_pwquality.so.
Note: On vCenter appliances, the equivalent file must be edited under
"/etc/applmgmt/appliance", if one exists, for the changes to persist after a reboot.

## 1.104 PHTN-40-000244 The Photon operating system must enable hardlink access control protection in the kernel. (Manual)

Level: CAT II

Navigate to and open:
/etc/sysctl.d/zz-stig-hardening.conf
Add or update the following line:
fs.protected_hardlinks = 1
At the command line, run the following command to load the new configuration:
/sbin/sysctl --load /etc/sysctl.d/zz-stig-hardening.conf
Note: If the file zz-stig-hardening.conf does not exist, it must be created.

## 1.105 PHTN-40-000246 The Photon operating system must restrict core dumps. (Manual)

Level: CAT II

Navigate to and open:
/etc/sysctl.d/zz-stig-hardening.conf
Add or update the following line:
fs.suid_dumpable = 0
At the command line, run the following command to load the new configuration:
/sbin/sysctl --load /etc/sysctl.d/zz-stig-hardening.conf
Note: If the file zz-stig-hardening.conf does not exist, it must be created.

## 1.106 PHTN-40-000247 The Photon operating system must not allow empty passwords. (Manual)

Level: CAT II

Navigate to and open:
/etc/pam.d/system-password or /etc/pam.d/system-auth
Remove the "nullok" argument on the "pam_unix.so" module line.
Note: On vCenter appliances, the equivalent file must be edited under
"/etc/applmgmt/appliance", if one exists, for the changes to persist after a reboot.
