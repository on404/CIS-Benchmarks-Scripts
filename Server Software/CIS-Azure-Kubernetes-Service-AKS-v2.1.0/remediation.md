# Remediation steps - CIS Azure Kubernetes Service (AKS) Benchmark v2.1.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 2.1.1 Enable Diagnostic Platform Logs and Metrics (Manual)

Level: L1

Configure a diagnostic setting for the AKS control plane resource logs as follows:
1. Create or identify a Log Analytics workspace. Prefer the workspace used for the
cluster’s container logs. The workspace can be in another subscription when the
administrator has the required Azure RBAC access to both subscriptions.
2. In the Azure portal, open the AKS cluster.
3. Select Monitoring, Diagnostic settings.
4. Select Add diagnostic setting.
5. Enter a descriptive name such as Collect Control Plane Logs.
6. Select Send to Log Analytics workspace, choose the workspace, and select
Resource specific. Add Azure Storage when audit retention requirements justify
a lower cost archival destination, or Azure Event Hubs when logs must be
forwarded to an external monitoring or security system.
7. Select only the categories required for the cluster. Use the following initial
configuration and add other categories as monitoring needs develop:
• Send kube-apiserver to Log Analytics.
• Send kube-audit-admin to Log Analytics.
• Send kube-controller-manager to Log Analytics.
• Send cluster-autoscaler to Log Analytics when autoscaling is
enabled.
• Send guard to Log Analytics when Microsoft Entra ID is enabled.
• Send kube-audit to Azure Storage when a full API audit trail, including
get and list events, must be retained.
• Add kube-scheduler, cloud-controller-manager, CSI controller,
Karpenter, or Fleet categories only when they support an identified
operational requirement.
8. Leave AllMetrics disabled unless platform metrics must be exported for
retention or correlation in Log Analytics. Azure collects platform metrics
automatically, and current guidance recommends avoiding redundant metric
export. If this control specifically requires metrics in the destination, select
AllMetrics.
9. Save the diagnostic setting.
10. Allow up to 90 minutes for data to begin reaching the destination. If no data
appears within 24 hours, verify that relevant events were generated and
troubleshoot the routing configuration.
Confirm that Log Analytics receives records in AKSControlPlane,
AKSAuditAdmin, or AKSAudit, according to the enabled categories.
Do not enable both audit categories without a defined requirement. kube-audit-admin
excludes get and list events and is appropriate for routine monitoring of modifying API
operations. kube-audit provides the broader trail but can generate substantial volume
and cost.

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
node. For example,

```text
chown root:root <proxy kubeconfig file>
```

## 3.1.3 Ensure that the azure.json file has permissions set to 644 or more restrictive (Automated)

Level: L1

Run the following command (using the config file location identified in the Audit step)

```text
chmod 644 /etc/kubernetes/azure.json
```

## 3.1.4 Ensure that the azure.json file ownership is set to root:root (Automated)

Level: L1

Run the following command (using the config file location identified in the Audit step)

```text
chown root:root /etc/kubernetes/azure.json
```

## 3.2.1 Ensure that the --anonymous-auth argument is set to false (Automated)

Level: L1

If the --anonymous-auth parameter is not set to false and manual modification is
required, review the following file, which contains the KUBELET_FLAGS values used to
build the kubelet command-line parameters.

```text
/etc/default/kubelet
```

Before editing anything, enter debug mode and run chroot to verify what your node is
actually using:

```text
kubectl debug node/$NODE_NAME -it --image=$IMAGE --profile=general
chroot /host
systemctl cat kubelet
```

If the service shows an EnvironmentFile=/etc/default/kubelet or references
KUBELET_FLAGS, that is the file you would edit. If it does not, then the next place to
check is the kubelet systemd unit or drop-in, such as:

```text
/etc/systemd/system/kubelet.service
/etc/systemd/system/kubelet.service.d/*.conf
```

After a changing the kubelet config file, restart the kubelet service and check status.
The usual recheck sequence would be:

```text
systemctl daemon-reload
systemctl restart kubelet
systemctl status kubelet -l
ps -efww | grep '[k]ubelet' | grep -- '--anonymous-auth'
```

Important: Microsoft does not recommend managing this control by manually editing
node-local kubelet files and restarting kubelet. In AKS, anonymous-auth is not typically
exposed through the supported kubelet customization options, and manual changes at
the node level are not considered a supported or persistent method of configuration.

## 3.2.2 Ensure that the --authorization-mode argument is not set to AlwaysAllow (Automated)

Level: L1

If the --authorization-mode parameter is not set to Webhook and manual
modification is required, review the following file, which contains the KUBELET_FLAGS
values used to build the kubelet command-line parameters.

```text
/etc/default/kubelet
```

Before editing anything, enter debug mode and run chroot to verify what your node is
actually using:

```text
kubectl debug node/$NODE_NAME -it --image=$IMAGE --profile=general
chroot /host
systemctl cat kubelet
```

If the service shows an EnvironmentFile=/etc/default/kubelet or references
KUBELET_FLAGS, that is the file you would edit. If it does not, then the next place to
check is the kubelet systemd unit or drop-in, such as:

```text
/etc/systemd/system/kubelet.service
/etc/systemd/system/kubelet.service.d/*.conf
```

After a changing the kubelet config file, restart the kubelet service and check status.
The usual recheck sequence would be:

```text
systemctl daemon-reload
systemctl restart kubelet
systemctl status kubelet -l
ps -efww | grep '[k]ubelet' | grep -- '--anonymous-auth'
```

Important: In AKS, kubelet authorization-mode is not normally exposed through the
supported kubelet customization subset. If a change is required outside that subset, the
preferred AKS approach is to use a Kubernetes-native mechanism such as a privileged
DaemonSet rather than manually editing individual worker nodes. If the setting is found
to be AlwaysAllow on a managed AKS node, node drift investigation or Microsoft
support engagement should be considered.

## 3.2.3 Ensure that the --client-ca-file argument is set as appropriate (Automated)

Level: L1

If the --client-ca-file parameter is not set to a valid file path, and manual
modification is required, review the following file, which contains the KUBELET_FLAGS
values used to build the kubelet command-line parameters.

```text
/etc/default/kubelet
```

Before editing anything, enter debug mode and run chroot to verify what your node is
actually using:

```text
kubectl debug node/$NODE_NAME -it --image=$IMAGE --profile=general
chroot /host
systemctl cat kubelet
```

If the service shows an EnvironmentFile=/etc/default/kubelet and references
KUBELET_FLAGS, that is the file you would edit. If it does not, then the next place to
check is the kubelet systemd unit or drop-in, such as:

