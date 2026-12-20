# Remediation steps - CIS VMware vSphere 7.0 VAMI STIG Benchmark v1.0.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 VCLD-70-000001 VAMI must limit the number of simultaneous requests. (Manual)

Level: CAT II

Navigate to and open:
/opt/vmware/etc/lighttpd/lighttpd.conf
Add or reconfigure the following value:
server.max-connections = 1024
Restart the service with the following command:

```text
# vmon-cli --restart applmgmt
```

## 1.2 VCLD-70-000002 VAMI must be configured with FIPS 140-2 compliant ciphers for HTTPS connections. (Manual)

Level: CAT I

Navigate to and open:
/etc/applmgmt/appliance/lighttpd.conf
Add or reconfigure the following value:
ssl.cipher-list =
"!aNULL:kECDH+AESGCM:ECDH+AESGCM:RSA+AESGCM:kECDH+AES:ECDH+AE
S:RSA+AES"
Restart the service with the following command:

```text
# vmon-cli --restart applmgmt
```

## 1.3 VCLD-70-000003 VAMI must use cryptography to protect the integrity of remote sessions. (Manual)

Level: CAT II

Navigate to and open:
/opt/vmware/etc/lighttpd/lighttpd.conf
Add or reconfigure the following value:
ssl.engine = "enable"
Restart the service with the following command:

```text
# vmon-cli --restart applmgmt
```

## 1.4 VCLD-70-000004 VAMI must be configured to monitor remote access. (Manual)

Level: CAT II

Navigate to and open:
/opt/vmware/etc/lighttpd/lighttpd.conf
Add the following value in the "server.modules" section:
mod_accesslog
The result should be similar to the following:

```text
server.modules                    = (
    "mod_access",
    "mod_accesslog",
    "mod_proxy",
    "mod_cgi",
    "mod_rewrite",
    "mod_magnet",
    "mod_setenv",
)
```

Restart the service with the following command:
# vmon-cli --restart applmgmt

## 1.5 VCLD-70-000005 VAMI must generate log records for system startup and shutdown. (Manual)

Level: CAT II

Navigate to and open:
/opt/vmware/etc/lighttpd/lighttpd.conf
Add or reconfigure the following value:
server.errorlog = "/opt/vmware/var/log/lighttpd/error.log"
Restart the service with the following command:

```text
# vmon-cli --restart applmgmt
```

## 1.6 VCLD-70-000006 VAMI must produce log records containing sufficient information to establish what type of events occurred. (Manual)

Level: CAT II

Navigate to and open:
/opt/vmware/etc/lighttpd/lighttpd.conf
Comment any existing "accesslog.format" lines by adding a "#" at the beginning of the
line.
Restart the service with the following command:

```text
# vmon-cli --restart applmgmt
```

## 1.7 VCLD-70-000007 VAMI log files must only be accessible by privileged users. (Manual)

Level: CAT II

At the command prompt, run the following commands:

```text
# chmod o-w
 # chown root:root
```

Note: Substitute with the listed file.

## 1.8 VCLD-70-000008 The rsyslog must be configured to monitor VAMI logs. (Manual)

Level: CAT II

