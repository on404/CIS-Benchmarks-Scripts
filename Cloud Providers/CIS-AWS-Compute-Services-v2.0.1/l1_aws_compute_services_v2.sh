#!/usr/bin/env bash
# CIS AWS Compute Services Benchmark v2.0.1 - Level 1
# Made by cis_repo_builder.py from the commands in the benchmark.
#
#   ./l1_aws_compute_services_v2.sh                          list the settings, change nothing
#   ./l1_aws_compute_services_v2.sh --show                   list them with their commands
#   ./l1_aws_compute_services_v2.sh --apply             run every "ready" setting
#   ./l1_aws_compute_services_v2.sh --apply --only ID   run one setting, also a "review" one
#
# Other options: --profile server|workstation|master|worker|edge, --skip ID, --force (ignore the system check)
# Read the commands and test on a virtual machine first.

APPLY=0; SHOW=0; FORCE=0; PROFILE=""; ONLY=" "; SKIP=" "
NEED_ROOT=0; WANT_SYSTEM=''; WANT_ID=''; WANT_VERSION=''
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
        echo "This script is for AWS Compute Services, but this computer runs $system $id $version."
        echo "Use the right script, or --force to run it anyway."
        exit 1
    fi
    LOG="$PWD/l1_aws_compute_services_v2-$(date +%Y%m%d-%H%M%S).log"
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

TOTAL=27; seen=0; LIVE=0; CLEAR=""; COLS=80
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

setting 2.1.2 all review 'Ensure Amazon Machine Images (AMIs) are encrypted (Automated)' 'a command was rejoined from several lines; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
aws ec2 copy-image --name <New_AMI_Name> --source-image-id <Image-ID> --source-region <region> --encrypted

aws ec2 deregister-image --image-id <Image-ID>
:
CIS_COMMANDS

setting 2.2.1 all review 'Ensure EBS volume encryption is enabled (Automated)' 'it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
aws --region <region> ec2 enable-ebs-encryption-by-default
:
CIS_COMMANDS

setting 2.2.2 all review 'Ensure Public Access to EBS Snapshots is Disabled (Automated)' 'it has a placeholder to fill in; it removes or turns off something in your account' <<'CIS_COMMANDS'
set -e
aws ec2 modify-snapshot-attribute \
   --snapshot-id <snapshot-ID> \
   --attribute createVolumePermission \
   --operation remove --group-name all
:
CIS_COMMANDS

setting 2.2.3 all review 'Ensure EBS volume snapshots are encrypted (Automated)' 'a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in; it removes or turns off something in your account' <<'CIS_COMMANDS'
set -e
aws ec2 copy-snapshot --source-region  <region> --source-snapshot-id <snap-id> --description "Name of the new snapshot" --encrypted

aws ec2 describe-snapshots --owner-ids <account id> --filter Name=status,Values=completed --query "Snapshots[*].{ID:SnapshotId}"

aws ec2 describe-snapshots --snapshot-id <snap-name> --query "Snapshots[*].{Encrypt:Encrypted}"

aws ec2 delete-snapshot --snapshot-id <snap-name>
:
CIS_COMMANDS

setting 2.2.4 all review 'Ensure unused EBS volumes are removed (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in; the next step depends on what the command shows; it removes or turns off something in your account' <<'CIS_COMMANDS'
set -e
aws ec2 delete-volume --volume-id <vol-name>
:
CIS_COMMANDS

setting 2.3 all review 'Ensure Tag Policies are Enabled (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
aws organizations enable-policy-type --root-id <RootID>  --policy-type TAG_POLICIES
:
CIS_COMMANDS

setting 2.10 all review 'Ensure unused ENIs are removed (Manual)' 'CIS marks it as Manual; a command was rejoined from several lines; it removes or turns off something in your account' <<'CIS_COMMANDS'
set -e
aws ec2 delete-network-interface --region us-east-1 --network-interface-id eni-1234abcd
:
CIS_COMMANDS

