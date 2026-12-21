# CIS Microsoft Azure Storage Services Benchmark v2.0.1

Working files for the CIS Microsoft Azure Storage Services Benchmark v2.0.1.

## Files

| File | What it is |
| --- | --- |
| `CIS_Microsoft_Azure_Storage_Services_Benchmark_v2.0.1.xlsx` | All 64 recommendations with their audit and remediation details |
| `CIS_Microsoft_Azure_Storage_Services_Benchmark_v2.0.1.json` | The same recommendations as JSON |
| `l1_azure_storage_services_v2.sh` | Shell script: 0 ready to run, 26 to review first |
| `l2_azure_storage_services_v2.sh` | Shell script: 0 ready to run, 25 to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| L1 | 33 |
| L2 | 31 |

## Requirements

- The command line for Microsoft Azure Storage Services, already signed in to the right account
- Bash

## Usage

Test on a virtual machine or take a backup first. Without `--apply` nothing is changed.

```bash
./l1_azure_storage_services_v2.sh --show                 # list the settings and their commands
./l1_azure_storage_services_v2.sh --apply           # run the ready settings
./l1_azure_storage_services_v2.sh --apply --only ID # run one setting, also a review one
./l1_azure_storage_services_v2.sh --check                 # audit: what passes and fails, nothing changed
sudo ./l1_azure_storage_services_v2.sh --undo BACKUP --apply # undo a run from its backup folder
```

Each script holds only its own level, so for Level 2 run the Level 1 script as well.
`remediation.md` has the full steps, including those done in a console or a settings file.

`--apply` saves a copy of `/etc` first and prints the `--undo` command. `--check` tests the settings that have a check and lists the rest to check by hand. **Ready** settings run with `--apply`. **Review** settings need a decision or could lock you out, so they only run when you name them with `--only`.

## Review first (51)

