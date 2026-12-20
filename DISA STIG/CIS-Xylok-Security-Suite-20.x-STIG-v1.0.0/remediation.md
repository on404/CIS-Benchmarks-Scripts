# Remediation steps - CIS Xylok Security Suite 20.x STIG Benchmark v1.0.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 XYLK-20-000001 Xylok Security Suite must limit system resources consumed by the application. (Manual)

Level: CAT II

Configure the Xylok Security Suite to limit CPU and memory usage using this procedure
on the host machine. As root, open /etc/xylok.conf in a text editor.
1. Add the following settings if not present. All settings should be in the format
"NAME=value". For example, the first required setting might appear as
"LIMIT_MEM=4096m" in the configuration file, with no quotes.
• LIMIT_MEM: Set to 2048m or greater, and less than 100 percent of the host
machine's memory.
• LIMIT_CPU: Set to 128 or greater, not to exceed 1000. This value can range
from 1 to 1024, where 1024 allows usage of 100 percent of the CPU.
2. Save configuration file.
3. Restart Xylok to apply settings:
systemctl restart xylok

## 1.2 XYLK-20-000003 Xylok Security Suite must initiate a session lock after a 15-minute period of inactivity. (Manual)

Level: CAT II

Set the session length:
1. As root, open /etc/xylok.conf in a text editor.
2. Add/Amend "SESSION_LENGTH=900" to the configuration file.
3. Restart Xylok to apply settings by executing the following:
systemctl restart xylok

## 1.3 XYLK-20-000005 Xylok Security Suite must expire a session upon browser closing. (Manual)

Level: CAT I

Set the session expiration:
1. As root, open /etc/xylok.conf in a text editor.
2. Add/Amend "SESSION_EXPIRE_AT_BROWSER_CLOSE=True" to the
configuration file.
3. Restart Xylok to apply settings by executing the following:
systemctl restart xylok

## 1.4 XYLK-20-000006 Xylok Security Suite must prevent access except through HTTPS. (Manual)

Level: CAT I

Add/Amend HTTP_ONLY to the configuration files:
1. As root, open /etc/xylok.conf in a text editor.
2. Add/Amend the following to the configuration file:
HTTP_ONLY=false
3. Restart Xylok to apply settings by executing the following:
systemctl restart xylok

## 1.5 XYLK-20-000009 Xylok Security Suite must use a centralized user management solution. (Manual)

Level: CAT I

The below procedure assumes an AD server hosted on Windows Server. For AD login
using Azure AD, refer to the current Xylok Security Suite manual. Additional advice for
AD configuration can also be found in the Xylok manual.
Configure the Xylok Security Suite to use Active Directory login using this procedure on
the host machine:
1. As root, open /etc/xylok.conf in a text editor.
2. Add the following settings if not present. All settings should be in the format
"NAME=value". For example, the first required setting will appear as
"AD_SIGN_IN=True" in the configuration file, with no quotes.
• AD_SIGN_IN: use the value "True"
• XYLOK_HOST: set to domain name used to access server on network
• AD_CLIENT_ID: This is the value displayed on the ADFS server as ClientId
when executing the Add-AdfsClient command
• AD_SERVER: The fully qualified domain name (FQDN) of the ADFS server
• AD_AUDIENCE: Set this to the value of the aud claim your ADFS server sends
back in the JWT token. If this is a URL, it will be the same as the
RELYING_PARTY_ID .
• AD_RELYING_PARTY_ID: Set this to the Relying Party Trust identifier value of
the Relying Party Trust (2012) or Web application (2016) configured in ADFS.
3. Save the configuration file.
4. Restart Xylok to apply settings:
systemctl restart xylok
5. In a web browser on a system with access to Xylok, go to https:///oauth2/login. If
SSO is configured correctly, it will redirect to the organization's sign-on page.

## 1.6 XYLK-20-000020 Xylok Security Suite must display the Standard Mandatory DOD Notice and Consent Banner before granting access. (Manual)

Level: CAT II

