# Remediation steps - CIS Amazon Elastic Kubernetes Service (EKS) Auto Mode Benchmark v1.1.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 4.1.1 Grant AmazonEKSClusterAdminPolicy only where full cluster administration is required (Manual)

Level: L1

In EKS Auto Mode, this setting should be updated through EKS access entries and
associated access policies rather than older cluster access methods. Auto Mode relies
on the EKS access entry model to authorize IAM principals for Kubernetes access, and
STANDARD access entries support adding or removing AWS managed EKS access
policies with either cluster or namespace permissions. Where those predefined policies
do not provide the required level of restriction, administrators can use access entries
with Kubernetes group assignments and apply custom Kubernetes RBAC for fine
grained control.
Identify principals that do not need full cluster administration. Review each IAM user or
role that currently has AmazonEKSClusterAdminPolicy and confirm whether its
duties truly require unrestricted access across all Kubernetes API groups, resources,
verbs, and nonresource URLs. Narrower alternatives should be used for routine
administration.
If the principal still needs access, configure the replacement policy or RBAC
permissions described below before removing AmazonEKSClusterAdminPolicy.
Retain a separate approved administrator path to avoid losing cluster access.
Remove AmazonEKSClusterAdminPolicy from unnecessary principals. For an
existing STANDARD access entry, disassociate the policy with the AWS CLI (This
removes the cluster administrator policy from that principal’s access entry.):

```text
aws eks disassociate-access-policy \
  --cluster-name $CLUSTER_NAME \
  --principal-arn $PRINCIPAL_ARN \
  --policy-arn arn:aws:eks::aws:cluster-access-policy/AmazonEKSClusterAdminPolicy
```

If administrative access is still needed, add AmazonEKSAdminPolicy in the console
with namespace scope where possible. In the AWS Management Console:
1. Open EKS and select the Cluster \> Access tab \> the IAM principal ARN in IAM
access entries \> select Associate access policy in Access Policies \> select
AmazonEKSAdminPolicy and set the access scope to either the required
namespace or Cluster if access across the cluster is justified \> Add Access
Policy.
2. Use custom RBAC when AWS managed access policies are still too broad. AWS
notes that EKS access policies are predefined and cannot be modified. If they do
not fit the required permission set, use access entries with Kubernetes group
names and bind those groups to custom Role or ClusterRole objects that grant
only the required permissions.
3. Use Pod Identity for workloads that require AWS API access. For application
access to AWS services, assign IAM permissions through EKS Pod Identity tied
to the specific Kubernetes service account rather than leaving broad user, role, or
service account access in place. For application access to the Kubernetes API,
separately grant only the required Kubernetes RBAC permissions.
4. Verify the result after remediation. Repeat the access policy review for the
principal and confirm that AmazonEKSClusterAdminPolicy is no longer
associated unless there is an approved cluster admin requirement. Because
associated access policies and Kubernetes RBAC permissions can both
contribute to effective access, document any remaining approved broad
assignments explicitly. Remove other unnecessary administrative grants and
verify that required tasks still work.

## 4.1.2 Ensure access to Secrets is minimized and granted only where required (Manual)

Level: L1

Start with EKS access entries and associated access policies, because EKS policies
can grant Secrets access without native RBAC objects, and policies such as
AmazonEKSAdminViewPolicy, AmazonEKSSecretReaderPolicy, and broader
administrative policies can expose Secrets depending on scope. Then reduce
unnecessary access in Kubernetes RBAC, service accounts, and any remaining legacy
aws-auth mappings, and replace broad permissions with the narrowest namespace or
workload scope that still supports the required function.
Remove or narrow EKS access policy associations that expose Secrets, and
prefer namespace access within the cluster wherever possible. If AWS managed
access policies are still broader than required, use access entries with
Kubernetes group assignments and custom Kubernetes RBAC to grant the exact
permissions needed.
Replace broad RBAC permissions on secrets with the smallest practical Role
or ClusterRole, and remove unnecessary get, list, or watch access from
users, groups, and service accounts.
Reduce service account access to Secrets to only the workloads that require it,
and tighten any related Pod Identity IAM permissions to least privilege. A Pod’s
service account does not need Secret read permission merely to consume a
Secret through a volume or environment variable.
Restrict unnecessary permissions to create Pods or modify workloads that could
expose Secrets.
Review DaemonSet and CSI driver service accounts first, because their tokens
and permissions can be exposed from any node where those pods run.
If the cluster still uses API_AND_CONFIG_MAP, migrate remaining legacy aws-
auth mappings to access entries where appropriate, and remove stale mappings
that still place IAM principals into Kubernetes groups with Secrets access.
Validate that each remaining Secrets access path is tied to a documented
operational or workload requirement, and flag any unnecessary access for
removal.
After changes are made, recheck access entries, associated access policies, RBAC
bindings, service accounts, and Pod Identity associations to confirm Secrets access is
no broader than necessary.

## 4.1.3 Minimize wildcard use in Roles and ClusterRoles (Manual)

Level: L1

Begin by replacing wildcard permissions in custom Role and ClusterRole objects with
explicitly enumerated verbs, resources, and apiGroups, and specific nonResourceURLs
where applicable, that match the approved operational need. This remediation should
focus on customer managed RBAC objects, the bindings that assign them, access
entries that reference Kubernetes groups, and service accounts used by workloads or
cluster components. EKS guidance favors specific access through access entries and
using custom RBAC only when predefined access policies do not meet the requirement
for an IAM principal. Kubernetes service accounts require Kubernetes RBAC for
Kubernetes API access.
Replace wildcard values in custom Role and ClusterRole rules with the specific
verbs, resources, and apiGroups, and nonResourceURLs where applicable, the
function actually requires.
For aggregated ClusterRoles, update the contributing ClusterRoles. Direct
changes to the aggregated rules are overwritten by the control plane.
Reduce or remove any RoleBinding and ClusterRoleBinding that assign those
wildcard roles more broadly than necessary, and prefer namespace bindings
where possible.
Review access entries that use Kubernetes groups, because those groups can
still receive wildcard permissions through native RBAC even when IAM
authentication is managed through EKS.
Review service accounts for DaemonSets, CSI drivers, and other broadly
deployed controllers first, and remove wildcard permissions that are not required
for their runtime behavior.
Distinguish customer managed roles from EKS created platform roles before
making changes, and avoid modifying EKS managed RBAC objects without a
supported customization procedure. Changes can disrupt platform components,
and Kubernetes can restore missing permissions in its default roles. The access
entries automatically configured for EKS Auto Mode components cannot be
modified.
If the cluster still uses API_AND_CONFIG_MAP, remove or narrow unnecessary
aws-auth mappings that place IAM principals into Kubernetes groups bound to
wildcard roles, after validating any required replacement access.
Note: After narrowing the role definition, validate that the user, group, or service account
can still perform its approved tasks, then remove the superseded wildcard role or
binding if a replacement was created. Recheck access entries, group mappings, RBAC
bindings, and service accounts to confirm unnecessary wildcard permissions are no
longer granted through another path.

## 4.1.4 Minimize access to create pods (Manual)

Level: L1

