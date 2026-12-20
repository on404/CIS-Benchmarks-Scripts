#!/usr/bin/env bash
# CIS Amazon Web Services Foundations Benchmark v7.1.0 - Level 1
# Made by cis_repo_builder.py from the commands in the benchmark.
#
#   ./l1_amazon_web_services_foundations_v7.sh                          list the settings, change nothing
#   ./l1_amazon_web_services_foundations_v7.sh --show                   list them with their commands
#   ./l1_amazon_web_services_foundations_v7.sh --apply             run every "ready" setting
#   ./l1_amazon_web_services_foundations_v7.sh --apply --only ID   run one setting, also a "review" one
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
    LOG="$PWD/l1_amazon_web_services_foundations_v7-$(date +%Y%m%d-%H%M%S).log"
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

TOTAL=43; seen=0; LIVE=0; CLEAR=""; COLS=80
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

setting 2.2 all review 'Maintain current AWS account contact details (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; it has a placeholder to fill in; a file has to be edited' <<'CIS_COMMANDS'
set -e
aws account put-contact-information '{
"AddressLine1": "<AddressLine 1>",
"AddressLine2": "<AddressLine 2>",
"City": "<City>",
"CompanyName": "<Company Name>",
"CountryCode": "<Country Code>",
"FullName": "<Full Name>",
"PhoneNumber": "<Phone Number>",
"PostalCode": "<Postal Code>",
"StateOrRegion": "<State or Region>"
}'
:
CIS_COMMANDS

setting 2.3 all review 'Ensure security contact information is registered (Manual)' 'CIS marks it as Manual; a command was rejoined from several lines' <<'CIS_COMMANDS'
set -e
aws account put-alternate-contact --alternate-contact-type SECURITY --email-address "" --name "" --phone-number ""
:
CIS_COMMANDS

setting 2.7 all review 'Eliminate use of the '\''root'\'' user for administrative and daily tasks (Manual)' 'CIS marks it as Manual; it removes or turns off something in your account' <<'CIS_COMMANDS'
set -e
aws iam delete-login-profile
:
CIS_COMMANDS

setting 2.8 all ready 'Ensure IAM password policy requires minimum length of 14 or greater (Automated)' '' <<'CIS_COMMANDS'
set -e
aws iam update-account-password-policy --minimum-password-length 14
:
CIS_COMMANDS

setting 2.9 all ready 'Ensure IAM password policy prevents password reuse (Automated)' '' <<'CIS_COMMANDS'
set -e
aws iam update-account-password-policy --password-reuse-prevention 24
:
CIS_COMMANDS

setting 2.11 all review 'Ensure credentials unused for 45 days or more are disabled (Automated)' 'it has a placeholder to fill in; it removes or turns off something in your account' <<'CIS_COMMANDS'
set -e
aws iam delete-access-key --access-key-id <access-key-id> --user-name <user-name>

aws iam delete-login-profile --user-name <user-name>
:
CIS_COMMANDS

setting 2.12 all review 'Ensure access keys are rotated every 90 days or less (Automated)' 'a command was rejoined from several lines; it has a placeholder to fill in; it removes or turns off something in your account' <<'CIS_COMMANDS'
set -e
aws iam create-access-key --user-name <user-name>

aws iam get-access-key-last-used --access-key-id <access-key-id>

aws iam update-access-key --access-key-id <access-key-id> --status Inactive --user-name <user-name>

aws iam delete-access-key --access-key-id <access-key-id> --user-name <user-name>
:
CIS_COMMANDS

setting 2.13 all review 'Ensure IAM users receive permissions only through groups (Automated)' 'it has a placeholder to fill in; it removes or turns off something in your account' <<'CIS_COMMANDS'
set -e
aws iam create-group --group-name <group-name>

aws iam attach-group-policy --group-name <group-name> --policy-arn <policy-arn>

aws iam add-user-to-group --user-name <user-name> --group-name <group-name>

aws iam detach-user-policy --user-name <user-name> --policy-arn <policy-arn>

aws iam delete-user-policy --user-name <user-name> --policy-name <policy-name>
:
CIS_COMMANDS

setting 2.14 all review 'Ensure IAM policies that allow full "*:*" administrative privileges are not attached (Automated)' 'it has a placeholder to fill in; it has alternatives or conditions; it removes or turns off something in your account' <<'CIS_COMMANDS'
set -e
aws iam list-entities-for-policy --policy-arn <policy_arn>

