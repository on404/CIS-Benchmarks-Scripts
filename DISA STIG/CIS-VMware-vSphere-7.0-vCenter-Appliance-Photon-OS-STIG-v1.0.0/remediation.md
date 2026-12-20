# Remediation steps - CIS VMware vSphere 7.0 vCenter Appliance Photon OS STIG Benchmark v1.0.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 PHTN-30-000001 The Photon operating system must audit all account creations. (Manual)

Level: CAT II

Navigate to and open:
/etc/audit/rules.d/audit.STIG.rules
Add or update the following lines:

```text
-w /usr/sbin/useradd -p x -k useradd
-w /usr/sbin/groupadd -p x -k groupadd
```

At the command line, run the following command to load the new audit rules:

```text
# /sbin/augenrules --load
```

Note: A new "audit.STIG.rules" file is provided for placement in "/etc/audit/rules.d" that
contains all rules needed for auditd.
Note: An older "audit.STIG.rules" may exist and may reference older "GEN" SRG
IDs. This file can be removed and replaced as necessary with an updated one.

## 1.2 PHTN-30-000002 The Photon operating system must automatically lock an account when three unsuccessful logon attempts occur. (Manual)

Level: CAT II

Navigate to and open:
/etc/pam.d/system-auth
Remove any existing "pam_tally2.so" line and add the following line after the
"pam_unix.so" statement:
auth required pam_tally2.so deny=3 onerr=fail audit even_deny_root unlock_time=900
root_unlock_time=300
Navigate to and open:
/etc/pam.d/system-account
Remove any existing "pam_tally2.so" line and add the following line after the
"pam_unix.so" statement:
account required pam_tally2.so onerr=fail audit
Note: On vCenter appliances, the equivalent file must be edited under
"/etc/applmgmt/appliance", if one exists, for the changes to persist after a reboot.

## 1.3 PHTN-30-000003 The Photon operating system must display the Standard Mandatory DOD Notice and Consent Banner before granting Secure Shell (SSH) access. (Manual)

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
this IS), you consent to the following conditions:
-The USG routinely intercepts and monitors communications on this IS for purposes
including, but not limited to, penetration testing, COMSEC monitoring, network
operations and defense, personnel misconduct (PM), law enforcement (LE), and
counterintelligence (CI) investigations.
-At any time, the USG may inspect and seize data stored on this IS.
-Communications using, or data stored on, this IS are not private, are subject to routine
monitoring, interception, and search, and may be disclosed or used for any USG
authorized purpose.
-This IS includes security measures (e.g., authentication and access controls) to protect
USG interests--not for your personal benefit or privacy.
-Notwithstanding the above, using this IS does not constitute consent to PM, LE or CI
investigative searching or monitoring of the content of privileged communications, or
work product, related to personal representation or services by attorneys,
psychotherapists, or clergy, and their assistants. Such communications and work
product are private and confidential. See User Agreement for details."
At the command line, run the following command:

```text
# systemctl restart sshd.service
```

## 1.4 PHTN-30-000004 The Photon operating system must limit the number of concurrent sessions to 10 for all accounts and/or account types. (Manual)

Level: CAT II

At the command line, run the following command:

```text
# echo '*       hard    maxlogins       10' >> /etc/security/limits.conf
```

## 1.5 PHTN-30-000005 The Photon operating system must set a session inactivity timeout of 15 minutes or less. (Manual)

Level: CAT II

Navigate to and open:
/etc/profile.d/tmout.sh
Set its content to the following:
TMOUT=900
readonly TMOUT
export TMOUT
mesg n 2\>/dev/null

## 1.6 PHTN-30-000006 The Photon operating system must have the sshd SyslogFacility set to "authpriv". (Manual)

Level: CAT II

Navigate to and open:
/etc/ssh/sshd_config
Ensure the "SyslogFacility" line is uncommented and set to the following:
SyslogFacility AUTHPRIV
At the command line, run the following command:

```text
# systemctl restart sshd.service
```

## 1.7 PHTN-30-000007 The Photon operating system must have sshd authentication logging enabled. (Manual)

Level: CAT II

Navigate to and open:
/etc/rsyslog.conf
Add the following line:
authpriv.* /var/log/auth.log
Note: The path can be substituted for another suitable log destination.
At the command line, run the following command:

```text
# systemctl restart rsyslog.service
```

## 1.8 PHTN-30-000008 The Photon operating system must have the sshd LogLevel set to "INFO". (Manual)

Level: CAT II

Navigate to and open:
/etc/ssh/sshd_config
Ensure the "LogLevel" line is uncommented and set to the following:
LogLevel INFO
At the command line, run the following command:

```text
# systemctl restart sshd.service
```

## 1.9 PHTN-30-000009 The Photon operating system must configure sshd to use approved encryption algorithms. (Manual)

Level: CAT III

Navigate to and open:
/etc/ssh/sshd_config
Ensure the "FipsMode" line is uncommented and set to the following:
FipsMode yes
At the command line, run the following command:

```text
# systemctl restart sshd.service
```

## 1.10 PHTN-30-000010 The Photon operating system must configure auditd to log to disk. (Manual)

Level: CAT II

Navigate to and open:
/etc/audit/auditd.conf
Ensure the "write_logs" line is uncommented and set to the following:
write_logs = yes
At the command line, run the following command:

```text
# killproc auditd -TERM
# systemctl start auditd
```

## 1.11 PHTN-30-000011 The Photon operating system must configure auditd to use the correct log format. (Manual)

Level: CAT II

Navigate to and open:
/etc/audit/auditd.conf
Ensure the "log_format" line is uncommented and set to the following:
log_format = RAW
At the command line, run the following command:

```text
# killproc auditd -TERM
# systemctl start auditd
```

## 1.12 PHTN-30-000012 The Photon operating system must be configured to audit the execution of privileged functions. (Manual)

Level: CAT II

Navigate to and open:
/etc/audit/rules.d/audit.STIG.rules
Add the following lines:

```text
-a always,exit -F arch=b32 -S execve -C uid!=euid -F euid=0 -F key=execpriv -a always,exit -F arch=b64 -S execve -C uid!=euid -F euid=0 -F key=execpriv -a always,exit -F arch=b32 -S execve -C gid!=egid -F egid=0 -F key=execpriv -a always,exit -F arch=b64 -S execve -C gid!=egid -F egid=0 -F key=execpriv
```

At the command line, run the following command to load the new audit rules:

```text
# /sbin/augenrules --load
```

Note: A new "audit.STIG.rules" file is provided for placement in "/etc/audit/rules.d" that
contains all rules needed for auditd.
Note: An older "audit.STIG.rules" may exist if the file exists and references older "GEN"
SRG IDs. This file can be removed and replaced as necessary with an updated one.

