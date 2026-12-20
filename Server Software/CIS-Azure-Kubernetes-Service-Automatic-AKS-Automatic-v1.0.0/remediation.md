# Remediation steps - CIS Azure Kubernetes Service Automatic (AKS Automatic) Benchmark v1.0.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 4.1.1 Ensure that the cluster-admin role is only used where required (Manual)

Level: L1

Review all ClusterRoleBinding objects that grant access to the Kubernetes
cluster-admin role and identify the users, groups, or service accounts associated
with each binding. Validate whether each principal still requires full cluster
administrative access or whether its responsibilities can be met through a lower
privileged role, preferably a namespace Role/RoleBinding or a more limited
ClusterRole, in accordance with AKS and Kubernetes least privilege guidance.
Where full administrative access is not required, first assign the principal to an approved
lower privilege role and confirm that required operational tasks continue to function as
expected. After the replacement access has been validated, remove the unnecessary
cluster-admin binding to reduce the risk of privilege escalation and cluster misuse.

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
This is particularly important for service accounts and controllers because wildcard
Kubernetes RBAC rules can still grant excessive permissions to workloads even when
human user access is managed through Microsoft Entra ID authorization for the
Kubernetes API.

## 4.1.4 Minimize access to create pods (Manual)

Level: L1

The following steps help reduce pod creation access to the minimum required in AKS
Automatic:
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

Apply the following steps to replace default service account usage with dedicated
workload identities in AKS Automatic:
• Update workloads to explicitly set a dedicated serviceAccountName instead of
inheriting the namespace default service account.
• Remove unnecessary RoleBinding and ClusterRoleBinding assignments
from the default service account, and keep any remaining access minimal and
limited to the required namespace.
• Set automountServiceAccountToken to false where Kubernetes API
access is not required to prevent automatic token mounting.
• Review both the ServiceAccount and Pod settings for
automountServiceAccountToken, and treat the Pod value as authoritative
when both are defined.
• For workloads that need Azure resource access, use Microsoft Entra Workload
ID with a dedicated service account and explicit workload configuration instead of
the namespace default service account.

## 4.1.6 Ensure that Service Account Tokens are only mounted where necessary (Automated)

Level: L1

Apply the following steps to reduce unnecessary service account token mounting in
AKS Automatic:
• Set automountServiceAccountToken to false for pods and service
accounts that do not require Kubernetes API access.
• Update workloads to use a dedicated serviceAccountName only where a
service account token is operationally required, instead of inheriting token
behavior from the namespace default service account.
• For workloads that need Azure resource access, use the preconfigured Microsoft
Entra Workload ID with a dedicated service account, the required pod label, and
explicit workload configuration rather than broad default token mounting.
• Revalidate workloads after the change to confirm that only pods with a
documented need continue to receive service account tokens.

## 4.1.7 Limit use of the Bind, Impersonate and Escalate permissions in the Kubernetes cluster (Manual)

Level: L1

Remove bind, escalate, and impersonate permissions from any custom Role,
ClusterRole, or Azure custom role that does not require them for an approved
administrative function. Where these permissions are required, keep them limited to the
required resources and namespace and avoid assigning them to workload service
accounts.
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
does not require them. Replace unnecessary Azure role assignments or Kubernetes
RBAC bindings with roles that provide only the required permissions. Limit direct
PersistentVolume and StorageClass administration to approved administrators,
and allow workloads to create PersistentVolumeClaim objects only in the required
namespace.
Kubernetes RBAC does not restrict which existing StorageClass a principal can
name in a claim. If workloads must be limited to approved storage classes, enforce that
requirement through an admission policy, such as Azure Policy for Kubernetes, which is
enabled on AKS Automatic. After making changes, verify that required applications can
still provision storage through the intended AKS CSI driver path.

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
• Remove equivalent Azure role assignments or custom role permissions that are
not required. Azure RBAC for Kubernetes authorization is preconfigured in AKS
Automatic.
• Keep the cluster on a supported AKS release so managed components use
current node permissions, and do not modify AKS managed RBAC objects or
managed system node pool safeguards.
• Document the purpose and owner of each approved exception, then verify that
required support tasks still work and no unnecessary assignment retains
nodes/proxy access.

## 4.1.10 Minimize access to the approval subresource of CertificateSigningRequests objects (Manual)

Level: L1

