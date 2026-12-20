# Remediation steps - CIS Oracle Cloud Infrastructure Container Engine for Kubernetes(OKE) Benchmark v2.1.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 2.1.1 Use OCI IAM or OIDC tokens instead of user client certificates (Manual)

Level: L1

Replace user kubeconfig entries that use client certificates with OCI IAM generated
tokens or OIDC token based authentication. For OKE clusters, user authentication
should align to the supported OKE access model, where OCI IAM is used by default
and OIDC can be configured for external identity provider based authentication. This
allows user access to be managed through identity, policy, and Kubernetes RBAC
controls rather than long lived certificate material stored in kubeconfig files.
For OCI IAM based access, regenerate the user kubeconfig file from OKE using
kubeconfig token version 2.0.0 so the user entry uses the OCI CLI exec plugin to
generate authentication tokens.
For OIDC based access, configure the OKE cluster for OIDC authentication and
update the user kubeconfig entry to use the approved OIDC identity provider
token flow.
Remove or replace any user kubeconfig entries that contain client-
certificate, client-certificate-data, client-key, or client-key-
data, then validate that required users can still authenticate with only their
approved IAM and Kubernetes RBAC permissions, as applicable.
Deleting certificate fields from kubeconfig does not invalidate other copies of the
certificate. Remove obsolete RBAC bindings that grant access to the retired
certificate identity.

## 2.2.1 Ensure authorized access to OCI Audit logs for OKE activity (Manual)

Level: L1

Update OCI IAM policies so only approved security, operations, or audit groups can
read OCI Audit events for the required tenancy or compartment. Remove broad or
unnecessary Audit access from users or groups that do not require it, and validate that
authorized users can view OKE related events in the Audit service using the appropriate
compartment and filters.

## 3.1.1 Ensure that the kubelet.conf file permissions are set to 644 or more restrictive (Automated)

Level: L1

Run the below command (based on the file location on your system) on the each worker
node. For example,

```text
chmod 644 <kubelet.conf file>
```

## 3.1.2 Ensure that the kubelet.conf file ownership is set to root:root (Automated)

Level: L1

Run the below command (based on the file location on your system) on the each worker
node. For example,

```text
chown root:root <kubelet.conf file>
```

## 3.1.3 Ensure that the kubelet configuration file has permissions set to 644 or more restrictive (Automated)

Level: L1

Run the below command (based on the file location on your system) on the each worker
node. For example,

```text
chmod 644 <kubelet-config.json file>
```

## 3.1.4 Ensure that the kubelet configuration file ownership is set to root:root (Automated)

Level: L1

Run the below command (based on the file location on your system) on the each worker
node. For example,

```text
chown root:root <kubelet-config.json file>
```

## 3.2.1 Ensure kubelet anonymous authentication is disabled (Automated)

Level: L1

If the audit returns true, the worker node is allowing anonymous requests to the
kubelet and should be treated as noncompliant. If the result is null or the field is
missing, first confirm the configz response is complete, because Kubernetes identifies
that endpoint as the view of the kubelet’s final effective configuration. Once the result is
validated, remediation in OKE should be performed through the supported worker node
provisioning or node update workflow, not by directly editing the kubelet config file on
the host. OKE supports custom cloud-init scripts for managed nodes, and the corrected
setting should be applied by creating, cycling, or replacing worker nodes.
Remediation of new cluster
When creating a new OKE cluster or node pool, the goal is to ensure worker nodes join
the cluster with kubelet anonymous authentication already disabled. This is done by
defining the setting in the worker node startup or provisioning configuration that OKE
applies during node creation.
Define kubelet anonymous authentication as disabled in the worker node startup
or provisioning configuration before nodes join the cluster
For managed nodes, update the custom cloud-init script so the OKE initialization
script passes --anonymous-auth=false through --kubelet-extra-args,
then create the worker nodes using that script so the setting is applied at node
startup.
Validate the live effective kubelet configuration after deployment to confirm the
setting resolves to false.
Remediation of existing running cluster
For an existing OKE cluster, the objective is to change the node pool or provisioning
configuration and then replace the current nodes so the corrected kubelet setting is
applied consistently across the node pool. This ensures the fix is durable and survives
restart, scale out, and node replacement events.
Update the custom cloud-init script or equivalent node provisioning configuration
so the effective kubelet setting disables anonymous authentication.
Apply the updated configuration to the managed node pool or self managed node
build process.
Replace, cycle, or rebuild the existing worker nodes, then re-audit the
replacement nodes using the live kubelet configuration to confirm the effective
value is false.
Note: Even though it is tempting to do so, direct edits to the kubelet config file on OKE
worker nodes are discouraged because they can be overwritten, may not match the live
effective kubelet configuration, and can be lost when nodes are replaced, rebuilt, or
recycled.

## 3.2.2 Ensure kubelet authorization mode is set to Webhook (Automated)

Level: L1

If the audit returns AlwaysAllow, the worker node is permitting kubelet requests
without webhook based authorization and should be treated as noncompliant. If the
result is null or the field is missing, first confirm the configz response is complete,
because Kubernetes identifies that endpoint as the view of the kubelet’s final actuated
configuration. Once the result is validated, remediation in OKE should be performed
through the supported worker node initialization, node pool update, or node
replacement workflow, not by directly editing the kubelet config file on the host. Oracle
documents that OKE managed nodes can use custom cloud-init initialization scripts,
that the OKE default logic should not be modified, and that worker node property
changes apply to new worker nodes.
Remediation of new cluster
When creating a new OKE cluster or node pool, the goal is to ensure worker nodes join
the cluster with kubelet authorization already set to Webhook. This is done by defining
the setting in the worker node initialization configuration that OKE applies during node
creation.
Define kubelet authorization mode as Webhook in the worker node initialization
configuration so the setting is present when nodes first join the cluster.
Use a custom cloud-init initialization script when kubelet customization is
required at cluster or node pool creation time. Oracle documents cloud-init as the
supported path for custom initialization logic on OKE managed nodes.
Place the setting in the supported bootstrap path, such as the OKE cloud-init
initialization script using the default OKE initialization logic and supported kubelet
extra arguments, so it becomes part of the node’s durable build configuration.
Validate the live effective kubelet configuration after deployment to confirm the
setting resolves to Webhook.
Remediation of existing running cluster
For an existing OKE cluster, the objective is to change the node initialization or node
pool configuration and then replace the current nodes so the corrected kubelet setting is
applied consistently across the node pool. This ensures the fix is durable and survives
restart, scale out, and node replacement events.
Update the custom cloud-init initialization script or equivalent worker node
initialization configuration so the effective kubelet setting becomes
authorization.mode: Webhook.
Apply the updated worker node configuration to the managed node pool so OKE
launches replacement nodes with the corrected configuration.
Replace or roll the existing nodes so the running fleet is rebuilt from the updated
node pool configuration. Oracle documents that worker node property changes
apply to new worker nodes and that managed nodes can be cycled or replaced
so updated node pool properties are applied. Node cycling requires an enhanced
cluster. Select Replace nodes when cycling to apply the updated startup
configuration. For basic clusters, use the supported node replacement workflow.
Re-audit the replacement nodes using the live kubelet configuration to confirm
the effective value is Webhook.
Note: Even though it is tempting to do so, direct edits to the kubelet config file on OKE
worker nodes are discouraged because OKE applies worker node initialization through
cloud-init and node pool configuration, while Kubernetes allows effective values to be
influenced by multiple configuration sources. As a result, a host level edit may be
overridden, may not match the live actuated configuration, and can be lost when the
node is recycled or replaced.

## 3.2.3 Ensure the kubelet X.509 client CA file is configured (Automated)

Level: L1

