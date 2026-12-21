# Remediation steps - CIS Red Hat OpenShift Virtual Machine Extension Benchmark v1.0.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 Restrict GPU and USB pass through to approved devices (Manual)

Level: L1

Enforcing limitations to the passthroughof approved devices protects against the
introduction of a malicious or unknown device to the system. The system administrator
can remove the unwanted devices by patching the HCO object.

```text
      {
"mediatedDevices": [
  {
    "mdevNameSelector": "DEVICE_A",
    "resourceName": "vendor.com/DEVICE_A"
  }
],
"pciHostDevices": [
  {
    "externalResourceProvider": true,
    "pciDeviceSelector": "XXX:YYY",
    "resourceName": "vendor.com/DEVICE_B"
  },
  {
    "pciDeviceSelector": "NNN:MMM",
    "resourceName": "vendor.com/DEVICE_C"
  }
 ],
 "usbHostDevices": [
   {
     "resourceName": "kubevirt.io/storage",
     "selectors": [
       {
         "product": "0001",
         "vendor": "46f4"
       }
     ]
    }
  ]
```

If the first PCI device (the DEVICE_A at index 0, in bold) should not be permitted to be
passed through to a VM, here’s how to remove it:

```text
 $ oc patch hyperconverged kubevirt-hyperconverged -n openshift-cnv
 --type='json' -p='[
       {"op": "remove", "path":
 "/spec/permittedHostDevices/pciHostDevices/0"},
]'
```

To remove all permitted devices, use the following:

```text
$ oc patch hyperconverged kubevirt-hyperconverged -n openshift-cnv --type='json' -p='[
                 {"op": "remove", "path": "/spec/permittedHostDevices"},
]'
```

## 1.2 Enable nonRoot feature gate in OCPvirt prior to 4.18 (Automated)

Level: L1

Enable nonRoot and set its value to True.

```text
$ oc patch hyperconverged kubevirt-hyperconverged -n openshift-cnv
  --type='json' -p='[
    {"op": "replace", "path": "/spec/featureGates/nonRoot", "value":
    true },
 ]'
```

## 1.3 Disable persistentReservations feature gate (Automated)

Level: L1

Disable the persistent reservations feature by setting topersistentReservations
False for applicable hyperconverged resources.

```text
$ oc patch hyperconverged kubevirt-hyperconverged -n openshift-cnv --type='json' -p='[
{"op": "replace", "path": "/spec/featureGates/persistentReservation", "value": false },
]'
```

## 1.4 Disable downwardMetrics feature gate (Automated)

Level: L1

Set downwardMetrics to False

```text
$ oc patch hyperconverged kubevirt-hyperconverged -n openshift-cnv --type='json' -p='[
  {"op": "replace", "path": "/spec/featureGates/downwardMetrics",
  "value": false },
]'
```

## 1.5 Enforce the use of trusted registries using TLS (Automated)

Level: L1

Do not allow connections to insecure registries from hyperconverged resources. The
cluster administrator can remove any insecure registry:

```text
$ oc patch hyperconverged kubevirt-hyperconverged -n openshift-cnv --type='json' -p='[
{"op": "remove", "path": "/spec/storageImport/insecureRegistries"},
]'
```

## 1.6 Restrict patching operations in the annotations for Hyperconverged (Manual)

Level: L1

The annotations should be removed from the Hyperconverged. For example, by directly
editing the object with oc edit hyperconverged kubevirt-hyperconverged -n
openshift-cnv or by removing the annotation with the annotate command. Example:

```text
$ oc annotate --overwrite -n openshift-cnv hco
kubevirt-hyperconverged
'containerizeddataimporter.kubevirt.io/jsonpatch-'
```

## 1.7 Ensure KSM is disabled (Automated)

Level: L2

Disable the KSM feature.For example,by directly editing the object with oc edit
hyperconverged kubevirt-hyperconverged -n openshift-cnv and set the field to
false

## 1.8 Ensure kubevirt seccomp profile file permission is set to 700 or more restrictive (Automated)

