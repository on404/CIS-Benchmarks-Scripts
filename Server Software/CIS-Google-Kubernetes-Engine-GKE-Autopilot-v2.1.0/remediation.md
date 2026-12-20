# Remediation steps - CIS Google Kubernetes Engine (GKE) Autopilot Benchmark v2.1.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 4.1.1 Ensure the cluster-admin ClusterRole is only used when required (Manual)

Level: L1

For each unnecessary cluster-admin binding, replace broad access with a least
privilege Role or ClusterRole that grants only the required API groups, resources, and
verbs. Bind the replacement role to the approved user, group, IAM service account, or
Kubernetes ServiceAccount first, validate access, and then remove the unnecessary
cluster-admin binding.
Identify all ClusterRoleBinding and RoleBinding objects that assign the
cluster-admin ClusterRole, including both cluster wide and namespace level
bindings.
Review each bound user, group, IAM service account, or Kubernetes
ServiceAccount to confirm whether full administrative access is still required and
documented.
Replace cluster-admin access where possible with a least privilege Role or
ClusterRole that grants only the required API groups, resources, and verbs.
Bind and validate the replacement permissions before removing the existing
cluster-admin binding to avoid disrupting administrative, platform, or
automation workflows.
Remove only confirmed unnecessary bindings, and avoid modifying RBAC
resources with the system: prefix unless explicitly required and validated
because they support cluster functionality.
If the subject still has excessive access after the binding is removed, review other
RBAC bindings and IAM grants. GKE can authorize Kubernetes API actions
through either RBAC or IAM.

## 4.1.2 Ensure access to Secrets is minimized and granted only where required (Manual)

Level: L1

Remediate Secret access by replacing broad or unnecessary RBAC permissions with
narrowly defined access that supports only the required workload, user, or operational
function. The remediation process should focus on reducing get, list, and watch
permissions on the core API secrets resource, especially where access is inherited
through broad roles, wildcard rules, shared service accounts, or default service
accounts. Changes should be validated before removal to avoid disrupting applications,
controllers, operators, or required platform services.
Remove unnecessary Secret access by updating or replacing RBAC roles that
grant get, list, or watch on secrets, especially where the access is inherited
through wildcard resources or wildcard verbs.
Replace broad Secret permissions with least privilege Roles or ClusterRoles
that grant only the required API group, resource, and verb. Avoid list and watch
when a subject only needs to read a specific Secret. For get access to specific
Secrets, use resourceNames to restrict the rule to the approved Secret names.
Bind Secret access only to approved users, groups, or dedicated Kubernetes
ServiceAccounts. Avoid binding Secret access to the default service account
because Pods that do not explicitly specify a service account can inherit that
access.
Remove unnecessary Secret management and IAM permissions. Restrict who
can create workloads in namespaces containing sensitive Secrets, because
removing direct Secret read access does not prevent access through newly
created Pods.
Move sensitive external credentials out of Kubernetes Secrets and use Secret
Manager with Workload Identity Federation for GKE where the workload needs
access to Google Cloud secrets or APIs.
Validate application, controller, operator, and platform workflows before removing
access, and avoid modifying required system: RBAC resources because they
support normal cluster functionality.

## 4.1.3 Minimize wildcard use in Roles and ClusterRoles (Manual)

Level: L1

Replace wildcard permissions with explicit RBAC rules that define only the required API
groups, resources, and verbs. Remediation should focus on preserving required access
while removing broad * grants that could expand privileges as APIs, resources, or CRDs
are added. Validate affected users, workloads, controllers, and automation before
removing wildcard access. For GKE Autopilot clusters, remediation remains focused on
Kubernetes RBAC objects, including Roles, ClusterRoles, RoleBindings, and
ClusterRoleBindings.
Replace verbs: ["*"] with only the required actions, such as get, list,
watch, create, update, patch, or delete.
Replace resources: ["*"] with only the required Kubernetes resources or
custom resources.
Replace apiGroups: ["*"] with the specific API groups required by the
subject’s function.
Review related RoleBinding and ClusterRoleBinding objects to confirm
the revised role is assigned only to approved users, groups, or Kubernetes
service accounts.
For built in roles such as cluster-admin, replace unnecessary bindings with
bindings to narrower custom roles instead of changing the built in role. Preserve
required GKE system roles even when their names do not start with system:.
Avoid modifying required system: RBAC resources unless explicitly required
and tested.
Where centralized enforcement is required, use Policy Controller with
K8sProhibitRoleWildcardAccess to audit or enforce restrictions on wildcard
access in Roles and ClusterRoles. Configure documented exemptions for required
system roles before enforcement.

