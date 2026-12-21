# CIS Docker Benchmark v1.8.0 (archived)

Working files for the CIS Docker Benchmark v1.8.0 (archived).

## Files

| File | What it is |
| --- | --- |
| `CIS_Docker_Benchmark_v1.8.0_ARCHIVE.xlsx` | All 118 recommendations with their audit and remediation details |
| `CIS_Docker_Benchmark_v1.8.0_ARCHIVE.json` | The same recommendations as JSON |
| `l1_docker_v1.sh` | Shell script: 6 ready to run, 45 to review first |
| `l2_docker_v1.sh` | Shell script: 0 ready to run, 20 to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| L1 | 87 |
| L2 | 31 |

## Requirements

- Run it on the computer where Docker is installed
- Bash and sudo rights

## Usage

Test on a virtual machine or take a backup first. Without `--apply` nothing is changed.

```bash
./l1_docker_v1.sh --show                 # list the settings and their commands
sudo ./l1_docker_v1.sh --apply           # run the ready settings
sudo ./l1_docker_v1.sh --apply --only ID # run one setting, also a review one
./l1_docker_v1.sh --check                 # audit: what passes and fails, nothing changed
sudo ./l1_docker_v1.sh --undo BACKUP --apply # undo a run from its backup folder
```

Each script holds only its own level, so for Level 2 run the Level 1 script as well.
`remediation.md` has the full steps, including those done in a console or a settings file.

`--apply` saves a copy of `/etc` first and prints the `--undo` command. `--check` tests the settings that have a check and lists the rest to check by hand. **Ready** settings run with `--apply`. **Review** settings need a decision or could lock you out, so they only run when you name them with `--only`.

