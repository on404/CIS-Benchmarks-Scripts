#!/usr/bin/env bash
# CIS CockroachDB v25.x Benchmark v1.0.1 - Level 1
# Made by cis_repo_builder.py from the commands in the benchmark.
#
#   ./l1_cockroachdb_v25_x_v1.sh                          list the settings, change nothing
#   ./l1_cockroachdb_v25_x_v1.sh --show                   list them with their commands
#   sudo ./l1_cockroachdb_v25_x_v1.sh --apply             run every "ready" setting
#   sudo ./l1_cockroachdb_v25_x_v1.sh --apply --only ID   run one setting, also a "review" one
#
# Other options: --profile server|workstation|master|worker|edge, --skip ID, --force (ignore the system check)
# Read the commands and test on a virtual machine first.

APPLY=0; SHOW=0; FORCE=0; PROFILE=""; ONLY=" "; SKIP=" "
NEED_ROOT=1; WANT_SYSTEM=''; WANT_ID=''; WANT_VERSION=''
need() { [ -n "$2" ] || { echo "$1 needs a value"; exit 2; }; }
while [ $# -gt 0 ]; do
    case "$1" in
        --apply) APPLY=1 ;;
        --show) SHOW=1 ;;
        --force) FORCE=1 ;;
        --profile) need "$1" "$2"; PROFILE="$2"; shift ;;
        --only) need "$1" "$2"; ONLY="$ONLY$2 "; shift ;;
        --skip) need "$1" "$2"; SKIP="$SKIP$2 "; shift ;;
        -h|--help) sed -n '2,13p' "$0"; exit 0 ;;
        *) echo "Unknown option: $1 (see --help)"; exit 2 ;;
    esac
    shift
done
case "$PROFILE" in ""|server|workstation|master|worker|edge) ;; *) echo "--profile must be server, workstation, master, worker or edge"; exit 2 ;; esac

if [ "$APPLY" = 1 ]; then
    [ "$NEED_ROOT" = 0 ] || [ "$(id -u)" = 0 ] || { echo "Run this with sudo."; exit 1; }
    system=$(uname -s); id=""; version=""
    if [ "$system" = Darwin ]; then
        id=macos; version=$(sw_vers -productVersion)
    elif [ "$system" = AIX ]; then
        version=$(oslevel)
    elif [ "$system" = FreeBSD ]; then
        version=$(uname -r)
    elif [ -r /etc/os-release ]; then
        id=$(. /etc/os-release; echo "$ID"); version=$(. /etc/os-release; echo "$VERSION_ID")
    fi
    match=1
    [ -z "$WANT_SYSTEM" ] || [ "$system" = "$WANT_SYSTEM" ] || match=0
    [ -z "$WANT_ID" ] || [ "$id" = "$WANT_ID" ] || match=0
    [ -z "$WANT_VERSION" ] || case "$version." in "$WANT_VERSION".*) ;; *) match=0 ;; esac
    if [ "$match" = 0 ] && [ "$FORCE" = 0 ]; then
        echo "This script is for CockroachDB v25.x, but this computer runs $system $id $version."
        echo "Use the right script, or --force to run it anyway."
        exit 1
    fi
    LOG="$PWD/l1_cockroachdb_v25_x_v1-$(date +%Y%m%d-%H%M%S).log"
    WORK="${TMPDIR:-/tmp}/cis-$$-$RANDOM$RANDOM"
    (umask 077; mkdir "$WORK" && mkdir "$WORK/empty") || exit 1
    TMP="$WORK/commands"
    # Package managers must not stop to ask a question
    export DEBIAN_FRONTEND=noninteractive
    apt() { command apt-get -y "$@"; }; apt-get() { command apt-get -y "$@"; }
    dnf() { command dnf -y "$@"; }; yum() { command yum -y "$@"; }
    zypper() { command zypper --non-interactive "$@"; }
    export -f apt apt-get dnf yum zypper
    trap 'rm -rf "$WORK"' EXIT
fi
done_count=0; failed=0; review=0; other=0; ready=0

TOTAL=18; seen=0; LIVE=0; CLEAR=""; COLS=80
if [ "$APPLY" = 1 ] && [ -t 1 ]; then
    LIVE=1; CLEAR=$(printf '\r\033[K')
    COLS=$(tput cols 2>/dev/null) || COLS=80
    [ "${COLS:-0}" -gt 20 ] || COLS=80
fi