## 1.13 PHTN-30-000013 The Photon operating system must have the auditd service running. (Manual)

Level: CAT II

At the command line, run the following commands:

```text
# systemctl enable auditd
# systemctl start auditd
```

## 1.14 PHTN-30-000014 The Photon operating system audit log must log space limit problems to syslog. (Manual)

Level: CAT II

Navigate to and open:
/etc/audit/auditd.conf
Ensure the "space_left_action" line is uncommented and set to the following:
space_left_action = SYSLOG
At the command line, run the following commands:

```text
# killproc auditd -TERM
# systemctl start auditd
```

## 1.15 PHTN-30-000015 The Photon operating system audit log must attempt to log audit failures to syslog. (Manual)

Level: CAT II

Navigate to and open:
/etc/audit/auditd.conf
Ensure the following lines are present, not duplicated, and not commented:

```text
disk_full_action = SYSLOG
disk_error_action = SYSLOG
admin_space_left_action = SYSLOG
```

At the command line, run the following commands:

```text
# killproc auditd -TERM
# systemctl start auditd
```

## 1.16 PHTN-30-000016 The Photon operating system audit log must have correct permissions. (Manual)

Level: CAT II

At the command line, run the following command:

```text
#  chmod 0600 <audit log file>
```

Replace \<audit log file\> with the log files more permissive than 0600.

## 1.17 PHTN-30-000017 The Photon operating system audit log must be owned by root. (Manual)

Level: CAT II

At the command line, run the following command:

```text
#  chown root:root <audit log file>
```

Replace \<audit log file\> with the log files not owned by root.

## 1.18 PHTN-30-000018 The Photon operating system audit log must be group-owned by root. (Manual)

Level: CAT II

At the command line, run the following command:

```text
#  chown root:root <audit log file>
```

Replace \<audit log file\> with the log files not group owned by root.

## 1.19 PHTN-30-000019 The Photon operating system must allow only the information system security manager (ISSM) (or individuals or roles appointed by the ISSM) to select which auditable events are to be audited. (Manual)

Level: CAT II

At the command line, run the following command:

```text
# chmod 640 <file>
```

Replace \<file\> with any file with incorrect permissions.

## 1.20 PHTN-30-000020 The Photon operating system must generate audit records when successful/unsuccessful attempts to access privileges occur. (Manual)

Level: CAT II

Navigate to and open:
/etc/audit/rules.d/audit.STIG.rules
Add the following lines:

```text
-a always,exit -F arch=b64 -S chmod,fchmod,chown,fchown,fchownat,fchmodat -F
auid>=1000 -F auid!=4294967295 -F key=perm_mod
-a always,exit -F arch=b64 -S chmod,fchmod,chown,fchown,lchown,setxattr,lsetxattr,fsetxattr,removexattr,lremovexattr,fremovexattr,fchownat,fchmodat -F key=perm_mod
-a always,exit -F arch=b32 -S chmod,fchmod,fchown,chown,fchownat,fchmodat -F
auid>=1000 -F auid!=4294967295 -F key=perm_mod
-a always,exit -F arch=b32 -S chmod,lchown,fchmod,fchown,chown,setxattr,lsetxattr,fsetxattr,removexattr,lremovexattr,fremovexattr,fchownat,fchmodat -F key=perm_mod
```

At the command line, run the following command to load the new audit rules:

```text
# /sbin/augenrules --load
```

Note: A new "audit.STIG.rules" file is provided for placement in "/etc/audit/rules.d" that
contains all rules needed for auditd.
Note: An older "audit.STIG.rules" may exist if the file exists and references older "GEN"
SRG IDs. This file can be removed and replaced as necessary with an updated one.

## 1.21 PHTN-30-000021 The Photon operating system must enforce password complexity by requiring that at least one uppercase character be used. (Manual)

Level: CAT II

Navigate to and open:
/etc/pam.d/system-password
Add the following, replacing any existing "pam_cracklib.so" line:
password requisite pam_cracklib.so dcredit=-1 ucredit=-1 lcredit=-1 ocredit=-1 minlen=8
minclass=4 difok=4 retry=3 maxsequence=0 enforce_for_root
Note: On vCenter appliances, the equivalent file must be edited under
"/etc/applmgmt/appliance", if one exists, for the changes to persist after a reboot.

## 1.22 PHTN-30-000022 The Photon operating system must enforce password complexity by requiring that at least one lowercase character be used. (Manual)

Level: CAT II

Navigate to and open:
/etc/pam.d/system-password
Add the following, replacing any existing "pam_cracklib.so" line:
password requisite pam_cracklib.so dcredit=-1 ucredit=-1 lcredit=-1 ocredit=-1 minlen=8
minclass=4 difok=4 retry=3 maxsequence=0 enforce_for_root
Note: On vCenter appliances, the equivalent file must be edited under
"/etc/applmgmt/appliance", if one exists, for the changes to persist after a reboot.

## 1.23 PHTN-30-000023 The Photon operating system must enforce password complexity by requiring that at least one numeric character be used. (Manual)

Level: CAT II

Navigate to and open:
/etc/pam.d/system-password
Add the following, replacing any existing "pam_cracklib.so" line:
password requisite pam_cracklib.so dcredit=-1 ucredit=-1 lcredit=-1 ocredit=-1 minlen=8
minclass=4 difok=4 retry=3 maxsequence=0 enforce_for_root
Note: On vCenter appliances, the equivalent file must be edited under
"/etc/applmgmt/appliance", if one exists, for the changes to persist after a reboot.

## 1.24 PHTN-30-000024 The Photon operating system must require that new passwords are at least four characters different from the old password. (Manual)

Level: CAT II

Navigate to and open:
/etc/pam.d/system-password
Add the following, replacing any existing "pam_cracklib.so" line:
password requisite pam_cracklib.so dcredit=-1 ucredit=-1 lcredit=-1 ocredit=-1 minlen=8
minclass=4 difok=4 retry=3 maxsequence=0 enforce_for_root
Note: On vCenter appliances, the equivalent file must be edited under
"/etc/applmgmt/appliance", if one exists, for the changes to persist after a reboot.

## 1.25 PHTN-30-000025 The Photon operating system must store only encrypted representations of passwords. (Manual)

Level: CAT II

Navigate to and open:
/etc/login.defs
Add or replace the ENCRYPT_METHOD line as follows:
ENCRYPT_METHOD SHA512

## 1.26 PHTN-30-000026 The Photon operating system must use an OpenSSH server version that does not support protocol 1. (Manual)