Begin with access entries and associated access policies, because
AmazonEKSAdminPolicy and 1AmazonEKSEditPolicy` include create access for
pods, and access policies can be limited to the cluster or to specific namespaces. Then
reduce unnecessary permissions in Kubernetes RBAC and service accounts, and
strengthen Pod security controls so Pod creation is limited to approved deployment
paths and the smallest practical workload boundary.
Remove or narrow access policy associations that allow Pod creation, and prefer
namespace access over cluster scope wherever possible. If predefined access
policies are still broader than required, use access entries with Kubernetes group
assignments and custom RBAC to grant the exact permissions needed.
Replace broad RBAC permissions on pods, deployments, daemonsets,
statefulsets, replicasets, replicationcontrollers, jobs, and
cronjobs with the smallest Role or ClusterRole that supports the approved
function. Include unnecessary create, update, patch, and wildcard permissions
on controller workloads in this review.
Move workloads off the default service account, use dedicated service accounts,
and disable automountServiceAccountToken where Kubernetes API access
is not needed. Use admission policies to restrict service account selection and
token mounting where required. Dedicated service accounts alone do not stop a
Pod creator from selecting another service account in the same namespace.
Tighten EKS Pod Identity permissions, and IRSA permissions where used, for
any service account used by Pods so the linked IAM role is least privilege and
workload specific.
Restrict Pod specs that can increase the blast radius of Pod creation, including
privileged mode, hostPath, and similar settings, by using Pod Security Admission
or policy controls.
Review DaemonSet and other broadly deployed workloads first, because a
service account used across many nodes can widen the impact of a Pod creator
with unnecessary permissions.
Remove stale legacy aws-auth mappings only where the cluster still uses
API_AND_CONFIG_MAP so Pod creation is not still reachable through older
group mappings in parallel with access entries.

## 4.1.5 Ensure that default service accounts are not actively used (Automated)

Level: L1

Create dedicated service accounts for workloads that need Kubernetes API access, or
EKS Pod Identity, and update those workloads to explicitly set serviceAccountName
rather than relying on the namespace default service account. For workloads that do
not need Kubernetes API access, disable service account token auto mounting and
avoid using the default service account as the active workload identity. Also review the
default service account in each namespace and ensure it is not bound to unnecessary
RBAC permissions.
Grant each dedicated account only the required RBAC permissions and configure its
EKS Pod Identity or existing IRSA association where needed. Remove unnecessary
permissions and AWS identity associations from the default account after validating the
replacement.
Modify the default service account in each application namespace to set:

```text
automountServiceAccountToken: false
```

Then validate workload manifests, because a Pod
automountServiceAccountToken setting can override the service account setting,
and workloads that actually need Kubernetes API access must use an explicitly
assigned service account instead of inheriting default. For workloads that need AWS
access in EKS Auto Mode, use a dedicated service account with EKS Pod Identity
rather than the namespace default service account.
Disable automatic token mounting for one namespace:

```text
kubectl patch serviceaccount default -n $NAMESPACE -p '{"automountServiceAccountToken": false}'
```

Deploy the updated workload templates and replace existing Pods through the normal
rollout process. Patching the service account does not remove tokens from existing
Pods, and an existing Pod’s serviceAccountName cannot be changed. Recheck the
replacement Pods to confirm they use the dedicated service account and the intended
token mounting setting.

## 4.1.6 Ensure that Service Account Tokens are only mounted where necessary (Automated)

Level: L1

Apply the following steps to reduce unnecessary service account token mounting in
EKS Auto Mode:
Set automountServiceAccountToken to false for Pods and
ServiceAccounts that do not require Kubernetes API access. This reduces
unnecessary default token auto mounting.
Update workloads to use a dedicated serviceAccountName instead of
inheriting token behavior from the namespace default service account. Each
application should use its own dedicated service account.
For workloads that need AWS access, use EKS Pod Identity, or any remaining
IRSA configuration already approved for the cluster, with a dedicated service
account rather than broad default token mounting. Both models associate AWS
permissions to a Kubernetes service account for a specific workload boundary.
Preserve the projected token required by the configured identity flow even when
automatic Kubernetes API token mounting is disabled.
Remove unnecessary explicit token projections and mounts of Secrets containing
service account tokens from workload manifests.
Apply changes to workload Pod templates and replace existing Pods through the
normal deployment process. Changing the ServiceAccount setting alone does
not remove tokens already mounted in running Pods.
Revalidate workloads after the change to confirm that only Pods with a
documented Kubernetes API or workload identity need continue to receive
service account tokens. In EKS Auto Mode, you do not need to install the Pod
Identity Agent separately because this capability is built in.

## 4.1.7 Standardize EKS cluster access by using access entries, policies, and permissions (Automated)

Level: L1

Log in to the AWS Management Console, navigate to Amazon Elastic Kubernetes
Service \> Clusters, and select your EKS cluster.
Before changing the authentication mode:
Create or review Standard access entries for required IAM principals. Associate
the appropriate EKS access policies and prefer namespace access where full
cluster access is not required. Use Kubernetes groups and matching RBAC
bindings where predefined policies do not meet the requirement.
If the cluster uses API_AND_CONFIG_MAP, migrate remaining valid aws-auth
mappings to access entries and validate access using the intended IAM
identities. Remove stale ConfigMap access. Verify equivalent node access
before removing required node mappings.
Go to the Access tab and select Manage access. Under Cluster Authentication Mode,
review the supported modes:
EKS API: Use this as the target mode after required access has been migrated
to access entries and associated access policies or Kubernetes RBAC, and
validated. The cluster will source authenticated IAM principals only from EKS
access entries.
EKS API and ConfigMap: Retain this mode where already enabled and required
for migration or an approved compatibility need. The cluster will source
authenticated IAM principals from both EKS access entries and the aws-auth
ConfigMap. You cannot change from API back to API_AND_CONFIG_MAP.
If changing the mode, select Save changes and wait for the cluster to return to Active.
Switching to API permanently disables aws-auth authentication.
Leave automatic EKS Auto Mode platform access entries unchanged. Remove
unnecessary customer policy associations and RBAC grants, then repeat the audit to
confirm required access still works.

## 4.1.8 Limit use of the Bind, Impersonate and Escalate permissions in the Kubernetes cluster (Manual)

Level: L1

Remove bind, escalate, and impersonate permissions from any custom Role or
ClusterRole that does not require them for an approved administrative function. Use
access entries and associated access policies for standard IAM principal cluster access
wherever possible, and reserve custom Kubernetes RBAC or those principals for cases
where the predefined access policies do not meet the requirement. Where these
permissions are still necessary, keep them as narrowly as possible and avoid assigning
them to workload service accounts or broadly shared Kubernetes groups.
Update each affected custom Role to remove unnecessary bind, escalate, or
impersonate permissions.
Update each affected custom ClusterRole so it retains only the specific
elevated permission that is explicitly required. Replace wildcard verbs that still
grant the removed permission. Where supported, restrict permitted roles or
impersonation targets using resourceNames.
Replace broad assignments with lower privilege roles, and reduce scope from
cluster to namespace where possible. Impersonation of users and groups
requires permissions at cluster level. EKS access policies support cluster or
namespace assignments, and custom RBAC should be used only when those
policies do not meet the requirement for IAM principal access.
Review access entries that specify Kubernetes groups, and remove or narrow
any group mapping that reaches RBAC roles with these permissions. When you
use Kubernetes groups on an access entry, you must create and manage the
related native RBAC objects yourself.
Do not assign these permissions to workload service accounts unless there is a
documented and approved need. Review DaemonSet and CSI driver service
accounts first, because their RBAC permissions can be reachable from every
node where those Pods run.
If the cluster still uses API_AND_CONFIG_MAP, remove unnecessary aws-auth
mappings that place IAM principals into Kubernetes groups bound to roles with
these permissions. Validate replacement access before removing mappings that
support required functions.
Leave automatic EKS Auto Mode platform access entries unchanged. For built in
or EKS managed roles, remove unnecessary customer bindings rather than
modifying required platform role definitions.
Revalidate access after the change to confirm that only approved administrative
identities retain these permissions. Recheck access entries, Kubernetes group
mappings, RBAC bindings, and service account assignments so the permissions are
not still reachable through another authorization path.

## 4.1.9 Grant persistent storage provisioning access only where StorageClasses and PersistentVolumeClaims are required (Manual)

Level: L1

Remove persistent storage creation rights from any user, group, or service account that
does not require them, and replace broad assignments with the lowest privilege role and
narrowest scope possible. Prioritize PersistentVolumeClaim and StorageClass
permissions because persistent storage is commonly provisioned dynamically through
the EKS Auto Mode block storage path rather than by manually creating
PersistentVolume objects. Limit direct PersistentVolume and StorageClass
administration to approved administrators and provisioning components that require it,
and allow workloads to use only the PersistentVolumeClaim access required for
approved storage classes. Use admission policies to restrict storageClassName
because RBAC alone does not enforce approved class selection. After changes are
made, verify that required applications can still provision storage through the intended
EKS Auto Mode storage class and PVC path.
Remove unnecessary create access to PersistentVolume objects wherever
possible, because direct PV creation is less common than PVC dynamic
provisioning in EKS. Replace wildcard grants that would otherwise retain this
access.
Reduce PersistentVolumeClaim and StorageClass creation rights to the
smallest set of approved users, groups, and service accounts. StorageClass
settings can affect how backing storage is provisioned and managed, so broad
access creates more than routine workload write capability. Limit application PVC
permissions to required namespaces and narrow associated EKS access policies
where they also grant unnecessary storage access.
Focus first on customer roles that can create StorageClasses and
PersistentVolumeClaims. If the cluster also uses self managed storage
controllers outside the Auto Mode block storage capability, review those service
accounts and bound RBAC separately. Preserve required controller permissions
and leave automatic EKS Auto Mode platform access entries unchanged.
Revalidate application storage provisioning after the change to confirm that only
approved workloads can create claims and obtain persistent storage through the
approved storage classes. Also confirm that the approved StorageClass uses
the intended Auto Mode provisioner rather than a legacy provisioner.

## 4.1.10 Grant nodes/proxy access only to approved identities that require node-level access (Manual)

Level: L1

Reduce custom RBAC access to the nodes/proxy API path so it is limited to approved
administrative identities that require node access. For IAM principals, use access
entries and associated access policies for standard cluster access wherever possible,
and reserve custom Kubernetes RBAC for cases where the predefined access policies
do not meet the requirement. Keep nodes/proxy limited to tightly controlled
troubleshooting, maintenance, or platform administration use cases, and avoid
assigning it to workload service accounts or broadly shared Kubernetes groups.
Remove nodes/proxy and wildcard rules that grant it from any custom Role or
ClusterRole where node proxy is not explicitly required.
Where some node access is still needed, replace nodes/proxy with narrower
permissions on only the specific resources and verbs required.
Remove any ClusterRoleBinding that grants nodes/proxy to workload
service accounts, CI/CD identities, or broad operator groups unless there is an
approved exception tied to a defined operational function.
Review access entries that use Kubernetes groups, and remove or narrow any
group mapping that reaches RBAC roles with nodes/proxy access. Also
narrow unnecessary customer access policy associations that grant it.
Keep any remaining nodes/proxy assignment only on dedicated support or
platform-admin identities, and document the purpose, scope, and owner of each
assignment.
If the cluster still uses API_AND_CONFIG_MAP, remove any unnecessary
remaining aws-auth mappings that place IAM principals into Kubernetes groups
bound to roles with nodes/proxy access. Recheck access entries, Kubernetes
group mappings, RBAC bindings, and service account assignments after the
change to confirm that unnecessary nodes/proxy access is not still reachable
through another authorization path.

## 4.1.11 Restrict webhook configuration access to approved identities (Manual)

Level: L1

Remove permission to create, update, patch, deletecollection, or delete
ValidatingWebhookConfiguration and MutatingWebhookConfiguration
objects from broad ClusterRole and Role assignments, and rebind that access only
to tightly controlled cluster identities. In EKS, use access entries and associated access
policies for standard cluster access wherever possible, and reserve native Kubernetes
RBAC for cases where the predefined access policies do not meet the requirement.
Keep webhook configuration management limited to a small set of approved
administrative identities, because these objects sit directly in the admission path and
operate at cluster scope. For EKS Auto Mode, treat this as a cluster administrative
permission and do not leave it reachable through broad Kubernetes group mappings or
legacy ConfigMap access paths.
Remove create, update, patch, deletecollection and delete
permissions on validatingwebhookconfigurations and
mutatingwebhookconfigurations from broad custom ClusterRole
assignments.
Rebind any remaining webhook management access only to dedicated platform
admin identities, and keep the scope and ownership of each assignment
documented.
Review access entries that use Kubernetes groups, and remove or narrow any
group mapping that reaches RBAC roles with webhook configuration write
access.
Remove webhook configuration management rights from workload service
accounts, CI/CD identities, and broadly deployed components unless there is a
defined and approved operational need.
Review each existing webhook configuration and narrow its rules,
namespaceSelector, objectSelector, and failure behavior so it applies
only to the required namespaces, resources, and operations. Avoid broad
patterns, and where availability risk must be reduced, use a fail to open policy
with a timeout shorter than 30 seconds only when allowing requests to continue
on webhook errors is acceptable. Required security checks must remain
enforced.
If the cluster still uses API_AND_CONFIG_MAP, remove any unnecessary
remaining aws-auth mappings that place IAM principals into Kubernetes groups
bound to webhook configuration write access.
Revalidate admission behavior after the change to confirm required controllers
still function and that webhook scope is not broad enough to increase API latency
or interfere with cluster operations.

## 4.1.12 Minimize access to the service account token creation (Manual)

Level: L1

Review all Role and ClusterRole definitions for access to the
serviceaccounts/token subresource, and remove that permission from any user,
group, CI/CD identity, or workload service account that does not have a documented
operational requirement. EKS access policies can also grant token creation
permissions, so remove or narrow unnecessary customer policy associations. Token
creation rights should remain limited to tightly controlled administrative or platform
identities, because projected service account tokens are usable Kubernetes credentials
and can also participate in workload identity flows such as EKS Pod Identity, or any
remaining IRSA configuration already in use.
Review Role and ClusterRole objects for access to
serviceaccounts/token, and remove that permission from broad operational
roles, CI/CD identities, default service accounts, and general workload service
accounts.
Reassign token creation rights only to approved administrative or platform
identities with a documented need to issue service account tokens.
Validate that required workload identity flows still function correctly for Pods that
use projected service account tokens, including EKS Pod Identity and any
approved IRSA configuration still present on the cluster.
Recheck RoleBinding and ClusterRoleBinding assignments to confirm no
unintended user, group, or service account still inherits token creation rights.
Give extra scrutiny to broadly deployed service accounts such as DaemonSets
because their tokens and permissions are present on every node where those
Pods run.
Where workloads do not need Kubernetes API access, set
automountServiceAccountToken: false at the Pod or ServiceAccount
to reduce default token exposure. This does not revoke token creation rights or
prevent explicitly projected workload identity tokens.

## 4.2.1 Prevent workloads from running privileged containers (Automated)

Level: L1

Configure Pod Security Admission on workload namespaces so privileged containers
are denied when new pods are created. For this control, baseline is sufficient to block
privileged containers, but restricted is the stronger setting for workload namespaces
when the applications can meet the additional pod hardening requirements. EKS pod
security documentation shows these controls being applied through namespace labels
and explains that multiple modes can be used together for enforcement, warning, and
audit visibility.
Label each workload namespace to enforce restricted, or use baseline where
restricted would break valid workloads. Add warn and audit labels during rollout so
violations are visible to users and audit logs while enforcement blocks new
noncompliant pods.
Set the variable $NAMESPACE to the namespace name being updated.

```text
kubectl label ns $NAMESPACE pod-security.kubernetes.io/enforce=restricted --overwrite
kubectl label ns $NAMESPACE pod-security.kubernetes.io/warn=restricted --overwrite kubectl label ns $NAMESPACE pod-security.kubernetes.io/audit=restricted --overwrite
```

Update workload manifests so regular containers, init containers, and ephemeral
containers either omit securityContext.privileged or explicitly set to
false. Under the Pod Security Standards, privileged containers are disallowed
for the baseline and restricted profiles, and the accepted values are unset or
false.
Redeploy or restart affected workloads after the manifest changes so
replacement pods are evaluated under the enforced namespace policy.
Changing a namespace to a more restrictive profile does not delete existing
pods, so remediation must include replacing any already admitted noncompliant
pods that were created before enforcement was applied.
Review system and platform namespaces separately before applying restrictive labels
broadly. Some platform components may require elevated permissions, but exceptions
should be isolated, documented, and limited to approved identities and namespaces.

## 4.2.2 Prevent pods from sharing the host process ID namespace (Automated)

Level: L1

Configure Pod Security Admission on workload namespaces so pods that request
spec.hostPID: true are denied at admission time. Use enforce for remediation
because it rejects violating pods. Use warn and audit as rollout and visibility controls,
but do not treat them as enforcement. For this control, baseline is sufficient because it
prohibits hostPID, while restricted provides stronger hardening for workload
namespaces that can meet the additional requirements.
Update each workload namespace with the restricted enforcement label.

```text
kubectl label ns $NAMESPACE pod-security.kubernetes.io/enforce=restricted --overwrite
```

If restricted is too disruptive for a valid workload namespace, enforce baseline as the
minimum profile for this specific control.

```text
kubectl label ns $NAMESPACE pod-security.kubernetes.io/enforce=baseline --overwrite
```

Add warn and audit during transition if you want visibility into violations before or
alongside enforcement.

```text
kubectl label ns $NAMESPACE pod-security.kubernetes.io/warn=restricted --overwrite kubectl label ns $NAMESPACE pod-security.kubernetes.io/audit=restricted --overwrite
```

Update workload manifests to remove spec.hostPID: true or explicitly set
spec.hostPID: false where you want the intended value to be clear. Then
redeploy the affected workloads so new pods are evaluated under the enforced
namespace policy.
In addition, check for already running pods that still use host PID sharing, because
changing a namespace to a more restrictive enforced profile does not delete existing
pods.

```text
kubectl get pods -A -o json | jq -r '
  .items[]
  | select(.spec.hostPID == true)
  | "\(.metadata.namespace)/\(.metadata.name)\thostPID=true"
