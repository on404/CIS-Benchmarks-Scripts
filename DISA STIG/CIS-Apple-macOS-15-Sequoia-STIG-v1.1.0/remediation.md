# Remediation steps - CIS Apple macOS 15 (Sequoia) STIG Benchmark v1.1.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 APPL-15-000001 The macOS system must prevent Apple Watch from terminating a session lock. (Automated)

Level: CAT II

Configure the macOS system to prevent Apple Watch from terminating a session lock
by installing the "com.apple.applicationaccess" configuration profile.

## 1.2 APPL-15-000002 The macOS system must enforce screen saver password. (Automated)

Level: CAT II

Configure the macOS system to prompt users to enter a password to unlock the screen
saver by installing the "com.apple.screensaver" configuration profile.

## 1.3 APPL-15-000003 The macOS system must enforce session lock no more than five seconds after screen saver is started. (Automated)

Level: CAT II

Configure the macOS system to initiate a session lock within five seconds of the screen
saver starting by installing the "com.apple.screensaver" configuration profile.

## 1.4 APPL-15-000005 The macOS system must configure user session lock when a smart token is removed. (Automated)

Level: CAT II

Configure the macOS system to lock the user session when a smart token is removed
by installing the "com.apple.security.smartcard" configuration profile.
NOTE: To ensure continued access to the operating system, consult the supplemental
guidance provided with the STIG before applying the configuration profile.

## 1.5 APPL-15-000007 The macOS system must disable hot corners. (Automated)

Level: CAT II

Configure the macOS system to disable hot corners by installing the
"com.apple.ManagedClient.preferences" configuration profile.

## 1.6 APPL-15-000009 The macOS system must prevent AdminHostInfo from being available at LoginWindow. (Automated)

Level: CAT II

Configure the macOS system to prevent AdminHostInfo from being available at
LoginWindow by installing the "com.apple.loginwindow" configuration profile.

## 1.7 APPL-15-000012 The macOS system must automatically remove or disable temporary or emergency user accounts within 72 hours. (Manual)

Level: CAT II

This setting may be enforced using local policy or by a directory service.
To set local policy to disable a temporary or emergency user, create a plain text file
containing the following:
\<dict\> \<key\>policyCategoryAuthentication\</key\> \<array\> \<dict\>
\<key\>policyContent\</key\> \<string\>policyAttributeCurrentTime &lt;
policyAttributeCreationTime+259299\</string\> \<key\>policyIdentifier\</key\>
\<string\>Disable Tmp Accounts \</string\> \</dict\> \</array\> \</dict\>
After saving the file and exiting to the command prompt, run the following command to
load the new policy file, substituting the correct user name in place of "username" and
the path to the file in place of "/path/to/file".

```text
/usr/bin/pwpolicy -u username setaccountpolicies /path/to/file
```

## 1.8 APPL-15-000014 The macOS system must enforce time synchronization. (Automated)

Level: CAT II

Configure the macOS system to enforce time synchronization by installing the
"com.apple.ManagedClient.preferences" configuration profile.

## 1.9 APPL-15-000022 The macOS system must limit consecutive failed login attempts to three. (Automated)

Level: CAT II

Configure the macOS system to limit consecutive failed login attempts to three by
installing the "com.apple.mobiledevice.passwordpolicy" configuration profile.

## 1.10 APPL-15-000023 The macOS system must display a policy banner at remote login. (Automated)

Level: CAT II

Configure the macOS system to display the Standard Mandatory DOD Notice and
Consent Banner before granting remote access to the operating system by creating a
text file containing the required DOD text.
Name the file "banner" and place it in "/etc/".

## 1.11 APPL-15-000024 The macOS system must enforce SSH to display a policy banner. (Automated)

Level: CAT II

Configure the macOS system to display the contents of "/etc/banner" before granting
access to the system with the following command:

```text
include_dir=$(/usr/bin/awk '/^Include/ {print $2}' /etc/ssh/sshd_config | /usr/bin/tr -d '*')
if [[ -z $include_dir ]]; then
/usr/bin/sed -i.bk "1s/.*/Include \/etc\/ssh\/sshd_config.d\/\*/" /etc/ssh/sshd_config
fi
/usr/bin/grep -qxF 'banner /etc/banner' "${include_dir}01-mscp-sshd.conf"
2>/dev/null || echo "banner /etc/banner" >> "${include_dir}01-mscp-sshd.conf" for file in $(ls ${include_dir}); do
if [[ "$file" == "100-macos.conf" ]]; then
continue
fi
if [[ "$file" == "01-mscp-sshd.conf" ]]; then
break
fi
/bin/mv ${include_dir}${file} ${include_dir}20-${file}
done
```

## 1.12 APPL-15-000025 The macOS system must display the Standard Mandatory DOD Notice and Consent Banner at the login window. (Automated)

Level: CAT II

Configure the macOS system to display a policy banner by creating an RTF file
containing the required text. Name the file "PolicyBanner.rtfd" and place it in
"/Library/Security/".
Update the permissions of the "/Library/Security/PolicyBanner.rtfd" file with the following
command:

```text
/usr/bin/sudo /bin/chmod 644 /Library/Security/PolicyBanner.rtfd
```

## 1.13 APPL-15-000030 The macOS system must configure audit log files to not contain access control lists (ACLs). (Automated)

Level: CAT II

Configure the macOS system without ACLs applied to log files with the following
command:

```text
/bin/chmod -RN /var/audit
```

## 1.14 APPL-15-000031 The macOS system must configure the audit log folder to not contain access control lists (ACLs). (Automated)

Level: CAT II

Configure the macOS system without ACLs applied to log folders with the following
command:
/bin/chmod -N /var/audit

## 1.15 APPL-15-000033 The macOS system must disable FileVault automatic login. (Automated)

Level: CAT II

Configure the macOS system to disable FileVault automatic login by installing the
"com.apple.loginwindow" configuration profile.
NOTE: To ensure continued access to the operating system, consult the supplemental
guidance provided with the STIG before applying the configuration profile.

## 1.16 APPL-15-000051 The macOS system must configure SSHD ClientAliveInterval to 900. (Automated)

Level: CAT II

Configure the macOS system to set the SSHD ClientAliveInterval to 900 with the
following command:

```text
include_dir=$(/usr/bin/awk '/^Include/ {print $2}' /etc/ssh/sshd_config | /usr/bin/tr -d '*')
if [[ -z $include_dir ]]; then
/usr/bin/sed -i.bk "1s/.*/Include \/etc\/ssh\/sshd_config.d\/\*/" /etc/ssh/sshd_config
fi
/usr/bin/grep -qxF 'clientaliveinterval 900' "${include_dir}01-mscp-sshd.conf" 2>/dev/null || echo "clientaliveinterval 900" >> "${include_dir}01-mscp-sshd.conf"
for file in $(ls ${include_dir}); do
if [[ "$file" == "100-macos.conf" ]]; then
continue
fi
if [[ "$file" == "01-mscp-sshd.conf" ]]; then
break
fi
/bin/mv ${include_dir}${file} ${include_dir}20-${file}
done
```

## 1.17 APPL-15-000052 The macOS system must configure SSHD ClientAliveCountMax to 1. (Automated)

Level: CAT II

Configure the macOS system to set the SSHD ClientAliveCountMax to 1 with the
following command:

```text
include_dir=$(/usr/bin/awk '/^Include/ {print $2}' /etc/ssh/sshd_config | /usr/bin/tr -d '*')
if [[ -z $include_dir ]]; then
  /usr/bin/sed -i.bk "1s/.*/Include \/etc\/ssh\/sshd_config.d\/\*/" /etc/ssh/sshd_config
fi
/usr/bin/grep -qxF 'clientalivecountmax 1' "${include_dir}01-mscp-sshd.conf"
2>/dev/null || echo "clientalivecountmax 1" >> "${include_dir}01-mscp-sshd.conf"
for file in $(ls ${include_dir}); do
  if [[ "$file" == "100-macos.conf" ]]; then
      continue
  fi
  if [[ "$file" == "01-mscp-sshd.conf" ]]; then
      break
  fi
  /bin/mv ${include_dir}${file} ${include_dir}20-${file}
done
```

## 1.18 APPL-15-000053 The macOS system must set login grace time to 30. (Automated)

Level: CAT II

Configure the macOS system to set Login Grace Time to 30 with the following
command:

```text
include_dir=$(/usr/bin/awk '/^Include/ {print $2}' /etc/ssh/sshd_config | /usr/bin/tr -d '*')
if [[ -z $include_dir ]]; then
  /usr/bin/sed -i.bk "1s/.*/Include \/etc\/ssh\/sshd_config.d\/\*/" /etc/ssh/sshd_config
fi
/usr/bin/grep -qxF 'logingracetime 30' "${include_dir}01-mscp-sshd.conf"
2>/dev/null || echo "logingracetime 30" >> "${include_dir}01-mscp-sshd.conf" for file in $(ls ${include_dir}); do
  if [[ "$file" == "100-macos.conf" ]]; then
      continue
  fi
  if [[ "$file" == "01-mscp-sshd.conf" ]]; then
      break
  fi
  /bin/mv ${include_dir}${file} ${include_dir}20-${file}
done
```

## 1.19 APPL-15-000054 The macOS system must limit SSHD to FIPS-compliant connections. (Automated)

Level: CAT I

Configure the macOS system to limit SSHD to FIPS-compliant connections with the
following command:

```text
if [ -f /etc/ssh/crypto.conf ] && /usr/bin/grep -q "Include /etc/ssh/crypto.conf" /etc/ssh/sshd_config.d/100-macos.conf 2>/bin/null; then /bin/ln -fs /etc/ssh/crypto/fips.conf /etc/ssh/crypto.conf
fi
include_dir=$(/usr/bin/awk '/^Include/ {print $2}' /etc/ssh/sshd_config | /usr/bin/tr -d '*')
if [[ -z $include_dir ]]; then
/usr/bin/sed -i.bk "1s/.*/Include \/etc\/ssh\/sshd_config.d\/\*/" /etc/ssh/sshd_config
fi
fips_sshd_config=("Ciphers aes128-gcm@openssh.com" "HostbasedAcceptedAlgorithms ecdsa-sha2-nistp256,ecdsa-sha2-nistp256-cert-v01@openssh.com" "HostKeyAlgorithms ecdsa-sha2-nistp256-cert-v01@openssh.com,sk-ecdsa-sha2-nistp256-cert-v01@openssh.com,ecdsa-sha2-nistp256,sk-ecdsa-sha2-nistp256@openssh.com" "KexAlgorithms ecdh-sha2-nistp256" "MACs hmac-sha2-256-etm@openssh.com,hmac-sha2-256" "PubkeyAcceptedAlgorithms ecdsa-sha2-nistp256,ecdsa-sha2-nistp256-cert-v01@openssh.com,sk-ecdsa-sha2-nistp256-cert-v01@openssh.com" "CASignatureAlgorithms ecdsa-sha2-nistp256,sk-ecdsa-sha2-nistp256@openssh.com")
sshd_config=$(/usr/sbin/sshd -G)
for config in $fips_sshd_config; do
if ! echo $sshd_config | /usr/bin/grep -q -i "$config" 2>/dev/null; then /usr/bin/grep -qxF "$config" "${include_dir}01-mscp-sshd.conf" 2>/dev/null || echo "$config" >> "${include_dir}01-mscp-sshd.conf"
fi
done
for file in $(ls ${include_dir}); do
if [[ "$file" == "100-macos.conf" ]]; then
continue
fi
if [[ "$file" == "01-mscp-sshd.conf" ]]; then
break
fi
/bin/mv ${include_dir}${file} ${include_dir}20-${file}
done
```

## 1.20 APPL-15-000057 The macOS system must limit SSH to FIPS-compliant connections. (Automated)

Level: CAT I

Configure the macOS system to limit SSH to FIPS-compliant connections with the
following command:

```text
if [ -f /etc/ssh/crypto.conf ] && /usr/bin/grep -q "Include /etc/ssh/crypto.conf" /etc/ssh/ssh_config.d/100-macos.conf 2>/dev/null; then /bin/ln -fs /etc/ssh/crypto/fips.conf /etc/ssh/crypto.conf
fi
include_dir=$(/usr/bin/awk '/^Include/ {print $2}' /etc/ssh/ssh_config | /usr/bin/tr -d '*')
fips_ssh_config=("Ciphers aes128-gcm@openssh.com" "HostbasedAcceptedAlgorithms ecdsa-sha2-nistp256,ecdsa-sha2-nistp256-cert-v01@openssh.com" "HostKeyAlgorithms ecdsa-sha2-nistp256-cert-v01@openssh.com,sk-ecdsa-sha2-nistp256-cert-v01@openssh.com,ecdsa-sha2-nistp256,sk-ecdsa-sha2-nistp256@openssh.com" "KexAlgorithms ecdh-sha2-nistp256" "MACs hmac-sha2-256-etm@openssh.com,hmac-sha2-256" "PubkeyAcceptedAlgorithms ecdsa-sha2-nistp256,ecdsa-sha2-nistp256-cert-v01@openssh.com,sk-ecdsa-sha2-nistp256-cert-v01@openssh.com" "CASignatureAlgorithms ecdsa-sha2-nistp256,sk-ecdsa-sha2-nistp256@openssh.com")
for ssh_config in $fips_ssh_config; do
ssh_setting=$(echo $ssh_config | /usr/bin/cut -d " " -f1)
/usr/bin/grep -qEi "^$ssh_setting" "${include_dir}01-mscp-ssh.conf" && /usr/bin/sed -i "" "s/^$ssh_setting.*/${ssh_config}/" "${include_dir}01-mscp-ssh.conf" || echo "$ssh_config" >> "${include_dir}01-mscp-ssh.conf"
for u in $(/usr/bin/dscl . list /users shell | /usr/bin/egrep -v '(^_)|(root)|(/usr/bin/false)' | /usr/bin/awk '{print $1}'); do config=$(/usr/bin/sudo -u $u /usr/bin/ssh -Gv . 2>&1)
configfiles=$(echo "$config" | /usr/bin/awk '/Reading configuration data/ {print $NF}'| /usr/bin/tr -d '\r')
configarray=( ${(f)configfiles} )
if ! echo $config | /usr/bin/grep -q -i "$ssh_config" ; then
for c in $configarray; do
if [[ "$c" == "/etc/ssh/crypto.conf" ]]; then
continue
fi
/usr/bin/sudo -u $u /usr/bin/grep -qEi "^$ssh_setting" "$c" && /usr/bin/sed -i "" "s/^$ssh_setting.*/${ssh_config}/I" "$c"
if [[ "$c" =~ ".ssh/config" ]]; then
if /usr/bin/grep -qEi "$ssh_setting" "$c" 2> /dev/null; then
old_file=$(cat ~$u/.ssh/config)
echo "$ssh_config" > ~$u/.ssh/config
echo "$old_file" >> ~$u/.ssh/config
fi
fi
done
fi
done
done
```

## 1.21 APPL-15-000060 The macOS system must set account lockout time to 15 minutes. (Automated)

Level: CAT II

Configure the macOS system to set account lockout time to 15 minutes by installing the
"com.apple.mobiledevice.passwordpolicy" configuration profile.

## 1.22 APPL-15-000070 The macOS system must enforce screen saver timeout. (Automated)

Level: CAT II

Configure the macOS system to initiate the screen saver after 15 minutes of inactivity
by installing the "com.apple.screensaver" configuration profile.

## 1.23 APPL-15-000090 The macOS system must disable login to other users' active and locked sessions. (Automated)

Level: CAT II

Configure the macOS system to disable login to other users' active and locked sessions
with the following command:

```text
/usr/bin/security authorizationdb write system.login.screensaver "authenticate-session-owner"
```

## 1.24 APPL-15-000100 The macOS system must disable root login. (Automated)

Level: CAT II

Configure the macOS system to disable root login with the following command:

```text
/usr/bin/dscl . -create /Users/root UserShell /usr/bin/false
```

## 1.25 APPL-15-000110 The macOS system must configure the SSH ServerAliveInterval to 900. (Automated)

Level: CAT II

Configure the macOS system to set the SSH ServerAliveInterval to 900 with the
following command:

