# Remediation steps - CIS Kubernetes Benchmark v2.1.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1.1 Ensure that the API server pod specification file permissions are set to 600 or more restrictive (Automated)

Level: L1

Run the below command (based on the file location on your system) on the Control
Plane node. For example,

```text
chmod 600 /etc/kubernetes/manifests/kube-apiserver.yaml
```

## 1.1.2 Ensure that the API server pod specification file ownership is set to root:root (Automated)

Level: L1

Run the below command (based on the file location on your system) on the Control
Plane node. For example,

```text
chown root:root /etc/kubernetes/manifests/kube-apiserver.yaml
```

## 1.1.3 Ensure that the controller manager pod specification file permissions are set to 600 or more restrictive (Automated)

Level: L1

Run the below command (based on the file location on your system) on the Control
Plane node. For example,

```text
chmod 600 /etc/kubernetes/manifests/kube-controller-manager.yaml
```

## 1.1.4 Ensure that the controller manager pod specification file ownership is set to root:root (Automated)

Level: L1

Run the below command (based on the file location on your system) on the Control
Plane node. For example,

```text
chown root:root /etc/kubernetes/manifests/kube-controller-manager.yaml
```

## 1.1.5 Ensure that the scheduler pod specification file permissions are set to 600 or more restrictive (Automated)

Level: L1

Run the below command (based on the file location on your system) on the Control
Plane node. For example,

```text
chmod 600 /etc/kubernetes/manifests/kube-scheduler.yaml
```

## 1.1.6 Ensure that the scheduler pod specification file ownership is set to root:root (Automated)

Level: L1

Run the below command (based on the file location on your system) on the Control
Plane node. For example,

```text
chown root:root /etc/kubernetes/manifests/kube-scheduler.yaml
```

## 1.1.7 Ensure that the etcd pod specification file permissions are set to 600 or more restrictive (Automated)

Level: L1

Run the below command (based on the file location on your system) on the Control
Plane node. For example,

```text
chmod 600 /etc/kubernetes/manifests/etcd.yaml
```

## 1.1.8 Ensure that the etcd pod specification file ownership is set to root:root (Automated)

Level: L1

Run the below command (based on the file location on your system) on the Control
Plane node. For example,

```text
chown root:root /etc/kubernetes/manifests/etcd.yaml
```

## 1.1.9 Ensure that the Container Network Interface file permissions are set to 600 or more restrictive (Manual)

Level: L1

Run the below command (based on the file location on your system) on the Control
Plane node. For example,

```text
chmod 600 <path/to/cni/files>
```

## 1.1.10 Ensure that the Container Network Interface file ownership is set to root:root (Manual)

Level: L1

Run the below command (based on the file location on your system) on the Control
Plane node. For example,

```text
chown root:root <path/to/cni/files>
```

## 1.1.11 Ensure that the etcd data directory permissions are set to 700 or more restrictive (Automated)

Level: L1

On the etcd server node, get the etcd data directory, passed as an argument --data-
dir, from the below command:

```text
ps -ef | grep etcd
```

Run the below command (based on the etcd data directory found above). For example,

```text
chmod 700 /var/lib/etcd
```

## 1.1.12 Ensure that the etcd data directory ownership is set to etcd:etcd (Automated)

Level: L1

On the etcd server node, get the etcd data directory, passed as an argument --data-
dir, from the below command:

```text
ps -ef | grep etcd
```

Run the below command (based on the etcd data directory found above). For example,

```text
chown etcd:etcd /var/lib/etcd
```

## 1.1.13 Ensure that the default administrative credential file permissions are set to 600 (Automated)

Level: L1

Run the below command (based on the file location on your system) on the Control
Plane node. For example,

```text
chmod 600 /etc/kubernetes/admin.conf
```

On Kubernetes 1.29+ the super-admin.conf file should also be modified, if present.
For example,

```text
chmod 600 /etc/kubernetes/super-admin.conf
```

## 1.1.14 Ensure that the default administrative credential file ownership is set to root:root (Automated)

Level: L1

Run the below command (based on the file location on your system) on the Control
Plane node. For example,

```text
chown root:root /etc/kubernetes/admin.conf
```

On Kubernetes 1.29+ the super-admin.conf file should also be modified, if present. For
example,

```text
chown root:root /etc/kubernetes/super-admin.conf
```

## 1.1.15 Ensure that the scheduler.conf file permissions are set to 600 or more restrictive (Automated)

Level: L1

Run the below command (based on the file location on your system) on the Control
Plane node. For example,

```text
chmod 600 /etc/kubernetes/scheduler.conf
```

## 1.1.16 Ensure that the scheduler.conf file ownership is set to root:root (Automated)

Level: L1

Run the below command (based on the file location on your system) on the Control
Plane node. For example,

```text
chown root:root /etc/kubernetes/scheduler.conf
```

## 1.1.17 Ensure that the controller-manager.conf file permissions are set to 600 or more restrictive (Automated)

Level: L1

Run the below command (based on the file location on your system) on the Control
Plane node. For example,

```text
chmod 600 /etc/kubernetes/controller-manager.conf
```

## 1.1.18 Ensure that the controller-manager.conf file ownership is set to root:root (Automated)

Level: L1

Run the below command (based on the file location on your system) on the Control
Plane node. For example,

```text
chown root:root /etc/kubernetes/controller-manager.conf
```

## 1.1.19 Ensure that the Kubernetes PKI directory and file ownership is set to root:root (Automated)

