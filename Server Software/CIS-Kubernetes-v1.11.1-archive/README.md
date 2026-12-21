# CIS Kubernetes Benchmark v1.11.1 (archived)

Working files for the CIS Kubernetes Benchmark v1.11.1 (archived).

## Files

| File | What it is |
| --- | --- |
| `CIS_Kubernetes_Benchmark_v1.11.1_ARCHIVE.xlsx` | All 134 recommendations with their audit and remediation details |
| `CIS_Kubernetes_Benchmark_v1.11.1_ARCHIVE.json` | The same recommendations as JSON |
| `l1_kubernetes_v1.sh` | Shell script: 2 ready to run, 41 to review first |
| `l2_kubernetes_v1.sh` | Shell script: 0 ready to run, 1 to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| L1 | 118 |
| L2 | 16 |

## Requirements

- Run it on the computer where Kubernetes is installed
- Bash and sudo rights

## Usage

Test on a virtual machine or take a backup first. Without `--apply` nothing is changed.

```bash
./l1_kubernetes_v1.sh --show                 # list the settings and their commands
sudo ./l1_kubernetes_v1.sh --apply           # run the ready settings
sudo ./l1_kubernetes_v1.sh --apply --only ID # run one setting, also a review one
./l1_kubernetes_v1.sh --check                 # audit: what passes and fails, nothing changed
sudo ./l1_kubernetes_v1.sh --undo BACKUP --apply # undo a run from its backup folder
```

Each script holds only its own level, so for Level 2 run the Level 1 script as well.
Some settings are only for one kind of computer. Choose it with `--profile master` or `--profile worker`.
`remediation.md` has the full steps, including those done in a console or a settings file.

`--apply` saves a copy of `/etc` first and prints the `--undo` command. `--check` tests the settings that have a check and lists the rest to check by hand. **Ready** settings run with `--apply`. **Review** settings need a decision or could lock you out, so they only run when you name them with `--only`.