```text
include_dir=$(/usr/bin/awk '/^Include/ {print $2}' /etc/ssh/ssh_config | /usr/bin/tr -d '*')
ssh_config_string=("ServerAliveInterval 900")
for ssh_config in $ssh_config_string; do
ssh_setting=$(echo $ssh_config | /usr/bin/cut -d " " -f1)
/usr/bin/grep -qEi "^$ssh_setting" "${include_dir}01-mscp-ssh.conf" && /usr/bin/sed -i "" "s/^$ssh_setting.*/${ssh_config}/" "${include_dir}01-mscp-ssh.conf" || echo "$ssh_config" >> "${include_dir}01-mscp-ssh.conf"
for u in $(/usr/bin/dscl . list /users shell | /usr/bin/egrep -v '(^_)|(root)|(/usr/bin/false)' | /usr/bin/awk '{print $1}'); do config=$(/usr/bin/sudo -u $u /usr/bin/ssh -Gv . 2>&1)
configfiles=$(echo "$config" | /usr/bin/awk '/Reading configuration data/ {print $NF}'| /usr/bin/tr -d '\r')
configarray=( ${(f)configfiles} )
if ! echo $config | /usr/bin/grep -q -i "$ssh_config" ; then
for c in $configarray; do
if [[ "$c" == "/etc/ssh/crypto.conf" ]]; then
continue
fi
/usr/bin/sudo -u $u /usr/bin/grep -qEi "^$ssh_setting" "$c" && /usr/bin/sed -i "" "s/^$ssh_setting.*/${ssh_config}/I" "$c"
if [[ "$c" =~ ".ssh/config" ]]; then
if /usr/bin/grep -qEi "$ssh_setting" "$c" 2> /dev/null; then
old_file=$(cat ~$u/.ssh/config)
echo "$ssh_config" > ~$u/.ssh/config
echo "$old_file" >> ~$u/.ssh/config
fi
fi
done
fi
done
done
```

## 1.26 APPL-15-000120 The macOS system must configure SSHD channel timeout to 900. (Automated)

Level: CAT II

Configure the macOS system to set the SSHD ChannelTimeout to 900 with the
following command:

```text
include_dir=$(/usr/bin/awk '/^Include/ {print $2}' /etc/ssh/sshd_config | /usr/bin/tr -d '*')
if [[ -z $include_dir ]]; then
  /usr/bin/sed -i.bk "1s/.*/Include \/etc\/ssh\/sshd_config.d\/\*/" /etc/ssh/sshd_config
fi
/usr/bin/grep -qxF 'channeltimeout session:*=900' "${include_dir}01-mscp-sshd.conf" 2>/dev/null || echo "channeltimeout session:*=900" >> "${include_dir}01-mscp-sshd.conf"
for file in $(ls ${include_dir}); do
  if [[ "$file" == "100-macos.conf" ]]; then
      continue
  fi
  if [[ "$file" == "01-mscp-sshd.conf" ]]; then
      break
  fi
  /bin/mv ${include_dir}${file} ${include_dir}20-${file}
done
```

## 1.27 APPL-15-000130 The macOS system must configure SSHD unused connection timeout to 900. (Automated)

Level: CAT II

Configure the macOS system to set the SSHD unused connection timeout to 900 with
the following command:

```text
include_dir=$(/usr/bin/awk '/^Include/ {print $2}' /etc/ssh/sshd_config | /usr/bin/tr -d '*')
if [[ -z $include_dir ]]; then
  /usr/bin/sed -i.bk "1s/.*/Include \/etc\/ssh\/sshd_config.d\/\*/" /etc/ssh/sshd_config
fi
/usr/bin/grep -qxF 'unusedconnectiontimeout 900' "${include_dir}01-mscp-sshd.conf" 2>/dev/null || echo "unusedconnectiontimeout 900" >> "${include_dir}01-mscp-sshd.conf"
for file in $(ls ${include_dir}); do
  if [[ "$file" == "100-macos.conf" ]]; then
      continue
  fi
  if [[ "$file" == "01-mscp-sshd.conf" ]]; then
      break
  fi
  /bin/mv ${include_dir}${file} ${include_dir}20-${file}
done
```

## 1.28 APPL-15-000140 The macOS system must set SSH Active Server Alive Maximum to 0. (Automated)

Level: CAT II

Configure the macOS system to set SSH Active Server Alive Maximum to 0 with the
following command:

```text
include_dir=$(/usr/bin/awk '/^Include/ {print $2}' /etc/ssh/ssh_config | /usr/bin/tr -d '*')
ssh_config=("ServerAliveCountMax 0")
ssh_setting=$(echo $ssh_config | /usr/bin/cut -d " " -f1)
/usr/bin/grep -qEi "^$ssh_setting" "${include_dir}01-mscp-ssh.conf" && /usr/bin/sed -i "" "s/^$ssh_setting.*/${ssh_config}/" "${include_dir}01-mscp-ssh.conf" || echo "$ssh_config" >> "${include_dir}01-mscp-ssh.conf"
for u in $(/usr/bin/dscl . list /users shell | /usr/bin/egrep -v '(^_)|(root)|(/usr/bin/false)' | /usr/bin/awk '{print $1}'); do config=$(/usr/bin/sudo -u $u /usr/bin/ssh -Gv . 2>&1)
configfiles=$(echo "$config" | /usr/bin/awk '/Reading configuration data/ {print $NF}'| /usr/bin/tr -d '\r')
configarray=( ${(f)configfiles} )
if ! echo $config | /usr/bin/grep -q -i "$ssh_config" ; then
for c in $configarray; do
if [[ "$c" == "/etc/ssh/crypto.conf" ]]; then
continue
fi
/usr/bin/sudo -u $u /usr/bin/grep -qEi "^$ssh_setting" "$c" && /usr/bin/sed -i "" "s/^$ssh_setting.*/${ssh_config}/I" "$c"
if [[ "$c" =~ ".ssh/config" ]]; then
if /usr/bin/grep -qEi "$ssh_setting" "$c" 2> /dev/null; then
old_file=$(cat ~$u/.ssh/config)
echo "$ssh_config" > ~$u/.ssh/config
echo "$old_file" >> ~$u/.ssh/config
fi
fi
done
fi
done
```

## 1.29 APPL-15-000160 The macOS system must enforce auto logout after 86400 seconds of inactivity. (Automated)

Level: CAT II

Configure the macOS system to enforce auto logout after 86400 seconds of inactivity by
installing the "com.apple.GlobalPreferences" configuration profile.

## 1.30 APPL-15-000170 The macOS system must be configured to use an authorized time server. (Manual)

Level: CAT II

Configure the macOS system to use an authorized time server by installing the
"com.apple.MCX" configuration profile.

## 1.31 APPL-15-000180 The macOS system must enable the time synchronization daemon. (Automated)

Level: CAT II

Configure the macOS system to enable the time synchronization daemon with the
following command:

```text
/bin/launchctl load -w /System/Library/LaunchDaemons/com.apple.timed.plist
```

NOTE: The service "timed" cannot be unloaded or loaded while System Integrity
Protection (SIP) is enabled.

## 1.32 APPL-15-000190 The macOS system must configure sudo to log events. (Automated)

Level: CAT II

Configure the macOS system to log privilege escalation with the following command:

```text
/usr/bin/find /etc/sudoers* -type f -exec sed -i '' '/^Defaults[[:blank:]]*\!log_allowed/s/^/# /' '{}' \;
/bin/echo "Defaults log_allowed" >> /etc/sudoers.d/mscp
```

## 1.33 APPL-15-001001 The macOS system must be configured to audit all administrative action events. (Automated)

Level: CAT II

Configure the macOS system to audit privileged access with the following command:

```text
/usr/bin/grep -qE "^flags.*[^-]ad" /etc/security/audit_control || /usr/bin/sed -i.bak '/^flags/ s/$/,ad/' /etc/security/audit_control; /usr/sbin/audit -s
```

A text editor may also be used to implement the required updates to the
"/etc/security/audit_control" file.

## 1.34 APPL-15-001002 The macOS system must be configured to audit all login and logout events. (Automated)

Level: CAT II

Configure the macOS system to audit all login and logout events with the following
command:

```text
/usr/bin/grep -qE "^flags.*[^-]lo" /etc/security/audit_control || /usr/bin/sed -i.bak '/^flags/ s/$/,lo/' /etc/security/audit_control; /usr/sbin/audit -s
```

A text editor may also be used to implement the required updates to the
"/etc/security/audit_control" file.

## 1.35 APPL-15-001003 The macOS system must enable security auditing. (Automated)

Level: CAT II

Configure the macOS system to enable the auditd service with the following command:

```text
if [[ ! -e /etc/security/audit_control ]] && [[ -e /etc/security/audit_control.example ]];then
  /bin/cp /etc/security/audit_control.example /etc/security/audit_control
fi
/bin/launchctl enable system/com.apple.auditd
/bin/launchctl bootstrap system /System/Library/LaunchDaemons/com.apple.auditd.plist
/usr/sbin/audit -i
```

## 1.36 APPL-15-001010 The macOS system must be configured to shut down upon audit failure. (Manual)

Level: CAT II

Configure the macOS system to shut down upon audit failure with the following
command:

```text
/usr/bin/sed -i.bak 's/^policy.*/policy: ahlt,argv/' /etc/security/audit_control; /usr/sbin/audit -s
```

## 1.37 APPL-15-001012 The macOS system must configure audit log files to be owned by root. (Automated)

