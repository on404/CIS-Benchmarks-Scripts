# CIS Amazon Elastic Kubernetes Service (EKS) Benchmark v2.1.0

Working files for the CIS Amazon Elastic Kubernetes Service (EKS) Benchmark v2.1.0.

## Files

| File | What it is |
| --- | --- |
| `CIS_Amazon_Elastic_Kubernetes_Service_EKS_Benchmark_v2.1.0.xlsx` | All 47 recommendations with their audit and remediation details |
| `CIS_Amazon_Elastic_Kubernetes_Service_EKS_Benchmark_v2.1.0.json` | The same recommendations as JSON |
| `l1_amazon_elastic_kubernetes_service_eks_v2.sh` | Shell script: 2 ready to run, 18 to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| L1 | 47 |

## Requirements

- The command line for Amazon Elastic Kubernetes Service (EKS), already signed in to the right account
- Bash

## Usage

Test on a virtual machine or take a backup first. Without `--apply` nothing is changed.

```bash
./l1_amazon_elastic_kubernetes_service_eks_v2.sh --show                 # list the settings and their commands
./l1_amazon_elastic_kubernetes_service_eks_v2.sh --apply           # run the ready settings
./l1_amazon_elastic_kubernetes_service_eks_v2.sh --apply --only ID # run one setting, also a review one
./l1_amazon_elastic_kubernetes_service_eks_v2.sh --check                 # audit: what passes and fails, nothing changed
sudo ./l1_amazon_elastic_kubernetes_service_eks_v2.sh --undo BACKUP --apply # undo a run from its backup folder
```

Each script holds only its own level.
`remediation.md` has the full steps, including those done in a console or a settings file.

`--apply` saves a copy of `/etc` first and prints the `--undo` command. `--check` tests the settings that have a check and lists the rest to check by hand. **Ready** settings run with `--apply`. **Review** settings need a decision or could lock you out, so they only run when you name them with `--only`.

## Review first (18)