Navigate to and open:
/etc/vmware-syslog/vmware-services-applmgmt.conf
Create the file if it does not exist.
Set the contents of the file as follows:
#applmgmt.log
input(type="imfile"
File="/var/log/vmware/applmgmt/applmgmt.log"
Tag="applmgmt"
Severity="info"
Facility="local0")
#applmgmt-audit.log
input(type="imfile"
File="/var/log/vmware/applmgmt-audit/applmgmt-audit.log"
Tag="applmgmt-audit"
Severity="info"
Facility="local0")
#applmgmt-backup-restore-audit.log
input(type="imfile"
File="/var/log/vmware/applmgmt-audit/applmgmt-br-audit.log"
Tag="applmgmt-br-audit"
Severity="info"
Facility="local0")
#vami-access.log
input(type="imfile"
File="/opt/vmware/var/log/lighttpd/access.log"
Tag="vami-access"
Severity="info"
Facility="local0")
#vami-error.log
input(type="imfile"
File="/opt/vmware/var/log/lighttpd/error.log"
Tag="vami-error"
Severity="info"
Facility="local0")
#dcui.log
input(type="imfile"
File="/var/log/vmware/applmgmt/dcui.log"
Tag="dcui"
Severity="info"
Facility="local0")
#detwist.log
input(type="imfile"
File="/var/log/vmware/applmgmt/detwist.log"
Tag="detwist"
Severity="info"
Facility="local0")
#firewall-reload.log
input(type="imfile"
File="/var/log/vmware/applmgmt/firewall-reload.log"
Tag="firewall-reload"
Severity="info"
Facility="local0")
#applmgmt_vmonsvc.std*
input(type="imfile"
File="/var/log/vmware/applmgmt/applmgmt_vmonsvc.std*"
Tag="applmgmt_vmonsvc"
Severity="info"
Facility="local0")
#backupSchedulerCron
input(type="imfile"
File="/var/log/vmware/applmgmt/backupSchedulerCron.log"
Tag="backupSchedulerCron"
Severity="info"
Facility="local0")
#progress.log
input(type="imfile"
File="/var/log/vmware/applmgmt/progress.log"
Tag="progress"
Severity="info"
Facility="local0")
#statsmonitor-alarms
input(type="imfile"
File="/var/log/vmware/applmgmt/statsmonitor-alarms.log"
Tag="statsmonitor-alarms"
Severity="info"
Facility="local0")
#StatsMonitor
input(type="imfile"
File="/var/log/vmware/applmgmt/StatsMonitor.log"
Tag="StatsMonitor"
Severity="info"
Facility="local0")
#StatsMonitorStartup.log.std*
input(type="imfile"
File="/var/log/vmware/applmgmt/StatsMonitorStartup.log.std*"
Tag="StatsMonitor-Startup"
Severity="info"
Facility="local0")
#PatchRunner
input(type="imfile"
File="/var/log/vmware/applmgmt/PatchRunner.log"
Tag="PatchRunner"
Severity="info"
Facility="local0")
#update_microservice
input(type="imfile"
File="/var/log/vmware/applmgmt/update_microservice.log"
Tag="update_microservice"
Severity="info"
Facility="local0")
#vami
input(type="imfile"
File="/var/log/vmware/applmgmt/vami.log"
Tag="vami"
Severity="info"
Facility="local0")
#vcdb_pre_patch
input(type="imfile"
File="/var/log/vmware/applmgmt/vcdb_pre_patch."
Tag="vcdb_pre_patch"
Severity="info"
Facility="local0")
#dnsmasq.log
input(type="imfile"
File="/var/log/vmware/dnsmasq.log"
Tag="dnsmasq"
Severity="info"
Facility="local0")
#procstate
input(type="imfile"
File="/var/log/vmware/procstate"
Tag="procstate"
Severity="info"
Facility="local0")
#backup.log
input(type="imfile"
File="/var/log/vmware/applmgmt/backup.log"
Tag="applmgmt-backup"
Severity="info"
Facility="local0")
#size.log
input(type="imfile"
File="/var/log/vmware/applmgmt/size.log"
Tag="applmgmt-size"
Severity="info"
Facility="local0")
#restore.log
input(type="imfile"
File="/var/log/vmware/applmgmt/restore.log"
Tag="applmgmt-restore"
Severity="info"
Facility="local0")
#reconciliation.log
input(type="imfile"
File="/var/log/vmware/applmgmt/reconciliation.log"
Tag="applmgmt-reconciliation"
Severity="info"
Facility="local0")
#pnid_change.log
input(type="imfile"
File="/var/log/vmware/applmgmt/pnid_change.log"
Tag="applmgmt-pnid-change"
Severity="info"
Facility="local0")
File="/opt/vmware/var/log/lighttpd/error.log"
Tag="vami-error"
Severity="info"
Facility="local0")
input(type="imfile"
File="/var/log/vmware/applmgmt/dcui.log"
Tag="dcui"
Severity="info"
Facility="local0")
input(type="imfile"
File="/var/log/vmware/applmgmt/detwist.log"
Tag="detwist"
Severity="info"
Facility="local0")
input(type="imfile"
File="/var/log/vmware/applmgmt/firewall-reload.log"
Tag="firewall-reload"
Severity="info"
Facility="local0")
input(type="imfile"
File="/var/log/vmware/applmgmt/applmgmt_vmonsvc.std"
Tag="applmgmt_vmonsvc"
Severity="info"
Facility="local0")
input(type="imfile"
File="/var/log/vmware/applmgmt/backupSchedulerCron.log"
Tag="backupSchedulerCron"
Severity="info"
Facility="local0")
input(type="imfile"
File="/var/log/vmware/applmgmt/progress.log"
Tag="progress"
Severity="info"
Facility="local0")
input(type="imfile"
File="/var/log/vmware/applmgmt/statsmoitor-alarms.log"
Tag="statsmoitor-alarms"
Severity="info"
Facility="local0")
input(type="imfile"
File="/var/log/vmware/applmgmt/StatsMonitor.log"
Tag="StatsMonitor"
Severity="info"
Facility="local0")
input(type="imfile"
File="/var/log/vmware/applmgmt/StatsMonitorStartup.log.std*"
Tag="StatsMonitor-Startup"
Severity="info"
Facility="local0")
input(type="imfile"
File="/var/log/vmware/applmgmt/PatchRunner.log"
Tag="PatchRunner"
Severity="info"
Facility="local0")
input(type="imfile"
File="/var/log/vmware/applmgmt/update_microservice.log"
Tag="update_microservice"
Severity="info"
Facility="local0")
input(type="imfile"
File="/var/log/vmware/applmgmt/vami.log"
Tag="vami"
Severity="info"
Facility="local0")
input(type="imfile"
File="/var/log/vmware/applmgmt/vcdb_pre_patch.*"
Tag="vcdb_pre_patch"
Severity="info"
Facility="local0")
input(type="imfile"
File="/var/log/vmware/dnsmasq.log"
Tag="dnsmasq"
Severity="info"
Facility="local0")
input(type="imfile"
File="/var/log/vmware/procstate"
Tag="procstate"
Severity="info"
Facility="local0")
input(type="imfile"
File="/var/log/vmware/applmgmt/backup.log"
Tag="applmgmt-backup"
Severity="info"
Facility="local0")
input(type="imfile"
File="/var/log/vmware/applmgmt/size.log"
Tag="applmgmt-size"
Severity="info"
Facility="local0")
input(type="imfile"
File="/var/log/vmware/applmgmt/restore.log"
Tag="applmgmt-restore"
Severity="info"
Facility="local0")
input(type="imfile"
File="/var/log/vmware/applmgmt/reconciliation.log"
Tag="applmgmt-reconciliation"
Severity="info"
Facility="local0")
input(type="imfile"
File="/var/log/vmware/applmgmt/pnid_change.log"
Tag="applmgmt-pnid-change"
Severity="info"
Facility="local0")