Level: L1

Run the below command (based on the file location on your system) on the Control
Plane node. For example,

```text
chown -R root:root /etc/kubernetes/pki/
```

## 1.1.20 Ensure that the Kubernetes PKI certificate file permissions are set to 644 or more restrictive (Manual)

Level: L1

Run the below command (based on the file location on your system) on the Control
Plane node. For example,

```text
chmod -R 644 /etc/kubernetes/pki/*.crt
```

## 1.1.21 Ensure that the Kubernetes PKI key file permissions are set to 600 (Manual)

Level: L1

Run the below command (based on the file location on your system) on the Control
Plane node. For example,

```text
chmod -R 600 /etc/kubernetes/pki/*.key
```

## 1.2.1 Ensure that anonymous requests to the API server are restricted (Manual)

Level: L1

Option 1 — Structured authentication configuration
Add an anonymous section to the AuthenticationConfiguration file to restrict
anonymous access to only required endpoints:

```text
apiVersion: apiserver.config.k8s.io/v1beta1
kind: AuthenticationConfiguration
anonymous:
  enabled: true
  conditions:
    - path: /healthz
    - path: /livez
    - path: /readyz
```

Start the API server with --authentication-config pointing to this file. Remove
the --anonymous-auth flag if present.
Option 2 — Disable anonymous authentication entirely:
Edit the API server pod specification file ``/etc/kubernetes/manifests/kube-
apiserver.yaml` on the control plane node and set:

```text
--anonymous-auth=false
```

Ensure load balancer health checks and any bootstrap processes authenticate to the
API server.

## 1.2.2 Ensure that the --token-auth-file parameter is not set (Automated)

Level: L1

Follow the documentation and configure alternate mechanisms for authentication. Then,
edit the API server pod specification file /etc/kubernetes/manifests/kube-
apiserver.yaml on the master node and remove the --token-auth-
file=\<filename\> parameter.

## 1.2.3 Ensure that the DenyServiceExternalIPs is set (Manual)

Level: L1

Edit the API server pod specification file /etc/kubernetes/manifests/kube-
apiserver.yaml on the master node and append the Kubernetes API server flag --
enable-admission-plugins with the DenyServiceExternalIPs plugin. Note, the
Kubernetes API server flag --enable-admission-plugins takes a comma-delimited list of
admission control plugins to be enabled, even if they are in the list of plugins enabled by
default.

```text
kube-apiserver --enable-admission-plugins=DenyServiceExternalIPs
```

## 1.2.4 Ensure that the --kubelet-client-certificate and --kubelet- client-key arguments are set as appropriate (Automated)

Level: L1

Follow the Kubernetes documentation and set up the TLS connection between the
apiserver and kubelets. Then, edit API server pod specification file
/etc/kubernetes/manifests/kube-apiserver.yaml on the Control Plane node
and set the kubelet client certificate and key parameters as below.

```text
--kubelet-client-certificate=<path/to/client-certificate-file>
--kubelet-client-key=<path/to/client-key-file>
```

## 1.2.5 Ensure that the --kubelet-certificate-authority argument is set as appropriate (Automated)

Level: L1

Follow the Kubernetes documentation and setup the TLS connection between the
apiserver and kubelets. Then, edit the API server pod specification file
/etc/kubernetes/manifests/kube-apiserver.yaml on the Control Plane node
and set the --kubelet-certificate-authority parameter to the path to the cert
file for the certificate authority.

```text
--kubelet-certificate-authority=<ca-string>
```

## 1.2.6 Ensure that the --authorization-mode argument is not set to AlwaysAllow (Automated)

Level: L1

Edit the API server pod specification file /etc/kubernetes/manifests/kube-
apiserver.yaml on the Control Plane node and set the --authorization-mode
parameter to values other than AlwaysAllow. One such example could be as below.

```text
--authorization-mode=RBAC
```

## 1.2.7 Ensure that the --authorization-mode argument includes Node (Automated)

Level: L1

Edit the API server pod specification file /etc/kubernetes/manifests/kube-
apiserver.yaml on the Control Plane node and set the --authorization-mode
parameter to a value that includes Node.

```text
--authorization-mode=Node,RBAC
```

## 1.2.8 Ensure that the --authorization-mode argument includes RBAC (Automated)

Level: L1

Edit the API server pod specification file /etc/kubernetes/manifests/kube-
apiserver.yaml on the Control Plane node and set the --authorization-mode
parameter to a value that includes RBAC, for example:

```text
--authorization-mode=Node,RBAC
```

## 1.2.9 Ensure that the admission control plugin EventRateLimit is set (Manual)

Level: L1

Follow the Kubernetes documentation and set the desired limits in a configuration file.
Then, edit the API server pod specification file
/etc/kubernetes/manifests/kube-apiserver.yaml and set the below
parameters.

```text
--enable-admission-plugins=...,EventRateLimit,...
--admission-control-config-file=<path/to/configuration/file>
```

## 1.2.10 Ensure that the admission control plugin AlwaysAdmit is not set (Automated)

Level: L1

Edit the API server pod specification file /etc/kubernetes/manifests/kube-
apiserver.yaml on the Control Plane node and either remove the --enable-
admission-plugins parameter, or set it to a value that does not include
AlwaysAdmit.

## 1.2.11 Ensure that the admission control plugin AlwaysPullImages is set (Manual)

Level: L1

Edit the API server pod specification file /etc/kubernetes/manifests/kube-
apiserver.yaml on the Control Plane node and set the --enable-admission-
plugins parameter to include AlwaysPullImages.

```text
--enable-admission-plugins=...,AlwaysPullImages,...
```

## 1.2.12 Ensure that the admission control plugin ServiceAccount is set (Automated)

Level: L2

Follow the documentation and create ServiceAccount objects as per your
environment. Then, edit the API server pod specification file
/etc/kubernetes/manifests/kube-apiserver.yaml on the master node and
ensure that the --disable-admission-plugins parameter is set to a value that
does not include ServiceAccount.

## 1.2.13 Ensure that the admission control plugin NamespaceLifecycle is set (Automated)

Level: L2

Edit the API server pod specification file /etc/kubernetes/manifests/kube-
apiserver.yaml on the Control Plane node and set the --disable-admission-
plugins parameter to ensure it does not include NamespaceLifecycle.

## 1.2.14 Ensure that the admission control plugin NodeRestriction is set (Automated)

Level: L2

Follow the Kubernetes documentation and configure NodeRestriction plug-in on
kubelets. Then, edit the API server pod specification file
/etc/kubernetes/manifests/kube-apiserver.yaml on the master node and
set the --enable-admission-plugins parameter to a value that includes
NodeRestriction.

```text
--enable-admission-plugins=...,NodeRestriction,...
```

## 1.2.15 Ensure that the --profiling argument is set to false (Automated)

Level: L1

Edit the API server pod specification file /etc/kubernetes/manifests/kube-
apiserver.yaml on the Control Plane node and set the below parameter.

```text
--profiling=false
```

## 1.2.16 Ensure that the --audit-log-path argument is set (Automated)

Level: L1

Edit the API server pod specification file /etc/kubernetes/manifests/kube-
apiserver.yaml on the Control Plane node and set the --audit-log-path
parameter to a suitable path and file where you would like audit logs to be written, for
example:

```text
--audit-log-path=/var/log/apiserver/audit.log
```

## 1.2.17 Ensure that the --audit-log-maxage argument is set to 30 or as appropriate (Automated)

Level: L1

Edit the API server pod specification file /etc/kubernetes/manifests/kube-
apiserver.yaml on the Control Plane node and set the --audit-log-maxage
parameter to 30 or as an appropriate number of days:

```text
--audit-log-maxage=30
```

## 1.2.18 Ensure that the --audit-log-maxbackup argument is set to 10 or as appropriate (Automated)

Level: L1

Edit the API server pod specification file /etc/kubernetes/manifests/kube-
apiserver.yaml on the Control Plane node and set the --audit-log-maxbackup
parameter to 10 or to an appropriate value.

```text
--audit-log-maxbackup=10
```

## 1.2.19 Ensure that the --audit-log-maxsize argument is set to 100 or as appropriate (Automated)

Level: L1

Edit the API server pod specification file /etc/kubernetes/manifests/kube-
apiserver.yaml on the Control Plane node and set the --audit-log-maxsize
parameter to an appropriate size in MB. For example, to set it as 100 MB:

```text
--audit-log-maxsize=100
```

## 1.2.20 Ensure that the --request-timeout argument is set as appropriate (Manual)

Level: L1

Edit the API server pod specification file /etc/kubernetes/manifests/kube-
apiserver.yaml and set the below parameter as appropriate and if needed. For
example,

```text
--request-timeout=300s
```

## 1.2.21 Ensure that the --service-account-lookup argument is set to true (Automated)

Level: L1

Edit the API server pod specification file /etc/kubernetes/manifests/kube-
apiserver.yaml on the Control Plane node and set the below parameter.

```text
--service-account-lookup=true
```

Alternatively, you can delete the --service-account-lookup parameter from this
file so that the default takes effect.

## 1.2.22 Ensure that the --service-account-key-file argument is set as appropriate (Automated)

Level: L1

Edit the API server pod specification file /etc/kubernetes/manifests/kube-
apiserver.yaml on the Control Plane node and set the --service-account-
key-file parameter to the public key file for service accounts:

```text
--service-account-key-file=<filename>
```

## 1.2.23 Ensure that the --etcd-certfile and --etcd-keyfile arguments are set as appropriate (Automated)

Level: L1

Follow the Kubernetes documentation and set up the TLS connection between the
apiserver and etcd. Then, edit the API server pod specification file
/etc/kubernetes/manifests/kube-apiserver.yaml on the master node and
set the etcd certificate and key file parameters.

```text
--etcd-certfile=<path/to/client-certificate-file>
--etcd-keyfile=<path/to/client-key-file>
```

## 1.2.24 Ensure that the --tls-cert-file and --tls-private-key-file arguments are set as appropriate (Automated)

Level: L1

Follow the Kubernetes documentation and set up the TLS connection on the apiserver.
Then, edit the API server pod specification file
/etc/kubernetes/manifests/kube-apiserver.yaml on the master node and
set the TLS certificate and private key file parameters.

```text
--tls-cert-file=<path/to/tls-certificate-file>
--tls-private-key-file=<path/to/tls-key-file>
```

## 1.2.25 Ensure that the --client-ca-file argument is set as appropriate (Automated)

Level: L1

Follow the Kubernetes documentation and set up the TLS connection on the apiserver.
Then, edit the API server pod specification file
/etc/kubernetes/manifests/kube-apiserver.yaml on the master node and
set the client certificate authority file.

```text
--client-ca-file=<path/to/client-ca-file>
```

## 1.2.26 Ensure that the --etcd-cafile argument is set as appropriate (Automated)

Level: L1

Follow the Kubernetes documentation and set up the TLS connection between the
apiserver and etcd. Then, edit the API server pod specification file
/etc/kubernetes/manifests/kube-apiserver.yaml on the master node and
set the etcd certificate authority file parameter.

```text
--etcd-cafile=<path/to/ca-file>
```

## 1.2.27 Ensure that the --encryption-provider-config argument is set as appropriate (Manual)

Level: L1

Follow the Kubernetes documentation and configure a EncryptionConfig file. Then,
edit the API server pod specification file /etc/kubernetes/manifests/kube-
apiserver.yaml on the master node and set the --encryption-provider-
config parameter to the path of that file:

```text
--encryption-provider-config=</path/to/EncryptionConfig/File>
```

## 1.2.28 Ensure that encryption providers are appropriately configured (Manual)

Level: L1

Follow the Kubernetes documentation and configure a EncryptionConfig file. In this
file, choose aescbc, kms, or secretbox as the encryption provider.

## 1.2.29 Ensure that the API Server only makes use of Strong Cryptographic Ciphers (Manual)

Level: L1

Edit the API server pod specification file /etc/kubernetes/manifests/kube-apiserver.yaml
on the Control Plane node and set the below parameter with this full set of values or the
cipher suite that your org is specifically utilizing.

```text
--tls-cipher-suites=TLS_AES_128_GCM_SHA256,TLS_AES_256_GCM_SHA384,TLS_CHACHA20_POLY1305_SHA256,TLS_ECDHE_ECDSA_WITH_AES_128_GCM_SHA256,TLS_ECDHE_ECDSA_WITH_AES_256_GCM_SHA384,TLS_ECDHE_ECDSA_WITH_CHACHA20_POLY1305,TLS_ECDHE_ECDSA_WITH_CHACHA20_POLY1305_SHA256,TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256,TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384,TLS_ECDHE_RSA_WITH_CHACHA20_POLY1305,TLS_ECDHE_RSA_WITH_CHACHA20_POLY1305_SHA256
```

## 1.2.30 Ensure that the --service-account-extend-token-expiration parameter is set to false (Automated)

Level: L1

Edit the API server pod specification file /etc/kubernetes/manifests/kube-apiserver.yaml
on the Control Plane node and set the --service-account-extend-token-expiration
parameter to false.

```text
--service-account-extend-token-expiration=false
```

## 1.3.1 Ensure that the --terminated-pod-gc-threshold argument is set as appropriate (Manual)

Level: L1

Edit the Controller Manager pod specification file
/etc/kubernetes/manifests/kube-controller-manager.yaml on the Control
Plane node and set the --terminated-pod-gc-threshold to an appropriate
threshold, for example:

```text
--terminated-pod-gc-threshold=10
```

## 1.3.2 Ensure that the --profiling argument is set to false (Automated)

Level: L1

Edit the Controller Manager pod specification file
/etc/kubernetes/manifests/kube-controller-manager.yaml on the Control
Plane node and set the below parameter.

```text
--profiling=false
```

## 1.3.3 Ensure that the --use-service-account-credentials argument is set to true (Automated)

Level: L1

Edit the Controller Manager pod specification file
/etc/kubernetes/manifests/kube-controller-manager.yaml on the Control
Plane node to set the below parameter.

```text
--use-service-account-credentials=true
```

## 1.3.4 Ensure that the --service-account-private-key-file argument is set as appropriate (Automated)

Level: L1

Edit the Controller Manager pod specification file
/etc/kubernetes/manifests/kube-controller-manager.yaml on the Control
Plane node and set the --service-account-private-key-file parameter to the
private key file for service accounts.

```text
--service-account-private-key-file=<filename>
```

## 1.3.5 Ensure that the --root-ca-file argument is set as appropriate (Automated)

Level: L1

Edit the Controller Manager pod specification file
/etc/kubernetes/manifests/kube-controller-manager.yaml on the Control
Plane node and set the --root-ca-file parameter to the certificate bundle file`.