aws iam detach-user-policy --user-name <iam_user> --policy-arn <policy_arn>

aws iam detach-group-policy --group-name <iam_group> --policy-arn <policy_arn>

aws iam detach-role-policy --role-name <iam_role> --policy-arn <policy_arn>
:
CIS_COMMANDS

setting 2.15 all review 'Ensure a support role has been created to manage incidents with AWS Support (Automated)' 'a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
aws iam create-role --role-name <role-name> --assume-role-policy-document file://trust-policy.json

aws iam attach-role-policy --policy-arn arn:aws:iam::aws:policy/AWSSupportAccess --role-name <role-name>
:
CIS_COMMANDS

setting 2.17 all review 'Ensure that all expired SSL/TLS certificates stored in AWS IAM are removed (Automated)' 'it has a placeholder to fill in; it removes or turns off something in your account' <<'CIS_COMMANDS'
set -e
aws iam delete-server-certificate --server-certificate-name <CERTIFICATE_NAME>
:
CIS_COMMANDS

setting 2.18 all review 'Ensure that IAM External Access Analyzer is enabled for all regions (Automated)' 'a command was rejoined from several lines; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
aws accessanalyzer list-analyzers --type <ACCOUNT|ORGANIZATION> --region <region_name> | grep status
:
CIS_COMMANDS

setting 2.20 all review 'Ensure access to AWSCloudShellFullAccess is restricted (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in; it removes or turns off something in your account' <<'CIS_COMMANDS'
set -e
POLICY_ARN="arn:aws:iam::aws:policy/AWSCloudShellFullAccess"
# Detach from users
for u in $(aws iam list-entities-for-policy --policy-arn "$POLICY_ARN" --query "PolicyUsers[].UserName" --output text); do
  echo "Detaching from user: $u"
  aws iam detach-user-policy --user-name "$u" --policy-arn "$POLICY_ARN"
done
# Detach from roles
for r in $(aws iam list-entities-for-policy --policy-arn "$POLICY_ARN" --query "PolicyRoles[].RoleName" --output text); do
  echo "Detaching from role: $r"
  aws iam detach-role-policy --role-name "$r" --policy-arn "$POLICY_ARN"
done
# Detach from groups
for g in $(aws iam list-entities-for-policy --policy-arn "$POLICY_ARN" --query "PolicyGroups[].GroupName" --output text); do
  echo "Detaching from group: $g"
  aws iam detach-group-policy --group-name "$g" --policy-arn "$POLICY_ARN"
done
:
CIS_COMMANDS

setting 2.21 all review 'Ensure AWS resource policies do not allow unrestricted access using "Principal": "*" (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
aws sqs get-queue-attributes \
  --queue-url https://sqs.us-east-1.amazonaws.com/123456789012/my-queue \
  --attribute-names Policy \
  --query 'Attributes.Policy'

aws sqs set-queue-attributes \
  --queue-url https://sqs.us-east-1.amazonaws.com/123456789012/my-queue \
  --attributes '{
    "Policy": "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Sid\":\"AllowSpecificAccount\",\"Effect\":\"Allow\",\"Principal\":{\"AWS\":\"arn:aws:iam::345678901234:root\"},\"Action\":\"sqs:SendMessage\",\"Resource\":\"arn:aws:sqs:us-east-1:123456789012:my-queue\"}]}"
  }'
:
CIS_COMMANDS

setting 3.1.4 all review 'Ensure that S3 is configured with '\''Block Public Access'\'' enabled (Automated)' 'a command was rejoined from several lines; part of it is file content or output, not a command; it has a placeholder to fill in; a file has to be edited' <<'CIS_COMMANDS'
set -e
aws s3 ls

aws s3api put-public-access-block --bucket <bucket-name> --public-access-block-configuration "BlockPublicAcls=true,IgnorePublicAcls=true,BlockPublicPolicy=true,RestrictPublicBuckets=true"

aws s3control put-public-access-block
--public-access-block-configuration BlockPublicAcls=true, IgnorePublicAcls=true, BlockPublicPolicy=true, RestrictPublicBuckets=true
--account-id <account-id>
:
CIS_COMMANDS

