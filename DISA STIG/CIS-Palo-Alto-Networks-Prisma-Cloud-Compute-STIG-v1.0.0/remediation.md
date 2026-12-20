# Remediation steps - CIS Palo Alto Networks Prisma Cloud Compute STIG Benchmark v1.0.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 CNTR-PC-000020 Prisma Cloud Compute Console must use TLS 1.2 for user interface and API access. Communication TCP ports must adhere to the Ports, Protocols, and Services Management Category Assurance Levels (PSSM CAL). (Manual)

Level: CAT I

For Kubernetes deployment:
Edit the deployment.apps/twistlock-console.
Find the - name: MANAGEMENT_PORT_HTTP setting
Remove the value assignment (e.g., 8081):
- name: MANAGEMENT_PORT_HTTP
value: "8081"
Save and exit the editing session. The Console will restart automatically.
For Docker deployment:
Modify the twistlock.cfg located in the extracted release tar directory.
Remove the value assignment for the MANAGEMENT_PORT_HTTP= variable.
Redeploy the Console using the twistlock.sh script located in the extracted release tar
directory.

```text
$ sudo ./twisltock.sh -sy onebox
```

## 1.2 CNTR-PC-000030 Access to Prisma Cloud Compute must be managed based on user need and least privileged using external identity providers for authentication and grouping to role-based assignments when possible. (Manual)

Level: CAT II

Configure Prisma Cloud Console for SAML-based authentication in which the SAML IdP
enforces multifactor authentication (e.g., x509/smartcard authentication).
Navigate to Prisma Cloud Compute Console's Manage \>\> Authentication \>\> Identity
Providers:
• Click "Add provider".
• For Protocol, select "SAML".
• For Identity provider, select provider.
• Configure the settings and click "Save".
• SAML settings = Enabled
•
• Configure an SAML identity provider that enforces privileged account multifactor
authentication for the Prisma Cloud Compute service provider.

## 1.3 CNTR-PC-000120 Users requiring access to Prisma Cloud Compute's Credential Store must be assigned and accessed by the appropriate role holders. (Manual)

Level: CAT II

Navigate to Prisma Cloud Compute Console's \>\> Manage \>\> Authentication \>\> Users
tab.
• Set the users' role assignments to the ones who have the authority to review the
audit data.
• Assign roles to all users and groups.
• Assign administrator and operator roles only to the users requiring the rights to
modify the Prisma Cloud Compute's Credential Store.
• Remove the Administrator or Operator role for users who do not require access.
Navigate to Prisma Cloud Compute Console's \>\> Manage \>\> Authentication \>\> Groups
tab.
• Set the groups' role assignments to the ones who have the authority to review
audit data.
• Assign roles to all users and groups.
• Set the groups' Administrator and Operator role assignments to only to the
groups requiring the rights to modify the Prisma Cloud Compute's Credential
Store.
Adjust user, group, and Collection assignments to align with organizational policies.

## 1.4 CNTR-PC-000130 Prisma Cloud Compute Collections must be used to partition views and enforce organizational-defined need-to-know access. (Manual)

Level: CAT II

Navigate to Prisma Cloud Compute Console's \>\> Manage \>\> Collections and Tags \>\>
Collections tab.
Create a collection:
• Click "Add Collection".
• Enter a name and description and then specify a filter to target specific
resources.
• Click "Save".

## 1.5 CNTR-PC-000140 Prisma Cloud Compute Cloud Native Network Firewall (CNNF) automatically monitors layer 4 (TCP) intercontainer communications. Enforcement policies must be created. (Manual)

Level: CAT I

Navigate to Prisma Cloud Compute Console's \>\> Radars \>\> Settings.
Set Container network monitoring to "enabled".
Set Host network monitoring to "enabled".

## 1.6 CNTR-PC-000240 Prisma Cloud Compute Defender must be deployed to containerization nodes that are to be monitored. (Manual)

Level: CAT II