Level: CAT II

Installing openssh manually is not supported by VMware for appliances. Revert to a
previous backup or redeploy the appliance.

## 1.27 PHTN-30-000027 The Photon operating system must be configured so that passwords for new users are restricted to a 24-hour minimum lifetime. (Manual)

Level: CAT II

Navigate to and open:
/etc/login.defs
Modify the "PASS_MIN_DAYS" line to the following:
PASS_MIN_DAYS 1

## 1.28 PHTN-30-000028 The Photon operating system must be configured so that passwords for new users are restricted to a 90-day maximum lifetime. (Manual)

Level: CAT II

Navigate to and open:
/etc/login.def
Modify the "PASS_MAX_DAYS" line to the following:
PASS_MAX_DAYS 90

## 1.29 PHTN-30-000029 The Photon operating system must prohibit password reuse for a minimum of five generations. (Manual)

Level: CAT II

Navigate to and open:
/etc/pam.d/system-password
Add the following line after the "password requisite pam_cracklib.so" statement:
password requisite pam_pwhistory.so enforce_for_root use_authtok remember=5
retry=3
Note: On vCenter appliances, the equivalent file must be edited under
"/etc/applmgmt/appliance", if one exists, for the changes to persist after a reboot.

## 1.30 PHTN-30-000030 The Photon operating system must enforce a minimum eight-character password length. (Manual)

Level: CAT II

Navigate to and open:
/etc/pam.d/system-password
Add the following, replacing any existing "pam_cracklib.so" line:
password requisite pam_cracklib.so dcredit=-1 ucredit=-1 lcredit=-1 ocredit=-1 minlen=8
minclass=4 difok=4 retry=3 maxsequence=0 enforce_for_root
Note: On vCenter appliances, the equivalent file must be edited under
"/etc/applmgmt/appliance", if one exists, for the changes to persist after a reboot.

## 1.31 PHTN-30-000031 The Photon operating system must require authentication upon booting into single-user and maintenance modes. (Manual)

Level: CAT I

At the command line, run the following command:

```text
# grub2-mkpasswd-pbkdf2
```

Enter a secure password and ensure this password is stored for break-glass situations.
The vCenter root account cannot be recovered without knowing this separate password.
Copy the resulting encrypted string.
An example string is below:

```text
grub.pbkdf2.sha512.10000.983A13DF3C51BB2B5130F0B86DDBF0DEA1AAF766BD1F16B7840F79CE3E35494C4B99F505C99C150071E563DF1D7FE1F45456D5960C4C79DAB6C49298B02A5558.5B2C49E12D43CC5A876F6738462DE4EFC24939D4BE486CDB72CFBCD87FDE93FBAFCB817E01B90F23E53C2502C3230502BC3113BE4F80B0AFC0EE956E735F7F86
```

Navigate to and open:
/boot/grub2/grub.cfg
Find the line that begins with "set rootpartition". Below this line, paste the following on
its own line:

```text
set superusers="root"
```

Below this, paste the following, substituting the encrypted string from the steps above:

```text
password_pbkdf2 root <YOUR-LONG-STRING-FROM-ABOVE>
```

Photon ships with one menuentry block by default. Copy that entire block and paste it
right below itself.
Example:

```text
menuentry "Photon" {
    linux "/"$photon_linux root=$rootpartition net.ifnames=0 $photon_cmdline coredump_filter=0x37 consoleblank=0
    if [ "$photon_initrd" ]; then
        initrd "/"$photon_initrd
    fi
}
menuentry "Photon" {
    linux "/"$photon_linux root=$rootpartition net.ifnames=0 $photon_cmdline coredump_filter=0x37 consoleblank=0
    if [ "$photon_initrd" ]; then
        initrd "/"$photon_initrd
    fi
}
```

Modify the first menuentry block to add the "--unrestricted" option as follows:

```text
menuentry "Photon" --unrestricted {
```

Modify the second menuentry block to add the allowed user as follows:

```text
menuentry "Recover Photon" --users root {
```

This concludes the fix. To verify, here is an example grub.cfg snippet:

```text
...
set rootpartition=PARTUUID=326e5b0f-42fb-471a-8209-18964c4a2ed3
set superusers="root"
password_pbkdf2 root grub.pbkdf2.sha512.10000.983A13DF3C51BB2B5130F0B86DDBF0DEA1AAF766BD1F16B7840F79CE3E35494C4B99F505C99C150071E563DF1D7FE1F45456D5960C4C79DAB6C49298B02A5558.5B2C49E12D43CC5A876F6738462DE4EFC24939D4BE486CDB72CFBCD87FDE93FBAFCB817E01B90F23E53C2502C3230502BC3113BE4F80B0AFC0EE956E735F7F86
menuentry "Photon" --unrestricted {
    linux "/"$photon_linux root=$rootpartition net.ifnames=0 $photon_cmdline coredump_filter=0x37 consoleblank=0
    if [ "$photon_initrd" ]; then
        initrd "/"$photon_initrd
    fi
}
menuentry "Recover Photon" --users root {
    linux "/"$photon_linux root=$rootpartition net.ifnames=0 $photon_cmdline coredump_filter=0x37 consoleblank=0
    if [ "$photon_initrd" ]; then
        initrd "/"$photon_initrd
    fi
}
```

## 1.32 PHTN-30-000032 The Photon operating system must disable the loading of unnecessary kernel modules. (Manual)

Level: CAT II

Navigate to and open:
/etc/modprobe.d/modprobe.conf
Set the contents as follows:

```text
install sctp /bin/false
install dccp /bin/false
install dccp_ipv4 /bin/false
install dccp_ipv6 /bin/false
install ipx /bin/false
install appletalk /bin/false
install decnet /bin/false
install rds /bin/false
install tipc /bin/false
install bluetooth /bin/false
install usb_storage /bin/false
install ieee1394 /bin/false
install cramfs /bin/false
install freevxfs /bin/false
install jffs2 /bin/false
install hfs /bin/false
install hfsplus /bin/false
install squashfs /bin/false
install udf /bin/false
```

## 1.33 PHTN-30-000033 The Photon operating system must not have duplicate User IDs (UIDs). (Manual)

Level: CAT II

Navigate to and open:
/etc/passwd
Configure each user account that has a duplicate UID with a unique UID.

## 1.34 PHTN-30-000035 The Photon operating system must disable new accounts immediately upon password expiration. (Manual)

Level: CAT II

Navigate to and open:
/etc/default/useradd
Remove an existing "INACTIVE" line and add the following line:
INACTIVE=0

