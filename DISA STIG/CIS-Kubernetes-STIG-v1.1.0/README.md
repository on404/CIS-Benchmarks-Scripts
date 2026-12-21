# CIS Kubernetes STIG Benchmark v1.1.0

Working files for the CIS Kubernetes STIG Benchmark v1.1.0.

## Files

| File | What it is |
| --- | --- |
| `CIS_Kubernetes_STIG_Benchmark_v1.1.0.xlsx` | All 91 recommendations with their audit and remediation details |
| `CIS_Kubernetes_STIG_Benchmark_v1.1.0.json` | The same recommendations as JSON |
| `cat1_kubernetes_stig_v1.sh` | Shell script: 0 ready to run, 7 to review first |
| `cat2_kubernetes_stig_v1.sh` | Shell script: 8 ready to run, 23 to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| CAT I | 18 |
| CAT II | 73 |

## Requirements

- Run it on the computer where Kubernetes STIG is installed
- Bash and sudo rights

## Usage

Test on a virtual machine or take a backup first. Without `--apply` nothing is changed.

```bash
./cat1_kubernetes_stig_v1.sh --show                 # list the settings and their commands
sudo ./cat1_kubernetes_stig_v1.sh --apply           # run the ready settings
sudo ./cat1_kubernetes_stig_v1.sh --apply --only ID # run one setting, also a review one
./cat1_kubernetes_stig_v1.sh --check                 # audit: what passes and fails, nothing changed
sudo ./cat1_kubernetes_stig_v1.sh --undo BACKUP --apply # undo a run from its backup folder
```

Each script holds only its own level.
`remediation.md` has the full steps, including those done in a console or a settings file.

`--apply` saves a copy of `/etc` first and prints the `--undo` command. `--check` tests the settings that have a check and lists the rest to check by hand. **Ready** settings run with `--apply`. **Review** settings need a decision or could lock you out, so they only run when you name them with `--only`.