If the audit shows that the kubelet X.509 client CA file is not configured, the worker
node should be treated as noncompliant. If the result is empty, null, or missing, first
confirm the inspection reflects the effective node configuration. Remediation should be
performed through the supported managed node initialization, node pool update, or
node replacement workflow, because Oracle supports custom cloud-init initialization
scripts for managed nodes and updated node pool properties are applied when
replacement managed nodes are started.
Remediation of new cluster
When creating a new OKE cluster or node pool, the goal is to ensure each worker node
starts with a trusted client CA bundle already present and with the kubelet configured to
use it for certificate based client authentication.
Preserve the trusted client CA bundle provisioned by OKE when it meets this
requirement. Do not replace it with an unrelated CA that would prevent the
kubelet from authenticating the API server.
Use a custom cloud-init initialization script for this kubelet authentication
customization, since OKE uses cloud-init to initialize managed nodes and
supports custom initialization logic.
Use cloud-init or equivalent managed node initialization customization, when
needed, to place the CA bundle on the node and point kubelet to that file path.
Oracle documents that custom logic can be added before or after the default
OKE initialization logic, but the default logic should not be modified.
Validate after deployment that the node has the CA file at the expected path and
that the kubelet is using the intended authentication configuration.
Remediation of existing running cluster
For an existing OKE cluster, the objective is to update the node initialization or node
pool configuration so future nodes include the required client CA bundle and kubelet
reference, then replace the current nodes so the change is applied consistently across
the node pool.
Prepare an updated custom cloud-init initialization script or equivalent managed
node configuration that places the CA bundle on the node and configures kubelet
to use it.
If the managed node pool already uses a custom cloud-init initialization script,
update the node pool with the revised initialization script so OKE can apply the
change to replacement nodes.
If the managed node pool was not created with a custom initialization script,
update the existing node pool or create a new node pool with the required cloud-
init customization and migrate workloads to it.
After updating an existing node pool, replace the current nodes so they receive
the updated initialization configuration.
Re-audit the replacement nodes to confirm the client CA file is now configured
through the intended node build path.
Note: Even though it is tempting to do so, direct edits to the kubelet config file on OKE
worker nodes are discouraged because node behavior is applied through managed
node initialization, node pool configuration, and node replacement workflows, so host
level edits can be lost when nodes are recycled or replaced.

## 3.2.4 Ensure the kubelet read-only port is disabled (Manual)

Level: L1

If the audit returns a nonzero readOnlyPort, the worker node is exposing the kubelet
read only service and should be treated as noncompliant. If the field is missing from
configz, first confirm whether it is simply omitted because the effective value is 0,
since the kubelet configuration schema defines readOnlyPort as the unauthenticated
read only service and states that 0 disables it. Once a noncompliant state is confirmed,
remediation in OKE should be performed through the supported managed node
initialization, node pool update, or node replacement workflow, not by directly editing the
kubelet config file on the host. Oracle documents that OKE managed nodes use cloud-
init initialization scripts, that custom logic can be added without modifying the default
OKE initialization logic, and that updated worker node properties are applied by starting
replacement worker nodes.
Remediation of new cluster
When creating a new OKE cluster or node pool, the goal is to ensure worker nodes start
with the kubelet read only service disabled in the effective kubelet configuration. In
practice, that means setting the node initialization configuration so readOnlyPort
resolves to 0 from the time the node joins the cluster.
Define the kubelet configuration so readOnlyPort: 0, which disables the
unauthenticated read-only kubelet service.
Use a custom cloud-init initialization script when kubelet customization is
required at cluster or node pool creation time, because OKE uses cloud-init to
initialize managed nodes and supports custom initialization logic.
Place the setting in the supported bootstrap path, such as the OKE cloud-init
initialization script using kubelet extra arguments or equivalent managed node
initialization customization, so it becomes part of the node’s durable build
configuration.
Validate after deployment that the live kubelet configuration reflects the intended
state and that the read only service is not enabled on the node.
Remediation of existing running cluster
For an existing OKE cluster, the objective is to update the node initialization or node
pool configuration so replacement nodes start with the kubelet read only service
disabled, then roll or replace the current nodes so the corrected state is applied
consistently across the node pool. This makes the fix durable across restart, scale out,
and node replacement events.
Update the custom cloud-init initialization script or equivalent managed node
configuration so the effective kubelet setting resolves to readOnlyPort: 0.
Apply the updated managed node configuration to the node pool so OKE
launches replacement nodes with the corrected configuration.
Replace or roll the existing nodes so the running fleet is rebuilt from the updated
node pool configuration, because Oracle documents that worker node property
changes can be applied by replacing the original node pool with a new node pool
or by cycling and replacing managed nodes. Node cycling requires an enhanced
cluster. Select Replace nodes when cycling to apply the updated startup
configuration. For basic clusters, use the supported node replacement workflow.
Re-audit the replacement nodes using the live kubelet configuration and, if
needed, confirm that no service is listening on the read only kubelet port.
Note: Even though it is tempting to do so, direct edits to the kubelet config file on OKE
worker nodes are discouraged because OKE applies node behavior through managed
node initialization, node pool configuration, and node replacement workflows. A host
level edit can therefore be overridden, may not reflect the final actuated kubelet
configuration, and can be lost when the node is recycled or replaced.

## 3.2.5 Ensure kubelet makeIPTablesUtilChains is set to true (Automated)

Level: L1