Remove certificatesigningrequests/approval access from any ClusterRole
that is not explicitly required for cluster certificate administration, then bind that
capability only to approved AKS administrative identities. Use Microsoft Entra
integration with least privilege Kubernetes RBAC and the preconfigured Azure RBAC for
Kubernetes Authorization while limiting cluster permissions to approved identities.
Remove unnecessary Azure role assignments or CSR write permissions from custom
roles. Validate that expected AKS certificate workflows, such as kubelet TLS
bootstrapping and rotation, continue to generate approved CSRs after permissions are
tightened. Do not modify AKS managed system roles or bindings.

## 4.1.11 Minimize access to webhook configuration objects (Manual)

Level: L1

Remove permission to create, update, patch, or delete
ValidatingWebhookConfiguration and MutatingWebhookConfiguration
objects from broad ClusterRole assignments, then bind that access only to tightly
controlled cluster administrative identities. Use least privilege Kubernetes RBAC and
Azure RBAC for Kubernetes Authorization, which is preconfigured in AKS Automatic,
with access granted through centrally managed identity groups rather than widely
distributed individual assignments.
Review service account permissions so workload identities do not inherit cluster
webhook management capability. Remove unnecessary Azure role assignments or
webhook configuration permissions from custom roles. Review each webhook
configuration and narrow its match criteria to only the required namespaces, resources,
and operations. Avoid broad webhook rules, exclude AKS internal namespaces and
managed resources, and keep webhook backends healthy so admission processing
does not disrupt API server requests or normal cluster lifecycle operations. Do not
directly modify AKS managed webhook configurations.

## 4.1.12 Minimize access to the service account token creation (Manual)

Level: L1

Review all Role and ClusterRole definitions for access to the
serviceaccounts/token subresource. Remove that permission from any user,
group, CI/CD identity, or workload service account that does not have a documented
operational requirement. Also review the preconfigured Azure RBAC for Kubernetes
Authorization because Microsoft Entra identities and Kubernetes service accounts
follow different authorization paths.
1. Review Role and ClusterRole objects for serviceaccounts/token access.
2. Remove that permission from broad operational roles, CI/CD identities, and
workload service accounts.
3. Reassign it only to approved administrative or platform identities with a
documented need.
4. Remove unnecessary Azure role assignments or custom role permissions that
provide equivalent access.
5. Validate that required workload identity and projected token flows still function
correctly.
6. Recheck bindings to confirm no unintended subject still receives token creation
rights.
7. Do not modify AKS or Kubernetes managed system roles or bindings.

## 4.2.1 Minimize the admission of privileged containers (Automated)

Level: L1

AKS Automatic already enforces baseline Pod Security Standards and Deployment
Safeguards. Remove privileged mode from user workloads rather than adding another
admission policy.
To enforce the restricted Pod Security Standard for a namespace, set the pod-
security.kubernetes.io/enforce label:

```text
kubectl label --overwrite ns NAMESPACE pod-security.kubernetes.io/enforce=restricted
```

The command enforces the restricted policy for the specified namespace.
Where an exception is required, use an approved namespace exclusion and limit who
can manage it. Deployment Safeguards are already enabled in Enforce mode. Use
Azure Policy only when additional centralized policy requirements are needed.

## 4.2.2 Minimize the admission of containers wishing to share the host process ID namespace (Automated)

Level: L1

AKS Automatic already enforces baseline Pod Security Standards and Deployment
Safeguards. Remove spec.hostPID: true from user workloads that do not have an
approved exception.
Where an exception is required, use an approved namespace exclusion and limit who
can manage it. Deployment Safeguards are already enabled in Enforce mode. Use
Azure Policy only when additional centralized policy requirements are needed. Validate
required workloads after making changes.

## 4.2.3 Minimize the admission of containers wishing to share the host IPC namespace (Automated)

Level: L1

AKS Automatic already enforces baseline Pod Security Standards and Deployment
Safeguards. Remove spec.hostIPC: true from user workloads that do not have an
approved exception.
Where an exception is required, use an approved namespace exclusion and limit who
can manage it. Deployment Safeguards are already enabled in Enforce mode. Use
Azure Policy only when additional centralized policy requirements are needed. Validate
required workloads after making changes.

## 4.2.4 Minimize the admission of containers wishing to share the host network namespace (Automated)

Level: L1

AKS Automatic already enforces baseline Pod Security Standards and Deployment
Safeguards. Remove spec.hostNetwork: true from user workloads that do not
have an approved exception.
Where an exception is required, use an approved namespace exclusion and limit who
can manage it. Deployment Safeguards are already enabled in Enforce mode. Use
Azure Policy only when additional centralized policy requirements are needed. Validate
required workloads after making changes.

