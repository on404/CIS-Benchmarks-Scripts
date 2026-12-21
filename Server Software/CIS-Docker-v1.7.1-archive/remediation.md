# Remediation steps - CIS Docker Benchmark v1.7.1 (archived)

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1.1 Ensure a separate partition for containers has been created (Manual)

Level: L1

For new installations, you should create a separate partition for the /var/lib/docker
mount point. For systems which have already been installed, you should use the Logical
Volume Manager (LVM) within Linux to create a new partition.

## 1.1.2 Ensure only trusted users are allowed to control Docker daemon (Manual)

Level: L1

You should remove any untrusted users from the docker group. Additionally, you
should not create a mapping of sensitive directories from the host to container volumes.

## 1.1.3 Ensure auditing is configured for the Docker daemon (Automated)

Level: L1

You should add rules for the Docker daemon.
For example:
Add the line below to the /etc/audit/rules.d/audit.rules file:

```text
-w /usr/bin/dockerd -k docker
```

Then, restart the audit daemon using the following command

```text
systemctl restart auditd
```

## 1.1.4 Ensure auditing is configured for Docker files and directories - /run/containerd (Manual)

Level: L1

You should add a rule for the /run/containerd directory.
For example,
Add the line as below to the /etc/audit/rules.d/audit.rules file:

```text
-a exit,always -F path=/run/containerd -F perm=war -k docker
```

Then, restart the audit daemon using the following command

```text
systemctl restart auditd
```

## 1.1.5 Ensure auditing is configured for Docker files and directories - /var/lib/docker (Manual)

Level: L1

You should add a rule for the /var/lib/docker directory.
Adding exclusions for /var/lib/docker/overlay2 & /var/lib/docker/volumes reduces the
audit messages to a more manageable level.
For example,
Add the line as below to the /etc/audit/rules.d/audit.rules file:

```text
-a exit,always -F path=/var/lib/docker -F perm=war -k docker
-a exit,never -F dir=/var/lib/docker/volumes
-a exit,never -F dir=/var/lib/docker/overlay2
```

or for systems with namespace-remapping enabled

```text
-a exit,always -F path=/var/lib/docker -F perm=war -k docker
-a exit,never -F dir=/var/lib/docker/165536.165536/volumes
-a exit,never -F dir=/var/lib/docker/165536.165536/overlay2
```

Then, restart the audit daemon using the following command
General

```text
systemctl restart auditd
```

## 1.1.6 Ensure auditing is configured for Docker files and directories - /etc/docker (Automated)

Level: L1

You should add a rule for the /etc/docker directory.
For example:
Add the line below to the /etc/audit/rules.d/audit.rules file:

```text
-w /etc/docker -k docker
```

Then restart the audit daemon. For example:

```text
systemctl restart auditd
```

## 1.1.7 Ensure auditing is configured for Docker files and directories - docker.service (Automated)

Level: L2

If the file exists, a rule for it should be added.
For example:
Add the line as below in /etc/audit/rules.d/audit.rules file:

```text
-w /usr/lib/systemd/system/docker.service -k docker
```

Then restart the audit daemon.
For example:
General

```text
systemctl restart auditd
```

## 1.1.8 Ensure auditing is configured for Docker files and directories - containerd.sock (Automated)

Level: L2

If the file exists, you should add a rule for it.
For example:
Add the line below to the /etc/audit/rules.d/audit.rules file:

```text
-w /run/containerd/containerd.sock -k docker
```

Then restart the audit daemon.
For example:
General

```text
systemctl restart auditd
```

## 1.1.9 Ensure auditing is configured for Docker files and directories - docker.sock (Automated)

Level: L2

If the file exists, you should add a rule for it.
For example:
Add the line below to the /etc/audit/rules.d/audit.rules file:

```text
-w /var/run/docker.sock -k docker
```

Then restart the audit daemon.
For example:
General

```text
systemctl restart auditd
```

## 1.1.10 Ensure auditing is configured for Docker files and directories - /etc/default/docker (Automated)

Level: L2

You should add a rule for the /etc/default/docker file.
For example:
Add the line below to the /etc/audit/audit.rules file:

```text
-w /etc/default/docker -k docker
```

Then restart the audit daemon.
For example:
General

```text
systemctl restart auditd
```

## 1.1.11 Ensure auditing is configured for Docker files and directories - /etc/docker/daemon.json (Automated)

Level: L2

You should add a rule for the /etc/docker/daemon.json file.
For example:
Add the line below to the /etc/audit/audit.rules file:

```text
-w /etc/docker/daemon.json -k docker
```

Then restart the audit daemon.
For example:
General

```text
systemctl restart auditd
```

## 1.1.12 Ensure auditing is configured for Docker files and directories - /etc/containerd/config.toml (Automated)

Level: L2

