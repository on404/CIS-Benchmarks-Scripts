# Remediation steps - CIS Amazon Linux 2023 STIG Benchmark v1.0.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 AZLX-23-000100 Amazon Linux 2023 local disk partitions must implement cryptographic mechanisms to prevent unauthorized disclosure or modification of all information that requires at rest protection. (Manual)

Level: CAT I

Configure Amazon Linux 2023 to protect the confidentiality and integrity of all
information at rest.
Encrypting a partition in an already installed system is more difficult, because existing
partitions will need to be resized and changed.
To encrypt an entire partition, dedicate a partition for encryption in the partition layout.

## 1.2 AZLX-23-000110 Amazon Linux 2023 must ensure cryptographic verification of vendor software packages. (Manual)

Level: CAT II

Configure Amazon Linux 2023 to have the public key for verifying RPM packages to be
installed with the "system-release" package.
Install the system-release installation with the following command:

```text
$ sudo dnf install -y system-release
```

Ensure cryptographic verification of software packages is enabled by editing
/etc/dnf/dnf.conf and under '[main]' in the configuration file add:
gpgcheck=1

## 1.3 AZLX-23-000115 Amazon Linux 2023 must check the GPG signature of locally installed software packages before installation. (Automated)

Level: CAT I

Configure Amazon Linux 2023 to always check the GPG signature of local software
packages before installation.
Add or update the following line in the [main] section of the /etc/dnf/dnf.conf file:
localpkg_gpgcheck=1

## 1.4 AZLX-23-000120 Amazon Linux 2023 must check the GPG signature of software packages originating from external software repositories before installation. (Automated)

Level: CAT I

Configure Amazon Linux 2023 to always check the GPG signature of software
packages originating from external software repositories before installation.
Add or update the following line in the [main] section of the /etc/dnf/dnf.conf file:
gpgcheck=1

## 1.5 AZLX-23-000125 Amazon Linux 2023 must have GPG signature verification enabled for all software repositories. (Automated)

Level: CAT I

Configure Amazon Linux 2023 to verify the signature of packages from a repository
prior to installation by setting the following option in the
"/etc/yum.repos.d/[your_repo_name].repo" file:
gpgcheck=1

## 1.6 AZLX-23-000130 Amazon Linux 2023 must be a vendor-supported release. (Manual)

Level: CAT I

Configure Amazon Linux 2023 to be a vendor supported release.
Upgrade to a supported version of Amazon Linux 2023.

## 1.7 AZLX-23-000135 Amazon Linux 2023 systemd-journald service must be enabled. (Automated)

Level: CAT II

Configure Amazon Linux 2023 to enable the systemd-journald service with the following
command:

```text
$ sudo systemctl enable --now systemd-journald
```

## 1.8 AZLX-23-000200 Amazon Linux 2023 must restrict access to the kernel message buffer. (Automated)

Level: CAT II

Configure Amazon Linux 2023 to restrict access to the kernel message buffer.
Add or edit the following line in a system configuration file, in the "/etc/sysctl.d/"
directory:
kernel.dmesg_restrict = 1
Load settings from all system configuration files with the following command:

```text
$ sudo sysctl --system
```

## 1.9 AZLX-23-000205 Amazon Linux 2023 must prevent kernel profiling by nonprivileged users. (Automated)

Level: CAT II

Configure Amazon Linux 2023 to prevent kernel profiling by nonprivileged users.
Add or edit the following line in a system configuration file, in the "/etc/sysctl.d/"
directory:
kernel.perf_event_paranoid = 2
Load settings from all system configuration files with the following command:

```text
$ sudo sysctl --system
```

## 1.10 AZLX-23-000210 Amazon Linux 2023 must restrict exposed kernel pointer addresses access. (Automated)

Level: CAT II

Configure Amazon Linux 2023 to restrict exposed kernel pointer addresses access.
Add or edit the following line in a system configuration file in the "/etc/sysctl.d/"
directory:
kernel.kptr_restrict = 1
Reload settings from all system configuration files with the following command:

```text
$ sudo sysctl --system
```

## 1.11 AZLX-23-000215 Amazon Linux 2023 must disable access to network bpf system call from nonprivileged processes. (Automated)

Level: CAT II

Configure Amazon Linux 2023 to prevent privilege escalation through the kernel by
disabling access to the bpf syscall by adding the following line to a file, in the
"/etc/sysctl.d" directory:
kernel.unprivileged_bpf_disabled = 1
The system configuration files must be reloaded for the changes to take effect. To
reload the contents of the files, run the following command:

```text
$ sudo sysctl --system
```

## 1.12 AZLX-23-000220 Amazon Linux 2023 must restrict usage of ptrace to descendant processes. (Automated)

Level: CAT II

Configure Amazon Linux 2023 to restrict usage of ptrace to descendant processes by
adding the following line to a file, in the "/etc/sysctl.d" directory:
kernel.yama.ptrace_scope = 1
The system configuration files need to be reloaded for the changes to take effect. To
reload the contents of the files, run the following command:

```text
$ sudo sysctl --system
```

## 1.13 AZLX-23-000225 Amazon Linux 2023 must implement address space layout randomization (ASLR) to protect its memory from unauthorized code execution. (Automated)

Level: CAT II

Configure Amazon Linux 2023 to enable ASLR to enhance memory protection.
Enable ASLR by setting the kernel parameter with the following command: echo 2 |
sudo tee /proc/sys/kernel/randomize_va_space
Add or edit the following line in a system configuration file in the "/etc/sysctl.d/"
directory:
kernel.randomize_va_space = 2
Reload settings from all system configuration files with the following command:

```text
$ sudo sysctl --system
```

## 1.14 AZLX-23-000300 Amazon Linux 2023 must not have the vsftpd package installed. (Automated)

Level: CAT I

Configure Amazon Linux 2023 to not have the vsftpd package installed with the
following command:

```text
$ sudo dnf -y remove vsftpd
```

## 1.15 AZLX-23-000305 Amazon Linux 2023 must not have the sendmail package installed. (Automated)

Level: CAT II

Configure Amazon Linux 2023 to not have the sendmail package installed with the
following command:

```text
$ sudo dnf -y remove sendmail
```

## 1.16 AZLX-23-000310 Amazon Linux 2023 must not have the nfs-utils package installed. (Automated)

Level: CAT II

Configure Amazon Linux 2023 to not have the nfs-utils package installed with the
following command:

```text
$ sudo dnf -y remove nfs-utils
```

## 1.17 AZLX-23-000315 Amazon Linux 2023 must not have the telnet-server package installed. (Automated)

Level: CAT II

Configure Amazon Linux 2023 to not have the telnet-server package installed with the
following command:

```text
$ sudo dnf -y remove telnet-server
```

## 1.18 AZLX-23-000320 Amazon Linux 2023 must not have the gssproxy package installed. (Automated)

Level: CAT II

Configure Amazon Linux 2023 to not have the gssproxy package installed.
The gssproxy package can be removed with the following command:

```text
$ sudo dnf -y remove gssproxy
```

## 1.19 AZLX-23-001000 Amazon Linux 2023 must have the sudo package installed. (Automated)

Level: CAT II

Configure Amazon Linux 2023 to have the sudo package installed with the following
command:

```text
$ sudo dnf install -y sudo
```

## 1.20 AZLX-23-001005 Amazon Linux 2023 must not be configured to bypass password requirements for privilege escalation. (Automated)

Level: CAT II

Configure Amazon Linux 2023 to require users to supply a password for privilege
escalation.
Remove any occurrences of "pam_succeed_if " in the "/etc/pam.d/sudo" file.

## 1.21 AZLX-23-001010 Amazon Linux 2023 must require reauthentication when using the "sudo" command. (Automated)

Level: CAT II

Configure Amazon Linux 2023 to reauthenticate "sudo" commands after the specified
timeout:
Add the following line to "/etc/sudoers" or a file in "/etc/sudoers.d":
Defaults timestamp_timeout=0

## 1.22 AZLX-23-001015 Amazon Linux 2023 must require users to reauthenticate for privilege escalation. (Automated)

Level: CAT II

Configure Amazon Linux 2023 to not allow users to execute privileged actions without
authenticating.
Remove any occurrence of "!authenticate" found in "/etc/sudoers" file or files in the
"/etc/sudoers.d" directory.

```text
$ sudo sed -i '/\!authenticate/ s/^/# /g' /etc/sudoers /etc/sudoers.d/*
```

## 1.23 AZLX-23-001020 Amazon Linux 2023 must require users to provide a password for privilege escalation. (Automated)

Level: CAT II

Configure Amazon Linux 2023 to not allow users to execute privileged actions without
authenticating with a password.
Remove any occurrence of "NOPASSWD" found in "/etc/sudoers" file or files in the
"/etc/sudoers.d" directory.

```text
$ sudo sed -i '/NOPASSWD/ s/^/# /g' /etc/sudoers /etc/sudoers.d/*
```

## 1.24 AZLX-23-001025 Amazon Linux 2023 must have the audit package installed. (Automated)

Level: CAT II

Configure Amazon Linux 2023 so that the audit service to produce audit records
containing the information needed to establish when (date and time) an event occurred.
Install the audit service (if the audit service is not already installed) with the following
command:

```text
$ sudo dnf install -y audit
```

## 1.25 AZLX-23-001030 Amazon Linux 2023 must produce audit records containing information to establish what type of events occurred. (Automated)

Level: CAT II

Configure Amazon Linux 2023 so that the audit service to produce audit records
containing the information needed to establish when an event occurred with the
following commands:

```text
$ sudo systemctl enable auditd.service
$ sudo systemctl start auditd.service
```

## 1.26 AZLX-23-001035 Amazon Linux 2023 audispd-plugins package must be installed. (Automated)

Level: CAT II

Configure Amazon Linux 2023 to have the audispd-plugins package installed.
Install the audispd-plugins package with the following command:

```text
$ sudo dnf install -y audispd-plugins
```

## 1.27 AZLX-23-001040 Amazon Linux 2023 must have the rsyslog package installed. (Automated)

Level: CAT II

Configure Amazon Linux 2023 to monitor all remote access methods by installing
rsyslog with the following command:

```text
$ sudo dnf install -y rsyslog
```

Enable the log service with the following command:

```text
$ sudo systemctl enable --now rsyslog
```

## 1.28 AZLX-23-001045 Amazon Linux 2023 must monitor remote access methods. (Automated)

Level: CAT II

Configure Amazon Linux 2023 to monitor all remote access methods by installing
rsyslog with the following command:

```text
$ sudo yum install rsyslog
```

Then add or update the following lines to the "/etc/rsyslog.conf" file:
auth.;authpriv.;daemon.* /var/log/secure
The "rsyslog" service must be restarted for the changes to take effect. To restart the
"rsyslog" service, run the following command:

```text
$ sudo systemctl restart rsyslog.service
```

## 1.29 AZLX-23-001050 Amazon Linux 2023 must have the chrony package installed. (Automated)

Level: CAT II

Configure Amazon Linux 2023 to have the chrony package installed.
The chrony package can be installed with the following command:

```text
$ sudo dnf install -y chrony
```

## 1.30 AZLX-23-001055 Amazon Linux 2023 chronyd service must be enabled. (Automated)

Level: CAT II

