# CIS Microsoft Azure Foundations Benchmark v7.0.0

Working files for the CIS Microsoft Azure Foundations Benchmark v7.0.0.

## Files

| File | What it is |
| --- | --- |
| `CIS_Microsoft_Azure_Foundations_Benchmark_v7.0.0.xlsx` | All 128 recommendations with their audit and remediation details |
| `CIS_Microsoft_Azure_Foundations_Benchmark_v7.0.0.json` | The same recommendations as JSON |
| `l1_azure_foundations_v7.sh` | Shell script: 0 ready to run, 61 to review first |
| `l2_azure_foundations_v7.sh` | Shell script: 0 ready to run, 44 to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| L1 | 73 |
| L2 | 55 |

## Requirements

- The command line for Microsoft Azure Foundations, already signed in to the right account
- Bash

## Usage

Test on a virtual machine or take a backup first. Without `--apply` nothing is changed.

```bash
./l1_azure_foundations_v7.sh --show                 # list the settings and their commands
./l1_azure_foundations_v7.sh --apply           # run the ready settings
./l1_azure_foundations_v7.sh --apply --only ID # run one setting, also a review one
./l1_azure_foundations_v7.sh --check                 # audit: what passes and fails, nothing changed
sudo ./l1_azure_foundations_v7.sh --undo BACKUP --apply # undo a run from its backup folder
```

Each script holds only its own level, so for Level 2 run the Level 1 script as well.
`remediation.md` has the full steps, including those done in a console or a settings file.

`--apply` saves a copy of `/etc` first and prints the `--undo` command. `--check` tests the settings that have a check and lists the rest to check by hand. **Ready** settings run with `--apply`. **Review** settings need a decision or could lock you out, so they only run when you name them with `--only`.

## Review first (105)