## 4.1.4 Ensure that default service accounts are not actively used (Automated)

Level: L1

Each workload that requires Kubernetes API access should have its own service
account with narrowly defined permissions. Workloads that do not need Kubernetes API
access should disable automatic token mounting to reduce unnecessary credential
exposure. For Google Cloud API access, use Workload Identity Federation for GKE
instead of relying on static credentials in Pods.
Create dedicated Kubernetes service accounts for workloads that require
Kubernetes API access
Update workload manifests to specify serviceAccountName instead of relying
on the namespace default service account
Remove RoleBinding and ClusterRoleBinding assignments from the
default service account that are not needed
Set automountServiceAccountToken=false for Pods that do not need to
communicate with the Kubernetes API server
Configure the namespace default service account with
automountServiceAccountToken: false and validate affected workloads

## 4.1.5 Ensure service account tokens are mounted only when Pods require Kubernetes API access (Manual)

Level: L1

Remediate by disabling service account token mounting and assigning API access only
to workloads that require it. Pods that do not need to communicate with the Kubernetes
API server should set automountServiceAccountToken=false, and workloads
that do need API access should use a dedicated Kubernetes service account with
narrowly assigned RBAC permissions. In addition, avoiding the default service account
and using separate Kubernetes service accounts per workload is recommended.
Set automountServiceAccountToken=false in Pod or workload
specifications that do not require Kubernetes API access.
Create dedicated Kubernetes service accounts for workloads that require API
access instead of relying on the namespace default service account.
Grant only the required RBAC permissions to those service accounts through
least privilege Roles, ClusterRoles, RoleBindings, or
ClusterRoleBindings.
Set automountServiceAccountToken=false on service accounts where
token mounting should be disabled by default.
Remove unnecessary explicit token mounts and recreate affected Pods through
their workload controllers. Changing a service account setting does not remove
tokens already mounted in existing Pods.

## 4.1.6 Avoid granting cluster admin level access through the system:masters group (Automated)

Level: L1

Remediate custom system:masters usage by replacing it with explicit, auditable
RBAC assignments. Do not remove the default cluster-admin ClusterRoleBinding to
system:masters, because it supports Kubernetes system functionality. Instead, remove
custom paths that add users, groups, service accounts, or client certificates to
system:masters, and grant required access through least privilege Roles,
ClusterRoles, RoleBindings, or ClusterRoleBindings.
Remove any custom RoleBinding or ClusterRoleBinding that references
system:masters, after confirming it is not a required system binding.
Remove system:masters from identity provider mappings, certificate subject
groups, or other external authentication sources used for cluster access.
Replace required administrative access with explicit RBAC bindings to cluster-
admin only where full cluster access is justified.
For most users, groups, service accounts, and automation, create narrower roles
that define only the required API groups, resources, and verbs.

## 4.1.7 Limit use of the Bind, Impersonate and Escalate permissions in the Kubernetes cluster (Manual)

Level: L1

Replace bind, escalate, and impersonate access with narrowly defined RBAC
permissions that support only the approved administrative, platform, or automation
function. Remove these verbs from general user, workload, and service account roles
unless there is a valid requirement. Review changes before removal to avoid disrupting
controllers, operators, CI/CD workflows, or access review processes.
Remove bind, escalate, and impersonate from Roles and ClusterRoles
where they are not explicitly required. Where verbs: ["*"] grants this access,
replace it with the specific required verbs.
Replace broad access with least privilege rules that define the exact API groups,
resources, verbs, and namespace scope required.
Avoid granting RBAC modification permissions such as bind, escalate,
create, update, or patch on rbac.authorization.k8s.io resources to
service accounts unless specifically justified.
Move required elevated access to tightly controlled administrative or platform
identities, not workload or default service accounts.
Validate impacted workflows and avoid modifying required system: RBAC
resources unless the change is explicitly required and tested.

## 4.1.8 Avoid binding RBAC roles to unauthenticated users and groups (Automated)

Level: L2

Remediate any non-default RoleBinding or ClusterRoleBinding returned by the
audit by removing unauthenticated access and replacing it with authenticated, least
privilege RBAC access. Bindings to system:anonymous or
system:unauthenticated should not be used for normal cluster operations because
they can grant Kubernetes API permissions to unauthenticated requests.
Review each returned binding and identify the referenced Role or
ClusterRole, including the API groups, resources, and verbs granted.
Delete unnecessary non-default bindings to system:anonymous or
system:unauthenticated after confirming they are not required for cluster
operation.