setting 2.12 all review 'Ensure EBS volumes attached to an EC2 instance is marked for deletion upon instance termination (Manual)' 'CIS marks it as Manual; a command was rejoined from several lines' <<'CIS_COMMANDS'
set -e
aws ec2 modify-instance-attribute --instance-id i-123456abcdefghi0 --block-device-mappings "[{\"DeviceName\": \"/dev/sda\",\"Ebs\":{\"DeleteOnTermination\":true}}]"
:
CIS_COMMANDS

setting 2.14 all review 'Ensure EC2 Auto Scaling Groups Propagate Tags to EC2 Instances that it launches (Automated)' 'a command was rejoined from several lines; a file has to be edited' <<'CIS_COMMANDS'
set -e
aws autoscaling create-or-update-tags \
    --tags ResourceId=example-autoscaling-group,ResourceType=auto-scaling-group,Key=TagKey,Value=TagValue,PropagateAtLaunch=true
:
CIS_COMMANDS

setting 3.2 all review 'Ensure '\''assignPublicIp'\'' is set to '\''DISABLED'\'' for Amazon ECS services (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
aws ecs update-service --cluster <cluster-arn> --service <service-arn> --network-configuration '{"awsvpcConfiguration":{"subnets":["<subnet-
id>"],"securityGroups":["<security-group-id>"],"assignPublicIp":"DISABLED"}}'
:
CIS_COMMANDS

setting 3.8 all review 'Ensure Amazon ECS Fargate services are using the latest Fargate platform version (Automated)' 'a command was rejoined from several lines; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
aws ecs update-service --cluster <cluster-arn> --service <service-arn> --platform-version LATEST
:
CIS_COMMANDS

setting 3.16 all review 'Ensure ECS Exec sessions have audit logging enabled (Manual)' 'CIS marks it as Manual; a command was rejoined from several lines; part of it is file content or output, not a command; it has a placeholder to fill in; it uses a value that you have to set first' <<'CIS_COMMANDS'
set -e
aws logs create-log-group --log-group-name /ecs/exec-audit-logs --region $AWS_REGION
aws logs put-retention-policy --log-group-name /ecs/exec-audit-logs --region $AWS_REGION \
  --retention-in-days 365

aws ecs update-cluster --cluster <cluster-name> --region $AWS_REGION \
  --configuration '{
    "executeCommandConfiguration": {
      "logging": "OVERRIDE",
      "logConfiguration": {
        "cloudWatchLogGroupName": "/ecs/exec-audit-logs"
      }
    }
  }'

aws ecs update-service --cluster <cluster-name> --service <service-name> --region $AWS_REGION \
  --force-new-deployment

aws ecs describe-clusters --clusters <cluster-name> --include CONFIGURATIONS --region $AWS_REGION \
  --query 'clusters[].configuration.executeCommandConfiguration' --output json
:
CIS_COMMANDS

setting 5.3 all review 'Disable SSH and RDP ports for Lightsail instances when not needed. (Manual)' 'CIS marks it as Manual; a command was rejoined from several lines; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
aws lightsail close-instance-public-ports --instance-name <Windows_Instance_Name> --port-info fromPort=22,protocol=TCP,toPort=22

aws lightsail close-instance-public-ports --instance-name <Linux_Instance_Name> --port-info fromPort=3389,protocol=TCP,toPort=3389

aws lightsail close-instance-public-ports --instance-name <ANY_Instance_Name> --port-info fromPort=80,protocol=TCP,toPort=80
:
CIS_COMMANDS

setting 5.4 all review 'Ensure SSH is restricted to only IP address that should have this access. (Manual)' 'CIS marks it as Manual; a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in; a file has to be edited' <<'CIS_COMMANDS'
set -e
aws lightsail put-instance-public-ports --instance-name <instance_name> --port-info fromPort=22,protocol=TCP,toPort=22,cidrs=110.111.221.100/32,110.111.221.202/32

aws lightsail get-instance-port-states --instance-name <instance_name>
:
CIS_COMMANDS

