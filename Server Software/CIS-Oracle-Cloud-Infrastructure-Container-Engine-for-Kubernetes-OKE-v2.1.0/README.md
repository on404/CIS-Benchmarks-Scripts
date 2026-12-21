# CIS Oracle Cloud Infrastructure Container Engine for Kubernetes(OKE) Benchmark v2.1.0

Working files for the CIS Oracle Cloud Infrastructure Container Engine for Kubernetes(OKE) Benchmark v2.1.0.

## Files

| File | What it is |
| --- | --- |
| `CIS_Oracle_Cloud_Infrastructure_Container_Engine_for_Kubernetes_OKE_Benchmark_v2.1.0.xlsx` | All 43 recommendations with their audit and remediation details |
| `CIS_Oracle_Cloud_Infrastructure_Container_Engine_for_Kubernetes_OKE_Benchmark_v2.1.0.json` | The same recommendations as JSON |
| `l1_oracle_cloud_infrastructure_container_engine_for_kubernetes_oke_v2.sh` | Shell script: 0 ready to run, 16 to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| L1 | 43 |

## Requirements

- The command line for Oracle Cloud Infrastructure Container Engine for Kubernetes(OKE), already signed in to the right account
- Bash

## Usage

Test on a virtual machine or take a backup first. Without `--apply` nothing is changed.

```bash
./l1_oracle_cloud_infrastructure_container_engine_for_kubernetes_oke_v2.sh --show                 # list the settings and their commands
./l1_oracle_cloud_infrastructure_container_engine_for_kubernetes_oke_v2.sh --apply           # run the ready settings
./l1_oracle_cloud_infrastructure_container_engine_for_kubernetes_oke_v2.sh --apply --only ID # run one setting, also a review one
./l1_oracle_cloud_infrastructure_container_engine_for_kubernetes_oke_v2.sh --check                 # audit: what passes and fails, nothing changed
sudo ./l1_oracle_cloud_infrastructure_container_engine_for_kubernetes_oke_v2.sh --undo BACKUP --apply # undo a run from its backup folder
```

Each script holds only its own level.
`remediation.md` has the full steps, including those done in a console or a settings file.

`--apply` saves a copy of `/etc` first and prints the `--undo` command. `--check` tests the settings that have a check and lists the rest to check by hand. **Ready** settings run with `--apply`. **Review** settings need a decision or could lock you out, so they only run when you name them with `--only`.

## Review first (16)