You should add a rule for /etc/containerd/config.toml file.
For example:
Add the line below to the /etc/audit/audit.rules file:

```text
-w /etc/containerd/config.toml -k docker
```

Then restart the audit daemon.
For example:
General

```text
systemctl restart auditd
```

## 1.1.13 Ensure auditing is configured for Docker files and directories - /etc/sysconfig/docker (Automated)

Level: L2

You should add a rule for /etc/sysconfig/docker file.
For example:
Add the line below to the /etc/audit/audit.rules file:

```text
-w /etc/sysconfig/docker -k docker
```

Then restart the audit daemon.
For example:
General

```text
systemctl restart auditd
```

## 1.1.14 Ensure auditing is configured for Docker files and directories - /usr/bin/containerd (Automated)

Level: L2

You should add a rule for the /usr/bin/containerd file.
For example:
Add the line below to the /etc/audit/audit.rules file:

```text
-w /usr/bin/containerd -k docker
```

Then restart the audit daemon.
For example:
General

```text
systemctl restart auditd
```

## 1.1.15 Ensure auditing is configured for Docker files and directories - /usr/bin/containerd-shim (Automated)

Level: L2

You should add a rule for the /usr/bin/containerd-shim file.
For example:
Add the line below to the /etc/audit/rules.d/audit.rules file:

```text
-w /usr/bin/containerd-shim -k docker
```

Then restart the audit daemon.
For example:
General

```text
systemctl restart auditd
```

## 1.1.16 Ensure auditing is configured for Docker files and directories - /usr/bin/containerd-shim-runc-v1 (Manual)

Level: L2

You should add a rule for the /usr/bin/containerd-shim-runc-v1 file.
For example:
Add the line below to the /etc/audit/audit.rules file:

```text
-w /usr/bin/containerd-shim-runc-v1 -k docker
```

Then restart the audit daemon.
For example:
General

```text
systemctl restart auditd
```

## 1.1.17 Ensure auditing is configured for Docker files and directories - /usr/bin/containerd-shim-runc-v2 (Automated)

Level: L2

You should add a rule for the /usr/bin/containerd-shim-runc-v2 file.
For example:
Add the line below to the /etc/audit/audit.rules file:

```text
-w /usr/bin/containerd-shim-runc-v2 -k docker
```

Then restart the audit daemon.
For example:
General

```text
systemctl restart auditd
```

## 1.1.18 Ensure auditing is configured for Docker files and directories - /usr/bin/runc (Automated)

Level: L2

You should add a rule for /usr/bin/runc file.
For example:
Add the line below to the /etc/audit/audit.rules file:

```text
-w /usr/bin/runc -k docker
```

Then restart the audit daemon.
For example:

```text
systemctl restart auditd
```

## 1.2.1 Ensure the container host has been Hardened (Manual)

Level: L1

You may consider various CIS Security Benchmarks for your container host. If you have
other security guidelines or regulatory requirements to adhere to, please follow them as
suitable in your environment.

## 1.2.2 Ensure that the version of Docker is up to date (Manual)

Level: L1

You should monitor versions of Docker releases and make sure your software is
updated as required.

## 2.1 Run the Docker daemon as a non-root user, if possible (Manual)

Level: L1

Follow the current Docker documentation on how to install the Docker daemon as a
non-root user.

## 2.2 Ensure network traffic is restricted between containers on the default bridge (Manual)

Level: L1

Edit the Docker daemon configuration file to ensure that icc is disabled. It should include
the following setting

```text
"icc": false
```

Alernatively, run the docker daemon directly and pass --icc=false as an argument.
For Example,
General

```text
dockerd --icc=false
```

Alternatively, you can follow the Docker documentation and create a custom network
and only join containers that need to communicate to that custom network. The --icc
parameter only applies to the default docker bridge, if custom networks are used then
the approach of segmenting networks should be adopted instead.
In order for this control to be fully effective, all containers connected to the docker0
bridge should drop the NET_RAW capability, otherwise a compromised container could
use raw ethernet packets to communicate with other containers despite this restriction.

## 2.3 Ensure the logging level is set to 'info' (Manual)

Level: L1

Ensure that the Docker daemon configuration file has the following configuration
included

```text
"log-level": "info"
```

Alternatively, run the Docker daemon as below:

```text
dockerd --log-level="info"
```

## 2.4 Ensure Docker is allowed to make changes to iptables (Manual)

Level: L1

Do not run the Docker daemon with --iptables=false parameter. For example, do
not start the Docker daemon as below:
General

```text
dockerd --iptables=false
```

## 2.5 Ensure insecure registries are not used (Manual)

Level: L1

You should ensure that no insecure registries are in use.

## 2.6 Ensure aufs storage driver is not used (Manual)

Level: L1

Do not explicitly use aufs as storage driver.
For example, do not start Docker daemon as below:

```text
dockerd --storage-driver aufs
```