'
```

Note: Exceptions should be documented, isolated by namespace or policy path, and
limited through Kubernetes RBAC and EKS access controls.

## 4.2.3 Require workload pods to run with hostIPC set to false (Automated)

Level: L1

Configure Pod Security Admission on workload namespaces so pods that request
spec.hostIPC: true are denied at admission time. For this control, baseline is
sufficient because it prohibits hostIPC, while restricted provides stronger hardening for
workload namespaces that can meet the additional requirements. Use enforce for
remediation because it rejects violating pods. Use warn and audit for rollout visibility,
but do not treat them as enforcement.
Configure each workload namespace to enforce the restricted profile.

```text
kubectl label ns $NAMESPACE pod-security.kubernetes.io/enforce=restricted --overwrite
```

If restricted is too disruptive for a valid workload namespace, enforce baseline as the
minimum profile for this specific control.

```text
kubectl label ns $NAMESPACE pod-security.kubernetes.io/enforce=baseline --overwrite
```

Add warn and audit during transition if you want visibility into violations before or
alongside enforcement.

```text
kubectl label ns $NAMESPACE pod-security.kubernetes.io/warn=restricted --overwrite kubectl label ns $NAMESPACE pod-security.kubernetes.io/audit=restricted --overwrite
```

Update workload manifests to remove spec.hostIPC: true or explicitly set
spec.hostIPC: false where you want the intended value to be clear. Then
redeploy the affected workloads so new pods are evaluated under the enforced
policy.
Note: Exceptions should be documented, isolated by namespace or policy path, and
limited through Kubernetes RBAC and EKS access controls.

## 4.2.4 Require workload pods to run with hostNetwork set to false (Automated)

Level: L1

Configure Pod Security Admission on workload namespaces so pods that request
spec.hostNetwork: true are denied at admission time. For this control, baseline is
sufficient because it prohibits hostNetwork, while restricted provides stronger
hardening for workload namespaces that can meet the additional requirements. Use
enforce for remediation because it rejects violating pods and use warn and audit for
visibility but do not treat them as enforcement.
Configure each workload namespace to enforce the restricted profile.

```text
kubectl label ns $NAMESPACE pod-security.kubernetes.io/enforce=restricted --overwrite
```

If restricted is too disruptive for a valid workload namespace, enforce baseline as the
minimum profile for this specific control.

```text
kubectl label ns $NAMESPACE pod-security.kubernetes.io/enforce=baseline --overwrite
```

Add warn and audit during rollout if you want visibility into violations, but do not rely
on them for remediation because they do not block pod creation.

```text
kubectl label ns $NAMESPACE pod-security.kubernetes.io/warn=restricted --overwrite kubectl label ns $NAMESPACE pod-security.kubernetes.io/audit=restricted --overwrite
```

Update manifests to remove spec.hostNetwork: true or explicitly set
spec.hostNetwork: false where you want the intended value to be clear.
Then redeploy the affected workloads so new pods are evaluated under the
enforced policy.
Note: Review required exceptions separately and restrict them to approved
platform namespaces or workloads. Pods configured with hostNetwork: true
can access IMDS, and in EKS Auto Mode, pods that require IMDS access on
managed instances must use hostNetwork: true. Before granting an
exception, supply required settings such as the AWS Region directly to the
workload where supported to avoid IMDS lookups.
In addition, check for existing pods that still use host networking because stricter
namespace policy does not remove existing pods.

```text
kubectl get pods -A -o json | jq -r '
  .items[]
  | select(.spec.hostNetwork == true)
  | "\(.metadata.namespace)/\(.metadata.name)\thostNetwork=true"
