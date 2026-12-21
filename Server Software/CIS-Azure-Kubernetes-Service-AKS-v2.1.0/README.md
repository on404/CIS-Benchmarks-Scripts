# CIS Azure Kubernetes Service (AKS) Benchmark v2.1.0

Working files for the CIS Azure Kubernetes Service (AKS) Benchmark v2.1.0.

## Files

| File | What it is |
| --- | --- |
| `CIS_Azure_Kubernetes_Service_AKS_Benchmark_v2.1.0.xlsx` | All 50 recommendations with their audit and remediation details |
| `CIS_Azure_Kubernetes_Service_AKS_Benchmark_v2.1.0.json` | The same recommendations as JSON |
| `l1_azure_kubernetes_service_aks_v2.sh` | Shell script: 5 ready to run, 10 to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| L1 | 38 |
| L2 | 12 |

## Requirements

- The command line for Azure Kubernetes Service (AKS), already signed in to the right account
- Bash

## Usage

Test on a virtual machine or take a backup first. Without `--apply` nothing is changed.

```bash
./l1_azure_kubernetes_service_aks_v2.sh --show                 # list the settings and their commands
./l1_azure_kubernetes_service_aks_v2.sh --apply           # run the ready settings
./l1_azure_kubernetes_service_aks_v2.sh --apply --only ID # run one setting, also a review one
./l1_azure_kubernetes_service_aks_v2.sh --check                 # audit: what passes and fails, nothing changed
sudo ./l1_azure_kubernetes_service_aks_v2.sh --undo BACKUP --apply # undo a run from its backup folder
```

Each script holds only its own level, so for Level 2 run the Level 1 script as well.
`remediation.md` has the full steps, including those done in a console or a settings file.

`--apply` saves a copy of `/etc` first and prints the `--undo` command. `--check` tests the settings that have a check and lists the rest to check by hand. **Ready** settings run with `--apply`. **Review** settings need a decision or could lock you out, so they only run when you name them with `--only`.

## Review first (10)