Level: CAT II

Configure the macOS system with audit log files owned by root with the following
command:

```text
/usr/sbin/chown -R root /var/audit/*
```

## 1.38 APPL-15-001013 The macOS system must configure audit log folders to be owned by root. (Automated)

Level: CAT II

Configure the macOS system with audit log folders owned by root with the following
command:

```text
/usr/sbin/chown root /var/audit
```

## 1.39 APPL-15-001014 The macOS system must configure the audit log files group to wheel. (Automated)

Level: CAT II

Configure the macOS system with audit log files group-owned by wheel with the
following command:

```text
/usr/bin/chgrp -R wheel /var/audit/*
```

## 1.40 APPL-15-001015 The macOS system must configure the audit log folders group to wheel. (Automated)

Level: CAT II

Configure the macOS system with audit log folders group-owned by wheel with the
following command:

```text
/usr/bin/chgrp wheel /var/audit
```

## 1.41 APPL-15-001016 The macOS system must configure audit log files to mode 440 or less permissive. (Automated)

Level: CAT II

Configure the macOS system with audit log files set to mode 440 with the following
command:

```text
/bin/chmod 440 /var/audit/*
```

## 1.42 APPL-15-001017 The macOS system must configure audit log folders to mode 700 or less permissive. (Automated)

Level: CAT II

Configure the macOS system with audit log folders set to mode 700 with the following
command:

```text
/bin/chmod 700 /var/audit
```

## 1.43 APPL-15-001021 The macOS system must be configured to audit all changes of object attributes. (Automated)

Level: CAT II

Configure the macOS system to audit all changes of object attributes with the following
command:

```text
/usr/bin/grep -qE "^flags.*fm" /etc/security/audit_control || /usr/bin/sed -i.bak '/^flags/ s/$/,fm/' /etc/security/audit_control;/usr/sbin/audit -s
```

## 1.44 APPL-15-001022 The macOS system must be configured to audit all failed read actions on the system. (Automated)

Level: CAT II

Configure the macOS system to audit all failed read actions on the system with the
following command:

```text
/usr/bin/grep -qE "^flags.*-fr" /etc/security/audit_control || /usr/bin/sed -i.bak '/^flags/ s/$/,-fr/' /etc/security/audit_control;/usr/sbin/audit -s
```

## 1.45 APPL-15-001023 The macOS system must be configured to audit all failed write actions on the system. (Automated)

Level: CAT II

Configure the macOS system to audit all failed write actions on the system with the
following command:

```text
/usr/bin/grep -qE "^flags.*-fw" /etc/security/audit_control || /usr/bin/sed -i.bak '/^flags/ s/$/,-fw/' /etc/security/audit_control;/usr/sbin/audit -s
```

## 1.46 APPL-15-001020 The macOS system must be configured to audit all deletions of object attributes. (Automated)

Level: CAT II

Configure the macOS system to audit all deletions of object attributes with the following
command:

```text
/usr/bin/grep -qE "^flags.*-fd" /etc/security/audit_control || /usr/bin/sed -i.bak '/^flags/ s/$/,-fd/' /etc/security/audit_control;/usr/sbin/audit -s
```

## 1.47 APPL-15-001024 The macOS system must be configured to audit all failed program execution on the system. (Automated)

Level: CAT II

Configure the macOS system to audit all failed program execution on the system with
the following command:

```text
/usr/bin/grep -qE "^flags.*-ex" /etc/security/audit_control || /usr/bin/sed -i.bak '/^flags/ s/$/,-ex/' /etc/security/audit_control; /usr/sbin/audit -s
```

## 1.48 APPL-15-001029 The macOS system must configure audit retention to seven days. (Automated)

Level: CAT III

Configure the macOS system to set audit retention to seven days with the following
command:

```text
/usr/bin/sed -i.bak 's/^expire-after.*/expire-after:7d/' /etc/security/audit_control; /usr/sbin/audit -s
```

## 1.49 APPL-15-001031 The macOS system must configure audit failure notification. (Automated)

Level: CAT II

Configure the macOS system to produce audit failure notification with the following
command:

```text
/usr/bin/sed -i.bak 's/logger -p/logger -s -p/' /etc/security/audit_warn; /usr/sbin/audit -s
```

## 1.50 APPL-15-001044 The macOS system must be configured to audit all authorization and authentication events. (Automated)

Level: CAT II

Configure the macOS system to audit login events with the following command:

```text
/usr/bin/grep -qE "^flags.*[^-]aa" /etc/security/audit_control || /usr/bin/sed -i.bak '/^flags/ s/$/,aa/' /etc/security/audit_control; /usr/sbin/audit -s
```

## 1.51 APPL-15-001030 The macOS system must configure audit capacity warning. (Automated)

Level: CAT II

Configure the macOS system to require a minimum of 25 percent free disk space for
audit record storage with the following command:

```text
/usr/bin/sed -i.bak 's/.*minfree.*/minfree:25/' /etc/security/audit_control; /usr/sbin/audit -s
```

## 1.52 APPL-15-001060 The macOS system must set smart card certificate trust to moderate. (Automated)

Level: CAT II

Configure the macOS system to check the revocation status of user certificates by
installing the "com.apple.security.smartcard" configuration profile.
NOTE: To ensure continued access to the operating system, consult the supplemental
guidance provided with the STIG before applying the configuration profile.

## 1.53 APPL-15-001100 The macOS system must disable root login for SSH. (Automated)

Level: CAT II

Configure the macOS system to disable root login for SSH with the following command:

```text
include_dir=$(/usr/bin/awk '/^Include/ {print $2}' /etc/ssh/sshd_config | /usr/bin/tr -d '*')
if [[ -z $include_dir ]]; then
  /usr/bin/sed -i.bk "1s/.*/Include \/etc\/ssh\/sshd_config.d\/\*/" /etc/ssh/sshd_config
fi
/usr/bin/grep -qxF 'permitrootlogin no' "${include_dir}01-mscp-sshd.conf"
2>/dev/null || echo "permitrootlogin no" >> "${include_dir}01-mscp-sshd.conf" for file in $(ls ${include_dir}); do
  if [[ "$file" == "100-macos.conf" ]]; then
      continue
  fi
  if [[ "$file" == "01-mscp-sshd.conf" ]]; then
      break
  fi
  /bin/mv ${include_dir}${file} ${include_dir}20-${file}
done
```

## 1.54 APPL-15-001110 The macOS system must configure audit_control group to wheel. (Automated)

Level: CAT II

Configure the macOS system with the audit_control group to wheel with the following
command:

```text
/usr/bin/chgrp wheel /etc/security/audit_control
```

## 1.55 APPL-15-001120 The macOS system must configure audit_control owner to root. (Automated)

Level: CAT II

Configure the macOS system with the audit_control owner to root with the following
command:

```text
/usr/sbin/chown root /etc/security/audit_control
```

## 1.56 APPL-15-001130 The macOS system must configure audit_control owner to mode 440 or less permissive. (Automated)

Level: CAT II

Configure the macOS system with the audit_control to mode 440 with the following
command:

```text
/bin/chmod 440 /etc/security/audit_control
```

## 1.57 APPL-15-001140 The macOS system must configure audit_control to not contain access control lists (ACLs). (Automated)

Level: CAT II

Configure the macOS system without ACLs applied to audit_control with the following
command:

```text
/bin/chmod -N /etc/security/audit_control
```

## 1.58 APPL-15-001150 The macOS system must disable password authentication for SSH. (Automated)

Level: CAT I

Configure the macOS system to disable password authentication for SSH with the
following command:

```text
include_dir=$(/usr/bin/awk '/^Include/ {print $2}' /etc/ssh/sshd_config | /usr/bin/tr -d '*')
if [[ -z $include_dir ]]; then
  /usr/bin/sed -i.bk "1s/.*/Include \/etc\/ssh\/sshd_config.d\/\*/" /etc/ssh/sshd_config
fi
echo "passwordauthentication no" >> "${include_dir}01-mscp-sshd.conf"
echo "kbdinteractiveauthentication no" >> "${include_dir}01-mscp-sshd.conf" for file in $(ls ${include_dir}); do
  if [[ "$file" == "100-macos.conf" ]]; then
      continue
  fi
  if [[ "$file" == "01-mscp-sshd.conf" ]]; then
      break
  fi
  /bin/mv ${include_dir}${file} ${include_dir}20-${file}
done
```

## 1.59 APPL-15-002001 The macOS system must disable Server Message Block (SMB) sharing. (Automated)

Level: CAT II

Configure the macOS system to disable SMB sharing with the following command:

```text
/bin/launchctl disable system/com.apple.smbd
```

