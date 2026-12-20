# Remediation steps - CIS Google Kubernetes Engine (GKE) Benchmark v2.1.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 3.1.1 Ensure that the kubeconfig file permissions are set to 644 or more restrictive (Automated)

Level: L1

Run the below command (based on the file location on your system) on the each worker
node. For example,

```text
chmod 644 <kubeconfig file>
```

## 3.1.2 Ensure that the kubelet kubeconfig file ownership is set to root:root (Automated)

Level: L1

Run the below command (based on the file location on your system) on each worker
node.
For example,

```text
chown root:root <proxy kubeconfig file>
```

## 3.1.3 Ensure that the kubelet configuration file has permissions set to 644 (Automated)

Level: L1

Run the following command (using the kubelet config file location):

```text
chmod 644 <kubelet_config_file>
```

## 3.1.4 Ensure that the kubelet configuration file ownership is set to root:root (Automated)

Level: L1

Run the following command (using the config file location identified in the Audit step):

```text
chown root:root <kubelet_config_file>
```

## 4.1.1 Ensure the cluster-admin ClusterRole is only used when required (Manual)

Level: L1

For each cluster-admin binding that is no longer required, replace the broad access
with a least privilege Role or ClusterRole that grants only the required API groups,
resources, and verbs. Bind the replacement role to the approved user, group, or service
account first, validate access, and then remove the subject's unnecessary cluster-admin
access
• Identify all ClusterRoleBinding and RoleBinding objects that assign the
cluster-admin ClusterRole, including both cluster wide and namespace level
bindings
• Review each bound user, group, or service account to confirm whether full
administrative access is still required and documented
• Replace cluster-admin access where needed with a least privilege Role or
ClusterRole that grants only the required API groups, resources, and verbs
• Bind and validate the replacement permissions before removing the subject's
unnecessary cluster-admin access to avoid disrupting administrative, platform, or
automation workflows
• Remove only confirmed subjects that no longer require access from the bindings.
Delete a binding only when none of its subjects require that access, and avoid
modifying RBAC resources with the system: prefix unless explicitly required and
validated because they support cluster functionality

## 4.1.2 Ensure access to Secrets is minimized and granted only where required (Manual)

Level: L1

Remediate Secret access by replacing broad or unnecessary RBAC permissions with
narrowly defined access that supports only the required workload, user, or operational
function. The remediation process should focus on reducing get, list, and watch
permissions on the core API secrets resource, especially where access is inherited
through broad roles, wildcard rules, shared service accounts, or default service
accounts. Changes should be validated before removal to avoid disrupting applications,
controllers, operators, or required platform services.
• Remove unnecessary Secret access by updating or replacing RBAC roles that
grant get, list, or watch on secrets, especially where the access is inherited
through wildcard resources or wildcard verbs
• Replace broad Secret permissions with least privilege Roles or ClusterRoles
that grant only the required API group, resource, and verb. Avoid list and watch
when a subject only needs to read a specific Secret. Restrict get access to that
Secret using resourceNames
• Bind Secret access only to approved users, groups, or dedicated Kubernetes
service accounts. Avoid binding Secret access to the default service account
because Pods that do not explicitly specify a service account can inherit that
access
• Where supported by the application,move sensitive external credentials out of
Kubernetes Secrets and use Secret Manager with Workload Identity Federation
for GKE
• Remove unnecessary IAM permissions to read Kubernetes Secrets and
unnecessary permissions to create Pods in namespaces containing sensitive
Secrets
• Validate application, controller, operator, and platform workflows before removing
access, and avoid modifying required system: RBAC resources because they
support normal cluster functionality

## 4.1.3 Minimize wildcard use in Roles and ClusterRoles (Manual)

Level: L1

Replace wildcard permissions with explicit RBAC rules that define only the required API
groups, resources, and verbs. Remediation should focus on preserving required access
while removing broad * grants that could expand privileges as APIs, resources, or
CRDs are added. Validate affected users, workloads, controllers, and automation before
removing wildcard access. GKE RBAC guidance recommends least privilege role
design and avoiding wildcard permissions.
• Replace verbs: ["*"] with only the required actions, such as get, list,
watch, create, update, patch, or delete
• Replace resources: ["*"] and wildcard subresource entries such as
"*/status" with only the required Kubernetes resources, subresources, or
custom resources
• Replace apiGroups: ["*"] with the specific API groups required by the
subject’s function
• Review related RoleBinding and ClusterRoleBinding objects to confirm
the revised role is assigned only to approved users, groups, or service accounts
• For unnecessary access granted through default roles such as cluster-admin,
create a specific role and replace the subject's binding instead of changing the
default role
• Avoid modifying required system: RBAC resources unless explicitly required
and tested

## 4.1.4 Ensure that default service accounts are not actively used (Automated)

Level: L1

Each application workload should have its own service account with narrowly defined
permissions. Workloads that do not need Kubernetes API access should disable
automatic token mounting to reduce unnecessary credential exposure. For Google
Cloud API access, use Workload Identity Federation for GKE instead of relying on static
credentials in Pods.
• Create dedicated Kubernetes service accounts for application workloads
• Update workload manifests to specify serviceAccountName instead of relying
on the namespace default service account
• Remove RoleBinding and ClusterRoleBinding assignments from the
default service account that are not needed
• Set automountServiceAccountToken=false for Pods that do not need to
communicate with the Kubernetes API server
• Configure the namespace default service account with
automountServiceAccountToken: false and validate affected workloads

## 4.1.5 Ensure service account tokens are automatically mounted only when Pods require Kubernetes API access (Manual)

Level: L1

Remediate by disabling automatic service account token mounting and assigning API
access only to workloads that require it. Pods that do not need to communicate with the
Kubernetes API server should set automountServiceAccountToken=false and
workloads that do need API access should use a dedicated Kubernetes service account
with narrowly assigned RBAC permissions. In addition, avoiding the default service
account and using separate Kubernetes service accounts per workload is
recommended.
• Set automountServiceAccountToken=false in Pod or workload
specifications that do not require Kubernetes API access
• Create dedicated Kubernetes service accounts for workloads that require API
access instead of relying on the namespace default service account
• Grant only the required RBAC permissions to those service accounts through
least privilege Roles, ClusterRoles, RoleBindings, or
ClusterRoleBindings
• Set automountServiceAccountToken=false on service accounts where
token mounting should be disabled by default

## 4.1.6 Avoid granting cluster admin level access through the system:masters group (Automated)

Level: L1

Remediate custom system:masters usage by replacing it with explicit, auditable
RBAC assignments. Do not remove the default cluster-admin ClusterRoleBinding to
system:masters, because it supports Kubernetes system functionality. Instead,
remove custom paths that add users, groups, service accounts, or client certificates to
system:masters, and grant required access through least privilege Roles,
ClusterRoles, RoleBindings, or ClusterRoleBindings.
• Remove any custom RoleBinding or ClusterRoleBinding that references
system:masters, after confirming it is not a required system binding
• Remove system:masters from identity provider mappings, future certificate
issuance, or other external authentication sources used for cluster access.
Changing issuance does not invalidate existing certificates. For existing
certificates signed by the cluster CA that grant this membership, plan and
complete a GKE credential rotation to invalidate them
• Replace required administrative access with explicit RBAC bindings to cluster-
admin only where full cluster access is justified
• For most users, groups, service accounts, and automation, create narrower roles
that define only the required API groups, resources, and verbs