## 4.2.5 Minimize the admission of containers with allowPrivilegeEscalation (Automated)

Level: L1

Add policies to each namespace in the cluster which has user workloads to restrict the
admission of containers with securityContext.allowPrivilegeEscalation set
to true or left unset. Use the restricted Pod Security Standard or an equivalent Azure
Policy control because the preconfigured baseline policy does not enforce this field.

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
SecretProviderClass and the Secrets Store CSI Driver using the Workload
Identity capability preconfigured by AKS Automatic.
3. Enable secret autorotation where supported so mounted content and synced
Kubernetes Secrets are refreshed automatically.
4. Update the application to read secrets from the mounted path and reload them
from file when values change. Microsoft documents that the application must
watch for file changes to use updated mounted content without a restart.
5. Keep environment variable usage only for approved exceptions, and pair those
cases with a controlled pod restart process during secret rotation.

## 4.4.2 Consider external secret storage (Manual)

Level: L2

Move sensitive application secrets that are appropriate for external storage out of
Kubernetes native storage and deployment artifacts and into Azure Key Vault. Deliver
those secrets to pods at runtime through the Azure Key Vault provider for Secrets Store
CSI Driver. Pair the CSI driver with Microsoft Entra Workload ID using the Workload
Identity and OIDC issuer capabilities preconfigured by AKS Automatic. The add on
managed identity may be used when appropriate. Use mounted secret files as the
primary consumption path and enable autorotation where secret freshness matters.
Retain Kubernetes Secret objects only where required for Kubernetes functions or an
approved synchronization pattern.
• Inventory secrets currently stored in code, manifests, pipelines, or standalone
Kubernetes Secret objects and identify sensitive application secrets appropriate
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
resources in shared clusters, combined with governance within each namespace such
as quotas and network policies. Where stronger tenant isolation is required, Microsoft
recommends separate clusters rather than relying on namespaces alone.
1. Create separate namespaces for each team, application, or environment that
requires its own administrative scope.
2. Use managed namespaces when centralized configuration of access, quotas,
network policies, labels, and annotations is appropriate.
3. Move user workloads out of the default namespace and into the appropriate
namespace.
4. Rebind access using Role and RoleBinding objects in the required namespace,
or Azure RBAC assignments limited to the required namespace where
applicable.
5. Use Azure RBAC for Microsoft Entra identities and Kubernetes RBAC for service
accounts.
6. Apply controls within each namespace such as resource quotas and network
policies to reinforce the administrative boundary.
7. Remove unused namespaces only after confirming they contain no required
resources.
8. Reduce permissions that apply throughout the cluster and bypass intended
namespace separation.

## 4.5.2 Apply Security Context to Your Pods and Containers (Manual)

Level: L2

Remediate by defining and enforcing a hardened pod and container security baseline
for all application namespaces in AKS, then requiring workloads to declare the
necessary securityContext fields in their manifests. Pod Security Admission is
enabled by default and is applied with namespace labels. Microsoft’s pod security
guidance recommends explicit settings such as execution without root access,
allowPrivilegeEscalation: false, limited capabilities, and seccompProfile.
AKS Automatic already uses Deployment Safeguards with the Baseline Pod Security
Standard in Enforce mode at create or update time.
• Apply PSA restricted labels to general application namespaces that can meet the
Restricted Pod Security Standard, using warn and audit first where rollout
needs to be staged. The Baseline Pod Security Standard alone does not enforce
the full set of security context restrictions covered by this control.
• Update workload manifests to define pod and container securityContext
values for regular, init, and ephemeral containers, such as runAsNonRoot,
explicit user and group IDs where required, allowPrivilegeEscalation:
false, dropped capabilities, and seccompProfile.type:
RuntimeDefault.
• Restrict exception workloads to tightly controlled namespaces and service
accounts, and limit who can deploy there through RBAC limited to that
namespace.
• Keep Deployment Safeguards in Enforce mode and limit namespace exclusions
to approved exceptions.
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
subscription plan and Registry access settings are the key fixes. If it also includes AKS
runtime protection, deploy the Defender sensor or AKS built in integration and confirm
the cluster Defender profile is enabled.
1. In the Defender for Cloud Environment settings, turn Containers from Free to
Standard.
2. Enable the registry image assessment capability by turning on the registry related
extension, including ContainerRegistriesVulnerabilityAssessments
and required Registry access for supported registries.
3. For AKS cluster coverage, deploy the Defender sensor by using the AKS built in
option or Helm, based on your deployment model. Install a Helm based sensor
for AKS Automatic in the kube-system namespace.
4. Recheck the cluster and confirm
securityProfile.defender.securityMonitoring.enabled is true
where AKS runtime monitoring is required and the AKS built in option is used.
For a Helm based sensor, verify that the release is deployed in kube-system.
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