The system may need to be restarted for the update to take effect.

## 1.60 APPL-15-002003 The macOS system must disable Network File System (NFS) service. (Automated)

Level: CAT II

Configure the macOS system to disable NFS service with the following command:

```text
/bin/launchctl disable system/com.apple.nfsd
```

The system may need to be restarted for the update to take effect.

## 1.61 APPL-15-002004 The macOS system must disable Location Services. (Automated)

Level: CAT II

Configure the macOS system to disable Location Services with the following command:

```text
/usr/bin/defaults write /var/db/locationd/Library/Preferences/ByHost/com.apple.locationd LocationServicesEnabled -bool false;
pid=$(/bin/launchctl list | /usr/bin/awk '/com.apple.locationd/ { print $1 }')
kill -9 $pid
```

## 1.62 APPL-15-002006 The macOS system must disable Unix-to-Unix Copy Protocol (UUCP) service. (Automated)

Level: CAT II

Configure the macOS system to disable UUCP service with the following command:

```text
/bin/launchctl disable system/com.apple.uucp
```

The system may need to be restarted for the update to take effect.

## 1.63 APPL-15-002005 The macOS system must disable Bonjour multicast. (Automated)

Level: CAT II

Configure the macOS system to disable Bonjour multicast by installing the
"com.apple.mDNSResponder" configuration profile.

## 1.64 APPL-15-002007 The macOS system must disable Internet Sharing. (Automated)

Level: CAT II

Configure the macOS system to disable Internet Sharing by installing the
"com.apple.MCX" configuration profile.

## 1.65 APPL-15-002008 The macOS system must disable the built-in web server. (Automated)

Level: CAT II

Configure the macOS system to disable the built-in web server with the following
command:

```text
/bin/launchctl disable system/org.apache.httpd
```

The system may need to be restarted for the update to take effect.

## 1.66 APPL-15-002009 The macOS system must disable AirDrop. (Automated)

Level: CAT II

Configure the macOS system to disable AirDrop by installing the
"com.apple.applicationaccess" configuration profile.

## 1.67 APPL-15-002010 The macOS system must disable FaceTime.app. (Automated)

Level: CAT II

Configure the macOS system to disable FaceTime.app by installing the
"com.apple.applicationaccess.new" configuration profile.

## 1.68 APPL-15-002012 The macOS system must disable the iCloud Calendar services. (Automated)

Level: CAT II

Configure the macOS system to disable iCloud Calendar services by installing the
"com.apple.applicationaccess" configuration profile.

## 1.69 APPL-15-002013 The macOS system must disable iCloud Reminders. (Automated)

Level: CAT II

Configure the macOS system to disable iCloud Reminders by installing the
"com.apple.applicationaccess" configuration profile.

## 1.70 APPL-15-002014 The macOS system must disable iCloud Address Book. (Automated)

Level: CAT II

Configure the macOS system to disable iCloud Address Book by installing the
"com.apple.applicationaccess" configuration profile.

## 1.71 APPL-15-002015 The macOS system must disable iCloud Mail. (Automated)

Level: CAT II

Configure the macOS system to disable iCloud Mail by installing the
"com.apple.applicationaccess" configuration profile.

## 1.72 APPL-15-002016 The macOS system must disable iCloud Notes. (Automated)

Level: CAT II

Configure the macOS system to disable iCloud Notes by installing the
"com.apple.applicationaccess" configuration profile.

## 1.73 APPL-15-002020 The macOS system must disable Siri. (Automated)

Level: CAT II

Configure the macOS system to disable Siri by installing the
"com.apple.applicationaccess" configuration profile.

## 1.74 APPL-15-002017 The macOS system must disable the camera. (Automated)

Level: CAT II

Configure the macOS system to disable the camera by installing the
"com.apple.applicationaccess" configuration profile.

## 1.75 APPL-15-002021 The macOS system must disable sending diagnostic and usage data to Apple. (Automated)

Level: CAT II

Configure the macOS system to disable sending diagnostic and usage data to Apple by
installing the "com.apple.SubmitDiagInfo" configuration profile.

## 1.76 APPL-15-002022 The macOS system must disable Remote Apple Events. (Automated)

Level: CAT II

Configure the macOS system to disable Remote Apple Events with the following
commands:

```text
/usr/sbin/systemsetup -setremoteappleevents off
/bin/launchctl disable system/com.apple.AEServer
```

NOTE: Systemsetup with -setremoteappleevents flag will fail unless Full Disk Access to
systemsetup or its parent process is granted. This requires supervision.

## 1.77 APPL-15-002024 The macOS system must disable sending search data from Spotlight to Apple. (Automated)

Level: CAT II

Configure the macOS system to disable sending search data from Spotlight by installing
the "com.apple.assistant.support" configuration profile.

## 1.78 APPL-15-002023 The macOS system must disable sending audio recordings and transcripts to Apple. (Automated)

Level: CAT II

Configure the macOS system to disable sending audio recordings and transcripts by
installing the "com.apple.accessibility" configuration profile.

## 1.79 APPL-15-002035 The macOS system must disable Apple ID setup during Setup Assistant. (Automated)

Level: CAT II

Configure the macOS system to disable Apple ID setup during Setup Assistant by
installing the "com.apple.SetupAssistant.managed" configuration profile.

## 1.80 APPL-15-002036 The macOS system must disable Privacy Setup services during Setup Assistant. (Automated)

Level: CAT II

Configure the macOS system to disable Privacy Setup services during Setup Assistant
by installing the "com.apple.SetupAssistant.managed" configuration profile.

## 1.81 APPL-15-002038 The macOS system must disable Trivial File Transfer Protocol (TFTP) service. (Automated)

Level: CAT I

Configure the macOS system to disable TFTP service with the following command:

```text
/bin/launchctl disable system/com.apple.tftpd
```

The system may need to be restarted for the update to take effect.

## 1.82 APPL-15-002037 The macOS system must disable iCloud storage setup during Setup Assistant. (Automated)

Level: CAT II

Configure the macOS system to disable iCloud storage setup during Setup Assistant by
installing the "com.apple.SetupAssistant.managed" configuration profile.

## 1.83 APPL-15-002039 The macOS system must disable Siri Setup during Setup Assistant. (Automated)

Level: CAT II

Configure the macOS system to disable Siri Setup during Setup Assistant by installing
the "com.apple.SetupAssistant.managed" configuration profile.

## 1.84 APPL-15-002040 The macOS system must disable iCloud Keychain Sync. (Automated)

Level: CAT II

Configure the macOS system to disable iCloud Keychain Sync by installing the
"com.apple.applicationaccess" configuration profile.

## 1.85 APPL-15-002041 The macOS system must disable iCloud Document Sync. (Automated)

Level: CAT II

Configure the macOS system to disable iCloud Document Sync by installing the
"com.apple.applicationaccess" configuration profile.

## 1.86 APPL-15-002042 The macOS system must disable iCloud Bookmarks. (Automated)

Level: CAT II

Configure the macOS system to disable iCloud Bookmarks by installing the
"com.apple.applicationaccess" configuration profile.

## 1.87 APPL-15-002043 The macOS system must disable iCloud Photo Library. (Automated)

Level: CAT II

Configure the macOS system to disable the iCloud Photo Library by installing the
"com.apple.applicationaccess" configuration profile.

## 1.88 APPL-15-002050 The macOS system must disable Screen Sharing and Apple Remote Desktop. (Automated)

Level: CAT II

Configure the macOS system to disable Screen Sharing and Apple Remote Desktop
with the following command:

```text
/bin/launchctl disable system/com.apple.screensharing
```

The system may need to be restarted for the update to take effect.
NOTE: This will apply to the whole system.

## 1.89 APPL-15-002052 The macOS system must disable the System Settings pane for Wallet and Apple Pay. (Automated)

Level: CAT II

Configure the macOS system to disable the System Settings pane for Wallet and Apple
Pay by installing the "com.apple.systempreferences" configuration profile.

## 1.90 APPL-15-002062 The macOS system must disable Bluetooth when no approved device is connected. (Automated)

Level: CAT I

Configure the macOS system to disable Bluetooth by installing the
"com.apple.MCXBluetooth" configuration profile.

## 1.91 APPL-15-002064 The macOS system must enable gatekeeper. (Automated)

Level: CAT I

Configure the macOS system to enable gatekeeper by installing the
"com.apple.systempolicy.control" configuration profile.

## 1.92 APPL-15-002053 The macOS system must disable the system settings pane for Siri. (Automated)

Level: CAT II

Configure the macOS system to disable the system settings pane for Siri by installing
the "com.apple.systempreferences" configuration profile.