| Number | Recommendation | Why |
| --- | --- | --- |
| 3.1.1 | Ensure that the kubelet.conf file permissions are set to 644 or more restrictive (Automated) | it has a placeholder to fill in; it comes with an example to adapt |
| 3.1.2 | Ensure that the kubelet.conf file ownership is set to root:root (Automated) | it has a placeholder to fill in; it comes with an example to adapt |
| 3.1.3 | Ensure that the kubelet configuration file has permissions set to 644 or more restrictive (Automated) | it has a placeholder to fill in; it comes with an example to adapt |
| 3.1.4 | Ensure that the kubelet configuration file ownership is set to root:root (Automated) | it has a placeholder to fill in; it comes with an example to adapt |
| 4.1.1 | Ensure that the cluster-admin role is only used where required (Manual) | CIS marks it as Manual; it has a placeholder to fill in; the next step depends on what the command shows; it removes or turns off something in your account |
| 4.1.5 | Ensure that default service accounts are not actively used (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; the next step depends on what the command shows; it uses a value that you have to set first |
| 4.2.1 | Minimize the admission of privileged containers (Automated) | a command was rejoined from several lines |
| 4.2.2 | Minimize the admission of containers wishing to share the host process ID namespace (Automated) | a command was rejoined from several lines; part of it is file content or output, not a command; the next step depends on what the command shows |
| 4.2.3 | Minimize the admission of containers wishing to share the host IPC namespace (Automated) | a command was rejoined from several lines; part of it is file content or output, not a command; the next step depends on what the command shows |
| 4.2.4 | Minimize the admission of containers wishing to share the host network namespace (Automated) | a command was rejoined from several lines; part of it is file content or output, not a command; the next step depends on what the command shows |
| 4.2.5 | Minimize the admission of containers with allowPrivilegeEscalation (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; the next step depends on what the command shows |
| 4.5.2 | Apply securityContext controls to pods and containers (Manual) | CIS marks it as Manual; a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has alternatives or conditions |
| 5.1.1 | Ensure image vulnerability scanning uses OCIR or a third party provider (Manual) | CIS marks it as Manual; a command was rejoined from several lines; it has a placeholder to fill in; it uses a value that you have to set first |
| 5.3.1 | Use customer managed KMS keys for OKE envelope encryption of Kubernetes secrets (Manual) | CIS marks it as Manual; it has a placeholder to fill in; it uses a value that you have to set first |
| 5.4.1 | Restrict OKE control plane endpoint access using private endpoints or approved CIDRs (Automated) | a command was rejoined from several lines; it has a placeholder to fill in; it uses a value that you have to set first |
| 5.4.2 | Enable private OKE control plane access and disable public IP access (Automated) | it has a placeholder to fill in; it uses a value that you have to set first |

## Not in the scripts (27)

| Number | Recommendation | Why |
| --- | --- | --- |
| 2.1.1 | Use OCI IAM or OIDC tokens instead of user client certificates (Manual) | the benchmark gives no command |
| 2.2.1 | Ensure authorized access to OCI Audit logs for OKE activity (Manual) | the benchmark gives no command |
| 3.2.1 | Ensure kubelet anonymous authentication is disabled (Automated) | the benchmark gives no command |
| 3.2.2 | Ensure kubelet authorization mode is set to Webhook (Automated) | the benchmark gives no command |
| 3.2.3 | Ensure the kubelet X.509 client CA file is configured (Automated) | the benchmark gives no command |
| 3.2.4 | Ensure the kubelet read-only port is disabled (Manual) | the benchmark gives no command |
| 3.2.5 | Ensure kubelet makeIPTablesUtilChains is set to true (Automated) | the benchmark gives no command |
| 3.2.6 | Ensure the kubelet event recording QPS is set to an appropriate value (Automated) | the benchmark gives no command |
| 3.2.7 | Ensure kubelet tlsCertFile and tlsPrivateKeyFile are configured appropriately (Automated) | the benchmark gives no command |
| 3.2.8 | Ensure the kubelet client certificate rotation is enabled (Automated) | the benchmark gives no command |
| 4.1.2 | Ensure access to Secrets is minimized and granted only where required (Manual) | the benchmark gives no command |
| 4.1.3 | Minimize wildcard use in Roles and ClusterRoles (Manual) | the benchmark gives no command |
| 4.1.4 | Minimize access to create pods (Manual) | the benchmark gives no command |
| 4.1.6 | Ensure that Service Account Tokens are only mounted where necessary (Automated) | the benchmark gives no command |
| 4.3.1 | Ensure the OKE CNI add-on uses an Oracle supported version (Automated) | the benchmark gives no command |
| 4.3.2 | Ensure workload namespaces have required NetworkPolicies defined (Manual) | the benchmark gives no command |
| 4.4.1 | Prefer exposing secrets as mounted files rather than environment variables (Automated) | the benchmark gives no command |
| 4.4.2 | Consider external secret storage (Manual) | the benchmark gives no command |
| 4.5.1 | Create administrative boundaries between resources using namespaces (Manual) | the benchmark gives no command |
| 4.5.3 | The default namespace should not be used (Manual) | the benchmark gives no command |
| 5.1.2 | Restrict OKE and Kubernetes API access to required users (Manual) | the benchmark gives no command |
| 5.1.3 | Restrict OCIR access for OKE workloads to required image pulls (Manual) | the benchmark gives no command |
| 5.1.4 | Allow only approved container registries for images used by OKE workloads (Manual) | the benchmark gives no command |
| 5.2.1 | Use dedicated Kubernetes service accounts for OKE workloads (Automated) | the benchmark gives no command |
| 5.4.3 | Ensure clusters are created with Private Nodes (Manual) | the benchmark gives no command |
| 5.4.4 | Ensure Network Policy is Enabled and set as appropriate (Manual) | the benchmark gives no command |
| 5.4.5 | Use TLS certificates on OKE load balancer listeners for encrypted client connections (Manual) | the benchmark gives no command |

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
