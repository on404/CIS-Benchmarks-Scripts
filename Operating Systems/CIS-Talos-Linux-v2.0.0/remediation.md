# Remediation steps - CIS Talos Linux Benchmark v2.0.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1.1 Install Talos with SecureBoot enabled (Automated)

Level: L2

Ensure Talos Linux is installed and booted from images that support SecureBoot, as per
the documentation: https://docs.siderolabs.com/talos/latest/platform-specific-
installations/bare-metal-platforms/secureboot#secureboot
Note that SecureBoot images signed by SideroLabs are available for download.
SecureBoot support depends on the platform; some platforms (e.g., Hyper-V) do not
provide a TPM interface or allow installing third-party certificates.

## 1.2.1 Encrypt System Disks with KMS or TPM methods (Automated)

Level: L1

It is not possible to encrypt the STATE partition after Talos has been installed. It is
recommended to enable encryption during the initial installation of a Talos Linux
machine.
Using Omni
The simplest way to enable disk encryption is if Omni is in use to manage the Talos
Linux machines. In this case, simply specify the check-box "Encrypt Disks", under
Cluster Features, when creating the cluster in the Omni UI. All nodes that join the
cluster will have encryption enabled, using Omni as the KMS. This can also be achieved
using cluster templates, by setting:

```text
features:
  diskencryption: true
```

via Machine Configurations
If using SecureBoot, apply the following patch to enable TPM based disk encryption:

```text
apiVersion: v1alpha1
kind: VolumeConfig
name: STATE
encryption:
  provider: luks2
  keys:
    - tpm: {}
      slot: 0
---
apiVersion: v1alpha1
kind: VolumeConfig
name: EPHEMERAL
encryption:
  provider: luks2
  keys:
    - tpm: {}
      slot: 0
```

Apply the following to enable a network KMS:

```text
apiVersion: v1alpha1
kind: VolumeConfig
name: STATE
encryption:
  provider: luks2
  keys:
    - kms:
        endpoint: https://LOGGINGHOST:4443
      slot: 0
---
apiVersion: v1alpha1
kind: VolumeConfig
name: EPHEMERAL
encryption:
  provider: luks2
  keys:
    - kms:
        endpoint: https://LOGGINGHOST:4443
      slot: 0
```

## 1.3 Ensure updated software is installed (Manual)

Level: L1

Update Talos Linux as per https://docs.siderolabs.com/talos/latest/configure-your-talos-
cluster/lifecycle-management/upgrading-talos.

## 2.1 Ensure NTP is configured (Automated)

Level: L1

Configure additional time servers as needed.
The following commands would add "2.pool.ntp.org" to the list of time servers.
Note that if the system is using the default time server, then defining a time server in the
machine configuration will replace the default. (i.e. the operation below would replace
the default time server, not append it to the list of time servers, if there is currently no
time server specified in the machine configuration.)
Execute the following command to create a patch to update the time servers:

```text
# cat <<EOF > time-servers.yaml
machine:
  time:
    servers:
      - 2.pool.ntp.org
EOF
```

Then apply the patch to the machine to activate the new configuration:

```text
talosctl patch machineconfig --nodes <IP> --patch @time-servers.yaml
```

## 3.1 Ensure control plane scheduling is disabled (Automated)

Level: L1

The following commands would disable control plane scheduling. Create a patch to
disallow scheduling on control planes:

```text
cat <<EOF > disallowSchedulingPatch.yaml
cluster:
    allowSchedulingOnControlPlanes: false
EOF
```

Then apply the patch to the machine:

```text
talosctl patch machineconfig --nodes <IP> --patch @disallowSchedulingPatch.yaml
```

## 3.2 Ensure Pod Security Standards policy is restricted (Automated)

Level: L1

The following commands would enable the restricted policy for workloads:
Create a patch that defines the policy:

```text
cat <<EOF > admissionPatch.yaml
cluster:
  apiServer:
    admissionControl:
      - name: PodSecurity
        configuration:
          defaults:
            enforce: restricted
EOF
```

Then apply the patch to the machines:

```text
talosctl patch machineconfig --nodes <IP> --patch @admissionPatch.yaml
```

## 4.1 Ensure RBAC is enabled (Automated)

