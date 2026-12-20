# Remediation steps - CIS CockroachDB v25.x Benchmark v1.0.1

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 Obtain the binary from an official and trusted source and verify the SHA-256 sum after downloading. (Manual)

Level: L1

1. Reconfigure package pipelines
Update all package managers, automation scripts, and manual runbooks to download
CockroachDB binaries and tools only from:
https://binaries.cockroachdb.com/,
or
A vetted internal mirror that pulls from this official source.
2. Download CockroachDB from official source and verify checksum

```text
#Example: Linux ARM64; Adjust VERSION as needed
VERSION="v25.3.4"
wget "https://binaries.cockroachdb.com/cockroach-${VERSION}.linux-amd64.tgz" # for Linux x86_64 use "https://binaries.cockroachdb.com/cockroach-${VERSION}.linux-amd64.tgz"
wget "https://binaries.cockroachdb.com/cockroach-${VERSION}.linux-amd64.tgz.sha256sum" # for Linux x86_64 use "https://binaries.cockroachdb.com/cockroach-${VERSION}.linux-amd64.tgz.sha256sum"
# Verify checksum
sha256sum "cockroach-${VERSION}.linux-amd64.tgz"
cat "cockroach-${VERSION}.linux-amd64.tgz.sha256sum"
```

## 1.2 Ensure CockroachDB systemd Service Files Are Enabled (Manual)

Level: L1

For each initial node of your cluster, complete the following steps:
1. Create the Cockroach directory:

```text
mkdir /var/lib/cockroach
```

2. Create a Unix user named cockroach:

```text
useradd cockroach
```

3. Move the certs directory to the cockroach directory:

```text
mv certs /var/lib/cockroach/
```

4. Change the ownership of the cockroach directory to the user
cockroach:

```text
chown -R cockroach /var/lib/cockroach
```

5. Download the sample configuration template and save the file in
the /etc/systemd/system/ directory:

```text
curl -o cockroach.service https://raw.githubusercontent.com/cockroachdb/docs/main/src/current/_includes/v25.4/prod-deployment/securecockroachdb.service
```

OR

```text
[Unit]
Description=Cockroach Database cluster node
Requires=network.target
[Service]
Type=notify
WorkingDirectory=/var/lib/cockroach
ExecStart=/usr/local/bin/cockroach start --certs-dir=certs --advertise-addr=<node-
address>  --listen-addr=<node-address>:26357
--sql-adr=<node-address>:26257  --http-addr=<node-address>:8080  --join=<node1
address>,<node2 address>,<node3 address> --cache=.25 --max-sql-memory=.25 ExecStop=/usr/local/bin/cockroach node drain --self --certs-dir=certs TimeoutStopSec=300
Restart=always
RestartSec=10
StandardOutput=syslog
StandardError=syslog
SyslogIdentifier=cockroach
User=cockroach
[Install]
WantedBy=default.target
```

Save the file in the /etc/systemd/system/directory.
6. Customize the sample configuration template for your deployment:
Specify values for the following flags in the sample configuration template:
--advertise-addr:
Specifies the IP address/hostname and port to tell other nodes to use. The
port number can be omitted, in which case it defaults to 26257.
This value must route to an IP address the node is listening on (with --
listen-addr unspecified, the node listens on all IP addresses).
In some networking scenarios, you may need to use --advertise-addr
and/or --listen-addr differently.
For enhanced security, it is a best practice to separate the listen address for inter-
node communication from the listen address used for client SQL connections.
--join :
Identifies the address of 3-5 of the initial nodes of the cluster. These addresses
should match the addresses that the target nodes are advertising..
Optionally include --locality :
if using multi‑region/latency‑aware features.
7. Reload systemd and enable the service:

```text
systemctl daemon-reload
systemctl enable cockroach.service
systemctl start cockroach.service
```

Repeat these steps for each additional node that you want in your
cluster.
Note: systemd handles node restarts in case of node failure. To stop a node without
systemd restarting it, run :

```text
systemctl stop cockroach.service
```

## 1.3 Ensure CockroachDB Cluster is Initialized Securely with TLS (Manual)

Level: L1

1. Generate the cluster Certificate Authority (CA):
The documentation suggests creating two directories on your local machine: certs (for
public files) and my-safe-directory (for the private CA key).
On a secure workstation:

```text
# Create directories for certificates
# `certs` : You'll generate your CA certificate and all node and client certificates and keys in this directory.
# `my-safe-directory` : You'll generate your CA key in this directory and then reference the key when generating node and client certificates.
mkdir certs my-safe-directory
# Generate the cluster Certificate Authority (CA)
cockroach cert create-ca \
  --certs-dir=certs \
  --ca-key=my-safe-directory/ca.key
```

2. Generate node certificates for each node (Repeat this block for
each node):
For each node, issue a multi-purpose node.crt with all relevant addresses and DNS
names (node IPs/hostnames, load-balancer addresses, localhost).
Example:

```text
# NOTE: Replace <node-ip>, <node-hostname>, and <load-balancer> addresses. cockroach cert create-node \
  <node-internal-ip> \
  <node-external-ip> \
  <node-hostname> \
  localhost \
  127.0.0.1 \
  <load-balancer-ip> \
  <load-balancer-hostname> \
  --certs-dir=certs \
  --ca-key=my-safe-directory/ca.key
```

After uploading each node's cert/key, remove or overwrite node.crt/node.key
locally before generating the next node's pair, as recommended.
3. Generate client certificate for the root user:

```text
cockroach cert create-client \
  root \
  --certs-dir=certs \
  --ca-key=my-safe-directory/ca.key
```

This creates client.root.crt and client.root.key, used for secure
administrative access.
4. Distribute and Secure Certificates (on each node):
On each node, create a certs directory under the Cockroach data directory and upload
the appropriate files. The docs commonly use ~/certs or
/var/lib/cockroach/certs.

```text
ssh <username>@<node-address> "mkdir -p /var/lib/cockroach/certs"
scp certs/ca.crt certs/node.crt certs/node.key \
  <username>@<node-address>:/var/lib/cockroach/certs
```

Set ownership so the CockroachDB Unix user (e.g., cockroach) owns the directory:

```text
chown -R cockroach:cockroach /var/lib/cockroach
```

