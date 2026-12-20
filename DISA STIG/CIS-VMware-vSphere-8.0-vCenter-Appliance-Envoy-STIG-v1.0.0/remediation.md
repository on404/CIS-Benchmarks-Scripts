# Remediation steps - CIS VMware vSphere 8.0 vCenter Appliance Envoy STIG Benchmark v1.0.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 VCRP-80-000019 The vCenter Envoy and Rhttpproxy service log files permissions must be set correctly. (Manual)

Level: CAT II

At the command prompt, run the following commands for rhttpproxy log files:
chmod o-w
chown rhttpproxy:rhttpproxy
or
At the command prompt, run the following commands for envoy log files:
chmod o-w
chown envoy:envoy

## 1.2 VCRP-80-000040 The vCenter Envoy service private key file must be protected from unauthorized access. (Manual)

Level: CAT II

At the command prompt, run the following commands:
chmod 600 /etc/vmware-rhttpproxy/ssl/rui.key
chown rhttpproxy:rhttpproxy /etc/vmware-rhttpproxy/ssl/rui.key

## 1.3 VCRP-80-000073 The vCenter Rhttpproxy service log files must be sent to a central log server. (Manual)

Level: CAT II

Navigate to and open:
/etc/vmware-syslog/vmware-services-rhttpproxy.conf
Create the file if it does not exist.
Set the contents of the file as follows:
rhttpproxy log
input(type="imfile"
File="/var/log/vmware/rhttpproxy/rhttpproxy.log"
Tag="rhttpproxy-main"
Severity="info"
Facility="local0")
rhttpproxy init stdout
input(type="imfile"
File="/var/log/vmware/rhttpproxy/rproxy_init.log.stdout"
Tag="rhttpproxy-stdout"
Severity="info"
Facility="local0")
rhttpproxy init stderr
input(type="imfile"
File="/var/log/vmware/rhttpproxy/rproxy_init.log.stderr"
Tag="rhttpproxy-stderr"
Severity="info"
Facility="local0")

## 1.4 VCRP-80-000097 The vCenter Envoy service log files must be sent to a central log server. (Manual)

Level: CAT II

Navigate to and open:
/etc/vmware-syslog/vmware-services-envoy.conf
Create the file if it does not exist.
Set the contents of the file as follows:
envoy service log
input(type="imfile"
File="/var/log/vmware/envoy/envoy.log"
Tag="envoy-main"
Severity="info"
Facility="local0")
envoy access log
input(type="imfile"
File="/var/log/vmware/envoy/envoy-access.log"
Tag="envoy-access"
Severity="info"
Facility="local0")
envoy init stdout
input(type="imfile"
File="/var/log/vmware/envoy/envoy_init.log.stdout"
Tag="envoy-stdout"
Severity="info"
Facility="local0")
envoy init stderr
input(type="imfile"
File="/var/log/vmware/envoy/envoy_init.log.stderr"
Tag="envoy-stderr"
Severity="info"
Facility="local0")

## 1.5 VCRP-80-000098 The vCenter Envoy service must set a limit on remote connections. (Manual)

Level: CAT II

Navigate to and open:
/etc/vmware-rhttpproxy/config.xml
Locate the //\<L4Filter\> block and configure it as follows:
\<maxRemoteHttpsConnections\>2048\</maxRemoteHttpsConnections\>
\<maxRemoteHttpConnections\>2048\</maxRemoteHttpConnections\>
Restart the service for changes to take effect.
vmon-cli --restart rhttpproxy