## 4.1.7 Limit use of the Bind, Impersonate and Escalate permissions in the Kubernetes cluster (Manual)

Level: L1

Replace bind, escalate, and impersonate access with narrowly defined RBAC
permissions that support only the approved administrative, platform, or automation
function. Remove these verbs from general user, workload, and service account roles
unless there is a valid requirement. Review changes before removal to avoid disrupting
controllers, operators, CI/CD workflows, or access review processes.
• Remove bind, escalate, and impersonate from Roles and ClusterRoles
where they are not explicitly required. Where verbs: ["*"] grants this access,
replace the wildcard with only the required verbs
• Replace broad access with least privilege rules that define the exact API groups,
resources, verbs, and namespace scope required
• Avoid granting RBAC modification permissions such as bind, escalate,
create, update, or patch on rbac.authorization.k8s.io resources to
service accounts unless specifically justified
• Move required elevated access to tightly controlled administrative or platform
identities, not workload or default service accounts
• Remove unnecessary IAM grants of bind and escalate identified during the audit
• Validate impacted workflows and avoid modifying required system: RBAC
resources unless the change is explicitly required and tested

## 4.1.8 Avoid binding RBAC roles to unauthenticated users and groups (Automated)

Level: L2

Remediate any unnecessary custom RoleBinding or ClusterRoleBinding
returned by the audit by removing unauthenticated access and replacing it with
authenticated, least privilege RBAC access. Bindings to system:anonymous or
system:unauthenticated should not be used for normal cluster operations because
they can grant Kubernetes API permissions to unauthenticated requests.
• Review each returned binding and identify the referenced Role or
ClusterRole, including the API groups, resources, and verbs granted
• Delete unnecessary bindings to system:anonymous or
system:unauthenticated after confirming they are not required for cluster
operation. Preserve required default system bindings, including
system:public-info-viewer.

```text
kubectl delete clusterrolebinding <clusterrolebinding-name>
kubectl delete rolebinding <rolebinding-name> -n $NAMESPACE
```

• Replace any required access with authenticated users, groups, or dedicated
Kubernetes service accounts using least privilege Role or ClusterRole
permissions
• Do not replace unauthenticated access with broad roles, wildcard permissions,
Secret access, or namespace wide permissions unless explicitly required and
documented

## 4.1.9 Avoid binding RBAC roles to all authenticated users (Automated)

Level: L1

Remove any non-default binding to system:authenticated identified in the audit
and replace it with explicit, least privilege access for specific authenticated subjects. Do
not remove the expected default ClusterRoleBindings system:basic-user,
system:discovery, or system:public-info-viewer. RBAC permissions should
be granted through defined users, groups, or service accounts rather than the broad
system:authenticated group.
• Review each non-default RoleBinding or ClusterRoleBinding returned by
the audit and identify the referenced Role or ClusterRole
• Determine the specific API groups, resources, verbs, and namespace scope
required for the affected users, tools, or automation
• Create or update a least privilege Role or ClusterRole that grants only the
required access
• Bind the replacement role to a specific user, Google Group, IAM service account,
or Kubernetes service account
• Delete the unsafe non-default binding to system:authenticated only after
replacement access is validated

```text
kubectl delete clusterrolebinding <clusterrolebinding-name>
kubectl delete rolebinding <rolebinding-name> -n $NAMESPACE
```

## 4.2.1 Enforce baseline or restricted Pod Security Standards on workload namespaces (Manual)

Level: L1

Update workload namespaces so Pod Security enforcement is applied consistently
through namespace labels. Use restricted where workloads can support it, and use
baseline where compatibility requires a less restrictive profile.
• Identify all namespaces that host user workloads and confirm each one uses
pod-security.kubernetes.io/enforce=baseline or pod-
security.kubernetes.io/enforce=restricted.
• Test the selected profile before enforcement using server side dry run of the
namespace enforcement label change, especially when moving from no
enforcement to restricted.
• Remediate violating workload specs by updating security contexts, privilege
settings, host namespace usage, volume types, and Linux capability settings.

```text
kubectl edit deployment/<deployment-name> -n $NAMESPACE
kubectl rollout restart deployment/<deployment-name> -n $NAMESPACE
```

• Apply the enforcement label only after violations are resolved for workloads
remaining in that namespace. Formal approval of an exception does not bypass
PodSecurity enforcement.

```text
kubectl label --overwrite namespace $NAMESPACE \
  pod-security.kubernetes.io/enforce=baseline
```

Or, for stricter enforcement:

```text
kubectl label --overwrite namespace $NAMESPACE \
  pod-security.kubernetes.io/enforce=restricted
```

• Do not rely on warn or audit labels alone because they report violations but do
not block noncompliant pod creation.
After remediation, update namespace provisioning standards so new workload
namespaces receive the appropriate Pod Security enforcement label at creation.
Periodically recheck namespace labels to confirm that enforcement remains in place as
teams, applications, and environments change.

## 4.3.1 Enable NetworkPolicy enforcement with GKE Dataplane V2 or Calico (Manual)

Level: L1

For noncompliant GKE Standard clusters, update the cluster build standard so a
supported NetworkPolicy enforcement option is selected during cluster creation. Use
GKE Dataplane V2 where possible, or Calico based NetworkPolicy enforcement where
Dataplane V2 is not used. GKE Dataplane V2 can be selected during cluster creation.
Eligible existing VPC native clusters can also migrate to Dataplane V2 using Google's
documented migration procedure.
• Select GKE Dataplane V2 when creating new or replacement GKE Standard
clusters, because NetworkPolicy enforcement is built into Dataplane V2.
• For an existing cluster, check migration eligibility and preparation requirements
before selecting this path. Migration recreates nodes, and clusters with Calico
enforcement enabled cannot migrate directly.
For existing legacy datapath clusters that cannot be migrated or replaced immediately,
enable Calico based NetworkPolicy enforcement as an interim remediation path by
enabling both the NetworkPolicy add on and node enforcement. Enabling only the add
on does not enforce policies, and enabling node enforcement recreates node pools, so
plan the change during an approved maintenance window.

```text
gcloud container clusters update $CLUSTER_NAME \
  --location $LOCATION \
  --project $PROJECT_ID \
  --update-addons=NetworkPolicy=ENABLED
gcloud container clusters update $CLUSTER_NAME \
  --location $LOCATION \
  --project $PROJECT_ID \
  --enable-network-policy
```

After remediation and completion of the required node updates, validate that the cluster
either reports ADVANCED_DATAPATH or reports networkPolicy.enabled=True,
networkPolicy.provider=CALICO, and
addonsConfig.networkPolicyConfig.disabled=False.

