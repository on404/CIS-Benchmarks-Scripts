#!/usr/bin/env bash
# CIS Docker Benchmark v1.7.0 - Level 1
# Made by cis_repo_builder.py from the commands in the benchmark.
#
#   ./l1_docker_v1.sh                          list the settings, change nothing
#   ./l1_docker_v1.sh --show                   list them with their commands
#   sudo ./l1_docker_v1.sh --apply             run every "ready" setting
#   sudo ./l1_docker_v1.sh --apply --only ID   run one setting, also a "review" one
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
        echo "This script is for Docker, but this computer runs $system $id $version."
        echo "Use the right script, or --force to run it anyway."
        exit 1
    fi
    LOG="$PWD/l1_docker_v1-$(date +%Y%m%d-%H%M%S).log"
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

TOTAL=51; seen=0; LIVE=0; CLEAR=""; COLS=80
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

setting 1.1.3 all review 'Ensure auditing is configured for the Docker daemon (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
systemctl restart auditd
:
CIS_COMMANDS

setting 1.1.4 all review 'Ensure auditing is configured for Docker files and directories - /run/containerd (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
systemctl restart auditd
:
CIS_COMMANDS

setting 1.1.5 all review 'Ensure auditing is configured for Docker files and directories - /var/lib/docker (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
systemctl restart auditd
:
CIS_COMMANDS

setting 1.1.6 all review 'Ensure auditing is configured for Docker files and directories - /etc/docker (Automated)' 'it also needs file content or a setting that is not a command; it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
systemctl restart auditd
:
CIS_COMMANDS

setting 3.1 all review 'Ensure that the docker.service file ownership is set to root:root (Automated)' 'it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
systemctl show -p FragmentPath docker.service

chown root:root /usr/lib/systemd/system/docker.service
:
CIS_COMMANDS

setting 3.2 all review 'Ensure that docker.service file permissions are appropriately set (Automated)' 'it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
systemctl show -p FragmentPath docker.service

chmod 644 /usr/lib/systemd/system/docker.service
:
CIS_COMMANDS

setting 3.3 all review 'Ensure that docker.socket file ownership is set to root:root (Automated)' 'it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
systemctl show -p FragmentPath docker.socket

chown root:root /usr/lib/systemd/system/docker.socket
:
CIS_COMMANDS

setting 3.4 all review 'Ensure that docker.socket file permissions are set to 644 or more restrictive (Automated)' 'it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
systemctl show -p FragmentPath docker.socket

chmod 644 /usr/lib/systemd/system/docker.socket
:
CIS_COMMANDS

setting 3.5 all ready 'Ensure that the /etc/docker directory ownership is set to root:root (Automated)' '' <<'CIS_COMMANDS'
set -e
chown root:root /etc/docker
:
CIS_COMMANDS

setting 3.6 all ready 'Ensure that /etc/docker directory permissions are set to 755 or more restrictively (Automated)' '' <<'CIS_COMMANDS'
set -e
chmod 755 /etc/docker
:
CIS_COMMANDS