## Review first (65)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.1.3 | Ensure auditing is configured for the Docker daemon (Automated) | it also needs file content or a setting that is not a command |
| 1.1.4 | Ensure auditing is configured for Docker files and directories - /run/containerd (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command |
| 1.1.5 | Ensure auditing is configured for Docker files and directories - /var/lib/docker (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command |
| 1.1.6 | Ensure auditing is configured for Docker files and directories - /etc/docker (Automated) | it also needs file content or a setting that is not a command; it comes with an example to adapt |
| 1.1.7 | Ensure auditing is configured for Docker files and directories - docker.service (Automated) | it also needs file content or a setting that is not a command; it comes with an example to adapt |
| 1.1.8 | Ensure auditing is configured for Docker files and directories - containerd.sock (Automated) | it also needs file content or a setting that is not a command; it comes with an example to adapt |
| 1.1.9 | Ensure auditing is configured for Docker files and directories - docker.sock (Automated) | it also needs file content or a setting that is not a command; it comes with an example to adapt |
| 1.1.10 | Ensure auditing is configured for Docker files and directories - /etc/default/docker (Automated) | it also needs file content or a setting that is not a command; it comes with an example to adapt |
| 1.1.11 | Ensure auditing is configured for Docker files and directories - /etc/docker/daemon.json (Automated) | it also needs file content or a setting that is not a command; it comes with an example to adapt |
| 1.1.12 | Ensure auditing is configured for Docker files and directories - /etc/containerd/config.toml (Automated) | it also needs file content or a setting that is not a command; it comes with an example to adapt |
| 1.1.13 | Ensure auditing is configured for Docker files and directories - /etc/sysconfig/docker (Automated) | it also needs file content or a setting that is not a command; it comes with an example to adapt |
| 1.1.14 | Ensure auditing is configured for Docker files and directories - /usr/bin/containerd (Automated) | it also needs file content or a setting that is not a command; it comes with an example to adapt |
| 1.1.15 | Ensure auditing is configured for Docker files and directories - /usr/bin/containerd-shim (Automated) | it also needs file content or a setting that is not a command; it comes with an example to adapt |
| 1.1.16 | Ensure auditing is configured for Docker files and directories - /usr/bin/containerd-shim-runc-v1 (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; it comes with an example to adapt |
| 1.1.17 | Ensure auditing is configured for Docker files and directories - /usr/bin/containerd-shim-runc-v2 (Automated) | it also needs file content or a setting that is not a command; it comes with an example to adapt |
| 1.1.18 | Ensure auditing is configured for Docker files and directories - /usr/bin/runc (Automated) | it also needs file content or a setting that is not a command; it comes with an example to adapt |
| 2.10 | Enable user namespace support (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command |
| 3.1 | Ensure that the docker.service file ownership is set to root:root (Automated) | it comes with an example to adapt |
| 3.2 | Ensure that docker.service file permissions are appropriately set (Automated) | it comes with an example to adapt |
| 3.3 | Ensure that docker.socket file ownership is set to root:root (Automated) | it comes with an example to adapt |
| 3.4 | Ensure that docker.socket file permissions are set to 644 or more restrictive (Automated) | it comes with an example to adapt |
| 3.7 | Ensure that registry certificate file ownership is set to root:root (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 3.8 | Ensure that registry certificate file permissions are set to 444 or more restrictively (Manual) | CIS marks it as Manual |
| 3.9 | Ensure that TLS CA certificate file ownership is set to root:root (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 3.10 | Ensure that TLS CA certificate file permissions are set to 444 or more restrictively (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 3.11 | Ensure that Docker server certificate file ownership is set to root:root (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 3.12 | Ensure that the Docker server certificate file permissions are set to 444 or more restrictively (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 3.13 | Ensure that the Docker server certificate key file ownership is set to root:root (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 3.14 | Ensure that the Docker server certificate key file permissions are set to 400 (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 3.17 | Ensure that the daemon.json file ownership is set to root:root (Manual) | CIS marks it as Manual |
| 3.18 | Ensure that daemon.json file permissions are set to 644 or more restrictive (Manual) | CIS marks it as Manual |
| 3.19 | Ensure that the /etc/default/docker file ownership is set to root:root (Manual) | CIS marks it as Manual |
| 3.20 | Ensure that the /etc/default/docker file permissions are set to 644 or more restrictively (Manual) | CIS marks it as Manual |
| 3.21 | Ensure that the /etc/sysconfig/docker file permissions are set to 644 or more restrictively (Manual) | CIS marks it as Manual |
| 3.22 | Ensure that the /etc/sysconfig/docker file ownership is set to root:root (Manual) | CIS marks it as Manual |
| 5.1 | Ensure swarm mode is not Enabled, if not needed (Manual) | CIS marks it as Manual |
| 5.2 | Ensure that, if applicable, an AppArmor Profile is enabled (Manual) | CIS marks it as Manual; a command was rejoined from several lines; it has alternatives or conditions; it comes with an example to adapt |
| 5.3 | Ensure that, if applicable, SELinux security options are set (Manual) | CIS marks it as Manual; a command was rejoined from several lines; it also needs file content or a setting that is not a command; it comes with an example to adapt |
| 5.4 | Ensure that Linux kernel capabilities are restricted within containers (Manual) | CIS marks it as Manual; a command was rejoined from several lines; part of it is file content or output, not a command; it has a placeholder to fill in; it has alternatives or conditions |
| 5.5 | Ensure that privileged containers are not used (Manual) | CIS marks it as Manual; it comes with an example to adapt |
| 5.7 | Ensure sshd is not run within containers (Manual) | CIS marks it as Manual; it has a placeholder to fill in; it has alternatives or conditions |
| 5.9 | Ensure that only needed ports are open on the container (Manual) | CIS marks it as Manual; a command was rejoined from several lines; it comes with an example to adapt |
| 5.11 | Ensure that the memory usage for containers is limited (Manual) | CIS marks it as Manual; a command was rejoined from several lines; it has a placeholder to fill in; it comes with an example to adapt |
| 5.12 | Ensure that CPU priority is set appropriately on containers (Manual) | CIS marks it as Manual; it comes with an example to adapt |
| 5.13 | Ensure that the container's root filesystem is mounted as read only (Manual) | CIS marks it as Manual; a command was rejoined from several lines; it has a placeholder to fill in |
| 5.14 | Ensure that incoming container traffic is bound to a specific host interface (Manual) | CIS marks it as Manual; it comes with an example to adapt |
| 5.15 | Ensure that the 'on-failure' container restart policy is set to '5' (Manual) | CIS marks it as Manual |
| 5.16 | Ensure that the host's process namespace is not shared (Manual) | CIS marks it as Manual; it comes with an example to adapt |
| 5.17 | Ensure that the host's IPC namespace is not shared (Manual) | CIS marks it as Manual |
| 5.18 | Ensure that host devices are not directly exposed to containers (Manual) | CIS marks it as Manual; a command was rejoined from several lines; it comes with an example to adapt |
| 5.19 | Ensure that the default ulimit is overwritten at runtime if needed (Manual) | CIS marks it as Manual; it has alternatives or conditions; it comes with an example to adapt |
| 5.20 | Ensure mount propagation mode is not set to shared (Manual) | CIS marks it as Manual; a command was rejoined from several lines; it has a placeholder to fill in; it comes with an example to adapt |
| 5.21 | Ensure that the host's UTS namespace is not shared (Manual) | CIS marks it as Manual; it comes with an example to adapt |
| 5.26 | Ensure that the container is restricted from acquiring additional privileges (Manual) | CIS marks it as Manual |
| 5.27 | Ensure that container health is checked at runtime (Manual) | CIS marks it as Manual; it comes with an example to adapt; a mistake can block sign-in or start-up |
| 5.29 | Ensure that the PIDs cgroup limit is used (Manual) | CIS marks it as Manual; it has a placeholder to fill in; it comes with an example to adapt |
| 5.31 | Ensure that the host's user namespaces are not shared (Manual) | CIS marks it as Manual; it comes with an example to adapt |
| 6.1 | Ensure that image sprawl is avoided (Manual) | CIS marks it as Manual; a command was rejoined from several lines; it has a placeholder to fill in; it has alternatives or conditions |
| 6.2 | Ensure that container sprawl is avoided (Manual) | CIS marks it as Manual |
| 7.1 | Ensure that the minimum number of manager nodes have been created in a swarm (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 7.5 | Ensure that swarm manager is run in auto-lock mode (Manual) | CIS marks it as Manual |
| 7.6 | Ensure that the swarm manager auto-lock key is rotated periodically (Manual) | CIS marks it as Manual |
| 7.7 | Ensure that node certificates are rotated as appropriate (Manual) | CIS marks it as Manual; it comes with an example to adapt |
| 7.8 | Ensure that CA certificates are rotated as appropriate (Manual) | CIS marks it as Manual |
| 7.9 | Ensure that management plane traffic is separated from data plane traffic (Manual) | CIS marks it as Manual; it comes with an example to adapt |

## Not in the scripts (47)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.1.1 | Ensure a separate partition for containers has been created (Manual) | the benchmark gives no command |
| 1.1.2 | Ensure only trusted users are allowed to control Docker daemon (Manual) | the benchmark gives no command |
| 1.2.1 | Ensure the container host has been Hardened (Manual) | the benchmark gives no command |
| 1.2.2 | Ensure that the version of Docker is up to date (Manual) | the benchmark gives no command |
| 2.1 | Run the Docker daemon as a non-root user, if possible (Manual) | the benchmark gives no command |
| 2.2 | Ensure network traffic is restricted between containers on the default bridge (Manual) | the benchmark gives no command |
| 2.3 | Ensure the logging level is set to 'info' (Manual) | the benchmark gives no command |
| 2.4 | Ensure Docker is allowed to make changes to iptables (Manual) | the benchmark gives no command |
| 2.5 | Ensure insecure registries are not used (Manual) | the benchmark gives no command |
| 2.6 | Ensure aufs storage driver is not used (Manual) | the benchmark gives no command |
| 2.7 | Ensure devicemapper storage driver is not used (Manual) | the benchmark gives no command |
| 2.8 | Ensure TLS authentication for Docker daemon is configured (Manual) | the benchmark gives no command |
| 2.9 | Ensure the default ulimit is configured appropriately (Manual) | the benchmark gives no command |
| 2.11 | Ensure the default cgroup usage has been confirmed (Manual) | the benchmark gives no command |
| 2.12 | Ensure base device size is not changed until needed (Manual) | the benchmark gives no command |
| 2.13 | Ensure that authorization for Docker client commands is enabled (Manual) | the benchmark gives no command |
| 2.14 | Ensure centralized and remote logging is configured (Manual) | the benchmark gives no command |
| 2.15 | Ensure containers are restricted from acquiring new privileges (Manual) | the benchmark gives no command |
| 2.16 | Ensure live restore is enabled (Manual) | the benchmark gives no command |
| 2.17 | Ensure Userland Proxy is Disabled (Manual) | the benchmark gives no command |
| 2.18 | Ensure that a daemon-wide custom seccomp profile is applied if appropriate (Manual) | the benchmark gives no command |
| 2.19 | Ensure that experimental features are not implemented in production (Manual) | the benchmark gives no command |
| 4.1 | Ensure that a user for the container has been created (Manual) | the benchmark gives no command |
| 4.2 | Ensure that containers use only trusted base images (Manual) | the benchmark gives no command |
| 4.3 | Ensure that unnecessary packages are not installed in the container (Manual) | the benchmark gives no command |
| 4.4 | Ensure images are scanned and rebuilt to include security patches (Manual) | the benchmark gives no command |
| 4.5 | Ensure Content trust for Docker is Enabled (Manual) | the benchmark gives no command |
| 4.6 | Ensure that HEALTHCHECK instructions have been added to container images (Manual) | the benchmark gives no command |
| 4.7 | Ensure update instructions are not used alone in Dockerfiles (Manual) | the benchmark gives no command |
| 4.8 | Ensure setuid and setgid permissions are removed (Manual) | the benchmark gives no command |
| 4.9 | Ensure that COPY is used instead of ADD in Dockerfiles (Manual) | the benchmark gives no command |
| 4.10 | Ensure secrets are not stored in Dockerfiles (Manual) | the benchmark gives no command |
| 4.11 | Ensure only verified packages are installed (Manual) | the benchmark gives no command |
| 4.12 | Ensure all signed artifacts are validated (Manual) | the benchmark gives no command |
| 5.6 | Ensure sensitive host system directories are not mounted on containers (Manual) | the benchmark gives no command |
| 5.8 | Ensure privileged ports are not mapped within containers (Manual) | the benchmark gives no command |
| 5.10 | Ensure that the host's network namespace is not shared (Manual) | the benchmark gives no command |
| 5.22 | Ensure the default seccomp profile is not Disabled (Manual) | the benchmark gives no command |
| 5.23 | Ensure that docker exec commands are not used with the privileged option (Manual) | the benchmark gives no command |
| 5.24 | Ensure that docker exec commands are not used with the user=root option (Manual) | the benchmark gives no command |
| 5.25 | Ensure that cgroup usage is confirmed (Manual) | the benchmark gives no command |
| 5.28 | Ensure that Docker commands always make use of the latest version of their image (Manual) | the benchmark gives no command |
| 5.30 | Ensure that Docker's default bridge "docker0" is not used (Manual) | the benchmark gives no command |
| 5.32 | Ensure that the Docker socket is not mounted inside any containers (Manual) | the benchmark gives no command |
| 7.2 | Ensure that swarm services are bound to a specific host interface (Manual) | the benchmark gives no command |
| 7.3 | Ensure that all Docker swarm overlay networks are encrypted (Manual) | the benchmark gives no command |
| 7.4 | Ensure that Docker's secret management commands are used for managing secrets in a swarm cluster (Manual) | the benchmark gives no command |

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