'
```

## 4.2.5 Require workload containers to set allowPrivilegeEscalation to false (Automated)

Level: L1

Configure Pod Security Admission on workload namespaces so containers that do not
explicitly set securityContext.allowPrivilegeEscalation=false are denied
at admission time. In EKS, use restricted for workload namespaces, or an equivalent
policy engine, because restricted requires allowPrivilegeEscalation=false.
Use enforce for actual remediation, since warn and audit only report violations and do
not block pod creation.
Configure each workload namespace to enforce the restricted profile.

```text
kubectl label ns $NAMESPACE pod-security.kubernetes.io/enforce=restricted --overwrite
```

Add warn and audit during rollout if you want visibility into violations before or alongside
enforcement.

```text
kubectl label ns $NAMESPACE pod-security.kubernetes.io/warn=restricted --overwrite kubectl label ns $NAMESPACE pod-security.kubernetes.io/audit=restricted --overwrite
```

Update workload manifests so every regular container, init container, and ephemeral
container explicitly sets:

```text
securityContext:
  allowPrivilegeEscalation: false
```

Place this setting under each container, not under spec.securityContext.
Redeploy the affected workloads so new pods are evaluated under the enforced
policy. For controller workloads, update the pod template in the Deployment,
DaemonSet, StatefulSet, Job, or CronJob so replacement pods inherit the
corrected setting. Recreate existing Jobs where the pod template cannot be
updated.
Review any exceptions separately since exemptions should be explicit rather
than assumed. Existing pods are not deleted automatically when a namespace is
tightened to a more restrictive profile, so check for already admitted pods that still
violate the restricted requirement and replace them after they are corrected.

## 4.3.1 Enable Network Policy enforcement for EKS Auto Mode (Automated)

Level: L1

Enable Network Policy enforcement for EKS Auto Mode by applying or updating the
amazon-vpc-cni ConfigMap in the kube-system namespace with enable-
network-policy-controller: true. There is no separate EKS cluster update
command for this setting in Auto Mode.
Create a file named enable-network-policy.yaml:

```text
apiVersion: v1
kind: ConfigMap
metadata:
  name: amazon-vpc-cni
  namespace: kube-system