If the audit returns false, the worker node is not keeping kubelet iptables utility chains
enabled and should be treated as noncompliant. If the result is null or the field is
missing, first confirm the configz response is complete, because Kubernetes identifies
that endpoint as the view of the kubelet’s final actuated configuration, and the kubelet
configuration schema defines makeIPTablesUtilChains with a default of true.
Once the result is validated, remediation in OKE should be performed through the
supported managed node initialization, node pool update, or node replacement
workflow, not by directly editing the kubelet config file on the host. Oracle documents
that OKE managed nodes use cloud-init initialization scripts, that kubelet extra args can
be configured through that initialization path, and that updated worker node properties
are applied by starting replacement worker nodes.
Remediation of new cluster
When creating a new OKE cluster or node pool, the goal is to ensure worker nodes start
with kubelet iptables utility chains enabled as part of the node’s baseline configuration.
In practice, that means setting the node initialization configuration so
makeIPTablesUtilChains resolves to true when the node joins the cluster. Oracle
supports cloud-init initialization scripts for managed node customization, including
kubelet extra args.
Define the kubelet configuration so makeIPTablesUtilChains: true, which
keeps kubelet iptables utility chain creation enabled.
Use a custom cloud-init initialization script when kubelet customization is
required at cluster or node pool creation time, because OKE uses cloud-init to
initialize managed nodes and supports custom initialization logic.
Place the setting in the supported bootstrap path, such as the OKE cloud-init
initialization script using kubelet extra arguments or equivalent managed node
initialization customization, so it becomes part of the node’s durable build
configuration.
Validate after deployment that the live kubelet configuration reflects the intended
state.
Remediation of existing running cluster
For an existing OKE cluster, the objective is to update the node initialization or node
pool configuration so replacement nodes start with kubelet iptables utility chains
enabled, then roll or replace the current nodes so the corrected state is applied
consistently across the node pool. This makes the fix durable across restart, scale out,
and node replacement events. Oracle documents that worker node property changes
apply to new worker nodes and can be applied by cycling, replacing, or rebuilding
managed nodes.
Update the custom cloud-init initialization script or equivalent managed node
configuration so the effective kubelet setting resolves to
makeIPTablesUtilChains: true.
Apply the updated managed node configuration to the node pool so OKE
launches replacement nodes with the corrected configuration.
Replace or roll the existing nodes so the running fleet is rebuilt from the updated
node pool configuration.
Re-audit the replacement nodes using the live kubelet configuration to confirm
the effective value is true.
Note: Even though it is tempting to do so, direct edits to the kubelet config file on OKE
worker nodes are discouraged because OKE applies node behavior through managed
node initialization, node pool configuration, and node replacement workflows. A host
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
Remediation should be made through the supported managed node initialization, node
pool update, or node replacement workflow, not by directly editing the kubelet config file
on the host, because Oracle supports custom cloud-init initialization scripts for managed
nodes and applies updated worker node properties through new or replacement worker
nodes.
Remediation of new cluster
When creating a new OKE cluster or node pool, set eventRecordQPS so worker
nodes capture useful events without creating unnecessary downstream load.
Kubernetes defines the default as 50 and 0 as unlimited, so the starting point is usually
the default unless observed event loss justifies a different value. Apply this through
supported managed node initialization customization such as cloud-init and kubelet
extra args.
Define eventRecordQPS in the node initialization configuration so the intended
rate limit is applied when nodes join the cluster.
Start from the default of 50 unless measured event loss or burst conditions justify
a change.
Avoid 0 unless unlimited event creation is intentional and monitored, because it
removes the kubelet rate limit entirely.
Use a custom cloud-init initialization script or equivalent supported managed
node customization path when this setting must be enforced as part of node build
or bootstrap behavior.
Validate after deployment that the live kubelet configuration reflects the intended
eventRecordQPS value.
Remediation of existing running cluster
For an existing OKE cluster, update the node initialization or node pool configuration so
replacement nodes start with the corrected eventRecordQPS value, then roll or
replace the current nodes so the change is applied consistently across the node pool.
Oracle documents that worker node property changes apply to new worker nodes and
can be applied by cycling, replacing, or rebuilding managed nodes.
Update the custom cloud-init initialization script or equivalent managed node
configuration so the effective kubelet setting resolves to the intended
eventRecordQPS value.
Raise the value when relevant events are being throttled, lower it when event
volume is excessive, and avoid 0 unless unlimited event creation is justified and
downstream impact is understood.
Apply the new managed node configuration to the node pool so OKE launches
replacement nodes with the corrected configuration.
If the existing node pool was not created with the required managed node
customization, update the existing node pool or build a new node pool with the
required configuration and migrate workloads to it.
Re-audit the replacement nodes against the live kubelet configuration and
confirm the new value provides the intended balance between event capture and
downstream load.
Note: Even though it is tempting to do so, direct edits to the kubelet config file on OKE
worker nodes are discouraged because the effective kubelet configuration can come
from multiple sources, and OKE applies node behavior through managed node
initialization, node pool configuration, and node replacement workflows. A host level edit
can therefore be overridden and lost when the node is recycled or replaced.

## 3.2.7 Ensure kubelet tlsCertFile and tlsPrivateKeyFile are configured appropriately (Automated)

Level: L1

If the audit shows that the kubelet serving certificate and private key are not configured
appropriately, first confirm the inspection reflects the effective node configuration.
Remediation should be performed through the supported managed node initialization,
node pool update, or node replacement workflow, not by directly editing the kubelet
config file on the host. Oracle supports custom cloud-init initialization scripts for
managed nodes, including kubelet extra args, and updated worker node properties are
applied through new or replacement worker nodes. Do not replace a validated managed
serving certificate configuration solely to populate these two fields.
Remediation of new cluster
When creating a new OKE cluster or node pool, ensure each worker node starts with
the intended kubelet serving certificate and private key configuration. If customization is
required, place the certificate, private key, and kubelet reference in the supported
managed node initialization path.
Use a custom cloud-init initialization script when kubelet customization is
required at cluster or node pool creation time.
Configure the kubelet serving certificate and private key paths through the
supported initialization path, such as kubelet extra args or equivalent managed
node customization, when explicit certificate files are required.
Validate after deployment that the live kubelet configuration reflects the intended
tlsCertFile and tlsPrivateKeyFile values or validated managed serving
certificate configuration, and repeat the certificate checks in the Audit Procedure.
Remediation of existing running cluster
For an existing OKE cluster, update the node initialization or node pool configuration so
replacement nodes start with the corrected kubelet TLS serving configuration, then roll
or replace the current nodes so the change is applied consistently across the node pool.
Update the custom cloud-init initialization script or equivalent managed node
configuration so the kubelet uses the intended certificate and private key paths,
when explicit certificate files are required.
Apply the updated managed node configuration to the node pool so OKE
launches replacement nodes with the corrected configuration.
Replace or roll the existing nodes so the running fleet is rebuilt from the updated
node pool configuration.
Re-audit the replacement nodes using the live kubelet configuration to confirm
the effective tlsCertFile and tlsPrivateKeyFile values are configured
appropriately, or validate the managed serving certificate configuration using the
same audit criteria.
Note: Direct edits to the kubelet config file on OKE worker nodes are discouraged
because OKE applies node behavior through managed node initialization, node pool
configuration, and node replacement workflows. A host level edit can be overridden,
may not reflect the final effective kubelet configuration, and can be lost when the node
is recycled or replaced.

## 3.2.8 Ensure the kubelet client certificate rotation is enabled (Automated)

Level: L1

If the audit returns false, the worker node is not configured to rotate its kubelet client
certificate and should be treated as noncompliant. If the field is not present, verify the
effective configuration before changing the node. Oracle OKE documentation shows
worker nodes using kubelet client certificates trusted by the cluster CA and supports
managed node customization through cloud-init initialization scripts and kubelet extra
args. Oracle also documents that worker node property changes can be applied through
new or replacement managed nodes.
Remediation of new cluster
When creating a new OKE cluster or node pool, the goal is to ensure worker nodes start
with kubelet client certificate rotation enabled if the nodes may remain in service long
enough for certificate expiry to matter. This should be applied through the supported
managed node initialization path rather than as a host level edit, because Oracle
supports custom cloud-init initialization scripts and kubelet extra args for managed
nodes.
Set rotateCertificates: true in the worker node’s kubelet configuration.
Use a custom cloud-init initialization script when this setting must be enforced at
node creation.
Apply the setting through the supported managed node initialization path, not by
editing the host after deployment.
Verify the live kubelet configuration shows rotation enabled.
Remediation of existing running cluster
For an existing OKE cluster, the objective is to update the node initialization or node
pool configuration so replacement nodes start with kubelet client certificate rotation
enabled, then replace the current nodes so the corrected state is applied consistently
across the node pool. Oracle documents that managed nodes can be cycled,
terminated, and replaced, and that updated node pool properties apply to replacement
worker nodes.
Update the cloud-init initialization script or equivalent managed node
configuration so rotateCertificates: true is applied.
Roll the managed node pool so replacement nodes launch with the corrected
setting.
If the node pool does not use the required managed node customization, update
the existing node pool or create a new node pool with the required configuration
and migrate workloads.
Re-audit replacement nodes to confirm client certificate rotation is enabled.
Note: Even though it is tempting to do so, direct edits to the kubelet config file on OKE
worker nodes are discouraged because OKE applies durable node behavior through
managed node initialization, node pool configuration, and node replacement workflows.
A host level change can be bypassed by the node’s initialization configuration and lost
when the node is recycled or replaced.

## 4.1.1 Ensure that the cluster-admin role is only used where required (Manual)

Level: L1

