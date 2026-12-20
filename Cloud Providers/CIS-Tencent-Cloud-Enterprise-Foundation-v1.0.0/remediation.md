# Remediation steps - CIS Tencent Cloud Enterprise Foundation Benchmark v1.0.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 Ensure that Image Repositories Are Configured with Appropriate Permissions (Kubernetes Engine [TKE]) (Manual)

Level: L1

Enabling the Image Repository (if not already enabled)
1. Log in to the tenant console and navigate to Kubernetes Engine.
2. In the left navigation pane, choose Image Repository \> My Images.
3. Fill in the relevant information as prompted and click Activate to start
initialization of an image repository service.
Creating a Namespace (if needed)
1. In the left navigation pane, choose Image Repository \> My Images to enter the
My Images page.
2. On the My Images page, choose the Namespace tab and click Create.
3. In the pop-up window, enter a namespace name and click OK.
Creating a Private Image
1. In the left navigation pane, choose My Images \> Image List.
2. Click Create, followed by entering the image name, and set Type to Private.
3. Click OK to confirm.
Changing the Image Type from Public to Private
1. Log in to the tenant console and navigate to Kubernetes Engine.
2. In the left navigation pane, choose Image Repository \> My Images.
3. Locate the target image in the image list and click the image name to open the
image details page.
4. On the Image Details tab, set Type to Private, and click OK to save the
change.

## 1.2 Ensure that TKE Clusters Are Bound to Security Groups with Least-Privilege Rules (Kubernetes Engine [TKE]) (Automated)

Level: L1

Adjusting Security Group Rules for Existing Clusters
1. Log in to the tenant console and navigate to Kubernetes Engine.
2. Select the target cluster and identify the bound security group.
3. Navigate to the security group management page, and review and update the
rules to:
• Restrict source IP ranges to trusted IPs or networks.
• Restrict open ports to only those required by the cluster and applications.
• Remove any unnecessary or overly broad rules (for example, public exposure
where not required).

## 1.3 Ensure that CLB Instances Are Bound to Security Groups with Least-Privilege Rules (Cloud Load Balancer [CLB]) (Manual)

Level: L1

1. Log in to the tenant console and navigate to Cloud Load Balancer.
2. Go to LB Instance List, locate the target CLB instance, then click More to
open the details page.
3. Click Configure Security Group \> Security Group.
4. Click Bind, select an appropriate security group, and click OK.
5. On the security group management page, review and update the rules for the
bound security group to:
• Allow only trusted and business-required IP ranges.
• Limit open ports to those strictly required by the services behind the CLB.
• Remove any unnecessary or overly broad rules, especially the rules allowing
0.0.0.0/0 where not strictly required by design.

## 1.4 Ensure that Least-Privilege Policies Are Configured for COS Buckets (Cloud Object Storage [COS] ) (Manual)

Level: L2

1. Log in to the tenant console and navigate to Cloud Object Storage.
2. Go to Bucket List, locate the target bucket, then click the bucket name or
Configuration Management to enter the configuration management page.
3. Click Permission Management \> Policy Permission Settings.
4. Click Graphic Settings \> Add Policy.
5. Review and configure the policy to:
• Grant access only to specific, authorized accounts, roles, or services.
• Avoid any statements that allow public or anonymous read access.
• Limit allowed actions to those strictly required.

## 1.5 Ensure that Hotlink Protection Is Enabled for COS Buckets (Cloud Object Storage [COS]) (Manual)

Level: L1

1. Log in to the tenant console and navigate to Cloud Object Storage.
2. Go to Bucket List, locate the target bucket, and click the bucket name or
Configuration Management to enter the configuration management page.
3. Go to Security Management \> Hotlink Protection Settings to enter the
Hotlink Protection Settings page.
4. Click Modify, and toggle Current Status to On to enable the hotlink protection.
5. Configure the following:
• Set Type to Whitelist.
• Set Allow Empty Referer to Deny (unless there are justified business
requirements).
• Enter the trusted domain names or IP addresses that are permitted to
reference bucket resources.
6. Click Save.

## 1.6 Ensure that Logging Is Enabled for COS Buckets (Cloud Object Storage [COS]) (Manual)

Level: L1

1. Log in to the tenant console and navigate to Cloud Object Storage.
2. Go to Bucket List, then locate the target bucket, and click the bucket name or
Configuration Management to enter the configuration management page.
3. Go to Log Management.
4. Click Modify, toggle Current Status to On to enable logging.
5. Select a destination bucket in the same region as the source bucket.
6. (Optional) Enter a path prefix to define where log files will be stored within the
destination bucket.
7. Click Save.

## 1.7 Ensure that Cloud Workload Protection Platform Is Installed on All CVM Instances (Cloud Virtual Machine [CVM]) (Manual)

Level: L1

1. Log in to the tenant console and navigate to CWP.
2. In the left navigation pane, go to Asset Management \> Server List.
3. Click Install CWP Agent for the target CVM instance to view the installation
instructions.
4. After installation, verify on the target CVM instance that both YDService and
YDLive processes are running.

## 1.8 Ensure that SSH Key-based Authentication Is Used for Linux CVM Login (Cloud Virtual Machine [CVM]) (Manual)

Level: L2