Disable the ACR local admin account and use identity based, least privilege access for
registry authentication and authorization. For AKS Automatic, use the kubelet managed
identity for required image pull access, and assign only the minimum registry role
required by the registry authorization model: AcrPull for registries using RBAC only or
Container Registry Repository Reader for ABAC enabled registries.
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
• Retest image pull and push operations after the change.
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

Restrict AKS Automatic access to ACR so the cluster can only pull images needed for
workload startup and cannot push, delete, or administer registry content. Use the
kubelet managed identity for registry authentication and assign only the minimum pull
role required by the registry authorization mode: AcrPull for registries using RBAC
only or Container Registry Repository Reader for ABAC enabled registries.
Do not use --attach-acr with an ABAC enabled registry. Assign Container Registry
Repository Reader manually to the kubelet managed identity.
1. Configure AKS Automatic to use the kubelet managed identity for ACR access
rather than shared registry credentials.
2. Assign only the required pull role to the kubelet identity: AcrPull for registries
using RBAC only, or Container Registry Repository Reader for ABAC enabled
registries.
3. Remove any additional ACR permissions granted to the kubelet identity,
especially write, delete, or broader registry management roles.
4. For ABAC enabled registries, limit Repository Reader access to only the required
repositories or repository paths where possible.

## 5.1.4 Restrict AKS workloads to approved container registries only (Manual)

Level: L2

Restrict AKS Automatic workloads to approved container registries by enforcing an
Azure Policy control for allowed images or trusted registries, defining the approved
image source patterns, and ensuring workloads reference only those registries. Use the
Azure Policy add on with the built in allowed images policy, and deploy only validated
images from approved sources.
1. Confirm that Azure Policy remains enabled on the AKS Automatic cluster. Assign
the allowed images policy separately because the preconfigured safeguards do
not define the organization’s approved registry patterns.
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
explicitly required. Limit each service account to only the Kubernetes permissions and
Azure resource access needed by that workload, and prevent service account tokens
from being mounted into pods unless token access is required.
1. Create a separate Kubernetes service account for each workload or application
boundary that requires distinct access.
2. Bind each service account only to the minimum required Kubernetes Role or
ClusterRole, and avoid granting custom permissions to the namespace default
service account. Prefer a RoleBinding in the required namespace when
permissions do not need to apply throughout the cluster.
3. Set automountServiceAccountToken: false for pods that do not need a
service account token.
4. If a workload needs access to Azure resources, create the federated identity
credential and annotate the dedicated service account for that workload. Apply
the azure.workload.identity/use: "true" label to the pod template.
5. Update Deployments, StatefulSets, CronJobs, and other controllers so they
reference the intended dedicated service account through
spec.serviceAccountName.

## 5.3.1 Encrypt Kubernetes Secrets at rest with AKS KMS protection (Manual)

Level: L1

Enable AKS KMS on AKS Automatic clusters that require additional Kubernetes Secret
encryption. Confirm that the selected KMS experience is supported for the cluster and
that Preview use is approved where applicable.
1. Identify clusters where AKS KMS is not enabled.
2. Decide whether to use platform managed keys or customer managed keys based
on key ownership and compliance requirements.
3. For customer managed keys, create or select the Azure Key Vault key, assign a
user assigned managed identity, and grant the required key permissions before
enabling KMS.
4. For a private Key Vault, configure the firewall to allow trusted Azure services and
confirm that the managed identity can access the vault.
5. Verify that the AKS security profile shows infrastructure encryption enabled and,
for customer managed keys, the expected Key Vault configuration.
6. Ensure that the referenced Key Vault and key remain available to prevent loss of
access to encrypted Secrets.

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
over private connectivity, enable private cluster mode. API Server VNet
Integration is already preconfigured for AKS Automatic, so a separate conversion
is not required.
2. If enablePrivateCluster is true but enablePublicFqdn is also true and
your standard does not allow a public DNS name, disable the public FQDN for
the private cluster.
3. If the cluster keeps a public API server endpoint and authorizedIpRanges is
empty or null, add approved CIDR ranges so the API server is not broadly
reachable from the internet.
4. If authorizedIpRanges is present but incomplete, update it to include only the
required administrator, VPN, firewall, NAT gateway, and other approved egress
ranges, including the cluster egress IP and the networks from which the cluster is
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
whether the cluster is new or existing. API Server VNet Integration is already
preconfigured for AKS Automatic.
1. If enablePrivateCluster is false on a new deployment, create the cluster
as private by using az aks create --sku automatic --enable-private-
cluster --disable-public-fqdn when the requirement is to prevent
publication of a public DNS name for the API server.
2. If enablePrivateCluster is false on an existing AKS Automatic cluster,
enable private cluster mode through the supported AKS update path. A separate
API Server VNet Integration conversion is not required.
3. If enablePrivateCluster is true but enablePublicFqdn is true, disable
the public FQDN by running az aks update --disable-public-fqdn against
the private cluster.
4. After remediation, rerun the audit command and confirm
enablePrivateCluster is true and enablePublicFqdn is false, then
validate that private DNS resolution and approved private network paths can still
reach the API server.