Level: L1

RBAC is permanently enabled in Talos Linux and cannot be disabled. Talos uses
certificates to control access; each talosconfig file contains a certificate scoped to a
specific role. To ensure users are operating with the least privileged role required,
generate scoped client configuration files using the --roles flag:

```text
talosctl config new --roles=os:admin admin
```

The above command creates a new talosconfig file named admin with a certificate
granting os:admin access. To generate a configuration for a more restricted role:

```text
talosctl config new --roles=os:reader reader
```

This creates a new talosconfig file named reader with a certificate granting read-
only access. The same pattern applies for the os:operator and os:etcd:backup
roles.

## 5.1.1 Ensure packet redirect sending is disabled (Automated)

Level: L2

Run the following commands to set the active kernel parameters and persist the
settings: Create the patch to disable sending redirects:

```text
# cat <<EOF > send-redirects.yaml
machine:
  sysctls:
    net.ipv4.conf.all.send_redirects: "0"
    net.ipv4.conf.default.send_redirects: "0"
EOF
```

Apply the patch to the machines:

```text
talosctl patch machineconfig --nodes <IP> --patch @send-redirects.yaml
```

## 5.2.1 Ensure source routed packets are not accepted (Automated)

Level: L1

Run the following commands to set the active kernel parameters and persist the
settings:
Create the patch file:

```text
# cat <<EOF > reject-sourceroutes.yaml
machine:
  sysctls:
    net.ipv4.conf.all.accept_source_route: "0"
    net.ipv4.conf.default.accept_source_route: "0"
    net.ipv6.conf.all.accept_source_route: "0"
    net.ipv6.conf.default.accept_source_route: "0"
EOF
```

Apply the patch file to the machines:

```text
talosctl patch machineconfig --nodes <IP> --patch @reject-sourceroutes.yaml
```

## 5.2.2 Ensure ICMP redirects are not accepted (Automated)

Level: L2

Run the following commands to set the active kernel parameters and persist the
settings:
Create the patch with the sysctls to disable accepting redirects on both ipv4 and ipv6,
for new and existing interfaces:

```text
# cat <<EOF > accept-redirects.yaml
machine:
  sysctls:
    net.ipv4.conf.all.accept_redirects: "0"
    net.ipv4.conf.default.accept_redirects: "0"
    net.ipv6.conf.all.accept_redirects: "0"
    net.ipv6.conf.default.accept_redirects: "0"
EOF
```

Then apply the patch to the machines:

```text
talosctl patch machineconfig --nodes <IP> --patch @accept-redirects.yaml
```

## 5.2.3 Ensure secure ICMP redirects are not accepted (Automated)

Level: L2

Run the following commands to set the active kernel parameters and persist the
settings:
Create the patch file to disable redirects, for both new and existing interfaces:

```text
# cat <<EOF > secure-redirects.yaml
machine:
  sysctls:
    net.ipv4.conf.all.secure_redirects: "0"
    net.ipv4.conf.default.secure_redirects: "0"
EOF
```

Then apply the patch to the machine, to effect both changes:

```text
talosctl patch machineconfig --nodes <IP> --patch @secure-redirects.yaml
```

## 5.2.4 Ensure suspicious (martian) packets are logged (Automated)

Level: L2

Run the following commands to set the active kernel parameters and persist the
settings:
Create the patch to define the changes in the machine config to log martian packets:

```text
cat <<EOF > log-martians.yaml
machine:
  sysctls:
    net.ipv4.conf.all.log_martians: "1"
    net.ipv4.conf.default.log_martians: "1"
EOF
```

Apply the patch to the machines:

```text
talosctl patch machineconfig --nodes <IP> --patch @log-martians.yaml
```

## 5.2.5 Ensure broadcast ICMP requests are ignored (Automated)

Level: L1

Run the following commands to set the active kernel parameter and persist the setting:
Create the patch file that will amend the machine configuration to ignore icmp packets
to broadcast addresses:

```text
# cat <<EOF > icmp-echo-ignore-broadcasts.yaml
machine:
  sysctls:
    net.ipv4.icmp_echo_ignore_broadcasts: "1"
EOF
```

Apply the patch to machines:

```text
talosctl patch machineconfig --nodes <IP> --patch @icmp-echo-ignore-broadcasts.yaml
```

## 5.2.6 Ensure bogus ICMP responses are ignored (Automated)

Level: L1

Run the following commands to set the active kernel parameter and persist the setting:
Create the patch file with the machine configuration to ignore non-compliant responses:

```text
# cat <<EOF > icmp-ignore-bogus-error-responses.yaml
machine:
  sysctls:
    net.ipv4.icmp_ignore_bogus_error_responses: "1"
EOF
```

Apply the patch file to machines:

```text
talosctl patch machineconfig --nodes <IP> --patch @icmp-ignore-bogus-error-responses.yaml
```

## 5.2.7 Ensure TCP SYN Cookies is enabled (Automated)

Level: L1

Run the following commands to set the active kernel parameter and persist the setting:
Create the patch to enable syncookies:

```text
# cat <<EOF > enable_syncookies.yaml
machine:
  sysctls:
    net.ipv4.tcp_syncookies: "1"
EOF
```

Then apply the patch to the machines:

```text
talosctl patch machineconfig --nodes <IP> --patch @enable_syncookies.yaml
```

## 5.2.8 Enable Reverse Path Filtering if there are only symmetrical routes (Automated)

Level: L2

Use the following commands to enable reverse-path filtering:
Create the patch file that sets the appropriate sysctls:

```text
# cat <<EOF > reversepath-filter.yaml
machine:
  sysctls:
    net.ipv4.conf.all.rp_filter: "1"
    net.ipv4.conf.default.rp_filter: "1"
EOF
```

Then apply the patch to machines:

```text
talosctl patch machineconfig --nodes <IP> --patch @reversepath-filter.yaml
```

## 5.3.1.1 Apply an appropriate control plane firewall policy (Manual)

Level: L2

Note that this is an example policy only, which assumes there is no existing Ingress
firewall configured, and provides the following restrictions:
• Talos Linux apid and Kubernetes API are accessible from anywhere
• kubelet and trustd APIs are only accessible within the cluster
• etcd API is limited to controlplane nodes
Note: Both the Talos API (port 50000) and Kubernetes API (port 6443) are configured
to be accessible from any IP in this example. Restrict these subnets if your environment
permits it. In maintenance mode, the Talos API accepts configuration from any source.
If using Omni, the SideroLink interface provides an additional layer of protection for this
endpoint.
In the example, we assume these template variables to describe the cluster:
• $CLUSTER_SUBNET, e.g. 172.20.0.0/24 - the subnet which covers all machines
in the cluster
• $CP1, $CP2, $CP3 - the IP addresses of the controlplane nodes
• $VXLAN_PORT - the UDP port used by the CNI for encapsulated traffic

```text
cat << EOF > controlplane-firewall.yaml
---
apiVersion: v1alpha1
kind: NetworkDefaultActionConfig
ingress: block
---
apiVersion: v1alpha1
kind: NetworkRuleConfig
name: kubelet-ingress
portSelector:
  ports:
    - 10250
  protocol: tcp
ingress:
  - subnet: $CLUSTER_SUBNET
---
apiVersion: v1alpha1
kind: NetworkRuleConfig
name: apid-ingress
portSelector:
  ports:
    - 50000
  protocol: tcp
ingress:
  - subnet: 0.0.0.0/0
  - subnet: ::/0
---
apiVersion: v1alpha1
kind: NetworkRuleConfig
name: trustd-ingress
portSelector:
  ports:
    - 50001
  protocol: tcp
ingress:
  - subnet: $CLUSTER_SUBNET
---
apiVersion: v1alpha1
kind: NetworkRuleConfig
name: kubernetes-api-ingress
portSelector:
  ports:
    - 6443
  protocol: tcp
ingress:
  - subnet: 0.0.0.0/0
  - subnet: ::/0
---
apiVersion: v1alpha1
kind: NetworkRuleConfig
name: etcd-ingress
portSelector:
  ports:
    - 2379-2380
  protocol: tcp
ingress:
  - subnet: $CP1/32
  - subnet: $CP2/32
  - subnet: $CP3/32
---
apiVersion: v1alpha1
kind: NetworkRuleConfig
name: cni-vxlan
portSelector:
  ports:
    - $VXLAN_PORT
  protocol: udp
ingress:
  - subnet: $CLUSTER_SUBNET
EOF
talosctl patch machineconfig --nodes $CP1,$CP2,$CP3 --patch controlplane-firewall.yaml --mode=try
```