## 2.7 Ensure TLS authentication for Docker daemon is configured (Manual)

Level: L1

Follow the steps mentioned in the Docker documentation or other references.
General

## 2.8 Ensure the default ulimit is configured appropriately (Manual)

Level: L1

Run Docker in daemon mode and pass --default-ulimit as argument with
respective ulimits as appropriate in your environment and in line with your security
policy.
For Example,

```text
dockerd --default-ulimit nproc=1024:2048 --default-ulimit nofile=100:200
```

## 2.9 Enable user namespace support (Manual)

Level: L2

Please consult the Docker documentation for various ways in which this can be
configured depending upon your requirements. Your steps might also vary based on
platform - For example, on Red Hat, sub-UIDs and sub-GIDs mapping creation do not
work automatically. You might have to create your own mapping.
The high-level steps are as below:
Step 1: Ensure that the files /etc/subuid and /etc/subgid exist.

```text
touch /etc/subuid /etc/subgid
```

Step 2: Start the docker daemon with --userns-remap flag

```text
dockerd --userns-remap=default
```

## 2.10 Ensure the default cgroup usage has been confirmed (Manual)

Level: L2

The default setting is in line with good security practice and can be left in situ. If you
wish to specifically set a non-default cgroup, pass the --cgroup-parent parameter to
the Docker daemon when starting it.
For example,
General

```text
dockerd --cgroup-parent=/foobar
```

## 2.11 Ensure base device size is not changed until needed (Manual)

Level: L2

Do not set --storage-opt dm.basesize until needed.

## 2.12 Ensure that authorization for Docker client commands is enabled (Manual)

Level: L2

Step 1: Install/Create an authorization plugin.
Step 2: Configure the authorization policy as desired.
Step 3: Start the docker daemon as below:
General

```text
dockerd --authorization-plugin=<PLUGIN_ID>
```

## 2.13 Ensure centralized and remote logging is configured (Manual)

Level: L2

Step 1: Set up the desired log driver following its documentation.
Step 2: Start the docker daemon using that logging driver.
For example:

```text
dockerd --log-driver=syslog --log-opt syslog-address=tcp://192.xxx.xxx.xxx
```

## 2.14 Ensure containers are restricted from acquiring new privileges (Manual)

Level: L1

You should run the Docker daemon as below:

```text
dockerd --no-new-privileges
```

## 2.15 Ensure live restore is enabled (Manual)

Level: L1

Run Docker in daemon mode and pass --live-restore to it as an argument.
For Example,

```text
dockerd --live-restore
```

## 2.16 Ensure Userland Proxy is Disabled (Manual)

Level: L1

You should run the Docker daemon as below:

```text
dockerd --userland-proxy=false
```

## 2.17 Ensure that a daemon-wide custom seccomp profile is applied if appropriate (Manual)

Level: L2

By default, Docker's default seccomp profile is applied. If this is adequate for your
environment, no action is necessary. Alternatively, if you choose to apply your own
seccomp profile, use the --seccomp-profile flag at daemon start or put it in the
daemon runtime parameters file.
General

```text
dockerd --seccomp-profile </path/to/seccomp/profile>
```

## 2.18 Ensure that experimental features are not implemented in production (Manual)

Level: L1

You should not pass --experimental as a runtime parameter to the Docker daemon
on production systems.

## 3.1 Ensure that the docker.service file ownership is set to root:root (Automated)

Level: L1

Step 1: Find out the file location:

```text
systemctl show -p FragmentPath docker.service
```

Step 2: If the file does not exist, this recommendation is not applicable. If the file does
exist, you should execute the command below, including the correct file path, in order to
set the ownership and group ownership for the file to root.
For example,
General

```text
chown root:root /usr/lib/systemd/system/docker.service
```

## 3.2 Ensure that docker.service file permissions are appropriately set (Automated)

Level: L1

Step 1: Find out the file location:

```text
systemctl show -p FragmentPath docker.service
```

Step 2: If the file does not exist, this recommendation is not applicable. If the file exists,
execute the command below including the correct file path to set the file permissions to
644.
For example,

```text
chmod 644 /usr/lib/systemd/system/docker.service
```

## 3.3 Ensure that docker.socket file ownership is set to root:root (Automated)

Level: L1

Step 1: Find out the file location:

```text
systemctl show -p FragmentPath docker.socket
```

Step 2: If the file does not exist, this recommendation is not applicable. If the file exists,
execute the command below, including the correct file path to set the ownership and
group ownership for the file to root.
For example,
General

```text
chown root:root /usr/lib/systemd/system/docker.socket
```

## 3.4 Ensure that docker.socket file permissions are set to 644 or more restrictive (Automated)

Level: L1

Step 1: Find out the file location:

```text
systemctl show -p FragmentPath docker.socket
```