```text
--root-ca-file=<path/to/file>
```

## 1.3.6 Ensure that the RotateKubeletServerCertificate argument is set to true (Automated)

Level: L1

Edit the Controller Manager pod specification file
/etc/kubernetes/manifests/kube-controller-manager.yaml on the Control
Plane node and set the --feature-gates parameter to include
RotateKubeletServerCertificate=true.

```text
--feature-gates=RotateKubeletServerCertificate=true
```

## 1.3.7 Ensure that the --bind-address argument is set to 127.0.0.1 (Automated)

Level: L1

Edit the Controller Manager pod specification file
/etc/kubernetes/manifests/kube-controller-manager.yaml on the Control
Plane node and ensure the correct value for the --bind-address parameter

## 1.4.1 Ensure that the --profiling argument is set to false (Automated)

Level: L1

Edit the Scheduler pod specification file /etc/kubernetes/manifests/kube-
scheduler.yaml file on the Control Plane node and set the below parameter.

```text
--profiling=false
```

## 1.4.2 Ensure that the --bind-address argument is set to 127.0.0.1 (Automated)

Level: L1

Edit the Scheduler pod specification file /etc/kubernetes/manifests/kube-
scheduler.yaml on the Control Plane node and ensure the correct value for the --
bind-address parameter

## 2.1 Ensure that the --cert-file and --key-file arguments are set as appropriate (Automated)