## 1.35 PHTN-30-000036 The Photon operating system must use Transmission Control Protocol (TCP) syncookies. (Manual)

Level: CAT II

At the command line, run the following commands:

```text
# sed -i -e "/^net.ipv4.tcp_syncookies/d" /etc/sysctl.conf
# echo net.ipv4.tcp_syncookies=1>>/etc/sysctl.conf
# /sbin/sysctl --load
```

## 1.36 PHTN-30-000037 The Photon operating system must configure sshd to disconnect idle Secure Shell (SSH) sessions. (Manual)

Level: CAT II

Navigate to and open:
/etc/ssh/sshd_config
Ensure the "ClientAliveInterval" line is uncommented and set to the following:
ClientAliveInterval 900
At the command line, run the following command:

```text
# systemctl restart sshd.service
```

## 1.37 PHTN-30-000038 The Photon operating system must configure sshd to disconnect idle Secure Shell (SSH) sessions. (Manual)

Level: CAT II

Navigate to and open:
/etc/ssh/sshd_config
Ensure the "ClientAliveCountMax" line is uncommented and set to the following:
ClientAliveCountMax 0
At the command line, run the following command:

```text
# systemctl restart sshd.service
```

## 1.38 PHTN-30-000040 The Photon operating system "/var/log" directory must be owned by root. (Manual)

Level: CAT II

At the command line, run the following command:

```text
# chown root:root /var/log
```

## 1.39 PHTN-30-000041 The Photon operating system messages file must have the correct ownership and file permissions. (Manual)

Level: CAT II

At the command line, run the following commands:

```text
# chown root:root /var/log/messages
# chmod 0640 /var/log/messages
```

## 1.40 PHTN-30-000042 The Photon operating system must audit all account modifications. (Manual)

Level: CAT II

Navigate to and open:
/etc/audit/rules.d/audit.STIG.rules
Add the following lines:

```text
-w /usr/sbin/usermod -p x -k usermod
-w /usr/sbin/groupmod -p x -k groupmod
```

At the command line, run the following command to load the new audit rules:

```text
# /sbin/augenrules --load
```

Note: A new "audit.STIG.rules" file is provided for placement in "/etc/audit/rules.d" that
contains all rules needed for auditd.
Note: An older "audit.STIG.rules" may exist if the file exists and references older "GEN"
SRG IDs. This file can be removed and replaced as necessary with an updated one.

## 1.41 PHTN-30-000043 The Photon operating system must audit all account modifications. (Manual)

Level: CAT II

Navigate to and open:
/etc/audit/rules.d/audit.STIG.rules
Add the following lines:

```text
-w /etc/passwd -p wa -k passwd
-w /etc/shadow -p wa -k shadow
-w /etc/group -p wa -k group
-w /etc/gshadow -p wa -k gshadow
```

At the command line, run the following command to load the new audit rules:

```text
# /sbin/augenrules --load
```

Note: A new "audit.STIG.rules" file is provided for placement in "/etc/audit/rules.d" that
contains all rules needed for auditd.
Note: An older "audit.STIG.rules" may exist if the file exists and references older "GEN"
SRG IDs. This file can be removed and replaced as necessary with an updated one.

## 1.42 PHTN-30-000044 The Photon operating system must audit all account disabling actions. (Manual)

Level: CAT II

Navigate to and open:
/etc/audit/rules.d/audit.STIG.rules
Add the following lines:

```text
-w /usr/bin/passwd -p x -k passwd
```

At the command line, run the following command to load the new audit rules:

```text
# /sbin/augenrules --load
```

Note: A new "audit.STIG.rules" file is provided for placement in "/etc/audit/rules.d" that
contains all rules needed for auditd.
Note: An older "audit.STIG.rules" may exist if the file exists and references older "GEN"
SRG IDs. This file can be removed and replaced as necessary with an updated one.

## 1.43 PHTN-30-000045 The Photon operating system must audit all account removal actions. (Manual)

Level: CAT II

Navigate to and open:
/etc/audit/rules.d/audit.STIG.rules
Add the following lines:

```text
-w /usr/sbin/userdel -p x -k userdel
-w /usr/sbin/groupdel -p x -k groupdel
```

At the command line, run the following command to load the new audit rules:

```text
# /sbin/augenrules --load
```

Note: A new "audit.STIG.rules" file is provided for placement in "/etc/audit/rules.d" that
contains all rules needed for auditd.
Note: An older "audit.STIG.rules" may exist if the file exists and references older "GEN"
SRG IDs. This file can be removed and replaced as necessary with an updated one.

## 1.44 PHTN-30-000046 The Photon operating system must initiate auditing as part of the boot process. (Manual)

Level: CAT II

Navigate to and open:
/boot/grub2/grub.cfg
Locate the boot command line arguments. An example follows:
linux /$photon_linux root=$rootpartition $photon_cmdline $systemd_cmdline
Add "audit=1" to the end of the line so it reads as follows:
linux /$photon_linux root=$rootpartition $photon_cmdline $systemd_cmdline audit=1
Note: Do not copy/paste in this example argument line. This may change in future
releases. Find the similar line and append "audit=1" to it.
Reboot the system for the change to take effect.

## 1.45 PHTN-30-000047 The Photon operating system audit files and directories must have correct permissions. (Manual)

Level: CAT II

At the command line, run the following command:

```text
# chown root:root /etc/audit/auditd.conf
```

## 1.46 PHTN-30-000048 The Photon operating system must protect audit tools from unauthorized modification and deletion. (Manual)

Level: CAT II

At the command line, run the following command for each file returned for user and
group ownership:

```text
# chown root:root <file>
```

At the command line, run the following command for each file returned for file
permissions:

```text
# chmod 750 <file>
```

## 1.47 PHTN-30-000050 The Photon operating system must enforce password complexity by requiring that at least one special character be used. (Manual)

Level: CAT II

Navigate to and open:
/etc/pam.d/system-password
Add the following, replacing any existing "pam_cracklib.so" line:
password requisite pam_cracklib.so dcredit=-1 ucredit=-1 lcredit=-1 ocredit=-1 minlen=8
minclass=4 difok=4 retry=3 maxsequence=0 enforce_for_root
Note: On vCenter appliances, the equivalent file must be edited under
"/etc/applmgmt/appliance", if one exists, for the changes to persist after a reboot.

## 1.48 PHTN-30-000051 The Photon operating system package files must not be modified. (Manual)

Level: CAT II

If the audit system binaries have been altered, the system must be taken offline and the
information system security manager (ISSM) notified immediately.
Reinstalling the audit tools is not supported. The appliance should be restored from a
backup or redeployed once the root cause is remediated.