setting 3.2.1 all review 'Ensure that encryption-at-rest is enabled for RDS instances (Automated)' 'a command was rejoined from several lines; part of it is file content or output, not a command; it has a placeholder to fill in; the next step depends on what the command shows' <<'CIS_COMMANDS'
set -e
aws rds describe-db-instances --region <region-name> --query 'DBInstances[*].DBInstanceIdentifier'

aws rds describe-db-instances --region <region-name> --db-instance-identifier --query 'DBInstances[*].StorageEncrypted'

aws rds create-db-snapshot --region <region-name> --db-snapshot-identifier <db-
snapshot-name> --db-instance-identifier <db-name>

aws kms list-aliases --region <region-name>

aws rds copy-db-snapshot --region <region> \
  --source-db-snapshot-identifier <source-snapshot> \
  --target-db-snapshot-identifier <target-snapshot> \
  --copy-tags \
  --kms-key-id <kms-key-id>

aws rds restore-db-instance-from-db-snapshot --region <region> \
  --db-instance-identifier <new-db-name> \
  --db-snapshot-identifier <snapshot-name>

aws rds create-db-subnet-group \
  --db-subnet-group-name <name> \
  --db-subnet-group-description <description> \
  --subnet-ids '["subnet-1","subnet-2","subnet-3"]'

aws rds restore-db-instance-from-db-snapshot --region <region> \
  --db-subnet-group-name <subnet-group> \
  --db-instance-identifier <new-db-name> \
  --db-snapshot-identifier <snapshot-name>

aws rds describe-db-instances --region <region> --query 'DBInstances[*].DBInstanceIdentifier'

aws rds describe-db-instances --region <region> \
  --db-instance-identifier <db-name> \
  --query 'DBInstances[*].StorageEncrypted'
:
CIS_COMMANDS

setting 3.2.2 all review 'Ensure the Auto Minor Version Upgrade feature is enabled for RDS instances (Automated)' 'a command was rejoined from several lines; part of it is file content or output, not a command; it has a placeholder to fill in; the next step depends on what the command shows' <<'CIS_COMMANDS'
set -e
aws rds describe-db-instances --region <region-name> --query 'DBInstances[*].DBInstanceIdentifier'

aws rds modify-db-instance --region <region-name> --db-instance-identifier <db-
instance-identifier> --auto-minor-version-upgrade --apply-immediately

aws rds describe-db-instances --region <region-name> --db-instance-identifier <db-
instance-identifier> --query 'DBInstances[*].AutoMinorVersionUpgrade'
:
CIS_COMMANDS

setting 3.2.3 all review 'Ensure that RDS instances are not publicly accessible (Automated)' 'a command was rejoined from several lines; part of it is file content or output, not a command; it has a placeholder to fill in; it has alternatives or conditions; a file has to be edited' <<'CIS_COMMANDS'
set -e
aws rds describe-db-instances --region <region-name> --query 'DBInstances[*].DBInstanceIdentifier'

aws rds modify-db-instance --region <region-name> --db-instance-identifier <db-
instance-name> --no-publicly-accessible --apply-immediately
:
CIS_COMMANDS

setting 3.2.4 all review 'Ensure Multi-AZ deployments are used for enhanced availability in Amazon RDS (Manual)' 'CIS marks it as Manual; a command was rejoined from several lines; it has a placeholder to fill in; the next step depends on what the command shows' <<'CIS_COMMANDS'
set -e
aws rds modify-db-instance --region <region-name> --db-instance-identifier <db-name> --multi-az --apply-immediately

aws rds describe-db-instances --region <region-name> --db-instance-identifier <db-name> --query 'DBInstances[*].MultiAZ'
:
CIS_COMMANDS

setting 3.3.1 all review 'Ensure that encryption is enabled for EFS file systems (Automated)' 'a command was rejoined from several lines; part of it is file content or output, not a command; it has a placeholder to fill in; the next step depends on what the command shows; it removes or turns off something in your account' <<'CIS_COMMANDS'
set -e
aws efs describe-file-systems --region <region> --file-system-id <file-system-id>

aws efs create-file-system --region <region> --creation-token <uuid> --performance-mode generalPurpose --encrypted

aws efs create-mount-target --region <region> --file-system-id <file-system-id> --subnet-id <subnet-id>