Level: L1

Update the permissions on each node using chmod:

```text
$ oc exec <virt-handler-pod> -ti -n openshift-cnv -- chmod 700 /proc/1/root/var/lib/kubelet/seccomp/kubevirt/kubevirt.json
```

## 1.9 Ensure kubevirt cache directory permission is set to 755 or more restrictive (Automated)

Level: L1

Update the permissions on each virt-handller using :chmod

```text
$ oc exec <virt-handler-pod> -ti -n openshift-cnv -- chmod 755 /var/run/kubevirt-private
```

## 1.10 Restrict namespace administrator access to migration tools (Manual)

Level: L1

Remove access to virtualmachineinstancemigration and migrationpolicy objects create
in the cluster. Example: Remove create access given by the clusterRoleBinding for
the I migrationpolicy for the test user

```text
# Get all the users and service accounts who can create
migrationpolicies
$ oc adm policy who-can create migrationpolicy
Users: system:admin
..
Test
# Verify that the test user can create the migrationpolicy
$ oc auth can-i create migrationpolicies --as test
Warning: resource 'migrationpolicies' is not namespace scoped in group 'migrations.kubevirt.io'
yes
# Find out which rolebinding or clusterrolbinding associated to the
test user
$ oc get rolebindings,clusterrolebindings --all-namespaces -o
custom-columns='KIND:kind,NAMESPACE:metadata.namespace,NAME:metadata.n ame,SERVICE_ACCOUNTS:subjects[?(@.kind=="User")].name' |grep test ClusterRoleBinding <none>
migration-creator
test
# Inspect the cluster role binding
$ oc get clusterrolebindings migration-creator -oyaml
apiVersion: rbac.authorization.k8s.io/v1
kind: ClusterRoleBinding
metadata:
  annotations:
  kubectl.kubernetes.io/last-applied-configuration: | {"apiVersion":"rbac.authorization.k8s.io/v1","kind":"ClusterRoleBindin g","metadata":{"annotations":{},"name":"migration-creator"},"roleRef": {"apiGroup":"rbac.authorization.k8s.io","kind":"ClusterRole","name":"m igration-creator"},"subjects":[{"apiGroup":"rbac.authorization.k8s.io" ,"kind":"User","name":"test"},{"kind":"ServiceAccount","name":"test"," namespace":"default"}]}
  creationTimestamp: "2025-03-06T14:05:04Z"
  name: migration-creator
  resourceVersion: "1093678"
  uid: 96be5dc2-2b30-4734-b5ef-16d9342bbdbf
roleRef:
  apiGroup: rbac.authorization.k8s.io
  kind: ClusterRole
  name: migration-creator
subjects:
- apiGroup: rbac.authorization.k8s.io
  kind: User
  name: test
- kind: ServiceAccount
  name: test
  namespace: default
# Remove the cluster role binding
$ oc delete clusterrolebindings migration-creator clusterrolebinding.rbac.authorization.k8s.io "migration-creator"
deleted
# Re-verify that the test user cannot create the migrationpolicy
$ oc auth can-i create migrationpolicies --as test
Warning: resource 'migrationpolicies' is not namespace scoped in group 'migrations.kubevirt.io'
no
```

## 1.11 Restrict exec access to the pods (Manual)

Level: L1

Assign exec access to pods in the cluster only to approved administrators.

## 1.12 Restrict VNC access to cluster workloads (Manual)

Level: L1

Assign this RoleBinding only to users with approval to use it, otherwise remove
unapproved users.

## 1.13 Restrict access to create and modify the Virtual Machine Cluster Instance and Preference Types (Manual)

Level: L1

Assign create and update access only to approved
virtualmachineclusterinstancetypes objects in the cluster. Remove the create
and update permission from users who are not authorized to perform the actions.

## 1.14 Restrict update access to the CDI CR (Manual)

Level: L1

Assign update access only to approved cdi objects in the cluster.

## 2.1 Restrict pass through of GPUs and Host devices to the Virtual Machine (Manual)

Level: L1

