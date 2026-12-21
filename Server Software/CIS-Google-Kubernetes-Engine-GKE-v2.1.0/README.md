# CIS Google Kubernetes Engine (GKE) Benchmark v2.1.0

Working files for the CIS Google Kubernetes Engine (GKE) Benchmark v2.1.0.

## Files

| File | What it is |
| --- | --- |
| `CIS_Google_Kubernetes_Engine_GKE_Benchmark_v2.1.0_PDF.xlsx` | All 54 recommendations with their audit and remediation details |
| `CIS_Google_Kubernetes_Engine_GKE_Benchmark_v2.1.0_PDF.json` | The same recommendations as JSON |
| `l1_google_kubernetes_engine_gke_v2.sh` | Shell script: 0 ready to run, 18 to review first |
| `l2_google_kubernetes_engine_gke_v2.sh` | Shell script: 0 ready to run, 17 to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| L1 | 26 |
| L2 | 28 |

## Requirements

- The command line for Google Kubernetes Engine (GKE), already signed in to the right account
- Bash

## Usage

Test on a virtual machine or take a backup first. Without `--apply` nothing is changed.

```bash
./l1_google_kubernetes_engine_gke_v2.sh --show                 # list the settings and their commands
./l1_google_kubernetes_engine_gke_v2.sh --apply           # run the ready settings
./l1_google_kubernetes_engine_gke_v2.sh --apply --only ID # run one setting, also a review one
./l1_google_kubernetes_engine_gke_v2.sh --check                 # audit: what passes and fails, nothing changed
sudo ./l1_google_kubernetes_engine_gke_v2.sh --undo BACKUP --apply # undo a run from its backup folder
```

Each script holds only its own level, so for Level 2 run the Level 1 script as well.
`remediation.md` has the full steps, including those done in a console or a settings file.

`--apply` saves a copy of `/etc` first and prints the `--undo` command. `--check` tests the settings that have a check and lists the rest to check by hand. **Ready** settings run with `--apply`. **Review** settings need a decision or could lock you out, so they only run when you name them with `--only`.

## Review first (35)