aws efs delete-file-system --region <region> --file-system-id <unencrypted-file-
system-id>
:
CIS_COMMANDS

setting 4.1 all review 'Ensure CloudTrail is enabled in all regions (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
aws cloudtrail create-trail --name <trail-name> --bucket-name <s3-bucket-for-
cloudtrail> --is-multi-region-trail

aws cloudtrail update-trail --name <trail-name> --is-multi-region-trail
:
CIS_COMMANDS

setting 4.4 all review 'Ensure that server access logging is enabled on the CloudTrail S3 bucket (Manual)' 'CIS marks it as Manual; a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in; a file has to be edited' <<'CIS_COMMANDS'
set -e
aws cloudtrail describe-trails --region <region-name> --query trailList[*].S3BucketName

aws s3api put-bucket-logging --bucket <bucket-name> --bucket-logging-status file://<file>.json
:
CIS_COMMANDS

setting 5.2 all review 'Ensure management console sign-in without MFA is monitored (Manual)' 'CIS marks it as Manual; a command was rejoined from several lines; part of it is file content or output, not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
aws logs put-metric-filter --log-group-name <trail-log-group-name> --filter-name `<no-mfa-console-signin-metric>` --metric-transformations metricName= `<no-mfa-console-signin-metric>`,metricNamespace='CISBenchmark',metricValue=1--filter-pattern '{ ($.eventName = "ConsoleLogin") && ($.additionalEventData.MFAUsed != "Yes") }'

aws logs put-metric-filter --log-group-name <trail-log-group-name> --filter-name `<no-mfa-console-signin-metric>` --metric-transformations metricName= `<no-mfa-console-signin-metric>`,metricNamespace='CISBenchmark',metricValue=1--filter-pattern '{ ($.eventName = "ConsoleLogin") && ($.additionalEventData.MFAUsed != "Yes") && ($.userIdentity.type = "IAMUser") && ($.responseElements.ConsoleLogin = "Success") }'

aws sns create-topic --name <sns-topic-name>

aws sns subscribe --topic-arn <sns-topic-arn> --protocol <sns-protocol> --notification-endpoint <sns-subscription-endpoints>

aws cloudwatch put-metric-alarm --alarm-name `<no-mfa-console-signin-alarm>` --metric-name `<no-mfa-console-signin-metric>` --statistic Sum --period 300 --threshold 1 --comparison-operator GreaterThanOrEqualToThreshold --evaluation-periods 1 --namespace 'CISBenchmark' --alarm-actions <sns-topic-
arn>
:
CIS_COMMANDS

setting 5.3 all review 'Ensure usage of the '\''root'\'' account is monitored (Manual)' 'CIS marks it as Manual; a command was rejoined from several lines; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
aws logs put-metric-filter --log-group-name `<trail-log-group-name>` --filter-name `<root-usage-metric>` --metric-transformations metricName= `<root-usage-metric>` ,metricNamespace='CISBenchmark',metricValue=1 --filter-pattern '{ $.userIdentity.type = "Root" && $.userIdentity.invokedBy NOT EXISTS && $.eventType != "AwsServiceEvent" }'

aws sns create-topic --name <sns-topic-name>

aws sns subscribe --topic-arn <sns-topic-arn> --protocol <sns-protocol> --notification-endpoint <sns-subscription-endpoints>

aws cloudwatch put-metric-alarm --alarm-name `<root-usage-alarm>` --metric-name `<root-usage-metric>` --statistic Sum --period 300 --threshold 1 --comparison-operator GreaterThanOrEqualToThreshold --evaluation-periods 1 --namespace 'CISBenchmark' --alarm-actions <sns_topic_arn>
:
CIS_COMMANDS

setting 5.4 all review 'Ensure IAM policy changes are monitored (Manual)' 'CIS marks it as Manual; a command was rejoined from several lines; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
aws logs put-metric-filter --log-group-name `<trail-log-group-name>` --filter-name `<iam-changes-metric>` --metric-transformations metricName= `<iam-changes-metric>`,metricNamespace='CISBenchmark',metricValue=1 --filter-pattern '{($.eventName=DeleteGroupPolicy)||($.eventName=DeleteRolePolicy)||($.eventName=DeleteUserPolicy)||($.eventName=PutGroupPolicy)||($.eventName=PutRolePolicy)||($.eventName=PutUserPolicy)||($.eventName=CreatePolicy)||($.eventName=DeletePolicy)||($.eventName=CreatePolicyVersion)||($.eventName=DeletePolicyVersion)||($.eventName=AttachRolePolicy)||($.eventName=DetachRolePolicy)||($.eventName=AttachUserPolicy)||($.eventName=DetachUserPolicy)||($.eventName=AttachGroupPolicy)||($.eventName=DetachGroupPolicy)}'