| Number | Recommendation | Why |
| --- | --- | --- |
| 3.1.1 | Ensure that the kubeconfig file permissions are set to 644 or more restrictive (Automated) | it has a placeholder to fill in; it comes with an example to adapt |
| 3.1.2 | Ensure that the kubelet kubeconfig file ownership is set to root:root (Automated) | it has a placeholder to fill in; it comes with an example to adapt |
| 3.2.1 | Ensure that the --anonymous-auth argument is set to false (Automated) | part of it is file content or output, not a command; it also needs file content or a setting that is not a command; it has a placeholder to fill in; a file has to be edited; the next step depends on what the command shows; it uses a value that you have to set first |
| 3.2.2 | Ensure that the --authorization-mode argument is not set to AlwaysAllow (Automated) | part of it is file content or output, not a command; it also needs file content or a setting that is not a command; it has a placeholder to fill in; a file has to be edited; the next step depends on what the command shows; it uses a value that you have to set first |
| 3.2.3 | Ensure that the --client-ca-file argument is set as appropriate (Automated) | part of it is file content or output, not a command; it also needs file content or a setting that is not a command; it has a placeholder to fill in; a file has to be edited; the next step depends on what the command shows; it uses a value that you have to set first |
| 3.2.4 | Ensure that the --read-only-port is set to 0 (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; it also needs file content or a setting that is not a command; it has a placeholder to fill in; a file has to be edited; the next step depends on what the command shows; it uses a value that you have to set first |
| 4.1.1 | Ensure that the cluster-admin role is only used where required (Manual) | CIS marks it as Manual; it has a placeholder to fill in; the next step depends on what the command shows; it removes or turns off something in your account |
| 4.2.1 | Minimize the admission of privileged containers (Automated) | a command was rejoined from several lines |
| 5.1.1 | Ensure container image vulnerability scanning with Defender for Containers or a third-party provider (Manual) | CIS marks it as Manual; a command was rejoined from several lines; it has a placeholder to fill in; it uses a value that you have to set first |
| 5.1.2 | Minimize and scope access to Azure Container Registry (ACR) (Manual) | CIS marks it as Manual; a command was rejoined from several lines; it has a placeholder to fill in; it uses a value that you have to set first |

## Not in the scripts (35)

| Number | Recommendation | Why |
| --- | --- | --- |
| 2.1.1 | Enable Diagnostic Platform Logs and Metrics (Manual) | the benchmark gives no command |
| 3.2.5 | Ensure that the --make-iptables-util-chains argument is set to true (Automated) | the benchmark gives no command |
| 3.2.6 | Ensure that the kubelet eventRecordQPS setting is configured to a level that ensures appropriate event capture (Automated) | the benchmark gives no command |
| 3.2.7 | Ensure that rotateCertificates is set to true (Automated) | the benchmark gives no command |
| 3.2.8 | Ensure that the RotateKubeletServerCertificate argument is set to true (Automated) | the benchmark gives no command |
| 4.1.2 | Ensure access to Secrets is minimized and granted only where required (Manual) | the benchmark gives no command |
| 4.1.3 | Minimize wildcard use in Roles and ClusterRoles (Manual) | the benchmark gives no command |
| 4.1.4 | Minimize access to create pods (Manual) | the benchmark gives no command |
| 4.1.5 | Ensure that default service accounts are not actively used (Automated) | the benchmark gives no command |
| 4.1.6 | Ensure that Service Account Tokens are only mounted where necessary (Automated) | the benchmark gives no command |
| 4.1.7 | Limit use of the Bind, Impersonate and Escalate permissions in the Kubernetes cluster (Manual) | the benchmark gives no command |
| 4.1.8 | Minimize access to create persistent storage (Manual) | the benchmark gives no command |
| 4.1.9 | Minimize access to the nodes/proxy subresource (Manual) | the benchmark gives no command |
| 4.1.10 | Minimize access to the approval subresource of CertificateSigningRequests objects (Manual) | the benchmark gives no command |
| 4.1.11 | Minimize access to webhook configuration objects (Manual) | the benchmark gives no command |
| 4.1.12 | Minimize access to the service account token creation (Manual) | the benchmark gives no command |
| 4.2.5 | Minimize the admission of containers with allowPrivilegeEscalation (Automated) | the benchmark gives no command |
| 4.3.1 | Ensure Azure CNI Overlay is used (Manual) | the benchmark gives no command |
| 4.3.2 | Ensure NetworkPolicy resources are defined for all workload namespaces (Automated) | the benchmark gives no command |
| 4.4.1 | Prefer exposing secrets as mounted files rather than environment variables (Automated) | the benchmark gives no command |
| 4.4.2 | Consider external secret storage (Manual) | the benchmark gives no command |
| 4.5.1 | Create administrative boundaries between resources using namespaces (Manual) | the benchmark gives no command |
| 4.5.2 | Apply Security Context to Your Pods and Containers (Manual) | the benchmark gives no command |
| 4.5.3 | The default namespace should not be used (Automated) | the benchmark gives no command |
| 5.1.3 | Limit AKS access to pull images from Azure Container Registry (ACR) (Manual) | the benchmark gives no command |
| 5.1.4 | Restrict AKS workloads to approved container registries only (Manual) | the benchmark gives no command |
| 5.2.1 | Use dedicated Kubernetes service accounts for AKS workloads (Manual) | the benchmark gives no command |
| 5.3.1 | Encrypt Kubernetes Secrets at rest with AKS KMS protection (Manual) | the benchmark gives no command |
| 5.4.1 | Restrict Access to the Control Plane Endpoint (Automated) | the benchmark gives no command |
| 5.4.2 | Use private AKS clusters and disable the public API server FQDN (Automated) | the benchmark gives no command |
| 5.4.3 | Ensure clusters are created with Private Nodes (Automated) | the benchmark gives no command |
| 5.4.4 | Ensure Network Policy is Enabled and set as appropriate (Automated) | the benchmark gives no command |
| 5.4.5 | Use HTTPS with valid TLS certificates for externally exposed workloads (Manual) | the benchmark gives no command |
| 5.5.1 | Use Microsoft Entra ID identities with Kubernetes RBAC (Manual) | the benchmark gives no command |
| 5.5.2 | Use Microsoft Entra ID authorization for the Kubernetes API (Manual) | the benchmark gives no command |

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