| Number | Recommendation | Why |
| --- | --- | --- |
| 3.1.1 | Ensure that the kubeconfig file permissions are set to 644 or more restrictive (Automated) | it has a placeholder to fill in; it comes with an example to adapt |
| 3.1.2 | Ensure that the kubelet kubeconfig file ownership is set to root:root (Automated) | it has a placeholder to fill in; it comes with an example to adapt |
| 3.1.3 | Ensure that the kubelet configuration file has permissions set to 644 (Automated) | it has a placeholder to fill in |
| 3.1.4 | Ensure that the kubelet configuration file ownership is set to root:root (Automated) | it has a placeholder to fill in |
| 4.1.8 | Avoid binding RBAC roles to unauthenticated users and groups (Automated) | it has a placeholder to fill in; the next step depends on what the command shows; it removes or turns off something in your account; it uses a value that you have to set first |
| 4.1.9 | Avoid binding RBAC roles to all authenticated users (Automated) | it has a placeholder to fill in; the next step depends on what the command shows; it removes or turns off something in your account; it uses a value that you have to set first |
| 4.2.1 | Enforce baseline or restricted Pod Security Standards on workload namespaces (Manual) | CIS marks it as Manual; it has a placeholder to fill in; it uses a value that you have to set first |
| 4.3.1 | Enable NetworkPolicy enforcement with GKE Dataplane V2 or Calico (Manual) | CIS marks it as Manual; it has a placeholder to fill in; it uses a value that you have to set first |
| 4.3.2 | Define default deny NetworkPolicies for each workload namespace (Automated) | it has a placeholder to fill in; it uses a value that you have to set first |
| 5.1.1 | Enable Artifact Analysis scanning for Artifact Registry container images (Automated) | a command was rejoined from several lines; it has a placeholder to fill in; it uses a value that you have to set first |
| 5.1.3 | Enforce Binary Authorization for trusted GKE container image deployments (Automated) | it also needs file content or a setting that is not a command; it has a placeholder to fill in; a file has to be edited; it uses a value that you have to set first |
| 5.2.1 | Use custom least privilege service accounts for GKE node pools (Automated) | it has a placeholder to fill in; it uses a value that you have to set first |
| 5.2.2 | Use dedicated Kubernetes service accounts with Workload Identity Federation for GKE (Manual) | CIS marks it as Manual; it has a placeholder to fill in; it uses a value that you have to set first |
| 5.4.1 | Enable GKE metadata server on Standard node pools (Automated) | it has a placeholder to fill in; it uses a value that you have to set first |
| 5.5.1 | Use COS_CONTAINERD node images for GKE node pools (Automated) | it has a placeholder to fill in; it uses a value that you have to set first |
| 5.5.2 | Verify node auto-repair is enabled for GKE node pools (Automated) | it has a placeholder to fill in; it uses a value that you have to set first |
| 5.5.3 | Verify node auto-upgrade is enabled for GKE node pools (Automated) | it has a placeholder to fill in; it uses a value that you have to set first |
| 5.5.4 | Enroll GKE clusters in release channels for automated version management (Automated) | it has a placeholder to fill in; it uses a value that you have to set first |
| 5.5.5 | Verify Shielded GKE Nodes are enabled for GKE clusters (Automated) | it has a placeholder to fill in; it uses a value that you have to set first |
| 5.5.6 | Verify Shielded GKE Node integrity monitoring is enabled (Automated) | it has a placeholder to fill in; it uses a value that you have to set first |
| 5.5.7 | Ensure Secure Boot is enabled for Shielded GKE node pools (Automated) | it has a placeholder to fill in; it uses a value that you have to set first |
| 5.6.1 | Enable VPC Flow Logs and Intranode Visibility (Automated) | it has a placeholder to fill in; the next step depends on what the command shows; it uses a value that you have to set first |
| 5.6.2 | Use VPC native GKE clusters with alias IP address ranges (Automated) | it has a placeholder to fill in; it uses a value that you have to set first |
| 5.6.3 | Restrict GKE control plane access with authorized networks (Automated) | it has a placeholder to fill in; it uses a value that you have to set first |
| 5.6.4 | Use DNS based access or private GKE control plane endpoints (Automated) | it has a placeholder to fill in; it uses a value that you have to set first |
| 5.6.5 | Ensure private GKE nodes are configured without external IP addresses (Automated) | it has a placeholder to fill in; it uses a value that you have to set first |
| 5.7.1 | Enable Cloud Logging and Cloud Monitoring for GKE clusters (Automated) | it has a placeholder to fill in; it uses a value that you have to set first |
| 5.7.2 | Enable Linux auditd logging for Container Optimized OS GKE nodes (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; the next step depends on what the command shows |
| 5.8.1 | Disable legacy client certificate issuance for GKE clusters (Automated) | it has a placeholder to fill in; it uses a value that you have to set first |
| 5.8.2 | Use Google Groups to centrally manage Kubernetes RBAC access for GKE clusters (Manual) | CIS marks it as Manual; it has a placeholder to fill in; the next step depends on what the command shows; it uses a value that you have to set first |
| 5.8.3 | Ensure Legacy Authorization (ABAC) is Disabled (Automated) | it has a placeholder to fill in; it uses a value that you have to set first |
| 5.9.2 | Use CMEK protected boot disks for GKE node pools (Automated) | it has a placeholder to fill in; it uses a value that you have to set first |
| 5.10.1 | Do not use GKE alpha clusters for production workloads (Automated) | it has a placeholder to fill in; it uses a value that you have to set first |
| 5.10.2 | Use GKE Sandbox for untrusted or high risk workloads (Automated) | it also needs file content or a setting that is not a command; it has a placeholder to fill in; it uses a value that you have to set first |
| 5.10.3 | Enable the GKE security posture dashboard for cluster security insights (Automated) | it has a placeholder to fill in; it uses a value that you have to set first |

## Not in the scripts (19)

| Number | Recommendation | Why |
| --- | --- | --- |
| 4.1.1 | Ensure the cluster-admin ClusterRole is only used when required (Manual) | the benchmark gives no command |
| 4.1.2 | Ensure access to Secrets is minimized and granted only where required (Manual) | the benchmark gives no command |
| 4.1.3 | Minimize wildcard use in Roles and ClusterRoles (Manual) | the benchmark gives no command |
| 4.1.4 | Ensure that default service accounts are not actively used (Automated) | the benchmark gives no command |
| 4.1.5 | Ensure service account tokens are automatically mounted only when Pods require Kubernetes API access (Manual) | the benchmark gives no command |
| 4.1.6 | Avoid granting cluster admin level access through the system:masters group (Automated) | the benchmark gives no command |
| 4.1.7 | Limit use of the Bind, Impersonate and Escalate permissions in the Kubernetes cluster (Manual) | the benchmark gives no command |
| 4.4.1 | Prefer using secrets as files over secrets as environment variables (Automated) | the benchmark gives no command |
| 4.4.2 | Use Secret Manager for external workload secret storage (Manual) | the benchmark gives no command |
| 4.5.1 | Enforce image provenance using Binary Authorization for GKE (Manual) | the benchmark gives no command |
| 4.6.1 | Use namespaces to separate workload administration and resource governance (Manual) | the benchmark gives no command |
| 4.6.2 | Require RuntimeDefault seccomp or approved custom profiles for workload pods (Manual) | the benchmark gives no command |
| 4.6.3 | Require hardened security contexts for all workload Pods and containers (Manual) | the benchmark gives no command |
| 4.6.4 | Avoid deploying workloads in the default namespace (Manual) | the benchmark gives no command |
| 5.1.2 | Grant least privilege IAM access to Artifact Registry repositories (Manual) | the benchmark gives no command |
| 5.3.1 | Enable application-layer Secrets encryption with Cloud KMS keys (Automated) | the benchmark gives no command |
| 5.6.6 | Apply least privilege firewall rules to GKE worker nodes (Manual) | the benchmark gives no command |
| 5.6.7 | Use Google managed SSL certificates for GKE Ingress TLS (Manual) | the benchmark gives no command |
| 5.9.1 | Use CMEK protected StorageClasses for GKE Persistent Disk volumes (Manual) | the benchmark gives no command |

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