aws sns create-topic --name <sns-topic-name>

aws sns subscribe --topic-arn <sns-topic-arn> --protocol <sns-protocol> --notification-endpoint <sns-subscription-endpoints>

aws cloudwatch put-metric-alarm --alarm-name `<iam-changes-alarm>` --metric-name `<iam-changes-metric>` --statistic Sum --period 300 --threshold 1 --comparison-operator GreaterThanOrEqualToThreshold --evaluation-periods 1 --namespace 'CISBenchmark' --alarm-actions <sns-topic-arn>
:
CIS_COMMANDS

setting 5.5 all review 'Ensure CloudTrail configuration changes are monitored (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
aws logs put-metric-filter --log-group-name <trail-log-group-name> --filter-name <cloudtrail-cfg-changes-metric> --metric-transformations metricName=<cloudtrail-cfg-changes-
metric>,metricNamespace='CISBenchmark',metricValue=1 --filter-pattern
'{ ($.eventName = CreateTrail) || ($.eventName = UpdateTrail) || ($.eventName = DeleteTrail) || ($.eventName = StartLogging) || ($.eventName =
StopLogging) }'

aws sns create-topic --name <sns-topic-name>

aws sns subscribe --topic-arn <sns-topic-arn> --protocol <sns-protocol> --notification-endpoint <sns-subscription-endpoints>

aws cloudwatch put-metric-alarm --alarm-name <cloudtrail-cfg-changes-alarm> --metric-name <cloudtrail-cfg-changes-metric> --statistic Sum --period 300 --threshold 1 --comparison-operator GreaterThanOrEqualToThreshold --evaluation-periods 1 --namespace 'CISBenchmark' --alarm-actions <sns-topic-arn>
:
CIS_COMMANDS

setting 5.8 all review 'Ensure S3 bucket policy changes are monitored (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
aws logs put-metric-filter --log-group-name <trail-log-group-name> --filter-name <s3-bucket-policy-changes-metric> --metric-transformations metricName=<s3-bucket-policy-changes-
metric>,metricNamespace='CISBenchmark',metricValue=1 --filter-pattern
'{ ($.eventSource = s3.amazonaws.com) && (($.eventName = PutBucketAcl) || ($.eventName = PutBucketPolicy) || ($.eventName = PutBucketCors) || ($.eventName = PutBucketLifecycle) || ($.eventName = PutBucketReplication) || ($.eventName = DeleteBucketPolicy) || ($.eventName = DeleteBucketCors) || ($.eventName = DeleteBucketLifecycle) || ($.eventName = DeleteBucketReplication)) }'

aws sns create-topic --name <sns-topic-name>

aws sns subscribe --topic-arn <sns-topic-arn> --protocol <sns-protocol> --notification-endpoint <sns-subscription-endpoints>

aws cloudwatch put-metric-alarm --alarm-name <s3-bucket-policy-changes-alarm> --metric-name <s3-bucket-policy-changes-metric> --statistic Sum --period 300 --threshold 1 --comparison-operator GreaterThanOrEqualToThreshold --evaluation-periods 1 --namespace 'CISBenchmark' --alarm-actions <sns-topic-
arn>
:
CIS_COMMANDS

setting 5.12 all review 'Ensure changes to network gateways are monitored (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
aws logs put-metric-filter --log-group-name <trail-log-group-name> --filter-name <network-gw-changes-metric> --metric-transformations metricName=<network-gw-changes-
metric>,metricNamespace='CISBenchmark',metricValue=1 --filter-pattern
'{ ($.eventName = CreateCustomerGateway) || ($.eventName = DeleteCustomerGateway) || ($.eventName = AttachInternetGateway) || ($.eventName = CreateInternetGateway) || ($.eventName = DeleteInternetGateway) || ($.eventName = DetachInternetGateway) }'

aws sns create-topic --name <sns-topic-name>