Add banner to the configuration files:
1. As root, open /etc/xylok.conf in a text editor.
2. Add/Amend the following to the configuration file:
BANNER=You are accessing a U.S. Government (USG) Information System (IS)
that is provided for USG-authorized use only.\nBy using this IS (which includes
any device attached to this IS), you consent to the following conditions:\n-The
USG routinely intercepts and monitors communications on this IS for purposes
including, but not limited to, penetration testing, COMSEC monitoring, network
operations and defense, personnel misconduct (PM), law enforcement (LE), and
counterintelligence (CI) investigations.\n\n- At any time, the USG may inspect
and seize data stored on this IS.\n\n- Communications using, or data stored on,
this IS are not private, are subject to routine monitoring, interception, and search,
and may be disclosed or used for any USG-authorized purpose.\n\n- This IS
includes security measures (e.g., authentication and access controls) to protect
USG interests—not for your personal benefit or privacy.\n\n- Notwithstanding the
above, using this IS does not constitute consent to PM, LE or CI investigative
searching or monitoring of the content of privileged communications, or work
product, related to personal representation or services by attorneys,
psychotherapists, or clergy, and their assistants. Such communications and work
product are private and confidential. See User Agreement for details.
3. Restart Xylok to apply settings by executing the following:
systemctl restart xylok

## 1.7 XYLK-20-000043 Xylok Security Suite must protect audit information from any type of unauthorized access. (Manual)

Level: CAT II

As root, remove all global permissions for Xylok's log files by running:
chmod -R 0770 /var/log/xylok/

## 1.8 XYLK-20-000051 Xylok Security Suite must be running a supported version. (Manual)

Level: CAT I

Update Xylok Security Suite to the latest version.
Follow the instructions found here: https://app.xylok.io/docs/01-server-
admin/installation/updating/.

## 1.9 XYLK-20-000052 The Xylok Security Suite READONLY configuration must be True. (Manual)

Level: CAT II

Revert Xylok to its default read-only configuration:
1. As root, open /etc/xylok.conf in a text editor.
2. Add/Amend "READONLY=True" to the configuration file.
3. Restart Xylok to apply settings:
systemctl restart xylok

## 1.10 XYLK-20-000053 Xylok Security Suite must disable nonessential capabilities. (Manual)

Level: CAT II

Revert Xylok to its default configuration, which disables the post-processing test API:
1. As root, open /etc/xylok.conf in a text editor.
2. Delete any ENABLE_PP_TEST_API lines from configuration file.
3. Restart Xylok to apply settings:
systemctl restart xylok

## 1.11 XYLK-20-000109 The Xylok Security Suite configuration for DEBUG must be False. (Manual)

Level: CAT II

Set DEBUG:
1. As root, open /etc/xylok.conf in a text editor.
2. Add/Amend "DEBUG=False" to the configuration file.
3. Restart Xylok to apply settings by executing the following:
systemctl restart xylok

## 1.12 XYLK-20-000137 Xylok Security Suite must not allow local user or groups. (Manual)

Level: CAT II

Delete unused or local groups/users.
1. As a logged in administrator in Xylok, navigate to User Menu \>\> Database Admin
\>\> Users.
2. Select User(s) to delete.
3. Click on down arrow in "Action".
4. Select "Delete selected users"
5. Click "Go".
6. Click "Yes, I'm sure".
7. Delete Group.
8. As a logged in administrator in Xylok, navigate to User Menu \>\> Database Admin
\>\> Groups.
9. Select Group(s) to delete.
10. Click on down arrow in "Action".
11. Select "Delete selected users".
12. Click "Go".
13. Click "Yes, I'm sure".

## 1.13 XYLK-20-000161 The Xylok Security Suite configuration file must be protected. (Manual)

Level: CAT II

As root, correct permissions for xylok.conf by running:

```text
# chmod 0644 /etc/xylok.conf
```

## 1.14 XYLK-20-000162 Xylok Security Suite must audit the enforcement actions used to restrict access associated with changes to it. (Manual)

Level: CAT II