Creating SSH Keys
1. Log in to the tenant console and navigate to Cloud Virtual Machine.
2. In the left navigation pane, click SSH Key.
3. Select Create Key.
4. Choose one of the following methods:
• Create Key Pair: Enter the key name and click Confirm.
• Use an existing public key: Enter the key name and paste the existing public
key, then click Confirm.
5. In the pop-up window, click Download to download the private key. Download
must be completed within 10 minutes. Store the private key securely.
Binding Keys to CVM Instances/Unbinding Keys from CVM Instances
1. Log in to the tenant console and navigate to Cloud Virtual Machine.
2. In the left navigation pane, go to SSH Key.
3. Select an SSH key and click Bind/Unbind CVM.
4. Select a region, then:
• For binding, select the CVM instances to which the SSH key should be
bound.
• For unbinding, deselect (cancel) the CVM instances from the list on the right.
5. Click Confirm.
6. Wait for the delivery of the SSH key to complete, and verify the prompt indicating
whether the operation completed successfully.

## 1.9 Ensure that CVM Instances Are Bound to Security Groups with Least-Privilege Rules (Cloud Virtual Machine [CVM]) (Manual)

Level: L1

Creating a Security Group
1. Log in to the tenant console and navigate to Cloud Virtual Machine.
2. In the left navigation pane, go to Security Group.
3. Click Create, then select Custom for Template, enter a security group name,
and click OK.
4. Click Set Rule Now and configure rules as follows:
• Add policies to deny access from all IP address to all ports by default.
• Add allow rules for trusted IP address ranges and required service ports
based on business needs.
Binding an Instance to a Security Group
1. Log in to the tenant console and navigate to Cloud Virtual Machine.
2. In the left navigation pane, go to Instances, then click the ID or name of a CVM
instance to enter the instance details page.
3. On the instance details page, click More \> Configure Security Group in the
upper-right corner.
4. In the pop-up window, select the new security group name(s) (multiple selections
are allowed), and click Confirm.

## 1.10 Ensure that MariaDB Instances Are Bound to Security Groups with Least-Privilege Rules (MariaDB [MariaDB]) (Manual)

Level: L1

Creating a Security Group
1. Log in to the tenant console and navigate to Cloud Virtual Machine.
2. In the left navigation pane, click Security Group.
3. Click Create, then select Custom for Template, enter a security group name,
and click OK.
4. Click Set Rule Now and configure rules as follows:
• Add policies to deny access from all IP addresses to all ports by default.
• Add allow rules for trusted IP address ranges and the required database ports
based on business needs.
Binding an Instance to a Security Group
1. Log in to the tenant console and navigate to MariaDB (TDSQL).
2. In the left navigation pane, click Instance List.
3. Click the ID/name of an instance or click Manage under Operation, and then go
to Data Security \> Security Group.
4. Click Configure Security Group, select an appropriate security group, and
click OK.

## 1.11 Ensure that TDSQL for MySQL Instances Are Bound to Security Groups with Least-Privilege Rules (TDSQL for MySQL) (Manual)

Level: L1

Creating a Security Group
1. Log in to the tenant console and navigate to Cloud Virtual Machine.
2. In the left navigation pane, go to Security Group.
3. Click Create, select Custom for Template, enter a security group name, and
click OK.
4. Click Set Rule Now and configure rules as follows:
• Add policies to deny access from all IP addresses to all ports by default.
• Add allow rules for trusted IP address ranges and the required database
service ports based on business needs.
Binding an Instance to a Security Group
1. Log in the tenant console and navigate to TDSQL for MySQL.
2. In the left navigation pane, go to Instance List, locate the instance to be
configured, and click Manage to enter the instance details page.
3. Click Data Security \> Security Group \> Configure Security Group.
4. Select an appropriate security group and click OK.

## 1.12 Ensure that Intrusion Prevention Policies Are Configured and Enabled in Cloud Workload Protection Platform (Cloud Workload Protection Platform [CWP]) (Manual)

Level: L1

1. Log in to the tenant console and navigate to CWP.
2. Go to Intrusion Defense, and configure file/virus scanning policies as follows:
• A scheduled scanning policy is created and enabled to ensure timely
detection of Trojan virus files on hosts.
• The real-time monitoring switch is turned on to monitor malicious files in
critical paths.
• (Recommended) Automatic isolation is enabled to automatically isolate
detected malicious files.
• Network attack detection policies are configured.
• The Attempted Attack Detection switch is turned on.

## 1.13 Ensure that Scheduled Vulnerability Scanning Is Configured and Enabled in Cloud Workload Protection Platform (Cloud Workload Protection Platform [CWP]) (Manual)

Level: L1

1. Log in to the CWP tenant console and navigate to Vulnerability Management
in the left navigation pane.
2. In the vulnerability scanning module, use one or both of the following options:
For One-click Scan
• Click One-click Scan to open the One-click Scan Settings window.
• Configure the vulnerability type, vulnerability threat level, timeout settings,
and servers to scan.
• Confirm and start the scan.
For Scheduled Scan
• Click Scanning Settings to open the Vulnerability Settings
window.
• Go to Scheduled Scan, enable the scheduled scan switch, and configure
the scan frequency (e.g. daily, weekly), vulnerability severity level,
vulnerability types to be included in the scan.
3. (Optional) Click Details to view the details of the last scan. If needed, download
the scan results in PDF or Excel format for record-keeping and further analysis.

