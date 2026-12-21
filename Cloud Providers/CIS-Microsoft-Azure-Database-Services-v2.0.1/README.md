# CIS Microsoft Azure Database Services Benchmark v2.0.1

Working files for the CIS Microsoft Azure Database Services Benchmark v2.0.1.

## Files

| File | What it is |
| --- | --- |
| `CIS_Microsoft_Azure_Database_Services_Benchmark_v2.0.1.xlsx` | All 50 recommendations with their audit and remediation details |
| `CIS_Microsoft_Azure_Database_Services_Benchmark_v2.0.1.json` | The same recommendations as JSON |
| `l1_azure_database_services_v2.sh` | Shell script: 0 ready to run, 17 to review first |
| `l2_azure_database_services_v2.sh` | Shell script: 0 ready to run, 5 to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| L1 | 28 |
| L2 | 22 |

## Requirements

- The command line for Microsoft Azure Database Services, already signed in to the right account
- Bash

## Usage

Test on a virtual machine or take a backup first. Without `--apply` nothing is changed.

```bash
./l1_azure_database_services_v2.sh --show                 # list the settings and their commands
./l1_azure_database_services_v2.sh --apply           # run the ready settings
./l1_azure_database_services_v2.sh --apply --only ID # run one setting, also a review one
./l1_azure_database_services_v2.sh --check                 # audit: what passes and fails, nothing changed
sudo ./l1_azure_database_services_v2.sh --undo BACKUP --apply # undo a run from its backup folder
```

Each script holds only its own level, so for Level 2 run the Level 1 script as well.
`remediation.md` has the full steps, including those done in a console or a settings file.

`--apply` saves a copy of `/etc` first and prints the `--undo` command. `--check` tests the settings that have a check and lists the rest to check by hand. **Ready** settings run with `--apply`. **Review** settings need a decision or could lock you out, so they only run when you name them with `--only`.

## Review first (22)