aws sns subscribe --topic-arn <sns-topic-arn> --protocol <sns-protocol> --notification-endpoint <sns-subscription-endpoints>

aws cloudwatch put-metric-alarm --alarm-name <network-gw-changes-alarm> --metric-name <network-gw-changes-metric> --statistic Sum --period 300 --threshold 1 --comparison-operator GreaterThanOrEqualToThreshold --evaluation-periods 1 --namespace 'CISBenchmark' --alarm-actions <sns-topic-arn>

aws sns create-topic --name NetworkGatewayChangesAlerts
aws sns subscribe --topic-arn <sns-topic-arn> --protocol email --notification-endpoint <email-address>
aws cloudwatch put-metric-alarm --alarm-name NetworkGatewayChangesAlarm --metric-name GatewayChanges --namespace AWS/EC2 --statistic Sum --period 300 --threshold 1 --comparison-operator GreaterThanOrEqualToThreshold --evaluation-periods 1 --alarm-actions <sns-topic-arn>
:
CIS_COMMANDS

setting 5.13 all review 'Ensure route table changes are monitored (Manual)' 'CIS marks it as Manual; a command was rejoined from several lines; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
aws logs put-metric-filter --log-group-name <trail-log-group-name> --filter-pattern '{ ($.eventName = CreateRoute) || ($.eventName = CreateRouteTable) || ($.eventName = ReplaceRoute) || ($.eventName = ReplaceRouteTableAssociation) || ($.eventName = DeleteRouteTable) || ($.eventName = DeleteRoute) || ($.eventName = DisassociateRouteTable) }'

aws sns create-topic --name <sns-topic-name>

aws sns subscribe --topic-arn <sns-topic-arn> --protocol <sns-protocol> --notification-endpoint <sns-subscription-endpoints>

aws cloudwatch put-metric-alarm --alarm-name <route-table-changes-alarm> --metric-name <route-table-changes-metric> --statistic Sum --period 300 --threshold 1 --comparison-operator GreaterThanOrEqualToThreshold --evaluation-periods 1 --namespace 'CISBenchmark' --alarm-actions <sns-topic-arn>
:
CIS_COMMANDS

setting 5.14 all review 'Ensure VPC changes are monitored (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
aws logs put-metric-filter --log-group-name <trail-log-group-name> --filter-name <vpc-changes-metric> --metric-transformations metricName=<vpc-changes-
metric>,metricNamespace='CISBenchmark',metricValue=1 --filter-pattern
'{ ($.eventName = CreateVpc) || ($.eventName = DeleteVpc) || ($.eventName = ModifyVpcAttribute) || ($.eventName = AcceptVpcPeeringConnection) || ($.eventName = CreateVpcPeeringConnection) || ($.eventName = DeleteVpcPeeringConnection) || ($.eventName = RejectVpcPeeringConnection) || ($.eventName = AttachClassicLinkVpc) || ($.eventName = DetachClassicLinkVpc) || ($.eventName = DisableVpcClassicLink) || ($.eventName = EnableVpcClassicLink) }'

aws sns create-topic --name <sns-topic-name>

aws sns subscribe --topic-arn <sns-topic-arn> --protocol <sns-protocol> --notification-endpoint <sns-subscription-endpoints>

aws cloudwatch put-metric-alarm --alarm-name <vpc-changes-alarm> --metric-name <vpc-changes-metric> --statistic Sum --period 300 --threshold 1 --comparison-operator GreaterThanOrEqualToThreshold --evaluation-periods 1 --namespace 'CISBenchmark' --alarm-actions <sns-topic-arn>
:
CIS_COMMANDS

setting 5.15 all review 'Ensure AWS Organizations changes are monitored (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
aws logs put-metric-filter --log-group-name <trail-log-group-name> --filter-name <organizations-changes> --metric-transformations metricName=<organizations-
changes>,metricNamespace='CISBenchmark',metricValue=1 --filter-pattern
'{ ($.eventSource = organizations.amazonaws.com) && (($.eventName = "AcceptHandshake")  || ($.eventName = "AttachPolicy")  || ($.eventName = "CreateAccount") || ($.eventName = "CreateOrganizationalUnit") || ($.eventName = "CreatePolicy") || ($.eventName = "DeclineHandshake") || ($.eventName = "DeleteOrganization") || ($.eventName = "DeleteOrganizationalUnit") || ($.eventName = "DeletePolicy") ||
($.eventName = "DetachPolicy") || ($.eventName = "DisablePolicyType") || ($.eventName = "EnablePolicyType") || ($.eventName = "InviteAccountToOrganization") || ($.eventName = "LeaveOrganization") || ($.eventName = "MoveAccount") || ($.eventName = "RemoveAccountFromOrganization") || ($.eventName = "UpdatePolicy") || ($.eventName = "UpdateOrganizationalUnit")) }'