## 1.14 Ensure that Security Baseline Check Policies Are Configured and Enabled in Cloud Workload Protection Platform (Cloud Workload Protection Platform [CWP]) (Manual)

Level: L1

1. Log in to the tenant console and navigate to CWP.
2. In the left navigation pane, choose Baseline Management \> Security
Baseline to enter the security baseline page.
3. Review existing baseline policies, pass rates, risk status, baseline detection
results, and the detailed descriptions and recommended fixes for each baseline
item. Ignore detection items for specified servers only where justified by business
requirements.
4. In the upper-right corner of the security baseline page, click Baseline check
settings.
5. On the Check policy settings tab, click New Policy.
6. Perform the following operations on the New Policy page:
• Enter a policy name (must be unique).
• Select the detection period (i.e. scheduled frequency), baseline options, and
applicable assets (i.e. hosts) to which the policy will apply.
• Click Save.
7. Ensure the baseline check switch is turned on so that baseline detection runs
according to the configured schedule.

## 1.15 Ensure that Security Groups Are Configured with Least- Privilege Rules for CVM Instances (Cloud Virtual Machine [CVM]) (Manual)

Level: L1

1. Log in to the tenant console and navigate to Cloud Virtual Machine.
2. In the left navigation pane, click Security Group to enter the Security Group
page.
3. Click Create, select Custom for Template, enter a security group name, and
click OK.
4. Click Set Rule Now and configure rules as follows:
• Add default deny policies so that access from all IP addresses to all ports is
blocked by default.
• Add allow rules to allow only trusted IP address ranges and required service
ports for CVM instances based on business needs.

## 2.1 Ensure that API Keys Are Not Enabled for High-privilege Sub- accounts (Cloud Access Management [CAM]) (Manual)

Level: L1

1. Log in to the tenant console and navigate to Account Center.
2. Go to Cloud Access Management \> User Management \> User.
3. Locate the target high-privilege sub-account and click the username to enter the
user details page.
4. Go to the API Key Management tab.
5. For each existing API key associated with the high-privilege sub-account:
• Disable the API key, or
• Delete the API key, if programmatic access is not required.
6. If programmatic access is required, consider:
• Using lower-privilege service or automation accounts with scoped
permissions.
• Applying key rotation and strong lifecycle management controls to those
lower-privilege accounts.

## 2.2 Ensure that Sub-account Passwords Expire Within 365 Days or Less (Cloud Access Management [CAM]) (Manual)

Level: L1

1. Log in to the tenant console and navigate to Account Center.
2. Go to Cloud Access Management \> User Management \> User Settings to
enter the security settings page.
3. In the Password Rule Setting module, click Modify to modify the password
policy, including:
• Include At Least: Require the password to contain at least two of the
following character types: uppercase letters, lowercase letters, digits, or
special characters. (By default, uppercase and lowercase letters are
mandatory.)
• Minimum Password Length: Set the minimum password length. The
recommended value is 14 characters at least. (Default is 10 characters,
maximum is 32 characters.)
• Password Period: Set the password validity period to 365 days or less (a
value of 0 indicates no restriction; the maximum configurable value is 365
days).
• Repeated Limit: Configure password reuse restrictions (default is 1,
maximum is 24) to prevent reuse of recent passwords. The recommended
repetition is 5 times or more.
• Password Blacklist: Configure a blacklist of disallowed strings (up to 10
entries) to prevent use of easily guessed or sensitive terms.
4. Click Confirm to save the password rule settings. After these settings take effect,
sub-account passwords must be reset upon expiration, calculated from the last
password change.

## 2.3 Ensure that Sub-accounts Do Not Have Both Programmatic and Console Access Enabled (Cloud Access Management [CAM]) (Manual)

Level: L1

1. Log in to the tenant console and navigate to Account Center.
2. Go to Cloud Access Management \> User Management \> User.
3. For each affected sub-account, click the username to enter its details page.
4. Go to Security Settings \> Manage Password to open the Console Access
window.
5. Decide on the intended use of the account:
• Machine/automation account: Keep API keys enabled, and disable console
access.
• Human/interactive user account: Keep console access enabled, and disable
API keys.
6. To disable console (UI) access:
• Go to the Security Settings tab.
• Click Manage Password to open the Console Access window.
• Select Disable and click OK.
7. To disable programmatic access:
• Go to the API Key Management tab.
• Disable or delete any existing API keys for that sub-account.

## 2.4 Ensure that No API Keys Are Enabled for Root Accounts (Cloud Access Management [CAM]) (Manual)

Level: L2

1. Log in to the tenant console and navigate to Account Center.
2. Go to Cloud Access Management \> User Management \> User.
3. Click the target root account to enter its details page.
4. Go to the API Key Management tab.
5. For each existing API key associated with the root account:
• Click Disable to disable the key.
• (Recommended) After disabling, click Delete to permanently delete the key if
programmatic access is no longer required.

## 2.5 Ensure that MFA Is Enabled for Sub-account Operation Protection (Cloud Access Management [CAM]) (Manual)

Level: L1

