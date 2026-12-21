# CIS Red Hat Openshift Container Platform Benchmark v1.7.0 (archived)

Working files for the CIS Red Hat Openshift Container Platform Benchmark v1.7.0 (archived).

## Files

| File | What it is |
| --- | --- |
| `CIS_Red_Hat_OpenShift_Container_Platform_Benchmark_v1.7.0_ARCHIVE.xlsx` | All 118 recommendations with their audit and remediation details |
| `CIS_Red_Hat_OpenShift_Container_Platform_Benchmark_v1.7.0_ARCHIVE.json` | The same recommendations as JSON |
| `l1_red_hat_openshift_container_platform_v1.sh` | Shell script: 0 ready to run, 1 to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| L1 | 102 |
| L2 | 16 |

## Requirements

- Run it on the computer where Red Hat Openshift Container Platform is installed
- Bash and sudo rights

## Usage

Test on a virtual machine or take a backup first. Without `--apply` nothing is changed.

```bash
./l1_red_hat_openshift_container_platform_v1.sh --show                 # list the settings and their commands
sudo ./l1_red_hat_openshift_container_platform_v1.sh --apply           # run the ready settings
sudo ./l1_red_hat_openshift_container_platform_v1.sh --apply --only ID # run one setting, also a review one
./l1_red_hat_openshift_container_platform_v1.sh --check                 # audit: what passes and fails, nothing changed
sudo ./l1_red_hat_openshift_container_platform_v1.sh --undo BACKUP --apply # undo a run from its backup folder
```

Each script holds only its own level, so for Level 2 run the Level 1 script as well.
`remediation.md` has the full steps, including those done in a console or a settings file.

`--apply` saves a copy of `/etc` first and prints the `--undo` command. `--check` tests the settings that have a check and lists the rest to check by hand. **Ready** settings run with `--apply`. **Review** settings need a decision or could lock you out, so they only run when you name them with `--only`.

## Review first (1)

| Number | Recommendation | Why |
| --- | --- | --- |
| 5.1.1 | Ensure that the cluster-admin role is only used where required (Manual) | CIS marks it as Manual; it has a placeholder to fill in; it has alternatives or conditions |