Configure Amazon Linux 2023 to have the chronyd service set to active with the
following command:

```text
$ sudo systemctl enable --now chronyd
```

## 1.31 AZLX-23-001060 Amazon Linux 2023 must have the Advanced Intrusion Detection Environment (AIDE) package installed. (Automated)

Level: CAT II

Configure Amazon Linux 2023 to have the AIDE package installed.
Install AIDE with the following commands:
Install AIDE:

```text
$ sudo dnf install -y aide
```

Initialize AIDE:

```text
$ sudo /usr/sbin/aide --init
```

sudo mv /var/lib/aide/aide.db.new.gz /var/lib/aide/aide.db.gz
Perform a manual check:

```text
$ sudo /usr/sbin/aide --check
```

Example output:
2023-06-05 10:16:08 -0600 (AIDE 0.16) AIDE found NO differences between database
and filesystem. Looks okay!!

## 1.32 AZLX-23-001065 Amazon Linux 2023 must routinely check the baseline configuration for unauthorized changes and notify the system administrator when anomalies in the operation of any security functions are discovered. (Automated)

Level: CAT II

Configure Amazon Linux 2023 so that the file integrity tool runs automatically on the
system at least weekly and notifies designated personnel if baseline configurations are
changed in an unauthorized manner. The AIDE tool can be configured to email
designated personnel with the use of the cron system.
The following example output is generic. It will set cron to run AIDE daily and to send
email at the completion of the analysis.

```text
$ sudo more /etc/cron.daily/aide
```

#!/bin/bash /usr/sbin/aide --check | /bin/mail -s "$HOSTNAME - Daily aide integrity
check run" root@sysname.mil

## 1.33 AZLX-23-001070 Amazon Linux 2023 must use cryptographic mechanisms to protect the integrity of audit tools. (Automated)

Level: CAT II

Configure Amazon Linux 2023 to protect the integrity of the AIDE audit tools.
Add or update the following lines to "/etc/aide.conf", to protect the integrity of the audit
tools.
/usr/sbin/auditctl p+i+n+u+g+s+b+acl+xattrs+sha512 /usr/sbin/auditd
p+i+n+u+g+s+b+acl+xattrs+sha512 /usr/sbin/ausearch
p+i+n+u+g+s+b+acl+xattrs+sha512 /usr/sbin/aureport
p+i+n+u+g+s+b+acl+xattrs+sha512 /usr/sbin/autrace
p+i+n+u+g+s+b+acl+xattrs+sha512 /usr/sbin/augenrules
p+i+n+u+g+s+b+acl+xattrs+sha512

## 1.34 AZLX-23-001075 Amazon Linux 2023 must have the firewalld package installed. (Automated)

Level: CAT II

Configure Amazon Linux 2023 to have the firewalld package installed with the following
command:

```text
$ sudo dnf install -y firewalld
```

## 1.35 AZLX-23-001080 Amazon Linux 2023 must have the firewalld servicew active. (Automated)

Level: CAT II

Configure Amazon Linux 2023 to enable the firewalld service with the following
command:

```text
$ sudo systemctl enable --now firewalld
```

## 1.36 AZLX-23-001085 Amazon Linux 2023 must be configured to disable nonessential capabilities. (Manual)

Level: CAT II

Configure Amazon Linux 2023 to allow approved settings and/or running services to
comply with the PPSM CLSA for the site or program and the PPSM CAL.
To open a port for a service, configure firewalld using the following command:

```text
$ sudo firewall-cmd --permanent --add-port=port_number/tcp
```

or

```text
$ sudo firewall-cmd --permanent --add-service=service_name
```

## 1.37 AZLX-23-001090 Amazon Linux 2023 must manage excess capacity, bandwidth, or other redundancy to limit the effects of information flooding types of denial-of-service (DoS) attacks. (Automated)

Level: CAT II

Configure Amazon Linux 2023 to manage excess capacity, bandwidth, or other
redundancy to limit the effects of information flooding types of DoS attacks.
Configure "nftables" to be the default "firewallbackend" for "firewalld" by adding or
editing the following line in "etc/firewalld/firewalld.conf":
FirewallBackend=nftables
Establish rate-limiting rules based on organization-defined types of DoS attacks on
impacted network interfaces.

## 1.38 AZLX-23-001095 Amazon Linux 2023 must have the s-nail package installed. (Automated)

Level: CAT II

Configure Amazon Linux 2023 to have the s-nail package installed with the following
command:

```text
$ sudo dnf install -y s-nail
```

## 1.39 AZLX-23-001105 Amazon Linux 2023 must have the libreswan package installed. (Automated)

Level: CAT II

Configure Amazon Linux 2023 to have the libreswan package installed with the
following command:

```text
$ sudo dnf install -y libreswan
```

## 1.40 AZLX-23-001110 Amazon Linux 2023 must have the policycoreutils package installed. (Automated)

Level: CAT II

Configure Amazon Linux 2023 to have the policycoreutils package installed with the
following command:

```text
$ sudo dnf install -y policycoreutils
```

## 1.41 AZLX-23-001115 Amazon Linux 2023 must have the pcsc-lite package installed. (Automated)

Level: CAT II

Configure Amazon Linux 2023 to have the pcsc-lite package installed with the following
command:

```text
$ sudo dnf install -y pcsc-lite
```

## 1.42 AZLX-23-001120 Amazon Linux 2023 must have the packages required for encrypting off-loaded audit logs installed. (Automated)

Level: CAT II

Configure Amazon Linux 2023 to have the rsyslog-openssl package installed with the
following command:

```text
$ sudo dnf install -y rsyslog-openssl
```

## 1.43 AZLX-23-001125 Amazon Linux 2023 must have the opensc package installed. (Automated)

Level: CAT II

Configure Amazon Linux 2023 to have the opensc package installed with the following
command:

```text
$ sudo dnf install -y opensc
```

## 1.44 AZLX-23-001130 Amazon Linux 2023 must have the openssl-pkcs11 package installed. (Automated)

Level: CAT II

Configure Amazon Linux 2023 to have the openssl-pkcs11 package installed with the
following command:

```text
$ sudo dnf install -y openssl-pkcs11
```

## 1.45 AZLX-23-001180 Amazon Linux 2023 must have SSH installed. (Automated)

Level: CAT I

Configure Amazon Linux 2023 to have the openssh-server package installed with the
following command:

```text
$ sudo dnf install -y openssh-server
```

## 1.46 AZLX-23-001185 Amazon Linux 2023 must implement SSH to protect the confidentiality and integrity of transmitted and received information, as well as information during preparation for transmission. (Automated)

Level: CAT I

Configure Amazon Linux 2023 to enable the sshd service run the following command:

```text
$ sudo systemctl enable --now sshd
```

## 1.47 AZLX-23-001195 Amazon Linux 2023 must have the crypto-policies package installed. (Automated)

Level: CAT II

Configure Amazon Linux 2023 to have the crypto-policies package installed with the
following command:

```text
$ sudo dnf install -y crypto-policies
```

## 1.48 AZLX-23-001200 Amazon Linux 2023 SSH server must be configured to use systemwide crypto policies. (Automated)

Level: CAT II

Configure Amazon Linux 2023 so that the SSH daemon uses systemwide crypto
policies by running the following commands:

```text
$ sudo dnf reinstall -y openssh-server
```

## 1.49 AZLX-23-001205 Amazon Linux 2023 server must be configured to use only DOD-approved encryption ciphers employing FIPS 140-2/140-3 validated cryptographic hash algorithms to protect the confidentiality of SSH server connections. (Automated)

Level: CAT II

Configure Amazon Linux 2023 so that the SSH server uses only ciphers employing
FIPS 140-2/140-3 approved algorithms.
Reinstall crypto-policies with the following command:

```text
$ sudo dnf -y reinstall crypto-policies
```

Set the crypto-policy to FIPS with the following command:

```text
$ sudo update-crypto-policies --set FIPS
```

Setting system policy to FIPS
Note: Systemwide crypto policies are applied on application startup. It is recommended
to restart the system for the change of policies to fully take place.

## 1.50 AZLX-23-001210 Amazon Linux 2023 SSH server must be configured to use only Message Authentication Codes (MACs) employing FIPS 140-2/140-3 validated cryptographic hash algorithms to protect the confidentiality of SSH server connections. (Automated)

Level: CAT II

Configure Amazon Linux 2023 so that the SSH server uses only MACs employing FIPS
140-2/140-3 approved algorithms.
Reinstall crypto-policies with the following command:

```text
$ sudo dnf -y reinstall crypto-policies
```

Set the crypto-policy to FIPS with the following command:

```text
$ sudo update-crypto-policies --set FIPS
```

Setting system policy to FIPS
Note: Systemwide crypto policies are applied on application startup. It is recommended
to restart the system for the change of policies to fully take place.

## 1.51 AZLX-23-001215 Amazon Linux 2023 SSH daemon must not allow Generic Security Service Application Program Interface (GSSAPI) authentication. (Automated)

Level: CAT II

Configure Amazon Linux 2023 so that the SSH daemon does not allow GSSAPI
authentication.
Add or uncomment the following line to "/etc/ssh/sshd_config" or to a file in
"/etc/ssh/sshd_config.d" and set the value to "no":
GSSAPIAuthentication no
The SSH service must be restarted for changes to take effect:

```text
$ sudo systemctl restart sshd.service
```

## 1.52 AZLX-23-001220 Amazon Linux 2023 SSH daemon must not allow Kerberos authentication. (Automated)

Level: CAT II

Configure Amazon Linux 2023 so that the SSH daemon does not allow Kerberos
authentication.
Add the following line in "/etc/ssh/sshd_config" or to a file in "/etc/ssh/sshd_config.d" or
uncomment the line and set the value to "no":
KerberosAuthentication no
The SSH service must be restarted for changes to take effect:

```text
$ sudo systemctl restart sshd.service
```

## 1.53 AZLX-23-001225 Amazon Linux 2023 must force a frequent session key renegotiation for SSH connections to the server. (Automated)

Level: CAT I

Configure Amazon Linux 2023 to force a frequent session key renegotiation for SSH
connections to the server by adding or modifying the following line in the
"/etc/ssh/sshd_config" file or in a file in "/etc/ssh/sshd_config.d":
RekeyLimit 1G 1h
Restart the SSH daemon for the settings to take effect.

```text
$ sudo systemctl restart sshd.service
```

## 1.54 AZLX-23-001230 Amazon Linux 2023 SSHD must accept public key authentication. (Automated)

Level: CAT II

Configure Amazon Linux 2023 to use public key authentication for SSHD by adding or
modifying the following line in "/etc/ssh/sshd_config" or in a file in
"/etc/ssh/sshd_config.d".
PubkeyAuthentication yes
Restart the SSH daemon for the settings to take effect:

```text
$ sudo systemctl restart sshd.service
```

## 1.55 AZLX-23-001235 Amazon Linux 2023 SSHD must not allow blank passwords. (Automated)

Level: CAT II

Configure Amazon Linux 2023 to prevent SSH users from logging on with blank
passwords.
Edit the following line in "etc/ssh/sshd_config" or in a file in "/etc/ssh/sshd_config.d":
PermitEmptyPasswords no
Restart the SSH daemon for the settings to take effect:

```text
$ sudo systemctl restart sshd.service
```

## 1.56 AZLX-23-001240 Amazon Linux 2023 must not permit direct logons to the root account using remote access via SSH. (Automated)

Level: CAT II

Configure Amazon Linux 2023 to prevent SSH users from logging on directly as root
add or modify the following line in "/etc/ssh/sshd_config" or in a file in
"/etc/ssh/sshd_config.d".
PermitRootLogin no
Restart the SSH daemon for the settings to take effect:

```text
$ sudo systemctl restart sshd.service
```

## 1.57 AZLX-23-001245 Amazon Linux 2023 must be configured so that all network connections associated with SSH traffic are terminated after 10 minutes of becoming unresponsive. (Automated)

Level: CAT II

Configure Amazon Linux 2023 SSH server to terminate a user session automatically
after the SSH client has been unresponsive for 10 minutes.
Note: This setting must be applied in conjunction with "ClientAliveCountMax 1" to
function correctly.
Modify or append the following lines in the "/etc/ssh/sshd_config" or a dropfile in
"/etc/ssh/sshd_config.d" file:
ClientAliveInterval 600
For the changes to take effect, the SSH daemon must be restarted.

```text
$ sudo systemctl restart sshd.service
```

## 1.58 AZLX-23-001250 Amazon Linux 2023 must be configured so that all network connections associated with SSH traffic terminate after becoming unresponsive. (Automated)

Level: CAT II

Configure Amazon Linux 2023 SSHD to terminate a user session automatically after the
SSH client has become unresponsive.
Note: This setting must be applied in conjunction with AZLX-23-000820 to function
correctly.
Modify or append the following lines in the "/etc/ssh/sshd_config" file or a dropfile in
"/etc/ssh/sshd_config.d":
ClientAliveCountMax 1
For the changes to take effect, the SSH daemon must be restarted.

```text
$ sudo systemctl restart sshd.service
```

## 1.59 AZLX-23-001255 Amazon Linux 2023 must enable the Pluggable Authentication Module (PAM) interface for SSHD. (Automated)

Level: CAT I

Configure Amazon Linux 2023 SSHD to use the UsePAM interface.
Add or modify the following line in "/etc/ssh/sshd_config":
UsePAM yes
Restart the SSH daemon for the settings to take effect:

```text
$ sudo systemctl restart sshd.service
```

## 1.60 AZLX-23-001260 Amazon Linux 2023 must implement DOD-approved encryption in the OpenSSL package. (Automated)

Level: CAT II

Configure Amazon Linux 2023 OpenSSL library to use the system wide cryptographic
policy.
Edit the "/etc/pki/tls/openssl.cnf" and add or modify the following line:
.include = /etc/crypto-policies/back-ends/opensslcnf.config

## 1.61 AZLX-23-001265 Amazon Linux 2023 must implement DOD-approved TLS encryption in the OpenSSL package. (Automated)

Level: CAT II

Configure Amazon Linux 2023 OpenSSL library to use only DOD-approved TLS
encryption by editing the following line in the "/etc/crypto-policies/back-
ends/opensslcnf.config" file:
TLS.MinProtocol = TLSv1.2 DTLS.MinProtocol = DTLSv1.2
A reboot is required for the changes to take effect.

## 1.62 AZLX-23-001270 Amazon Linux 2023 must implement a FIPS 140-2/140-3 compliant systemwide cryptographic policy. (Automated)

Level: CAT II

Configure Amazon Linux 2023 to use a FIPS 140-2/140-3 compliant systemwide
cryptographic policy.
Create subpolicies for enhancements to the systemwide crypto-policy with the following
commands:
Create or edit the SCOPES-AND-WILDCARDS policy module in a text editor and insert
options that modify the systemwide cryptographic policy as follows:

```text
$ sudo vi /etc/crypto-policies/policies/modules/SCOPES-AND-WILDCARDS.pmod
```

Add the following lines to the policy:
Disable CHACHA20-POLY1305 for the TLS protocol (OpenSSL, GnuTLS, NSS, and
OpenJDK)
cipher@TLS = -CHACHA20-POLY1305
Disable all CBC mode ciphers for the SSH protocol (libssh and OpenSSH)
cipher@SSH = -*-CBC
Create or edit the OPENSSH-SUBPOLICY module in a text editor and insert options
that modify the systemwide crypto-policy as follows:

```text
$ sudo vi /etc/crypto-policies/policies/modules/OPENSSH-SUBPOLICY.pmod
```

Add the following lines to the policy:
Define ciphers for OpenSSH
cipher@SSH=AES-256-GCM AES-128-GCM AES-256-CTR AES-128-CTR
Define MACs for OpenSSH
mac@SSH=HMAC-SHA2-512 HMAC-SHA2-256
Create or edit the REQUIRE.pmod file and add the following lines to include the
subpolicies in the FIPS configuration with the following command:

```text
$ sudo vi /etc/crypto-policies/policies/modules/REQUIRE.pmod
```

Add the following lines to REQUIRE.pmod: @OPENSSH-SUBPOLICY @SCOPES-
AND-WILDCARDS
Apply the policy enhancements to the FIPS systemwide cryptographic policy level with
the following command:

```text
$ sudo update-crypto-policies --set FIPS
```

Note: If additional subpolicies are being employed, they should be added to the
REQUIRE.pmod as well. REQUIRE.pmod is included in the systemwide crypto-policy
when it is set.
To make the cryptographic settings effective for already running services and
applications, restart the system:

```text
$ sudo reboot
```

## 1.63 AZLX-23-001275 Amazon Linux 2023 must implement DOD-approved encryption to protect the confidentiality of remote access sessions. (Automated)

Level: CAT I

Configure Amazon Linux 2023 SSH server to use only ciphers employing FIPS 140-
2/140-3 approved algorithms by updating the "/etc/crypto-policies/back-
ends/opensshserver.config" file with the following line:
Ciphers aes256-gcm@openssh.com,aes256-ctr,aes128-gcm@openssh.com,aes128-ctr
A reboot is required for the changes to take effect.

## 1.64 AZLX-23-001280 Amazon Linux 2023 must enable FIPS mode. (Automated)

Level: CAT I

Configure Amazon Linux 2023 to implement FIPS mode with the following commands:

```text
$ sudo fips-mode-setup --enable
```

Reboot the system for the changes to take effect.

## 1.65 AZLX-23-001285 Amazon Linux 2023 crypto policy must not be overridden. (Automated)

Level: CAT II

Configure Amazon Linux 2023 to correctly implement the systemwide cryptographic
policies by reinstalling the crypto-policies package contents.
Reinstall crypto-policies with the following command:

```text
$ sudo dnf -y reinstall crypto-policies
```

Set the crypto-policy to FIPS with the following command:

```text
$ sudo update-crypto-policies --set FIPS
```

Setting system policy to FIPS
Note: Systemwide crypto policies are applied on application startup. It is recommended
to restart the system for the change of policies to fully take place.

## 1.66 AZLX-23-001290 Amazon Linux 2023 must enable certificate-based smart card authentication. (Automated)

Level: CAT II

Configure Amazon Linux 2023 to have smart cards enabled in SSSD.
Edit the file "/etc/sssd/sssd.conf" or a configuration file in "/etc/sssd/conf.d" and add or
edit the following line:
pam_cert_auth = True

## 1.67 AZLX-23-001295 Amazon Linux 2023 must map the authenticated identity to the user or group account for PKI-based authentication. (Manual)

Level: CAT II

Configure Amazon Linux 2023 to map the authenticated identity to the user or group
account by adding or modifying the certmap section of the "/etc/sssd/sssd.conf file
based on the following example:
[certmap/testing.test/rule_name] matchrule =\<SAN\>.*EDIPI@mil maprule =
(userCertificate;binary={cert!bin}) domains = testing.test
The "sssd" service must be restarted for the changes to take effect. To restart the "sssd"
service, run the following command:

```text
$ sudo systemctl restart sssd.service
```

## 1.68 AZLX-23-001300 Amazon Linux 2023 must implement certificate status checking for multifactor authentication. (Automated)

Level: CAT II

Configure Amazon Linux 2023 to implement certificate status checking for multifactor
authentication.
Review the "/etc/sssd/conf.d/certificate_verification.conf" file to determine if the system
is configured to prevent OCSP or certificate verification.
Add the following line to the "/etc/sssd/conf.d/certificate_verification.conf" file:
certificate_verification = ocsp_dgst=sha512
Set the correct ownership and permissions on the
"/etc/sssd/conf.d/certificate_verification.conf" file by running these commands:

```text
$ sudo chown root:root "/etc/sssd/conf.d/certificate_verification.conf"
$ sudo chmod 600 "/etc/sssd/conf.d/certificate_verification.conf"
```

The "sssd" service must be restarted for the changes to take effect. To restart the "sssd"
service, run the following command:

```text
$ sudo systemctl restart sssd.service
```

## 1.69 AZLX-23-001305 Amazon Linux 2023 must prohibit the use of cached authenticators after one day. (Automated)

Level: CAT II

Configure Amazon Linux 2023 SSSD service to prohibit the use of cached
authentications after one day.
Add or change the following line in "/etc/sssd/sssd.conf" just below the line [pam]:
offline_credentials_expiration = 1

## 1.70 AZLX-23-001310 Amazon Linux 2023, for PKI-based authentication, must validate certificates by constructing a certification path (which includes status information) to an accepted trust anchor. (Manual)

Level: CAT II

Configure Amazon Linux 2023 to have valid certificates by using AWS Certificate
Manager (ACM) or another certificate manager to manage SSL/TLS certificates.
In the AWS Management Console, request or import the necessary SSL/TLS
certificates into ACM.
ACM will handle the certificate lifecycle management, including validation and trust
chain establishment.

## 1.71 AZLX-23-001315 Amazon Linux 2023, for PKI-based authentication, must enforce authorized access to the corresponding private key. (Manual)

Level: CAT II

Configure Amazon Linux 2023 SSH private key files to have a passcode.
Create a new private and public key pair that utilizes a passcode with the following
command:

```text
$ sudo ssh-keygen -n [passphrase]
```

## 1.72 AZLX-23-002000 Amazon Linux 2023 must display the Standard Mandatory DOD Notice and Consent Banner before granting local or remote access to the system. (Manual)

Level: CAT II

Configure Amazon Linux 2023 to display the Standard Mandatory DOD Notice and
Consent Banner before granting access to the system via the ssh.
Edit the "/etc/issue" file to replace the default text with the Standard Mandatory DOD
Notice and Consent Banner. The DOD-required text is:
"You are accessing a U.S. Government (USG) Information System (IS) that is provided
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
USG interests -- not for your personal benefit or privacy.
-Notwithstanding the above, using this IS does not constitute consent to PM, LE or CI
investigative searching or monitoring of the content of privileged communications, or
work product, related to personal representation or services by attorneys,
psychotherapists, or clergy, and their assistants. Such communications and work
product are private and confidential. See User Agreement for details."

## 1.73 AZLX-23-002005 Amazon Linux 2023 must display the Standard Mandatory DOD Notice and Consent Banner before granting local or remote access to the system via a SSH logon. (Automated)

Level: CAT II

