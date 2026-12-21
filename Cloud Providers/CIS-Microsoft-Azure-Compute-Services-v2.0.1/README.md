# CIS Microsoft Azure Compute Services Benchmark v2.0.1

Working files for the CIS Microsoft Azure Compute Services Benchmark v2.0.1.

## Files

| File | What it is |
| --- | --- |
| `CIS_Microsoft_Azure_Compute_Services_Benchmark_v2.0.1.xlsx` | All 100 recommendations with their audit and remediation details |
| `CIS_Microsoft_Azure_Compute_Services_Benchmark_v2.0.1.json` | The same recommendations as JSON |
| `l1_azure_compute_services_v2.sh` | Shell script: 0 ready to run, 59 to review first |
| `l2_azure_compute_services_v2.sh` | Shell script: 0 ready to run, 20 to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| L1 | 71 |
| L2 | 29 |

## Requirements

- The command line for Microsoft Azure Compute Services, already signed in to the right account
- Bash

## Usage

Test on a virtual machine or take a backup first. Without `--apply` nothing is changed.

```bash
./l1_azure_compute_services_v2.sh --show                 # list the settings and their commands
./l1_azure_compute_services_v2.sh --apply           # run the ready settings
./l1_azure_compute_services_v2.sh --apply --only ID # run one setting, also a review one
./l1_azure_compute_services_v2.sh --check                 # audit: what passes and fails, nothing changed
sudo ./l1_azure_compute_services_v2.sh --undo BACKUP --apply # undo a run from its backup folder
```

Each script holds only its own level, so for Level 2 run the Level 1 script as well.
`remediation.md` has the full steps, including those done in a console or a settings file.

`--apply` saves a copy of `/etc` first and prints the `--undo` command. `--check` tests the settings that have a check and lists the rest to check by hand. **Ready** settings run with `--apply`. **Review** settings need a decision or could lock you out, so they only run when you name them with `--only`.

## Review first (79)