Navigate to Prisma Cloud Compute Console's \>\> Manage \>\> Defenders \>\> Manage
tab.
Deploy Defender to containerization node:
• Select the method of Defender deployment.
• Configure the Defender policy.

## 1.7 CNTR-PC-000260 Prisma Cloud Compute must be configured for forensic data collection. (Manual)

Level: CAT II

Navigate to Prisma Cloud Compute Console's \>\> Manage \>\> System \>\> Forensics tab.
Set "Forensics data collection" to "enabled".

## 1.8 CNTR-PC-000290 The configuration integrity of the container platform must be ensured and runtime policies must be configured. (Manual)

Level: CAT I

Enable runtime policies.
Navigate to Prisma Cloud Compute Console's Defend \>\> Runtime.
Click the tab to be edited.
To add policy (for Host or App-Embedded policy):
• Click "Add rule".
• Enter rule name.
• Scope = All
• Accept the defaults and click "Save".
To enable policy:
• Click the rule's three-dot menu.
• Set to "Enable".
To change scope, click the rule row:
• Change the policy scope to "All".
• Click "Save".
To add container policy:
• Select the "Container policy" tab.
• Set "Enable automatic runtime learning" to "On".
To create a new runtime rule:
• Click "Add rule".
• Configure the following settings:
• Enter rule name
• Scope = All
Select the "Anti-malware" tab.
Set the following:
• Prisma Cloud advanced threat protection = on
• Kubernetes attacks = on
• Suspicious queries to cloud provider APIs = on
Select the "Process" tab.
Set the following:
Process monitoring = enabled
Select the "Network" tab.
Set the following:
IP connectivity = enabled
Select the "File system" tab.
Set the following:
• File system monitoring = enabled
• Accept the defaults and click "Save".
Select the "App-Embedded policy" tab.
• Click the rule's three-dot menu. Set to "Enable".
• Click the rule name row.
• Change the scope to "All".
• Click "Save".
Create a new runtime rule:
• Click "add rule."
• Enter rule name.
• Scope = All
• Accept the defaults and click "Save".
Select the "Host policy" tab.
• Click the rule's three-dot menu. Set to "Enable".
• Click the rule name row.
• Change the scope to "All".
• Click "Save".
• Click "Add rule".
• Enter rule name.
• Scope = All
• Select the "Activities" tab.
• Set the following:
• Host activity monitoring ="Enabled"
• Docker commands = "On"
• New sessions spawned by sshd = "On"
• Commands run with sudo or su = "On"
• Log activity from background apps = "On"
• Track SSH events = "On"
• Accept the defaults and click "Save".

## 1.9 CNTR-PC-000310 Prisma Cloud Compute must be configured to send events to the hosts' syslog. (Manual)

Level: CAT II

Navigate to Prisma Cloud Compute Console's \>\> Manage \>\> Alerts \>\> Logging tab.
Set Syslog to "enabled".
Select the "Manage" tab.
Click "Add profile".
Complete the form based on the organization. At a minimum, the following Alert triggers
must be selected:
• Host vulnerabilities.
• Image vulnerabilities.
Click "Save".

## 1.10 CNTR-PC-000450 The configuration integrity of the container platform must be ensured and compliance policies must be configured. (Manual)

Level: CAT I

Enable compliance policies.
Navigate to Prisma Cloud Compute Console's Defend \>\> Compliance and click tab to
be edited.
To add rule:
• Click "Add rule."
• Enter rule name.
• Scope = All
• Accept the defaults and click "Save".
Click the rule's three-dot menu. Set to "Enable".
Click the rule row.
• Change the policy scope to "All".
• Click "Save".

## 1.11 CNTR-PC-000430 Prisma Cloud Compute host compliance baseline policies must be set. (Manual)

Level: CAT I