# The progress bar: one line that updates in place, only in a terminal
progress() {
    [ "$LIVE" = 1 ] || return 0
    local full=$((seen * 24 / TOTAL)) marks="########################" dots="........................" line
    line="[${marks:0:full}${dots:full}] $((seen * 100 / TOTAL))% $seen/$TOTAL | $1"
    printf '%s%s' "$CLEAR" "${line:0:$((COLS - 1))}"
}
say() { printf '%s%s\n' "$CLEAR" "$1"; }

# Run commands with the shell their first line names (ksh on AIX, for example), or else bash
run_with_shell() {
    local first shell
    first=$(head -n 1 "$1")
    shell=${first#\#!}; shell=${shell%% *}
    case "$first" in
        "#!"*/env\ *) shell=$(command -v "$(printf '%s' "${first#*env }" | cut -d' ' -f1)") ;;
    esac
    if [ "${first:0:2}" = "#!" ] && [ -n "$shell" ] && [ -x "$shell" ]; then "$shell" "$1"; else bash "$1"; fi
}

# setting ID ROLE STATE TITLE REASON, with the commands on standard input
setting() {
    local id="$1" role="$2" state="$3" title="$4" reason="$5" code chosen=0
    code=$(cat)
    progress "$id $title"
    seen=$((seen + 1))
    case "$SKIP" in *" $id "*) return ;; esac
    if [ "$ONLY" != " " ]; then
        case "$ONLY" in *" $id "*) chosen=1 ;; *) return ;; esac
    fi
    if [ "$role" != all ] && [ "$role" != "$PROFILE" ]; then
        other=$((other + 1))
        [ "$PROFILE" ] || say "[$role only] $id $title (choose with --profile)"
        return
    fi
    if [ "$APPLY" = 0 ]; then
        if [ "$state" = ready ]; then ready=$((ready + 1)); else review=$((review + 1)); fi
        say "[$state] $id $title${reason:+ - $reason}"
        [ "$SHOW" = 1 ] && printf '%s\n' "$code" | sed 's/^/      /'
        return
    fi
    if [ "$state" != ready ] && [ "$chosen" = 0 ]; then review=$((review + 1)); return; fi
    if printf '%s\n' "$code" | grep -E '(^|[^<])<[A-Za-z][^<>]*>' > /dev/null; then
        failed=$((failed + 1)); say "[failed] $id $title - first replace the <...> values in this script"; return
    fi
    printf '%s\n' "$code" > "$TMP"
    { echo; echo "=== $id $title"; } >> "$LOG"
    if ! bash -n "$TMP" >> "$LOG" 2>&1; then
        failed=$((failed + 1)); say "[failed] $id $title - the commands are not complete, see the PDF"; return
    fi
    # Run in an empty folder: some commands act on the current folder when a file they expect is missing
    if (cd "$WORK/empty" && run_with_shell "$TMP") < /dev/null > "$WORK/output" 2>&1; then
        done_count=$((done_count + 1)); say "[done] $id $title"
    else
        failed=$((failed + 1)); say "[failed] $id $title - $(grep . "$WORK/output" | tail -n 1 | cut -c1-150)"
    fi
    cat "$WORK/output" >> "$LOG"
}

setting 1.1 all review 'Obtain the binary from an official and trusted source and verify the SHA-256 sum after downloading. (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines' <<'CIS_COMMANDS'
set -e
#Example: Linux ARM64; Adjust VERSION as needed
VERSION="v25.3.4"
wget "https://binaries.cockroachdb.com/cockroach-${VERSION}.linux-amd64.tgz" # for Linux x86_64 use "https://binaries.cockroachdb.com/cockroach-${VERSION}.linux-amd64.tgz"
wget "https://binaries.cockroachdb.com/cockroach-${VERSION}.linux-amd64.tgz.sha256sum" # for Linux x86_64 use "https://binaries.cockroachdb.com/cockroach-${VERSION}.linux-amd64.tgz.sha256sum"
# Verify checksum
sha256sum "cockroach-${VERSION}.linux-amd64.tgz"
cat "cockroach-${VERSION}.linux-amd64.tgz.sha256sum"
:
CIS_COMMANDS

setting 1.2 all review 'Ensure CockroachDB systemd Service Files Are Enabled (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
mkdir /var/lib/cockroach

useradd cockroach

mv certs /var/lib/cockroach/

chown -R cockroach /var/lib/cockroach

systemctl daemon-reload
systemctl enable cockroach.service
systemctl start cockroach.service

systemctl stop cockroach.service
:
CIS_COMMANDS