## 5.3.2.1 Apply an appropriate worker node firewall policy (Manual)

Level: L2

Note that this is an example policy only, which assumes there is no existing Ingress
firewall configured, and provides the following restrictions:
• Talos Linux apid and kubelet API are accessible only from within the cluster.
(Control plane nodes are used as endpoints to terminate talosctl commands,
and will relay API requests to the workers.)
The example assumes these template variables to describe the cluster:
• $CLUSTER_SUBNET, e.g. 172.20.0.0/24 - the subnet which covers all machines
in the cluster
• $VXLAN_PORT - the UDP port used by the CNI for encapsulated traffic

```text
cat << EOF > worker-firewall.yaml
---
apiVersion: v1alpha1
kind: NetworkDefaultActionConfig
ingress: block
---
apiVersion: v1alpha1
kind: NetworkRuleConfig
name: kubelet-ingress
portSelector:
  ports:
    - 10250
  protocol: tcp
ingress:
  - subnet: $CLUSTER_SUBNET
---
apiVersion: v1alpha1
kind: NetworkRuleConfig
name: apid-ingress
portSelector:
  ports:
    - 50000
  protocol: tcp
ingress:
  - subnet: $CLUSTER_SUBNET
---
apiVersion: v1alpha1
kind: NetworkRuleConfig
name: cni-vxlan
portSelector:
  ports:
    - $VXLAN_PORT
  protocol: udp
ingress:
  - subnet: $CLUSTER_SUBNET
EOF
talosctl patch machineconfig --nodes <WORKER_IPS> --patch worker-firewall.yaml --mode=try
```

## 5.4.1 Enable KubeSpan where network level encryption is required (Manual)

Level: L1

To enable KubeSpan for a new cluster, we can use the --with-kubespan flag in
talosctl gen config to generate the appropriate configurations.
To enable KubeSpan on each node in an existing cluster: Create a patch file with the
machine configuration to enable KubeSpan:

```text
cat <<EOF > kubespanPatch.yaml
cluster:
  discovery:
    enabled: true
---
apiVersion: v1alpha1
kind: KubeSpanConfig
enabled: true
EOF
```

Apply the patch to the nodes:

```text
talosctl patch machineconfig --nodes <ALL_NODE_IPS> --patch @kubespanPatch.yaml
```

## 6.1.1 Ensure kernel logging is configured to send logs to a remote service (Automated)

Level: L1

The following commands would configure kernel logging: Create a patch to enable
logging:

```text
cat <<EOF > kernel-logging.yaml
machine:
  install:
    extraKernelArgs: [talos.logging.kernel=tcp://LOGGINGHOST:5044/]
EOF
```

Alternatively, kernel logging can be configured immediately without a reboot using the
KmsgLogConfig document:

```text
cat <<EOF > kernel-logging.yaml
apiVersion: v1alpha1
kind: KmsgLogConfig
name: remote-log
url: tcp://LOGGINGHOST:5044/
EOF
```

Then apply the patch to the machines:

```text
talosctl patch machineconfig --nodes <IP> --patch @kernel-logging.yaml
```

Note: extraKernelArgs are only applied on Talos upgrades, not immediately on
config apply. To apply this change, upgrade the node to the same or newer version after
patching:

```text
talosctl upgrade --nodes <IP> --image ghcr.io/siderolabs/installer:<version>
```

## 6.2.1 Ensure service logging is configured (Automated)

Level: L1

The following commands would configure service logging: Create a patch file with the
configuration to define logging:

```text
cat <<EOF > service-logging.yaml
machine:
    logging:
        destinations:
            - endpoint: tcp://##LOGDESTINATION_IP##:12345
              format: "json_lines"
EOF
```

Replace ##LOGDESTINATION_IP## with the IP address of the log server.
Then apply the patch to the machines:

```text
talosctl patch machineconfig --nodes <IP> --patch @service-logging.yaml
```