data:
  enable-network-policy-controller: "true"
```

Apply the ConfigMap:

```text
kubectl apply -f enable-network-policy.yaml
```

Validate the setting:

```text
kubectl get configmap amazon-vpc-cni -n kube-system -o jsonpath='{.data.enable-network-policy-controller}{"\n"}'
```

After the controller is enabled, apply the required Kubernetes NetworkPolicy
resources or supported EKS network policy resources for the workloads that
need traffic restrictions. Enabling the controller provides enforcement capability,
but it does not create workload ingress or egress policy rules by itself. Test that
required connections, including DNS, succeed and prohibited connections are
blocked.
If required, configure NodeClass network policy behavior separately to set default
allow or default deny behavior and enable network policy event logging. Use
spec.networkPolicy: DefaultAllow or DefaultDeny and
spec.networkPolicyEventLogs: Enabled or Disabled. Ensure the intended
custom NodePool references that NodeClass. The built in system and general-purpose
NodePools cannot be modified. EKS Auto Mode supports these settings through
NodeClass, while CloudWatch export for network event logs is not supported.

## 4.3.2 Restrict workload traffic with Kubernetes Network Policies (Automated)

Level: L1

Create and apply Kubernetes NetworkPolicy, ApplicationNetworkPolicy, or
ClusterNetworkPolicy objects so every required workload is explicitly covered by
policy. Use namespace NetworkPolicy for workload Network and Transport layer
segmentation, use ApplicationNetworkPolicy when DNS egress filtering is
required, and use ClusterNetworkPolicy when a shared security posture must
apply across multiple namespaces or workload groups. EKS Auto Mode supports these
network policy patterns for pod traffic isolation and centralized network access controls.
Set default deny and then add only the ingress and egress rules needed for
approved traffic such as DNS, required service-to-service flows, and authorized
external destinations. Use specific selectors and destinations rather than broad
namespace, pod, IP, or domain patterns whenever possible.
If the policy uses DNS rules through ApplicationNetworkPolicy, schedule
the affected workloads on EKS Auto Mode EC2 instances and validate that
required DNS resolution and egress traffic still function as expected. DNS rules in
ApplicationNetworkPolicy apply only to workloads running on EKS Auto
Mode EC2 instances.
For shared cluster controls, define ClusterNetworkPolicy with the
appropriate tier, priority, subject selectors, and action. Use Admin tier deny rules
for controls that namespace teams should not be able to override, and use Pass
or namespace policies where teams should manage lower level application
traffic.
Rename any NetworkPolicy and ApplicationNetworkPolicy objects with
conflicting names in the same namespace, then confirm the corresponding
PolicyEndpoint objects reflect the intended rules.
After applying or updating policies, validate allowed and denied traffic paths with
representative workloads.

## 4.4.1 Mount secrets as files instead of environment variables (Manual)

Level: L1

Update workloads to consume secrets as mounted files instead of environment
variables. Replace env[].valueFrom.secretKeyRef and envFrom[].secretRef
usage with Kubernetes Secret volumes or the AWS Secrets and Configuration Provider
with the Secrets Store CSI Driver, and then update the application to read the secret
from the mounted file path. This reduces the chance of secret values appearing in logs
and aligns with the recommended file delivery pattern for EKS workloads.
For Kubernetes Secrets, mount the Secret as a volume and update the application
configuration to read from the mounted path rather than from environment variables.
Merge these fields into the existing Pod spec or controller Pod template, retaining the
container image and other required settings.

```text
volumes:
  - name: app-secret
    secret:
      secretName: app-secret
containers:
  - name: app
    volumeMounts:
      - name: app-secret
        mountPath: /etc/secrets
        readOnly: true
```

For secrets stored in AWS Secrets Manager or Parameter Store, use the Secrets
Store CSI Driver with ASCP to mount the values as files in the pod. Use EKS Pod
Identity or IRSA to scope access to only the secrets required by that workload,
and define the mounted objects and file names in a a SecretProviderClass
in the same namespace as the Pod.
Install and configure ASCP and the Secrets Store CSI Driver if they are not
already available. Auto Mode includes the Pod Identity Agent, but this does not
install the secrets integration. When using EKS Pod Identity, set
spec.parameters.usePodIdentity: "true" in the
SecretProviderClass.
After the change, redeploy the affected workloads and verify the application reads
secrets from the mounted file path. Include file permissions, mount paths, application
reload behavior, and rotation handling in validation because mounted files and
environment variables behave differently at runtime. For automatic refresh of external
secret files, enable the CSI Driver rotation feature and ensure the application reloads
changed files.

## 4.4.2 Use external secret storage for sensitive values (Manual)

Level: L1

Use AWS Secrets Manager or Systems Manager Parameter Store as the primary store
for application secrets. Update EKS workloads to retrieve those values through the AWS
Secrets and Configuration Provider with the Secrets Store CSI Driver, using IAM
through EKS Pod Identity or IRSA. This shifts encryption, access control, rotation, and
auditing to AWS rather than leaving those functions primarily in cluster Secret objects.
Create the required secrets in AWS Secrets Manager or Parameter Store, and
define least privilege IAM permissions so each workload identity can read only
the specific secrets it requires. Use SecureString for sensitive values stored in
Parameter Store.
Install and configure the Secrets Store CSI Driver and AWS Secrets and
Configuration Provider if they are not already present.
Update workloads to mount external secrets through a namespace
SecretProviderClass, and configure the application to read secrets from the
mounted file path.
Use EKS Pod Identity where possible for Auto Mode workloads, or IRSA where
that is the established access model. Auto Mode includes the Pod Identity Agent.
For ASCP to use EKS Pod Identity, set spec.parameters.usePodIdentity:
"true" in the SecretProviderClass.
Configure credential rotation in Secrets Manager and enable CSI automatic
refresh where required. Set mount paths and file permissions, and verify that
applications reload updated files. Enable synchronization to Kubernetes Secrets
only when needed, and protect any resulting copies with Kubernetes access
controls.

## 4.5.1 Use dedicated namespaces to separate workload boundaries (Manual)

Level: L1

Create dedicated namespaces for groups, applications, or environments that need
separate administrative scope, and move workloads out of the default namespace.
Strengthen each namespace boundary with targeted access, quotas, limits, service
accounts, and network policies, and reduce cluster permissions that bypass the
intended separation model. EKS Auto Mode manages more of the data plane
infrastructure, but namespace design, workload placement, access control, and
application governance remain customer responsibilities.
Create dedicated namespaces for each group, application, or environment that needs
its own administrative boundary.

```text
kubectl create namespace $NAMESPACE
```

Move user workloads out of the default namespace and into the appropriate
managed namespace.
Rebind access with namespace Role and RoleBinding objects and, where
used, scope EKS access policies to one or more specific namespaces instead of
the whole cluster. AmazonEKSAdminPolicy is typically associated with an
access scope of one or more namespaces, while
AmazonEKSClusterAdminPolicy grants administrator access to the cluster
when associated with cluster access scope.
Apply ResourceQuota, LimitRange, dedicated service accounts, and network
policies to reinforce namespace governance and traffic separation.
Remove unused namespaces after confirming their resources and data are no
longer required, and reduce unnecessary customer ClusterRoleBinding,
cluster access policy, or access entry assignments that bypass the intended
namespace boundary. Preserve access required by EKS Auto Mode platform
components.
When stronger isolation is required for mutually untrusted workloads, use separate
clusters or stronger isolation patterns rather than relying on namespaces alone. AWS
states that namespace based soft multitenancy provides logical separation, while the
cluster is the stronger security boundary.

## 4.5.2 Avoid deploying workloads in the default namespace (Automated)

Level: L1

Move user workloads out of the default namespace and place them in dedicated
namespaces that reflect the intended group, application, or environment boundary.
Namespaces are the core logical partition for soft multitenancy, but they only become
meaningful administrative boundaries when paired with access controls, service
accounts, quotas, limits, and network policies. EKS Auto Mode manages infrastructure
components such as compute, pod and service networking, load balancing, DNS, and
storage, but workload placement and namespace governance remain customer
responsibilities.
Create dedicated namespaces for each group, application, or environment that
needs its own administrative boundary.
Redeploy or migrate user workloads from default into the appropriate dedicated
namespace.
Update manifests, Helm values, GitOps definitions, and pipeline defaults so
namespaced resources use the intended namespace through
metadata.namespace or the deployment tool’s namespace setting and are not
created in default by omission.
Rework access with namespace based Kubernetes Role and RoleBinding
objects and, where EKS access entries are used, associate EKS access policies
to specific namespaces instead of the whole cluster.
Apply namespace governance such as ResourceQuota, LimitRange,
dedicated service accounts, and network policies so the namespace boundary
supports resource control, identity separation, and east west traffic isolation.
Remove unnecessary user workloads and broad operational access from default,
and use separate clusters rather than namespaces alone when stronger isolation
is required for less trusted workloads. Retain the default namespace and
required system resources.

## 5.1.1 Enable ECR enhanced scanning for EKS Auto Mode workload images (Automated)

Level: L1

Enable ECR enhanced scanning for the private registry in each Region that stores
images used by EKS Auto Mode workloads. Use registry scanning configuration rather
than repository scan on push configuration, because the repository
PutImageScanningConfiguration API is being deprecated in favor of registry
configuration. Enhanced scanning integrates ECR with Amazon Inspector to provide
automated and continuous scanning for operating system and programming language
package vulnerabilities.
Identify the ECR repositories and Regions that provide images to EKS Auto Mode
workloads. Use the image references from Kubernetes workloads to determine which
ECR repositories must be covered by enhanced scanning. Enable enhanced scanning
for the private registry in each applicable Region. When no rules are specified, ECR
sets enhanced scanning to continuous scanning for all repositories by default.

```text
aws ecr put-registry-scanning-configuration \
  --scan-type ENHANCED \
  --region $REGION_CODE
