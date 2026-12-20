# Remediation steps - CIS Red Hat OpenShift Container Platform Benchmark v2.0.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1.1 Ensure that the API server pod specification file permissions are set to 600 or more restrictive (Manual)

Level: L1

There is no remediation for updating the permissions of kube-apiserver-pod.yaml.
The file is owned by an OpenShift operator and any changes to the file will result in a
degraded cluster state.
Please do not attempt to remediate the permissions of this file.

## 1.1.2 Ensure that the API server pod specification file ownership is set to root:root (Manual)

Level: L1

No remediation required; file permissions are managed by the operator.

## 1.1.3 Ensure that the controller manager pod specification file permissions are set to 600 or more restrictive (Manual)

Level: L1

There is no remediation for updating the permissions of kube-controller-manager-
pod.yaml. The file is owned by an OpenShift operator and any changes to the file will
result in a degraded cluster state.
Please do not attempt to remediate the permissions of this file.

## 1.1.4 Ensure that the controller manager pod specification file ownership is set to root:root (Manual)

Level: L1

Execute the chown command to remediate ownership and set it file ownership to
root:root.

## 1.1.5 Ensure that the scheduler pod specification file permissions are set to 600 or more restrictive (Manual)

Level: L1

There is no remediation for updating the permissions of kube-scheduler-pod.yaml.
The file is owned by an OpenShift operator and any changes to the file will result in a
degraded cluster state.
Please do not attempt to remediate the permissions of this file.

## 1.1.6 Ensure that the scheduler pod specification file ownership is set to root:root (Manual)

Level: L1

Execute the chown command to remediate ownership and set it file ownership to
root:root.

## 1.1.7 Ensure that the etcd pod specification file permissions are set to 600 or more restrictive (Manual)

Level: L1

There is no remediation for updating the permissions of etcd-pod.yaml. The file is
owned by an OpenShift operator and any changes to the file will result in a degraded
cluster state.
Please do not attempt to remediate the permissions of this file.

## 1.1.8 Ensure that the etcd pod specification file ownership is set to root:root (Manual)

Level: L1

Execute the chown command to remediate ownership and set it file ownership to
root:root.

## 1.1.9 Ensure that the Container Network Interface file permissions are set to 600 or more restrictive (Manual)

Level: L1

No remediation required; file permissions are managed by the operator.

## 1.1.10 Ensure that the Container Network Interface file ownership is set to openvswitch:openvswitch (Manual)

Level: L1

Execute the chown command to remediate ownership and set it file ownership to
openvswitch:openvswitch.

## 1.1.11 Ensure that the etcd data directory permissions are set to 700 or more restrictive (Manual)

Level: L1

No remediation required. File permissions are managed by the etcd operator.

## 1.1.12 Ensure that the etcd data directory ownership is set to root:root (Manual)

Level: L1

Execute the chown command to remediate ownership and set it file ownership to
root:root.

## 1.1.13 Ensure that the kubeconfig file permissions are set to 600 or more restrictive (Manual)

Level: L1

There is no remediation for updating the permissions of kubeconfig. The file is owned
by an OpenShift operator and any changes to the file will result in a degraded cluster
state.
Please do not attempt to remediate the permissions of this file.

## 1.1.14 Ensure that the kubeconfig file ownership is set to root:root (Manual)

Level: L1

Execute the chown command to remediate ownership and set it file ownership to
root:root.

## 1.1.15 Ensure that the Scheduler kubeconfig file permissions are set to 600 or more restrictive (Manual)

Level: L1

There is no remediation for updating the permissions of the kubeconfig file. The file is
owned by an OpenShift operator and any changes to the file will result in a degraded
cluster state.
Please do not attempt to remediate the permissions of this file.

## 1.1.16 Ensure that the Scheduler kubeconfig file ownership is set to root:root (Manual)

Level: L1

Execute the chown command to remediate ownership and set it file ownership to
root:root.

## 1.1.17 Ensure that the Controller Manager kubeconfig file permissions are set to 600 or more restrictive (Manual)

Level: L1

There is no remediation for updating the permissions of the kubeconfig file. The file is
owned by an OpenShift operator and any changes to the file will result in a degraded
cluster state.
Please do not attempt to remediate the permissions of this file.

## 1.1.18 Ensure that the Controller Manager kubeconfig file ownership is set to root:root (Manual)

Level: L1

Execute the chown command to remediate ownership and set it file ownership to
root:root.

## 1.1.19 Ensure that the OpenShift PKI directory and file ownership is set to root:root (Manual)

Level: L1