```text
kubectl delete clusterrolebinding <clusterrolebinding-name>
kubectl delete rolebinding <rolebinding-name> -n $NAMESPACE
```

Replace any required access with authenticated users, groups, or dedicated
Kubernetes service accounts using least privilege Role or ClusterRole
permissions.
Do not replace unauthenticated access with broad roles, wildcard permissions,
Secret access, or namespace wide permissions unless explicitly required and
documented.

## 4.1.9 Avoid binding RBAC roles to all authenticated users (Automated)

Level: L1

Remove any non-default binding to system:authenticate identified in the audit and
replace it with explicit, least privilege access for specific authenticated subjects. Do not
remove the expected default ClusterRoleBindings system:basic-user,
system:discovery, or system:public-info-viewer. RBAC permissions should
be granted through defined users, groups, or service accounts rather than the broad
system:authenticated group.
Review each non-default RoleBinding or ClusterRoleBinding returned by
the audit and identify the referenced Role or ClusterRole.
Determine the specific API groups, resources, verbs, and namespace scope
required for the affected users, tools, or automation.
Create or update a least privilege Role or ClusterRole that grants only the
required access.
Bind the replacement role to a specific user, Google Group, IAM service account,
or Kubernetes service account.
Delete the unsafe non-default binding to system:authenticated only after
replacement access is validated.

```text
kubectl delete clusterrolebinding <clusterrolebinding-name>
kubectl delete rolebinding <rolebinding-name> -n $NAMESPACE
```

## 4.3.1 Use NetworkPolicy with built in GKE Dataplane V2 enforcement (Manual)

Level: L2

For GKE Autopilot clusters, no remediation is required to enable NetworkPolicy
enforcement because GKE Dataplane V2 is enabled by default and Kubernetes
NetworkPolicy enforcement is built in. Remediation should focus on creating and
maintaining NetworkPolicy resources that define the intended ingress and egress
traffic rules for workloads.
Apply NetworkPolicy resources in the required namespaces to define explicit
allowed traffic paths for approved workload communication.
Use default deny policies where appropriate, followed by explicit allow policies for
required ingress and egress traffic.
Validate application connectivity after applying NetworkPolicy resources,
including confirming that prohibited connections are blocked..

## 4.4.1 Use Secret Manager for external workload secret storage (Manual)

Level: L2

Move externally managed workload secrets to Secret Manager and update GKE
workloads to access them through Workload Identity Federation for GKE. Prefer direct
Secret Manager API access through Google Cloud client libraries where the application
supports it. For applications that require file based secret access, enable the Secret
Manager add-on and mount secrets into Pods using SecretProviderClass and CSI
volumes.
Configure applications to use Workload Identity Federation for GKE for Secret
Manager access.
Use dedicated Kubernetes ServiceAccounts for workloads that need Secret
Manager access.
Grant least privilege Secret Manager IAM permissions only to the required
workload identities.
Enable the Secret Manager add-on when workloads need secrets mounted as
files.
Migrate sensitive values out of Kubernetes Secrets where practical, then remove
unused in-cluster Secret objects.
Secret Manager provides centralized secret management features such as fine grained
access control, rotation schedules and notifications, lifecycle management, and audit
logs. Rotation schedules require a separate workflow to update credentials and create
new secret versions. The add-on rotation feature refreshes mounted files from Secret
Manager rather than generating new credentials.

## 4.5.1 Enforce image provenance using Binary Authorization for GKE (Manual)

Level: L2

Enable Binary Authorization enforcement for the GKE Autopilot cluster and configure the
policy to block unapproved images at deploy time. Use attestation based requirements
aligned to the build, security scan, and release approval process. Validate the policy in
dry run or a lower environment before enforcing broadly in production.

## 4.6.1 Use namespaces to separate workload administration and resource governance (Manual)

Level: L1

Create dedicated namespaces for GKE Autopilot workloads based on application,
environment, or tenant boundaries. Move production workloads out of the default
namespace and apply consistent namespace level governance so administration,
access, and resource controls are easier to manage.
Create a dedicated namespace before deploying new application resources.
Move production workloads out of the default namespace where applicable.
Apply namespace labels for owner, application, environment, tenant, and cost
allocation.
Configure least privilege RBAC using namespace level Roles and RoleBindings
where possible.
Apply ResourceQuotas, NetworkPolicies, and Pod Security labels based
on workload risk and governance requirements.
Review namespaces, owners, workload placement, and access bindings to confirm that
the namespace model still matches current application and environment boundaries.