Configure Amazon Linux 2023 to display the Standard Mandatory DOD Notice and
Consent Banner before granting access to the system via ssh.
Edit the "etc/ssh/sshd_config" file or a file in "/etc/ssh/sshd_config.d" to uncomment the
banner keyword and configure it to point to a file that will contain the logon banner (this
file may be named differently or be in a different location if using a version of SSH that
is provided by a third-party vendor).
An example configuration line is:
Banner /etc/issue

## 1.74 AZLX-23-002015 Amazon Linux 2023 must allocate audit record storage capacity to store at least one week's worth of audit records, when audit records are not immediately sent to a central audit record storage facility. (Manual)

Level: CAT II

Configure Amazon Linux 2023 to provide adequate storage for at least one-week of
audit logs when audit records are not immediately sent to a central audit record storage
facility.
If the storage partition is not large enough for at least one week of audit logs, then
either:
1. Resize the partition to ensure there is enough storage capacity.
2. Create a new partition for the audit logs.

## 1.75 AZLX-23-002020 Amazon Linux 2023 must use a separate file system for the system audit data path. (Automated)

Level: CAT III

Configure Amazon Linux 2023 to have a separate file system/partition for the system
audit data path.
Migrate the system audit data path onto a separate partition.

## 1.76 AZLX-23-002025 Amazon Linux 2023 must label all off-loaded audit logs before sending them to the central log server. (Automated)

Level: CAT II

Configure Amazon Linux 2023 to be configured so that the Audit Daemon labels all off-
loaded audit logs.
Edit the /etc/audit/auditd.conf file and add or update the "name_format" option:
name_format = hostname
The audit daemon must be restarted for changes to take effect.

## 1.77 AZLX-23-002030 Amazon Linux 2023 must take appropriate action when the internal event queue is full. (Automated)

Level: CAT II

Configure Amazon Linux 2023 so that the audit system takes an appropriate action
when the internal event queue is full.
Edit the /etc/audit/auditd.conf file and add or update the "overflow_action" option:
overflow_action = syslog
The audit daemon must be restarted for changes to take effect.

## 1.78 AZLX-23-002035 Amazon Linux 2023 must take action when allocated audit record storage volume reaches 75 percent of the repository maximum audit record storage capacity. (Automated)

Level: CAT II

Configure Amazon Linux 2023 to take action when the audit log storage volume
reaches 75 percent of the maximum storage capacity.
Edit /etc/audit/auditd.conf and ensure the parameter "space_left = 25" is configured.

## 1.79 AZLX-23-002040 Amazon Linux 2023 must notify the system administrator (SA) and information system security officer (ISSO) (at a minimum) when allocated audit record storage volume 75 percent utilization. (Automated)

Level: CAT II

Configure Amazon Linux 2023 to initiate an action to notify the SA and ISSO (at a
minimum) when allocated audit record storage volume reaches 75 percent of the
repository maximum audit record storage capacity by adding/modifying the following line
in the /etc/audit/auditd.conf file.
space_left_action = email

## 1.80 AZLX-23-002045 Amazon Linux 2023 must take action when allocated audit record storage volume reaches 95 percent of the audit record storage capacity. (Automated)

Level: CAT II

Configure Amazon Linux 2023 to initiate an action when allocated audit record storage
volume reaches 95 percent of the repository maximum audit record storage capacity by
adding/modifying the following line in the /etc/audit/auditd.conf file.
admin_space_left = 5%

## 1.81 AZLX-23-002050 Amazon Linux 2023 must take action when allocated audit record storage volume reaches 95 percent of the repository maximum audit record storage capacity. (Automated)

Level: CAT II

Configure Amazon Linux 2023 so that the auditd service takes action in the event of
allocated audit record storage volume reaching 95 percent of the repository maximum
audit record storage capacity.
Edit the following line in "/etc/audit/auditd.conf" to ensure that the system is forced into
single user mode in the event the audit record storage volume is about to reach
maximum capacity:
admin_space_left_action = single
The audit daemon must be restarted for changes to take effect.

## 1.82 AZLX-23-002055 Amazon Linux 2023 must immediately notify the system administrator (SA) and information system security officer (ISSO), at a minimum, of an audit processing failure event. (Automated)

Level: CAT II

Configure Amazon Linux 2023 to that the auditd service notifies the SA and ISSO in the
event of an audit processing failure.
Edit the following line in "/etc/audit/auditd.conf" to ensure that administrators are notified
via email for those situations:
action_mail_acct = root
The audit daemon must be restarted for changes to take effect.

## 1.83 AZLX-23-002060 Amazon Linux 2023 must be configured to off-load audit records onto a different system from the system being audited via syslog. (Automated)

Level: CAT II

Configure Amazon Linux 2023 to use the audisp-remote syslog service.
Edit the /etc/audit/plugins.d/syslog.conf file and add or update the "active" option:
active = yes
The audit daemon must be restarted for changes to take effect.

## 1.84 AZLX-23-002065 Amazon Linux 2023 must authenticate the remote logging server for off-loading audit logs via rsyslog. (Automated)

Level: CAT II

Configure Amazon Linux 2023 to authenticate the remote logging server for off-loading
audit logs by setting the following option in "/etc/rsyslog.conf" or
"/etc/rsyslog.d/[customfile].conf":
$ActionSendStreamDriverAuthMode x509/name

## 1.85 AZLX-23-002070 Amazon Linux 2023 must encrypt the transfer of audit records off-loaded onto a different system or media from the system being audited via rsyslog. (Automated)

Level: CAT II

Configure Amazon Linux 2023 to encrypt off-loaded audit records via rsyslog by setting
the following options in "/etc/rsyslog.conf" or "/etc/rsyslog.d/[customfile].conf":
$ActionSendStreamDriverMode 1

## 1.86 AZLX-23-002075 Amazon Linux 2023 must encrypt via the gtls driver the transfer of audit records off-loaded onto a different system or media from the system being audited via rsyslog. (Automated)

Level: CAT II

Configure Amazon Linux 2023 to use the ossl driver to encrypt offloaded audit records
by setting the following options in "/etc/rsyslog.conf" or "/etc/rsyslog.d/[customfile].conf":
$DefaultNetstreamDriver ossl

## 1.87 AZLX-23-002080 Amazon Linux 2023 must be configured to off-load audit records onto a different system from the system being audited via syslog. (Manual)

Level: CAT III

Configure Amazon Linux 2023 to off-load audit records onto a different system or media
from the system being audited.
If using systemd-journal-upload: Edit "/etc/systemd/journal-upload.conf" with the
appropriate configuration:
[Upload] URL=https://[server.domain]:[port]

## 1.88 AZLX-23-002085 Amazon Linux 2023 must generate audit records for all account creations, modifications, disabling, and termination events that affect /etc/sudoers. (Automated)

Level: CAT II

Configure Amazon Linux 2023 to generate audit records for all account creations,
modifications, disabling, and termination events that affect "/etc/sudoers".
Add or update the following file system rule to "/etc/audit/rules.d/audit.rules":
-w /etc/sudoers -p wa -k identity
To load the rules to the kernel immediately, use the following command:

```text
$ sudo augenrules --load
```

## 1.89 AZLX-23-002090 Amazon Linux 2023 must generate audit records for all account creations, modifications, disabling, and termination events that affect /etc/sudoers.d/ directory. (Automated)

Level: CAT II

Configure Amazon Linux 2023 to generate audit records for all account creations,
modifications, disabling, and termination events that affect "/etc/sudoers.d/".
Add or update the following file system rule to "/etc/audit/rules.d/audit.rules":
-w /etc/sudoers.d/ -p wa -k identity
To load the rules to the kernel immediately, use the following command:

```text
$ sudo augenrules --load
```

## 1.90 AZLX-23-002095 Amazon Linux 2023 must generate audit records for all account creations, modifications, disabling, and termination events that affect /etc/group. (Automated)

Level: CAT II

Configure Amazon Linux 2023 to generate audit records for all account creations,
modifications, disabling, and termination events that affect "/etc/group".
Add or update the following file system rule to "/etc/audit/rules.d/audit.rules":
-w /etc/group -p wa -k identity
To load the rules to the kernel immediately, use the following command:

```text
$ sudo augenrules --load
```

## 1.91 AZLX-23-002100 Amazon Linux 2023 must generate audit records for all account creations, modifications, disabling, and termination events that affect /etc/gshadow. (Automated)

Level: CAT II

Configure Amazon Linux 2023 to generate audit records for all account creations,
modifications, disabling, and termination events that affect "/etc/gshadow".
Add or update the following file system rule to "/etc/audit/rules.d/audit.rules":
-w /etc/gshadow -p wa -k identity
To load the rules to the kernel immediately, use the following command:

```text
$ sudo augenrules --load
```

## 1.92 AZLX-23-002105 Amazon Linux 2023 must generate audit records for all account creations, modifications, disabling, and termination events that affect /etc/opasswd. (Automated)

Level: CAT II

Configure Amazon Linux 2023 to generate audit records for all account creations,
modifications, disabling, and termination events that affect "/etc/security/opasswd".
Add or update the following file system rule to "/etc/audit/rules.d/audit.rules":
-w /etc/security/opasswd -p wa -k identity
To load the rules to the kernel immediately, use the following command:

```text
$ sudo augenrules --load
```

## 1.93 AZLX-23-002110 Amazon Linux 2023 must audit uses of the "execve" system call. (Automated)

Level: CAT II

Configure Amazon Linux 2023 to audit the execution of the "execve" system call.
Add or update the following file system rules to "/etc/audit/rules.d/audit.rules":
-a always,exit -F arch=b64 -S execve -C uid!=euid -F euid=0 -k execpriv
-a always,exit -F arch=b64 -S execve -C gid!=egid -F egid=0 -k execpriv
To load the rules to the kernel immediately, use the following command:

```text
$ sudo augenrules --load
```

## 1.94 AZLX-23-002115 Amazon Linux 2023 must audit all uses of the chmod, fchmod, and fchmodat system calls. (Automated)

Level: CAT II

Configure Amazon Linux 2023 to generate audit records upon successful/unsuccessful
attempts to use the "chmod", "fchmod", and "fchmodat" syscalls.
Add or update the following rule in "/etc/audit/rules.d/audit.rules":
-a always,exit -F arch=b64 -S chmod,fchmod,fchmodat -F auid\>=1000 -F auid!=unset -k
perm_mod
To load the rule to the kernel immediately, use the following command:

```text
$ sudo augenrules --load
```

## 1.95 AZLX-23-002120 Amazon Linux 2023 must audit all uses of the chown, fchown, fchownat, and lchown system calls. (Automated)

Level: CAT II

Configure Amazon Linux 2023 to generate audit records upon successful/unsuccessful
attempts to use the "chown", "fchown", "fchownat", and "lchown" system calls.
Add or update the following rule in "/etc/audit/rules.d/audit.rules":
-a always,exit -F arch=b64 -S chown,fchown,fchownat,lchown -F auid\>=1000 -F
auid!=unset -k perm_mod
To load the rule to the kernel immediately, use the following command:

```text
$ sudo augenrules --load
```

## 1.96 AZLX-23-002125 Amazon Linux 2023 must audit all uses of the setxattr, fsetxattr, lsetxattr, removexattr, fremovexattr, and lremovexattr system calls. (Automated)

Level: CAT II

