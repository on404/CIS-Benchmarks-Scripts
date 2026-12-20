#!/usr/bin/env bash
# CIS Amazon Web Services Foundations Benchmark v7.1.0 - Level 2
# Made by cis_repo_builder.py from the commands in the benchmark.
#
#   ./l2_amazon_web_services_foundations_v7.sh                          list the settings, change nothing
#   ./l2_amazon_web_services_foundations_v7.sh --show                   list them with their commands
#   ./l2_amazon_web_services_foundations_v7.sh --apply             run every "ready" setting
#   ./l2_amazon_web_services_foundations_v7.sh --apply --only ID   run one setting, also a "review" one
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
        echo "This script is for Amazon Web Services Foundations, but this computer runs $system $id $version."
        echo "Use the right script, or --force to run it anyway."
        exit 1
    fi
    LOG="$PWD/l2_amazon_web_services_foundations_v7-$(date +%Y%m%d-%H%M%S).log"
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

TOTAL=34; seen=0; LIVE=0; CLEAR=""; COLS=80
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

setting 2.16 all review 'Ensure IAM instance roles are used for AWS resource access from instances (Automated)' 'a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
aws ec2 associate-iam-instance-profile --region <region-name> --instance-id <Instance-ID> --iam-instance-profile Name="Instance-Profile-Name"

aws ec2 describe-instances --region <region-name> --instance-id <Instance-ID> --query 'Reservations[*].Instances[*].IamInstanceProfile'
:
CIS_COMMANDS

setting 3.1.1 all review 'Ensure S3 Bucket Policy is set to deny HTTP requests (Automated)' 'a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
aws s3api get-bucket-policy --bucket <bucket_name> --query Policy --output text > policy.json

aws s3api put-bucket-policy --bucket <bucket_name> --policy file://policy.json
:
CIS_COMMANDS

setting 3.1.2 all review 'Ensure MFA Delete is enabled on S3 buckets (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
aws s3api put-bucket-versioning \
  --bucket my-bucket \
  --versioning-configuration Status=Enabled,MFADelete=Enabled \
  --mfa "arn:aws:iam::<account-id>:mfa/root-account-mfa-device <MFA-code>"
:
CIS_COMMANDS

setting 3.2.5 all review 'Ensure Deletion Protection is Enabled for RDS Instances (Manual)' 'CIS marks it as Manual; a command was rejoined from several lines; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
aws rds modify-db-instance --db-instance-identifier <db-instance-identifier> --deletion-protection
:
CIS_COMMANDS

setting 4.2 all review 'Ensure CloudTrail log file validation is enabled (Automated)' 'a command was rejoined from several lines; it has a placeholder to fill in; a file has to be edited' <<'CIS_COMMANDS'
set -e
aws cloudtrail update-trail --name <trail_name> --enable-log-file-validation

aws cloudtrail validate-logs --trail-arn <trail_arn> --start-time <start_time> --end-time <end_time>
:
CIS_COMMANDS

setting 4.3 all review 'Ensure AWS Config is enabled in all regions (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
aws configservice put-configuration-recorder --configuration-recorder name=<config-
recorder-name>,roleARN=arn:aws:iam::<account-id>:role/<iam-role> --recording-group allSupported=true,includeGlobalResourceTypes=true

aws configservice put-delivery-channel --delivery-channel file://<delivery-channel-
file>.json

aws configservice start-configuration-recorder --configuration-recorder-name <config-recorder-name>
:
CIS_COMMANDS

setting 4.5 all review 'Ensure CloudTrail logs are encrypted at rest using KMS CMKs (Automated)' 'part of it is file content or output, not a command; it has a placeholder to fill in; a file has to be edited' <<'CIS_COMMANDS'
set -e
aws cloudtrail update-trail --name <trail-name>  --kms-key-id <cloudtrail-kms-key>

aws kms put-key-policy --key-id <cloudtrail-kms-key> --policy <cloudtrail-kms-key-
policy>
:
CIS_COMMANDS

setting 4.6 all review 'Ensure rotation for customer-created symmetric CMKs is enabled (Automated)' 'it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
aws kms enable-key-rotation --key-id <kms-key-id>
:
CIS_COMMANDS

setting 4.7 all review 'Ensure VPC flow logging is enabled in all VPCs (Automated)' 'a command was rejoined from several lines; part of it is file content or output, not a command; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
aws iam create-role --role-name <aws-support-iam-role> --assume-role-policy-document file://<file-path>role_policy_document.json