Step 2: If the file does not exist, this recommendation is not applicable. If the file does
exist, you should execute the command below, including the correct file path to set the
file permissions to 644.
For example,
General

```text
chmod 644 /usr/lib/systemd/system/docker.socket
```

## 3.5 Ensure that the /etc/docker directory ownership is set to root:root (Automated)

Level: L1

To resolve this issue you should run the following command:

```text
chown root:root /etc/docker
```

This sets the ownership and group ownership for the directory to root.

## 3.6 Ensure that /etc/docker directory permissions are set to 755 or more restrictively (Automated)

Level: L1

You should run the following command:

```text
chmod 755 /etc/docker
```

This sets the permissions for the directory to 755.

## 3.7 Ensure that registry certificate file ownership is set to root:root (Manual)

Level: L1

The following command could be executed:

```text
chown root:root /etc/docker/certs.d/<registry-name>/*
```

This would set the individual ownership and group ownership for the registry certificate
files to root.

## 3.8 Ensure that registry certificate file permissions are set to 444 or more restrictively (Manual)

Level: L1

You should execute the following command:

```text
find /etc/docker/certs.d/ -type f -exec chmod 0444 {} \;
```

This would set the permissions for the registry certificate files to 444.

## 3.9 Ensure that TLS CA certificate file ownership is set to root:root (Manual)

Level: L1

You should execute the following command:

```text
chown root:root <path to TLS CA certificate file>
```

This sets the individual ownership and group ownership for the TLS CA certificate file to
root.

## 3.10 Ensure that TLS CA certificate file permissions are set to 444 or more restrictively (Manual)

Level: L1

You should execute the following command:

```text
chmod 444 <path to TLS CA certificate file>
```

This sets the file permissions on the TLS CA file to 444.

## 3.11 Ensure that Docker server certificate file ownership is set to root:root (Manual)

Level: L1

You should run the following command:

```text
chown root:root <path to Docker server certificate file>
```

This sets the individual ownership and the group ownership for the Docker server
certificate file to root.

## 3.12 Ensure that the Docker server certificate file permissions are set to 444 or more restrictively (Manual)

Level: L1

You should execute the command below:

```text
chmod 444 <path to Docker server certificate file>
```

This sets the file permissions of the Docker server certificate file to 444.

## 3.13 Ensure that the Docker server certificate key file ownership is set to root:root (Manual)

Level: L1

You should execute the following command:

```text
chown root:root <path to Docker server certificate key file>
```

This sets the individual ownership and group ownership for the Docker server certificate
key file to root.

## 3.14 Ensure that the Docker server certificate key file permissions are set to 400 (Manual)

Level: L1

You should execute the following command:

```text
chmod 400 <path to Docker server certificate key file>
```

This sets the Docker server certificate key file permissions to 400.

## 3.15 Ensure that the Docker socket file ownership is set to root:docker (Automated)

Level: L1

You should execute the following command:
General

```text
chown root:docker /var/run/docker.sock
```

This sets the ownership to root and group ownership to docker for the default Docker
socket file.

## 3.16 Ensure that the Docker socket file permissions are set to 660 or more restrictively (Automated)

Level: L1

You should execute the command below.

```text
chmod 660 /var/run/docker.sock
```

This sets the file permissions of the Docker socket file to 660.

## 3.17 Ensure that the daemon.json file ownership is set to root:root (Manual)

Level: L2

If the daemon.json file is present, you should execute the command below:

```text
chown root:root /etc/docker/daemon.json
```

This sets the ownership and group ownership for the file to root.

## 3.18 Ensure that daemon.json file permissions are set to 644 or more restrictive (Manual)

Level: L2

If the file is present, you should execute the command below:

```text
chmod 644 /etc/docker/daemon.json
```

This sets the file permissions for this file to 644.

## 3.19 Ensure that the /etc/default/docker file ownership is set to root:root (Manual)

Level: L2

You should execute the following command

```text
chown root:root /etc/default/docker
```

This sets the ownership and group ownership of the file to root.

## 3.20 Ensure that the /etc/default/docker file permissions are set to 644 or more restrictively (Manual)

Level: L2

You should execute the following command:

```text
chmod 644 /etc/default/docker
```

This sets the file permissions for this file to 644.

## 3.21 Ensure that the /etc/sysconfig/docker file permissions are set to 644 or more restrictively (Manual)

Level: L2

You should execute the following command:

```text
chmod 644 /etc/sysconfig/docker
```

This sets the file permissions for this file to 644.

## 3.22 Ensure that the /etc/sysconfig/docker file ownership is set to root:root (Manual)

Level: L2

You should execute the following command:

```text
chown root:root /etc/sysconfig/docker
```

This sets the ownership and group ownership for the file to root.

## 3.23 Ensure that the Containerd socket file ownership is set to root:root (Automated)

Level: L1

You should execute the following command:

```text
chown root:root /run/containerd/containerd.sock
```

