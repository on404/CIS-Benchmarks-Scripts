# CIS Microsoft Azure AI ML Services Benchmark v1.0.0

Working files for the CIS Microsoft Azure AI ML Services Benchmark v1.0.0.

## Files

| File | What it is |
| --- | --- |
| `CIS_Microsoft_Azure_AI_ML_Services_Benchmark_v1.0.0.xlsx` | All 129 recommendations with their audit and remediation details |
| `CIS_Microsoft_Azure_AI_ML_Services_Benchmark_v1.0.0.json` | The same recommendations as JSON |
| `l1_azure_ai_ml_services_v1.sh` | Shell script: 0 ready to run, 39 to review first |
| `l2_azure_ai_ml_services_v1.sh` | Shell script: 0 ready to run, 36 to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| L1 | 75 |
| L2 | 54 |

## Requirements

- The command line for Microsoft Azure AI ML Services, already signed in to the right account
- Bash

## Usage

Test on a virtual machine or take a backup first. Without `--apply` nothing is changed.

```bash
./l1_azure_ai_ml_services_v1.sh --show                 # list the settings and their commands
./l1_azure_ai_ml_services_v1.sh --apply           # run the ready settings
./l1_azure_ai_ml_services_v1.sh --apply --only ID # run one setting, also a review one
./l1_azure_ai_ml_services_v1.sh --check                 # audit: what passes and fails, nothing changed
sudo ./l1_azure_ai_ml_services_v1.sh --undo BACKUP --apply # undo a run from its backup folder
```

Each script holds only its own level, so for Level 2 run the Level 1 script as well.
`remediation.md` has the full steps, including those done in a console or a settings file.

`--apply` saves a copy of `/etc` first and prints the `--undo` command. `--check` tests the settings that have a check and lists the rest to check by hand. **Ready** settings run with `--apply`. **Review** settings need a decision or could lock you out, so they only run when you name them with `--only`.

## Review first (75)