setting 1.3 all review 'Ensure CockroachDB Cluster is Initialized Securely with TLS (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in; it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
# Create directories for certificates
`certs` : You'll generate your CA certificate and all node and client certificates and keys in this directory.
`my-safe-directory` : You'll generate your CA key in this directory and then reference the key when generating node and client certificates.
mkdir certs my-safe-directory
# Generate the cluster Certificate Authority (CA)
cockroach cert create-ca \
  --certs-dir=certs \
  --ca-key=my-safe-directory/ca.key

NOTE: Replace <node-ip>, <node-hostname>, and <load-balancer> addresses. cockroach cert create-node \
  <node-internal-ip> \
  <node-external-ip> \
  <node-hostname> \
  localhost \
  127.0.0.1 \
  <load-balancer-ip> \
  <load-balancer-hostname> \
  --certs-dir=certs \
  --ca-key=my-safe-directory/ca.key

chown -R cockroach:cockroach /var/lib/cockroach

sudo systemctl daemon-reload
sudo systemctl enable cockroach.service
sudo systemctl start cockroach.service

systemctl status cockroach.service

# Run once from the local machine:
cockroach init \
--certs-dir=certs \
--host=<first-node-host>
:
CIS_COMMANDS

setting 1.4 all review 'Do Not Use the --insecure Flag in Production Environments Under Any Circumstances (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo systemctl stop cockroach.service

sudo systemctl daemon-reload
sudo systemctl start cockroach.service

sudo grep -Rl "--insecure" /etc/systemd/system | xargs sudo sed -i '/--insecure/d' sudo systemctl daemon-reload
sudo systemctl restart cockroach.service
:
CIS_COMMANDS

setting 1.5 all review 'Ensure All Cluster Nodes Are Running the Exact Same Version, Including the Patch Release Number (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
systemctl start cockroach.service
:
CIS_COMMANDS

setting 1.6 all review 'Establish a Process for Rolling Upgrades to Apply Security Patches Without Downtime (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
systemctl start cockroach.service
:
CIS_COMMANDS

setting 1.7 all review 'Ensure Encryption at Rest Keys Are Managed by an External KMS and Retrieved at Startup (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; it has a placeholder to fill in; a file has to be edited' <<'CIS_COMMANDS'
set -e
# Create a secure directory separate from data
sudo mkdir -p /secure-keys
Move/Generate key
sudo mv /path/to/generated.key /secure-keys/crdb-store.key
# Restrict permissions
sudo chown -R cockroach:cockroach /secure-keys
sudo chmod 700 /secure-keys
sudo chmod 400 /secure-keys/crdb-store.key

sudo systemctl daemon-reload
sudo systemctl restart cockroach.service
:
CIS_COMMANDS

setting 2.2 all review 'Ensure Each CockroachDB Node Runs as a Dedicated Process on a Separate Host (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
# Identify all cockroach start processes
ps -ef | grep '[c]ockroach start'
# Stop via systemd if used (assuming only one service should remain)
systemctl stop cockroach.service

mkdir /var/lib/cockroach
useradd cockroach
chown -R cockroach /var/lib/cockroach
:
CIS_COMMANDS

setting 2.3 all review 'Do Not Grant Sudo Privileges to the CockroachDB Process User (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited' <<'CIS_COMMANDS'
set -e
Create Cockroach directory
mkdir -p /var/lib/cockroach
# Create a Unix user named 'cockroach'
useradd cockroach
# Make the directory owned by 'cockroach'
chown -R cockroach /var/lib/cockroach

sudo systemctl daemon-reload
sudo systemctl restart cockroach
:
CIS_COMMANDS

setting 2.5 all review 'Disable Linux Memory Swapping to Prevent Performance and Stability Issues (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it also needs file content or a setting that is not a command; a file has to be edited; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
Open /etc/fstab in a text editor (e.g., nano or vi)
sudo nano /etc/fstab
# Locate and comment out the swap entry (add a '#' at the start)
/dev/mapper/centos-swap swap swap defaults 0 0  <-- This line should be commented
:
CIS_COMMANDS

setting 2.6 all review 'Configure Transparent Huge Pages (THP) to madvise to Avoid Increased Memory Usage (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
echo madvise | sudo tee /sys/kernel/mm/transparent_hugepage/enabled
#Optionally, align the defrag behavior:
echo madvise | sudo tee /sys/kernel/mm/transparent_hugepage/defrag
:
CIS_COMMANDS

setting 2.7 all review 'Set the File Descriptor Limit to at Least 15,000 to Accommodate Cluster Growth (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo systemctl daemon-reload

sudo systemctl restart cockroach.service

sudo systemctl daemon-reload

cat /proc/sys/fs/file-max       # check current
echo 150000 | sudo tee /proc/sys/fs/file-max
:
CIS_COMMANDS