## 4.6.2 Rely on Autopilot RuntimeDefault seccomp; custom profiles are unsupported (Manual)

Level: L2

For GKE Autopilot workloads, remove unsupported custom Localhost seccomp profile
settings and rely on the automatically applied RuntimeDefault profile. Do not attempt
to install or manage custom seccomp profiles on Autopilot nodes because GKE
manages the node environment.
If a workload specifies Unconfined, validate and document the requirement, then
remove the override where possible so the workload uses the Autopilot default seccomp
protection. For GKE Sandbox workloads, treat the sandbox as the security boundary
because seccomp rules specified in the Pod manifest are ignored.

## 4.6.3 Require hardened security contexts for all workload Pods and containers (Manual)

Level: L2

Update workload manifests, Helm charts, overlays, or GitOps sources so hardened
security contexts are defined before deployment. Apply settings at the Pod level where
supported and when they apply to all containers, and use container level settings where
a specific container requires a different configuration. The
allowPrivilegeEscalation, privileged, and capabilities fields must be configured
at the container level.
Set workloads to run as non root where compatible.
Set allowPrivilegeEscalation=false for workload containers.
Set privileged=false and remove host level access unless explicitly
required.
Drop unnecessary Linux capabilities, and use drop: ["ALL"] where the
application supports it.
Set seccompProfile.type=RuntimeDefault where seccomp is explicitly
defined, and remove unsupported custom Localhost seccomp profiles from GKE
Autopilot workloads.
Redeploy the workload and validate application behavior in a lower environment before
broad rollout. Use admission controls such as Pod Security Admission or Policy
Controller to prevent future workloads from being admitted without the required security
context settings.

## 4.6.4 Avoid deploying workloads in the default namespace (Manual)

Level: L2

Create dedicated namespaces for GKE Autopilot workloads based on application,
environment, or tenant boundaries, then migrate application resources out of the
default namespace. Make updates so all workload resources explicitly specify the
new target namespace. Before migration, apply appropriate namespace level
governance, including RBAC, ResourceQuotas, NetworkPolicies, Pod Security labels,
and ownership labels.

## 5.1.1 Enable Artifact Analysis scanning for Artifact Registry container images (Automated)

Level: L2

Enable Artifact Analysis automatic vulnerability scanning for container images stored in
Artifact Registry and used by GKE Autopilot workloads. Enabling the Container
Scanning API activates automatic scanning for images pushed to standard and remote
Docker repositories in Artifact Registry, and it also enables the Container Analysis API
for vulnerability metadata storage and retrieval.
Enable the required project APIs:

```text
gcloud services enable artifactregistry.googleapis.com containerscanning.googleapis.com \
  --project=$PROJECT_ID
```

If scanning was disabled on a specific Artifact Registry repository, update the repository
to allow vulnerability scanning:

```text
gcloud artifacts repositories update $REPOSITORY \
  --project=$PROJECT_ID \
  --location=$LOCATION \
  --allow-vulnerability-scanning
```

Note: Repeat the repository update command for each Docker repository that stores
images deployed to GKE Autopilot workloads. Repository level scanning controls are
supported in Artifact Registry, and --allow-vulnerability-scanning permits
automatic vulnerability scanning for the repository.

## 5.1.2 Grant least privilege IAM access to Artifact Registry repositories (Manual)

Level: L2

Apply least privilege IAM access to Artifact Registry Docker repositories that store
images deployed to GKE Autopilot clusters. Repository access should be limited to
approved users, groups, service accounts, CI/CD identities, and GKE node service
accounts based on their required function. Use repository level IAM where access
should differ by application, team, environment, or repository, and avoid broad project
level grants unless the same access is intentionally required across all repositories.
Grant GKE node service accounts read only access to the specific Artifact
Registry repositories they need to pull workload images from by assigning
roles/artifactregistry.reader at the repository level.
Grant CI/CD publishing identities access only to repositories where they need to
publish images by assigning roles/artifactregistry.writer at the
repository level.
Remove excessive repository level access from unauthorized users, groups,
service accounts, or public principals, including unnecessary
roles/artifactregistry.admin,
roles/artifactregistry.repoAdmin,
roles/artifactregistry.writer, or public
roles/artifactregistry.reader grants.
Remove unnecessary project level Artifact Registry roles or broad basic roles
such as Owner, Editor, and Viewer when repository level access is sufficient for
the user, group, service account, or automation identity. For unnecessary grants
inherited from a folder or organization, update the policy where the grant
originates after assessing its impact on other resources.
Confirm that GKE node service accounts can still pull approved images and that CI/CD
identities can only publish to the repositories they are authorized to manage.