1. Log in to the tenant console and navigate to Account Center.
2. Go to Cloud Access Management \> User Management \> User.
3. Click the username of the sub-account to be configured to enter its details page.
4. Go to the Security Settings tab, click the modification icon next to Operation
Protection.
5. Select Enable MFA Device Verification and follow the prompts to bind an
MFA device to the sub-account.
6. Click OK to confirm.

## 2.6 Ensure that API Keys Are Removed from Unused Accounts (Cloud Access Management [CAM]) (Manual)

Level: L1

Root Account:
1. Log in to the tenant console and navigate to Account Center.
2. Go to Cloud Access Management \> User Management \> User and click the
username of the target root account to enter its details page.
3. Go to the API Key Management tab and for each API key that is not required
(especially when the account has never logged in):
• Click Disable to immediately prevent further use of the key.
• Click Delete to permanently delete the key.
Sub-account:
1. Log in to the tenant console and navigate to Account Center.
2. Go to Cloud Access Management \> User Management \> User.
3. Click the username of target sub-account to enter its details page.
4. Go to the API Key Management tab and for each API key that is not required:
• Click Disable to immediately prevent further use of the key.
• Click Delete to permanently delete the key.

## 2.7 Ensure that MFA Is Enabled for Sub-account Login Protection (Cloud Access Management [CAM]) (Manual)

Level: L1

1. Log in to the tenant console and navigate to Account Center.
2. Go to Cloud Access Management \> User Management \> User.
3. Click the username of the sub-account to be configured to enter its details page.
4. Go to the Security Settings tab and click the modification icon next to Login
Protection.
5. Select Enable MFA Device Verification and follow the prompts to bind an
MFA device to the sub-account.
6. Click OK to confirm.

## 2.8 Ensure that API Keys Unused for a Defined Period Are Removed from Sub-accounts (Cloud Access Management [CAM]) (Manual)

Level: L1

1. Log in to the tenant console and navigate to Account Center.
2. Go to Cloud Access Management \> User Management \> User.
3. Click the username of the sub-account whose deprecated API keys need to be
deleted to enter its details page.
4. Go to the API Key Management tab.
5. For each identified deprecated API key:
• Click Disable to immediately prevent further use of the key.
• Click Delete to permanently remove the key if no longer required for
business purposes.

## 2.9 Ensure that Sub-account API Keys Are Rotated Every 90 Days or Less (Cloud Access Management [CAM]) (Manual)

Level: L1

1. Log in to the tenant console and navigate to Account Center.
2. Go to Cloud Access Management \> User Management \> User.
3. Click the username of target sub-account to enter its details page.
4. Go to the API Key Management tab.
5. For each enabled API key whose creation time is older than 90 days:
• Create and enable a new API key as needed for ongoing workloads.
• Update any applications, scripts, or services to use the new key.
• Once validation is completed, disable and subsequently delete the old key.

## 2.10 Ensure that Login Protection Is Enabled for Root Accounts (Cloud Access Management [CAM]) (Manual)

Level: L1

1. Log in to the tenant console and navigate to Account Center using an
administrative account.
2. Go to Security Settings, then click the modification icon next to Login
Protection.
3. Select one of the following options:
• Mobile Verification Code, or
• Enable MFA Device Verification
4. Follow the prompts to bind an MFA device or mobile number to complete the
setup.
5. Confirm that Login Protection now shows MFA Verification Enabled or
SMS Code Verification Enabled.

## 2.11 Ensure that No More Than One Active Access Key Exists per Sub-account (Cloud Access Management [CAM]) (Manual)

Level: L2

1. Log in to the tenant console and navigate to Account Center.
2. Go to Cloud Access Management \> User Management \> User.
3. Click the username of the target sub-account.
4. Go to the API Key Management tab.
5. For each additional API key that is not strictly required:
• Click Disable to immediately prevent further use of the key.
• Click Delete after confirmation that it is no longer required for business
purposes.
6. Ensure that no more than one API key remains for the sub-account after cleanup.

## 2.12 Ensure that MFA Is Enabled for Root Account Operation Protection (Cloud Access Management [CAM]) (Manual)

Level: L1

1. Log in to the tenant console and navigate to Account Center.
2. Go to Security Settings and click the edit icon next to Operation
Protection.
3. Select Enable MFA Device Verification.
4. Follow the prompts to bind the MFA device.
5. Click OK.

## 2.13 Ensure that Sub-accounts Unused for 45 Days or Longer Are Disabled (Cloud Access Management [CAM]) (Manual)

Level: L1

1. Log in to the tenant console and navigate to Account Center.
2. Go to Cloud Access Management \> User Management \> User.
3. Identify sub-accounts that have been inactive for an extended period (e.g. more
than 45 days) and are no longer required.
4. For each sub-account:
• If API keys exist, go to API Key Management tab for that user. Disable and
delete all these API keys.
• Return to the User list and click Delete next to the sub-account entry.
• If Operation Protection is enabled, complete any verification step as
prompted to confirm the deletion.

## 2.14 Ensure that CAM Policies Comply with the Principle of Least Privilege (Cloud Access Management [CAM]) (Manual)

Level: L2

