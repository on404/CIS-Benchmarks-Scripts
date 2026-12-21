# CIS Amazon Elastic Kubernetes Service (EKS) Auto Mode Benchmark v1.1.0

Working files for the CIS Amazon Elastic Kubernetes Service (EKS) Auto Mode Benchmark v1.1.0.

## Files

| File | What it is |
| --- | --- |
| `CIS_Amazon_Elastic_Kubernetes_Service_EKS_Auto_Mode_Benchmark_v1.1.0.xlsx` | All 34 recommendations with their audit and remediation details |
| `CIS_Amazon_Elastic_Kubernetes_Service_EKS_Auto_Mode_Benchmark_v1.1.0.json` | The same recommendations as JSON |
| `l1_amazon_elastic_kubernetes_service_eks_auto_mode_v1.sh` | Shell script: 0 ready to run, 16 to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| L1 | 34 |

## Requirements

- The command line for Amazon Elastic Kubernetes Service (EKS) Auto Mode, already signed in to the right account
- Bash

## Usage

Test on a virtual machine or take a backup first. Without `--apply` nothing is changed.

```bash
./l1_amazon_elastic_kubernetes_service_eks_auto_mode_v1.sh --show                 # list the settings and their commands
./l1_amazon_elastic_kubernetes_service_eks_auto_mode_v1.sh --apply           # run the ready settings
./l1_amazon_elastic_kubernetes_service_eks_auto_mode_v1.sh --apply --only ID # run one setting, also a review one
./l1_amazon_elastic_kubernetes_service_eks_auto_mode_v1.sh --check                 # audit: what passes and fails, nothing changed
sudo ./l1_amazon_elastic_kubernetes_service_eks_auto_mode_v1.sh --undo BACKUP --apply # undo a run from its backup folder
```

Each script holds only its own level.
`remediation.md` has the full steps, including those done in a console or a settings file.

`--apply` saves a copy of `/etc` first and prints the `--undo` command. `--check` tests the settings that have a check and lists the rest to check by hand. **Ready** settings run with `--apply`. **Review** settings need a decision or could lock you out, so they only run when you name them with `--only`.

## Review first (16)

| Number | Recommendation | Why |
| --- | --- | --- |
| 4.1.1 | Grant AmazonEKSClusterAdminPolicy only where full cluster administration is required (Manual) | CIS marks it as Manual; it has a placeholder to fill in; it uses a value that you have to set first |
| 4.1.5 | Ensure that default service accounts are not actively used (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; the next step depends on what the command shows; it uses a value that you have to set first |
| 4.2.1 | Prevent workloads from running privileged containers (Automated) | a command was rejoined from several lines; it uses a value that you have to set first |
| 4.2.2 | Prevent pods from sharing the host process ID namespace (Automated) | a command was rejoined from several lines; part of it is file content or output, not a command; it uses a value that you have to set first |
| 4.2.3 | Require workload pods to run with hostIPC set to false (Automated) | a command was rejoined from several lines; it uses a value that you have to set first |
| 4.2.4 | Require workload pods to run with hostNetwork set to false (Automated) | a command was rejoined from several lines; part of it is file content or output, not a command; it uses a value that you have to set first |
| 4.2.5 | Require workload containers to set allowPrivilegeEscalation to false (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; the next step depends on what the command shows; it uses a value that you have to set first |
| 4.3.1 | Enable Network Policy enforcement for EKS Auto Mode (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command |
| 4.5.1 | Use dedicated namespaces to separate workload boundaries (Manual) | CIS marks it as Manual; it uses a value that you have to set first |
| 5.1.1 | Enable ECR enhanced scanning for EKS Auto Mode workload images (Automated) | a command was rejoined from several lines; it has a placeholder to fill in; it uses a value that you have to set first |
| 5.1.2 | Enforce least privilege for ECR repositories storing EKS Auto Mode workload images (Manual) | CIS marks it as Manual; it has a placeholder to fill in; it uses a value that you have to set first |
| 5.1.3 | Restrict EKS Auto Mode Node IAM role to ECR pull-only permissions (Manual) | CIS marks it as Manual; it has a placeholder to fill in; it removes or turns off something in your account; it uses a value that you have to set first |
| 5.3.1 | Encrypt EKS API data with customer managed KMS keys (Manual) | CIS marks it as Manual; a command was rejoined from several lines; it has a placeholder to fill in; it uses a value that you have to set first |
| 5.4.1 | Enable private EKS API access and restrict public access to approved CIDRs (Automated) | a command was rejoined from several lines; it has a placeholder to fill in; it uses a value that you have to set first |
| 5.4.2 | Enable private only EKS API access and disable public endpoint access (Automated) | it has a placeholder to fill in; it uses a value that you have to set first |
| 5.5.1 | Use EKS access entries for IAM principal Kubernetes access (Automated) | it has a placeholder to fill in; it uses a value that you have to set first |

## Not in the scripts (18)

| Number | Recommendation | Why |
| --- | --- | --- |
| 4.1.2 | Ensure access to Secrets is minimized and granted only where required (Manual) | the benchmark gives no command |
| 4.1.3 | Minimize wildcard use in Roles and ClusterRoles (Manual) | the benchmark gives no command |
| 4.1.4 | Minimize access to create pods (Manual) | the benchmark gives no command |
| 4.1.6 | Ensure that Service Account Tokens are only mounted where necessary (Automated) | the benchmark gives no command |
| 4.1.7 | Standardize EKS cluster access by using access entries, policies, and permissions (Automated) | the benchmark gives no command |
| 4.1.8 | Limit use of the Bind, Impersonate and Escalate permissions in the Kubernetes cluster (Manual) | the benchmark gives no command |
| 4.1.9 | Grant persistent storage provisioning access only where StorageClasses and PersistentVolumeClaims are required (Manual) | the benchmark gives no command |
| 4.1.10 | Grant nodes/proxy access only to approved identities that require node-level access (Manual) | the benchmark gives no command |
| 4.1.11 | Restrict webhook configuration access to approved identities (Manual) | the benchmark gives no command |
| 4.1.12 | Minimize access to the service account token creation (Manual) | the benchmark gives no command |
| 4.3.2 | Restrict workload traffic with Kubernetes Network Policies (Automated) | the benchmark gives no command |
| 4.4.1 | Mount secrets as files instead of environment variables (Manual) | the benchmark gives no command |
| 4.4.2 | Use external secret storage for sensitive values (Manual) | the benchmark gives no command |
| 4.5.2 | Avoid deploying workloads in the default namespace (Automated) | the benchmark gives no command |
| 5.1.4 | Restrict EKS Auto Mode workload images to approved registries (Manual) | the benchmark gives no command |
| 5.2.1 | Use dedicated service accounts for EKS Auto Mode workload identities (Automated) | the benchmark gives no command |
| 5.4.3 | Deploy EKS Auto Mode nodes only in private subnets (Manual) | the benchmark gives no command |
| 5.4.4 | Use TLS certificates for EKS Auto Mode load balancer listeners (Manual) | the benchmark gives no command |

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