| Number | Recommendation | Why |
| --- | --- | --- |
| 3.1.1 | Ensure soft delete on Backup vaults is Enabled (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in; it removes or turns off something in your account |
| 3.1.2 | Ensure immutability for Backup vaults is Enabled (Automated) | a command was rejoined from several lines; it has a placeholder to fill in |
| 3.1.3 | Ensure backup data in Backup vaults is encrypted using customer-managed keys (CMK) (Automated) | a command was rejoined from several lines; it has a placeholder to fill in |
| 3.1.4 | Ensure 'Use infrastructure encryption for this vault' is enabled on Backup vaults (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 3.1.5 | Ensure 'Cross Region Restore' is set to 'Enabled' on Backup vaults (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 3.1.6 | Ensure 'Cross Subscription Restore' is set to 'Disabled' or 'Permanently Disabled' on Backup vaults (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 3.2.1 | Ensure soft delete on Recovery Services vaults is Enabled (Automated) | a command was rejoined from several lines; it has a placeholder to fill in; it removes or turns off something in your account |
| 3.2.2 | Ensure immutability for Recovery Services vaults is Enabled (Automated) | part of it is file content or output, not a command; it has a placeholder to fill in |
| 3.2.3 | Ensure backup data in Recovery Services vaults is encrypted using customer-managed keys (CMK) (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 3.2.4 | Ensure 'Use infrastructure encryption for this vault' is enabled on Recovery Services vaults (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 3.2.5 | Ensure public network access on Recovery Services vaults is Disabled (Automated) | part of it is file content or output, not a command; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 3.2.6 | Ensure 'Cross Region Restore' is set to 'Enabled' on Recovery Services vaults (Automated) | part of it is file content or output, not a command; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 3.2.7 | Ensure 'Cross Subscription Restore' is set to 'Disabled' or 'Permanently Disabled' on Recovery Services vaults (Automated) | part of it is file content or output, not a command; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 3.2.8 | Ensure private endpoints are configured for Recovery Services Vaults (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in |
| 4.1 | Ensure 'Key encryption key' is set to a customer-managed key for Azure Managed Lustre file systems (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 7.1.1 | Ensure root squash for NFS file shares is configured (Microsoft.FileShares) (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 7.1.2 | Ensure encryption in transit is required for File Shares (Microsoft.FileShares) (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 7.1.3 | Ensure 'Public Endpoint Access' for File Shares is restricted to selected virtual networks (Microsoft.FileShares) (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 7.1.4 | Ensure 'Public Endpoint Access' is set to 'Disabled' for File Shares (Microsoft.FileShares) (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 7.1.5 | Ensure private endpoints are configured for File Shares (Microsoft.FileShares) (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 7.2.1 | Ensure soft delete for Azure File Shares is Enabled (Classic File Shares) (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in; it removes or turns off something in your account |
| 7.2.2 | Ensure 'SMB channel encryption' is set to 'AES-256-GCM' or higher for SMB file shares (Classic File Shares) (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 7.2.3 | Ensure 'SMB protocol version' is set to 'SMB 3.1.1' or higher for SMB file shares (Classic File Shares) (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 7.2.4 | Ensure root squash for NFS file shares is configured (Classic File Shares) (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 9.1 | Ensure 'Encryption key source' is set to 'Customer Managed Key' for Azure NetApp Files accounts (Automated) | a command was rejoined from several lines; it has a placeholder to fill in |
| 10.3 | Ensure that soft delete for blobs on Azure Blob Storage storage accounts is Enabled (Automated) | part of it is file content or output, not a command; it has a placeholder to fill in; it removes or turns off something in your account |
| 10.5 | Ensure 'Versioning' is set to 'Enabled' on Azure Blob Storage storage accounts (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 10.6 | Ensure locked immutability policies are used for containers storing business-critical blob data (Automated) | a command was rejoined from several lines; it has a placeholder to fill in |
| 14.1 | Ensure 'Public network access' is set to 'Disabled' on Azure Elastic SAN (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 14.2 | Ensure customer-managed keys (CMK) are used to encrypt data at rest on Azure Elastic SAN volume groups (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 16.1.1 | Ensure that 'Enable key rotation reminders' is enabled for each Storage Account (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 16.1.3 | Ensure that Storage Account Access Keys are Periodically Regenerated (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 16.1.4 | Ensure that a shared access signature (SAS) expiration policy is configured (Automated) | it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 16.1.5 | Ensure the shared access signature (SAS) expiration policy action is set to 'Block' (Automated) | it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 16.1.7 | Ensure 'Allow storage account key access' for Azure Storage Accounts is 'Disabled' (Automated) | part of it is file content or output, not a command; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 16.2.1 | Ensure Private Endpoints are used to access Storage Accounts (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in; it has alternatives or conditions |
| 16.2.2 | Ensure that 'Public Network Access' is 'Disabled' for storage accounts (Automated) | part of it is file content or output, not a command; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 16.2.3 | Ensure Default Network Access Rule for Storage Accounts is Set to Deny (Automated) | part of it is file content or output, not a command; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 16.4 | Ensure that 'Secure transfer required' is set to 'Enabled' (Automated) | a command was rejoined from several lines; it has a placeholder to fill in |
| 16.5 | Ensure that 'Enable Infrastructure Encryption' for Each Storage Account in Azure Storage is Set to 'Enabled' (Automated) | it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 16.6 | Ensure 'Allow Azure services on the trusted services list to access this storage account' is Enabled for Storage Account Access (Automated) | part of it is file content or output, not a command; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 16.7 | Ensure Soft Delete is Enabled for Azure Containers and Blob Storage (Automated) | it also needs file content or a setting that is not a command; it has a placeholder to fill in; it removes or turns off something in your account |
| 16.8 | Ensure storage logging is Enabled for Queue Service for 'Read', 'Write', and 'Delete' requests (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in; a file has to be edited; it comes with an example to adapt |
| 16.9 | Ensure storage logging is Enabled for Blob Service for 'Read', 'Write', and 'Delete' requests (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in; a file has to be edited; it comes with an example to adapt |
| 16.10 | Ensure storage logging is Enabled for Table Service for 'Read', 'Write', and 'Delete' Requests (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in; a file has to be edited; it comes with an example to adapt |
| 16.11 | Ensure the 'Minimum TLS version' for storage accounts is set to 'Version 1.2' (Automated) | it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 16.12 | Ensure 'Cross Tenant Replication' is not enabled (Automated) | part of it is file content or output, not a command; it has a placeholder to fill in |
| 16.13 | Ensure that 'Allow Blob Anonymous Access' is set to 'Disabled' (Automated) | part of it is file content or output, not a command; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 16.14 | Ensure Azure Resource Manager Delete locks are applied to Azure Storage Accounts (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 16.15 | Ensure Azure Resource Manager ReadOnly locks are considered for Azure Storage Accounts (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 16.16 | Ensure Redundancy is set to a geo-redundant option on critical Azure Storage Accounts (Automated) | part of it is file content or output, not a command; it also needs file content or a setting that is not a command; it has a placeholder to fill in |

## Not in the scripts (13)

| Number | Recommendation | Why |
| --- | --- | --- |
| 10.1 | Ensure 'Allowed Protocols' for shared access signature (SAS) tokens is set to 'HTTPS Only' (Manual) | the benchmark gives no command |
| 10.2 | Ensure that shared access signature (SAS) tokens expire within an hour (Manual) | the benchmark gives no command |
| 10.4 | Ensure stored access policies (SAP) are used when generating shared access signature (SAS) tokens (Manual) | the benchmark gives no command |
| 11.1 | Ensure double encryption is used for Azure Data Box in high-security environments (Manual) | the benchmark gives no command |
| 15.1 | Ensure 'Allowed Protocols' for shared access signature (SAS) tokens is set to 'HTTPS Only' (Manual) | the benchmark gives no command |
| 15.2 | Ensure that shared access signature (SAS) tokens expire within an hour (Manual) | the benchmark gives no command |
| 15.3 | Ensure stored access policies (SAP) are used when generating shared access signature (SAS) tokens (Manual) | the benchmark gives no command |
| 16.1.2 | Ensure 'Allowed Protocols' for shared access signature (SAS) tokens is set to 'HTTPS Only' (Manual) | the benchmark gives no command |
| 16.1.6 | Ensure that shared access signature (SAS) tokens expire within an hour (Manual) | the benchmark gives no command |
| 16.1.8 | Ensure Storage for Critical Data are Encrypted with Customer Managed Keys (CMK) (Manual) | the benchmark gives no command |
| 17.1 | Ensure that shared access signature (SAS) tokens expire within an hour (Manual) | the benchmark gives no command |
| 17.2 | Ensure stored access policies (SAP) are used when generating shared access signature (SAS) tokens (Manual) | the benchmark gives no command |
| 17.3 | Ensure Storage Explorer is using the latest version (Manual) | the benchmark gives no command |

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