Optionally copy client.root.* to a secure admin host where you run cockroach sql.
Action Command (Run on Local Machine)
Upload CA and Node
scp certs/ca.crt certs/node.crt
Certificates
certs/node.key \<username\>@\<node-
address\>:~/certs
(Local) Cleanup
rm certs/node.crt certs/node.key (To
prepare for the next node's cert generation)
Upload Client Certificate
scp certs/client.root.crt
(for local
certs/client.root.key \<username\>@\<node-
admin/troubleshooting)
address\>:~/certs
5. Start and Initialize the Cluster Securely (on each node):
5.1. Start each node with --certs-dir (no --insecure):
The service file (cockroach.service from the previous control) contains the --
certs-dir=certs flag and is configured to run from the /var/lib/cockroach
working directory:
Ensure the ExecStart line includes --certs-dir and excludes --insecure:

```text
  [Unit]
Description=CockroachDB
Documentation=https://www.cockroachlabs.com/docs/
After=network.target
[Service]
Type=notify
User=cockroach
Group=cockroach
WorkingDirectory=/var/lib/cockroach
ExecStart=/usr/local/bin/cockroach start \
  --certs-dir=/var/lib/cockroach/certs \
  --advertise-addr=<node-address> \
  --join=<node1-address>,<node2-address>,<node3-address> \
  --cache=.25 \
  --max-sql-memory=.25
TimeoutStopSec=60
Restart=always
RestartSec=10
StandardOutput=syslog
StandardError=syslog
[Install]
WantedBy=multi-user.target
```

5.2. Enable and Start the Service Reload the systemd daemon to
recognize the configuration, then enable and start the service:

```text
sudo systemctl daemon-reload
sudo systemctl enable cockroach.service
sudo systemctl start cockroach.service
```

Verify the service is running:

```text
systemctl status cockroach.service
```

5.3. Initialize the cluster securely (Run only once from the local
machine)
Once all nodes are running, initialize the cluster using the root client certificate.
After all nodes are started in secure mode:

```text
# Run once from the local machine:
cockroach init \
--certs-dir=certs \
--host=<first-node-host>
```

6. Verify Secure Operation
Use secure client connection (this already proves certs are working):

```text
cockroach sql \
--certs-dir=certs \
--host=<node-host> \
-e "SHOW DATABASES;"
```

Check node status and liveness with --certs-dir:

```text
cockroach node status --certs-dir=/var/lib/cockroach/certs --host=<node-
host>
```

Cluster ID consistency:

```text
cockroach sql --certs-dir=certs --host=<node-host>
```

All nodes should report secure status and the same cluster ID.

## 1.4 Do Not Use the --insecure Flag in Production Environments Under Any Circumstances (Manual)

Level: L1

1. Stop all insecure nodes:

```text
sudo systemctl stop cockroach.service
```

2. Generate a certificate authority and signed certificates:

```text
cockroach cert create-ca \
  --certs-dir=certs \
  --ca-key=my-safe-directory/ca.key
cockroach cert create-node \
  <addresses/hostnames...> \
  --certs-dir=certs \
  --ca-key=my-safe-directory/ca.key
cockroach cert create-client \
  root \
  --certs-dir=certs \
  --ca-key=my-safe-directory/ca.key
```

3. Remove insecure configuration from systemd:
Edit the systemd unit file (usually /etc/systemd/system/cockroach.service) to
remove --insecure and add --certs-dir.
Automated cleanup (use with caution):

```text
sudo grep -Rl "--insecure" /etc/systemd/system | xargs sudo sed -i '/--insecure/d'
```

4. Manual Configuration (Recommended):
Ensure the ExecStart line looks like this:

```text
ExecStart=/usr/local/bin/cockroach start \
  --certs-dir=/var/lib/cockroach/certs \
  --advertise-addr=<node-address> \
  --listen-addr=<node-address>:26357 \
  --sql-adr=<node-address>:26257 \
  --http-addr=<node-address>:8080 \
  --join=<peer-nodes> \
  --cache=.25 \
  --max-sql-memory=.25
```

5. Reload and Restart Securely Reload the systemd daemon to apply
changes and restart the service:

```text
sudo systemctl daemon-reload
sudo systemctl start cockroach.service
```

6. Initialize the cluster securely (if new) If this is a fresh cluster being
converted to secure mode before initialization:

```text
cockroach init \
  --certs-dir=/var/lib/cockroach/certs \
  --host=<first-node-host>
```

7. Remove any insecure startup configuration:

```text
sudo grep -Rl "--insecure" /etc/systemd/system | xargs sudo sed -i '/--insecure/d' sudo systemctl daemon-reload
sudo systemctl restart cockroach.service
```

8. Verify secure operation:

```text
cockroach sql --certs-dir=/car/lib/cockroach/certs --host=<node> -e \
"select node_id, field as property, substr(value,1,36) as value \
 from crdb_internal.node_build_info \
 where field='ClusterID' \
 order by 1,2;"
```

Expected Results:
All nodes should share the same Cluster ID and report secure status.

## 1.5 Ensure All Cluster Nodes Are Running the Exact Same Version, Including the Patch Release Number (Manual)

Level: L1

1. Identify out-of-date nodes:

```text
cockroach node status --certs-dir=/var/lib/cockroach/certs --host=<node> --format=table
```

Review build or version fields to locate mismatched nodes.
2. Download the latest consistent binary
Please refer to Control 1.1
3. Perform a rolling restart (Upgrade one node at a time.):
Use cockroach node drain with --shutdown to gracefully drain and then
terminate the node's process.
Replace the binary, then restart via your process manager (systemd, etc.).
3.1. Drain the node and terminate the process:

```text
cockroach node drain <node-id> \
  --shutdown \
  --host= {address of any live node} \
  --certs-dir=/var/lib/cockroach/certs
```

This uses cockroach node drain to:
Drain the node.
Then shut down the cockroach process automatically because of --shutdown.
3.2. Replace the binary
On that node:
Install or copy the new cockroach binary in place of the old one (e.g.,
/var/lib/cockroach)
3.3. Restart the node via your process manager
For a systemd‑managed service:

```text
systemctl start cockroach.service
```

(Use your actual service name, e.g., cockroach as configured in your unit file.)
3.4. Verify the node has rejoined and is ready
After a short wait, confirm the node is serving SQL:

```text
cockroach sql --certs-dir=/var/lib/cockroach/certs --host=<upgraded-node> \
  -e "SELECT 1;"
```

Repeat for the next node until all nodes have been drained, shut down, upgraded,
and restarted with the new binary.
4. Verify all nodes now run the same version:
After completing the rolling procedure:
Use the DB Console Node List to confirm that every node now reports the same
CockroachDB version and build.
If your monitoring is configured per the Version mismatch alert guidance, it should no
longer fire once all build timestamps are aligned.
5. Finalize the cluster upgrade (if applicable):
If this remediation is part of a major‑version upgrade and you have disabled
auto‑finalization (for example, via cluster.auto_upgrade.enabled = false), then
once all nodes are on the new binary and healthy, you must finalize:

```text
cockroach sql --certs-dir=/var/lib/cockroach/certs --host=<node> -e "SET CLUSTER SETTING version = '{VERSION}';"
```

Replace {VERSION} with the new major version, such as 25.4
Finalization completes when:
SHOW CLUSTER SETTING version returns the new version, and
All migration and schema change jobs have reached terminal states.

## 1.6 Establish a Process for Rolling Upgrades to Apply Security Patches Without Downtime (Manual)

Level: L1

1. Prepare for rolling upgrade:
Confirm cluster health and full replication:

```text
cockroach node status --certs-dir=/var/lib/cockroach/certs --host=<node> cockroach node status --certs-dir=/var/lib/cockroach/certs --all
```

Backups are strongly recommended before upgrades.
2. Upgrade CockroachDB binary on each node (one at a time):
Use cockroach node drain with --shutdown to gracefully drain and then
terminate the node's process.
Replace the binary, then restart via your process manager (systemd, etc.).
2.1. Drain the node and terminate the process:

```text
cockroach node drain <node-id> \
  --shutdown \
  --host= {address of any live node} \
  --certs-dir=/var/lib/cockroach/certs
```

This uses cockroach node drain to:
Drain the node.
Then shut down the cockroach process automatically because of --shutdown.
2.2. Replace the binary
On that node (Follow Control 1.1):
Install or copy the new cockroach binary in place of the old one (e.g.,
/var/lib/cockroach)
2.3. Restart the node via your process manager
For a systemd‑managed service:

```text
systemctl start cockroach.service
```

(Use your actual service name, e.g., cockroach as configured in your unit file.)
2.4. Verify the node has rejoined and is ready
After a short wait, confirm the node is serving SQL:

```text
cockroach sql --certs-dir=/var/lib/cockroach/certs --host=<upgraded-node> \
  -e "SELECT 1;"
```

Iterate through the remaining nodes, ensuring that each node is drained, shut
down, upgraded, and restarted. To ensure data availability, strictly enforce a wait
period after each restart until the cluster reports no under-replicated ranges
before attempting to upgrade the subsequent node.
Expected Results:
Node shows is_available : true and matches the new build tag.
3. Finalize the cluster version after all nodes upgraded:

```text
cockroach sql --certs-dir=/var/lib/cockroach/certs --host=<node>
SET CLUSTER SETTING version = '{VERSION}';"
```

Replace {VERSION} with the new major version, such as 25.4
4. Verify upgrade success:

```text
cockroach sql --certs-dir=/var/lib/cockroach/certs --host=<node> \
  -e "SHOW CLUSTER SETTING version;"
```

## 1.7 Ensure Encryption at Rest Keys Are Managed by an External KMS and Retrieved at Startup (Manual)

Level: L1

1. Deploy or connect to a supported key management system:
Such as HashiCorp Vault, AWS KMS, or another trusted external provider.
2. Configure the Systemd Service to enable encryption:
Edit the service file at /etc/systemd/system/cockroach.service. Update the
ExecStart command to include the --enterprise-encryption flag:
Example Configuration (File-based key on separate volume):

```text
ExecStart=/usr/local/bin/cockroach start \
  --certs-dir=/var/lib/cockroach/certs \
  --store=/var/lib/cockroach \
  --enterprise-encryption=path=/var/lib/cockroach,key=/secure-keys/crdb-store.key,old-key=plain \
  --advertise-addr=<node-address> \
  --listen-addr=<node-address>:26357 \
  --http-addr=<node-address>:8080 \
  --sql-adr=<node-address>:26257 \
  --join=<peer-nodes>
```

old-key=plain is used only when first enabling encryption on an existing plaintext
cluster to allow rotation. Once encrypted, remove old-key=plain.
3. Secure the key files If using local key files (instead of a direct KMS
integration), ensure they are strictly protected:

```text
# Create a secure directory separate from data
sudo mkdir -p /secure-keys
# Move/Generate key
sudo mv /path/to/generated.key /secure-keys/crdb-store.key
# Restrict permissions
sudo chown -R cockroach:cockroach /secure-keys
sudo chmod 700 /secure-keys
sudo chmod 400 /secure-keys/crdb-store.key
```

4. Reload and Restart Reload systemd and restart the service to apply
encryption:

```text
sudo systemctl daemon-reload
sudo systemctl restart cockroach.service
```

5. Verify encryption status:
Use the CockroachDB debug tooling to validate that encryption is active and that a store
key is in use.

```text
cockroach debug encryption-active-key /var/lib/cockroach
```

Expected Results:
Encryption is active and keys are sourced from the external KMS.

## 2.1 Ensure Network Time Protocol (NTP) Service Is Configured for Cluster Clock Synchronization (Manual)

Level: L1

Key requirements:
Run one clock sync service (NTP/chrony or provider's built-in time source) on
each node.
Use compatible, leap-smearing time sources across all nodes.
1. Install and enable a time sync service (per environment):
AWS EC2: Configure each instance to use Amazon Time Sync Service via
169.254.169.123, verify via chronyc sources -v.
GCE: use GCE's internal NTP via metadata.google.internal; optionally
Google Public NTP (time.google.com) for non-GCE nodes.
On‑prem / DigitalOcean / Azure: install NTP (or chrony) and configure Google
Public NTP (time[1-4].google.com) as the source.
2. Configure trusted, compatible NTP sources:
Follow the environment-specific doc:
Use:
Amazon Time Sync on AWS.
GCP internal NTP on GCE.
Google Public NTP (time.google.com, time1-4.google.com)
elsewhere.
Ensure all nodes are synced either:
To the same time source, or
To sources that implement leap second smearing in the same way
(Google and Amazon are compatible with each other but not with default
NTP pool).
3. Restart and verify the time service:
Use your OS commands (for example, systemctl restart chronyd then chronyc
sources -v, or timedatectl) to verify:
The service is running on all nodes.
Nodes are synchronized to the intended sources (e.g., 169.254.169.123 for AWS,
time*.google.com for Google NTP).
4. Validate CockroachDB cluster offset:
Clock offsets, as observed via Prometheus metrics or the DB Console, are well below
the configured --max-offset (500 ms by default).
5. (Optional hardening):
Prefer internal/enterprise NTP sources or cloud‑provider services (Amazon Time
Sync, Google internal NTP).
If not using Google/AWS services, configure chrony with client‑side leap
smearing, identically on all nodes.
5. (Optional) Harden configuration using authenticated or internal NTP sources
for production deployments.

## 2.2 Ensure Each CockroachDB Node Runs as a Dedicated Process on a Separate Host (Manual)

Level: L1

If any host is found to be running more than one cockroach start process, or if storage is
shared:
1. Stop Extra CockroachDB Processes:
On the overloaded host, identify and stop the excess node processes:

```text
# Identify all cockroach start processes
ps -ef | grep '[c]ockroach start'
# Stop via systemd if used (assuming only one service should remain)
systemctl stop cockroach.service
```

2. Provision Separate VMs and Re-deploy:
The nodes that were stopped must be moved to their own dedicated infrastructure:
Provision a new VM or host for each node that was sharing a machine.
Install CockroachDB on the new host.
Configure your virtualization platform (e.g., VMware, Hyper-V) to enforce Anti-
Affinity rules. This guarantees that no two CockroachDB VMs are ever scheduled
to run on the same underlying physical host. This prevents a single hardware
failure from taking down multiple nodes.
Create a dedicated, unique data directory and ensure proper ownership before
starting the node:

```text
mkdir /var/lib/cockroach
useradd cockroach
chown -R cockroach /var/lib/cockroach
```

3. Start Each Node as a Single Service on Its Own Host:
Use a single cockroach start per machine, either manually or via systemd. For
example (secure on‑premises):

```text
cockroach start \
  --certs-dir=/var/lib/cockroach/certs \
  --store=/var/lib/cockroach \
  --advertise-addr=<node-ip-address>:26257 \
  --listen-addr=10.0.0.1:26357 \      # Note: This configuration is discussed in a further control
  --sql-addr=192.168.1.1:26257 \      # Note: This configuration is discussed in a further control
  --join=<node1-addr>,<node2-addr>,<node3-addr> \
  --cache=.25 \
  --max-sql-memory=.25 \
  --background
```

Or using the systemd service template from the docs, with one instance per host and --
advertise-addr set to that host's address. (Control 1.2)
4. Ensure Storage is Not Shared
Verify that the --store directory on the new host points to a local, dedicated disk or
partition that is not mounted or accessible by any other CockroachDB node.
For each node, allocate its own disk or partition.
Start the node with one or more --store flags referencing that host's local
storage. Separate --store per disk and warn that you cannot later "scale down"
stores without decommissioning the node.
Do not mount the same data directory for multiple nodes, even across different hosts.

## 2.3 Do Not Grant Sudo Privileges to the CockroachDB Process User (Manual)

Level: L1

1. Create a dedicated non-privileged account for CockroachDB if it
does not already exist:

```text
# Create Cockroach directory
mkdir -p /var/lib/cockroach
# Create a Unix user named 'cockroach'
useradd cockroach
# Make the directory owned by 'cockroach'
chown -R cockroach /var/lib/cockroach
```

The docs use useradd cockroach directly; you may additionally configure shell/flags
to fit your distro standards.
2. Remove any sudo privileges for the CockroachDB user:
Edit /etc/sudoers or /etc/sudoers.d/* and delete any entries granting
CockroachDB ALL privileges.
For example, remove lines such as:
Edit /etc/sudoers or ``/etc/security/limits.d/cockroach.conf`:

```text
cockroach ALL=(ALL) NOPASSWD: ALL
```

Log out and back in, or restart the CockroachDB process to apply.
3. Verify service operation:
Ensure the CockroachDB systemd unit runs as the cockroach user and group:

```text
grep -E 'User=|Group=' /etc/systemd/system/cockroach.service
```

Ensure the output:

```text
User=cockroach
Group=cockroach
```

Expected Results:

```text
User=cockroach
Group=cockroach
```

Reload systemd and restart CockroachDB if changes are made:

```text
sudo systemctl daemon-reload
sudo systemctl restart cockroach
```

## 2.4 Ensure Database Servers Are Isolated in a Separate Subnet with Restricted Ingress and Egress (Manual)

Level: L1

1. Place CockroachDB Nodes in Private Networks:
Ensure all CockroachDB VMs are located in a private VLAN or non-internet-routable
subnet. If a public IP is assigned for management, ensure it is not the primary address
used for cluster communication and that its inbound ports are fully locked down.
2. Tighten Inbound Access:
Configure host-based firewalls or network security groups to enforce the principle of
least-privilege:
For Port 26257/TCP:
Permit: Inbound traffic only from the IP ranges/security groups associated
with:
The other CockroachDB nodes.
Load balancers (if applicable).
Deny: All other traffic by default.
For Port 8080/TCP (DB Console):
Permit: Inbound traffic only from specific, known admin IP ranges (e.g.,
VPN gateways or jump hosts).
Highly Recommended: Block direct external access and require
administrators to use an SSH tunnel to securely access the DB Console
via a jump host.
For Other Port (26357/TCP) :
Permit: Inbound traffic only from the IP ranges/security groups associated
with:
The other CockroachDB nodes.
3. Separate Internal and SQL Ports
CockroachDB allows you to separate the listen address for internal inter-node
communication from the listen address used for client connections connections.
This is the best practice for granular security control.
--listen-addr: Defines the address and port used for inter-node (cluster)
communication. Restrict this port to only allow traffic from other
CockroachDB nodes.
--sql-addr: Defines the address and port used for client SQL connections.
Restrict this port to only allow traffic from application servers or load
balancers.
Example Command:

```text
cockroach start \
  --listen-addr=10.0.0.1:26357 \
  --sql-addr=192.168.1.1:26257 \
```

This configuration allows you to:
Block all external access to 10.0.0.1:26357 (the inter-node port), only allowing
traffic from the internal IP range of other nodes.
Restrict access to 192.168.1.1:26257 (the SQL port) to application servers and
load balancers.
4. Restrict Outbound Access:
Following general security hardening principles, implement a restrictive egress policy:
Allow: Outbound traffic only to necessary services (e.g., NTP, S3/GCS/Azure
Blob for backups, monitoring/logging endpoints).
Deny: All other outbound traffic by default.

## 2.5 Disable Linux Memory Swapping to Prevent Performance and Stability Issues (Manual)

Level: L1

1. Ensure Adequate RAM and Tune Limits:
Provisioning: Upgrade hardware or VM resources to meet the 4 GiB RAM per
vCPU requirement.
Tuning: Adjust the --cache and --max-sql-memory flags in the cockroach start
command to adhere to the 80% safety margin.
Example: On a 16 GiB RAM VM, the limit is 16 GiB * 0.8 = 12.8 GiB.
Set --cache=0.25 (4 GiB)
Set --max-sql-memory=0.25 (4 GiB)
Total check: (2* 4 GiB) + 4 GiB = 12 GiB. This is safely below 12.8 GiB.
2. Disable Swap Permanently:
Apply the standard Linux hardening procedure to disable swap on the host:
Temporarily Disable Swap: Use the swapoff command to immediately disable
all active swap devices:

```text
sudo swapoff -a
```

Permanently Disable Swap: Edit the /etc/fstab file and comment out or
remove the line corresponding to the swap partition or swap file. This prevents
the OS from activating swap on reboot.

```text
# Open /etc/fstab in a text editor (e.g., nano or vi)
sudo nano /etc/fstab
# Locate and comment out the swap entry (add a '#' at the start)
# /dev/mapper/centos-swap swap swap defaults 0 0  <-- This line should be commented
```

Reboot the host to confirm the changes are persistent, then re-run the audit step
(sudo swapon --show).

## 2.6 Configure Transparent Huge Pages (THP) to madvise to Avoid Increased Memory Usage (Manual)

Level: L1

1. Temporarily set THP to madvise (takes effect immediately):
On each node (run as root or via sudo):

```text
echo madvise | sudo tee /sys/kernel/mm/transparent_hugepage/enabled
#Optionally, align the defrag behavior:
echo madvise | sudo tee /sys/kernel/mm/transparent_hugepage/defrag
```

2. Persist the setting across reboots
Use your distribution's standard method (for example, systemd unit, boot‑time script, or
vendor‑recommended approach) to ensure enabled is set to madvise at boot.
Cockroach Labs notes that the method for permanently changing the THP setting
depends on the OS, please refer to the OS documentations.
3. Verify the configuration after reboot:

```text
cat /sys/kernel/mm/transparent_hugepage/enabled
```

Confirm that madvise remains the active selection.

## 2.7 Set the File Descriptor Limit to at Least 15,000 to Accommodate Cluster Growth (Manual)

Level: L1

1. Set per‑process limit:
To adjust the file descriptors limit for a single process on Linux, enable PAM user limits
and set the hard limit to the recommendation mentioned above. Note that CockroachDB
always uses the hard limit, so it's not technically necessary to adjust the soft limit,
although we do so in the steps below.
For example, for a node with 1 stores, we would set the hard limit to at least 15000
(10000 per store and 5000 for networking) as follows:
The docs distinguish between systemd‑managed and non‑systemd setups.
If you use systemd:
Manually-set limits set using the ulimit command or a configuration file like
/etc/limits.conf are ignored for services started by systemd. To limit the number
of open file descriptors, add a line like the following to the service definition for the
cockroach process:

```text
LimitNOFILE=15000
```

You may also set LimitNOFILE=INFINITY if you have tested that configuration with a
realistic workload.
Reload systemd for the new limit to take effect:

```text
sudo systemctl daemon-reload
```

Restart the CockroachDB service:

```text
sudo systemctl restart cockroach.service
```

If you do not use systemd:
Edit /etc/security/limits.conf and append the following lines to the file:

```text
*              soft     nofile          15000
*              hard     nofile          15000
```

You can replace * with the specific username that runs CockroachDB (for example,
cockroach). Then:
Ensure pam_limits.so is enabled in /etc/pam.d/common-session and common-
session-noninteractive:

```text
session    required   pam_limits.so
```

Reboot or log out / log back in and restart the CockroachDB process, then verify with
ulimit -a.
2. Increase system‑wide file descriptor limit:
You should also confirm that the file descriptors limit for the entire Linux system is at
least 10 times higher than the per-process limit documented above (e.g., at least
150000).
If using systemd, add in /etc/systemd/system.conf or a drop‑in for the
Manager service:

```text
[Manager]
LimitNOFILE=150000
```

Then:

```text
sudo systemctl daemon-reload
```

If not using systemd:

```text
cat /proc/sys/fs/file-max       # check current
echo 150000 | sudo tee /proc/sys/fs/file-max
```

To persist, configure your distribution's sysctl settings accordingly.
3. Verify:
After changes:

```text
cat /proc/$(pgrep cockroach)/limits | grep "open files"
cat /proc/sys/fs/file-max
```

Confirm:
Process hard limit for open files ≥ 15000.
System‑wide file-max ≥ 10× that value.

## 3.1 Ensure CockroachDB Logging Is Enabled and Logs Are Securely Stored (Manual) (Manual)

Level: L1

Do not introduce a separate way to start CockroachDB; modify the existing
cockroach.service from Control 1.2.
1. Create and harden the log directory:

```text
mkdir -p /var/lib/cockroach/logs
chown -R cockroach:cockroach /var/lib/cockroach/logs
chmod 700 /var/lib/cockroach/logs
```

This aligns with the docs' recommendation to use a separate directory from the main
store for logs in cloud / IOPS‑sensitive deployments.
2. Add logging configuration to cockroach.service:
Edit /etc/systemd/system/cockroach.service (the unit defined in 1.2) and
update the existing ExecStart to include a secure logging path. For example:

```text
[Service]
WorkingDirectory=/var/lib/cockroach
ExecStart=/usr/local/bin/cockroach start \
  --certs-dir=certs \
  --store=/var/lib/cockroach \
  --log-dir=/var/lib/cockroach/logs \
  --advertise-addr=<node address> \
  --join=<node1 address>,<node2 address>,<node3 address> \
  --cache=.25 \
  --max-sql-memory=.25
User=cockroach
```

--log-dir=/var/lib/cockroach/logs is an alias for --log='file-defaults:
{dir: /var/lib/cockroach/logs}'.
Alternatively, point to a YAML configuration:

```text
ExecStart=/usr/local/bin/cockroach start \
  --certs-dir=certs \
  --store=/var/lib/cockroach \
  --log-config-file=/etc/cockroach/log-config.yaml \
  ...
```

Ensure the YAML uses appropriate file-defaults / file-groups (e.g., dir,
file-permissions, max-file-size, max-group-size) consistent with or
hardening the documented defaults.
Reload and restart:

```text
sudo systemctl daemon-reload
sudo systemctl restart cockroach.service
```

3. Tighten file permissions (if needed):
If files were created with looser modes, enforce restrictive permissions:

```text
chmod 640 /var/lib/cockroach/logs/*.log
```

If you use a YAML log config, set file-permissions: "0640" (or stricter) in file-defaults or
specific file-groups.
4. Validate logging after changes:
Perform any test action such as adding rows, simple query.
Confirm that new entries appear in the appropriate log files (for example,
cockroach.log)

## 3.2 Ensure Log Rotation and Retention Settings Are Configured (Manual)

Level: L1

1. Use defaults or define explicit rotation settings:
If you do not configure a custom logging YAML, CockroachDB applies defaults of max-
file-size: 10MiB and max-group-size: 100MiB to most file groups, which are
acceptable for many small‑to‑medium deployments.
To explicitly configure rotation and retention for self‑hosted nodes, define or edit a
logging configuration YAML, for example:

```text
file-defaults:
  dir: /var/lib/cockroach/logs
  max-file-size: 10MiB         # default per-file size
  max-group-size: 500MiB       # example: increase retention cluster-wide
  filter: INFO
sinks:
  file-groups:
    default:
      # Inherit dir, max-file-size, max-group-size from file-defaults
      channels: {INFO: [DEV, OPS], WARNING: [HEALTH, STORAGE, SESSIONS, SQL_SCHEMA,
                USER_ADMIN, PRIVILEGES, SENSITIVE_ACCESS, SQL_EXEC, SQL_PERF,
                SQL_INTERNAL_PERF, TELEMETRY, KV_DISTRIBUTION]}
    sql-audit:
      channels: {INFO: [SENSITIVE_ACCESS]}
      max-file-size: 20MiB      # override if audit volume is high
      max-group-size: 200MiB
      buffered-writes: false    # typical for security/audit logs
      auditable: true           # when using file-based auditing
```

file-defaults is the recommended place to set common dir, max-file-
size and max-group-size for all file groups, overriding only where necessary.
max-group-size controls total bytes of all log files per group; when exceeded,
the oldest files are removed asynchronously.
2. Start nodes with the configuration:
Start (or restart) each self‑hosted node with the logging configuration:
For nodes started directly with cockroach start, apply the logging
configuration as follows:

```text
cockroach start \
  --certs-dir=/var/lib/cockroach/certs \
  --store=/var/lib/cockroach \
  --log-config-file=/etc/cockroach/logging.yaml
```

Alternatively, you can override rotation parameters inline with the --log flag, for
example:

````text
cockroach start \
  --certs-dir=/var/lib/cockroach/certs \
  --store=/var/lib/cockroach \
  --log='file-defaults: {dir: /var/lib/cockroach/logs, max-file-size: 10MiB,
max-group-size: 500MiB}'
```[[cockroach start – logging] (https://www.cockroachlabs.com/docs/stable/cockroach-start#logging)]
````

For nodes managed by systemd using cockroachdb.service, add the same
--log or --log-config-file (example: --log-config-
file=/etc/cockroach/logging.yaml) flags to the ExecStart line in the
service unit and then run:

```text
sudo systemctl daemon-reload
sudo systemctl restart securecockroachdb
```

3. Adjust retention to meet policy:
Set max-group-size (or max-file-count if used) to retain logs for the
desired number of days.
Estimate daily log volume to determine appropriate total retention (i.e. In
high‑traffic deployments, It is recommendded increasing file-defaults.max-
group-size to 500MiB or 1GiB to extend log retention).
If a centralized log management system is used, keep only a small local backlog
and forward older logs.
4. Verify rotation after changes:
After configuration, monitor the log directory over time.
You should observe:
New files being created when size thresholds are exceeded.
Oldest files automatically deleted when the total size limit is reached.
If this behavior does not occur,:
The YAML syntax (especially indentation and placement under file-defaults
and sinks.file-groups).
That nodes were actually started with --log or --log-config-file and not
with conflicting flags such as --log-dir alone.
5. Ensure diagnostic bundles can still be collected:
Ensure that rotation does not interfere with diagnostic collections.
The cockroach debug zip command automatically includes rotated log files.
As a best practice, avoid setting max-file-size extremely low (for example, a few
kilobytes), as this could create thousands of small files and impact performance or
manageability.

## 3.3 Ensure Connection Authentication Logging Is Enabled (Manual)

Level: L1

1. Enable connection and authentication logging:
Use SQL to enable both cluster settings:

```text
cockroach sql --certs-dir=/var/lib/cockroach/certs --host=<node> \
-e "SET CLUSTER SETTING server.auth_log.sql_connections.enabled = true;" cockroach sql --certs-dir=/var/lib/cockroach/certs --host=<node> \
-e \"SET CLUSTER SETTING server.auth_log.sql_sessions.enabled = true;\"
```

These settings apply cluster‑wide and persist across restarts.
2. Ensure SESSIONS channel is logged to disk
With the default logging configuration, the SESSIONS channel is already mapped to
cockroach-sql-auth.log via the sql-auth file group.
By default, server.auth_log.sql_connections.enabled and
server.auth_log.sql_sessions.enabled are false, so no connection events are
logged.
If you use a custom logging YAML, verify that SESSIONS is included in at least one file
sink, for example:

```text
sinks:
  file-groups:
    sql-auth:
      channels: {INFO: [SESSIONS]}
      dir: /var/lib/cockroach/logs
      max-file-size: 10MiB
      max-group-size: 100MiB
      buffered-writes: false
      format: crdb-v2
```

This ensures SESSIONS events are persisted to disk. Adjust rotation (max-file-
size, max-group-size) in line with Control 3.2.
3. Be aware of performance impact:
Cockroach Labs documents that enabling
server.auth_log.sql_connections.enabled and
server.auth_log.sql_sessions.enabled can impact performance because
each event incurs a disk write.
Enable both by default on security‑sensitive or audited clusters.
On extremely high‑throughput clusters, consider sampling or tightening HBA
rules while monitoring the performance impact.
4. Integrate with centralized logging (if applicable):
Include cockroach-sql-auth.log (or the custom sink that carries
SESSIONS) in your log shipping configuration.
Use the structured fields (EventType, User, RemoteAddress, Method,
Reason) for alerting on repeated failures or suspicious IP ranges.

## 3.4 Ensure Database Monitoring and Alerting Are in Place (Manual)

Level: L1

1. Integrate with Prometheus and Grafana:
Configure Prometheus to scrape metrics from all CockroachDB nodes (default endpoint:
http://\<node\>:8080/_status/vars).
Example Prometheus job configuration:

```text
scrape_configs:
  - job_name: 'cockroachdb'
    scrape_interval: 10s
    static_configs:
      - targets: ['node1:8080', 'node2:8080', 'node3:8080']
```

Import the official CockroachDB Grafana dashboard JSON from Cockroach Labs to
visualize performance data.
2. Set Up Alerting:
Define alert rules for conditions such as:
Node down or unreachable for \>1 minute
Disk capacity \<15%
CPU \>90% for 10 minutes
Query latency above threshold
Frequent authentication failures;
Integrate alerts with notification channels (email, PagerDuty, Slack, etc.).
3. Use and Secure the DB Console:
Ensure the Admin UI is enabled and accessible over TLS.
Regularly review Metrics and Events pages for anomalies.
4. Centralize Logs and Correlate with Metrics:
Forward CockroachDB logs and audit data to your SIEM or log management platform.
5. Establish Routine Checks:
Conduct periodic reviews of dashboards and alerts, perform simulated outage drills, and
update rules as new risks or features emerge.

## 4.1 Restrict Access Using Host-Based Authentication (Manual)

Level: L1

1. Define explicit whitelisted origins
Construct an HBA configuration that lists only authorized IP ranges or hosts. For
example:

```text
SET CLUSTER SETTING server.host_based_authentication.configuration = '
 TYPE   DATABASE  USER       ADDRESS             METHOD
  host   all       jump_user  203.0.113.10/32     password
  host   all       app_user   198.51.100.0/24     password
  host   all       all        all                 reject
';
```

This pattern mirrors the documented approach of whitelisting a jumpbox or application
IPs and rejecting all others.
2. Enforce appropriate authentication methods
Adjust the METHOD column so that each allowed origin uses an authentication method
consistent with organizational policy (for example, cert or scram-sha-256 for human
users, cert/cert-scram-sha-256 for service accounts), following the supported
methods listed in the documentation.
3. Remove or tighten permissive rules:
Replace overly broad rules (for example, host all all all password) with
IP‑scoped entries and a final reject rule.
Remove or narrow any rules that grant access from unapproved IP ranges or that
permit methods contrary to hardening policy.
4. Apply configuration changes
Set the updated HBA configuration:

```text
SET CLUSTER SETTING server.host_based_authentication.configuration = '<rules>';
```

No node restart is required; HBA changes take effect from the cluster setting, but
existing sessions will continue using the authentication method under which they
were established.

## 4.2 Restrict and Secure Password Authentication (Manual)

Level: L1

1. Enable SCRAM-SHA-256 for new passwords
Configure the cluster to use SCRAM-SHA-256 for all newly set passwords:

```text
SET CLUSTER SETTING server.user_login.password_encryption = 'scram-sha-256';
```

This ensures that any CREATE USER ... WITH PASSWORD or ALTER USER ...
WITH PASSWORD operations store SCRAM-SHA-256 hashes.
2. Migrate existing users to SCRAM-SHA-256
If legacy/bcrypt hashes exist and migration is desired:
For eventual migration:

```text
SET CLUSTER SETTING server.user_login.upgrade_bcrypt_stored_passwords_to_scram.enabled = true;
```

For immediate migration, rotate passwords:

```text
ALTER USER {user} WITH PASSWORD '{new_password}';
```

This writes a SCRAM-SHA-256 hash if
server.user_login.password_encryption = 'scram-sha-256'.
3. Optionally implement strict isolation of cleartext credentials
For environments that require full separation of cleartext password handling:
Enable acceptance of pre-computed SCRAM hashes:

```text
SET CLUSTER SETTING server.user_login.store_client_pre_hashed_passwords.enabled = true;
```

Configure HBA to allow only scram-sha-256 and/or cert-scram-sha-256,
and remove password/cert-password from allowed methods:

```text
SET CLUSTER SETTING server.host_based_authentication.configuration = '
 TYPE   DATABASE  USER      ADDRESS   METHOD
 host   all       app_user  all       scram-sha-256
 host   all       all       all       reject
';
```

Generate SCRAM hashes externally and use them directly in CREATE USER / ALTER
USER statements as documented.
4. Tighten HBA rules around password usage
Replace broad password-based rules with IP-scoped and user-scoped entries that use
scram-sha-256 where passwords are allowed and reject for other cases, following
the secure HBA examples.

## 4.3 Secure the root User and Administrative Roles (Manual)

Level: L1

1. Enforce certificate-only authentication for root
Update the HBA configuration to allow only certificate-based methods:

```text
SET CLUSTER SETTING server.host_based_authentication.configuration = '
  TYPE   DATABASE  USER  ADDRESS          METHOD
  host   all       root  <jumpbox-cidr>    cert
  host   all       root  all               reject
';
```

Replace \<jumpbox-cidr\> with your actual admin network.
2. Restrict root usage operationally
Replace script usage with least-privilege service accounts.
Ensure applications do not use root.
Use root only for tasks requiring full administrative privilege.

## 4.4 Centralize and Standardize User Management (Manual)

Level: L1

1. Establish a centralized user management process
Document and enforce:
Account creation approval
Standardized role/privilege assignment
Required justification for role elevation
Timely account deprovisioning
2. Remove orphaned or unauthorized accounts

```text
DROP USER <username>;
```

Only after confirming the user is no longer required and privileges are reassigned as
needed.
Encourage certificate-based authentication for administrators and service
accounts.
3. (Optional) Integrate an external identity provider
If suitable for the environment, configure CockroachDB with:
OIDC
GSSAPI/Kerberos
LDAP
To unify database identities with organizational IAM.

## 5.1 Ensure Backups Are Encrypted Using an External Method (Manual)

Level: L1

Option 1 - Enable AES-256 Passphrase-Based Backup Encryption
Configure backups to use passphrase-based encryption:

```text
BACKUP DATABASE <db>
INTO 's3://bucket/path?AWS_ACCESS_KEY_ID=...&AWS_SECRET_ACCESS_KEY=...'
WITH encryption_passphrase = '<strong-passphrase>';
```

Use an external secret manager (e.g., Vault, AWS Secrets Manager) to store the
passphrase (not documented in CockroachDB, but strongly recommended
operationally).
Option 2 — Use Cloud KMS - managed encryption (recommended)
Use the kms option so that CockroachDB encrypts each backup with a random 256‑bit
key, which is then encrypted by the cloud KMS.
Example — AWS KMS:

```text
BACKUP INTO 's3://{BUCKET NAME}?AWS_ACCESS_KEY_ID={KEY ID}&AWS_SECRET_ACCESS_KEY= {SECRET ACCESS KEY}'
    WITH kms = 'aws:///{key}?AWS_ACCESS_KEY_ID={KEY ID}&AWS_SECRET_ACCESS_KEY= {SECRET ACCESS KEY}&REGION=us-east-1';
```

Example — GCP KMS:

```text
BACKUP INTO 'gs://{BUCKET NAME}?AUTH=specified&CREDENTIALS={ENCODED KEY}'
    WITH kms = 'gs:///projects/{project name}/locations/us-east1/keyRings/{key ring name}/cryptoKeys/{key name}?AUTH=specified&CREDENTIALS={encoded key}';
```

Example — AZURE KMS:

```text
BACKUP INTO 'azure-blob://{container name}?AUTH=specified&AZURE_ACCOUNT_NAME= {account name}&AZURE_CLIENT_ID={client ID}&AZURE_CLIENT_SECRET={client secret}&AZURE_TENANT_ID={tenant ID}'
    WITH kms = 'azure-kms:///{key}/{key version}?AZURE_TENANT_ID={tenant ID}&AZURE_CLIENT_ID={client ID}&AZURE_CLIENT_SECRET={client secret}&AZURE_VAULT_NAME={key vault name}';
```

The same kms URI(s) must be supplied for RESTORE and SHOW BACKUP to decrypt the
backup.
Option 3 — Enforce encryption at the storage layer
If you do not use SQL-level backup encryption:
Configure S3, GCS, or Azure Blob Storage to require server-side encryption for
all objects.
Ensure bucket/container policies block uploads without encryption.
CockroachDB will then write plaintext backup objects that are encrypted at rest by the
storage provider.

## 5.2 Periodically Test Backup Recovery Procedures (Manual)

Level: L1

1. Define a restore testing schedule
Establish a policy requiring restore or backup validation testing at a regular cadence
and after key changes, such as:
Changes to backup configuration or destinations.
Changes to backup encryption (for example, enabling encrypted backups or
changing KMS configuration).
KMS key rotation or changes to encryption keys.
IAM or credential changes affecting access to backup storage or KMS.
Major CockroachDB version upgrades that may affect backup/restore
compatibility.
2. Perform restore tests in a non-production environment
Restore or validate backups into a dedicated test cluster or isolated environment using
documented procedures:
Primary DR validation (recommended):
Run a normal RESTORE (cluster, database, or table, as appropriate) into a real
CockroachDB cluster (non‑production) and validate that:
The cluster can be provisioned or scaled for recovery.
Restored objects are present and accessible.
Representative application queries run successfully against the restored
data.
Supplementary / faster validation between full DR tests (optional):
For schema validation and credential checks, use:
RESTORE ... WITH schema_only; on an empty or test cluster to
validate backup existence, storage/KMS credentials, and schema/version
compatibility.
Where required for additional assurance or compliance, use:
RESTORE ... WITH schema_only,
verify_backup_table_data; to read and checksum table data from
backup storage without writing it to disk. This is a validation/debugging
tool and does not replace periodic full RESTORE tests into a real cluster.
For encrypted backups, ensure restore commands include the correct KMS or
passphrase configuration.
After validation, drop the restored database or destroy the test cluster to return the
environment to its pre-test state.
3. Validate data integrity
After restoration or validation:
Verify that database objects (databases, tables, schemas) are present using
standard SQL inspection (for example, SHOW TABLES).
Run basic queries to confirm data accessibility when performing a full restore
test.
Confirm schema and metadata integrity (for example, that table definitions match
expectations).
Where applicable, rely on verify_backup_table_data to ensure that table
data files are present and uncorrupted.
4. Document and remediate failures
If restore testing or backup validation reveals failures:
Update documentation and automation (runbooks, scripts, or scheduled jobs) to
reflect correct restore and validation procedures.
Correct permission, connectivity, or encryption issues (for example, missing KMS
permissions or incorrect storage URIs).
Re-run restore or validation tests until successful.
Maintain records of restore tests and outcomes, including timestamps, scope
(cluster/database/table), and any issues discovered and resolved.

## 5.3 Control Key Data Usage for Multi-Region Clusters with Data Localization Restrictions (Manual)

Level: L1

1. Replace PII-based keys with surrogate keys
Refactor schemas so that primary keys use surrogate identifiers instead of PII.
CockroachDB recommends:
Using UUID-typed columns with default values generated by
gen_random_uuid() for single-column primary keys.
Using composite primary keys where the leading column is a well-distributed,
non-sensitive identifier.
Ensure PII columns are stored as regular, non-indexed fields where possible.
Schema changes may require:
Creating a new surrogate key column.
Updating application code to reference the surrogate key.
Using ALTER TABLE ... ALTER PRIMARY KEY to change the primary key
definition (not explicitly covered in the provided sources, but implied by
CockroachD's support for primary key changes).
2. Remove or redesign PII-based secondary indexes
Where indexing on PII is not strictly required:
Drop secondary indexes containing PII columns using DROP INDEX.
Replace them with indexes on non-sensitive identifiers (for example, surrogate
keys) that can still support required query patterns.
If indexing on PII is required for business reasons:
Document the justification and obtain compliance or legal approval.
Where possible, restrict table locality and data placement using multi-region
features (for example, REGIONAL BY ROW plus super regions or placement
controls) so that PII-bearing indexes are domiciled within the required geographic
boundary.
3. Validate data locality after changes
After schema changes:
Verify table locality settings using SHOW CREATE TABLE and database region
configuration (ALTER DATABASE ... PRIMARY REGION, ADD REGION, ADD
SUPER REGION).
Confirm that PII columns are not part of primary keys or secondary indexes by
re-running SHOW CREATE TABLE and SHOW INDEXES FROM
\<table_name\>.
Re-test application queries to ensure functionality and performance are
preserved, adjusting query patterns to use surrogate keys where necessary.
For data domiciling scenarios, verify that regional placement (for example,
REGIONAL BY ROW with crdb_region, super regions) still enforces the
intended residency boundaries.

## 6.1 Ensure Certificate File Permissions and Validity (Manual)

Level: L1

1. Restrict Private Key Permissions:
If keys are found to be too open, lock them down immediately.

```text
chmod 600 /var/lib/cockroach/certs/*.key
```

2. Correct Ownership:
Ensure the directory and files are owned by the specific CockroachDB user.

```text
chown -R cockroach:cockroach /var/lib/cockroach/certs
```

3. Renew Expiring Certificates:
If openssl indicates the certificate is expired or near expiration:
Generate new certificates on your secure CA workstation (as defined in Control
1.3 Remediation).
Upload them to /var/lib/cockroach/certs on the node.
Reload the certificates by sending a SIGHUP to the process:

```text
pkill -SIGHUP cockroach
```

## 6.2 Ensure local connections via UNIX domain sockets are configured correctly (Manual)

Level: L1

Prerequisites: Complete certificate infrastructure setup as described in section 6.0.
1. Configure UNIX Domain Socket Location

```text
# Start CockroachDB with custom socket directory
cockroach start \
  --certs-dir=certs \
  --store=node1 \
  --listen-addr=localhost:26257 \
  --socket-dir=/var/run/cockroach \
  --http-addr=localhost:8080
# Ensure socket directory has appropriate permissions
mkdir -p /var/run/cockroach
chown cockroach:cockroach /var/run/cockroach
chmod 755 /var/run/cockroach
```

2. Create Client Certificates for Local Users

```text
# Create database user
cockroach sql --certs-dir=certs --host=/tmp --execute="CREATE USER localuser;"
# Create client certificate for local user
cockroach cert create-client localuser --certs-dir=certs --ca-key=ca-key/ca.key
# Create user-specific certificate directory
mkdir -p /home/localuser/.cockroach-certs
cp certs/ca.crt /home/localuser/.cockroach-certs/
cp certs/client.localuser.crt /home/localuser/.cockroach-certs/
cp certs/client.localuser.key /home/localuser/.cockroach-certs/
# Set appropriate permissions
chown -R localuser:localuser /home/localuser/.cockroach-certs
chmod 700 /home/localuser/.cockroach-certs
chmod 600 /home/localuser/.cockroach-certs/client.localuser.key
chmod 644 /home/localuser/.cockroach-certs/*.crt
```

3. Test Local Authentication

```text
# Test as root user
cockroach sql --certs-dir=certs --host=/tmp --user=root
# Test as regular user
su - localuser
cockroach sql --certs-dir=/home/localuser/.cockroach-certs --host=/tmp --user=localuser
```

4. Security Hardening

```text
# Remove world permissions from socket if needed (depends on use case)
# Note: This may prevent legitimate access by other users
chmod 660 /tmp/.s.PGSQL.26257
# For production, consider dedicated socket directory
mkdir -p /var/lib/cockroach/sockets
chown cockroach:cockroach /var/lib/cockroach/sockets
chmod 750 /var/lib/cockroach/sockets
```

## 6.3 Ensure remote connections via TCP/IP sockets are configured correctly (Manual)

Level: L1

Prerequisites: Complete certificate infrastructure setup as described in section 6.0.
1. Configure Server for Remote Access

```text
# Start CockroachDB listening on appropriate network interfaces
cockroach start \
  --certs-dir=certs \
  --store=node1 \
  --listen-addr=0.0.0.0:26257 \
  --advertise-addr=database-server:26257 \
  --http-addr=0.0.0.0:8080 \
  --join=database-server:26257
# For multi-node clusters, configure each node
cockroach start \
  --certs-dir=certs \
  --store=node2 \
  --listen-addr=0.0.0.0:26257 \
  --advertise-addr=db2.example.com:26257 \
  --http-addr=0.0.0.0:8080 \
  --join=db1.example.com:26257,db2.example.com:26257,db3.example.com:26257
```

2. Create Remote Users and Certificates

```text
-- Create users for remote access
CREATE USER appuser;
CREATE USER backupuser;
CREATE USER monitoruser;
-- For password-based authentication, set passwords
ALTER USER appuser WITH PASSWORD 'strong_app_password';
ALTER USER monitoruser WITH PASSWORD 'strong_monitor_password';
-- Grant appropriate privileges
GRANT ALL ON DATABASE myapp TO appuser;
GRANT SELECT ON DATABASE myapp TO monitoruser;
GRANT ALL ON DATABASE *.* TO backupuser;
```

3. Generate and Distribute Client Certificates

```text
# Create client certificates for remote users
cockroach cert create-client appuser --certs-dir=certs --ca-key=ca-key/ca.key cockroach cert create-client backupuser --certs-dir=certs --ca-key=ca-key/ca.key cockroach cert create-client monitoruser --certs-dir=certs --ca-key=ca-key/ca.key
# Securely distribute certificates to remote hosts
# Application server
scp certs/ca.crt certs/client.appuser.* appserver:/var/lib/cockroach/certs/
ssh appserver "chown -R app:app /var/lib/cockroach/certs && chmod 600 /var/lib/cockroach/certs/client.appuser.key"
# Backup server
scp certs/ca.crt certs/client.backupuser.* backupserver:/opt/backup/certs/
ssh backupserver "chown -R backup:backup /opt/backup/certs && chmod 600 /opt/backup/certs/client.backupuser.key"
# Monitoring server
scp certs/ca.crt certs/client.monitoruser.* monitor:/var/lib/monitoring/certs/ ssh monitor "chown -R monitor:monitor /var/lib/monitoring/certs && chmod 600 /var/lib/monitoring/certs/client.monitoruser.key"
```

4. Network Security Configuration

```text
# Configure firewall to restrict access (example with iptables)
# Allow only specific hosts to connect to CockroachDB port
iptables -A INPUT -p tcp --dport 26257 -s 10.0.1.100 -j ACCEPT  # app server iptables -A INPUT -p tcp --dport 26257 -s 10.0.1.200 -j ACCEPT  # backup server iptables -A INPUT -p tcp --dport 26257 -s 10.0.1.300 -j ACCEPT  # monitor server iptables -A INPUT -p tcp --dport 26257 -j DROP  # deny all others
# For cloud environments, use security groups or network policies
# Example AWS security group rule:
# Port: 26257, Protocol: TCP, Source: sg-app-servers
# Port: 26257, Protocol: TCP, Source: sg-backup-servers
```

5. Test Remote Connectivity

```text
# Test from application server
ssh appserver
cockroach sql --certs-dir=/var/lib/cockroach/certs --host=database-server:26257 --user=appuser
# Test from backup server
ssh backupserver
cockroach sql --certs-dir=/opt/backup/certs --host=database-server:26257 --user=backupuser
# Test connection pooling and load balancing
cockroach sql --certs-dir=certs --host=db1.example.com:26257,db2.example.com:26257,db3.example.com:26257 --user=appuser
```

## 6.4 Ensure Security Audit Logging Is Enabled (Manual)

Level: L1

1. Enable role-based SQL audit logging::
Enable role-based SQL audit logging
Configure sql.log.user_audit with appropriate rules. The setting uses a table‑like
syntax where each row specifies a user/role and a statement filter (ALL or NONE).
Example - audit all statements for all users:

```text
-- Example - audit all statements for all users:
SET CLUSTER SETTING sql.log.user_audit = 'ALL ALL';;
-- Example - audit all statements for specific roles (one per line):
SET CLUSTER SETTING sql.log.user_audit = '
admin ALL
root  ALL
';
```

(Adjust syntax to match your CockroachDB version's documented examples.)
2. Configure security logging channels in an auditable sink:
Ensure your logging configuration includes a security file group with the recommended
channels and auditable: true:

```text
sinks:
  file-groups:
    security:
      channels: [SESSIONS, USER_ADMIN, PRIVILEGES, SENSITIVE_ACCESS]
      auditable: true
```

Apply the configuration according to your deployment method (for example, via log-
config at node start or the appropriate cluster setting, depending on version).
3. Enable connection/authentication logging:
Turn on SQL client connection logging to the SESSIONS channel:

```text
SET CLUSTER SETTING server.auth_log.sql_connections.enabled = true;
```

4. (Optional) Optimize audit evaluation performance:
If you use complex sql.log.user_audit configurations, consider enabling reduced‑config
evaluation to compute the audit configuration once per session:

```text
SET CLUSTER SETTING sql.log.user_audit.reduced_config.enabled = true;
```

## 6.5 Ensure OCSP Certificate Revocation Checking Is Enabled (Manual)

Level: L1

1. Enable OCSP checking:
Configure OCSP mode based on organizational requirements:

```text
-- For production with reliable OCSP server: use strict mode
SET CLUSTER SETTING security.ocsp.mode = 'strict';
-- For environments where OCSP server availability cannot be guaranteed: use lax mode
SET CLUSTER SETTING security.ocsp.mode = 'lax';
```

Mode Selection:
strict: Recommended for production. Certificates will be rejected if OCSP
check fails or cannot be performed. Requires reliable OCSP server availability.
lax: Use when OCSP server availability cannot be guaranteed. Certificates are
validated even if OCSP check fails, but revoked certificates are still rejected
when OCSP check succeeds.
2. Configure OCSP cache and timeout (if needed):
Optimize OCSP performance and reliability:

```text
-- Configure OCSP query timeout (default: 3s)
SET CLUSTER SETTING security.ocsp.timeout = '5s';
```

Recommended Values:
Timeout: 3s to 10s (prevent blocking certificate validation)
3. Ensure certificates include OCSP responder URLs:
When generating certificates, ensure they include OCSP responder information:

```text
## When creating certificates, include OCSP responder URL in certificate extensions
# This is typically handled by the CA or certificate generation tool
cockroach cert create-client \
  client_name \
  --certs-dir=certs \
  --ca-key=ca-key/ca.key \
  --ocsp-url=https://ocsp.example.com
```

4. Certificate Validation

```text
# Verify certificate chain
openssl verify -CAfile certs/ca.crt certs/node.crt
# Check certificate expiration dates
for cert in certs/*.crt; do
  echo "Certificate: $cert"
  openssl x509 -in "$cert" -noout -dates
  echo
done
```

Note: OCSP responder URLs can be specified in certificates or configured separately
depending on the certificate generation method used.
5. Verify OCSP server availability:
Ensure OCSP responder is accessible and functioning:

```text
# Test OCSP responder accessibility
curl -I https://ocsp.example.com
# Test OCSP query
openssl ocsp -issuer certs/ca.crt -cert certs/client.crt \
  -url https://ocsp.example.com
```

6. Monitor OCSP checking:
After enabling OCSP, monitor for:
OCSP query failures or timeouts
Certificate validation failures due to OCSP issues
Performance impact from OCSP checking

```text
-- Monitor certificate validation (may require log analysis)
-- Check for OCSP-related errors in logs
```

7. Document OCSP configuration:
Maintain documentation of:
OCSP mode selection and rationale
OCSP server locations and availability requirements
Cache and timeout settings
Procedures for certificate revocation
Monitoring and alerting for OCSP failures

## 6.6 Ensure SQL Session Idle Timeouts Are Configured for SQL Roles (Manual)

Level: L1

1. Set idle timeout for a SQL role:
Set a reasonable timeout for idle connections:

```text
ALTER ROLE <role_name>
SET idle_in_session_timeout = '<duration>';
-- Example - set 30-minute idle timeout for a read-only role:
ALTER ROLE table_reader
SET idle_in_session_timeout = '30m';
```

Recommended Values
High-security environments: 10m-15m
Standard enterprise roles: 15m-30m
Administrative roles: 15m-30m (stricter values recommended)
Application roles: 30m-1h (with documented justification)
Values should reflect:
Organizational security policies
Compliance requirements
Justified business or application needs
2. Verify timeout configuration after applying settings:

```text
SHOW DEFAULT SESSION VARIABLES FOR ROLE <role_name>;
```

Expected Results:
idle_in_session_timeout reflects the newly configured value.
Note on Session Variable Precedence: idle_in_session_timeout will use the
newly configured default, but CockroachDB applies session variables according to a
precedence hierarchy. Even if you set idle_in_session_timeout globally (for
example with ALTER ROLE ALL SET idle_in_session_timeout = {value} or at
a role level), a user can:
Override it in their current session with SET idle_in_session_timeout =
{value},
and
Have it overridden by a more specific ALTER ROLE {role_name} IN DATABASE
{db_name} SET idle_in_session_timeout = {value} setting, which takes
precedence over broader role- or cluster-level defaults.
3. Document configuration:
Maintain documentation that includes:
Assigned timeout values per role
Rationale supporting each timeout (e.g., compliance mapping)
Exceptions or deviations
Review process and periodic re-validation
