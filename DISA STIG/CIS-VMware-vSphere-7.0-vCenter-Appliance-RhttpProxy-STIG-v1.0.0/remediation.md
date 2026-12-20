# Remediation steps - CIS VMware vSphere 7.0 vCenter Appliance RhttpProxy STIG Benchmark v1.0.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 VCRP-70-000001 Envoy must drop connections to disconnected clients. (Manual)

Level: CAT II

Navigate to and open:
/etc/vmware-rhttpproxy/config.xml
Locate the \<config\>/\<envoy\>/\<L4Filter\> block and configure
\<tcpKeepAliveTimeSec\> as follows:

```text
<tcpKeepAliveTimeSec>180</tcpKeepAliveTimeSec>
```

Restart the service for changes to take effect.

```text
# vmon-cli --restart rhttpproxy
```

## 1.2 VCRP-70-000002 Envoy must set a limit on established connections. (Manual)

Level: CAT II

Navigate to and open:
/etc/vmware-rhttpproxy/config.xml
Locate the \<config\>/\<envoy\>/\<L4Filter\> block and configure
\<maxHttpsConnections\> as follows:

```text
<maxHttpsConnections>2048</maxHttpsConnections>
```

Restart the service for changes to take effect.

```text
# vmon-cli --restart rhttpproxy
```

## 1.3 VCRP-70-000003 Envoy must be configured to operate in FIPS mode. (Manual)

Level: CAT II

Navigate to and open:
/etc/vmware-rhttpproxy/config.xml
Locate the \<config\>/\<vmacore\>/\<ssl\> block and configure \<fips\> as follows:

```text
<fips>true</fips>
```

Restart the service for changes to take effect.

```text
# vmon-cli --restart rhttpproxy
```

## 1.4 VCRP-70-000004 Envoy must use only Transport Layer Security (TLS) 1.2 for the protection of client connections. (Manual)

Level: CAT II

Navigate to and open:
/etc/vmware-rhttpproxy/config.xml
Locate the \<config\>/\<vmacore\>/\<ssl\> block and configure \<protocols\> as follows:

```text
<protocols>tls1.2</protocols>
```

Restart the service for changes to take effect.

```text
# vmon-cli --restart rhttpproxy
```

## 1.5 VCRP-70-000005 The Envoy private key file must be protected from unauthorized access. (Manual)

Level: CAT II

At the command prompt, run the following commands:

```text
# chmod 600 /etc/vmware-rhttpproxy/ssl/rui.key
# chown root:root /etc/vmware-rhttpproxy/ssl/rui.key
```

## 1.6 VCRP-70-000006 Envoy must exclusively use the HTTPS protocol for client connections. (Manual)

Level: CAT II

Navigate to and open:
/etc/vmware-rhttpproxy/config.xml
Locate the first \<ssl\> block and set its content to the following:

```text
<ssl>
    <!-- The server private key file -->
    <privateKey>/etc/vmware-rhttpproxy/ssl/rui.key</privateKey>
    <!-- The server side certificate file -->
    <certificate>/etc/vmware-rhttpproxy/ssl/rui.crt</certificate>
    <!-- vecs server name. Currently vecs runs on all node types. -->
    <vecsServerName>localhost</vecsServerName>
</ssl>
```

Restart the service for changes to take effect.

```text
# vmon-cli --restart rhttpproxy
```

## 1.7 VCRP-70-000007 Envoy (rhttpproxy) log files must be shipped via syslog to a central log server. (Manual)

Level: CAT II

Navigate to and open:
/etc/vmware-syslog/vmware-services-rhttpproxy.conf
Create the file if it does not exist.
Set the contents of the file as follows:

```text
#rhttpproxy log
input(type="imfile"
      File="/var/log/vmware/rhttpproxy/rhttpproxy.log"
      Tag="rhttpproxy-main"
      Severity="info"
      Facility="local0")
```

## 1.8 VCRP-70-000008 Envoy log files must be shipped via syslog to a central log server. (Manual)

Level: CAT II

Navigate to and open:
/etc/vmware-syslog/vmware-services-envoy.conf
Create the file if it does not exist.
Set the contents of the file as follows:

```text
#envoy service log
input(type="imfile"
      File="/var/log/vmware/envoy/envoy.log"
      Tag="envoy-main"
      Severity="info"
      Facility="local0")
#envoy access log
input(type="imfile"
      File="/var/log/vmware/envoy/envoy-access.log"
      Tag="envoy-access"
      Severity="info"
      Facility="local0")
```