| Number | Recommendation | Why |
| --- | --- | --- |
| 2.1.1 | Enable EKS control plane logging (Automated) | a command was rejoined from several lines; it has a placeholder to fill in; it uses a value that you have to set first |
| 3.1.1 | Ensure that the kubeconfig file permissions are set to 644 or more restrictive (Automated) | it has a placeholder to fill in; it comes with an example to adapt |
| 3.1.2 | Ensure that the kubeconfig file ownership is set to root:root (Automated) | it has a placeholder to fill in; it comes with an example to adapt |
| 4.1.1 | Ensure that the cluster-admin role is only used where required (Manual) | CIS marks it as Manual; it has a placeholder to fill in; the next step depends on what the command shows; it removes or turns off something in your account |
| 4.1.5 | Ensure that default service accounts are not actively used. (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in; the next step depends on what the command shows |
| 4.2.1 | Minimize the admission of privileged containers (Automated) | a command was rejoined from several lines |
| 4.2.2 | Minimize the admission of containers wishing to share the host process ID namespace (Automated) | a command was rejoined from several lines; part of it is file content or output, not a command; the next step depends on what the command shows |
| 4.2.3 | Minimize the admission of containers wishing to share the host IPC namespace (Automated) | a command was rejoined from several lines; part of it is file content or output, not a command; the next step depends on what the command shows |
| 4.2.4 | Minimize the admission of containers wishing to share the host network namespace (Automated) | a command was rejoined from several lines; part of it is file content or output, not a command; the next step depends on what the command shows |
| 4.2.5 | Minimize the admission of containers with allowPrivilegeEscalation (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; the next step depends on what the command shows |
| 4.3.1 | Ensure VPC CNI network policy support is enabled (Automated) | it also needs file content or a setting that is not a command; it has a placeholder to fill in; it has alternatives or conditions; a file has to be edited; it uses a value that you have to set first |
| 5.1.1 | Ensure Image Vulnerability Scanning using Amazon ECR image scanning or a third party provider (Automated) | a command was rejoined from several lines; it has a placeholder to fill in; it uses a value that you have to set first |
| 5.1.2 | Ensure least privilege access is enforced for Amazon ECR repositories used by EKS workloads (Manual) | CIS marks it as Manual; it has a placeholder to fill in; it uses a value that you have to set first |
| 5.1.3 | Restrict ECR access for EKS runtime identities to pull only permissions (Manual) | CIS marks it as Manual; it has a placeholder to fill in; the next step depends on what the command shows; it removes or turns off something in your account; it uses a value that you have to set first |
| 5.3.1 | Use customer managed KMS keys for EKS envelope encryption of Kubernetes secrets (Manual) | CIS marks it as Manual; a command was rejoined from several lines; it has a placeholder to fill in; it uses a value that you have to set first |
| 5.4.1 | Restrict EKS control plane endpoint access with private access and public CIDR allowlists (Automated) | a command was rejoined from several lines; it has a placeholder to fill in; it uses a value that you have to set first |
| 5.4.2 | Enable private only EKS control plane access and disable the public endpoint (Automated) | it has a placeholder to fill in; it uses a value that you have to set first |
| 5.5.1 | Use EKS access entries to manage IAM principal access to Kubernetes (Automated) | it has a placeholder to fill in; it uses a value that you have to set first |

## Not in the scripts (27)

| Number | Recommendation | Why |
| --- | --- | --- |
| 3.2.1 | Ensure kubelet anonymous authentication is disabled (Automated) | the benchmark gives no command |
| 3.2.2 | Ensure kubelet authorization mode is set to Webhook (Automated) | the benchmark gives no command |
| 3.2.3 | Ensure the kubelet X.509 client CA file is configured (Automated) | the benchmark gives no command |
| 3.2.4 | Ensure the kubelet read-only port is disabled (Automated) | the benchmark gives no command |
| 3.2.5 | Ensure the kubelet iptables utility chains are enabled (Automated) | the benchmark gives no command |
| 3.2.6 | Ensure the kubelet event recording QPS is set to an appropriate value (Automated) | the benchmark gives no command |
| 3.2.7 | Ensure the kubelet client certificate rotation is enabled when client certificates are used (Automated) | the benchmark gives no command |
| 3.2.8 | Ensure serverTLSBootstrap and RotateKubeletServerCertificate are enabled (Automated) | the benchmark gives no command |
| 4.1.2 | Ensure access to Secrets is minimized and granted only where required (Manual) | the benchmark gives no command |
| 4.1.3 | Minimize wildcard use in Roles and ClusterRoles (Manual) | the benchmark gives no command |
| 4.1.4 | Minimize access to create pods (Manual) | the benchmark gives no command |
| 4.1.6 | Ensure that Service Account Tokens are only mounted where necessary (Automated) | the benchmark gives no command |
| 4.1.7 | Standardize EKS cluster access by using access entries, policies, and scoped permissions (Automated) | the benchmark gives no command |
| 4.1.8 | Limit use of bind, impersonate, and escalate permissions in Kubernetes RBAC (Manual) | the benchmark gives no command |
| 4.1.9 | Minimize access to create persistent volumes (Manual) | the benchmark gives no command |
| 4.1.10 | Minimize access to the proxy sub-resource of nodes (Manual) | the benchmark gives no command |
| 4.1.11 | Minimize access to webhook configuration objects (Manual) | the benchmark gives no command |
| 4.1.12 | Minimize access to the service account token creation (Manual) | the benchmark gives no command |
| 4.3.2 | Ensure required workloads are covered by Kubernetes network policies (Manual) | the benchmark gives no command |
| 4.4.1 | Prefer exposing secrets as mounted files rather than environment variables (Automated) | the benchmark gives no command |
| 4.4.2 | Consider external secret storage (Manual) | the benchmark gives no command |
| 4.5.1 | Create administrative boundaries between resources using namespaces (Manual) | the benchmark gives no command |
| 4.5.2 | The default namespace should not be used for application workloads (Automated) | the benchmark gives no command |
| 5.1.4 | Allow only approved container registries for images used by EKS workloads (Manual) | the benchmark gives no command |
| 5.2.1 | Prefer using dedicated EKS Service Accounts (Automated) | the benchmark gives no command |
| 5.4.3 | Ensure clusters are created with Private Nodes (Manual) | the benchmark gives no command |
| 5.4.4 | Use TLS certificates on EKS load balancer listeners for encrypted client connections (Manual) | the benchmark gives no command |

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