1. Log in to the tenant console and navigate to Account Center.
2. Go to Cloud Access Management \> User Management \> User.
3. Click on the username to go to the user details.
4. Click on the Associate Policy tab and for each attached policy:
• If needed, click Associate Policy and attach more granular or restricted
policies that align with the principle of least privilege.
• Unassociate policies for any permissions that are unnecessary or exceed the
user's job requirements.
5. Validate that the resulting policy set grants only the minimum required
permissions for that sub-account.

## 3.1 Ensure that CLB Instances Are Configured with Health Checks and Proactively Monitored (Cloud Load Balancer [CLB]) (Manual)

Level: L1

1. Log in to the tenant console and navigate to Cloud Load Balancer.
2. Choose LB Instance List and locate the abnormal CLB instance.
3. Click Configure in the Health Status column.
4. Click Create.
5. Select a protocol, enter a port number, and then click OK.

## 3.2 Ensure that CLB Does Not Forward High-Risk Ports (Cloud Load Balancer [CLB]) (Manual)

Level: L1

1. Log in to the tenant console and navigate to Cloud Load Balancer.
2. Choose LB Instance List, locate the target CLB instance, and click
Configure in the Health Status column.
3. For each listener exposing high risk or unnecessary ports:
• Delete the listener if not required, or
• Modify the listener to use only organization-approved service ports.
4. To create a listener, click Create. Select a protocol, enter a port number (only
service ports are allowed), and click OK.

## 3.3 Ensure that No CLB Listeners Allow Ingress from 0.0.0.0/0 to Non-Service Ports (Cloud Load Balancer [CLB]) (Manual)

Level: L1

1. Log in to the tenant console and navigate to Cloud Load Balancer.
2. Choose LB Instance List and click Configure in the Health Status column.
3. Remove unrestricted access to non-service ports.
4. Click Create. Select a protocol, enter a port number (only service ports are
allowed), and click OK.

## 3.4 Ensure that the Certificate Associated with CLB Is Within the Validity Period (Cloud Load Balancer [CLB]) (Manual)

Level: L1

1. Log in to the tenant console and navigate to Cloud Load Balancer.
2. Choose Certificate Management.
3. For each expired or about to expire certificate:
• Click Update on the right of the corresponding certificate.
• In the displayed Update Certificate dialog box, complete the required
certificate information.
• Click Update to replace the certificate.

## 3.5 Ensure that CFS File Systems Are Associated with Permission Groups According to the Principle of Least Privilege (Cloud File Storage [CFS]) (Manual)

Level: L1

Creating a New Permission Group
1. Log in to the tenant console and navigate to Cloud File Storage.
2. Go to Permission Group and click Create.
3. Enter a permission group name and remarks and click OK.
4. Click the newly created permission group and then click Add Rule to:
• Allow only trusted IP address ranges.
• Restrict access to the minimum required ports and protocols.
Associating a New Permission Group with the CFS File System
1. Go to File System List and click the ID for the target CFS file system.
2. Click Mount Point Info, locate Permission Group, and select the appropriate
permission group.
3. Click Save.

## 3.6 Ensure that Redis® Is Associated with a Security Group Configured with Least-privilege Network Access Rules (CloudDB for Redis® [Redis®]) (Manual)

Level: L1

Creating a Security Group:
1. Log in to the tenant console and navigate to Cloud Virtual Machine.
2. In the navigation pane, choose Security Group.
3. Click Create, select Custom for Template, enter a security group name, and
click OK.
4. Click Set Rules Now and configure rules as follows:
• Add default deny rules so that access from all IP addresses to all ports is
blocked by default.
• Add allow rules for trusted IP address ranges and the required service ports
based on business needs.
Associating the Security Group with the Instance:
1. For new instances, during creation, select an existing or newly created security
group to associate with the instance.
2. For existing instances, go to CloudDB for Redis® \> Instance List, locate the
target instance, click More \> Security Group, and select the appropriate
security groups.
3. Click OK to save the configuration.

## 3.7 Ensure that No Security Groups Allow Ingress from 0.0.0.0/0 to Remote Server Administration Ports (Cloud Virtual Machine [CVM]) (Manual)

Level: L1

1. Log in to the tenant console and navigate to Cloud Virtual Machine.
2. Choose Security Group and click on the target security group to enter its
details page.
3. On the Inbound Rule tab, identify any rule that:
• Allows all IP ranges (for example, 0.0.0.0/0 or ::/0).
• Grants access to all ports or unnecessary ports.
4. Delete or modify such rules as follows:
• Replace overly broad IP ranges with specific trusted IP address ranges or
subnets.
• Restrict allowed ports to only the required service ports.
5. Save the updated security group configuration and confirm that no inbound rule
allows unrestricted access from all IP ranges.

## 3.8 Ensure that No Security Groups Allow Ingress from 0.0.0.0/0 to Non-Service Ports (Cloud Virtual Machine [CVM]) (Manual)

Level: L1

1. Log in to the tenant console and navigate to Cloud Virtual Machine.
2. Choose Security Group and click on the security group ID or name to go to its
details page.
3. On the Inbound Rule tab, identify any rule that:
• Uses 0.0.0.0/0 (or equivalent "any" IP range), and
• Allows access to non-service ports or a wide range of ports (for example, all
ports).
4. Modify or delete such rules as follows:
• Restrict the allowed ports to only necessary service ports; and
• Where possible, replace 0.0.0.0/0 with specific trusted IP address ranges or
subnets.
5. Save the updated security group configuration and confirm that no inbound rule
permits open access from all IP segments to non-service ports.

