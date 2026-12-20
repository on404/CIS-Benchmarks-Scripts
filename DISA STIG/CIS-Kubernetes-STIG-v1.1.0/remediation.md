# Remediation steps - CIS Kubernetes STIG Benchmark v1.1.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 CNTR-K8-000150 The Kubernetes Controller Manager must use TLS 1.2, at a minimum, to protect the confidentiality of sensitive data during electronic dissemination. (Automated)

Level: CAT II

Edit the Kubernetes Controller Manager manifest file in the /etc/kubernetes/manifests
directory on the Kubernetes Control Plane. Set the value of "--tls-min-version" to
"VersionTLS12" or higher.

## 1.2 CNTR-K8-000160 The Kubernetes Scheduler must use TLS 1.2, at a minimum, to protect the confidentiality of sensitive data during electronic dissemination. (Automated)

Level: CAT II

Edit the Kubernetes Scheduler manifest file in the /etc/kubernetes/manifests directory
on the Kubernetes Control Plane. Set the value of "--tls-min-version" to
"VersionTLS12" or higher.

## 1.3 CNTR-K8-000170 The Kubernetes API Server must use TLS 1.2, at a minimum, to protect the confidentiality of sensitive data during electronic dissemination. (Automated)

Level: CAT II

Edit the Kubernetes API Server manifest file in the /etc/kubernetes/manifests directory
on the Kubernetes Control Plane. Set the value of "--tls-min-version" to
"VersionTLS12" or higher.

## 1.4 CNTR-K8-000180 The Kubernetes etcd must use TLS to protect the confidentiality of sensitive data during electronic dissemination. (Automated)

Level: CAT II

Edit the Kubernetes etcd manifest file in the /etc/kubernetes/manifests directory on the
Kubernetes Control Plane.
Set the value of "--auto-tls" to "false".

## 1.5 CNTR-K8-000190 The Kubernetes etcd must use TLS to protect the confidentiality of sensitive data during electronic dissemination. (Automated)

Level: CAT II

Edit the Kubernetes etcd manifest file in the /etc/kubernetes/manifests directory on the
Kubernetes Control Plane.
Set the value of "--peer-auto-tls" to "false".

## 1.6 CNTR-K8-000220 The Kubernetes Controller Manager must create unique service accounts for each work payload. (Automated)

Level: CAT I

Edit the Kubernetes Controller Manager manifest file in the /etc/kubernetes/manifests
directory on the Kubernetes Control Plane.
Set the value of "--use-service-account-credentials" to "true".

## 1.7 CNTR-K8-000270 The Kubernetes API Server must enable Node,RBAC as the authorization mode. (Automated)

Level: CAT II

Edit the Kubernetes API Server manifest file in the /etc/kubernetes/manifests directory
on the Kubernetes Control Plane.
Set the value of "--authorization-mode" to "Node,RBAC".

## 1.8 CNTR-K8-000290 User-managed resources must be created in dedicated namespaces. (Manual)

Level: CAT I

Move any user-managed resources from the default, kube-public, and kube-node-lease
namespaces to user namespaces.

## 1.9 CNTR-K8-000300 The Kubernetes Scheduler must have secure binding. (Automated)

Level: CAT II

Edit the Kubernetes Scheduler manifest file in the /etc/kubernetes/manifests directory
on the Kubernetes Control Plane. Set the argument "--bind-address" to "127.0.0.1".

## 1.10 CNTR-K8-000310 The Kubernetes Controller Manager must have secure binding. (Automated)

Level: CAT II

Edit the Kubernetes Controller Manager manifest file in the /etc/kubernetes/manifests
directory on the Kubernetes Control Plane. Set the argument "--bind-address" to
"127.0.0.1".

## 1.11 CNTR-K8-000320 The Kubernetes API server must have the insecure port flag disabled. (Manual)

Level: CAT I

Edit the Kubernetes API Server manifest file in the /etc/kubernetes/manifests directory
on the Kubernetes Control Plane.
Set the value of "--insecure-port" to "0".

## 1.12 CNTR-K8-000330 The Kubernetes Kubelet must have the "readOnlyPort" flag disabled. (Manual)

Level: CAT I

On each Control Plane and Worker Node, run the command:

```text
ps -ef | grep kubelet
```

Remove the "--read-only-port" option if present.
Note the path to the config file (identified by --config).
Edit the config file: Set "readOnlyPort" to "0" or remove the setting.
Restart the kubelet service using the following command:

```text
systemctl daemon-reload && systemctl restart kubelet
```

## 1.13 CNTR-K8-000340 The Kubernetes API server must have the insecure bind address not set. (Automated)

Level: CAT I