Level: L1

Follow the etcd service documentation and configure TLS encryption.
Then, edit the etcd pod specification file /etc/kubernetes/manifests/etcd.yaml
on the master node and set the below parameters.

```text
--cert-file=</path/to/ca-file>
--key-file=</path/to/key-file>
```

## 2.2 Ensure that the --client-cert-auth argument is set to true (Automated)

Level: L1

Edit the etcd pod specification file /etc/kubernetes/manifests/etcd.yaml on
the master node and set the below parameter.

```text
--client-cert-auth="true"
```

## 2.3 Ensure that the --auto-tls argument is not set to true (Automated)

Level: L1

Edit the etcd pod specification file /etc/kubernetes/manifests/etcd.yaml on
the master node and either remove the --auto-tls parameter or set it to false.

```text
--auto-tls=false
```

## 2.4 Ensure that the --peer-cert-file and --peer-key-file arguments are set as appropriate (Automated)

Level: L1

Follow the etcd service documentation and configure peer TLS encryption as
appropriate for your etcd cluster.
Then, edit the etcd pod specification file /etc/kubernetes/manifests/etcd.yaml
on the master node and set the below parameters.

```text
--peer-client-file=</path/to/peer-cert-file>
--peer-key-file=</path/to/peer-key-file>
```

## 2.5 Ensure that the --peer-client-cert-auth argument is set to true (Automated)