## 4.3.2 Define default deny NetworkPolicies for each workload namespace (Automated)

Level: L2

For noncompliant GKE Standard clusters, update the cluster build standard so a
supported NetworkPolicy enforcement option is selected during cluster creation. Use
GKE Dataplane V2 where possible, or Calico based NetworkPolicy enforcement where
Dataplane V2 is not used. GKE Dataplane V2 can be selected during cluster creation.
Eligible existing VPC native clusters can also migrate using Google's documented
migration procedure.
• Select GKE Dataplane V2 when creating new or replacement GKE Standard
clusters, because NetworkPolicy enforcement is built into Dataplane V2.
• For legacy datapath clusters, enable Calico based NetworkPolicy enforcement by
enabling both the NetworkPolicy add on and node enforcement.
• Plan remediation during an approved maintenance window because enabling
Calico based enforcement on existing legacy datapath clusters recreates nodes
and can disrupt running workloads.
• Confirm that workload NetworkPolicy objects are defined after enforcement is
enabled, because enabling enforcement alone does not create traffic restrictions.
• Validate the final configuration by confirming either ADVANCED_DATAPATH or
networkPolicy.enabled=True, networkPolicy.provider=CALICO, and
addonsConfig.networkPolicyConfig.disabled=False.
For legacy datapath clusters that use Calico, enable both required components:

```text
gcloud container clusters update $CLUSTER_NAME \
  --location $LOCATION \
  --project $PROJECT_ID \
  --update-addons=NetworkPolicy=ENABLED
gcloud container clusters update $CLUSTER_NAME \
  --location $LOCATION \
  --project $PROJECT_ID \
  --enable-network-policy
```

Both the NetworkPolicy add on and node enforcement are required for Calico based
NetworkPolicy enforcement to function. For clusters already using
ADVANCED_DATAPATH, do not run the Calico enablement commands because
NetworkPolicy enforcement is built into GKE Dataplane V2.

## 4.4.1 Prefer using secrets as files over secrets as environment variables (Automated)

Level: L2

Update workloads to avoid passing secrets through environment variables. Prefer direct
Secret Manager API access through Workload Identity Federation for GKE and Google
Cloud client libraries. This keeps sensitive data outside cluster storage, avoids long
lived service account keys, and uses IAM rather than in cluster RBAC for Secret
Manager access.
• Ensure Workload Identity Federation for GKE is enabled on the Standard cluster
and the node pools running these workloads.
• Modify application code to read secrets from Secret Manager API where
possible.
• Use a dedicated Kubernetes ServiceAccount for each workload identity that
needs Secret Manager access.
• Grant only the required Secret Manager IAM permissions to that workload
identity.
• When code cannot call the API directly, use the Secret Manager add-on to mount
secrets as files in the Pod file system.
• Remove secretKeyRef and secretRef environment variable usage from
workload manifests after the new access pattern is validated.
For mounted file access, enable the Secret Manager add-on and define a
SecretProviderClass that maps specific Secret Manager secrets to Pod volumes.
The add-on lets applications access Secret Manager secrets as mounted volumes and
supports centralized Secret Manager capabilities such as fine grained access control,
rotation, lifecycle management, and audit logs.

## 4.4.2 Use Secret Manager for external workload secret storage (Manual)

Level: L2

Move externally managed workload secrets to Secret Manager and update GKE
workloads to access them through Workload Identity Federation for GKE. Prefer direct
Secret Manager API access through Google Cloud client libraries where the application
supports it. For applications that require file based secret access, enable the Secret
Manager add-on and mount secrets into Pods using SecretProviderClass and CSI
volumes.
• Enable Workload Identity Federation for GKE on the Standard cluster and
required node pools.
• Use dedicated Kubernetes ServiceAccounts for workloads that need Secret
Manager access.
• Grant least privilege Secret Manager IAM permissions only to the required
workload identities.
• Enable the Secret Manager add-on when workloads need secrets mounted as
files.
• Migrate sensitive values out of Kubernetes Secrets where practical, then remove
unused in-cluster Secret objects.
Secret Manager provides centralized secret management features such as fine grained
access control, managed rotation, lifecycle management, and audit logs.

## 4.5.1 Enforce image provenance using Binary Authorization for GKE (Manual)

Level: L2

Enable Binary Authorization enforcement for the GKE Standard cluster and configure
the policy to block unapproved images at deploy time. Use attestation based
requirements aligned to the build, security scan, and release approval process. Validate
the policy in dry run or a lower environment before enforcing broadly in production.
Configure the approved attestors and require their attestations in the applicable
admission rules. Set enforcementMode to ENFORCED_BLOCK_AND_AUDIT_LOG after
validation, and limit image exemptions to documented requirements.

## 4.6.1 Use namespaces to separate workload administration and resource governance (Manual)

Level: L1

Create dedicated namespaces for GKE workloads based on application, environment,
or tenant boundaries. Move production workloads out of the default namespace and
apply consistent namespace level governance so administration, access, and resource
controls are easier to manage.
• Create a dedicated namespace before deploying new application resources.
• Move production workloads out of the default namespace where applicable.
Recreate the workload resources in the target namespace rather than changing
the namespace of existing objects. Validate dependent Services, Secrets, service
accounts, and storage before removing the original resources.
• Apply namespace labels for owner, application, environment, tenant, and cost
allocation.
• Configure least privilege RBAC using namespace level Roles and RoleBindings
where possible.
• Apply ResourceQuotas, NetworkPolicies, and Pod Security labels based
on workload risk and governance requirements.
Review namespaces, owners, workload placement, and access bindings to confirm that
the namespace model still matches current application and environment boundaries.

## 4.6.2 Require RuntimeDefault seccomp or approved custom profiles for workload pods (Manual)

Level: L2

Update the workload controller templates for any Pods returned by the audit so
seccomp is defined in the source manifest, not patched directly on running Pods. Apply
the setting through the owning Deployment, StatefulSet, DaemonSet, Job, CronJob,
Helm chart, Kustomize overlay, or GitOps source.
• Set securityContext.seccompProfile.type to RuntimeDefault at the
Pod level where possible so all containers inherit the runtime default seccomp
profile unless a container setting overrides it.
• Use container level seccomp settings only when a specific container requires a
different approved profile than the rest of the Pod.
• Replace Unconfined with RuntimeDefault unless there is a documented and
approved exception Remove privileged mode where possible, because setting
RuntimeDefault does not restrict a privileged container.
• Allow Localhost only for approved custom seccomp profiles, and confirm the
profile is documented, tested, and available on every node where the workload
can run.
• Redeploy the workload and rerun the audit to confirm no unset or Unconfined
findings remain.
After remediation, update workload deployment standards so new manifests explicitly
define RuntimeDefault or an approved custom seccomp profile before release.

## 4.6.3 Require hardened security contexts for all workload Pods and containers (Manual)

Level: L2

