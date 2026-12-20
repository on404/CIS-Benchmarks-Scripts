# Remediation steps - CIS Apple macOS 14 (Sonoma) STIG Benchmark v1.0.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 APPL-14-000001 The macOS system must prevent Apple Watch from terminating a session lock. (Manual)

Level: CAT II

Configure the macOS system to prevent Apple Watch from terminating a session lock
by installing the "com.apple.applicationaccess" configuration profile.

## 1.2 APPL-14-000002 The macOS system must enforce screen saver password. (Manual)

Level: CAT II

Configure the macOS system to prompt users to enter a password to unlock the screen
saver by installing the "com.apple.screensaver" configuration profile.

## 1.3 APPL-14-000003 The macOS system must enforce session lock no more than five seconds after screen saver is started. (Manual)

Level: CAT II

Configure the macOS system to initiate a session lock within five seconds of the screen
saver starting by installing the "com.apple.screensaver" configuration profile.

## 1.4 APPL-14-000005 The macOS system must configure user session lock when a smart token is removed. (Manual)

Level: CAT II

Configure the macOS system to lock the user session when a smart token is removed
by installing the "com.apple.security.smartcard" configuration profile.
Note: To ensure continued access to the operating system, consult the supplemental
guidance provided with the STIG before applying the configuration profile.

## 1.5 APPL-14-000009 The macOS system must prevent AdminHostInfo from being available at LoginWindow. (Manual)

Level: CAT II

Configure the macOS system to prevent AdminHostInfo from being available at
LoginWindow by installing the "com.apple.loginwindow" configuration profile.

## 1.6 APPL-14-000007 The macOS system must disable hot corners. (Manual)

Level: CAT II

Configure the macOS system to disable hot corners by installing the
"com.apple.ManagedClient.preferences" configuration profile.

## 1.7 APPL-14-000012 The macOS system must automatically remove or disable temporary or emergency user accounts within 72 hours. (Manual)

Level: CAT II

This setting may be enforced using local policy or by a directory service.
To set local policy to disable a temporary or emergency user, create a plain text file
containing the following:
After saving the file and exiting to the command prompt, run the following command to
load the new policy file, substituting the correct user name in place of "username" and
the path to the file in place of "/path/to/file".
/usr/bin/pwpolicy -u username setaccountpolicies /path/to/file

## 1.8 APPL-14-000014 The macOS system must enforce time synchronization. (Manual)

Level: CAT II

Configure the macOS system to enforce time synchronization by installing the
"com.apple.timed" configuration profile.

## 1.9 APPL-14-000022 The macOS system must limit consecutive failed log on attempts to three. (Manual)

Level: CAT II

Configure the macOS system to limit consecutive failed log on attempts to three by
installing the "com.apple.mobiledevice.passwordpolicy" configuration profile or by a
directory service.

## 1.10 APPL-14-000023 The macOS system must display the Standard Mandatory DOD Notice and Consent Banner at remote log on. (Manual)

Level: CAT II

Configure the macOS system to display the Standard Mandatory DOD Notice and
Consent Banner before granting remote access to the operating system by creating a
text file containing the required DOD text.
Name the file "banner" and place it in "/etc/".

## 1.11 APPL-14-000024 The macOS system must enforce SSH to display the Standard Mandatory DOD Notice and Consent Banner. (Manual)

Level: CAT II

Configure the macOS system to display the contents of "/etc/banner" before granting
access to the system by creating a plain text file in the /private/etc/ssh/sshd_config.d/
directory containing the following:
banner /etc/banner

## 1.12 APPL-14-000025 The macOS system must display the Standard Mandatory DOD Notice and Consent Banner at the login window. (Manual)

Level: CAT II

Configure the macOS system to display a policy banner by creating an RTF file
containing the required text. Name the file "PolicyBanner.rtfd" and place it in
"/Library/Security/".
Update the permissions of the "/Library/Security/PolicyBanner.rtfd" file with the following
command:
/usr/bin/sudo /bin/chmod 644 /Library/Security/PolicyBanner.rtfd

## 1.13 APPL-14-000030 The macOS system must configure audit log files to not contain access control lists. (Manual)

Level: CAT II

Configure the macOS system without ACLs applied to log files with the following
command:
/bin/chmod -RN /var/audit

## 1.14 APPL-14-000031 The macOS system must configure audit log folders to not contain access control lists. (Manual)

Level: CAT II

Configure the macOS system without ACLs applied to log folders with the following
command:
/bin/chmod -N /var/audit

## 1.15 APPL-14-000033 The macOS system must disable FileVault automatic log on. (Manual)

Level: CAT II

Configure the macOS system to disable filevault automatic login by installing the
"com.apple.loginwindow" configuration profile.
Note: To ensure continued access to the operating system, consult the supplemental
guidance provided with the STIG before applying the configuration profile.

## 1.16 APPL-14-000051 The macOS system must configure SSHD ClientAliveInterval to 900. (Manual)

Level: CAT II

Configure the macOS system to set the SSHD ClientAliveInterval to 900 with the
following command:
include_dir=$(/usr/bin/awk '/^Include/ {print $2}' /etc/ssh/sshd_config | /usr/bin/tr -d '*')
if [[ -z $include_dir ]]; then
/usr/bin/sed -i.bk "1s/.*/Include /etc/ssh/sshd_config.d/*/" /etc/ssh/sshd_config
fi
/usr/bin/grep -qxF 'clientaliveinterval 900' "${include_dir}01-mscp-sshd.conf" 2\>/dev/null
|| echo "clientaliveinterval 900" \>\> "${include_dir}01-mscp-sshd.conf"
for file in $(ls ${include_dir}); do
if [[ "$file" == "100-macos.conf" ]]; then
continue
fi
if [[ "$file" == "01-mscp-sshd.conf" ]]; then
break
fi
/bin/mv ${include_dir}${file} ${include_dir}20-${file}
done

## 1.17 APPL-14-000052 The macOS system must configure SSHD ClientAliveCountMax to 1. (Manual)

Level: CAT II

Configure the macOS system to set the SSHD ClientAliveCountMax to 1 with the
following command:
include_dir=$(/usr/bin/awk '/^Include/ {print $2}' /etc/ssh/sshd_config | /usr/bin/tr -d '*')
if [[ -z $include_dir ]]; then
/usr/bin/sed -i.bk "1s/.*/Include /etc/ssh/sshd_config.d/*/" /etc/ssh/sshd_config
fi
/usr/bin/grep -qxF 'clientalivecountmax 1' "${include_dir}01-mscp-sshd.conf" 2\>/dev/null
|| echo "clientalivecountmax 1" \>\> "${include_dir}01-mscp-sshd.conf"
for file in $(ls ${include_dir}); do
if [[ "$file" == "100-macos.conf" ]]; then
continue
fi
if [[ "$file" == "01-mscp-sshd.conf" ]]; then
break
fi
/bin/mv ${include_dir}${file} ${include_dir}20-${file}
done

## 1.18 APPL-14-000053 The macOS system must set Login Grace Time to 30. (Manual)

