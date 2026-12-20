# Remediation steps - CIS Amazon Elastic Kubernetes Service (EKS) Benchmark v2.1.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 2.1.1 Enable EKS control plane logging (Automated)

Level: L1

From Console:
1. For each EKS Cluster in each region;
2. Go to Amazon Elastic Kubernetes Service \> Clusters \> CLUSTER_NAME \>
Observability \> Control plane logging
3. Click Manage logging to configure logging.
4. Ensure that all five log types are toggled to Enabled and Save Changes.
• API server: Enabled
• Audit: Enabled
• Authenticator: Enabled
• Controller manager: Enabled
• Scheduler: Enabled
5. Click 'Save Changes'.
From the AWS CLI:
1. For each EKS Cluster in each region:

```text
aws eks update-cluster-config \
  --name $CLUSTER_NAME \
  --region $REGION_CODE \
  --logging '{"clusterLogging":[{"types":["api","audit","authenticator","controllerManager","scheduler"],"enabled":true}]}'
```

After the update completes, repeat the audit command to confirm that all five log types
are enabled.

## 3.1.1 Ensure that the kubeconfig file permissions are set to 644 or more restrictive (Automated)

Level: L1

Run the below command (based on the file location on your system) on the each worker
node. For example,

```text
chmod 644 <kubeconfig file>
```

## 3.1.2 Ensure that the kubeconfig file ownership is set to root:root (Automated)

Level: L1

Run the below command (based on the file location on your system) on each worker
node.
For example,

```text
chown root:root <proxy kubeconfig file>
```

## 3.1.3 Ensure that the kubelet configuration file has permissions set to 644 or more restrictive (Automated)

Level: L1

Run the following command (using the config file location identified in the Audit step)

```text
chmod 644 /etc/kubernetes/kubelet/config.json
```

## 3.1.4 Ensure that the kubelet configuration file ownership is set to root:root (Automated)

Level: L1

Run the following command (using the config file location identified in the Audit step)

```text
chown root:root /etc/kubernetes/kubelet/config.json
```

## 3.2.1 Ensure kubelet anonymous authentication is disabled (Automated)

Level: L1

If the audit returns true, the worker node is allowing anonymous requests to the
kubelet and should be treated as noncompliant. If the result is null or the field is
missing, first confirm the configz response is complete, because Kubernetes
identifies that endpoint as the view of the kubelet’s final actuated configuration. Once
the result is validated, remediation in EKS should be performed through the supported
node provisioning or node update workflow, not by directly editing the kubelet config file
on the host.
Remediation of new cluster
When creating a new EKS cluster or node group, the goal is to ensure worker nodes
join the cluster with kubelet anonymous authentication already disabled. This is done by
defining the setting in the bootstrap configuration that EKS applies during node creation.
• Define authentication.anonymous.enabled: false in the worker node
bootstrap configuration so the setting is present when nodes first join the cluster.
• Use a custom launch template when kubelet customization is required at cluster
or node group creation time.
• Place the setting in the supported bootstrap path, such as launch template user
data or NodeConfig, so it becomes part of the node’s durable build
configuration.
• Validate the live effective kubelet configuration after deployment to confirm the
setting resolves to false.
Remediation of existing running cluster
For an existing EKS cluster, the objective is to change the node launch configuration
and then replace the current nodes so the corrected kubelet setting is applied
consistently across the node group. This ensures the fix is durable and survives restart,
scale-out, and node replacement events.
• Update the custom launch template or equivalent node bootstrap configuration so
the effective kubelet setting becomes
authentication.anonymous.enabled: false.
• Apply a new version of the same custom launch template to the managed node
group so EKS launches replacement nodes with the corrected configuration. If
the node group was created without a custom launch template, create a
replacement node group with one and migrate workloads instead. Do not modify
the EKS generated launch template.
• Replace or roll the existing nodes so the running fleet is rebuilt from the updated
launch configuration.
• Re-audit the replacement nodes using the live kubelet configuration to confirm
the effective value is false.
Note: Even though it is tempting to do so, direct edits to the kubelet config file on EKS
worker nodes are discouraged because EKS applies kubelet settings through bootstrap
user data and launch configuration, and the effective kubelet values can be influenced
by multiple configuration sources. As a result, a host-level edit may be overridden, may
not match the live actuated configuration, and can be lost when the node is recycled or
replaced.

## 3.2.2 Ensure kubelet authorization mode is set to Webhook (Automated)

Level: L1

If the audit returns AlwaysAllow, the worker node is permitting kubelet requests
without webhook based authorization and should be treated as noncompliant. If the
result is null or the field is missing, first confirm the configz response is complete,
because Kubernetes identifies that endpoint as the view of the kubelet’s final actuated
configuration. Once the result is validated, remediation in EKS should be performed
through the supported node provisioning or node update workflow, not by directly
editing the kubelet config file on the host. AWS documents that EKS merges managed
node bootstrap user data unless a custom AMI ID is specified, treats kubelet
authorization as a managed field in EKS tooling, and applies launch template
updates to running managed node groups by recycling nodes.
Remediation of new cluster
When creating a new EKS cluster or node group, the goal is to ensure worker nodes
join the cluster with kubelet authorization already set to Webhook. This is done by
defining the setting in the bootstrap configuration that EKS applies during node creation.
• Define authorization.mode: Webhook in the worker node bootstrap
configuration so the setting is present when nodes first join the cluster.
• Use a custom launch template when kubelet customization is required at cluster
or node group creation time. AWS documents launch templates as the supported
path for deeper managed node customization.
• Place the setting in the supported bootstrap path, such as launch template user
data or NodeConfig, so it becomes part of the node’s durable build
configuration.
• Validate the live effective kubelet configuration after deployment to confirm the
setting resolves to Webhook.
Remediation of existing running cluster
For an existing EKS cluster, the objective is to change the node launch configuration
and then replace the current nodes so the corrected kubelet setting is applied
consistently across the node group. This ensures the fix is durable and survives restart,
scale out, and node replacement events.
• Update the custom launch template or equivalent node bootstrap configuration so
the effective kubelet setting becomes authorization.mode: Webhook.
• Apply a new version of the same custom launch template to the managed node
group so EKS launches replacement nodes with the corrected configuration.
• Replace or roll the existing nodes so the running fleet is rebuilt from the updated
launch configuration. AWS states that when a node group is updated to a newer
launch template version, every node is recycled to match that version.
• Re audit the replacement nodes using the live kubelet configuration to confirm
the effective value is Webhook.
If the managed node group was created without a custom launch template, create a
replacement node group with the required configuration and migrate workloads. Do not
modify the launch template automatically generated by EKS.
Note: Even though it is tempting to do so, direct edits to the kubelet config file on EKS
worker nodes are discouraged because EKS applies kubelet settings through bootstrap
user data and launch configuration, while Kubernetes allows effective values to be
influenced by multiple configuration sources. As a result, a host level edit may be
overridden, may not match the live actuated configuration, and can be lost when the
node is recycled or replaced.

## 3.2.3 Ensure the kubelet X.509 client CA file is configured (Automated)

Level: L1

If the audit shows that the kubelet X.509 client CA file is not configured, the worker node
should be treated as noncompliant. If the result is empty, null, or missing, first confirm
the inspection reflects the effective node configuration. In Amazon EKS, remediation
should be performed through the supported node provisioning or node update workflow,
because AWS documents that kubelet authentication is a field set by eksctl that
cannot be overwritten through kubeletExtraConfig, and launch templates are the
supported path for deeper managed node customization.
Remediation of new cluster
When creating a new EKS cluster or node group, the goal is to ensure each worker
node starts with a trusted client CA bundle already present and with the kubelet
configured to use it for certificate based client authentication.
• Use the cluster CA provided through the standard EKS node bootstrap. For
nodes initialized by nodeadm, ensure
spec.cluster.certificateAuthority contains the correct cluster CA data
and remove overrides that clear or replace
authentication.x509.clientCAFile.
• Use a custom launch template if bootstrap customization is required, since AWS
uses launch templates for deeper managed node configuration.
• Use a custom AMI or equivalent bootstrap customization, when needed, to place
the CA bundle on the node and set authentication.x509.clientCAFile
to that file path. AWS notes that with a custom AMI, you are responsible for the
required bootstrap logic.
• Validate after deployment that the node has the CA file at the expected path and
that the kubelet is using the intended authentication configuration.
Remediation of existing running cluster
For an existing EKS cluster, the objective is to update the node launch configuration so
future nodes include the required client CA bundle and kubelet reference, then replace
the current nodes so the change is applied consistently across the node group.
• Prepare an updated custom launch template, and a new custom AMI if required,
that places the CA bundle on the node and configures kubelet to use it.
• If the managed node group already uses a custom launch template, update it to a
new version of the same launch template so EKS can roll the node group to that
configuration.
• If the managed node group was not created with a launch template, build a new
node group with the required launch template or custom AMI path and migrate
workloads to it. A new node group is also required when switching between
specifying an AMI ID in the launch template and not specifying one.
• Re audit the replacement nodes to confirm the client CA file is now configured
through the intended node build path.
Note: Even though it is tempting to do so, direct edits to the kubelet config file on EKS
worker nodes are discouraged because node behavior is applied through bootstrap,
launch configuration, and managed node replacement workflows, so host level edits can
be lost when nodes are recycled or replaced.

## 3.2.4 Ensure the kubelet read-only port is disabled (Automated)

Level: L1