## 1.49 PHTN-30-000054 The Photon operating system must audit the execution of privileged functions. (Manual)

Level: CAT II

At the command line, run the following command to obtain a list of setuid files:

```text
# find / -xdev -perm -4000 -type f -o -perm -2000 -type f | sort
```

Execute the following for each setuid file found in the first command that does not have
a corresponding line in the audit rules:
Navigate to and open:
/etc/audit/rules.d/audit.STIG.rules
Add the following line:

```text
-a always,exit -F path=<setuid_path> -F perm=x -F auid>=1000 -F auid!=4294967295 -F key=privileged
```

Execute the following command to load the new audit rules:

```text
# /sbin/augenrules --load
```

Note: A new "audit.STIG.rules" file is provided for placement in "/etc/audit/rules.d" that
contains all rules needed for auditd.
Note: An older "audit.STIG.rules" may exist if the file exists and references older "GEN"
SRG IDs. This file can be removed and replaced as necessary with an updated one.

## 1.50 PHTN-30-000055 The Photon operating system must configure auditd to keep five rotated log files. (Manual)

Level: CAT II

Navigate to and open:
/etc/audit/auditd.conf
Add or change the "num_logs" line as follows:
num_logs = 5
At the command line, run the following commands:

```text
# killproc auditd -TERM
# systemctl start auditd
```

## 1.51 PHTN-30-000056 The Photon operating system must configure auditd to keep logging in the event max log file size is reached. (Manual)

Level: CAT II

Navigate to and open:
/etc/audit/auditd.conf
Add or change the "max_log_file_action" line as follows:
max_log_file_action = IGNORE
Note: This can also be set to "ROTATE" if another tool is not used to rotate auditd logs.
At the command line, run the following commands:

```text
# killproc auditd -TERM
# systemctl start auditd
```

## 1.52 PHTN-30-000057 The Photon operating system must configure auditd to log space limit problems to syslog. (Manual)

Level: CAT II

Navigate to and open:
/etc/audit/auditd.conf
Ensure the "space_left" line is uncommented and set to the following:
space_left = 75
At the command line, run the following commands:

```text
# killproc auditd -TERM
# systemctl start auditd
```

## 1.53 PHTN-30-000059 The Photon operating system RPM package management tool must cryptographically verify the authenticity of all software packages during installation. (Manual)

Level: CAT II

Open the file containing "nosignature" with a text editor and remove the option.

## 1.54 PHTN-30-000060 The Photon operating system RPM package management tool must cryptographically verify the authenticity of all software packages during installation. (Manual)

Level: CAT II

Navigate to and open:
/etc/tdnf/tdnf.conf
Remove any existing "gpgcheck" setting and add the following line:
gpgcheck=1

## 1.55 PHTN-30-000061 The Photon operating system YUM repository must cryptographically verify the authenticity of all software packages during installation. (Manual)

Level: CAT II

Open the file where "gpgcheck" is not set to "1" with a text editor.
Remove any existing "gpgcheck" setting and add the following line at the end of the file:
gpgcheck=1

## 1.56 PHTN-30-000062 The Photon operating system must require users to reauthenticate for privilege escalation. (Manual)

Level: CAT II

Check the configuration of the "/etc/sudoers" and "/etc/sudoers.d/*" files with the
following command:

```text
# visudo
OR
# visudo -f /etc/sudoers.d/<file name>
```

Remove any occurrences of "NOPASSWD" tags associated with user accounts with a
password hash.

## 1.57 PHTN-30-000064 The Photon operating system must configure sshd to use FIPS 140-2 ciphers. (Manual)

Level: CAT III

Navigate to and open:
/etc/ssh/sshd_config
Ensure the "Ciphers" line is uncommented and set to the following:
Ciphers aes128-ctr,aes128-gcm@openssh.com,aes192-ctr,aes256-
gcm@openssh.com,aes256-ctr
At the command line, run the following command:

```text
# systemctl restart sshd.service
```

## 1.58 PHTN-30-000065 The Photon operating system must implement address space layout randomization (ASLR) to protect its memory from unauthorized code execution. (Manual)

Level: CAT II

Navigate to and open:
/etc/sysctl.d/50-security-hardening.conf
Ensure the "randomize_va_space" is uncommented and set to the following:
kernel.randomize_va_space=2
At the command line, run the following command:

```text
# sysctl --system
```

## 1.59 PHTN-30-000066 The Photon operating system must remove all software components after updated versions have been installed. (Manual)

Level: CAT II

Navigate to and open:
/etc/tdnf/tdnf.conf
Remove any existing "clean_requirements_on_remove" line and ensure the following
line is present:
clean_requirements_on_remove=true

## 1.60 PHTN-30-000067 The Photon operating system must generate audit records when the sudo command is used. (Manual)

Level: CAT II

Navigate to and open:
/etc/audit/rules.d/audit.STIG.rules
Add the following line:

```text
-a always,exit -F path=/usr/bin/sudo -F perm=x -F auid>=1000 -F auid!=4294967295 -F key=privileged
```

Execute the following command to load the new audit rules:

```text
# /sbin/augenrules --load
```

Note: A new "audit.STIG.rules" file is provided for placement in "/etc/audit/rules.d" that
contains all rules needed for auditd.
Note: An older "audit.STIG.rules" may exist if the file exists and references older "GEN"
SRG IDs. This file can be removed and replaced as necessary with an updated one.

## 1.61 PHTN-30-000068 The Photon operating system must generate audit records when successful/unsuccessful logon attempts occur. (Manual)

Level: CAT II

Navigate to and open:
/etc/audit/rules.d/audit.STIG.rules
Add the following lines:

```text
-w /var/log/faillog -p wa
-w /var/log/lastlog -p wa
-w /var/log/tallylog -p wa
```

Execute the following command to load the new audit rules:

```text
# /sbin/augenrules --load
```

Note: A new "audit.STIG.rules" file is provided for placement in "/etc/audit/rules.d" that
contains all rules needed for auditd.
Note: An older "audit.STIG.rules" may exist if the file exists and references older "GEN"
SRG IDs. This file can be removed and replaced as necessary with an updated one.

## 1.62 PHTN-30-000069 The Photon operating system must audit the "insmod" module. (Manual)

Level: CAT II

Navigate to and open:
/etc/audit/rules.d/audit.STIG.rules
Add the following lines:

```text
-w /sbin/insmod -p x
```

Execute the following command to load the new audit rules:

```text
# /sbin/augenrules --load
```

Note: A new "audit.STIG.rules" file is provided for placement in "/etc/audit/rules.d" that
contains all rules needed for auditd.
Note: An older "audit.STIG.rules" may exist if the file exists and references older "GEN"
SRG IDs. This file can be removed and replaced as necessary with an updated one.

