# Remediation steps - CIS BottleRocket Benchmark v1.0.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1.1.1 Ensure mounting of udf filesystems is disabled (Automated)

Level: L2

Run the following command to disable the udf module:

```text
# apiclient set kernel.modules.udf.allowed=false
```

Run the following command to unload the udf module:

```text
# rmmod udf
```

## 1.2.1 Ensure software update repositories are configured (Manual)

Level: L1

Configure your software update repositories according to site policy.

## 1.3.1 Ensure dm-verity is configured (Automated)

Level: L1

Replace the system or reinstall the distribution.

## 1.4.1 Ensure setuid programs do not create core dumps (Automated)

Level: L1

Run the following command to set the active kernel parameter and persist the setting:

```text
# apiclient apply <<EOF
[settings.kernel.sysctl]
"fs.suid_dumpable" = "0"
EOF
```

## 1.4.2 Ensure address space layout randomization (ASLR) is enabled (Automated)

Level: L1

Run the following command to set the active kernel parameter and persist the setting:

```text
# apiclient apply <<EOF
[settings.kernel.sysctl]
"kernel.randomize_va_space" = "2"
EOF
```

## 1.4.3 Ensure unprivileged eBPF is disabled (Automated)

Level: L1

Run the following command to set the active kernel parameter and persist the setting:

```text
# apiclient apply <<EOF
[settings.kernel.sysctl]
"kernel.unprivileged_bpf_disabled" = "1"
EOF
```

## 1.4.4 Ensure user namespaces are disabled (Automated)

Level: L2

Run the following command to set the active kernel parameter and persist the setting:

```text
# apiclient apply <<EOF
[settings.kernel.sysctl]
"user.max_user_namespaces" = "0"
EOF
```

## 1.5.1 Ensure SELinux is configured (Automated)

Level: L1

Replace the system or reinstall the distribution.

## 1.5.2 Ensure Lockdown is configured (Automated)

Level: L2

Run the following command to enable Lockdown in integrity mode:

```text
# apiclient set kernel.lockdown=integrity
```

## 1.6 Ensure updates, patches, and additional security software are installed (Manual)

Level: L1

Update the software on the system according to site policy.
This command will apply the latest available update and reboot the system to apply it if
necessary:

```text
# apiclient update apply --check --reboot
```

## 2.1.1.1 Ensure chrony is configured (Automated)

Level: L1

Configure additional time servers as needed.
The following command would add "2.pool.ntp.org" to the list of time servers.

```text
# apiclient apply <<EOF
[settings.ntp]
time-servers = [ "2.pool.ntp.org" ]
EOF
```

If chrony is not running, update to a version of the OS with the correct service
configuration.

## 3.1.1 Ensure packet redirect sending is disabled (Automated)

Level: L2

Run the following command to set the active kernel parameters and persist the settings:

```text
# apiclient apply <<EOF
[settings.kernel.sysctl]
"net.ipv4.conf.all.send_redirects" = "0" "net.ipv4.conf.default.send_redirects" = "0"
EOF
```

Run the following command to flush the routing cache:

```text
# sysctl -w net.ipv4.route.flush=1
```

## 3.2.1 Ensure source routed packets are not accepted (Automated)

Level: L2

Run the following command to set the active kernel parameters and persist the settings:

```text
# apiclient apply <<EOF
[settings.kernel.sysctl]
"net.ipv4.conf.all.accept_source_route" = "0" "net.ipv4.conf.default.accept_source_route" = "0" "net.ipv6.conf.all.accept_source_route" = "0" "net.ipv6.conf.default.accept_source_route" = "0"
EOF
```

Run the following command to flush the routing caches:

```text
# sysctl -w net.ipv4.route.flush=1
# sysctl -w net.ipv6.route.flush=1
```

## 3.2.2 Ensure ICMP redirects are not accepted (Automated)

Level: L2

Run the following command to set the active kernel parameters and persist the settings:

```text
# apiclient apply <<EOF
[settings.kernel.sysctl]
"net.ipv4.conf.all.accept_redirects" = "0" "net.ipv4.conf.default.accept_redirects" = "0" "net.ipv6.conf.all.accept_redirects" = "0" "net.ipv6.conf.default.accept_redirects" = "0"
EOF
```

Run the following commands to flush the routing caches:

```text
# sysctl -w net.ipv4.route.flush=1
# sysctl -w net.ipv6.route.flush=1
```

## 3.2.3 Ensure secure ICMP redirects are not accepted (Automated)

Level: L2

Run the following command to set the active kernel parameters and persist the settings:

```text
# apiclient apply <<EOF
[settings.kernel.sysctl]
"net.ipv4.conf.all.secure_redirects" = "0" "net.ipv4.conf.default.secure_redirects" = "0"
EOF
```

Run the following command to flush the routing cache:

```text
# sysctl -w net.ipv4.route.flush=1
```

## 3.2.4 Ensure suspicious packets are logged (Automated)

Level: L2

Run the following command to set the active kernel parameters and persist the settings:

```text
# apiclient apply <<EOF
[settings.kernel.sysctl]
"net.ipv4.conf.all.log_martians" = "1"
"net.ipv4.conf.default.log_martians" = "1"
EOF
```

Run the following command to flush the routing cache:

```text
# sysctl -w net.ipv4.route.flush=1
```

## 3.2.5 Ensure broadcast ICMP requests are ignored (Automated)

Level: L1

Run the following command to set the active kernel parameter and persist the setting:

```text
# apiclient apply <<EOF
[settings.kernel.sysctl]
"net.ipv4.icmp_echo_ignore_broadcasts" = "1"
EOF
```

Run the following command to flush the routing cache:

```text
# sysctl -w net.ipv4.route.flush=1
```

## 3.2.6 Ensure bogus ICMP responses are ignored (Automated)

Level: L1

Run the following command to set the active kernel parameter and persist the setting:

```text
# apiclient apply <<EOF
[settings.kernel.sysctl]
"net.ipv4.icmp_ignore_bogus_error_responses" = "1"
EOF
```

Run the following command to flush the routing cache:

```text
# sysctl -w net.ipv4.route.flush=1
```

## 3.2.7 Ensure TCP SYN Cookies is enabled (Automated)

Level: L1

Run the following command to set the active kernel parameter and persist the setting:

```text
# apiclient apply <<EOF
[settings.kernel.sysctl]
"net.ipv4.tcp_syncookies" = "1"
EOF
```

Run the following command to flush the routing cache:

```text
# sysctl -w net.ipv4.route.flush=1
```

## 3.3.1 Ensure SCTP is disabled (Automated)

Level: L2

Run the following command to disable the sctp module:

```text
# apiclient set kernel.modules.sctp.allowed=false
```

## 3.4.1.1 Ensure IPv4 default deny firewall policy (Automated)

Level: L2

Run the following commands to implement a default DROP policy:

```text
# iptables -P INPUT DROP
# iptables -P OUTPUT DROP
# iptables -P FORWARD DROP
```

## 3.4.1.2 Ensure IPv4 loopback traffic is configured (Automated)

Level: L2

Run the following commands to implement the loopback rules:

```text
# iptables -A INPUT -i lo -j ACCEPT
# iptables -A OUTPUT -o lo -j ACCEPT
# iptables -A INPUT -s 127.0.0.0/8 -j DROP
```

## 3.4.1.3 Ensure IPv4 outbound and established connections are configured (Manual)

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

## 3.4.2.1 Ensure IPv6 default deny firewall policy (Automated)

Level: L2

Run the following commands to implement a default DROP policy:

```text
# ip6tables -P INPUT DROP
# ip6tables -P OUTPUT DROP
# ip6tables -P FORWARD DROP
```

## 3.4.2.2 Ensure IPv6 loopback traffic is configured (Automated)

Level: L2

Run the following commands to implement the loopback rules:

```text
# ip6tables -A INPUT -i lo -j ACCEPT
# ip6tables -A OUTPUT -o lo -j ACCEPT
# ip6tables -A INPUT -s ::1 -j DROP
```

## 3.4.2.3 Ensure IPv6 outbound and established connections are configured (Manual)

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

## 4.1.1.1 Ensure journald is configured to write logs to persistent disk (Automated)

Level: L1

Update to a version of the OS with the correct journald configuration.

## 4.1.2 Ensure permissions on journal files are configured (Automated)

Level: L1

Run the following commands to set permissions on all existing log files:

```text
# find /var/log/journal -type f -perm /g+wx,o+rwx -exec chmod g-wx,o-rwx "{}" +
```