Configure Amazon Linux 2023 to audit the execution of the "setxattr", "fsetxattr",
"lsetxattr", "removexattr", "fremovexattr", and "lremovexattr" system calls by adding or
updating the following lines to "/etc/audit/rules.d/audit.rules":
-a always,exit -F arch=b64 -S
setxattr,fsetxattr,lsetxattr,removexattr,fremovexattr,lremovexattr -F auid\>=1000 -F
auid!=unset -k perm_mod
-a always,exit -F arch=b64 -S
setxattr,fsetxattr,lsetxattr,removexattr,fremovexattr,lremovexattr -F auid=0 -k perm_mod
To load the rules to the kernel immediately, use the following command:

```text
$ sudo augenrules --load
```

## 1.97 AZLX-23-002130 Amazon Linux 2023 must audit all uses of the truncate, ftruncate, creat, open, openat, and open_by_handle_at system calls. (Automated)

Level: CAT II

Configure Amazon Linux 2023 to generate an audit event for any
successful/unsuccessful use of the "truncate", "ftruncate", "creat", "open", "openat", and
"open_by_handle_at" system calls by adding or updating the following rules in the
"/etc/audit/rules.d/audit.rules" file:
-a always,exit -F arch=b64 -S truncate,ftruncate,creat,open,openat,open_by_handle_at
-F exit=-EPERM -F auid\>=1000 -F auid!=unset -k perm_access
-a always,exit -F arch=b64 -S truncate,ftruncate,creat,open,openat,open_by_handle_at
-F exit=-EACCES -F auid\>=1000 -F auid!=unset -k perm_access
To load the rules to the kernel immediately, use the following command:

```text
$ sudo augenrules --load
```

## 1.98 AZLX-23-002135 Amazon Linux 2023 must audit all uses of the init_module and finit_module system calls. (Automated)

Level: CAT II

Configure Amazon Linux 2023 to generate an audit event for any
successful/unsuccessful use of the "init_module" and "finit_module" system calls by
adding or updating the following rule in the "/etc/audit/rules.d/audit.rules" file:
-a always,exit -F arch=b64 -S init_module,finit_module -F auid\>=1000 -F auid!=unset -k
module_chng
To load the rule to the kernel immediately, use the following command:

```text
$ sudo augenrules --load
```

## 1.99 AZLX-23-002140 Amazon Linux 2023 must audit all uses of the create_module system call. (Automated)

Level: CAT II

Configure Amazon Linux 2023 to generate audit records when successful/unsuccessful
attempts to use the "create_module" syscall occur.
Add or update the following rule in "/etc/audit/rules.d/audit.rules":
-a always,exit -F arch=b64 -S create_module -F auid\>=1000 -F auid!=unset -k module-
change
To load the rule to the kernel immediately, use the following command:

```text
$ sudo augenrules --load
```

## 1.100 AZLX-23-002145 Amazon Linux 2023 must audit all uses of the kmod command. (Automated)

Level: CAT II

Configure Amazon Linux 2023 to generate audit records upon successful/unsuccessful
attempts to use the "kmod" command by adding or updating the following rule in
"/etc/audit/rules.d/audit.rules":
-a always,exit -F path=/usr/bin/kmod -F perm=x -F auid\>=1000 -F auid!=unset -k
modules
To load the rules to the kernel immediately, use the following command:

```text
$ sudo augenrules --load
```

## 1.101 AZLX-23-002150 Amazon Linux 2023 must audit all uses of the rename, unlink, rmdir, renameat, and unlinkat system calls. (Automated)

Level: CAT II

Configure Amazon Linux 2023 to generate an audit event for any
successful/unsuccessful use of the "rename", "unlink", "rmdir", "renameat", and
"unlinkat" system calls by adding or updating the following rule in the
"/etc/audit/rules.d/audit.rules" file:
-a always,exit -F arch=b64 -S rename,unlink,rmdir,renameat,unlinkat -F auid\>=1000 -F
auid!=unset -k delete
To load the rule to the kernel immediately, use the following command:

```text
$ sudo augenrules --load
```

## 1.102 AZLX-23-002155 Amazon Linux 2023 must audit all uses of the chcon command. (Automated)

Level: CAT II

Configure Amazon Linux 2023 to generate audit records upon successful/unsuccessful
attempts to use the "chcon" command by adding or updating the following rule in
"/etc/audit/rules.d/audit.rules":
-a always,exit -F path=/usr/bin/chcon -F perm=x -F auid\>=1000 -F auid!=unset -k
perm_mod
To load the rules to the kernel immediately, use the following command:

```text
$ sudo augenrules --load
```

## 1.103 AZLX-23-002160 Amazon Linux 2023 must generate audit records for all account creations, modifications, disabling, and termination events that affect /var/log/faillock. (Automated)

Level: CAT II

Configure Amazon Linux 2023 to generate audit records for all account creations,
modifications, disabling, and termination events that affect "/var/log/faillock".
Add or update the following file system rule to "/etc/audit/rules.d/audit.rules":
-w /var/log/faillock -p wa -k logins
To load the rules to the kernel immediately, use the following command:

```text
$ sudo augenrules --load
```

## 1.104 AZLX-23-002165 Amazon Linux 2023 must generate audit records for all account creations, modifications, disabling, and termination events that affect /var/log/lastlog. (Automated)

Level: CAT II

Configure Amazon Linux 2023 to generate audit records for all account creations,
modifications, disabling, and termination events that affect "/var/log/lastlog".
Add or update the following file system rule to "/etc/audit/rules.d/audit.rules":
-w /var/log/lastlog -p wa -k logins
To load the rules to the kernel immediately, use the following command:

```text
$ sudo augenrules --load
```

## 1.105 AZLX-23-002175 Amazon Linux 2023 must audit all uses of the init command. (Automated)

Level: CAT II

Configure Amazon Linux 2023 so that the audit system generates an audit event for any
successful/unsuccessful uses of the "init" command by adding or updating the following
rule in the "/etc/audit/rules.d/audit.rules" file:
-a always,exit -F path=/usr/sbin/init -F perm=x -F auid\>=1000 -F auid!=unset -k
privileged-init
To load the rules to the kernel immediately, use the following command:

```text
$ sudo augenrules --load
```

## 1.106 AZLX-23-002180 Amazon Linux 2023 must audit all uses of the reboot command. (Automated)

Level: CAT II

Configure Amazon Linux 2023 so that the audit system generates an audit event for any
successful/unsuccessful uses of the "reboot" command by adding or updating the
following rule in the "/etc/audit/rules.d/audit.rules" file:
-a always,exit -F path=/usr/sbin/reboot -F perm=x -F auid\>=1000 -F auid!=unset -k
privileged-reboot
To load the rules to the kernel immediately, use the following command:

```text
$ sudo augenrules --load
```

## 1.107 AZLX-23-002185 Amazon Linux 2023 must audit all uses of the shutdown command. (Automated)

Level: CAT II

Configure Amazon Linux 2023 so that the audit system generates an audit event for any
successful/unsuccessful uses of the "shutdown" command by adding or updating the
following rule in the "/etc/audit/rules.d/audit.rules" file:
-a always,exit -F path=/usr/sbin/shutdown -F perm=x -F auid\>=1000 -F auid!=unset -k
privileged-shutdown
To load the rules to the kernel immediately, use the following command:

```text
$ sudo augenrules --load
```

## 1.108 AZLX-23-002190 Amazon Linux 2023 audit tools must have a mode of "0755" or less permissive. (Automated)

Level: CAT II

Configure Amazon Linux 2023 audit tools to have a mode of "0755" by running the
following command:

```text
$ sudo chmod 0755 [audit_tool]
```

Replace "[audit_tool]" with each audit tool that has a more permissive mode than
"0755".

## 1.109 AZLX-23-002195 Amazon Linux 2023 audit tools must be owned by root. (Automated)

Level: CAT II

Configure Amazon Linux 2023 audit tools to be owned by "root" by running the following
command:

```text
$ sudo chown root [audit_tool]
```

Replace "[audit_tool]" with each audit tool not owned by "root".

## 1.110 AZLX-23-002200 Amazon Linux 2023 audit tools must be group-owned by root. (Automated)

Level: CAT II

Configure Amazon Linux 2023 audit tools to be group-owned by "root" by running the
following command:

```text
$ sudo chgrp root [audit_tool]
```

Replace "[audit_tool]" with each audit tool not group-owned by "root".

## 1.111 AZLX-23-002205 Amazon Linux 2023 must generate audit records for all account creations, modifications, disabling, and termination events that affect /etc/passwd. (Automated)

Level: CAT II

Configure Amazon Linux 2023 to generate audit records for all account creations,
modifications, disabling, and termination events that affect "/etc/passwd".
Enable the auditd daemon so that it can start at boot time:

```text
$ sudo systemctl enable auditd
```

Add or update the following file system rule to "/etc/audit/rules.d/audit.rules": -w
/etc/passwd -p wa -k identity
Then, restart the auditd service for the changes to take effect:

```text
$ sudo service auditd restart
```

## 1.112 AZLX-23-002210 Amazon Linux 2023 must audit all successful/unsuccessful uses of the chage command. (Automated)

Level: CAT II

Configure Amazon Linux 2023 so that the audit service generates an audit event for any
successful/unsuccessful uses of the "chage" command by adding or updating the
following rule in the "/etc/audit/rules.d/audit.rules" file:
-a always,exit -F path=/usr/bin/chage -F perm=x -F auid\>=1000 -F auid!=unset -k
privileged-chage
To load the rules to the kernel immediately, use the following command:

```text
$ sudo augenrules --load
```

## 1.113 AZLX-23-002215 Amazon Linux 2023 must alert the information system security officer (ISSO) and system administrator (SA), at a minimum, in the event of an audit processing failure. (Automated)

Level: CAT II

Configure Amazon Linux 2023 so that the "auditd" service notifies the SA and ISSO in
the event of an audit processing failure.
Edit the following line in "/etc/audit/auditd.conf" to ensure administrators are notified via
email for those situations:
action_mail_acct = root

## 1.114 AZLX-23-002220 Amazon Linux 2023 must off-load audit records onto a different system in the event the audit storage volume is full. (Automated)

Level: CAT II

Configure Amazon Linux 2023 to off-load audit logs in the event the audit storage
volume becomes full.
Add or update the following line (depending on configuration "disk_full_action" can be
set to "SYSLOG" or "SINGLE" depending on configuration) in "/etc/audit/auditd.conf"
file:
disk_full_action = SYSLOG

## 1.115 AZLX-23-002225 Amazon Linux 2023 audit logs must be group-owned by root or by a restricted logging group to prevent unauthorized read access. (Automated)

Level: CAT II

Configure Amazon Linux 2023 so that audit logs are group-owned by "root" or a
restricted logging group.
Change the group of the directory of "/var/log/audit" to be owned by a correct group.
Identify the group that is configured to own audit log:

```text
$ sudo grep -P '^[ ]*log_group[ ]+=.*$' /etc/audit/auditd.conf
```

Change the ownership to that group:

```text
$ sudo chgrp ${GROUP} /var/log/audit
```

## 1.116 AZLX-23-002230 Amazon Linux 2023 audit log directory must be owned by root to prevent unauthorized read access. (Automated)

Level: CAT II

