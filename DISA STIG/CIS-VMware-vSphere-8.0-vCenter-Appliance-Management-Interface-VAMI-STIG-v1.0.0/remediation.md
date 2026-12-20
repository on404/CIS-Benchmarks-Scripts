# Remediation steps - CIS VMware vSphere 8.0 vCenter Appliance Management Interface (VAMI) STIG Benchmark v1.0.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 VCLD-80-000001 The vCenter VAMI service must limit the number of allowed simultaneous session requests. (Manual)

Level: CAT II

Navigate to and open:
/var/lib/vmware/cap-lighttpd/lighttpd.conf
Add or reconfigure the following value:
server.max-connections = 1024
Restart the service with the following command:
systemctl restart cap-lighttpd

## 1.2 VCLD-80-000004 The vCenter VAMI service must use cryptography to protect the integrity of remote sessions. (Manual)

Level: CAT II

Navigate to and open:
/opt/vmware/etc/lighttpd/applmgmt-lighttpd.conf
Add or reconfigure the following value:
ssl.engine = "enable"
Restart the service with the following command:
systemctl restart cap-lighttpd

## 1.3 VCLD-80-000005 The vCenter VAMI service must generate information to monitor remote access. (Manual)

Level: CAT II

Navigate to and open:
/opt/vmware/etc/lighttpd/applmgmt-lighttpd.conf
Add the following value in the "server.modules" section:
mod_accesslog
The result should be similar to the following:
server.modules += ("mod_accesslog", "mod_cgi", "mod_magnet", "mod_rewrite")
Restart the service with the following command:
systemctl restart cap-lighttpd

## 1.4 VCLD-80-000010 The vCenter VAMI service must produce log records containing sufficient information to establish what type of events occurred. (Manual)

Level: CAT II

Navigate to and open:
/var/lib/vmware/cap-lighttpd/lighttpd.conf
Comment any existing accesslog.format lines by adding a "" at the beginning of the line.
Restart the service with the following command:
systemctl restart cap-lighttpd

## 1.5 VCLD-80-000019 The vCenter VAMI service log files must only be accessible by privileged users. (Manual)

Level: CAT II

At the command prompt, run the following commands for log files under
/opt/vmware/var/log/lighttpd/:
chmod o-w
chown lighttpd:lighttpd
At the command prompt, run the following commands for all other log files:
chmod o-w
chown root:root
Note: Substitute with the listed file.

## 1.6 VCLD-80-000022 The vCenter VAMI service must off-load log records onto a different system or media from the system being logged. (Manual)

Level: CAT II

Navigate to and open:
/etc/vmware-syslog/vmware-services-applmgmt.conf
Create the file if it does not exist.
Set the contents of the file as follows:
applmgmt.log
input(type="imfile"
File="/var/log/vmware/applmgmt/applmgmt.log"
Tag="applmgmt"
Severity="info"
Facility="local0")
applmgmt-audit.log
input(type="imfile"
File="/var/log/vmware/applmgmt-audit/applmgmt-audit.log"
Tag="applmgmt-audit"
Severity="info"
Facility="local0")
applmgmt-backup-restore-audit.log
input(type="imfile"
File="/var/log/vmware/applmgmt-audit/applmgmt-br-audit.log"
Tag="applmgmt-br-audit"
Severity="info"
Facility="local0")
vami-access.log
input(type="imfile"
File="/opt/vmware/var/log/lighttpd/access.log"
Tag="vami-access"
Severity="info"
Facility="local0")
vami-error.log
input(type="imfile"
File="/opt/vmware/var/log/lighttpd/error.log"
Tag="vami-error"
Severity="info"
Facility="local0")
dcui.log
input(type="imfile"
File="/var/log/vmware/applmgmt/dcui.log"
Tag="dcui"
Severity="info"
Facility="local0")
detwist.log
input(type="imfile"
File="/var/log/vmware/applmgmt/detwist.log"
Tag="detwist"
Severity="info"
Facility="local0")
firewall-reload.log
input(type="imfile"
File="/var/log/vmware/applmgmt/firewall-reload.log"
Tag="firewall-reload"
Severity="info"
Facility="local0")
applmgmt_vmonsvc.std*
input(type="imfile"
File="/var/log/vmware/applmgmt/applmgmt_vmonsvc.std*"
Tag="applmgmt_vmonsvc"
Severity="info"
Facility="local0")
backupSchedulerCron
input(type="imfile"
File="/var/log/vmware/applmgmt/backupSchedulerCron.log"
Tag="backupSchedulerCron"
Severity="info"
Facility="local0")
progress.log
input(type="imfile"
File="/var/log/vmware/applmgmt/progress.log"
Tag="progress"
Severity="info"
Facility="local0")
statsmoitor-alarms
input(type="imfile"
File="/var/log/vmware/statsmon/statsmoitor-alarms.log"
Tag="statsmoitor-alarms"
Severity="info"
Facility="local0")
StatsMonitor
input(type="imfile"
File="/var/log/vmware/statsmon/StatsMonitor.log"
Tag="StatsMonitor"
Severity="info"
Facility="local0")
StatsMonitorStartup.log.std*
input(type="imfile"
File="/var/log/vmware/statsmon/StatsMonitorStartup.log.std*"
Tag="StatsMonitor-Startup"
Severity="info"
Facility="local0")
PatchRunner
input(type="imfile"
File="/var/log/vmware/applmgmt/PatchRunner.log"
Tag="PatchRunner"
Severity="info"
Facility="local0")
update_microservice
input(type="imfile"
File="/var/log/vmware/applmgmt/update_microservice.log"
Tag="update_microservice"
Severity="info"
Facility="local0")
vami
input(type="imfile"
File="/var/log/vmware/applmgmt/vami.log"
Tag="vami"
Severity="info"
Facility="local0")
vcdb_pre_patch
input(type="imfile"
File="/var/log/vmware/applmgmt/vcdb_pre_patch.*"
Tag="vcdb_pre_patch"
Severity="info"
Facility="local0")
dnsmasq.log
input(type="imfile"
File="/var/log/vmware/dnsmasq.log"
Tag="dnsmasq"
Severity="info"
Facility="local0")
procstate
input(type="imfile"
File="/var/log/vmware/procstate"
Tag="procstate"
Severity="info"
Facility="local0")
backup.log
input(type="imfile"
File="/var/log/vmware/applmgmt/backup.log"
Tag="applmgmt-backup"
Severity="info"
Facility="local0")
size.log
input(type="imfile"
File="/var/log/vmware/applmgmt/size.log"
Tag="applmgmt-size"
Severity="info"
Facility="local0")
restore.log
input(type="imfile"
File="/var/log/vmware/applmgmt/restore.log"
Tag="applmgmt-restore"
Severity="info"
Facility="local0")
reconciliation.log
input(type="imfile"
File="/var/log/vmware/applmgmt/reconciliation.log"
Tag="applmgmt-reconciliation"
Severity="info"
Facility="local0")
pnid_change.log
input(type="imfile"
File="/var/log/vmware/applmgmt/pnid_change.log"
Tag="applmgmt-pnid-change"
Severity="info"
Facility="local0")