| Number | Recommendation | Why |
| --- | --- | --- |
| 5.1.1 | Ensure that 'security defaults' is Enabled in Microsoft Entra ID (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command |
| 5.3.2 | Ensure that Guest Users are Reviewed on a Regular Basis (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; it has a placeholder to fill in; it removes or turns off something in your account |
| 5.3.3 | Ensure That Use of the 'User Access Administrator' Role is Restricted (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in; the next step depends on what the command shows; it removes or turns off something in your account |
| 5.4 | Ensure that No Custom Subscription Administrator Roles Exist (Automated) | it has a placeholder to fill in; it removes or turns off something in your account |
| 5.5 | Ensure that a Dedicated Role is Assigned Permissions for Administering Resource Locks (Manual) | CIS marks it as Manual; a command was rejoined from several lines; part of it is file content or output, not a command; it also needs file content or a setting that is not a command; it has a placeholder to fill in; it uses a value that you have to set first |
| 5.7 | Ensure there are between 2 and 3 Subscription Owners (Automated) | it has a placeholder to fill in; it removes or turns off something in your account |
| 5.8 | Ensure the default management group for new subscriptions is not the root management group (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 5.9 | Ensure creating management groups requires write permission on the root management group (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 5.10 | Ensure Emergency Access Accounts Can Regain Azure Resource Access (Manual) | CIS marks it as Manual; a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in; it removes or turns off something in your account |
| 5.11 | Ensure Service Principals Holding Azure Role Assignments Do Not Use Client Secrets (Automated) | it also needs file content or a setting that is not a command; it has a placeholder to fill in; it removes or turns off something in your account |
| 5.12 | Ensure Role Assignment Management is Delegated with the 'Role Based Access Control Administrator' Role and Conditions (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in; it removes or turns off something in your account |
| 6.1.1.1 | Ensure that a 'Diagnostic Setting' Exists for Subscription Activity Logs (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 6.1.1.2 | Ensure Diagnostic Setting Captures Appropriate Categories (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in; a file has to be edited |
| 6.1.1.3 | Ensure the Storage Account Containing the Container with Activity Logs is Encrypted with Customer-managed Key (CMK) (Manual) | CIS marks it as Manual; a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 6.1.1.4 | Ensure that Logging for Azure Key Vault is 'Enabled' (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in; a file has to be edited |
| 6.1.1.5 | Ensure that Network Security Group Flow Logs are Captured and Sent to Log Analytics (LEGACY) (Manual) | CIS marks it as Manual; a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in; the next step depends on what the command shows |
| 6.1.2.1 | Ensure that Activity Log Alert Exists for Create Policy Assignment (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 6.1.2.2 | Ensure that Activity Log Alert exists for Delete Policy Assignment (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in; it removes or turns off something in your account |
| 6.1.2.3 | Ensure that Activity Log Alert Exists for Create or Update Network Security Group (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 6.1.2.4 | Ensure that Activity Log Alert Exists for Delete Network Security Group (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in; it removes or turns off something in your account |
| 6.1.2.5 | Ensure that Activity Log Alert Exists for Create or Update Security Solution (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 6.1.2.6 | Ensure that Activity Log Alert Exists for Delete Security Solution (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in; it removes or turns off something in your account |
| 6.1.2.7 | Ensure that Activity Log Alert Exists for Create or Update SQL Server Firewall Rule (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 6.1.2.8 | Ensure that Activity Log Alert Exists for Delete SQL Server Firewall Rule (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in; it removes or turns off something in your account |
| 6.1.2.9 | Ensure that Activity Log Alert Exists for Create or Update Public IP Address (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 6.1.2.10 | Ensure that Activity Log Alert Exists for Delete Public IP Address (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in; it removes or turns off something in your account |
| 6.1.2.11 | Ensure that an Activity Log Alert Exists for Service Health (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 6.1.2.12 | Ensure that Activity Log Alert Exists for Create Role Assignment (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 6.1.2.13 | Ensure that Activity Log Alert Exists for Delete Role Assignment (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in; it removes or turns off something in your account |
| 6.1.2.14 | Ensure that Activity Log Alert Exists for Create or Update Policy Exemption (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 6.1.2.15 | Ensure that Activity Log Alert Exists for Delete Diagnostic Setting (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in; it removes or turns off something in your account |
| 6.1.2.16 | Ensure that Activity Log Alert Exists for Delete Resource Lock (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in; it removes or turns off something in your account |
| 6.1.2.17 | Ensure that Activity Log Alert Exists for Update Key Vault Access Policy (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 6.1.3.1 | Ensure Application Insights are Configured (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 6.1.4 | Ensure that Azure Monitor Resource Logging is Enabled for All Services that Support it (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 6.1.6 | Ensure that 'Public Network Access' for Ingestion and Queries is 'Disabled' for Log Analytics Workspaces (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 6.2 | Ensure that Resource Locks are set for Mission-Critical Azure Resources (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 7.1.1 | Ensure that RDP Access from the Internet is Evaluated and Restricted (Automated) | part of it is file content or output, not a command; it has a placeholder to fill in; it removes or turns off something in your account |
| 7.1.2 | Ensure that WinRM Access from the Internet is Evaluated and Restricted (Automated) | part of it is file content or output, not a command; it also needs file content or a setting that is not a command; it has a placeholder to fill in; it removes or turns off something in your account |
| 7.1.3 | Ensure that HTTP(S) access from the Internet is evaluated and restricted (Automated) | part of it is file content or output, not a command; it has a placeholder to fill in; it removes or turns off something in your account |
| 7.1.4 | Ensure that UDP Port Access from the Internet is Evaluated and Restricted (Automated) | part of it is file content or output, not a command; it has a placeholder to fill in; it removes or turns off something in your account |
| 7.1.5 | Ensure that SSH Access from the Internet is Evaluated and Restricted (Automated) | part of it is file content or output, not a command; it has a placeholder to fill in; it removes or turns off something in your account |
| 7.1.6 | Ensure that Database Port Access from the Internet is Evaluated and Restricted (Automated) | part of it is file content or output, not a command; it also needs file content or a setting that is not a command; it has a placeholder to fill in; it removes or turns off something in your account |
| 7.2.1 | Ensure 'HTTP2' is Set to 'Enabled' on Azure Application Gateway (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 7.2.2 | Ensure the SSL Policy's 'Min protocol version' is Set to 'TLSv1_2' or Higher on Azure Application Gateway (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 7.2.3 | Ensure the SSL Policy's 'Min protocol version' is Set to 'TLSv1_3' on Azure Application Gateway (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 7.2.4 | Ensure Bot Protection is Enabled in Azure Web Application Firewall Policy on Azure Application Gateway (Automated) | a command was rejoined from several lines; it has a placeholder to fill in |
| 7.2.5 | Ensure Request Body Inspection is Enabled in Azure Web Application Firewall policy on Azure Application Gateway (Automated) | a command was rejoined from several lines; it has a placeholder to fill in |
| 7.4 | Ensure Subnets Are Associated with Network Security Groups (Automated) | a command was rejoined from several lines; it has a placeholder to fill in |
| 7.5 | Ensure that Network Watcher is 'Enabled' for Azure Regions That are in Use (Automated) | a command was rejoined from several lines; it has a placeholder to fill in |
| 7.6 | Ensure that Virtual Network Flow Log Retention Days is Set to Greater than or Equal to 90 (Automated) | a command was rejoined from several lines; it has a placeholder to fill in |
| 7.7 | Ensure 'Authentication type' is Set to 'Microsoft Entra ID' Only for Azure VPN Gateway Point-to-Site Configuration (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in |
| 7.8 | Ensure that Network Security Groups override the default 'VirtualNetwork' allow rules (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 7.9 | Ensure Azure Network Security Perimeter is Used to Secure Azure Platform-as-a-service Resources (Manual) | CIS marks it as Manual; a command was rejoined from several lines; part of it is file content or output, not a command; it has a placeholder to fill in; it removes or turns off something in your account |
| 7.10 | Ensure Azure Web Application Firewall (WAF) is Enabled on Azure Front Door (Automated) | a command was rejoined from several lines; part of it is file content or output, not a command; it has a placeholder to fill in; it removes or turns off something in your account |
| 7.11 | Ensure 'Default outbound access' is Set to 'Disabled' for Virtual Network Subnets (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 7.12 | Ensure that Network Security Group Flow Log Retention Days is Set to Greater than or equal to 90 (LEGACY) (Automated) | a command was rejoined from several lines; it has a placeholder to fill in; it removes or turns off something in your account |
| 8.1.1.1 | Ensure Microsoft Defender CSPM is Set to 'On' (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command |
| 8.1.2.1 | Ensure Microsoft Defender for APIs is Set to 'On' (Automated) | it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 8.1.3.1 | Ensure that Defender for Servers is Set to 'On' (Automated) | part of it is file content or output, not a command; it also needs file content or a setting that is not a command |
| 8.1.3.3 | Ensure that 'Endpoint protection' Component Status is set to 'On' (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 8.1.3.4 | Ensure that 'Agentless scanning for machines' Component Status is Set to 'On' (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command |
| 8.1.3.5 | Ensure that 'File Integrity Monitoring' Component Status is Set to 'On' (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; a file has to be edited |
| 8.1.4.1 | Ensure That Microsoft Defender for Containers Is Set To 'On' (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command |
| 8.1.5.1 | Ensure That Microsoft Defender for Storage Is Set To 'On' (Automated) | it also needs file content or a setting that is not a command |
| 8.1.6.1 | Ensure That Microsoft Defender for App Services Is Set To 'On' (Automated) | it also needs file content or a setting that is not a command |
| 8.1.7.1 | Ensure That Microsoft Defender for Azure Cosmos DB Is Set To 'On' (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 8.1.7.2 | Ensure That Microsoft Defender for Open-Source Relational Databases Is Set To 'On' (Automated) | it also needs file content or a setting that is not a command |
| 8.1.7.3 | Ensure That Microsoft Defender for (Managed Instance) Azure SQL Databases Is Set To 'On' (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 8.1.7.4 | Ensure That Microsoft Defender for SQL Servers on Machines Is Set To 'On' (Automated) | it also needs file content or a setting that is not a command |
| 8.1.8.1 | Ensure That Microsoft Defender for Key Vault Is Set To 'On' (Automated) | it also needs file content or a setting that is not a command |
| 8.1.9.1 | Ensure That Microsoft Defender for Resource Manager Is Set To 'On' (Automated) | it also needs file content or a setting that is not a command |
| 8.1.10.1 | Ensure That Microsoft Defender for AI Services Is Set To 'On' (Automated) | it also needs file content or a setting that is not a command |
| 8.1.10.2 | Ensure that 'Suspicious prompt evidence' Component Status is Set to 'On' (Automated) | part of it is file content or output, not a command; it also needs file content or a setting that is not a command |
| 8.1.11 | Ensure that Microsoft Defender for Cloud is Configured to Check VM Operating Systems for Updates (Automated) | a command was rejoined from several lines; it has a placeholder to fill in |
| 8.1.14 | Ensure that Microsoft Defender for Cloud Sends Security Alert Emails to Users with the 'Owner' Role (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; it also needs file content or a setting that is not a command |
| 8.1.15 | Ensure 'Additional email addresses' is Configured with a Security Contact Email (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command |
| 8.1.16 | Ensure that 'Notify about alerts with the following severity (or higher)' is Enabled (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command |
| 8.3.1.1 | Ensure that Azure Key Vault Managed HSM is Used when Required (Manual) | CIS marks it as Manual; a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in; it uses a value that you have to set first |
| 8.3.1.2 | Ensure that Logging for Azure Key Vault Managed HSM is 'Enabled' (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in; a file has to be edited |
| 8.3.1.3 | Ensure Keys in Azure Key Vault Premium are HSM- Protected (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 8.3.1.4 | Ensure 'Purge protection' is Set to 'Enabled' for Azure Key Vault Managed HSM (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 8.3.1.5 | Ensure 'Public Network Access' is 'Disabled' for Azure Key Vault Managed HSM (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 8.3.1.6 | Ensure Private Endpoints are Used to Access Azure Key Vault Managed HSM (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 8.3.2 | Ensure that the Expiration Date is Set for all Keys in Key Vaults using RBAC (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 8.3.3 | Ensure that the Expiration Date is set for All Keys in Key Vaults using access policies (legacy) (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 8.3.4 | Ensure that the Expiration Date is set for All Secrets in Key Vaults using RBAC (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 8.3.5 | Ensure that the Expiration Date is set for All Secrets in Key Vaults using access policies (legacy) (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 8.3.7 | Ensure Automatic Key Rotation is Enabled within Azure Key Vault (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 8.3.8 | Ensure 'Purge protection' is Set to 'Enabled' (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 8.3.9 | Ensure that Role Based Access Control for Azure Key Vault is Enabled (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 8.3.10 | Ensure the Default Network Access Rule for Key Vaults is Set to Deny (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 8.3.11 | Ensure Public Network Access is Disabled (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 8.3.12 | Ensure Private Endpoints are Used to Access Azure Key Vault (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in; the next step depends on what the command shows |
| 8.4.1 | Ensure an Azure Bastion Host Exists (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in; it removes or turns off something in your account |
| 8.4.2 | Ensure 'Shareable Link' is Disabled on Azure Bastion Hosts (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 8.5 | Ensure Azure DDoS Protection is Enabled on Public IP Addresses (Automated) | part of it is file content or output, not a command; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 8.6 | Ensure Azure DDoS Network Protection is Enabled on Virtual Networks (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 9.1.1 | Ensure That Soft Delete for Blobs on Azure Blob Storage Storage Accounts is Enabled (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in; it removes or turns off something in your account |
| 9.2.1.1 | Ensure that 'Public Network Access' is 'Disabled' for Storage Accounts (Automated) | part of it is file content or output, not a command; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 9.2.1.2 | Ensure Default Network Access Rule for Storage Accounts is Set to Deny (Automated) | a command was rejoined from several lines; part of it is file content or output, not a command; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 9.2.2.1 | Ensure that 'Default to Microsoft Entra authorization in the Azure portal' is Set to 'Enabled' (Automated) | part of it is file content or output, not a command; it has a placeholder to fill in |
| 9.2.3 | Ensure that 'Secure transfer required' is Set to 'Enabled' (Automated) | part of it is file content or output, not a command; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 9.2.4 | Ensure the 'Minimum TLS version' for Storage Accounts is Set to 'Version 1.2' (Automated) | part of it is file content or output, not a command; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 9.2.5 | Ensure that 'Allow Blob anonymous access' is Set to 'Disabled' (Automated) | part of it is file content or output, not a command; it also needs file content or a setting that is not a command; it has a placeholder to fill in |

## Not in the scripts (23)

| Number | Recommendation | Why |
| --- | --- | --- |
| 5.1.2 | Ensure that 'Require Multifactor Authentication to register or join devices with Microsoft Entra' is set to 'Yes' (Manual) | the benchmark gives no command |
| 5.1.3 | Ensure that 'Per-user MFA' Status is 'Enabled' or 'Enforced' for All Users (Automated) | the benchmark gives no command |
| 5.1.4 | Ensure that 'Allow users to remember multifactor authentication on devices they trust' is Disabled (Manual) | the benchmark gives no command |
| 5.3.1 | Ensure that Azure Admin Accounts Are Not Used for Daily Operations (Manual) | the benchmark gives no command |
| 5.3.4 | Ensure that All 'Privileged' Role Assignments are Periodically Reviewed (Manual) | the benchmark gives no command |
| 5.3.5 | Ensure Disabled User Accounts do not Have Read, Write, or Owner Permissions (Manual) | the benchmark gives no command |
| 5.3.6 | Ensure 'Tenant Creator' Role Assignments are Periodically Reviewed (Manual) | the benchmark gives no command |
| 5.3.7 | Ensure All Non-privileged Role Assignments are Periodically Reviewed (Manual) | the benchmark gives no command |
| 5.6 | Ensure that 'Subscription leaving Microsoft Entra tenant' and 'Subscription entering Microsoft Entra tenant' is set to 'Permit no one' (Manual) | the benchmark gives no command |
| 6.1.1.6 | Ensure that Virtual Network Flow Logs are Captured and Sent to Log Analytics (Manual) | the benchmark gives no command |
| 6.1.1.7 | Ensure that a Microsoft Entra Diagnostic Setting Exists to Send Microsoft Graph Activity Logs to an Appropriate Destination (Manual) | the benchmark gives no command |
| 6.1.1.8 | Ensure that a Microsoft Entra Diagnostic Setting Exists to Send Microsoft Entra Activity Logs to an Appropriate Destination (Manual) | the benchmark gives no command |
| 6.1.1.9 | Ensure that Intune Logs are Captured and Sent to Log Analytics (Manual) | the benchmark gives no command |
| 6.1.5 | Ensure Basic, Free, and Consumption SKUs are not used on Production artifacts requiring monitoring and SLA (Manual) | the benchmark gives no command |
| 7.2.6 | Ensure Azure Web Application Firewall (WAF) is Enabled on Azure Application Gateway (Automated) | the benchmark gives no command |
| 7.3 | Ensure that Public IP Addresses are Evaluated on a Periodic Basis (Manual) | the benchmark gives no command |
| 8.1.3.2 | Ensure that 'Vulnerability assessment for machines' Component Status is set to 'On' (Manual) | the benchmark gives no command |
| 8.1.12 | Ensure Continuous Export of Microsoft Defender for Cloud alerts is configured to a SIEM (Manual) | the benchmark gives no command |
| 8.1.13 | Ensure that non-deprecated Microsoft Cloud Security Benchmark policies are not set to 'Disabled' (Manual) | the benchmark gives no command |
| 8.1.17 | Ensure that 'Notify about attack paths with the following risk level (or higher)' is Enabled (Automated) | the benchmark gives no command |
| 8.1.18 | Ensure that Microsoft Defender External Attack Surface Monitoring (EASM) is Enabled (Manual) | the benchmark gives no command |
| 8.2.1 | Ensure That Microsoft Defender for IoT Hub Is Set To 'On' (Manual) | the benchmark gives no command |
| 8.3.6 | Ensure Certificate 'Validity Period (in months)' is Less Than or Equal to '12' (Automated) | the benchmark gives no command |

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