```

If your organization uses repository filters, configure rules so all repositories that
supply EKS Auto Mode workload images are included. The following example
continuously scans repositories with prod in the repository name.

```text
aws ecr put-registry-scanning-configuration \
  --scan-type ENHANCED \
  --rules '[{"repositoryFilters": [{"filter":"prod","filterType":"WILDCARD"}],"scanFrequency":"CONTINUOUS_SCAN"}]' \
  --region $REGION_CODE
```

For broader coverage, use a wildcard rule to continuously scan all repositories
that may supply EKS Auto Mode workloads.

```text
aws ecr put-registry-scanning-configuration \
  --scan-type ENHANCED \
  --rules '[{"repositoryFilters": [{"filter":"*","filterType":"WILDCARD"}],"scanFrequency":"CONTINUOUS_SCAN"}]' \
  --region $REGION_CODE
```

Push required images again if they are ineligible for scanning when enhanced
scanning is first enabled, and confirm that their scans complete.
After enabling enhanced scanning, review Amazon Inspector findings, prioritize
High and Critical vulnerabilities, rebuild or replace affected images, and redeploy
updated workload images to the EKS Auto Mode cluster. This makes scanning
part of the operational deployment control path rather than only a reporting
activity. ECR enhanced scanning also sends EventBridge events when findings
are created, updated, or closed, which can support alerting and remediation
workflows.

## 5.1.2 Enforce least privilege for ECR repositories storing EKS Auto Mode workload images (Manual)

Level: L1

Enforce least privilege access for ECR repositories used by EKS Auto Mode workload
images by separating image pull, image push, cross account access, and repository
administration into different IAM roles and policy scopes. Grant the EKS Auto Mode
Node IAM role only the ECR permissions needed to authenticate and pull images, such
as ecr:GetAuthorizationToken, ecr:BatchCheckLayerAvailability,
ecr:BatchGetImage, and ecr:GetDownloadUrlForLayer. Scope CI/CD and
administrator access to the specific repositories and actions they require, and review
both IAM identity based policies and ECR repository policies because ECR
authorization can be affected by both.
Separate ECR access by role. Use different roles for EKS Auto Mode runtime image
pulls, CI/CD image pushes, cross account repository access, and repository
administration.
Replace broad pull access with pull only permissions where possible. Attach a
narrower pull only policy to runtime pull roles instead of broader ECR access. For
EKS Auto Mode node roles, AmazonEC2ContainerRegistryPullOnly is the
managed policy AWS identifies for ECR image pull access. Attaching this policy
does not remove permissions granted by other policies. Remove unnecessary
existing grants after confirming image pulls still work, and preserve the node
role’s required non ECR permissions.

```text
aws iam attach-role-policy \
  --role-name $ROLE_NAME \
  --policy-arn arn:aws:iam::aws:policy/AmazonEC2ContainerRegistryPullOnly
```

Scope push and admin access to specific repositories. Limit CI/CD and admin
identities to the repository ARNs and ECR actions they actually need. Use
customer policies where the managed policy grants more access than the
specific build, release, or administration function requires. Where runtime pulls
must be restricted to approved repositories, use a customer policy with repository
ARNs for supported actions and a separate Resource: * statement for
ecr:GetAuthorizationToken.
Tighten repository policies only where needed. Use repository policies to grant
only required repository access, including approved cross account access, but
remember that ecr:GetAuthorizationToken must still come from IAM. An
allow list in a repository policy does not cancel broader IAM grants. Review
registry policies as well, and remove unnecessary permissions from each grant
source.

```text
aws ecr set-repository-policy \
  --repository-name $REPO_NAME \
  --policy-text file: //repo-policy.json \
  --region $REGION_CODE
```

Keep runtime pull roles limited to pull actions only. Do not give EKS Auto Mode
Node IAM roles push, delete, replication, lifecycle, or policy management rights
unless there is a documented operational requirement. Remove broad ECR
managed policies such as full access or power user from runtime pull roles when
pull only access is sufficient.
Retest image delivery after policy changes. Confirm EKS Auto Mode workloads can still
pull required images and that unauthorized identities can no longer push, delete, or
administer repositories outside their approved role.

## 5.1.3 Restrict EKS Auto Mode Node IAM role to ECR pull-only permissions (Manual)

Level: L1

Enforce pull only ECR access for the EKS Auto Mode Node IAM role by limiting the role
to the permissions required to authenticate to ECR and retrieve container image layers.
The EKS Auto Mode Node IAM role should use
AmazonEC2ContainerRegistryPullOnly or equivalent permissions, together with
the required EKS node permissions. Identify the EKS Auto Mode Node IAM role in
scope. Use the role configured in the cluster’s Auto Mode compute configuration or the
role used by the relevant custom NodeClass.
Attach the pull only managed policy to the EKS Auto Mode Node IAM role before
removing broader ECR policies. AmazonEC2ContainerRegistryPullOnly is the managed
policy fit for ECR image pulls and is one of the suggested policies for the EKS Auto
Mode Node IAM role.

```text
aws iam attach-role-policy \
  --role-name $ROLE_NAME \
  --policy-arn arn:aws:iam::aws:policy/AmazonEC2ContainerRegistryPullOnly