Configure Amazon Linux 2023 so that the audit logs directory is protected from
unauthorized read access by setting the correct owner as "root" with the following
command:

```text
$ sudo chown root /var/log/audit
```

## 1.117 AZLX-23-002235 Amazon Linux 2023 audit logs file must have mode "0600" or less permissive to prevent unauthorized access to the audit log. (Automated)

Level: CAT II

Configure Amazon Linux 2023 so that the audit logs have a mode of "0600".
Replace "[audit_log_file]" to the correct audit log path, by default this location is
"/var/log/audit/audit.log".

```text
$ sudo chmod 0600 /var/log/audit/[audit_log_file]
```

Check the group that owns the system audit logs:

```text
$ sudo grep -iw log_group /etc/audit/auditd.conf
```

If the log_group is not defined or it is set to root, configure the permissions as follows:

```text
$ sudo chmod 0640 $log_file
$ sudo chmod 0440 $log_file.*
```

Otherwise, configure the permissions as follows:

```text
$ sudo chmod 0600 $log_file
$ sudo chmod 0400 $log_file.*
```

## 1.118 AZLX-23-002240 Amazon Linux 2023 must allow only the information system security manager (ISSM) (or individuals or roles appointed by the ISSM) to select which auditable events are to be audited. (Automated)

Level: CAT II

Configure Amazon Linux 2023 so that files in "/etc/audit/rules.d/" and the
"/etc/audit/auditd.conf" file have a mode of "0640" or less permissive with the following
commands:

```text
$ sudo chmod 0640 /etc/audit/rules.d/audit.rules
$ sudo chmod 0640 /etc/audit/rules.d/[customrulesfile].rules
$ sudo chmod 0640 /etc/audit/auditd.conf
```

## 1.119 AZLX-23-002245 Amazon Linux 2023 must audit all uses of the sudo command. (Automated)

Level: CAT II

Configure Amazon Linux 2023 so that the audit system generates an audit event for any
successful/unsuccessful use of the "sudo" command by adding or updating the following
rule in the "/etc/audit/rules.d/audit.rules" file:
-a always,exit -F path=/usr/bin/sudo -F perm=x -F auid\>=1000 -F auid!=unset -k
priv_cmd
To load the rules to the kernel immediately, use the following command:

```text
$ sudo augenrules --load
```

## 1.120 AZLX-23-002250 Amazon Linux 2023 must generate audit records for all account creations, modifications, disabling, and termination events that affect /etc/passwd. (Automated)

Level: CAT II

Configure Amazon Linux 2023 to generate audit records for all account creations,
modifications, disabling, and termination events that affect "/etc/passwd".
Add or update the following file system rule to "/etc/audit/rules.d/audit.rules":
-w /etc/passwd -p wa -k identity
To load the rules to the kernel immediately, use the following command:

```text
$ sudo augenrules --load
```

## 1.121 AZLX-23-002255 Amazon Linux 2023 must generate audit records for all account creations, modifications, disabling, and termination events that affect /etc/shadow. (Automated)

Level: CAT II

Configure Amazon Linux 2023 to generate audit records for all account creations,
modifications, disabling, and termination events that affect "/etc/shadow".
Add or update the following file system rule to "/etc/audit/rules.d/audit.rules":
-w /etc/shadow -p wa -k identity
To load the rules to the kernel immediately, use the following command:

```text
$ sudo augenrules --load
```

## 1.122 AZLX-23-002260 Amazon Linux 2023 must produce audit records containing information to establish the identity of any individual or process associated with the event. (Automated)

Level: CAT II

Configure Amazon Linux 2023 so that the audit system resolves audit information
before writing to disk.
Edit the /etc/audit/auditd.conf file and add or update the "log_format" option:
log_format = ENRICHED
The audit daemon must be restarted for changes to take effect.

## 1.123 AZLX-23-002265 Amazon Linux 2023 audit logs must be group-owned by root or by a restricted logging group to prevent unauthorized read access. (Automated)

Level: CAT II

Configure Amazon Linux 2023 to change the group of the directory of "/var/log/audit" to
be owned by a correct group.
Identify the group that is configured to own audit log:

```text
$ sudo grep -P '^[ ]*log_group[ ]+=.*$' /etc/audit/auditd.conf
```

Change the ownership to that group:

```text
$ sudo chgrp ${GROUP} /var/log/audit
```

## 1.124 AZLX-23-002270 Amazon Linux 2023 must ensure the audit log directory be owned by root to prevent unauthorized read access. (Automated)

Level: CAT II

Configure Amazon Linux 2023 audit logs to be protected from unauthorized read access
by setting the correct owner as "root" with the following command:

```text
$ sudo chown root /var/log/audit
```

## 1.125 AZLX-23-002275 Amazon Linux 2023 audit logs file must have mode "0600" or less permissive to prevent unauthorized access to the audit log. (Automated)

Level: CAT II

Configure Amazon Linux 2023 audit logs to have a mode of "0600" with the following
command:
Replace "[audit_log_file]" to the correct audit log path, by default this location is
"/var/log/audit/audit.log".

```text
$ sudo chmod 0600 /var/log/audit/[audit_log_file]
```

Check the group that owns the system audit logs:

```text
$ sudo grep -m 1 -q ^log_group /etc/audit/auditd.conf
```

If the log_group is not defined or it is set to root, configure the permissions as follows:

```text
$ sudo chmod 0640 $log_file
$ sudo chmod 0440 $log_file.*
```

Otherwise, configure the permissions as follows:

```text
$ sudo chmod 0600 $log_file
$ sudo chmod 0400 $log_file.*
```

## 1.126 AZLX-23-002280 Amazon Linux 2023 library directories must be group-owned by root or a system account. (Automated)

Level: CAT II

Configure Amazon Linux 2023 systemwide shared library directories (/lib, /lib64, /usr/lib
and /usr/lib64) to be protected from unauthorized access.
Run the following command, replacing "[DIRECTORY]" with any library directory not
group-owned by "root".

```text
$ sudo chgrp root [DIRECTORY]
```

## 1.127 AZLX-23-002285 Amazon Linux 2023 library directories must have mode "755" or less permissive. (Automated)

Level: CAT II

Configure Amazon Linux 2023 systemwide shared library directories (/lib, /lib64, /usr/lib
and /usr/lib64) to be protected from unauthorized access.
Run the following command, replacing "[DIRECTORY]" with any library directory with a
mode more permissive than "755".

```text
$ sudo chmod 755 [DIRECTORY]
```

## 1.128 AZLX-23-002290 Amazon Linux 2023 library files must have mode "755" or less permissive. (Automated)

Level: CAT II

Configure Amazon Linux 2023 systemwide shared library files contained in the
directories "/lib", "/lib64", "/usr/lib", and "/usr/lib64" have mode 0755 or less permissive
with the following command.

```text
$ sudo find /lib /lib64 /usr/lib /usr/lib64 -type f -name '*.so*' -perm /022 -exec chmod go-w {} +
```

## 1.129 AZLX-23-002295 Amazon Linux 2023 library files must be owned by root. (Automated)

Level: CAT II

Configure Amazon Linux 2023 systemwide shared library files contained in the
directories "/lib", "/lib64", "/usr/lib", and "/usr/lib64" to be owned by root with the following
command:

```text
$ sudo find /lib /lib64 /usr/lib /usr/lib64 -type f -name '*.so*' ! -user root -exec chown root {} +
```

## 1.130 AZLX-23-002300 Amazon Linux 2023 library files must be group-owned by root or a system account. (Automated)

Level: CAT II

Configure Amazon Linux 2023 systemwide shared library files contained in the
directories "/lib", "/lib64", "/usr/lib", and "/usr/lib64" to be group owned by root with the
following command:

```text
$ sudo find /lib /lib64 /usr/lib /usr/lib64 -type f -name '*.so*' ! -group root -exec chown :root {} +
```

## 1.131 AZLX-23-002305 Amazon Linux 2023 library directories must be owned by root. (Automated)

Level: CAT II

Configure Amazon Linux 2023 systemwide shared library directories within (/lib, /lib64,
/usr/lib and /usr/lib64) to be protected from unauthorized access.
Run the following command, replacing "[DIRECTORY]" with any library directory not
owned by "root".

```text
$ sudo chown root [DIRECTORY]
```

## 1.132 AZLX-23-002315 Amazon Linux 2023 must ensure the /var/log directory have mode "0755" or less permissive. (Automated)

Level: CAT II

Configure Amazon Linux 2023 so that the "/var/log" directory has a mode of "0755" by
running the following command:

```text
$ sudo chmod 0755 /var/log
```

## 1.133 AZLX-23-002320 Amazon Linux 2023 must ensure the /var/log directory be owned by root. (Automated)

Level: CAT II

Configure Amazon Linux 2023 so that the directory "/var/log" is owned by "root" with the
following command:

```text
$ sudo chown root /var/log
```

## 1.134 AZLX-23-002325 Amazon Linux 2023 must ensure the /var/log directory be group-owned by root. (Automated)

Level: CAT II

Configure Amazon Linux 2023 so that the "/var/log" is group-owned "root" with the
following command:

```text
$ sudo chgrp root /var/log
```

## 1.135 AZLX-23-002330 Amazon Linux 2023 must ensure the /var/log/messages file have mode "0640" or less permissive. (Automated)

Level: CAT II

Configure Amazon Linux 2023 so that the "/var/log/messages" file has a mode of "0640"
with the following command:

```text
$ sudo chmod 0640 /var/log/messages
```

## 1.136 AZLX-23-002335 Amazon Linux 2023 must ensure the /var/log/messages file be group-owned by root. (Automated)

Level: CAT II

Configure Amazon Linux 2023 so that the "/var/log/messages" file is group-owned "root"
with the following command:

```text
$ sudo chgrp root /var/log/messages
```

## 1.137 AZLX-23-002340 Amazon Linux 2023 must ensure the /var/log/messages file be owned by root. (Automated)

Level: CAT II

Configure Amazon Linux 2023 so that the "/var/log/messages" file is owned by "root"
with the following command:

```text
$ sudo chown root /var/log/messages
```

## 1.138 AZLX-23-002345 Amazon Linux 2023 system commands must be owned by root. (Automated)

Level: CAT II

Configure Amazon Linux 2023 so that system commands are protected from
unauthorized access.
Run the following command, replacing "[FILE]" with any system command file not
owned by "root".

```text
$ sudo chown root [FILE]
```

## 1.139 AZLX-23-002350 Amazon Linux 2023 system commands must be group-owned by root or a system account. (Automated)

Level: CAT II

Configure Amazon Linux 2023 so that system commands are protected from
unauthorized access.
Run the following command, replacing "[FILE]" with any system command file not
group-owned by "root" or a required system account.

```text
$ sudo chgrp root [FILE]
```

## 1.140 AZLX-23-002355 Amazon Linux 2023 must enforce password complexity by requiring that at least one uppercase character be used. (Automated)

Level: CAT II

Configure Amazon Linux 2023 to enforce password complexity by requiring that at least
one uppercase character be used by setting the "ucredit" option.
Add or update the following line in the "/etc/security/pwquality.conf" file or a
configuration file in the "/etc/security/pwquality.conf.d/" directory to contain the "ucredit"
parameter:
ucredit = -1
Remove any configurations that conflict with the above value.