setting 3.1 all review 'Ensure CockroachDB Logging Is Enabled and Logs Are Securely Stored (Manual) (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited' <<'CIS_COMMANDS'
set -e
mkdir -p /var/lib/cockroach/logs
chown -R cockroach:cockroach /var/lib/cockroach/logs
chmod 700 /var/lib/cockroach/logs

sudo systemctl daemon-reload
sudo systemctl restart cockroach.service

chmod 640 /var/lib/cockroach/logs/*.log
:
CIS_COMMANDS

setting 3.2 all review 'Ensure Log Rotation and Retention Settings Are Configured (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo systemctl daemon-reload
sudo systemctl restart securecockroachdb
:
CIS_COMMANDS

setting 6.1 all review 'Ensure Certificate File Permissions and Validity (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
chmod 600 /var/lib/cockroach/certs/*.key

chown -R cockroach:cockroach /var/lib/cockroach/certs
:
CIS_COMMANDS

setting 6.2 all review 'Ensure local connections via UNIX domain sockets are configured correctly (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it uses an example user name' <<'CIS_COMMANDS'
set -e
Start CockroachDB with custom socket directory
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

# Test as root user
cockroach sql --certs-dir=certs --host=/tmp --user=root
# Test as regular user
su - localuser
cockroach sql --certs-dir=/home/localuser/.cockroach-certs --host=/tmp --user=localuser

# Remove world permissions from socket if needed (depends on use case)
Note: This may prevent legitimate access by other users
chmod 660 /tmp/.s.PGSQL.26257
# For production, consider dedicated socket directory
mkdir -p /var/lib/cockroach/sockets
chown cockroach:cockroach /var/lib/cockroach/sockets
chmod 750 /var/lib/cockroach/sockets
:
CIS_COMMANDS

setting 6.3 all review 'Ensure remote connections via TCP/IP sockets are configured correctly (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in; it uses example details, such as a company name or email, to replace with your own; a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
Start CockroachDB listening on appropriate network interfaces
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

# Configure firewall to restrict access (example with iptables)
# Allow only specific hosts to connect to CockroachDB port
iptables -A INPUT -p tcp --dport 26257 -s 10.0.1.100 -j ACCEPT  # app server iptables -A INPUT -p tcp --dport 26257 -s 10.0.1.200 -j ACCEPT  # backup server iptables -A INPUT -p tcp --dport 26257 -s 10.0.1.300 -j ACCEPT  # monitor server iptables -A INPUT -p tcp --dport 26257 -j DROP  # deny all others
# For cloud environments, use security groups or network policies
Example AWS security group rule:
Port: 26257, Protocol: TCP, Source: sg-app-servers
Port: 26257, Protocol: TCP, Source: sg-backup-servers

# Test from application server
ssh appserver
cockroach sql --certs-dir=/var/lib/cockroach/certs --host=database-server:26257 --user=appuser
# Test from backup server
ssh backupserver
cockroach sql --certs-dir=/opt/backup/certs --host=database-server:26257 --user=backupuser
# Test connection pooling and load balancing
cockroach sql --certs-dir=certs --host=db1.example.com:26257,db2.example.com:26257,db3.example.com:26257 --user=appuser
:
CIS_COMMANDS

setting 6.5 all review 'Ensure OCSP Certificate Revocation Checking Is Enabled (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in; it has alternatives or conditions; it uses example details, such as a company name or email, to replace with your own' <<'CIS_COMMANDS'
set -e
## When creating certificates, include OCSP responder URL in certificate extensions
# This is typically handled by the CA or certificate generation tool
cockroach cert create-client \
  client_name \
  --certs-dir=certs \
  --ca-key=ca-key/ca.key \
  --ocsp-url=https://ocsp.example.com

# Verify certificate chain
openssl verify -CAfile certs/ca.crt certs/node.crt
# Check certificate expiration dates
for cert in certs/*.crt; do
  echo "Certificate: $cert"
  openssl x509 -in "$cert" -noout -dates
  echo
done

Test OCSP responder accessibility
curl -I https://ocsp.example.com
Test OCSP query
openssl ocsp -issuer certs/ca.crt -cert certs/client.crt \
  -url https://ocsp.example.com
:
CIS_COMMANDS


progress "finished"
echo
if [ "$APPLY" = 1 ]; then
    echo "$done_count done, $failed failed, $review left to review, $other for another profile. Log: $LOG"
    [ "$failed" = 0 ]
else
    echo "$ready ready, $review to review, $other for another profile. Nothing was changed."
fi