Only enable approved devices which are trust-worthy and strictly necessary by the
workload. For example, if the first host device above (index 0, in bold) should not be
permitted to be passed through to a given VM, here’s how to remove it:

```text
$ oc patch vm <vm-name> --type='json' -p='[
     {"op": "remove", "path": "/spec/template/spec/domain/devices/hostDevices/0"},
]'
```

## 2.2 Disable overcommitting guest memory (Manual)

Level: L1

Stop any guest with this flag enabled and remove the flag before restarting. This flag
can be removed on a given VM with the following command:

```text
$ oc patch vm <vm-name> --type='json' -p='[
    {"op": "remove", "path": "/spec/template/spec/domain/resources/overcommitGuestOverhead"},
]'
```

## 3.1 Restrict access to cross datavolumes cloning (Manual)

Level: L1

Remove any rolebinding resources that grant unintended access across
namespaces.
Please refer to the latest OpenShift documentation for details on this process.

## 3.2 Disable Shareable disks (Automated)

Level: L1

Remove the shareable flag from any diskwhere it is found. For example, to remove the
shareable flag on the first disk (index 0) of a given VM, this command can be used:

```text
$ oc patch vm <vm-name> --type='json' -p='[
    {"op": "remove", "path": "/spec/template/spec/domain/devices/disks/0/shareable"},
]'
```

To set a shareable flag to false on every disk, this (experimental) command can be
used:

```text
$ oc get vm <vm-name> -o json | jq '.spec.template.spec.domain.devices.disks[] += {"shareable":false}' |
oc apply -f -
```

## 3.3 Ensure errorPolicy is not set to ignore (Manual)

Level: L1

Remove the or set it to (default value) or  (suggested option errorPolicy stop report
for Windows Shared Cluster Filesystem). For example, to remove the errorPolicy
flag on the first disk (index 0) of a given VM, this command can be used:

```text
$ oc patch vm <vm-name> --type='json' -p='[
    {"op": "remove", "path": "/spec/template/spec/domain/devices/disks/0/errorPolicy"},
]'
```

To set an errorPolicy flag to stop on every disk, this (experimental) command can be
used:

```text
$ oc get vm <vm-name> -o json | jq '.spec.template.spec.domain.devices.disks[] += {"errorPolicy":"stop"}'
| oc apply -f -
```

## 4.1 Use dedicated VLANs to segment network traffic (Automated)

Level: L1

Use dedicated VLANs as required. Pleaserefer to the latest OpenShift documentation
for the appropriate networking provider. Documentation:SR-IOV CNI,VLAN with bridge
CNI,VLAN with OVN localnet.

## 4.2 Enable MAC spoof filtering (Automated)

Level: L1

Enable MAC-spoof filtering per the deployed networking provider instructions.
Instructions for Bridge CNI and SR-IOV CNI.

## 4.3 Use multi-network policies (Manual)

Level: L2

Follow the documentation linked below and create Multi-Network Policy objects as
you need them.
Note: A Multi-network Policy must match a VM and also the
NetworkAttachmentDefinition this VM is connected to.

## 5.1 Disable Intel Trusted Execution Technology (TXT) (Manual)

Level: L1

Disable TXT via the firmware settings of each worker node.

## 6.1 Disable nested virtualization (Manual)

Level: L1

Add the appropriate kernel arguments to the MachineConfigPools of the workers nodes
and reboot them. See
https://docs.redhat.com/en/documentation/openshift_container_platform/4.18/html/instal
lation _configuration/installing-customizing#installation-special-config-kargs_installing-
customizing

## 6.2 Enable vCPU metrics (Manual)

Level: L1

Enable the kernel option on all workernodes as documented in Chapter 1. Customizing
nodes | Red Hat Product Documentation

## 6.3 Ensure all CPU vulnerabilities are mitigated (Manual)

Level: L1

Add the appropriate kernel arguments to the MachineConfigPools of the workers nodes
and reboot them. See Documentation Chapter 1.Customizing nodes | Red Hat Product
Documentation