## 1.63 PHTN-30-000070 The Photon operating system auditd service must generate audit records for all account creations, modifications, disabling, and termination events. (Manual)

Level: CAT II

Navigate to and open:
/etc/audit/rules.d/audit.STIG.rules
Add the following line:

```text
-w /etc/security/opasswd -p wa -k opasswd
```

Execute the following command to load the new audit rules:

```text
# /sbin/augenrules --load
```

Note: A new "audit.STIG.rules" file is provided for placement in "/etc/audit/rules.d" that
contains all rules needed for auditd.
Note: An older "audit.STIG.rules" may exist if the file exists and references older "GEN"
SRG IDs. This file can be removed and replaced as necessary with an updated one.

## 1.64 PHTN-30-000071 The Photon operating system must use the "pam_cracklib" module. (Manual)

Level: CAT II

Navigate to and open:
/etc/pam.d/system-password
Add the following, replacing any existing "pam_cracklib.so" line:
password requisite pam_cracklib.so dcredit=-1 ucredit=-1 lcredit=-1 ocredit=-1 minlen=8
minclass=4 difok=4 retry=3 maxsequence=0 enforce_for_root
Note: On vCenter appliances, the equivalent file must be edited under
"/etc/applmgmt/appliance", if one exists, for the changes to persist after a reboot.

## 1.65 PHTN-30-000072 The Photon operating system must set the "FAIL_DELAY" parameter. (Manual)

Level: CAT II

Navigate to and open:
/etc/login.defs
Add the following line after the last auth statement:
FAIL_DELAY 4

## 1.66 PHTN-30-000073 The Photon operating system must enforce a delay of at least four seconds between logon prompts following a failed logon attempt. (Manual)

Level: CAT II

Navigate to and open:
/etc/pam.d/system-auth
Remove any existing "pam_faildelay" line and add the following line at the end of the
file:

```text
auth       optional pam_faildelay.so delay=4000000
```

Note: On vCenter appliances, the equivalent file must be edited under
"/etc/applmgmt/appliance", if one exists, for the changes to persist after a reboot.

## 1.67 PHTN-30-000074 The Photon operating system must ensure audit events are flushed to disk at proper intervals. (Manual)

Level: CAT II

Navigate to and open:
/etc/audit/auditd.conf
Ensure the following line is present and any existing "flush" and "freq" settings are
removed:

```text
flush = INCREMENTAL_ASYNC
freq = 50
```

## 1.68 PHTN-30-000075 The Photon operating system must create a home directory for all new local interactive user accounts. (Manual)

Level: CAT II

Navigate to and open:
/etc/login.defs
Ensure the following is present and any existing "CREATE_HOME" line is removed:

```text
CREATE_HOME     yes
```

## 1.69 PHTN-30-000076 The Photon operating system must disable the debug-shell service. (Manual)

Level: CAT II

At the command line, run the following commands:

```text
# systemctl stop debug-shell.service
# systemctl disable debug-shell.service
```

Reboot for changes to take effect.

## 1.70 PHTN-30-000078 The Photon operating system must configure sshd to disallow Generic Security Service Application Program Interface (GSSAPI) authentication. (Manual)

Level: CAT II

Navigate to and open:
/etc/ssh/sshd_config
Ensure the "GSSAPIAuthentication" line is uncommented and set to the following:
GSSAPIAuthentication no
At the command line, run the following command:

```text
# systemctl restart sshd.service
```

## 1.71 PHTN-30-000079 The Photon operating system must configure sshd to disable environment processing. (Manual)

Level: CAT II

Navigate to and open:
/etc/ssh/sshd_config
Ensure the "PermitUserEnvironment" line is uncommented and set to the following:
PermitUserEnvironment no
At the command line, run the following command:

```text
# systemctl restart sshd.service
```

## 1.72 PHTN-30-000080 The Photon operating system must configure sshd to disable X11 forwarding. (Manual)

Level: CAT II

Navigate to and open:
/etc/ssh/sshd_config
Ensure the "X11Forwarding" line is uncommented and set to the following:
X11Forwarding no
At the command line, run the following command:

```text
# systemctl restart sshd.service
```

## 1.73 PHTN-30-000081 The Photon operating system must configure sshd to perform strict mode checking of home directory configuration files. (Manual)

Level: CAT II

Navigate to and open:
/etc/ssh/sshd_config
Ensure the "StrictModes" line is uncommented and set to the following:
StrictModes yes
At the command line, run the following command:

```text
# systemctl restart sshd.service
```

## 1.74 PHTN-30-000082 The Photon operating system must configure sshd to disallow Kerberos authentication. (Manual)

Level: CAT II

Navigate to and open:
/etc/ssh/sshd_config
Ensure the "KerberosAuthentication" line is uncommented and set to the following:
KerberosAuthentication no
At the command line, run the following command:

```text
# systemctl restart sshd.service
```

## 1.75 PHTN-30-000083 The Photon operating system must configure sshd to disallow authentication with an empty password. (Manual)

Level: CAT II

Navigate to and open:
/etc/ssh/sshd_config
Ensure the "PermitEmptyPasswords" line is uncommented and set to the following:
PermitEmptyPasswords no
At the command line, run the following command:

```text
# systemctl restart sshd.service
```

## 1.76 PHTN-30-000084 The Photon operating system must configure sshd to disallow compression of the encrypted session stream. (Manual)

Level: CAT II

Navigate to and open:
/etc/ssh/sshd_config
Ensure the "Compression" line is uncommented and set to the following:
Compression no
At the command line, run the following command:

```text
# systemctl restart sshd.service
```

## 1.77 PHTN-30-000085 The Photon operating system must configure sshd to display the last login immediately after authentication. (Manual)

Level: CAT II

Navigate to and open:
/etc/ssh/sshd_config
Ensure the "PrintLastLog" line is uncommented and set to the following:
PrintLastLog yes
At the command line, run the following command:

```text
# systemctl restart sshd.service
```

## 1.78 PHTN-30-000086 The Photon operating system must configure sshd to ignore user-specific trusted hosts lists. (Manual)

Level: CAT II

Navigate to and open:
/etc/ssh/sshd_config
Ensure the "IgnoreRhosts" line is uncommented and set to the following:
IgnoreRhosts yes
At the command line, run the following command:

```text
# systemctl restart sshd.service
```

## 1.79 PHTN-30-000087 The Photon operating system must configure sshd to ignore user-specific "known_host" files. (Manual)

Level: CAT II