Edit the Kubernetes API Server manifest file in the /etc/kubernetes/manifests directory
on the Kubernetes Control Plane.
Remove the value of "--insecure-bind-address" setting.

## 1.14 CNTR-K8-000350 The Kubernetes API server must have the secure port set. (Automated)

Level: CAT II

Edit the Kubernetes API Server manifest file in the /etc/kubernetes/manifests directory
on the Kubernetes Control Plane.
Set the value of "--secure-port" to a value greater than "0".

## 1.15 CNTR-K8-000360 The Kubernetes API server must have anonymous authentication disabled. (Automated)

Level: CAT I

Edit the Kubernetes API Server manifest file in the /etc/kubernetes/manifests directory
on the Kubernetes Control Plane.
Set the value of "--anonymous-auth" to "false".

## 1.16 CNTR-K8-000380 The Kubernetes kubelet must enable explicit authorization. (Automated)

Level: CAT I

Edit the Kubernetes Kubelet service file in the --config directory on the Kubernetes
Worker Node:

```text
Set the value of "--authorization-mode" to "Webhook" in KUBELET_SYSTEM_PODS_ARGS variable.
```

Restart the kubelet service using the following command:

```text
systemctl daemon-reload && systemctl restart kubelet
```

## 1.17 CNTR-K8-000370 The Kubernetes Kubelet must have anonymous authentication disabled. (Automated)

Level: CAT I

On each Control Plane and Worker Node, run the command:

```text
ps -ef | grep kubelet
```

Remove the "anonymous-auth" option if present.
Note the path to the config file (identified by --config).
Edit the config file: Locate the "authentication" section and the "anonymous" subsection.
Within the "anonymous" subsection, set "enabled" to "false".
Restart the kubelet service using the following command:

```text
systemctl daemon-reload && systemctl restart kubelet
```

## 1.18 CNTR-K8-000400 Kubernetes Worker Nodes must not have sshd service running. (Manual)

Level: CAT II

To stop the sshd service, run the command:

```text
systemctl stop sshd
```

Note: If access to the worker node is through an SSH session, it is important to realize
there are two requirements for disabling and stopping the sshd service and they should
be done during the same SSH session. Disabling the service must be performed first
and then the service stopped to guarantee both settings can be made if the session is
interrupted.

## 1.19 CNTR-K8-000410 Kubernetes Worker Nodes must not have the sshd service enabled. (Manual)

Level: CAT II

To disable the sshd service, run the command:

```text
chkconfig sshd off
```

Note: If access to the worker node is through an SSH session, it is important to realize
there are two requirements for disabling and stopping the sshd service that must be
done during the same SSH session. Disabling the service must be performed first and
then the service stopped to guarantee both settings can be made if the session is
interrupted.

## 1.20 CNTR-K8-000420 Kubernetes dashboard must not be enabled. (Manual)

Level: CAT II

Delete the Kubernetes dashboard deployment with the following command:

```text
kubectl delete deployment kubernetes-dashboard --namespace=kube-system
```

## 1.21 CNTR-K8-000430 Kubernetes Kubectl cp command must give expected access and results. (Manual)

Level: CAT II

Upgrade the Control Plane and Worker nodes to the latest version of kubectl.

## 1.22 CNTR-K8-000440 The Kubernetes kubelet staticPodPath must not enable static pods. (Manual)

Level: CAT I

1. Remove staticPodPath setting on Kubernetes worker nodes:
a. On each Worker node, run the command:

```text
ps -ef | grep kubelet
```

b. Note the path to the config file (identified by --config).
c. Edit the Kubernetes kubelet file in the --config directory on the Worker nodes.
Remove the setting "staticPodPath".
d. Restart the kubelet service using the following command:

```text
systemctl daemon-reload && systemctl restart kubelet
```

2. Remove Kubelet Systemd Service Arguments:
a. Modify the systemd Service File. Run the command:

```text
sudo systemctl edit --full kubelet
(Example Return:ExecStart=/usr/bin/kubelet --pod-manifest-path=/etc/kubernetes/manifests)
```

b. Find and remove --pod-manifest-path.
c. Save and exit the editor.
d. Restart the kubelet service using the following command:

```text
systemctl daemon-reload && systemctl restart kubelet
```

## 1.23 CNTR-K8-000450 Kubernetes DynamicAuditing must not be enabled. (Manual)

Level: CAT II

On the Control Plane, change to the manifests' directory at /etc/kubernetes/manifests
and run the command:

```text
grep -i feature-gates *
```

If any "--feature-gates" setting is available and contains the "DynamicAuditing" flag,
remove the flag or set it to false.
On the each Control Plane and Worker Node, run the command:

```text
ps -ef | grep kubelet
```

Remove the "--feature-gates option" if present.
Note the path to the config file (identified by: --config).
Edit the Kubernetes Kubelet config file: If the "featureGates" setting is present, remove
the "DynamicAuditing" flag or set the flag to false.
Restart the kubelet service using the following command:

```text
service kubelet restart
```

## 1.24 CNTR-K8-000460 Kubernetes DynamicKubeletConfig must not be enabled. (Manual)

Level: CAT II

This fix is only applicable to Kubernetes version 1.25 and older.
On the Control Plane, change to the manifests' directory at /etc/kubernetes/manifests
and run the command:

```text
grep -i feature-gates *
```

Edit the manifest files so that every manifest has a "--feature-gates" setting with
"DynamicKubeletConfig=false".
On each Control Plane and Worker Node, run the command:

```text
ps -ef | grep kubelet
```

Remove the "feature-gates" option if present.
Note the path to the config file (identified by --config).
Edit the config file: Add a "featureGates" setting if one does not yet exist. Add the
feature gate "DynamicKubeletConfig=false".
Restart the kubelet service using the following command:

```text
systemctl daemon-reload && systemctl restart kubelet
```

## 1.25 CNTR-K8-000470 The Kubernetes API server must have Alpha APIs disabled. (Manual)

Level: CAT II

Edit any manifest file that contains the "--feature-gates" setting with "AllAlpha" set to
"true".
Set the value of "AllAlpha" to "false" or remove the setting completely. (AllAlpha -
default=false)

## 1.26 CNTR-K8-000610 The Kubernetes API Server must have an audit log path set. (Manual)

Level: CAT II

Edit the Kubernetes API Server manifest file in the /etc/kubernetes/manifests directory
on the Kubernetes Control Plane.
Set the value of "--audit-log-path" to a secure location for the audit logs to be written.
Note: If the API server is running as a Pod, then the manifest will also need to be
updated to mount the host system filesystem where the audit log file is to be written.

## 1.27 CNTR-K8-000700 Kubernetes API Server must generate audit records that identify what type of event has occurred, identify the source of the event, contain the event results, identify any users, and identify any containers associated with the event. (Manual)

Level: CAT II

Edit the Kubernetes API Server manifest file in the /etc/kubernetes/manifests directory
on the Kubernetes Control Plane.
Set the value of "--audit-policy-file" to the path of a file with the following content:

```text
# Log all requests at the RequestResponse level.
apiVersion: audit.k8s.io/vX (Where X is the latest apiVersion)
kind: Policy
rules:
- level: RequestResponse
```

Note: If the API server is running as a Pod, then the manifest will also need to be
updated to mount the host system filesystem where the audit policy file resides.

## 1.28 CNTR-K8-000850 Kubernetes Kubelet must deny hostname override. (Manual)

Level: CAT II

Run the command:

```text
systemctl status kubelet.
```

Note the path to the drop-in file.
Determine the path to the environment file(s) with the command:

```text
grep -i EnvironmentFile <path_to_drop_in_file>.
```

Remove the "--hostname-override" option from any environment file where it is present.
Restart the kubelet service using the following command:

```text
systemctl daemon-reload && systemctl restart kubelet
```

## 1.29 CNTR-K8-000860 The Kubernetes manifests must be owned by root. (Automated)

Level: CAT II

On the Control Plane, change to the /etc/kubernetes/manifest directory. Run the
command:

```text
chown root:root *
```

To verify the change took place, run the command:

```text
ls -l *
```

All the manifest files should be owned by root:root.

## 1.30 CNTR-K8-000880 The Kubernetes KubeletConfiguration file must be owned by root. (Manual)

Level: CAT II

On the Control Plane and Worker nodes, change to the --config directory. Run the
command:

```text
chown root:root kubelet
```

To verify the change took place, run the command:

```text
ls -l kubelet
```

The kubelet file should now be owned by root:root.

## 1.31 CNTR-K8-000890 The Kubernetes KubeletConfiguration files must have file permissions set to 644 or more restrictive. (Manual)

Level: CAT II

On the Kubernetes Control Plane and Worker nodes, run the command:

```text
ps -ef | grep kubelet
```

Check the config file (path identified by: --config):
Change to the directory identified by --config (example /etc/sysconfig/) and run the
command:

```text
chmod 644 kubelet
```

To verify the change took place, run the command:

```text
ls -l kubelet
```

The kubelet file should now have the permissions of "644".

## 1.32 CNTR-K8-000900 The Kubernetes manifest files must have least privileges. (Manual)

Level: CAT II

On both Control Plane and Worker Nodes, change to the /etc/kubernetes/manifest
directory. Run the command:

```text
chmod 644 *
```

To verify the change took place, run the command:

```text
ls -l *
```

All the manifest files should now have privileges of "644".

## 1.33 CNTR-K8-000910 Kubernetes Controller Manager must disable profiling. (Automated)

Level: CAT II

Edit the Kubernetes Controller Manager manifest file in the /etc/kubernetes/manifests
directory on the Kubernetes Control Plane. Set the argument "--profiling value" to
"false".

## 1.34 CNTR-K8-000920 The Kubernetes API Server must enforce ports, protocols, and services (PPS) that adhere to the Ports, Protocols, and Services Management Category Assurance List (PPSM CAL). (Manual)

Level: CAT II

Amend any system documentation requiring revision to comply with PPSM CAL.
Update Kubernetes API Server manifest and namespace PPS configuration to comply
with PPSM CAL.

## 1.35 CNTR-K8-000930 The Kubernetes Scheduler must enforce ports, protocols, and services (PPS) that adhere to the Ports, Protocols, and Services Management Category Assurance List (PPSM CAL). (Manual)

Level: CAT II

Amend any system documentation requiring revision to comply with the PPSM CAL.
Update Kubernetes Scheduler manifest and namespace PPS configuration to comply
with the PPSM CAL.

## 1.36 CNTR-K8-000940 The Kubernetes Controllers must enforce ports, protocols, and services (PPS) that adhere to the Ports, Protocols, and Services Management Category Assurance List (PPSM CAL). (Manual)

Level: CAT II

Amend any system documentation requiring revision to comply with the PPSM CAL.
Update Kubernetes Controller manifest and namespace PPS configuration to comply
with PPSM CAL.

## 1.37 CNTR-K8-000950 The Kubernetes etcd must enforce ports, protocols, and services (PPS) that adhere to the Ports, Protocols, and Services Management Category Assurance List (PPSM CAL). (Manual)

Level: CAT II

Amend any system documentation requiring revision. Update Kubernetes etcd manifest
and namespace PPS configuration to comply with PPSM CAL.

## 1.38 CNTR-K8-000960 The Kubernetes cluster must use non-privileged host ports for user pods. (Manual)

Level: CAT II

For any of the pods that are using host-privileged ports, reconfigure the pod to use a
service to map a host non-privileged port to the pod port or reconfigure the image to use
non-privileged ports.

## 1.39 CNTR-K8-001160 Secrets in Kubernetes must not be stored as environment variables. (Manual)

Level: CAT I

Any secrets stored as environment variables must be moved to the secret files with the
proper protections and enforcements or placed within a password vault.

## 1.40 CNTR-K8-001300 Kubernetes Kubelet must not disable timeouts. (Automated)

Level: CAT II

Follow these steps to configure streaming-connection-idle-timeout:
1. On the Control Plane, run the command:

```text
ps -ef | grep kubelet
```

Remove the "--streaming-connection-idle-timeout" option if present.
Note the path to the config file (identified by --config).
2. Edit the Kubernetes Kubelet file in the --config directory on the Kubernetes
Control Plane:
Set the argument "streamingConnectionIdleTimeout" to a value of "5m".

## 1.41 CNTR-K8-001360 Kubernetes must separate user functionality. (Manual)

Level: CAT II

Move any user pods that are present in the Kubernetes system namespaces to user
specific namespaces.

## 1.42 CNTR-K8-001400 The Kubernetes API server must use approved cipher suites. (Automated)

Level: CAT II

Edit the Kubernetes API Server manifest file in the /etc/kubernetes/manifests directory
on the Kubernetes Control Plane.
Set the value of "--tls-cipher-suites" to:

```text
"TLS_ECDHE_ECDSA_WITH_AES_128_GCM_SHA256,TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256,TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384,TLS_ECDHE_ECDSA_WITH_AES_256_GCM_SHA384"
```

## 1.43 CNTR-K8-001420 Kubernetes Kubelet must have the SSL Certificate Authority set. (Manual)

Level: CAT II

On the Control Plane, run the command:

```text
ps -ef | grep kubelet
```

Remove the "--client-ca-file" option if present.
Note the path to the config file (identified by --config).
Edit the Kubernetes Kubelet config file: Set the value of "clientCAFile" to a path
containing an Approved Organizational Certificate.
Restart the kubelet service using the following command:

```text
systemctl daemon-reload && systemctl restart kubelet
```

## 1.44 CNTR-K8-001410 Kubernetes API Server must have the SSL Certificate Authority set. (Automated)

Level: CAT II

Edit the Kubernetes API Server manifest file in the /etc/kubernetes/manifests directory
on the Kubernetes Control Plane.
Set the value of "--client-ca-file" to path containing Approved Organizational Certificate.