## 3.9 Ensure Default Domain Names Are Set for HTTP/HTTPS Listeners (Cloud Load Balancer [CLB]) (Manual)

Level: L1

1. Log in to the tenant console and navigate to Cloud Load Balancer.
2. Choose LB Instance List. Locate the CLB instance to be reviewed and click
its ID to go to the details page.
3. Click Listener Management.
4. In the HTTP/HTTPS Listener area:
• If there are no listeners, create an HTTP/HTTPS listener as required.
• For each HTTP/HTTPS listener, enable the default domain feature (for
example, set Default Domain Name to Enable).
• Configure a default domain name and define forwarding rules so that
unmatched or illegal requests are sent to a blackhole route or an appropriate
non-sensitive target backend.
5. Save the configuration and verify that exactly one default domain is configured
per listener and that its behavior aligns with security requirements.

## 3.10 Ensure that No Network ACLs Allow Ingress from 0.0.0.0/0 to Remote Server Administration Ports (Virtual Private Cloud [VPC]) (Manual)

Level: L1

1. Log in to the tenant console and navigate to Virtual Private Cloud.
2. Go to Subnet. Locate and click the target subnet to open the subnet details
page.
3. Click the ACL Rule tab.
4. Identify any inbound rule that allows all traffic from 0.0.0.0/0 (for example, all
protocols and all ports with action = Allow).
5. Delete such overly permissive inbound rules, or modify them to:
• Limit the rule to only required service ports and protocols.
• Restrict the source to specific trusted IP addresses or CIDR ranges.

## 3.11 Ensure that No Network ACLs Allow Ingress from 0.0.0.0/0 to Non-Service Ports (Virtual Private Cloud [VPC]) (Manual)

Level: L1

1. Log in to the tenant console and navigate to Virtual Private Cloud.
2. Choose Subnet. Locate and click the target subnet to open the subnet details
page.
3. Click ACL Rule to view the associated network ACL rules.
4. Identify any inbound rule that:
• Has source 0.0.0.0/0.
• Allows traffic to ports other than 80 and 443 with action Allow.
5. For each such rule, either:
• Delete the rule; or
• Modify the rule to limit access to required service ports only and/or restrict the
source to trusted IP addresses or CIDR ranges.

## 3.12 Ensure that Connectivity from VPC to Underlay Network Is Governed by Least-privilege Access Controls (Virtual Private Cloud [VPC]) (Manual)

Level: L1

1. Log in to the operation console and navigate to Virtual Private Cloud.
2. Choose Physical Network Service Mapping.
3. For any existing rule that is broader than necessary:
• Edit the rule to restrict the VPC, subnet, VIP, and port(s) to only what is
required by the business; or
• Delete the rule if it is no longer needed.
4. To create a new least-privilege mapping rule:
• Click Create in Physical Network Service Mapping.
• In the dialog box, select the specific VPC, subnet, VIP, and port(s) required
for the connection.
• Confirm and save the rule.
5. For PaaS services, after the mapping rule is created, use the VPC API to
associate the mapped resources with appropriate security groups to enforce fine-
grained access control on top of the route.

## 4.1 Ensure that Scheduled Snapshot Policies Are Configured for CBS Volumes (Cloud Block Storage [CBS]) (Manual)

Level: L1

1. Log in to the tenant console and navigate to Cloud Block Storage.
2. Locate the CBS volume that requires a scheduled snapshot policy and, in the
Operation column, choose More \> Set Scheduled Snapshot Policy.
3. Click Create Policy, configure the schedule (for example, execution time,
frequency, and retention period) according to business and recovery
requirements, and click OK.
4. Click Set Scheduled Snapshot Policy again, select the newly created policy,
and click OK to associate it with the target volume.

## 4.2 Ensure that Scheduled Snapshot Policies Are Configured for Core CBS Volumes (Cloud Block Storage [CBS]) (Manual)

Level: L1

1. Log in to the tenant console and navigate to Cloud Block Storage.
2. Locate the core CBS volume that requires a scheduled snapshot policy and, in
the Operation column, click More \> Set Scheduled Snapshot Policy.
3. Click Create Policy, configure the schedule (for example, backup cycle,
backup date, backup time, and retention type) according to business and
recovery requirements, and click OK.
4. Click Set Scheduled Snapshot Policy again, select the newly created policy,
and click OK to associate it with the target core volume.

## 4.3 Ensure that Encryption Is Enabled for CBS (Cloud Block Storage [CBS]) (Manual)

Level: L2

1. Log in to the tenant console and navigate to Cloud Block Storage.
2. Click Create to create a new CBS volume.
3. In the displayed dialog box, select Enable Cloud Disk Encryption, choose an
appropriate encryption method, and click OK.
4. For existing unencrypted volumes, create a new encrypted volume and migrate
data according to operational requirements, as encryption cannot be enabled
directly on an existing unencrypted disk.

## 4.4 Ensure that CBS Volumes Are Properly Mounted to Their Associated Instances (Cloud Block Storage [CBS]) (Manual)