## 5.1.3 Enforce Binary Authorization for trusted GKE container image deployments (Automated)

Level: L2

Enable Binary Authorization enforcement on the GKE Autopilot cluster when the audit
shows that the cluster is not using an enforcing evaluation mode. Use
PROJECT_SINGLETON_POLICY_ENFORCE to enforce the project Binary Authorization
policy. If the cluster also uses continuous validation with policy bindings, use
POLICY_BINDINGS_AND_PROJECT_SINGLETON_POLICY_ENFORCE instead.
Monitoring only modes should not be used as the remediation target for this control.

```text
gcloud container clusters update $CLUSTER_NAME \
  --location=$LOCATION \
  --project=$PROJECT_ID \
  --binauthz-evaluation-mode=PROJECT_SINGLETON_POLICY_ENFORCE
```

Export the current Binary Authorization policy to a local YAML file. The trusted image
deployment rules are edited in this policy file, not directly in the GKE cluster
configuration.

```text
gcloud container binauthz policy export \
  --project=$PROJECT_ID > policy.yaml
```

Edit policy.yaml and update the defaultAdmissionRule or the applicable rule
under clusterAdmissionRules so that trusted image controls are enforced.
For signed approval based enforcement, set evaluationMode to
REQUIRE_ATTESTATION set enforcementMode to
ENFORCED_BLOCK_AND_AUDIT_LOG, and set requireAttestationsBy to
the approved attestor resource.

```text
defaultAdmissionRule:
  evaluationMode: REQUIRE_ATTESTATION
  enforcementMode: ENFORCED_BLOCK_AND_AUDIT_LOG
  requireAttestationsBy:
  - projects/$PROJECT_ID/attestors/$ATTESTOR_NAME
globalPolicyEvaluationMode: ENABLE
```

Note: In the above statement, replace $PROJECT_ID and $ATTESTOR_NAME in the
YAML file with actual values before importing. The import command does not expand
shell variables inside the file.
Import the updated Binary Authorization policy after review and approval.

```text
gcloud container binauthz policy import policy.yaml \
  --project=$PROJECT_ID
```

After remediation, test deployment behavior with both an approved image and an
unapproved image. Approved images should be admitted, while images that do not
meet the Binary Authorization policy should be blocked and logged.

## 5.2.1 Use a custom least privilege node service account for GKE Autopilot (Automated)

Level: L2

For new GKE Autopilot clusters, create a custom IAM service account for nodes and
grant only the permissions required for GKE node operation. At minimum, grant
roles/container.defaultNodeServiceAccount on the project.
Note: Set $NODE_SERVICE_ACCOUNT to the full service account email,
$NODE_SERVICE_ACCOUNT_NAME@$PROJECT_ID.iam.gserviceaccount.com.

```text
gcloud iam service-accounts create $NODE_SERVICE_ACCOUNT_NAME \
  --project $PROJECT_ID
gcloud projects add-iam-policy-binding $PROJECT_ID \
  --member=serviceAccount:$NODE_SERVICE_ACCOUNT \
  --role=roles/container.defaultNodeServiceAccount
```

Create the Autopilot cluster with the custom node service account.

```text
gcloud container clusters create-auto $CLUSTER_NAME \
  --location $LOCATION \
  --project $PROJECT_ID \
  --service-account=$NODE_SERVICE_ACCOUNT
```

If the existing Autopilot cluster was created with the Compute Engine default service
account or another node service account that must be replaced, create a replacement
Autopilot cluster with the correct custom service account and migrate workloads. The
node service account for an existing Autopilot cluster cannot be changed after cluster
creation. If the existing custom service account only has unnecessary IAM permissions,
remove those permissions after validating required access. This does not require
replacing the cluster.

## 5.3.1 Enable application-layer Secrets encryption with Cloud KMS keys (Automated)

Level: L2