## 1.45 CNTR-K8-001430 Kubernetes Controller Manager must have the SSL Certificate Authority set. (Automated)

Level: CAT II

Edit the Kubernetes Controller Manager manifest file in the /etc/kubernetes/manifests
directory on the Kubernetes Control Plane.
Set the value of "--root-ca-file" to path containing Approved Organizational Certificate.

## 1.46 CNTR-K8-001440 Kubernetes API Server must have a certificate for communication. (Automated)

Level: CAT II

Edit the Kubernetes API Server manifest file in the /etc/kubernetes/manifests directory
on the Kubernetes Control Plane. Set the value of tls-cert-file and tls-private-key-file to
path containing Approved Organizational Certificate.

## 1.47 CNTR-K8-001450 Kubernetes etcd must enable client authentication to secure service. (Automated)

Level: CAT II

Edit the Kubernetes etcd manifest file in the /etc/kubernetes/manifests directory on the
Kubernetes Control Plane.
Set the value of "--client-cert-auth" to "true" for the etcd.

## 1.48 CNTR-K8-001460 Kubernetes Kubelet must enable tlsPrivateKeyFile for client authentication to secure service. (Manual)

Level: CAT II

On the Control Plane, run the command:

```text
ps -ef | grep kubelet
```

Remove the "--tls-private-key-file" option if present.
Note the path to the config file (identified by --config).
Edit the Kubernetes Kubelet config file: Set "tlsPrivateKeyFile" to a path containing the
appropriate private key.
Restart the kubelet service using the following command:

```text
systemctl daemon-reload && systemctl restart kubelet
```

## 1.49 CNTR-K8-001470 Kubernetes Kubelet must enable tlsCertFile for client authentication to secure service. (Manual)

Level: CAT II

On the Control Plane, run the command:

```text
ps -ef | grep kubelet
```

Remove the "--tls-cert-file" option if present.
Note the path to the config file (identified by --config).
Edit the Kubernetes Kubelet config file: Set "tlsCertFile" to a path containing an
Approved Organization Certificate.
Restart the kubelet service using the following command:

```text
systemctl daemon-reload && systemctl restart kubelet
```

## 1.50 CNTR-K8-001480 Kubernetes etcd must enable client authentication to secure service. (Automated)

Level: CAT II

Edit the Kubernetes etcd manifest file in the /etc/kubernetes/manifests directory on the
Kubernetes Control Plane.
Set the value of "--peer-client-cert-auth" to "true" for the etcd.

## 1.51 CNTR-K8-001490 Kubernetes etcd must have a key file for secure communication. (Automated)

Level: CAT II

Edit the Kubernetes etcd manifest file in the /etc/kubernetes/manifests directory on the
Kubernetes Control Plane.
Set the value of "--key-file" to the Approved Organizational Certificate.

## 1.52 CNTR-K8-001500 Kubernetes etcd must have a certificate for communication. (Automated)

Level: CAT II

Edit the Kubernetes etcd manifest file in the /etc/kubernetes/manifests directory on the
Kubernetes Control Plane.
Set the value of "--cert-file" to the Approved Organizational Certificate.

## 1.53 CNTR-K8-001510 Kubernetes etcd must have the SSL Certificate Authority set. (Automated)

Level: CAT II

Edit the Kubernetes API Server manifest file in the /etc/kubernetes/manifests directory
on the Kubernetes Control Plane.
Set the value of "--etcd-cafile" to the Certificate Authority for etcd.

## 1.54 CNTR-K8-001520 Kubernetes etcd must have a certificate for communication. (Automated)

Level: CAT II

Edit the Kubernetes API Server manifest file in the /etc/kubernetes/manifests directory
on the Kubernetes Control Plane.
Set the value of "--etcd-certfile" to the certificate to be used for communication with
etcd.

## 1.55 CNTR-K8-001530 Kubernetes etcd must have a key file for secure communication. (Automated)

Level: CAT II

Edit the Kubernetes API Server manifest file in the /etc/kubernetes/manifests directory
on the Kubernetes Control Plane.
Set the value of "--etcd-keyfile" to the certificate to be used for communication with etcd.

## 1.56 CNTR-K8-001540 Kubernetes etcd must have peer-cert-file set for secure communication. (Automated)

Level: CAT II

Edit the Kubernetes etcd manifest file in the /etc/kubernetes/manifests directory on the
Kubernetes Control Plane.
Set the value of "--peer-cert-file" to the certificate to be used for communication with
etcd.

## 1.57 CNTR-K8-001550 Kubernetes etcd must have a peer-key-file set for secure communication. (Manual)

