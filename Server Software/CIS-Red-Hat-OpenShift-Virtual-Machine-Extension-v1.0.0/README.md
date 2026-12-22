# CIS Red Hat OpenShift Virtual Machine Extension Benchmark v1.0.0

Working files for the CIS Red Hat OpenShift Virtual Machine Extension Benchmark v1.0.0.

## Files

| File | What it is |
| --- | --- |
| `CIS_Red_Hat_OpenShift_Virtual_Machine_Extension_Benchmark_v1.0.0.xlsx` | All 26 recommendations with their audit and remediation details |
| `CIS_Red_Hat_OpenShift_Virtual_Machine_Extension_Benchmark_v1.0.0.json` | The same recommendations as JSON |
| `l1_red_hat_openshift_virtual_machine_extension_v1.sh` | Shell script: 0 ready to run, 13 to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| L1 | 24 |
| L2 | 2 |

## Requirements

- Run it on the computer where Redhat OpenShift Virtual Machine Extension is installed
- Bash and sudo rights

## Usage

Test on a virtual machine or take a backup first. Without `--apply` nothing is changed.

```bash
./l1_red_hat_openshift_virtual_machine_extension_v1.sh --show                 # list the settings and their commands
sudo ./l1_red_hat_openshift_virtual_machine_extension_v1.sh --apply           # run the ready settings
sudo ./l1_red_hat_openshift_virtual_machine_extension_v1.sh --apply --only ID # run one setting, also a review one
./l1_red_hat_openshift_virtual_machine_extension_v1.sh --check                 # audit: what passes and fails, nothing changed
sudo ./l1_red_hat_openshift_virtual_machine_extension_v1.sh --undo BACKUP --apply # undo a run from its backup folder
```

Each script holds only its own level, so for Level 2 run the Level 1 script as well.
`remediation.md` has the full steps, including those done in a console or a settings file.

`--apply` saves a copy of `/etc` first and prints the `--undo` command. `--check` tests the settings that have a check and lists the rest to check by hand. **Ready** settings run with `--apply`. **Review** settings need a decision or could lock you out, so they only run when you name them with `--only`.

## Review first (13)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.1 | Restrict GPU and USB pass through to approved devices (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it also needs file content or a setting that is not a command |
| 1.2 | Enable nonRoot feature gate in OCPvirt prior to 4.18 (Automated) | part of it is file content or output, not a command |
| 1.3 | Disable persistentReservations feature gate (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines |
| 1.4 | Disable downwardMetrics feature gate (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines |
| 1.5 | Enforce the use of trusted registries using TLS (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines |
| 1.6 | Restrict patching operations in the annotations for Hyperconverged (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; a file has to be edited; it comes with an example to adapt |
| 1.8 | Ensure kubevirt seccomp profile file permission is set to 700 or more restrictive (Automated) | it has a placeholder to fill in |
| 1.9 | Ensure kubevirt cache directory permission is set to 755 or more restrictive (Automated) | it has a placeholder to fill in |
| 1.10 | Restrict namespace administrator access to migration tools (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in |
| 2.1 | Restrict pass through of GPUs and Host devices to the Virtual Machine (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in |
| 2.2 | Disable overcommitting guest memory (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in |
| 3.2 | Disable Shareable disks (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in |
| 3.3 | Ensure errorPolicy is not set to ignore (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in |

## Not in the scripts (13)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.7 | Ensure KSM is disabled (Automated) | the benchmark gives no command |
| 1.11 | Restrict exec access to the pods (Manual) | the benchmark gives no command |
| 1.12 | Restrict VNC access to cluster workloads (Manual) | the benchmark gives no command |
| 1.13 | Restrict access to create and modify the Virtual Machine Cluster Instance and Preference Types (Manual) | the benchmark gives no command |
| 1.14 | Restrict update access to the CDI CR (Manual) | the benchmark gives no command |
| 3.1 | Restrict access to cross datavolumes cloning (Manual) | the benchmark gives no command |
| 4.1 | Use dedicated VLANs to segment network traffic (Automated) | the benchmark gives no command |
| 4.2 | Enable MAC spoof filtering (Automated) | the benchmark gives no command |
| 4.3 | Use multi-network policies (Manual) | the benchmark gives no command |
| 5.1 | Disable Intel Trusted Execution Technology (TXT) (Manual) | the benchmark gives no command |
| 6.1 | Disable nested virtualization (Manual) | the benchmark gives no command |
| 6.2 | Enable vCPU metrics (Manual) | the benchmark gives no command |
| 6.3 | Ensure all CPU vulnerabilities are mitigated (Manual) | the benchmark gives no command |

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