Update workload manifests, Helm charts, overlays, or GitOps sources so hardened
security contexts are defined before deployment. Apply settings at the Pod level where
supported and when they apply to all containers, and use container level settings where
a specific container requires a different configuration.
• Set workloads to run as non root where compatible.
• Set allowPrivilegeEscalation=false for workload containers.
• Set privileged=false and remove host level access unless explicitly
required.
• Drop unnecessary Linux capabilities, and use drop: ["ALL"] where the
application supports it. To meet the Restricted Pod Security Standard, Linux
containers must drop ALL capabilities and may add back only
NET_BIND_SERVICE.
• Set seccompProfile.type=RuntimeDefault or use an approved custom
Localhost profile.
Redeploy the workload and validate application behavior in a lower environment before
broad rollout. Use admission controls such as Pod Security Admission or Policy
Controller to prevent future workloads from being admitted without the required security
context settings.

## 4.6.4 Avoid deploying workloads in the default namespace (Manual)

Level: L2

Create dedicated namespaces for workloads based on application, environment, or
tenant boundaries, then migrate application resources out of the default namespace.
Make updates so all workload resources explicitly specify the new target namespace.
Before deploying workloads in the target namespace, apply appropriate namespace
level governance, including RBAC, ResourceQuotas, NetworkPolicies, Pod Security
labels, and ownership labels.

## 5.1.1 Enable Artifact Analysis scanning for Artifact Registry container images (Automated)

Level: L2

Enable Artifact Analysis automatic vulnerability scanning for container images stored in
Artifact Registry and used by GKE workloads. Enabling the Container Scanning API
activates automatic scanning for images pushed to standard and remote Docker
repositories in Artifact Registry, and it also enables the Container Analysis API for
vulnerability metadata storage and retrieval.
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

Note: Repeat the repository update command for each standard or remote Docker
repository that stores images deployed to GKE Standard workloads. Repository level
scanning controls are supported in Artifact Registry, and --allow-vulnerability-
scanning permits automatic vulnerability scanning for the repository.
Existing images are not scanned merely by enabling the API. Scan previously
unscanned images using on demand scanning or push them again after enabling
scanning, then verify scan completion.

## 5.1.2 Grant least privilege IAM access to Artifact Registry repositories (Manual)

Level: L2

Apply least privilege IAM access to Artifact Registry Docker repositories that store
images deployed to GKE Standard clusters. Repository access should be limited to
approved users, groups, service accounts, CI/CD identities, and GKE node service
accounts based on their required function. Use repository level IAM where access
should differ by application, team, environment, or repository, and avoid broad project
level grants unless the same access is intentionally required across all repositories.
• Grant GKE node service accounts read only access to the specific Artifact
Registry repositories they need to pull workload images from by assigning
roles/artifactregistry.reader at the repository level.
• Grant CI/CD publishing identities access only to repositories where they need to
publish images by assigning roles/artifactregistry.writer at the
repository level.
• Remove excessive repository level access from unauthorized users, groups,
service accounts, or public principals, including unnecessary
roles/artifactregistry.admin,
roles/artifactregistry.repoAdmin,
roles/artifactregistry.writer, or public
roles/artifactregistry.reader grants.
• Remove unnecessary project level Artifact Registry roles or broad basic roles
such as Owner, Editor, and Viewer when repository level access is sufficient for
the user, group, service account, or automation identity. For inherited access,
update the grant at the folder or organization where it originates after reviewing
its effect on other resources.
Confirm that GKE node service accounts can still pull approved images and that CI/CD
identities can only publish to the repositories they are authorized to manage.

## 5.1.3 Enforce Binary Authorization for trusted GKE container image deployments (Automated)

Level: L2

Enable Binary Authorization enforcement on the GKE Standard cluster when the audit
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

• Edit policy.yaml and update the defaultAdmissionRule or the applicable rule
under clusterAdmissionRules so that trusted image controls are enforced.
For signed approval based enforcement, set evaluationMode to
REQUIRE_ATTESTATION, set enforcementMode to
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

Replace $PROJECT_ID and $ATTESTOR_NAME in the YAML with the attestor project ID
and name.
• Import the updated Binary Authorization policy after review and approval.

```text
gcloud container binauthz policy import policy.yaml \
  --project=$PROJECT_ID
```

After remediation, test deployment behavior with both an approved image and an
unapproved image. Approved images should be admitted, while images that do not
meet the Binary Authorization policy should be blocked and logged. Use test images
that are not exempt and do not use breakglass during this validation.

## 5.2.1 Use custom least privilege service accounts for GKE node pools (Automated)

Level: L1

Create a dedicated custom IAM service account for GKE Standard node pools that are
using the Compute Engine default service account or a service account with excessive
permissions. The custom node service account should be used for node level system
tasks and should be granted only the permissions required for GKE node operation.

```text
gcloud iam service-accounts create $NODE_SA_ACCOUNT \
  --project=$PROJECT_ID \
  --display-name="GKE Node Service Account"
```

Grant the custom node service account the current baseline GKE node role,
roles/container.defaultNodeServiceAccount. This role is intended to provide
the required permissions for GKE node operation, replacing the older approach of
separately assigning logging and monitoring roles.

```text
gcloud projects add-iam-policy-binding $PROJECT_ID \
  --member=serviceAccount:$NODE_SA_ACCOUNT@$PROJECT_ID.iam.gserviceaccount.com \
  --role=roles/container.defaultNodeServiceAccount
```

Grant roles only when required.
• Example: If the node pool must pull private images from Artifact Registry, grant
roles/artifactregistry.reader at the repository level when possible.

```text
gcloud artifacts repositories add-iam-policy-binding $REPOSITORY \
  --project=$PROJECT_ID \
  --location=$LOCATION \
  --member=serviceAccount:$NODE_SA_ACCOUNT@$PROJECT_ID.iam.gserviceaccount.com \
  --role=roles/artifactregistry.reader
```

Create a new node pool that uses the custom node service account. The service
account should be specified when the node pool is created, so node pools that use the
Compute Engine default service account should be replaced with new node pools using
the custom service account.
Preserve the required node pool configuration, including Workload Identity Federation
settings, machine capacity, autoscaling, labels, and taints. The following command
specifies only the cluster and service account.

```text
gcloud container node-pools create $NODE_POOL \
  --cluster=$CLUSTER_NAME \
  --location=$LOCATION \
  --project=$PROJECT_ID \
  --service-account=$NODE_SA_ACCOUNT@$PROJECT_ID.iam.gserviceaccount.com
```

After the new node pool is healthy, migrate workloads to the new node pool and validate
node registration, logging, monitoring, autoscaling metrics, and private image pulls.
Then drain and delete old node pools that use the Compute Engine default service
account or an overly privileged service account.

## 5.2.2 Use dedicated Kubernetes service accounts with Workload Identity Federation for GKE (Manual)

Level: L2