## 1.93 APPL-15-002060 The macOS system must apply gatekeeper settings to block applications from unidentified developers. (Automated)

Level: CAT I

Configure the macOS system to apply gatekeeper settings to block applications from
unidentified developers by installing the "com.apple.systempolicy.control" configuration
profile.

## 1.94 APPL-15-002063 The macOS system must disable the guest account. (Automated)

Level: CAT II

Configure the macOS system to disable the guest account by installing the
"com.apple.MCX" configuration profile.

## 1.95 APPL-15-002068 The macOS system must secure users' home folders. (Automated)

Level: CAT II

Configure the macOS system to set the appropriate permissions for each user on the
system with the following command:

```text
IFS=$'\n'
for userDirs in $( /usr/bin/find /System/Volumes/Data/Users -mindepth 1 -maxdepth 1 -type d ! \( -perm 700 -o -perm 711 \) | /usr/bin/grep -v "Shared" | /usr/bin/grep -v "Guest" ); do
/bin/chmod og-rwx "$userDirs"
done
unset IFS
```

## 1.96 APPL-15-002066 The macOS system must disable unattended or automatic login to the system. (Automated)

Level: CAT I

Configure the macOS system to disable unattended or automatic login to the system by
installing the "com.apple.loginwindow" configuration profile.

## 1.97 APPL-15-002069 The macOS system must require an administrator password to modify systemwide preferences. (Automated)

Level: CAT I

Configure the macOS system to require administrator privileges to modify systemwide
settings with the following command:

```text
authDBs=("system.preferences" "system.preferences.energysaver" "system.preferences.network" "system.preferences.printing" "system.preferences.sharing" "system.preferences.softwareupdate" "system.preferences.startupdisk" "system.preferences.timemachine")
for section in ${authDBs[@]}; do
/usr/bin/security -q authorizationdb read "$section" > "/tmp/$section.plist" class_key_value=$(usr/libexec/PlistBuddy -c "Print :class" "/tmp/$section.plist" 2>&1)
if [[ "$class_key_value" == *"Does Not Exist"* ]]; then /usr/libexec/PlistBuddy -c "Add :class string user" "/tmp/$section.plist"
else
/usr/libexec/PlistBuddy -c "Set :class user" "/tmp/$section.plist"
fi
key_value=$(/usr/libexec/PlistBuddy -c "Print :shared" "/tmp/$section.plist"
2>&1)
if [[ "$key_value" == *"Does Not Exist"* ]]; then
/usr/libexec/PlistBuddy -c "Add :shared bool false" "/tmp/$section.plist"
else
/usr/libexec/PlistBuddy -c "Set :shared false" "/tmp/$section.plist"
fi
auth_user_key=$(/usr/libexec/PlistBuddy -c "Print :authenticate-user" "/tmp/$section.plist" 2>&1)
if [[ "$auth_user_key" == *"Does Not Exist"* ]]; then /usr/libexec/PlistBuddy -c "Add :authenticate-user bool true" "/tmp/$section.plist"
else
/usr/libexec/PlistBuddy -c "Set :authenticate-user true" "/tmp/$section.plist"
fi
session_owner_key=$(/usr/libexec/PlistBuddy -c "Print :session-owner" "/tmp/$section.plist" 2>&1)
if [[ "$session_owner_key" == *"Does Not Exist"* ]]; then /usr/libexec/PlistBuddy -c "Add :session-owner bool false" "/tmp/$section.plist"
else
/usr/libexec/PlistBuddy -c "Set :session-owner false" "/tmp/$section.plist"
fi
group_key=$(usr/libexec/PlistBuddy -c "Print :group" "/tmp/$section.plist"
2>&1)
if [[ "$group_key" == *"Does Not Exist"* ]]; then
/usr/libexec/PlistBuddy -c "Add :group string admin" "/tmp/$section.plist"
else
/usr/libexec/PlistBuddy -c "Set :group admin" "/tmp/$section.plist"
fi
/usr/bin/security -q authorizationdb write "$section" < "/tmp/$section.plist"
done
```

## 1.98 APPL-15-002080 The macOS system must disable Airplay Receiver. (Automated)

Level: CAT II

Configure the macOS system to disable Airplay Receiver by installing the
"com.apple.applicationaccess" configuration profile.

## 1.99 APPL-15-002090 The macOS system must disable TouchID for unlocking the device. (Automated)

Level: CAT II

Configure the macOS system to disable TouchID for unlocking the device by installing
the "com.apple.applicationaccess" configuration profile.

## 1.100 APPL-15-002100 The macOS system must disable Media Sharing. (Automated)

Level: CAT II

Configure the macOS system to disable Media Sharing by installing the
"com.apple.applicationaccess" configuration profile.

## 1.101 APPL-15-002110 The macOS system must disable Bluetooth Sharing. (Automated)

Level: CAT II

Configure the macOS system to disable Bluetooth sharing with the following
commands:

```text
CURRENT_USER=$( /usr/sbin/scutil <<< "show State:/Users/ConsoleUser" | /usr/bin/awk '/Name :/ && ! /loginwindow/ { print $3 }' )
/usr/bin/sudo -u "$CURRENT_USER" /usr/bin/defaults -currentHost write com.apple.Bluetooth PrefKeyServicesEnabled -bool false
```

## 1.102 APPL-15-002120 The macOS system must disable AppleID and internet Account Modification. (Automated)

Level: CAT II

Configure the macOS system to disable Account Modification by installing the
"com.apple.applicationaccess" configuration profile.

## 1.103 APPL-15-002140 The macOS system must disable Content Caching service. (Automated)

Level: CAT II

Configure the macOS system to disable Content Caching service by installing the
"com.apple.applicationaccess" configuration profile.

## 1.104 APPL-15-002150 The macOS system must disable iCloud Desktop and Document folder sync. (Automated)

Level: CAT II

Configure the macOS system to disable iCloud Desktop and Document folder
synchronization by installing the "com.apple.applicationaccess" configuration profile.

## 1.105 APPL-15-002160 The macOS system must disable iCloud Game Center. (Automated)

Level: CAT II

Configure the macOS system to disable iCloud Game Center by installing the
"com.apple.applicationaccess" configuration profile.

## 1.106 APPL-15-002170 The macOS system must disable iCloud Private Relay. (Automated)

Level: CAT II

Configure the macOS system to disable the iCloud Private Relay by installing the
"com.apple.applicationaccess" configuration profile.

## 1.107 APPL-15-002180 The macOS system must disable Find My service. (Automated)

Level: CAT II

Configure the macOS system to disable Find My service by installing the
"com.apple.applicationaccess" and "com.apple.icloud.managed" configuration profiles.

## 1.108 APPL-15-002200 The macOS system must disable Personalized Advertising. (Automated)

Level: CAT II

Configure the macOS system to disable Personalized Advertising by installing the
"com.apple.applicationaccess" configuration profile.

## 1.109 APPL-15-002210 The macOS system must disable sending Siri and Dictation information to Apple. (Automated)

Level: CAT II

Configure the macOS system to disable sending Siri and Dictation information to Apple
by installing the "com.apple.assistant.support" configuration profile.

## 1.110 APPL-15-002220 The macOS system must enforce On Device Dictation. (Automated)

Level: CAT II

Configure the macOS system to enforce On Device Only Dictation by installing the
"com.apple.applicationaccess" configuration profile.

## 1.111 APPL-15-002230 The macOS system must disable Dictation. (Automated)

Level: CAT II

Configure the macOS system to disable Dictation by installing the
"com.apple.applicationaccess" configuration profile.

## 1.112 APPL-15-002240 The macOS system must disable Printer Sharing. (Automated)

Level: CAT II

Configure the macOS system to disable Printer Sharing with the following commands:

```text
/usr/sbin/cupsctl --no-share-printers
/usr/bin/lpstat -p | awk '{print $2}'| /usr/bin/xargs -I{} lpadmin -p {} -o printer-is-shared=false
```

## 1.113 APPL-15-002250 The macOS system must disable Remote Management. (Automated)

Level: CAT II

Configure the macOS system to disable Remote Management with the following
commands:

```text
/System/Library/CoreServices/RemoteManagement/ARDAgent.app/Contents/Resources/kickstart -deactivate -stop
```

## 1.114 APPL-15-002260 The macOS system must disable the Bluetooth System Settings pane. (Automated)

Level: CAT II

Configure the macOS system to disable the Bluetooth System Settings pane by
installing the "com.apple.systempreferences" configuration profiles.

## 1.115 APPL-15-002270 The macOS system must disable the iCloud Freeform services. (Automated)

Level: CAT II