If the audit returns a nonzero readOnlyPort, the worker node is exposing the kubelet
read-only service and should be treated as noncompliant. If the field is missing from
configz, first confirm whether it is simply omitted because the effective value is 0,
since the kubelet configuration schema defines readOnlyPort as the unauthenticated
read only service and states that 0 disables it. Once a noncompliant state is confirmed,
remediation in EKS should be performed through the supported node provisioning or
node update workflow, not by directly editing the kubelet config file on the host. AWS
documents that managed node customization is applied through launch templates and
bootstrap logic, and that updating a managed node group to a new launch template
version replaces the nodes to match that configuration.
Remediation of new cluster
When creating a new EKS cluster or node group, the goal is to ensure worker nodes
start with the kubelet read only service disabled in the effective kubelet configuration. In
practice, that means setting the node bootstrap configuration so readOnlyPort
resolves to 0 from the time the node joins the cluster.
• Define the kubelet configuration so readOnlyPort: 0, which disables the
unauthenticated read only kubelet service.
• Use a custom launch template when kubelet customization is required at cluster
or node group creation time, because AWS uses launch templates for deeper
managed node customization.
• Place the setting in the supported bootstrap path, such as launch template user
data, NodeConfig, or a custom AMI workflow when needed, so it becomes part
of the node’s durable build configuration.
• Validate after deployment that the live kubelet configuration reflects the intended
state and that the read-only service is not enabled on the node.
Remediation of existing running cluster
For an existing EKS cluster, the objective is to update the node launch configuration so
replacement nodes start with the kubelet read only service disabled, then roll or replace
the current nodes so the corrected state is applied consistently across the node group.
This makes the fix durable across restart, scale out, and node replacement events.
• Update the custom launch template or equivalent node bootstrap configuration so
the effective kubelet setting resolves to readOnlyPort: 0.
• Apply the updated launch template version to the managed node group so EKS
launches replacement nodes with the corrected configuration. This must be a
new version of the same custom launch template used by the node group. If the
node group was created without a custom launch template, create a replacement
node group with one and migrate workloads.
• Replace or roll the existing nodes so the running fleet is rebuilt from the updated
launch configuration, because AWS applies node group configuration changes by
replacing nodes.
• Re audit the replacement nodes using the live kubelet configuration and, if
needed, confirm that no service is listening on the read only kubelet port.
Note: Even though it is tempting to do so, direct edits to the kubelet config file on EKS
worker nodes are discouraged because EKS applies node behavior through managed
bootstrap, launch templates, and node replacement workflows. A host level edit can
therefore be overridden, may not reflect the final actuated kubelet configuration, and
can be lost when the node is recycled or replaced.

## 3.2.5 Ensure the kubelet iptables utility chains are enabled (Automated)

Level: L1

If the audit returns false, the worker node is not keeping kubelet iptables utility chains
enabled and should be treated as noncompliant. If the result is null or the field is
missing, first confirm the configz response is complete, because Kubernetes identifies
that endpoint as the view of the kubelet’s final actuated configuration, and the kubelet
configuration schema defines makeIPTablesUtilChains with a default of true.
Once the result is validated, remediation in EKS should be performed through the
supported node provisioning or node update workflow, not by directly editing the kubelet
config file on the host. AWS documents that managed node customization is applied
through launch templates and bootstrap logic, and that managed node group updates to
a new launch template version replace the nodes to match that configuration.
Remediation of new cluster
When creating a new EKS cluster or node group, the goal is to ensure worker nodes
start with kubelet iptables utility chains enabled as part of the node’s baseline
configuration. In practice, that means setting the node bootstrap configuration so
makeIPTablesUtilChains resolves to true when the node joins the cluster. AWS
documents launch templates as the supported path for deeper managed node
customization, including bootstrap arguments and custom node configuration.
• Define the kubelet configuration so makeIPTablesUtilChains: true, which
keeps kubelet iptables utility chain creation enabled.
• Use a custom launch template when kubelet customization is required at cluster
or node group creation time, because AWS uses launch templates for deeper
managed node customization.
• Place the setting in the supported bootstrap path, such as launch template user
data, NodeConfig, or a custom AMI workflow when needed, so it becomes part of
the node’s durable build configuration.
• Validate after deployment that the live kubelet configuration reflects the intended
state.
Remediation of existing running cluster
For an existing EKS cluster, the objective is to update the node launch configuration so
replacement nodes start with kubelet iptables utility chains enabled, then roll or
replace the current nodes so the corrected state is applied consistently across the node
group. This makes the fix durable across restart, scale out, and node replacement
events. AWS documents that managed node groups can be updated to a newer version
of the same launch template, and that launch template changes are applied by
replacing the nodes.
• Update the custom launch template or equivalent node bootstrap configuration so
the effective kubelet setting resolves to makeIPTablesUtilChains: true.
• Apply the updated launch template version to the managed node group so EKS
launches replacement nodes with the corrected configuration. If the node group
was created without a custom launch template, create a replacement node group
with one and migrate workloads.
• Replace or roll the existing nodes so the running fleet is rebuilt from the updated
launch configuration.
• Re audit the replacement nodes using the live kubelet configuration to confirm
the effective value is true.
Note: Even though it is tempting to do so, direct edits to the kubelet config file on EKS
worker nodes are discouraged because AWS applies node behavior through bootstrap
user data, launch configuration, and managed node replacement workflows. A host
level edit can therefore be overridden, may not reflect the final actuated kubelet
configuration, and can be lost when the node is recycled or replaced.

## 3.2.6 Ensure the kubelet event recording QPS is set to an appropriate value (Automated)

Level: L1

If the audit shows eventRecordQPS is set too low, the worker node may throttle useful
event creation during burst conditions and should be adjusted. If the value is 0,
Kubernetes defines that as no limit enforced, so it should be used only when the
additional event volume is intentional and downstream capacity has been considered. If
the field is missing or null, first confirm the configz response is complete, because
Kubernetes identifies configz as the view of the kubelet’s final actuated configuration.
Remediation should be made through the supported node provisioning or node update
workflow, not by directly editing the kubelet config file on the host, because AWS
applies deeper node customization through launch templates and bootstrap user data.
Remediation of new cluster
When creating a new EKS cluster or node group, set eventRecordQPS so worker
nodes capture useful events without creating unnecessary downstream load.
Kubernetes defines the default as 50 and 0 as unlimited, so the starting point is usually
the default unless observed event loss justifies a different value. Apply this through
supported node configuration such as launch template based bootstrap customization.
• Define eventRecordQPS in the node bootstrap configuration so the intended
rate limit is applied when nodes join the cluster.
• Start from the default of 50 unless measured event loss or burst conditions justify
a change.
• Avoid 0 unless unlimited event creation is intentional and monitored, because it
removes the kubelet-side rate limit entirely.
• Use a custom launch template or equivalent supported node customization path
when this setting must be enforced as part of node build or bootstrap behavior.
• Validate after deployment that the live kubelet configuration reflects the intended
eventRecordQPS value.
Remediation of existing running cluster
For an existing EKS cluster, update the node launch configuration so replacement
nodes start with the corrected eventRecordQPS value, then roll or replace the current
nodes so the change is applied consistently across the node group. AWS documents
that when a managed node group uses your custom launch template, updating to a new
version of that template recycles all nodes in the group to match the new configuration.
• Update the custom launch template or equivalent bootstrap configuration so the
effective kubelet setting resolves to the intended eventRecordQPS value.
• Raise the value when relevant events are being throttled lower it when event
volume is excessive avoid 0 unless unlimited event creation is justified and
downstream impact is understood.
• Apply the new launch template version to the managed node group so EKS
replaces nodes with the corrected configuration.
• If the existing node group was not created with a custom launch template, build a
new node group with the required configuration and migrate workloads to it,
because AWS says those existing groups cannot be updated directly to use a
custom launch template.
• Re audit the replacement nodes against the live kubelet configuration and
confirm the new value provides the intended balance between event capture and
downstream load.
Note: Even though it is tempting to do so, direct edits to the kubelet config file on EKS
worker nodes are discouraged because the effective kubelet configuration can come
from multiple sources, and AWS applies node behavior through bootstrap user data and
launch configuration. A host level edit can therefore be overridden and lost when the
node is recycled or replaced.

## 3.2.7 Ensure the kubelet client certificate rotation is enabled when client certificates are used (Automated)

Level: L1

Apply this remediation only to nodes that use client certificates for kubelet
authentication. If the audit returns false, the worker node is not configured to rotate its
kubelet client certificate and should be treated as noncompliant. If the field is not
present, confirm the effective configuration before treating rotation as disabled. Do not
change an IAM token authentication configuration solely to enable this setting.
Remediation of new cluster
When creating a new EKS cluster or node group, the goal is to ensure worker nodes
start with kubelet client certificate rotation enabled if the nodes use client certificates.
This should be applied through the supported node bootstrap and launch configuration
path rather than as a host level edit, because AWS documents launch templates as the
mechanism for deeper managed node customization.
• Set rotateCertificates: true in the worker node’s kubelet configuration.
• Confirm that the cluster supports approval and signing of kubelet client certificate
requests.
• For managed node groups, use a custom launch template when this setting must
be supplied through node bootstrap configuration. For self managed nodes, apply
it through their provisioning workflow.
• Apply the setting through the supported bootstrap path, not by editing the host
after deployment.
• Verify the live kubelet configuration shows rotation enabled.
Remediation of existing running cluster
For an existing EKS cluster, the objective is to update the node launch configuration so
replacement nodes start with kubelet client certificate rotation enabled, then replace the
current nodes so the corrected state is applied consistently across the node group.
AWS documents that when a managed node group was created with your own launch
template, you can update it to a new version of that same template, and all nodes in the
group are recycled to match the new configuration.
• Update the launch template or bootstrap configuration so
rotateCertificates: true is applied.
• Roll the managed node group so replacement nodes launch with the corrected
setting. For self managed nodes, replace nodes through their provisioning
workflow.
• If the node group was not created from your own launch template, create a new
node group with the required configuration and migrate workloads.
• Re audit replacement nodes to confirm client certificate rotation is enabled.
Note: Even though it is tempting to do so, direct edits to the kubelet config file on EKS
worker nodes are discouraged because AWS applies durable node behavior through
launch templates and node replacement workflows. A host level change can be
bypassed by the node’s launch configuration and lost when the node is recycled or
replaced.