## 1.9 VCLD-70-000009 VAMI server binaries and libraries must be verified for their integrity. (Manual)

Level: CAT II

If the VAMI binaries have been modified from the default state when deployed as part of
the vCenter Server Appliance (VCSA), the system must be wiped and redeployed or
restored from backup.
VMware does not recommend or support recovering from such a state by reinstalling
RPMs or similar efforts.

## 1.10 VCLD-70-000010 VAMI must only load allowed server modules. (Manual)

Level: CAT II

Navigate to and open:
/opt/vmware/etc/lighttpd/lighttpd.conf
Configure the "server.modules" section to the following:
server.modules = (
"mod_access",
"mod_accesslog",
"mod_proxy",
"mod_cgi",
"mod_rewrite",
)
server.modules += ( "mod_magnet" )
Restart the service with the following command:

```text
# vmon-cli --restart applmgmt
```

## 1.11 VCLD-70-000011 VAMI must have Multipurpose Internet Mail Extensions (MIME) that invoke operating system shell programs disabled. (Manual)

Level: CAT II

Navigate to and open:
/opt/vmware/etc/lighttpd/lighttpd.conf
Remove any lines that reference ".sh" or ".csh" from the "mimetype.assign" section.
Restart the service with the following command:

```text
# vmon-cli --restart applmgmt
```