Level: CAT II

Edit the Kubernetes etcd manifest file in the /etc/kubernetes/manifests directory on the
Kubernetes Control Plane.
Set the value of "--peer-key-file" to the certificate to be used for communication with
etcd.

## 1.58 CNTR-K8-001620 Kubernetes Kubelet must enable kernel protection. (Automated)

Level: CAT I

On the Control Plane, run the command:

```text
ps -ef | grep kubelet
```

Remove the "--protect-kernel-defaults" option if present.
Note the path to the Kubernetes Kubelet config file (identified by --config).
Edit the Kubernetes Kubelet config file: Set "protectKernelDefaults" to "true".
Restart the kubelet service using the following command:

```text
systemctl daemon-reload && systemctl restart kubelet
```

## 1.59 CNTR-K8-002000 The Kubernetes API server must have the ValidatingAdmissionWebhook enabled. (Automated)

Level: CAT I

Edit the Kubernetes API Server manifest file in the /etc/kubernetes/manifests directory
on the Kubernetes Control Plane. Set the argument "--enable-admission-plugins" to
include "ValidatingAdmissionWebhook". Each enabled plugin is separated by commas.
Note: It is best to implement policies first and then enable the webhook, otherwise a
denial of service may occur.

## 1.60 CNTR-K8-002001 Kubernetes must enable PodSecurity admission controller on static pods and Kubelets. (Manual)

Level: CAT I

On the Control Plane, change to the manifests' directory at /etc/kubernetes/manifests
and run the command:

```text
grep -i feature-gates *
```

Ensure the argument "--feature-gates=PodSecurity=true" is present in each manifest
file.
On each Control Plane and Worker Node, run the command:

```text
ps -ef | grep kubelet
```

Remove the "--feature-gates" option if present.
Note the path to the config file (identified by --config).
Edit the Kubernetes Kubelet config file: Add a "featureGates" setting if one does not yet
exist. Add the feature gate "PodSecurity=true".
Restart the kubelet service using the following command:

```text
systemctl daemon-reload && systemctl restart kubelet
```

## 1.61 CNTR-K8-002010 Kubernetes must have a pod security policy set. (Manual)

Level: CAT I

From the Control Plane, save the following policy to a file called restricted.yml.
apiVersion: policy/v1beta1 kind: PodSecurityPolicy metadata: name: restricted
annotations: apparmor.security.beta.kubernetes.io/allowedProfileNames:
'runtime/default', seccomp.security.alpha.kubernetes.io/defaultProfileName:
'runtime/default', apparmor.security.beta.kubernetes.io/defaultProfileName:
'runtime/default' spec: privileged: false
Required to prevent escalations to root.
allowPrivilegeEscalation: false
This is redundant with non-root + disallow privilege
escalation,
but we can provide it for defense in depth.
requiredDropCapabilities:
• ALL
Allow core volume types.
volumes:
• 'configMap'
• 'emptyDir'
• 'projected'
• 'secret'
• 'downwardAPI'
Assume that persistentVolumes set up by the cluster admin
are safe to use.
• 'persistentVolumeClaim'
hostNetwork: false hostIPC: false hostPID: false runAsUser:
Require the container to run without root privileges.
rule: 'MustRunAsNonRoot' seLinux:
This policy assumes the nodes are using AppArmor rather
than SELinux.
rule: 'RunAsAny' supplementalGroups: rule: 'MustRunAs' ranges:
Forbid adding the root group.
• min: 1
max: 65535 fsGroup: rule: 'MustRunAs' ranges:
Forbid adding the root group.
• min: 1
max: 65535 readOnlyRootFilesystem: false
To implement the policy, run the command:

```text
kubectl create -f restricted.yml
```

## 1.62 CNTR-K8-002011 Kubernetes must have a Pod Security Admission control file configured. (Automated)

Level: CAT I

Edit the Kubernetes API Server manifest file in the /etc/kubernetes/manifests directory
on the Kubernetes Control Plane.
Set the value of "--admission-control-config-file" to a valid path for the file.
Create an admission controller config file: Example File:

```text
apiVersion: apiserver.config.k8s.io/v1
kind: AdmissionConfiguration
plugins:
- name: PodSecurity
  configuration:
    apiVersion: pod-security.admission.config.k8s.io/v1beta1
    kind: PodSecurityConfiguration
    # Defaults applied when a mode label is not set.
    defaults:
      enforce: "privileged"
      enforce-version: "latest"
    exemptions:
      # Don't forget to exempt namespaces or users that are responsible for deploying
      # cluster components, because they need to run privileged containers
      usernames: ["admin"]
      namespaces: ["kube-system"]
See for more details:
Migrate from PSP to PSA:
https://kubernetes.io/docs/tasks/configure-pod-container/migrate-from-psp/Best Practice: https://kubernetes.io/docs/concepts/security/pod-security-policy/#recommended-practice.
```