Configure the macOS system to disable iCloud Freeform services by installing the
"com.apple.applicationaccess" configuration profile.

## 1.116 APPL-15-002271 The macOS system must disable iPhone Mirroring. (Automated)

Level: CAT II

Configure the macOS system to disable iPhone Mirroring by installing the
"com.apple.applicationaccess" configuration profile.

## 1.117 APPL-15-003001 The macOS system must issue or obtain public key certificates from an approved service provider. (Manual)

Level: CAT II

Configure the macOS system to issue or obtain public key certificates from an approved
service provider by obtaining the approved certificates from the appropriate authority
and install them to the System Keychain.

## 1.118 APPL-15-003007 The macOS system must require that passwords contain a minimum of one numeric character. (Automated)

Level: CAT II

Configure the macOS system to require that passwords contain a minimum of one
numeric character by installing the "com.apple.mobiledevice.passwordpolicy"
configuration profile.

## 1.119 APPL-15-003008 The macOS system must restrict maximum password lifetime to 60 days. (Automated)

Level: CAT II

Configure the macOS system to restrict maximum password lifetime to 60 days by
installing the "com.apple.mobiledevice.passwordpolicy" configuration profile.

## 1.120 APPL-15-003010 The macOS system must require a minimum password length of 14 characters. (Automated)

Level: CAT II

Configure the macOS system to enforce a 14-character password length by installing
the "com.apple.mobiledevice.passwordpolicy" configuration profile.

## 1.121 APPL-15-003011 The macOS system must require that passwords contain a minimum of one special character. (Automated)

Level: CAT II

Configure the macOS system to require that passwords contain a minimum of one
special character by installing the "com.apple.mobiledevice.passwordpolicy"
configuration profile.

## 1.122 APPL-15-003012 The macOS system must disable password hints. (Automated)

Level: CAT II

Configure the macOS system to disable password hints by installing the
"com.apple.loginwindow" configuration profile.

## 1.123 APPL-15-003013 The macOS system must enable firmware password. (Manual)

Level: CAT II

Configure the macOS system with a firmware password with the following command:

```text
/usr/sbin/firmwarepasswd -setpasswd
```

NOTE: If firmware password or passcode is forgotten, the only way to reset the
forgotten password is through a machine-specific binary generated and provided by
Apple. Users must schedule a support call and provide proof of purchase before the
firmware binary will be generated.

## 1.124 APPL-15-003014 The macOS system must remove password hints from user accounts. (Automated)

Level: CAT II

Configure the macOS system to remove password hints from user accounts with the
following command:

```text
for u in $(/usr/bin/dscl . -list /Users UniqueID | /usr/bin/awk '$2 > 500 {print $1}'); do
/usr/bin/dscl . -delete /Users/$u hint
done
```

## 1.125 APPL-15-003020 The macOS system must enforce smart card authentication. (Automated)

Level: CAT II

Configure the macOS system to enforce multifactor authentication by installing the
"com.apple.security.smartcard" configuration profile.
NOTE: To ensure continued access to the operating system, consult the supplemental
guidance provided with the STIG before applying the configuration profile.

## 1.126 APPL-15-003030 The macOS system must allow smart card authentication. (Automated)

Level: CAT II

Configure the macOS system to enforce multifactor authentication by installing the
"com.apple.security.smartcard" configuration profile.
NOTE: To ensure continued access to the operating system, consult the supplemental
guidance provided with the STIG before applying the configuration profile.

## 1.127 APPL-15-003050 The macOS system must enforce multifactor authentication for login. (Automated)

Level: CAT II

Configure the macOS system to enforce multifactor authentication for login with the
following commands:

```text
/bin/cat > /etc/pam.d/login << LOGIN_END
# login: auth account password session
auth        sufficient    pam_smartcard.so
auth        optional      pam_krb5.so use_kcminit
auth        optional      pam_ntlm.so try_first_pass
auth        optional      pam_mount.so try_first_pass
auth        required      pam_opendirectory.so try_first_pass
auth        required      pam_deny.so
account     required      pam_nologin.so
account     required      pam_opendirectory.so
password    required      pam_opendirectory.so
session     required      pam_launchd.so
session     required      pam_uwtmp.so
session     optional      pam_mount.so
LOGIN_END
/bin/chmod 644 /etc/pam.d/login
/usr/sbin/chown root:wheel /etc/pam.d/login
```

## 1.128 APPL-15-003051 The macOS system must enforce multifactor authentication for the su command. (Automated)

Level: CAT II

Configure the macOS system to enforce multifactor authentication for the su command
with the following commands:

```text
/bin/cat > /etc/pam.d/su << SU_END
# su: auth account password session
auth        sufficient    pam_smartcard.so
auth        required      pam_rootok.so
auth        required      pam_group.so no_warn group=admin,wheel ruser root_only fail_safe
account     required      pam_permit.so
account     required      pam_opendirectory.so no_check_shell
password    required      pam_opendirectory.so
session     required      pam_launchd.so
SU_END
# Fix new file ownership and permissions
/bin/chmod 644 /etc/pam.d/su
/usr/sbin/chown root:wheel /etc/pam.d/su
```

## 1.129 APPL-15-003052 The macOS system must enforce multifactor authentication for privilege escalation through the sudo command. (Automated)

Level: CAT II

Configure the macOS system to enforce multifactor authentication for privilege
escalation through the sudo command with the following commands:

```text
/bin/cat > /etc/pam.d/sudo << SUDO_END
# sudo: auth account password session
auth        sufficient    pam_smartcard.so
auth        required      pam_opendirectory.so
auth        required      pam_deny.so
account     required      pam_permit.so
password    required      pam_deny.so
session     required      pam_permit.so
SUDO_END
/bin/chmod 444 /etc/pam.d/sudo
/usr/sbin/chown root:wheel /etc/pam.d/sudo
```

## 1.130 APPL-15-003060 The macOS system must require that passwords contain a minimum of one lowercase character and one uppercase character. (Automated)

Level: CAT II

Configure the macOS system to require at least one lowercase character and one
uppercase character in password complexity by installing the
"com.apple.mobiledevice.passwordpolicy" configuration profile.

## 1.131 APPL-15-003070 The macOS system must set minimum password lifetime to 24 hours. (Automated)

Level: CAT II

Configure the macOS system to set minimum password lifetime to 24 hours.
This setting may be enforced using local policy.
To set local policy to require a minimum password lifetime, edit the current password
policy to contain the following \<dict\> within the "policyCategoryPasswordContent":

```text
<dict> <key>policyContent</key> <string>policyAttributeLastPasswordChangeTime &lt; policyAttributeCurrentTime - (policyAttributeMinimumLifetimeHours * 60 * 60)</string> <key>policyIdentifier</key> <string>Minimum Password Lifetime</string> <key>policyParameters</key> <dict> <key>policyAttributeMinimumLifetimeHours</key> <integer>24</integer> </dict> </dict>
```

After saving the file and exiting to the command prompt, run the following command to
load the new policy file, substituting the path to the file in place of "$pwpolicy_file".

```text
/usr/bin/pwpolicy setaccountpolicies $pwpolicy_file
```

## 1.132 APPL-15-003080 The macOS system must disable accounts after 35 days of inactivity. (Automated)

Level: CAT II

Configure the macOS system to disable accounts after 35 days of inactivity with the
following command:
This setting may be enforced using local policy.
To set local policy to disable an inactive user after 35 days, edit the current password
policy to contain the following \<dict\> within the "policyCategoryAuthentication":

```text
<dict> <key>policyContent</key> <string>policyAttributeLastAuthenticationTime &gt; policyAttributeCurrentTime - (policyAttributeInactiveDays * 24 * 60 * 60)</string> <key>policyIdentifier</key> <string>Inactive Account</string> <key>policyParameters</key> <dict> <key>policyAttributeInactiveDays</key> <integer>35</integer> </dict> </dict>
```

After saving the file and exiting to the command prompt, run the following command to
load the new policy file, substituting the path to the file in place of "$pwpolicy_file".

```text
/usr/bin/pwpolicy setaccountpolicies $pwpolicy_file
```

## 1.133 APPL-15-004001 The macOS system must configure Apple System Log (ASL) files owned by root and group to wheel. (Automated)

Level: CAT II

Configure the macOS system with ASL files owned by root and group to wheel with the
following command:

```text
/usr/sbin/chown root:wheel $(/usr/bin/stat -f '%Su:%Sg:%N' $(/usr/bin/grep -e '^>' /etc/asl.conf /etc/asl/* | /usr/bin/awk '{ print $2 }') 2> /dev/null | /usr/bin/awk '!/^root:wheel:/{print $1}' | /usr/bin/awk -F":" '!/^root:wheel:/{print $3}')
```