## 1.12 VCLD-70-000012 VAMI must explicitly disable Multipurpose Internet Mail Extensions (MIME) mime mappings based on "Content-Type". (Manual)

Level: CAT II

Navigate to and open:
/opt/vmware/etc/lighttpd/lighttpd.conf
Add or reconfigure the following value:
mimetype.use-xattr = "disable"
Restart the service with the following command:

```text
# vmon-cli --restart applmgmt
```

## 1.13 VCLD-70-000013 VAMI must remove all mappings to unused scripts. (Manual)

Level: CAT II

Navigate to and open:
/opt/vmware/etc/lighttpd/lighttpd.conf
Configure the "cgi.assign" section to the following:
cgi.assign = ( ".py" =\> "/usr/bin/python",
".cgi" =\>"/usr/bin/python" )
Restart the service with the following command:

```text
# vmon-cli --restart applmgmt
```

## 1.14 VCLD-70-000014 VAMI must have resource mappings set to disable the serving of certain file types. (Manual)

Level: CAT II

Navigate to and open:
/opt/vmware/etc/lighttpd/lighttpd.conf
Add or reconfigure the following value:
url.access-deny = ( "~", ".inc" )
Restart the service with the following command:

```text
# vmon-cli --restart applmgmt
```

## 1.15 VCLD-70-000015 VAMI must not have the Web Distributed Authoring (WebDAV) servlet installed. (Manual)

Level: CAT II

Navigate to and open:
/opt/vmware/etc/lighttpd/lighttpd.conf
Delete or comment out the "mod_webdav" line.
Note: The line may be in an included config and not in the parent config itself.
Restart the service with the following command:

```text
# vmon-cli --restart applmgmt
```

## 1.16 VCLD-70-000016 VAMI must prevent hosted applications from exhausting system resources. (Manual)

Level: CAT II

Navigate to and open:
/opt/vmware/etc/lighttpd/lighttpd.conf file.
Add or reconfigure the following value:
server.max-keep-alive-idle = 30
Restart the service with the following command:

```text
# vmon-cli --restart applmgmt
```

## 1.17 VCLD-70-000017 VAMI must protect the keystore from unauthorized access. (Manual)

Level: CAT II

At the command prompt, run the following commands:

```text
# chown root:root /etc/applmgmt/appliance/server.pem
# chmod 600 /etc/applmgmt/appliance/server.pem
```

## 1.18 VCLD-70-000018 VAMI must protect against or limit the effects of HTTP types of denial-of-service (DoS) attacks. (Manual)

Level: CAT II

Navigate to and open:
/opt/vmware/etc/lighttpd/lighttpd.conf
Add or reconfigure the following value:
server.max-fds = 2048
Restart the service with the following command:

```text
# vmon-cli --restart applmgmt
```

## 1.19 VCLD-70-000019 VAMI must set the encoding for all text Multipurpose Internet Mail Extensions (MIME) types to UTF-8. (Manual)

Level: CAT II