| Number | Recommendation | Why |
| --- | --- | --- |
| 2.1.1 | Ensure 'Java version' is currently supported (if in use) (Manual) | CIS marks it as Manual; a command was rejoined from several lines; it has a placeholder to fill in; it has alternatives or conditions |
| 2.1.2 | Ensure 'Python version' is currently supported (if in use) (Manual) | CIS marks it as Manual; a command was rejoined from several lines; it has a placeholder to fill in; it has alternatives or conditions |
| 2.1.3 | Ensure 'PHP version' is currently supported (if in use) (Manual) | CIS marks it as Manual; a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in; it has alternatives or conditions |
| 2.1.4 | Ensure 'Basic Authentication Publishing Credentials' are 'Disabled' (Automated) | a command was rejoined from several lines; it has a placeholder to fill in |
| 2.1.5 | Ensure 'FTP State' is set to 'FTPS only' or 'Disabled' (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in; it removes or turns off something in your account |
| 2.1.6 | Ensure 'HTTP version' is set to '2.0' (if in use) (Automated) | a command was rejoined from several lines; it has a placeholder to fill in |
| 2.1.7 | Ensure 'HTTPS Only' is set to 'On' (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 2.1.8 | Ensure 'Minimum Inbound TLS Version' is set to '1.2' or higher (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 2.1.9 | Ensure end-to-end TLS encryption is enabled (Automated) | a command was rejoined from several lines; it has a placeholder to fill in |
| 2.1.10 | Ensure 'Remote debugging' is set to 'Off' (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 2.1.11 | Ensure incoming client certificates are enabled and required (if in use) (Automated) | a command was rejoined from several lines; it has a placeholder to fill in |
| 2.1.12 | Ensure 'App Service authentication' is set to 'Enabled' (Automated) | a command was rejoined from several lines; it has a placeholder to fill in |
| 2.1.13 | Ensure managed identities are configured (Automated) | it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 2.1.14 | Ensure public network access is disabled (Automated) | a command was rejoined from several lines; it has a placeholder to fill in |
| 2.1.15 | Ensure App Service plan SKU supports private endpoints (Automated) | part of it is file content or output, not a command; it has a placeholder to fill in; it has alternatives or conditions |
| 2.1.16 | Ensure private endpoints are used to access App Service apps (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in |
| 2.1.18 | Ensure app is integrated with a virtual network (Automated) | part of it is file content or output, not a command; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 2.1.19 | Ensure configuration is routed through the virtual network integration (Automated) | a command was rejoined from several lines; it has a placeholder to fill in |
| 2.1.20 | Ensure all traffic is routed through the virtual network (Automated) | a command was rejoined from several lines; it has a placeholder to fill in |
| 2.1.21 | Ensure cross-origin resource sharing does not allow all origins (Automated) | a command was rejoined from several lines; it has a placeholder to fill in; it removes or turns off something in your account |
| 2.2.1 | Ensure 'Java version' is currently supported (if in use) (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in; it has alternatives or conditions |
| 2.2.2 | Ensure 'Python version' is currently supported (if in use) (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in; it has alternatives or conditions |
| 2.2.3 | Ensure 'PHP version' is currently supported (if in use) (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in; it has alternatives or conditions |
| 2.2.4 | Ensure 'Basic Authentication Publishing Credentials' are 'Disabled' (Automated) | a command was rejoined from several lines; it has a placeholder to fill in |
| 2.2.5 | Ensure 'FTP state' is set to 'FTPS only' or 'Disabled' (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in |
| 2.2.6 | Ensure 'HTTP version' is set to '2.0' (if in use) (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in |
| 2.2.7 | Ensure 'HTTPS Only' is set to 'On' (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 2.2.8 | Ensure 'Minimum Inbound TLS Version' is set to '1.2' or higher (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in |
| 2.2.9 | Ensure end-to-end TLS encryption is enabled (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in |
| 2.2.10 | Ensure 'Remote debugging' is set to 'Off' (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in |
| 2.2.11 | Ensure incoming client certificates are enabled and required (if in use) (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in |
| 2.2.13 | Ensure public network access is disabled (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in |
| 2.2.15 | Ensure configuration is routed through the virtual network integration (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in |
| 2.2.16 | Ensure all traffic is routed through the virtual network (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in |
| 2.2.17 | Ensure cross-origin resource sharing does not allow all origins (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in |
| 2.3.1 | Ensure 'Java version' is currently supported (if in use) (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; it has a placeholder to fill in; it has alternatives or conditions |
| 2.3.2 | Ensure 'Python version' is currently supported (if in use) (Manual) | CIS marks it as Manual; a command was rejoined from several lines; it has a placeholder to fill in; it has alternatives or conditions |
| 2.3.3 | Ensure 'Basic Authentication Publishing Credentials' are 'Disabled' (Automated) | a command was rejoined from several lines; it has a placeholder to fill in |
| 2.3.4 | Ensure 'FTP state' is set to 'FTPS only' or 'Disabled' (Automated) | part of it is file content or output, not a command; it has a placeholder to fill in |
| 2.3.5 | Ensure 'HTTP version' is set to '2.0' (if in use) (Automated) | a command was rejoined from several lines; it has a placeholder to fill in |
| 2.3.6 | Ensure 'HTTPS Only' is set to 'On' (Automated) | part of it is file content or output, not a command; it has a placeholder to fill in |
| 2.3.7 | Ensure 'Minimum Inbound TLS Version' is set to '1.2' or higher (Automated) | part of it is file content or output, not a command; it has a placeholder to fill in |
| 2.3.8 | Ensure end-to-end TLS encryption is enabled (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in |
| 2.3.9 | Ensure 'Remote debugging' is set to 'Off' (Automated) | part of it is file content or output, not a command; it has a placeholder to fill in |
| 2.3.10 | Ensure incoming client certificates are enabled and required (if in use) (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in |
| 2.3.11 | Ensure 'App Service authentication' is set to 'Enabled' (Automated) | part of it is file content or output, not a command; it has a placeholder to fill in |
| 2.3.12 | Ensure managed identities are configured (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 2.3.13 | Ensure public network access is disabled (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in |
| 2.3.14 | Ensure function app is integrated with a virtual network (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 2.3.15 | Ensure configuration is routed through the virtual network integration (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in |
| 2.3.16 | Ensure all traffic is routed through the virtual network (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in |
| 2.3.17 | Ensure cross-origin resource sharing does not allow all origins (Automated) | part of it is file content or output, not a command; it has a placeholder to fill in; it removes or turns off something in your account |
| 2.4.1 | Ensure 'Java version' is currently supported (if in use) (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in; it has alternatives or conditions |
| 2.4.2 | Ensure 'Python version' is currently supported (if in use) (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in; it has alternatives or conditions |
| 2.4.3 | Ensure 'Basic Authentication Publishing Credentials' are 'Disabled' (Automated) | a command was rejoined from several lines; it has a placeholder to fill in |
| 2.4.4 | Ensure 'FTP state' is set to 'FTPS only' or 'Disabled' (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in |
| 2.4.5 | Ensure 'HTTP version' is set to '2.0' (if in use) (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in |
| 2.4.6 | Ensure 'HTTPS Only' is set to 'On' (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in |
| 2.4.7 | Ensure 'Minimum Inbound TLS Version' is set to '1.2' or higher (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in |
| 2.4.8 | Ensure end-to-end TLS encryption is enabled (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in |
| 2.4.9 | Ensure 'Remote debugging' is set to 'Off' (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in |
| 2.4.10 | Ensure incoming client certificates are enabled and required (if in use) (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in |
| 2.4.12 | Ensure public network access is disabled (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in |
| 2.4.14 | Ensure configuration is routed through the virtual network integration (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in |
| 2.4.15 | Ensure all traffic is routed through the virtual network (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in |
| 2.4.16 | Ensure cross-origin resource sharing does not allow all origins (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in |
| 2.5 | Ensure Azure Key Vaults are Used to Store Secrets (Manual) | CIS marks it as Manual; a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 3.2 | Ensure a Managed Identity is used for interactions with other Azure services (Manual) | CIS marks it as Manual; a command was rejoined from several lines; it has a placeholder to fill in |
| 15.1 | Ensure Batch account is set to use customer-managed keys to encrypt data (Manual) | CIS marks it as Manual; a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 15.2 | Ensure Batch pools disk encryption is set enabled (Automated) | part of it is file content or output, not a command; it also needs file content or a setting that is not a command; it has a placeholder to fill in; it uses a value that you have to set first |
| 15.4 | Ensure Private endpoints are considered for Batch accounts (Automated) | part of it is file content or output, not a command; it has a placeholder to fill in |
| 15.5 | Ensure public network access is disabled for Batch accounts (Automated) | it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 15.7 | Ensure Diagnostics settings logs for Batch accounts are enabled (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 20.4 | Ensure that 'Disk Network Access' is NOT set to 'Enable public access from all networks' (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 20.5 | Ensure that 'Enable Data Access Authentication Mode' is 'Checked' (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 20.6 | Ensure that Only Approved Extensions Are Installed (Manual) | CIS marks it as Manual; a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in; it removes or turns off something in your account |
| 20.8 | [Legacy] Ensure that VHDs are Encrypted (Manual) | CIS marks it as Manual; a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 20.10 | Ensure Trusted Launch is enabled on Virtual Machines (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 20.11 | Ensure that encryption at host is enabled (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |

## Not in the scripts (21)

| Number | Recommendation | Why |
| --- | --- | --- |
| 2.1.17 | Ensure private endpoints used to access App Service apps use private DNS zones (Manual) | the benchmark gives no command |
| 2.2.12 | Ensure managed identities are configured (Automated) | the benchmark gives no command |
| 2.2.14 | Ensure deployment slot is integrated with a virtual network (Automated) | the benchmark gives no command |
| 2.4.11 | Ensure managed identities are configured (Automated) | the benchmark gives no command |
| 2.4.13 | Ensure deployment slot is integrated with a virtual network (Automated) | the benchmark gives no command |
| 2.6 | Ensure App Service Environment is deployed with an internal load balancer (Automated) | the benchmark gives no command |
| 2.7 | Ensure App Service Environment is provisioned with v3 or higher (Automated) | the benchmark gives no command |
| 2.8 | Ensure App Service Environment has internal encryption enabled (Automated) | the benchmark gives no command |
| 2.9 | Ensure App Service Environment has TLS 1.0 and 1.1 disabled (Automated) | the benchmark gives no command |
| 2.10 | Ensure App Service Environment has TLS cipher suite ordering configured (Automated) | the benchmark gives no command |
| 2.11 | Ensure that Logging for Azure AppService 'HTTP logs' is Enabled (Automated) | the benchmark gives no command |
| 3.1 | Ensure Private Virtual Networks are used for Container Instances (Manual) | the benchmark gives no command |
| 3.3 | Ensure the principle of least privilege is used when assigning roles to a Managed Identity (Manual) | the benchmark gives no command |
| 4.1 | Ensure SSL is configured for CycleCloud (Manual) | the benchmark gives no command |
| 15.3 | Ensure local authentication methods for accounts are disabled (Automated) | the benchmark gives no command |
| 15.6 | Ensure private DNS zones for private endpoints that connect to Batch accounts are configured. (Manual) | the benchmark gives no command |
| 20.1 | Ensure Virtual Machines are utilizing Managed Disks (Automated) | the benchmark gives no command |
| 20.2 | Ensure that 'OS and Data' disks are encrypted with Customer Managed Key (CMK) (Automated) | the benchmark gives no command |
| 20.3 | Ensure that 'Unattached disks' are encrypted with 'Customer Managed Key' (CMK) (Automated) | the benchmark gives no command |
| 20.7 | Ensure that Endpoint Protection for all Virtual Machines is installed (Manual) | the benchmark gives no command |
| 20.9 | Ensure only MFA enabled identities can access privileged Virtual Machine (Manual) | the benchmark gives no command |

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