aws iam create-policy --policy-name <iam-policy-name> --policy-document file://<file-path>iam-policy.json

aws iam attach-group-policy --policy-arn arn:aws:iam::<aws-account-id>:policy/<iam-
policy-name> --group-name <group-name>

aws ec2 describe-vpcs --region <region>

aws ec2 create-flow-logs --resource-type VPC --resource-ids <vpc-id> --traffic-type REJECT --log-group-name <log-group-name> --deliver-logs-permission-arn <iam-role-
arn>
:
CIS_COMMANDS

setting 4.8 all review 'Ensure that object-level logging for write events is enabled for S3 buckets (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
aws cloudtrail put-event-selectors --region <region-name> --trail-name <trail-name> --event-selectors '[{ "ReadWriteType": "WriteOnly", "IncludeManagementEvents":true, "DataResources": [{ "Type": "AWS::S3::Object", "Values": ["arn:aws:s3:::<s3-bucket-
name>/"] }] }]'
:
CIS_COMMANDS

setting 4.9 all review 'Ensure that object-level logging for read events is enabled for S3 buckets (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
aws cloudtrail put-event-selectors --region <region-name> --trail-name <trail-name> --event-selectors '[{ "ReadWriteType": "ReadOnly", "IncludeManagementEvents":true, "DataResources": [{ "Type": "AWS::S3::Object", "Values": ["arn:aws:s3:::<s3-bucket-
name>/"] }] }]'
:
CIS_COMMANDS

setting 5.1 all review 'Ensure unauthorized API calls are monitored (Manual)' 'CIS marks it as Manual; a command was rejoined from several lines; part of it is file content or output, not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
aws logs put-metric-filter --log-group-name <trail-log-group-name> --filter-name <unauthorized-api-calls-metric> --metric-transformations metricName=unauthorized_api_calls_metric,metricNamespace=CISBenchmark,metricValue=1 --filter-pattern "{ ($.errorCode ="*UnauthorizedOperation") || ($.errorCode ="AccessDenied*") && ($.sourceIPAddress!="delivery.logs.amazonaws.com") && ($.eventName!="HeadBucket") }"

aws sns create-topic --name <sns-topic-name>

aws sns subscribe --topic-arn <sns-topic-arn> --protocol <sns-protocol> --notification-endpoint <sns-subscription-endpoints>

aws cloudwatch put-metric-alarm --alarm-name  "unauthorized_api_calls_alarm" --metric-name  "unauthorized_api_calls_metric"  --statistic Sum --period 300 --threshold 1 --comparison-operator GreaterThanOrEqualToThreshold --evaluation-periods 1 --namespace "CISBenchmark" --alarm-actions <sns-topic-
arn>
:
CIS_COMMANDS

setting 5.6 all review 'Ensure AWS Management Console authentication failures are monitored (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
aws logs put-metric-filter --log-group-name <trail-log-group-name> --filter-name <console-signin-failure-metric> --metric-transformations metricName=<console-signin-failure-
metric>,metricNamespace='CISBenchmark',metricValue=1 --filter-pattern
'{ ($.eventName = ConsoleLogin) && ($.errorMessage = "Failed
authentication") }'

aws sns create-topic --name <sns-topic-name>

aws sns subscribe --topic-arn <sns-topic-arn> --protocol <sns-protocol> --notification-endpoint <sns-subscription-endpoints>

aws cloudwatch put-metric-alarm --alarm-name <console-signin-failure-alarm> --metric-name <console-signin-failure-metric> --statistic Sum --period 300 --threshold 1 --comparison-operator GreaterThanOrEqualToThreshold --evaluation-periods 1 --namespace 'CISBenchmark' --alarm-actions <sns-topic-arn>
:
CIS_COMMANDS

setting 5.7 all review 'Ensure disabling or scheduled deletion of customer created CMKs is monitored (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in; it removes or turns off something in your account' <<'CIS_COMMANDS'
set -e
aws logs put-metric-filter --log-group-name <trail-log-group-name> --filter-name <disable-or-delete-cmk-changes-metric> --metric-transformations metricName=<disable-or-delete-cmk-changes-
metric>,metricNamespace='CISBenchmark',metricValue=1 --filter-pattern '{($.eventSource = kms.amazonaws.com) && (($.eventName=DisableKey)||($.eventName=ScheduleKeyDeletion)) }'

aws sns create-topic --name <sns-topic-name>