Navigate to and open:
/etc/ssh/sshd_config
Ensure the "IgnoreUserKnownHosts" line is uncommented and set to the following:
IgnoreUserKnownHosts yes
At the command line, run the following command:

```text
# systemctl restart sshd.service
```

## 1.80 PHTN-30-000088 The Photon operating system must configure sshd to limit the number of allowed login attempts per connection. (Manual)

Level: CAT II

Navigate to and open:
/etc/ssh/sshd_config
Ensure the "MaxAuthTries" line is uncommented and set to the following:
MaxAuthTries 6
At the command line, run the following command:

```text
# systemctl restart sshd.service
```

## 1.81 PHTN-30-000089 The Photon operating system must be configured so the x86 Ctrl-Alt-Delete key sequence is disabled on the command line. (Manual)

Level: CAT II

At the command line, run the following command:

```text
# systemctl mask ctrl-alt-del.target
```

## 1.82 PHTN-30-000090 The Photon operating system must be configured so the "/etc/skel" default scripts are protected from unauthorized modification. (Manual)

Level: CAT II

At the command line, run the following commands:

```text
# chmod 750 /etc/skel/.bash_logout
# chmod 644 /etc/skel/.bash_profile
# chmod 750 /etc/skel/.bashrc
# chown root:root /etc/skel/.bash_logout
# chown root:root /etc/skel/.bash_profile
# chown root:root /etc/skel/.bashrc
```

## 1.83 PHTN-30-000091 The Photon operating system must be configured so the "/root" path is protected from unauthorized access. (Manual)

Level: CAT II

At the command line, run the following commands:

```text
# chmod 700 /root
# chown root:root /root
```

## 1.84 PHTN-30-000092 The Photon operating system must be configured so that all global initialization scripts are protected from unauthorized modification. (Manual)

Level: CAT II

At the command line, run the following commands for each returned file:

```text
# chmod o-w <file>
# chown root:root <file>
```

## 1.85 PHTN-30-000093 The Photon operating system must be configured so that all system startup scripts are protected from unauthorized modification. (Manual)

Level: CAT II

At the command line, run the following commands for each returned file:

```text
# chmod o-w <file>
# chown root:root <file>
```

## 1.86 PHTN-30-000094 The Photon operating system must be configured so that all files have a valid owner and group owner. (Manual)

Level: CAT II

At the command line, run the following command for each returned file:

```text
# chown root:root <file>
```

## 1.87 PHTN-30-000095 The Photon operating system must be configured so the "/etc/cron.allow" file is protected from unauthorized modification. (Manual)

Level: CAT II

At the command line, run the following commands:

```text
# chmod 600 /etc/cron.allow
# chown root:root /etc/cron.allow
```

## 1.88 PHTN-30-000096 The Photon operating system must be configured so that all cron jobs are protected from unauthorized modification. (Manual)

Level: CAT II

At the command line, run the following commands for each returned file:

```text
# chmod 644 <file>
# chown root <file>
```

## 1.89 PHTN-30-000097 The Photon operating system must be configured so that all cron paths are protected from unauthorized modification. (Manual)

Level: CAT II

At the command line, run the following commands for each returned file:

```text
# chmod 755 <path>
# chown root:root <path>
```

## 1.90 PHTN-30-000098 The Photon operating system must not forward IPv4 or IPv6 source-routed packets. (Manual)

Level: CAT II

At the command line, run the following command:

```text
# for SETTING in $(/sbin/sysctl -aN --pattern "net.ipv[4|6].conf.(all|default|eth.*).accept_source_route"); do sed -i -e "/^${SETTING}/d" /etc/sysctl.conf;echo $SETTING=0>>/etc/sysctl.conf; done
# /sbin/sysctl --load
```

## 1.91 PHTN-30-000099 The Photon operating system must not respond to IPv4 Internet Control Message Protocol (ICMP) echoes sent to a broadcast address. (Manual)

Level: CAT II

At the command line, run the following commands:

```text
# sed -i -e "/^net.ipv4.icmp_echo_ignore_broadcasts/d" /etc/sysctl.conf
# echo net.ipv4.icmp_echo_ignore_broadcasts=1>>/etc/sysctl.conf
# /sbin/sysctl --load
```

## 1.92 PHTN-30-000100 The Photon operating system must prevent IPv4 Internet Control Message Protocol (ICMP) redirect messages from being accepted. (Manual)

Level: CAT II

At the command line, run the following command:

```text
# for SETTING in $(/sbin/sysctl -aN --pattern "net.ipv4.conf.(all|default|eth.*).accept_redirects"); do sed -i -e "/^${SETTING}/d" /etc/sysctl.conf;echo $SETTING=0>>/etc/sysctl.conf; done
# /sbin/sysctl --load
```

## 1.93 PHTN-30-000101 The Photon operating system must prevent IPv4 Internet Control Message Protocol (ICMP) secure redirect messages from being accepted. (Manual)

Level: CAT II

At the command line, run the following command:

```text
# for SETTING in $(/sbin/sysctl -aN --pattern "net.ipv4.conf.(all|default|eth.*).secure_redirects"); do sed -i -e "/^${SETTING}/d" /etc/sysctl.conf;echo $SETTING=0>>/etc/sysctl.conf; done
# /sbin/sysctl --load
```

## 1.94 PHTN-30-000102 The Photon operating system must not send IPv4 Internet Control Message Protocol (ICMP) redirects. (Manual)

Level: CAT II

At the command line, run the following command:

```text
# for SETTING in $(/sbin/sysctl -aN --pattern "net.ipv4.conf.(all|default|eth.*).send_redirects"); do sed -i -e "/^${SETTING}/d" /etc/sysctl.conf;echo $SETTING=0>>/etc/sysctl.conf; done
# /sbin/sysctl --load
```

## 1.95 PHTN-30-000103 The Photon operating system must log IPv4 packets with impossible addresses. (Manual)

Level: CAT II

At the command line, run the following command:

```text
# for SETTING in $(/sbin/sysctl -aN --pattern "net.ipv4.conf.(all|default|eth.*).log_martians"); do sed -i -e "/^${SETTING}/d" /etc/sysctl.conf;echo $SETTING=1>>/etc/sysctl.conf; done
# /sbin/sysctl --load
```

## 1.96 PHTN-30-000104 The Photon operating system must use a reverse-path filter for IPv4 network traffic. (Manual)

Level: CAT II

At the command line, run the following command:

```text
# for SETTING in $(/sbin/sysctl -aN --pattern "net.ipv4.conf.(all|default|eth.*)\.rp_filter"); do sed -i -e "/^${SETTING}/d" /etc/sysctl.conf;echo $SETTING=1>>/etc/sysctl.conf; done
# /sbin/sysctl --load
```