## Not in the scripts (117)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.1.1 | Ensure that the API server pod specification file permissions are set to 600 or more restrictive (Manual) | the benchmark gives no command |
| 1.1.2 | Ensure that the API server pod specification file ownership is set to root:root (Manual) | the benchmark gives no command |
| 1.1.3 | Ensure that the controller manager pod specification file permissions are set to 600 or more restrictive (Manual) | the benchmark gives no command |
| 1.1.4 | Ensure that the controller manager pod specification file ownership is set to root:root (Manual) | the benchmark gives no command |
| 1.1.5 | Ensure that the scheduler pod specification file permissions are set to 600 or more restrictive (Manual) | the benchmark gives no command |
| 1.1.6 | Ensure that the scheduler pod specification file ownership is set to root:root (Manual) | the benchmark gives no command |
| 1.1.7 | Ensure that the etcd pod specification file permissions are set to 600 or more restrictive (Manual) | the benchmark gives no command |
| 1.1.8 | Ensure that the etcd pod specification file ownership is set to root:root (Manual) | the benchmark gives no command |
| 1.1.9 | Ensure that the Container Network Interface file permissions are set to 600 or more restrictive (Manual) | the benchmark gives no command |
| 1.1.10 | Ensure that the Container Network Interface file ownership is set to root:root (Manual) | the benchmark gives no command |
| 1.1.11 | Ensure that the etcd data directory permissions are set to 700 or more restrictive (Manual) | the benchmark gives no command |
| 1.1.12 | Ensure that the etcd data directory ownership is set to etcd:etcd (Manual) | the benchmark gives no command |
| 1.1.13 | Ensure that the kubeconfig file permissions are set to 600 or more restrictive (Manual) | the benchmark gives no command |
| 1.1.14 | Ensure that the kubeconfig file ownership is set to root:root (Manual) | the benchmark gives no command |
| 1.1.15 | Ensure that the Scheduler kubeconfig file permissions are set to 600 or more restrictive (Manual) | the benchmark gives no command |
| 1.1.16 | Ensure that the Scheduler kubeconfig file ownership is set to root:root (Manual) | the benchmark gives no command |
| 1.1.17 | Ensure that the Controller Manager kubeconfig file permissions are set to 600 or more restrictive (Manual) | the benchmark gives no command |
| 1.1.18 | Ensure that the Controller Manager kubeconfig file ownership is set to root:root (Manual) | the benchmark gives no command |
| 1.1.19 | Ensure that the OpenShift PKI directory and file ownership is set to root:root (Manual) | the benchmark gives no command |
| 1.1.20 | Ensure that the OpenShift PKI certificate file permissions are set to 600 or more restrictive (Manual) | the benchmark gives no command |
| 1.1.21 | Ensure that the OpenShift PKI key file permissions are set to 600 (Manual) | the benchmark gives no command |
| 1.2.1 | Ensure that anonymous requests are authorized (Manual) | the benchmark gives no command |
| 1.2.2 | Ensure that the --basic-auth-file argument is not set (Manual) | the benchmark gives no command |
| 1.2.3 | Ensure that the --token-auth-file parameter is not set (Manual) | the benchmark gives no command |
| 1.2.4 | Use https for kubelet connections (Manual) | the benchmark gives no command |
| 1.2.5 | Ensure that the kubelet uses certificates to authenticate (Manual) | the benchmark gives no command |
| 1.2.6 | Verify that the kubelet certificate authority is set as appropriate (Manual) | the benchmark gives no command |
| 1.2.7 | Ensure that the --authorization-mode argument is not set to AlwaysAllow (Manual) | the benchmark gives no command |
| 1.2.8 | Verify that RBAC is enabled (Manual) | the benchmark gives no command |
| 1.2.9 | Ensure that the APIPriorityAndFairness feature gate is enabled (Manual) | the benchmark gives no command |
| 1.2.10 | Ensure that the admission control plugin AlwaysAdmit is not set (Manual) | the benchmark gives no command |
| 1.2.11 | Ensure that the admission control plugin AlwaysPullImages is not set (Manual) | the benchmark gives no command |
| 1.2.12 | Ensure that the admission control plugin ServiceAccount is set (Manual) | the benchmark gives no command |
| 1.2.13 | Ensure that the admission control plugin NamespaceLifecycle is set (Manual) | the benchmark gives no command |
| 1.2.14 | Ensure that the admission control plugin SecurityContextConstraint is set (Manual) | the benchmark gives no command |
| 1.2.15 | Ensure that the admission control plugin NodeRestriction is set (Manual) | the benchmark gives no command |
| 1.2.16 | Ensure that the --insecure-bind-address argument is not set (Manual) | the benchmark gives no command |
| 1.2.17 | Ensure that the --insecure-port argument is set to 0 (Manual) | the benchmark gives no command |
| 1.2.18 | Ensure that the --secure-port argument is not set to 0 (Manual) | the benchmark gives no command |
| 1.2.19 | Ensure that the healthz endpoint is protected by RBAC (Manual) | the benchmark gives no command |
| 1.2.20 | Ensure that the --audit-log-path argument is set (Manual) | the benchmark gives no command |
| 1.2.21 | Ensure that the audit logs are forwarded off the cluster for retention (Manual) | the benchmark gives no command |
| 1.2.22 | Ensure that the maximumRetainedFiles argument is set to 10 or as appropriate (Manual) | the benchmark gives no command |
| 1.2.23 | Ensure that the maximumFileSizeMegabytes argument is set to 100 (Manual) | the benchmark gives no command |
| 1.2.24 | Ensure that the --request-timeout argument is set (Manual) | the benchmark gives no command |
| 1.2.25 | Ensure that the --service-account-lookup argument is set to true (Manual) | the benchmark gives no command |
| 1.2.26 | Ensure that the --service-account-key-file argument is set as appropriate (Manual) | the benchmark gives no command |
| 1.2.27 | Ensure that the --etcd-certfile and --etcd-keyfile arguments are set as appropriate (Manual) | the benchmark gives no command |
| 1.2.28 | Ensure that the --tls-cert-file and --tls-private-key-file arguments are set as appropriate (Manual) | the benchmark gives no command |
| 1.2.29 | Ensure that the --client-ca-file argument is set as appropriate (Manual) | the benchmark gives no command |
| 1.2.30 | Ensure that the --etcd-cafile argument is set as appropriate (Manual) | the benchmark gives no command |
| 1.2.31 | Ensure that encryption providers are appropriately configured (Manual) | the benchmark gives no command |
| 1.2.32 | Ensure that the API Server only makes use of Strong Cryptographic Ciphers (Manual) | the benchmark gives no command |
| 1.2.33 | Ensure unsupported configuration overrides are not used (Manual) | the benchmark gives no command |
| 1.3.1 | Ensure that controller manager healthz endpoints are protected by RBAC (Manual) | the benchmark gives no command |
| 1.3.2 | Ensure that the --use-service-account-credentials argument is set to true (Manual) | the benchmark gives no command |
| 1.3.3 | Ensure that the --service-account-private-key-file argument is set as appropriate (Manual) | the benchmark gives no command |
| 1.3.4 | Ensure that the --root-ca-file argument is set as appropriate (Manual) | the benchmark gives no command |
| 1.3.5 | Ensure that the --bind-address argument is set to 127.0.0.1 (Manual) | the benchmark gives no command |
| 1.4.1 | Ensure that the healthz endpoints for the scheduler are protected by RBAC (Manual) | the benchmark gives no command |
| 1.4.2 | Verify that the scheduler API service is protected by RBAC (Manual) | the benchmark gives no command |
| 2.1 | Ensure that the --cert-file and --key-file arguments are set as appropriate (Manual) | the benchmark gives no command |
| 2.2 | Ensure that the --client-cert-auth argument is set to true (Manual) | the benchmark gives no command |
| 2.3 | Ensure that the --auto-tls argument is not set to true (Manual) | the benchmark gives no command |
| 2.4 | Ensure that the --peer-cert-file and --peer-key-file arguments are set as appropriate (Manual) | the benchmark gives no command |
| 2.5 | Ensure that the --peer-client-cert-auth argument is set to true (Manual) | the benchmark gives no command |
| 2.6 | Ensure that the --peer-auto-tls argument is not set to true (Manual) | the benchmark gives no command |
| 2.7 | Ensure that a unique Certificate Authority is used for etcd (Manual) | the benchmark gives no command |
| 3.1.1 | Client certificate authentication should not be used for users (Manual) | the benchmark gives no command |
| 3.2.1 | Ensure that a minimal audit policy is created (Manual) | the benchmark gives no command |
| 3.2.2 | Ensure that the audit policy covers key security concerns (Manual) | the benchmark gives no command |
| 4.1.1 | Ensure that the kubelet service file permissions are set to 644 or more restrictive (Automated) | the benchmark gives no command |
| 4.1.2 | Ensure that the kubelet service file ownership is set to root:root (Automated) | the benchmark gives no command |
| 4.1.3 | If proxy kube proxy configuration file exists ensure permissions are set to 644 or more restrictive (Manual) | the benchmark gives no command |
| 4.1.4 | If proxy kubeconfig file exists ensure ownership is set to root:root (Manual) | the benchmark gives no command |
| 4.1.5 | Ensure that the --kubeconfig kubelet.conf file permissions are set to 644 or more restrictive (Automated) | the benchmark gives no command |
| 4.1.6 | Ensure that the --kubeconfig kubelet.conf file ownership is set to root:root (Automated) | the benchmark gives no command |
| 4.1.7 | Ensure that the certificate authorities file permissions are set to 644 or more restrictive (Automated) | the benchmark gives no command |
| 4.1.8 | Ensure that the client certificate authorities file ownership is set to root:root (Automated) | the benchmark gives no command |
| 4.1.9 | Ensure that the kubelet --config configuration file has permissions set to 600 or more restrictive (Automated) | the benchmark gives no command |
| 4.1.10 | Ensure that the kubelet configuration file ownership is set to root:root (Automated) | the benchmark gives no command |
| 4.2.1 | Activate Garbage collection in OpenShift Container Platform 4, as appropriate (Manual) | the benchmark gives no command |
| 4.2.2 | Ensure that the --anonymous-auth argument is set to false (Automated) | the benchmark gives no command |
| 4.2.3 | Ensure that the --authorization-mode argument is not set to AlwaysAllow (Automated) | the benchmark gives no command |
| 4.2.4 | Ensure that the --client-ca-file argument is set as appropriate (Automated) | the benchmark gives no command |
| 4.2.5 | Verify that the read only port is not used or is set to 0 (Automated) | the benchmark gives no command |
| 4.2.6 | Ensure that the --streaming-connection-idle-timeout argument is not set to 0 (Automated) | the benchmark gives no command |
| 4.2.7 | Ensure that the --make-iptables-util-chains argument is set to true (Manual) | the benchmark gives no command |
| 4.2.8 | Ensure that the kubeAPIQPS [--event-qps] argument is set to 0 or a level which ensures appropriate event capture (Manual) | the benchmark gives no command |
| 4.2.9 | Ensure that the --tls-cert-file and --tls-private-key-file arguments are set as appropriate (Manual) | the benchmark gives no command |
| 4.2.10 | Ensure that the --rotate-certificates argument is not set to false (Manual) | the benchmark gives no command |
| 4.2.11 | Verify that the RotateKubeletServerCertificate argument is set to true (Manual) | the benchmark gives no command |
| 4.2.12 | Ensure that the Kubelet only makes use of Strong Cryptographic Ciphers (Manual) | the benchmark gives no command |
| 5.1.2 | Minimize access to secrets (Manual) | the benchmark gives no command |
| 5.1.3 | Minimize wildcard use in Roles and ClusterRoles (Manual) | the benchmark gives no command |
| 5.1.4 | Minimize access to create pods (Manual) | the benchmark gives no command |
| 5.1.5 | Ensure that default service accounts are not actively used. (Manual) | the benchmark gives no command |
| 5.1.6 | Ensure that Service Account Tokens are only mounted where necessary (Manual) | the benchmark gives no command |
| 5.2.1 | Minimize the admission of privileged containers (Manual) | the benchmark gives no command |
| 5.2.2 | Minimize the admission of containers wishing to share the host process ID namespace (Manual) | the benchmark gives no command |
| 5.2.3 | Minimize the admission of containers wishing to share the host IPC namespace (Manual) | the benchmark gives no command |
| 5.2.4 | Minimize the admission of containers wishing to share the host network namespace (Manual) | the benchmark gives no command |
| 5.2.5 | Minimize the admission of containers with allowPrivilegeEscalation (Manual) | the benchmark gives no command |
| 5.2.6 | Minimize the admission of root containers (Manual) | the benchmark gives no command |
| 5.2.7 | Minimize the admission of containers with the NET_RAW capability (Manual) | the benchmark gives no command |
| 5.2.8 | Minimize the admission of containers with added capabilities (Manual) | the benchmark gives no command |
| 5.2.9 | Minimize the admission of containers with capabilities assigned (Manual) | the benchmark gives no command |
| 5.2.10 | Minimize access to privileged Security Context Constraints (Manual) | the benchmark gives no command |
| 5.3.1 | Ensure that the CNI in use supports Network Policies (Manual) | the benchmark gives no command |
| 5.3.2 | Ensure that all Namespaces have Network Policies defined (Manual) | the benchmark gives no command |
| 5.4.1 | Prefer using secrets as files over secrets as environment variables (Manual) | the benchmark gives no command |
| 5.4.2 | Consider external secret storage (Manual) | the benchmark gives no command |
| 5.5.1 | Configure Image Provenance using image controller configuration parameters (Manual) | the benchmark gives no command |
| 5.7.1 | Create administrative boundaries between resources using namespaces (Manual) | the benchmark gives no command |
| 5.7.2 | Ensure that the seccomp profile is set to docker/default in your pod definitions (Manual) | the benchmark gives no command |
| 5.7.3 | Apply Security Context to Your Pods and Containers (Manual) | the benchmark gives no command |
| 5.7.4 | The default namespace should not be used (Manual) | the benchmark gives no command |

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