Level: CAT II

Configure the macOS system to set Login Grace Time to 30 with the following
command:
include_dir=$(/usr/bin/awk '/^Include/ {print $2}' /etc/ssh/sshd_config | /usr/bin/tr -d '*')
if [[ -z $include_dir ]]; then
/usr/bin/sed -i.bk "1s/.*/Include /etc/ssh/sshd_config.d/*/" /etc/ssh/sshd_config
fi
/usr/bin/grep -qxF 'logingracetime 30' "${include_dir}01-mscp-sshd.conf" 2\>/dev/null ||
echo "logingracetime 30" \>\> "${include_dir}01-mscp-sshd.conf"
for file in $(ls ${include_dir}); do
if [[ "$file" == "100-macos.conf" ]]; then
continue
fi
if [[ "$file" == "01-mscp-sshd.conf" ]]; then
break
fi
/bin/mv ${include_dir}${file} ${include_dir}20-${file}
done
External - General

## 1.19 APPL-14-000054 The macOS system must limit SSHD to FIPS-compliant connections. (Manual)

Level: CAT I

Configure the macOS system to limit SSHD to FIPS-compliant connections with the
following command:
fips_sshd_config="Ciphers aes128-gcm@openssh.com
HostbasedAcceptedAlgorithms ecdsa-sha2-nistp256,ecdsa-sha2-nistp256-cert-
v01@openssh.com
HostKeyAlgorithms ecdsa-sha2-nistp256,ecdsa-sha2-nistp256-cert-v01@openssh.com
KexAlgorithms ecdh-sha2-nistp256
MACs hmac-sha2-256
PubkeyAcceptedAlgorithms ecdsa-sha2-nistp256,ecdsa-sha2-nistp256-cert-
v01@openssh.com
CASignatureAlgorithms ecdsa-sha2-nistp256"
/bin/echo "${fips_sshd_config}" \> /etc/ssh/sshd_config.d/fips_sshd_config

## 1.20 APPL-14-000057 The macOS system must limit SSH to FIPS-compliant connections. (Manual)

Level: CAT I

Configure the macOS system to limit SSH to FIPS-compliant connections with the
following command:
fips_ssh_config="Host *
Ciphers aes128-gcm@openssh.com
HostbasedAcceptedAlgorithms ecdsa-sha2-nistp256,ecdsa-sha2-nistp256-cert-
v01@openssh.com
HostKeyAlgorithms ecdsa-sha2-nistp256,ecdsa-sha2-nistp256-cert-v01@openssh.com
KexAlgorithms ecdh-sha2-nistp256
MACs hmac-sha2-256
PubkeyAcceptedAlgorithms ecdsa-sha2-nistp256,ecdsa-sha2-nistp256-cert-
v01@openssh.com
CASignatureAlgorithms ecdsa-sha2-nistp256"
/bin/echo "${fips_ssh_config}" \> /etc/ssh/ssh_config.d/fips_ssh_config

## 1.21 APPL-14-000060 The macOS system must set account lockout time to 15 minutes. (Manual)

Level: CAT II

Configure the macOS system to set account lockout time to 15 minutes by installing the
"com.apple.mobiledevice.passwordpolicy" configuration profile or by a directory service.

## 1.22 APPL-14-000070 The macOS system must enforce screen saver timeout. (Manual)

Level: CAT II

Configure the macOS system to initiate the screen saver after 15 minutes of inactivity
by installing the "com.apple.screensaver" configuration profile.

## 1.23 APPL-14-000090 The macOS system must disable logon to other user's active and locked sessions. (Manual)

Level: CAT II

Configure the macOS system to disable login to other user's active and locked sessions
with the following command:
/usr/bin/security authorizationdb write system.login.screensaver "authenticate-session-
owner"

## 1.24 APPL-14-000100 The macOS system must disable root logon. (Manual)

Level: CAT II

Configure the macOS system to disable root login with the following command:
/usr/bin/dscl . -create /Users/root UserShell /usr/bin/false

## 1.25 APPL-14-000110 The macOS system must configure SSH ServerAliveInterval option set to 900. (Manual)

Level: CAT II