## 1.7 VCLD-80-000031 The vCenter VAMI service must explicitly disable Multipurpose Internet Mail Extensions (MIME) mime mappings based on "Content-Type". (Manual)

Level: CAT II

Navigate to and open:
/var/lib/vmware/cap-lighttpd/lighttpd.conf
Add or reconfigure the following value:
mimetype.use-xattr = "disable"
Restart the service with the following command:
systemctl restart cap-lighttpd

## 1.8 VCLD-80-000033 The vCenter VAMI service must have resource mappings set to disable the serving of certain file types. (Manual)

Level: CAT II

Navigate to and open:
/var/lib/vmware/cap-lighttpd/lighttpd.conf
Add or reconfigure the following value:
url.access-deny = ( "~", ".inc" )
Restart the service with the following command:
systemctl restart cap-lighttpd

## 1.9 VCLD-80-000034 The vCenter VAMI service must have Web Distributed Authoring (WebDAV) disabled. (Manual)

Level: CAT II

Navigate to and open:
/var/lib/vmware/cap-lighttpd/lighttpd.conf
Delete or comment out the "mod_webdav" line.
Note: The line may be in an included config and not in the parent config itself.
Restart the service with the following command:
systemctl restart cap-lighttpd

## 1.10 VCLD-80-000035 The vCenter VAMI service must protect system resources and privileged operations from hosted applications. (Manual)

Level: CAT II

Navigate to and open:
/var/lib/vmware/cap-lighttpd/lighttpd.conf file.
Add or reconfigure the following value:
server.max-keep-alive-idle = 30
Restart the service with the following command:
systemctl restart cap-lighttpd

## 1.11 VCLD-80-000040 The vCenter VAMI service must restrict access to the web server's private key. (Manual)

Level: CAT II

At the command prompt, run the following commands:
chown root:root /etc/applmgmt/appliance/server.pem
chmod 600 /etc/applmgmt/appliance/server.pem

## 1.12 VCLD-80-000060 The vCenter VAMI service must restrict the ability of users to launch denial-of-service (DoS) attacks against other information systems or networks. (Manual)

Level: CAT II

Navigate to and open:
/var/lib/vmware/cap-lighttpd/lighttpd.conf
Add or reconfigure the following value:
server.max-fds = 2048
Restart the service with the following command:
systemctl restart cap-lighttpd

## 1.13 VCLD-80-000061 The vCenter VAMI service must set the encoding for all text mime types to UTF-8. (Manual)

Level: CAT II

Navigate to and open:
/var/lib/vmware/cap-lighttpd/lighttpd.conf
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
systemctl restart cap-lighttpd

## 1.14 VCLD-80-000062 The vCenter VAMI service must disable directory listing. (Manual)

Level: CAT II