This remediation is important when GKE Standard workloads rely on node service
account permissions, mounted IAM service account keys, or shared Kubernetes service
accounts to access Google Cloud APIs. Enabling Workload Identity Federation for GKE
and using dedicated Kubernetes service accounts allows each workload to receive only
the Google Cloud permissions it needs, reducing reliance on broad node level
permissions and improving workload level identity separation.
Enable Workload Identity Federation for GKE on the GKE Standard cluster if the
workload pool is not configured.

```text
gcloud container clusters update $CLUSTER_NAME \
  --location=$LOCATION \
  --project=$PROJECT_ID \
  --workload-pool=$PROJECT_ID.svc.id.goog
```

Enable the GKE metadata server on existing node pools that run workloads requiring
Google Cloud API access. Existing node pools are not automatically updated when the
cluster setting is enabled, so they must be updated or replaced.

```text
gcloud container node-pools update $NODE_POOL \
  --cluster=$CLUSTER_NAME \
  --location=$LOCATION \
  --project=$PROJECT_ID \
  --workload-metadata=GKE_METADATA
```

Create a dedicated Kubernetes service account for each workload or application that
requires Google Cloud API access instead of using the namespace default service
account.
• Grant the required IAM role on the target Google Cloud resource to the specific
Kubernetes principal identifier for the namespace and Kubernetes service
account. Grant only the permissions required by the workload.
• If direct federated access is unsupported, grant the resource permissions to a
dedicated IAM service account instead. Grant the Kubernetes service account
roles/iam.workloadIdentityUser on that IAM service account and add
the iam.gke.io/gcp-service-account annotation linking them. Both are
required for this impersonation method.
• Update the workload manifest so the Pod runs as the dedicated Kubernetes
service account. For GKE Standard clusters, ensure the workload is scheduled
onto a node pool that uses the GKE metadata server.
Redeploy the workload and test Google Cloud API access to confirm the federated
identity configuration works as expected. Update any workloads that previously
depended on node service account permissions or mounted IAM service account keys
to use the dedicated Kubernetes service account and IAM allow policy model.

## 5.3.1 Enable application-layer Secrets encryption with Cloud KMS keys (Automated)

Level: L2

Enable application layer encryption on the GKE Standard cluster when the audit shows
that encryption is disabled or databaseEncryption.keyName does not reference the
approved Cloud KMS CryptoKey. Resolve failed updates before treating encryption as
successfully configured.
In the Google Cloud console:
• Open the GKE cluster
• Navigate go to Details and scroll down to the Security section
• Edit Application-layer Secrets Encryption
• Check Enable Cloud KMS Key and choose the approved Cloud KMS key. (If
prompted, grant the Kubernetes Engine Service Agent access to use the
selected key)
• Save the change
After the update completes, rerun the audit command and verify that
databaseEncryption.state returns ENCRYPTED or
ALL_OBJECTS_ENCRYPTION_ENABLED, databaseEncryption.currentState
returns the corresponding CURRENT_STATE_ENCRYPTED or
CURRENT_STATE_ALL_OBJECTS_ENCRYPTION_ENABLED, and
databaseEncryption.keyName references the approved Cloud KMS CryptoKey.
Updating an existing cluster can restart the control plane and re-encrypt existing data,
so apply the change during an approved maintenance window, especially for zonal
clusters.

## 5.4.1 Enable GKE metadata server on Standard node pools (Automated)

Level: L2

Enable Workload Identity Federation for GKE on the cluster if the audit shows that no
workload pool is configured. This is required before the GKE metadata server can be
enabled on Standard node pools.

```text
gcloud container clusters update $CLUSTER_NAME \
  --location=$LOCATION \
  --project=$PROJECT_ID \
  --workload-pool=$PROJECT_ID.svc.id.goog
```

Enable the GKE metadata server on existing node pools. This also protects node
metadata from workloads that do not need Google Cloud API access. Existing node
pools are not automatically updated when the cluster setting is enabled, so each
existing node pool must be updated or replaced.

```text
gcloud container node-pools update $NODE_POOL \
  --cluster=$CLUSTER_NAME \
  --location=$LOCATION \
  --project=$PROJECT_ID \
  --workload-metadata=GKE_METADATA
```

After remediation, rerun the audit command and confirm that each applicable node pool
reports GKE_METADATA. Review workloads that previously relied on direct Compute
Engine metadata server access or node service account credentials, because enabling
the GKE metadata server can require workload identity and IAM permission updates.

## 5.5.1 Use COS_CONTAINERD node images for GKE node pools (Automated)

Level: L1

Update noncompliant GKE node pools to use COS_CONTAINERD unless there is a
documented requirement for Ubuntu or Windows node images. This remediation
changes the node image for the selected node pool and should be planned as a node
pool upgrade activity.

```text
gcloud container clusters upgrade $CLUSTER_NAME \
  --location=$LOCATION \
  --project=$PROJECT_ID \
  --node-pool=$NODE_POOL \
  --image-type=COS_CONTAINERD
```

After the upgrade completes, rerun the audit command and verify that the node pool
reports COS_CONTAINERD. Validate workloads before and after the change, especially
anything that depends on host level packages, Ubuntu specific behavior, Windows
nodes, or Docker Engine access.

## 5.5.2 Verify node auto-repair is enabled for GKE node pools (Automated)

Level: L2

Enable node auto-repair for any GKE node pool where the audit result is not true. This
allows GKE to monitor nodes in the node pool and automatically repair nodes that fail
health checks for an extended period.

```text
gcloud container node-pools update $POOL_NAME \
  --cluster=$CLUSTER_NAME \
  --location=$LOCATION \
  --project=$PROJECT_ID \
  --enable-autorepair
```

After remediation, rerun the audit command and confirm that
management.autoRepair returns true. If multiple node pools are present, repeat
the audit and remediation for each applicable node pool.

## 5.5.3 Verify node auto-upgrade is enabled for GKE node pools (Automated)

Level: L2

Enable node auto-upgrade for any GKE node pool where the audit result is not true.
This allows GKE to automatically schedule eligible node pools for upgrades when
upgrade targets become available, subject to maintenance windows, maintenance
exclusions, release channel behavior, and upgrade rollout constraints.

```text
gcloud container node-pools update $POOL_NAME \
  --cluster $CLUSTER_NAME \
  --location $LOCATION \
  --project $PROJECT_ID \
  --enable-autoupgrade
```

Enabling auto-upgrade does not remove maintenance exclusions. Remove or shorten
exclusions that no longer have a valid operational requirement.
After remediation, rerun the audit command and confirm that
management.autoUpgrade returns true. If multiple node pools are present, repeat
the audit and remediation for each applicable node pool.

## 5.5.4 Enroll GKE clusters in release channels for automated version management (Automated)

Level: L1

Enroll the existing GKE cluster in an approved release channel rather than recreating
the cluster. Use regular or stable unless the organization has approved another channel
for a documented use case. Before changing the release channel, confirm that the
cluster control plane version is available in the target channel and configure
maintenance windows or exclusions if upgrade timing needs to be controlled.

```text
gcloud container clusters update $CLUSTER_NAME \
  --location=$LOCATION \
  --project=$PROJECT_ID \
  --release-channel=$RELEASE_CHANNEL
```

