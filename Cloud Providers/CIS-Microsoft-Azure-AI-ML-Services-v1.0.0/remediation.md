# Remediation steps - CIS Microsoft Azure AI ML Services Benchmark v1.0.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 2.1.1.1 Ensure Azure Content Understanding Uses a Managed Identity to Access Connected Storage (Manual)

Level: L1

Remediate from Azure Portal
1. Navigate to the Azure Content Understanding account in the Azure portal. Under
Resource Management, select Identity, and if no managed identity is
enabled set System assigned Status to On and select Save.
2. Open the Azure Blob Storage account that holds labeled training samples for
custom analyzers, select Access control (IAM), choose Add role
assignment, assign the Storage Blob Data Contributor role to the
Azure Content Understanding account's managed identity, and save. (Storage-
account network and access hardening is covered by the CIS Microsoft Azure
Storage Services Benchmark and is not performed here.)
3. In the Content Understanding Studio project's connected storage, reconfigure the
connection to authenticate with the managed identity, and remove any stored
SAS token or account key.
4. Repeat for each Azure Content Understanding account and its connected
storage.
Remediate from Azure CLI
Enable the identity if needed, then grant it the role on the storage account:

```text
az cognitiveservices account identity assign --resource-group <resource-group> --name <account-name>
principalId=$(az cognitiveservices account identity show --resource-group <resource-group> --name <account-name> --query principalId -o tsv)
az role assignment create --assignee $principalId --role "Storage Blob Data Contributor" --scope <storage-account-resource-id>
```

Reconfigure the Studio project's connected storage to use the identity and remove any
SAS token or key in the connection settings.

## 2.1.1.2 Ensure Content Filtering (Guardrails) is Enabled in Blocking Mode on Model Deployments Used by Content Understanding (Manual)

Level: L1

Remediate from Azure Portal
1. In Microsoft Foundry, open the project and select Guardrails + controls,
then Content filters, then Create content filter (or edit the filter
associated with the deployment).
2. On the input and output filter steps, set the relevant harm categories to Block
(not Annotate only) at the required severities, and enable Prompt Shields
indirect-attack detection.
3. On the deployment step, associate the filter with each model deployment bound
to a production Content Understanding analyzer.
4. Ensure downstream automation treats a blocked or flagged content_filters
result as a failure rather than consuming the output, and test the analyzers to
tune category thresholds against false positives.
Disabling filters requires a Microsoft Limited Access review; enabling blocking mode
does not.
Remediate from Azure CLI
Author a Blocking-mode content-filter policy with the required categories and Prompt
Shields enabled, then bind it to the deployment:

```text
az cognitiveservices account deployment update --name <account-name> --resource-group <resource-group> --deployment-name <deployment-name> --rai-policy-name <blocking-policy-name>
```

Confirm the deployment's properties.raiPolicyName now references the blocking
policy.

## 2.1.1.3 Ensure Content Understanding Model Deployments Use a Data-Zone or Geography Deployment Type where Data Residency is Required (Manual)

Level: L2

Note: The deployment type cannot be changed after creation; remediate by creating a
new deployment with the required type and repointing analyzers to it.
Remediate from Azure Portal
1. In Microsoft Foundry, under Models + endpoints, create a new deployment
of the required model with Deployment type set to a Data Zone or regional
(Standard / Provisioned managed) option in the required geography.
2. Update the Content Understanding analyzers to use the compliant deployment,
and retire the global deployment.
3. Confirm the required models and versions are available in the chosen data zone
or geography.
Remediate from Azure CLI
Create the deployment with the required --sku-name (for example
DataZoneStandard):

```text
az cognitiveservices account deployment create --name <account-name> --resource-group <resource-group> --deployment-name <deployment-name> --model-name <model> --model-version <version> --sku-name DataZoneStandard --sku-capacity <capacity>
```

Update the Content Understanding analyzers to use the new deployment and retire the
global deployment.

## 2.1.1.4 Ensure 'processingLocation' is Constrained for Content Understanding Prebuilt-Read and Layout Requests where Residency is Required (Manual)

Level: L2

Note: This recommendation has no Azure management-plane method (Portal, CLI,
PowerShell, or Policy); it is remediated by updating the prebuilt-read and
prebuilt-layout request definitions and any fronting gateway policy.
Update the prebuilt-read and prebuilt-layout request definitions to set
processingLocation to the approved value - geography or dataZone in the
required location - for the workload's residency requirement, and confirm the parameter
is applied on each such request path. Where the endpoint is fronted by API
management or a gateway, enforce the approved processingLocation there so
callers cannot omit it or set global.

## 2.1.1.5 Ensure Azure Content Understanding Production Analyzers Target the Generally Available API Version (Manual)

Level: L1

Note: This recommendation has no Azure management-plane method (Portal, CLI,
PowerShell, or Policy); it is remediated by updating each production analyzer's or
client's api-version request parameter or SDK version.
Update production analyzers and clients to target the generally available API version
(2025-11-01), following the Microsoft preview-to-GA migration guidance
(https://learn.microsoft.com/en-us/azure/ai-services/content-understanding/how-
to/migration-preview-to-ga):
1. Set the api-version request parameter (or SDK version) to 2025-11-01 for
production analyzers.
2. Rebuild any analyzer created on a preview API so it runs on the GA version,
noting that the GA API retains labeled training data where the preview API
distilled it.
3. Reserve 2026-06-01-preview for evaluation environments only.

## 2.1.1.6 Ensure Face Data is Deleted After Processing When the Gated Face Capability is Used (Manual)

Level: L1

Update the Content Understanding pipelines that use the Face capability to delete the
analysis result once processing completes, so face groupings are removed rather than
left to expire after 48 hours:
1. On each processing path that produces face data, issue the Delete Result
operation - REST DELETE
{endpoint}/contentunderstanding/analyzerResults/{operationId
}?api-version=2025-11-01, or the equivalent SDK call - after the result has
been consumed.
2. Confirm an HTTP 204 No Content response so the result and its face
groupings are purged.

## 2.1.2.1 Ensure Azure Translator Uses a Managed Identity to Access Connected Storage (Manual)

Level: L1

Remediate from Azure Portal
1. Open the Azure Translator account. Under Resource Management, select
Identity, set System assigned Status to On, and select Save.
2. Open the source and target Blob Storage containers used by Document
Translation, select Access control (IAM) \> Add role assignment, and
assign Storage Blob Data Contributor to the Translator account's
managed identity.
3. Reconfigure the Document Translation jobs so the source and target container
URLs are plain blob URLs with no SAS query string, and remove any stored SAS
token or account key.
4. Repeat for each Azure Translator account and its connected storage.
Remediate from Azure CLI
Enable the identity, capture its principal ID, and grant it the role:

```text
az cognitiveservices account identity assign --resource-group <resource-group> --name <account-name>
principalId=$(az cognitiveservices account identity show --resource-group <resource-group> --name <account-name> --query principalId -o tsv)
az role assignment create --assignee $principalId --role "Storage Blob Data Contributor" --scope <storage-account-resource-id>
```

Update the Document Translation jobs to use plain blob URLs with no SAS query string,
and remove any stored SAS token or account key.

## 2.1.2.2 Ensure a Regional Resource and Geographic Endpoints are Used for Azure Translator where Data Residency is Required (Manual)

Level: L2

Note: A resource's region cannot be changed after creation; remediation requires
creating a new regional resource and migrating to it.
Remediate from Azure Portal
1. Create a new Translator resource, selecting an approved regional geography
(not Global) as its Region.
2. Update the clients to call the matching region-specific endpoint for the new
resource.
3. Retire the previous resource once migration is complete.
Remediate from Azure CLI
Create the new regional resource:

```text
az cognitiveservices account create --name <account-name> --resource-group <resource-group> --kind TextTranslation --sku <sku> --location <approved-region>
```

Then update the clients to call the region-specific endpoint for the new resource, and
retire the previous resource once migration is complete.

## 2.1.2.3 Ensure Custom Translator Workspaces Restrict Access to Models and Training Data (Manual)

Level: L2

Note: This recommendation has no Azure management-plane method (Portal, CLI,
PowerShell, or Policy); it is remediated by updating each Custom Translator
workspace's sharing controls in the Custom Translator portal.
Restrict each Custom Translator workspace to authorized users through its Workspace
settings sharing controls in the Custom Translator portal, removing access for users
who no longer require it, and enable Restrict access to workspace models so
published models only serve requests from the originating Translator resource.

## 2.1.2.4 Ensure Unneeded Custom Translator Training Data and Models are Deleted (Manual)

Level: L1

Note: This recommendation has no Azure management-plane method (Portal, CLI,
PowerShell, or Policy); it is remediated by updating the Custom Translator workspaces
in the Custom Translator portal.
In the Custom Translator portal, delete the trained and published models, uploaded
document sets, and projects that are no longer needed from each workspace. A model
must be unpublished before its project can be deleted, and a project cannot be deleted
while a model is publishing or training - unpublish the model or wait for training to
complete first. Confirm the removed items no longer appear in the workspace.

## 2.1.3.1 Ensure Audio and Transcription Content Logging is Disabled for Azure Speech Unless Explicitly Required (Manual)

Level: L1

Note: This recommendation has no Azure management-plane method (Portal, CLI,
PowerShell, or Policy); it is remediated by updating the custom endpoints via the
Speech-to-text REST API and the client sessions handling sensitive audio.
Disable content logging on any custom endpoint where it is not required, and remove
client-side audio logging from sessions handling sensitive audio. Where logging is
genuinely required, redirect it to customer-owned storage with Bring Your Own Storage
and delete existing logged audio no longer needed.
Set the endpoint's logging state with the Speech-to-text REST API v3.x
Endpoints_Update operation:

```text
PATCH https://<resource-
name>.cognitiveservices.azure.com/speechtotext/v3.2/endpoints/<endpoint-id>
{ "properties": { "contentLoggingEnabled": false } }
```

Remove SpeechConfig.EnableAudioLogging() and any storeAudio=true
query parameter from client sessions that handle sensitive audio.

## 2.1.3.2 Ensure Bring Your Own Storage is Used for Azure Speech Custom Artifacts and Content Logs (Manual)

Level: L2

Remediate from Azure Portal
1. Create a new Speech resource; during creation, enable a system-assigned
managed identity and associate a customer-owned storage account as Bring
Your Own Storage.
2. Grant the resource's managed identity access to that storage account.
3. Migrate existing customization artifacts to the new resource, and harden the
storage account per the CIS Microsoft Azure Storage Services Benchmark.
Remediate from Azure CLI
Create the resource with Bring Your Own Storage bound at creation:

```text
az cognitiveservices account create --resource-group <resource-group> --name <account-name> --kind SpeechServices --sku S0 --location <region> --assign-identity --yes --storage '[{"resourceId": "/subscriptions/<subscription-
id>/resourceGroups/<resource-
group>/providers/Microsoft.Storage/storageAccounts/<storage-account-name>"}]'
```

Grant the resource's managed identity access to the storage account, migrate existing
customization artifacts, and harden the storage account per the CIS Microsoft Azure
Storage Services Benchmark.

## 2.1.3.3 Ensure Batch Transcription Outputs Specify Customer Storage and a Retention Time-to-Live for Azure Speech (Manual)

Level: L2

Note: This recommendation has no Azure management-plane method (Portal, CLI,
PowerShell, or Policy); it is remediated by updating the batch transcription job
definitions.
Update the batch transcription job definitions so each create-transcription request sets,
inside its properties, a bounded retention time-to-live - timeToLiveHours in the
current v3.2 API (or timeToLive in v3.0/v3.1) - so results auto-delete after the retrieval
window. On a resource that is not Bring Your Own Storage-enabled, also set a
destinationContainerUrl that points to a customer-owned storage account; on a
Bring Your Own Storage-enabled resource, omit destinationContainerUrl so
results route to the customer-owned storage automatically. Harden that storage account
per the CIS Microsoft Azure Storage Services Benchmark.

## 2.1.3.4 Ensure Custom Neural Voice, Personal Voice, and Text- to-Speech Avatar Deployments Follow Limited Access Consent and Disclosure Requirements (Manual)

Level: L2

For each custom neural voice, personal voice, or text-to-speech avatar deployment,
obtain and maintain the Microsoft Limited Access registration for the approved use
case, record verified voice-talent consent, and implement the required disclosure that
the voice is synthetic. Retire any custom-voice deployment that cannot be brought
under an approved registration with documented consent.

## 2.1.4.1 Ensure Enrolled Face and Person-Group Data is Inventoried and Deleted When No Longer Required (Manual)

Level: L1

Note: This recommendation has no Azure management-plane method (Portal, CLI,
PowerShell, or Policy); it is remediated by updating the enrolled Face data via the Face
API delete operations.
Delete the enrolled Face data that is no longer required using the Face API delete
operations, then confirm it no longer appears in the list operations. Match the delete
operation to the container type:
1. To remove an entire enrolled container together with every person and face
template it holds, call Delete Person Group or Delete Large Person Group
(person-group-operations); in REST form, for example DELETE
{endpoint}/face/{apiVersion}/persongroups/{personGroupId}.
2. To remove individual enrolled identities or faces, call Delete Person Group
Person (or Delete Large Person Group Person), or Delete Person Group Person
Face to remove a single persisted face.
3. For PersonDirectory data, call Delete Person (person-directory-
operations) to delete the person and its face templates. Note: Delete Dynamic
Person Group only removes the group's references to its persons - it does not
delete the underlying PersonDirectory person or its face data - so call Delete
Person to erase the biometric data itself.
4. Re-run the corresponding list operations and confirm the deleted person groups,
persons, and faces no longer return.

## 2.1.4.2 Ensure Face Recognition Features are Used Only Under an Approved Limited Access Registration (Manual)

Level: L2

For each workload that uses the gated Face features - recognition, verification,
identification, grouping, or liveness - obtain and maintain a Microsoft Limited Access
registration for the approved use case (submit the Face Recognition registration form at
aka.ms/facerecognition) and document the scope of use. Discontinue any recognition,
identification, verification, or liveness use that cannot be brought under an approved
registration; non-identifying face detection may continue without registration. Review the
registrations and their use cases periodically, since Microsoft can revoke access if use
shifts outside the approved scope.

## 2.1.5.1 Ensure Azure Language Uses a Managed Identity to Access Connected Storage (Manual)

Level: L1

Remediate from Azure Portal
1. In the Azure portal, open the Azure Language account. Under Resource
Management, select Identity, set the System assigned identity Status to
On, and select Save. If the resource region is Global, a managed identity
cannot be used - create a regional resource in an approved geography instead.
2. Open the Azure Blob Storage container that holds custom-project training data
and label files, select Access control (IAM), then Add role assignment,
assign the Storage Blob Data Contributor role to the Language
account's managed identity, and save. Storage-account network and key
hardening is covered by the CIS Microsoft Azure Storage Services Benchmark
and is not performed here.
3. Reconfigure the storage connection to use the managed identity: for a custom
project, bind the storage account under the Language resource's Features with
the identity enabled; for asynchronous or native-document requests, supply a
plain container URL with no shared access signature query string, and remove
any stored shared access signature token or account key.
4. Repeat for each Azure Language account and its connected storage.
Remediate from Azure CLI
Enable the identity if it is not already enabled, capture its principal ID, and grant the role
on the connected storage account:

```text
az cognitiveservices account identity assign --resource-group <resource-group> --name <account-name>
principalId=$(az cognitiveservices account identity show --resource-group <resource-group> --name <account-name> --query principalId -o tsv)
az role assignment create --assignee $principalId --role "Storage Blob Data Contributor" --scope <storage-account-resource-id>
```

Then reconfigure the Language Studio project connection or the request payload to
authenticate with the managed identity and remove any shared access signature token
or account key. This step is set in the project connection or the request, not through an
account-level command.

## 2.1.5.2 Ensure 'LoggingOptOut' is Enabled for Sensitive Text Submitted to Azure Language (Manual)

Level: L2

Note: This recommendation has no Azure management-plane method (Portal, CLI,
PowerShell, or Policy); it is remediated by updating each client, SDK call, or integration
that submits sensitive text.
Update each client, SDK call, or integration that submits sensitive text to the affected
endpoints to include the loggingOptOut=true query parameter on the request. For
example, append the parameter to the endpoint URL:

```text
https://<your-resource-name>.cognitiveservices.azure.com/language/:analyze-text?api-version=<version>&loggingOptOut=true
```

Redeploy the updated clients and confirm the parameter is applied on every request
path that carries sensitive text.

## 2.1.5.3 Ensure Unused Custom Models, Deployments, and Projects are Deleted from Azure Language (Manual)

Level: L1

Note: This recommendation has no Azure management-plane method (Portal, CLI,
PowerShell, or Policy); it is remediated by updating the projects, models, and
deployments via Language Studio or the Language authoring REST API delete
operations.
Delete each project, trained model, and deployment identified as no longer needed,
using Language Studio or the Language authoring REST API delete operations:
1. Delete an unused deployment - for example, Custom Text or Custom NER
DELETE {endpoint}/language/authoring/analyze-
text/projects/{project-name}/deployments/{deployment-
name}?api-version=\<version\>, or the conversational .../analyze-
conversations/projects/{project-
name}/deployments/{deployment-name} equivalent.
2. Delete an unused trained model - for example DELETE
{endpoint}/language/authoring/analyze-
text/projects/{project-name}/models/{trained-model-
label}?api-version=\<version\>.
3. Delete the project once its deployments and models are removed.
Confirm the deleted projects, models, and deployments no longer appear for the
resource.