Navigate to and open:
/opt/vmware/etc/lighttpd/lighttpd.conf
Navigate to the "mimetype.assign" block.
Replace all the mappings whose assigned type is "text/*" with mappings for UTF-8
encoding. For example:
".log" =\> "text/plain; charset=utf-8",
".conf" =\> "text/plain; charset=utf-8",
".text" =\> "text/plain; charset=utf-8",
".txt" =\> "text/plain; charset=utf-8",
".spec" =\> "text/plain; charset=utf-8",
".dtd" =\> "text/xml; charset=utf-8",
".xml" =\> "text/xml; charset=utf-8",
Restart the service with the following command:

```text
# vmon-cli --restart applmgmt
```

## 1.20 VCLD-70-000020 VAMI must disable directory browsing. (Manual)

Level: CAT II

Navigate to and open:
/opt/vmware/etc/lighttpd/lighttpd.conf
Add or reconfigure the following value:
dir-listing.activate = "disable"
Restart the service with the following command:

```text
# vmon-cli --restart applmgmt
```

## 1.21 VCLD-70-000021 VAMI must not be configured to use "mod_status". (Manual)

Level: CAT II

Navigate to and open:
/opt/vmware/etc/lighttpd/lighttpd.conf.
Remove the line containing "mod_status".
Note: The line may be in an included config and not in the parent config.
Restart the service with the following command:

```text
# vmon-cli --restart applmgmt
```

## 1.22 VCLD-70-000022 VAMI must have debug logging disabled. (Manual)

Level: CAT II

Navigate to and open:
/opt/vmware/etc/lighttpd/lighttpd.conf
Add or reconfigure the following value:
debug.log-request-handling = "disable"
Restart the service with the following command:

```text
# vmon-cli --restart applmgmt
```

## 1.23 VCLD-70-000023 VAMI must be protected from being stopped by a nonprivileged user. (Manual)

Level: CAT II

Navigate to and open:
/usr/lib/systemd/system/vami-lighttp.service
Under the "[Service]" section, remove the line that beings with "User=".
Restart the service with the following command:

```text
# vmon-cli --restart applmgmt
```

## 1.24 VCLD-70-000024 VAMI must implement Transport Layer Security (TLS) 1.2 exclusively. (Manual)

Level: CAT II

Navigate to and open:
/opt/vmware/etc/lighttpd/lighttpd.conf
Replace all "ssl.use-*" lines with the following:
ssl.use-sslv2="disable"
ssl.use-sslv3="disable"
ssl.use-tlsv10="disable"
ssl.use-tlsv11="disable"
ssl.use-tlsv12="enable"
Restart the service with the following command:

```text
# vmon-cli --restart applmgmt
```

## 1.25 VCLD-70-000025 VAMI must force clients to select the most secure cipher. (Manual)

Level: CAT II

Navigate to and open:
/opt/vmware/etc/lighttpd/lighttpd.conf
Add or reconfigure the following setting:
ssl.honor-cipher-order = "enable"
Restart the service with the following command:

```text
# vmon-cli --restart applmgmt
```

## 1.26 VCLD-70-000026 VAMI must disable client-initiated Transport Layer Security (TLS) renegotiation. (Manual)

Level: CAT II

Navigate to and open:
/opt/vmware/etc/lighttpd/lighttpd.conf
Remove any setting for "ssl.disable-client-renegotiation".
Restart the service with the following command:

```text
# vmon-cli --restart applmgmt
```

## 1.27 VCLD-70-000027 VAMI must be configured to hide the server type and version in client responses. (Manual)

Level: CAT II

Navigate to and open:
/etc/applmgmt/appliance/lighttpd.conf
Add or reconfigure the following value:
server.tag = "vami"
Restart the service with the following command:

```text
# vmon-cli --restart applmgmt
```

## 1.28 VCLD-70-000056 VAMI must enable FIPS mode. (Manual)

Level: CAT I

Navigate to and open:
/opt/vmware/etc/lighttpd/lighttpd.conf
Add or reconfigure the following value:
server.fips-mode = "enable"
Restart the service with the following command:

```text
# vmon-cli --restart applmgmt
```