## 1.141 AZLX-23-002360 Amazon Linux 2023 must enforce password complexity by requiring that at least one lowercase character be used. (Automated)

Level: CAT II

Configure Amazon Linux 2023 to enforce password complexity by requiring that at least
one lowercase character be used by setting the "lcredit" option.
Add or update the following line in the "/etc/security/pwquality.conf" file or a
configuration file in the "/etc/security/pwquality.conf.d/" directory to contain the "lcredit"
parameter:
lcredit = -1
Remove any configurations that conflict with the above value.

## 1.142 AZLX-23-002365 Amazon Linux 2023 must enforce password complexity by requiring that at least one numeric character be used. (Automated)

Level: CAT II

Configure Amazon Linux 2023 to enforce password complexity by requiring that at least
one numeric character be used by setting the "dcredit" option.
Add or update the following line in the "/etc/security/pwquality.conf" file or a
configuration file in the "/etc/security/pwquality.conf.d/" directory to contain the "dcredit"
parameter:
dcredit = -1
Remove any configurations that conflict with the above value.

## 1.143 AZLX-23-002370 Amazon Linux 2023 must require the change of at least 50 percent of the total number of characters when passwords are changed. (Automated)

Level: CAT II

Configure Amazon Linux 2023 to require the change of at least eight (with a 15
character password) of the total number of characters when passwords are changed by
setting the "difok" option.
Add or update the following line in the "/etc/security/pwquality.conf" file or a
configuration file in the "/etc/security/pwquality.conf.d/" directory to contain the "difok"
parameter:
difok = 8
Remove any configurations that conflict with the above value. This value can be
customized based on desired password length.

## 1.144 AZLX-23-002375 Amazon Linux 2023 must enforce a minimum 15-character password length. (Automated)

Level: CAT II

Configure Amazon Linux 2023 to enforce a minimum 15-character password length.
Add or update the following line in the "/etc/security/pwquality.conf" file or a
configuration file in the "/etc/security/pwquality.conf.d/" directory to contain the "minlen"
parameter:
minlen = 15
Remove any configurations that conflict with the above value.

## 1.145 AZLX-23-002380 Amazon Linux 2023 must enforce password complexity by requiring that at least one special character be used. (Automated)

Level: CAT II

Configure Amazon Linux 2023 to enforce password complexity by requiring at least one
special character be used by setting the "ocredit" option.
Add or update the following line in the "/etc/security/pwquality.conf" file or a
configuration file in the "/etc/security/pwquality.conf.d/" directory to contain the "ocredit"
parameter:
ocredit = -1

## 1.146 AZLX-23-002385 Amazon Linux 2023 must enforce password complexity rules for the root account. (Automated)

Level: CAT II

Configure Amazon Linux 2023 to enforce password complexity on the root account.
Add or update the following line in the "/etc/security/pwquality.conf" file or a
configuration file in the "/etc/security/pwquality.conf.d/" directory to contain the
"enforce_for_root" parameter:
enforce_for_root

## 1.147 AZLX-23-002390 Amazon Linux 2023 must prevent the use of dictionary words for passwords. (Automated)

Level: CAT II

Configure Amazon Linux 2023 to prevent the use of dictionary words for passwords.
Add or update the following line in the "/etc/security/pwquality.conf" file or a
configuration file in the /etc/pwquality.conf.d/ directory to contain the "dictcheck"
parameter:
dictcheck=1

## 1.148 AZLX-23-002395 Amazon Linux 2023 must limit the number of concurrent sessions to ten for all accounts and/or account types. (Automated)

Level: CAT III

Configure Amazon Linux 2023 to limit the number of concurrent sessions to "10" for all
accounts and/or account types.
Add the following line to the top of the /etc/security/limits.conf or in a ".conf" file defined
in /etc/security/limits.d/:
• hard maxlogins 10

## 1.149 AZLX-23-002396 Amazon Linux 2023 must automatically exit interactive command shell user sessions after 15 minutes of inactivity. (Automated)

Level: CAT II

Configure Amazon Linux 2023 to exit interactive command shell user sessions after 10
minutes of inactivity.
Add or edit the following line in "/etc/profile.d/tmout.sh":
#!/bin/bash
declare -xr TMOUT=600

## 1.150 AZLX-23-002400 Amazon Linux 2023 must enforce 24 hours/1 day as the minimum password lifetime. (Automated)

Level: CAT II

Configure Amazon Linux 2023 to enforce 24 hours as the minimum password lifetime
for new user accounts.
Add the following line in "/etc/login.defs" (or modify the line to have the required value):
PASS_MIN_DAYS 1

## 1.151 AZLX-23-002405 Amazon Linux 2023 must enforce a delay of at least four seconds between logon prompts following a failed logon attempt. (Automated)

Level: CAT II

Configure Amazon Linux 2023 to enforce a delay of at least four seconds between
logon prompts following a failed console logon attempt.
Modify the "/etc/login.defs" file to set the "FAIL_DELAY" parameter to "4" or greater:
FAIL_DELAY 4

## 1.152 AZLX-23-002410 Amazon Linux 2023 must define default permissions for all authenticated users in such a way that the user can only read and modify their own files. (Automated)

Level: CAT II

Configure Amazon Linux 2023 to define default permissions for all authenticated users
in such a way that the user can only read and modify their own files.
Add or edit the lines for the "UMASK" parameter in the "/etc/login.defs" file to "077":
UMASK 077

## 1.153 AZLX-23-002415 Amazon Linux 2023 must automatically remove or disable temporary user accounts after 72 hours. (Manual)

Level: CAT II

Configure Amazon Linux 2023 temporary accounts to have an expiration date of 72
hours.
If a temporary account must be created configure the system to terminate the account
after a 72 hour time period with the following command to set an expiration date on it.
Substitute "system_account_name" with the account to be created.

```text
$ sudo chage -E $(date -d +3days +%Y-%m-%d) system_account_name
```

## 1.154 AZLX-23-002420 Amazon Linux 2023 must automatically lock an account when three unsuccessful logon attempts occur. (Automated)

Level: CAT II

Configure Amazon Linux 2023 to lock an account when three unsuccessful logon
attempts occur.
Add/Modify the appropriate sections of the "/etc/pam.d/system-auth" and
"/etc/pam.d/password-auth" files to match the following lines:
auth required pam_faillock.so preauth dir=/var/log/faillock silent audit deny=3
even_deny_root fail_interval=900 unlock_time=0
auth required pam_faillock.so authfail dir=/var/log/faillock unlock_time=0
account required pam_faillock.so
The "sssd" service must be restarted for the changes to take effect. To restart the "sssd"
service, run the following command:

```text
$ sudo systemctl restart sssd.service
```

## 1.155 AZLX-23-002425 Amazon Linux 2023 must be able to enforce a 60-day maximum password lifetime restriction. (Automated)

Level: CAT II

Configure Amazon Linux 2023 to set noncompliant accounts to enforce a 60-day
maximum password lifetime restriction.

```text
$ sudo chage -M 60 [user]
```

## 1.156 AZLX-23-002430 Amazon Linux 2023 must disable account identifiers (individuals, groups, roles, and devices) after 35 days of inactivity. (Automated)

Level: CAT II

Configure Amazon Linux 2023 to disable account identifiers after 35 days of inactivity
after the password expiration.
Run the following command to change the configuration for useradd:

```text
$ sudo useradd -D -f 35
```

The recommendation is 35 days, but a lower value is acceptable.

## 1.157 AZLX-23-002435 Amazon Linux 2023 must automatically expire temporary accounts within 72 hours. (Manual)

Level: CAT II

Configure Amazon Linux 2023 to expire temporary accounts after 72 hours with the
following command:

```text
$ sudo chage -E $(date -d +3days +%Y-%m-%d) <temporary_account_name>
```

## 1.158 AZLX-23-002440 Amazon Linux 2023 must restrict the use of the "su" command. (Automated)

Level: CAT II

Configure Amazon Linux 2023 to require users to be in the "wheel" group to run "su"
command.
In file "/etc/pam.d/su", uncomment the following line:

```text
"#auth required pam_wheel.so use_uid"
$ sudo sed '/^[[:space:]]*#[[:space:]]*auth[[:space:]]\+required[[:space:]]\+pam_wheel\.so[[:space:]]\+use_uid$/s/^[[:space:]]*#//' -i /etc/pam.d/su
```

If necessary, create a "wheel" group and add administrative users to the group.

## 1.159 AZLX-23-002445 Amazon Linux 2023 must enable the SELinux targeted policy. (Automated)

Level: CAT II

Configure Amazon Linux 2023 to use the targeted SELINUX policy.
Edit the file "/etc/selinux/config" and add or modify the following line:
SELINUXTYPE=targeted
A reboot is required for the changes to take effect.

## 1.160 AZLX-23-002450 Amazon Linux 2023 must use a Linux Security Module configured to enforce limits on system services. (Automated)

Level: CAT I

Configure Amazon Linux 2023 to verify correct operation of security functions.
Edit the file "/etc/selinux/config" and add or modify the following line:
SELINUX=enforcing
A reboot is required for the changes to take effect.

## 1.161 AZLX-23-002455 Amazon Linux 2023 must automatically lock an account when three unsuccessful logon attempts occur. (Automated)

Level: CAT II

Configure Amazon Linux 2023 to lock an account when three unsuccessful logon
attempts occur.
Add/modify the "/etc/security/faillock.conf" file to match the following line:
deny = 3

## 1.162 AZLX-23-002460 Amazon Linux 2023 must automatically lock the root account until the root account is released by an administrator when three unsuccessful logon attempts occur during a 15-minute time period. (Automated)

Level: CAT II

Configure Amazon Linux 2023 to lock out the "root" account after a number of incorrect
login attempts using "pam_faillock.so", first enable the feature using the following
command:

```text
$ sudo authselect enable-feature with-faillock
```

Then edit the "/etc/security/faillock.conf" file as follows:
add or uncomment the following line: even_deny_root

## 1.163 AZLX-23-002465 Amazon Linux 2023 must automatically lock an account until the locked account is released by an administrator when three unsuccessful logon attempts in 15 minutes occur. (Automated)

Level: CAT II

Configure Amazon Linux 2023 to automatically lock an account after three unsuccessful
logon attempts in 15-minutes.
First, ensure that the system is configured with authselect, i.e., using sssd profiles:

```text
$ sudo authselect select sssd [--force]
```

Then, enable the faillock feature:

```text
$ sudo authselect enable-feature with-faillock
```

Then edit the "/etc/security/faillock.conf" file as follows:
fail_interval = 900

## 1.164 AZLX-23-002470 Amazon Linux 2023 must maintain an account lock until the locked account is released by an administrator. (Automated)

Level: CAT II

Configure Amazon Linux 2023 to lock an account until released by an administrator
after three unsuccessful logon attempts with the command:

```text
$ authselect enable-feature with-faillock
```

Then edit the "/etc/security/faillock.conf" file as follows:
unlock_time = 0

## 1.165 AZLX-23-002475 Amazon Linux 2023 must be configured to prohibit or restrict the use of functions, ports, protocols, and/or services, as defined in the Ports, Protocols, and Services Management Category Assurance List (PPSM CAL) and vulnerability assessments. (Manual)

Level: CAT II