Level: L1

1. Log in to the tenant console and navigate to Cloud Block Storage.
2. For any volume not in a normal mounted state, remount the disk to the
corresponding CVM instance based on operational requirements.
3. If mounting fails, troubleshoot underlying system issues (for example, instance
configuration, permissions, or disk health) and retry the mounting operation.

## 4.5 Ensure that CFS File Systems Are in a Normal Operating State (Cloud File Storage [CFS]) (Manual)

Level: L1

1. Log in to the tenant console and choose Cloud File Storage.
2. Identify any file system not in a normal state and review detailed status
information.
3. Perform corrective actions such as troubleshooting configuration issues,
repairing file system health, or engaging support if necessary.

## 4.6 Ensure that Server-Side Encryption Is Enabled for COS Buckets (Cloud Object Storage [COS]) (Manual)

Level: L2

1. Log in to the tenant console and navigate to Cloud Object Storage.
2. Choose Bucket List, locate the target bucket, click its name, and go to the
details page.
3. Choose Security Management \> Server-Side Encryption, click Modify,
select the required encryption method (SSE-COS or SSE-KMS), and click Save.

## 4.7 Ensure that Cross-Region Replication Is Enabled for COS Buckets (Cloud Object Storage [COS]) (Manual)

Level: L2

1. Log in to the tenant console and navigate to Cloud Object Storage.
2. Choose Bucket List, locate the target bucket, and click its name go to the
details page.
3. Choose Fault Tolerance and Disaster Recovery Management \>
Versioning, click Modify, enable Current Status, and click Save.
4. Choose Bucket Replication. Under Inter-Cloud Replication or Cross-
Cloud Replication, click Add Rule, specify the destination bucket and
required configuration, and click OK.

## 4.8 Ensure that Public Access Is Disabled for COS Buckets (Cloud Object Storage [COS]) (Manual)

Level: L1

1. Log in to the tenant console and navigate to Cloud Object Storage.
2. Choose Bucket List, locate the bucket that needs to be configured, and click
its bucket name or Configuration Management to go to the bucket
management page.
3. Choose Permission Management \> Bucket Access Permission.
4. Set Public Permission to Private Read/Write and save the configuration.

## 4.9 Ensure that Server-Side Encryption Is Set to SSE-KMS for CSP Buckets with Full Access Permissions (Cloud Storage Private [CSP]) (Manual)

Level: L2

1. Log in to the tenant console and navigate to Cloud Storage Private.
2. Choose Bucket List, locate the target bucket, and open its details page.
3. Choose Security Management \> Server-Side Encryption, click Modify, set
Encryption Method and Encryption Algorithm, and click Save.

## 4.10 Ensure that Automated Backups Are Enabled for MariaDB Instances (MariaDB) (Manual)

Level: L1

1. Log in to the tenant console and navigate to MariaDB (TDSQL).
2. Choose Instance List, locate the target instance, and click Manage on the right
of the corresponding instance to go to the instance details page.
3. In the Availability Info area, click Change Deployment Mode, select
Multi-AZ for Target Deployment Mode, add a replica node, and choose a
different region for the replica node.

## 4.11 Ensure that Automated Backups Are Enabled for TDSQL for MySQL (TDSQL for MySQL) (Automated)

Level: L2

TDSQL for MySQL enables automated backups by default. No configuration action is
required unless settings have been manually modified. If necessary, adjust the backup
schedule and retention period under Backup and Log Settings.

## 4.12 Ensure that Data Encryption Is Enabled for TDSQL for MySQL Instances (TDSQL for MySQL) (Manual)

Level: L2

1. Log in to the tenant console and navigate to TDSQL for MySQL.
2. Choose Instance List, locate the target instance, and click Manage.
3. Navigate to Data Security \> Data Encryption, toggle Encryption Status
on, configure the required authorization options, and click OK to apply the
settings.

## 4.13 Ensure that Automated Backups Are Enabled for TDSQL for PostgreSQL (TDSQL for PostgreSQL) (Manual)

Level: L1

1. Log in to the tenant console and navigate to TDSQL for PostgreSQL.
2. In the navigation pane, click an instance list, locate the target instance, and click
Management.
3. Click Backup, click Automatic Backup Settings, and configure the backup
interval to once every 24 hours.

## 4.14 Ensure that Automated Backups Are Enabled for Redis® Instances (CloudDB for Redis® [Redis®]) (Manual)

Level: L1

1. Log in to the tenant console and choose CloudDB for Redis®.
2. Choose Instance List, locate the target instance, and click the corresponding
instance ID.
3. Click Backup and Recovery.
4. Click Configure Automatic Backup, select Enable for Automatic Backup,
and select values for Backup Cycle.

## 4.15 Ensure that Scheduled Snapshot Policies Are Configured for CFS File Systems (Cloud File Storage [CFS]) (Manual)

Level: L1

1. Log in to the tenant console and navigate to Cloud File Storage.
2. Choose Snapshot \> Snapshot and Scheduled Snapshot Policy, click
Create, enter a name, select all dates for Backup Date, configure an execution
time, set a retention period greater than 7 days, and click OK.
3. For the newly created policy, click Associate File System, select the required
file system, and click OK.