```text
/etc/systemd/system/kubelet.service
/etc/systemd/system/kubelet.service.d/*.conf
```

After a changing the kubelet config file, restart the kubelet service and check status.
The usual recheck sequence would be:

```text
systemctl daemon-reload
systemctl restart kubelet
systemctl status kubelet -l
ps -efww | grep '[k]ubelet' | grep -- '--client-ca-file'
```

Important: The kubelet --client-ca-file setting remains a valid AKS security control
however it is not typically exposed through the supported AKS kubelet customization
subset. If a change is required outside that supported subset, the preferred AKS
approach is to use a Kubernetes-native mechanism such as a privileged DaemonSet
rather than manually editing individual worker nodes. If the setting is missing or
incorrectly configured on a managed AKS node, node drift investigation or Microsoft
support engagement should be considered.

## 3.2.4 Ensure that the --read-only-port is set to 0 (Manual)

Level: L1

If the --read-only-port parameter is not set to 0, and manual modification is
required, review the following file, which contains the KUBELET_FLAGS values used to
build the kubelet command-line parameters.

```text
/etc/default/kubelet
```

Before editing anything, enter debug mode and run chroot to verify what your node is
actually using:

```text
kubectl debug node/$NODE_NAME -it --image=$IMAGE --profile=general
chroot /host
systemctl cat kubelet
```

If the service shows an EnvironmentFile=/etc/default/kubelet and references
KUBELET_FLAGS, that is the file you would edit. If it does not, then the next place to
check is the kubelet systemd unit or drop-in, such as:

```text
/etc/systemd/system/kubelet.service
/etc/systemd/system/kubelet.service.d/*.conf
```

After a changing the kubelet config file, restart the kubelet service and check status.
The usual recheck sequence would be:

```text
systemctl daemon-reload
systemctl restart kubelet
systemctl status kubelet -l
ps -efww | grep '[k]ubelet' | grep -- '--client-ca-file'
```

Important: In AKS, --read-only-port should be set to 0 to disable the kubelet’s
unauthenticated read-only endpoint. Although a manual change in /etc/default/kubelet
may work temporarily on a node after restarting kubelet, it is not the supported or
durable AKS method for enforcing this control. The supported path, if available in your
environment, would be through an AKS API or CLI-based kubelet configuration
workflow rather than editing /etc/default/kubelet on the node. If your cluster appears to
have a nonzero read-only port, verify with Microsoft support rather than first manually
updating the parameter.

## 3.2.5 Ensure that the --make-iptables-util-chains argument is set to true (Automated)

Level: L1

Remediation note: In AKS, makeIPTablesUtilChains should be set to true. A
blank result from a file or process-argument check is not automatically a finding,
because Kubernetes defaults this setting to true and the value may not be written
explicitly on the node. If the effective kubelet value is actually false, remediation should
begin by validating the effective running configuration and then, if needed, use a
Kubernetes-native node customization method rather than relying on ad hoc edits to
individual worker nodes.
• Verify the effective kubelet value first. Check the running kubelet configuration
and confirm whether makeIPTablesUtilChains is actually true or false,
because a blank file or process result may simply mean the kubelet is using its
built-in default of true.
• If the value is true, no remediation is required, even if the setting is not explicitly
present in a node-local file.
• If the value appears unexpectedly false on a managed AKS node and there is
no intentional node customization in place, investigate for node drift and consider
Microsoft support rather than assuming the setting should be repaired by hand on
a single node.

## 3.2.6 Ensure that the kubelet eventRecordQPS setting is configured to a level that ensures appropriate event capture (Automated)

Level: L2

Remediation: There is no documented Microsoft-supported setting that lets you directly
change eventRecordQPS through the standard AKS kubelet customization subset.
Because of that, remediation should begin with confirming the effective running value on
the worker node and determining whether there is an actual event-capture problem,
rather than assuming a file-level mismatch requires correction. Manual edits to node-
local kubelet files are not the preferred AKS approach because they fall outside the
managed configuration model and may not persist through lifecycle operations such as
node replacement, upgrade, scale, or reboot. If the value appears incorrect because of
prior customization or node drift, the cleanest supported path is to return the node pool
to AKS-managed behavior, typically by recreating the affected node pool.
• Verify the effective eventRecordQPS value on the affected worker node before
taking any corrective action.
• Confirm that there is an actual event-capture problem, such as throttled or
missing kubelet events under load.
• Do not manually edit /etc/default/kubelet or other node-local kubelet files,
because that is not the supported AKS remediation path.
• If the value appears incorrect because of node drift or prior customization,
recreate the affected node pool to return it to AKS-managed defaults.
• If a specific custom nonzero value is required, open a Microsoft support case to
confirm the supported path for your AKS version.

## 3.2.7 Ensure that rotateCertificates is set to true (Automated)

Level: L2

If an audit shows rotateCertificates set to false or blank, the preferred
remediation is to replace the affected node pool with a new pool and let the kubelet
come up through the normal AKS node-pool configuration path, rather than trying to
force a one-off manual change onto existing nodes. This is the preferred approach
because the setting affects kubelet client certificate rotation, which is part of how each
node maintains authenticated trust with the Kubernetes API server over time.
Rebuilding the pool allows new nodes to be provisioned, bootstrapped, and joined
through the same managed configuration path, which helps ensure consistent kubelet
behavior across the pool and avoids carrying forward nodes whose certificate lifecycle
or startup arguments may already have drifted from the intended state.
The rebuilding the node pool supports durability and consistency:
• AKS applies kubelet tuning through node-pool configuration rather than through
ad hoc per-node changes.
• A manual edit to /etc/default/kubelet does not work well because it
changes only the local VM, can be overwritten during reprovisioning or image
refresh, and can leave nodes in the same pool running with different kubelet
behavior.
• Because rotateCertificates is not handled as a normal AKS-exposed
node-pool setting, az aks nodepool update is not a dependable way to remediate
this finding.
• Replacing the node pool helps ensure the kubelet starts through a repeatable,
pool-level configuration path instead of relying on one-off node changes that may
not remain consistent across the environment.
Important: Editing /etc/default/kubelet is not recommended, even if it appears
to work, because that file feeds KUBELET_EXTRA_ARGS, which acts as a last-resort
override with higher priority than conflicting kubelet configuration. That makes the
change node-local hard to govern, can mask the intended kubelet config, and can
create configuration drift between nodes in the same pool. In AKS, that risk is even
greater because normal lifecycle events such as scale-out, upgrade, or reimage can
replace the VM and remove reliance on the original hand-edited state.