This sets the ownership to root and group ownership to root for the default Containerd
socket file.

## 3.24 Ensure that the Containerd socket file permissions are set to 660 or more restrictively (Automated)

Level: L1

You should execute the command below.

```text
chmod 660 /run/containerd/containerd.sock
```

This sets the file permissions of the Containerd socket file to 660.

## 4.1 Ensure that a user for the container has been created (Manual)

Level: L1

You should ensure that the Dockerfile for each container image contains the information
below:

```text
USER <username or ID>
```

In this case, the user name or ID refers to the user that was found in the container base
image. If there is no specific user created in the container base image, then make use
of the useradd command to add a specific user before the USER instruction in the
Dockerfile.
For example, add the below lines in the Dockerfile to create a user in the container:
General

```text
RUN useradd -d /home/username -m -s /bin/bash username
USER username
```

Note: If there are users in the image that are not needed, you should consider deleting
them. After deleting those users, commit the image and then generate new instances of
the containers.
Alternatively, if it is not possible to set the USER directive in the Dockerfile, a script
running as part of the CMD or ENTRYPOINT sections of the Dockerfile should be used to
ensure that the container process switches to a non-root user.

## 4.2 Ensure that containers use only trusted base images (Manual)

Level: L1

The following procedures are useful for establishing trust for a specific image.
• Configure and use Docker Content trust.
• View the history of each Docker image to evaluate its risk, dependent on the
sensitivity of the application you wish to deploy using it.
• Scan Docker images for vulnerabilities at regular intervals.

## 4.3 Ensure that unnecessary packages are not installed in the container (Manual)

Level: L1

You should not install anything within the container that is not required.
You should consider using a minimal base image rather than the standard Centos,
Debian, or Red Hat images if you can. Some of the options available include BusyBox
and Alpine.
Not only can this trim your image size considerably, but there would also be fewer
pieces of software which could contain vectors for attack.

## 4.4 Ensure images are scanned and rebuilt to include security patches (Manual)

Level: L1

Images should be re-built ensuring that the latest version of the base images are used,
to keep the operating system patch level at an appropriate level. Once the images have
been re-built, containers should be re-started making use of the updated images.
General

## 4.5 Ensure Content trust for Docker is Enabled (Manual)

Level: L2

To enable content trust in a bash shell, you should enter the following command:

```text
export DOCKER_CONTENT_TRUST=1
```

Alternatively, you could set this environment variable in your profile file so that content
trust in enabled on every login.

## 4.6 Ensure that HEALTHCHECK instructions have been added to container images (Manual)

Level: L1

You should follow the Docker documentation and rebuild your container images to
include the HEALTHCHECK instruction.

## 4.7 Ensure update instructions are not used alone in Dockerfiles (Manual)

Level: L1

You should use update instructions together with install instructions and version pinning
for packages while installing them. This will prevent caching and force the extraction of
the required versions.
Alternatively, you could use the --no-cache flag during the docker build process to
avoid using cached layers.

## 4.8 Ensure setuid and setgid permissions are removed (Manual)

Level: L2

You should allow setuid and setgid permissions only on executables which require
them. You could remove these permissions at build time by adding the following
command in your Dockerfile, preferably towards the end of the Dockerfile:

```text
RUN find / -perm /6000 -type f -exec chmod a-s {} \; || true
```

## 4.9 Ensure that COPY is used instead of ADD in Dockerfiles (Manual)

Level: L1

You should use COPY rather than ADD instructions in Dockerfiles.

## 4.10 Ensure secrets are not stored in Dockerfiles (Manual)

Level: L1

Do not store any kind of secrets within Dockerfiles. Where secrets are required during
the build process, make use of a secrets management tool, such as the buildkit builder
included with Docker.

## 4.11 Ensure only verified packages are installed (Manual)

Level: L2

You should use a secure package distribution mechanism of your choice to ensure the
authenticity of software packages.

## 4.12 Ensure all signed artifacts are validated (Manual)

Level: L1

Validate every artifact with its signature. It is recommended to do so automatically.

## 5.1 Ensure swarm mode is not Enabled, if not needed (Manual)

Level: L1

If swarm mode has been enabled on a system in error, you should run the command
below:

```text
docker swarm leave
```

## 5.2 Ensure that, if applicable, an AppArmor Profile is enabled (Manual)

Level: L1

If AppArmor is applicable for your Linux OS, you should enable it.
1. Verify AppArmor is installed.
2. Create or import a AppArmor profile for Docker containers.
3. Enable enforcement of the policy.
4. Start your Docker container using the customized AppArmor profile. For
example:

```text
docker run --interactive --tty --security-opt="apparmor:PROFILENAME" ubuntu /bin/bash
```

Alternatively, Docker's default AppArmor policy can be used.
General

## 5.3 Ensure that, if applicable, SELinux security options are set (Manual)