## 3.2.8 Ensure serverTLSBootstrap and RotateKubeletServerCertificate are enabled (Automated)

Level: L1

If the audit shows serverTLSBootstrap is false, the kubelet is not entering the
Kubernetes certificates API workflow for its serving certificate and the node should be
treated as noncompliant. If RotateKubeletServerCertificate is false, the
related server certificate rotation support is not being preserved. If either field is missing,
first confirm the configz response is complete, because Kubernetes identifies that
endpoint as the view of the kubelet’s final actuated configuration. For an omitted feature
gate, verify the effective default before deciding that rotation is disabled. Remediation
should be performed through the supported node provisioning or node update workflow,
not by directly editing the kubelet config file on the host, because AWS applies durable
node behavior through launch templates, merged user data, and managed node
replacement workflows. AWS also documents that serverTLSBootstrap is a
managed kubelet field in eksctl, and warns that when custom featureGates are
provided you should explicitly include RotateKubeletServerCertificate=true or
it will be unset.
Remediation of new cluster
When creating a new EKS cluster or node group, the goal is to ensure the kubelet starts
with serving certificate bootstrap enabled and the related rotation support preserved. As
the two settings work together, serverTLSBootstrap=true places the kubelet on
the CSR based serving certificate workflow, while
RotateKubeletServerCertificate=true keeps the required rotation feature
enabled when feature gates are managed. AWS documents launch templates as the
supported path for deeper managed node customization.
• Set serverTLSBootstrap: true in the worker node kubelet configuration.
When using eksctl, preserve its managed setting serverTLSBootstrap cannot
be overridden through kubeletExtraConfig.
• Ensure featureGates.RotateKubeletServerCertificate: true is
included, especially if custom feature gates are supplied.
• Apply both settings through the supported bootstrap path, such as your launch
template based node configuration, rather than by changing the host after
deployment.
• Verify the live kubelet configuration shows both settings enabled.
• Confirm that serving certificate requests are approved and signed successfully.
Remediation of existing running cluster
For an existing EKS cluster, the objective is to update the node launch configuration so
replacement nodes start with both serving certificate bootstrap and rotation support
enabled, then replace the current nodes so the corrected state is applied consistently
across the node group. AWS documents that when a managed node group uses your
own launch template, updating to a new version of that same launch template recycles
all nodes to match the new configuration.
• Update the launch template or equivalent bootstrap configuration so
serverTLSBootstrap: true is applied.
• Add or preserve featureGates.RotateKubeletServerCertificate:
true if custom feature gates are present.
• Roll the managed node group so replacement nodes launch with the corrected
settings.
• If the node group was not created from your own launch template, create a new
node group with the required configuration and migrate workloads, because AWS
says existing node groups without a custom launch template cannot be updated
directly that way.
• Re-audit replacement nodes to confirm both settings are enabled in the live
kubelet configuration.
Note: Even though it is tempting to do so, direct edits to the kubelet config file on EKS
worker nodes are discouraged because Amazon EKS merges required user data for
managed nodes, says not to include commands that start or modify kubelet in that
merged user data path, and applies durable configuration changes through launch
template updates and node replacement. A host level change can therefore be
overridden and lost when the node is recycled or replaced. When a custom AMI ID is
specified in the launch template, EKS does not merge its user data the custom
bootstrap must supply the required configuration.

## 4.1.1 Ensure that the cluster-admin role is only used where required (Manual)

Level: L1

Review each ClusterRoleBinding identified by the audit that grants the Kubernetes
cluster-admin ClusterRole, and determine whether the listed user, group, or service
account still requires full cluster administrative access. In Amazon EKS, this review
should also account for access granted through EKS access entries and access
policies, because AWS recommends access entries as the preferred way to grant
Kubernetes API access. Where responsibilities are limited to a namespace, workload,
or operational function, replace full cluster administration with a narrower authorization
model.
• Review each principal returned by the audit and confirm whether full cluster
administrative access is still justified for that identity.
• For IAM principals managed through EKS access entries, remove or downgrade
any association to AmazonEKSClusterAdminPolicy and use a narrower
access policy where possible, such as AmazonEKSAdminPolicy with
namespace scope. Permissions from access policies and Kubernetes RBAC are
additive adding a narrower policy does not remove an existing administrative
grant.
• For principals granted access through Kubernetes RBAC, replace unnecessary
cluster-admin bindings with a binding to a Role or ClusterRole with fewer
permissions that matches the approved operational need. Use a RoleBinding
when access should be limited to a namespace.
• Validate that the replacement access allows the user, group, or service account
to perform its approved tasks before removing the original cluster-admin binding.
Use a test identity with only the replacement permissions so the existing
administrative grant does not mask missing permissions.
• Remove the unneeded ClusterRoleBinding only after the reduced privilege
access has been confirmed to work as intended. For a binding containing
multiple subjects, remove only the unnecessary subjects if others still require it.
• Do not remove EKS managed bindings such as eks:addon-cluster-admin
unless you intentionally want Amazon EKS to stop managing addons in the
cluster.
• Review the original cluster creator separately, because AWS notes that this
principal may retain administrative access granted at creation and should not
remain the default path for routine administration. For legacy creator access,
enable access entries and manage the resulting creator entry; deleting an aws-
auth entry alone does not revoke that access.
• Remove unnecessary system:masters membership from identity mappings.
Members bypass RBAC authorization, so deleting their ClusterRoleBinding
alone does not revoke their administrative access.
Where possible, first assign a lower-privilege role, validate required access, and then
remove the ClusterRoleBinding that grants cluster-admin:

```text
kubectl delete clusterrolebinding [name]
```

Replace [name] with the reviewed binding name. Verify afterward that required tasks
still work and unnecessary administrative actions are denied.

## 4.1.2 Ensure access to Secrets is minimized and granted only where required (Manual)

Level: L1

Start by reducing unnecessary permissions in every access path that allows reading
Kubernetes Secret objects in the EKS cluster. Start with EKS access entries and
associated access policies, because EKS policies can grant Secrets access without
native RBAC objects, and policies such as AmazonEKSAdminViewPolicy,
AmazonEKSSecretReaderPolicy, and broader administrative policies can expose
Secrets depending on scope. Then reduce unnecessary access in Kubernetes RBAC,
service accounts, and any remaining legacy aws-auth mappings, and replace broad
permissions with the narrowest namespace or workload scope that still supports the
required function.
• Remove or narrow EKS access policy associations that expose Secrets, and
prefer access limited to the required namespaces scope wherever possible.
Adding a narrower policy does not remove permissions granted by existing
policies or RBAC bindings.
• Replace broad RBAC permissions on secrets with the smallest practical Role
or ClusterRole, and remove unnecessary get, list, or watch access from
users, groups, and service accounts.
• Reduce service account access to Secrets to only the workloads that require it,
and tighten any related IRSA or Pod Identity IAM permissions to least privilege. A
Pod’s service account does not need Secret read permission merely to consume
a Secret through a volume or environment variable.
• Restrict unnecessary permissions to create Pods or modify workloads that could
expose Secrets. Isolate workloads in separate namespaces where their Secret
access requirements differ.
• Review DaemonSet and CSI driver service accounts first, because their tokens
and permissions can be exposed from any node where those pods run.
• Migrate remaining legacy aws-auth mappings to access entries where
appropriate, and remove stale mappings that still place IAM principals into
Kubernetes groups with Secrets access.
• Validate that each remaining Secrets access path is tied to a documented
operational or workload requirement, and flag any unnecessary access for
removal.

## 4.1.3 Minimize wildcard use in Roles and ClusterRoles (Manual)

Level: L1

Start by replacing wildcard permissions in custom Role and ClusterRole objects with
explicitly enumerated verbs, resources, and apiGroups, and specific nonResourceURLs
where applicable, that match the approved operational need. This remediation should
focus on customer managed RBAC objects, the bindings that assign them, access
entries that reference Kubernetes groups, and service accounts used by workloads or
cluster components. EKS guidance favors granular access through access entries and
least privilege review of RBAC permissions, especially for service accounts used by
addons, DaemonSets, and CSI drivers.
• Replace wildcard values in custom Role and ClusterRole rules with the
specific verbs, resources, and apiGroups, and nonResourceURLs where
applicable, the function actually requires.
• For aggregated ClusterRoles, update the contributing ClusterRoles. Direct
changes to the aggregated rules are overwritten by the control plane.
• Reduce or remove any RoleBinding and ClusterRoleBinding that assign
those wildcard roles more broadly than necessary, and prefer RoleBindings
limited to the required namespace where possible.
• Review access entries that use Kubernetes groups, because those groups can
still receive wildcard permissions through native RBAC even when IAM
authentication is managed through EKS.
• Review service accounts for DaemonSets, CSI drivers, and other broadly
deployed controllers first, and remove wildcard permissions that are not required
for their runtime behavior.
• Distinguish customer managed roles from EKS created platform roles before
making changes, and avoid modifying EKS managed RBAC objects without a
supported customization procedure. Changes can disrupt platform components,
and Kubernetes can restore missing permissions in its default roles.
• After narrowing the role definition, validate that the user, group, or service
account can still perform its approved tasks, then remove the superseded
wildcard role or binding if a replacement was created.