aws sns subscribe --topic-arn <sns-topic-arn> --protocol <sns-protocol> --notification-endpoint <sns-subscription-endpoints>

aws cloudwatch put-metric-alarm --alarm-name <disable-or-delete-cmk-changes-
alarm> --metric-name <disable-or-delete-cmk-changes-metric> --statistic Sum --period 300 --threshold 1 --comparison-operator GreaterThanOrEqualToThreshold --evaluation-periods 1 --namespace 'CISBenchmark' --alarm-actions <sns-topic-
arn>
:
CIS_COMMANDS

setting 5.9 all review 'Ensure AWS Config configuration changes are monitored (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
aws logs put-metric-filter --log-group-name <trail-log-group-name> --filter-name <aws-config-changes-metric> --metric-transformations metricName=<aws-
config-changes-metric>,metricNamespace='CISBenchmark',metricValue=1 --filter-pattern '{ ($.eventSource = config.amazonaws.com) && (($.eventName=StopConfigurationRecorder)||($.eventName=DeleteDeliveryChannel)||($.eventName=PutDeliveryChannel)||($.eventName=PutConfigurationRecorder)) } '

aws sns create-topic --name <sns-topic-name>

aws sns subscribe --topic-arn <sns-topic-arn> --protocol <sns-protocol> --notification-endpoint <sns-subscription-endpoints>

aws cloudwatch put-metric-alarm --alarm-name <aws-config-changes-alarm> --metric-name <aws-config-changes-metric> --statistic Sum --period 300 --threshold 1 --comparison-operator GreaterThanOrEqualToThreshold --evaluation-periods 1 --namespace 'CISBenchmark' --alarm-actions <sns-topic-arn>
:
CIS_COMMANDS

setting 5.10 all review 'Ensure security group changes are monitored (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
aws logs put-metric-filter --log-group-name <trail-log-group-name> --filter-name <security-group-changes-metric> --metric-transformations metricName=<security-group-changes-
metric>,metricNamespace="CISBenchmark",metricValue=1 --filter-pattern
"{ ($.eventName = AuthorizeSecurityGroupIngress) || ($.eventName = AuthorizeSecurityGroupEgress) || ($.eventName = RevokeSecurityGroupIngress) || ($.eventName = RevokeSecurityGroupEgress) || ($.eventName = CreateSecurityGroup) || ($.eventName = DeleteSecurityGroup) || ($.eventName = ModifySecurityGroupRules) }"

aws sns create-topic --name <sns-topic-name>

aws sns subscribe --topic-arn <sns-topic-arn> --protocol <sns-protocol> --notification-endpoint <sns-subscription-endpoints>

aws cloudwatch put-metric-alarm --alarm-name <security-group-changes-alarm> --metric-name <security-group-changes-metric> --statistic Sum --period 300 --threshold 1 --comparison-operator GreaterThanOrEqualToThreshold --evaluation-periods 1 --namespace "CISBenchmark" --alarm-actions <sns-topic-arn>
:
CIS_COMMANDS

setting 5.11 all review 'Ensure Network Access Control List (NACL) changes are monitored (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
aws logs put-metric-filter --log-group-name <trail-log-group-name> --filter-name <nacl-changes-metric> --metric-transformations metricName=<nacl-changes-
metric>,metricNamespace='CISBenchmark',metricValue=1 --filter-pattern
'{ ($.eventName = CreateNetworkAcl) || ($.eventName = CreateNetworkAclEntry) || ($.eventName = DeleteNetworkAcl) || ($.eventName = DeleteNetworkAclEntry) || ($.eventName = ReplaceNetworkAclEntry) || ($.eventName = ReplaceNetworkAclAssociation) }'

aws sns create-topic --name <sns-topic-name>

aws sns subscribe --topic-arn <sns-topic-arn> --protocol <sns-protocol> --notification-endpoint <sns-subscription-endpoints>

aws cloudwatch put-metric-alarm --alarm-name <nacl-changes-alarm> --metric-name <nacl-changes-metric> --statistic Sum --period 300 --threshold 1 --comparison-operator GreaterThanOrEqualToThreshold --evaluation-periods 1 --namespace 'CISBenchmark' --alarm-actions <sns-topic-arn>
:
CIS_COMMANDS

setting 5.16 all ready 'Ensure AWS Security Hub is enabled (Automated)' '' <<'CIS_COMMANDS'
set -e
aws securityhub enable-security-hub --enable-default-standards