setting 3.7 all review 'Ensure that registry certificate file ownership is set to root:root (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
chown root:root /etc/docker/certs.d/<registry-name>/*
:
CIS_COMMANDS

setting 3.8 all review 'Ensure that registry certificate file permissions are set to 444 or more restrictively (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
find /etc/docker/certs.d/ -type f -exec chmod 0444 {} \;
:
CIS_COMMANDS

setting 3.9 all review 'Ensure that TLS CA certificate file ownership is set to root:root (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
chown root:root <path to TLS CA certificate file>
:
CIS_COMMANDS

setting 3.10 all review 'Ensure that TLS CA certificate file permissions are set to 444 or more restrictively (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
chmod 444 <path to TLS CA certificate file>
:
CIS_COMMANDS

setting 3.11 all review 'Ensure that Docker server certificate file ownership is set to root:root (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
chown root:root <path to Docker server certificate file>
:
CIS_COMMANDS

setting 3.12 all review 'Ensure that the Docker server certificate file permissions are set to 444 or more restrictively (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
chmod 444 <path to Docker server certificate file>
:
CIS_COMMANDS

setting 3.13 all review 'Ensure that the Docker server certificate key file ownership is set to root:root (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
chown root:root <path to Docker server certificate key file>
:
CIS_COMMANDS

setting 3.14 all review 'Ensure that the Docker server certificate key file permissions are set to 400 (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
chmod 400 <path to Docker server certificate key file>
:
CIS_COMMANDS

setting 3.15 all ready 'Ensure that the Docker socket file ownership is set to root:docker (Automated)' '' <<'CIS_COMMANDS'
set -e
chown root:docker /var/run/docker.sock
:
CIS_COMMANDS

setting 3.16 all ready 'Ensure that the Docker socket file permissions are set to 660 or more restrictively (Automated)' '' <<'CIS_COMMANDS'
set -e
chmod 660 /var/run/docker.sock
:
CIS_COMMANDS

setting 3.23 all ready 'Ensure that the Containerd socket file ownership is set to root:root (Automated)' '' <<'CIS_COMMANDS'
set -e
chown root:root /run/containerd/containerd.sock
:
CIS_COMMANDS

setting 3.24 all ready 'Ensure that the Containerd socket file permissions are set to 660 or more restrictively (Automated)' '' <<'CIS_COMMANDS'
set -e
chmod 660 /run/containerd/containerd.sock
:
CIS_COMMANDS

setting 5.1 all review 'Ensure swarm mode is not Enabled, if not needed (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
docker swarm leave
:
CIS_COMMANDS

setting 5.2 all review 'Ensure that, if applicable, an AppArmor Profile is enabled (Manual)' 'CIS marks it as Manual; a command was rejoined from several lines; it has alternatives or conditions; it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
docker run --interactive --tty --security-opt="apparmor:PROFILENAME" ubuntu /bin/bash
:
CIS_COMMANDS

setting 5.4 all review 'Ensure that Linux kernel capabilities are restricted within containers (Manual)' 'CIS marks it as Manual; a command was rejoined from several lines; part of it is file content or output, not a command; it has a placeholder to fill in; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
docker run --cap-add={"Capability 1","Capability 2"} <Run arguments> <Container Image Name or ID> <Command>

docker run --cap-drop={"Capability 1","Capability 2"} <Run arguments> <Container Image Name or ID> <Command>

docker run --cap-drop=all --cap-add={"Capability 1","Capability 2"} <Run
arguments> <Container Image Name or ID> <Command>

docker service create --cap-drop=all --cap-add={"Capability 1","Capability 2"} <Run arguments> <Container Image Name or ID> <Command>
:
CIS_COMMANDS

setting 5.5 all review 'Ensure that privileged containers are not used (Manual)' 'CIS marks it as Manual; it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
docker run --interactive --tty --privileged centos /bin/bash
:
CIS_COMMANDS

setting 5.7 all review 'Ensure sshd is not run within containers (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
docker exec --interactive --tty <CONTAINER ID> sh

docker attach <CONTAINER ID>
:
CIS_COMMANDS

setting 5.9 all review 'Ensure that only needed ports are open on the container (Manual)' 'CIS marks it as Manual; a command was rejoined from several lines; it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
docker run --interactive --tty --publish 5000 --publish 5001 --publish 5002 centos /bin/bash
:
CIS_COMMANDS

setting 5.11 all review 'Ensure that the memory usage for containers is limited (Manual)' 'CIS marks it as Manual; a command was rejoined from several lines; it has a placeholder to fill in; it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
docker run -d --memory 256m centos sleep 1000

docker inspect --format='{{ .Id }}: Memory={{.HostConfig.Memory}} KernelMemory= {{.HostConfig.KernelMemory}} Swap={{.HostConfig.MemorySwap}}' <CONTAINER ID>
:
CIS_COMMANDS

setting 5.12 all review 'Ensure that CPU priority is set appropriately on containers (Manual)' 'CIS marks it as Manual; it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
docker run -d --cpu-shares 512 centos sleep 1000
:
CIS_COMMANDS

setting 5.13 all review 'Ensure that the container'\''s root filesystem is mounted as read only (Manual)' 'CIS marks it as Manual; a command was rejoined from several lines; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
docker run <Run arguments> --read-only <Container Image Name or ID> <Command>

docker run --interactive --tty --read-only --tmpfs "/run" --tmpfs "/tmp" centos /bin/bash

docker run --interactive --tty --read-only -v /opt/app/data:/run/app/data:rw centos /bin/bash

docker volume create -d convoy --opt o=size=20GB my-named-volume
docker run --interactive --tty --read-only -v my-named-volume:/run/app/data centos /bin/bash
:
CIS_COMMANDS

setting 5.14 all review 'Ensure that incoming container traffic is bound to a specific host interface (Manual)' 'CIS marks it as Manual; it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
docker run --detach --publish 10.2.3.4:49153:80 nginx
:
CIS_COMMANDS

setting 5.15 all review 'Ensure that the '\''on-failure'\'' container restart policy is set to '\''5'\'' (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
docker run --detach --restart=on-failure:5 nginx
:
CIS_COMMANDS

setting 5.16 all review 'Ensure that the host'\''s process namespace is not shared (Manual)' 'CIS marks it as Manual; it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
docker run --interactive --tty --pid=host centos /bin/bash
:
CIS_COMMANDS

setting 5.17 all review 'Ensure that the host'\''s IPC namespace is not shared (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
docker run --interactive --tty --ipc=host centos /bin/bash
:
CIS_COMMANDS

setting 5.18 all review 'Ensure that host devices are not directly exposed to containers (Manual)' 'CIS marks it as Manual; a command was rejoined from several lines; it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
docker run --interactive --tty --device=/dev/tty0:/dev/tty0:rwm --device=/dev/temp_sda:/dev/temp_sda:rwm centos bash

docker run --interactive --tty --device=/dev/tty0:/dev/tty0:rw --device=/dev/temp_sda:/dev/temp_sda:r centos bash
:
CIS_COMMANDS

setting 5.19 all review 'Ensure that the default ulimit is overwritten at runtime if needed (Manual)' 'CIS marks it as Manual; it has alternatives or conditions; it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
docker run -ti -d --ulimit nofile=1024:1024 centos sleep 1000
:
CIS_COMMANDS

setting 5.20 all review 'Ensure mount propagation mode is not set to shared (Manual)' 'CIS marks it as Manual; a command was rejoined from several lines; it has a placeholder to fill in; it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
docker run <Run arguments> --volume=/hostPath:/containerPath:shared <Container Image Name or ID> <Command>
:
CIS_COMMANDS

setting 5.21 all review 'Ensure that the host'\''s UTS namespace is not shared (Manual)' 'CIS marks it as Manual; it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
docker run --rm --interactive --tty --uts=host rhel7.2
:
CIS_COMMANDS

setting 5.26 all review 'Ensure that the container is restricted from acquiring additional privileges (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
docker run --rm -it --security-opt=no-new-privileges ubuntu bash
:
CIS_COMMANDS

setting 5.27 all review 'Ensure that container health is checked at runtime (Manual)' 'CIS marks it as Manual; it comes with an example to adapt; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
docker run -d --health-cmd='stat /etc/passwd || exit 1' nginx
:
CIS_COMMANDS

setting 5.29 all review 'Ensure that the PIDs cgroup limit is used (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in; it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
docker run -it --pids-limit 100 <Image ID>
:
CIS_COMMANDS

setting 5.31 all review 'Ensure that the host'\''s user namespaces are not shared (Manual)' 'CIS marks it as Manual; it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
docker run --rm -it --userns=host ubuntu bash
:
CIS_COMMANDS

setting 6.1 all review 'Ensure that image sprawl is avoided (Manual)' 'CIS marks it as Manual; a command was rejoined from several lines; it has a placeholder to fill in; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
docker images --quiet | xargs docker inspect --format '{{ .Id }}: Image={{ .Config.Image }}'

docker images

docker rmi <IMAGE ID>
:
CIS_COMMANDS

setting 6.2 all review 'Ensure that container sprawl is avoided (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
docker container prune
:
CIS_COMMANDS

setting 7.1 all review 'Ensure that the minimum number of manager nodes have been created in a swarm (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
docker node demote <ID>
:
CIS_COMMANDS

setting 7.5 all review 'Ensure that swarm manager is run in auto-lock mode (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
docker swarm init --autolock

docker swarm update --autolock
:
CIS_COMMANDS

setting 7.6 all review 'Ensure that the swarm manager auto-lock key is rotated periodically (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
docker swarm unlock-key --rotate
:
CIS_COMMANDS

setting 7.7 all review 'Ensure that node certificates are rotated as appropriate (Manual)' 'CIS marks it as Manual; it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
docker swarm update --cert-expiry 48h
:
CIS_COMMANDS

setting 7.8 all review 'Ensure that CA certificates are rotated as appropriate (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
docker swarm ca --rotate
:
CIS_COMMANDS

setting 7.9 all review 'Ensure that management plane traffic is separated from data plane traffic (Manual)' 'CIS marks it as Manual; it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
docker swarm init --advertise-addr=192.168.0.1 --data-path-addr=17.1.0.3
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