## 4.1.4 Minimize access to create pods (Manual)

Level: L1

Start by reducing every access path that allows Pod creation in EKS. Start with access
entries and associated access policies, because AmazonEKSAdminPolicy and
AmazonEKSEditPolicy include create access for pods, and access policies can be
scoped to the cluster or to specific namespaces. Then reduce unnecessary permissions
in Kubernetes RBAC and service accounts, and strengthen Pod security controls so
Pod creation is limited to approved deployment paths and the smallest practical
workload boundary.
• Remove or narrow access policy associations that allow Pod creation, and prefer
access limited to required namespaces wherever possible.
• Replace broad RBAC permissions on pods, deployments, daemonsets,
statefulsets, replicasets, replicationcontrollers, jobs, and cronjobs with the
smallest Role or ClusterRole that supports the approved function. Include
unnecessary create, update, patch, and wildcard permissions on controller
workloads in this review.
• Move workloads off the default service account, use dedicated service accounts,
and disable automountServiceAccountToken where Kubernetes API access
is not needed. Use admission policies to restrict service account selection and
token mounting where required. Dedicated service accounts alone do not stop a
Pod creator from selecting another service account in the same namespace.
• Tighten IRSA or EKS Pod Identity permissions for any service account used by
Pods so the linked IAM role is least privilege and limited to the intended
workload.
• Restrict Pod specs that can increase the blast radius of Pod creation, including
privileged mode, hostPath, and similar settings, by using Pod Security
Admission or policy as code controls.
• Review DaemonSet and other broadly deployed workloads first, because a
service account used across many nodes can widen the impact of a Pod creator
with unnecessary permissions.
• Remove stale legacy aws-auth mappings where applicable so Pod creation is not
still reachable through older group mappings in parallel with access entries.

## 4.1.5 Ensure that default service accounts are not actively used. (Automated)

Level: L1

Create dedicated service accounts for application and automation workloads, including
workloads that need Kubernetes API access, IRSA, or EKS Pod Identity, and update
those workloads to explicitly set serviceAccountName rather than relying on the
namespace default service account. For workloads that do not need Kubernetes API
access, disable service account token auto mounting and avoid using the default
service account as the active workload identity. Also review the default service account
in each namespace and ensure it is not bound to unnecessary RBAC permissions.
• Grant each dedicated account only the required RBAC permissions and
configure its IRSA or EKS Pod Identity association where needed. Remove
unnecessary permissions and AWS identity associations from the default account
after validating the replacement.
Modify the default service account in each application namespace to set:

```text
automountServiceAccountToken: false
```

• Then validate workload manifests, because a Pod
automountServiceAccountToken setting can override the service account
setting, and workloads that actually need Kubernetes API access must use an
explicitly assigned service account instead of inheriting default.
Disable automatic token mounting for one namespace. Replace \<namespace\> with the
application namespace:

```text
kubectl patch serviceaccount default -n <namespace> -p '{"automountServiceAccountToken": false}'
```

• Deploy updated workload templates and replace existing Pods through the
normal deployment process. Patching the service account does not change
existing Pods, and an existing Pod’s serviceAccountName cannot be
changed. Recheck the replacement Pods to confirm they use the dedicated
account.

## 4.1.6 Ensure that Service Account Tokens are only mounted where necessary (Automated)

Level: L1

Apply the following steps to reduce unnecessary service account token mounting in
EKS:
• Set automountServiceAccountToken to false for Pods and
ServiceAccounts that do not require Kubernetes API access. This reduces
unnecessary default token auto mounting.
• Update workloads to use a dedicated serviceAccountName only where a
service account token is operationally required, instead of inheriting token
behavior from the namespace default service account. Each application
should use its own dedicated service account.
• For workloads that need AWS access, use IRSA or EKS Pod Identity with a
dedicated service account rather than broad default token mounting. Both models
associate AWS permissions to a Kubernetes service account for a specific
workload boundary. Preserve the projected token required by the configured
identity flow even when automatic Kubernetes API token mounting is disabled.
• Remove unnecessary explicit token projections and mounts of Secrets containing
service account tokens from workload manifests.
• Apply changes to workload Pod templates and replace existing Pods through the
normal deployment process. Changing the ServiceAccount setting alone does
not remove tokens already mounted in running Pods.
• Revalidate workloads after the change to confirm that only Pods with a
documented Kubernetes API or workload identity need continue to receive
service account tokens.

## 4.1.7 Standardize EKS cluster access by using access entries, policies, and scoped permissions (Automated)

Level: L1

Log in to the AWS Management Console, navigate Amazon Elastic Kubernetes
Service \> Clusters and click on your EKS cluster.
Go to the Access tab and click on Manage Access
Under Cluster Authentication Mode for Cluster Access settings choose one of the
following, based on migration readiness.
• EKS API The cluster will source authenticated IAM principals only from EKS
access entry APIs. Select this after required IAM access has been migrated and
verified.
• EKS API and ConfigMap The cluster will source authenticated IAM principals
from both EKS access entry APIs and the aws-auth ConfigMap. Use this while
migrating an existing CONFIG_MAP cluster.
• Save changes and wait for the cluster to return to Active. Enabling access
entries cannot be reversed, and switching to API permanently disables aws-auth
authentication.
• On the Access tab, create STANDARD access entries for the required IAM users
and roles. Associate the minimum required access policies, limiting permissions
to the required namespaces where possible. Use Kubernetes groups and
matching RBAC bindings where predefined policies do not meet the requirement.
• Migrate existing custom aws-auth mappings and verify access using the intended
IAM identities before removing those mappings. Enabling access entries does
not automatically migrate custom mappings. Confirm equivalent node and
Fargate access entries exist before removing EKS created mappings or switching
to API.
• Remove unnecessary policy associations and RBAC grants, then repeat the
audit to verify that each principal retains only its required permissions.

## 4.1.8 Limit use of bind, impersonate, and escalate permissions in Kubernetes RBAC (Manual)

Level: L1

Remove bind, escalate, and impersonate permissions from any custom Role or
ClusterRole that does not require them for an approved administrative function. Use
access entries and associated access policies for standard IAM principal cluster access
wherever possible, and reserve custom Kubernetes RBAC for those principals for cases
where the predefined access policies do not meet the requirement. Where these
permissions are still necessary, keep them scoped as narrowly as possible and avoid
assigning them to workload service accounts.
• Update each affected custom Role to remove unnecessary bind, escalate, or
impersonate permissions.
• Update each affected custom ClusterRole so it retains only the specific
elevated permission that is explicitly required. Replace wildcard verbs that still
grant the removed permission. Where supported, restrict permitted roles or
impersonation targets using resourceNames.
• Replace broad assignments with lower privilege roles, and reduce scope from the
entire cluster to the required namespace where possible. Impersonation of users
and groups requires permissions at cluster level. EKS access policies support
scoped assignments, and custom RBAC should be used only when those
policies do not meet the requirement for IAM principal access.
• Review access entries that specify Kubernetes groups, and remove or narrow
any group mapping that reaches RBAC roles with these permissions. When you
use Kubernetes groups on an access entry, you must create and manage the
related native RBAC objects yourself.
• Do not assign these permissions to workload service accounts unless there is a
documented and approved need. Review DaemonSet and CSI driver service
accounts first, because their RBAC permissions can be reachable from every
node where those Pods run.
• For built in or EKS managed roles, remove unnecessary customer bindings
rather than changing required platform role definitions. Revalidate access after
the change to confirm that only approved administrative identities retain these
permissions.

## 4.1.9 Minimize access to create persistent volumes (Manual)

Level: L1

Remove persistent storage creation rights from any user, group, or service account that
does not require them, and replace broad assignments with the least privilege role and
narrowest scope possible. Prioritize PersistentVolumeClaim and StorageClass
permissions because persistent storage is commonly provisioned dynamically through
CSI drivers rather than by manually creating PersistentVolume objects. Limit direct
PersistentVolume and StorageClass administration to approved administrators
and storage controllers that require it, and allow workloads to use only the
PersistentVolumeClaim access required for approved storage classes. Use
admission policies to restrict storageClassName because ordinary Kubernetes RBAC
does not restrict which StorageClass a claim selects. After changes are made, verify
that required applications can still provision storage through the intended CSI driver
path.
• Remove unnecessary create access to PersistentVolume objects wherever
possible, because direct PV creation is less common than PVC driven dynamic
provisioning in EKS. Replace wildcard grants that would otherwise retain this
access.
• Reduce PersistentVolumeClaim and StorageClass creation rights to the
smallest set of approved users, groups, and service accounts. StorageClass
settings can affect how backing storage is provisioned and managed, so broad
access creates more than routine workload write capability. Limit application PVC
permissions to required namespaces. Narrow associated EKS access policies
where they also grant unnecessary storage access.
• Review CSI driver service accounts and bound RBAC first, especially for storage
components such as the EBS CSI driver and EFS CSI driver, because CSI
drivers commonly hold broad RBAC permissions related to nodes, persistent
volumes, and storage APIs. Preserve the permissions required by the deployed
driver rather than removing provisioning permissions indiscriminately.
Revalidate application storage provisioning after the change to confirm that only
approved workloads can create claims and obtain persistent storage through the
approved storage classes.