Review each ClusterRoleBinding identified by the audit that grants the Kubernetes
cluster-admin ClusterRole, and determine whether the listed user, group, or
service account still requires full cluster administrative access. In Oracle OKE, this
review should also account for access granted through OCI IAM policies and
Kubernetes RBAC mappings, because Oracle documents that IAM and the Kubernetes
RBAC Authorizer work together to authorize Kubernetes operations. Where
responsibilities are limited to a namespace, workload, or operational function, replace
cluster administration with a narrower authorization model.
Review each principal returned by the audit and confirm whether full cluster
administrative access is still justified for that identity.
For OCI IAM users or groups mapped through Kubernetes RBAC, remove
unnecessary cluster-admin bindings and replace them with narrower
Kubernetes RBAC permissions or an OCI IAM and RBAC model aligned to the
approved operational need.
For principals granted access through Kubernetes RBAC, replace unnecessary
cluster-admin bindings with a lower privilege Role, ClusterRole, or
namespace RoleBinding that matches the approved operational need.
Validate that the replacement access allows the user, group, or service account
to perform its approved tasks before removing the original cluster-admin
binding. Test with an identity granted only the intended replacement access.
Testing while the original administrative permissions remain effective cannot
establish that the reduced permissions are sufficient.
Remove the unneeded ClusterRoleBinding only after the reduced privilege
access has been confirmed to work as intended.
Do not remove ClusterRoleBindings required for OKE cluster operations,
Oracle managed add-ons, or approved administrative service accounts unless
you have validated the operational impact.
Review privileged OCI IAM groups separately, because OCI IAM controls access
to manage OKE clusters and obtain access to the cluster control plane, and can
also authorize Kubernetes operations.
Where possible, first assign a lower privilege role, validate required access, and then
remove the ClusterRoleBinding that grants cluster-admin:

```text
kubectl delete clusterrolebinding [name]
```

## 4.1.2 Ensure access to Secrets is minimized and granted only where required (Manual)

Level: L1

Start with OCI IAM access and Kubernetes RBAC permissions, because OCI IAM
controls access to OKE and the cluster control plane and can authorize Kubernetes
operations, while Kubernetes RBAC controls access to Kubernetes resources such as
Secrets. Then reduce unnecessary access in Kubernetes RBAC, service accounts, and
workload identity policies, and replace broad permissions with the narrowest
namespace or workload scope that still supports the required function.
Remove or narrow OCI IAM and Kubernetes RBAC permissions that expose
Secrets, and prefer namespace access over cluster scope wherever possible.
Replace broad RBAC permissions on secrets with the smallest practical Role or
ClusterRole, and remove unnecessary get, list, or watch access from
users, groups, and service accounts.
Restrict unnecessary workload creation permissions and separate workloads into
different namespaces where needed to prevent indirect access to Secrets.
Reduce service account access to Secrets to only the workloads that require it,
and tighten any related workload identity OCI IAM permissions to least privilege.
Do not grant a workload service account permission to read Secrets through the
API solely because its Pod consumes a Secret through a volume or environment
variable.
Review broadly deployed workloads and privileged operational service accounts
first, because their tokens and permissions can increase exposure if the workload
or node is compromised.
Remove stale OCI IAM group mappings or Kubernetes RBAC bindings that still
grant principals Secrets access.
Validate that each remaining Secrets access path is tied to a documented
operational or workload requirement, and flag any unnecessary access for
removal.

## 4.1.3 Minimize wildcard use in Roles and ClusterRoles (Manual)

Level: L1

Start by replacing wildcard permissions in custom Role and ClusterRole objects with
explicitly enumerated verbs, resources, and apiGroups, and specific nonResourceURLs
where applicable that match the approved operational need. This remediation should
focus on customer managed RBAC objects, the bindings that assign them, OCI IAM
users and groups mapped through Kubernetes RBAC, workload identities, and service
accounts used by workloads or cluster components. OKE uses OCI IAM for access to
OKE and the cluster control plane, and Kubernetes RBAC for authorization inside the
cluster, so both access paths should be reviewed when excessive permissions are
found.
Replace wildcard values in custom Role and ClusterRole rules with the
specific verbs, resources, and apiGroups, or URL paths the function actually
requires.
Reduce or remove any RoleBinding and ClusterRoleBinding that assign
those wildcard roles more broadly than necessary, and prefer bindings limited to
the required namespace where possible.
Review OCI IAM users and groups mapped through Kubernetes RBAC, because
those users and groups can receive wildcard permissions through
rolebindings or clusterrolebindings.
Review service accounts for broadly deployed controllers, storage drivers,
ingress controllers, and other platform components first, and remove wildcard
permissions that are not required for their runtime behavior.
Distinguish customer managed roles from Oracle managed and Kubernetes
system roles before making changes, and avoid modifying Oracle managed or
Kubernetes system RBAC objects unless the change is supported and its
operational impact has been validated.
For aggregated ClusterRoles, correct the contributing ClusterRoles or
aggregation selection. Direct edits to the aggregated rules are overwritten by the
aggregation controller.
After narrowing the role definition, validate that the user, group, or service
account can still perform its approved tasks, then remove the superseded
wildcard role or binding.

## 4.1.4 Minimize access to create pods (Manual)

Level: L1

Start by reducing every access path that allows Pod creation in OKE. Start with OCI
IAM access and Kubernetes RBAC permissions, because OCI IAM controls access to
OKE and the cluster control plane and can authorize Kubernetes operations, while
Kubernetes RBAC controls access to Kubernetes resources such as Pods. Then reduce
unnecessary permissions in Kubernetes RBAC, service accounts, and Pod security
controls so Pod creation is limited to approved deployment paths and the smallest
practical workload boundary.
Remove or narrow OCI IAM and Kubernetes RBAC permissions that allow Pod
creation, and prefer namespace limited access wherever possible.
Replace broad RBAC permissions on pods, deployments, daemonsets,
statefulsets, jobs, and cronjobs, plus replicasets and
replicationcontrollers with the smallest Role or ClusterRole that supports the
approved function.
Move workloads off the default service account, use dedicated service accounts,
and disable automountServiceAccountToken where service account
credentials is not needed. Preserve the token delivery required by workloads that
use OKE workload identity. Disabling token auto mounting alone does not
prevent an authorized Pod creator from requesting credentials in a new Pod.
Tighten OKE workload identity OCI IAM permissions for any service account
used by Pods so the linked OCI access is least privilege and specific to the
workload.
Restrict Pod specs that can increase the impact of Pod creation, including
privileged mode, hostPath, and similar settings, by using Pod Security
Admission or policy as code controls. Use namespace separation or additional
admission policies where Pod creators must be prevented from selecting more
privileged service accounts. Pod Security Admission does not restrict service
account selection.
Review DaemonSet and other broadly deployed workloads first, because a
service account used across many nodes can widen the impact of an excessively
privileged Pod creator.
Remove stale OCI IAM group mappings or Kubernetes RBAC bindings where
applicable so Pod creation is not still reachable through unneeded group
mappings.

## 4.1.5 Ensure that default service accounts are not actively used (Automated)

Level: L1

Create dedicated service accounts for application and automation workloads, and
update those workloads to explicitly set serviceAccountName rather than relying on
the namespace default service account. For workloads that do not need service account
credentials, disable service account token auto mounting and avoid using the default
service account as the active workload identity. Also review the default service account
in each namespace and ensure it is not bound to unnecessary RBAC permissions.
Modify the default service account in each application namespace to set:

```text
automountServiceAccountToken: false
```

Then validate workload manifests, because a Pod
automountServiceAccountToken setting can override the service account setting,
and workloads that actually need Kubernetes API access or OKE workload identity must
use an explicitly assigned service account instead of inheriting default.
Disable token auto mounting on the default service account in one namespace:

```text
kubectl patch serviceaccount default -n $NAMESPACE -p '{"automountServiceAccountToken": false}'
```

Note: Set NAMESPACE to the application namespace before running the command. This
patch does not change existing Pods or move workloads to dedicated service accounts.
Update the workload templates and recreate or roll out affected Pods, then repeat the
audit.