## 2.1.6.1 Ensure Azure Document Intelligence Uses a Managed Identity to Access Connected Storage (Manual)

Level: L1

Remediate from Azure Portal
1. In the Azure portal, open the Azure Document Intelligence account.
2. Under Resource Management, select Identity, set the system-assigned
identity Status to On, and select Save.
3. Open the connected Azure Blob Storage account, select Access control
(IAM), then Add role assignment, and assign Storage Blob Data
Reader (or Storage Blob Data Contributor where Studio write-back or a
network-restricted account requires it) to the Document Intelligence account's
managed identity.
4. In the training request or Document Intelligence Studio project, set the storage
connection's container URL to a plain blob URL with no shared access signature
query string, and remove any stored account key.
5. Repeat for each Azure Document Intelligence account and its connected storage.
Remediate from Azure CLI
Enable the identity if needed, capture its principal ID, and grant the role:

```text
az cognitiveservices account identity assign --resource-group <resource-group> --name <account-name>
principalId=$(az cognitiveservices account identity show --resource-group <resource-group> --name <account-name> --query principalId -o tsv)
az role assignment create --assignee $principalId --role "Storage Blob Data Reader" --scope <storage-account-resource-id>
```

Update the training request or Studio project's container URL to a plain blob URL with
no SAS query string, and remove any stored account key.

## 2.1.6.2 Ensure Azure Document Intelligence Clients Target a Supported, Non-Retiring API Version (Manual)

Level: L1

Note: This recommendation has no Azure management-plane method (Portal, CLI,
PowerShell, or Policy); it is remediated by updating each affected client's api-
version request parameter or SDK package version.
Migrate each affected client to v4.0 (2024-11-30), following the Microsoft migration
guidance (https://learn.microsoft.com/azure/ai-services/document-
intelligence/versioning/migration-guide-overview?view=doc-intel-4.0.0):
1. Update the SDK package, or the api-version request parameter, to v4.0
(2024-11-30).
2. Adjust any model IDs or response handling that changed in v4.0 - for example,
the general document model is replaced by the Layout model with
features=keyValuePairs.
3. Test the updated integration, deploy it, and retire the v2.1, v3.0, and preview API
code paths.

## 2.1.6.3 Ensure Sensitive Analyze Results are Purged with the Delete Analyze Result Operation where the 24-Hour Retention is Unacceptable (Manual)

Level: L2

Update each affected workload to call the Delete Analyze Result operation immediately
after retrieving each analyze result:
1. Issue REST DELETE
{endpoint}/documentintelligence/documentModels/{modelId}/ana
lyzeResults/{resultId}?api-version=2024-11-30, or call the
equivalent SDK method such as DeleteAnalyzeResult(modelId,
resultId), on every processing path that handles sensitive documents.
2. Confirm an HTTP 204 No Content response so the result is purged rather
than left for automatic deletion.

## 2.2.1 Ensure Unused Immersive Reader Accounts are Decommissioned (Manual)

Level: L1

Complete the prerequisites in the Description before remediating.
Remediate from Azure Portal
1. In the Azure portal, open the Immersive Reader account confirmed to be unused.
2. Select Delete and confirm.
3. Go to Microsoft Entra ID \> App registrations, locate the application
that was created for this account, and delete it (and its service principal).
Remediate from Azure CLI
Delete the confirmed-unused account, then purge it to release its custom subdomain:

```text
az cognitiveservices account delete --name <account-name> --resource-group <resource-group>
az cognitiveservices account purge --name <account-name> --resource-group <resource-group> --location <location>
```

Separately remove the associated Microsoft Entra application registration and service
principal that were created for the account.

## 2.3.1 Ensure Training Images and Model Iterations are Deleted When No Longer Required for Custom Vision Accounts (Manual)

Level: L1