## 3.2.8 Ensure that the RotateKubeletServerCertificate argument is set to true (Automated)

Level: L1

If an audit shows RotateKubeletServerCertificate set to false or blank, the
preferred remediation method is to replace the affected node pool with a new pool and
let the kubelet come up through the normal AKS-managed bootstrap path, rather than
trying to update the setting manually into existing nodes. This is preferred because the
kubelet serving certificate rotation in Kubernetes is tied to serverTLSBootstrap, which
moves the kubelet away from a self-signed serving certificate and into the CSR-based
certificate workflow, while AKS treats kubelet serving certificate rotation as a managed
platform capability on supported node pools. In addition, replacing the node pool gives
you a consistent, repeatable way to bring every node up through the same managed
certificate path.
The rebuilding the node pool supports durability and consistency:
• AKS applies kubelet and OS tuning through node-pool provisioning and a
documented subset of supported node configuration, rather than through ad hoc
manual changes.
• A manual edit to /etc/default/kubelet is not recommended because that
file feeds KUBELET_EXTRA_ARGS, which Kubernetes describes as a last-resort
override that is applied last and therefore has the highest priority over conflicting
with kubelet settings.
• Running az aks nodepool update is not a reliable fix for this control
because kubelet serving certificate rotation is handled by AKS as a managed
capability, not as a normal kubelet setting you manually toggle.
• Replacing the node pool is more reliable method because all new nodes are
rebuilt through the same managed bootstrap path, which keeps serving-
certificate behavior consistent across the pool.
Important: Directly editing /etc/default/kubelet may appear to work temporarily,
but it is a poor solution because it bypasses the normal managed lifecycle and relies on
a high-priority local override. For RotateKubeletServerCertificate specifically,
that is especially problematic because the setting relates to the kubelet’s serving-side
TLS identity and CSR flow, so a one-off manual edit can leave one node behaving
differently from the rest of the pool while future replacement nodes come up using the
managed AKS behavior instead.

## 4.1.1 Ensure that the cluster-admin role is only used where required (Manual)

Level: L1

Review all ClusterRoleBinding objects that grant access to the Kubernetes
cluster-admin role and identify the users, groups, or service accounts associated
with each binding. Validate whether each principal still requires full cluster-wide
administrative access or whether its responsibilities can be met through a lower-
privileged role, preferably a namespace-scoped Role/RoleBinding or a more limited
ClusterRole, in accordance with AKS and Kubernetes least-privilege guidance.
Where full administrative access is not required, first assign the principal to an approved
lower-privilege role and confirm that required operational tasks continue to function as
expected. After the replacement access has been validated, remove the unnecessary
cluster-admin binding to reduce the risk of privilege escalation and cluster-wide
misuse.

```text
kubectl delete clusterrolebinding [name]
```

## 4.1.2 Ensure access to Secrets is minimized and granted only where required (Manual)

Level: L1

Where access is not required, remove get, list, and watch access to Secret objects
in the cluster. For Kubernetes RBAC, remove the unnecessary verbs from the
applicable Role or ClusterRole, or remove the binding that grants the role to the
identity. For Microsoft Entra ID authorization, replace broad assignments with a role that
does not permit Secret access, such as Azure Kubernetes Service RBAC Reader when
read access to other resources is sufficient.
Confirm that workloads, controllers, and administrative processes continue to function
with the replacement permissions before removing the existing access.

## 4.1.3 Minimize wildcard use in Roles and ClusterRoles (Manual)

Level: L1

Replace wildcard entries in Role and ClusterRole objects with only the specific
verbs, resources, and apiGroups required for the workload or administrator function.
Prefer Role and RoleBinding objects within the required namespace instead of
permissions throughout the cluster wherever possible.
This is particularly important for service accounts and controllers because extended
Kubernetes RBAC rules can still over privilege workloads even when human user
access is managed through Microsoft Entra ID authorization for the Kubernetes API.

## 4.1.4 Minimize access to create pods (Manual)

Level: L1

The following steps help reduce pod creation access to the minimum required in AKS:
• Identify all Azure role assignments used by Microsoft Entra ID authorization for
the Kubernetes API and Kubernetes RBAC bindings that allow pod creation,
including access within a namespace and access throughout the cluster.
• Remove pod creation rights from any user, group, or service account that does
not have a documented operational need.
• Replace broad permissions with a role that has only the required permissions,
preferably limited to the required namespace rather than throughout the cluster.
• Ensure workloads use dedicated service accounts with only the permissions
required for the application or controller.
• Revalidate access after changes to confirm required workloads still run and
unnecessary pod creation rights have been removed.

## 4.1.5 Ensure that default service accounts are not actively used (Automated)

Level: L1

Apply the following steps to replace default service account usage with dedicated,
workload identities in AKS:
• Update workloads to explicitly set a dedicated serviceAccountName instead of
inheriting the namespace default service account.
• Remove unnecessary RoleBinding and ClusterRoleBinding assignments from the
default service account, and keep any remaining access minimal and limited to
the required namespace.
• Set automountServiceAccountToken to false where Kubernetes API
access is not required to prevent default token automatic mounting.
• Review both the ServiceAccount and Pod settings for
automountServiceAccountToken, and treat the Pod value as authoritative
when both are defined.
• For workloads that need Azure resource access, use Microsoft Entra Workload
ID with a dedicated service account and explicit workload configuration instead of
the namespace default service account.

## 4.1.6 Ensure that Service Account Tokens are only mounted where necessary (Automated)

Level: L1

Apply the following steps to reduce unnecessary service account token mounting in
AKS:
• Set automountServiceAccountToken to false for pods and service
accounts that do not require Kubernetes API access.
• Update workloads to use a dedicated serviceAccountName only where a
service account token is operationally required, instead of inheriting token
behavior from the namespace default service account.
• For workloads that need Azure resource access, use Microsoft Entra Workload
ID with a dedicated service account, the required pod label, and explicit workload
configuration rather than broad default token mounting.
• Revalidate workloads after the change to confirm that only pods with a
documented need continue to receive service account tokens.

## 4.1.7 Limit use of the Bind, Impersonate and Escalate permissions in the Kubernetes cluster (Manual)

Level: L1