Execute the chown command to remediate ownership and set it file ownership to
root:root.

## 1.1.20 Ensure that the OpenShift PKI certificate file permissions are set to 600 or more restrictive (Manual)

Level: L1

No remediation required; file permissions are managed by the operator.

## 1.1.21 Ensure that the OpenShift PKI key file permissions are set to 600 (Manual)

Level: L1

No remediation required; file permissions are managed by the operator.

## 1.2.1 Ensure that anonymous requests are authorized (Manual)

Level: L1

None. The default configuration should not be modified.

## 1.2.2 Use https for kubelet connections (Manual)

Level: L1

No remediation is required. OpenShift platform components use X.509 certificates for
authentication. OpenShift manages the CAs and certificates for platform components.
This is not configurable.

## 1.2.3 Ensure that the kubelet uses certificates to authenticate (Manual)

Level: L1

No remediation is required. OpenShift platform components use X.509 certificates for
authentication. OpenShift manages the CAs and certificates for platform components.
This is not configurable.

## 1.2.4 Verify that the kubelet certificate authority is set as appropriate (Manual)

Level: L1

No remediation is required. OpenShift platform components use X.509 certificates for
authentication. OpenShift manages the CAs and certificates for platform components.
This is not configurable.

## 1.2.5 Ensure that the --authorization-mode argument is not set to AlwaysAllow (Manual)

Level: L1

RBAC is always on and the OpenShift API server does not use the values assigned to
the flag authorization-mode.

## 1.2.6 Verify that RBAC is enabled (Manual)

Level: L1

Turn on Role Based Access Control.

## 1.2.7 Ensure that the APIPriorityAndFairness feature gate is enabled (Manual)

Level: L1