## Review first (42)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.1.1 | Ensure that the API server pod specification file permissions are set to 600 or more restrictive (Automated) | it comes with an example to adapt |
| 1.1.2 | Ensure that the API server pod specification file ownership is set to root:root (Automated) | it comes with an example to adapt |
| 1.1.3 | Ensure that the controller manager pod specification file permissions are set to 600 or more restrictive (Automated) | it comes with an example to adapt |
| 1.1.4 | Ensure that the controller manager pod specification file ownership is set to root:root (Automated) | it comes with an example to adapt |
| 1.1.5 | Ensure that the scheduler pod specification file permissions are set to 600 or more restrictive (Automated) | it comes with an example to adapt |
| 1.1.6 | Ensure that the scheduler pod specification file ownership is set to root:root (Automated) | it comes with an example to adapt |
| 1.1.7 | Ensure that the etcd pod specification file permissions are set to 600 or more restrictive (Automated) | it comes with an example to adapt |
| 1.1.8 | Ensure that the etcd pod specification file ownership is set to root:root (Automated) | it comes with an example to adapt |
| 1.1.9 | Ensure that the Container Network Interface file permissions are set to 600 or more restrictive (Manual) | CIS marks it as Manual; it has a placeholder to fill in; it comes with an example to adapt |
| 1.1.10 | Ensure that the Container Network Interface file ownership is set to root:root (Manual) | CIS marks it as Manual; it has a placeholder to fill in; it comes with an example to adapt |
| 1.1.11 | Ensure that the etcd data directory permissions are set to 700 or more restrictive (Automated) | it also needs file content or a setting that is not a command; it comes with an example to adapt |
| 1.1.12 | Ensure that the etcd data directory ownership is set to etcd:etcd (Automated) | it also needs file content or a setting that is not a command; it comes with an example to adapt |
| 1.1.13 | Ensure that the default administrative credential file permissions are set to 600 (Automated) | it comes with an example to adapt |
| 1.1.14 | Ensure that the default administrative credential file ownership is set to root:root (Automated) | it comes with an example to adapt |
| 1.1.15 | Ensure that the scheduler.conf file permissions are set to 600 or more restrictive (Automated) | it comes with an example to adapt |
| 1.1.16 | Ensure that the scheduler.conf file ownership is set to root:root (Automated) | it comes with an example to adapt |
| 1.1.17 | Ensure that the controller-manager.conf file permissions are set to 600 or more restrictive (Automated) | it comes with an example to adapt |
| 1.1.18 | Ensure that the controller-manager.conf file ownership is set to root:root (Automated) | it comes with an example to adapt |
| 1.1.19 | Ensure that the Kubernetes PKI directory and file ownership is set to root:root (Automated) | it comes with an example to adapt |
| 1.1.20 | Ensure that the Kubernetes PKI certificate file permissions are set to 644 or more restrictive (Manual) | CIS marks it as Manual; it comes with an example to adapt |
| 1.1.21 | Ensure that the Kubernetes PKI key file permissions are set to 600 (Manual) | CIS marks it as Manual; it comes with an example to adapt |
| 4.1.1 | Ensure that the kubelet service file permissions are set to 600 or more restrictive (Automated) | it comes with an example to adapt |
| 4.1.2 | Ensure that the kubelet service file ownership is set to root:root (Automated) | it comes with an example to adapt |
| 4.1.3 | If proxy kubeconfig file exists ensure permissions are set to 600 or more restrictive (Manual) | CIS marks it as Manual; it has a placeholder to fill in; it comes with an example to adapt |
| 4.1.4 | If proxy kubeconfig file exists ensure ownership is set to root:root (Manual) | CIS marks it as Manual; it has a placeholder to fill in; it comes with an example to adapt |
| 4.1.5 | Ensure that the --kubeconfig kubelet.conf file permissions are set to 600 or more restrictive (Automated) | it comes with an example to adapt |
| 4.1.6 | Ensure that the --kubeconfig kubelet.conf file ownership is set to root:root (Automated) | it comes with an example to adapt |
| 4.1.7 | Ensure that the certificate authorities file permissions are set to 644 or more restrictive (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 4.1.8 | Ensure that the client certificate authorities file ownership is set to root:root (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 4.2.1 | Ensure that the --anonymous-auth argument is set to false (Automated) | it also needs file content or a setting that is not a command; a file has to be edited; it comes with an example to adapt |
| 4.2.2 | Ensure that the --authorization-mode argument is not set to AlwaysAllow (Automated) | it also needs file content or a setting that is not a command; a file has to be edited; it comes with an example to adapt |
| 4.2.3 | Ensure that the --client-ca-file argument is set as appropriate (Automated) | it also needs file content or a setting that is not a command; a file has to be edited; it comes with an example to adapt |
| 4.2.4 | Verify that if defined, readOnlyPort is set to 0 (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited; it comes with an example to adapt |
| 4.2.5 | Ensure that the --streaming-connection-idle-timeout argument is not set to 0 (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited; it comes with an example to adapt |
| 4.2.6 | Ensure that the --make-iptables-util-chains argument is set to true (Automated) | a file has to be edited; it comes with an example to adapt |
| 4.2.7 | Ensure that the --hostname-override argument is not set (Manual) | CIS marks it as Manual; a file has to be edited; it comes with an example to adapt |
| 4.2.8 | Ensure that the eventRecordQPS argument is set to a level which ensures appropriate event capture (Manual) | CIS marks it as Manual; a file has to be edited; it comes with an example to adapt |
| 4.2.9 | Ensure that the --tls-cert-file and --tls-private-key-file arguments are set as appropriate (Manual) | CIS marks it as Manual; a file has to be edited; it comes with an example to adapt |
| 4.2.10 | Ensure that the --rotate-certificates argument is not set to false (Automated) | a file has to be edited; it comes with an example to adapt |
| 4.2.11 | Verify that the RotateKubeletServerCertificate argument is set to true (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited; it comes with an example to adapt |
| 4.2.12 | Ensure that the Kubelet only makes use of Strong Cryptographic Ciphers (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited; it comes with an example to adapt |
| 5.1.1 | Ensure that the cluster-admin role is only used where required (Manual) | CIS marks it as Manual; it has a placeholder to fill in; it has alternatives or conditions |

## Not in the scripts (90)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.2.1 | Ensure that the --anonymous-auth argument is set to false (Manual) | the benchmark gives no command |
| 1.2.2 | Ensure that the --token-auth-file parameter is not set (Automated) | the benchmark gives no command |
| 1.2.3 | Ensure that the DenyServiceExternalIPs is set (Manual) | the benchmark gives no command |
| 1.2.4 | Ensure that the --kubelet-client-certificate and --kubelet- client-key arguments are set as appropriate (Automated) | the benchmark gives no command |
| 1.2.5 | Ensure that the --kubelet-certificate-authority argument is set as appropriate (Automated) | the benchmark gives no command |
| 1.2.6 | Ensure that the --authorization-mode argument is not set to AlwaysAllow (Automated) | the benchmark gives no command |
| 1.2.7 | Ensure that the --authorization-mode argument includes Node (Automated) | the benchmark gives no command |
| 1.2.8 | Ensure that the --authorization-mode argument includes RBAC (Automated) | the benchmark gives no command |
| 1.2.9 | Ensure that the admission control plugin EventRateLimit is set (Manual) | the benchmark gives no command |
| 1.2.10 | Ensure that the admission control plugin AlwaysAdmit is not set (Automated) | the benchmark gives no command |
| 1.2.11 | Ensure that the admission control plugin AlwaysPullImages is set (Manual) | the benchmark gives no command |
| 1.2.12 | Ensure that the admission control plugin ServiceAccount is set (Automated) | the benchmark gives no command |
| 1.2.13 | Ensure that the admission control plugin NamespaceLifecycle is set (Automated) | the benchmark gives no command |
| 1.2.14 | Ensure that the admission control plugin NodeRestriction is set (Automated) | the benchmark gives no command |
| 1.2.15 | Ensure that the --profiling argument is set to false (Automated) | the benchmark gives no command |
| 1.2.16 | Ensure that the --audit-log-path argument is set (Automated) | the benchmark gives no command |
| 1.2.17 | Ensure that the --audit-log-maxage argument is set to 30 or as appropriate (Automated) | the benchmark gives no command |
| 1.2.18 | Ensure that the --audit-log-maxbackup argument is set to 10 or as appropriate (Automated) | the benchmark gives no command |
| 1.2.19 | Ensure that the --audit-log-maxsize argument is set to 100 or as appropriate (Automated) | the benchmark gives no command |
| 1.2.20 | Ensure that the --request-timeout argument is set as appropriate (Manual) | the benchmark gives no command |
| 1.2.21 | Ensure that the --service-account-lookup argument is set to true (Automated) | the benchmark gives no command |
| 1.2.22 | Ensure that the --service-account-key-file argument is set as appropriate (Automated) | the benchmark gives no command |
| 1.2.23 | Ensure that the --etcd-certfile and --etcd-keyfile arguments are set as appropriate (Automated) | the benchmark gives no command |
| 1.2.24 | Ensure that the --tls-cert-file and --tls-private-key-file arguments are set as appropriate (Automated) | the benchmark gives no command |
| 1.2.25 | Ensure that the --client-ca-file argument is set as appropriate (Automated) | the benchmark gives no command |
| 1.2.26 | Ensure that the --etcd-cafile argument is set as appropriate (Automated) | the benchmark gives no command |
| 1.2.27 | Ensure that the --encryption-provider-config argument is set as appropriate (Manual) | the benchmark gives no command |
| 1.2.28 | Ensure that encryption providers are appropriately configured (Manual) | the benchmark gives no command |
| 1.2.29 | Ensure that the API Server only makes use of Strong Cryptographic Ciphers (Manual) | the benchmark gives no command |
| 1.2.30 | Ensure that the --service-account-extend-token-expiration parameter is set to false (Automated) | the benchmark gives no command |
| 1.3.1 | Ensure that the --terminated-pod-gc-threshold argument is set as appropriate (Manual) | the benchmark gives no command |
| 1.3.2 | Ensure that the --profiling argument is set to false (Automated) | the benchmark gives no command |
| 1.3.3 | Ensure that the --use-service-account-credentials argument is set to true (Automated) | the benchmark gives no command |
| 1.3.4 | Ensure that the --service-account-private-key-file argument is set as appropriate (Automated) | the benchmark gives no command |
| 1.3.5 | Ensure that the --root-ca-file argument is set as appropriate (Automated) | the benchmark gives no command |
| 1.3.6 | Ensure that the RotateKubeletServerCertificate argument is set to true (Automated) | the benchmark gives no command |
| 1.3.7 | Ensure that the --bind-address argument is set to 127.0.0.1 (Automated) | the benchmark gives no command |
| 1.4.1 | Ensure that the --profiling argument is set to false (Automated) | the benchmark gives no command |
| 1.4.2 | Ensure that the --bind-address argument is set to 127.0.0.1 (Automated) | the benchmark gives no command |
| 2.1 | Ensure that the --cert-file and --key-file arguments are set as appropriate (Automated) | the benchmark gives no command |
| 2.2 | Ensure that the --cert-file and --key-file arguments are set as appropriate (Automated) | the benchmark gives no command |
| 2.3 | Ensure that the --client-cert-auth argument is set to true (Automated) | the benchmark gives no command |
| 2.4 | Ensure that the --auto-tls argument is not set to true (Automated) | the benchmark gives no command |
| 2.5 | Ensure that the --peer-cert-file and --peer-key-file arguments are set as appropriate (Automated) | the benchmark gives no command |
| 2.6 | Ensure that the --peer-client-cert-auth argument is set to true (Automated) | the benchmark gives no command |
| 2.7 | Ensure that the --peer-auto-tls argument is not set to true (Automated) | the benchmark gives no command |
| 2.8 | Ensure that a unique Certificate Authority is used for etcd (Manual) | the benchmark gives no command |
| 3.1.1 | Client certificate authentication should not be used for users (Manual) | the benchmark gives no command |
| 3.1.2 | Service account token authentication should not be used for users (Manual) | the benchmark gives no command |
| 3.1.3 | Bootstrap token authentication should not be used for users (Manual) | the benchmark gives no command |
| 3.2.1 | Ensure that a minimal audit policy is created (Manual) | the benchmark gives no command |
| 3.2.2 | Ensure that the audit policy covers key security concerns (Manual) | the benchmark gives no command |
| 4.2.13 | Ensure that a limit is set on pod PIDs (Manual) | the benchmark gives no command |
| 4.2.14 | Ensure that the --seccomp-default parameter is set to true (Manual) | the benchmark gives no command |
| 4.2.15 | Ensure that the --IPAddressDeny is set to any (Manual) | the benchmark gives no command |
| 4.3.1 | Ensure that the kube-proxy metrics service is bound to localhost (Manual) | the benchmark gives no command |
| 5.1.2 | Minimize access to secrets (Manual) | the benchmark gives no command |
| 5.1.3 | Minimize wildcard use in Roles and ClusterRoles (Manual) | the benchmark gives no command |
| 5.1.4 | Minimize access to create pods (Manual) | the benchmark gives no command |
| 5.1.5 | Ensure that default service accounts are not actively used. (Manual) | the benchmark gives no command |
| 5.1.6 | Ensure that Service Account Tokens are only mounted where necessary (Manual) | the benchmark gives no command |
| 5.1.7 | Avoid use of system:masters group (Manual) | the benchmark gives no command |
| 5.1.8 | Limit use of the Bind, Impersonate and Escalate permissions in the Kubernetes cluster (Manual) | the benchmark gives no command |
| 5.1.9 | Minimize access to create persistent volumes (Manual) | the benchmark gives no command |
| 5.1.10 | Minimize access to the proxy sub-resource of nodes (Manual) | the benchmark gives no command |
| 5.1.11 | Minimize access to the approval sub-resource of certificatesigningrequests objects (Manual) | the benchmark gives no command |
| 5.1.12 | Minimize access to webhook configuration objects (Manual) | the benchmark gives no command |
| 5.1.13 | Minimize access to the service account token creation (Manual) | the benchmark gives no command |
| 5.2.1 | Ensure that the cluster has at least one active policy control mechanism in place (Manual) | the benchmark gives no command |
| 5.2.2 | Minimize the admission of privileged containers (Manual) | the benchmark gives no command |
| 5.2.3 | Minimize the admission of containers wishing to share the host process ID namespace (Manual) | the benchmark gives no command |
| 5.2.4 | Minimize the admission of containers wishing to share the host IPC namespace (Manual) | the benchmark gives no command |
| 5.2.5 | Minimize the admission of containers wishing to share the host network namespace (Manual) | the benchmark gives no command |
| 5.2.6 | Minimize the admission of containers with allowPrivilegeEscalation (Manual) | the benchmark gives no command |
| 5.2.7 | Minimize the admission of root containers (Manual) | the benchmark gives no command |
| 5.2.8 | Minimize the admission of containers with the NET_RAW capability (Manual) | the benchmark gives no command |
| 5.2.9 | Minimize the admission of containers with added capabilities (Manual) | the benchmark gives no command |
| 5.2.10 | Minimize the admission of containers with capabilities assigned (Manual) | the benchmark gives no command |
| 5.2.11 | Minimize the admission of Windows HostProcess Containers (Manual) | the benchmark gives no command |
| 5.2.12 | Minimize the admission of HostPath volumes (Manual) | the benchmark gives no command |
| 5.2.13 | Minimize the admission of containers which use HostPorts (Manual) | the benchmark gives no command |
| 5.3.1 | Ensure that the CNI in use supports Network Policies (Manual) | the benchmark gives no command |
| 5.3.2 | Ensure that all Namespaces have Network Policies defined (Manual) | the benchmark gives no command |
| 5.4.1 | Prefer using secrets as files over secrets as environment variables (Manual) | the benchmark gives no command |
| 5.4.2 | Consider external secret storage (Manual) | the benchmark gives no command |
| 5.5.1 | Configure Image Provenance using ImagePolicyWebhook admission controller (Manual) | the benchmark gives no command |
| 5.6.1 | Create administrative boundaries between resources using namespaces (Manual) | the benchmark gives no command |
| 5.6.2 | Ensure that the seccomp profile is set to docker/default in your pod definitions (Manual) | the benchmark gives no command |
| 5.6.3 | Apply Security Context to Your Pods and Containers (Manual) | the benchmark gives no command |
| 5.6.4 | The default namespace should not be used (Manual) | the benchmark gives no command |

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