Level: L2

If SELinux is applicable for your Linux OS, you should use it.
1. Set the SELinux State.
2. Set the SELinux Policy.
3. Create or import a SELinux policy template for Docker containers.
4. Start Docker in daemon mode with SELinux enabled. For example:

```text
docker daemon --selinux-enabled
```

or by adding the following to the daemon.json configuration file:
General

```text
{
  "selinux-enabled": true
}
```

5. Start your Docker container using the security options. For example,

```text
docker run --interactive --tty --security-opt label=level:TopSecret centos /bin/bash
```

## 5.4 Ensure that Linux kernel capabilities are restricted within containers (Manual)

Level: L1

You should execute the command below to add required capabilities:

```text
docker run --cap-add={"Capability 1","Capability 2"} <Run arguments> <Container Image Name or ID> <Command>
```

You should execute the command below to remove unneeded capabilities:

```text
docker run --cap-drop={"Capability 1","Capability 2"} <Run arguments> <Container Image Name or ID> <Command>
```

Alternatively, you could remove all the currently configured capabilities and then restore
only the ones you specifically use:
General

```text
docker run --cap-drop=all --cap-add={"Capability 1","Capability 2"} <Run
arguments> <Container Image Name or ID> <Command>
```

Note that some settings also can be configured using the --sysctl option, reducing the
need for container capabilities even further. This includes unprivileged ICMP echo
sockets without NET_RAW and allow opening any port less than 1024 without
NET_BIND_SERVICE.
Adding and removing capabilities are also possible when the docker service
command is used:

```text
docker service create --cap-drop=all --cap-add={"Capability 1","Capability 2"} <Run arguments> <Container Image Name or ID> <Command>
```

## 5.5 Ensure that privileged containers are not used (Manual)

Level: L1

You should not run containers with the --privileged flag.
For example, do not start a container using the command below:

```text
docker run --interactive --tty --privileged centos /bin/bash
```

## 5.6 Ensure sensitive host system directories are not mounted on containers (Manual)

Level: L1

You should not mount directories which are security sensitive on the host within
containers, especially in read-write mode.

## 5.7 Ensure sshd is not run within containers (Manual)

Level: L1

Uninstall the SSH daemon from the container and use and use docker exec to enter a
container on the remote host.

```text
docker exec --interactive --tty <CONTAINER ID> sh
```

OR
General

```text
docker attach <CONTAINER ID>
```

## 5.8 Ensure privileged ports are not mapped within containers (Manual)

Level: L1

You should not map container ports to privileged host ports when starting a container.
You should also, ensure that there is no such container to host privileged port mapping
declarations in the Dockerfile.

## 5.9 Ensure that only needed ports are open on the container (Manual)

Level: L1

You should ensure that the Dockerfile for each container image only exposes needed
ports. You can also completely ignore the list of ports defined in the Dockerfile by NOT
using -P (UPPERCASE) or the --publish-all flag when starting the container.
Instead, use the -p (lowercase) or --publish flag to explicitly define the ports that you
need for a particular container instance.
For example:
General

```text
docker run --interactive --tty --publish 5000 --publish 5001 --publish 5002 centos /bin/bash
```

## 5.10 Ensure that the host's network namespace is not shared (Manual)

Level: L1

You should not pass the --net=host option when starting any container.

## 5.11 Ensure that the memory usage for containers is limited (Manual)

Level: L1

You should run the container with only as much memory as it requires by using the --
memory argument.
For example, you could run a container using the command below:

```text
docker run -d --memory 256m centos sleep 1000
```

In the example above, the container is started with a memory limit of 256 MB.
Verify the memory settings by using the command below:
General

```text
docker inspect --format='{{ .Id }}: Memory={{.HostConfig.Memory}} KernelMemory={{.HostConfig.KernelMemory}} Swap={{.HostConfig.MemorySwap}}' <CONTAINER ID>
```

## 5.12 Ensure that CPU priority is set appropriately on containers (Manual)

Level: L1

You should manage the CPU runtime between your containers dependent on their
priority within your organization. To do so start the container using the --cpu-shares
argument.
For example, you could run a container as below:
General

```text
docker run -d --cpu-shares 512 centos sleep 1000
```

In the example above, the container is started with CPU shares of 50% of what other
containers use. So if the other container has CPU shares of 80%, this container will
have CPU shares of 40%.
Every new container will have 1024 shares of CPU by default. However, this value is
shown as 0 if you run the command mentioned in the audit section.
If you set one container’s CPU shares to 512 it will receive half of the CPU time
compared to the other containers. So if you take 1024 as 100% you can then derive the
number that you should set for respective CPU shares. For example, use 512 if you
want to set it to 50% and 256 if you want to set it 25%.
You can also view the current CPU shares in the file
/sys/fs/cgroup/cpu/docker/\<CONTAINER ID\>/cpu.shares.