```

Remove broader ECR managed policies from the Node IAM role. Detach
AmazonEC2ContainerRegistryReadOnly,
AmazonEC2ContainerRegistryPowerUser,
AmazonEC2ContainerRegistryFullAccess, or similar broad policies from
the role when it only needs image pull access. ECR managed policies are
general purpose, and customer managed policies can further reduce permissions
for specific use cases.

```text
aws iam detach-role-policy \
  --role-name $ROLE_NAME \
  --policy-arn arn:aws:iam::aws:policy/AmazonEC2ContainerRegistryReadOnly
```

Remove or replace inline policies that add extra ECR permissions. Keep the EKS
Auto Mode Node IAM role limited to the pull path and remove repository listing,
repository policy reads, scan finding reads, push actions, delete actions, lifecycle
actions, and wildcard ecr:* access unless there is a documented operational
need.
Check repository and registry policies for unnecessary grants. Repository
policies should not reintroduce broader access for the EKS Auto Mode Node IAM
role, and ecr:GetAuthorizationToken must still be granted through IAM
even when a repository policy is used.

```text
aws ecr set-repository-policy \
  --repository-name $REPO_NAME \
  --policy-text file: //repo-policy.json \
  --region $REGION_CODE
```

Retest image pulls after the change. Confirm that EKS Auto Mode workloads can still
pull required private ECR images and that the Node IAM role no longer has broader
repository visibility, push, delete, or administrative access than required.

## 5.1.4 Restrict EKS Auto Mode workload images to approved registries (Manual)

Level: L1

Restrict EKS Auto Mode workload images to approved container registries by enforcing
image source controls at admission time, rather than relying only on CI/CD checks or
written standards. Enforcement is typically implemented with a policy admission
controller such as Kyverno, OPA Gatekeeper, or another validating admission path so
image references are checked before the workload is admitted. EKS Auto Mode
supports standard Kubernetes policy enforcement tools, making admission time registry
restrictions appropriate for Auto Mode workload governance.
Include internal ECR repositories, explicitly approved third party registries, and required
ECR registries for EKS add ons, platform components, security agents, and operational
tooling in the approved registry allowlist. EKS add on images are pulled from Region
specific ECR private repositories, and some security agents may require their registry to
be added to an allowed-container-registries admission policy before
deployment or update.
Configure Kyverno, Gatekeeper, or another validating admission path so image
registry source is checked before the workload is admitted. The policy should
match the registry hostname portion of the image reference and deny images
from registries that are not explicitly approved. Use exact hostname matching
and either require explicit registry hostnames or account for the default registry
when evaluating abbreviated image names.
Apply the policy to workload namespaces while accounting for system
namespaces and approved operational exceptions so required platform
components are not blocked. Use separate exception handling for vendor
agents, EKS add ons, and operational tools rather than weakening the global
allowlist.
Configure the admission controller to verify signed images and attested artifacts
when stronger supply chain controls are required. Registry allowlisting can stand
alone, while signature verification adds publisher and artifact integrity checks. For
EKS image verification patterns using AWS Signer and Notation, configure the
required Notation trust store and trust policy for the selected admission controller.

## 5.2.1 Use dedicated service accounts for EKS Auto Mode workload identities (Automated)

Level: L1

Use dedicated Kubernetes service accounts for EKS Auto Mode workloads and map
AWS access to those accounts through EKS Pod Identity, or IRSA where required.
Create one least privilege IAM role per application or permission boundary, update
workloads to reference the intended serviceAccountName, disable token
automounting where Kubernetes API access is not needed, and limit use of
hostNetwork: true because these pods can access node instance metadata. Auto
Mode already enforces IMDSv2 with a hop limit of one.
Create a dedicated Kubernetes service account for each application or distinct
AWS permission boundary instead of sharing the namespace default service
account.
Associate that service account with a least privilege IAM role by using EKS Pod
Identity where supported, or IRSA where Pod Identity is not supported or not
selected. For EKS Pod Identity, create an association between the Kubernetes
namespace, service account, and IAM role. The workload manifest must
reference that service account for the pod to receive the intended credentials.
Update workload manifests to set spec.serviceAccountName explicitly in the
pod specification or controller pod template so the intended service account is
always used.
Set automountServiceAccountToken: false for pods or service accounts
that do not need Kubernetes API access. This controls the default Kubernetes
API token mount, not the separate projected tokens used by EKS Pod Identity or
IRSA.
For EKS Pod Identity roles, restrict the trust relationship where appropriate using
Pod Identity session tags for cluster, namespace, and service account context.
EKS Pod Identity uses the pods.eks.amazonaws.com service principal and
supports conditions based on request tags such as Kubernetes namespace and
service account.
Recreate affected pods after updating their identity settings and verify that the
application uses the intended IAM role.

## 5.3.1 Encrypt EKS API data with customer managed KMS keys (Manual)

Level: L1

Configure the EKS Auto Mode cluster to use a customer managed KMS key for EKS
envelope encryption so Kubernetes API data is protected with a customer controlled key
encryption key. The key must already exist, be symmetric, support encrypt and decrypt
operations, be in the same Region as the cluster, and have permissions that allow EKS
to use it.
The associate-encryption-config operation does not create a KMS key and
does not encrypt arbitrary data directly. It associates an existing customer managed
KMS key to the cluster for envelope encryption. In the EKS API, the association can still
be expressed with resources:["secrets"], but for current EKS envelope
encryption, a customer managed key associated for Secrets is used as the key
encryption key for Kubernetes API data protected by envelope encryption.
Create or identify a customer managed symmetric KMS key that already exists in the
same Region as the EKS cluster and is allowed for EKS use. Associate that existing
KMS key to the cluster. Replace the variables with real values before running the
command.

```text
aws eks associate-encryption-config \
  --cluster-name $CLUSTER_NAME \
  --region $REGION_CODE \
  --encryption-config "[{\"resources\":[\"secrets\"],\"provider\": {\"keyArn\":\"${KEY_ARN}\"}}]"
```

Wait for the cluster update to complete with status Successful, then recheck the
cluster configuration and confirm that cluster.encryptionConfig contains
resources set to secrets and the expected provider.keyArn. The update runs
asynchronously and should be verified before the remediation is considered
complete.
Keep the associated KMS key enabled and protected from accidental deletion. Do not
delete or disable the key while the cluster depends on it, because the cluster can
become degraded or unrecoverable if the key is no longer available.

## 5.4.1 Enable private EKS API access and restrict public access to approved CIDRs (Automated)

Level: L1

Enable private endpoint access for the EKS Kubernetes API server and restrict public
endpoint access to approved CIDR ranges. Private access allows Kubernetes API
requests from within the cluster VPC to use the private endpoint. If public access
remains enabled, public access CIDRs should be limited to trusted source ranges
instead of allowing all internet addresses.
Before enabling private access, confirm that the VPC has enableDnsHostnames and
enableDnsSupport set to true, its DHCP options include AmazonProvidedDNS,
and the cluster security group permits required HTTPS access on port 443.
Use the following command to enable private access and restrict public access to an
approved CIDR. Do not include spaces after the commas in --resources-vpc-
config. Before running it, replace the documentation example 203.0.113.5/32 with
your actual approved public source CIDR.

```text
aws eks update-cluster-config \
  --name $CLUSTER_NAME \
  --region $REGION_CODE \
  --resources-vpc-config endpointPrivateAccess=true,endpointPublicAccess=true,publicAccessCidrs="203.0.113.5/32"