Navigate to and open:
/var/lib/vmware/cap-lighttpd/lighttpd.conf
Add or reconfigure the following value:
dir-listing.activate = "disable"
Restart the service with the following command:
systemctl restart cap-lighttpd

## 1.15 VCLD-80-000063 The vCenter VAMI service must not be configured to use the "mod_status" module. (Manual)

Level: CAT II

Navigate to and open:
/var/lib/vmware/cap-lighttpd/lighttpd.conf.
Remove the line containing "mod_status".
Note: The line may be in an included config and not in the parent config.
Restart the service with the following command:
systemctl restart cap-lighttpd

## 1.16 VCLD-80-000064 The vCenter VAMI service must have debug logging disabled. (Manual)

Level: CAT II

Navigate to and open:
/var/lib/vmware/cap-lighttpd/lighttpd.conf
Add or reconfigure the following value:
debug.log-request-handling = "disable"
Restart the service with the following command:
systemctl restart cap-lighttpd

## 1.17 VCLD-80-000097 The vCenter VAMI service must disable client initiated TLS renegotiation. (Manual)

Level: CAT II

Navigate to and open:
/var/lib/vmware/cap-lighttpd/lighttpd.conf
Remove any setting for "ssl.disable-client-renegotiation".
Restart the service with the following command:
systemctl restart cap-lighttpd

## 1.18 VCLD-80-000098 The vCenter VAMI service must be configured to hide the server type and version in client responses. (Manual)

Level: CAT II

Navigate to and open:
/opt/vmware/etc/lighttpd/applmgmt-lighttpd.conf
Add or reconfigure the following value:
server.tag = "vami"
Restart the service with the following command:
systemctl restart cap-lighttpd

## 1.19 VCLD-80-000099 The vCenter VAMI service must implement HTTP Strict Transport Security (HSTS). (Manual)

Level: CAT II

Navigate to and open:
/opt/vmware/etc/lighttpd/applmgmt-lighttpd.conf
If header "Strict-Transport-Security" is not present, add the following line to the end of
the file:
setenv.add-response-header += ("Strict-Transport-Security" =\> "max-age=31536000;
includeSubDomains; preload")
If header "Strict-Transport-Security" is present and not set to "Deny", update the value
as shown below:
"Strict-Transport-Security" =\> "max-age=31536000; includeSubDomains; preload",
Note: The last line in the parameter does not need a trailing comma if part of a multi-line
configuration.
Restart the service with the following command:
systemctl restart cap-lighttpd

## 1.20 VCLD-80-000100 The vCenter VAMI service must implement prevent rendering inside a frame or iframe on another site. (Manual)

Level: CAT II

Navigate to and open:
/opt/vmware/etc/lighttpd/applmgmt-lighttpd.conf
If header "X-Frame-Options" is not present, add the following line to the end of the file:
setenv.add-response-header += ("X-Frame-Options" =\> "Deny")
If header "X-Frame-Options" is present and not set to "Deny", update the value as
shown below:
"X-Frame-Options" =\> "Deny",
Note: The last line in the parameter does not need a trailing comma if part of a multi-line
configuration.
Restart the service with the following command:
systemctl restart cap-lighttpd

## 1.21 VCLD-80-000101 The vCenter VAMI service must protect against MIME sniffing. (Manual)

Level: CAT II

Navigate to and open:
/opt/vmware/etc/lighttpd/applmgmt-lighttpd.conf
If header "X-Content-Type-Options" is not present, add the following line to the end of
the file:
setenv.add-response-header += ("X-Content-Type-Options" =\> "nosniff")
If header "X-Content-Type-Options" is present and not set to "nosniff", update the value
as shown below:
"X-Content-Type-Options" =\> "nosniff",
Note: The last line in the parameter does not need a trailing comma if part of a multi-line
configuration.
Restart the service with the following command:
systemctl restart cap-lighttpd

## 1.22 VCLD-80-000102 The vCenter VAMI service must enable Content Security Policy. (Manual)

Level: CAT II

Navigate to and open:
/opt/vmware/etc/lighttpd/applmgmt-lighttpd.conf
If header "Content-Security-Policy" is not present, add the following line to the end of
the file:
setenv.add-response-header += ("Content-Security-Policy" =\> "default-src 'self'; img-src
'self' data: https://vcsa.vmware.com; font-src 'self' data:; object-src 'none'; style-src 'self'
'unsafe-inline'")
If header "Content-Security-Policy" is present and not set to "default-src 'self'; img-src
'self' data: https://vcsa.vmware.com; font-src 'self' data:; object-src 'none'; style-src 'self'
'unsafe-inline'", update the value as shown below:
"Content-Security-Policy" =\> "default-src 'self'; img-src 'self' data:
https://vcsa.vmware.com; font-src 'self' data:; object-src 'none'; style-src 'self' 'unsafe-
inline'",
Note: The last line in the parameter does not need a trailing comma if part of a multi-line
configuration.
Restart the service with the following command:
systemctl restart cap-lighttpd