Turn on for the APIServer priority and fairness: `APIPriorityAndFairness=true

## 1.2.8 Ensure that the admission control plugin AlwaysAdmit is not set (Manual)

Level: L1

None.

## 1.2.9 Ensure that the admission control plugin AlwaysPullImages is not set (Manual)

Level: L1

Modify the failed cluster and remove the 'AlwaysPullImages' configuration setting.

## 1.2.10 Ensure that the admission control plugin ServiceAccount is set (Manual)

Level: L1

Configure the ServiceAccount admission controller.

## 1.2.11 Ensure that the admission control plugin NamespaceLifecycle is set (Manual)

Level: L1

Configure NamespaceLifecycle admission controller.

## 1.2.12 Ensure that the admission control plugin SecurityContextConstraint is set (Manual)

Level: L1

Configure the SecurityContextConstraints admission controller.

## 1.2.13 Ensure that the admission control plugin NodeRestriction is set (Manual)

Level: L1

Enable the NodeRestriction admission plugin.

## 1.2.14 Ensure that the --insecure-bind-address argument is not set (Manual)

Level: L1

Remove --insecure-bind-address from the openshift-kube-apiserver

## 1.2.15 Ensure that the --insecure-port argument is set to 0 (Manual)

Level: L1

Set the openshift-kube-server --insecure-port argument to 0

## 1.2.16 Ensure that the --secure-port argument is not set to 0 (Manual)

Level: L1

remove the openshift-kube-server --secure-port argument to 0

## 1.2.17 Ensure that the healthz endpoint is protected by RBAC (Manual)

Level: L1

Create an RBAC service account

## 1.2.18 Ensure that the --audit-log-path argument is set (Manual)

Level: L1

Set the --audit-log-path argument

## 1.2.19 Ensure that the audit logs are forwarded off the cluster for retention (Manual)

Level: L1

Follow the documentation for log forwarding. Forwarding logs to third party systems.

## 1.2.20 Ensure that the maximumRetainedFiles argument is set to 10 or as appropriate (Manual)

Level: L1

Set maximumRetainedFiles argument to 10

## 1.2.21 Configure Kubernetes API Server Maximum Audit Log Size (Manual)

Level: L1

The audit-log-maxsize parameter is set by default by Red Hat and not supported to
change.

## 1.2.22 Ensure that the --request-timeout argument is set (Manual)

Level: L1

Set --request-timeout argument

## 1.2.23 Ensure that the --service-account-lookup argument is set to true (Manual)

Level: L1

Set the --service-account-lookup argument to true

## 1.2.24 Ensure that the --service-account-key-file argument is set as appropriate (Manual)

Level: L1

The OpenShift API server does not use the service-account-key-file argument.
The ServiceAccount token authenticator is configured with
serviceAccountConfig.publicKeyFiles. OpenShift does not reuse the apiserver
TLS key. This is not configurable.

## 1.2.25 Ensure that the --etcd-certfile and --etcd-keyfile arguments are set as appropriate (Manual)

Level: L1

OpenShift automatically manages TLS and client certificate authentication for etcd.
This is not configurable.

## 1.2.26 Ensure that the --tls-cert-file and --tls-private-key-file arguments are set as appropriate (Manual)

Level: L1

Ensure that the --tls-cert-file and --tls-private-key-file arguments are set

## 1.2.27 Ensure that the --client-ca-file argument is set as appropriate (Manual)

Level: L1

Ensure that the --client-ca-file argument is set as appropriate

## 1.2.28 Ensure that the --etcd-cafile argument is set as appropriate (Manual)

Level: L1

Ensure that the --etcd-cafile argument is set as appropriate

## 1.2.29 Ensure that encryption providers are appropriately configured (Manual)

Level: L1

Follow the OpenShift documentation for encrypting etcd data.

## 1.2.30 Ensure that the API Server only makes use of Strong Cryptographic Ciphers (Manual)

Level: L1

Use the Intermediate or above TLS profile, which requires a minimum of TLS 1.2.

## 1.2.31 Ensure unsupported configuration overrides are not used (Manual)

Level: L1

set this value to null

## 1.3.1 Ensure that controller manager healthz endpoints are protected by RBAC (Manual)

Level: L1

Create OpenShift Controller Manager and the Kubernetes Controller Manager and
protect it by RBAC

## 1.3.2 Ensure that the --use-service-account-credentials argument is set to true (Manual)

Level: L1

set --use-service-account-credentials to true

## 1.3.3 Ensure that the --service-account-private-key-file argument is set as appropriate (Manual)

Level: L1

set --service-account-private-key-file argument as appropriate

## 1.3.4 Ensure that the --root-ca-file argument is set as appropriate (Manual)

Level: L1

set --root-ca-file argument

## 1.4.1 Ensure that the healthz endpoints for the scheduler are protected by RBAC (Manual)

Level: L1

Enable profiling.

## 1.4.2 Verify that the scheduler API service is protected by RBAC (Manual)

Level: L1

protect scheduler API service by RBAC

## 2.1 Ensure that the --cert-file and --key-file arguments are set as appropriate (Manual)

Level: L1

OpenShift does not use the etcd-certfile or etcd-keyfile flags. Certificates for
etcd are managed by the etcd cluster operator.

## 2.2 Ensure that the --client-cert-auth argument is set to true (Manual)

Level: L1

This setting is managed by the cluster etcd operator. No remediation required.

## 2.3 Ensure that the --auto-tls argument is not set to true (Manual)

Level: L1

This setting is managed by the cluster etcd operator. No remediation required.

## 2.4 Ensure that the --peer-cert-file and --peer-key-file arguments are set as appropriate (Manual)

Level: L1

None. This configuration is managed by the etcd operator.

## 2.5 Ensure that the --peer-client-cert-auth argument is set to true (Manual)

Level: L1

set --peer-client-cert-authargument totrue'.

## 2.6 Ensure that the --peer-auto-tls argument is not set to true (Manual)

Level: L1

This setting is managed by the cluster etcd operator. No remediation required.

## 2.7 Ensure that a unique Certificate Authority is used for etcd (Manual)

Level: L2

None required. Certificates for etcd are managed by the OpenShift cluster etcd
operator.

## 3.1.1 Client certificate authentication should not be used for users (Manual)

Level: L2

Configure an identity provider for the OpenShift cluster following the OpenShift
documentation. Once an identity provider has been defined, you can use RBAC to
define and apply permissions.
After you define an identity provider and create a new cluster-admin user you can
reduce the attack surface by removing the default kubeadmin user.

## 3.2.1 Ensure that a minimal audit policy is created (Manual)

Level: L1

Enable the Default audit profile.

## 3.2.2 Ensure that the audit policy covers key security concerns (Manual)

Level: L2

Update the audit log policy profile to use WriteRequestBodies.

## 4.1.1 Ensure that the kubelet service file permissions are set to 644 or more restrictive (Automated)

Level: L1

Set kubelet service file has permissions to `644'

## 4.1.2 Ensure that the kubelet service file ownership is set to root:root (Automated)

Level: L1

Use chown to set kubelet.service file to root:root.

## 4.1.3 If proxy kube proxy configuration file exists ensure permissions are set to 644 or more restrictive (Manual)

Level: L1

Use chmod on kube-proxy config file and set permissions to 644

## 4.1.4 If proxy kubeconfig file exists ensure ownership is set to root:root (Manual)