Navigate to Prisma Cloud Compute Console's \>\> Defend \>\> Compliance \>\> Hosts tab
\>\> Running hosts tab.
Add Rule:
• Click "Add rule".
• Name = "Default - alert on critical and high"
• Scope = "All"
• Change Action to the values shown below (Change Action).
• Accept the other defaults and click "Save".
Change Action:
• Click "Rule name".
• \<Filter on Rule ID\>
ID = 8112 - Description (--anonymous-auth argument is set to false (kube-apiserver) -
master node)
• Change Action to "Alert" or "Block" (based on organizational needs).
• Click "Save".
ID = 8212 - Description (--anonymous-auth argument is set to false (kubelet) - worker
node)
• Change Action to "Alert" or "Block" (based on organizational needs).
• Click "Save".
ID = 8311 - Description (--anonymous-auth argument is set to false (federation-
apiserver)).
• Change Action to "Alert" or "Block" (based on organizational needs).
• Click "Save".
ID = 81427 - Description (Kubernetes PKI directory and file ownership is set to
root:root).
• Change Action to "Alert" or "Block" (based on organizational needs).
• Click "Save".
ID = 81428 - Description (Kubernetes PKI certificate file permissions are set to 644 or
more restrictive).
• Change Action to "Alert" or "Block" (based on organizational needs).
• Click "Save".
ID = 8214 - Description (--client-ca-file argument is set as appropriate (kubelet)).
• Change Action to "Alert" or "Block" (based on organizational needs).
• Click "Save".
ID = 8227 - Description (certificate authorities file permissions are set to 644 or more
restrictive (kubelet)).
• Change Action to "Alert" or "Block" (based on organizational needs).
• Click "Save".
ID = 8115 - Description (--kubelet-https argument is set to true (kube-apiserver))
• Change Action to "Alert" or "Block" (based on organizational needs).
• Click "Save".
ID = 8116 - Description (--insecure-bind-address argument is not set (kube-apiserver)).
• Change Action to "Alert" or "Block" (based on organizational needs).
• Click "Save".
ID = 8117 - Description (--insecure-port argument is set to 0 (kube-apiserver) can
determine if the Kubernetes API is configured to only listen on the TLS enabled port
(TCP 6443)).
• Change Action to "Alert" or "Block" (based on organizational needs).
• Click "Save".
ID = 8118 - Description (--secure-port argument is not set to 0 (kube-apiserver)).
• Change Action to "Alert" or "Block" (based on organizational needs).
• Click "Save".
ID = 81122 - Description (--kubelet-certificate-authority argument is set as appropriate
(kube-apiserver)).
• Change Action to "Alert" or "Block" (based on organizational needs).
• Click "Save".
ID = 81123 - Description (--kubelet-client-certificate and --kubelet-client-key arguments
are set as appropriate (kube-apiserver)).
ID = 81129 - Description (--tls-cert-file and --tls-private-key-file arguments are set as
appropriate (kube-apiserver)).
• Change Action to "Alert" or "Block" (based on organizational needs).
• Click "Save".
ID = 82112 - Description (--tls-cert-file and --tls-private-key-file arguments are set as
appropriate (kubelet)).
• Change Action to "Alert" or "Block" (based on organizational needs).
• Click "Save".
ID = 81141 - Description (--authorization-mode argument includes RBAC (kube-
apiserver)).
• Change Action to "Alert" or "Block" (based on organizational needs).
• Click "Save".

## 1.12 CNTR-PC-000480 Images stored within the container registry must contain only images to be run as containers within the container platform. (Manual)

Level: CAT II

Navigate to Prisma Cloud Compute Console's \>\> Defend \>\> Compliance \>\> Trusted
Images tab.
Select the "Trust groups" tab.
Create a trusted group:
• Click "Add Group".
• Name: "IronBank"
• Specify a registry or repository: https://ironbank.dso.mil
• Click "Add to group".
• Specify a registry or repository: https://registry1.dso.mil/
• (There are two group images total.)
• Click "Save".
Select the "Policy" tab.
Set the Trusted Images Rules to "on".
If a rule does not exist:
• Click "Add rule".
• Rule name = "IronBank"
• Scope = "All"
Allowed:
• Click "Select groups".
• Select "IronBank".
• Click "Apply".
• Keep all defaults and click "Save".
Enable policy:
• Click the "Default - alert all components" policy three-dot menu.
• Set to "Enable".
Policy row scope:
• Click the policy rows.
• Change the policy scope to all images and containers within the intended
monitored environment.
• Click "Save".

