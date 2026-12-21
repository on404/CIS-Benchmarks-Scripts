# CIS Google Kubernetes Engine (GKE) Autopilot Benchmark v2.1.0

Working files for the CIS Google Kubernetes Engine (GKE) Autopilot Benchmark v2.1.0.

## Files

| File | What it is |
| --- | --- |
| `CIS_Google_Kubernetes_Engine_GKE_Autopilot_Benchmark_v2.1.0.xlsx` | All 29 recommendations with their audit and remediation details |
| `CIS_Google_Kubernetes_Engine_GKE_Autopilot_Benchmark_v2.1.0.json` | The same recommendations as JSON |
| `l1_google_kubernetes_engine_gke_autopilot_v2.sh` | Shell script: 0 ready to run, 2 to review first |
| `l2_google_kubernetes_engine_gke_autopilot_v2.sh` | Shell script: 0 ready to run, 10 to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| L1 | 10 |
| L2 | 19 |

## Requirements

- The command line for Google Kubernetes Engine (GKE) Autopilot, already signed in to the right account
- Bash

## Usage

Test on a virtual machine or take a backup first. Without `--apply` nothing is changed.

```bash
./l1_google_kubernetes_engine_gke_autopilot_v2.sh --show                 # list the settings and their commands
./l1_google_kubernetes_engine_gke_autopilot_v2.sh --apply           # run the ready settings
./l1_google_kubernetes_engine_gke_autopilot_v2.sh --apply --only ID # run one setting, also a review one
./l1_google_kubernetes_engine_gke_autopilot_v2.sh --check                 # audit: what passes and fails, nothing changed
sudo ./l1_google_kubernetes_engine_gke_autopilot_v2.sh --undo BACKUP --apply # undo a run from its backup folder
```

Each script holds only its own level, so for Level 2 run the Level 1 script as well.
`remediation.md` has the full steps, including those done in a console or a settings file.

`--apply` saves a copy of `/etc` first and prints the `--undo` command. `--check` tests the settings that have a check and lists the rest to check by hand. **Ready** settings run with `--apply`. **Review** settings need a decision or could lock you out, so they only run when you name them with `--only`.

## Review first (12)

| Number | Recommendation | Why |
| --- | --- | --- |
| 4.1.8 | Avoid binding RBAC roles to unauthenticated users and groups (Automated) | it has a placeholder to fill in; the next step depends on what the command shows; it removes or turns off something in your account; it uses a value that you have to set first |
| 4.1.9 | Avoid binding RBAC roles to all authenticated users (Automated) | it has a placeholder to fill in; the next step depends on what the command shows; it removes or turns off something in your account; it uses a value that you have to set first |
| 5.1.1 | Enable Artifact Analysis scanning for Artifact Registry container images (Automated) | a command was rejoined from several lines; it has a placeholder to fill in; it uses a value that you have to set first |
| 5.1.3 | Enforce Binary Authorization for trusted GKE container image deployments (Automated) | it also needs file content or a setting that is not a command; it has a placeholder to fill in; a file has to be edited; it uses a value that you have to set first |
| 5.2.1 | Use a custom least privilege node service account for GKE Autopilot (Automated) | it has a placeholder to fill in; it uses a value that you have to set first |
| 5.3.1 | Enable application-layer Secrets encryption with Cloud KMS keys (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in; it uses a value that you have to set first |
| 5.4.1 | Enable VPC Flow Logs and Intranode Visibility (Automated) | it has a placeholder to fill in; the next step depends on what the command shows; it uses a value that you have to set first |
| 5.4.2 | Restrict GKE control plane access with authorized networks (Automated) | it has a placeholder to fill in; it uses a value that you have to set first |
| 5.4.3 | Use DNS based access or private GKE control plane endpoints (Automated) | it has a placeholder to fill in; it uses a value that you have to set first |
| 5.4.4 | Ensure private GKE nodes are configured without external IP addresses (Automated) | it has a placeholder to fill in; it uses a value that you have to set first |
| 5.5.1 | Use Google Groups to centrally manage Kubernetes RBAC access for GKE clusters (Manual) | CIS marks it as Manual; it has a placeholder to fill in; the next step depends on what the command shows; it uses a value that you have to set first |
| 5.7.1 | Enable the GKE security posture dashboard for cluster security insights (Automated) | it has a placeholder to fill in; it uses a value that you have to set first |

## Not in the scripts (17)

| Number | Recommendation | Why |
| --- | --- | --- |
| 4.1.1 | Ensure the cluster-admin ClusterRole is only used when required (Manual) | the benchmark gives no command |
| 4.1.2 | Ensure access to Secrets is minimized and granted only where required (Manual) | the benchmark gives no command |
| 4.1.3 | Minimize wildcard use in Roles and ClusterRoles (Manual) | the benchmark gives no command |
| 4.1.4 | Ensure that default service accounts are not actively used (Automated) | the benchmark gives no command |
| 4.1.5 | Ensure service account tokens are mounted only when Pods require Kubernetes API access (Manual) | the benchmark gives no command |
| 4.1.6 | Avoid granting cluster admin level access through the system:masters group (Automated) | the benchmark gives no command |
| 4.1.7 | Limit use of the Bind, Impersonate and Escalate permissions in the Kubernetes cluster (Manual) | the benchmark gives no command |
| 4.3.1 | Use NetworkPolicy with built in GKE Dataplane V2 enforcement (Manual) | the benchmark gives no command |
| 4.4.1 | Use Secret Manager for external workload secret storage (Manual) | the benchmark gives no command |
| 4.5.1 | Enforce image provenance using Binary Authorization for GKE (Manual) | the benchmark gives no command |
| 4.6.1 | Use namespaces to separate workload administration and resource governance (Manual) | the benchmark gives no command |
| 4.6.2 | Rely on Autopilot RuntimeDefault seccomp; custom profiles are unsupported (Manual) | the benchmark gives no command |
| 4.6.3 | Require hardened security contexts for all workload Pods and containers (Manual) | the benchmark gives no command |
| 4.6.4 | Avoid deploying workloads in the default namespace (Manual) | the benchmark gives no command |
| 5.1.2 | Grant least privilege IAM access to Artifact Registry repositories (Manual) | the benchmark gives no command |
| 5.4.5 | Use Google managed SSL certificates for GKE Ingress TLS (Manual) | the benchmark gives no command |
| 5.6.1 | Use CMEK protected StorageClasses for GKE Persistent Disk volumes (Manual) | the benchmark gives no command |

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