Level: L1

Use chown to set proxy file to root:root.

## 4.1.5 Ensure that the --kubeconfig kubelet.conf file permissions are set to 644 or more restrictive (Automated)

Level: L1

Use chmod on kubelet.conf config file and set permissions to 644

## 4.1.6 Ensure that the --kubeconfig kubelet.conf file ownership is set to root:root (Automated)

Level: L1

Use chown to set file ownership of kubelet.conf to root:root

## 4.1.7 Ensure that the certificate authorities file permissions are set to 644 or more restrictive (Automated)

Level: L1

Use chmod on kubelet-ca.crt config file and set permissions to 644

## 4.1.8 Ensure that the client certificate authorities file ownership is set to root:root (Automated)

Level: L1

Use chown to set file ownership of kubelet.conf to 'root:root'

## 4.1.9 Ensure that the kubelet --config configuration file has permissions set to 600 or more restrictive (Automated)

Level: L1

Use chmod on `/var/lib/kubelet/config.json' config file and set permissions to 600

## 4.1.10 Ensure that the kubelet configuration file ownership is set to root:root (Automated)

Level: L1

Use chown to set file ownership of /var/lib/kubelet/config.json to root:root

## 4.2.1 Activate Garbage collection in OpenShift Container Platform 4, as appropriate (Manual)

Level: L1

To configure, follow the directions in Garbage Collection Remediation

## 4.2.2 Ensure that the --anonymous-auth argument is set to false (Automated)

Level: L1

Create a kubeletconfig to explicitly disable anonymous authentication. Examples of
how to do this can be found in the OpenShift documentation.

## 4.2.3 Ensure that the --authorization-mode argument is not set to AlwaysAllow (Automated)

Level: L1

Set authorization.mode to 'Webhook'

## 4.2.4 Ensure that the --client-ca-file argument is set as appropriate (Automated)

Level: L1

Set -client-ca-file argument to the appropriate location.

## 4.2.5 Verify that the read only port is not used or is set to 0 (Automated)

Level: L1

In earlier versions of OpenShift 4, the read-only-port argument is not used.
Follow the instructions in the documentation to create a kubeletconfig CRD and set
the kubelet-read-only-port is set to 0.

## 4.2.6 Ensure that the --streaming-connection-idle-timeout argument is not set to 0 (Automated)

Level: L1

Follow the instructions in the documentation to create a kubeletconfig CRD and set
the streamingConnectionIdleTimeout to the desired value. Do not set the value to 0.

## 4.2.7 Ensure that the --make-iptables-util-chains argument is set to true (Manual)

Level: L1

Set makeIPTablesUtilChains argument to `true'.

## 4.2.8 Ensure that the kubeAPIQPS [--event-qps] argument is set to a level which ensures appropriate event capture (Manual)

Level: L2

None by default.
Follow the documentation to edit kubeletconfig parameters.

## 4.2.9 Ensure that the --tls-cert-file and --tls-private-key-file arguments are set as appropriate (Manual)

Level: L1

OpenShift automatically manages TLS authentication for the API server communication
with the node/kublet. This is not configurable.

## 4.2.10 Ensure that the --rotate-certificates argument is not set to false (Manual)

Level: L2

Set --rotate-certificates argument to true.

## 4.2.11 Verify that the RotateKubeletServerCertificate argument is set to true (Manual)

Level: L2

Set the RotateKubeletServerCertificate argument to true.

## 4.2.12 Ensure that the Kubelet only makes use of Strong Cryptographic Ciphers (Manual)

Level: L1

Follow the directions above and in the OpenShift documentation to configure the
tlsSecurityProfile. Configuring Ingress.
Please reference the OpenShift TLS security profile documentation for more detail on
each profile.

## 5.1.1 Ensure that the cluster-admin role is only used where required (Manual)

Level: L1

Identify all clusterrolebindings to the cluster-admin role. Check if they are used and
if they need this role or if they could use a role with fewer privileges.
Where possible, first bind users to a lower privileged role and then remove the
clusterrolebinding to the cluster-admin role :

```text
oc delete clusterrolebinding [name]
```

## 5.1.2 Minimize access to secrets (Manual)

Level: L1

Where possible, remove get, list and watch access to secret objects in the cluster.

## 5.1.3 Minimize wildcard use in Roles and ClusterRoles (Manual)

Level: L1

Where possible replace any use of wildcards in clusterroles and roles with specific
objects or actions.

## 5.1.4 Minimize access to create pods (Manual)

Level: L1

Where possible, remove create access to pod objects in the cluster.