Remove bind, escalate, and impersonate permissions from any custom Role,
ClusterRole, or Azure custom role that does not require them for an approved
administrative function. Where these permissions are required, keep them limited to the
required resources and namespace and avoid assigning them to workload service
accounts, since AKS recommends minimum required permissions and service accounts
continue to rely on Kubernetes RBAC.
• Update each affected custom Role to remove unnecessary bind, escalate, or
impersonate rules.
• Update each affected custom ClusterRole to retain only the specific elevated
permission that is explicitly required.
• Remove unnecessary corresponding DataActions from Azure custom roles used
to authorize access to the Kubernetes API.
• Replace broad assignments with roles that have fewer permissions, and limit
access to the required namespace rather than the entire cluster where possible.
• Do not assign these permissions to workload service accounts unless there is a
documented and approved need.
• Revalidate access after the change to confirm that only approved administrative
identities retain these permissions.

## 4.1.8 Minimize access to create persistent storage (Manual)

Level: L1

Remove persistent storage creation rights from any user, group, or service account that
does not require them, and replace broad assignments with the role that provides only
the required permissions and scope possible. Limit direct PersistentVolume and
StorageClass administration to approved administrators, and allow workloads to to
create PersistentVolumeClaim objects only in the required namespace. Kubernetes
RBAC does not restrict which existing StorageClass a principal can name in a claim. If
workloads must be limited to approved storage classes, enforce that requirement
through an admission policy, such as Azure Policy for Kubernetes. After changes are
made, verify that required applications can still provision storage through the intended
AKS CSI driver path.

## 4.1.9 Minimize access to the nodes/proxy subresource (Manual)

Level: L1