Configure the macOS system to set the SSH ServerAliveInterval option set to 900 with
the following command:
for u in $(/usr/bin/dscl . -list /Users UniqueID | /usr/bin/awk '$2 \> 500 {print $1}'); do
config=$(/usr/bin/sudo -u $u /usr/bin/ssh -Gv . 2\>&1 | /usr/bin/awk '/Reading
configuration data/ {print $NF}'| /usr/bin/tr -d '\r')
configarray=( ${(f)config} )
for c in $configarray; do
/usr/bin/sudo -u $u /usr/bin/grep -q '^ServerAliveInterval' "$c" && /usr/bin/sed -i ''
's/.ServerAliveInterval./ServerAliveInterval 900/' "$c" || /bin/echo 'ServerAliveInterval
900' \>\> "$c"
done
done

## 1.26 APPL-14-000120 The macOS system must configure SSHD Channel Timeout to 900. (Manual)

Level: CAT II

Configure the macOS system to set the SSHD Channel Timeout to 900 with the
following command:
include_dir=$(/usr/bin/awk '/^Include/ {print $2}' /etc/ssh/sshd_config | /usr/bin/tr -d '*')
if [[ -z $include_dir ]]; then
/usr/bin/sed -i.bk "1s/.*/Include /etc/ssh/sshd_config.d/*/" /etc/ssh/sshd_config
fi
/usr/bin/grep -qxF 'channeltimeout session:=900' "${include_dir}01-mscp-sshd.conf"
2\>/dev/null || echo "channeltimeout session:=900" \>\> "${include_dir}01-mscp-
sshd.conf"
for file in $(ls ${include_dir}); do
if [[ "$file" == "100-macos.conf" ]]; then
continue
fi
if [[ "$file" == "01-mscp-sshd.conf" ]]; then
break
fi
/bin/mv ${include_dir}${file} ${include_dir}20-${file}
done

## 1.27 APPL-14-000130 The macOS system must configure SSHD unused connection timeout to 900. (Manual)

Level: CAT II

Configure the macOS system to set the SSHD unused connection timeout to 900 with
the following command:
include_dir=$(/usr/bin/awk '/^Include/ {print $2}' /etc/ssh/sshd_config | /usr/bin/tr -d '*')
if [[ -z $include_dir ]]; then
/usr/bin/sed -i.bk "1s/.*/Include /etc/ssh/sshd_config.d/*/" /etc/ssh/sshd_config
fi
/usr/bin/grep -qxF 'unusedconnectiontimeout 900' "${include_dir}01-mscp-sshd.conf"
2\>/dev/null || echo "unusedconnectiontimeout 900" \>\> "${include_dir}01-mscp-
sshd.conf"
for file in $(ls ${include_dir}); do
if [[ "$file" == "100-macos.conf" ]]; then
continue
fi
if [[ "$file" == "01-mscp-sshd.conf" ]]; then
break
fi
/bin/mv ${include_dir}${file} ${include_dir}20-${file}
done

## 1.28 APPL-14-000140 The macOS system must set SSH Active Server Alive Maximum to 0. (Manual)

Level: CAT II

Configure the macOS system to set SSH Active Server Alive Maximum to 0 with the
following command:
for u in $(/usr/bin/dscl . -list /Users UniqueID | /usr/bin/awk '$2 \> 500 {print $1}'); do
config=$(/usr/bin/sudo -u $u /usr/bin/ssh -Gv . 2\>&1 | /usr/bin/awk '/Reading
configuration data/ {print $NF}'| /usr/bin/tr -d '\r')
configarray=( ${(f)config} )
for c in $configarray; do
/usr/bin/sudo -u $u /usr/bin/grep -q '^ServerAliveCountMax' "$c" && /usr/bin/sed -i ''
's/.ServerAliveCountMax./ServerAliveCountMax 0/' "$c" || /bin/echo
'ServerAliveCountMax 0' \>\> "$c"
done
done

## 1.29 APPL-14-000160 The macOS system must enforce auto logout after 86400 seconds of inactivity. (Manual)

Level: CAT II

Configure the macOS system to enforce auto logout after 86400 seconds of inactivity by
installing the "com.apple.GlobalPreferences" configuration profile.
External - General

## 1.30 APPL-14-000170 The macOS system must be configured to use an authorized time server. (Manual)

Level: CAT II

Configure the macOS system to use an authorized time server by installing the
"com.apple.MCX" configuration profile.

## 1.31 APPL-14-000180 The macOS system must enable time synchronization daemon. (Manual)

Level: CAT II

Configure the macOS system to enable time synchronization daemon with the following
command:
/bin/launchctl load -w /System/Library/LaunchDaemons/com.apple.timed.plist

## 1.32 APPL-14-001001 The macOS system must be configured to audit all administrative action events. (Manual)

Level: CAT II

Configure the macOS system to audit privileged access with the following command:
/usr/bin/grep -qE "^flags.*[^-]ad" /etc/security/audit_control || /usr/bin/sed -i.bak '/^flags/
s/$/,ad/' /etc/security/audit_control; /usr/sbin/audit -s
A text editor may also be used to implement the required updates to the
"/etc/security/audit_control" file.

## 1.33 APPL-14-001002 The macOS system must be configured to audit all log on and log out events. (Manual)

Level: CAT II

Configure the macOS system to audit all log on and log out events with the following
command:
/usr/bin/grep -qE "^flags.*[^-]lo" /etc/security/audit_control || /usr/bin/sed -i.bak '/^flags/
s/$/,lo/' /etc/security/audit_control; /usr/sbin/audit -s
A text editor may also be used to implement the required updates to the
"/etc/security/audit_control" file.
External - General

## 1.34 APPL-14-001003 The macOS system must enable security auditing. (Manual)

Level: CAT II

Configure the macOS system to enable the auditd service with the following command:
LAUNCHD_RUNNING=$(/bin/launchctl list | /usr/bin/grep -c com.apple.auditd)
if [[ ! $LAUNCHD_RUNNING == 1 ]]; then
/bin/launchctl load -w /System/Library/LaunchDaemons/com.apple.auditd.plist
fi
if [[ ! -e /etc/security/audit_control ]] && [[ -e /etc/security/audit_control.example ]];then
/bin/cp /etc/security/audit_control.example /etc/security/audit_control
else
/usr/bin/touch /etc/security/audit_control
fi

## 1.35 APPL-14-001010 The macOS system must configure system to shut down upon audit failure. (Manual)

Level: CAT II

Configure the macOS system to shut down upon audit failure with the following
command:
/usr/bin/sed -i.bak 's/^policy.*/policy: ahlt,argv/' /etc/security/audit_control; /usr/sbin/audit
-s

## 1.36 APPL-14-001012 The macOS system must configure audit log files to be owned by root. (Manual)

Level: CAT II

Configure the macOS system with audit log files owned by root with the following
command:
/usr/sbin/chown -R root /var/audit/*

## 1.37 APPL-14-001013 The macOS system must configure audit log folders to be owned by root. (Manual)

Level: CAT II

Configure the macOS system with audit log folders owned by root with the following
command:
/usr/sbin/chown root /var/audit

## 1.38 APPL-14-001014 The macOS system must configure audit log files group to wheel. (Manual)

Level: CAT II

Configure the macOS system with audit log files group-owned by wheel with the
following command:
/usr/bin/chgrp -R wheel /var/audit/*

## 1.39 APPL-14-001015 The macOS system must configure audit log folders group to wheel. (Manual)

Level: CAT II

Configure the macOS system with audit log folders group-owned by wheel with the
following command:
/usr/bin/chgrp wheel /var/audit

## 1.40 APPL-14-001016 The macOS system must configure audit log files to mode 440 or less permissive. (Manual)

Level: CAT II

Configure the macOS system with audit log files set to mode 440 with the following
command:
/bin/chmod 440 /var/audit/*

## 1.41 APPL-14-001017 The macOS system must configure audit log folders to mode 700 or less permissive. (Manual)

Level: CAT II

Configure the macOS system with audit log folders set to mode 700 with the following
command:
/bin/chmod 700 /var/audit

## 1.42 APPL-14-001020 The macOS system must be configured to audit all deletions of object attributes. (Manual)

Level: CAT II

Configure the macOS system to audit all deletions of object attributes with the following
command:
/usr/bin/grep -qE "^flags.*-fd" /etc/security/audit_control || /usr/bin/sed -i.bak '/^flags/
s/$/,-fd/' /etc/security/audit_control;/usr/sbin/audit -s
External - General

## 1.43 APPL-14-001021 The macOS system must be configured to audit all changes of object attributes. (Manual)

Level: CAT II

Configure the macOS system to audit all changes of object attributes with the following
command:
/usr/bin/grep -qE "^flags.*fm" /etc/security/audit_control || /usr/bin/sed -i.bak '/^flags/
s/$/,fm/' /etc/security/audit_control;/usr/sbin/audit -s

## 1.44 APPL-14-001022 The macOS system must be configured to audit all failed read actions on the system. (Manual)

Level: CAT II

Configure the macOS system to audit all failed read actions on the system with the
following command:
/usr/bin/grep -qE "^flags.*-fr" /etc/security/audit_control || /usr/bin/sed -i.bak '/^flags/
s/$/,-fr/' /etc/security/audit_control;/usr/sbin/audit -s

## 1.45 APPL-14-001023 The macOS system must be configured to audit all failed write actions on the system. (Manual)

Level: CAT II

Configure the macOS system to audit all failed write actions on the system with the
following command:
/usr/bin/grep -qE "^flags.*-fw" /etc/security/audit_control || /usr/bin/sed -i.bak '/^flags/
s/$/,-fw/' /etc/security/audit_control;/usr/sbin/audit -s

## 1.46 APPL-14-001024 The macOS system must be configured to audit all failed program execution on the system. (Manual)

Level: CAT II

Configure the macOS system to audit all failed program execution on the system with
the following command:
/usr/bin/grep -qE "^flags.*-ex" /etc/security/audit_control || /usr/bin/sed -i.bak '/^flags/
s/$/,-ex/' /etc/security/audit_control; /usr/sbin/audit -s
External - General

## 1.47 APPL-14-001029 The macOS system must configure audit retention to seven days. (Manual)

Level: CAT III

Configure the macOS system to set audit retention to seven days with the following
command:
/usr/bin/sed -i.bak 's/^expire-after.*/expire-after:7d/' /etc/security/audit_control;
/usr/sbin/audit -s

## 1.48 APPL-14-001030 The macOS system must configure audit capacity warning. (Manual)

Level: CAT II

Configure the macOS system to require a minimum of 25 percent free disk space for
audit record storage with the following command:
/usr/bin/sed -i.bak 's/.minfree./minfree:25/' /etc/security/audit_control; /usr/sbin/audit -s

## 1.49 APPL-14-001031 The macOS system must configure audit failure notification. (Manual)

Level: CAT II

Configure the macOS system to produce audit failure notification with the following
command:
/usr/bin/sed -i.bak 's/logger -p/logger -s -p/' /etc/security/audit_warn; /usr/sbin/audit -s

## 1.50 APPL-14-001044 The macOS system must configure the system to audit all authorization and authentication events. (Manual)

Level: CAT II

Configure the macOS system to audit logon events with the following command:
/usr/bin/grep -qE "^flags.*[^-]aa" /etc/security/audit_control || /usr/bin/sed -i.bak '/^flags/
s/$/,aa/' /etc/security/audit_control; /usr/sbin/audit -s
External - General

## 1.51 APPL-14-001060 The macOS system must set smart card certificate trust to moderate. (Manual)

Level: CAT II

Configure the macOS system to check the revocation status of user certificates by
installing the "com.apple.security.smartcard" configuration profile.
Note: To ensure continued access to the operating system, consult the supplemental
guidance provided with the STIG before applying the configuration profile.
External - General

## 1.52 APPL-14-001100 The macOS system must disable root logon for SSH. (Manual)

Level: CAT II

Configure the macOS system to disable root login for SSH with the following command:
include_dir=$(/usr/bin/awk '/^Include/ {print $2}' /etc/ssh/sshd_config | /usr/bin/tr -d '*')
if [[ -z $include_dir ]]; then
/usr/bin/sed -i.bk "1s/.*/Include /etc/ssh/sshd_config.d/*/" /etc/ssh/sshd_config
fi
/usr/bin/grep -qxF 'permitrootlogin no' "${include_dir}01-mscp-sshd.conf" 2\>/dev/null ||
echo "permitrootlogin no" \>\> "${include_dir}01-mscp-sshd.conf"
for file in $(ls ${include_dir}); do
if [[ "$file" == "100-macos.conf" ]]; then
continue
fi
if [[ "$file" == "01-mscp-sshd.conf" ]]; then
break
fi
/bin/mv ${include_dir}${file} ${include_dir}20-${file}
done

## 1.53 APPL-14-001110 The macOS system must configure audit_control group to wheel. (Manual)

Level: CAT II

Configure the macOS system with the audit_control group to wheel with the following
command:
/usr/bin/chgrp wheel /etc/security/audit_control

## 1.54 APPL-14-001120 The macOS system must configure audit_control owner to root. (Manual)

Level: CAT II

Configure the macOS system with the audit_control owner to root with the following
command:
/usr/sbin/chown root /etc/security/audit_control

## 1.55 APPL-14-001130 The macOS system must configure audit_control to mode 440 or less permissive. (Manual)

Level: CAT II

Configure the macOS system with the audit_control to mode 440 with the following
command:
/bin/chmod 440 /etc/security/audit_control

## 1.56 APPL-14-001140 The macOS system must configure audit_control to not contain access control lists. (Manual)

Level: CAT II

Configure the macOS system without ACLs applied to audit_control with the following
command:
/bin/chmod -N /etc/security/audit_control

## 1.57 APPL-14-002001 The macOS system must disable Server Message Block sharing. (Manual)

Level: CAT II

Configure the macOS system to disable Server Message Block sharing with the
following command:
/bin/launchctl disable system/com.apple.smbd
The system may need to be restarted for the update to take effect.

## 1.58 APPL-14-002003 The macOS system must disable Network File System service. (Manual)

Level: CAT II

Configure the macOS system to disable network file system service with the following
command:
/bin/launchctl disable system/com.apple.nfsd
The system may need to be restarted for the update to take effect.

## 1.59 APPL-14-001150 The macOS system must disable password authentication for SSH. (Manual)

Level: CAT I

Configure the macOS system to disable password authentication for SSH with the
following command:
include_dir=$(/usr/bin/awk '/^Include/ {print $2}' /etc/ssh/sshd_config | /usr/bin/tr -d '')
if [[ -z $include_dir ]]; then
/usr/bin/sed -i.bk "1s/./Include /etc/ssh/sshd_config.d/*/" /etc/ssh/sshd_config
fi
echo "passwordauthentication no" \>\> "${include_dir}01-mscp-sshd.conf"
echo "kbdinteractiveauthentication no" \>\> "${include_dir}01-mscp-sshd.conf"
for file in $(ls ${include_dir}); do
if [[ "$file" == "100-macos.conf" ]]; then
continue
fi
if [[ "$file" == "01-mscp-sshd.conf" ]]; then
break
fi
/bin/mv ${include_dir}${file} ${include_dir}20-${file}
done

## 1.60 APPL-14-002004 The macOS system must disable Location Services. (Manual)

Level: CAT II

Configure the macOS system to disable Location Services with the following command:
/usr/bin/defaults write /var/db/locationd/Library/Preferences/ByHost/com.apple.locationd
LocationServicesEnabled -bool false; /bin/launchctl kickstart -k
system/com.apple.locationd
The system may need to be restarted for the update to take effect.

## 1.61 APPL-14-002005 The macOS system must disable Bonjour multicast. (Manual)

Level: CAT II

Configure the macOS system to disable Bonjour multicast by installing the
"com.apple.mDNSResponder" configuration profile.

## 1.62 APPL-14-002006 The macOS system must disable Unix-to-Unix Copy Protocol service. (Manual)

Level: CAT II

Configure the macOS system to disable Unix-to-Unix copy protocol service with the
following command:
/bin/launchctl disable system/com.apple.uucp
The system may need to be restarted for the update to take effect.

## 1.63 APPL-14-002007 The macOS system must disable Internet Sharing. (Manual)

Level: CAT II

Configure the macOS system to disable Internet Sharing by installing the
"com.apple.MCX" configuration profile.

## 1.64 APPL-14-002008 The macOS system must disable the built-in web server. (Manual)

Level: CAT II

Configure the macOS system to disable the built-in web server with the following
command:
/bin/launchctl disable system/org.apache.httpd
The system may need to be restarted for the update to take effect.

## 1.65 APPL-14-002009 The macOS system must disable AirDrop. (Manual)

Level: CAT II

Configure the macOS system to disable AirDrop by installing the
"com.apple.applicationaccess" configuration profile.

## 1.66 APPL-14-002010 The macOS system must disable FaceTime.app. (Manual)

Level: CAT II

Configure the macOS system to disable FaceTime.app by installing the
"com.apple.applicationaccess.new" configuration profile.

## 1.67 APPL-14-002012 The macOS system must disable the iCloud Calendar services. (Manual)

Level: CAT II

Configure the macOS system to disable iCloud Calendar services by installing the
"com.apple.applicationaccess" configuration profile.

## 1.68 APPL-14-002013 The macOS system must disable iCloud Reminders. (Manual)

Level: CAT II

Configure the macOS system to disable iCloud Reminders by installing the
"com.apple.applicationaccess" configuration profile.

## 1.69 APPL-14-002014 The macOS system must disable iCloud Address Book. (Manual)

Level: CAT II

Configure the macOS system to disable iCloud Address Book by installing the
"com.apple.applicationaccess" configuration profile.

## 1.70 APPL-14-002015 The macOS system must disable iCloud Mail. (Manual)

Level: CAT II

Configure the macOS system to disable iCloud Mail by installing the
"com.apple.applicationaccess" configuration profile.

## 1.71 APPL-14-002016 The macOS system must disable iCloud Notes. (Manual)

Level: CAT II

Configure the macOS system to disable iCloud Notes by installing the
"com.apple.applicationaccess" configuration profile.

## 1.72 APPL-14-002017 The macOS system must disable the camera. (Manual)

Level: CAT II

Configure the macOS system to disable the camera by installing the
"com.apple.applicationaccess" configuration profile.

## 1.73 APPL-14-002020 The macOS system must disable Siri. (Manual)

Level: CAT II

Configure the macOS system to disable Siri by installing the
"com.apple.applicationaccess" configuration profile.

## 1.74 APPL-14-002021 The macOS system must disable sending diagnostic and usage data to Apple. (Manual)

Level: CAT II

Configure the macOS system to disable sending diagnostic and usage data to Apple by
installing the "com.apple.applicationaccess" configuration profile.
External - General

## 1.75 APPL-14-002022 The macOS system must disable Remote Apple Events. (Manual)

Level: CAT II

Configure the macOS system to disable Remote Apple Events with the following
commands:
/usr/sbin/systemsetup -setremoteappleevents off
/bin/launchctl disable system/com.apple.AEServer
Note: Systemsetup with -setremoteappleevents flag will fail unless Full Disk Access to
systemsetup or its parent process is granted. This requires supervision.

## 1.76 APPL-14-002035 The macOS system must disable Apple ID setup during Setup Assistant. (Manual)

Level: CAT II

Configure the macOS system to disable Apple ID setup during Setup Assistant by
installing the "com.apple.SetupAssistant.managed" configuration profile.

## 1.77 APPL-14-002036 The macOS system must disable Privacy Setup services during Setup Assistant. (Manual)

Level: CAT II

Configure the macOS system to disable Privacy Setup services during Setup Assistant
by installing the "com.apple.SetupAssistant.managed" configuration profile.

## 1.78 APPL-14-002037 The macOS system must disable iCloud Storage Setup during Setup Assistant. (Manual)

Level: CAT II

Configure the macOS system to disable iCloud Storage Setup during Setup Assistant
by installing the "com.apple.SetupAssistant.managed" configuration profile.

## 1.79 APPL-14-002038 The macOS system must disable Trivial File Transfer Protocol service. (Manual)

Level: CAT I

Configure the macOS system to disable trivial file transfer protocol service with the
following command:
/bin/launchctl disable system/com.apple.tftpd
The system may need to be restarted for the update to take effect.

## 1.80 APPL-14-002039 The macOS system must disable Siri Setup during Setup Assistant. (Manual)

Level: CAT II

Configure the macOS system to disable Siri Setup during Setup Assistant by installing
the "com.apple.SetupAssistant.managed" configuration profile.

## 1.81 APPL-14-002040 The macOS system must disable iCloud Keychain synchronization. (Manual)

Level: CAT II

Configure the macOS system to disable iCloud Keychain synchronization by installing
the "com.apple.applicationaccess" configuration profile.

## 1.82 APPL-14-002041 The macOS system must disable iCloud Document synchronization. (Manual)

Level: CAT II

Configure the macOS system to disable iCloud Document synchronization by installing
the "com.apple.applicationaccess" configuration profile.

## 1.83 APPL-14-002042 The macOS system must disable iCloud Bookmarks. (Manual)

Level: CAT II

Configure the macOS system to disable iCloud Bookmarks by installing the
"com.apple.applicationaccess" configuration profile.

## 1.84 APPL-14-002043 The macOS system must disable iCloud Photo Library. (Manual)

Level: CAT II

Configure the macOS system to disable the iCloud Photo Library by installing the
"com.apple.applicationaccess" configuration profile.

## 1.85 APPL-14-002050 The macOS system must disable Screen Sharing and Apple Remote Desktop. (Manual)

Level: CAT II

Configure the macOS system to disable Screen Sharing and Apple Remote Desktop
with the following command:
/bin/launchctl disable system/com.apple.screensharing
The system may need to be restarted for the update to take effect.
Note: This will apply to the whole system.

## 1.86 APPL-14-002051 The macOS system must disable the TouchID System Settings pane. (Manual)

Level: CAT II

Configure the macOS system to disable the TouchID System Settings pane by installing
the "com.apple.systempreferences" configuration profile.

## 1.87 APPL-14-002052 The macOS system must disable the System Settings pane for Wallet and Apple Pay. (Manual)

Level: CAT II

Configure the macOS system to disable the System Settings pane for Wallet and Apple
Pay by installing the "com.apple.systempreferences" configuration profile.

## 1.88 APPL-14-002053 The macOS system must disable the system settings pane for Siri. (Manual)

Level: CAT II

Configure the macOS system to disable the system settings pane for Siri by installing
the "com.apple.systempreferences" configuration profile.

## 1.89 APPL-14-002060 The macOS system must apply gatekeeper settings to block applications from unidentified developers. (Manual)

Level: CAT I

Configure the macOS system to apply gatekeeper settings to block applications from
unidentified developers with the following command:
/usr/sbin/spctl --global-enable; /usr/sbin/spctl --enable

## 1.90 APPL-14-002062 The macOS system must disable Bluetooth when no approved device is connected. (Manual)

Level: CAT I

Configure the macOS system to disable Bluetooth by installing the
"com.apple.MCXBluetooth" configuration profiles.

## 1.91 APPL-14-002063 The macOS system must disable the guest account. (Manual)

Level: CAT II

Configure the macOS system to disable the guest account by installing the
"com.apple.MCX" configuration profile.

## 1.92 APPL-14-002064 The macOS system must enable Gatekeeper. (Manual)

Level: CAT I

Configure the macOS system to enable gatekeeper with the following command:
/usr/sbin/spctl --global-enable

## 1.93 APPL-14-002066 The macOS system must disable unattended or automatic log on to the system. (Manual)

Level: CAT II

Configure the macOS system to disable unattended or automatic logon to the system by
installing the "com.apple.loginwindow" configuration profile.

## 1.94 APPL-14-002068 The macOS system must secure user's home folders. (Manual)

Level: CAT II

Configure the macOS system to set the appropriate permissions for each user on the
system with the following command:
IFS=$'\n'
for userDirs in $( /usr/bin/find /System/Volumes/Data/Users -mindepth 1 -maxdepth 1 -
type d ! ( -perm 700 -o -perm 711 ) | /usr/bin/grep -v "Shared" | /usr/bin/grep -v "Guest"
); do
/bin/chmod og-rwx "$userDirs"
done
unset IFS

## 1.95 APPL-14-002069 The macOS system must require administrator privileges to modify systemwide settings. (Manual)

Level: CAT I

Configure the macOS system to require administrator privileges to modify systemwide
settings with the following command:
authDBs=("system.preferences" "system.preferences.energysaver"
"system.preferences.network" "system.preferences.printing"
"system.preferences.sharing" "system.preferences.softwareupdate"
"system.preferences.startupdisk" "system.preferences.timemachine")
for section in ${authDBs[@]}; do
/usr/bin/security -q authorizationdb read "$section" \> "/tmp/$section.plist"
key_value=$(/usr/libexec/PlistBuddy -c "Print :shared" "/tmp/$section.plist" 2\>&1)
if [[ "$key_value" == "Does Not Exist" ]]; then
/usr/libexec/PlistBuddy -c "Add :shared bool false" "/tmp/$section.plist"
else
/usr/libexec/PlistBuddy -c "Set :shared false" "/tmp/$section.plist"
fi
/usr/bin/security -q authorizationdb write "$section" \< "/tmp/$section.plist"
done

## 1.96 APPL-14-002080 The macOS system must disable Airplay Receiver. (Manual)

Level: CAT II

Configure the macOS system to disable Airplay Receiver by installing the
"com.apple.applicationaccess" configuration profile.

## 1.97 APPL-14-002090 The macOS system must disable TouchID for unlocking the device. (Manual)

Level: CAT II

Configure the macOS system to disable TouchID for unlocking the device by installing
the "com.apple.applicationaccess" configuration profile.

## 1.98 APPL-14-002100 The macOS system must disable Media Sharing. (Manual)

Level: CAT II

Configure the macOS system to disable media sharing by installing the
"com.apple.preferences.sharing.SharingPrefsExtension" configuration profile.

## 1.99 APPL-14-002110 The macOS system must disable Bluetooth sharing. (Manual)

Level: CAT II

Configure the macOS system to disable Bluetooth sharing with the following command:
/usr/bin/sudo -u "$CURRENT_USER" /usr/bin/defaults -currentHost write
com.apple.Bluetooth PrefKeyServicesEnabled -bool false

## 1.100 APPL-14-002120 The macOS system must disable AppleID and Internet Account modifications. (Manual)

Level: CAT II

Configure the macOS system to disable account modification by installing the
"com.apple.applicationaccess" configuration profile.

## 1.101 APPL-14-002130 The macOS system must disable CD/DVD Sharing. (Manual)

Level: CAT II

Configure the macOS system to disable CD/DVD Sharing with the following command:
/bin/launchctl unload /System/Library/LaunchDaemons/com.apple.ODSAgent.plist

## 1.102 APPL-14-002140 The macOS system must disable content caching service. (Manual)

Level: CAT II

Configure the macOS system to disable content caching service by installing the
"com.apple.applicationaccess" configuration profile.

## 1.103 APPL-14-002150 The macOS system must disable iCloud desktop and document folder synchronization. (Manual)

Level: CAT II

Configure the macOS system to disable iCloud desktop and document folder
synchronization by installing the "com.apple.applicationaccess" configuration profile.

## 1.104 APPL-14-002160 The macOS system must disable iCloud Game Center. (Manual)

Level: CAT II

Configure the macOS system to disable iCloud Game Center by installing the
"com.apple.applicationaccess" configuration profile.

## 1.105 APPL-14-002170 The macOS system must disable iCloud Private Relay. (Manual)

Level: CAT II

Configure the macOS system to disable the iCloud Private Relay by installing the
"com.apple.applicationaccess" configuration profile.

## 1.106 APPL-14-002180 The macOS system must disable Find My service. (Manual)

Level: CAT II

Configure the macOS system to disable Find My service by installing the
"com.apple.applicationaccess" configuration profile.

## 1.107 APPL-14-002190 The macOS system must disable password autofill. (Manual)

Level: CAT II

Configure the macOS system to disable password autofill by installing the
"com.apple.applicationaccess" configuration profile.

## 1.108 APPL-14-002200 The macOS system must disable personalized advertising. (Manual)

Level: CAT II

Configure the macOS system to disable personalized advertising by installing the
"com.apple.applicationaccess" configuration profile.

## 1.109 APPL-14-002210 The macOS system must disable sending Siri and Dictation information to Apple. (Manual)

Level: CAT II

Configure the macOS system to disable sending Siri and Dictation information to Apple
by installing the "com.apple.assistant.support" configuration profile.

## 1.110 APPL-14-002220 The macOS system must enforce on device dictation. (Manual)

Level: CAT II

Configure the macOS system to enforce on device dictation by installing the
"com.apple.applicationaccess" configuration profile.

## 1.111 APPL-14-002230 The macOS system must disable dictation. (Manual)

Level: CAT II

Configure the macOS system to disable dictation by installing the
"com.apple.applicationaccess" configuration profile.

## 1.112 APPL-14-002240 The macOS system must disable Printer Sharing. (Manual)

Level: CAT II

Configure the macOS system to disable Printer Sharing with the following commands:
/usr/sbin/cupsctl --no-share-printers
/usr/bin/lpstat -p | awk '{print $2}'| /usr/bin/xargs -I{} lpadmin -p {} -o printer-is-
shared=false

## 1.113 APPL-14-002250 The macOS system must disable Remote Management. (Manual)

Level: CAT II

Configure the macOS system to disable Remote Management with the following
commands:
/System/Library/CoreServices/RemoteManagement/ARDAgent.app/Contents/Resource
s/kickstart -deactivate -stop

## 1.114 APPL-14-002260 The macOS system must disable the Bluetooth system settings pane. (Manual)

Level: CAT II

Configure the macOS system to disable the Bluetooth system settings pane by installing
the "com.apple.systempreferences" configuration profiles.

## 1.115 APPL-14-002270 The macOS system must disable the iCloud Freeform services. (Manual)

Level: CAT II

Configure the macOS system to disable iCloud Freeform services by installing the
"com.apple.applicationaccess" configuration profile.

## 1.116 APPL-14-003001 The macOS system must issue or obtain public key certificates from an approved service provider. (Manual)

Level: CAT II

Configure the macOS system to issue or obtain public key certificates from an approved
service provider by obtaining the approved certificates from the appropriate authority
and install them to the System Keychain.

## 1.117 APPL-14-003007 The macOS system must require passwords contain a minimum of one numeric character. (Manual)

Level: CAT II

Configure the macOS system to require passwords contain a minimum of one numeric
character by installing the "com.apple.mobiledevice.passwordpolicy" configuration
profile.

## 1.118 APPL-14-003008 The macOS system must restrict maximum password lifetime to 60 days. (Manual)

Level: CAT II

Configure the macOS system to restrict maximum password lifetime to 60 days by
installing the "com.apple.mobiledevice.passwordpolicy" configuration profile.

## 1.119 APPL-14-003010 The macOS system must require a minimum password length of 14 characters. (Manual)

Level: CAT II

Configure the macOS system to enforce a 14-character password length by installing
the "com.apple.mobiledevice.passwordpolicy" configuration profile.

## 1.120 APPL-14-003011 The macOS system must require passwords contain a minimum of one special character. (Manual)

Level: CAT II

Configure the macOS system to require passwords contain a minimum of one special
character by installing the "com.apple.mobiledevice.passwordpolicy" configuration
profile.

## 1.121 APPL-14-003012 The macOS system must disable password hints. (Manual)

Level: CAT II

Configure the macOS system to disable password hints by installing the
"com.apple.loginwindow" configuration profile.

## 1.122 APPL-14-003013 The macOS system must enable firmware password. (Manual)

Level: CAT II

Configure the macOS system with a firmware password with the following command:
/usr/sbin/firmwarepasswd -setpasswd
Note: If firmware password or passcode is forgotten, the only way to reset the forgotten
password is through a machine-specific binary generated and provided by Apple. Users
must schedule a support call and provide proof of purchase before the firmware binary
will be generated.

## 1.123 APPL-14-003014 The macOS system must remove password hints from user accounts. (Manual)

Level: CAT II

Configure the macOS system to remove password hints from user accounts with the
following command:
for u in $(/usr/bin/dscl . -list /Users UniqueID | /usr/bin/awk '$2 \> 500 {print $1}'); do
/usr/bin/dscl . -delete /Users/$u hint
done

## 1.124 APPL-14-003020 The macOS system must enforce smart card authentication. (Manual)

Level: CAT II

Configure the macOS system to enforce multifactor authentication by installing the
"com.apple.security.smartcard" configuration profile.
Note: To ensure continued access to the operating system, consult the supplemental
guidance provided with the STIG before applying the configuration profile.

## 1.125 APPL-14-003030 The macOS system must allow smart card authentication. (Manual)

Level: CAT II

Configure the macOS system to enforce multifactor authentication by installing the
"com.apple.security.smartcard" configuration profile.
Note: To ensure continued access to the operating system, consult the supplemental
guidance provided with the STIG before applying the configuration profile.

## 1.126 APPL-14-003050 The macOS system must enforce multifactor authentication for logon. (Manual)

Level: CAT II

Configure the macOS system to enforce multifactor authentication for login with the
following commands:
/bin/cat \> /etc/pam.d/login \<\< LOGIN_END
External - General
login: auth account password session
auth sufficient pam_smartcard.so
auth optional pam_krb5.so use_kcminit
auth optional pam_ntlm.so try_first_pass
auth optional pam_mount.so try_first_pass
auth required pam_opendirectory.so try_first_pass
auth required pam_deny.so
account required pam_nologin.so
account required pam_opendirectory.so
password required pam_opendirectory.so
session required pam_launchd.so
session required pam_uwtmp.so
session optional pam_mount.so
LOGIN_END
/bin/chmod 644 /etc/pam.d/login
/usr/sbin/chown root:wheel /etc/pam.d/login

## 1.127 APPL-14-003051 The macOS system must enforce multifactor authentication for the su command. (Manual)

Level: CAT II

Configure the macOS system to enforce multifactor authentication for the su command
with the following commands:
/bin/cat \> /etc/pam.d/su \<\< SU_END
External - General
su: auth account password session
auth sufficient pam_smartcard.so
auth required pam_rootok.so
auth required pam_group.so no_warn group=admin,wheel ruser root_only fail_safe
account required pam_permit.so
account required pam_opendirectory.so no_check_shell
password required pam_opendirectory.so
session required pam_launchd.so
SU_END
Fix new file ownership and permissions
/bin/chmod 644 /etc/pam.d/su
/usr/sbin/chown root:wheel /etc/pam.d/su

## 1.128 APPL-14-003052 The macOS system must enforce multifactor authentication for privilege escalation through the sudo command. (Manual)

Level: CAT II

Configure the macOS system to enforce multifactor authentication for privilege
escalation through the sudo command with the following commands:
/bin/cat \> /etc/pam.d/sudo \<\< SUDO_END
External - General
sudo: auth account password session
auth sufficient pam_smartcard.so
auth required pam_opendirectory.so
auth required pam_deny.so
account required pam_permit.so
password required pam_deny.so
session required pam_permit.so
SUDO_END
/bin/chmod 444 /etc/pam.d/sudo
/usr/sbin/chown root:wheel /etc/pam.d/sudo

## 1.129 APPL-14-003060 The macOS system must require passwords contain a minimum of one lowercase character and one uppercase character. (Manual)

Level: CAT II

Configure the macOS system to require at least one lowercase character and one
uppercase character in password complexity by installing the
"com.apple.mobiledevice.passwordpolicy" configuration profile.

## 1.130 APPL-14-003070 The macOS system must set minimum password lifetime to 24 hours. (Manual)

Level: CAT II

Configure the macOS system to set minimum password lifetime to 24 hours.
This setting may be enforced using local policy or by a directory service.
To set local policy to require a minimum password lifetime, edit the current password
policy to contain the following within the "policyCategoryPasswordContent":
[source,xml]
[source,bash]
External - General
/usr/bin/pwpolicy setaccountpolicies $pwpolicy_file

## 1.131 APPL-14-003080 The macOS system must disable accounts after 35 days of inactivity. (Manual)

Level: CAT II

Configure the macOS system to disable accounts after 35 days of inactivity with the
following command.
This setting may be enforced using local policy or by a directory service.
To set local policy to disable an inactive user after 35 days, edit the current password
policy to contain the following within the "policyCategoryAuthentication":
[source,xml]
[source,bash]
/usr/bin/pwpolicy setaccountpolicies $pwpolicy_file

## 1.132 APPL-14-004001 The macOS system must configure Apple System Log files to be owned by root and group to wheel. (Manual)

Level: CAT II

Configure the macOS system with Apple System Log files owned by root and group to
wheel with the following command:
/usr/sbin/chown root:wheel $(/usr/bin/stat -f '%Su:%Sg:%N' $(/usr/bin/grep -e '^\>'
/etc/asl.conf /etc/asl/* | /usr/bin/awk '{ print $2 }') 2\> /dev/null | /usr/bin/awk
'!/^root:wheel:/{print $1}' | /usr/bin/awk -F":" '!/^root:wheel:/{print $3}')

## 1.133 APPL-14-004002 The macOS system must configure Apple System Log files to mode 640 or less permissive. (Manual)

Level: CAT II

Configure the macOS system with Apple System Log files to mode 640 with the
following command:
/bin/chmod 640 $(/usr/bin/stat -f '%A:%N' $(/usr/bin/grep -e '^\>' /etc/asl.conf /etc/asl/* |
/usr/bin/awk '{ print $2 }') 2\> /dev/null | /usr/bin/awk -F":" '!/640/{print $2}')

## 1.134 APPL-14-004022 The macOS system must require users to reauthenticate for privilege escalation when using the "sudo" command. (Manual)

Level: CAT II

Configure the macOS system to require reauthentication when using "sudo" with the
following command:
/usr/bin/find /etc/sudoers* -type f -exec sed -i '' '/timestamp_timeout/d' '{}' ;
/bin/echo "Defaults timestamp_timeout=0" \>\> /etc/sudoers.d/mscp

## 1.135 APPL-14-004030 The macOS system must configure system log files to be owned by root and group to wheel. (Manual)

Level: CAT II

Configure the macOS system with system log files owned by root and group to wheel
with the following command:
/usr/sbin/chown root:wheel $(/usr/bin/stat -f '%Su:%Sg:%N' $(/usr/bin/grep -v '^#'
/etc/newsyslog.conf | /usr/bin/awk '{ print $1 }') 2\> /dev/null | /usr/bin/awk -F":"
'!/^root:wheel:/{print $3}')

## 1.136 APPL-14-004040 The macOS system must configure system log files to mode 640 or less permissive. (Manual)

Level: CAT II

Configure the macOS system with system log files set to mode 640 or less permissive
with the following command:
/bin/chmod 640 $(/usr/bin/stat -f '%A:%N' $(/usr/bin/grep -v '^#' /etc/newsyslog.conf |
/usr/bin/awk '{ print $1 }') 2\> /dev/null | /usr/bin/awk '!/640/{print $1}' | awk -F":"
'!/640/{print $2}')

## 1.137 APPL-14-004050 The macOS system must configure install.log retention to 365. (Manual)

Level: CAT III

Configure the macOS system with install.log retention to 365 with the following
command:
/usr/bin/sed -i '' "s/* file /var/log/install.log.*/* file /var/log/install.log format='$((Time)(JZ))
$Host $(Sender)[$(PID\)]: $Message' rotate=utc compress file_max=50M size_only
ttl=365/g" /etc/asl/com.apple.install
Note: If there are multiple configuration files in /etc/asl that are set to process the file
/var/log/install.log, these files will have to be manually removed.

## 1.138 APPL-14-004060 The macOS system must configure sudoers timestamp type. (Manual)

Level: CAT II

Configure the macOS system with sudoers timestamp type with the following command:
/usr/bin/find /etc/sudoers* -type f -exec sed -i '' '/timestamp_type/d; /!tty_tickets/d' '{}' ;

## 1.139 APPL-14-005001 The macOS system must ensure System Integrity Protection is enabled. (Manual)

Level: CAT I

Configure the macOS system to enable "System Integrity Protection" by booting into
"Recovery" mode, launch "Terminal" from the "Utilities" menu, and run the following
command:
/usr/bin/csrutil enable
External - General

## 1.140 APPL-14-005020 The macOS system must enforce FileVault. (Manual)

Level: CAT I

Note: Refer to the FileVault supplemental to implement this rule.

## 1.141 APPL-14-005050 The macOS system must enable the application firewall. (Manual)

Level: CAT II

Configure the macOS system to enable the application firewall with the following
command:
/usr/bin/defaults write /Library/Preferences/com.apple.alf globalstate -int 1
External - General

## 1.142 APPL-14-005052 The macOS system must configure login window to prompt for username and password. (Manual)

Level: CAT II

Configure the macOS system to prompt for username and password at the logon
window by installing the "com.apple.loginwindow" configuration profile.

## 1.143 APPL-14-005054 The macOS system must disable TouchID prompt during Setup Assistant. (Manual)

Level: CAT II

Configure the macOS system to disable TouchID prompt during Setup Assistant by
installing the "com.apple.SetupAssistant.managed" configuration profile.

## 1.144 APPL-14-005055 The macOS system must disable Screen Time prompt during Setup Assistant. (Manual)

Level: CAT II

Configure the macOS system to disable Screen Time prompt during Setup Assistant by
installing the "com.apple.SetupAssistant.managed" configuration profile.

## 1.145 APPL-14-005056 The macOS system must disable Unlock with Apple Watch during Setup Assistant. (Manual)

Level: CAT II

Configure the macOS system to disable Unlock with Apple Watch during Setup
Assistant by installing the "com.apple.SetupAssistant.managed" configuration profile.

## 1.146 APPL-14-005058 The macOS system must disable Handoff. (Manual)

Level: CAT II

Configure the macOS system to disable handoff by installing the
"com.apple.applicationaccess" configuration profile.

## 1.147 APPL-14-005060 The macOS system must disable proximity-based password sharing requests. (Manual)

Level: CAT II

Configure the macOS system to disable proximity-based password sharing requests by
installing the "com.apple.applicationaccess" configuration profile.

## 1.148 APPL-14-005061 The macOS system must disable Erase Content and Settings. (Manual)

Level: CAT II

Configure the macOS system to disable Erase Content and Settings by installing the
"com.apple.applicationaccess" configuration profile.

## 1.149 APPL-14-005070 The macOS system must enable Authenticated Root. (Manual)

Level: CAT II

Configure the macOS system to enable authenticated root with the following command:
/usr/bin/csrutil authenticated-root enable
Note: To reenable "Authenticated Root", boot the affected system into "Recovery"
mode, launch "Terminal" from the "Utilities" menu, and run the command.

## 1.150 APPL-14-005080 The macOS system must prohibit user installation of software into /users/. (Manual)

Level: CAT II

Configure the macOS system to prohibit user installation of software into /users/ by
installing the "com.apple.applicationaccess.new" configuration profile.

## 1.151 APPL-14-005090 The macOS system must authorize USB devices before allowing connection. (Manual)

Level: CAT II

Configure the macOS system to authorize USB devices before allowing connection by
installing the "com.apple.applicationaccess" configuration profile.
External - General

## 1.152 APPL-14-005100 The macOS system must ensure secure boot level set to full. (Manual)

Level: CAT II

Configure the macOS system to ensure secure boot level set to full by booting into
Recovery Mode and enable Full Secure Boot.

## 1.153 APPL-14-005110 The macOS system must enforce enrollment in mobile device management. (Manual)

Level: CAT II

Configure the macOS system by ensuring that system is enrolled via UAMDM.
External - General

## 1.154 APPL-14-005120 The macOS system must enable recovery lock. (Manual)

Level: CAT II

Configure the macOS system with recovery lock with the SetRecoveryLock command.
This can be used to set a Recovery Lock password and must be from the MDM.

## 1.155 APPL-14-005130 The macOS system must enforce installation of XProtect Remediator and Gatekeeper updates automatically. (Manual)

Level: CAT II

Configure the macOS system to enforce installation of XProtect Remediator and
Gatekeeper updates automatically by installing the "com.apple.SoftwareUpdate"
configuration profile.