After remediation, rerun the audit command and verify
that .releaseChannel.channel returns the approved channel. For clusters enrolled
in a release channel, node auto-upgrade is managed as part of the GKE release
channel upgrade process, so maintenance policies should be reviewed to reduce
workload disruption during automatic upgrades.

## 5.5.5 Verify Shielded GKE Nodes are enabled for GKE clusters (Automated)

Level: L1

Enable Shielded GKE Nodes for any GKE cluster where the audit result is not true. This
updates the cluster so worker nodes are recreated as Shielded VMs and can be
cryptographically verified by the GKE control plane before joining the cluster.

```text
gcloud container clusters update $CLUSTER_NAME \
  --location $LOCATION \
  --project $PROJECT_ID \
  --enable-shielded-nodes
```

Rerun the audit command and confirm that shieldedNodes.enabled returns true.
Also confirm that worker node recreation has completed. Enabling Shielded GKE Nodes
on an existing cluster immediately recreates the control plane and recreates worker
nodes in a rolling manner while respecting maintenance availability, so plan the change
during an approved maintenance window.

## 5.5.6 Verify Shielded GKE Node integrity monitoring is enabled (Automated)

Level: L1

Create a replacement node pool with Shielded GKE Node integrity monitoring enabled.
Integrity monitoring is enabled by default for new GKE node pools, but it can also be
explicitly enabled during node pool creation by using the --shielded-integrity-
monitoring option.
Use a different name for the replacement pool such as $NEW_POOL_NAME. Include the
existing pool’s required configuration, such as machine type, node service account,
image type, networking, labels, and taints, in the creation command.

```text
gcloud container node-pools create $NEW_POOL_NAME \
  --cluster $CLUSTER_NAME \
  --location $LOCATION \
  --project $PROJECT_ID \
  --shielded-integrity-monitoring
```

Migrate workloads from the noncompliant node pool to the new node pool, validate
workload health, and then drain and delete the old node pool. After remediation, rerun
the audit command with $POOL_NAME set to the replacement pool nameand confirm
that enableIntegrityMonitoring returns true.

## 5.5.7 Ensure Secure Boot is enabled for Shielded GKE node pools (Automated)

Level: L2

Create a replacement node pool with Secure Boot enabled for any node pool where the
audit result is not true. Secure Boot is disabled by default for node pools and should be
explicitly enabled when creating the replacement node pool.
Use a different name for the replacement pool such as $NEW_POOL_NAME. Include the
existing pool’s required configuration, such as machine type, node service account,
image type, networking, labels, and taints, in the creation command.

```text
gcloud container node-pools create $NEW_POOL_NAME \
  --cluster $CLUSTER_NAME \
  --location $LOCATION \
  --project $PROJECT_ID \
  --shielded-secure-boot
```

• Before migrating workloads, validate that Secure Boot will not block required boot
components or node level dependencies. On Ubuntu nodes, Secure Boot blocks
unsigned third party kernel modules from loading.
Migrate workloads from the noncompliant node pool to the new Secure Boot enabled
node pool, validate workload health, and then drain and delete the old node pool. After
remediation, rerun the audit command with $POOL_NAME set to the replacement pool
name and confirm that enableSecureBoot returns true.

## 5.6.1 Enable VPC Flow Logs and Intranode Visibility (Automated)

Level: L2

Enable intranode visibility on the GKE cluster when the audit shows that
networkConfig.enableIntraNodeVisibility is not true. Enabling intranode
visibility makes Pod to Pod traffic on the same node visible to the VPC network path so
it can be captured by VPC Flow Logs and other VPC features. Plan the change during
an approved maintenance window because enabling intranode visibility on an existing
cluster can restart components in the control plane and requires worker node
recreation.

```text
gcloud container clusters update $CLUSTER_NAME \
  --location $LOCATION \
  --project $PROJECT_ID \
  --enable-intra-node-visibility
```

After intranode visibility is enabled, review the subnet used by the GKE cluster and
confirm that VPC Flow Logs are enabled for that subnet. VPC Flow Logs can be
configured at the subnet, VPC network, or organization level, while intranode visibility is
configured at the cluster level, so both settings must be in place for flow logging that
includes traffic between Pods on the same node. VPC Flow Logs uses sampling and
aggregation, so it does not capture every packet.
• If VPC Flow Logs are not enabled for the subnet used by the GKE cluster, enable
flow logging on that subnet.
• Configure VPC Flow Logs settings such as aggregation interval, sampling,
metadata inclusion, and log filters based on security monitoring, troubleshooting
and retention.
• Rerun the audit check and confirm that intranode visibility returns true and that
the GKE subnet has an effective VPC Flow Logs configuration.

## 5.6.2 Use VPC native GKE clusters with alias IP address ranges (Automated)

Level: L1

VPC native networking is selected at cluster creation and cannot be enabled on an
existing routes based cluster. To remediate a noncompliant cluster, create a new GKE
cluster with alias IP address ranges enabled, migrate workloads to the new cluster,
validate application connectivity, and decommission the routes based cluster after
migration is complete.

```text
gcloud container clusters create $CLUSTER_NAME \
  --location $LOCATION \
  --project $PROJECT_ID \
  --enable-ip-alias
```

For production clusters, define or select appropriate subnet secondary IP address
ranges for Pods before cluster creation. Service IPv4 addresses use the GKE managed
range 34.118.224.0/20 by default. A separate subnet secondary range for Services is
needed only when that allocation option is selected. Proper IP range planning helps
avoid Pod or Service IP exhaustion as the cluster scales.

## 5.6.3 Restrict GKE control plane access with authorized networks (Automated)

Level: L2

Enable control plane authorized networks when the audit shows that
masterAuthorizedNetworksConfig is missing, does not show authorized networks
as enabled, does not include approved cidrBlocks, or includes broad ranges such as
0.0.0.0/0. Authorized networks should include only trusted administrative, bastion,
VPN, CI/CD, or automation source ranges that require access to the GKE control plane
IP endpoint, and use authorized networks when IP based control plane endpoints are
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

• Note: Rerun the audit command and confirm that
masterAuthorizedNetworksConfig shows authorized networks enabled,
cidrBlocks contains only approved trusted source ranges, and
gcpPublicCidrsAccessEnabled is false unless explicitly approved.

## 5.6.4 Use DNS based access or private GKE control plane endpoints (Automated)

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

## 5.6.5 Ensure private GKE nodes are configured without external IP addresses (Automated)

Level: L1

Remediate by enabling private nodes at the cluster level for new node pools and at the
node pool level for existing node pools. Private nodes provision GKE nodes with internal
IP addresses only. GKE does not automatically modify existing node pools when the
cluster level setting is changed, so existing node pools must be updated separately.
Confirm that the existing cluster uses VPC native networking. These update commands
do not convert a routes based cluster to VPC native networking.
Enable private nodes as the cluster level default for new node pools:

```text
gcloud container clusters update $CLUSTER_NAME \
  --location $LOCATION \
  --project $PROJECT_ID \
  --enable-private-nodes \
```

Enable private nodes on an existing node pool:

```text
gcloud container node-pools update $POOL_NAME \
  --cluster $CLUSTER_NAME \
  --location $LOCATION \
  --project $PROJECT_ID \
  --enable-private-nodes \
```

• Note: After remediation, rerun the audit commands and confirm that the cluster
level default and each applicable node pool return true. Validate that private
nodes still have required outbound access through approved paths such as
Cloud NAT, Private Google Access, or private connectivity for image pulls,
package downloads, Google APIs, and third party services.

## 5.6.6 Apply least privilege firewall rules to GKE worker nodes (Manual)

Level: L2

Apply least privilege firewall controls to GKE worker nodes by reducing broad ingress
and egress access while preserving required cluster functionality. Firewall rules should
be targeted carefully so they protect the intended node pools without unintentionally
affecting unrelated VM instances in the same VPC.
• Update custom GKE worker node firewall rules so only approved sources,
destinations, ports, and protocols are allowed.
• Target firewall rules to the specific GKE node tags or node service accounts used
by the cluster. Avoid rules that apply broadly to the entire VPC unless there is a
documented requirement.
• Remove or replace overly permissive custom rules, especially rules that allow
broad ingress from 0.0.0.0/0, unnecessary management ports, broad
NodePort ranges, or unrestricted egress.
• Create or update firewall rules to allow only required traffic, using approved
source ranges, destination ranges, ports, protocols, node tags, or node service
accounts. To restrict egress, allow required traffic at a higher priority than an
egress deny rule for the remaining destinations. Adding specific egress allow
rules alone does not override implied allow egress.
• Do not directly modify or delete GKE created firewall rules, because GKE can
revert manual changes. Use separate custom rules or firewall policies while
preserving required cluster traffic.

## 5.6.7 Use Google managed SSL certificates for GKE Ingress TLS (Manual)

Level: L2

Remediate public HTTPS workloads by using GKE Ingress with Google managed SSL
certificates where this pattern is appropriate. This applies to HTTPS traffic terminated by
the external Application Load Balancer through GKE Ingress and does not apply to TCP
or UDP workloads exposed through Service objects of type LoadBalancer.
• For public HTTP or HTTPS workloads exposed directly through Service objects
of type LoadBalancer, evaluate whether they should be exposed through GKE
Ingress so Google managed SSL certificates can be used.
• Create a ManagedCertificate object in the same namespace as the Ingress
and define the approved non wildcard domain names for the certificate.
• Update the Ingress metadata to include the networking.gke.io/managed-
certificates annotation with the ManagedCertificate resource name.
Multiple managed certificates can be listed as comma separated values when
needed.
• Confirm that DNS records for the certificate domains point to the load balancer IP
address, because Google must validate domain ownership before the certificate
becomes active.
• After the certificate is active, verify that the Ingress serves HTTPS traffic using
the Google managed certificate and remove any obsolete self managed
certificate references that are no longer required.

## 5.7.1 Enable Cloud Logging and Cloud Monitoring for GKE clusters (Automated)

Level: L1

Enable Cloud Logging and Cloud Monitoring for the required GKE components. At
minimum, enable system logging and system monitoring so cluster operations,
troubleshooting, and security investigations have centralized telemetry. Enable
workload logging when application logs should be collected in Cloud Logging.
The following command sets the component lists to the values shown. Before running it,
include any additional logging and monitoring components that are already enabled and
must be retained. These flags replace the existing component lists rather than adding to
them.

```text
gcloud container clusters update $CLUSTER_NAME \
  --location $LOCATION \
  --project $PROJECT_ID \
  --logging=SYSTEM,WORKLOAD \
  --monitoring=SYSTEM
```

• Note: If additional observability is required, enable the appropriate monitoring
components such as API server, scheduler, controller manager, kube state,
cAdvisor, kubelet, storage, or GPU metrics based on the cluster’s operational
requirements.

## 5.7.2 Enable Linux auditd logging for Container Optimized OS GKE nodes (Manual)

Level: L2

Deploy an approved Linux auditd logging DaemonSet when the audit confirms that no
approved audit logging deployment exists. The DaemonSet should run on eligible
Container Optimized OS nodes and forward Linux audit events to Cloud Logging or
another approved log destination.
• Download the current GKE example manifest for Linux auditd logging on
Container Optimized OS nodes.

```text
curl https://raw.githubusercontent.com/GoogleCloudPlatform/k8s-node-tools/master/troubleshooting/os-audit/cos-auditd-logging.yaml > cos-auditd-logging.yaml
```

• Review the manifest before deployment, including the namespace, DaemonSet
name, node selectors, ConfigMap settings, and logging destination. Replace the
literal $CLUSTER_NAME and $CLUSTER_LOCATION values in the manifest with
the actual cluster name and location. Use the region for a regional cluster or the
zone for a zonal cluster. kubectl apply does not substitute these variables.
• Replace any sample logging agent image with an approved image from a trusted
source and pin it by digest where required.
• Tune the auditd and fluent-bit configuration to control log volume, filtering,
routing, and cost.
• Deploy the approved manifest to the cluster.

```text
kubectl apply -f cos-auditd-logging.yaml
```

• After deployment, rerun the audit commands and confirm that the approved
DaemonSet exists and that the audit logging Pods are running on eligible
Container Optimized OS nodes.

## 5.8.1 Disable legacy client certificate issuance for GKE clusters (Automated)

Level: L1

For new clusters, create the cluster without issuing a legacy client certificate by using
the --no-issue-client-certificate flag.

```text
gcloud container clusters create $CLUSTER_NAME \
  --location $LOCATION \
  --project $PROJECT_ID \
  --no-issue-client-certificate
```

For existing clusters where a legacy client certificate was already issued, GKE does not
provide a direct method to remove that client certificate from the cluster. To fully
remediate the setting, create a replacement cluster with --no-issue-client-
certificate, migrate workloads, validate access, and decommission the old cluster
after migration.
Note: If immediate replacement is not practical, reduce risk on the existing cluster by
ensuring RBAC is enabled, legacy ABAC is disabled, and that the legacy client
certificate has no Kubernetes RBAC permissions. Also review RBAC permissions for
the Kubernetes CertificateSigningRequest API so only approved administrative
identities can create or approve certificate requests. The --no-issue-client-
certificate flag disables legacy GKE client certificate issuance, but it does not
disable the Kubernetes certificates API, which is required for cluster operation.

## 5.8.2 Use Google Groups to centrally manage Kubernetes RBAC access for GKE clusters (Manual)

Level: L2

Enable Google Groups for RBAC when the audit shows that
authenticatorGroupsConfig.enabled is not true, or when securityGroup is
missing or incorrect. The required security group must be named gke-security-
groups@DOMAIN, and approved access groups should be nested under that security
group before they are referenced in Kubernetes RBAC bindings. Set View Members
permission for Group Members on both the security group and access groups, and add
individual users only to the access groups.