## 4.1.6 Ensure that Service Account Tokens are only mounted where necessary (Automated)

Level: L1

Apply the following steps to reduce unnecessary service account token mounting in
OKE:
Set automountServiceAccountToken to false for Pods and
ServiceAccounts that do not require Kubernetes API access or workload
identity authentication. This reduces unnecessary default token auto mounting.
Update workloads to use a dedicated serviceAccountName instead of
inheriting token behavior from the namespace default service account. Each
application should use its own dedicated service account.
For workloads that need OCI access, use OKE workload identity with a dedicated
service account rather than broad default token mounting. OKE workload identity
uses the combination of cluster, namespace, and service account to grant access
to OCI resources for the intended workload.
Remove unnecessary explicit token projections and token Secret mounts. Apply
changes to workload Pod templates and recreate or roll out affected Pods.
Changing the ServiceAccount alone does not remove token mounts from existing
Pods.
Revalidate workloads after the change to confirm that only Pods with a
documented Kubernetes API or workload identity need continue to receive
service account tokens.

## 4.2.1 Minimize the admission of privileged containers (Automated)

Level: L1

Configure Pod Security Admission on workload namespaces so privileged containers
are denied when new pods are created. For this control, both baseline and restricted
disallow privileged containers, but restricted is typically the stronger choice for user
workloads. Only enforce blocks noncompliant pods. warn and audit are useful during
rollout, but they do not remediate the issue by themselves.
Label each workload namespace to enforce restricted.

```text
kubectl label ns NAMESPACE pod-security.kubernetes.io/enforce=restricted --overwrite
```

Add warn and audit labels during transition so violations are surfaced before or
alongside enforcement.

```text
kubectl label ns NAMESPACE pod-security.kubernetes.io/warn=restricted --overwrite kubectl label ns NAMESPACE pod-security.kubernetes.io/audit=restricted --overwrite
```

Update workload manifests so no regular container, init container, or ephemeral
container uses securityContext.privileged: true. Under the Pod
Security Standards, those fields must be unset or false for baseline and restricted
profiles.
Redeploy or restart affected workloads after the manifest changes so
replacement pods are evaluated under the enforced namespace policy. Pod
Security Admission evaluates pods when they are created.
Review system namespaces separately and do not apply the same labels
everywhere without checking platform requirements. System and platform
components may require elevated settings that should be reviewed and approved
separately from normal workload namespaces.

## 4.2.2 Minimize the admission of containers wishing to share the host process ID namespace (Automated)

Level: L1

Configure Pod Security Admission on workload namespaces so pods that request
spec.hostPID: true are denied at admission time. For this control, the baseline and
restricted Pod Security Standards disallow hostPID, while restricted is typically the
stronger choice for user workloads. For remediation, use enforce because only enforce
rejects violating pods. warn and audit can help during rollout, but they do not block
admission.
Label each workload namespace to enforce restricted.

```text
kubectl label ns NAMESPACE pod-security.kubernetes.io/enforce=restricted --overwrite
```

Add warn and audit during transition if you want visibility into violations before or
alongside enforcement.

```text
kubectl label ns NAMESPACE pod-security.kubernetes.io/warn=restricted --overwrite kubectl label ns NAMESPACE pod-security.kubernetes.io/audit=restricted --overwrite
```

Update workload manifests to remove spec.hostPID: true then redeploy the
affected workloads so new pods are evaluated under the enforced policy.
Review any exceptions separately and keep them limited to approved platform
namespaces or workloads. Exceptions should be documented and tied to a clear
operational requirement. Restrict permissions to change namespace security
labels and to deploy workloads in namespaces that permit host PID sharing.
Check for already running pods that still use host PID sharing, because changing
a namespace to a more restrictive enforced profile does not delete existing pods.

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
spec.hostIPC: true are denied at admission time. For this control, the baseline and
restricted Pod Security Standards disallow hostIPC, while restricted is typically the
stronger choice for user workloads. For remediation, use enforce because only enforce
rejects violating pods. warn and audit can help during rollout, but they do not block
admission.
Label each workload namespace to enforce restricted.

```text
kubectl label ns NAMESPACE pod-security.kubernetes.io/enforce=restricted --overwrite
```

Add warn and audit during transition if you want visibility into violations before or
alongside enforcement.

```text
kubectl label ns NAMESPACE pod-security.kubernetes.io/warn=restricted --overwrite kubectl label ns NAMESPACE pod-security.kubernetes.io/audit=restricted --overwrite
```

Update workload manifests to remove spec.hostIPC: true, then redeploy the
affected workloads so new pods are evaluated under the enforced policy.
Review any exceptions separately and keep them limited to approved platform
namespaces or workloads. Exceptions should be documented and tied to a clear
operational requirement. Restrict permissions to change namespace security labels and
to deploy workloads in namespaces that permit host IPC sharing.
Check for already running pods that still use host IPC sharing, because changing a
namespace to a more restrictive enforced profile does not delete existing pods.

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
namespaces with restricted, or at minimum baseline, and reserve any exceptions for
narrowly approved platform workloads. After updating namespace enforcement, remove
hostNetwork: true from affected manifests and redeploy those workloads so new
pods are evaluated under the enforced policy. For this control, the baseline and
restricted Pod Security Standards disallow hostNetwork, while restricted is typically
the stronger choice for user workloads.
Label each workload namespace to enforce restricted.

```text
kubectl label ns NAMESPACE pod-security.kubernetes.io/enforce=restricted --overwrite
```

Add warn and audit during rollout if you want visibility into violations, but do not rely
on them for remediation because they do not block pod creation.

```text
kubectl label ns NAMESPACE pod-security.kubernetes.io/warn=restricted --overwrite kubectl label ns NAMESPACE pod-security.kubernetes.io/audit=restricted --overwrite
```

Update manifests to remove spec.hostNetwork: true, then redeploy the affected
workloads.
Review any required exceptions separately and keep them limited to approved platform
namespaces or workloads. Exceptions should be documented and tied to a clear
operational requirement. Restrict permissions to change namespace security labels and
to deploy workloads in namespaces that permit host networking. Validate platform
requirements before changing kube-system enforcement.
Check for already running pods that still use host networking, because changing a
namespace to a more restrictive profile does not remove existing pods automatically.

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
at admission time. Use restricted for workload namespaces, or an equivalent policy
engine, because restricted requires allowPrivilegeEscalation=false. Use
enforce for actual remediation, since warn and audit only report violations and do not
block pod creation.
Label each workload namespace to enforce restricted.

```text
kubectl label ns NAMESPACE pod-security.kubernetes.io/enforce=restricted --overwrite
```

Add warn and audit during rollout if you want visibility into violations before or alongside
enforcement.

```text
kubectl label ns NAMESPACE pod-security.kubernetes.io/warn=restricted --overwrite kubectl label ns NAMESPACE pod-security.kubernetes.io/audit=restricted --overwrite
```

Update workload manifests so every regular container, init container, and ephemeral
container explicitly sets:

```text
securityContext:
  allowPrivilegeEscalation: false
```

Redeploy the affected workloads so new pods are evaluated under the enforced policy.
Review any exceptions separately and keep them limited to approved platform
namespaces or workloads. Exceptions should be documented and tied to a clear
operational requirement. Existing pods are not deleted automatically when a
namespace is tightened to a more restrictive profile.

## 4.3.1 Ensure the OKE CNI add-on uses an Oracle supported version (Automated)

Level: L1