## 1.134 APPL-15-004002 The macOS system must configure Apple System Log (ASL) files to mode 640 or less permissive. (Automated)

Level: CAT II

Configure the macOS system with ASL files to mode 640 with the following command:

```text
/bin/chmod 640 $(/usr/bin/stat -f '%A:%N' $(/usr/bin/grep -e '^>' /etc/asl.conf /etc/asl/* | /usr/bin/awk '{ print $2 }') 2> /dev/null | /usr/bin/awk -F":" '!/640/{print $2}')
```

## 1.135 APPL-15-004022 The macOS system must require users to reauthenticate for privilege escalation when using the "sudo" command. (Automated)

Level: CAT II

Configure the macOS system to require reauthentication when using "sudo" with the
following command:

```text
/usr/bin/find /etc/sudoers* -type f -exec sed -i '' '/timestamp_timeout/d' '{}' \;
/bin/echo "Defaults timestamp_timeout=0" >> /etc/sudoers.d/mscp
```

## 1.136 APPL-15-004030 The macOS system must configure system log files owned by root and group to wheel. (Automated)

Level: CAT II

Configure the macOS system with system log files owned by root and group to wheel
with the following command:

```text
/usr/sbin/chown root:wheel $(/usr/bin/stat -f '%Su:%Sg:%N' $(/usr/bin/grep -v '^#' /etc/newsyslog.conf | /usr/bin/awk '{ print $1 }') 2> /dev/null | /usr/bin/awk -F":" '!/^root:wheel:/{print $3}')
```

## 1.137 APPL-15-004040 The macOS system must configure system log files to mode 640 or less permissive. (Automated)

Level: CAT II

Configure the macOS system with system log files set to mode 640 or less permissive
with the following command:

```text
/bin/chmod 640 $(/usr/bin/stat -f '%A:%N' $(/usr/bin/grep -v '^#' /etc/newsyslog.conf | /usr/bin/awk '{ print $1 }') 2> /dev/null | /usr/bin/awk '!/640/{print $1}' | awk -F":" '!/640/{print $2}')
```

## 1.138 APPL-15-004050 The macOS system must configure install.log retention to 365. (Automated)

Level: CAT III

Configure the macOS system with install.log retention to 365 with the following
command:

```text
/usr/bin/sed -i '' "s/\* file \/var\/log\/install.log.*/\* file \/var\/log\/install.log format='\$\(\(Time\)\(JZ\)\) \$Host \$\(Sender\)\[\$\(PID\\)\]: \$Message' rotate=utc compress file_max=50M size_only ttl=365/g" /etc/asl/com.apple.install
```

NOTE: If multiple configuration files in /etc/asl are set to process the file
/var/log/install.log, these files must be manually removed.

## 1.139 APPL-15-004060 The macOS system must configure sudoers timestamp type. (Automated)

Level: CAT II

Configure the macOS system with sudoers timestamp type with the following command:

```text
/usr/bin/find /etc/sudoers* -type f -exec sed -i '' '/timestamp_type/d; /!tty_tickets/d' '{}' \;
```

## 1.140 APPL-15-005001 The macOS system must ensure System Integrity Protection is enabled. (Automated)

Level: CAT I

Configure the macOS system to enable System Integrity Protection by booting into
"Recovery" mode, launching "Terminal" from the "Utilities" menu, and running the
following command:

```text
/usr/bin/csrutil enable
```

## 1.141 APPL-15-005020 The macOS system must enforce FileVault. (Automated)

Level: CAT I

Refer to the FileVault supplemental to implement this rule. Configure the macOS
system to enforce FileVault by installing the "com.apple.MCX" configuration profile.

## 1.142 APPL-15-005050 The macOS system must enable macOS Application Firewall. (Automated)

Level: CAT II

Configure the macOS system to enable the Application Firewall by installing the
"com.apple.security.firewall" configuration profile.

## 1.143 APPL-15-005052 The macOS system must configure the login window to prompt for username and password. (Automated)

Level: CAT II

Configure the macOS system to prompt for username and password at the login
window by installing the "com.apple.loginwindow" configuration profile.

## 1.144 APPL-15-005054 The macOS system must disable the TouchID prompt during Setup Assistant. (Automated)

Level: CAT II

Configure the macOS system to disable the TouchID prompt during Setup Assistant by
installing the "com.apple.SetupAssistant.managed" configuration profile.

## 1.145 APPL-15-005055 The macOS system must disable the Screen Time prompt during Setup Assistant. (Automated)

Level: CAT II

Configure the macOS system to disable the Screen Time prompt during Setup Assistant
by installing the "com.apple.SetupAssistant.managed" configuration profile.

## 1.146 APPL-15-005056 The macOS system must disable Unlock with Apple Watch during Setup Assistant. (Automated)

Level: CAT II

Configure the macOS system to disable Unlock with Apple Watch during Setup
Assistant by installing the "com.apple.SetupAssistant.managed" configuration profile.

## 1.147 APPL-15-005058 The macOS system must disable Handoff. (Automated)

Level: CAT II

Configure the macOS system to disable Handoff by installing the
"com.apple.applicationaccess" configuration profile.

## 1.148 APPL-15-005060 The macOS system must disable proximity-based password sharing requests. (Automated)

Level: CAT II

Configure the macOS system to disable proximity-based password sharing requests by
installing the "com.apple.applicationaccess" configuration profile.

## 1.149 APPL-15-005061 The macOS system must disable Erase Content and Settings. (Automated)

Level: CAT II

Configure the macOS system to disable Erase Content and Settings by installing the
"com.apple.applicationaccess" configuration profile.

## 1.150 APPL-15-005070 The macOS system must enable Authenticated Root. (Automated)

Level: CAT II

Configure the macOS system to enable authenticated root with the following command:

```text
/usr/bin/csrutil authenticated-root enable
```

NOTE: To reenable "Authenticated Root", boot the affected system into "Recovery"
mode, launch "Terminal" from the "Utilities" menu, and run the command.

## 1.151 APPL-15-005080 The macOS system must prohibit user installation of software into /users/. (Automated)

Level: CAT II

Configure the macOS system to prohibit user installation of software into /users/ by
installing the "com.apple.applicationaccess.new" configuration profile.

## 1.152 APPL-15-005090 The macOS system must authorize USB devices before allowing connection. (Automated)

Level: CAT II

Configure the macOS system to authorize USB devices before allowing connection by
installing the "com.apple.applicationaccess" configuration profile.

## 1.153 APPL-15-005100 The macOS system must ensure Secure Boot level is set to "full". (Automated)

Level: CAT II

Configure the macOS system to ensure Secure Boot level is set to "full" by booting into
Recovery Mode and enabling Full Secure Boot.

## 1.154 APPL-15-005110 The macOS system must enforce enrollment in Mobile Device Management (MDM). (Automated)

Level: CAT II

Configure the macOS system by ensuring that the system is enrolled via UAMDM.

## 1.155 APPL-15-005120 The macOS system must enable Recovery Lock. (Automated)

Level: CAT II

Configure the macOS system with Recovery Lock with the SetRecoveryLock command.
This can be used to set a Recovery Lock password and must be from the MDM.

## 1.156 APPL-15-005130 The macOS system must enforce installation of XProtect Remediator and Gatekeeper updates automatically. (Automated)

Level: CAT II

Configure the macOS system to enforce installation of XProtect Remediator and
Gatekeeper updates automatically by installing the "com.apple.SoftwareUpdate"
configuration profile.

## 1.157 APPL-15-005140 The macOS system must disable Genmoji. (Automated)

Level: CAT II

Configure the macOS system to disable Genmoji by installing the
"com.apple.applicationaccess" configuration profile.

## 1.158 APPL-15-005150 The macOS system must disable Apple Intelligence Image Generation. (Automated)

Level: CAT II

Configure the macOS system to disable Apple Intelligence Image Generation by
installing the "com.apple.applicationaccess" configuration profile.

## 1.159 APPL-15-005160 The macOS system must disable Apple Intelligence Writing Tools. (Automated)

Level: CAT II

Configure the macOS system to disable Apple Intelligence Writing Tools by installing
the "com.apple.applicationaccess" configuration profile.

## 1.160 APPL-15-999999 The macOS system must install security-relevant software updates within 30 days unless the time period is directed by an authoritative source (e.g., IAVM, CTOs, DTMs, STIGs). (Manual)

Level: CAT II

Install the latest updates within 30 days unless the time period is directed by an
authoritative source (e.g., IAVM, CTOs, DTMs, STIGs).