## 5.1.5 Ensure that default service accounts are not actively used. (Manual)

Level: L1

Create service accounts as needed.

## 5.1.6 Ensure that Service Account Tokens are only mounted where necessary (Manual)

Level: L1

Modify the definition of pods and service accounts which do not need to mount service
account tokens to disable it.

## 5.2.1 Minimize the admission of privileged containers (Manual)

Level: L1

Create an SCC that sets allowPrivilegedContainer to false and take it into use by
assigning it to applicable users and groups.

## 5.2.2 Minimize the admission of containers wishing to share the host process ID namespace (Manual)

Level: L1

Create an SCC that sets allowHostPID to false and take it into use by assigning it to
applicable users and groups.

## 5.2.3 Minimize the admission of containers wishing to share the host IPC namespace (Manual)

Level: L1

Create an SCC that sets allowHostIPC to false and take it into use by assigning it to
applicable users and groups.

## 5.2.4 Minimize the admission of containers wishing to share the host network namespace (Manual)

Level: L1

Create an SCC that sets allowHostNetwork to false and take it into use by assigning
it to applicable users and groups.

## 5.2.5 Minimize the admission of containers with allowPrivilegeEscalation (Manual)

Level: L1

Create an SCC that sets allowPrivilegeEscalation to false and take it into use by
assigning it to applicable users and groups.

## 5.2.6 Minimize the admission of root containers (Manual)

Level: L2

None required. By default, OpenShift includes the nonroot and nonroot-v2 SCCs that
restrict the ability to run as nonroot. If additional SCCs are appropriate, follow the
OpenShift documentation to create custom SCCs.

## 5.2.7 Minimize the admission of containers with the NET_RAW capability (Manual)

Level: L1

Create an SCC that sets requiredDropCapabilities to include ALL or at least
NET_RAW and take it into use by assigning it to applicable users and groups.

## 5.2.8 Minimize the admission of containers with added capabilities (Manual)

Level: L1

Utilize the restricted-v2 SCC or create an SCC that sets allowedCapabilities and
defaultAddCapabilities to an empty list and take it into use by assigning it to
applicable users and groups.

## 5.2.9 Minimize the admission of containers with capabilities assigned (Manual)

Level: L2

Review the use of capabilities in applications running on your cluster. Where a
namespace contains applications which do not require any Linux capabilities to operate,
consider adding a SCC which forbids the admission of containers which do not drop all
capabilities.

## 5.2.10 Minimize access to privileged Security Context Constraints (Manual)

Level: L2

Remove any users and groups who do not need access to an SCC, following the
principle of least privilege.
You can remove users and groups from an SCC using the oc edit scc $NAME
command.
Additionally, you can create your own SCCs that contain the container functionality you
need for a particular use case and assign that SCC to users and groups if the default
SCCs are not appropriate for your use case.

## 5.3.1 Ensure that the CNI in use supports Network Policies (Manual)

Level: L1

Implement a network policy.

## 5.3.2 Ensure that all Namespaces have Network Policies defined (Manual)

Level: L2

Follow the documentation and create NetworkPolicy objects as you need them.

## 5.4.1 Prefer using secrets as files over secrets as environment variables (Manual)

Level: L2

If possible, rewrite application code to read secrets from mounted secret files, rather
than from environment variables.

## 5.4.2 Consider external secret storage (Manual)

Level: L2

Refer to the secrets management options offered by your cloud provider or a third-party
secrets management solution.

## 5.5.1 Configure Image Provenance using image controller configuration parameters (Manual)

Level: L2

Follow the OpenShift documentation: Image configuration resources

## 5.7.1 Create administrative boundaries between resources using namespaces (Manual)

Level: L1

Follow the documentation and create namespaces for objects in your deployment as
you need them.

## 5.7.2 Ensure that the seccomp profile is set to docker/default in your pod definitions (Manual)

Level: L2

For any non-privileged pods or containers that do not have seccomp profiles, consider
using the RuntimeDefault or creating a custom seccomp profile specifically for the
workload.
Please refer to the OpenShift documentation for working with custom seccomp profiles.

## 5.7.3 Apply Security Context to Your Pods and Containers (Manual)

Level: L2

Follow the Kubernetes documentation and apply security contexts to your pods. For a
suggested list of security contexts, you may refer to the CIS Security Benchmark for
Docker Containers.

## 5.7.4 The default namespace should not be used (Manual)

Level: L2

Ensure that namespaces are created to allow for appropriate segregation of Kubernetes
resources and that all new resources are created in a specific namespace.