Level: L1

Edit the etcd pod specification file /etc/kubernetes/manifests/etcd.yaml on
the master node and set the below parameter.

```text
--peer-client-cert-auth=true
```

## 2.6 Ensure that the --peer-auto-tls argument is not set to true (Automated)

Level: L1

Edit the etcd pod specification file /etc/kubernetes/manifests/etcd.yaml on
the master node and either remove the --peer-auto-tls parameter or set it to
false.

```text
--peer-auto-tls=false
```

## 2.7 Ensure that a unique Certificate Authority is used for etcd (Manual)

Level: L2

Follow the etcd documentation and create a dedicated certificate authority setup for the
etcd service.
Then, edit the etcd pod specification file /etc/kubernetes/manifests/etcd.yaml
on the master node and set the below parameter.

```text
--trusted-ca-file=</path/to/ca-file>
```

## 3.1.1 Client certificate authentication should not be used for users (Manual)

Level: L1

Alternative mechanisms provided by Kubernetes such as the use of OIDC should be
implemented in place of client certificates.

## 3.1.2 Service account token authentication should not be used for users (Manual)

Level: L1

Alternative mechanisms provided by Kubernetes such as the use of OIDC should be
implemented in place of service account tokens.

## 3.1.3 Bootstrap token authentication should not be used for users (Manual)

Level: L1

Alternative mechanisms provided by Kubernetes such as the use of OIDC should be
implemented in place of bootstrap tokens.

## 3.2.1 Ensure that a minimal audit policy is created (Manual)

Level: L1

Create an audit policy file for your cluster.

## 3.2.2 Ensure that the audit policy covers key security concerns (Manual)

Level: L2

Consider modification of the audit policy in use on the cluster to include these items, at
a minimum.

## 4.1.1 Ensure that the kubelet service file permissions are set to 600 or more restrictive (Automated)

Level: L1

Run the below command (based on the file location on your system) on the each worker
node. For example,

```text
chmod 600 /etc/systemd/system/kubelet.service.d/kubeadm.conf
```

## 4.1.2 Ensure that the kubelet service file ownership is set to root:root (Automated)

Level: L1

Run the below command (based on the file location on your system) on the each worker
node. For example,

```text
chown root:root /etc/systemd/system/kubelet.service.d/kubeadm.conf
```

## 4.1.3 If proxy kubeconfig file exists ensure permissions are set to 600 or more restrictive (Manual)

Level: L1

Run the below command (based on the file location on your system) on the each worker
node. For example,

```text
chmod 600 <proxy kubeconfig file>
```

## 4.1.4 If proxy kubeconfig file exists ensure ownership is set to root:root (Manual)

Level: L1

Run the below command (based on the file location on your system) on the each worker
node. For example,

```text
chown root:root <proxy kubeconfig file>
```

## 4.1.5 Ensure that the --kubeconfig kubelet.conf file permissions are set to 600 or more restrictive (Automated)

Level: L1

Run the below command (based on the file location on your system) on the each worker
node. For example,

```text
chmod 600 /etc/kubernetes/kubelet.conf
```

## 4.1.6 Ensure that the --kubeconfig kubelet.conf file ownership is set to root:root (Automated)

Level: L1

Run the below command (based on the file location on your system) on the each worker
node. For example,

```text
chown root:root /etc/kubernetes/kubelet.conf
```

## 4.1.7 Ensure that the certificate authorities file permissions are set to 644 or more restrictive (Manual)

Level: L1

Run the following command to modify the file permissions of the --client-ca-file

```text
chmod 644 <filename>
```

## 4.1.8 Ensure that the client certificate authorities file ownership is set to root:root (Manual)

Level: L1

Run the following command to modify the ownership of the --client-ca-file.

```text
chown root:root <filename>
```

## 4.1.9 If the kubelet config.yaml configuration file is being used validate permissions set to 600 or more restrictive (Automated)

Level: L1

Run the following command (using the config file location identified in the Audit step)