```

Use the following checks to validate the endpoint access configuration after
Add only the CIDR ranges required for approved access paths.
After the update completes with status Successful, rerun the audit command.
Confirm private access is enabled.
Confirm public access is enabled only as intended.
Confirm the public CIDR list does not include unrestricted ranges such as
0.0.0.0/0 or ::/0 when public access is enabled.
Test Kubernetes API connectivity from the VPC and each approved
administration path.
Remember that EKS API endpoint access remains a cluster endpoint configuration
setting, even when EKS Auto Mode automates other cluster networking functions.

## 5.4.2 Enable private only EKS API access and disable public endpoint access (Automated)

Level: L1

Enable private endpoint access and disable public endpoint access for the EKS
Kubernetes API server. This removes direct internet reachability to the public API
endpoint and requires cluster administration through the cluster VPC or a connected
private network such as VPN, Transit Gateway, Direct Connect, or an approved
management host inside the VPC. EKS allows public and private endpoint access to be
configured separately.
Before applying this change, confirm that administrators, CI/CD runners, and
operational tooling can reach the Kubernetes API through the private access
path. If private access is currently disabled, enable it first while retaining the
existing public access configuration, then test the private path before disabling
public access.
Confirm that enableDnsHostnames and enableDnsSupport are true for the
VPC, the DHCP options include AmazonProvidedDNS, and the cluster security
group permits required HTTPS access on port 443 from approved private
sources.
Apply the private only endpoint configuration:

```text
aws eks update-cluster-config \
  --name $CLUSTER_NAME \
  --region $REGION_CODE \
  --resources-vpc-config endpointPrivateAccess=true,endpointPublicAccess=false
```

After the update completes with status Successful, rerun the audit command and
confirm endpointPrivateAccess is true and endpointPublicAccess is
false.

## 5.4.3 Deploy EKS Auto Mode nodes only in private subnets (Manual)

Level: L1

For EKS Auto Mode nodes placed in public subnets, remediate by updating the
NodeClass and NodePool design so Auto Mode provisions nodes only in private
subnets. In EKS Auto Mode, subnet placement is controlled through NodeClass
subnetSelectorTerms, and NodePools reference the NodeClass that defines the
infrastructure configuration. If existing nodes were created from a NodeClass that
selects public subnets, create or update a custom NodeClass that selects only private
subnets, then move workloads to NodePools that reference the corrected NodeClass.
Create or update the custom NodeClass so subnetSelectorTerms selects
only private subnet IDs or private subnet tags. Do not edit the built in default
NodeClass or NodePools. Ensure the custom NodeClass node role has the
required EC2 access entry and AmazonEKSAutoNodePolicy association.
Confirm the selected subnets do not auto assign public IPv4 addresses and their
route tables do not send 0.0.0.0/0 or ::/0 directly to an Internet Gateway.
Set spec.advancedNetworking.associatePublicIPAddress to false
in the custom NodeClass.
If outbound access is required, route it through a NAT gateway, egress only
gateway for IPv6, or required VPC endpoints. ECR image pulls from private
subnets require NAT or the required ECR and S3 VPC endpoints.
Update or create custom NodePools that reference the corrected NodeClass,
then move workload scheduling to those NodePools. Replace existing public
subnet nodes and verify their replacements before considering remediation
complete.
After workloads are stable, retire any NodePools or NodeClass configurations
that still select public subnets. Disable built in NodePools through the EKS
compute configuration if they still permit public subnet placement. Disabling them
drains and terminates their nodes, so plan replacement capacity first.
A private subnet design for Auto Mode nodes does not automatically make the EKS API
endpoint private. API endpoint access should be evaluated separately through the
cluster endpoint access settings.

## 5.4.4 Use TLS certificates for EKS Auto Mode load balancer listeners (Manual)

Level: L1

Configure every client facing EKS Auto Mode load balancer listener that terminates
encrypted connections to use HTTPS or TLS with a valid certificate so client to load
balancer traffic is encrypted in transit. For NLB backed Service resources, add the ACM
certificate ARN and encrypted listener ports in the Service annotations. For ALB backed
Ingress resources, configure HTTPS listener behavior through IngressClassParams
and associate the required ACM certificate ARN using certificateARNs. If
encryption is required beyond the load balancer, implement backend TLS separately
because listener TLS alone protects only the client facing connection.
Add a valid ACM certificate to each client facing NLB or ALB listener that should
serve encrypted traffic.
For NLB Services, set service.beta.kubernetes.io/aws-load-
balancer-ssl-cert to the ACM certificate ARN and
service.beta.kubernetes.io/aws-load-balancer-ssl-ports to the
required listener ports.
For ALB Ingress, configure the associated IngressClassParams with
spec.certificateARNs for the required HTTPS listener configuration.
Remove unnecessary plaintext listeners or configure ALB HTTP listeners to
redirect to HTTPS. Apply an approved TLS security policy to encrypted listeners.
Replace, renew, or reassign expired, missing, or mismatched certificates before
they affect client access.
Implement backend TLS separately where encryption is required from the load
balancer to the backend target.
Apply changes through the Kubernetes configuration managed by Auto Mode, then
validate the deployed listener and certificate with a client connection.

## 5.5.1 Use EKS access entries for IAM principal Kubernetes access (Automated)

Level: L1

Configure the cluster to use EKS access entries for IAM principal access management,
then create and scope access entries for each required IAM role or user. For EKS Auto
Mode, access entries should be the primary access model because Auto Mode uses
access entries and they cannot be disabled. An existing Auto Mode cluster already
supports access entries, so no authentication mode update is needed to create them.
Moving from CONFIG_MAP to API_AND_CONFIG_MAP is the recommended transition
path when legacy mappings still need to be preserved during migration before enabling
Auto Mode.
Only for a cluster currently using CONFIG_MAP that is being prepared for Auto Mode,
update the authentication mode to API_AND_CONFIG_MAP. Skip this command for an
existing Auto Mode cluster. A cluster using API cannot revert to
API_AND_CONFIG_MAP.

```text
aws eks update-cluster-config \
  --name $CLUSTER_NAME \
  --region $REGION_CODE \
  --access-config authenticationMode=API_AND_CONFIG_MAP
```

Create an access entry for each IAM principal that needs Kubernetes access and does
not already have one. Each access entry maps one existing IAM role or IAM user to
cluster access. Prefer IAM roles with temporary credentials. Use the IAM role ARN, not
an STS assumed role session ARN.

```text
aws eks create-access-entry \
  --cluster-name $CLUSTER_NAME \
  --principal-arn $PRINCIPAL_ARN \
  --region $REGION_CODE
```

This command creates a STANDARD entry by default. It still needs an access
policy or matching RBAC authorization.
Associate the required EKS access policies to the access entry, or map the principal to
Kubernetes groups and authorize it through RBAC objects such as Roles,
ClusterRoles, RoleBindings, and ClusterRoleBindings. Scope access to
specific namespaces where possible.

```text
aws eks associate-access-policy \
  --cluster-name $CLUSTER_NAME \
  --principal-arn $PRINCIPAL_ARN \
  --policy-arn $ACCESS_POLICY_ARN \
  --access-scope type=namespace,namespaces=$NAMESPACE \
  --region $REGION_CODE
```

Use cluster access only where it is required. For application teams or namespace
limited operators, prefer namespace access scopes or Kubernetes RBAC group
mappings instead of broad cluster permissions.
Validate access using the intended IAM principal before removing migrated
ConfigMap mappings. Do not modify the automatically configured Auto Mode
access entries.