| Number | Recommendation | Why |
| --- | --- | --- |
| 2.7 | Ensure Azure Cache for Redis is Using a Private Link (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in; the next step depends on what the command shows; it uses a value that you have to set first |
| 2.9 | Ensure 'Access Keys Authentication' is set to 'Disabled' (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in; it removes or turns off something in your account |
| 2.10 | Ensure 'Update Channel' is set to 'Stable' (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 3.3 | Ensure that 'disableLocalAuth' is set to 'true' (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in; it removes or turns off something in your account |
| 3.6 | Ensure the firewall does not allow all network traffic (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 5.5 | Ensure server parameter 'audit_log_enabled' is set to 'ON' for MySQL flexible server (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 5.6 | Ensure server parameter 'audit_log_events' has 'CONNECTION' set for MySQL flexible server (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 5.8 | Ensure server parameter 'require_secure_transport' is set to 'ON' for MySQL Server (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 5.9 | Ensure server parameter 'tls_version' is set to 'TLSv1.2' (or higher) for MySQL flexible server (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 6.5 | Ensure server parameter 'connection_throttle.enable' is set to 'ON' for PostgreSQL server (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 6.6 | Ensure server parameter 'logfiles.retention_days' is greater than 3 days for PostgreSQL server (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 6.7 | Ensure server parameter 'log_checkpoints' is set to 'ON' for PostgreSQL server (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 6.8 | Ensure server parameter 'log_disconnections' is set to 'ON' for PostgreSQL servers (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 6.9 | Ensure server parameter 'log_connections' is set to 'ON' for PostgreSQL servers (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 6.10 | Ensure server parameter 'require_secure_transport' is set to 'ON' for PostgreSQL server (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 6.11 | Ensure server parameter 'ssl_min_protocol_version' is set to 'TLSv1.2' or higher for PostgreSQL server (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 9.2 | Ensure that 'Public Network Access' is set to 'Disable' (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 9.3 | Ensure no Azure SQL Database firewall rule is overly permissive (Automated) | a command was rejoined from several lines; part of it is file content or output, not a command; it also needs file content or a setting that is not a command; it has a placeholder to fill in; it removes or turns off something in your account |
| 9.4 | Ensure SQL server's Transparent Data Encryption (TDE) protector is encrypted with Customer-managed key (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 9.5 | Ensure that Microsoft Entra authentication is Configured for SQL Servers (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 9.6 | Ensure that 'Data encryption' is set to 'On' on a SQL Database (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 9.8 | Ensure 'Minimum TLS Version' is set to 'TLS 1.2' or higher (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |

## Not in the scripts (28)

| Number | Recommendation | Why |
| --- | --- | --- |
| 2.1 | Ensure 'Microsoft Entra Authentication' is 'Enabled' (Manual) | the benchmark gives no command |
| 2.2 | Ensure that 'Allow access only via SSL' is set to 'Yes' (Automated) | the benchmark gives no command |
| 2.3 | Ensure that 'Minimum TLS version' is set to TLS v1.2 (or higher) (Manual) | the benchmark gives no command |
| 2.4 | Ensure that 'Access Policies' are Implemented and Reviewed Periodically (Manual) | the benchmark gives no command |
| 2.5 | Ensure that 'System Assigned Managed Identity' is set to 'On' (Manual) | the benchmark gives no command |
| 2.6 | Ensure that 'Public Network Access' is 'Disabled' (Manual) | the benchmark gives no command |
| 2.8 | Ensure that Azure Cache for Redis is Using Customer- Managed Keys (Manual) | the benchmark gives no command |
| 3.1 | Ensure That 'Firewalls & Networks' Is Limited to Use Selected Networks Instead of All Networks (Automated) | the benchmark gives no command |
| 3.2 | Ensure that Cosmos DB uses Private Endpoints where possible (Automated) | the benchmark gives no command |
| 3.4 | Ensure `Public Network Access` is `Disabled` (Manual) | the benchmark gives no command |
| 3.5 | Ensure critical data is encrypted with customer-managed keys (CMK) (Manual) | the benchmark gives no command |
| 3.7 | Ensure that Cosmos DB Logging is Enabled (Manual) | the benchmark gives no command |
| 4.1 | Ensure Data Factory is encrypted using Customer Managed Keys (Manual) | the benchmark gives no command |
| 4.2 | Ensure Data Factory is using Managed Identities (Automated) | the benchmark gives no command |
| 4.3 | Ensure that Data Factory is using Azure Key Vault to store Credentials and Secrets (Manual) | the benchmark gives no command |
| 4.4 | Ensure that Data Factory is using RBAC to manage privilege assignment (Manual) | the benchmark gives no command |
| 5.1 | Ensure Azure Database for MySQL uses Customer Managed Keys for Encryption at Rest (Manual) | the benchmark gives no command |
| 5.2 | Ensure Azure Database for MySQL uses only Microsoft Entra Authentication (Automated) | the benchmark gives no command |
| 5.3 | Ensure `Public Network Access` is `Disabled` for Azure Database for MySQL (Automated) | the benchmark gives no command |
| 5.4 | Ensure Private Endpoints Are Used for Azure MySQL Databases (Automated) | the benchmark gives no command |
| 5.7 | Ensure server parameter 'error_server_log_file' is Enabled for MySQL Database Server (Manual) | the benchmark gives no command |
| 6.1 | Ensure Azure Database for PostgreSQL uses Customer Managed Keys for Encryption at Rest (Manual) | the benchmark gives no command |
| 6.2 | Ensure Azure Database for PostgreSQL uses only Microsoft Entra Authentication (Manual) | the benchmark gives no command |
| 6.3 | Ensure `Public Network Access` is `Disabled` for Azure Database for PostgreSQL (Automated) | the benchmark gives no command |
| 6.4 | Ensure Private Endpoints Are Used for Azure Database for PostgreSQL (Automated) | the benchmark gives no command |
| 9.1 | Ensure that 'Auditing' is set to 'On' (Automated) | the benchmark gives no command |
| 9.7 | Ensure that 'Auditing' Retention is 'greater than 90 days' (Automated) | the benchmark gives no command |
| 9.9 | Ensure that local authentication is 'Disabled' for Azure SQL Databases (Manual) | the benchmark gives no command |

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