Enable application layer encryption on the GKE Autopilot cluster when the audit shows
that databaseEncryption.state is not ALL_OBJECTS_ENCRYPTION_ENABLED or
ENCRYPTED, databaseEncryption.currentState is not
CURRENT_STATE_ALL_OBJECTS_ENCRYPTION_ENABLED or
CURRENT_STATE_ENCRYPTED, or databaseEncryption.keyName does not
reference the approved Cloud KMS CryptoKey. If an update is already pending, wait for
it to complete before making another change. Before enabling encryption, grant the
Kubernetes Engine Service Agent permission to use the Cloud KMS key. The service
agent needs the Cloud KMS CryptoKey Encrypter/Decrypter role so GKE can encrypt
and decrypt Kubernetes Secret data in the cluster state database.
Define the approved Cloud KMS key resource:
Use a key in the same region as the Autopilot cluster, the global Cloud KMS location is
not supported. $PROJECT_NUMBER must be the cluster project's number even if the key
is in another project.

```text
KMS_KEY=projects/$KMS_PROJECT_ID/locations/$KMS_LOCATION/keyRings/$KMS_KEYRING/cryptoKeys/$KMS_KEY_NAME
```

Grant the Kubernetes Engine Service Agent access to use the key:

```text
gcloud kms keys add-iam-policy-binding $KMS_KEY \
  --member serviceAccount:service-$PROJECT_NUMBER@container-engine-robot.iam.gserviceaccount.com \
  --role roles/cloudkms.cryptoKeyEncrypterDecrypter
```

Enable application layer Secrets encryption on the GKE Autopilot cluster:

```text
gcloud container clusters update $CLUSTER_NAME \
  --location $LOCATION \
  --project $PROJECT_ID \
  --database-encryption-key $KMS_KEY
```

After the update completes, rerun the audit command:

```text
gcloud container clusters describe $CLUSTER_NAME \
  --location=$LOCATION \
  --project=$PROJECT_ID \
  --format='json(databaseEncryption)'
```

Expected values:

```text
{
  "databaseEncryption": {
    "currentState": "CURRENT_STATE_ALL_OBJECTS_ENCRYPTION_ENABLED",
    "keyName": "projects/$KMS_PROJECT_ID/locations/$KMS_LOCATION/keyRings/$KMS_KEYRING/cryptoKeys/$KMS_KEY_NAME",
    "state": "ALL_OBJECTS_ENCRYPTION_ENABLED"
  }
}
```

ALL_OBJECTS_ENCRYPTION_ENABLED indicates encryption of all Kubernetes API
objects. ENCRYPTED with CURRENT_STATE_ENCRYPTED indicates encryption of
Secrets only. Both satisfy this Secrets encryption control. The key finding is that
encryption is enabled and databaseEncryption.keyName references the approved
Cloud KMS CryptoKey. Updating an existing cluster can restart the control plane and re-
encrypt existing data, so apply the change during an approved maintenance window.

## 5.4.1 Enable VPC Flow Logs and Intranode Visibility (Automated)

Level: L1

Autopilot enables intranode visibility by default. Enable intranode visibility on the GKE
Autopilot cluster only if investigation confirms it is disabled. Enabling intranode visibility
makes Pod to Pod traffic on the same node visible to the VPC network path so it can be
captured by VPC Flow Logs and other VPC features. Plan the change during an
approved maintenance window because enabling intranode visibility on an existing
cluster can restart components in the control plane and worker nodes.

```text
gcloud container clusters update $CLUSTER_NAME \
  --location $LOCATION \
  --project $PROJECT_ID \
  --enable-intra-node-visibility
```

After intranode visibility is enabled, review the subnet used by the GKE Autopilot cluster
and confirm that VPC Flow Logs are enabled for that subnet. VPC Flow Logs can be
configured for the subnet directly or through an applicable network or organization
configuration, while intranode visibility is configured at the cluster level, so both settings
must be in place for network flow visibility.
If VPC Flow Logs are not enabled for the subnet used by the GKE Autopilot
cluster, enable flow logging on that subnet.
Configure VPC Flow Logs settings such as aggregation interval, sampling,
metadata inclusion, and log filters based on security monitoring, troubleshooting
and retention.
Rerun the audit check and confirm that intranode visibility returns true and that
the GKE subnet has an effective VPC Flow Logs configuration.

## 5.4.2 Restrict GKE control plane access with authorized networks (Automated)

Level: L2

For clusters with IP based endpoints enabled, enable control plane authorized networks
when the audit shows that the authorized networks configuration is missing, does not
show authorized networks as enabled, or includes broad ranges such as 0.0.0.0/0.
Authorized networks should include only trusted administrative, bastion, VPN, CI/CD, or
automation source ranges that require access to the GKE Autopilot control plane IP
endpoint, and use authorized networks when IP based control plane endpoints are
enabled.