aws securityhub enable-security-hub --no-enable-default-standards
:
CIS_COMMANDS

setting 6.5 all review 'Ensure the default security group of every VPC restricts all traffic (Automated)' 'a command was rejoined from several lines; it has a placeholder to fill in; a file has to be edited; it removes or turns off something in your account' <<'CIS_COMMANDS'
set -e
aws ec2 describe-security-groups --region <region-name> --query 'SecurityGroups[?GroupName == `default`]'

aws ec2 describe-security-group-rules --region <region-name> --query 'SecurityGroupRules[?GroupId == `<default-security-group-id>` && IsEgress == `false`]'

aws ec2 revoke-security-group-ingress --group-id <default-security-group-id> --security-group-rule-ids <inbound-rule-id-1> <inbound-rule-id-2>

aws ec2 describe-security-group-rules --region <region-name> --query 'SecurityGroupRules[?GroupId == `<default-security-group-id>` && IsEgress == `true`]'

aws ec2 revoke-security-group-egress --group-id <default-security-group-id> --security-group-rule-ids <outbound-rule-id-1> <outbound-rule-id-2>
:
CIS_COMMANDS

setting 6.6 all review 'Ensure routing tables for VPC peering are "least access" (Manual)' 'CIS marks it as Manual; a command was rejoined from several lines; it has a placeholder to fill in; it removes or turns off something in your account' <<'CIS_COMMANDS'
set -e
aws ec2 delete-route --route-table-id <route-table-id> --destination-cidr-block <non-compliant-destination-cidr>

aws ec2 create-route --route-table-id <route-table-id> --destination-cidr-block <compliant-destination-cidr> --vpc-peering-connection-id <peering-connection-id>
:
CIS_COMMANDS

setting 6.8 all review 'Ensure VPC Endpoints are used for access to AWS Services (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
aws ec2 create-vpc-endpoint \
  --region REGION \
  --route-table-ids ROUTE_TABLE_ID \
  --vpc-id VPC_ID  \
  --service-name com.amazonaws.REGION.s3 \
  --vpc-endpoint-type Gateway \
  --query "VpcEndpoint.VpcEndpointId" \
  --output text

aws ec2 describe-route-tables \
  --region REGION --route-table-ids ROUTE_TABLE_ID \
  --query "RouteTables[0].Routes[?DestinationPrefixListId=='pl-xxxxxxxx']"

aws ec2 create-vpc-endpoint \
  --vpc-id VPC_ID \
  --service-name com.amazonaws.REGION.sqs \
  --vpc-endpoint-type Interface \
  --subnet-ids PRIVATE_SUBNET_1_ID PRIVATE_SUBNET_2_ID \
  --security-group-ids SECURITY_GROUP_ID \
  --vpc-endpoint-policy VPC_ENDPOINT_POLICY \
  --query "VpcEndpoint.VpcEndpointId" \
  --output text

aws s3 ls s3://your-test-bucket --region REGION

aws sqs list-queues --region REGION
:
CIS_COMMANDS

setting 7.1.4 all review 'Ensure service control policies restrict generative AI model invocation to an approved model list (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
aws organizations create-policy --name <policy-name> --type SERVICE_CONTROL_POLICY --content file://scp-approved-models.json
aws organizations attach-policy --policy-id <policy-id> --target-id <ou-or-account-
id>
:
CIS_COMMANDS

setting 7.1.5 all review 'Ensure Bedrock service-role trust policies carry aws:SourceAccount and aws:SourceArn conditions (Automated)' 'a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
aws iam update-assume-role-policy --role-name <role-name> --policy-document file://bedrock-trust-policy.json
:
CIS_COMMANDS

setting 7.2.5 all review 'Ensure Amazon Bedrock guardrails filter sensitive information for workloads that handle personal data (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
aws bedrock update-guardrail \
  --region <region> \
  --guardrail-identifier <guardrail-id> \
  --name <guardrail-name> \
  --blocked-input-messaging "<message shown when a prompt is blocked>" \
  --blocked-outputs-messaging "<message shown when a response is blocked>" \
  --sensitive-information-policy-config '{
    "piiEntitiesConfig": [
      {"type":"EMAIL","action":"ANONYMIZE"},
      {"type":"PHONE","action":"ANONYMIZE"},
      {"type":"NAME","action":"ANONYMIZE"},
      {"type":"US_SOCIAL_SECURITY_NUMBER","action":"BLOCK"},
      {"type":"CREDIT_DEBIT_CARD_NUMBER","action":"BLOCK"}
    ],
    "regexesConfig": [
      {"name":"internal-account-id","pattern":"ACCT-[0-9]{8}","action":"ANONYMIZE"}
    ]
  }'