| Number | Recommendation | Why |
| --- | --- | --- |
| 2.1.1.1 | Ensure Azure Content Understanding Uses a Managed Identity to Access Connected Storage (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in; it has alternatives or conditions |
| 2.1.1.2 | Ensure Content Filtering (Guardrails) is Enabled in Blocking Mode on Model Deployments Used by Content Understanding (Manual) | CIS marks it as Manual; a command was rejoined from several lines; it has a placeholder to fill in; a file has to be edited |
| 2.1.1.3 | Ensure Content Understanding Model Deployments Use a Data-Zone or Geography Deployment Type where Data Residency is Required (Manual) | CIS marks it as Manual; a command was rejoined from several lines; it has a placeholder to fill in |
| 2.1.2.1 | Ensure Azure Translator Uses a Managed Identity to Access Connected Storage (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in |
| 2.1.2.2 | Ensure a Regional Resource and Geographic Endpoints are Used for Azure Translator where Data Residency is Required (Manual) | CIS marks it as Manual; a command was rejoined from several lines; it has a placeholder to fill in |
| 2.1.3.2 | Ensure Bring Your Own Storage is Used for Azure Speech Custom Artifacts and Content Logs (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in |
| 2.1.5.1 | Ensure Azure Language Uses a Managed Identity to Access Connected Storage (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in |
| 2.1.6.1 | Ensure Azure Document Intelligence Uses a Managed Identity to Access Connected Storage (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in; it has alternatives or conditions |
| 2.2.1 | Ensure Unused Immersive Reader Accounts are Decommissioned (Manual) | CIS marks it as Manual; a command was rejoined from several lines; it has a placeholder to fill in; it removes or turns off something in your account |
| 2.4.1 | Ensure 'Public Network Access' is 'Disabled' for Azure Machine Learning Workspaces (Automated) | a command was rejoined from several lines; it has a placeholder to fill in |
| 2.4.2 | Ensure a Private Endpoint is Configured for Azure Machine Learning Workspaces (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in |
| 2.4.3 | Ensure 'Local Authentication' is 'Disabled' for Azure Machine Learning Compute (Automated) | part of it is file content or output, not a command; it has a placeholder to fill in |
| 2.4.4 | Ensure Azure Machine Learning Compute is Deployed in a Virtual Network with 'No Public IP' (Automated) | part of it is file content or output, not a command; it has a placeholder to fill in |
| 2.4.5 | Ensure the Workspace-Managed Virtual Network is Set to 'Allow Only Approved Outbound' for Azure Machine Learning Workspaces (Automated) | a command was rejoined from several lines; it has a placeholder to fill in |
| 2.4.6 | Ensure Azure Machine Learning Workspaces are Encrypted with a Customer-Managed Key (CMK) (Automated) | part of it is file content or output, not a command; it has a placeholder to fill in |
| 2.4.7 | Ensure 'Storage Account Access' is set to 'Identity-Based Access' for Azure Machine Learning Workspaces (Automated) | a command was rejoined from several lines; it has a placeholder to fill in |
| 2.4.8 | Ensure Diagnostic Settings are Configured for Azure Machine Learning Workspaces (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in |
| 2.4.9 | Ensure 'Idle Shutdown' is Enabled for Azure Machine Learning Compute Instances (Automated) | part of it is file content or output, not a command; it has a placeholder to fill in; a file has to be edited |
| 2.4.10 | Ensure Private Endpoints are Configured for Associated Key Vault, Storage, and Container Registry Resources (Manual) | CIS marks it as Manual; a command was rejoined from several lines; it has a placeholder to fill in |
| 2.4.11 | Ensure a Workspace-Managed Virtual Network is Enabled for Azure Machine Learning Workspaces (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in; it removes or turns off something in your account |
| 2.4.12 | Ensure Private DNS Zones are Configured for Azure Machine Learning Workspace Private Endpoints (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 2.9.1 | Ensure Only Approved and Generally Available Models are Deployed on Azure OpenAI in Foundry Models Accounts (Manual) | CIS marks it as Manual; a command was rejoined from several lines; part of it is file content or output, not a command; it has a placeholder to fill in; it removes or turns off something in your account |
| 2.10 | Ensure 'Local Authentication' is Disabled for Microsoft Foundry Accounts (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in; it removes or turns off something in your account |
| 2.11 | Ensure 'Default Network Access Rule' is 'Deny' for Microsoft Foundry Accounts (Automated) | a command was rejoined from several lines; part of it is file content or output, not a command; it has a placeholder to fill in |
| 2.12 | Ensure 'Public Network Access' is 'Disabled' for Microsoft Foundry Accounts (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 2.15 | Ensure a System-Assigned Managed Identity is Configured for Microsoft Foundry Accounts (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 2.16 | Ensure Diagnostic Settings are Configured for Microsoft Foundry Accounts (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 2.17 | Ensure Outbound Network Access is Restricted for Microsoft Foundry Accounts (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 2.18 | Ensure Microsoft Foundry RBAC Roles Are Assigned at the Lowest Applicable Scope (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; it also needs file content or a setting that is not a command; it has a placeholder to fill in; it removes or turns off something in your account |
| 2.19 | Ensure Microsoft Foundry Agent Identities Have an Assigned Owner and Sponsor (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 2.20 | Ensure Private DNS Zones are Configured for Microsoft Foundry Private Endpoints (Manual) | CIS marks it as Manual; a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 2.21 | Ensure Agent Network Injection is Configured for Microsoft Foundry Accounts that Host Agents (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 3.1 | Ensure 'Local Authentication' is Disabled for Azure AI Bot Service (Automated) | it also needs file content or a setting that is not a command; it has a placeholder to fill in; it removes or turns off something in your account |
| 3.2 | Ensure 'Public Network Access' is Disabled for Azure AI Bot Service (Automated) | it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 3.3 | Ensure Diagnostic Settings are Configured for Azure AI Bot Service (Automated) | it has a placeholder to fill in |
| 3.4 | Ensure Data is Encrypted with a Customer-Managed Key for Azure AI Bot Service (Automated) | it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 3.6 | Ensure the Messaging Endpoint is a Valid HTTPS URI for Azure AI Bot Service (Automated) | it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 4.1 | Ensure that Local Authentication is Disabled (Automated) | it also needs file content or a setting that is not a command; it has a placeholder to fill in; it removes or turns off something in your account |
| 4.2 | Ensure Network Access is Restricted to Selected IP Addresses (Automated) | part of it is file content or output, not a command; it has a placeholder to fill in |
| 4.3 | Ensure Private Endpoints are Used to Access Azure AI Search (Automated) | it has a placeholder to fill in |
| 4.4 | Ensure that 'Public Network Access' is 'Disabled' for Azure AI Search (Automated) | part of it is file content or output, not a command; it also needs file content or a setting that is not a command; it has a placeholder to fill in; it removes or turns off something in your account |
| 4.5 | Ensure Azure AI Search Objects are Encrypted with Customer-Managed Keys where Required (Automated) | it has a placeholder to fill in |
| 4.6 | Ensure Indexer Data Source Connections Use a Managed Identity Instead of Embedded Credentials (Manual) | CIS marks it as Manual; it has a placeholder to fill in; a file has to be edited |
| 4.7 | Ensure Diagnostic Settings are Configured for Azure AI Search (Automated) | it has a placeholder to fill in |
| 4.8 | Ensure a Shared Private Link is Used for Indexer Connections to Network-Restricted Data Sources (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 4.9 | Ensure Private DNS Zones are Configured for Azure AI Search Private Endpoints (Manual) | CIS marks it as Manual; a command was rejoined from several lines; part of it is file content or output, not a command; it has a placeholder to fill in |
| 5.1 | Ensure that Azure Databricks is deployed in a customer- managed virtual network (VNet) (Automated) | it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 5.2 | Ensure that Network Security Groups on Azure Databricks Subnets Deny Outbound Internet Traffic (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in; it removes or turns off something in your account |
| 5.3 | Ensure that Traffic is Encrypted Between Cluster Worker Nodes (Manual) | CIS marks it as Manual; a long script had wrapped lines; it has a placeholder to fill in |
| 5.7 | Ensure that Diagnostic Log Delivery is Configured for Azure Databricks (Automated) | a command was rejoined from several lines; it has a placeholder to fill in |
| 5.8 | Ensure Critical Data in Azure Databricks is Encrypted with Customer-managed Keys (CMK) (Manual) | CIS marks it as Manual; a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 5.9 | Ensure 'No Public IP' is Set to 'Enabled' (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 5.10 | Ensure 'Allow Public Network Access' is set to 'Disabled' (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 5.11 | Ensure Private Endpoints are used to access Azure Databricks workspaces (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 5.12 | Ensure Azure Databricks groups are reviewed periodically (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; it has a placeholder to fill in; it removes or turns off something in your account |
| 5.13 | Ensure 'Required NSG Rules' is not set to 'All Rules' for Azure Databricks Workspaces (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 5.14 | Ensure Customer-managed Keys are Configured for Azure Databricks Managed Disks (Manual) | CIS marks it as Manual; a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 5.15 | Ensure Customer-managed Keys are Configured for Azure Databricks DBFS Root Storage (Manual) | CIS marks it as Manual; a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 5.16 | Ensure 'Infrastructure Encryption' is Enabled for Azure Databricks (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 5.22 | Ensure Private DNS Zones are Configured for Azure Databricks Private Endpoints (Manual) | CIS marks it as Manual; a command was rejoined from several lines; part of it is file content or output, not a command; it has a placeholder to fill in |
| 7.1 | Ensure 'Public Network Access' is 'Disabled' for Azure AI Video Indexer (Automated) | a command was rejoined from several lines; it has a placeholder to fill in |
| 7.2 | Ensure a Private Endpoint is Used to Access Azure AI Video Indexer (Automated) | a command was rejoined from several lines; it has a placeholder to fill in |
| 7.3 | Ensure the Storage Account Linked to Azure AI Video Indexer Uses the Trusted-Service Exception with a Managed Identity (Manual) | CIS marks it as Manual; a command was rejoined from several lines; part of it is file content or output, not a command; it has a placeholder to fill in |
| 7.4 | Ensure Least-Privilege RBAC Roles are Assigned on Azure AI Video Indexer Accounts (Manual) | CIS marks it as Manual; a command was rejoined from several lines; it has a placeholder to fill in |
| 7.5 | Ensure Diagnostic Settings are Configured for Azure AI Video Indexer (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in |
| 7.9 | Ensure Private DNS Zones are Configured for Azure AI Video Indexer Private Endpoints (Manual) | CIS marks it as Manual; a command was rejoined from several lines; part of it is file content or output, not a command; it has a placeholder to fill in |
| 9.3 | Ensure a Managed Identity is Enabled on Azure Health Bot (Automated) | it has a placeholder to fill in |
| 9.4 | Ensure Diagnostic Settings are Configured for Azure Health Bot (Automated) | it has a placeholder to fill in; it has alternatives or conditions |
| 11.1 | Ensure a User-Assigned Managed Identity is Configured for the GeoCatalog (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in |
| 11.3 | Ensure Diagnostic Settings are Configured to Capture Audit and Ingestion Logs for the GeoCatalog (Automated) | a command was rejoined from several lines; it has a placeholder to fill in |
| 11.4 | Ensure GeoCatalog RBAC Role Assignments Follow Least Privilege (Manual) | CIS marks it as Manual; a command was rejoined from several lines; it has a placeholder to fill in; it removes or turns off something in your account |
| 11.5 | Ensure Cross-Tenant Partner Application Access to the GeoCatalog is Explicitly Authorized and Scoped to Least Privilege (Manual) | CIS marks it as Manual; a command was rejoined from several lines; it has a placeholder to fill in; it removes or turns off something in your account |
| 12.1 | Ensure the Azure SRE Agent Managed Identity Uses the 'Reader' Permission Level Unless Direct Autonomous Remediation Is Required (Manual) | CIS marks it as Manual; it has a placeholder to fill in; it removes or turns off something in your account |
| 12.2 | Ensure Managed Resource Groups Assigned to Azure SRE Agent Are Explicitly and Minimally Scoped (Manual) | CIS marks it as Manual; it has a placeholder to fill in; it removes or turns off something in your account |
| 12.5 | Ensure the 'SRE Agent Administrator' Role Is Restricted to a Minimal, Named Set of Users (Manual) | CIS marks it as Manual; it has a placeholder to fill in; it removes or turns off something in your account |

## Not in the scripts (54)

| Number | Recommendation | Why |
| --- | --- | --- |
| 2.1.1.4 | Ensure 'processingLocation' is Constrained for Content Understanding Prebuilt-Read and Layout Requests where Residency is Required (Manual) | the benchmark gives no command |
| 2.1.1.5 | Ensure Azure Content Understanding Production Analyzers Target the Generally Available API Version (Manual) | the benchmark gives no command |
| 2.1.1.6 | Ensure Face Data is Deleted After Processing When the Gated Face Capability is Used (Manual) | the benchmark gives no command |
| 2.1.2.3 | Ensure Custom Translator Workspaces Restrict Access to Models and Training Data (Manual) | the benchmark gives no command |
| 2.1.2.4 | Ensure Unneeded Custom Translator Training Data and Models are Deleted (Manual) | the benchmark gives no command |
| 2.1.3.1 | Ensure Audio and Transcription Content Logging is Disabled for Azure Speech Unless Explicitly Required (Manual) | the benchmark gives no command |
| 2.1.3.3 | Ensure Batch Transcription Outputs Specify Customer Storage and a Retention Time-to-Live for Azure Speech (Manual) | the benchmark gives no command |
| 2.1.3.4 | Ensure Custom Neural Voice, Personal Voice, and Text- to-Speech Avatar Deployments Follow Limited Access Consent and Disclosure Requirements (Manual) | the benchmark gives no command |
| 2.1.4.1 | Ensure Enrolled Face and Person-Group Data is Inventoried and Deleted When No Longer Required (Manual) | the benchmark gives no command |
| 2.1.4.2 | Ensure Face Recognition Features are Used Only Under an Approved Limited Access Registration (Manual) | the benchmark gives no command |
| 2.1.5.2 | Ensure 'LoggingOptOut' is Enabled for Sensitive Text Submitted to Azure Language (Manual) | the benchmark gives no command |
| 2.1.5.3 | Ensure Unused Custom Models, Deployments, and Projects are Deleted from Azure Language (Manual) | the benchmark gives no command |
| 2.1.6.2 | Ensure Azure Document Intelligence Clients Target a Supported, Non-Retiring API Version (Manual) | the benchmark gives no command |
| 2.1.6.3 | Ensure Sensitive Analyze Results are Purged with the Delete Analyze Result Operation where the 24-Hour Retention is Unacceptable (Manual) | the benchmark gives no command |
| 2.3.1 | Ensure Training Images and Model Iterations are Deleted When No Longer Required for Custom Vision Accounts (Manual) | the benchmark gives no command |
| 2.5.1 | Ensure Prompt Shields is Applied to Generative Workloads that Pass Untrusted Input to a Model (Manual) | the benchmark gives no command |
| 2.5.2 | Ensure Blocklists and Custom Categories are Governed for Domain-Specific Content Moderation (Manual) | the benchmark gives no command |
| 2.6.1 | Ensure a Managed Identity is Used for Tool and Connected- Resource Access for Foundry Agent Service Accounts (Manual) | the benchmark gives no command |
| 2.6.2 | Ensure a Retention and Deletion Process is Defined and Enforced for Foundry Agent Service Thread and Message Data (Manual) | the benchmark gives no command |
| 2.7.1 | Ensure Content Filtering (Guardrails) is Enabled in Blocking Mode for Foundry Models Deployments (Manual) | the benchmark gives no command |
| 2.8.1 | Ensure Server-Side Tracing is Enabled for Azure AI Foundry Projects (Manual) | the benchmark gives no command |
| 2.8.2 | Ensure Risk and Safety Evaluators are Run Before Production Deployment for Azure AI Foundry Projects (Manual) | the benchmark gives no command |
| 2.8.3 | Ensure Alerts are Configured for Harmful-Content and Quality-Threshold Findings for Azure AI Foundry Projects (Manual) | the benchmark gives no command |
| 2.8.4 | Ensure Access and Retention are Governed for Azure AI Foundry Trace Data (Manual) | the benchmark gives no command |
| 2.9.2 | Ensure the Abuse-Monitoring and Modified-Content- Management Posture is Governed and Justified for Azure OpenAI in Foundry Models Accounts (Manual) | the benchmark gives no command |
| 2.13 | Ensure Private Endpoints are Used for Microsoft Foundry Accounts (Automated) | the benchmark gives no command |
| 2.14 | Ensure Data is Encrypted with a Customer-Managed Key where Required for Microsoft Foundry Accounts (Automated) | the benchmark gives no command |
| 3.5 | Ensure Direct Line and Web Chat Channel Secrets are Stored Securely and Rotated (Manual) | the benchmark gives no command |
| 5.4 | Ensure that Users and Groups are Synced from Microsoft Entra ID to Azure Databricks (Manual) | the benchmark gives no command |
| 5.5 | Ensure that Unity Catalog is Configured for Azure Databricks (Manual) | the benchmark gives no command |
| 5.6 | Ensure that Usage is Restricted and Expiry is Enforced for Databricks Personal Access Tokens (Manual) | the benchmark gives no command |
| 5.17 | Ensure that Workspace Admin Capabilities are Restricted in Azure Databricks (Manual) | the benchmark gives no command |
| 5.18 | Ensure that Workspace Access for Azure Databricks Personnel is Time-Bound or Disabled (Manual) | the benchmark gives no command |
| 5.19 | Ensure that the 'Allow Unrestricted Cluster Creation' Entitlement is Restricted in Azure Databricks (Manual) | the benchmark gives no command |
| 5.20 | Ensure that 'Enforce User Isolation' is Enabled for Azure Databricks Clusters (Manual) | the benchmark gives no command |
| 5.21 | Ensure Least-Privilege Access Control and Object Ownership are Enforced on Unity Catalog Data Objects (Manual) | the benchmark gives no command |
| 5.23 | Ensure Public Access to Azure Databricks Workspaces is Restricted to Approved Networks (Automated) | the benchmark gives no command |
| 5.24 | Ensure Serverless Egress Control is Set to 'Restricted Access' for Azure Databricks Workspaces (Automated) | the benchmark gives no command |
| 7.6 | Ensure Indexed Video and Insight Retention is Minimized on Azure AI Video Indexer (Manual) | the benchmark gives no command |
| 7.7 | Ensure Video Privacy is Set to Private Unless Public Sharing is an Explicit Business Requirement (Manual) | the benchmark gives no command |
| 7.8 | Ensure Face Identification, Customization, and Celebrity Recognition Comply with Limited Access Registration and Responsible-AI Restrictions (Manual) | the benchmark gives no command |
| 9.1 | Ensure 'Microsoft Entra Access Management' is Enabled for Azure Health Bot (Automated) | the benchmark gives no command |
| 9.2 | Ensure Customer-Managed Keys are Used to Encrypt Azure Health Bot Data at Rest (Automated) | the benchmark gives no command |
| 9.5 | Ensure Custom Telemetry Does Not Persist End-User Message Content Unless Required (Manual) | the benchmark gives no command |
| 9.6 | Ensure Azure Health Bot Secrets are Rotated on a Defined Schedule and Not Exposed Client-Side (Manual) | the benchmark gives no command |
| 9.7 | Ensure End User Authentication is Enabled for Azure Health Bot Webchat and Directline Channels (Manual) | the benchmark gives no command |
| 9.8 | Ensure End User Consent is Required Before Interaction with Azure Health Bot (Manual) | the benchmark gives no command |
| 9.9 | Ensure Conversation Log Retention is Configured for Azure Health Bot Where Required (Manual) | the benchmark gives no command |
| 9.10 | Ensure Azure Health Bot Audit Trails are Reviewed on a Defined Schedule (Manual) | the benchmark gives no command |
| 9.11 | Ensure Azure Health Bot Data Connections Use an Authentication Provider Where Required (Manual) | the benchmark gives no command |
| 11.2 | Ensure GeoCatalog Blob Storage Ingestion Sources Use a Managed Identity Rather than a Shared Access Signature (Manual) | the benchmark gives no command |
| 12.3 | Ensure Azure SRE Agent Response Plans and Scheduled Tasks Affecting Production Use 'Review' Run Mode (Manual) | the benchmark gives no command |
| 12.4 | Ensure Global Tool Access Policies Deny Destructive Command Patterns (Manual) | the benchmark gives no command |
| 13.1 | Ensure Content Safety Is Integrated for Phi Models Deployed via Managed Compute (Manual) | the benchmark gives no command |

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