## 5.13 Ensure that the container's root filesystem is mounted as read only (Manual)

Level: L1

You should add a --read-only flag at a container's runtime to enforce the container's
root filesystem being mounted as read only.
General

```text
docker run <Run arguments> --read-only <Container Image Name or ID> <Command>
```

Enabling the --read-only option at a container's runtime should be used by
administrators to force a container's executable processes to only write container data
to explicit storage locations during its lifetime.
Examples of explicit storage locations during a container's runtime include, but are not
limited to:
1. Using the --tmpfs option to mount a temporary file system for non-persistent
data writes.

```text
docker run --interactive --tty --read-only --tmpfs "/run" --tmpfs "/tmp" centos /bin/bash
```

2. Enabling Docker rw mounts at a container's runtime to persist container data
directly on the Docker host filesystem.

```text
docker run --interactive --tty --read-only -v /opt/app/data:/run/app/data:rw centos /bin/bash
```

3. Utilizing the Docker shared-storage volume plugin for Docker data volume to
persist container data.

```text
docker volume create -d convoy --opt o=size=20GB my-named-volume
docker run --interactive --tty --read-only -v my-named-volume:/run/app/data centos /bin/bash
```

3. Transmitting container data outside of the Docker controlled area during the
container's runtime for container data in order to ensure that it is persistent.
Examples include hosted databases, network file shares and APIs.

## 5.14 Ensure that incoming container traffic is bound to a specific host interface (Manual)

Level: L1

You should bind the container port to a specific host interface on the desired host port.
For example,
General

```text
docker run --detach --publish 10.2.3.4:49153:80 nginx
```

In the example above, the container port 80 is bound to the host port on 49153 and
would accept incoming connection only from the 10.2.3.4 external interface.

## 5.15 Ensure that the 'on-failure' container restart policy is set to '5' (Manual)

Level: L1

If you wish a container to be automatically restarted, a sample command is as below:
General

```text
docker run --detach --restart=on-failure:5 nginx
```

## 5.16 Ensure that the host's process namespace is not shared (Manual)

Level: L1

You should not start a container with the --pid=host argument.
For example, do not start a container with the command below:

```text
docker run --interactive --tty --pid=host centos /bin/bash
```

## 5.17 Ensure that the host's IPC namespace is not shared (Manual)

Level: L1

You should not start a container with the --ipc=host argument. For example, do not
start a container as below:
General

```text
docker run --interactive --tty --ipc=host centos /bin/bash
```

## 5.18 Ensure that host devices are not directly exposed to containers (Manual)

Level: L1

You should not directly expose host devices to containers. If you do need to expose
host devices to containers, you should use granular permissions as appropriate to your
organization:
For example, do not start a container using the command below:

```text
docker run --interactive --tty --device=/dev/tty0:/dev/tty0:rwm --device=/dev/temp_sda:/dev/temp_sda:rwm centos bash
```

You should only share the host device using appropriate permissions:

```text
docker run --interactive --tty --device=/dev/tty0:/dev/tty0:rw --device=/dev/temp_sda:/dev/temp_sda:r centos bash
```

## 5.19 Ensure that the default ulimit is overwritten at runtime if needed (Manual)

Level: L1

You should only override the default ulimit settings if needed in a specific case.
For example, to override default ulimit settings start a container as below:

```text
docker run -ti -d --ulimit nofile=1024:1024 centos sleep 1000
```

## 5.20 Ensure mount propagation mode is not set to shared (Manual)

Level: L1

Do not mount volumes in shared mode propagation.
For example, do not start a container as below:

```text
docker run <Run arguments> --volume=/hostPath:/containerPath:shared <Container Image Name or ID> <Command>
```

## 5.21 Ensure that the host's UTS namespace is not shared (Manual)

Level: L1

You should not start a container with the --uts=host argument.
For example, do not start a container using the command below:

```text
docker run --rm --interactive --tty --uts=host rhel7.2
```

## 5.22 Ensure the default seccomp profile is not Disabled (Manual)

Level: L1

By default, seccomp profiles are enabled. You do not need to do anything unless you
want to modify and use a modified seccomp profile.

## 5.23 Ensure that docker exec commands are not used with the privileged option (Manual)

Level: L2

You should not use the --privileged option in docker exec commands.

## 5.24 Ensure that docker exec commands are not used with the user=root option (Manual)

Level: L2

You should not use the --user=root option in docker exec commands.

## 5.25 Ensure that cgroup usage is confirmed (Manual)

Level: L1

You should not use the --cgroup-parent option within the docker run command
unless strictly required.

## 5.26 Ensure that the container is restricted from acquiring additional privileges (Manual)

Level: L1

You should start your container with the options below:

```text
docker run --rm -it --security-opt=no-new-privileges ubuntu bash
```