:
CIS_COMMANDS

setting 7.2.6 all review 'Ensure Bedrock guardrails serving retrieval-augmented workloads applies contextual grounding checks (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
aws bedrock update-guardrail \
  --region <region> \
  --guardrail-identifier <guardrail-id> \
  --name <guardrail-name> \
  --blocked-input-messaging "<message shown when a prompt is blocked>" \
  --blocked-outputs-messaging "<message shown when a response is blocked>" \
  --contextual-grounding-policy-config '{
    "filtersConfig": [
      {"type":"GROUNDING","threshold":0.75},
      {"type":"RELEVANCE","threshold":0.75}
    ]
  }'
:
CIS_COMMANDS

setting 7.3.1 all review 'Ensure Amazon Bedrock resources have encryption at rest with appropriate key management (Manual)' 'CIS marks it as Manual; a command was rejoined from several lines; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
aws kms create-key --region <region> --key-usage ENCRYPT_DECRYPT --key-spec SYMMETRIC_DEFAULT --description "Bedrock resource encryption key"

aws bedrock get-guardrail --region <region> --guardrail-identifier <guardrail-id>

aws bedrock update-guardrail --region <region> \
  --guardrail-identifier <guardrail-id> \
  --name <current-name> \
  --blocked-input-messaging "<current-blocked-input-message>" \
  --blocked-outputs-messaging "<current-blocked-outputs-message>" \
  --content-policy-config <current-content-policy> \
  --kms-key-id <key-arn>
:
CIS_COMMANDS