Setting up auditing of a file in RHEL 8 involves using the auditd service and creating
specific audit rules. Below are the steps to set up auditing for /etc/xylok.conf:
1. Ensure that the audit package is installed on your system by running the
following:
sudo dnf install audit
2. Start the auditd service if it is not already running:
sudo systemctl start auditd
3. Enable the service to start automatically on boot:
sudo systemctl enable auditd
4. Create an Audit Rule for the /etc/xylok.conf File:
sudo auditctl -w /etc/xylok.conf -p warx -k xylok_config
5. Make the Audit Rule Persistent (optional):
The rule set using auditctl will be active only until the next reboot. To make it
persistent, add it to the /etc/audit/rules.d/audit.rules file.
Open the file in a text editor:
sudo vi /etc/audit/rules.d/audit.rules
Add the rule at the end of the file:
-w /etc/xylok.conf -p warx -k xylok_config
6. After making the rule persistent, restart the audit service to apply the changes:
sudo systemctl restart auditd
7. The events related to the audited file will be recorded in /var/log/audit/audit.log.
To view the logs, use the ausearch command:
sudo ausearch -k xylok_config
8. To confirm that the rule is in place, list all current audit rules with:
sudo auditctl -l

## 1.15 XYLK-20-000191 Xylok Security Suite must only allow the use of DOD Public Key Infrastructure (PKI) established certificate authorities (CAs) for verification of the establishment of protected sessions. (Manual)

Level: CAT II

Generate or acquire certificates from DOD PKI (or other approved source).
Remove all files in /opt/xylok/certs.
Place new certificate in PEM format at /opt/xylok/certs/cert.crt.
Place new private key in PEM format at /opt/xylok/certs/key.key.
Restart Xylok:
systemctl restart xylok

## 1.16 XYLK-20-000199 Xylok Security Suite must maintain the confidentiality and disable the use of SMTP. (Manual)

Level: CAT I

Set USE_SMTP:
1. As root, open /etc/xylok.conf in a text editor.
2. Add/Amend "USE_SMTP=False" to the configuration file.
3. Restart Xylok to apply settings by executing the following:
systemctl restart xylok

## 1.17 XYLK-20-000244 Xylok Security Suite must use a valid DOD-issued certification. (Manual)

Level: CAT II

1. Obtain DOD root certificate authority (CA)-signed certificate for the domain or
generate a certificate using other approved provider.
2. Install the certificate in x509 format at /opt/xylok/certs/cert.crt
3. Restart Xylok: systemctl restart xylok

## 1.18 XYLK-20-000291 Xylok Security Suite must use a central log server for auditing records. (Manual)

Level: CAT I

Create /etc/rsyslog.d/100-xylok.conf with these contents, ensuring the final line points to
a valid syslog server.
$ModLoad imfile
$InputFileName /var/log/xylok/api/current
$InputFileTag xylok-api:
$InputFileStateFile /tmp/xylok-api-log-state
$InputFileSeverity info
$InputFileFacility local3
$InputRunFileMonitor
$InputFileName /var/log/xylok/db/current
$InputFileTag xylok-db:
$InputFileStateFile /tmp/xylok-db-log-state
$InputFileSeverity info
$InputFileFacility local3
$InputRunFileMonitor
$InputFileName /var/log/xylok/mx/current
$InputFileTag xylok-mx:
$InputFileStateFile /tmp/xylok-mx-log-state
$InputFileSeverity info
$InputFileFacility local3
$InputRunFileMonitor
$InputFileName /var/log/xylok/primary/current
$InputFileTag xylok-primary:
$InputFileStateFile /tmp/xylok-primary-log-state
$InputFileSeverity info
$InputFileFacility local3
$InputRunFileMonitor
$InputFileName /var/log/xylok/web/current
$InputFileTag xylok-web:
$InputFileStateFile /tmp/xylok-web-log-state
$InputFileSeverity info
$InputFileFacility local3
$InputRunFileMonitor
$InputFileName /var/log/xylok/worker/current
$InputFileTag xylok-worker:
$InputFileStateFile /tmp/xylok-worker-log-state
$InputFileSeverity info
$InputFileFacility local3
$InputRunFileMonitor
Restart rsyslog to apply changes:
sudo systemctl restart rsyslog

## 1.19 XYLK-20-000334 Xylok Security Suite must protect application-specific data. (Manual)

Level: CAT II

As root, correct permissions for xylok.conf by running:

```text
# chmod -R 0755  /var/lib/xylok
# chmod -R 0700 /var/lib/xylok/data/db
```