## 4.16 Ensure that Off-Cloud Storage Is Configured for BRMS (Backup Recovery Management System [BRMS]) (Manual)

Level: L2

1. Log in to the BRMS console as an administrator and navigate to System
Management from the top menu.
2. In the navigation pane, choose System Settings.
3. In the System Self-Backup area, click Edit.
4. On the Edit tab, configure Backup Execution Time, Backup Replica
Storage Method, and Backup Storage as required.

## 4.17 Ensure that Backup Resource Sets Are Configured to Include All Critical Data in BRMS (Backup Recovery Management System [BRMS]) (Manual)

Level: L1

1. Log in to the TCE operation console. Navigate to Platform OPS \> High
Availability Center \> Backup Recovery Management System.
2. Choose Backup Plan. In the Related Information area, click Backup
Policy. Locate Retention Policy, and click the edit icon.
3. In the Edit Retention Policy dialog box, toggle Retention Policy on and
click Confirm.

## 4.18 Ensure that the Retention Policy Is Configured for Backup Policies in BRMS (Backup Recovery Management System [BRMS]) (Manual)

Level: L1

1. Log in to the TCE operation console. Navigate to Platform OPS \> High
Availability Center \> Backup Recovery Management System.
2. Choose Backup Plan. In the List navigation pane, click Create.
3. On the Create Backup Plan page, set Backup Storage to Off-Cloud
Storage.

## 5.1 Ensure that CVM Instances Are Running Normally (Cloud Virtual Machine [CVM]) (Manual)

Level: L1

1. Log in to the tenant console and navigate to Cloud Virtual Machine.
2. Choose Instances and locate the affected instance.
3. If the instance status is abnormal:
• Review recent changes or events to identify potential causes.
• Reboot the instance if appropriate and confirm that it returns to Running
status.

## 5.2 Ensure that Multi-level Approval Workflows Are Configured for High-Risk Operations (Approval Management) (Manual)

Level: L1

1. Log in to the tenant console and navigate to Approval Management.
2. On the Approval Workflow Management page, click New, and specify the
workflow name and description.
3. Associate the workflow with approval businesses, toggle Enable Approval on,
configure the approval flow with three or more nodes, and click Confirm.

## 5.3 Ensure that High-Risk Script and Command Detection Is Enabled (Application Operations Platform) (Manual)

Level: L2

1. Log in to the tenant console and navigate to Application Operations
Platform.
2. Choose Security Settings, click Create, and configure a rule to prohibit high-
risk commands.
3. After completing the configuration, click Confirm to apply the rule.

## 6.1 Ensure that Independent Roles and ACL Policies Are Configured for Producers and Consumers (TDMQ for CKafka [CKafka]) (Manual)

Level: L1

1. Log in to the tenant console and navigate to TDMQ for CKafka.
2. Choose Instance List, select the target instance, and go to User
Management. Click Create to add a user and set credentials.
3. Navigate to ACL Policy Management, select the relevant resource, and edit the
ACL policy to define allowed or denied read/write permissions for specific users
or IP addresses.

## 6.2 Ensure that Independent Roles Are Configured for Producers and Consumers to Produce and Consume Different Namespace Resources (TDMQ for Apache Pulsar [TDMQ Pulsar]) (Manual)

Level: L1

1. Log in to the tenant console and navigate to TDMQ for Apache Pulsar.
2. Choose Namespace, select a cluster, locate the target namespace, and click
Configure Permission.
3. On the displayed page, click Add Role, and define the required production or
consumption permissions.

## 6.3 Ensure that Independent Roles Are Configured for Producers and Consumers to Produce and Consume Different Namespace Resources (TDMQ for Apache RocketMQ [TDMQ RocketMQ]) (Manual)

Level: L1

1. Log in to the tenant console and navigate to TDMQ for Apache RocketMQ.
2. Choose Cluster Management, locate the target cluster, and go to its details
page.
3. Click Namespace, click Configure Permission, and configure the required
production and consumption permission policies for each role.

## 6.4 Ensure that Distinct User Accounts and Permission Policies Are Configured for Producers and Consumers (TDMQ for RabbitMQ [TDMQ RabbitMQ]) (Manual)

Level: L1

1. Log in to the operation console and navigate to TDMQ for RabbitMQ.
2. Choose Cluster Management and Cluster List.
3. Click a target cluster and click User and Permission.
4. Create or update user accounts and configure the required permission policies
for each producer and consumer.

## 6.5 Ensure that Deployment Groups Are Isolated by Projects for Different Tenants (Cloud Task [TCT]) (Manual)

Level: L1

1. Log in to the tenant console and navigate to Resource Management.
2. Create a project and authorize the required users.
3. When creating a deployment group in TCT, associate it with the project.
4. For existing deployment groups, transfer them into the appropriate project using
resource management.

## 6.6 Ensure that Different Tenants or Services Are Isolated Through Transaction Grouping or DTF Cluster Configuration (Distributed Transaction Framework [DTF]) (Manual)

Level: L1

1. Log in to the tenant console and navigate to Resource Management.
2. Create a project and authorize the required users.
3. In the DTF console, create a transaction group and associate it with the project.
4. Enable rate limiting for the transaction group.
