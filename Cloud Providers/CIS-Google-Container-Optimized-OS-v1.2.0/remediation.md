# Remediation steps - CIS Google Container-Optimized OS Benchmark v1.2.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1.1.1 Ensure mounting of udf filesystems is disabled (Automated)

Level: L2

Edit or create a file in the /etc/modprobe.d/ directory ending in .conf
Example: vim /etc/modprobe.d/udf.conf
and add the following line:

```text
install udf /bin/true
```

Run the following command to unload the udf module:

```text
# rmmod udf
```

## 1.1.2 Ensure /tmp is configured (Automated)

Level: L1

Run the following commands to configure mount options

```text
systemctl edit tmp.mount
```

Edit the file to define the options that needs to be set. For example:

```text
[Mount]
Options=
Options=mode=1777,strictatime,noexec,nodev,nosuid
```

Restart the tmp.mount

```text
systemctl daemon-reload # might be optional
systemctl restart tmp.mount
```

/etc is stateless on Container-Optimized OS. Therefore, /etc cannot be used to make
these changes persistent across reboots. The steps mentioned above needs to be
performed after every boot.

## 1.1.3 Ensure nodev option set on /tmp partition (Automated)

Level: L1

Run the following command to remount /tmp :

```text
# mount -o remount,nodev /tmp
```

/etc is stateless on Container-Optimized OS. Therefore, /etc cannot be used to make
these changes persistent across reboots. The steps mentioned above needs to be
performed after every boot.

## 1.1.4 Ensure nosuid option set on /tmp partition (Automated)

Level: L1

Run the following command to remount /tmp :

```text
# mount -o remount,nosuid /tmp
```

/etc is stateless on Container-Optimized OS. Therefore, /etc cannot be used to make
these changes persistent across reboots. The steps mentioned above needs to be
performed after every boot.

## 1.1.5 Ensure noexec option set on /tmp partition (Automated)

Level: L1

Run the following command to remount /tmp :

```text
# mount -o remount,noexec /tmp
```

/etc is stateless on Container-Optimized OS. Therefore, /etc cannot be used to make
these changes persistent across reboots. The steps mentioned above needs to be
performed after every boot.

## 1.1.6 Ensure nosuid option set on /var partition (Automated)

Level: L2

Run the following command to remount /var :

```text
# mount -o remount,nosuid /var
```

/etc is stateless on Container-Optimized OS. Therefore, /etc cannot be used to make
these changes persistent across reboots. The steps mentioned above needs to be
performed after every boot.

## 1.1.7 Ensure noexec option set on /var partition (Automated)

Level: L2

Run the following command to remount /var :

```text
# mount -o remount,noexec /var
```

/etc is stateless on Container-Optimized OS. Therefore, /etc cannot be used to make
these changes persistent across reboots. The steps mentioned above needs to be
performed after every boot.

## 1.1.8 Ensure nodev option set on /var partition (Automated)

Level: L2

Run the following command to remount /var :

```text
# mount -o remount,nodev /var
```

/etc is stateless on Container-Optimized OS. Therefore, /etc cannot be used to make
these changes persistent across reboots. The steps mentioned above needs to be
performed after every boot.

## 1.1.9 Ensure nodev option set on /home partition (Automated)

Level: L1

Run the following command to remount /var :

```text
# mount -o remount,nodev /home
```

/etc is stateless on Container-Optimized OS. Therefore, /etc cannot be used to make
these changes persistent across reboots. The steps mentioned above needs to be
performed after every boot.

## 1.1.10 Ensure nodev option set on /dev/shm partition (Automated)

Level: L1

Run the following command to remount /dev/shm :

```text
# mount -o remount,nodev /dev/shm
```

/etc is stateless on Container-Optimized OS. Therefore, /etc cannot be used to make
these changes persistent across reboots. The steps mentioned above needs to be
performed after every boot.

## 1.1.11 Ensure nosuid option set on /dev/shm partition (Automated)

Level: L1

Run the following command to remount /dev/shm :

```text
# mount -o remount,nosuid /dev/shm
```

/etc is stateless on Container-Optimized OS. Therefore, /etc cannot be used to make
these changes persistent across reboots. The steps mentioned above needs to be
performed after every boot.

## 1.1.12 Ensure noexec option set on /dev/shm partition (Automated)

Level: L1

Run the following command to remount /dev/shm:

```text
# mount -o remount,noexec /dev/shm
```

/etc is stateless on Container-Optimized OS. Therefore, /etc cannot be used to make
these changes persistent across reboots. The steps mentioned above needs to be
performed after every boot.

## 1.1.13 Disable Automounting (Automated)

Level: L1

Run the following command to disable autofs:

```text
# systemctl disable autofs
```

## 1.2.1 Ensure dm-verity is enabled (Automated)

Level: L1

An OS image update that has the dm-verity enabled kernel is required.

## 1.3.1 Ensure authentication required for single user mode (Automated)

Level: L1