```text
chmod 600 /var/lib/kubelet/config.yaml
```

## 4.1.10 If the kubelet config.yaml configuration file is being used validate file ownership is set to root:root (Automated)

Level: L1

Run the following command (using the config file location identied in the Audit step)

```text
chown root:root /etc/kubernetes/kubelet.conf
```

## 4.1.11 Ensure that the kubelet drop-in configuration directory and files have restrictive permissions (Automated)

Level: L1

```text
# Set directory permissions
chown root:root /etc/kubernetes/kubelet.conf.d
chmod 755 /etc/kubernetes/kubelet.conf.d
# Set file permissions
chown root:root /etc/kubernetes/kubelet.conf.d/*.conf
chmod 644 /etc/kubernetes/kubelet.conf.d/*.conf
```

## 4.2.1 Ensure that the --anonymous-auth argument is set to false (Automated)

Level: L1

If using a Kubelet config file, edit the file to set authentication: anonymous:
enabled to false.
If using executable arguments, edit the kubelet service file
/etc/kubernetes/kubelet.conf on each worker node and set the below
parameter in KUBELET_SYSTEM_PODS_ARGS variable.

```text
--anonymous-auth=false
```

Based on your system, restart the kubelet service. For example:

```text
systemctl daemon-reload
systemctl restart kubelet.service
```

## 4.2.2 Ensure that the --authorization-mode argument is not set to AlwaysAllow (Automated)

Level: L1

If using a Kubelet config file, edit the file to set authorization: mode to Webhook.
If using executable arguments, edit the kubelet service file
/etc/kubernetes/kubelet.conf on each worker node and set the below
parameter in KUBELET_AUTHZ_ARGS variable.

```text
--authorization-mode=Webhook
```

Based on your system, restart the kubelet service. For example:

```text
systemctl daemon-reload
systemctl restart kubelet.service
```

## 4.2.3 Ensure that the --client-ca-file argument is set as appropriate (Automated)

Level: L1

If using a Kubelet config file, edit the file to set authentication: x509:
clientCAFile to the location of the client CA file.
If using command line arguments, edit the kubelet service file
/etc/kubernetes/kubelet.conf on each worker node and set the below
parameter in KUBELET_AUTHZ_ARGS variable.

```text
--client-ca-file=<path/to/client-ca-file>
```

Based on your system, restart the kubelet service. For example:

```text
systemctl daemon-reload
systemctl restart kubelet.service
```

## 4.2.4 Verify that if defined, readOnlyPort is set to 0 (Manual)

Level: L1

If using a Kubelet config file, edit the file to set readOnlyPort to 0.
If using command line arguments, edit the kubelet service file
/etc/kubernetes/kubelet.conf on each worker node and set the below
parameter in KUBELET_SYSTEM_PODS_ARGS variable.

```text
--read-only-port=0
```

Based on your system, restart the kubelet service. For example:

```text
systemctl daemon-reload
systemctl restart kubelet.service
```

## 4.2.5 Ensure that the --streaming-connection-idle-timeout argument is not set to 0 (Manual)

Level: L1

If using a Kubelet config file, edit the file to set streamingConnectionIdleTimeout
to a value other than 0.
If using command line arguments, edit the kubelet service file
/etc/kubernetes/kubelet.conf on each worker node and set the below
parameter in KUBELET_SYSTEM_PODS_ARGS variable.

```text
--streaming-connection-idle-timeout=5m
```

Based on your system, restart the kubelet service. For example:

```text
systemctl daemon-reload
systemctl restart kubelet.service
```

## 4.2.6 Ensure that the --make-iptables-util-chains argument is set to true (Automated)

Level: L1

If using a Kubelet config file, edit the file to set makeIPTablesUtilChains: true.
If using command line arguments, edit the kubelet service file
/etc/kubernetes/kubelet.conf on each worker node and remove the --make-
iptables-util-chains argument from the KUBELET_SYSTEM_PODS_ARGS
variable.
Based on your system, restart the kubelet service. For example:

```text
systemctl daemon-reload
systemctl restart kubelet.service
```

## 4.2.7 Ensure that the --hostname-override argument is not set (Manual)

Level: L1

Edit the kubelet service file /etc/systemd/system/kubelet.service.d/10-
kubeadm.conf on each worker node and remove the --hostname-override
argument from the KUBELET_SYSTEM_PODS_ARGS variable.
Based on your system, restart the kubelet service. For example:

```text
systemctl daemon-reload
systemctl restart kubelet.service
```

## 4.2.8 Ensure that the eventRecordQPS argument is set to a level which ensures appropriate event capture (Manual)

Level: L2

If using a Kubelet config file, edit the file to set eventRecordQPS: to an appropriate
level.
If using command line arguments, edit the kubelet service file
/etc/systemd/system/kubelet.service.d/10-kubeadm.conf on each worker
node and set the below parameter in KUBELET_ARGS variable.
Based on your system, restart the kubelet service. For example:

```text
systemctl daemon-reload
systemctl restart kubelet.service
```

## 4.2.9 Ensure that the --tls-cert-file and --tls-private-key-file arguments are set as appropriate (Manual)

Level: L1

If using a Kubelet config file, edit the file to set tlsCertFile to the location of the certificate
file to use to identify this Kubelet, and tlsPrivateKeyFile to the location of the
corresponding private key file.
If using command line arguments, edit the kubelet service file
/etc/kubernetes/kubelet.conf on each worker node and set the below parameters in
KUBELET_CERTIFICATE_ARGS variable.
--tls-cert-file=\<path/to/tls-certificate-file\> --tls-private-key-file=\<path/to/tls-key-file\>
Based on your system, restart the kubelet service. For example:

```text
systemctl daemon-reload
systemctl restart kubelet.service
```

## 4.2.10 Ensure that the --rotate-certificates argument is not set to false (Automated)

Level: L1

If using a Kubelet config file, edit the file to add the line rotateCertificates: true
or remove it altogether to use the default value.
If using command line arguments, edit the kubelet service file
/etc/kubernetes/kubelet.conf on each worker node and remove --rotate-
certificates=false argument from the KUBELET_CERTIFICATE_ARGS variable or
set --rotate-certificates=true .
Based on your system, restart the kubelet service. For example:

```text
systemctl daemon-reload
systemctl restart kubelet.service
```

## 4.2.11 Verify that the RotateKubeletServerCertificate argument is set to true (Manual)

Level: L1

Edit the kubelet service file /etc/kubernetes/kubelet.conf on each worker node
and set the below parameter in KUBELET_CERTIFICATE_ARGS variable.

```text
--feature-gates=RotateKubeletServerCertificate=true
```

Based on your system, restart the kubelet service. For example:

```text
systemctl daemon-reload
systemctl restart kubelet.service
```

## 4.2.12 Ensure that the Kubelet only makes use of Strong Cryptographic Ciphers (Manual)

Level: L1

If using a Kubelet config file, edit the file to set tlsCipherSuites: to
TLS_ECDHE_ECDSA_WITH_AES_128_GCM_SHA256,TLS_ECDHE_RSA_WITH_AES_1
28_GCM_SHA256,TLS_ECDHE_ECDSA_WITH_CHACHA20_POLY1305,TLS_ECDHE_R
SA_WITH_AES_256_GCM_SHA384,TLS_ECDHE_RSA_WITH_CHACHA20_POLY1305,
TLS_ECDHE_ECDSA_WITH_AES_256_GCM_SHA384 or to a subset of these values.
If using executable arguments, edit the kubelet service file
/etc/kubernetes/kubelet.conf on each worker node and set the --tls-
cipher-suites parameter as follows, or to a subset of these values.

```text
 --tls-cipher-suites=TLS_ECDHE_ECDSA_WITH_AES_128_GCM_SHA256,TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256,TLS_ECDHE_ECDSA_WITH_CHACHA20_POLY1305,TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384,TLS_ECDHE_RSA_WITH_CHACHA20_POLY1305,TLS_ECDHE_ECDSA_WITH_AES_256_GCM_SHA384
```

Based on your system, restart the kubelet service. For example:

```text
systemctl daemon-reload
systemctl restart kubelet.service
```

## 4.2.13 Ensure that a limit is set on pod PIDs (Manual)

Level: L1

Decide on an appropriate level for this parameter and set it, either via the --pod-max-
pids command line parameter or the PodPidsLimit configuration file setting.

## 4.2.14 Ensure that the --seccomp-default parameter is set to true (Manual)

Level: L1

Set the parameter, either via the --seccomp-default command line parameter or the
seccompDefault configuration file setting.

## 4.3.1 Ensure that the kube-proxy metrics service is bound to localhost (Manual)

Level: L1

Modify or remove any values which bind the metrics service to a non-localhost address

## 5.1.1 Ensure that the cluster-admin role is only used where required (Manual)

Level: L1

Identify all clusterrolebindings to the cluster-admin role. Check if they are used and if
they need this role or if they could use a role with fewer privileges.
Where possible, first bind users to a lower privileged role and then remove the
clusterrolebinding to the cluster-admin role :

```text
kubectl delete clusterrolebinding [name]
```

## 5.1.2 Minimize access to secrets (Manual)

Level: L1

Where possible, restrict access to secret objects in the cluster by removing get, list, and
watch permissions.

## 5.1.3 Minimize wildcard use in Roles and ClusterRoles (Manual)

Level: L1

Where possible replace any use of wildcards in ClusterRoles and Roles with specific
objects or actions.

## 5.1.4 Minimize access to create pods (Manual)

Level: L1

Where possible, remove create access to pod objects in the cluster.

## 5.1.5 Ensure that default service accounts are not actively used. (Manual)

Level: L1

Create explicit service accounts wherever a Kubernetes workload requires specific
access to the Kubernetes API server.
Modify the configuration of each default service account to include this value

```text
automountServiceAccountToken: false
```

## 5.1.6 Ensure that Service Account Tokens are only mounted where necessary (Manual)

Level: L1

Modify the definition of pods and service accounts which do not need to mount service
account tokens to disable it.

## 5.1.7 Avoid use of system:masters group (Manual)

Level: L1

Remove the system:masters group from all users in the cluster.

## 5.1.8 Limit use of the Bind, Impersonate and Escalate permissions in the Kubernetes cluster (Manual)

Level: L1

Where possible, remove the impersonate, bind, and escalate rights from subjects.

## 5.1.9 Minimize access to create persistent volumes (Manual)

Level: L1

Where possible, remove create access to PersistentVolume objects in the cluster.

## 5.1.10 Minimize access to the proxy sub-resource of nodes (Manual)

Level: L1

Where possible, remove access to the proxy sub-resource of node objects.

## 5.1.11 Minimize access to the approval sub-resource of certificatesigningrequests objects (Manual)