aws sns create-topic --name <sns-topic-name>

aws sns subscribe --topic-arn <sns-topic-arn> --protocol <sns-protocol> --notification-endpoint <sns-subscription-endpoints>

aws cloudwatch put-metric-alarm --alarm-name <organizations-changes> --metric-name <organizations-changes> --statistic Sum --period 300 --threshold 1 --comparison-operator GreaterThanOrEqualToThreshold --evaluation-periods 1 --namespace 'CISBenchmark' --alarm-actions <sns-topic-arn>
:
CIS_COMMANDS

setting 6.1.1 all review 'Ensure EBS volume encryption is enabled in all regions (Automated)' 'it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
aws --region <region> ec2 enable-ebs-encryption-by-default
:
CIS_COMMANDS

setting 6.1.2 all review 'Ensure CIFS access is restricted to trusted networks to prevent unauthorized access (Automated)' 'a command was rejoined from several lines; part of it is file content or output, not a command; it has a placeholder to fill in; a file has to be edited; it removes or turns off something in your account' <<'CIS_COMMANDS'
set -e
aws ec2 revoke-security-group-ingress --region <region-name> --group-id <security-group-id> --protocol tcp --port 445 --cidr 0.0.0.0/0

aws ec2 describe-security-groups --region <region-name> --group-ids <security-group-id> --query "SecurityGroups[*].IpPermissions[?((IpProtocol=='-1') || (FromPort<=\`445\` &&
ToPort>=\`445\`))].{IpProtocol:IpProtocol,FromPort:FromPort,ToPort:ToPort,CIDRv4:IpRanges[*].CidrIp,CIDRv6:Ipv6Ranges[*].CidrIpv6}"
:
CIS_COMMANDS

setting 6.3 all review 'Ensure no security groups allow ingress from 0.0.0.0/0 to remote server administration ports (Automated)' 'a command was rejoined from several lines; it has a placeholder to fill in; a file has to be edited; it removes or turns off something in your account' <<'CIS_COMMANDS'
set -e
aws ec2 describe-security-group-rules --query 'SecurityGroupRules[?CidrIpv4 == "0.0.0.0/0" && IsEgress == `false`]' --output json

aws ec2 delete-security-group-rules --group-id <security_group_id> --security-group-rule-ids <rule_id_to_delete>

aws ec2 authorize-security-group-ingress --group-id <security_group_id> --protocol <tcp、udp、icmp or all> --port <port> --cidr <souce_cidr>
:
CIS_COMMANDS

setting 6.4 all review 'Ensure no security groups allow ingress from ::/0 to remote server administration ports (Automated)' 'a command was rejoined from several lines; it has a placeholder to fill in; a file has to be edited; it removes or turns off something in your account' <<'CIS_COMMANDS'
set -e
aws ec2 describe-security-group-rules --query 'SecurityGroupRules[?CidrIpv6 == `::/0` && IsEgress == `false`]' --output json

aws ec2 delete-security-group-rules --group-id <security_group_id> --security-group-rule-ids <rule_id_to_delete>

aws ec2 authorize-security-group-ingress --group-id <security_group_id> --protocol <tcp, udp, icmp or all> --port <port_number> --cidr <source_cidr>
:
CIS_COMMANDS

setting 6.7 all review 'Ensure that the EC2 Metadata Service only allows IMDSv2 (Automated)' 'a command was rejoined from several lines; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
aws ec2 describe-instances --region <region-name> --output table --query "Reservations[*].Instances[*].InstanceId"

aws ec2 modify-instance-metadata-options --instance-id <instance-id> --http-tokens required --region <region-name>
:
CIS_COMMANDS

setting 7.1.1 all review 'Ensure least privilege IAM policies are used for generative AI model invocation (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; it has a placeholder to fill in; a file has to be edited; it removes or turns off something in your account' <<'CIS_COMMANDS'
set -e
aws iam create-policy-version \
  --policy-arn <policy-arn> \
  --policy-document file://scoped-policy.json \
  --set-as-default

aws iam delete-policy-version --policy-arn <policy-arn> --version-id <old-version-
id>
:
CIS_COMMANDS

setting 7.1.2 all review 'Ensure separation between generative AI model invocation and model management IAM roles (Manual)' 'CIS marks it as Manual; a command was rejoined from several lines; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
aws iam create-role --role-name <invocation-role-name> --assume-role-policy-document file://trust-policy.json
aws iam put-role-policy --role-name <invocation-role-name> --policy-name InvocationOnly --policy-document file://invocation-policy.json
:
CIS_COMMANDS

setting 7.1.3 all review 'Ensure Bedrock Agent execution roles are scoped to least privilege (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
aws iam put-role-policy \
  --role-name <execution-role-name> \
  --policy-name ScopedActionGroupAccess \
  --policy-document file://scoped-policy.json
:
CIS_COMMANDS

setting 7.1.6 all review 'Ensure Amazon Bedrock long-term API keys are rotated every 90 days or less (Automated)' 'a command was rejoined from several lines; it has a placeholder to fill in; it removes or turns off something in your account' <<'CIS_COMMANDS'
set -e
aws iam update-service-specific-credential --user-name <user-name> --service-specific-credential-id <credential-id> --status Inactive
aws iam delete-service-specific-credential --user-name <user-name> --service-specific-credential-id <credential-id>

aws iam create-service-specific-credential --user-name <user-name> --service-name bedrock.amazonaws.com --credential-age-days 90
:
CIS_COMMANDS

setting 7.2.1 all review 'Ensure a guardrail is associated with every generative AI invocation point (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
aws bedrock-agent update-agent \
  --region <region> \
  --agent-id <agent-id> \
  --guardrail-configuration '{"guardrailIdentifier":"<guardrail-
id>","guardrailVersion":"<version>"}'
:
CIS_COMMANDS

setting 7.2.4 all review 'Ensure Amazon Bedrock guardrails enforce content and prompt-attack filters (Automated)' 'part of it is file content or output, not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
aws bedrock update-guardrail \
  --region <region> \
  --guardrail-identifier <guardrail-id> \
  --name <guardrail-name> \
  --blocked-input-messaging "<message shown when a prompt is blocked>" \
  --blocked-outputs-messaging "<message shown when a response is blocked>" \
  --content-policy-config '{
    "filtersConfig": [
      {"type":"HATE","inputStrength":"HIGH","outputStrength":"HIGH"},
      {"type":"INSULTS","inputStrength":"HIGH","outputStrength":"HIGH"},
      {"type":"SEXUAL","inputStrength":"HIGH","outputStrength":"HIGH"},
      {"type":"VIOLENCE","inputStrength":"HIGH","outputStrength":"HIGH"},
      {"type":"MISCONDUCT","inputStrength":"HIGH","outputStrength":"HIGH"},
      {"type":"PROMPT_ATTACK","inputStrength":"HIGH","outputStrength":"NONE"}
    ]
  }'
:
CIS_COMMANDS

setting 7.4.4 all review 'Ensure Amazon Bedrock knowledge base ingestion log delivery is enabled (Automated)' 'a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
aws iam put-role-policy --role-name <configuring-role-name> --policy-name bedrock-kb-ingestion-log-delivery --policy-document file://vended-log-delivery.json

aws logs put-delivery-source --region <region> --name kb-ingestion-src --resource-arn arn:aws:bedrock:<region>:<account-id>:knowledge-base/<id> --log-type APPLICATION_LOGS

aws logs create-log-group --log-group-name /aws/vendedlogs/bedrock-kb-ingestion --region <region>
aws logs put-delivery-destination --region <region> --name kb-ingestion-dest --delivery-destination-configuration '{"destinationResourceArn":"arn:aws:logs:<region>:<account-id>:log-group:/aws/vendedlogs/bedrock-kb-ingestion:*"}'

aws logs create-delivery --region <region> --delivery-source-name kb-ingestion-src --delivery-destination-arn arn:aws:logs:<region>:<account-id>:delivery-destination:kb-ingestion-dest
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