setting 7.3.2 all review 'Ensure Amazon Bedrock account data retention matches the workload'\''s data sensitivity (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
aws bedrock put-account-data-retention --region <region> --mode none
:
CIS_COMMANDS

setting 7.4.1 all review 'Ensure CloudTrail captures Amazon Bedrock data-plane events (Automated)' 'a command was rejoined from several lines; part of it is file content or output, not a command; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
aws cloudtrail create-trail --region <region> --name <trail-name> --s3-bucket-name <cloudtrail-s3-bucket> --is-multi-region-trail --include-global-service-events --enable-log-file-validation
aws cloudtrail start-logging --region <region> --name <trail-name>

aws cloudtrail get-event-selectors --region <region> --trail-name <trail-name-or-
arn>

aws cloudtrail put-event-selectors --region <region> --trail-name <trail-name-or-
arn> --advanced-event-selectors file://selectors.json
:
CIS_COMMANDS

setting 7.4.2 all review 'Ensure Amazon Bedrock model invocation logging is enabled in every operational Region (Automated)' 'a command was rejoined from several lines; part of it is file content or output, not a command; it also needs file content or a setting that is not a command; it has a placeholder to fill in; it removes or turns off something in your account' <<'CIS_COMMANDS'
set -e
aws logs create-log-group --log-group-name <log-group-name> --region <region>

aws iam create-role --role-name <bedrock-logging-role> --assume-role-policy-document file://bedrock-logging-trust-policy.json

aws iam put-role-policy --role-name <bedrock-logging-role> --policy-name bedrock-logging-permissions --policy-document file://bedrock-logging-permissions.json
3. Enable model invocation logging, pointing at the CloudWatch destination and setting the modality delivery flags. Save the configuration as logging-config.json:

  The logging configuration supports the following options — set them to match the
  workload before applying:
  - Destination — supply a CloudWatch config (a log group name plus the role ARN from
  Step 2), an S3 config (a bucket name, for delivery to Amazon S3 instead of or in
  addition to CloudWatch), or both. At least one is required. S3 delivery requires a
  bucket policy that lets the Bedrock service principal write to the bucket; if you
  choose S3, configure that separately.
  - Large-data overflow — CloudWatch log events cap each request/response body at 100
  KB. To capture larger payloads or binary image/video data when using the CloudWatch
  destination, add an optional large-data delivery S3 bucket inside the CloudWatch
  config; bodies over 100 KB are then delivered to that bucket instead of being
  truncated.
  - Modality flags — enable delivery for text, image, embedding, and video for every
  modality the workload uses. Leave a modality disabled only if the workload does not
  process it, or if policy requires that its content never be persisted in plain
  text.
  Apply the configuration:
aws bedrock put-model-invocation-logging-configuration --region <region> --logging-
:
CIS_COMMANDS

setting 7.4.3 all review 'Ensure Amazon Bedrock model invocation log destinations protect the sensitive data they receive (Manual)' 'CIS marks it as Manual; a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
aws logs put-data-protection-policy --log-group-identifier <log-group-name> --policy-document file://dp-policy.json --region <region>
:
CIS_COMMANDS

setting 7.5.1 all review 'Ensure Amazon Bedrock is accessed through interface VPC endpoints (Automated)' 'a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
aws ec2 modify-vpc-attribute --region <region> --vpc-id <vpc-id> --enable-dns-support
aws ec2 modify-vpc-attribute --region <region> --vpc-id <vpc-id> --enable-dns-hostnames

aws ec2 create-vpc-endpoint --region <region> --vpc-endpoint-type Interface --vpc-id <vpc-id> --service-name com.amazonaws.<region>.bedrock-runtime --subnet-ids <subnet-id-az1> <subnet-id-az2> --security-group-ids <sg-id> --private-dns-enabled --policy-document file://bedrock-runtime-endpoint-policy.json

aws ec2 modify-vpc-endpoint --region <region> --vpc-endpoint-id <vpce-id> --policy-document file://bedrock-runtime-endpoint-policy.json

aws ec2 modify-vpc-endpoint --region <region> --vpc-endpoint-id <vpce-id> --private-dns-enabled
:
CIS_COMMANDS

setting 7.5.2 all review 'Ensure Amazon Bedrock jobs run in a private VPC with no public egress (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
aws bedrock create-model-customization-job --region <region> --job-name <job-name> --custom-model-name <custom-model-name> --role-arn <role-arn> --base-model-identifier <base-model-arn> --training-data-config '{"s3Uri":"s3://<training-
bucket>/train/"}' --output-data-config '{"s3Uri":"s3://<output-bucket>/out/"}' --vpc-config 'subnetIds=<subnet-az1>,<subnet-az2>,securityGroupIds=<sg-id>'

aws bedrock create-model-import-job --region <region> --job-name <job-name> --imported-model-name <imported-model-name> --role-arn <role-arn> --model-data-source 's3DataSource={s3Uri=s3://<model-artifact-bucket>/model/}' --vpc-config 'subnetIds=<subnet-az1>,<subnet-az2>,securityGroupIds=<sg-id>'

aws bedrock create-model-invocation-job --region <region> --job-name <job-name> --role-arn <role-arn> --model-id <model-id> --input-data-config 's3InputDataConfig={s3InputFormat=JSONL,s3Uri=s3://<input-bucket>/in/}' --output-data-config 's3OutputDataConfig={s3Uri=s3://<output-bucket>/out/}' --vpc-config 'subnetIds=<subnet-az1>,<subnet-az2>,securityGroupIds=<sg-id>'
:
CIS_COMMANDS

setting 7.5.3 all review 'Ensure vector stores backing Amazon Bedrock knowledge bases are not Publicly accessible (Automated)' 'a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
aws opensearchserverless get-security-policy --type network --region <region> --name <policy-name>

aws opensearchserverless update-security-policy --type network --region <region> --name <policy-name> --policy-version <policy-version> --policy file://private-network-policy.json

aws opensearchserverless create-security-policy --type network --region <region> --name <policy-name> --policy file://private-network-policy.json
:
CIS_COMMANDS

setting 7.5.4 all review 'Ensure Amazon Bedrock Marketplace model endpoints are network-isolated and deployed in a VPC (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
aws sagemaker create-model --region <region> --model-name <model-name> --execution-role-arn <role-arn> --primary-container Image=<container-image>,ModelDataUrl=<s3-
model-artifact-uri> --enable-network-isolation --vpc-config SecurityGroupIds=<sg-
id>,Subnets=<subnet-az1>,<subnet-az2>

aws sagemaker create-endpoint-config --region <region> --endpoint-config-name <endpoint-config-name> --production-variants VariantName=AllTraffic,ModelName=<model-
name>,InitialInstanceCount=1,InstanceType=<ml.instance-
type>,InitialVariantWeight=1.0
aws sagemaker create-endpoint --region <region> --endpoint-name <endpoint-name> --endpoint-config-name <endpoint-config-name>

aws bedrock register-marketplace-model-endpoint --region <region> --endpoint-identifier <sagemaker-endpoint-arn> --model-source-identifier <marketplace-model-
arn>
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