```text
gcloud container clusters update $CLUSTER_NAME \
  --location $LOCATION \
  --project $PROJECT_ID \
  --security-group=gke-security-groups@$DOMAIN
```

After Google Groups for RBAC is enabled, update Kubernetes RoleBinding and
ClusterRoleBinding objects to reference approved Google Groups as kind:
Group subjects. Replace direct User bindings for individual people with group based
bindings where practical, while preserving required ServiceAccount bindings for
workloads, controllers, and automation. Also preserve required IAM service account
bindings and system RBAC resources.
Review the RBAC table from the audit and remediate findings as follows:
• Replace unnecessary SUBJECT_KIND values of User for individual people with
approved Group subjects.
• Confirm each Google Group referenced in RBAC is nested under gke-
security-groups@DOMAIN.
• Confirm group names match exactly because Google Group references in RBAC
are case sensitive.
• Remove direct user bindings only after validating that equivalent group based
access is working.
• Test access for representative users with kubectl auth can-i before removing
existing access paths.
Rerun the audit commands and confirm that Google Groups for RBAC is enabled, the
configured security group is correct, and Kubernetes RBAC bindings use approved
Google Groups instead of direct individual user binding.

## 5.8.3 Ensure Legacy Authorization (ABAC) is Disabled (Automated)

Level: L1

Disable legacy ABAC authorization for any GKE cluster where the audit result returns
true. Before disabling ABAC, confirm that required users, groups, service accounts,
workloads, and automation have the necessary Kubernetes RBAC permissions through
Role, ClusterRole, RoleBinding, and ClusterRoleBinding resources.

```text
gcloud container clusters update $CLUSTER_NAME \
  --location $LOCATION \
  --project $PROJECT_ID \
  --no-enable-legacy-authorization
```

Rerun the audit command and confirm that .legacyAbac.enabled returns false or
null. Validate representative access with kubectl auth can-i to confirm legitimate users
and automation still have the required RBAC access.

## 5.9.1 Use CMEK protected StorageClasses for GKE Persistent Disk volumes (Manual)

Level: L2

Remediate any StorageClass or Persistent Disk that does not use an approved Cloud
KMS key. CMEK for GKE Persistent Disk volumes is applied through a CMEK protected
StorageClass for new dynamically provisioned volumes. Existing Persistent Disks
using Google managed encryption cannot be converted to CMEK in place, so those
volumes must be replaced or migrated.
• Grant the Compute Engine service agent for the cluster project
roles/cloudkms.cryptoKeyEncrypterDecrypter on the approved Cloud
KMS key.
• Create a new CMEK protected StorageClass using the Persistent Disk CSI
driver, pd.csi.storage.gke.io, and the approved disk-encryption-
kms-key value.
• Update new PersistentVolumeClaims to use the CMEK protected
StorageClass. If this should be the default storage option, mark the CMEK
protected StorageClass as the default only after validating the key, location,
and access permissions.
• For existing PersistentVolumes that use disks without CMEK, provision a
new CMEK protected Persistent Disk through the approved StorageClass,
migrate the data, update the workload to use the new
PersistentVolumeClaim, and retire the old volume after validation.
• For disks already encrypted with an unapproved CMEK, Compute Engine
supports changing to another CMEK without data migration. Review the
documented restrictions before using this option, particularly for disks managed
through Terraform.
• Rerun the audit commands and confirm that the StorageClass includes the
approved disk-encryption-kms-key, the PersistentVolumes reference
the expected StorageClass, and the underlying Compute Engine disks return
the approved Cloud KMS key.

## 5.9.2 Use CMEK protected boot disks for GKE node pools (Automated)

Level: L2

CMEK for node boot disks cannot be enabled, changed, or disabled in place for an
existing node pool. To remediate a noncompliant node pool, create a replacement node
pool with the approved Cloud KMS key, migrate workloads to the new node pool,
validate workload health, and delete the old node pool after migration. Before creating
the replacement node pool, grant
roles/cloudkms.cryptoKeyEncrypterDecrypter on the approved key to the
Compute Engine service agent for the cluster project.
Use a symmetric encryption key in the cluster region, or the region containing the
cluster zone. The global key location is not supported. Set $BOOT_DISK_KMS_KEY to
the full key resource path,
projects/KEY_PROJECT_ID/locations/REGION/keyRings/KEY_RING/crypt
oKeys/KEY_NAME.
Create the replacement node pool with the approved boot disk type and Cloud KMS
key. Current GKE CMEK boot disk guidance uses pd-standard or pd-ssd for this
configuration.

```text
gcloud container node-pools create $NEW_NODE_POOL \
  --cluster $CLUSTER_NAME \
  --location $LOCATION \
  --project $PROJECT_ID \
  --disk-type $DISK_TYPE \
  --boot-disk-kms-key $BOOT_DISK_KMS_KEY
```

After the replacement node pool is available, migrate workloads, validate scheduling
and application health, and then drain and delete the noncompliant node pool. Rerun
the audit command and confirm that bootDiskKmsKey returns the approved Cloud
KMS key.

## 5.10.1 Do not use GKE alpha clusters for production workloads (Automated)

Level: L1

Alpha cluster behavior is selected at cluster creation and should not be used for
production workloads. To remediate a production workload running on an alpha cluster,
create a supported non alpha GKE cluster, migrate workloads and required data,
validate application health, and decommission the alpha cluster. Alpha clusters expire
after 30 days, do not receive security updates, cannot be upgraded, and are not
covered by the GKE SLA.

```text
gcloud container clusters create $CLUSTER_NAME \
  --location $LOCATION \
  --project $PROJECT_ID
```

Do not include the --enable-kubernetes-alpha flag when creating the
replacement production cluster. If alpha features are needed for testing, use a separate
nonproduction alpha cluster and migrate any required data before the 30 day expiration
window.

## 5.10.2 Use GKE Sandbox for untrusted or high risk workloads (Automated)

Level: L2

Create a new GKE Sandbox enabled node pool for untrusted or high risk workloads.
GKE Sandbox cannot be enabled on the default node pool and the cluster must retain
at least one node pool with at least one node that does not use GKE Sandbox for GKE
system workloads, and GKE Sandbox node pools must use the cos_containerd node
image.

```text
gcloud container node-pools create $NODE_POOL \
  --cluster $CLUSTER_NAME \
  --location $LOCATION \
  --project $PROJECT_ID \
  --image-type=cos_containerd \
  --sandbox type=gvisor
```

Update workload manifests for untrusted or high risk workloads to request the gvisor
RuntimeClass.

```text
spec:
  runtimeClassName: gvisor
```

Migrate the applicable workloads to the sandbox enabled node pool, validate application
behavior, and confirm the Pods are running with runtimeClassName: gvisor. Keep
regular workloads on separate node pools unless there is an approved reason to run
them in the sandbox.

## 5.10.3 Enable the GKE security posture dashboard for cluster security insights (Automated)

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
can take several minutes to appear in the security posture dashboard and related logs.