```text
gcloud container clusters update $CLUSTER_NAME \
  --location $LOCATION \
  --project $PROJECT_ID \
  --enable-master-authorized-networks \
  --master-authorized-networks <authorized-cidrs>
```

If broad access from Google Cloud external IP addresses is not explicitly approved,
disable that access so external IP addresses from Google Cloud are not automatically
allowed to reach the control plane.

```text
gcloud container clusters update $CLUSTER_NAME \
  --location $LOCATION \
  --project $PROJECT_ID \
  --no-enable-google-cloud-access
```

If the cluster uses the control plane internal endpoint and the same CIDR restrictions
should apply to private endpoint access, enable authorized network enforcement on the
private endpoint.

```text
gcloud container clusters update $CLUSTER_NAME \
  --location $LOCATION \
  --project $PROJECT_ID \
  --enable-authorized-networks-on-private-endpoint
```

Note: Rerun the audit command and confirm that the returned configuration shows
authorized networks enabled, cidrBlocks contains only approved trusted source
ranges, and gcpPublicCidrsAccessEnabled is false unless explicitly approved.
Confirm privateEndpointEnforcementEnabled is true when internal endpoint
restrictions are required.

## 5.4.3 Use DNS based access or private GKE control plane endpoints (Automated)

Level: L2

Remediate existing GKE clusters by updating the control plane access configuration.
Recreating the cluster is not required for this control. Choose the access model that
matches the organization’s approved management path.
Method 1: Use DNS based control plane access and disable IP based endpoint access
where appropriate:

```text
gcloud container clusters update $CLUSTER_NAME \
  --location $LOCATION \
  --project $PROJECT_ID \
  --enable-dns-access \
  --no-enable-ip-access
```

Method 2: Use IP based access with the external endpoint disabled and the private
endpoint enabled:

```text
gcloud container clusters update $CLUSTER_NAME \
  --location $LOCATION \
  --project $PROJECT_ID \
  --enable-ip-access \
  --enable-private-endpoint
```

If the public IP based endpoint must remain enabled, restrict it with authorized networks
and use only approved CIDR ranges. Rerun the audit command and confirm that the
selected access model is reflected in controlPlaneEndpointsConfig. If using DNS
based access, update kubeconfig to use the DNS endpoint as needed.

## 5.4.4 Ensure private GKE nodes are configured without external IP addresses (Automated)

Level: L2

Remediate by enabling private nodes at the cluster level for GKE Autopilot workloads.
Private nodes provision GKE nodes with internal IP addresses only. For Autopilot
clusters, update the cluster level private node configuration instead of updating
individual node pools. The cluster update takes effect after GKE reschedules workloads
onto nodes that match the configuration.
Enable private nodes as the cluster level default for GKE Autopilot workloads:

```text
gcloud container clusters update $CLUSTER_NAME \
  --location $LOCATION \
  --project $PROJECT_ID \
  --enable-private-nodes \
```

Autopilot already uses VPC native networking. The current gcloud container
clusters update command does not list --enable-ip-alias as a supported
flag.
If workload level placement is required, configure the workload to schedule on
private nodes by using the cloud.google.com/private-node=true node
selector.
Note: After remediation, rerun the audit command and confirm that the cluster level
default returns true. Confirm that workload rescheduling has completed before treating
the migration as complete. Validate that private nodes still have required outbound
access through approved paths such as Cloud NAT, Private Google Access, or private
connectivity for image pulls, package downloads, Google APIs, and third party services.

## 5.4.5 Use Google managed SSL certificates for GKE Ingress TLS (Manual)

Level: L2

Remediate public HTTPS workloads by using GKE Ingress with Google managed SSL
certificates where this pattern is appropriate. This applies to HTTPS traffic terminated by
the external Application Load Balancer through GKE Ingress and does not apply to TCP
or UDP workloads exposed through Service objects of type LoadBalancer.
For public HTTP or HTTPS workloads exposed directly through Service objects
of type LoadBalancer, evaluate whether they should be exposed through GKE
Ingress so Google managed SSL certificates can be used.
Create a ManagedCertificate object in the same namespace as the Ingress
and define the approved non wildcard domain names for the certificate.
Update the Ingress metadata to include the networking.gke.io/managed-
certificates annotation with the ManagedCertificate resource name.
Multiple managed certificates can be listed as comma separated values when
needed. Include the kubernetes.io/ingress.class: "gce" annotation in
the Ingress manifest.
Confirm that DNS records for the certificate domains point to the load balancer IP
address, because Google must validate domain ownership before the certificate
becomes active.
After the certificate is active, verify that the Ingress serves HTTPS traffic using
the Google managed certificate and remove any obsolete self managed
certificate references that are no longer required. Preserve the Google managed
certificate entries in ingress.gcp.kubernetes.io/pre-shared-cert.
Deleting that annotation can detach certificates and disrupt HTTPS traffic.