Update the OKE CNI add on to an Oracle supported version that is compatible with the
cluster’s Kubernetes version. Configurable add on management is available for
enhanced clusters. If automatic add on updates are enabled and supported by that CNI
release, confirm the cluster is running a supported Kubernetes version so compatible
CNI updates can be applied. If a specific add on version is selected, verify that the
selected version is supported for the cluster’s Kubernetes version and update it when
Oracle publishes a newer supported version.
For the OCI CNI plugin, apply updates using Oracle’s documented approach. The
recommended approach is to provision new nodes so they receive CNI plugin pods
running the latest supported CNI plugin version, then drain and remove nodes running
older CNI plugin pods when appropriate.
For existing nodes that must be updated in place, follow Oracle’s documented CNI pod
recreation process, including any required admission policy changes before deleting
and recreating the CNI pods. Save and restore both the validating admission policy and
its binding as documented. Recheck the running CNI Pod images and networking after
the update.

## 4.3.2 Ensure workload namespaces have required NetworkPolicies defined (Manual)

Level: L1

Follow the documentation and create NetworkPolicy objects as you need them. For
OKE, define NetworkPolicies for workload namespaces based on the required
allowed ingress and egress traffic, and confirm that the cluster uses a supported
NetworkPolicy enforcement model.
Clusters created with OKE use either the OCI CNI plugin or the flannel CNI plugin for
pod networking, depending on the cluster network type and creation path. Oracle
supports NetworkPolicy enforcement through Calico when using the OCI CNI plugin.
Oracle does not support using the Calico network policy engine with the flannel CNI
plugin.
If the cluster uses the OCI CNI plugin, install and configure Calico network policy
enforcement using Oracle’s documented process, then create the required namespace
NetworkPolicies.
If the cluster uses flannel and NetworkPolicy enforcement is required, follow Oracle’s
documented migration or replacement approach rather than installing Calico alongside
flannel. Oracle notes that installing the Calico network policy engine alongside flannel
can cause network issues and is not supported.

## 4.4.1 Prefer exposing secrets as mounted files rather than environment variables (Automated)

Level: L1

Update workloads to consume secrets as mounted files instead of environment
variables. Replace env[].valueFrom.secretKeyRef and envFrom[].secretRef
usage with Kubernetes Secret volumes or the OCI Secrets Store CSI Driver Provider
with the Secrets Store CSI Driver, then update the application to read the secret from
the mounted file path. This reduces the chance of secret values appearing in logs and
aligns with the OCI Vault based file delivery pattern for OKE workloads.
Replace secret environment variables with mounted secret files and update the
application to read from the mounted path.

## 4.4.2 Consider external secret storage (Manual)

Level: L1

Move sensitive application secrets out of native Kubernetes Secret objects and into an
external store such as OCI Vault. Then update OKE workloads to retrieve those secrets
through the OCI Secrets Store CSI Driver Provider with the Secrets Store CSI Driver,
using OCI IAM access through OKE workload identity. This shifts encryption, access
control, rotation, and auditing to OCI instead of leaving those functions primarily in
Secret objects stored inside the cluster.
Create the required secrets in OCI Vault and define workload access with least
privilege OCI IAM policies.
Install and configure the OCI Secrets Store CSI Driver Provider and the Secrets
Store CSI Driver for OKE when using file mounts.
Update workload manifests to mount external secrets through a
SecretProviderClass instead of reading only native Kubernetes Secret
objects.
Enable rotation in OCI and separately enable mounted secret refresh in the CSI
driver and update the application to reload changed files from the mounted path
so secret lifecycle management is handled centrally in OCI. CSI refresh retrieves
updated values. It does not generate new credentials in the external store.
Validate secret retrieval and refresh before removing obsolete Kubernetes Secret
copies.

## 4.5.1 Create administrative boundaries between resources using namespaces (Manual)

Level: L1

Create separate namespaces for teams, applications, or environments that require their
own administrative boundary, and move workloads out of the default namespace into
that managed namespace structure. Make the namespace boundary meaningful by
limiting access to the intended namespaces, applying namespace level governance
such as quotas, limits, service accounts, and network policies, and reducing broad
cluster permissions that bypass the intended separation model. When stronger isolation
is required for mutually untrusted workloads, use separate clusters rather than relying
on namespaces alone.
Create dedicated namespaces for each team, application, or environment that
needs its own administrative boundary.
Move user workloads out of the default namespace and into the appropriate
managed namespaces.
Rebind access with namespace specific Role and RoleBinding objects and,
where used, map OCI IAM users or groups to Kubernetes RBAC permissions
that are limited to the intended namespaces.
Apply ResourceQuota, LimitRange, service accounts, and network policies to
reinforce namespace level governance and traffic separation.
Remove unused namespaces only after confirming that their resources and any
required data are no longer needed, and reduce unnecessary broad cluster
permissions or OCI IAM access that bypass the intended namespace boundary.
Create dedicated namespaces, move workloads out of default, limit access by
namespace, and apply quotas, limits, service accounts, and network policies to enforce
the administrative boundary.

## 4.5.2 Apply securityContext controls to pods and containers (Manual)

Level: L1

Use securityContext settings in workload manifests and enforce the required Pod
Security Standard with Pod Security Admission or an equivalent admission policy. Avoid
using legacy PodSecurityPolicy manifests for current OKE clusters.
For normal application workloads, configure pod and container securityContext
settings that align to the intended security level. Common settings include running as a
non root user, disabling privilege escalation, dropping unnecessary Linux capabilities,
and setting read only root filesystems where the application supports it. Restrict host
namespace use through the pod spec fields hostPID, hostIPC, and hostNetwork.
Add the following securityContext settings to each container definition. Apply them
to init containers and ephemeral containers too, if the Pod uses them.

```text
securityContext:
  runAsNonRoot: true
  allowPrivilegeEscalation: false
  capabilities:
    drop:
      - ALL
```

Label workload namespaces to enforce the required Pod Security Standard.

```text
kubectl label ns NAMESPACE pod-security.kubernetes.io/enforce=restricted --overwrite
```

Add warn and audit labels during rollout if you want visibility into violations before
or alongside enforcement.

```text
kubectl label ns NAMESPACE pod-security.kubernetes.io/warn=restricted --overwrite kubectl label ns NAMESPACE pod-security.kubernetes.io/audit=restricted --overwrite
```

Redeploy affected workloads after manifest changes so replacement pods are
evaluated under the enforced namespace policy. Review system namespaces
separately because platform components can require different security settings.

## 4.5.3 The default namespace should not be used (Manual)

Level: L1

Move user workloads out of the default namespace and place them in dedicated
namespaces that reflect the intended team, application, or environment boundary.
Namespaces are the core logical partition for multi tenancy, but they only become
meaningful administrative boundaries when they are paired with namespace level
access, service accounts, quotas, limits, and network policies. Because namespaced
objects can fall back to default when the deployment workflow does not select another
namespace, remediation should address both existing workloads and the deployment
process that created them there.
Create dedicated namespaces for each team, application, or environment that
needs its own administrative boundary.
Move user workloads out of the default namespace and into the appropriate
managed namespaces.
Update manifests, Helm values, GitOps definitions, and pipeline defaults so
namespaced resources explicitly target the intended namespace through
metadata.namespace or the deployment tool’s namespace configuration and
are not created in default by omission.
Rebind access with namespace level Kubernetes Role and RoleBinding
objects and, where OCI IAM users or groups are mapped to Kubernetes RBAC,
limit the resulting Kubernetes permissions to the intended namespaces.
Apply namespace level governance such as ResourceQuota, LimitRange,
dedicated service accounts, and network policies so the namespace boundary
supports resource control, identity separation, and Pod to Pod traffic isolation.
Remove unnecessary user workloads and broad operational access from default,
and use separate clusters rather than namespaces alone when stronger isolation
is required for less trusted workloads.
Move workloads out of default, enforce explicit namespaces in deployment
workflows, and bind access and governance controls to the target namespaces.