Remediate from Azure Portal
1. Sign in to the Custom Vision portal (https://www.customvision.ai).
2. To remove an obsolete model iteration, open the project, go to the
Performance tab, select the iteration in the left pane, and select Delete.
3. To remove obsolete training images, open the project, go to the Training
Images tab, select the images to remove, and select Delete.
4. To remove an entire obsolete project, return to the Projects page and select
the trash-can icon on the project tile, then confirm.
5. Repeat for each Custom Vision account requiring remediation.
Note: The same deletions can be performed programmatically with the Custom Vision
Training API (for example, the delete-image, delete-iteration, and delete-project
operations) where deletion needs to be automated across many projects.

## 2.4.1 Ensure 'Public Network Access' is 'Disabled' for Azure Machine Learning Workspaces (Automated)

Level: L2

Complete the prerequisites in the Description before remediating.
Remediate from Azure Portal
1. Navigate to the Azure Machine Learning workspace in the Azure portal.
2. Under Settings, select Networking.
3. Select the Public access tab.
4. Select Disabled.
5. Select Save.
6. Repeat for each Azure Machine Learning workspace requiring remediation.
Remediate from Azure CLI
For each workspace requiring remediation, run:

```text
az ml workspace update --name <workspace-name> --resource-group <resource-group> --public-network-access Disabled
```

## 2.4.2 Ensure a Private Endpoint is Configured for Azure Machine Learning Workspaces (Automated)

Level: L2

Note: Configuring a private endpoint requires an existing virtual network and subnet in
the region, and name resolution handled by an Azure Private DNS zone (or equivalent)
so clients resolve the workspace to its private IP.
Remediate from Azure Portal
1. Navigate to the Azure Machine Learning workspace in the Azure portal.
2. Under Settings, select Networking.
3. Select the Private endpoint connections tab, then select + Private
endpoint.
4. On the Basics tab, enter a name and select the region, then select Next.
5. On the Resource tab, confirm the target sub-resource is amlworkspace, then
select Next.
6. On the Virtual Network tab, select the virtual network and subnet, then
select Next.
7. On the DNS tab, select Yes to integrate with a private DNS zone.
8. Select Review + create, then select Create.
9. Repeat for each Azure Machine Learning workspace requiring remediation.
Remediate from Azure CLI
For each workspace requiring remediation, create the private endpoint:

```text
az network private-endpoint create --name <private-endpoint-name> --resource-group <resource-group> --vnet-name <virtual-network-name> --subnet <subnet-name> --private-connection-resource-id "/subscriptions/<subscription-
id>/resourceGroups/<resource-
group>/providers/Microsoft.MachineLearningServices/workspaces/<workspace-name>" --group-id amlworkspace --connection-name <connection-name> --location <location>
```

Create the corresponding Azure Private DNS zone entries so clients resolve the
workspace to its private IP.

## 2.4.3 Ensure 'Local Authentication' is 'Disabled' for Azure Machine Learning Compute (Automated)

Level: L1

Note: Local authentication is configured at compute creation and cannot be changed on
an existing compute. To remediate an existing compute, delete it and recreate it with
local authentication disabled.
Remediate from Azure Portal
1. Navigate to Azure Machine Learning studio for the workspace.
2. Under Manage, select Compute, then select + New to create a compute instance
or compute cluster.
3. Complete the required settings, then advance to the Security step.
4. Leave Enable SSH access cleared so local authentication is not enabled.
5. Complete creation, then migrate workloads off the old compute and delete it.
6. Repeat for each compute requiring remediation.
Remediate from Azure CLI
Create a replacement compute with local authentication disabled using a YAML
definition, then delete the non-compliant compute:

```text
az ml compute create --resource-group <resource-group> --workspace-name <workspace-
name> --file <compute-definition>.yml
```

The YAML definition sets disable_local_auth: true on the compute. After
validating the replacement, delete the non-compliant compute.

## 2.4.4 Ensure Azure Machine Learning Compute is Deployed in a Virtual Network with 'No Public IP' (Automated)

Level: L2

Note: The virtual network placement and no-public-IP setting are configured at compute
creation and cannot be changed on an existing compute. To remediate, recreate the
compute in the subnet with no public IP.
Remediate from Azure Portal
1. Navigate to Azure Machine Learning studio for the workspace.
2. Under Manage, select Compute, then select + New.
3. Complete the required settings, then advance to the Security step.
4. Enable the virtual network option and select the Resource group, Virtual
network, and Subnet.
5. Select No public IP.
6. Complete creation, then migrate workloads off the old compute and delete it.
7. Repeat for each compute requiring remediation.
Remediate from Azure CLI
Create a replacement compute in the subnet with no public IP using a YAML definition,
then delete the non-compliant compute:

```text
az ml compute create --resource-group <resource-group> --workspace-name <workspace-
name> --file <compute-definition>.yml
```

The YAML definition sets the compute subnet to the target subnet resource ID and
enable_node_public_ip: false. After validating the replacement, delete the non-
compliant compute.

## 2.4.5 Ensure the Workspace-Managed Virtual Network is Set to 'Allow Only Approved Outbound' for Azure Machine Learning Workspaces (Automated)

Level: L2

Note: Updating an existing workspace requires deleting its compute instances, compute
clusters and managed online endpoints first.
Remediate from Azure Portal
1. Navigate to the Azure Machine Learning workspace in the Azure portal.
2. Under Settings, select Networking.
3. Under Workspace managed outbound access, select Private with
Approved Outbound.
4. Select Add user-defined outbound rules and add each destination the
workspace requires (private endpoint, service tag, or FQDN).
5. Select Save.
6. Repeat for each Azure Machine Learning workspace requiring remediation.
Remediate from Azure CLI
For each workspace requiring remediation, run:

```text
az ml workspace update --name <workspace-name> --resource-group <resource-group> --managed-network allow_only_approved_outbound
```

Add the approved outbound rules the workspace requires by supplying a managed-
network YAML definition with the --file parameter.

## 2.4.6 Ensure Azure Machine Learning Workspaces are Encrypted with a Customer-Managed Key (CMK) (Automated)

Level: L2

Note: A customer-managed key can be set only at workspace creation. To remediate
an existing workspace, create a new workspace with a customer-managed key and
migrate assets to it.
Remediate from Azure Portal
1. In Azure Machine Learning studio or the Azure portal, begin creating a new
workspace and select the customized creation option that exposes encryption
settings.
2. On the Encryption step, select Customer-managed keys.
3. Select the Key Vault and the key to use for encryption.
4. Complete the workspace creation.
5. Migrate assets from the non-compliant workspace to the new workspace.
Remediate from Azure CLI
Create a new workspace with a customer-managed key using a YAML definition, then
migrate assets:

```text
az ml workspace create --resource-group <resource-group> --file <workspace-
definition>.yml
```

The YAML definition includes a customer_managed_key section with the Key Vault
resource ID (key_vault) and the key URI (key_uri). After validating the new
workspace, migrate assets and retire the non-compliant workspace.

## 2.4.7 Ensure 'Storage Account Access' is set to 'Identity-Based Access' for Azure Machine Learning Workspaces (Automated)

Level: L1

Complete the prerequisites in the Description before remediating.
Remediate from Azure Portal
1. Navigate to the Azure Machine Learning workspace in the Azure portal.
2. Under Settings, select Properties.
3. Under Storage account access, select Identity-based access.
4. Select Save.
5. On the associated storage account, disable shared key (access key)
authorization.
6. Repeat for each Azure Machine Learning workspace requiring remediation.
Remediate from Azure CLI
For each workspace requiring remediation, run:

```text
az ml workspace update --name <workspace-name> --resource-group <resource-group> --system-datastores-auth-mode identity
```

After updating the workspace, disable shared key authorization on the associated
storage account so the credential path is closed.

## 2.4.8 Ensure Diagnostic Settings are Configured for Azure Machine Learning Workspaces (Automated)

Level: L1

Note: A destination for the logs - a Log Analytics workspace, storage account, or event
hub - must already exist.
Remediate from Azure Portal
1. Navigate to the Azure Machine Learning workspace in the Azure portal.
2. Under Monitoring, select Diagnostic settings, then select + Add
diagnostic setting.
3. Enter a name, then select the log categories to collect (or the allLogs category
group).
4. Select a destination, such as Send to Log Analytics workspace, and
choose the destination.
5. Select Save.
6. Repeat for each Azure Machine Learning workspace requiring remediation.
Remediate from Azure CLI
For each workspace requiring remediation, run:

```text
az monitor diagnostic-settings create --name <setting-name> --resource /subscriptions/<subscription-id>/resourceGroups/<resource-
group>/providers/Microsoft.MachineLearningServices/workspaces/<workspace-name> --workspace <log-analytics-workspace-resource-id> --logs "[{categoryGroup:allLogs,enabled:true}]"
```

## 2.4.9 Ensure 'Idle Shutdown' is Enabled for Azure Machine Learning Compute Instances (Automated)

Level: L1

Note: Idle shutdown can be set when a compute instance is created, and on an existing
compute instance it can be changed from Azure Machine Learning studio (it cannot be
changed on an existing instance with the Azure CLI or SDK).
Remediate from Azure Portal
1. Navigate to Azure Machine Learning studio for the workspace.
2. Under Manage, select Compute, then select the Compute instances tab.
3. Select the compute instance, and in the Schedules section select the edit
control.
4. Enable idle shutdown and set the inactivity period (between 15 minutes and 3
days).
5. Save the change.
6. Repeat for each compute instance requiring remediation.
Remediate from Azure CLI
When creating a new compute instance, set the idle shutdown period in the YAML
definition (idle_time_before_shutdown_minutes), then create it:

```text
az ml compute create --resource-group <resource-group> --workspace-name <workspace-
name> --file <compute-instance-definition>.yml
```

For an existing compute instance, change the idle shutdown period from Azure Machine
Learning studio as described in the portal steps, because it cannot be changed on an
existing instance with the Azure CLI.

## 2.4.10 Ensure Private Endpoints are Configured for Associated Key Vault, Storage, and Container Registry Resources (Manual)

Level: L2

Remediate from Azure Portal
Remediate each associated resource individually.
1. Identify the associated Key Vault, Storage account or accounts and Container
Registry from the workspace Properties.
2. For each resource, navigate to it and select Networking, then the Private
endpoint connections tab.
3. Select + Private endpoint, choose the virtual network and subnet, and
integrate the endpoint with a private DNS zone.
4. Select Review + create, then Create, and approve the connection if it is
pending.
5. For the Container Registry, set the workspace image build compute so
environment images can still be built.
Remediate from Azure CLI
For each associated resource, create a private endpoint, for example for the Storage
account:

```text
az network private-endpoint create --name <private-endpoint-name> --resource-group <resource-group> --vnet-name <virtual-network-name> --subnet <subnet-name> --private-connection-resource-id <storage-account-resource-id> --group-id blob --connection-name <connection-name> --location <location>
```

Repeat with --group-id file for the Storage account, --group-id vault for the
Key Vault and --group-id registry for the Container Registry, and create the
matching private DNS zone entries.

## 2.4.11 Ensure a Workspace-Managed Virtual Network is Enabled for Azure Machine Learning Workspaces (Automated)

Level: L1

Remediate from Azure Portal
1. In Azure Machine Learning studio, delete the workspace's compute instances,
compute clusters and managed online endpoints.
2. In the Azure portal, navigate to the Azure Machine Learning workspace.
3. Under Settings, select Networking.
4. Under Workspace managed outbound access, select Private with
Internet Outbound.
5. Select Save.
6. Re-create the compute and managed online endpoints, then repeat for each
workspace requiring remediation.
Remediate from Azure CLI
Delete each compute resource and managed online endpoint in the workspace:

```text
az ml compute delete --name <compute-name> --resource-group <resource-group> --workspace-name <workspace-name> --yes
az ml online-endpoint delete --name <endpoint-name> --resource-group <resource-
group> --workspace-name <workspace-name> --yes
```

Enable the managed virtual network:

```text
az ml workspace update --name <workspace-name> --resource-group <resource-group> --managed-network allow_internet_outbound
```

Then re-create the compute and managed online endpoints.
Remediate from PowerShell
Delete each compute resource and managed online endpoint in the workspace:

```text
Remove-AzMLWorkspaceCompute -Name <compute-name> -ResourceGroupName <resource-
group> -WorkspaceName <workspace-name> -UnderlyingResourceAction Delete
Remove-AzMLWorkspaceOnlineEndpoint -Name <endpoint-name> -ResourceGroupName <resource-group> -WorkspaceName <workspace-name>
```

Enable the managed virtual network:

```text
Update-AzMLWorkspace -Name <workspace-name> -ResourceGroupName <resource-group> -ManagedNetworkIsolationMode AllowInternetOutbound
```

Then re-create the compute and managed online endpoints.

## 2.4.12 Ensure Private DNS Zones are Configured for Azure Machine Learning Workspace Private Endpoints (Manual)

Level: L2

Remediate from Azure Portal
1. Search for Private DNS zones, select + Create, and create the zone
privatelink.api.azureml.ms; repeat for
privatelink.notebooks.azure.net.
2. In each zone, select Virtual Network Links, then + Add, and link each
client virtual network, or the virtual network whose DNS forwarders serve the
client networks.
3. Navigate to the Azure Machine Learning workspace in the Azure portal.
4. Under Settings, select Networking, then select the Private endpoint
connections tab.
5. Select the private endpoint, then under Settings, select DNS
configuration.
6. Select + Add configuration, select each zone in turn, and select Add.
7. Repeat for each private endpoint.
Remediate from Azure CLI
Create each zone and link it to each client virtual network, repeating for
privatelink.notebooks.azure.net:

```text
az network private-dns zone create --resource-group <resource-group> --name privatelink.api.azureml.ms
az network private-dns link vnet create --resource-group <resource-group> --zone-name privatelink.api.azureml.ms --name <link-name> --virtual-network <virtual-
network-resource-id> --registration-enabled false
```

Attach the zones to each private endpoint:

```text
az network private-endpoint dns-zone-group create --resource-group <resource-group> --endpoint-name <private-endpoint-name> --name default --private-dns-zone privatelink.api.azureml.ms --zone-name privatelink.api.azureml.ms
az network private-endpoint dns-zone-group add --resource-group <resource-group> --endpoint-name <private-endpoint-name> --name default --private-dns-zone privatelink.notebooks.azure.net --zone-name privatelink.notebooks.azure.net
```

Remediate from PowerShell
Create each zone and link it to each client virtual network:

```text
'privatelink.api.azureml.ms', 'privatelink.notebooks.azure.net' | ForEach-Object {
    New-AzPrivateDnsZone -ResourceGroupName <resource-group> -Name $_
    New-AzPrivateDnsVirtualNetworkLink -ResourceGroupName <resource-group> -ZoneName $_ -Name <link-name> -VirtualNetworkId <virtual-network-resource-id>
}
```

Attach the zones to each private endpoint:

```text
$configs = 'privatelink.api.azureml.ms', 'privatelink.notebooks.azure.net' | ForEach-Object {
    New-AzPrivateDnsZoneConfig -Name $_.Replace('.', '-') -PrivateDnsZoneId (Get-AzPrivateDnsZone -ResourceGroupName <resource-group> -Name $_).ResourceId
}
New-AzPrivateDnsZoneGroup -ResourceGroupName <resource-group> -PrivateEndpointName <private-endpoint-name> -Name default -PrivateDnsZoneConfig $configs
```

## 2.5.1 Ensure Prompt Shields is Applied to Generative Workloads that Pass Untrusted Input to a Model (Manual)

Level: L1

Remediate from Azure Portal
For model deployments in the Microsoft Foundry portal:
1. Open the Microsoft Foundry portal and select the project or hub hosting the
model deployment.
2. Select Guardrails + controls, then create or edit a content filter.
3. Enable Prompt Shields for user prompt attacks and for indirect (document)
attacks, and set the action to take on detection.
4. Apply the content filter to each model deployment that receives untrusted input,
then save.
For workloads that call the Content Safety API directly, integrate a call to the Prompt
Shields API (text:shieldPrompt) into the request path so that untrusted user input
and document content are screened before the model is invoked, and block or sanitize
any request for which attackDetected is true. Confirm the integration with a known
prompt-attack sample before relying on it.

## 2.5.2 Ensure Blocklists and Custom Categories are Governed for Domain-Specific Content Moderation (Manual)

Level: L1

Remediate from Azure Portal
1. Open Azure AI Content Safety Studio (or the Microsoft Foundry portal
Guardrails + controls pages) for the Content Safety account.
2. Create a blocklist and add the organization's domain-specific terms or phrases.
3. Attach the blocklist to the moderation workflow, or reference it in the workload's
analyze calls (for example, set blocklistNames and breakByBlocklists on
the text-analyze request).
4. Assign an owner and establish a review cadence to add, remove, and tune terms
based on observed false results and emerging content.
5. For domain-specific patterns beyond exact terms, use custom text classification
or Custom categories (rapid) rather than the retired Custom categories
(standard).

## 2.6.1 Ensure a Managed Identity is Used for Tool and Connected- Resource Access for Foundry Agent Service Accounts (Manual)

Level: L1

Remediate from Azure Portal
1. Navigate to the Foundry account in the Azure portal.
2. Under Resource Management, select Identity.
3. Set System assigned status to On and select Save, or add a user-assigned
managed identity under User assigned.
4. Assign the managed identity the Azure RBAC roles it needs on each target
resource (for example, the appropriate Azure AI Search or Azure Storage data-
plane role) from the target resource's Access control (IAM) blade.
5. In the Microsoft Foundry portal, edit each project connection that currently uses
an API key or connection string and reconfigure it to authenticate with
Microsoft Entra ID (managed identity), where the target service supports it.
6. Update each agent's tool definitions (OpenAPI, MCP, and other connected tools)
to use managed identity / Microsoft Entra ID authentication, supplying the correct
audience where required, in place of stored keys.
7. Validate that the agent's tools and connections function under the managed
identity, then remove the stored keys.
8. Repeat for each Foundry account and project.

## 2.6.2 Ensure a Retention and Deletion Process is Defined and Enforced for Foundry Agent Service Thread and Message Data (Manual)

Level: L1

Remediate from Azure Portal
1. Define and document a retention period and deletion process for Foundry Agent
Service thread, message, file, and vector-store data, aligned to your data-
classification and compliance requirements.
2. In the Microsoft Foundry portal, delete threads, files, and vector stores that are
no longer required.
3. Remove data programmatically through the Agents Runtime API or SDK. To
delete a thread and its messages:

```text
DELETE https://<runtime-host>/threads/<thread-id>
Authorization: Bearer <entra-id-token>
```

To delete an individual message:

```text
DELETE https://<runtime-host>/threads/<thread-id>/messages/<message-id>
Authorization: Bearer <entra-id-token>
```

Delete uploaded files and vector stores that are no longer required using the
corresponding delete operations.
1. Operationalize the process - for example, a scheduled job that deletes data past
the retention period - and monitor that it runs.

## 2.7.1 Ensure Content Filtering (Guardrails) is Enabled in Blocking Mode for Foundry Models Deployments (Manual)

Level: L1

Remediate from Azure Portal
1. Sign in to the Azure AI Foundry portal (https://ai.azure.com) and select
the project associated with the Foundry Models account.
2. In the left pane, select Guardrails + controls, then select the Content
filters tab.
3. Select + Create content filter.
4. On the Basic information page, enter a name for the configuration and
select the connection to associate, then select Next.
5. On the input filter page (prompts), set a blocking severity threshold for each risk
category (for example Medium, high), then select Next.
6. On the output filter page (completions), set a blocking severity threshold for each
risk category, then select Next.
7. Review the configuration, then create the content filter.
8. On the Deployment step (or from the Models + endpoints page, by editing
a deployment), associate the content filter with each target model deployment.
9. Select Save / Create, and repeat for each model deployment requiring
remediation.

## 2.8.1 Ensure Server-Side Tracing is Enabled for Azure AI Foundry Projects (Manual)

Level: L1

Remediate from Azure Portal
1. Sign in to the Microsoft Foundry portal (https://ai.azure.com) and open the
project.
2. In the left navigation, select Tracing. In the new Foundry portal, select Agents,
then select Traces.
3. Select Connect.
4. To use an existing resource, select an Application Insights resource and
select Connect. To create a new resource, select Create new and complete
the wizard.
5. Confirm the success message appears. Server-side tracing is enabled
automatically and traces become available within minutes.
6. Repeat for each Azure AI Foundry project requiring remediation.

## 2.8.2 Ensure Risk and Safety Evaluators are Run Before Production Deployment for Azure AI Foundry Projects (Manual)

Level: L1

Note: Running the evaluators requires a curated evaluation dataset (or simulators to
generate one), an Azure OpenAI judge-model deployment for the AI-assisted
evaluators, and the Foundry User role on the project.
Remediate from Azure Portal
1. Sign in to the Microsoft Foundry portal (https://ai.azure.com) and open the
project.
2. Select Evaluation, then create a new evaluation with the evaluation wizard.
3. Select an evaluation dataset (or generate one with the simulators, or convert
existing agent traces into a dataset).
4. Select the risk and safety evaluators appropriate to the application impact
assessment (for example Violence, SelfHarm, Sexual, HateUnfairness,
IndirectAttack, ProtectedMaterial).
5. Run the evaluation, review the scores, and remediate the application until the
results meet your documented pass criteria before deploying to production.
Alternatively, install the Azure AI Evaluation SDK (pip install azure-ai-
evaluation) and run the same evaluators against your dataset or application target in
a CI/CD pipeline.

## 2.8.3 Ensure Alerts are Configured for Harmful-Content and Quality-Threshold Findings for Azure AI Foundry Projects (Manual)

Level: L1

Remediate from Azure Portal
1. Sign in to the Microsoft Foundry portal (https://ai.azure.com) and open the
project.
2. In the Monitoring dashboard, configure alerts on the quality and safety
thresholds relevant to the application (preview).
3. In the Azure portal, open the connected Application Insights resource (or
Log Analytics workspace) and create a metric or log-query alert rule on the
relevant safety or quality signal, attaching an action group that notifies the
responders.
4. Set the thresholds from your application impact assessment and document the
response procedure.
5. For Azure OpenAI content-filter deployments in a supported region, enable the
Risks and Safety monitoring dashboard and establish a review cadence.

## 2.8.4 Ensure Access and Retention are Governed for Azure AI Foundry Trace Data (Manual)

Level: L1

Remediate from Azure Portal
1. On the connected Application Insights resource and its Log Analytics
workspace, select Access control (IAM), remove excess role assignments,
and grant Log Analytics Reader (and Privileged Monitoring Data
Reader only as needed) to the authorized principals.
2. In the Log Analytics workspace, set the data retention period to the value
required by policy.
3. In the application or agent deployment configuration, remove the content-
recording environment variable or set it to false in production
(AZURE_TRACING_GEN_AI_CONTENT_RECORDING_ENABLED=false, or
OTEL_INSTRUMENTATION_GENAI_CAPTURE_MESSAGE_CONTENT=false in
newer SDKs).

## 2.9.1 Ensure Only Approved and Generally Available Models are Deployed on Azure OpenAI in Foundry Models Accounts (Manual)

Level: L1

Remediate from Azure Portal
1. Open the Azure OpenAI in Foundry Models resource in the Microsoft Foundry
portal (https://ai.azure.com).
2. Under Deployments, delete any deployment that uses a non-approved or
preview model.
3. Create replacement deployments only from the organization's approved, GA
model list.
Remediate from Azure CLI
Remove any deployment whose model is not approved or is a preview model:

```text
az cognitiveservices account deployment delete --resource-group <resource-group> --name <account-name> --deployment-name <deployment-name>
```

Redeploy from an approved, GA model where the workload still requires it:

```text
az cognitiveservices account deployment create --resource-group <resource-group> --name <account-name> --deployment-name <deployment-name> --model-name <approved-
model> --model-version <ga-version> --model-format OpenAI --sku-name Standard --sku-capacity 1
```

## 2.9.2 Ensure the Abuse-Monitoring and Modified-Content- Management Posture is Governed and Justified for Azure OpenAI in Foundry Models Accounts (Manual)

Level: L1

Remediate from Azure Portal
Abuse monitoring is on by default and requires no action to remain compliant; the
following applies only where the posture needs correction or documentation.
1. If a modified posture is in place without an approved Limited Access application,
discontinue reliance on the unapproved modification, or submit the Limited
Access application for modified abuse monitoring (available to managed
customers through their Microsoft account team) and obtain approval.
2. Record the decision, the Microsoft approval reference (where applicable), and
the business justification in the organization's governance repository.
3. Where a modified posture is approved, document the compensating internal
content-safety and monitoring controls the organization operates in its place.

## 2.10 Ensure 'Local Authentication' is Disabled for Microsoft Foundry Accounts (Automated)

Level: L1

Complete the prerequisites in the Description before remediating.
Remediate from Azure CLI
For each account requiring remediation, run:

```text
az resource update --resource-group <resource-group> --name <account-name> --resource-type Microsoft.CognitiveServices/accounts --set properties.disableLocalAuth=true
```

Remediate from PowerShell
For each account requiring remediation, run:

```text
Set-AzCognitiveServicesAccount -ResourceGroupName <resource-group> -Name <account-
name> -DisableLocalAuth $true
```

## 2.11 Ensure 'Default Network Access Rule' is 'Deny' for Microsoft Foundry Accounts (Automated)

Level: L1

Note: If public network access is Disabled or SecuredByPerimeter, no change is
needed.
Remediate from Azure Portal
1. Navigate to the Microsoft Foundry account in the Azure portal.
2. Under Resource Management, select Networking.
3. On the Firewalls and virtual networks tab, under Allow access
from, select Selected Networks and Private Endpoints.
4. Add the virtual networks and IP address ranges that require access.
5. Select Save.
6. Repeat for each Microsoft Foundry account requiring remediation.
Remediate from Azure CLI
For each account requiring remediation, add an allow rule for every required client
network, then set the default action to Deny:

```text
az cognitiveservices account network-rule add --resource-group <resource-group> --name <account-name> --ip-address <ip-address-or-cidr>
az network vnet subnet update --ids <subnet-resource-id> --service-endpoints Microsoft.CognitiveServices
az cognitiveservices account network-rule add --resource-group <resource-group> --name <account-name> --subnet <subnet-resource-id>
az resource update --resource-group <resource-group> --name <account-name> --resource-type Microsoft.CognitiveServices/accounts --set properties.networkAcls.defaultAction=Deny
```

Remediate from PowerShell
For each account requiring remediation, add an allow rule for every required client
network, then set the default action to Deny:

```text
Add-AzCognitiveServicesAccountNetworkRule -ResourceGroupName <resource-group> -Name <account-name> -IPAddressOrRange <ip-address-or-cidr>
# The subnet needs the Microsoft.CognitiveServices service endpoint (Set-AzVirtualNetworkSubnetConfig -ServiceEndpoint).
Add-AzCognitiveServicesAccountNetworkRule -ResourceGroupName <resource-group> -Name <account-name> -VirtualNetworkResourceId <subnet-resource-id>
Update-AzCognitiveServicesAccountNetworkRuleSet -ResourceGroupName <resource-group> -Name <account-name> -DefaultAction Deny
```

## 2.12 Ensure 'Public Network Access' is 'Disabled' for Microsoft Foundry Accounts (Automated)

Level: L2

Complete the prerequisites in the Description before remediating.
Remediate from Azure Portal
1. Navigate to the Microsoft Foundry account in the Azure portal.
2. Under Resource Management, select Networking.
3. On the Firewalls and virtual networks tab, under Allow access
from, select Disabled.
4. Select Save.
5. Repeat for each Microsoft Foundry account requiring remediation.
Remediate from Azure CLI
For each account requiring remediation, run:

```text
az resource update --resource-group <resource-group> --name <account-name> --resource-type Microsoft.CognitiveServices/accounts --set properties.publicNetworkAccess=Disabled
```

Remediate from PowerShell
For each account requiring remediation, run:

```text
Set-AzCognitiveServicesAccount -ResourceGroupName <resource-group> -Name <account-
name> -PublicNetworkAccess Disabled
```

## 2.13 Ensure Private Endpoints are Used for Microsoft Foundry Accounts (Automated)

Level: L2

Remediate from Azure Portal
1. Navigate to the Microsoft Foundry account in the Azure portal.
2. Under Resource Management, select Networking.
3. Select the Private endpoint connections tab.
4. Select + Private endpoint.
5. Provide a name and region, then select Next.
6. Confirm the Microsoft Foundry account is the target resource, select the
appropriate sub-resource, then select Next.
7. Select the virtual network and subnet for the private endpoint, then select Next.
8. Configure private DNS zone integration, then select Next.
9. Select Review + create, then select Create.
10. Repeat for each Microsoft Foundry account requiring remediation.

## 2.14 Ensure Data is Encrypted with a Customer-Managed Key where Required for Microsoft Foundry Accounts (Automated)

Level: L2

Remediate from Azure Portal
1. Navigate to the Microsoft Foundry account in the Azure portal.
2. Under Resource Management, select Encryption.
3. Under Encryption type, select Customer Managed Keys.
4. Select the Key Vault and key to use, or enter the key identifier (URI).
5. Select Save.
6. Repeat for each Microsoft Foundry account requiring remediation.

## 2.15 Ensure a System-Assigned Managed Identity is Configured for Microsoft Foundry Accounts (Automated)

Level: L1

Remediate from Azure Portal
1. Navigate to the Microsoft Foundry account in the Azure portal.
2. Under Resource Management, select Identity.
3. On the System assigned tab, set Status to On.
4. Select Save, then confirm.
5. Repeat for each Microsoft Foundry account requiring remediation.
Remediate from Azure CLI
For each account requiring remediation, run:

```text
az cognitiveservices account identity assign --resource-group <resource-group> --name <account-name>
```

Remediate from PowerShell
For each account requiring remediation, run:

```text
Set-AzCognitiveServicesAccount -ResourceGroupName <resource-group> -Name <account-
name> -AssignIdentity
```

## 2.16 Ensure Diagnostic Settings are Configured for Microsoft Foundry Accounts (Automated)

Level: L1

Remediate from Azure Portal
1. Navigate to the Microsoft Foundry account in the Azure portal.
2. Under Monitoring, select Diagnostic settings.
3. Select + Add diagnostic setting.
4. Provide a name, and under Logs select the required categories (for example
Audit, RequestResponse, Trace).
5. Under Destination details, select a Log Analytics workspace, storage
account, or event hub.
6. Select Save.
7. Repeat for each Microsoft Foundry account requiring remediation.
Remediate from Azure CLI
For each account requiring remediation, run (adjusting the destination as required):

```text
az monitor diagnostic-settings create --name <setting-name> --resource <account-
resource-id> --workspace <log-analytics-workspace-id> --logs "[{\"category\":\"Audit\",\"enabled\":true},{\"category\":\"RequestResponse\",\"enabled\":true},{\"category\":\"Trace\",\"enabled\":true}]"
```

Remediate from PowerShell
For each account requiring remediation, run (adjusting the destination as required):

```text
$logs = @(
  New-AzDiagnosticSettingLogSettingsObject -Category Audit -Enabled $true,
  New-AzDiagnosticSettingLogSettingsObject -Category RequestResponse -Enabled $true,
  New-AzDiagnosticSettingLogSettingsObject -Category Trace -Enabled $true)
New-AzDiagnosticSetting -Name <setting-name> -ResourceId <account-resource-id> -Log $logs -WorkspaceId <log-analytics-workspace-id>
```

## 2.17 Ensure Outbound Network Access is Restricted for Microsoft Foundry Accounts (Automated)

Level: L1

Remediate from Azure CLI
For each account requiring remediation, run the following command, replacing the
allowlist with every approved domain the account must reach:

```text
az resource update --resource-group <resource-group> --name <account-name> --resource-type Microsoft.CognitiveServices/accounts --set properties.restrictOutboundNetworkAccess=true properties.allowedFqdnList="['contoso.com']"
```

Remediate from PowerShell
For each account requiring remediation, run the following command, replacing the
allowlist with every approved domain the account must reach:

```text
Set-AzCognitiveServicesAccount -ResourceGroupName <resource-group> -Name <account-
name> -RestrictOutboundNetworkAccess $true -AllowedFqdnList 'contoso.com'
```

## 2.18 Ensure Microsoft Foundry RBAC Roles Are Assigned at the Lowest Applicable Scope (Manual)

Level: L1

Note: Changing role assignments requires the Role Based Access Control
Administrator, User Access Administrator, or Owner role at the scope that
holds the assignment.
Complete the prerequisites in the Description before remediating.
Remediate from Azure Portal
1. In the Foundry portal at https://ai.azure.com, select Manage \> Project
details \> Users, select Add user, and assign the role to the principal at
project scope.
2. Confirm that the principal's workloads succeed under the new assignment.
3. In the Azure portal, navigate to the scope shown in the broader assignment's
Scope column, select Access control (IAM) \> Role assignments, select
the assignment, and click Remove.
Remediate from Azure CLI
Create the assignment at the narrower scope, for example Foundry Agent
Consumer for one agent:

```text
az role assignment create \
  --assignee-object-id "<principal-object-id>" \
  --assignee-principal-type ServicePrincipal \
  --role "eed3b665-ab3a-47b6-8f48-c9382fb1dad6" \
  --scope "/subscriptions/<subscription-id>/resourceGroups/<resource-
group>/providers/Microsoft.CognitiveServices/accounts/<foundry-
resource>/projects/<project>/agents/<agent>"
```

After confirming the workloads succeed, remove the broader assignment:

```text
az role assignment delete --ids "<role-assignment-id>"
```

Remediate from PowerShell
Create the assignment at the narrower scope:

```text
New-AzRoleAssignment -ObjectId "<principal-object-id>" `
  -RoleDefinitionId "<role-definition-id>" `
  -Scope "<narrower-scope>"
```

After confirming the workloads succeed, remove the broader assignment at the scope
that holds it:

```text
Remove-AzRoleAssignment -ObjectId "<principal-object-id>" `
  -RoleDefinitionId "<role-definition-id>" `
  -Scope "<scope-of-broader-assignment>"
```

## 2.19 Ensure Microsoft Foundry Agent Identities Have an Assigned Owner and Sponsor (Manual)

Level: L1

Note: Adding sponsors through Microsoft Graph requires an app-only token with the
AgentIdentity.ReadWrite.All application permission, while adding owners
accepts that permission as delegated or application.
Remediate from Azure Portal
1. Sign in to the Microsoft Entra admin center at
https://entra.microsoft.com as an Agent ID Administrator or an owner of
the agent identity.
2. Navigate to Entra ID \> Agents \> Agent identities and select the
Foundry agent identity.
3. Under Access, select Owners and sponsors.
4. Select Add \> Add owner, select the responsible technical administrator, and
select Add.
5. Select Add \> Add sponsor, select the accountable business user or a
supported group, and select Add.
6. Repeat for each agent identity requiring remediation.
Remediate from Azure CLI
Add an owner, then a sponsor:

```text
az rest --method POST \
  --url 'https://graph.microsoft.com/v1.0/servicePrincipals/<agent-identity-object-
id>/microsoft.graph.agentIdentity/owners/$ref' \
  --headers 'Content-Type=application/json' \
  --body '{"@odata.id": "https://graph.microsoft.com/v1.0/directoryObjects/<owner-
object-id>"}'
az rest --method POST \
  --url 'https://graph.microsoft.com/v1.0/servicePrincipals/<agent-identity-object-
id>/microsoft.graph.agentIdentity/sponsors/$ref' \
  --headers 'Content-Type=application/json' \
  --body '{"@odata.id": "https://graph.microsoft.com/v1.0/directoryObjects/<sponsor-object-id>"}'
```

Remediate from PowerShell
Add an owner, then a sponsor:

```text
Invoke-MgGraphRequest -Method POST `
  -Uri 'https://graph.microsoft.com/v1.0/servicePrincipals/<agent-identity-object-
id>/microsoft.graph.agentIdentity/owners/$ref' `
  -ContentType 'application/json' `
  -Body '{"@odata.id": "https://graph.microsoft.com/v1.0/directoryObjects/<owner-
object-id>"}'
Invoke-MgGraphRequest -Method POST `
  -Uri 'https://graph.microsoft.com/v1.0/servicePrincipals/<agent-identity-object-
id>/microsoft.graph.agentIdentity/sponsors/$ref' `
  -ContentType 'application/json' `
  -Body '{"@odata.id": "https://graph.microsoft.com/v1.0/directoryObjects/<sponsor-
object-id>"}'
```

## 2.20 Ensure Private DNS Zones are Configured for Microsoft Foundry Private Endpoints (Manual)

Level: L2

Remediate from Azure Portal
1. Search for Private DNS zones, select + Create, and create the zone
privatelink.cognitiveservices.azure.com; repeat for
privatelink.openai.azure.com and
privatelink.services.ai.azure.com.
2. In each zone, select Virtual Network Links, then + Add, and link each
client virtual network, or the virtual network whose DNS forwarders serve the
client networks.
3. Navigate to the Microsoft Foundry account in the Azure portal.
4. Under Resource Management, select Networking, then select the Private
endpoint connections tab.
5. Select the private endpoint, then under Settings, select DNS
configuration.
6. Select + Add configuration, select each zone in turn, and select Add.
7. Repeat for each private endpoint.
Remediate from Azure CLI
Create each zone and link it to each client virtual network, repeating for
privatelink.openai.azure.com and
privatelink.services.ai.azure.com:

```text
az network private-dns zone create --resource-group <resource-group> --name privatelink.cognitiveservices.azure.com
az network private-dns link vnet create --resource-group <resource-group> --zone-name privatelink.cognitiveservices.azure.com --name <link-name> --virtual-network <virtual-network-resource-id> --registration-enabled false
```

Attach the zones to each private endpoint:

```text
az network private-endpoint dns-zone-group create --resource-group <resource-group> --endpoint-name <private-endpoint-name> --name default --private-dns-zone privatelink.cognitiveservices.azure.com --zone-name cognitiveservices
az network private-endpoint dns-zone-group add --resource-group <resource-group> --endpoint-name <private-endpoint-name> --name default --private-dns-zone privatelink.openai.azure.com --zone-name openai
az network private-endpoint dns-zone-group add --resource-group <resource-group> --endpoint-name <private-endpoint-name> --name default --private-dns-zone privatelink.services.ai.azure.com --zone-name servicesai
```

Remediate from PowerShell
Create each zone and link it to each client virtual network:

```text
'privatelink.cognitiveservices.azure.com', 'privatelink.openai.azure.com', 'privatelink.services.ai.azure.com' | ForEach-Object {
    New-AzPrivateDnsZone -ResourceGroupName <resource-group> -Name $_
    New-AzPrivateDnsVirtualNetworkLink -ResourceGroupName <resource-group> -ZoneName $_ -Name <link-name> -VirtualNetworkId <virtual-network-resource-id>
}
```

Attach the zones to each private endpoint:

```text
$configs = 'privatelink.cognitiveservices.azure.com', 'privatelink.openai.azure.com', 'privatelink.services.ai.azure.com' | ForEach-Object {
    New-AzPrivateDnsZoneConfig -Name $_.Replace('.', '-') -PrivateDnsZoneId (Get-AzPrivateDnsZone -ResourceGroupName <resource-group> -Name $_).ResourceId
}
New-AzPrivateDnsZoneGroup -ResourceGroupName <resource-group> -PrivateEndpointName <private-endpoint-name> -Name default -PrivateDnsZoneConfig $configs
```

## 2.21 Ensure Agent Network Injection is Configured for Microsoft Foundry Accounts that Host Agents (Automated)

Level: L2

Note: Agent network injection cannot be added to an existing account; remediation
creates a replacement account with injection and moves its projects and agents to it.
Remediate from Azure Portal
1. In the virtual network, select Subnets, then + Subnet, and create a subnet of
/27 or larger, used by no other Foundry account, with Subnet delegation set
to Microsoft.App/environments.
2. Search for Foundry and select Create a resource.
3. On the Basics tab, select the same region as the virtual network.
4. On the Storage tab, under Agent service, select Select resources and
choose the Storage account, Azure AI Search and Azure Cosmos DB resources
for a standard setup, or leave the fields empty for a basic setup.
5. On the Network tab, select Disabled for public access, select + Add
private endpoint, and create the private endpoint in the virtual network.
6. Under Virtual network injection, select the virtual network and the
delegated subnet.
7. Select Review + create, then select Create.
8. Re-create the projects, connections and agents on the new account, then delete
and purge the old account.
Remediate from Azure CLI
Create the delegated subnet:

```text
az network vnet subnet create --resource-group <resource-group> --vnet-name <virtual-network-name> --name <agent-subnet-name> --address-prefixes <address-
prefix> --delegations Microsoft.App/environments
```

Create the replacement account with agent network injection:

```text
az rest --method PUT --url "https://management.azure.com/subscriptions/<subscription-
id>/resourceGroups/<resource-
group>/providers/Microsoft.CognitiveServices/accounts/<new-account-name>?api-version=2026-05-01" --body '{"location": "<region>", "kind": "AIServices", "sku": {"name": "S0"}, "identity": {"type": "SystemAssigned"}, "properties": {"allowProjectManagement": true, "customSubDomainName": "<new-account-name>", "networkInjections": [{"scenario": "agent", "subnetArmId": "<agent-subnet-resource-
id>", "useMicrosoftManagedNetwork": false}]}}'
```

Then create the account's private endpoint and DNS records, re-create the projects,
connections and agents, and delete and purge the old account.
Remediate from PowerShell
Create the delegated subnet:

```text
$vnet = Get-AzVirtualNetwork -ResourceGroupName <resource-group> -Name <virtual-
network-name>
$delegation = New-AzDelegation -Name agents -ServiceName Microsoft.App/environments Add-AzVirtualNetworkSubnetConfig -VirtualNetwork $vnet -Name <agent-subnet-name> -AddressPrefix <address-prefix> -Delegation $delegation | Set-AzVirtualNetwork
```

Create the replacement account with agent network injection:

```text
$body = @{ location = '<region>'; kind = 'AIServices'; sku = @{ name = 'S0' }; identity = @{ type = 'SystemAssigned' }; properties = @{ allowProjectManagement = $true; customSubDomainName = '<new-account-name>'; networkInjections =
@(@{ scenario = 'agent'; subnetArmId = '<agent-subnet-resource-id>'; useMicrosoftManagedNetwork = $false }) } } | ConvertTo-Json -Depth 5
Invoke-AzRestMethod -Method PUT -Path "/subscriptions/<subscription-
id>/resourceGroups/<resource-
group>/providers/Microsoft.CognitiveServices/accounts/<new-account-name>?api-version=2026-05-01" -Payload $body
```

Then create the account's private endpoint and DNS records, re-create the projects,
connections and agents, and delete and purge the old account.

## 3.1 Ensure 'Local Authentication' is Disabled for Azure AI Bot Service (Automated)

Level: L1

Complete the prerequisites in the Description before remediating.
Remediate from Azure CLI
Run the following command to disable local authentication, replacing the resource ID
with the full resource ID of the Azure Bot resource:

```text
az resource update \
  --ids <bot-resource-id> \
  --set properties.disableLocalAuth=true
```

Remediate from PowerShell
Run the following command:

```text
Update-AzBotService -Name <bot-name> -ResourceGroupName <resource-group> -DisableLocalAuth
```

## 3.2 Ensure 'Public Network Access' is Disabled for Azure AI Bot Service (Automated)

Level: L2

Complete the prerequisites in the Description before remediating.
Remediate from Azure CLI
Run the following command to disable public network access, replacing the resource ID
with the full resource ID of the Azure Bot resource:

```text
az resource update \
  --ids <bot-resource-id> \
  --set properties.publicNetworkAccess=Disabled
```

Remediate from PowerShell
Run the following command:

```text
Update-AzBotService -Name <bot-name> -ResourceGroupName <resource-group> -PublicNetworkAccess Disabled
```

## 3.3 Ensure Diagnostic Settings are Configured for Azure AI Bot Service (Automated)

Level: L1

Remediate from Azure Portal
1. Navigate to Home \> Azure Bot.
2. Select the bot resource to remediate.
3. Under Monitoring, click Diagnostic settings.
4. Click Add diagnostic setting.
5. Enter a name for the setting.
6. Under Logs, select the category group allLogs, which includes the requests-
from-the-channels-to-the-bot category.
7. Under Destination details, select a destination such as Send to Log
Analytics workspace, a storage account, or an event hub, and provide the
destination.
8. Click Save.
Remediate from Azure CLI
Run the following command, replacing the resource ID and the destination with your
values:

```text
az monitor diagnostic-settings create \
  --name <setting-name> \
  --resource <bot-resource-id> \
  --workspace <log-analytics-workspace-id> \
  --logs '[{"categoryGroup":"allLogs","enabled":true}]'
```

## 3.4 Ensure Data is Encrypted with a Customer-Managed Key for Azure AI Bot Service (Automated)

Level: L2

Complete the prerequisites in the Description before remediating.
Remediate from Azure Portal
1. Navigate to Home \> Azure Bot.
2. Select the bot resource to remediate.
3. Under Settings, click Encryption.
4. Select Customer-Managed Keys for Encryption type.
5. Enter the key's complete URI including version, or click Select a key vault
and a key to choose the key.
6. Click Save.
Remediate from Azure CLI
Run the following command, replacing the resource ID and key URI with your values:

```text
az resource update \
  --ids <bot-resource-id> \
  --set properties.isCmekEnabled=true properties.cmekKeyVaultUrl=<key-uri>
```

Remediate from PowerShell
Run the following command:

```text
Update-AzBotService -Name <bot-name> -ResourceGroupName <resource-group> -IsCmekEnabled -CmekKeyVaultUrl <key-uri>
```

## 3.5 Ensure Direct Line and Web Chat Channel Secrets are Stored Securely and Rotated (Manual)

Level: L1

Remediate from Azure Portal
1. Navigate to Home \> Azure Bot.
2. Select the bot resource to remediate.
3. Under Settings, click Channels, then open the Direct Line channel (and
the Web Chat channel if in use).
4. Under Secret keys, regenerate one key at a time so a working key remains in
service.
5. Store the new secret in Azure Key Vault and grant only the token-generation
service access to it.
6. Update the token-generation service so clients receive short-lived tokens rather
than the secret.
7. Repeat regeneration on the documented rotation schedule.

## 3.6 Ensure the Messaging Endpoint is a Valid HTTPS URI for Azure AI Bot Service (Automated)

Level: L1

Remediate from Azure Portal
1. Navigate to Home \> Azure Bot.
2. Select the bot resource to remediate.
3. Under Settings, click Configuration.
4. Enter an https URL in the Messaging endpoint field.
5. Click Apply.
Remediate from Azure CLI
Run the following command, replacing the endpoint with your https URL:

```text
az bot update \
  --name <bot-name> \
  --resource-group <resource-group> \
  --endpoint <https-endpoint-url>
```

Remediate from PowerShell
Run the following command:

```text
Update-AzBotService -Name <bot-name> -ResourceGroupName <resource-group> -Endpoint <https-endpoint-url>
```

## 4.1 Ensure that Local Authentication is Disabled (Automated)

Level: L1

Complete the prerequisites in the Description before remediating.
Note: Enabling role-based access requires the Owner, User Access Administrator, or
an equivalent custom role on the search service.
Remediate from Azure Portal
1. Sign in to the Azure portal.
2. Search for and select Search services, then select the target search service.
3. Under Access control (IAM), select Add \> Add role assignment, and assign
the least-privileged data-plane role each identity requires: Search Index Data
Reader for query-only clients, Search Index Data Contributor for content read
and write, or Search Service Contributor for object management.
4. Under Settings, select Keys.
5. Select Role-based access control.
6. Wait a few minutes for the change and the role assignments to take effect, then
confirm that authorized clients can still connect.
Remediate from Azure CLI

```text
az search service update \
  --name <search-service-name> \
  --resource-group <resource-group-name> \
  --disable-local-auth true
```

Remediate from PowerShell

```text
Set-AzSearchService `
  -Name <search-service-name> `
  -ResourceGroupName <resource-group-name> `
  -DisableLocalAuth 1
```

## 4.2 Ensure Network Access is Restricted to Selected IP Addresses (Automated)

Level: L1

Note: If public network access is Disabled or SecuredByPerimeter, no change is
needed; otherwise the IP firewall requires the Basic tier or higher and the Owner or
Contributor role on the search service.
Remediate from Azure Portal
1. Sign in to the Azure portal.
2. Search for and select Search services, then select the target search service.
3. Under Settings, select Networking.
4. For Public network access, select Selected IP addresses.
5. Under IP Firewall, select Add your client IP address, and add any other
approved addresses or ranges in CIDR format.
6. Select Save.
Remediate from Azure CLI
Run the following command to set the approved addresses:

```text
az search service update --name <search-service-name> --resource-group <resource-
group-name> --ip-rules "<approved-ip-or-cidr-1>;<approved-ip-or-cidr-2>"
```

## 4.3 Ensure Private Endpoints are Used to Access Azure AI Search (Automated)

Level: L2

Note: A private endpoint requires the Basic tier or higher, an existing virtual network
and subnet to host the endpoint, and the Owner or Contributor role on the search
service and virtual network.
Remediate from Azure Portal
1. Sign in to the Azure portal.
2. Search for and select Search services, then select the target search service.
3. Under Settings, select Networking, then select the Private endpoint
connections tab.
4. Select + Add private endpoint and complete the wizard: subscription, resource
group, region, and a name for the endpoint.
5. On the Resource step, confirm the target sub-resource (group ID) is
searchService.
6. On the Virtual Network step, select the virtual network and subnet that will host
the endpoint.
7. On the DNS step, integrate the endpoint with a private DNS zone so the service
FQDN resolves to the private IP address.
8. Review and create the private endpoint, then approve the connection if approval
is pending.
Remediate from Azure CLI

```text
az network private-endpoint create \
  --name <private-endpoint-name> \
  --resource-group <resource-group-name> \
  --vnet-name <vnet-name> \
  --subnet <subnet-name> \
  --private-connection-resource-id <search-service-resource-id> \
  --group-id searchService \
  --connection-name <connection-name>
```

After creation, configure a private DNS zone (privatelink.search.windows.net)
and link it to the virtual network so the service FQDN resolves privately.

## 4.4 Ensure that 'Public Network Access' is 'Disabled' for Azure AI Search (Automated)

Level: L2

Complete the prerequisites in the Description before remediating.
Remediate from Azure Portal
1. Sign in to the Azure portal.
2. Search for and select Search services, then select the target search service.
3. Under Settings, select Networking.
4. For Public network access, select Disabled.
5. Select Save.
Remediate from Azure CLI
Run the following command; the Owner or Contributor role on the search service is
required:

```text
az search service update --name <search-service-name> --resource-group <resource-
group-name> --public-network-access disabled
```

Remediate from PowerShell
Run the following command; the Owner or Contributor role on the search service is
required:

```text
Set-AzSearchService -Name <search-service-name> -ResourceGroupName <resource-group-
name> -PublicNetworkAccess Disabled
```

## 4.5 Ensure Azure AI Search Objects are Encrypted with Customer-Managed Keys where Required (Automated)

Level: L2

Complete the prerequisites in the Description before remediating.
Remediate from Azure Portal
1. Sign in to the Azure portal.
2. Search for and select Search services, then select the target search service.
3. Under Search management, select Indexes, Indexers, or Data Sources, and
add a new object.
4. In the object definition, select Customer-managed keys, then choose the
subscription, key vault, key, and version.
5. Save the object. Recreate any existing object that must be protected — a
customer-managed key cannot be applied after creation.
Remediate from Azure CLI
Enable CMK enforcement so new objects must specify an encryption key:

```text
az resource update \
  --name <search-service-name> \
  --resource-group <resource-group-name> \
  --resource-type searchServices \
  --namespace Microsoft.Search \
  --set properties.encryptionWithCmk.enforcement=Enabled
```

After enforcement is enabled, recreate each object that must be protected, specifying its
customer-managed key at creation time.

## 4.6 Ensure Indexer Data Source Connections Use a Managed Identity Instead of Embedded Credentials (Manual)

Level: L2

Note: The search service must be Basic tier or higher, and its managed identity needs a
role assignment granting read access on each target resource (for example Storage
Blob Data Reader on a storage account, or a Reader database role on SQL).
Remediate from Azure Portal
1. Sign in to the Azure portal.
2. Search for and select Search services, then select the target search service.
3. Under Settings, select Identity, and enable a system-assigned or user-
assigned managed identity.
4. On each target data source resource, under Access control (IAM), assign the
least-privileged data role to the search service's managed identity.
5. Under Search management \> Data sources, edit each data source so its
connection string uses the managed-identity (ResourceId=) format with no
embedded secret, and recreate any indexer that referenced the old credential.
Remediate from Azure CLI
Enable a system-assigned managed identity on the search service:

```text
az search service update \
  --name <search-service-name> \
  --resource-group <resource-group-name> \
  --identity-type SystemAssigned
```

Then assign the appropriate data role on each target resource and update each data
source's connection string to the managed-identity format through the Search
Management REST API or the Azure portal — data source definitions are data-plane
objects the Azure CLI search command group does not manage directly.

## 4.7 Ensure Diagnostic Settings are Configured for Azure AI Search (Automated)

Level: L1

Note: A destination for the logs must already exist (a Log Analytics workspace, storage
account, or event hub), and the operator needs Contributor access to both the search
service and the destination.
Remediate from Azure Portal
1. Sign in to the Azure portal.
2. Search for and select Search services, then select the target search service.
3. Under Monitoring, select Diagnostic settings, then select Add diagnostic
setting.
4. Provide a descriptive name, select the required log categories (for example
OperationLogs, Audit, or allLogs), and select a destination such as Send
to Log Analytics workspace.
5. Select Save.
Remediate from Azure CLI

```text
az monitor diagnostic-settings create \
  --name <diagnostic-setting-name> \
  --resource <search-service-resource-id> \
  --workspace <log-analytics-workspace-resource-id> \
  --logs '[{"categoryGroup":"allLogs","enabled":true}]'
```

## 4.8 Ensure a Shared Private Link is Used for Indexer Connections to Network-Restricted Data Sources (Manual)

Level: L2

Note: The search service must be Basic tier or higher (S2 or higher for some skill-based
indexing), the data source must support Azure Private Link, and the operator needs
permission to create and approve private endpoint connections on it.
Remediate from Azure Portal
1. Sign in to the Azure portal.
2. Search for and select Search services, then select the target search service.
3. Under Settings, select Networking, then select the Shared private access tab.
4. Select + Add Shared Private Access, choose the target Azure resource and its
group ID, and submit the request.
5. On the target data source resource, approve the pending private endpoint
connection.
6. Configure the indexer to run in the private execution environment by setting its
executionEnvironment to private.
Remediate from Azure CLI

```text
az search service shared-private-link-resource create \
  --name <shared-private-link-name> \
  --service-name <search-service-name> \
  --resource-group <resource-group-name> \
  --group-id <group-id> \
  --resource-id <target-data-source-resource-id> \
  --request-message "Please approve"
```

After creation, approve the private endpoint connection on the target resource, then set
the indexer's executionEnvironment to private.

## 4.9 Ensure Private DNS Zones are Configured for Azure AI Search Private Endpoints (Manual)

Level: L2

Remediate from Azure Portal
1. Sign in to the Azure portal.
2. Go to Private endpoints, click a private endpoint connected to the search
service, and under Settings click DNS configuration.
3. Click + Add configuration, select the
privatelink.search.windows.net private DNS zone, and click Add.
4. Go to Private DNS zones, click privatelink.search.windows.net, and
under DNS Management click Virtual Network Links.
5. Click + Add, select each client virtual network that is not yet linked, and click
Create; on-premises networks are served by the forwarder in the next step.
6. For on-premises clients, configure a conditional forwarder for
search.windows.net to a DNS Private Resolver inbound endpoint.
7. Repeat for each private endpoint, then run the resolution test in the Audit from
each client network.
Remediate from Azure CLI
Create the zone and link it to each client virtual network:

```text
az network private-dns zone create --resource-group <dns-resource-group> --name privatelink.search.windows.net
az network private-dns link vnet create --resource-group <dns-resource-group> --zone-name privatelink.search.windows.net --name <link-name> --virtual-network <client-vnet-resource-id> --registration-enabled false
```

Attach the zone to each private endpoint:

```text
az network private-endpoint dns-zone-group create --resource-group <resource-group-
name> --endpoint-name <private-endpoint-name> --name default --private-dns-zone <zone-resource-id> --zone-name search
```

For on-premises clients, forward search.windows.net to a DNS Private Resolver
inbound endpoint.

## 5.1 Ensure that Azure Databricks is deployed in a customer- managed virtual network (VNet) (Automated)

Level: L1

Remediate from Azure Portal
1. VNet injection cannot be applied to an existing workspace; plan a migration
window before proceeding.
2. Go to the Azure portal, select Create a resource, then Azure
Databricks.
3. On the Networking tab, set Deploy Azure Databricks workspace in
your own Virtual Network (VNet) to Yes.
4. Select the customer-managed VNet, then provide names and CIDR ranges for
the required container (private) and host (public) subnets.
5. Click Review + create, then Create.
6. Migrate workloads to the new workspace, then decommission the prior
Databricks-managed-VNet workspace.
Remediate from Azure CLI

```text
az databricks workspace create --name <databricks-workspace-name> \
    --resource-group <resource-group-name> \
    --location <region> \
    --managed-resource-group <managed-rg-name> \
    --vnet <vnet-name-or-resource-id> \
    --private-subnet <private-subnet-name> \
    --public-subnet <public-subnet-name>
```

Secure cluster connectivity and public network access are separate settings; see
"Ensure 'No Public IP' is Set to 'Enabled'" and "Ensure 'Allow Public Network Access' is
set to 'Disabled'".
Remediate from PowerShell

```text
New-AzDatabricksWorkspace -ResourceGroupName <resource-group-name> -Name <databricks-workspace-name> -Location <region> -ManagedResourceGroupName <managed-
rg-name> -VirtualNetworkId "/subscriptions/<subscription-
id>/resourceGroups/<resource-group-
name>/providers/Microsoft.Network/virtualNetworks/<vnet-name>" -PrivateSubnetName <private-subnet-name> -PublicSubnetName <public-subnet-name>
```

## 5.2 Ensure that Network Security Groups on Azure Databricks Subnets Deny Outbound Internet Traffic (Automated)

Level: L1

Remediate from Azure Portal
1. Go to Network security groups.
2. Click the name of a network security group associated with a subnet delegated to
Azure Databricks.
3. Under Settings, click Outbound security rules.
4. Select each rule with Action set to Allow and Destination set to Internet,
Any, or 0.0.0.0/0, click Delete, then click Yes.
5. Click Add, and create an Allow rule for each destination the workloads need,
using a service tag or address prefix, at a priority number lower than the deny
rule below.
6. Click Add again.
7. Set Source to Service Tag, Source service tag to VirtualNetwork,
Source port ranges to *, Destination to Service Tag, Destination
service tag to Internet, Service to Custom, Destination port
ranges to *, Protocol to Any, and Action to Deny.
8. Set Priority to an unused priority number higher than every allow rule the
workspace needs (4000 in the examples), enter a Name, then click Add.
9. Repeat steps 2-8 for the network security group of each delegated subnet and for
each VNet-injected workspace.
Remediate from Azure CLI
For each network security group on a subnet delegated to Azure Databricks, delete any
outbound allow rule to Internet, *, or 0.0.0.0/0:

```text
az network nsg rule delete --resource-group <nsg-resource-group-name> --nsg-name <nsg-name> --name <allow-rule-name>
```

Add an allow rule for each destination the workloads need, at a priority number lower
than the deny rule:

```text
az network nsg rule create --resource-group <nsg-resource-group-name> --nsg-name <nsg-name> \
    --name allow-<destination-name> --priority <unused-priority-below-4000> --direction Outbound --access Allow \
    --protocol '*' --source-address-prefixes VirtualNetwork --source-port-ranges '*' \
    --destination-address-prefixes <service-tag-or-address-prefix> --destination-port-ranges '*'
```

Then add the deny rule, using an unused priority higher than every allow rule the
workspace needs:

```text
az network nsg rule create --resource-group <nsg-resource-group-name> --nsg-name <nsg-name> \
    --name deny-internet-outbound --priority 4000 --direction Outbound --access Deny \
    --protocol '*' --source-address-prefixes VirtualNetwork --source-port-ranges '*' \
    --destination-address-prefixes Internet --destination-port-ranges '*'
```

Remediate from PowerShell
For each network security group on a subnet delegated to Azure Databricks, delete any
outbound allow rule to Internet, *, or 0.0.0.0/0:

```text
$nsg = Get-AzNetworkSecurityGroup -ResourceGroupName <nsg-resource-group-name> -Name <nsg-name>
Remove-AzNetworkSecurityRuleConfig -NetworkSecurityGroup $nsg -Name <allow-rule-
name> | Set-AzNetworkSecurityGroup
```

Add an allow rule for each destination the workloads need, at a priority number lower
than the deny rule:

```text
$nsg = Get-AzNetworkSecurityGroup -ResourceGroupName <nsg-resource-group-name> -Name <nsg-name>
Add-AzNetworkSecurityRuleConfig -NetworkSecurityGroup $nsg -Name allow-<destination-name> -Priority <unused-priority-below-4000> -Direction Outbound -Access Allow -Protocol '*' -SourceAddressPrefix VirtualNetwork -SourcePortRange '*' -DestinationAddressPrefix <service-tag-or-address-prefix> -DestinationPortRange '*' | Set-AzNetworkSecurityGroup
```

Then add the deny rule, using an unused priority higher than every allow rule the
workspace needs:

```text
$nsg = Get-AzNetworkSecurityGroup -ResourceGroupName <nsg-resource-group-name> -Name <nsg-name>
Add-AzNetworkSecurityRuleConfig -NetworkSecurityGroup $nsg -Name deny-internet-outbound -Priority 4000 -Direction Outbound -Access Deny -Protocol '*' -SourceAddressPrefix VirtualNetwork -SourcePortRange '*' -DestinationAddressPrefix Internet -DestinationPortRange '*' | Set-AzNetworkSecurityGroup
```

## 5.3 Ensure that Traffic is Encrypted Between Cluster Worker Nodes (Manual)

Level: L2

Remediate from Azure Portal
1. Copy the workspace's dynamically generated Java KeyStore (JKS) file once to a
directory in DBFS (e.g. /dbfs/\<keystore-
directory\>/jetty_ssl_driver_keystore.jks).
2. Create a cluster-scoped init script — or attach it to a cluster policy to apply it to
every cluster in the workspace — that derives a shared secret from the keystore
and configures Spark authentication, AES encryption, and TLS 1.3 for both the
driver and the workers:

```text
#!/bin/bash
set -euo pipefail
keystore_dbfs_file="/dbfs/<keystore-directory>/jetty_ssl_driver_keystore.jks"max_attempts=30
while [ ! -f ${keystore_dbfs_file} ]; do
  if [ "$max_attempts" == 0 ]; then
    echo "ERROR: Unable to find the file: $keystore_dbfs_file. Failing the script."
    exit 1
  fi
  sleep 2s
  ((max_attempts--))
done
sasl_secret=$(sha256sum $keystore_dbfs_file | cut -d' ' -f1)
if [ -z "${sasl_secret}" ]; then
  echo "ERROR: Unable to derive the secret. Failing the script."
  exit 1
fi
local_keystore_file="$DB_HOME/keys/jetty_ssl_driver_keystore.jks" local_keystore_password="gb1gQqZ9ZIHS"
if [[ $DB_IS_DRIVER = "TRUE" ]]; then
  driver_conf=${DB_HOME}/driver/conf/spark-branch.conf
  if [ ! -e $driver_conf ]; then
    touch $driver_conf
  fi
  cat << EOF >> $driver_conf
  [driver] {
    "spark.authenticate" = true
    "spark.authenticate.secret" = "$sasl_secret"
    "spark.network.crypto.enabled" = true
    "spark.network.crypto.saslFallback" = false
    "spark.ssl.enabled" = true
    "spark.ssl.keyPassword" = "$local_keystore_password"
    "spark.ssl.keyStore" = "$local_keystore_file"
    "spark.ssl.keyStorePassword" = "$local_keystore_password"
    "spark.ssl.protocol" = "TLSv1.3"
    "spark.ssl.standalone.enabled" = true
    "spark.ssl.ui.enabled" = true
  }
EOF
fi
spark_defaults_conf="$DB_HOME/spark/conf/spark-defaults.conf"
if [ ! -e $spark_defaults_conf ]; then
  touch $spark_defaults_conf
fi
cat << EOF >> $spark_defaults_conf
spark.authenticate true
spark.authenticate.secret $sasl_secret
spark.network.crypto.enabled true
spark.network.crypto.saslFallback false
spark.ssl.enabled true
spark.ssl.keyPassword $local_keystore_password
spark.ssl.keyStore $local_keystore_file
spark.ssl.keyStorePassword $local_keystore_password
spark.ssl.protocol TLSv1.3
spark.ssl.standalone.enabled true
spark.ssl.ui.enabled true
EOF
```

3. Attach the init script to the target cluster (or cluster policy) and restart the cluster
for the configuration to take effect.

## 5.4 Ensure that Users and Groups are Synced from Microsoft Entra ID to Azure Databricks (Manual)

Level: L1

Note: These steps require Microsoft Entra ID Cloud Application Administrator access,
plus an account SCIM token and the Account SCIM URL, which an Azure Databricks
account admin generates in the account console under Security \> User
provisioning.
Remediate from Azure Portal
1. Sign in to the Azure portal and go to Microsoft Entra ID \> Enterprise
applications.
2. Add the Azure Databricks SCIM Provisioning Connector application
from the gallery, or select the existing one, then under Provisioning set
Provisioning Mode to Automatic.
3. Under Admin Credentials, enter the account SCIM URL and token, select
Test Connection, and confirm success.
4. Under Manage \> Users and groups, assign the Microsoft Entra ID users and
groups to provision, then set Provisioning Status to On.

## 5.5 Ensure that Unity Catalog is Configured for Azure Databricks (Manual)

Level: L1

Note: Unity Catalog metastore assignment has no Azure Portal, Azure CLI or
PowerShell surface; these steps require the Databricks CLI, installed and authenticated
to the target workspace as an Azure Databricks account admin.
Remediate from Databricks CLI
1. List the account's metastores and note the ID of the metastore in the workspace's
region:

```text
databricks metastores list
```

2. If no metastore exists in that region, create one:

```text
databricks metastores create <metastore-name> --region <region>
```

3. Assign the metastore to the workspace, naming the default catalog:

```text
databricks metastores assign <workspace-id> <metastore-id> <default-catalog-name>
```

4. Grant initial catalog access to the appropriate account-level groups with Unity
Catalog privileges, as in 'Ensure Least-Privilege Access Control and Object
Ownership are Enforced on Unity Catalog Data Objects'.

## 5.6 Ensure that Usage is Restricted and Expiry is Enforced for Databricks Personal Access Tokens (Manual)

Level: L1

Note: The Remediate from Databricks CLI steps require the Databricks CLI,
installed and authenticated to the target workspace.
Remediate from Azure Portal
1. Sign in to the Azure portal and open the Azure Databricks workspace.
2. Click your username in the top bar, select Settings, and click the Advanced
tab.
3. If the workspace has no legitimate need for personal access tokens, toggle
Personal Access Tokens off and click Confirm. Note: Disabling personal
access tokens breaks Partner Connect and any partner integration that depends
on them.
4. If tokens remain enabled, click Permissions under Personal Access
Tokens, grant Can Use or Can Manage only to approved users, groups, and
service principals, and remove access from everyone else.
Remediate from Databricks CLI
1. Set a maximum lifetime for new tokens:

```text
databricks workspace-conf set-status --json '{"maxTokenLifetimeDays": "90"}'
```

1. Revoke an existing long-lived or unused token:

```text
databricks token-management list
databricks token-management delete <token-id>
```

## 5.7 Ensure that Diagnostic Log Delivery is Configured for Azure Databricks (Automated)

Level: L1

Remediate from Azure Portal
Enable diagnostic logging for Azure Databricks:
1. Navigate to your Azure Databricks workspace.
2. In the left-hand menu, select Monitoring \> Diagnostic settings.
3. Click + Add diagnostic setting.
4. Under Category details, select the log categories you wish to capture, such
as AuditLogs, Clusters, Notebooks, and Jobs.
5. Choose a destination for the logs:
• Log Analytics workspace: For advanced querying and monitoring.
• Storage account: For long-term retention.
• Event Hub: For integration with third-party systems.
6. Provide a Name for the diagnostic setting.
7. Click Save.
Implement log retention policies:
1. Navigate to your Log Analytics workspace.
2. Under General, select Usage and estimated costs.
3. Click Data Retention.
4. Adjust the retention period slider to the desired number of days (up to 730 days).
5. Click OK.
Monitor logs for anomalies:
1. Navigate to Azure Monitor.
2. Select Alerts \> + New alert rule.
3. Under Scope, specify the Databricks resource.
4. Define Condition based on log queries that identify anomalies (e.g.
unauthorized access attempts).
5. Configure Actions to notify stakeholders or trigger automated responses.
6. Provide an Alert rule name and description.
7. Click Create alert rule.
Remediate from Azure CLI
Enable diagnostic logging for Azure Databricks:

```text
az monitor diagnostic-settings create --name "DatabricksLogging" --resource <databricks-resource-id> --logs '[{"category": "accounts", "enabled": true}, {"category": "Clusters", "enabled": true}, {"category": "Notebooks", "enabled": true}, {"category": "Jobs", "enabled": true}]' --workspace <log-analytics-id>
```

Implement log retention policies:

```text
az monitor log-analytics workspace update --resource-group <resource-group> --name <log-analytics-name> --retention-time 365
```

Monitor logs for anomalies:

```text
az monitor activity-log alert create --name "DatabricksAnomalyAlert" --resource-group <resource-group> --scopes <databricks-resource-id> --condition "contains 'UnauthorizedAccess'"
```

## 5.8 Ensure Critical Data in Azure Databricks is Encrypted with Customer-managed Keys (CMK) (Manual)

Level: L2

NOTE: These remediations assume that an Azure Key Vault already exists in the
subscription and that the Azure Databricks workspace is on the Premium plan
(customer-managed keys are a Premium-only feature).
Remediate from Azure Portal
1. Go to Azure Databricks and select the workspace.
2. Open the Encryption settings.
3. In the Managed Services section, enable Use your own key.
4. Enter the Key Vault key identifier (key name, vault URI, and a specific key
version), then click Save.
5. Repeat for each workspace requiring remediation.
Remediate from Azure CLI
1. Grant the AzureDatabricks service principal permission to wrap and unwrap
keys in the vault (access-policy vaults):

```text
az keyvault set-policy --name <keyvault-name> --key-permissions get wrapKey unwrapKey --object-id <azure-databricks-service-object-id>
```

(If the vault uses Azure RBAC, assign the Key Vault Crypto Service Encryption User
role to the AzureDatabricks service principal instead.)
2. Create a dedicated key:

```text
az keyvault key create --vault-name <keyvault-name> --name <key-name> --protection <"software" or "hsm">
```

3. Enable customer-managed keys for Managed Services on the workspace:

```text
az databricks workspace update --name <databricks-workspace-name> --resource-group <resource-group-name> --managed-services-key-name <key-name> --managed-services-key-vault <keyvault-uri> --managed-services-key-version <key-version>
```

Remediate from PowerShell

```text
$Key = Add-AzKeyVaultKey -VaultName <keyvault-name> -Name <key-name> -Destination <"software" or "hsm">
Update-AzDatabricksWorkspace -ResourceGroupName "<resource-group-name>" -Name "<databricks-workspace-name>" -ManagedServicesKeyVaultPropertiesKeyName $Key.Name -ManagedServicesKeyVaultPropertiesKeyVaultUri $Key.VaultUri -ManagedServicesKeyVaultPropertiesKeyVersion $Key.Version
```

## 5.9 Ensure 'No Public IP' is Set to 'Enabled' (Automated)

Level: L1

Remediate from Azure Portal
1. Go to Azure Databricks.
2. Click the name of a classic workspace.
3. Under Settings, click Networking.
4. Under Network access, next to Deploy Azure Databricks workspace
with Secure Cluster Connectivity (No Public IP), click the radio
button next to Enabled.
5. Click Save.
6. Repeat steps 1-5 for each workspace requiring remediation.
Remediate from Azure CLI
For each workspace requiring remediation, run the following command to set
enableNoPublicIp to true:

```text
az databricks workspace update --resource-group <resource-group> --name <workspace> --enable-no-public-ip true
```

Remediate from PowerShell
For each workspace requiring remediation, run the following command to set
EnableNoPublicIP to True:

```text
Update-AzDatabricksWorkspace -ResourceGroupName <resource-group> -Name <workspace> -EnableNoPublicIP
```

## 5.10 Ensure 'Allow Public Network Access' is set to 'Disabled' (Automated)

Level: L2

Complete the prerequisites in the Description before remediating.
Remediate from Azure Portal
1. Go to Azure Databricks.
2. Click the name of a workspace.
3. Under Settings click Networking.
4. Under Network access, next to Allow Public Network Access, click the
radio button next to Disabled.
5. Click Save.
6. Repeat steps 1-5 for each workspace requiring remediation.
Remediate from Azure CLI
For each workspace requiring remediation, run the following command to set
publicNetworkAccess to Disabled:

```text
az databricks workspace update --resource-group <resource-group> --name <workspace> --public-network-access Disabled
```

Remediate from PowerShell
For each workspace requiring remediation, run the following command to set
PublicNetworkAccess to Disabled:

```text
Update-AzDatabricksWorkspace -ResourceGroupName <resource-group> -Name <workspace> -PublicNetworkAccess Disabled
```

## 5.11 Ensure Private Endpoints are used to access Azure Databricks workspaces (Automated)

Level: L2

Remediate from Azure Portal
1. Go to Azure Databricks.
2. Click the name of a workspace.
3. Under Settings, click Networking.
4. Click Private endpoint connections.
5. Click + Private endpoint.
6. Under Project details, select a Subscription and a Resource group.
7. Under Instance details, provide a Name, Network Interface Name, and
select a Region.
8. Click Next : Resource \>.
9. Select a Target sub-resource.
10. Click Next : Virtual Network \>.
11. Under Networking, select a Virtual network and a Subnet.
12. Optionally, configure Private IP configuration and Application
security group.
13. Click Next : DNS \>.
14. Optionally, configure Private DNS integration.
15. Click Next : Tags \>.
16. Optionally, configure tags.
17. Click Next : Review + create \>.
18. Click Create.
19. Repeat steps 1-18 for each workspace requiring remediation.
Remediate from Azure CLI
For each workspace requiring remediation, run the following command to create a
private endpoint connection:

```text
az network private-endpoint create --resource-group <resource-group> --name <private-endpoint> --location <location> --vnet-name <virtual-network> --subnet <subnet> --private-connection-resource-id <workspace> --connection-name <private-
endpoint-connection> --group-id <browser_authentication| databricks_ui_api>
```

Remediate from PowerShell
For each workspace requiring remediation, run the following commands to create a
private endpoint connection:

```text
$workspace = Get-AzDatabricksWorkspace -ResourceGroupName <resource-group> -Name <workspace>
$plsConnection = New-AzPrivateLinkServiceConnection -Name <private-endpoint-
connection> -PrivateLinkServiceId $workspace.Id -GroupId <databricks_ui_api|browser_authentication>
$subnet = (Get-AzVirtualNetwork -ResourceGroupName <resource-group> -Name <virtual-
network>).Subnets | Where-Object Name -eq <subnet>
New-AzPrivateEndpoint -ResourceGroupName <resource-group> -Name <private-endpoint> -Location <location> -Subnet $subnet -PrivateLinkServiceConnection $plsConnection
```

## 5.12 Ensure Azure Databricks groups are reviewed periodically (Manual)

Level: L1

Remediate from Azure Portal
1. Navigate to Azure Databricks and select the workspace.
2. Select Access control (IAM), then Role assignments.
3. Select each unapproved Owner, Contributor, or custom-role assignment and
click Remove; for an inherited assignment, remove it at the scope shown in its
Scope column.
4. Remove each such principal from the workspace admins group as well, because
removing the Azure role does not remove workspace admin access it already
holds.
Remediate from Azure CLI
Remove each unapproved assignment at the scope that holds it:

```text
az role assignment delete \
  --assignee "<principal-id>" \
  --role "<role-name>" \
  --scope "<assignment-scope>"
```

Remove each such principal from the workspace admins group as well, using the
Databricks CLI.
Remediate from Databricks CLI
1. Remove each member that no longer needs a group's access, using
databricks account groups patch for an account group or databricks
groups patch for a workspace-local or system group:

```text
databricks account groups patch <group-id> --json '{"schemas": ["urn:ietf:params:scim:api:messages:2.0:PatchOp"], "Operations": [{"op": "remove", "path": "members[value eq \"<member-id>\"]"}]}'
```

2. Remove each workspace assignment a principal no longer needs:

```text
databricks account workspace-assignment delete <workspace-id> <principal-id>
```

3. Remove unapproved administrators from each workspace's admins group with
databricks groups patch and the same JSON body.
4. Record the date and outcome of the review.

## 5.13 Ensure 'Required NSG Rules' is not set to 'All Rules' for Azure Databricks Workspaces (Automated)

Level: L2

Note: Stop all clusters and SQL warehouses before running these steps; the update
fails while any compute is running.
Remediate from Azure Portal
1. Go to Azure Databricks.
2. Click the name of a workspace.
3. Under Settings click Networking.
4. Under Network access, set Required NSG Rules to No Azure
Databricks Rules.
5. Click Save.
6. Repeat for each workspace requiring remediation.
Remediate from Azure CLI
For each workspace requiring remediation, run the following command to set the
required NSG rule set to NoAzureDatabricksRules:

```text
az databricks workspace update --resource-group <resource-group> --name <workspace> --required-nsg-rules NoAzureDatabricksRules
```

Remediate from PowerShell
For each workspace requiring remediation, run the following command to set the
required NSG rule set to NoAzureDatabricksRules:

```text
Update-AzDatabricksWorkspace -ResourceGroupName <resource-group> -Name <workspace> -RequiredNsgRule NoAzureDatabricksRules
```

## 5.14 Ensure Customer-managed Keys are Configured for Azure Databricks Managed Disks (Manual)

Level: L2

Note: Stop all compute resources (clusters, pools, and SQL warehouses) before
configuring managed-disk CMK; the update fails while compute is running. Restart
previously terminated compute after the update.
Note: These steps assume that an Azure Key Vault already exists in the subscription
and that the workspace is on the Premium plan.
Remediate from Azure Portal
1. Navigate to the workspace and, under Settings, select Encryption.
2. Under Customer-managed keys, enable Managed Disks.
3. Paste the Key Identifier of your Azure Key Vault key, select the Subscription
that contains the key, and optionally enable Enable Auto Rotation of Key.
4. Click Save.
Remediate from Azure CLI
1. Create a dedicated key:

```text
az keyvault key create --vault-name <keyvault-name> --name <key-name> --protection <"software" or "hsm">
```

2. Update the workspace to use the key for managed disks:

```text
az databricks workspace update --name <databricks-workspace-name> --resource-group <resource-group-name> --disk-key-name <key-name> --disk-key-vault <keyvault-uri> --disk-key-version <key-version> --disk-key-auto-rotation <true-or-false>
```

3. From the command output, note the managedDiskIdentity.principalId,
then grant that identity the Key Vault Crypto Service Encryption User role on
the vault (for a vault using access policies, grant get, wrapKey, and unwrapKey
instead):

```text
az keyvault role assignment create --role "Key Vault Crypto Service Encryption User" --assignee <managed-disk-identity-principal-id>
```

Remediate from PowerShell

```text
$keyVault = Get-AzKeyVault -VaultName <keyvault-name>
$key = Add-AzKeyVaultKey -VaultName $keyVault.VaultName -Name <key-name> -Destination Software
$workspace = Update-AzDatabricksWorkspace -Name "<databricks-workspace-name>" -ResourceGroupName "<resource-group-name>" -ManagedDiskKeyVaultPropertiesKeyName $key.Name -ManagedDiskKeyVaultPropertiesKeyVaultUri $keyVault.VaultUri -ManagedDiskKeyVaultPropertiesKeyVersion $key.Version -ManagedDiskRotationToLatestKeyVersionEnabled
New-AzKeyVaultRoleAssignment -RoleDefinitionName "Key Vault Crypto Service Encryption User" -ObjectId $workspace.ManagedDiskIdentityPrincipalId
```

## 5.15 Ensure Customer-managed Keys are Configured for Azure Databricks DBFS Root Storage (Manual)

Level: L2

Note: These steps assume that an Azure Key Vault with Soft Delete and Purge
Protection already exists in the same tenant and that the workspace is on the Premium
plan.
Remediate from Azure Portal
1. Navigate to the workspace and, under Settings, select Encryption.
2. Select Use your own key and enter the Key Identifier of your Azure Key Vault
key.
3. Select the Subscription that contains the key.
4. Click Save. Enabling the key creates a managed identity on the DBFS root and
grants it access to the vault.
Remediate from Azure CLI
1. Create a key (RSA, size 2048, 3072, or 4096):

```text
az keyvault key create --name <key-name> --vault-name <keyvault-name>
```

2. Prepare the workspace's managed identity for CMK (this creates the storage-
account managed identity used in the next step):

```text
az databricks workspace update --name <databricks-workspace-name> --resource-group <resource-group-name> --prepare-encryption
```

3. Grant the workspace storage account identity the Key Vault Crypto Service
Encryption User role on the vault (for a vault using access policies, grant get,
wrapKey, and unwrapKey instead):

```text
az keyvault role assignment create --role "Key Vault Crypto Service Encryption User" --assignee <workspace-storage-account-identity-principal-id>
```

3. Configure DBFS root encryption with the key:

```text
az databricks workspace update --name <databricks-workspace-name> --resource-group <resource-group-name> --key-source Microsoft.Keyvault --key-name <key-name> --key-vault <keyvault-uri> --key-version <key-version>
```

Remediate from PowerShell

```text
$keyVault = Get-AzKeyVault -VaultName <keyvault-name>
$key = Add-AzKeyVaultKey -VaultName $keyVault.VaultName -Name <key-name> -Destination Software
$workspace = Get-AzDatabricksWorkspace -ResourceGroupName "<resource-group-name>" -Name "<databricks-workspace-name>"
New-AzKeyVaultRoleAssignment -RoleDefinitionName "Key Vault Crypto Service Encryption User" -ObjectId $workspace.StorageAccountIdentity.PrincipalId
Update-AzDatabricksWorkspace -ResourceGroupName "<resource-group-name>" -Name "<databricks-workspace-name>" -EncryptionKeySource Microsoft.Keyvault -EncryptionKeyName $key.Name -EncryptionKeyVersion $key.Version -EncryptionKeyVaultUri $keyVault.VaultUri
```

## 5.16 Ensure 'Infrastructure Encryption' is Enabled for Azure Databricks (Automated)

Level: L2

Note: Infrastructure encryption can only be set at workspace creation and cannot be
added to an existing workspace; remediating an existing workspace means deploying a
new workspace with the setting enabled and migrating data and workloads to it. To
expose the option in the Azure portal, first register the storage feature that allows it.
Remediate from Azure Portal
1. In PowerShell, register the feature that surfaces the option in the portal:

```text
Register-AzProviderFeature -ProviderNamespace Microsoft.Storage -FeatureName AllowRequireInfraStructureEncryption
```

2. Select Create a resource \> Analytics \> Azure Databricks.
3. On the Advanced tab, set Enable Infrastructure Encryption to Yes.
4. Complete the remaining tabs and click Review + Create.
Remediate from Azure CLI

```text
az databricks workspace create --name <databricks-workspace-name> --resource-group <resource-group-name> --location <location> --sku premium --require-infrastructure-encryption
```

Remediate from PowerShell

```text
New-AzDatabricksWorkspace -Name "<databricks-workspace-name>" -ResourceGroupName "<resource-group-name>" -Location <location> -ManagedResourceGroupName <managed-
resource-group-name> -Sku premium -RequireInfrastructureEncryption
```

## 5.17 Ensure that Workspace Admin Capabilities are Restricted in Azure Databricks (Manual)

Level: L2

Note: These steps require the Databricks CLI, installed and authenticated to the target
workspace as an account admin who is a member of the workspace.
Remediate from Databricks CLI
1. Get the setting's current etag:

```text
databricks settings restrict-workspace-admins get
```

2. Set status to RESTRICT_TOKENS_AND_JOB_RUN_AS, replacing \<etag\> with
the value returned by the previous command:

```text
databricks settings restrict-workspace-admins update --json '{
  "setting": {
    "setting_name": "default",
    "restrict_workspace_admins": {
      "status": "RESTRICT_TOKENS_AND_JOB_RUN_AS"
    },
    "etag": "<etag>"
  },
  "allow_missing": true,
  "field_mask": "restrict_workspace_admins.status"
}'
```

## 5.18 Ensure that Workspace Access for Azure Databricks Personnel is Time-Bound or Disabled (Manual)

Level: L1

Remediate from Azure Portal
1. In the Azure Databricks workspace, open the settings page and select the
Advanced tab.
2. Under Access Control, set Workspace access for Azure Databricks
personnel.
3. To disallow access, select Not enabled and confirm the change.
4. To allow bounded support access, select Enabled and enter the number of
hours (up to 48) that access is permitted rather than choosing always-allow.

## 5.19 Ensure that the 'Allow Unrestricted Cluster Creation' Entitlement is Restricted in Azure Databricks (Manual)

Level: L1

Remediate from Azure Portal
1. In the Azure Databricks workspace, open the settings page and select the
Identity and access tab.
2. Next to Users, Service principals, or Groups, select Manage and open
the principal's entitlements.
3. Clear Allow unrestricted cluster creation for any non-admin principal
that should not create unrestricted compute.
4. Grant the affected users access to appropriate compute policies so they can
continue to create compute.

## 5.20 Ensure that 'Enforce User Isolation' is Enabled for Azure Databricks Clusters (Manual)

Level: L2

Remediate from Azure Portal
1. In the Azure Databricks workspace, open the settings page and select the
Compute tab.
2. Turn on the Enforce user isolation toggle.
3. Migrate any existing No isolation shared clusters to a user-isolating access
mode, then restart them so the change takes effect.

## 5.21 Ensure Least-Privilege Access Control and Object Ownership are Enforced on Unity Catalog Data Objects (Manual)

Level: L1

Remediate from Azure Portal
For each securable object with an excessive grant or an unmanaged owner:
1. In Catalog Explorer, select the object and open the Permissions tab.
2. Click Grant and add only the privileges the principal's role requires; to remove
excess access, select an over-privileged principal and click Revoke.
3. On the Overview tab, click the edit icon next to Owner and set an accountable
group or service principal.
Or run the equivalent SQL in the SQL editor or a notebook — granting least-privilege
access, revoking excess privileges, and setting an accountable owner:

```text
GRANT SELECT ON SCHEMA main.default TO `data-readers`;
REVOKE ALL PRIVILEGES ON SCHEMA main.default FROM `over-broad-group`;
ALTER SCHEMA main.default OWNER TO `data-owners`;
```

## 5.22 Ensure Private DNS Zones are Configured for Azure Databricks Private Endpoints (Manual)

Level: L2

Remediate from Azure Portal
1. Sign in to the Azure portal.
2. Go to Private endpoints, click a private endpoint connected to the
workspace (databricks_ui_api) or to the region's browser authentication
workspace (browser_authentication), and under Settings click DNS
configuration.
3. Click + Add configuration, select the
privatelink.azuredatabricks.net private DNS zone, and click Add.
4. Go to Private DNS zones, click privatelink.azuredatabricks.net,
and under DNS Management click Virtual Network Links.
5. Click + Add, select each client virtual network and, where a back-end private
endpoint exists, the workspace virtual network, that is not yet linked, and click
Create; on-premises networks are served by the forwarder in the next step.
6. For on-premises clients, configure a conditional forwarder for
azuredatabricks.net to a DNS Private Resolver inbound endpoint.
7. Repeat for each private endpoint, then run the resolution test in the Audit from
each client network.
Remediate from Azure CLI
Create the zone and link it to each client virtual network:

```text
az network private-dns zone create --resource-group <dns-resource-group> --name privatelink.azuredatabricks.net
az network private-dns link vnet create --resource-group <dns-resource-group> --zone-name privatelink.azuredatabricks.net --name <link-name> --virtual-network <client-vnet-resource-id> --registration-enabled false
```

Attach the zone to each private endpoint:

```text
az network private-endpoint dns-zone-group create --resource-group <resource-group-
name> --endpoint-name <private-endpoint-name> --name default --private-dns-zone <zone-resource-id> --zone-name databricks
```

For on-premises clients, forward azuredatabricks.net to a DNS Private Resolver
inbound endpoint.

## 5.23 Ensure Public Access to Azure Databricks Workspaces is Restricted to Approved Networks (Automated)

Level: L1

Note: If public network access is Disabled, no change is needed; otherwise these
steps need the Databricks CLI, authenticated to the workspace as a workspace admin
and, for context-based ingress, to the account as an account admin.
Remediate from Databricks CLI
Configure context-based ingress, which Databricks recommends, or workspace IP
access lists, without adding 0.0.0.0/0 or an allow rule for all IP ranges.
For context-based ingress:
1. Save the policy bound to the workspace, found with get-workspace-
network-option-rpc as in the Audit:

```text
databricks account network-policies get-network-policy-rpc <network-policy-
id> --output json > policy.json
```

2. In policy.json, set a new network_policy_id, keep the egress section,
and add a dry-run public access policy that admits only approved ranges:

```text
{
  "ingress_dry_run": {
    "public_access": {
      "restriction_mode": "RESTRICTED_ACCESS",
      "allow_rules": [
        {
          "label": "approved-networks",
          "origin": {"included_ip_ranges": {"ip_ranges": ["<approved-cidr-
1>", "<approved-cidr-2>"]}},
          "destination": {"all_destinations": true}
        }
      ]
    }
  }
}
```

3. Create the policy and bind it to the workspace:

```text
databricks account network-policies create-network-policy-rpc --json @policy.json
databricks account workspace-network-configuration update-workspace-network-option-rpc <workspace-id> --network-policy-id <new-network-policy-id>
```

4. Query the system.access.inbound_network table for DRY_RUN_DENIAL
entries and add an allow rule for each legitimate source, using partner platform or
identity rules for clients without stable addresses.
5. Move the public_access section from ingress_dry_run to ingress,
remove ingress_dry_run, and apply the file. The recommendation is met only
after this step:

```text
databricks account network-policies update-network-policy-rpc <new-network-
policy-id> --json @policy.json
```

For workspace IP access lists:
1. Create an allow list that includes the administrators' addresses and any classic
compute public egress addresses; the CLI rejects a list that would block the
caller:

```text
databricks ip-access-lists create --json '{"label": "approved-networks", "list_type": "ALLOW", "ip_addresses": ["<approved-cidr-1>", "<approved-cidr-
2>"]}'
```

2. Enable the feature:

```text
databricks workspace-conf set-status --json '{"enableIpAccessLists": "true"}'
```

## 5.24 Ensure Serverless Egress Control is Set to 'Restricted Access' for Azure Databricks Workspaces (Automated)

Level: L1

Note: These steps need the Databricks CLI authenticated to the account as an account
admin.
Remediate from Databricks CLI
1. Save the policy bound to the workspace, found with get-workspace-
network-option-rpc as in the Audit:

```text
databricks account network-policies get-network-policy-rpc <network-policy-
id> --output json > policy.json
```

2. In policy.json, set the egress section to restricted access in dry-run mode,
keeping any destinations already listed and adding each approved internet
destination:

```text
{
  "egress": {
    "network_access": {
      "restriction_mode": "RESTRICTED_ACCESS",
      "allowed_internet_destinations": [
        {"destination": "<approved-fqdn>", "internet_destination_type": "DNS_NAME"}
      ]
    },
    "policy_enforcement": {"enforcement_mode": "DRY_RUN"}
  }
}
```

3. Apply the file to the bound policy (updating default-policy changes every
workspace without an explicit binding), or, to change one workspace only, create
a policy from the file under a new network_policy_id with create-
network-policy-rpc and bind it:

```text
databricks account network-policies update-network-policy-rpc <network-
policy-id> --json @policy.json
databricks account workspace-network-configuration update-workspace-network-option-rpc <workspace-id> --network-policy-id <network-policy-id>
```

4. Query the system.access.outbound_network table for dry-run denials and
add each approved destination that is missing.
5. Set enforcement_mode to ENFORCED, apply the file again, and restart
serverless SQL warehouses, pipelines and model serving endpoints. The
recommendation is met only after this step.

## 7.1 Ensure 'Public Network Access' is 'Disabled' for Azure AI Video Indexer (Automated)

Level: L2

Complete the prerequisites in the Description before remediating.
Remediate from Azure Portal
1. Sign in to the Azure portal.
2. Navigate to the Azure AI Video Indexer account to remediate.
3. Under Settings, select Networking.
4. On the Public access screen, select Disable.
5. Select Save.
Note: The Azure CLI step targets the Microsoft.VideoIndexer/accounts API
version 2025-04-01; verify the current stable API version before running.
Remediate from Azure CLI
Run the following command to disable public network access, substituting the account's
resource ID:

```text
az resource update --ids <account-resource-id> --api-version 2025-04-01 --set properties.publicNetworkAccess=Disabled
```

## 7.2 Ensure a Private Endpoint is Used to Access Azure AI Video Indexer (Automated)

Level: L2

Remediate from Azure Portal
1. Sign in to the Azure portal.
2. Navigate to the Azure AI Video Indexer account to remediate.
3. Under Settings, select Networking.
4. Select + Create a private endpoint.
5. Select the subscription and resource group, and enter a name for the endpoint.
6. Select the virtual network and subnet.
7. Select the private DNS integration checkbox.
8. Select Add, then Review + create, then Create.
Note: The Azure CLI step creates a private endpoint against the account's account
sub-resource, whose private DNS zone is privatelink.api.videoindexer.ai.
Remediate from Azure CLI
Run the following command, substituting the account and network values:

```text
az network private-endpoint create --name <endpoint-name> --resource-group <resource-group> --vnet-name <vnet-name> --subnet <subnet-name> --private-connection-resource-id <account-resource-id> --group-id account --connection-name <connection-name>
```

## 7.3 Ensure the Storage Account Linked to Azure AI Video Indexer Uses the Trusted-Service Exception with a Managed Identity (Manual)

Level: L2

Note: If public network access on the storage account is Disabled, leave it
Disabled; the trusted-services exception applies in either state.
Remediate from Azure Portal
1. Sign in to the Azure portal.
2. Navigate to the Azure AI Video Indexer account.
3. Under Settings, select Identity and enable a system-assigned or user-
assigned managed identity.
4. Select Azure role assignments and assign the Storage Blob Data
Owner role on the linked storage account to the identity.
5. Navigate to the linked Storage account, then to Networking.
6. Under Public network access, select Enabled from selected
virtual networks and IP addresses, and add the virtual networks and IP
address ranges that other consumers need.
7. Under Exceptions, select Allow Azure services on the trusted
services list to access this storage account.
8. Select Save.
Remediate from Azure CLI
Run the following command to assign the role, substituting the identity's principal ID and
the storage account resource ID:

```text
az role assignment create --assignee <managed-identity-principal-id> --role "Storage Blob Data Owner" --scope <storage-account-resource-id>
```

Then restrict the storage account and enable the trusted-service bypass:

```text
az storage account update --name <storage-account-name> --resource-group <resource-
group> --default-action Deny --bypass AzureServices
```

## 7.4 Ensure Least-Privilege RBAC Roles are Assigned on Azure AI Video Indexer Accounts (Manual)

Level: L1

Remediate from Azure Portal
1. Sign in to the Azure portal.
2. Navigate to the Azure AI Video Indexer account.
3. Select Access control (IAM), then Role assignments.
4. For each view-only user holding an over-broad role, select + Add, then Add
role assignment.
5. Select the Video Indexer Restricted Viewer role and assign it to the
user.
6. Remove the user's Owner or Video Indexer Account Contributor
assignment.
Remediate from Azure CLI
Run the following command to assign the least-privilege role, then remove the over-
broad one, substituting the principal and account resource ID:

```text
az role assignment create --assignee <principal-id> --role "Video Indexer Restricted Viewer" --scope <account-resource-id>
```

## 7.5 Ensure Diagnostic Settings are Configured for Azure AI Video Indexer (Automated)

Level: L1

Remediate from Azure Portal
1. Sign in to the Azure portal.
2. Navigate to the Azure AI Video Indexer account.
3. Under Monitoring, select Diagnostic settings.
4. Select + Add diagnostic setting.
5. Enter a name, then select the log categories or the allLogs category group.
6. Select a destination: a Log Analytics workspace, a storage account, or an event
hub.
7. Select Save.
Remediate from Azure CLI
Run the following command to create a diagnostic setting that sends all logs to a Log
Analytics workspace, substituting the account and workspace resource IDs:

```text
az monitor diagnostic-settings create --name vi-diagnostics --resource <account-
resource-id> --workspace <log-analytics-workspace-id> --logs '[{"categoryGroup":"allLogs","enabled":true}]'
```

## 7.6 Ensure Indexed Video and Insight Retention is Minimized on Azure AI Video Indexer (Manual)

Level: L2

Note: Remediation is performed on the Video Indexer data plane; there is no Azure
Portal, Azure CLI, or Azure Policy path.
For content that does not need to be retained after indexing, set the
retentionPeriod request parameter to a value between 1 and 7 on the Upload
Video API call so the indexed video and related assets are deleted 1 to 7 days after
indexing. For content already indexed, delete it with a Delete Video request (DELETE
https://api.videoindexer.ai/{location}/Accounts/{accountId}/Vide
os/{videoId}) or a Delete Video Source File request, or delete the video from the
Video Indexer website. Deleting a video permanently removes its file, metadata, and
insights from Video Indexer.

## 7.7 Ensure Video Privacy is Set to Private Unless Public Sharing is an Explicit Business Requirement (Manual)

Level: L1

Note: Remediation is performed on the Video Indexer data plane; there is no Azure
Portal, Azure CLI, or Azure Policy path.
Set the privacy value to private for any video that does not have an approved
requirement to be public. Assign private at upload time in the Video Indexer website
upload dialog, or change the privacy setting of an already-indexed video in the website.
Newly uploaded content should default to private.

## 7.8 Ensure Face Identification, Customization, and Celebrity Recognition Comply with Limited Access Registration and Responsible-AI Restrictions (Manual)

Level: L2

Note: Remediation is a governance action, not an Azure Portal, Azure CLI, or Azure
Policy configuration.
If these features are needed and not yet approved, submit the Face Recognition intake
form (https://aka.ms/facerecognition) and wait for Microsoft to confirm eligibility before
enabling them. If the account is not eligible, does not meet the approved use cases, or
is used by or for a US police department, do not enable the features, and disable them
on any account where they are active. Establish and record the biometric-data consents
that apply to the intended use.
No automated signal exists for this control; remediation is completed through the
registration and governance steps above.

## 7.9 Ensure Private DNS Zones are Configured for Azure AI Video Indexer Private Endpoints (Manual)

Level: L2

Remediate from Azure Portal
1. Sign in to the Azure portal.
2. Go to Private endpoints, click a private endpoint connected to the Video
Indexer account, and under Settings click DNS configuration.
3. Click + Add configuration, select the
privatelink.api.videoindexer.ai private DNS zone, and click Add.
4. Go to Private DNS zones, click privatelink.api.videoindexer.ai,
and under DNS Management click Virtual Network Links.
5. Click + Add, select each client virtual network that is not yet linked, and click
Create; on-premises networks are served by the forwarder in the next step.
6. For on-premises clients, configure a conditional forwarder for
api.videoindexer.ai to a DNS Private Resolver inbound endpoint.
7. Repeat for each private endpoint, then run the resolution test in the Audit from
each client network.
Remediate from Azure CLI
Create the zone and link it to each client virtual network:

```text
az network private-dns zone create --resource-group <dns-resource-group> --name privatelink.api.videoindexer.ai
az network private-dns link vnet create --resource-group <dns-resource-group> --zone-name privatelink.api.videoindexer.ai --name <link-name> --virtual-network <client-vnet-resource-id> --registration-enabled false
```

Attach the zone to each private endpoint:

```text
az network private-endpoint dns-zone-group create --resource-group <resource-group-
name> --endpoint-name <private-endpoint-name> --name default --private-dns-zone <zone-resource-id> --zone-name videoindexer
```

For on-premises clients, forward api.videoindexer.ai to a DNS Private Resolver
inbound endpoint.

## 9.1 Ensure 'Microsoft Entra Access Management' is Enabled for Azure Health Bot (Automated)

Level: L1

Complete the prerequisites in the Description before remediating.
Remediate from Azure Portal
1. Sign in to the Azure portal as a user with the Healthcare Agent Admin role.
2. Navigate to the Azure Health Bot resource.
3. Select Access control (IAM) \> Add \> Add role assignment, assign
each user on the legacy user list an appropriate Healthcare Agent role, and
complete Review + assign.
4. Open the instance management portal and navigate to User Management.
5. Enable the Microsoft Entra Access Management feature.

## 9.2 Ensure Customer-Managed Keys are Used to Encrypt Azure Health Bot Data at Rest (Automated)

Level: L2

Complete the prerequisites in the Description before remediating.
Remediate from Azure Portal
1. Sign in to the Azure portal.
2. Navigate to the Azure Health Bot (healthcare agent service) resource.
3. Select the Encryption blade.
4. Select Customer Managed Keys, then select Select from Key Vault.
5. Select the key vault and key to use.
6. Select Save to apply the configuration.

## 9.3 Ensure a Managed Identity is Enabled on Azure Health Bot (Automated)

Level: L2

Remediate from Azure Portal
1. Sign in to the Azure portal.
2. Navigate to the Azure Health Bot (healthcare agent service) resource.
3. Select the Identity blade.
4. On the System assigned tab, set Status to On and select Save, or on the
User assigned tab, select + Add and attach an existing user-assigned
managed identity.
Remediate from Azure CLI
Run the following command to enable a system-assigned managed identity:

```text
az resource update \
  --resource-group <resource-group> \
  --name <health-bot-name> \
  --resource-type "Microsoft.HealthBot/healthBots" \
  --set identity.type="SystemAssigned"
```

## 9.4 Ensure Diagnostic Settings are Configured for Azure Health Bot (Automated)

Level: L1

Remediate from Azure Portal
1. Sign in to the Azure portal.
2. Navigate to the Azure Health Bot (healthcare agent service) resource.
3. Under Monitoring, select Diagnostic settings, then select Add
diagnostic setting.
4. Enter a name, select the available log categories (or the allLogs category
group), and select AllMetrics if metrics are required.
5. Select a destination (Log Analytics workspace, storage account, or event hub)
and provide its details.
6. Select Save.
Remediate from Azure CLI
Run the following command, supplying the destination appropriate to your environment:

```text
az monitor diagnostic-settings create \
  --name <diagnostic-setting-name> \
  --resource <health-bot-resource-id> \
  --logs '[{"categoryGroup":"allLogs","enabled":true}]' \
  --workspace <log-analytics-workspace-id>
```

## 9.5 Ensure Custom Telemetry Does Not Persist End-User Message Content Unless Required (Manual)

Level: L2

Remediate from Azure Portal
1. Sign in to the Azure portal.
2. Navigate to the Azure Health Bot (healthcare agent service) resource and
open the instance management portal.
3. Navigate to Secrets and Keys, and locate the Custom telemetry section.
4. If capturing end-user message content is not required, remove the Application
Insights instrumentation key to disable custom telemetry.
5. If custom telemetry is required, ensure the receiving Application Insights instance
is access-controlled and its retention is configured in line with the organization
data-handling requirements, and record the decision.

## 9.6 Ensure Azure Health Bot Secrets are Rotated on a Defined Schedule and Not Exposed Client-Side (Manual)

Level: L1

Remediate from Azure Portal
1. Sign in to the Azure portal.
2. Navigate to the Azure Health Bot (healthcare agent service) resource and
open the instance management portal.
3. Navigate to Secrets and Keys.
4. Regenerate the WEBCHAT_SECRET, API_JWT_SECRET, and AUTH_JWT_SECRET
values according to the defined rotation schedule.
5. Update every partner application and integration that uses a rotated secret to use
the new value, storing it as a server-side setting that is never exposed to the
client.
6. Record the rotation date to support the next scheduled rotation.

## 9.7 Ensure End User Authentication is Enabled for Azure Health Bot Webchat and Directline Channels (Manual)

Level: L2

Remediate from Azure Portal
1. Sign in to the Azure portal.
2. Navigate to the Azure Health Bot (healthcare agent service) resource and
open the instance management portal.
3. Navigate to Configuration \> Compliance \> Security.
4. Enable End user authentication.
5. Update the partner application to acquire the WEBCHAT_SECRET and
AUTH_JWT_SECRET, generate a signed JWT containing a unique, consistent
user identifier for each end user, and pass it when initiating the Webchat or
Directline session.

## 9.8 Ensure End User Consent is Required Before Interaction with Azure Health Bot (Manual)

Level: L1

Remediate from Azure Portal
1. Sign in to the Azure portal.
2. Navigate to the Azure Health Bot (healthcare agent service) resource and
open the instance management portal.
3. Confirm end user authentication is enabled; enable it first if it is not, since
consent depends on it.
4. Navigate to Configuration \> Compliance.
5. Enable the consent mechanism and provide the terms of service and privacy
policy to present to end users.

## 9.9 Ensure Conversation Log Retention is Configured for Azure Health Bot Where Required (Manual)

Level: L2

Remediate from Azure Portal
1. Sign in to the Azure portal.
2. Navigate to the Azure Health Bot (healthcare agent service) resource and
open the instance management portal as an administrator.
3. Navigate to the Conversation logs view.
4. Opt in to automatic deletion of conversation log data and set the retention period
(between one and 180 days) to the organization-defined value.
5. Record the chosen retention period and its justification.

## 9.10 Ensure Azure Health Bot Audit Trails are Reviewed on a Defined Schedule (Manual)

Level: L1

Remediate from Azure Portal
1. Establish a documented schedule and owner for reviewing the Azure Health Bot
audit trail.
2. Sign in to the Azure portal, navigate to the Azure Health Bot (healthcare
agent service) resource, and open the instance management portal.
3. Navigate to the Audit Trails page.
4. Review entries across all tracked areas for the review period, investigating any
unauthorized or unexpected change (for example, an unexpected user addition
or role change, or a configuration-key change).
5. Record the review and escalate confirmed unauthorized changes through the
incident-response process.

## 9.11 Ensure Azure Health Bot Data Connections Use an Authentication Provider Where Required (Manual)

Level: L1

Remediate from Azure Portal
1. Sign in to the Azure portal.
2. Navigate to the Azure Health Bot (healthcare agent service) resource and
open the instance management portal.
3. Navigate to Integration \> Authentication Providers and select + New
to create an OAuth 2.0 server-to-server or end-user authentication provider,
supplying the client identifier, secret or authorization and token URLs, and scope
issued by the OAuth provider.
4. Navigate to Integration \> Data connections and open each connection
that accesses personal or otherwise sensitive backend data.
5. Set the Authentication provider field to the provider created in step 3 and
save the connection.
6. Test the connection to confirm the authentication flow succeeds.

## 11.1 Ensure a User-Assigned Managed Identity is Configured for the GeoCatalog (Automated)

Level: L1

Remediate from Azure Portal
1. Navigate to Managed Identities and click Create to create a user-assigned
managed identity, if one does not already exist.
2. Navigate to GeoCatalogs and select the GeoCatalog resource to remediate.
3. Under Security, select Identity.
4. Select the User assigned tab, then click Add.
5. Select the user-assigned managed identity to associate, then click Add.
Remediate from Azure CLI
Create a user-assigned managed identity, if one does not already exist:

```text
az identity create --name <identity-name> --resource-group <resource-group>
```

Associate the managed identity with the GeoCatalog resource:

```text
az resource update --ids <geocatalog-resource-id> --set identity.type="UserAssigned" --set identity.userAssignedIdentities."<user-assigned-
identity-resource-id>"={}
```

Note: After associating the identity, grant it the Storage Blob Data Reader role on
each source storage account so the GeoCatalog can read data for ingestion.

## 11.2 Ensure GeoCatalog Blob Storage Ingestion Sources Use a Managed Identity Rather than a Shared Access Signature (Manual)

Level: L2

Remediate from Azure Portal
1. Create a user-assigned managed identity and grant it the Storage Blob Data
Reader role on the source storage container, if one is not already in place.
2. Associate the managed identity with the GeoCatalog resource under
Security \> Identity.
3. Open the GeoCatalog web interface, select the Settings tab, and click Create
ingestion source.
4. Select managed identity, enter the full Blob container URL, select the
managed identity with read access, then click Create.
5. Delete the Shared Access Signature ingestion source that the new managed-
identity source replaces.
Note: Retain a Shared Access Signature source only where the source storage account
is in a different Microsoft Entra tenant; scope such tokens to Read on the specific
container, with the shortest practical expiry.

## 11.3 Ensure Diagnostic Settings are Configured to Capture Audit and Ingestion Logs for the GeoCatalog (Automated)

Level: L1

Remediate from Azure Portal
1. Navigate to GeoCatalogs and select the GeoCatalog resource to remediate.
2. Under Monitoring, select Diagnostic settings, then click Add
diagnostic setting.
3. Enter a name, then select both Audit Logs and Ingestion Logs under
Logs.
4. Select a destination, such as Send to Log Analytics workspace, and
choose the workspace.
5. Click Save.
Remediate from Azure CLI
Create a diagnostic setting that sends both log categories to a Log Analytics workspace,
substituting the resource and workspace IDs:

```text
az monitor diagnostic-settings create --name geocatalog-logs --resource <geocatalog-resource-id> --workspace <log-analytics-workspace-id> --logs '[{"category":"Audit","enabled":true},{"category":"Ingestion","enabled":true}]'
```

## 11.4 Ensure GeoCatalog RBAC Role Assignments Follow Least Privilege (Manual)

Level: L1

Remediate from Azure Portal
1. Navigate to GeoCatalogs and select the GeoCatalog resource to remediate.
2. Select Access control (IAM), then select Role assignments.
3. Select the over-privileged assignment and click Remove.
4. Click Add \> Add role assignment, select the least-privilege role the identity
requires, and assign it to the identity.
Remediate from Azure CLI
Remove an over-privileged assignment, substituting the identity, role, and scope:

```text
az role assignment delete --assignee <assignee-object-id> --role "GeoCatalog Administrator" --scope <geocatalog-resource-id>
```

Grant the least-privilege role the identity requires:

```text
az role assignment create --assignee <assignee-object-id> --role "GeoCatalog Reader" --scope <geocatalog-resource-id>
```

## 11.5 Ensure Cross-Tenant Partner Application Access to the GeoCatalog is Explicitly Authorized and Scoped to Least Privilege (Manual)

Level: L2

Remediate from Azure Portal
1. Navigate to GeoCatalogs and select the GeoCatalog resource to remediate.
2. Select Access control (IAM), then select Role assignments.
3. Select any unauthorized or stale partner assignment and click Remove.
4. For a partner that only needs read access, remove the GeoCatalog
Administrator assignment and add a GeoCatalog Reader assignment for
that service principal.
Remediate from Azure CLI
Revoke an unauthorized or over-privileged partner assignment, substituting the service
principal and scope:

```text
az role assignment delete --assignee <partner-service-principal-id> --role "GeoCatalog Administrator" --scope <geocatalog-resource-id>
```

Where read-only sharing is sufficient, grant the reader role instead:

```text
az role assignment create --assignee <partner-service-principal-id> --role "GeoCatalog Reader" --scope <geocatalog-resource-id>
```

Note: To remove a partner's access across all catalogs in the tenant, delete its service
principal; this removes every role assignment and consent grant for that application.

## 12.1 Ensure the Azure SRE Agent Managed Identity Uses the 'Reader' Permission Level Unless Direct Autonomous Remediation Is Required (Manual)

Level: L1

Remediate from Azure Portal
1. When creating the agent, select the Reader permission level unless direct write
access is required.
2. For an existing Privileged agent, in the Azure portal navigate to each
managed resource group and open its Access control (IAM) page.
3. Click Role assignments and locate the assignments granted to the agent's
managed identity.
4. Select each resource-type contributor assignment that is not backed by a
documented need and click Remove.
5. Repeat for each managed resource group.
Remediate from Azure CLI
Remove an unneeded contributor role assignment from the managed identity:

```text
az role assignment delete \
  --assignee <agent-managed-identity-principal-id> \
  --role "<contributor-role-name>" \
  --scope /subscriptions/<subscription-id>/resourceGroups/<resource-group-name>
```

Repeat for each contributor assignment that lacks a documented operational
requirement.

## 12.2 Ensure Managed Resource Groups Assigned to Azure SRE Agent Are Explicitly and Minimally Scoped (Manual)

Level: L1

Remediate from Azure Portal
1. In the agent portal, navigate to the Azure SRE Agent and select Settings \>
Managed resources.
2. Identify each assigned resource group that lacks a documented operational
need.
3. Remove the unneeded resource group from the agent's scope. This revokes the
managed identity's access to it.
4. If broad read access was granted at the subscription level without a validated
need, remove the subscription-level Reader assignment from the managed
identity on the subscription's Access control (IAM) page.
5. Assign Reader only on the specific required resource groups.
Remediate from Azure CLI
Remove an over-broad or unneeded role assignment from the managed identity:

```text
az role assignment delete \
  --assignee <agent-managed-identity-principal-id> \
  --scope /subscriptions/<subscription-id>
```

Then grant Reader, or the required role, only at the intended resource-group scope:

```text
az role assignment create \
  --assignee <agent-managed-identity-principal-id> \
  --role Reader \
  --scope /subscriptions/<subscription-id>/resourceGroups/<resource-group-name>
```

## 12.3 Ensure Azure SRE Agent Response Plans and Scheduled Tasks Affecting Production Use 'Review' Run Mode (Manual)

Level: L1

Remediate from Azure Portal
1. In the agent portal, navigate to the Azure SRE Agent, then to Settings \>
Basics.
2. If the agent's managed resources include production or critical resources, check
the global run mode. A global run mode of Review or ReadOnly needs no
change.
3. If the global run mode is Autonomous, note that Microsoft's documentation does
not describe changing it after the agent is created. Set Review on every
response plan and scheduled task in the following steps, because a plan or task
level takes precedence over the global run mode. Treat the agent's Azure Policy
result as an exception until the agent is recreated with Review or ReadOnly.
4. Navigate to Incidents \> Triggers & response plans, then click the plan
ID link of a response plan that can match incidents on production or critical
services.
5. Set the Agent autonomy level to Review and click Save.
6. Navigate to Automation, apply the Scheduled tasks type filter, then open
the row menu of a scheduled task that can act on production or critical resources
and click Edit.
7. Set the Agent autonomy level to Review and click Save.
8. Repeat for each response plan and scheduled task that can act on production or
critical resources.

## 12.4 Ensure Global Tool Access Policies Deny Destructive Command Patterns (Manual)

Level: L1

Remediate from Azure Portal
1. In the agent portal, navigate to the Azure SRE Agent and select Settings \>
Permissions.
2. Add global deny rules that match destructive command patterns, including
resource-deletion commands.
3. For example, add bash(az * delete *) and
RunKubectlWriteCommand(kubectl delete *) to the global deny list.
4. Save the global tool access policy.
5. Confirm the rules appear in the global deny list after saving.

## 12.5 Ensure the 'SRE Agent Administrator' Role Is Restricted to a Minimal, Named Set of Users (Manual)

Level: L1

Remediate from Azure Portal
1. In the Azure portal, navigate to the Azure SRE Agent resource.
2. Select Access control (IAM), then click Role assignments.
3. Filter for the SRE Agent Administrator role and locate any assignment that
lacks a documented need.
4. Select the assignment and click Remove.
5. Where the user still requires access, assign SRE Agent Standard User or
SRE Agent Reader instead.
Remediate from Azure CLI
Remove an unneeded SRE Agent Administrator assignment:

```text
az role assignment delete \
  --assignee <user-principal-name-or-object-id> \
  --role "SRE Agent Administrator" \
  --scope <agent-resource-id>
```

Where the user still requires access, assign a lower-privilege role:

```text
az role assignment create \
  --assignee <user-principal-name-or-object-id> \
  --role "SRE Agent Standard User" \
  --scope <agent-resource-id>
```

## 13.1 Ensure Content Safety Is Integrated for Phi Models Deployed via Managed Compute (Manual)

Level: L1

Remediate from Azure Portal
1. Provision an Azure AI Content Safety resource, or use the Content Safety
capability available in the Microsoft Foundry portal.
2. Integrate content screening into the inference pipeline for the Phi managed online
endpoint using one of the supported approaches:
• In prompt flow, add the Content Safety (Text) tool to pass prompts and
model responses to Azure AI Content Safety for screening.
• In a custom application, call the Azure AI Content Safety service APIs to
screen prompts before they reach the model and completions before they
are returned to the user.
3. Configure the screening to block content at a severity threshold appropriate to
the workload, and handle blocked content by rejecting the request rather than
returning it.
4. Repeat for each managed online endpoint that serves a Phi model.