## 5.27 Ensure that container health is checked at runtime (Manual)

Level: L1

You should run the container using the --health-cmd parameter.
For example:

```text
docker run -d --health-cmd='stat /etc/passwd || exit 1' nginx
```

## 5.28 Ensure that Docker commands always make use of the latest version of their image (Manual)

Level: L1

You should use proper version pinning mechanisms (the "latest" tag which is assigned
by default is still vulnerable to caching attacks) to avoid extracting cached older
versions. Version pinning mechanisms should be used for base images, packages, and
entire images. You can customize version pinning rules according to your requirements.

## 5.29 Ensure that the PIDs cgroup limit is used (Manual)

Level: L1

Use --pids-limit flag with an appropriate value when launching the container.
For example:

```text
docker run -it --pids-limit 100 <Image ID>
```

In the above example, the number of processes allowed to run at any given time is set
to 100. After a limit of 100 concurrently running processes is reached, Docker would
restrict any new process creation.

## 5.30 Ensure that Docker's default bridge "docker0" is not used (Manual)

Level: L2

You should follow the Docker documentation and set up a user-defined network. All the
containers should be run in this network.

## 5.31 Ensure that the host's user namespaces are not shared (Manual)

Level: L1

You should not share user namespaces between host and containers.
For example, you should not run the command below:

```text
docker run --rm -it --userns=host ubuntu bash
```

## 5.32 Ensure that the Docker socket is not mounted inside any containers (Manual)

Level: L1

You should ensure that no containers mount docker.sock as a volume.

## 6.1 Ensure that image sprawl is avoided (Manual)

Level: L1

You should keep only the images that you actually need and establish a workflow to
remove old or stale images from the host. Additionally, you should use features such as
pull-by-digest to get specific images from the registry.
You can follow the steps below to find unused images on the system so they can be
deleted.
Step 1 Make a list of all image IDs that are currently instantiated by executing the
command below:
General

```text
docker images --quiet | xargs docker inspect --format '{{ .Id }}: Image={{ .Config.Image }}'
```

Step 2: List all the images present on the system by executing the command below:

```text
docker images
```

Step 3: Compare the list of image IDs created from Step 1 and Step 2 to find out
images which are currently not being instantiated.
Step 4: Decide if you want to keep the images that are not currently in use. If they are
not needed, delete them by executing the following command:

```text
docker rmi <IMAGE ID>
```

Alternatively, the docker system prune command can be used to remove dangling
images which are not tagged or, if necessary, all images that are not currently used by a
running container when used with the -a option.

## 6.2 Ensure that container sprawl is avoided (Manual)

Level: L1

You should periodically check your container inventory on each host and clean up
containers which are not in active use with the command below:

```text
docker container prune
```

## 7.1 Ensure that the minimum number of manager nodes have been created in a swarm (Manual)

Level: L1

If an excessive number of managers is configured, the excess nodes can be demoted to
workers using the following command:

```text
docker node demote <ID>
```

Where \<ID\> is the node ID value of the manager to be demoted.

## 7.2 Ensure that swarm services are bound to a specific host interface (Manual)

Level: L1

Resolving this issues requires re-initialization of the swarm, specifying a specific
interface for the --listen-addr parameter.

## 7.3 Ensure that all Docker swarm overlay networks are encrypted (Manual)

Level: L1

You should create overlay networks the with --opt encrypted flag.

## 7.4 Ensure that Docker's secret management commands are used for managing secrets in a swarm cluster (Manual)

Level: L1

You should follow the docker secret documentation and use it to manage secrets
effectively.

## 7.5 Ensure that swarm manager is run in auto-lock mode (Manual)

Level: L1

If you are initializing a swarm, use the command below.
General

```text
docker swarm init --autolock
```

If you want to set --autolock on an existing swarm manager node, use the following
command.

```text
docker swarm update --autolock
```

## 7.6 Ensure that the swarm manager auto-lock key is rotated periodically (Manual)

Level: L1

You should run the command below to rotate the keys.

```text
docker swarm unlock-key --rotate
```

Additionally, to facilitate auditing of this recommendation, you should maintain key
rotation records and ensure that you establish a pre-defined frequency for key rotation.

## 7.7 Ensure that node certificates are rotated as appropriate (Manual)

Level: L1

You should run the command to set the desired expiry time on the node certificate.
For example:

```text
docker swarm update --cert-expiry 48h
```

## 7.8 Ensure that CA certificates are rotated as appropriate (Manual)

Level: L1

You should run the command below to rotate a certificate.

```text
docker swarm ca --rotate
```

## 7.9 Ensure that management plane traffic is separated from data plane traffic (Manual)

Level: L1

You should initialize the swarm with dedicated interfaces for management and data
planes respectively.
For example,

```text
docker swarm init --advertise-addr=192.168.0.1 --data-path-addr=17.1.0.3
```