Rootfs is read-only file system. Therefore, update to an OS image which requires single
user mode authentication.

## 1.4.1 Ensure core dumps are restricted (Automated)

Level: L2

Add the following line to /etc/security/limits.conf or a
/etc/security/limits.d/* file:

```text
* hard core 0
```

Run the following command to set the active kernel parameter:

```text
# sysctl -w fs.suid_dumpable=0
```

If systemd-coredump@ is installed:
edit /etc/systemd/coredump.conf and add/modify the following lines:

```text
Storage=none
ProcessSizeMax=0
```

Run the command:

```text
systemctl daemon-reload
```

/etc is stateless on Container-Optimized OS. Therefore, /etc cannot be used to make
these changes persistent across reboots. The steps mentioned above needs to be
performed after every boot.

## 1.4.2 Ensure XD/NX support is enabled (Automated)

Level: L1

On 32 bit systems install a kernel with PAE support, no installation is required on 64 bit
systems:
If necessary configure your bootloader to load the new kernel and reboot the system.
You may need to enable NX or XD support in your bios.

## 1.4.3 Ensure address space layout randomization (ASLR) is enabled (Automated)

Level: L1

Set the following parameter in /etc/sysctl.conf or a /etc/sysctl.d/* file:

```text
kernel.randomize_va_space = 2
```

Run the following command to set the active kernel parameter:

```text
# sysctl -w kernel.randomize_va_space=2
```

## 1.5.1.1 Ensure message of the day is configured properly (Automated)

Level: L2

Edit the /etc/motd file with the appropriate contents according to your site policy,
remove any instances of \m , \r , \s , \v or references to the OS platform
/etc is stateless on Container-Optimized OS. Therefore, the steps mentioned above
needs to be performed after every boot.

## 1.5.1.2 Ensure local login warning banner is configured properly (Automated)

Level: L1

Edit the /etc/issue file with the appropriate contents according to your site policy,
remove any instances of \m , \r , \s , \v or references to the OS platform

```text
# echo "Authorized uses only. All activity may be monitored and reported." > /etc/issue
```

/etc is stateless on Container-Optimized OS. Therefore, the steps mentioned above
needs to be performed after every boot.

## 1.5.1.3 Ensure remote login warning banner is configured properly (Automated)

Level: L1

Edit the /etc/issue.net file with the appropriate contents according to your site policy,
remove any instances of \m , \r , \s , \v or references to the OS platform

```text
# echo "Authorized uses only. All activity may be monitored and reported." > /etc/issue.net
```

/etc is stateless on Container-Optimized OS. Therefore, the steps mentioned above
needs to be performed after every boot.

## 1.5.1.4 Ensure permissions on /etc/motd are configured (Automated)

Level: L2

Run the following commands to set permissions on /etc/motd :

```text
# chown root:root /etc/motd
# chmod 644 /etc/motd
```

/etc is stateless on Container-Optimized OS. Therefore, the steps mentioned above
needs to be performed after every boot.

## 1.5.1.5 Ensure permissions on /etc/issue are configured (Automated)

Level: L1

Run the following commands to set permissions on /etc/issue :

```text
# chown root:root /etc/issue
# chmod 644 /etc/issue
```

/etc is stateless on Container-Optimized OS. Therefore, the steps mentioned above
needs to be performed after every boot.

## 1.5.1.6 Ensure permissions on /etc/issue.net are configured (Automated)

Level: L2

Run the following commands to set permissions on /etc/issue.net :

```text
# chown root:root /etc/issue.net
# chmod 644 /etc/issue.net
```

/etc is stateless on Container-Optimized OS. Therefore, the steps mentioned above
needs to be performed after every boot.

## 1.6 Ensure AppArmor is installed (Automated)

Level: L1

Update to an OS image that includes the the apparmor package.

## 2.1.1.1 Ensure time synchronization is in use (Manual)

Level: L1

On physical systems or virtual systems where host based time synchronization is not
available update to an image that comes with chrony package installed.
On virtual systems where host based time synchronization is available consult your
virtualization software documentation and setup host based synchronization.

## 2.1.1.2 Ensure chrony is configured (Automated)

Level: L2

Update to an OS image that has the correct chrony configuration.

## 2.1.2 Ensure X Window System is not installed (Automated)

Level: L1

An OS image update that does not include X Window System is required.

## 2.1.3 Ensure NFS and RPC are not enabled (Automated)

Level: L1

Run the following commands to disable the nfs-server and rpcbind:

```text
# systemctl --now disable nfs-server
# systemctl --now disable rpcbind
```

/etc is stateless on Container-Optimized OS. Therefore, the steps mentioned above
needs to be performed after every boot.

## 2.1.4 Ensure rsync service is not enabled (Automated)

Level: L1

Run the following command to disable rsyncd :

```text
# systemctl --now disable rsyncd
```

/etc is stateless on Container-Optimized OS. Therefore, the steps mentioned above
needs to be performed after every boot.

## 3.1.1 Ensure packet redirect sending is disabled (Automated)

Level: L1

Set the following parameters in /etc/sysctl.conf or a /etc/sysctl.d/* file:

```text
net.ipv4.conf.all.send_redirects = 0
net.ipv4.conf.default.send_redirects = 0
```

Run the following commands to set the active kernel parameters:

```text
# sysctl -w net.ipv4.conf.all.send_redirects=0
# sysctl -w net.ipv4.conf.default.send_redirects=0
# sysctl -w net.ipv4.route.flush=1
```

/etc is stateless on Container-Optimized OS. Therefore, /etc cannot be used to make
these changes persistent across reboots. The steps mentioned above needs to be
performed after every boot.

## 3.2.1 Ensure source routed packets are not accepted (Automated)

Level: L2

Run the following commands to set the active kernel parameters:

```text
# sysctl -w net.ipv4.conf.all.accept_source_route=0
# sysctl -w net.ipv4.conf.default.accept_source_route=0
# sysctl -w net.ipv6.conf.all.accept_source_route=0
# sysctl -w net.ipv6.conf.default.accept_source_route=0
# sysctl -w net.ipv4.route.flush=1
# sysctl -w net.ipv6.route.flush=1
```

/etc is stateless on Container-Optimized OS. Therefore, /etc cannot be used to make
these changes persistent across reboots. The steps mentioned above needs to be
performed after every boot.

## 3.2.2 Ensure ICMP redirects are not accepted (Automated)

Level: L2

Run the following commands to set the active kernel parameters:

```text
# sysctl -w net.ipv4.conf.all.accept_redirects=0
# sysctl -w net.ipv4.conf.default.accept_redirects=0
# sysctl -w net.ipv6.conf.all.accept_redirects=0
# sysctl -w net.ipv6.conf.default.accept_redirects=0
# sysctl -w net.ipv4.route.flush=1
# sysctl -w net.ipv6.route.flush=1
```

/etc is stateless on Container-Optimized OS. Therefore, /etc cannot be used to make
these changes persistent across reboots. The steps mentioned above needs to be
performed after every boot.

## 3.2.3 Ensure secure ICMP redirects are not accepted (Automated)

Level: L2

Run the following commands to set the active kernel parameters:

```text
# sysctl -w net.ipv4.conf.all.secure_redirects=0
# sysctl -w net.ipv4.conf.default.secure_redirects=0
# sysctl -w net.ipv4.route.flush=1
```

/etc is stateless on Container-Optimized OS. Therefore, /etc cannot be used to make
these changes persistent across reboots. The steps mentioned above needs to be
performed after every boot.

## 3.2.4 Ensure suspicious packets are logged (Automated)

Level: L2

Run the following commands to set the active kernel parameters:

```text
# sysctl -w net.ipv4.conf.all.log_martians=1
# sysctl -w net.ipv4.conf.default.log_martians=1
# sysctl -w net.ipv4.route.flush=1
```

/etc is stateless on Container-Optimized OS. Therefore, /etc cannot be used to make
these changes persistent across reboots. The steps mentioned above needs to be
performed after every boot.

## 3.2.5 Ensure broadcast ICMP requests are ignored (Automated)

Level: L1

Set the following parameters in /etc/sysctl.conf or a /etc/sysctl.d/* file:

```text
net.ipv4.icmp_echo_ignore_broadcasts = 1
```

Run the following commands to set the active kernel parameters:

```text
# sysctl -w net.ipv4.icmp_echo_ignore_broadcasts=1
# sysctl -w net.ipv4.route.flush=1
```

/etc is stateless on Container-Optimized OS. Therefore, /etc cannot be used to make
these changes persistent across reboots. The steps mentioned above needs to be
performed after every boot.

## 3.2.6 Ensure bogus ICMP responses are ignored (Automated)

Level: L1

Set the following parameter in /etc/sysctl.conf or a /etc/sysctl.d/* file:

```text
net.ipv4.icmp_ignore_bogus_error_responses = 1
```

Run the following commands to set the active kernel parameters:

```text
# sysctl -w net.ipv4.icmp_ignore_bogus_error_responses=1
# sysctl -w net.ipv4.route.flush=1
```

/etc is stateless on Container-Optimized OS. Therefore, /etc cannot be used to make
these changes persistent across reboots. The steps mentioned above needs to be
performed after every boot.

## 3.2.7 Ensure Reverse Path Filtering is enabled (Automated)

Level: L1

Set the following parameters in /etc/sysctl.conf or a /etc/sysctl.d/* file:

```text
net.ipv4.conf.all.rp_filter = 1
net.ipv4.conf.default.rp_filter = 1
```

Run the following commands to set the active kernel parameters:

```text
# sysctl -w net.ipv4.conf.all.rp_filter=1
# sysctl -w net.ipv4.conf.default.rp_filter=1
# sysctl -w net.ipv4.route.flush=1
```

/etc is stateless on Container-Optimized OS. Therefore, /etc cannot be used to make
these changes persistent across reboots. The steps mentioned above needs to be
performed after every boot.

## 3.2.8 Ensure TCP SYN Cookies is enabled (Automated)

Level: L1

Set the following parameters in /etc/sysctl.conf or a /etc/sysctl.d/* file:

```text
net.ipv4.tcp_syncookies = 1
```

Run the following commands to set the active kernel parameters:

```text
# sysctl -w net.ipv4.tcp_syncookies=1
# sysctl -w net.ipv4.route.flush=1
```

/etc is stateless on Container-Optimized OS. Therefore, /etc cannot be used to make
these changes persistent across reboots. The steps mentioned above needs to be
performed after every boot.

## 3.2.9 Ensure IPv6 router advertisements are not accepted (Automated)

Level: L2

Run the following commands to set the active kernel parameters:

```text
# sysctl -w net.ipv6.conf.all.accept_ra=0
# sysctl -w net.ipv6.conf.default.accept_ra=0
# sysctl -w net.ipv6.route.flush=1
```

/etc is stateless on Container-Optimized OS. Therefore, /etc cannot be used to make
these changes persistent across reboots. The steps mentioned above needs to be
performed after every boot.

## 3.3.1.1 Ensure IPv6 default deny firewall policy (Automated)

Level: L2

Run the following commands to implement a default DROP policy:

```text
# ip6tables -P INPUT DROP
# ip6tables -P OUTPUT DROP
# ip6tables -P FORWARD DROP
```

## 3.3.1.2 Ensure IPv6 loopback traffic is configured (Automated)

Level: L2

Run the following commands to implement the loopback rules:

```text
# ip6tables -A INPUT -i lo -j ACCEPT
# ip6tables -A OUTPUT -o lo -j ACCEPT
# ip6tables -A INPUT -s ::1 -j DROP
```

## 3.3.1.3 Ensure IPv6 outbound and established connections are configured (Manual)

Level: L2

Configure iptables in accordance with site policy. The following commands will
implement a policy to allow all outbound connections and all established connections:

```text
# ip6tables -A OUTPUT -p tcp -m state --state NEW,ESTABLISHED -j ACCEPT
# ip6tables -A OUTPUT -p udp -m state --state NEW,ESTABLISHED -j ACCEPT
# ip6tables -A OUTPUT -p icmp -m state --state NEW,ESTABLISHED -j ACCEPT
# ip6tables -A INPUT -p tcp -m state --state ESTABLISHED -j ACCEPT
# ip6tables -A INPUT -p udp -m state --state ESTABLISHED -j ACCEPT
# ip6tables -A INPUT -p icmp -m state --state ESTABLISHED -j ACCEPT
```

## 3.3.1.4 Ensure IPv6 firewall rules exist for all open ports (Manual)

Level: L2

For each port identified in the audit which does not have a firewall rule establish a
proper rule for accepting inbound connections:

```text
# ip6tables -A INPUT -p <protocol> --dport <port> -m state --state NEW -j ACCEPT
```

## 3.3.2.1 Ensure default deny firewall policy (Automated)

Level: L2

Run the following commands to implement a default DROP policy:

```text
# iptables -P INPUT DROP
# iptables -P OUTPUT DROP
# iptables -P FORWARD DROP
```

## 3.3.2.2 Ensure loopback traffic is configured (Automated)

Level: L2

Run the following commands to implement the loopback rules:

```text
# iptables -A INPUT -i lo -j ACCEPT
# iptables -A OUTPUT -o lo -j ACCEPT
# iptables -A INPUT -s 127.0.0.0/8 -j DROP
```

## 3.3.2.3 Ensure outbound and established connections are configured (Manual)

Level: L2

Configure iptables in accordance with site policy. The following commands will
implement a policy to allow all outbound connections and all established connections:

```text
# iptables -A OUTPUT -p tcp -m state --state NEW,ESTABLISHED -j ACCEPT
# iptables -A OUTPUT -p udp -m state --state NEW,ESTABLISHED -j ACCEPT
# iptables -A OUTPUT -p icmp -m state --state NEW,ESTABLISHED -j ACCEPT
# iptables -A INPUT -p tcp -m state --state ESTABLISHED -j ACCEPT
# iptables -A INPUT -p udp -m state --state ESTABLISHED -j ACCEPT
# iptables -A INPUT -p icmp -m state --state ESTABLISHED -j ACCEPT
```

## 3.3.3 Ensure iptables is installed (Automated)

Level: L1

Update to an OS image that includes the iptables package.

## 4.1.1.1 Ensure correct container image is set for stackdriver logging agent (Automated)

Level: L2

Edit the LOGGING_AGENT_DOCKER_IMAGE variable in the /etc/stackdriver/env_vars
file to set the correct logging agent.
Run the following command to restart stackdriver-logging service :

```text
# systemctl restart stackdriver-logging
```

/etc is stateless on Container-Optimized OS. Therefore, /etc cannot be used to make
these changes persistent across reboots. The steps mentioned above needs to be
performed after every boot.

## 4.1.1.2 Ensure Logging Service is Running (Manual)

Level: L2

This remediation is only if you want to use one of the supported logging services
described.
Stackdriver-logging Agent
Run the following command to enable stackdriver-logging :

```text
# systemctl start stackdriver-logging
```

Fluent-bit Logging
Run the following command to enable fluent-bit :

```text
# systemctl start fluent-bit
```

Works for Both
Simply update the instance metadata to enable logging as follows:

```text
# gcloud compute instances add-metadata <instance-name> \
    --zone <compute-zone> \
    --metadata google-logging-enabled=true
```

## 4.1.1.3 Ensure logging is configured (Manual)

Level: L2

Edit the contents of /etc/stackdriver/logging.config.d/*.conf if using an image
with stackdriver or /usr/share/fluent-bit/fluent-bit.conf if using an image with
fluent-bit as appropriate for your environment.
Then run the following commands to reload the logging configuration:
For stackdriver-logging:

```text
# systemctl restart stackdriver-logging
```

For fluent-bit:

```text
# systemctl restart fluent-bit
```

/etc is stateless on Container-Optimized OS. Therefore, /etc cannot be used to make
these changes persistent across reboots. The steps mentioned above need to be
performed after every boot for images using stackdriver. This is not the case for fluent-
bit as the logging agent is in /usr/share/ which isn't stateless so changes will be
persistent across reboots.

## 4.1.2.1 Ensure journald is configured to compress large log files (Automated)

Level: L2

Edit the /etc/systemd/journald.conf file and add the following line:

```text
Compress=yes
```

Reload the configuration to be effective.

```text
# systemctl force-reload systemd-journald
```

/etc is stateless on Container-Optimized OS. Therefore, /etc cannot be used to make
these changes persistent across reboots. The steps mentioned above needs to be
performed after every boot.

## 4.1.2.2 Ensure journald is configured to write logfiles to persistent disk (Automated)

Level: L1

Edit the /etc/systemd/journald.conf file and add the following line:

```text
Storage=persistent
```

/etc is stateless on Container-Optimized OS. Therefore, /etc cannot be used to make
these changes persistent across reboots. The steps mentioned above needs to be
performed after every boot.

## 4.1.3 Ensure permissions on all logfiles are configured (Automated)

Level: L2

Run the following commands to set permissions on all existing log files:

```text
find /var/log -type f -exec chmod g-wx,o-rwx "{}" + -o -type d -exec chmod g-w,o-rwx "{}" +
```

## 4.2 Ensure logrotate is configured (Manual)

Level: L2

Edit /etc/logrotate.conf and /etc/logrotate.d/* to ensure logs are rotated
according to site policy.
/etc is stateless on Container-Optimized OS. Therefore, /etc cannot be used to make
these changes persistent across reboots. The steps mentioned above needs to be
performed after every boot.

## 5.1.1 Ensure permissions on /etc/ssh/sshd_config are configured (Automated)

Level: L1

Run the following commands to set ownership and permissions on
/etc/ssh/sshd_config:

```text
# chown root:root /etc/ssh/sshd_config
# chmod og-rwx /etc/ssh/sshd_config
```

## 5.1.2 Ensure permissions on SSH private host key files are configured (Automated)

Level: L1

Run the following commands to set ownership and permissions on the private SSH host
key files

```text
# find /etc/ssh -xdev -type f -name 'ssh_host_*_key' -exec chown root:root {} \;
# find /etc/ssh -xdev -type f -name 'ssh_host_*_key' -exec chmod 0600 {} \;
```

## 5.1.3 Ensure permissions on SSH public host key files are configured (Automated)

Level: L1

Run the following commands to set permissions and ownership on the SSH host public
key files

```text
# find /etc/ssh -xdev -type f -name 'ssh_host_*_key.pub' -exec chmod 0644 {} \;
#find /etc/ssh -xdev -type f -name 'ssh_host_*_key.pub' -exec chown root:root {} \;
```

## 5.1.4 Ensure SSH Protocol is set to 2 (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
Protocol 2
```

## 5.1.5 Ensure SSH LogLevel is appropriate (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
LogLevel VERBOSE
```

OR

```text
LogLevel INFO
```

## 5.1.6 Ensure SSH X11 forwarding is disabled (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
X11Forwarding no
```

## 5.1.7 Ensure SSH MaxAuthTries is set to 4 or less (Automated)

Level: L2

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
MaxAuthTries 4
```

## 5.1.8 Ensure SSH IgnoreRhosts is enabled (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
IgnoreRhosts yes
```

## 5.1.9 Ensure SSH HostbasedAuthentication is disabled (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
HostbasedAuthentication no
```

## 5.1.10 Ensure SSH root login is disabled (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
PermitRootLogin no
```

## 5.1.11 Ensure SSH PermitEmptyPasswords is disabled (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
PermitEmptyPasswords no
```

## 5.1.12 Ensure SSH PermitUserEnvironment is disabled (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
PermitUserEnvironment no
```

## 5.1.13 Ensure only strong Ciphers are used (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file add/modify the Ciphers line to contain a comma
separated list of the site approved ciphers
Example:

```text
Ciphers chacha20-poly1305@openssh.com,aes256-gcm@openssh.com,aes128-gcm@openssh.com,aes256-ctr,aes192-ctr,aes128-ctr
```

## 5.1.14 Ensure only strong MAC algorithms are used (Automated)

Level: L2

Edit the /etc/ssh/sshd_config file and add/modify the MACs line to contain a comma
separated list of the site approved MACs
Example:

```text
MACs hmac-sha2-512-etm@openssh.com,hmac-sha2-256-etm@openssh.com,hmac-sha2-512,hmac-sha2-256
```

## 5.1.15 Ensure only strong Key Exchange algorithms are used (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file add/modify the KexAlgorithms line to contain a comma
separated list of the site approved key exchange algorithms
Example:

```text
KexAlgorithms curve25519-sha256,curve25519-sha256@libssh.org,diffie-hellman-group14-sha256,diffie-hellman-group16-sha512,diffie-hellman-group18-sha512,ecdh-sha2-nistp521,ecdh-sha2-nistp384,ecdh-sha2-nistp256,diffie-hellman-group-exchange-sha256
```

## 5.1.16 Ensure SSH Idle Timeout Interval is configured (Automated)

Level: L2

Edit the /etc/ssh/sshd_config file to set the parameters according to site policy:

```text
ClientAliveInterval 300
ClientAliveCountMax 0
```

## 5.1.17 Ensure SSH LoginGraceTime is set to one minute or less (Automated)

Level: L2

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
LoginGraceTime 60
```

## 5.1.18 Ensure SSH warning banner is configured (Automated)

Level: L2

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
Banner /etc/issue.net
```

## 5.1.19 Ensure SSH PAM is enabled (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
UsePAM yes
```

## 5.1.20 Ensure SSH AllowTcpForwarding is disabled (Automated)

Level: L2

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
AllowTcpForwarding no
```

## 5.1.21 Ensure SSH MaxStartups is configured (Automated)

Level: L2

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
maxstartups 10:30:60
```

## 5.1.22 Ensure SSH MaxSessions is set to 4 or less (Automated)

Level: L2

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
MaxSessions 4
```

## 5.2.1 Ensure password creation requirements are configured (Automated)

Level: L2

Edit the file /etc/security/passwdqc.conf and add or modify the following lines for
password length and complexity to conform to site policy:

```text
min=disabled,disabled,disabled,disabled,14
max=40
passphrase=3
match=4
similar=deny
random=47
enforce=everyone
retry=3
```

Edit the /etc/pam.d/system-auth files to include the appropriate options for
pam_passwdqc.so and to conform to site policy:

```text
password required pam_passwdqc.so config=/etc/security/passwdqc.conf
```

## 5.2.2 Ensure password reuse is limited (Manual)

Level: L2

Set remembered password history to conform to site policy. Many distributions provide
tools for updating PAM configuration, consult your documentation for details. If no
tooling is provided edit the appropriate /etc/pam.d/ configuration file and add or
modify the pam_pwhistory.so or pam_unix.so lines to include the remember option:

```text
password required pam_pwhistory.so remember=5
password required pam_unix.so remember=5
```

## 5.2.3 Ensure password hashing algorithm is SHA-512 (Manual)

Level: L2

Set password hashing algorithm to sha512. Many distributions provide tools for
updating PAM configuration, consult your documentation for details. If no tooling is
provided edit the appropriate /etc/pam.d/ configuration file and add or modify the
pam_unix.so lines to include the sha512 option:

```text
password required pam_unix.so sha512
```

## 5.3.1.1 Ensure password expiration is 365 days or less (Automated)

Level: L2

Set the PASS_MAX_DAYS parameter to conform to site policy in /etc/login.defs :

```text
PASS_MAX_DAYS 365
```

Modify user parameters for all users with a password set to match:

```text
# chage --maxdays 365 <user>
```

## 5.3.1.2 Ensure minimum days between password changes is 7 or more (Automated)

Level: L2

Set the PASS_MIN_DAYS parameter to 7 in /etc/login.defs :

```text
PASS_MIN_DAYS 7
```

Modify user parameters for all users with a password set to match:

```text
# chage --mindays 7 <user>
```

## 5.3.1.3 Ensure password expiration warning days is 7 or more (Automated)

Level: L1

Set the PASS_WARN_AGE parameter to 7 in /etc/login.defs :

```text
PASS_WARN_AGE 7
```

Modify user parameters for all users with a password set to match:

```text
# chage --warndays 7 <user>
```

## 5.3.1.4 Ensure inactive password lock is 30 days or less (Automated)

Level: L2

Run the following command to set the default password inactivity period to 30 days:

```text
# useradd -D -f 30
```

Modify user parameters for all users with a password set to match:

```text
# chage --inactive 30 <user>
```

## 5.3.1.5 Ensure all users last password change date is in the past (Automated)

Level: L1

Investigate any users with a password change date in the future and correct them.
Locking the account, expiring the password, or resetting the password manually may be
appropriate.

## 5.3.2 Ensure system accounts are secured (Automated)

Level: L2

Run the commands appropriate for your distribution:
Set the shell for any accounts returned by the audit to nologin:

```text
# usermod -s $(which nologin) <user>
```

Lock any non root accounts returned by the audit:

```text
# usermod -L <user>
```

The following command will set all system accounts to a non login shell:

```text
awk -F: '($1!="root" && $1!="sync" && $1!="shutdown" && $1!="halt" && $1!~/^\+/ && $3>='"$(awk '/^\s*SYS_UID_MIN/{print $2}' /etc/login.defs)"' && $3<='"$(awk '/^\s*SYS_UID_MAX/{print $2}' /etc/login.defs)"' && $7!="'"$(which nologin)"'" && $7!="/bin/false") {print $1}' /etc/passwd | while read user; do usermod -s $(which nologin) $user; done
```

The following command will automatically lock not root system accounts:

```text
awk -F: '($1!="root" && $1!~/^\+/ && $3>='"$(awk '/^\s*SYS_UID_MIN/{print $2}' /etc/login.defs)"' && $3<='"$(awk '/^\s*SYS_UID_MAX/{print $2}' /etc/login.defs)"') {print $1}' /etc/passwd | xargs -I '{}' passwd -S '{}' | awk '($2!="L" && $2!="LK") {print $1}' | while read user; do usermod -L $user; done
```

## 5.3.3 Ensure default group for the root account is GID 0 (Automated)

Level: L1

Run the following command to set the root user default group to GID 0 :

```text
# usermod -g 0 root
```

## 5.3.4 Ensure default user umask is 027 or more restrictive (Automated)

Level: L2

Edit the /etc/bash/bashrc, /etc/profile and /etc/profile.d/*.sh files (and the
appropriate files for any other shell supported on your system) and add or edit any
umask parameters as follows:

```text
umask 027
```

## 5.3.5 Ensure default user shell timeout is 900 seconds or less (Automated)

Level: L2

Edit the /etc/bash/bashrc and /etc/profile files (and the appropriate files for any
other shell supported on your system) and add or edit any umask parameters as
follows:

```text
TMOUT=900
```

## 5.4 Ensure root login is restricted to system console (Manual)

Level: L1

Remove entries for any consoles that are not in a physically secure location.

## 5.5 Ensure access to the su command is restricted (Automated)

Level: L1

Add the following line to the /etc/pam.d/su file:

```text
auth required pam_wheel.so use_uid
```

Create a comma separated list of users in the wheel statement in the /etc/group file:

```text
wheel:!:10:root,<user list>
```

/etc is stateless on Container-Optimized OS. Therefore, /etc cannot be used to make
these changes persistent across reboots. The steps mentioned above needs to be
performed after every boot.

## 6.1.1 Ensure permissions on /etc/passwd are configured (Automated)

Level: L1

Run the following command to set permissions on /etc/passwd :

```text
# chown root:root /etc/passwd
# chmod 644 /etc/passwd
```

## 6.1.2 Ensure permissions on /etc/shadow are configured (Automated)

Level: L1

Run the one of the following chown commands as appropriate and the chmod to set
permissions on /etc/shadow :

```text
# chown root:root /etc/shadow
# chown root:shadow /etc/shadow
# chmod o-rwx,g-wx /etc/shadow
```

## 6.1.3 Ensure permissions on /etc/group are configured (Automated)

Level: L1

Run the following command to set permissions on /etc/group :

```text
# chown root:root /etc/group
# chmod 644 /etc/group
```

## 6.1.4 Ensure permissions on /etc/gshadow are configured (Automated)

Level: L1

Run the one of the following chown commands as appropriate and the chmod to set
permissions on /etc/gshadow :

```text
# chown root:root /etc/gshadow
# chown root:shadow /etc/gshadow
# chmod o-rwx,g-rw /etc/gshadow
```

## 6.1.5 Ensure permissions on /etc/passwd- are configured (Automated)

Level: L2

Run the following command to set permissions on /etc/passwd- :

```text
# chown root:root /etc/passwd-
# chmod u-x,go-wx /etc/passwd-
```

## 6.1.6 Ensure permissions on /etc/shadow- are configured (Automated)

Level: L2

Run the one of the following chown commands as appropriate and the chmod to set
permissions on /etc/shadow- :

```text
# chown root:root /etc/shadow-
# chown root:shadow /etc/shadow-
# chmod o-rwx,g-rw /etc/shadow-
```

## 6.1.7 Ensure permissions on /etc/group- are configured (Automated)

Level: L1

Run the following command to set permissions on /etc/group- :

```text
# chown root:root /etc/group-
# chmod u-x,go-wx /etc/group-
```

## 6.1.8 Ensure permissions on /etc/gshadow- are configured (Automated)

Level: L2

Run the one of the following chown commands as appropriate and the chmod to set
permissions on /etc/gshadow- :

```text
# chown root:root /etc/gshadow-
# chown root:shadow /etc/gshadow-
# chmod o-rwx,g-rw /etc/gshadow-
```

## 6.2.1 Ensure password fields are not empty (Automated)

Level: L1

If any accounts in the /etc/shadow file do not have a password, run the following
command to lock the account until it can be determined why it does not have a
password:

```text
# passwd -l <username>
```

Also, check to see if the account is logged in and investigate what it is being used for to
determine if it needs to be forced off.

## 6.2.2 Ensure no legacy "+" entries exist in /etc/passwd (Automated)

Level: L1

Remove any legacy '+' entries from /etc/passwd if they exist.

## 6.2.3 Ensure no legacy "+" entries exist in /etc/shadow (Automated)

Level: L1

Remove any legacy '+' entries from /etc/shadow if they exist.

## 6.2.4 Ensure no legacy "+" entries exist in /etc/group (Automated)

Level: L1

Remove any legacy '+' entries from /etc/group if they exist.

## 6.2.5 Ensure root is the only UID 0 account (Automated)

Level: L1

Remove any users other than root with UID 0 or assign them a new UID if appropriate.

## 6.2.6 Ensure root PATH Integrity (Automated)

Level: L2

Correct or justify any items discovered in the Audit step.

## 6.2.7 Ensure all users' home directories exist (Automated)

Level: L2

If any users' home directories do not exist, create them and make sure the respective
user owns the directory. Users without an assigned home directory should be removed
or assigned a home directory as appropriate.

## 6.2.8 Ensure users' home directories permissions are 750 or more restrictive (Automated)

Level: L2

Making global modifications to user home directories without alerting the user
community can result in unexpected outages and unhappy users. Therefore, it is
recommended that a monitoring policy be established to report user file permissions
and determine the action to be taken in accordance with site policy.

## 6.2.9 Ensure users own their home directories (Automated)

Level: L2

Change the ownership of any home directories that are not owned by the defined user
to the correct user.

## 6.2.10 Ensure users' dot files are not group or world writable (Automated)

Level: L2

Making global modifications to users' files without alerting the user community can result
in unexpected outages and unhappy users. Therefore, it is recommended that a
monitoring policy be established to report user dot file permissions and determine the
action to be taken in accordance with site policy.

## 6.2.11 Ensure no users have .forward files (Automated)

Level: L2

Making global modifications to users' files without alerting the user community can result
in unexpected outages and unhappy users. Therefore, it is recommended that a
monitoring policy be established to report user .forward files and determine the action
to be taken in accordance with site policy.

## 6.2.12 Ensure no users have .netrc files (Automated)

Level: L2

Making global modifications to users' files without alerting the user community can result
in unexpected outages and unhappy users. Therefore, it is recommended that a
monitoring policy be established to report user .netrc files and determine the action to
be taken in accordance with site policy.

## 6.2.13 Ensure users' .netrc Files are not group or world accessible (Automated)

Level: L2

Making global modifications to users' files without alerting the user community can result
in unexpected outages and unhappy users. Therefore, it is recommended that a
monitoring policy be established to report user .netrc file permissions and determine
the action to be taken in accordance with site policy.

## 6.2.14 Ensure no users have .rhosts files (Automated)

Level: L2

Making global modifications to users' files without alerting the user community can result
in unexpected outages and unhappy users. Therefore, it is recommended that a
monitoring policy be established to report user .rhosts files and determine the action
to be taken in accordance with site policy.

## 6.2.15 Ensure all groups in /etc/passwd exist in /etc/group (Automated)

Level: L2

Analyze the output of the Audit step above and perform the appropriate action to correct
any discrepancies found.

## 6.2.16 Ensure no duplicate UIDs exist (Automated)

Level: L1

Based on the results of the audit script, establish unique UIDs and review all files owned
by the shared UIDs to determine which UID they are supposed to belong to.

## 6.2.17 Ensure no duplicate GIDs exist (Automated)

Level: L1

Based on the results of the audit script, establish unique GIDs and review all files
owned by the shared GID to determine which group they are supposed to belong to.

## 6.2.18 Ensure no duplicate user names exist (Automated)

Level: L1

Based on the results of the audit script, establish unique user names for the users. File
ownerships will automatically reflect the change as long as the users have unique UIDs.

## 6.2.19 Ensure no duplicate group names exist (Automated)

Level: L1

Based on the results of the audit script, establish unique names for the user groups. File
group ownerships will automatically reflect the change as long as the groups have
unique GIDs.

## 6.2.20 Ensure shadow group is empty (Automated)

Level: L1

Remove all users from the shadow group, and change the primary group of any users
with shadow as their primary group.