## 5.1.1 Ensure image vulnerability scanning uses OCIR or a third party provider (Manual)

Level: L1

Enable image vulnerability scanning for OCIR repositories that supply container images
to OKE workloads, or use an approved third party image scanning provider that
produces equivalent vulnerability findings before image promotion and deployment. For
OCIR, configure OCI Vulnerability Scanning with a container scan recipe and target for
the repositories that store OKE images.
Identify the OCIR repositories and compartments that provide images to OKE
workloads. This establishes which repositories must be included in the scanning
coverage.
Grant the vulnerability-scanning-service service permission to read repos and
compartments for the required scanning coverage.
Configure OCI Vulnerability Scanning for the required repositories. Create a container
image scan recipe in the compartment that will manage the scan configuration.

```text
oci vulnerability-scanning container scan recipe create --display-name $SCAN_RECIPE_NAME --compartment-id $COMPARTMENT_ID --scan-settings '{"scanLevel":"STANDARD"}'
```

Generate the target registry JSON template and update it for the OCIR repositories that
must be scanned.

```text
oci vulnerability-scanning container scan target create --generate-param-json-input target-registry > target-registry.json
```

Create a container scan target that applies the scan recipe to the selected OCIR
repositories.

```text
oci vulnerability-scanning container scan target create --compartment-id $COMPARTMENT_ID --container-scan-recipe-id $CONTAINER_SCAN_RECIPE_OCID --target-registry file: //target-registry.json
```

Review vulnerability findings and rebuild, replace, or prevent deployment of images with
unacceptable risk before they are used by OKE workloads. This makes the control
operational rather than leaving findings unaddressed.

## 5.1.2 Restrict OKE and Kubernetes API access to required users (Manual)

Level: L1

By default, users are not assigned any Kubernetes RBAC roles (or clusterroles) by
default. So before attempting to create a new role (or clusterrole), you must be assigned
an appropriately privileged role (or clusterrole). A number of such roles and clusterroles
are always created by default, including the cluster-admin clusterrole (for a full list,
see Default Roles and Role Bindings in the Kubernetes documentation). The cluster-
admin clusterrole essentially confers superuser privileges. A user granted the cluster-
admin clusterrole through a ClusterRoleBinding can perform any operation across
all namespaces in a given cluster.
Remove or reduce OCI IAM policies that grant unnecessary OKE permissions, and use
Kubernetes RBAC roles and rolebindings to grant only the required Kubernetes API
permissions inside the cluster. Avoid granting cluster-admin unless full cluster
administration is required. Review high privilege service accounts and automation
identities separately before making changes to avoid disrupting required platform
operations. Validate that approved operations still succeed and removed permissions
are no longer effective after the changes.

## 5.1.3 Restrict OCIR access for OKE workloads to required image pulls (Manual)

Level: L1

Enforce pull-only OCIR access for OKE workload image pull identities by limiting the
OCI IAM users, groups, repository access policies, and imagePullSecrets used to
retrieve private images. The runtime pull path should allow only the repository access
required to pull image layers and manifests. Broader permissions that allow pushing
images, deleting repositories, changing repository visibility, or managing repository
metadata are not required just to start workloads.
Identify the OCI identities, groups, policies, and imagePullSecrets used by
OKE workloads to pull private OCIR images.
Remove broader OCIR policies from runtime image pull identities. Avoid granting
manage repos to identities that only need image pull access.
Replace broad repository access with read repos for the required repositories or
compartments. Oracle documents read repos as the policy level that allows
pulling images from Container Registry.
Allow group \<image-puller-group\> to read repos in compartment
\<compartment-name\>
Where possible, limit access to the required repositories by repository name
condition.
Allow group \<image-puller-group\> to read repos in compartment
\<compartment-name\> where all { target.repo.name=/app-
prefix*/ }
Remove or replace policies that add push, delete, or repository management
access unless there is a documented operational need.
Check workload manifests and Kubernetes imagePullSecrets so only
approved secrets are used for pulling private OCIR images.
Retest image pulls after the change. Confirm that OKE workloads can still pull required
private OCIR images and that the runtime identity no longer has broader repository
access than needed. Verify an actual registry pull rather than relying on an image
already cached on a worker node.

## 5.1.4 Allow only approved container registries for images used by OKE workloads (Manual)

Level: L1

Restrict OKE workloads to approved container registries by enforcing image source
controls at admission time, rather than relying only on CI/CD checks or written
standards. Enforcement can be implemented with an admission controller so image
references are checked before the deployment is persisted. For OCIR images, use OKE
image verification policies when signed image enforcement is required, so only images
signed with approved OCI Vault keys are admitted. The approved registry list must also
include the Oracle managed image sources required for platform components and add
ons.
Include approved OCIR repositories, explicitly approved third party registries, and
Oracle managed registries required for OKE platform components and add ons in
the approved registry list.
Configure an admission control path so image registry source is checked before
the workload is admitted.
Apply the policy to workload namespaces while accounting for system
namespaces and approved operational exceptions so required platform
components are not blocked.
Configure OKE image verification policies for OCIR images when stronger supply
chain controls are required, using approved OCI Vault keys.
Confirm approved registries are allowed, unapproved registries are denied, and
update the approved registry list when new add ons, vendor components, or
trusted registries are introduced.

## 5.2.1 Use dedicated Kubernetes service accounts for OKE workloads (Automated)

Level: L1

Use dedicated Kubernetes service accounts for OKE workloads and associate OCI
permissions to those service accounts instead of relying on the namespace default
service account or broad node based OCI permissions. Use OKE workload identity for
workloads that need OCI resource access. Create one dedicated service account and
OCI IAM policy design for each application or distinct permission boundary, and update
workload manifests to reference the intended service account explicitly. Disable
automatic service account token mounting for workloads that do not need Kubernetes
API access or a token for OKE workload identity. After migrating workloads to dedicated
service accounts, restrict access to node or instance principal credentials where
applicable so pods cannot inherit broader node credentials.
Create a dedicated Kubernetes service account for each application or distinct
OCI permission boundary instead of sharing the namespace default service
account.
Associate that service account with least privilege OCI IAM permissions by using
OKE workload identity.
Update workload manifests to set spec.serviceAccountName explicitly so the
intended service account is always used.
Set automountServiceAccountToken: false for pods or service accounts
that do not need Kubernetes API access or a token for OKE workload identity.
Restrict node or instance principal access where applicable so workloads use the
dedicated service account identity path and cannot also inherit broader node
credentials.

## 5.3.1 Use customer managed KMS keys for OKE envelope encryption of Kubernetes secrets (Manual)

Level: L1

Configure the OKE cluster to use a customer managed OCI Vault key for envelope
encryption of Kubernetes secrets so secret data stored through the Kubernetes API is
protected with a customer managed master encryption key. This requires an existing
master encryption key in OCI Vault, with policy permissions that allow OKE clusters to
use the key.
OKE does not allow you to enable customer managed Kubernetes secrets encryption
on an existing cluster after creation. Oracle documents that this option is selected when
creating a new cluster through the Custom Create workflow or with the OCI CLI by
specifying the Vault key OCID.
After the new cluster is created, the key must remain enabled and accessible.
Disabling, deleting, or breaking access to the associated key can place the
cluster in a degraded or unrecoverable state.
Create or identify a customer managed OCI Vault master encryption key that
already exists and is allowed for OKE use.
Create the required IAM policy so the OKE cluster can use the key. Oracle
documents either an any-user policy with request.principal.type =
'cluster' and the target key OCID, or a dynamic group policy for clusters that
need access to the key.
Create a new OKE cluster with the existing OCI Vault key OCID for Kubernetes
secrets encryption. Replace the variables with real values before running the
command. In this command, CLUSTER_NAME is the OKE cluster name,
COMPARTMENT_ID is the target compartment, VCN_OCID is the VCN,
KUBERNETES_VERSION is the selected Kubernetes version, and KEY_OCID is
the existing OCI Vault key OCID.