## 1.13 CNTR-PC-000500 Prisma Cloud Compute must use TCP ports above 1024. (Manual)

Level: CAT II

For Kubernetes deployment:
Edit the deployment.apps/twistlock-console.
Find the - name: TargetPorts below 1024.
Change to port number above 1024.
Save and exit the editing session. The Console will restart automatically.
For Docker deployment:
Modify the twistlock.cfg located in the extracted release tar directory.
Change any port assignment below 1024 to above 1024:
MANAGEMENT_PORT_HTTP=
MANAGEMENT_PORT_HTTPS=8083
COMMUNICATION_PORT=8084
Redeploy the Console using the twistlock.sh script in the extracted release tar directory:

```text
$ sudo ./twisltock.sh -sy onebox
```

## 1.14 CNTR-PC-000510 All Prisma Cloud Compute users must have a unique, individual account. (Manual)

Level: CAT II

Navigate to Prisma Cloud Compute Console's \>\> Manage \>\> Authentication \>\> Users
tab.
Ensure only the break glass administrator account is a "local" account.
Delete all other local accounts and use the SAML identity provider for all authentication
and authorization to the Prisma Cloud Compute Console.

## 1.15 CNTR-PC-000530 Prisma Cloud Compute Console must run as nonroot user (uid 2674). (Manual)

Level: CAT II

In the root directory of the extracted release tar file, modify the twistlock.cfg file's line:
RUN_CONSOLE_AS_ROOT=false
For Kubernetes deployment, perform these additional steps:
When generating the twistlock_console.yaml deployment file, supply the --run-as-user
flag.
Linux/twistcli console export kubernetes --service-type ClusterIP --
run-as-user 2674
Modify the resulting twistlock_console.yaml file to include fsGroup: 2674 within the
Deployment pod specification's securityContext:
securityContext: fsGroup: 2674
Add runAsGroup: 2674 to the container specification's securityContext:
securityContext: runAsUser: 2674
runAsGroup: 2674

## 1.16 CNTR-PC-000590 Prisma Cloud Compute must be configured with unique user accounts. (Manual)

Level: CAT II

Navigate to Prisma Cloud Compute Console's Manage \>\> Authentication \>\> Users tab.
Delete shared accounts and create a unique account for every Prisma Cloud Compute
user.
Delete shared accounts:
• Click the three-dot menu.
• Click "Delete" and confirm "Delete User".
Create a local user account where the local user account is unique:
• Click "+Add user".
• Complete the form and click "Save".

## 1.17 CNTR-PC-000640 Prisma Cloud Compute local accounts must enforce strong password requirements. (Manual)

Level: CAT II

Navigate to Prisma Cloud Compute Console's \>\> Manage \>\> Authentication \>\>
Logon tab.
• Set "Token validity period" to 15 or less.
• Set "Enable context sensitive help and single sign on to the Prisma Cloud
Support site" to "off".
• Set "Disable basic authentication for the API" to "on".
• Set "Require strong passwords for local accounts" to "on".
• Set "Require strict certificate validation in Defender installation links" to "off".
• Click "Save" and "Restart".

## 1.18 CNTR-PC-000750 Prisma Cloud Compute must be configured to require local user accounts to use x.509 multifactor authentication. (Manual)

Level: CAT II