## 1.63 CNTR-K8-002600 Kubernetes API Server must configure timeouts to limit attack surface. (Automated)

Level: CAT II

Edit the Kubernetes API Server manifest file in the /etc/kubernetes/manifests directory
on the Kubernetes Control Plane.
Set the value of "--request-timeout" greater than "0".

## 1.64 CNTR-K8-002620 Kubernetes API Server must disable basic authentication to protect information in transit. (Automated)

Level: CAT I

Edit the Kubernetes API Server manifest file in the /etc/kubernetes/manifests directory
on the Kubernetes Control Plane. Remove the setting "--basic-auth-file".

## 1.65 CNTR-K8-002630 Kubernetes API Server must disable token authentication to protect information in transit. (Automated)

Level: CAT I

Edit the Kubernetes API Server manifest file in the /etc/kubernetes/manifests directory
on the Kubernetes Control Plane.
Remove the setting "--token-auth-file".

## 1.66 CNTR-K8-002640 Kubernetes endpoints must use approved organizational certificate and key pair to protect information in transit. (Manual)

Level: CAT I

Edit the Kubernetes API Server manifest file in the /etc/kubernetes/manifests directory
on the Kubernetes Control Plane. Set the value of "--kubelet-client-certificate" and "--
kubelet-client-key" to an Approved Organizational Certificate and key pair.

## 1.67 CNTR-K8-002700 Kubernetes must remove old components after updated versions have been installed. (Manual)

Level: CAT II

Remove any old pods that are using older images. On the Control Plane, run the
command: kubectl delete pod podname (Note: "podname" is the name of the pod to
delete.)

## 1.68 CNTR-K8-002720 Kubernetes must contain the latest updates as authorized by IAVMs, CTOs, DTMs, and STIGs. (Manual)

Level: CAT II

Upgrade Kubernetes to the supported version. Institute and adhere to the policies and
procedures to ensure that patches are consistently applied within the time allowed.

## 1.69 CNTR-K8-003110 The Kubernetes component manifests must be owned by root. (Automated)

Level: CAT II

Change the ownership of the manifest files to root: root by executing the command:

```text
chown root:root /etc/kubernetes/manifests/*
```

## 1.70 CNTR-K8-003120 The Kubernetes component etcd must be owned by etcd. (Automated)

Level: CAT II

Change the ownership of the manifest files to etcd:etcd by executing the command:

```text
chown etcd:etcd /var/lib/etcd/*
```

## 1.71 CNTR-K8-003130 The Kubernetes conf files must be owned by root. (Manual)

Level: CAT II

Change the ownership of the conf files to root: root by executing the command:

```text
chown root:root /etc/kubernetes/admin.conf
chown root:root /etc/kubernetes/scheduler.conf
chown root:root /etc/kubernetes/controller-manager.conf
```

## 1.72 CNTR-K8-003140 The Kubernetes Kube Proxy kubeconfig must have file permissions set to 644 or more restrictive. (Manual)

Level: CAT II

Change the permissions of the Kube Proxy to "644" by executing the command:

```text
chmod 644 <location from kubeconfig>.
```

## 1.73 CNTR-K8-003150 The Kubernetes Kube Proxy kubeconfig must be owned by root. (Manual)

Level: CAT II

Change the ownership of the Kube Proxy to root:root by executing the command:

```text
chown root:root <location from kubeconfig>.
```

## 1.74 CNTR-K8-003160 The Kubernetes Kubelet certificate authority file must have file permissions set to 644 or more restrictive. (Manual)

Level: CAT II

On the Control Plane, run the command:

```text
ps -ef | grep kubelet
```

Remove the "--client-ca-file" option.
Note the path to the config file (identified by --config).
Run the command:

```text
grep -i clientCAFile <path_to_config_file>
```

Note the path to the client ca file.
Run the command:

```text
chmod 644 <path_to_client_ca_file>
```

## 1.75 CNTR-K8-003170 The Kubernetes Kubelet certificate authority must be owned by root. (Manual)

Level: CAT II

On the Control Plane, run the command:

```text
ps -ef | grep kubelet
```

Remove the "client-ca-file" option.
Note the path to the config file (identified by --config).
Run the command:

```text
grep -i clientCAFile <path_to_config_file>
```

Note the path to the client ca file.
Run the command:

```text
chown root:root <path_to_client_ca_file>
```

## 1.76 CNTR-K8-003180 The Kubernetes component PKI must be owned by root. (Automated)