## 4.1.10 Minimize access to the proxy sub-resource of nodes (Manual)

Level: L1

Reduce custom RBAC access to the nodes/proxy API path so it is limited to
approved administrative identities that require node access. For IAM principals, use
access entries and associated access policies for standard cluster access wherever
possible, and reserve custom Kubernetes RBAC for cases where the predefined access
policies do not meet the requirement. Keep nodes/proxy limited to tightly controlled
troubleshooting, maintenance, or platform administration use cases, and avoid
assigning it to workload service accounts.
• Remove nodes/proxy from any custom Role or ClusterRole where node
proxying is not explicitly required. Also remove unnecessary access granted
through wildcard rules.
• Where some node access is still needed, replace nodes/proxy with narrower
permissions on only the specific resources and verbs required. Nodes are cluster
resources. A namespace Role or RoleBinding cannot grant or restrict
nodes/proxy access to a namespace.
• Remove any ClusterRoleBinding that grants nodes/proxy to workload
service accounts, CI/CD identities, or broad operator groups unless there is an
approved exception tied to a defined operational function.
• Review access entries that use Kubernetes groups, and remove or narrow any
group mapping that reaches RBAC roles with nodes/proxy access. Also
remove or narrow unnecessary EKS access policy associations that grant this
access.
• Keep any remaining nodes/proxy assignment only on dedicated support or
platform admin identities, and document the purpose, scope, and owner of each
assignment.
• Revalidate the updated roles and bindings after the change to confirm that
required node support tasks still work and that no unnecessary custom RBAC
objects retain nodes/proxy access.

## 4.1.11 Minimize access to webhook configuration objects (Manual)

Level: L1

Remove permission to create, update, patch, deletecollection, or delete
ValidatingWebhookConfiguration and MutatingWebhookConfiguration
objects from broad ClusterRole and Role assignments, and rebind that access only
to tightly controlled cluster administrative identities. For IAM principals, use access
entries and associated access policies for standard cluster access wherever possible,
and reserve native Kubernetes RBAC for cases where the predefined access policies
do not meet the requirement. Keep webhook management limited to a small set of
approved administrative identities, because these objects sit directly in the admission
path and operate at cluster scope.
• Remove create, update, patch, deletecollection and delete
permissions on validatingwebhookconfigurations and
mutatingwebhookconfigurations from broad custom ClusterRole and
Role assignments.
• Rebind any remaining webhook management access only to dedicated platform
admin identities, and keep the scope and ownership of each assignment
documented.
• Review access entries that use Kubernetes groups, and remove or narrow any
group mapping that reaches RBAC roles with webhook configuration write
access. Also narrow unnecessary EKS access policy associations that grant this
access.
• Remove webhook configuration management rights from workload service
accounts, CI/CD identities, and broadly deployed components unless there is a
defined and approved operational need.
• Review each existing webhook configuration and narrow its rules,
namespaceSelector, objectSelector, and failure behavior so it applies
only to the required namespaces, resources, and operations. Avoid broad catch
all patterns, and where availability risk must be reduced, use a fail open policy
with a timeout shorter than 30 seconds only when allowing requests to continue
on webhook errors is acceptable. Required security checks must remain
enforced.
Revalidate admission behavior after the change to confirm required controllers still
function and that webhook scope is not broad enough to increase API latency or
interfere with cluster operations.

## 4.1.12 Minimize access to the service account token creation (Manual)

Level: L1

Review all Role and ClusterRole definitions for access to the
serviceaccounts/token subresource, and remove that permission from any user,
group, CI/CD identity, or workload service account that does not have a documented
operational requirement. EKS access policies can also grant token creation
permissions, so remove or narrow unnecessary policy associations. Token creation
rights should remain limited to tightly controlled administrative or platform identities,
because projected service account tokens are usable Kubernetes credentials and can
also participate in workload identity flows such as IRSA.
• Review Role and ClusterRole objects for access to
serviceaccounts/token, and remove that permission from broad operational
roles, CI/CD identities, default service accounts, and general workload service
accounts.
• Reassign token creation rights only to approved administrative or platform
identities with a documented need to issue service account tokens.
• Validate that required workload identity flows still function correctly for Pods that
use projected service account tokens, including IRSA and service account AWS
access patterns.
• Recheck RoleBinding and ClusterRoleBinding assignments to confirm no
unintended user, group, or service account still inherits token creation rights.
Give extra scrutiny to broadly deployed service accounts such as DaemonSets
because their tokens and permissions are present on every node where those
Pods run.

## 4.2.1 Minimize the admission of privileged containers (Automated)

Level: L1

Configure Pod Security Admission on workload namespaces so privileged containers
are denied when new pods are created. Pod Security Admission policies are applied
through namespace labels, and this control recommends that you enforce at least
baseline across the cluster, except for approved privileged workload namespaces,
and restricted for workload namespaces. For this control, both baseline and
restricted disallow privileged containers, but restricted is typically the stronger
choice for user workloads. Only enforce blocks noncompliant pods. warn and audit
are useful during rollout, but they do not remediate the issue by themselves.
• Label each workload namespace to enforce restricted.

```text
kubectl label ns NAMESPACE pod-security.kubernetes.io/enforce=restricted --overwrite
```

• Add warn and audit labels during transition so violations are surfaced before or
alongside enforcement.

```text
kubectl label ns NAMESPACE pod-security.kubernetes.io/warn=restricted --overwrite kubectl label ns NAMESPACE pod-security.kubernetes.io/audit=restricted --overwrite
```

• Update workload manifests so no regular container, init container, or ephemeral
container uses securityContext.privileged: true. Under the Pod
Security Standards, those fields must be unset or false for baseline and
restricted profiles.
• Redeploy or restart affected workloads after the manifest changes so
replacement pods are evaluated under the enforced namespace policy. Pod
Security Admission evaluates pods when they are created.
• Review system namespaces separately and do not apply the same labels
everywhere without checking platform requirements. AWS frames this control
around limiting privileged containers outside system namespaces.

## 4.2.2 Minimize the admission of containers wishing to share the host process ID namespace (Automated)

Level: L1

Configure Pod Security Admission on workload namespaces so pods that request
spec.hostPID: true are denied at admission time. In current EKS guidance, AWS
recommends applying Pod Security Standards with at least the baseline profile cluster
and the restricted profile for workload namespaces. AWS also states that the baseline
profile prohibits hostPID, while restricted inherits that restriction. For remediation, use
enforce because AWS documents that only enforce rejects violating pods. warn
and audit can help during rollout, but they do not block admission.
• Label each workload namespace to enforce restricted.

```text
kubectl label ns NAMESPACE pod-security.kubernetes.io/enforce=restricted --overwrite
```

• Add warn and audit during transition if you want visibility into violations before
or alongside enforcement.

```text
kubectl label ns NAMESPACE pod-security.kubernetes.io/warn=restricted --overwrite kubectl label ns NAMESPACE pod-security.kubernetes.io/audit=restricted --overwrite
```

• Update workload manifests to remove spec.hostPID: true or set
spec.hostPID: false then redeploy the affected workloads so new pods are
evaluated under the enforced policy.
• Review any exceptions separately and keep them tightly scoped to approved
platform namespaces or workloads. AWS documents exemptions as explicit
configuration, not something to assume by default.
• Check for already running pods that still use host PID sharing, because AWS
notes that changing a namespace to a more restrictive enforced profile does not
delete existing pods.

```text
kubectl get pods -A -o json | jq -r '
  .items[]
  | select(.spec.hostPID == true)
  | "\(.metadata.namespace)/\(.metadata.name)\thostPID=true"
'
```

## 4.2.3 Minimize the admission of containers wishing to share the host IPC namespace (Automated)

Level: L1

Configure Pod Security Admission on workload namespaces so pods that request
spec.hostIPC: true are denied at admission time. In current EKS guidance, the
baseline Pod Security Standard prohibits hostIPC, restricted inherits that restriction,
and AWS recommends using Pod Security Standards in EKS to limit risky pod settings
through namespace enforcement. For remediation, use enforce because AWS
documents that only enforce rejects violating pods. warn and audit can help during
rollout, but they do not block admission.
• Label each workload namespace to enforce restricted.

```text
kubectl label ns NAMESPACE pod-security.kubernetes.io/enforce=restricted --overwrite
```

• Add warn and audit during transition if you want visibility into violations before or
alongside enforcement.

```text
kubectl label ns NAMESPACE pod-security.kubernetes.io/warn=restricted --overwrite kubectl label ns NAMESPACE pod-security.kubernetes.io/audit=restricted --overwrite
```

• Update workload manifests to remove spec.hostIPC: true or explicitly set
spec.hostIPC: false, then redeploy the affected workloads so new pods are
evaluated under the enforced policy.
• Review any exceptions separately and keep them tightly scoped to approved
platform namespaces or workloads. AWS documents exemptions as explicit
configuration, not something to assume by default.
• Check for already running pods that still use host IPC sharing, because AWS
notes that changing a namespace to a more restrictive enforced profile does not
delete existing pods.