setting 5.5 all review 'Ensure RDP is restricted to only IP address that should have this access. (Manual)' 'CIS marks it as Manual; a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in; a file has to be edited' <<'CIS_COMMANDS'
set -e
aws lightsail put-instance-public-ports --instance-name <instance_name> --port-info fromPort=3389,protocol=TCP,toPort=3389,cidrs=110.111.221.100/32,110.111.221.202/32

aws lightsail get-instance-port-states --instance-name <instance_name>
:
CIS_COMMANDS

setting 5.8 all review 'Ensure Lightsail instances are attached to the buckets (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; the next step depends on what the command shows' <<'CIS_COMMANDS'
set -e
aws lightsail create-bucket --bucket-name test-cli-bucket2 --bundle-id small_1_0

aws lightsail get-bucket-bundles
"bundles": [
        {
            "bundleId": "small_1_0",
            "name": "Object Storage 5GB",
            "price": 1.0,
            "storagePerMonthInGb": 5,
            "transferPerMonthInGb": 25,
            "isActive": true
        },
        {
            "bundleId": "medium_1_0",
            "name": "Object Storage 100GB",
            "price": 3.0,
            "storagePerMonthInGb": 100,
            "transferPerMonthInGb": 250,
            "isActive": true
        },
        {
            "bundleId": "large_1_0",
            "name": "Object Storage 250GB",
            "price": 5.0,
            "storagePerMonthInGb": 250,
            "transferPerMonthInGb": 500,
            "isActive": true
:
CIS_COMMANDS

setting 5.9 all review 'Ensure that your Lightsail buckets are not publicly accessible (Manual)' 'CIS marks it as Manual; a command was rejoined from several lines; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
aws lightsail update-bucket --bucket-name <name from list in audit> --access-rules getObject="private",allowPublicOverrides=false
:
CIS_COMMANDS

setting 12.6 all review 'Ensure Lambda functions are not exposed to everyone. (Manual)' 'CIS marks it as Manual; a command was rejoined from several lines; it removes or turns off something in your account' <<'CIS_COMMANDS'
set -e
aws lambda remove-permission --function-name "name_of_function" --statement-id "SID_of_Statement"

aws lambda add-permission --function-name "name_of_function" --statement-id "correctaccess" --principal "012345678910" --action lambda:InvokeFunction
:
CIS_COMMANDS

setting 12.11 all review 'Ensure that the runtime environment versions used for your Lambda functions do not have end of support dates. (Manual)' 'CIS marks it as Manual; a command was rejoined from several lines; a file has to be edited; the next step depends on what the command shows' <<'CIS_COMMANDS'
set -e
aws lambda update-function-configuration --output table --query 'Functions[*].FunctionName'

aws lambda get-function-configuration --function-name "name_of_fuunction" --function-name "name_of_function" --runtime "python3.9"
:
CIS_COMMANDS

setting 12.13 all review 'Ensure Lambda layers are not shared publicly (Manual)' 'CIS marks it as Manual; a command was rejoined from several lines; it has a placeholder to fill in; it removes or turns off something in your account; it uses a value that you have to set first' <<'CIS_COMMANDS'
set -e
aws lambda remove-layer-version-permission --layer-name <layer-name> --region $AWS_REGION \
  --version-number <version> --statement-id <statement-id>

aws lambda add-layer-version-permission --layer-name <layer-name> --region $AWS_REGION \
  --version-number <version> --statement-id "allow-account-123" \
  --action lambda:GetLayerVersion --principal "123456789012"
:
CIS_COMMANDS

setting 12.14 all review 'Ensure Lambda recursive invocation detection is enabled (Manual)' 'CIS marks it as Manual; a command was rejoined from several lines; it has a placeholder to fill in; it uses a value that you have to set first' <<'CIS_COMMANDS'
set -e
aws lambda put-function-recursion-config --function-name <function-name> --region $AWS_REGION \
  --recursive-loop Terminate
:
CIS_COMMANDS

setting 12.15 all review 'Ensure Lambda function URLs do not use wildcard CORS origins (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in; it uses example details, such as a company name or email, to replace with your own; it uses a value that you have to set first' <<'CIS_COMMANDS'
set -e
aws lambda update-function-url-config --function-name <function-name> --region $AWS_REGION \
  --cors '{
    "AllowOrigins": ["https://app.example.com", "https://admin.example.com"],
    "AllowMethods": ["GET", "POST"],
    "AllowHeaders": ["Content-Type", "Authorization"],
    "AllowCredentials": true
  }'
:
CIS_COMMANDS

setting 12.16 all ready 'Ensure AWS Lambda Function URLs are configured to use AWS IAM authentication (Automated)' '' <<'CIS_COMMANDS'
set -e
aws lambda update-function-url-config --function-name <function-
:
CIS_COMMANDS

setting 17.1 all review 'Ensure Image Builder distribution configurations do not publicly share AMIs (Manual)' 'CIS marks it as Manual; a command was rejoined from several lines; part of it is file content or output, not a command; it has a placeholder to fill in; it removes or turns off something in your account; it uses a value that you have to set first' <<'CIS_COMMANDS'
set -e
# Retrieve current config
aws imagebuilder get-distribution-configuration --distribution-configuration-arn <arn> \
  --region $AWS_REGION --query 'distributionConfiguration' > /tmp/dist-config.json
Edit /tmp/dist-config.json: in each distributions[].amiDistributionConfiguration.launchPermission,
remove the "userGroups": ["all"] entry. To restrict to specific accounts, replace with:
"userIds": ["<account-id-1>", "<account-id-2>"]
# To make AMIs private to the source account only, remove the launchPermission key entirely.
# Apply the updated config
aws imagebuilder update-distribution-configuration --distribution-configuration-arn <arn> \
  --region $AWS_REGION --distributions file:///tmp/dist-config.json

aws ec2 describe-images --owners self --filters Name=is-public,Values=true --region $AWS_REGION \
  --query 'Images[?starts_with(Name, `<image-builder-
prefix>`)].[ImageId,Name,Public]' --output table
:
CIS_COMMANDS

setting 18.1 all review 'Ensure ECR repositories have image scanning enabled (Manual)' 'CIS marks it as Manual; a command was rejoined from several lines; it has a placeholder to fill in; it uses a value that you have to set first' <<'CIS_COMMANDS'
set -e
aws ecr put-registry-scanning-configuration --region $AWS_REGION \
  --scan-type ENHANCED \
  --rules '[{"scanFrequency":"CONTINUOUS_SCAN","repositoryFilters":[{"filter":"*","filterType":"WILDCARD"}]}]'

aws ecr put-image-scanning-configuration --region $AWS_REGION \
  --repository-name <repo-name> \
  --image-scanning-configuration scanOnPush=true
:
CIS_COMMANDS

setting 18.3 all review 'Ensure ECR repositories use immutable image tags (Manual)' 'CIS marks it as Manual; a command was rejoined from several lines; it has a placeholder to fill in; it uses a value that you have to set first' <<'CIS_COMMANDS'
set -e
aws ecr put-image-tag-mutability --repository-name <repo-name> --region $AWS_REGION \
  --image-tag-mutability IMMUTABLE
:
CIS_COMMANDS

setting 18.4 all review 'Ensure private ECR repositories do not allow public access via resource policies (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in; it has alternatives or conditions; a file has to be edited; it removes or turns off something in your account; it uses a value that you have to set first' <<'CIS_COMMANDS'
set -e
# Retrieve current policy
aws ecr get-repository-policy --repository-name <repo-name> --region $AWS_REGION \
  --query 'policyText' --output text > /tmp/repo-policy.json

aws ecr set-repository-policy --repository-name <repo-name> --region $AWS_REGION \
  --policy-text file:///tmp/repo-policy.json

aws ecr delete-repository-policy --repository-name <repo-name> --region $AWS_REGION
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