Navigate to Prisma Cloud Compute Console's \>\> Manage \>\> Authentication \>\> System
Certificate tab.
Revocation block: Set "Enable certificate revocation checking" to "On" and click "Save".
In the "Certificate-based authentication to Console" block, import the smart card's
issuing CA's chain of trust to the Console CA certificate(s) field. Click "Save".
Click the "Users" tab. (Accounts cannot be edited. They must be removed and
recreated correctly.)
Delete account:
• Click the three-dot menu.
• Click "Delete" and confirm "Delete User".
Create a local user account where the local user account name matches the user's
x.509 certificate's subjectName or subject alternative name's PrincipalName value:
• Click "+Add user".
• Authentication Source = Local
• Username = subject alternative name's PrincipalName value
• Password = random password that is not given to the user
• Assign Role.
• Click "Save".

## 1.19 CNTR-PC-000850 Prisma Cloud Compute must prevent unauthorized and unintended information transfer. (Manual)

Level: CAT II

Navigate to Prisma Cloud Compute Console's Defend \>\> Compliance \>\> Containers
and images tab \>\> Deployed tab.
Change action:
(Click the rule name)
\<Filter on Rule ID\>
ID = 54 - Description (Do not use privileged container)
Change Action to "Alert" or "Block" (based on organizational needs).
Click "Save".
ID = 5525 - Description (Restrict container from acquiring additional privileges are not
configured)
Change Action to "Alert" or "Block" (based on organizational needs).
Click "Save".
ID = 59 - Description (Do not share the host's network namespace)
Change Action to "Alert" or "Block" (based on organizational needs).
Click "Save".
ID = 515 - Description (Do not share the host's process namespace)
Change Action to "Alert" or "Block" (based on organizational needs).
Click "Save".
ID = 516 - Description (Do not share the host's IPC namespace)
Change Action to "Alert" or "Block" (based on organizational needs).
Click "Save".
ID = 517 - Description (Do not directly expose host devices to containers)
Change Action to "Alert" or "Block" (based on organizational needs).
Click "Save".
ID = 520 - Description (Do not share the host's UTS namespace)
Change Action to "Alert" or "Block" (based on organizational needs).
Click "Save".
ID = 530 - Description (Do not share the host's user namespaces)
Change Action to "Alert" or "Block" (based on organizational needs).
Click "Save".
ID = 55 - Description (Do not mount sensitive host system directories on containers)
Change Action to "Alert" or "Block" (based on organizational needs).
Click "Save".
ID = 57 - Description (Do not map privileged ports within containers)
Change Action to "Alert" or "Block" (based on organizational needs).
Click "Save".
ID = 5510 - Description (Limit memory usage for container)
Change Action to "Alert" or "Block" (based on organizational needs).
Click "Save".
ID = 5511 - Description (Set container CPU priority appropriately)
Change Action to "Alert" or "Block" (based on organizational needs).
Click "Save".
ID = 599 - Description (Container is running as root)
Change Action to "Alert" or "Block" (based on organizational needs).
Click "Save".
ID = 41 - Description (Image should be created with a non-root user)
Change Action to "Alert" or "Block" (based on organizational needs).
Click "Save".

## 1.20 CNTR-PC-000880 Prisma Cloud Compute must not write sensitive data to event logs. (Manual)

Level: CAT II

Navigate to Prisma Cloud Compute Console's \>\> Manage \>\> System \>\> General tab.
In the Log Scrubbing section, set "Automatically scrub secrets from runtime events" to
"on" and click "Save".

## 1.21 CNTR-PC-001030 The node that runs Prisma Cloud Compute containers must have sufficient disk space to allocate audit record storage capacity in accordance with organization-defined audit record storage requirements. (Manual)

Level: CAT II

When deploying the Prisma Cloud Console, specify the size of the persistent volume
with the "—persistent-volume-storage" parameter.

## 1.22 CNTR-PC-001170 The configuration integrity of the container platform must be ensured and vulnerabilities policies must be configured. (Manual)

Level: CAT I

To enable vulnerabilities policies, navigate to Prisma Cloud Compute Console's Defend
\>\> Vulnerabilities. Click tab to be edited.
To add rule:
• Click "Add rule".
• Enter rule name.
• Scope = All
• Accept the defaults and click "Save".
Click the rule three-dot menu. Set to "Enable".
Click the rule row:
• Change the policy scope to "All".
• Click "Save".

## 1.23 CNTR-PC-001220 Prisma Cloud Compute must be configured to scan images that have not been instantiated as containers. (Manual)

Level: CAT I

Navigate to Prisma Cloud Compute Console's \>\> Manage \>\> System \>\> Scan tab.
For Running images:
• Set "Only scan images with running containers" = "Off".
• Click "Save".

## 1.24 CNTR-PC-001250 Prisma Cloud Compute Defender must reestablish communication to the Console via mutual TLS v1.2 WebSocket session. (Manual)

Level: CAT II

Navigate to Prisma Cloud Compute's Manage \>\> Defenders.
Select the "Manage" tab. Select the "Defenders" tab.
Click "Advanced Settings".
Set the "Automatically remove disconnected Defenders after (days)" value to the
organization's defined period.

## 1.25 CNTR-PC-001350 Prisma Cloud Compute Defender containers must run as root. (Manual)

Level: CAT II

Redeploy the Defender with appropriate rights by setting "Run Defenders as privileged"
to "On".
Delete the old twistlock-defender-ds daemonSet and redeploy daemonSet with the new
yaml in which the securityContext - privileged = "on".

## 1.26 CNTR-PC-001380 Prisma Cloud Compute must run within a defined/separate namespace (e.g., Twistlock). (Manual)

Level: CAT II

Deploy the Prisma Cloud Compute Console and Defender containers within a distinct
namespace.

## 1.27 CNTR-PC-001390 Prisma Cloud Compute must protect the confidentiality and integrity of transmitted information. (Manual)

Level: CAT I

Navigate to Prisma Cloud Compute Console's \>\> Manage \>\> System \>\> General tab.
In the Telemetry section:
Set "Share telemetry on product usage with Palo Alto Networks" to "Off".
Set "Allow admins and operators to upload logs to Customer Support directly from
Console UI" to "Off".
Click "Save".

## 1.28 CNTR-PC-001440 Prisma Cloud Compute must be running the latest release. (Manual)

Level: CAT II

Upgrade the Prisma Cloud Compute Console and Defenders according to published
procedures.
https://docs.twistlock.com/docs/compute_edition/upgrade/upgrade_process_self_hosted
.html

## 1.29 CNTR-PC-001470 Prisma Cloud Compute's Intelligence Stream must be kept up to date. (Manual)

Level: CAT II

Prisma Cloud Compute Console's ability to communicate with the Intelligence Stream
endpoint (https://intelligence.twistlock.com) dictates the method of vulnerability updates.
If the Console is able to communicate with the internet, ensure that
intelligence.twistlock.com is resolvable, routable, and can establish a TLS session on
TCP port 443.
If the Console is in an isolated environment and is unable to communicate with the
internet, configure the Console to receive Intelligence Stream updates using one of the
following methods:
• Manual import.
• Central console.
• HTTP/S distribution point.
https://docs.paloaltonetworks.com/prisma/prisma-cloud/22-01/prisma-cloud-compute-
edition-admin/tools/update_intel_stream_offline.html

## 1.30 CNTR-PC-001490 Configuration of Prisma Cloud Compute must be continuously verified. (Manual)

Level: CAT II

Navigate to Prisma Cloud Compute Console's \>\> Manage \>\> Defenders.
Select the "Manage" tab. Select the "Defenders" tab.
Deploy Defender to containerization node. Select the method of Defender deployment.
https://docs.paloaltonetworks.com/prisma/prisma-cloud/22-01/prisma-cloud-compute-
edition-admin/install/defender_types.html

## 1.31 CNTR-PC-001770 Prisma Cloud Compute release tar distributions must have an associated SHA-256 digest. (Manual)

Level: CAT II

Deploy the latest version from https://support.paloaltonetworks.com.