```text
kubectl get pods -A -o json | jq -r '
  .items[]
  | select(.spec.hostIPC == true)
  | "\(.metadata.namespace)/\(.metadata.name)\thostIPC=true"
'
```

## 4.2.4 Minimize the admission of containers wishing to share the host network namespace (Automated)

Level: L1

Configure Pod Security Admission on workload namespaces so pods that request
spec.hostNetwork: true are denied at admission time. Use enforce on workload
namespaces with restricted, or at minimum baseline, and reserve any exceptions
for narrowly approved platform workloads. After updating namespace enforcement,
remove hostNetwork: true from affected manifests and redeploy those workloads
so new pods are evaluated under the enforced policy. AWS also notes that pods with
hostNetwork: true always have IMDS access on EKS EC2 nodes, which is another
reason to minimize this setting.
• Label each workload namespace to enforce restricted.

```text
kubectl label ns NAMESPACE pod-security.kubernetes.io/enforce=restricted --overwrite
```

• Add warn and audit during rollout if you want visibility into violations, but do not
rely on them for remediation because they do not block pod creation.

```text
kubectl label ns NAMESPACE pod-security.kubernetes.io/warn=restricted --overwrite kubectl label ns NAMESPACE pod-security.kubernetes.io/audit=restricted --overwrite
```

• Update manifests to remove spec.hostNetwork: true or explicitly set
spec.hostNetwork: false, then redeploy the affected workloads.
• Review any required exceptions separately and keep them tightly scoped to
approved platform namespaces or workloads. AWS’s examples show
exemptions as explicit configuration, not something to assume broadly.
• Check for already running pods that still use host networking, because changing
a namespace to a more restrictive profile does not remove existing pods
automatically.

```text
kubectl get pods -A -o json | jq -r '
  .items[]
  | select(.spec.hostNetwork == true)
  | "\(.metadata.namespace)/\(.metadata.name)\thostNetwork=true"
'
```

## 4.2.5 Minimize the admission of containers with allowPrivilegeEscalation (Automated)

Level: L1

Configure Pod Security Admission on workload namespaces so containers that do not
explicitly set securityContext.allowPrivilegeEscalation=false are denied
at admission time. In EKS, use restricted for workload namespaces, or an
equivalent policy engine, because AWS shows that restricted requires
allowPrivilegeEscalation=false. Use enforce for actual remediation, since
warn and audit only report violations and do not block pod creation.
• Label each workload namespace to enforce restricted.

```text
kubectl label ns NAMESPACE pod-security.kubernetes.io/enforce=restricted --overwrite
```

• Add warn and audit during rollout if you want visibility into violations before or
alongside enforcement.

```text
kubectl label ns NAMESPACE pod-security.kubernetes.io/warn=restricted --overwrite kubectl label ns NAMESPACE pod-security.kubernetes.io/audit=restricted --overwrite
```

• Update workload manifests so every regular container, init container, and
ephemeral container explicitly sets:

```text
securityContext:
   allowPrivilegeEscalation: false
```

• Redeploy the affected workloads so new pods are evaluated under the enforced
policy.
• Review any exceptions separately and keep them tightly scoped, since AWS
documents exemptions as explicit configuration rather than something to assume
by default. Existing pods are not deleted automatically when a namespace is
tightened to a more restrictive profile.

## 4.3.1 Ensure VPC CNI network policy support is enabled (Automated)

Level: L1

Enable network policy support in the Amazon VPC CNI plugin for Kubernetes so EKS
can enforce Kubernetes NetworkPolicy objects for Pod traffic. This feature is not
enabled by default on newly provisioned clusters, and remediation requires a supported
VPC CNI version plus network policy enabled in the VPC CNI configuration. For
managed add-ons, set enableNetworkPolicy to true on the vpc-cni add-on. For
self managed installations, enable the network policy controller in the amazon-vpc-
cni ConfigMap and set the aws-node DaemonSet argument --enable-network-
policy=true.
• AWS CLI, managed add-on: Update the managed vpc-cni add-on and enable
the feature. Upgrade first if the installed version does not meet current AWS
requirements. The command below changes configuration without selecting a
different add-on version. Include any existing custom configuration values that
must be retained alongside enableNetworkPolicy.

```text
aws eks update-addon \
  --cluster-name $CLUSTER_NAME \
  --addon-name vpc-cni \
  --resolve-conflicts PRESERVE \
  --configuration-values '{"enableNetworkPolicy":"true"}'
```

• Command line, self managed VPC CNI: Edit the amazon-vpc-cni ConfigMap and
add:

```text
enable-network-policy-controller: "true"
```

Then edit the aws-node DaemonSet and set the network policy agent argument:

```text
--enable-network-policy=true
```

• Apply the required Kubernetes NetworkPolicy objects. Standard mode starts
Pods as default-allow, while strict mode starts them as default-deny and requires
necessary traffic such as DNS to be explicitly permitted. Verify that expected
connections succeed and prohibited connections are blocked.
If another network policy engine is installed, follow AWS migration guidance rather than
running both engines against the same policies.

## 4.3.2 Ensure required workloads are covered by Kubernetes network policies (Manual)

Level: L1

Create and apply Kubernetes NetworkPolicy or ClusterNetworkPolicy objects
so every required workload is explicitly covered by policy. Start with a default deny
posture and then add only the ingress and egress rules needed for approved traffic
such as DNS and required service-to-service flows. For a default deny
NetworkPolicy, use an empty podSelector, include both Ingress and Egress in
policyTypes, and omit allow rules to isolate all Pods in the namespace in both
directions. Use NetworkPolicy where application-level segmentation is sufficient, and
use ClusterNetworkPolicy where a shared security posture must apply across
multiple namespaces or workload groups. Keep in mind that coverage depends on the
Amazon VPC CNI network policy feature being enabled, applies to Amazon EC2 Linux
nodes, and is limited to a Pod’s primary interface.

## 4.4.1 Prefer exposing secrets as mounted files rather than environment variables (Automated)

Level: L1

Update workloads to consume secrets as mounted files instead of environment
variables. Replace env[].valueFrom.secretKeyRef and envFrom[].secretRef
usage with Kubernetes Secret volumes or the AWS Secrets and Configuration Provider
with the Secrets Store CSI Driver, then update the application to read the secret from
the mounted file path. This reduces the chance of secret values appearing in logs and
aligns with the AWS-recommended file delivery pattern for EKS workloads.
• Replace secret environment variables with mounted secret files and update the
application to read from the mounted path.
• Avoid subPath mounts for Kubernetes Secret volumes when automatic updates
are required, because those mounts do not receive Secret updates.

## 4.4.2 Consider external secret storage (Manual)

Level: L1

Move high-value application secrets out of native Kubernetes Secret objects and into an
external store such as AWS Secrets Manager. Then update EKS workloads to retrieve
those secrets through the AWS Secrets and Configuration Provider with the Secrets
Store CSI Driver, using Pod-scoped IAM through EKS Pod Identity or IRSA. This shifts
encryption, access control, rotation, and auditing to AWS instead of leaving those
functions primarily in cluster-resident Secret objects.
• Create the required secrets in AWS Secrets Manager and define workload
access with least-privilege IAM policies.
• Install and configure the AWS Secrets and Configuration Provider and the
Secrets Store CSI Driver for EKS. ASCP can be installed as an EKS add-on or
through Helm.
• Update workload manifests to mount external secrets through a
SecretProviderClass instead of reading only native Kubernetes Secret
objects.
• Enable Secrets Manager rotation and CSI Driver automatic refresh and update
the application to read secrets from the mounted path and reload them when they
change so secret lifecycle management is handled centrally in AWS.
After validating secret retrieval and rotation, remove obsolete Kubernetes Secret copies
and manifest references that are no longer required.

## 4.5.1 Create administrative boundaries between resources using namespaces (Manual)

Level: L1

Create separate namespaces for teams, applications, or environments that require their
own administrative scope, and move workloads out of the default namespace into that
managed namespace structure. Make the namespace boundary meaningful by scoping
access to the intended namespaces, applying namespace governance such as quotas,
limits, service accounts, and network policies, and reducing cluster permissions that
bypass the intended separation model. When stronger isolation is required for mutually
untrusted workloads, use separate clusters rather than relying on namespaces alone.
1. Create dedicated namespaces for each team, application, or environment that
needs its own administrative boundary.
2. Move user workloads out of the default namespace and into the appropriate
managed namespaces.
3. Rebind access with namespace Role and RoleBinding objects and, where
used, scope EKS access policies to one or more specific namespaces instead of
the whole cluster.
4. Apply ResourceQuota, LimitRange, service accounts, and network policies to
reinforce namespace governance and traffic separation.
5. Remove unused namespaces after confirming that their resources and data are
no longer needed, and reduce unnecessary cluster permissions or access entries
that bypass the intended namespace boundary.

## 4.5.2 The default namespace should not be used for application workloads (Automated)

Level: L1