```text
oci ce cluster create \
  --name $CLUSTER_NAME \
  --compartment-id $COMPARTMENT_ID \
  --vcn-id $VCN_OCID \
  --kubernetes-version $KUBERNETES_VERSION \
  --kms-key-id $KEY_OCID
```

Recheck the cluster configuration and confirm that data."kms-key-id"
contains the expected customer managed OCI Vault key OCID.
Keep the associated OCI Vault key enabled and do not delete it while the cluster
depends on it. Rotating the Vault key does not automatically re-encrypt existing
Kubernetes secrets. If existing secrets must use the new key version, follow
Oracle’s procedure to update and re-encrypt them.
For an existing OKE cluster that was not created with a customer managed key, create
a replacement cluster with the required key configuration and migrate workloads to the
new cluster.

## 5.4.1 Restrict OKE control plane endpoint access using private endpoints or approved CIDRs (Automated)

Level: L1

Restrict access to the OKE Kubernetes API endpoint by using a private endpoint where
possible, or by limiting public endpoint access through OCI network security groups or
security lists. The Kubernetes API endpoint is hosted in a VCN subnet, and Oracle
recommends using network security groups or security lists to control access to that
subnet.
For new clusters, place the Kubernetes API endpoint in a private subnet when internet
access to the API endpoint is not required.

```text
oci ce cluster create \
  --name $CLUSTER_NAME \
  --compartment-id $COMPARTMENT_ID \
  --vcn-id $VCN_OCID \
  --kubernetes-version $KUBERNETES_VERSION \
  --endpoint-subnet-id $PRIVATE_ENDPOINT_SUBNET_OCID \
  --endpoint-public-ip-enabled false
```

If the Kubernetes API endpoint must have a public IP address, update the endpoint
subnet security list or endpoint network security group so TCP/6443 is allowed only from
approved administrator, bastion, VPN, FastConnect, or automation CIDRs. Preserve
required worker node and Pod access to the API endpoint. Do not leave Kubernetes API
endpoint access open to 0.0.0.0/0 unless there is a documented and approved
requirement.
If an existing cluster uses a public Kubernetes API endpoint and a private endpoint is
required, first verify private connectivity through bastion, VPN, FastConnect, or peered
VCN access and update kubeconfig to use the private endpoint. Then disable the public
IP on the existing cluster and update route and security rules as required. A replacement
cluster is not required solely to remove public IP access.

```text
oci ce cluster update-endpoint-config --cluster-id $CLUSTER_ID --is-public-ip-enabled false
```

## 5.4.2 Enable private OKE control plane access and disable public IP access (Automated)

Level: L1

Use private OKE control plane access by placing the Kubernetes API endpoint in a
private subnet and disabling public IP assignment. This keeps Kubernetes API access
on the VCN or an approved private network path.
For a new cluster, create the Kubernetes API endpoint in a private subnet and do not
assign a public IP address.

```text
oci ce cluster create \
  --name $CLUSTER_NAME \
  --compartment-id $COMPARTMENT_ID \
  --vcn-id $VCN_OCID \
  --kubernetes-version $KUBERNETES_VERSION \
  --endpoint-subnet-id $PRIVATE_ENDPOINT_SUBNET_OCID \
  --endpoint-public-ip-enabled false
```

For an existing cluster, update the endpoint configuration so the Kubernetes API
endpoint is not assigned a public IP address. Before disabling public access, configure
kubeconfig to use the private endpoint and verify that administrators and automation
can connect through the approved private network path.

```text
oci ce cluster update-endpoint-config \
  --cluster-id $CLUSTER_ID \
  --is-public-ip-enabled false
```

Note: After changing whether a public IP address is assigned to the Kubernetes API
endpoint, update route rules and security rules appropriately. Validate administrator,
automation, and node access through the private endpoint before removing any
temporary access path.

## 5.4.3 Ensure clusters are created with Private Nodes (Manual)

Level: L1

For existing worker nodes that run in public subnets, remediate the nodes by replacing
them with a new node pool that uses only private subnets, then migrating workloads and
retiring the original node pool. The target private subnets should prohibit public IP
assignment on VNICs and should not have a default route to an Internet Gateway. If
outbound access is required for image pulls or OCI API calls, provide it through a NAT
gateway, service gateway, or the required private network path instead.
Create a new node pool that uses only private subnet IDs. Do not reuse public
subnets for the replacement worker nodes.
Ensure the replacement subnets prohibit public IP assignment on VNICs, so new
worker instances are launched without public IPs.
Ensure the route tables for those subnets do not send 0.0.0.0/0 directly to an
Internet Gateway. If internet egress is needed, route it through a NAT gateway or
use a service gateway for supported OCI service access. OCIR image pulls and
other required service access must remain available through the approved
private egress design.
If custom node pool configuration or instance settings are used, confirm any
additional VNICs also use private subnets and have no public IP addresses.

## 5.4.4 Ensure Network Policy is Enabled and set as appropriate (Manual)

Level: L1

For OKE, do not use an isNetworkPolicyEnabled cluster flag. Configure
NetworkPolicy enforcement by using a supported enforcement solution and then
create the required Kubernetes NetworkPolicy resources.
If the cluster uses the OCI CNI plugin, install and configure the Calico network policy
engine using Oracle’s documented process, then apply NetworkPolicy resources to
workload namespaces.
If the cluster uses flannel and NetworkPolicy enforcement is required, follow Oracle’s
documented approach to replace flannel with Calico for new nodes, or create a
replacement cluster design that supports the required policy enforcement. Do not install
Calico alongside flannel. The replacement procedure requires disabling the flannel add
on first and applies only to subsequently created nodes. Oracle recommends against
replacing flannel on clusters with existing worker nodes.
Define namespace level NetworkPolicies after enforcement is available, and
apply a restrictive default policy to each workload namespace where required.
Add allow rules for required traffic and create specific NetworkPolicy resources to
allow communication only between approved pods or namespaces.
Apply a Default Deny All Policy covering both ingress and egress. Add specific policies
for authorized communication by defining NetworkPolicy manifests that explicitly allow
required traffic between trusted workloads, services, or namespaces.

## 5.4.5 Use TLS certificates on OKE load balancer listeners for encrypted client connections (Manual)

Level: L1

Configure every client facing OKE load balancer listener to use HTTPS or TLS with a
valid certificate so client to load balancer traffic is encrypted in transit. For OCI Load
Balancer backed Service resources, configure SSL/TLS listener ports and associate a
TLS certificate using Kubernetes secrets or OCI Certificates based configuration. For
OCI native ingress controller resources, configure HTTPS/TLS listeners and associate
the required Kubernetes secret or certificate OCID. If the design requires encryption
beyond the load balancer, configure or retain backend TLS because listener TLS alone
protects only the client facing connection.
Add a valid certificate to each client facing OCI Load Balancer or OCI native
ingress controller listener that should serve encrypted traffic.
For OCI Load Balancer services, set service.beta.kubernetes.io/oci-
load-balancer-ssl-ports to the required listener ports and configure the
appropriate TLS certificate source. Use either the TLS secret annotation or the
OCI Certificates mapping annotation, not both.
For OCI native ingress controller resources, configure HTTPS listeners and
associate the required certificate source with the listener configuration.
Replace or renew invalid certificates and configure or retain backend TLS where
backend encryption is required.