Level: L1

Where possible, remove access to the approval sub-resource of
CertificateSigningRequests objects.

## 5.1.12 Minimize access to webhook configuration objects (Manual)

Level: L1

Where possible, remove access to the validatingwebhookconfigurations or
mutatingwebhookconfigurations objects

## 5.1.13 Minimize access to the service account token creation (Manual)

Level: L1

Where possible, remove access to the token sub-resource of serviceaccount
objects.

## 5.1.14 Ensure that access to the Kubelet API uses fine-grained subresources instead of nodes/proxy where possible (Manual)

Level: L2

For each principal that does not require access to command execution endpoints,
create a ClusterRole granting only the required fine-grained subresources.

## 5.2.1 Ensure that the cluster has at least one active policy control mechanism in place (Manual)

Level: L1

Ensure that either Pod Security Admission or an external policy control system is in
place for every namespace which contains user workloads.

## 5.2.2 Minimize the admission of privileged containers (Manual)

Level: L1

Add policies to each namespace in the cluster which has user workloads to restrict the
admission of privileged containers.

## 5.2.3 Minimize the admission of containers wishing to share the host process ID namespace (Manual)

Level: L1

Configure the Admission Controller to restrict the admission of hostPID containers.

## 5.2.4 Minimize the admission of containers wishing to share the host IPC namespace (Manual)

Level: L1

Add policies to each namespace in the cluster which has user workloads to restrict the
admission of hostIPC containers.

## 5.2.5 Minimize the admission of containers wishing to share the host network namespace (Manual)

Level: L1

Add policies to each namespace in the cluster which has user workloads to restrict the
admission of hostNetwork containers.

## 5.2.6 Minimize the admission of containers with allowPrivilegeEscalation (Manual)

Level: L1

Add policies to each namespace in the cluster which has user workloads to restrict the
admission of containers with securityContext: allowPrivilegeEscalation:
true

## 5.2.7 Minimize the admission of root containers (Manual)

Level: L2

Create a policy for each namespace in the cluster, ensuring that either
MustRunAsNonRoot or MustRunAs with the range of UIDs not including 0, is set.
Alternatively, require pods to set hostUsers: false to enable user namespaces.
User namespaces require Linux kernel 6.3+ and a compatible container runtime
(containerd 2.0+ or CRI-O 1.25+).

## 5.2.8 Minimize the admission of containers with the NET_RAW capability (Manual)

Level: L1

Add policies to each namespace in the cluster which has user workloads to restrict the
admission of containers with the NET_RAW capability.

## 5.2.9 Minimize the admission of containers with capabilities assigned (Manual)

Level: L2

Review the use of capabilities in applications running on your cluster. Where a
namespace contains applications which do not require any Linux capabilities to operate
consider adding a policy which forbids the admission of containers which do not drop all
capabilities.

## 5.2.10 Minimize the admission of Windows HostProcess Containers (Manual)

Level: L1

Add policies to each namespace in the cluster which has user workloads to restrict the
admission of hostProcess containers.

## 5.2.11 Minimize the admission of HostPath volumes (Manual)

Level: L1

Add policies to each namespace in the cluster which has user workloads to restrict the
admission of containers which use hostPath volumes.

## 5.2.12 Minimize the admission of containers which use HostPorts (Manual)

Level: L1

Add policies to each namespace in the cluster which has user workloads to restrict the
admission of containers which use hostPort sections.

## 5.2.13 Minimize the admission of containers which have unmasked procmounts (Manual)

Level: L1

Add policies to each namespace in the cluster which has user workloads to restrict the
admission of containers which have unmasked procMount sections.

## 5.3.1 Ensure that the CNI in use supports Network Policies (Manual)

Level: L1

If the CNI plugin in use does not support network policies, consideration should be
given to making use of a different plugin, or finding an alternate mechanism for
restricting traffic in the Kubernetes cluster.

## 5.3.2 Ensure that all Namespaces have Network Policies defined (Manual)

Level: L2

Follow the documentation and create NetworkPolicy objects as you need them.

## 5.4.1 Prefer using secrets as files over secrets as environment variables (Manual)

Level: L2

If possible, rewrite application code to read secrets from mounted secret files, rather
than from environment variables.

## 5.4.2 Consider external secret storage (Manual)

Level: L2

Refer to the secrets management options offered by your cloud provider or a third-party
secrets management solution.

## 5.5.1 Configure Image Provenance using ImagePolicyWebhook admission controller (Manual)

Level: L2

Follow the Kubernetes documentation and setup image provenance.

## 5.6.1 Create administrative boundaries between resources using namespaces (Manual)

Level: L1

Follow the documentation and create namespaces for objects in your deployment as
you need them.

## 5.6.2 Ensure that the seccomp profile is set to docker/default in your pod definitions (Manual)

Level: L2

Use security context to enable the docker/default seccomp profile in your pod
definitions. An example is as below:

```text
securityContext:
  seccompProfile:
    type: RuntimeDefault
```

## 5.6.3 Apply Security Context to Your Pods and Containers (Manual)

Level: L2

Follow the Kubernetes documentation and apply security contexts to your pods. For a
suggested list of security contexts, you may refer to the CIS Security Benchmark for
Docker Containers.

## 5.6.4 The default namespace should not be used (Manual)

Level: L2

Ensure that namespaces are created to allow for appropriate segregation of Kubernetes
resources and that all new resources are created in a specific namespace.