Level: CAT II

Change the ownership of the PKI to root: root by executing the command:

```text
chown -R root:root /etc/kubernetes/pki/
```

## 1.77 CNTR-K8-003190 The Kubernetes kubelet KubeConfig must have file permissions set to 644 or more restrictive. (Automated)

Level: CAT II

Change the permissions of the Kubelet to "644" by executing the command:

```text
chmod 644 /etc/kubernetes/kubelet.conf
```

## 1.78 CNTR-K8-003200 The Kubernetes kubelet KubeConfig file must be owned by root. (Automated)

Level: CAT II

Change the ownership of the kubelet.conf to root: root by executing the command:

```text
chown root:root /etc/kubernetes/kubelet.conf
```

## 1.79 CNTR-K8-003210 The Kubernetes kubeadm.conf must be owned by root. (Manual)

Level: CAT II

Change the ownership of the kubeadm.conf to root: root by executing the command:

```text
chown root:root <kubeadm.conf path>
```

## 1.80 CNTR-K8-003220 The Kubernetes kubeadm.conf must have file permissions set to 644 or more restrictive. (Manual)

Level: CAT II

Change the permissions of kubeadm.conf to "644" by executing the command:

```text
chmod 644 <kubeadm.conf path>
```

## 1.81 CNTR-K8-003230 The Kubernetes kubelet config must have file permissions set to 644 or more restrictive. (Automated)

Level: CAT II

Change the permissions of the config.yaml to "644" by executing the command:

```text
chmod 644 /var/lib/kubelet/config.yaml
```

## 1.82 CNTR-K8-003240 The Kubernetes kubelet config must be owned by root. (Automated)

Level: CAT II

Change the ownership of the kubelet config to "root: root" by executing the command:

```text
chown root:root /var/lib/kubelet/config.yaml
```

## 1.83 CNTR-K8-003260 The Kubernetes etcd must have file permissions set to 644 or more restrictive. (Manual)

Level: CAT II

Change the permissions of the manifest files to "644" by executing the command:

```text
chmod -R 644 /var/lib/etcd/*
```

## 1.84 CNTR-K8-003270 The Kubernetes admin kubeconfig must have file permissions set to 644 or more restrictive. (Automated)

Level: CAT II

Change the permissions of the conf files to "644" by executing the command:

```text
chmod 644 /etc/kubernetes/admin.conf
chmod 644 /etc/kubernetes/scheduler.conf
chmod 644 /etc/kubernetes/controller-manager.conf
```

## 1.85 CNTR-K8-003280 Kubernetes API Server audit logs must be enabled. (Manual)

Level: CAT II

Edit the Kubernetes API Server manifest file in the /etc/kubernetes/manifests directory
on the Kubernetes Control Plane. Set the argument "--audit-policy-file" to "log file
directory".

## 1.86 CNTR-K8-003290 The Kubernetes API Server must be set to audit log max size. (Automated)

Level: CAT II

Edit the Kubernetes API Server manifest file in the /etc/kubernetes/manifests directory
on the Kubernetes Control Plane.
Set the value of "--audit-log-maxsize" to a minimum of "100".

## 1.87 CNTR-K8-003300 The Kubernetes API Server must be set to audit log maximum backup. (Automated)

Level: CAT II

Edit the Kubernetes API Server manifest file in the /etc/kubernetes/manifests directory
on the Kubernetes Control Plane. Set the value of "--audit-log-maxbackup" to a
minimum of "10".

## 1.88 CNTR-K8-003310 The Kubernetes API Server audit log retention must be set. (Automated)

Level: CAT II

Edit the Kubernetes API Server manifest file in the /etc/kubernetes/manifests directory
on the Kubernetes Control Plane. Set the value of "--audit-log-maxage" to a minimum of
"30".

## 1.89 CNTR-K8-003320 The Kubernetes API Server audit log path must be set. (Manual)

Level: CAT II

Edit the Kubernetes API Server manifest file in the /etc/kubernetes/manifests directory
on the Kubernetes Control Plane. Set the value of "--audit-log-path" to valid location.

## 1.90 CNTR-K8-003330 The Kubernetes PKI CRT must have file permissions set to 644 or more restrictive. (Manual)

Level: CAT II

Change the ownership of the cert files to "644" by executing the command:

```text
find /etc/kubernetes/pki -name "*.crt" | xargs chmod 644
```

## 1.91 CNTR-K8-003340 The Kubernetes PKI keys must have file permissions set to 600 or more restrictive. (Manual)

Level: CAT II

Change the ownership of the key files to "600" by executing the command:

```text
find /etc/kubernetes/pki -name "*.key" | xargs chmod 600
```