## 1.97 PHTN-30-000105 The Photon operating system must not perform multicast packet forwarding. (Manual)

Level: CAT II

At the command line, run the following command:

```text
# for SETTING in $(/sbin/sysctl -aN --pattern "net.ipv[4|6].conf.(all|default|eth.*).mc_forwarding"); do sed -i -e "/^${SETTING}/d" /etc/sysctl.conf;echo $SETTING=0>>/etc/sysctl.conf; done
# /sbin/sysctl --load
```

## 1.98 PHTN-30-000106 The Photon operating system must not perform IPv4 packet forwarding. (Manual)

Level: CAT II

At the command line, run the following commands:

```text
# sed -i -e "/^net.ipv4.ip_forward/d" /etc/sysctl.conf
# echo net.ipv4.ip_forward=0>>/etc/sysctl.conf
# /sbin/sysctl --load
```

## 1.99 PHTN-30-000107 The Photon operating system must send Transmission Control Protocol (TCP) timestamps. (Manual)

Level: CAT II

At the command line, run the following commands:

```text
# sed -i -e "/^net.ipv4.tcp_timestamps/d" /etc/sysctl.conf
# echo net.ipv4.tcp_timestamps=1>>/etc/sysctl.conf
# /sbin/sysctl --load
```

## 1.100 PHTN-30-000108 The Photon operating system must be configured to protect the Secure Shell (SSH) public host key from unauthorized modification. (Manual)

Level: CAT II

At the command line, run the following commands for each returned file:

```text
# chmod 644 <file>
# chown root:root <file>
```

## 1.101 PHTN-30-000109 The Photon operating system must be configured to protect the Secure Shell ( SSH) private host key from unauthorized access. (Manual)

Level: CAT II

At the command line, run the following commands for each returned file:

```text
# chmod 600 <file>
# chown root:root <file>
```

## 1.102 PHTN-30-000110 The Photon operating system must enforce password complexity on the root account. (Manual)

Level: CAT II

Navigate to and open:
/etc/pam.d/system-password
Add the following, replacing any existing "pam_cracklib.so" line:
password requisite pam_cracklib.so dcredit=-1 ucredit=-1 lcredit=-1 ocredit=-1 minlen=8
minclass=4 difok=4 retry=3 maxsequence=0 enforce_for_root
Note: On vCenter appliances, the equivalent file must be edited under
"/etc/applmgmt/appliance", if one exists, for the changes to persist after a reboot.

## 1.103 PHTN-30-000111 The Photon operating system must protect all boot configuration files from unauthorized modification. (Manual)

Level: CAT II

At the command line, run the following commands for each returned file:

```text
# chmod 644 <file>
# chown root:root <file>
```

## 1.104 PHTN-30-000112 The Photon operating system must protect sshd configuration from unauthorized access. (Manual)

Level: CAT II

At the command line, run the following commands:

```text
# chmod 600 /etc/ssh/sshd_config
# chown root:root /etc/ssh/sshd_config
```

## 1.105 PHTN-30-000113 The Photon operating system must protect all "sysctl" configuration files from unauthorized access. (Manual)

Level: CAT II

At the command line, run the following commands for each returned file:

```text
# chmod 600 <file>
# chown root:root <file>
```

## 1.106 PHTN-30-000114 The Photon operating system must set the "umask" parameter correctly. (Manual)

Level: CAT II

Navigate to and open:
/etc/login.defs
Ensure the "UMASK" line is uncommented and set to the following:
UMASK 077

## 1.107 PHTN-30-000115 The Photon operating system must configure sshd to disallow HostbasedAuthentication. (Manual)

Level: CAT II

Navigate to and open:
/etc/ssh/sshd_config
Ensure the "HostbasedAuthentication" line is uncommented and set to the following:
HostbasedAuthentication no
At the command line, run the following command:

```text
# systemctl restart sshd.service
```

## 1.108 PHTN-30-000117 The Photon operating system must store only encrypted representations of passwords. (Manual)

Level: CAT II

Navigate to and open:
/etc/pam.d/system-password
Add the argument "sha512" to the "password" line:
password required pam_unix.so sha512 shadow try_first_pass
Note: On vCenter appliances, the equivalent file must be edited under
"/etc/applmgmt/appliance", if one exists, for the changes to persist after a reboot.

## 1.109 PHTN-30-000118 The Photon operating system must ensure the old passwords are being stored. (Manual)

Level: CAT II

At the command line, run the following commands:

```text
# touch /etc/security/opasswd
# chown root:root /etc/security/opasswd
# chmod 0600 /etc/security/opasswd
```

## 1.110 PHTN-30-000119 The Photon operating system must configure sshd to restrict AllowTcpForwarding. (Manual)

Level: CAT II

Navigate to and open:
/etc/ssh/sshd_config
Ensure the "AllowTcpForwarding" line is uncommented and set to the following:
AllowTcpForwarding no
At the command line, run the following command:

```text
# systemctl restart sshd.service
```

## 1.111 PHTN-30-000120 The Photon operating system must configure sshd to restrict LoginGraceTime. (Manual)

Level: CAT II

Navigate to and open:
/etc/ssh/sshd_config
Ensure the "LoginGraceTime" line is uncommented and set to the following:
LoginGraceTime 30
At the command line, run the following command:

```text
# systemctl restart sshd.service
```

## 1.112 PHTN-30-000240 The Photon operating system must implement NIST FIPS-validated cryptography for the following: to provision digital signatures, generate cryptographic hashes, and protect unclassified information requiring confidentiality and cryptographic protection in accordance with applicable federal laws, Executive Orders, directives, policies, regulations, and standards. (Manual)

Level: CAT II

Navigate to and open:
/boot/grub2/grub.cfg
Locate the kernel command line, which will start with "linux", and add "fips=1" to the
end. For example:
linux /$photon_linux audit=1 root=$rootpartition $photon_cmdline coredump_filter=0x37
consoleblank=0 $systemd_cmdline fips=1
Reboot the system for the change to take effect.
Note: The "fipsify" package must be installed for FIPS mode to work properly.

## 1.113 PHTN-30-000245 The Photon operating system must disable systemd fallback Domain Name System (DNS). (Manual)

Level: CAT II

Navigate to and open:
/etc/systemd/resolved.conf
Add or update the "FallbackDNS" entry to the following:
FallbackDNS=
Restart the systemd resolved service by running the following command:

```text
# systemctl restart systemd-resolved
```

Note: If this option is not given, a compiled-in list of DNS servers is used instead, which
is undesirable.