Configure Amazon Linux 2023 to Prohibit/Restrict Functions, Ports, Protocols, Services.
Use firewall-cmd to manage firewalld.
For example, to block a specific port (8080), use: sudo firewall-cmd --permanent --
remove-port=8080/tcp

## 1.166 AZLX-23-002480 Amazon Linux 2023 must insure all interactive users have a primary group that exists. (Automated)

Level: CAT II

Configure Amazon Linux 2023 so that all GIDs are referenced in "/etc/passwd" are
defined in "/etc/group".
Edit the file "/etc/passwd" and ensure that every user's GID is a valid GID.

## 1.167 AZLX-23-002485 Amazon Linux 2023 must ensure all interactive users have unique User IDs (UIDs). (Automated)

Level: CAT II

Configure Amazon Linux 2023 to contain no duplicate UIDs for interactive users.
Edit the file "/etc/passwd" and provide each interactive user account that has a duplicate
UID with a unique UID.

## 1.168 AZLX-23-002489 Amazon Linux 2023 must ensure the password complexity module is enabled in the password-auth file. (Automated)

Level: CAT II

Configure Amazon Linux 2023 to use "pwquality" to enforce password complexity rules.
Add the following line to the "/etc/pam.d/password-auth" file (or modify the line to have
the required value):
password required pam_pwquality.so

## 1.169 AZLX-23-002490 Amazon Linux 2023 password-auth must be configured to use a sufficient number of hashing rounds. (Automated)

Level: CAT II

Configure Amazon Linux 2023 to use 100000 hashing rounds for hashing passwords.
Add or modify the following line in "/etc/pam.d/password-auth" and set "rounds" to
"100000".
password sufficient pam_unix.so sha512 rounds=100000

## 1.170 AZLX-23-002495 Amazon Linux 2023 system-auth must be configured to use a sufficient number of hashing rounds. (Automated)

Level: CAT II

Configure Amazon Linux 2023 to use 100000 hashing rounds for hashing passwords.
Add or modify the following line in "/etc/pam.d/system-auth" and set "rounds" to
"100000".
password sufficient pam_unix.so sha512 rounds=100000

## 1.171 AZLX-23-002500 Amazon Linux 2023 must ensure a sticky bit be set on all public directories. (Automated)

Level: CAT II

Configure Amazon Linux 2023 world-writable directories to have the sticky bit set to
prevent unauthorized and unintended information transferred via shared system
resources.
Set the sticky bit on all world-writable directories using the following command:

```text
$ sudo find / -type d -perm -0002 ! -perm -1000 -exec chmod +t {} +
```

## 1.172 AZLX-23-002505 Amazon Linux 2023 must ensure all world-writable directories be owned by root, sys, bin, or an application user. (Automated)

Level: CAT II

Configure Amazon Linux 2023 public directories to be owned by root or a system
account to prevent unauthorized and unintended information transferred via shared
system resources.
Set the owner of all public directories as root or a system account using the following
command:

```text
$ sudo find / -xdev -type d -perm -0002 ! -user root ! -uid +999 -exec chown root:root {} +
```

## 1.173 AZLX-23-002510 Amazon Linux 2023 must terminate idle user sessions. (Automated)

Level: CAT II

Configure Amazon Linux 2023 to log out idle sessions by editing the
/etc/systemd/logind.conf file with the following line:
StopIdleSessionSec=600
The "logind" service must be restarted for the changes to take effect. To restart the
"logind" service, run the following command:

```text
$ sudo systemctl restart systemd-logind
```

## 1.174 AZLX-23-002515 Amazon Linux 2023 must enable auditing of processes that start prior to the audit daemon. (Automated)

Level: CAT II

Configure Amazon Linux 2023 so that GRUB 2 enables auditing of processes that start
prior to the audit daemon with the following command:

```text
$ sudo grubby --update-kernel=ALL --args="audit=1"
```

Add or modify the following line in "/etc/default/grub" to ensure the configuration
survives kernel updates:
GRUB_CMDLINE_LINUX="audit=1"

## 1.175 AZLX-23-002520 Amazon Linux 2023 must allocate an audit_backlog_limit of sufficient size to capture processes that start prior to the audit daemon. (Automated)

Level: CAT II

Configure Amazon Linux 2023 to allocate sufficient audit_backlog_limit to capture
processes that start prior to the audit daemon with the following command:

```text
$ sudo grubby --update-kernel=ALL --args=audit_backlog_limit=8192
```

## 1.176 AZLX-23-002535 Amazon Linux 2023 must enable discretionary access control on hardlinks. (Automated)

Level: CAT II

Configure Amazon Linux 2023 to enable DAC on hardlinks with the following:
Add or edit the following line in a system configuration file in the "/etc/sysctl.d/"
directory:
fs.protected_hardlinks = 1
Load settings from all system configuration files with the following command:

```text
$ sudo sysctl --system
```

## 1.177 AZLX-23-002540 Amazon Linux 2023 must enable kernel parameters to enforce discretionary access control on symlinks. (Automated)

Level: CAT II

Configure Amazon Linux 2023 to enable DAC on symlinks with the following:
Add or edit the following line in a system configuration file in the "/etc/sysctl.d/"
directory:
fs.protected_symlinks = 1
Load settings from all system configuration files with the following command:

```text
$ sudo sysctl --system
```

## 1.178 AZLX-23-002555 Amazon Linux 2023 debug-shell systemd service must be disabled. (Automated)

Level: CAT II

Configure Amazon Linux 2023 to mask the debug-shell systemd service with the
following command:

```text
$ sudo systemctl disable --now debug-shell.service
$ sudo systemctl mask --now debug-shell.service
```

## 1.179 AZLX-23-002560 Amazon Linux 2023 chrony must be configured with a maximum interval of 24 hours between requests sent to a USNO server or a time server designated for the appropriate DOD network. (Manual)

Level: CAT II

Configure Amazon Linux 2023 to compare internal information system clocks at least
every 24 hours with an NTP server. Ensure the following line is added or updated in
/etc/chrony.conf:
server DOD.ntp.server iburst maxpoll 16

## 1.180 AZLX-23-002565 Amazon Linux 2023 must synchronize internal information system clocks to the authoritative time source at least every 24 hours. (Manual)

Level: CAT II

Configure Amazon Linux 2023 chrony service to securely compare internal information
system clocks at least every 24 hours with an NTP server by adding/modifying the
following line in the /etc/chrony.conf file.
server [ntp.server.name] iburst maxpoll 16

## 1.181 AZLX-23-002570 Amazon Linux 2023 must routinely check the baseline configuration for unauthorized changes and notify the system administrator when anomalies in the operation of any security functions are discovered. (Automated)

Level: CAT II

Configure Amazon Linux 2023 so that the file integrity tool runs automatically on the
system at least weekly and notifies designated personnel if baseline configurations are
changed in an unauthorized manner. The AIDE tool can be configured to email
designated personnel with the use of the cron system.
The following example output is generic. It will set cron to run AIDE daily and to send
email at the completion of the analysis.

```text
$ sudo more /etc/cron.daily/aide
```

#!/bin/bash /usr/sbin/aide --check | /bin/mail -s "$HOSTNAME - Daily aide integrity
check run" root@sysname.mil

## 1.182 AZLX-23-002575 Amazon Linux 2023 must prevent the loading of a new kernel for later execution. (Automated)

Level: CAT II

Configure Amazon Linux 2023 to disable kernel image loading.
Add or edit the following line in a system configuration file in the "/etc/sysctl.d/"
directory:
kernel.kexec_load_disabled = 1
Load settings from all system configuration files with the following command:

```text
$ sudo sysctl --system
```

## 1.183 AZLX-23-002580 Amazon Linux 2023 must prevent files with the setuid and setgid bit set from being executed on the /boot/efi directory. (Automated)

Level: CAT II

Configure Amazon Linux 2023 so that the /boot/efi directory is mounted with the
"nosuid" option.
Modify "/etc/fstab" to use the "nosuid" option on the "/boot/efi" directory.

## 1.184 AZLX-23-002590 Amazon Linux 2023 must mount /dev/shm with the nosuid option. (Automated)

Level: CAT II

Configure Amazon Linux 2023 so that "/dev/shm" is mounted with the "nosuid" option.
Modify "/etc/fstab" to use the "nosuid" option on the "/dev/shm" file system.

## 1.185 AZLX-23-002585 Amazon Linux 2023 must mount /dev/shm with the nodev option. (Automated)

Level: CAT II

Configure Amazon Linux 2023 so that "/dev/shm" is mounted with the "nodev" option.
Modify "/etc/fstab" to use the "nodev" option on the "/dev/shm" file system.

## 1.186 AZLX-23-002595 Amazon Linux 2023 must ensure the pcscd service is active. (Automated)

Level: CAT II

Configure Amazon Linux 2023 so that the "pcscd" service is active with the following
command:

```text
$ sudo systemctl enable --now pcscd
```

## 1.187 AZLX-23-002600 Amazon Linux 2023 file system automount function must be disabled unless required. (Automated)

Level: CAT II

Configure Amazon Linux 2023 to disable the ability to automount devices.
The autofs service can be disabled with the following command:

```text
$ sudo systemctl mask --now autofs.service
```

## 1.188 AZLX-23-002605 Amazon Linux 2023 must protect against or limit the effects of denial-of-service (DoS) attacks by ensuring rate-limiting measures are configured on impacted network interfaces. (Manual)

Level: CAT II

Configure Amazon Linux 2023 to use the AWS ALB rate limiting feature using its built-in
rate limiting capabilities. This allows the user to set rate limits at the ALB level, which
will apply to all traffic passing through the load balancer.

## 1.189 AZLX-23-002610 Amazon Linux 2023 must implement nonexecutable data to protect its memory from unauthorized code execution. (Automated)

Level: CAT II

Configure Amazon Linux 2023 NX support to be enabled by opening a support case via
the AWS Console to investigate why NX support is not detected.

## 1.190 AZLX-23-002615 Amazon Linux 2023 must remove all software components after updated versions have been installed. (Automated)

Level: CAT II

Configure Amazon Linux 2023 to remove all software components after updated
versions have been installed.
Set the "clean_requirements_on_remove" option to "1" in the "/etc/dnf/dnf.conf" file:
clean_requirements_on_remove=1

## 1.191 AZLX-23-002620 Amazon Linux 2023 must configure the use of the pam_faillock.so module in the /etc/pam.d/system-auth file. (Automated)

Level: CAT II

Configure Amazon Linux 2023 to include the use of the pam_faillock.so module in the
/etc/pam.d/system-auth file.
Add/modify the appropriate sections of the "/etc/pam.d/system-auth" file to match the
following lines: Note: The "preauth" line must be listed before pam_unix.so.
auth required pam_faillock.so preauth auth required pam_faillock.so authfail account
required pam_faillock.so

## 1.192 AZLX-23-005000 Amazon Linux 2023 audit system must protect logon user identifiers (UIDs) from unauthorized change. (Automated)

Level: CAT II

Configure Amazon Linux 2023 auditing to prevent modification of login UIDs once they
are set by adding the following line to /etc/audit/rules.d/audit.rules:
--loginuid-immutable
To load the rules to the kernel immediately, use the following command:

```text
$ sudo augenrules --load
```