Move user workloads out of the default namespace and place them in dedicated
namespaces that reflect the intended team, application, or environment boundary.
Namespaces are the core logical partition for soft multitenancy, but they only become
meaningful administrative boundaries when they are paired with namespace access,
service accounts, quotas, limits, and network policies. Because namespaced objects
can be created in default when deployment workflows do not select another
namespace, remediation should address both existing workloads and the deployment
process that created them there.
• Create dedicated namespaces for each team, application, or environment that
needs its own administrative scope, then redeploy or migrate user workloads
from default into those namespaces.
• Update manifests, Helm values, GitOps definitions, and pipeline defaults so
namespaced resources use the intended namespace through
metadata.namespace or the deployment tool’s namespace setting and are not
created in default by omission.
• Limit access with namespace Kubernetes Role and RoleBinding objects and,
where EKS access entries are used, associate EKS access policies to specific
namespaces instead of the whole cluster.
• Apply namespace governance such as ResourceQuota, LimitRange,
dedicated service accounts, and network policies so the namespace boundary
supports resource control, identity separation, and east/west traffic isolation.
• Remove unnecessary user workloads and broad operational access from
default, and use separate clusters rather than namespaces alone when
stronger isolation is required for less trusted workloads. Retain the default
namespace and required system resources.

## 5.1.1 Ensure Image Vulnerability Scanning using Amazon ECR image scanning or a third party provider (Automated)

Level: L1

Enable image vulnerability scanning in ECR for the repositories that supply container
images to EKS workloads. Configure scanning at the private registry level in each
Region, because ECR manages scan behavior through registry settings. Prefer
Enhanced Scanning so Amazon Inspector can continuously scan container images for
operating system and programming language package vulnerabilities. If Basic Scanning
is used instead, ensure the repositories that store EKS images are covered by scan on
push rules or are manually scanned before image promotion and deployment. EKS
guidance recommends regularly scanning images in ECR or with a commercial
scanner, and AWS notes that the older repository put-image-scanning-
configuration path is being deprecated in favor of registry configuration.
• Identify the ECR repositories and Regions that provide images to EKS
workloads. This establishes which private registries must be included in the
scanning scope.
• Configure the private registry scanning setting in each Region to use Enhanced
or Basic scanning. Registry scanning settings are regional, so this must be set in
each Region that stores images for EKS.

```text
aws ecr put-registry-scanning-configuration \
  --scan-type ENHANCED \
  --region $REGION_CODE
```

• Prefer Enhanced Scanning and configure repository filters or rules so all
repositories used by EKS are included. Enhanced Scanning integrates with
Amazon Inspector, and the registry rules determine which repositories are
scanned and at what frequency.

```text
aws ecr put-registry-scanning-configuration \
  --scan-type ENHANCED \
  --rules '[{"repositoryFilters":[{"filter":"prod","filterType":"WILDCARD"}],"scanFrequency":"CONTINUOUS_SCAN"}]' \
  --region $REGION_CODE
```

The prod filter matches repository names containing prod. Replace it with filters
covering the intended repositories, or use * to cover all repositories. Include any existing
rules that must remain in the registry configuration. Repositories outside Enhanced
Scanning filters are not scanned.
• If Basic Scanning is used, configure scan on push for the required repositories.
ECR supports Basic and Enhanced scanning, and scan on push behavior can be
controlled through the registry scanning configuration.
• For existing images that show SCAN_ELIGIBILITY_EXPIRED when Enhanced
Scanning is enabled, push them again to make them eligible for scanning.
• Review vulnerability findings and rebuild, replace, or prevent deployment of
images with unacceptable risk before they are used by EKS workloads. This
makes the control operational rather than leaving findings unaddressed.

## 5.1.2 Ensure least privilege access is enforced for Amazon ECR repositories used by EKS workloads (Manual)

Level: L1

Enforce least privilege access for ECR repositories used by EKS workloads by
separating image pull, image push, and repository administration into different IAM roles
and policy scopes. Grant node roles and Fargate pod execution roles only the ECR
permissions needed to authenticate and pull images, such as
ecr:GetAuthorizationToken, ecr:BatchCheckLayerAvailability,
ecr:BatchGetImage, and ecr:GetDownloadUrlForLayer. Scope CI/CD and
administrator access to the specific repositories and actions they require, and review
both IAM identity policies and ECR repository policies and applicable registry policies
because ECR authorization can be affected by both. AWS also provides the
AmazonEC2ContainerRegistryPullOnly managed policy for pull only use cases.
• Separate ECR access by role. Use different roles for node pulls, Fargate pulls,
CI/CD pushes, and repository administration.
• Replace broad pull access with pull only permissions where possible. Attach a
narrower pull only policy to runtime pull roles instead of broader ECR access.

```text
aws iam attach-role-policy \
  --role-name $ROLE_NAME \
  --policy-arn arn:aws:iam::aws:policy/AmazonEC2ContainerRegistryPullOnly
```

This managed policy uses Resource: "*" and includes
ecr:BatchImportUpstreamImage for pull through cache. Use a customer managed
policy when repository restrictions or fewer actions are required. Attaching this policy
does not remove existing grants. Remove unnecessary permissions from other attached
or inline policies after validating the replacement. Preserve required node permissions
and the documented Fargate pod execution role policy.
• Scope push and admin access to specific repositories. Limit CI/CD and admin
identities to the repository ARNs and ECR actions they actually need.
• Tighten repository policies only where needed. Use repository policies to restrict
repository access, including approved cross account access, but remember that
ecr:GetAuthorizationToken must still come from IAM. A narrow repository
Allow statement does not cancel a broader IAM Allow. Remove unnecessary
grants from each applicable policy.

```text
aws ecr set-repository-policy \
  --repository-name $REPO_NAME \
  --policy-text file://repo-policy.json \
  --region $REGION_CODE
```

• Keep runtime pull roles limited to ECRpull actions only. Do not give node or
Fargate pull roles push, delete, or policy management rights unless there is a
specific operational requirement.
• Retest image delivery after policy changes. Confirm workloads can still pull
required images and that unauthorized identities can no longer modify or
administer repositories outside their scope.

## 5.1.3 Restrict ECR access for EKS runtime identities to pull only permissions (Manual)

Level: L1

Enforce pull-only ECR access for EKS runtime identities by limiting the worker node
IAM role, and where applicable the Fargate pod execution role, to only the permissions
required to authenticate to ECR and retrieve container image layers. The runtime pull
path only needs ecr:GetAuthorizationToken,
ecr:BatchCheckLayerAvailability, ecr:BatchGetImage, and
ecr:GetDownloadUrlForLayer. Broader policies such as
AmazonEC2ContainerRegistryReadOnly or
AmazonEC2ContainerRegistryFullAccess expose additional repository visibility
or administration capabilities that are not required just to start workloads.
• Identify the runtime roles in scope. Review the node IAM role for node-based
workloads and the pod execution role for Fargate workloads, because those are
the identities used to pull private ECR images.
• Remove broader ECR managed policies from runtime roles. Detach
AmazonEC2ContainerRegistryReadOnly,
AmazonEC2ContainerRegistryFullAccess, or similar broad policies from
roles that only need image-pull access.

```text
aws iam detach-role-policy \
  --role-name $ROLE_NAME \
  --policy-arn arn:aws:iam::aws:policy/AmazonEC2ContainerRegistryReadOnly
```

• Attach the pull-only managed policy to the runtime role.
AmazonEC2ContainerRegistryPullOnly is the tighter managed-policy fit for
runtime image pulls.

```text
aws iam attach-role-policy \
  --role-name $ROLE_NAME \
  --policy-arn arn:aws:iam::aws:policy/AmazonEC2ContainerRegistryPullOnly
```

• Remove or replace inline policies that add extra ECR permissions. Keep runtime
roles limited to the pull path and remove repository listing, repository-policy
reads, scan-finding reads, push actions, delete actions, and wildcard ecr:*
access unless there is a documented operational need.
• Check repository policies for unnecessary grants. Repository policies should not
reintroduce broader access for runtime principals, and
ecr:GetAuthorizationToken must still be granted through IAM even when a
repository policy is used.
• Retest image pulls after the change. Confirm that nodes and Fargate workloads
can still pull required private ECR images and that the runtime role no longer has
broader repository visibility or administrative access than needed.

## 5.1.4 Allow only approved container registries for images used by EKS workloads (Manual)

Level: L1

Restrict EKS workloads to approved container registries by enforcing image source
controls at admission time, rather than relying only on CI/CD checks or written
standards. Enforcement is typically implemented with a policy-as-code admission
controller such as Kyverno or Gatekeeper so image references are checked before the
Pod is persisted. The allowlist must also include the Region specific ECR registries
required for EKS platform components and add ons, because EKS add-on images are
pulled from Amazon ECR private repositories replicated per Region.
• Include internal ECR repositories, explicitly approved third party registries, and
the Region specific ECR registries required for EKS add ons and platform
components in the approved registry allowlist.
• Configure Kyverno, Gatekeeper, or another validating admission path so image
registry source is checked before the workload is admitted.
• Apply the policy to workload namespaces while accounting for system
namespaces and approved operational exceptions so required platform
components are not blocked.
• Configure the admission controller to verify signed images and attested artifacts
when stronger supply chain controls are required, using a Notation trust store
and trust policy when required by the selected verification integration.
• Confirm approved registries are allowed, unapproved registries are denied, and
update the allowlist when new add ons, vendor components, or trusted registries
are introduced.

## 5.2.1 Prefer using dedicated EKS Service Accounts (Automated)

Level: L1