## Review first (30)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.12 | CNTR-K8-000330 The Kubernetes Kubelet must have the "readOnlyPort" flag disabled. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited |
| 1.16 | CNTR-K8-000380 The Kubernetes kubelet must enable explicit authorization. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.17 | CNTR-K8-000370 The Kubernetes Kubelet must have anonymous authentication disabled. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.18 | CNTR-K8-000400 Kubernetes Worker Nodes must not have sshd service running. (Manual) | CIS marks it as Manual |
| 1.20 | CNTR-K8-000420 Kubernetes dashboard must not be enabled. (Manual) | CIS marks it as Manual |
| 1.22 | CNTR-K8-000440 The Kubernetes kubelet staticPodPath must not enable static pods. (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it also needs file content or a setting that is not a command; a file has to be edited |
| 1.23 | CNTR-K8-000450 Kubernetes DynamicAuditing must not be enabled. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited |
| 1.24 | CNTR-K8-000460 Kubernetes DynamicKubeletConfig must not be enabled. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited |
| 1.27 | CNTR-K8-000700 Kubernetes API Server must generate audit records that identify what type of event has occurred, identify the source of the event, contain the event results, identify any users, and identify any ... (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; a file has to be edited |
| 1.28 | CNTR-K8-000850 Kubernetes Kubelet must deny hostname override. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command |
| 1.29 | CNTR-K8-000860 The Kubernetes manifests must be owned by root. (Automated) | it also needs file content or a setting that is not a command |
| 1.30 | CNTR-K8-000880 The Kubernetes KubeletConfiguration file must be owned by root. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command |
| 1.31 | CNTR-K8-000890 The Kubernetes KubeletConfiguration files must have file permissions set to 644 or more restrictive. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command |
| 1.32 | CNTR-K8-000900 The Kubernetes manifest files must have least privileges. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command |
| 1.43 | CNTR-K8-001420 Kubernetes Kubelet must have the SSL Certificate Authority set. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited |
| 1.48 | CNTR-K8-001460 Kubernetes Kubelet must enable tlsPrivateKeyFile for client authentication to secure service. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited |
| 1.49 | CNTR-K8-001470 Kubernetes Kubelet must enable tlsCertFile for client authentication to secure service. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited |
| 1.58 | CNTR-K8-001620 Kubernetes Kubelet must enable kernel protection. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.60 | CNTR-K8-002001 Kubernetes must enable PodSecurity admission controller on static pods and Kubelets. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited |
| 1.61 | CNTR-K8-002010 Kubernetes must have a pod security policy set. (Manual) | CIS marks it as Manual |
| 1.71 | CNTR-K8-003130 The Kubernetes conf files must be owned by root. (Manual) | CIS marks it as Manual |
| 1.72 | CNTR-K8-003140 The Kubernetes Kube Proxy kubeconfig must have file permissions set to 644 or more restrictive. (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 1.73 | CNTR-K8-003150 The Kubernetes Kube Proxy kubeconfig must be owned by root. (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 1.74 | CNTR-K8-003160 The Kubernetes Kubelet certificate authority file must have file permissions set to 644 or more restrictive. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 1.75 | CNTR-K8-003170 The Kubernetes Kubelet certificate authority must be owned by root. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 1.79 | CNTR-K8-003210 The Kubernetes kubeadm.conf must be owned by root. (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 1.80 | CNTR-K8-003220 The Kubernetes kubeadm.conf must have file permissions set to 644 or more restrictive. (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 1.83 | CNTR-K8-003260 The Kubernetes etcd must have file permissions set to 644 or more restrictive. (Manual) | CIS marks it as Manual |
| 1.90 | CNTR-K8-003330 The Kubernetes PKI CRT must have file permissions set to 644 or more restrictive. (Manual) | CIS marks it as Manual |
| 1.91 | CNTR-K8-003340 The Kubernetes PKI keys must have file permissions set to 600 or more restrictive. (Manual) | CIS marks it as Manual |

## Not in the scripts (53)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.1 | CNTR-K8-000150 The Kubernetes Controller Manager must use TLS 1.2, at a minimum, to protect the confidentiality of sensitive data during electronic dissemination. (Automated) | the benchmark gives no command |
| 1.2 | CNTR-K8-000160 The Kubernetes Scheduler must use TLS 1.2, at a minimum, to protect the confidentiality of sensitive data during electronic dissemination. (Automated) | the benchmark gives no command |
| 1.3 | CNTR-K8-000170 The Kubernetes API Server must use TLS 1.2, at a minimum, to protect the confidentiality of sensitive data during electronic dissemination. (Automated) | the benchmark gives no command |
| 1.4 | CNTR-K8-000180 The Kubernetes etcd must use TLS to protect the confidentiality of sensitive data during electronic dissemination. (Automated) | the benchmark gives no command |
| 1.5 | CNTR-K8-000190 The Kubernetes etcd must use TLS to protect the confidentiality of sensitive data during electronic dissemination. (Automated) | the benchmark gives no command |
| 1.6 | CNTR-K8-000220 The Kubernetes Controller Manager must create unique service accounts for each work payload. (Automated) | the benchmark gives no command |
| 1.7 | CNTR-K8-000270 The Kubernetes API Server must enable Node,RBAC as the authorization mode. (Automated) | the benchmark gives no command |
| 1.8 | CNTR-K8-000290 User-managed resources must be created in dedicated namespaces. (Manual) | the benchmark gives no command |
| 1.9 | CNTR-K8-000300 The Kubernetes Scheduler must have secure binding. (Automated) | the benchmark gives no command |
| 1.10 | CNTR-K8-000310 The Kubernetes Controller Manager must have secure binding. (Automated) | the benchmark gives no command |
| 1.11 | CNTR-K8-000320 The Kubernetes API server must have the insecure port flag disabled. (Manual) | the benchmark gives no command |
| 1.13 | CNTR-K8-000340 The Kubernetes API server must have the insecure bind address not set. (Automated) | the benchmark gives no command |
| 1.14 | CNTR-K8-000350 The Kubernetes API server must have the secure port set. (Automated) | the benchmark gives no command |
| 1.15 | CNTR-K8-000360 The Kubernetes API server must have anonymous authentication disabled. (Automated) | the benchmark gives no command |
| 1.19 | CNTR-K8-000410 Kubernetes Worker Nodes must not have the sshd service enabled. (Manual) | the benchmark gives no command |
| 1.21 | CNTR-K8-000430 Kubernetes Kubectl cp command must give expected access and results. (Manual) | the benchmark gives no command |
| 1.25 | CNTR-K8-000470 The Kubernetes API server must have Alpha APIs disabled. (Manual) | the benchmark gives no command |
| 1.26 | CNTR-K8-000610 The Kubernetes API Server must have an audit log path set. (Manual) | the benchmark gives no command |
| 1.33 | CNTR-K8-000910 Kubernetes Controller Manager must disable profiling. (Automated) | the benchmark gives no command |
| 1.34 | CNTR-K8-000920 The Kubernetes API Server must enforce ports, protocols, and services (PPS) that adhere to the Ports, Protocols, and Services Management Category Assurance List (PPSM CAL). (Manual) | the benchmark gives no command |
| 1.35 | CNTR-K8-000930 The Kubernetes Scheduler must enforce ports, protocols, and services (PPS) that adhere to the Ports, Protocols, and Services Management Category Assurance List (PPSM CAL). (Manual) | the benchmark gives no command |
| 1.36 | CNTR-K8-000940 The Kubernetes Controllers must enforce ports, protocols, and services (PPS) that adhere to the Ports, Protocols, and Services Management Category Assurance List (PPSM CAL). (Manual) | the benchmark gives no command |
| 1.37 | CNTR-K8-000950 The Kubernetes etcd must enforce ports, protocols, and services (PPS) that adhere to the Ports, Protocols, and Services Management Category Assurance List (PPSM CAL). (Manual) | the benchmark gives no command |
| 1.38 | CNTR-K8-000960 The Kubernetes cluster must use non-privileged host ports for user pods. (Manual) | the benchmark gives no command |
| 1.39 | CNTR-K8-001160 Secrets in Kubernetes must not be stored as environment variables. (Manual) | the benchmark gives no command |
| 1.40 | CNTR-K8-001300 Kubernetes Kubelet must not disable timeouts. (Automated) | the benchmark gives no command |
| 1.41 | CNTR-K8-001360 Kubernetes must separate user functionality. (Manual) | the benchmark gives no command |
| 1.42 | CNTR-K8-001400 The Kubernetes API server must use approved cipher suites. (Automated) | the benchmark gives no command |
| 1.44 | CNTR-K8-001410 Kubernetes API Server must have the SSL Certificate Authority set. (Automated) | the benchmark gives no command |
| 1.45 | CNTR-K8-001430 Kubernetes Controller Manager must have the SSL Certificate Authority set. (Automated) | the benchmark gives no command |
| 1.46 | CNTR-K8-001440 Kubernetes API Server must have a certificate for communication. (Automated) | the benchmark gives no command |
| 1.47 | CNTR-K8-001450 Kubernetes etcd must enable client authentication to secure service. (Automated) | the benchmark gives no command |
| 1.50 | CNTR-K8-001480 Kubernetes etcd must enable client authentication to secure service. (Automated) | the benchmark gives no command |
| 1.51 | CNTR-K8-001490 Kubernetes etcd must have a key file for secure communication. (Automated) | the benchmark gives no command |
| 1.52 | CNTR-K8-001500 Kubernetes etcd must have a certificate for communication. (Automated) | the benchmark gives no command |
| 1.53 | CNTR-K8-001510 Kubernetes etcd must have the SSL Certificate Authority set. (Automated) | the benchmark gives no command |
| 1.54 | CNTR-K8-001520 Kubernetes etcd must have a certificate for communication. (Automated) | the benchmark gives no command |
| 1.55 | CNTR-K8-001530 Kubernetes etcd must have a key file for secure communication. (Automated) | the benchmark gives no command |
| 1.56 | CNTR-K8-001540 Kubernetes etcd must have peer-cert-file set for secure communication. (Automated) | the benchmark gives no command |
| 1.57 | CNTR-K8-001550 Kubernetes etcd must have a peer-key-file set for secure communication. (Manual) | the benchmark gives no command |
| 1.59 | CNTR-K8-002000 The Kubernetes API server must have the ValidatingAdmissionWebhook enabled. (Automated) | the benchmark gives no command |
| 1.62 | CNTR-K8-002011 Kubernetes must have a Pod Security Admission control file configured. (Automated) | the benchmark gives no command |
| 1.63 | CNTR-K8-002600 Kubernetes API Server must configure timeouts to limit attack surface. (Automated) | the benchmark gives no command |
| 1.64 | CNTR-K8-002620 Kubernetes API Server must disable basic authentication to protect information in transit. (Automated) | the benchmark gives no command |
| 1.65 | CNTR-K8-002630 Kubernetes API Server must disable token authentication to protect information in transit. (Automated) | the benchmark gives no command |
| 1.66 | CNTR-K8-002640 Kubernetes endpoints must use approved organizational certificate and key pair to protect information in transit. (Manual) | the benchmark gives no command |
| 1.67 | CNTR-K8-002700 Kubernetes must remove old components after updated versions have been installed. (Manual) | the benchmark gives no command |
| 1.68 | CNTR-K8-002720 Kubernetes must contain the latest updates as authorized by IAVMs, CTOs, DTMs, and STIGs. (Manual) | the benchmark gives no command |
| 1.85 | CNTR-K8-003280 Kubernetes API Server audit logs must be enabled. (Manual) | the benchmark gives no command |
| 1.86 | CNTR-K8-003290 The Kubernetes API Server must be set to audit log max size. (Automated) | the benchmark gives no command |
| 1.87 | CNTR-K8-003300 The Kubernetes API Server must be set to audit log maximum backup. (Automated) | the benchmark gives no command |
| 1.88 | CNTR-K8-003310 The Kubernetes API Server audit log retention must be set. (Automated) | the benchmark gives no command |
| 1.89 | CNTR-K8-003320 The Kubernetes API Server audit log path must be set. (Manual) | the benchmark gives no command |

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