Reduce custom RBAC access to the nodes/proxy API path so it is limited to
approved administrative identities that require kubelet access.
• Remove nodes/proxy, nodes/*, or applicable wildcard rules from any custom
ClusterRole that does not require kubelet proxy access.
• Where node data is still required, use the narrower node subresource and verbs
supported by the current AKS release instead of nodes/proxy.
• Remove any ClusterRoleBinding that grants this access to a workload
service account, CI/CD identity, or operator group without an approved
requirement.
• Remove equivalent Azure role assignments or custom role permissions when
Azure RBAC for Kubernetes authorization is enabled.
• Keep the cluster on a supported AKS release so managed add-ons use current
node permissions, and do not modify AKS managed RBAC objects.
• Document the purpose and owner of each approved exception, then verify that
required support tasks still work and no unnecessary assignment retains
nodes/proxy access.

## 4.1.10 Minimize access to the approval subresource of CertificateSigningRequests objects (Manual)

Level: L1

Remediate this control by removing certificatesigningrequests/approval
access from any ClusterRole that is not explicitly required for cluster certificate
administration, then rebind that capability only to tightly controlled AKS administrative
identities. The preferred model is to use Microsoft Entra integration with least privilege
Kubernetes RBAC and, where enabled, Azure RBAC for Kubernetes Authorization while
limiting cluster permissions to approved identities.
If Azure RBAC for Kubernetes Authorization is enabled, remove unnecessary Azure role
assignments or CSR write permissions from custom roles. Finally, validate that only
expected AKS certificate workflows, such as kubelet TLS bootstrapping and rotation,
continue to generate approved CSRs after permissions are tightened. Do not modify
AKS managed system roles or bindings.

## 4.1.11 Minimize access to webhook configuration objects (Manual)

Level: L1

Remediate this control by removing permission to create, update, patch, or delete
ValidatingWebhookConfiguration and MutatingWebhookConfiguration
objects from broad ClusterRole assignments, and then rebinding that access only to
tightly controlled cluster administrative identities. Use least privilege Kubernetes RBAC
and, where enabled, Azure RBAC for Kubernetes Authorization, with access granted
through centrally managed identity groups rather than widely distributed individual
assignments.
Service account permissions should be reviewed as part of the same effort so workload
identities do not inherit cluster webhook management capability. Remove unnecessary
Azure role assignments or webhook configuration permissions from custom roles when
Azure RBAC for Kubernetes Authorization is enabled. Review each webhook
configuration and narrow its match criteria to only the required namespaces, resources,
and operations. Avoid broad webhook rules, exclude AKS internal namespaces and
managed resources, and keep webhook backends healthy so admission processing
does not disrupt API server requests or normal cluster lifecycle operations. Do not
directly modify AKS managed webhook configurations.

## 4.1.12 Minimize access to the service account token creation (Manual)

Level: L1

Review all Role and ClusterRole definitions for access to the
serviceaccounts/token subresource, removing that permission from any user,
group, CI/CD identity, or workload service account that does not have a documented
operational requirement. Service accounts are still governed through Kubernetes
RBAC, and Microsoft’s guidance is to grant users, groups, and service accounts only
the permissions they need. This review should also account for Azure RBAC for
Kubernetes Authorization where it is enabled, because Microsoft documents that
Microsoft Entra identities and Kubernetes service accounts follow different authorization
paths in AKS.
1. Review Role and ClusterRole objects for serviceaccounts/token access.
2. Remove that permission from broad operational roles, CI/CD identities, and
workload service accounts.
3. Reassign it only to approved administrative or platform identities with a
documented need.
4. Where Azure RBAC for Kubernetes Authorization is enabled, remove
unnecessary role assignments or custom role permissions that provide
equivalent access.
5. Validate that required workload identity and projected-token flows still function
correctly.
6. Recheck bindings to confirm no unintended subject still inherits token-creation
rights

## 4.2.1 Minimize the admission of privileged containers (Automated)

Level: L1

Add policies to each namespace in the cluster which has user workloads to restrict the
admission of privileged containers.
To enable PSA for a namespace in your cluster, set the pod-
security.kubernetes.io/enforce label with the policy value you want to enforce.

```text
kubectl label --overwrite ns NAMESPACE pod-security.kubernetes.io/enforce=restricted
```

The above command enforces the restricted policy for the NAMESPACE namespace.
For centralized enforcement, configure Azure Policy or optional Deployment Safeguards
in Enforce mode.

## 4.2.2 Minimize the admission of containers wishing to share the host process ID namespace (Automated)

Level: L1

Add policies to each namespace in the cluster which has user workloads to restrict the
admission of hostPID containers.
To enforce the baseline Pod Security Standard for a namespace, apply the following
label:

```text
kubectl label --overwrite ns NAMESPACE pod-security.kubernetes.io/enforce=baseline
```

Where centralized enforcement is required, configure Azure Policy or Deployment
Safeguards in Enforce mode. Validate approved workloads before enforcement
because noncompliant Pod creation and updates will be denied.

## 4.2.3 Minimize the admission of containers wishing to share the host IPC namespace (Automated)

Level: L1

Add policies to each namespace in the cluster which has user workloads to restrict the
admission of hostIPC containers.
To enforce the baseline Pod Security Standard for a namespace, apply the following
label:

```text
kubectl label --overwrite ns NAMESPACE pod-security.kubernetes.io/enforce=baseline
```

Where centralized enforcement is required, configure Azure Policy or Deployment
Safeguards in Enforce mode. Validate approved workloads before enforcement
because noncompliant Pod creation and updates will be denied.

## 4.2.4 Minimize the admission of containers wishing to share the host network namespace (Automated)

Level: L1

Add policies to each namespace in the cluster which has user workloads to restrict the
admission of hostNetwork containers.
To enforce the baseline Pod Security Standard for a namespace, apply the following
label:

```text
kubectl label --overwrite ns NAMESPACE pod-security.kubernetes.io/enforce=baseline
```

Where centralized enforcement is required, configure Azure Policy or Deployment
Safeguards in Enforce mode. Validate approved workloads before enforcement
because noncompliant Pod creation and updates will be denied.

## 4.2.5 Minimize the admission of containers with allowPrivilegeEscalation (Automated)

Level: L1

Add policies to each namespace in the cluster which has user workloads to restrict the
admission of containers with .spec.allowPrivilegeEscalation set to true.

## 4.3.1 Ensure Azure CNI Overlay is used (Manual)

Level: L1

Migrate the cluster to Azure CNI Overlay if it is still using Kubenet or Azure CNI Node
Subnet, and complete the change through supported AKS upgrade paths. Microsoft
documents a single forward only migration path to Azure CNI Overlay for existing
clusters, and if Azure CNI Powered by Cilium is also required, the IPAM mode update to
Overlay and the data plane update to Cilium must be performed as separate operations.
The migration to Overlay is irreversible, so validate the migration prerequisites, pod and
service CIDRs, and application connectivity before making the change.
• Review the current networkProfile to identify the active network plugin,
plugin mode, policy engine, and data plane.
• If the cluster is not using Azure CNI Overlay, migrate it using the supported AKS
update path for IPAM mode changes.
• If required, perform the data plane migration to Azure CNI Powered by Cilium as
a separate follow on change.
After the migration, confirm that networkPlugin is set to azure and
networkPluginMode is set to overlay.

## 4.3.2 Ensure NetworkPolicy resources are defined for all workload namespaces (Automated)

Level: L2

Ensure the AKS cluster is using a supported network policy engine with Azure CNI
Overlay, and define explicit NetworkPolicy objects for every workload namespace. Pod
traffic is unrestricted by default until policies are applied, Azure CNI Overlay supports
Azure Network Policy Manager, Calico, and Cilium, and Microsoft currently
recommends Cilium for new policy deployments because of its scalability, security, and
eBPF based enforcement.
1. Enable a supported network policy engine for the cluster if networkPolicy is unset
Prefer Cilium for new deployments, and migrate from Azure Network Policy
Manager according to current AKS support guidance.
2. Create a baseline deny all policy in each workload namespace so traffic is
blocked until explicitly allowed.
3. Add targeted ingress and egress allow rules for required application, platform,
DNS, logging, and external service flows.
4. Verify that policy podSelector, namespace selectors, ports, and policyTypes
cover all intended workloads so pods are not left outside policy scope.
5. Restrict who can create or modify NetworkPolicy resources so namespace
segmentation remains controlled and consistent over time.
After the policies are deployed, validate that each workload namespace has the
required deny and allow rules and confirm application traffic still functions as intended

## 4.4.1 Prefer exposing secrets as mounted files rather than environment variables (Automated)

Level: L2

Move workloads away from secret backed environment variables and toward file based
secret delivery through mounted volumes, preferably using the Azure Key Vault provider
for Secrets Store CSI Driver. Mounted secrets support sync and autorotation, while
secrets exposed through environment variables do not update in running pods until
those pods are restarted.
1. Identify workloads that use secretKeyRef or envFrom.secretRef and
classify them for migration.
2. Replace environment variable injection with mounted secret files, ideally through
SecretProviderClass and the Secrets Store CSI Driver.
3. Enable secret autorotation where supported so mounted content and synced
Kubernetes Secrets are refreshed automatically.
4. Update the application to read secrets from the mounted path and reload them
from file when values change. Microsoft documents that the application must
watch for file changes to use updated mounted content without a restart.
5. Keep environment variable usage only for approved exceptions, and pair those
cases with a controlled pod restart process during secret rotation.

## 4.4.2 Consider external secret storage (Manual)

Level: L2

Move sensitive application secrets hat are appropriate for external storage out of
Kubernetes native storage and deployment artifacts and into Azure Key Vault and then
to pods at runtime through the Azure Key Vault provider for Secrets Store CSI Driver.
Pair the CSI driver with Microsoft Entra Workload ID or the add on managed identity,
use mounted secret files as the primary consumption path, and enable autorotation
where secret freshness matters. Retain Kubernetes Secret objects only where required
for Kubernetes functions or an approved synchronization pattern.
• Inventory secrets currently stored in code, manifests, pipelines, or standalone
Kubernetes Secret objects and classify appropriate sensitive application secrets
for migration to Key Vault.
• Enable the Azure Key Vault provider for Secrets Store CSI Driver on the cluster if
it is not already enabled.
• Configure workload access through Workload ID or the AKS managed identity,
with least privilege Key Vault permissions limited to the required vault and object
types.
• Replace secret backed environment variables with mounted secret files delivered
through SecretProviderClass where practical.
• Enable secret autorotation for rotatable values and confirm applications can
reload updated mounted content without manual secret redistribution.

## 4.5.1 Create administrative boundaries between resources using namespaces (Manual)

Level: L1

Microsoft recommends namespaces as the logical isolation boundary for workloads and
resources in shared clusters, combined with governance within each namespace
governance such as quotas and network policies; where stronger tenant isolation is
required, Microsoft recommends separate clusters rather than relying on namespaces
alone.
1. Create separate namespaces for each team, application, or environment that
requires its own administrative scope.
2. Move user workloads out of the default namespace and into the appropriate
namespace.
3. Rebind access using Role and RoleBinding objects in the required namespace,
or Azure RBAC assignments limited to the required namespace where
applicable.
4. Apply namespace-level controls such as resource quotas and network policies to
reinforce the administrative boundary.
5. Remove unused namespacesonly after confirming they contain no required
resources and reduce permissions that apply throughout the cluster that bypass
intended namespace separation.

## 4.5.2 Apply Security Context to Your Pods and Containers (Manual)

Level: L2

Remediate by defining and enforcing a hardened pod/container security baseline for all
application namespaces in AKS, then requiring workloads to declare the necessary
securityContext fields in their manifests. Pod Security Admission is enabled by
default and is applied with namespace labels, while Microsoft’s pod security guidance
recommends explicit settings such as execution without root access,
allowPrivilegeEscalation: false, limited capabilities, and seccompProfile.
For broader cluster governance, AKS also supports Deployment Safeguards to provide
warning or denial enforcement for noncompliant workload definitions at create or update
time.
• Apply PSA restricted labels to general application namespaces that can meet the
Restricted Pod Security Standard, using warn and audit first where rollout
needs to be staged. The Baseline Pod Security Standard alone does not enforce
the full set of security context restrictions covered by this control.
• Update workload manifests to define pod and container securityContext
values for regular, init, and ephemeral containers such as runAsNonRoot,
explicit user/group IDs where required, allowPrivilegeEscalation:
false, dropped capabilities, and seccompProfile.type:
RuntimeDefault.
• Restrict exception workloads to tightly controlled namespaces and service
accounts, and limit who can deploy there through RBAC limited to that
namespace.
• Use Deployment Safeguards where centralized warning or denial enforcement is
needed for pod security settings.
• Revalidate workloads after rollout to confirm required applications still function
without unnecessary privileges, root execution, or unnecessary host access.

## 4.5.3 The default namespace should not be used (Automated)

Level: L2

Create dedicated namespaces for teams, applications, and environments, then require
all new resources to be deployed into those namespaces instead of default.
Namespaces are the logical boundary for workload administration, so remediation
should include recreating existing resources in dedicated namespaces or AKS managed
namespaces where used, applying RBAC and other controls within the required
namespace, and reserving access throughout the cluster for true platform
administrators only. Because the namespace field cannot be changed for most existing
Kubernetes objects, recreate the resources in the destination namespace, validate the
application, and then remove the original resources from default. Assign the Azure built
in policy with Audit first, then use Deny after application resources have been migrated
and approved exceptions have been addressed.

## 5.1.1 Ensure container image vulnerability scanning with Defender for Containers or a third-party provider (Manual)

Level: L1

Enable Microsoft Defender for Containers for the subscription, enable the registry
vulnerability assessment capability used for container image scanning, and then verify
that Defender for Cloud is producing vulnerability findings for the registries and AKS
workloads in scope. If the control is intended to cover only registry image scanning, the
subscription plan and registry access settings are the key fixes; if it also includes AKS
runtime protection, deploy the Defender sensor or AKS built in integration and confirm
the cluster Defender profile is enabled.
1. In the Defender for Cloud Environment settings turn Containers from Free to
Standard.
2. Enable the registry image assessment capability by turning on the registry related
extension, including ContainerRegistriesVulnerabilityAssessments
and required Registry access for supported registries.a
3. For AKS cluster coverage, deploy the Defender sensor by using the AKS built in
option or Helm, based on your deployment model.
4. Recheck the cluster and confirm
securityProfile.defender.securityMonitoring.enabled is true
where AKS runtime monitoring is required.
5. Review Defender for Cloud recommendations, then rebuild, patch, or replace
vulnerable images and revalidate until findings reflect the intended state.
If an approved third party scanner is used, connect the applicable registries, enable
scanning when images are pushed and periodic rescanning, send findings to the
responsible teams, and prevent images that exceed approved vulnerability thresholds
from being promoted.
Verification commands:

```text
az security pricing show --name Containers -o json
az aks show --resource-group ${RESOURCE_GROUP} --name ${CLUSTER_NAME} --query "securityProfile.defender" -o json
```

## 5.1.2 Minimize and scope access to Azure Container Registry (ACR) (Manual)

Level: L1

Disable the ACR local admin account and use identity-based, least-privilege access for
registry authentication and authorization. For AKS, use the kubelet managed identity for
required image pull access, and assign only the minimum registry role required by the
registry authorization model: AcrPull for non-ABAC registries or Container Registry
Repository Reader for ABAC-enabled registries.
Do not use --attach-acr with an ABAC enabled registry. Assign Container Registry
Repository Reader manually to the kubelet managed identity and add repository
conditions where required.
Human users should use Microsoft Entra identities, while pipelines and workloads
should use managed identities or service principals with only the required registry roles
and repository conditions, rather than shared local registry credentials.
• Identify any scripts, pipelines, or workloads that still depend on the ACR admin
username and password.
• Assign the AKS kubelet identity only the required pull role.
• Remove unnecessary push, delete, catalog, or admin permissions from other
principals.
• Disable the ACR local admin account.
• Re-test image pull and push operations after the change.
• Recheck the registry and confirm adminUserEnabled returns false.
Verify the current setting:

```text
az acr show --name ${ACR_NAME} --resource-group ${RESOURCE_GROUP} --query "adminUserEnabled" -o tsv
```

Disable the ACR admin account:

```text
az acr update --name ${ACR_NAME} --resource-group ${RESOURCE_GROUP} --admin-enabled false
```

Expected result after remediation: adminUserEnabled should return false.

## 5.1.3 Limit AKS access to pull images from Azure Container Registry (ACR) (Manual)

Level: L1

Restrict AKS access to ACR so the cluster can only pull images needed for workload
startup and cannot push, delete, or administer registry content. For AKS, this means
using the kubelet managed identity for registry authentication and assigning only the
minimum pull role required by the registry authorization mode: AcrPull for registries
using RBAC only registries or Container Registry Repository Reader for
ABAC enabled registries.
Do not use --attach-acr with an ABAC enabled registry. Assign Container Registry
Repository Reader manually to the kubelet managed identity.
1. Configure AKS to use the kubelet managed identity for ACR access rather than
shared registry credentials.
2. Assign only the required pull role to the kubelet identity: AcrPull for standard
RBAC registries, or Container Registry Repository Reader for ABAC
enabled registries.
3. Remove any additional ACR permissions granted to the kubelet identity,
especially write, delete, or broader registry management roles.
4. For ABAC enabled registries, limit Repository Reader access only to the required
repositories or repository paths where possible.

## 5.1.4 Restrict AKS workloads to approved container registries only (Manual)

Level: L2

Restrict AKS workloads to approved container registries by enforcing an Azure Policy
control for allowed images or trusted registries, defining the approved image source
patterns, and ensuring workloads reference only those registries. Use the Azure Policy
add on with the built in allowed images policy, and deploy only validated images from
approved sources.
1. Enable the Azure Policy add-on on the AKS cluster if it is not already installed.
2. Assign an AKS policy or initiative that audits or denies unapproved image
sources, and set the parameters to the organization’s approved image reference
patterns.
3. Migrate or mirror workload images from external or nonapproved registries into
an approved registry, such as ACR, before deployment. AKS to ACR integration
supports authenticated image pulls through the kubelet managed identity.
4. Update manifests, Helm charts, and CI/CD pipelines so image references point
only to approved registries, then validate policy compliance and redeploy affected
workloads.

## 5.2.1 Use dedicated Kubernetes service accounts for AKS workloads (Manual)

Level: L1

Use a dedicated Kubernetes service account for each AKS workload that requires
identity, and replace use of the namespace default service account wherever it is not
explicitly required. Scope each service account to only the Kubernetes permissions and
Azure resource access needed by that workload, and prevent service account tokens
from being mounted into pods unless token access is required.
1. Create a separate Kubernetes service account for each workload or application
boundary that requires distinct access.
2. Bind each service account only to the minimum required Kubernetes Role or
ClusterRole, and avoid granting custom permissions to the namespace
default service account. Prefer a RoleBinding in the required namespace when
permissions do not need to apply throughout the cluster.
3. Set automountServiceAccountToken: false for pods that do not need a
service account token.
4. If a workload needs access to Azure resources, enable the AKS OIDC issuer and
Microsoft Entra Workload ID, create the federated identity credential, and
annotate the dedicated service account for that workload. Apply the
azure.workload.identity/use: "true" label to the pod template.
5. Update Deployments, StatefulSets, CronJobs, and other controllers so they
reference the intended dedicated service account through
spec.serviceAccountName.

## 5.3.1 Encrypt Kubernetes Secrets at rest with AKS KMS protection (Manual)

Level: L1

For AKS clusters that do not use KMS for Kubernetes Secret encryption, enable AKS
KMS so Secret data is encrypted before it is written to etcd. AKS distinguishes this from
the baseline Azure platform encryption that is always on at the storage layer, and
documents AKS KMS as the added Azure Key Vault backed encryption layer for
Kubernetes secrets. For supported clusters where Preview use is approved, use the
current KMS data encryption model. If Preview use is not approved, use or maintain the
supported legacy KMS experience and plan migration when appropriate. Where
customer managed keys are required, configure the Azure Key Vault key, assign the
required managed identity and permissions, enable KMS on the cluster, and then verify
the cluster security profile reflects the expected KMS settings.
1. Identify AKS clusters where neither the current nor legacy KMS experience is
enabled for Kubernetes Secret encryption, using cluster configuration review or
Azure Policy.
2. Decide whether to use platform managed keys or customer managed keys in
Azure Key Vault based on the organization’s key ownership and compliance
requirements.
3. For customer managed key deployments, create or select the Azure Key Vault
key, assign a user assigned managed identity, and grant the identity the required
key permissions before enabling KMS.
4. If a private Key Vault is used, configure the Key Vault firewall to allow trusted
Azure services and confirm the managed identity can access and use the vault.
5. After remediation, validate that the AKS securityProfile shows infrastructure
encryption enabled and, for customer managed keys, the expected Key Vault
configuration. Confirm the referenced vault and key remain available to avoid
loss of access to encrypted secrets.

## 5.4.1 Restrict Access to the Control Plane Endpoint (Automated)

Level: L1

If the cluster is intended to expose the Kubernetes API server only over private network
paths, use a private AKS cluster; if the cluster is already private but a public DNS name
is still published, disable the public FQDN when required by the security standard. If the
cluster must keep a public API server endpoint, configure authorized IP ranges so only
approved administrator and egress CIDR ranges can reach it. Microsoft notes that
authorized IP ranges apply only to the public API server endpoint, recommends
including both the cluster egress IP and the networks used to administer the cluster,
and states that rule updates can take up to two minutes to propagate.
1. If enablePrivateCluster is false and the cluster should be managed only
over private connectivity, enable API Server VNet Integration on the supported
existing AKS Standard cluster, complete the required restart, and then enable
private cluster mode. API Server VNet Integration cannot be disabled after
conversion.
2. If enablePrivateCluster is true but enablePublicFqdn is also true and
your standard does not allow a public DNS name, disable the public FQDN for
the private cluster.
3. If the cluster keeps a public API server endpoint and authorizedIpRanges is
empty or null, add approved CIDR ranges so the API server is not broadly
reachable from the internet.
4. If authorizedIpRanges is present but incomplete, update it to include only the
required administrator, VPN, firewall, NAT gateway, and other approved egress
ranges including, the cluster egress IP and the networks from which the cluster is
administered.
5. After remediation, rerun the same az aks show audit query and test access
from both approved and nonapproved network paths, allowing for the
documented propagation delay before confirming results.

## 5.4.2 Use private AKS clusters and disable the public API server FQDN (Automated)

Level: L2

Use the apiServerAccessProfile results to determine whether the cluster must be
moved to private cluster mode and whether the public FQDN must be disabled.
Remediation should bring the cluster to enablePrivateCluster: true and, where
required by policy, enablePublicFqdn: false; the detailed action depends on
whether the cluster is new or existing and whether API Server VNet Integration is
already in place.
1. If enablePrivateCluster is false on a new deployment, create the cluster
as private by using az aks create --enable-private-cluster add --
disable-public-fqdn when the requirement is to prevent publication of a
public DNS name for the API server.
2. If enablePrivateCluster is false on an existing cluster, first determine
whether the cluster already uses API Server VNet Integration. Microsoft states
that clusters with API Server VNet Integration can have private cluster mode
enabled without redeployment; the documented update path is az aks update
--enable-private-cluster --enable-apiserver-vnet-integration
--apiserver-subnet-id \<subnet-id\>.
3. If API Server VNet Integration must be enabled on an existing cluster first, plan
for the documented operational effects: the feature is permanent, requires an
immediate cluster restart after enablement, performs a rolling node image
upgrade, and can change the API server IP address even though the hostname
stays the same.
4. If enablePrivateCluster is true but enablePublicFqdn is true, disable
the public FQDN by running az aks update --disable-public-fqdn
against the private cluster.
5. After remediation, rerun the audit command and confirm
enablePrivateCluster is true and enablePublicFqdn is false then
validate that private DNS resolution and approved private network paths can still
reach the API server.

## 5.4.3 Ensure clusters are created with Private Nodes (Automated)

Level: L1

Where AKS node pools are configured with node public IPs, the preferred remediation
is to return them to the standard AKS networking model unless there is a clear workload
requirement for direct per node public reachability. Node public IPs are an optional
feature rather than the normal operating model, so remediation should focus on
removing unnecessary node level internet exposure and shifting any needed inbound or
outbound connectivity to supported service and egress patterns.
1. Identify each node pool where enableNodePublicIP is enabled and confirm
whether the setting is actually required for the workload, since AKS documents
node public IPs as a special case feature.
2. For a node pool that does not require direct node level public reachability, create
a replacement node pool without the --enable-node-public-ip option, migrate the
workloads, and remove the original pool after validation. Node public IP
configuration is immutable.
3. If the workload needs inbound exposure, replace direct node addressing with
supported Kubernetes or Azure exposure methods such as Services, ingress, or
load balancer front ends instead of keeping public IPs on individual nodes.
4. If the workload needs stable outbound source addresses, use an AKS supported
egress design such as configured outbound IPs on the Standard Load Balancer
rather than assigning public IPs to each node.
5. After remediation, rerun the node-pool audit and confirm each applicable pool
reports enableNodePublicIP: false.

## 5.4.4 Ensure Network Policy is Enabled and set as appropriate (Automated)

Level: L1

Align each AKS cluster to an approved network policy baseline based on the
networkProfile audit results. If networkPolicy is none or null, enable a
supported policy capability so pod-to-pod traffic is no longer unmanaged by default. For
new Linux AKS deployments, the preferred target state is Azure CNI Powered by Cilium
with Cilium network policy, because it provides Kubernetes native policy enforcement
on an eBPF dataplane and is the recommended direction for new deployments.
For existing clusters, treat remediation as a planned networking migration and
standardization effort. Move clusters from nonpreferred engines to the approved target
state, validate policy behavior after the change, and account for the required node pool
reimage. Existing Azure CNI modes can migrate directly to the Cilium data plane.
Kubenet clusters must first migrate to Azure CNI Overlay and then update the data
plane to Cilium as a separate operation. The remediation end state should be an AKS
configuration where the selected policy engine and dataplane are both supported,
intentional, and matched to the cluster’s operating system and networking design.

## 5.4.5 Use HTTPS with valid TLS certificates for externally exposed workloads (Manual)

Level: L2

Remediate by ensuring every externally exposed AKS web entry point is published
through an Ingress or Gateway listener configured for HTTPS/TLS, with a valid
certificate bound to the public hostname. If a public LoadBalancer Service exposes a
web application directly, configure TLS in the application or place the service behind an
approved TLS terminating entry point. HTTPS protection is typically implemented at the
Layer 7 ingress or gateway layer, where client traffic is accepted and TLS is terminated
before traffic is forwarded to backend services. The remediation objective is to eliminate
plaintext HTTP exposure for public application endpoints and standardize certificate
based TLS for all external web traffic.
1. Update each public Ingress or Gateway that currently exposes HTTP only traffic
so the listener uses HTTPS or TLS for the published hostname. Disable the
HTTP listener or configure it to redirect to HTTPS.
2. Bind a valid certificate and private key to each exposed hostname, either through
a Kubernetes kubernetes.io/tls secret or through an AKS supported
certificate integration such as Azure Key Vault.
3. Ensure the certificate subject or SAN matches the DNS name being published,
the certificate chains to a trusted authority, and renewal occurs before expiration
so the listener can complete TLS negotiation correctly for the requested host.
AKS application routing guidance is based on configuring certificates for the
custom domain used by the ingress endpoint.
4. Where the cluster uses the Application Routing add on and Azure Key Vault,
configure the supported certificate integration and automatic rotation so TLS
material is centrally managed and available to the ingress path.
5. Configure encryption from the ingress or gateway to the backend when the
approved design requires end to end TLS.
6. After remediation, verify that public endpoints redirect or serve over HTTPS only,
that the listener presents the expected certificate, and that backend routing still
functions after TLS termination. AKS ingress supports SSL/TLS termination as
part of the application entry configuration.

## 5.5.1 Use Microsoft Entra ID identities with Kubernetes RBAC (Manual)

Level: L2

If the cluster is not using AKS managed Microsoft Entra integration with Kubernetes
RBAC, enable that identity model and assign access through approved Entra groups
that are then mapped to Kubernetes Roles and ClusterRoles by RoleBinding or
ClusterRoleBinding. Keep Azure RBAC for Kubernetes Authorization disabled
when Kubernetes RBAC is the approved authorization model. Where the goal is to
ensure all human access is governed through Entra, also disable local accounts so
static local admin credentials do not remain available as a parallel access method; AKS
guidance notes that if local accounts are disabled on an existing cluster, cluster
certificates should be rotated to revoke previously issued local account credentials.
1. Enable AKS managed Microsoft Entra integration and configure an approved
Entra administrator group so administrative access is preserved during the
change.
2. Grant approved users or groups the Azure Kubernetes Service Cluster User Role
when they need to retrieve user credentials for the cluster.
3. Create Kubernetes Roles and RoleBindings for permissions limited to a
required namespace. Use ClusterRoles and ClusterRoleBindings only
when permissions must apply throughout the cluster.
4. Use Microsoft Entra group object IDs in group bindings and remove obsolete
direct user bindings or bindings to deleted groups.
5. Configure supported kubelogin authentication for administrators and users,
then validate access with representative identities.
6. Disable local accounts after all required Entra access paths are verified. For an
existing cluster, rotate the cluster certificates to revoke previously issued local
credentials.

## 5.5.2 Use Microsoft Entra ID authorization for the Kubernetes API (Manual)

Level: L2

If the cluster is not using Microsoft Entra ID authorization for the Kubernetes API,
enable AKS managed Microsoft Entra integration first, then enable Azure RBAC on the
cluster and move user access management to Azure role assignments using the built in
AKS RBAC roles or approved custom roles. For stronger control, pair this with disabling
local accounts so static --admin access does not remain available as an alternate
path; if local accounts are disabled on an existing cluster, rotate cluster certificates to
revoke previously issued local account credentials. For custom resource access, use an
approved custom role and Azure ABAC conditions to limit access to the required CRD
groups and kinds where supported.
1. Enable AKS managed Microsoft Entra integration and Azure RBAC for
Kubernetes authorization.
2. Assign approved Microsoft Entra groups the minimum required Azure Kubernetes
Service RBAC role at the required namespace or cluster. Use a higher Azure
resource level only when access must apply to every cluster below that resource.
3. Remove obsolete or duplicate Azure role assignments and retire Kubernetes
bindings for human Entra identities after replacement access has been validated.
4. Create approved custom roles and Azure ABAC conditions for required custom
resource access.
5. Disable local accounts after the Microsoft Entra access path is verified. For an
existing cluster, rotate cluster certificates to revoke previously issued local
credentials.