## 5.4.3 Ensure clusters are created with Private Nodes (Automated)

Level: L1

Where AKS node pools are configured with node public IPs, the preferred remediation
is to return them to the standard AKS networking model unless there is a clear workload
requirement for direct per node public reachability. Node public IPs are an optional
feature rather than the normal operating model, so remediation should focus on
removing unnecessary node level internet exposure and shifting any needed inbound or
outbound connectivity to supported service and egress patterns. AKS Automatic
manages its system node pools, so those nodes and their underlying resources should
not be modified directly.
1. Identify each node pool where enableNodePublicIP is enabled and confirm
whether the setting is actually required for the workload, since AKS documents
node public IPs as a special case feature.
2. For AKS Automatic, remove any customer configuration that attempts to assign
public IPs to workload nodes. If an AKS managed node unexpectedly has a
public IP, confirm the cluster configuration and engage Microsoft support rather
than modifying the managed node or its underlying resources.
3. If the workload needs inbound exposure, replace direct node addressing with
supported Kubernetes or Azure exposure methods such as Services, ingress, or
load balancer front ends instead of keeping public IPs on individual nodes.
4. If the workload needs stable outbound source addresses, use an AKS supported
egress design that is compatible with the AKS Automatic network configuration
rather than assigning public IPs to each node.
5. After remediation, rerun the node pool audit and confirm each applicable pool
reports enableNodePublicIP: false.

## 5.4.4 Use HTTPS with valid TLS certificates for externally exposed workloads (Manual)

Level: L2

Remediate by ensuring every externally exposed AKS web entry point is published
through an Ingress or Gateway listener configured for HTTPS/TLS, with a valid
certificate bound to the public hostname. If a public LoadBalancer Service exposes a
web application directly, configure TLS in the application or place the service behind an
approved TLS terminating entry point.
HTTPS protection is typically implemented at the Layer 7 ingress or gateway layer,
where client traffic is accepted and TLS is terminated before traffic is forwarded to
backend services. The remediation objective is to eliminate plaintext HTTP exposure for
public application endpoints and standardize certificate based TLS for all external web
traffic. Use the managed Application Routing Gateway API path provided by AKS
Automatic unless the approved architecture requires another supported ingress
implementation.
1. Update each public Ingress or Gateway that currently exposes HTTP only traffic
so the listener uses HTTPS or TLS for the published hostname. Disable the
HTTP listener or configure it to redirect to HTTPS.
2. Bind a valid certificate and private key to each exposed hostname, either through
a Kubernetes kubernetes.io/tls secret or through an AKS supported
certificate integration such as Azure Key Vault. For the managed Gateway
integration, configure the Azure Key Vault certificate URI and service account
TLS options on the HTTPS listener.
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

## 5.5.1 Use Microsoft Entra ID authorization for the Kubernetes API (Manual)

Level: L2

AKS Automatic already provides Microsoft Entra integration and Azure RBAC for
Kubernetes authorization, so remediation normally consists of correcting Azure role
assignments rather than enabling the authorization model. For stronger control, pair this
with disabling local accounts so static --admin access does not remain available as an
alternate path. If local accounts are disabled on an existing cluster, rotate cluster
certificates to revoke previously issued local account credentials. For custom resource
access, use an approved custom role and Azure ABAC conditions to limit access to the
required CRD groups and kinds where supported.
1. Confirm the preconfigured Microsoft Entra integration and Azure RBAC
authorization settings remain enabled. Investigate any cluster that does not
report the expected AKS Automatic values.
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