## 5.5.1 Use Google Groups to centrally manage Kubernetes RBAC access for GKE clusters (Manual)

Level: L2

Enable Google Groups for RBAC when the audit shows that
authenticatorGroupsConfig.enabled is not true, or when securityGroup is
missing or incorrect. The required security group must be named gke-security-
groups@DOMAIN, and approved access groups should be nested under that security
group before they are referenced in Kubernetes RBAC bindings.
Configure gke-security-groups and each nested access group to allow Group
members to View members. Add individual users to the access groups, not directly to
gke-security-groups.

```text
gcloud container clusters update $CLUSTER_NAME \
  --location $LOCATION \
  --project $PROJECT_ID \
  --security-group=gke-security-groups@$DOMAIN
```

After Google Groups for RBAC is enabled, update Kubernetes RoleBinding and
ClusterRoleBinding objects to reference approved Google Groups as kind:
Group subjects. Replace direct User bindings with group based bindings where
practical, while preserving required ServiceAccount bindings for workloads,
controllers, and automation.
Review the RBAC table from the audit and remediate findings as follows:
Replace unnecessary SUBJECT_KIND values of User with approved Group
subjects.
Confirm each Google Group referenced in RBAC is nested under gke-
security-groups@DOMAIN.
Confirm group names match exactly because Google Group references in RBAC
are case sensitive.
Remove direct user bindings only after validating that equivalent group based
access is working.
Test access for representative users with kubectl auth can-i before removing
existing access paths.
Rerun the audit commands and confirm that Google Groups for RBAC is enabled, the
configured security group is correct, and Kubernetes RBAC bindings use approved
Google Groups instead of direct individual user binding.

## 5.6.1 Use CMEK protected StorageClasses for GKE Persistent Disk volumes (Manual)

Level: L2

Remediate any StorageClass or Persistent Disk that does not use an approved Cloud
KMS key. CMEK for GKE Autopilot Persistent Disk volumes is applied through a CMEK
protected StorageClass for new dynamically provisioned volumes. Existing Persistent
Disks cannot be converted to CMEK in place, so noncompliant volumes must be
replaced or migrated.
Grant the Compute Engine service agent for the cluster project
roles/cloudkms.cryptoKeyEncrypterDecrypter on the approved Cloud
KMS key.
Create a new CMEK protected StorageClass using the Persistent Disk CSI
driver, pd.csi.storage.gke.io, and the approved disk-encryption-
kms-key value. Include use-allowed-disk-topology: "true" in the
custom StorageClass parameters so Autopilot provisions nodes compatible
with the requested disk type.
Update new PersistentVolumeClaims to use the CMEK protected
StorageClass. If this should be the default storage option, mark the CMEK
protected StorageClass as the default only after validating the key, location, and
access permissions.
For existing PersistentVolumes that do not return an approved
diskEncryptionKey.kmsKeyName, provision a new CMEK protected
Persistent Disk through the approved StorageClass, migrate the data, update
the workload to use the new PersistentVolumeClaim, and retire the old
volume after validation.
Rerun the audit commands and confirm that the StorageClass includes the
approved disk-encryption-kms-key, the PersistentVolumes reference
the expected StorageClass, and the underlying Compute Engine disks return
the approved Cloud KMS key.

## 5.7.1 Enable the GKE security posture dashboard for cluster security insights (Automated)

Level: L2

Enable the GKE security posture dashboard for workload configuration auditing when
the audit shows that securityPostureConfig.mode is not BASIC. GKE supports
enabling configuration auditing on existing clusters by setting the security posture mode
to standard, which maps to BASIC in the cluster configuration.

```text
gcloud container clusters update $CLUSTER_NAME \
  --location $LOCATION \
  --project $PROJECT_ID \
  --security-posture=standard
```

For new clusters, include --security-posture=standard during cluster creation
when this setting must be explicitly enforced. Rerun the audit command and confirm
that securityPostureConfig.mode returns BASIC. Initial configuration audit results
can take up to 15 minutes to appear in the security posture dashboard and related logs.