Use dedicated Kubernetes service accounts for EKS workloads and associate AWS
permissions to those service accounts instead of relying on the namespace default
service account or broad worker node IAM permissions. Prefer EKS Pod Identity where
supported, and use IRSA where Pod Identity is not supported or where IRSA is
specifically required. Create one dedicated service account and one least privilege IAM
role for each application or distinct permission boundary, and update workload
manifests to reference the intended service account explicitly. Disable automatic service
account token mounting for workloads that do not need Kubernetes API access. After
migrating workloads to dedicated service accounts, restrict access to the worker node
instance profile so pods cannot inherit broader node credentials.
• Create a dedicated Kubernetes service account for each application or distinct
AWS permission boundary instead of sharing the namespace default service
account.
• Associate that service account with a least privilege IAM role by using EKS Pod
Identity where supported, or IRSA where Pod Identity is not supported or not
selected.
• Update workload manifests to set spec.serviceAccountName explicitly so the
intended service account is always used. For controllers, update the pod
template and replace existing pods, because a running Pod’s
serviceAccountName cannot be changed.
• Set automountServiceAccountToken: false for pods or service accounts
that do not need Kubernetes API access. This does not disable explicitly
projected tokens used by Pod Identity or IRSA.
• Restrict worker node IMDS access so workloads use the dedicated service
account identity path and cannot also inherit the node instance profile.

## 5.3.1 Use customer managed KMS keys for EKS envelope encryption of Kubernetes secrets (Manual)

Level: L1

Configure the EKS cluster to use a customer managed KMS key for envelope
encryption of Kubernetes secrets so secret data stored through the Kubernetes API is
protected with a customer controlled key encryption key in AWS KMS. This requires an
existing symmetric KMS key in the same Region as the cluster, with key policy and
grant permissions that allow EKS to use the key.
The associate-encryption-config operation does not create a KMS key and
does not encrypt arbitrary data directly. It associates an existing customer managed
KMS key to the cluster so EKS can use it for envelope encryption of Kubernetes
secrets.
After the association is made, the cluster update must complete successfully and the
key must remain enabled and accessible. Disabling, deleting, or breaking access to the
associated key can place the cluster in a degraded or unrecoverable state.
• Create or identify a customer managed symmetric KMS key that already exists in
the same Region as the EKS cluster and is allowed for EKS use. Ensure the
principal performing the association has the required kms:DescribeKey and
kms:CreateGrant permissions.
• Associate that existing KMS key to the cluster for secrets encryption. Replace
the variables with real values before running the command. In this command,
CLUSTER_NAME is the EKS cluster name, REGION_CODE is the cluster Region,
and KEY_ARN is the full ARN of the existing KMS key.

```text
aws eks associate-encryption-config \
  --cluster-name "$CLUSTER_NAME" \
  --region "$REGION_CODE" \
  --encryption-config "[{\"resources\":[\"secrets\"],\"provider\":{\"keyArn\":\"${KEY_ARN}\"}}]"
```

• Wait for the cluster update to complete, because this operation runs as an
asynchronous EKS update. Use describe-update with the returned update ID
and confirm the status is Successful.
• Recheck the cluster configuration and confirm that
cluster.encryptionConfig contains resources set to secrets and the
expected provider.keyArn.
• Keep the associated KMS key enabled and do not delete it while the cluster
depends on it.

## 5.4.1 Restrict EKS control plane endpoint access with private access and public CIDR allowlists (Automated)

Level: L1

By enabling private endpoint access to the Kubernetes API server, all communication
between your nodes and the API server stays within your VPC. You can also limit the IP
addresses that can access your API server from the internet, or completely disable
internet access to the API server.
With this in mind, you can update your cluster accordingly using the AWS CLI to ensure
that Private Endpoint Access is enabled.
If you choose to also enable Public Endpoint Access then you should also configure a
list of allowable CIDR blocks, resulting in restricted access from the internet. The default
public access range is 0.0.0.0/0, with ::/0 also allowed for public endpoints
supporting IPv6. Explicitly configure the intended allowlist when restricting public
access.
For example, the following command would enable private access to the Kubernetes
API as well as limited public access over the internet from a single IP address (noting
the /32 CIDR suffix):

```text
aws eks update-cluster-config \
  --name $CLUSTER_NAME \
  --region $REGION_CODE \
  --resources-vpc-config endpointPrivateAccess=true, endpointPublicAccess=true, publicAccessCidrs="203.0.113.5/32"
```

• Note: The CIDR blocks specified cannot include reserved addresses. There is a
maximum number of CIDR blocks that you can specify. For more information,
see the EKS Service Quotas link in the references section. For more detailed
information, see the EKS Cluster Endpoint documentation link in the references
section.

## 5.4.2 Enable private only EKS control plane access and disable the public endpoint (Automated)

Level: L1

By enabling private endpoint access to the Kubernetes API server, all communication
between your nodes and the API server stays within your VPC.
With this in mind, you can update your cluster accordingly using the AWS CLI to ensure
that Private Endpoint Access is enabled and Public Endpoint Access is disabled.
• Before disabling public access, confirm that administrators and deployment
tooling have a working private network path. Allow HTTPS on port 443 through
the cluster security group from those sources. Verify that the VPC has
enableDnsHostnames and enableDnsSupport enabled and uses
AmazonProvidedDNS in its DHCP options.
• For example, the following command would enable private access to the
Kubernetes API and ensure that no public access is permitted:

```text
aws eks update-cluster-config \
  --name $CLUSTER_NAME \
  --region $REGION_CODE \
  --resources-vpc-config endpointPrivateAccess=true,endpointPublicAccess=false
```

• Wait for the update to succeed, repeat the audit command, and verify kubectl
access from the approved private network path.
Note: For more detailed information, see the EKS Cluster Endpoint documentation link
in the references section.

## 5.4.3 Ensure clusters are created with Private Nodes (Manual)

Level: L1

For existing worker nodes that run in public subnets, remediate the nodes by replacing
them with a new node group that uses only private subnets, then migrating workloads
and retiring the original node group. Managed node group subnet placement is defined
when the node group is created, so moving existing nodes to private subnets is handled
as a replacement and migration activity rather than an in place subnet change. The
target private subnets should not auto assign public IPv4 addresses and should not
have a route to an Internet Gateway. If outbound access is required for image pulls or
AWS API calls, provide it through a NAT gateway or the required VPC endpoints
instead.
• Create a new node group that uses only private subnet IDs. Do not reuse public
subnets for the replacement worker nodes.
• Ensure the replacement subnets do not auto assign public IPv4 addresses, so
new worker instances are launched without public IPv4 IPs.
• Ensure the route tables for those subnets do not send 0.0.0.0/0 directly to an
Internet Gateway. If internet egress is needed, route it through a NAT gateway or
use the necessary VPC endpoints. ECR image pulls for private subnet nodes
require NAT or the ECR API, ECR DKR, and S3 endpoints. For IPv6 internet
egress, use an egress only Internet Gateway instead of a direct Internet Gateway
route.
• If a launch template is used, confirm its network interface settings do not assign
public IP addresses or otherwise override the private subnet design.
• Cordon and drain workloads from the existing public subnet nodes, move
scheduling to the new private subnet node group, then delete the old node group
after workloads are stable. Managed node groups support adding new node
groups to an existing cluster and handle node lifecycle through replacement
rather than manual node registration.

## 5.4.4 Use TLS certificates on EKS load balancer listeners for encrypted client connections (Manual)

Level: L1

Configure every client facing EKS load balancer listener that terminates TLS to use
HTTPS or TLS with a valid certificate so traffic between clients and the load balancer is
encrypted in transit. For NLB backed Service resources, add the certificate ARN and
encrypted listener ports in the service annotations. For ALB backed ingress, configure
HTTPS listeners and associate the required certificate ARN. If the design requires
encryption beyond the load balancer, implement backend TLS separately because
listener TLS alone protects only the client facing connection.
• Add a valid certificate to each client facing NLB or ALB listener that should serve
encrypted traffic.
• For NLB services, set aws-load-balancer-ssl-cert to the certificate ARN
and aws-load-balancer-ssl-ports to the required listener ports.
• For ALB ingress, configure HTTPS listeners and associate the required certificate
ARN with the listener configuration.
• Replace or renew invalid certificates and implement backend TLS separately
where end-to-end encryption is required.

## 5.5.1 Use EKS access entries to manage IAM principal access to Kubernetes (Automated)

Level: L1

Configure the cluster to use EKS access entries for IAM principal access management,
then create and scope access entries for each required IAM role or user. This
remediation typically starts by enabling the access entry API through the cluster
authentication mode, then moving existing access management from legacy aws-auth
ConfigMap mappings to access entries with EKS access policies, Kubernetes RBAC
group mappings, or both. Access entries require the cluster authentication mode to
include the EKS API, and moving from CONFIG_MAP to API_AND_CONFIG_MAP is the
recommended transition path.
If the current mode is CONFIG_MAP, update the cluster authentication mode to
API_AND_CONFIG_MAP. Skip this step if access entries are already enabled. Do not
attempt to change API back to API_AND_CONFIG_MAP.

```text
aws eks update-cluster-config \
  --name $CLUSTER_NAME \
  --region $REGION_CODE \
  --access-config authenticationMode=API_AND_CONFIG_MAP
```

• Create an access entry for each IAM principal that needs Kubernetes access.
Each access entry maps one existing IAM role or IAM user to cluster access.
Existing custom aws-auth mappings are not automatically migrated.
• Associate the required EKS access policies to the access entry, or map the
principal to Kubernetes groups and authorize it through RBAC objects such as
Roles, ClusterRoles, RoleBindings, and ClusterRoleBindings. Scope access to
specific namespaces where possible.
• After validating access through the new model, remove or reduce legacy aws-
auth ConfigMap mappings that are no longer needed so cluster access is
managed consistently through access entries. Do not remove mappings used by
managed node groups or Fargate profiles without confirming that equivalent
access entries exist.
