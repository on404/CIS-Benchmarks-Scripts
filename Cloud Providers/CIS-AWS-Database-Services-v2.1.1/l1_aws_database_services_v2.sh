#!/usr/bin/env bash
# CIS AWS Database Services Benchmark v2.1.1 - Level 1
# Made by cis_repo_builder.py from the commands in the benchmark.
#
#   ./l1_aws_database_services_v2.sh                          list the settings, change nothing
#   ./l1_aws_database_services_v2.sh --show                   list them with their commands
#   ./l1_aws_database_services_v2.sh --apply             run every "ready" setting
#   ./l1_aws_database_services_v2.sh --apply --only ID   run one setting, also a "review" one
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
        echo "This script is for AWS Database Services, but this computer runs $system $id $version."
        echo "Use the right script, or --force to run it anyway."
        exit 1
    fi
    LOG="$PWD/l1_aws_database_services_v2-$(date +%Y%m%d-%H%M%S).log"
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

TOTAL=81; seen=0; LIVE=0; CLEAR=""; COLS=80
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

setting 2.3 all review 'Ensure Data in Transit Encryption is Enforced (Manual)' 'CIS marks it as Manual; a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
mysql -h <myinstance.123456789012.us-east-1.rds.amazonaws.com> --ssl-ca=</path_to_certificate/rds-combined-ca-bundle.pem> --ssl-mode=VERIFY_IDENTITY

psql "host=<myinstance.123456789012.us-east-1.rds.amazonaws.com> sslmode=verify-ca sslrootcert=</path_to_certificate/rds-combined-ca-bundle.pem>"
:
CIS_COMMANDS

setting 2.4 all review 'Ensure IAM Roles and Policies are Created (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; it has a placeholder to fill in; it removes or turns off something in your account' <<'CIS_COMMANDS'
set -e
aws iam create-policy --policy-name <policy-name>
 --policy-document file://<policy>.json aws iam attach-role-policy --role-name <role-

aws iam detach-role-policy --role-name <role-name>
 --policy-arn <broad-policy-arn>
:
CIS_COMMANDS

setting 2.5 all review 'Ensure Database Audit Logging is Enabled (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
aws rds modify-db-cluster-parameter-group
--db-cluster-parameter-group-name <parameter-group>
--parameters

aws rds modify-db-cluster --db-cluster-identifier <cluster-name>
--cloudwatch-logs-export-configuration '{"EnableLogTypes":["postgresql"]}'
:
CIS_COMMANDS

setting 2.6 all review 'Ensure Passwords are Regularly Rotated (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
aws secretsmanager rotate-secret --secret-id <secret-arn>
--rotation-rules AutomaticallyAfterDays=<days>

aws iam create-access-key --user-name <user> aws iam update-access-key --user-
:
CIS_COMMANDS

setting 2.9 all review 'Ensure Database is not Publicly accessible (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
aws rds describe-db-instances --query "DBInstances[?DBClusterIdentifier=='<your-
cluster-identifier>'].DBInstanceIdentifier"

aws rds modify-db-instance --db-instance-identifier <db-instance-identifier> --no-publicly-accessible --apply-immediately

aws rds describe-db-instances --db-instance-identifier <db-instance-identifier> --query "DBInstances[0].PubliclyAccessible"
:
CIS_COMMANDS

setting 2.11 all review 'Ensure Database has delete protection enabled (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
aws rds modify-db-cluster \
  --db-cluster-identifier <your-cluster-name> \
  --deletion-protection \
  --apply-immediately
:
CIS_COMMANDS

setting 3.1 all review 'Ensure to Choose the Appropriate Database Engine (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
aws rds describe-db-engine-versions --engine <engine>
--query "DBEngineVersions[].{Version:EngineVersion,Status:Status}"

aws rds describe-db-instances
--query "DBInstances[].[DBInstanceIdentifier,Engine,EngineVersion]"
 --output table

aws rds modify-db-instance --db-instance-identifier <instance-id>
--engine-version <target-version>
--allow-major-version-upgrade --apply-immediately
:
CIS_COMMANDS

setting 3.2 all review 'Ensure to Create The Appropriate Deployment Configuration (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
aws rds modify-db-instance --db-instance-identifier <instance-id>
--multi-az --apply-immediately
:
CIS_COMMANDS

setting 3.3 all review 'Ensure to Create a Virtual Private Cloud (VPC) (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
aws ec2 create-vpc --cidr-block <cidr> aws ec2 create-subnet --vpc-id <vpc-id> --cidr-

aws rds create-db-subnet-group --db-subnet-group-name <name>
 --db-subnet-group-description "<description>"
--subnet-ids <subnet-a> <subnet-b>
:
CIS_COMMANDS

setting 3.4 all review 'Ensure to Configure Security Groups (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; it has a placeholder to fill in; it removes or turns off something in your account' <<'CIS_COMMANDS'
set -e
aws ec2 create-security-group --group-name <db-sg-name>
 --description "<description>" --vpc-id <vpc-id>

aws ec2 authorize-security-group-ingress --group-id <db-sg-id>
--protocol tcp --port <db-port> --source-group <app-sg-id>

aws ec2 revoke-security-group-ingress --group-id <db-sg-id>
 --protocol tcp --port <db-port> --cidr 0.0.0.0/0

aws rds modify-db-instance --db-instance-identifier <instance-id>
--vpc-security-group-ids <db-sg-id> --apply-immediately
:
CIS_COMMANDS

setting 3.5 all review 'Enable Encryption at Rest (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
aws rds create-db-snapshot \
  --db-instance-identifier <instance-id> \
  --db-snapshot-identifier <snapshot-name>

aws rds copy-db-snapshot \
  --source-db-snapshot-identifier <snapshot-name> \
  --target-db-snapshot-identifier <snapshot-name>-encrypted \
  --kms-key-id <kms-key-id>

aws rds restore-db-instance-from-db-snapshot \
  --db-instance-identifier <new-instance-id> \
  --db-snapshot-identifier <snapshot-name>-encrypted
:
CIS_COMMANDS

setting 3.6 all review 'Enable Encryption in Transit (Manual)' 'CIS marks it as Manual; a command was rejoined from several lines; it has a placeholder to fill in; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
aws rds modify-db-parameter-group \
  --db-parameter-group-name <parameter-group> \
  --parameters "ParameterName=rds.force_ssl,ParameterValue=1,ApplyMethod=immediate"

aws rds modify-db-instance \
  --db-instance-identifier <instance-id> \
  --db-parameter-group-name <parameter-group> \
  --apply-immediately
:
CIS_COMMANDS

setting 3.7 all review 'Ensure to Implement Access Control and Authentication (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
aws rds modify-db-instance \
  --db-instance-identifier <instance-id> \
  --manage-master-user-password \
  --apply-immediately

aws rds modify-db-instance \
  --db-instance-identifier <instance-id> \
  --enable-iam-database-authentication \
  --apply-immediately
:
CIS_COMMANDS

setting 3.8 all review 'Ensure to Regularly Patch Systems (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
aws rds modify-db-instance \
  --db-instance-identifier <instance-id> \
  --auto-minor-version-upgrade \
  --preferred-maintenance-window sun:04:00-sun:05:00 \
  --apply-immediately

aws rds describe-pending-maintenance-actions

aws rds apply-pending-maintenance-action \
  --resource-identifier <db-instance-arn> \
  --apply-action system-update \
  --opt-in-type next-maintenance
:
CIS_COMMANDS

setting 3.9 all review 'Ensure Monitoring and Logging is Enabled (Manual)' 'CIS marks it as Manual; a command was rejoined from several lines; it has a placeholder to fill in; it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
aws rds modify-db-instance \
  --db-instance-identifier <instance-id> \
  --monitoring-interval 60 \
  --monitoring-role-arn <monitoring-role-arn> \
  --cloudwatch-logs-export-configuration '{"EnableLogTypes":["error","general","slowquery","audit"]}' \
  --apply-immediately

aws logs put-retention-policy \
  --log-group-name /aws/rds/instance/<instance-id>/error \
  --retention-in-days <days>

aws sns create-topic \
  --name <topic-name>
aws sns subscribe \
  --topic-arn <topic-arn> \
  --protocol email \
  --notification-endpoint <address>

aws cloudwatch put-metric-alarm \
  --alarm-name <alarm-name> \
  --namespace AWS/RDS \
  --metric-name CPUUtilization \
  --dimensions Name=DBInstanceIdentifier,Value=<resource-id> \
  --statistic Average \
  --period 300 \
  --evaluation-periods 3 \
  --threshold <value> \
  --comparison-operator GreaterThanThreshold \
  --alarm-actions <topic-arn>

aws rds create-event-subscription \
  --subscription-name <name> \
  --sns-topic-arn <topic-arn> \
  --source-type db-instance \
  --event-categories failure "configuration change" deletion
:
CIS_COMMANDS

setting 3.10 all review 'Ensure to Enable Backup and Recovery (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
aws rds modify-db-instance \
  --db-instance-identifier <instance-id> \
  --backup-retention-period 7 \
  --preferred-backup-window 03:00-04:00 \
  --apply-immediately
:
CIS_COMMANDS

setting 3.11 all review 'Ensure to Regularly Review Security Configuration (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
aws rds describe-db-instances \
  --query "DBInstances[].DBInstanceIdentifier"

aws configservice put-config-rule \
  --config-rule file://<rule-definition>.json
aws securityhub enable-security-hub \
  --enable-default-standards
:
CIS_COMMANDS

setting 3.12 all review 'Ensure Database is not Publicly accessible (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
aws rds describe-db-instances --query "DBInstances[?DBClusterIdentifier=='<your-
cluster-identifier>'].DBInstanceIdentifier"

aws rds modify-db-instance --db-instance-identifier <db-instance-identifier> --no-publicly-accessible --apply-immediately

aws rds describe-db-instances --db-instance-identifier <db-instance-identifier> --query "DBInstances[0].PubliclyAccessible"
:
CIS_COMMANDS

setting 3.14 all review 'Ensure Database has delete protection enabled (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
aws rds modify-db-cluster \
  --db-cluster-identifier <your-cluster-name> \
  --deletion-protection \
  --apply-immediately
:
CIS_COMMANDS

setting 4.1 all review 'Ensure AWS Identity and Access Management (IAM) is in use (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in; it removes or turns off something in your account' <<'CIS_COMMANDS'
set -e
aws iam create-policy \
  --policy-name <policy-name> \
  --policy-document file://<policy>.json
aws iam attach-role-policy \
  --role-name <role-name> \
  --policy-arn <policy-arn>

aws iam detach-role-policy \
  --role-name <role-name> \
  --policy-arn <broad-policy-arn>

aws dynamodb put-resource-policy \
  --resource-arn <table-arn> \
  --policy file://<table-policy>.json
:
CIS_COMMANDS

setting 4.2 all review 'Ensure Fine-Grained Access Control is implemented (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
aws iam create-policy \
  --policy-name <policy-name> \
  --policy-document file://<fgac-policy>.json
aws iam attach-role-policy \
  --role-name <role-name> \
  --policy-arn <policy-arn>
:
CIS_COMMANDS

setting 4.3 all review 'Ensure DynamoDB Encryption at Rest (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
aws dynamodb update-table \
  --table-name <table-name> \
  --sse-specification Enabled=true,SSEType=KMS,KMSMasterKeyId=<kms-key-id>
:
CIS_COMMANDS

setting 4.4 all review 'Ensure DynamoDB Encryption in Transit (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
aws dynamodb put-resource-policy \
  --resource-arn <table-arn> \
  --policy file://<table-policy>.json
:
CIS_COMMANDS

setting 4.5 all review 'Ensure VPC Endpoints are configured (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
aws ec2 create-vpc-endpoint \
  --vpc-id <vpc-id> \
  --service-name com.amazonaws.<region>.dynamodb \
  --route-table-ids <route-table-id>

aws ec2 modify-vpc-endpoint \
  --vpc-endpoint-id <endpoint-id> \
  --policy-document file://<endpoint-policy>.json
:
CIS_COMMANDS

setting 4.6 all review 'Ensure DynamoDB Streams and AWS Lambda for Automated Compliance Checking is Enabled (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
aws dynamodb update-table \
  --table-name <table-name> \
  --stream-specification StreamEnabled=true,StreamViewType=NEW_AND_OLD_IMAGES

aws lambda create-event-source-mapping \
  --function-name <function-name> \
  --event-source-arn <stream-arn> \
  --starting-position LATEST \
  --maximum-retry-attempts 3 \
  --destination-config '{"OnFailure":{"Destination":"<sqs-or-sns-arn>"}}'
:
CIS_COMMANDS

setting 4.7 all review 'Ensure Monitor and Audit Activity is enabled (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in; it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
aws cloudtrail create-trail \
  --name <trail-name> \
  --s3-bucket-name <log-bucket> \
  --is-multi-region-trail \
  --enable-log-file-validation
aws cloudtrail start-logging \
  --name <trail-name>

aws cloudtrail put-event-selectors \
  --trail-name <trail-name> \
  --advanced-event-selectors '[
    {
      "Name": "DynamoDB data events",
      "FieldSelectors": [
        { "Field": "eventCategory", "Equals": ["Data"] },
        { "Field": "resources.type", "Equals": ["AWS::DynamoDB::Table"] },
        { "Field": "resources.ARN", "StartsWith": ["<table-arn>"] }
      ]
    }
  ]'

aws sns create-topic \
  --name <topic-name>
aws sns subscribe \
  --topic-arn <topic-arn> \
  --protocol email \
  --notification-endpoint <address>

aws cloudwatch put-metric-alarm \
  --alarm-name <alarm-name> \
  --namespace AWS/DynamoDB \
  --metric-name SystemErrors \
  --dimensions Name=TableName,Value=<table-name> Name=Operation,Value=<operation> \
  --statistic Sum \
  --period 300 \
  --evaluation-periods 3 \
  --threshold <value> \
  --comparison-operator GreaterThanThreshold \
  --alarm-actions <topic-arn>

aws dynamodb update-contributor-insights \
  --table-name <table-name> \
  --contributor-insights-action ENABLE
:
CIS_COMMANDS

setting 4.8 all review 'Ensure Database has delete protection enabled (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
aws dynamodb update-table \
    --table-name my-table \
    --deletion-protection-enabled
:
CIS_COMMANDS

setting 4.9 all review 'Ensure Database has Backup enabled (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
aws backup create-backup-plan --backup-plan '{
  "BackupPlanName": "<BackupPlanName>",
  "Rules": [
    {
      "RuleName": "Continuous-PITR",
      "TargetBackupVaultName": "Default",
      "ScheduleExpression": "cron(0 * * * ? *)",
      "StartWindowMinutes": 60,
      "CompletionWindowMinutes": 180,
      "Lifecycle": { "DeleteAfterDays": 35 },
      "RecoveryPointTags": { "BackupType": "Continuous" },
      "EnableContinuousBackup": true
    },
    {
      "RuleName": "Scheduled-OnDemand-Snapshots",
      "TargetBackupVaultName": "Default",
      "ScheduleExpression": "cron(0 3 ? * SUN *)",
      "StartWindowMinutes": 120,
      "CompletionWindowMinutes": 360,
      "Lifecycle": { "DeleteAfterDays": 90 },
      "RecoveryPointTags": { "BackupType": "OnDemand" }
    }
  ]
}'

aws backup create-backup-selection \
  --backup-plan-id <BackupPlanId> \
  --backup-selection '{
    "SelectionName": "DynamoDBTableSelection",
    "IamRoleArn": "arn:aws:iam::<account-
id>:role/AWSBackupServiceRolePolicyForBackup",
    "Resources": ["<TableArn>"]
  }'
:
CIS_COMMANDS

setting 5.1 all review 'Ensure Secure Access to ElastiCache (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in; it removes or turns off something in your account' <<'CIS_COMMANDS'
set -e
aws elasticache create-user \
  --user-id <app-user> \
  --user-name <app-user> \
  --engine redis \
  --access-string "on ~<key-prefix>:* +@read +@write -@dangerous" \
  --authentication-mode Type=iam

aws elasticache create-user \
  --user-id <disabled-default-id> \
  --user-name default \
  --engine redis \
  --access-string "off -@all" \
  --authentication-mode Type=no-password-required

aws elasticache create-user-group \
  --user-group-id <group-id> \
  --engine redis \
  --user-ids <disabled-default-id> <app-user>
aws elasticache modify-replication-group \
  --replication-group-id <rg-id> \
  --user-group-ids-to-add <group-id> \
  --apply-immediately
:
CIS_COMMANDS

setting 5.2 all review 'Ensure Network Security is Enabled (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in; the next step depends on what the command shows' <<'CIS_COMMANDS'
set -e
aws elasticache create-cache-subnet-group \
  --cache-subnet-group-name <name> \
  --cache-subnet-group-description "<description>" \
  --subnet-ids <subnet-a> <subnet-b>

aws ec2 authorize-security-group-ingress \
  --group-id <cache-sg-id> \
  --protocol tcp \
  --port 6379 \
  --source-group <app-sg-id>

aws elasticache modify-replication-group \
  --replication-group-id <rg-id> \
  --security-group-ids <cache-sg-id> \
  --apply-immediately
:
CIS_COMMANDS

setting 5.4 all review 'Ensure Automatic Updates and Patching are Enabled (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
aws elasticache modify-replication-group \
  --replication-group-id <rg-id> \
  --auto-minor-version-upgrade \
  --preferred-maintenance-window sun:05:00-sun:06:00 \
  --apply-immediately

aws elasticache describe-update-actions \
  --service-update-status available \
  --update-action-status not-applied

aws elasticache batch-apply-update-action \
  --replication-group-ids <rg-id> \
  --service-update-name <service-update-name>
:
CIS_COMMANDS

setting 5.7 all review 'Ensure Security Configurations are Reviewed Regularly (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
aws elasticache describe-replication-groups \
  --query "ReplicationGroups[].ReplicationGroupId"

aws configservice put-config-rule \
  --config-rule file://<rule-definition>.json
aws securityhub enable-security-hub \
  --enable-default-standards
:
CIS_COMMANDS

setting 5.8 all review 'Ensure Authentication and Access Control is Enabled (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in; it removes or turns off something in your account' <<'CIS_COMMANDS'
set -e
aws elasticache create-user \
  --user-id <app-user> \
  --user-name <app-user> \
  --engine redis \
  --access-string "on ~<key-prefix>:* +@read +@write -@dangerous" \
  --authentication-mode Type=iam

aws elasticache create-user \
  --user-id <disabled-default-id> \
  --user-name default \
  --engine redis \
  --access-string "off -@all" \
  --authentication-mode Type=no-password-required

aws elasticache create-user-group \
  --user-group-id <group-id> \
  --engine redis \
  --user-ids
:
CIS_COMMANDS

setting 5.9 all review 'Ensure Audit Logging is Enabled (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
aws cloudtrail create-trail \
  --name <trail-name> \
  --s3-bucket-name <log-bucket> \
  --is-multi-region-trail \
  --enable-log-file-validation
aws cloudtrail start-logging \
  --name <trail-name>

aws elasticache modify-replication-group \
  --replication-group-id <rg-id> \
  --apply-immediately \
  --log-delivery-configurations '[
    {
      "LogType": "slow-log",
      "DestinationType": "cloudwatch-logs",
      "DestinationDetails": {
        "CloudWatchLogsDetails": { "LogGroup": "<slow-log-group>" }
      },
      "LogFormat": "json",
      "Enabled": true
    },
    {
      "LogType": "engine-log",
      "DestinationType": "cloudwatch-logs",
      "DestinationDetails": {
        "CloudWatchLogsDetails": { "LogGroup": "<engine-log-group>" }
      },
      "LogFormat": "json",
      "Enabled": true
    }
  ]'
:
CIS_COMMANDS

setting 5.10 all review 'Ensure Security Configurations are Reviewed Regularly (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
aws elasticache describe-replication-groups \
  --query "ReplicationGroups[].ReplicationGroupId"

aws configservice put-config-rule \
  --config-rule file://<rule-definition>.json
aws securityhub enable-security-hub \
  --enable-default-standards
:
CIS_COMMANDS

setting 5.13 all review 'Ensure ElastiCache has automatic backups enabled (Manual)' 'CIS marks it as Manual; a command was rejoined from several lines; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
aws elasticache modify-replication-group \
  --replication-group-id <replication-group-id> \
  --snapshot-retention-limit 7 \
  --snapshotting-cluster-id <primary-cache-cluster-id> \
  --apply-immediately

aws elasticache describe-cache-clusters \
  --show-cache-node-info \
  --query "CacheClusters[*].{Id:CacheClusterId,ReplicationGroupId:ReplicationGroupId}"
:
CIS_COMMANDS

setting 6.1 all review 'Ensure Network Security is Enabled (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in; the next step depends on what the command shows' <<'CIS_COMMANDS'
set -e
aws memorydb create-subnet-group \
  --subnet-group-name <name> \
  --description "<description>" \
  --subnet-ids <subnet-a> <subnet-b>

aws ec2 authorize-security-group-ingress \
  --group-id <memorydb-sg-id> \
  --protocol tcp \
  --port 6379 \
  --source-group <app-sg-id>

aws memorydb update-cluster \
  --cluster-name <cluster-name> \
  --security-group-ids <memorydb-sg-id>
:
CIS_COMMANDS

setting 6.2 all review 'Ensure Data at Rest and in Transit is Encrypted (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
aws memorydb create-snapshot \
  --cluster-name <cluster-name> \
  --snapshot-name <snapshot-name>

aws memorydb create-cluster \
  --cluster-name <new-cluster-name> \
  --node-type <node-type> \
  --acl-name <acl-name> \
  --snapshot-name <snapshot-name> \
  --tls-enabled \
  --kms-key-id <kms-key-arn> \
  --subnet-group-name <subnet-group> \
  --security-group-ids <memorydb-sg-id>
:
CIS_COMMANDS

setting 6.3 all review 'Ensure Authentication and Access Control is Enabled (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
aws memorydb create-user \
  --user-name <app-user> \
  --access-string "on ~<key-prefix>:* +@read +@write -@dangerous" \
  --authentication-mode Type=iam

aws memorydb create-acl \
  --acl-name
:
CIS_COMMANDS

setting 6.4 all review 'Ensure Audit Logging is Enabled (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
aws cloudtrail create-trail \
  --name <trail-name> \
  --s3-bucket-name <log-bucket> \
  --is-multi-region-trail \
  --enable-log-file-validation
aws cloudtrail start-logging \
  --name <trail-name>
:
CIS_COMMANDS

setting 6.5 all review 'Ensure Security Configurations are Reviewed Regularly (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
aws memorydb describe-clusters \
  --query "Clusters[].Name"

aws configservice start-configuration-recorder \
  --configuration-recorder-name <recorder-name>
aws securityhub enable-security-hub \
  --enable-default-standards
:
CIS_COMMANDS

setting 6.6 all review 'Ensure Monitoring and Alerting is Enabled (Manual)' 'CIS marks it as Manual; a command was rejoined from several lines; it has a placeholder to fill in; it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
aws sns create-topic \
  --name <topic-name>
aws sns subscribe \
  --topic-arn <topic-arn> \
  --protocol email \
  --notification-endpoint <address>

aws cloudwatch put-metric-alarm \
  --alarm-name <alarm-name> \
  --namespace AWS/MemoryDB \
  --metric-name EngineCPUUtilization \
  --dimensions Name=ClusterName,Value=<cluster-name> Name=NodeName,Value=<node-name> \
  --statistic Average \
  --period 300 \
  --evaluation-periods 3 \
  --threshold <value> \
  --comparison-operator GreaterThanThreshold \
  --alarm-actions <topic-arn>

aws memorydb update-cluster \
  --cluster-name <cluster-name> \
  --sns-topic-arn <topic-arn> \
  --sns-topic-status active
:
CIS_COMMANDS

setting 6.7 all review 'Ensure MemoryDB has automatic backups enabled (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
aws memorydb update-cluster \
  --cluster-name <cluster-name> \
  --snapshot-retention-limit 7 \
  --snapshot-window "03:00-04:00"
:
CIS_COMMANDS

setting 7.3 all review 'Ensure Encryption at Rest is Enabled (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
aws docdb create-db-cluster-snapshot \
  --db-cluster-identifier <cluster-name> \
  --db-cluster-snapshot-identifier <snapshot-name>

aws docdb restore-db-cluster-from-snapshot \
  --db-cluster-identifier <new-cluster-name> \
  --snapshot-identifier <snapshot-name> \
  --engine docdb \
  --kms-key-id <kms-key-id>

aws docdb create-db-instance \
  --db-instance-identifier <instance-id> \
  --db-instance-class <instance-class> \
  --engine docdb \
  --db-cluster-identifier <new-cluster-name>
:
CIS_COMMANDS

setting 7.4 all review 'Ensure Encryption in Transit is Enabled (Manual)' 'CIS marks it as Manual; a command was rejoined from several lines; it has a placeholder to fill in; it restarts the computer or removes data' <<'CIS_COMMANDS'
set -e
aws docdb modify-db-cluster-parameter-group \
  --db-cluster-parameter-group-name <parameter-group> \
  --parameters "ParameterName=tls,ParameterValue=enabled,ApplyMethod=pending-reboot"

aws docdb reboot-db-instance \
  --db-instance-identifier <instance-id>
:
CIS_COMMANDS

setting 7.5 all review 'Ensure to Implement Access Control and Authentication (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
aws docdb modify-db-cluster \
  --db-cluster-identifier <cluster-name> \
  --manage-master-user-password \
  --apply-immediately
:
CIS_COMMANDS

setting 7.6 all review 'Ensure Audit Logging is Enabled (Manual)' 'CIS marks it as Manual; a command was rejoined from several lines; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
aws docdb modify-db-cluster-parameter-group \
  --db-cluster-parameter-group-name <parameter-group> \
  --parameters "ParameterName=audit_logs,ParameterValue=enabled,ApplyMethod=immediate"

aws docdb modify-db-cluster \
  --db-cluster-identifier <cluster-name> \
  --cloudwatch-logs-export-configuration '{"EnableLogTypes":["audit"]}' \
  --apply-immediately
:
CIS_COMMANDS

setting 7.7 all review 'Ensure Regular Updates and Patches (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
aws docdb modify-db-cluster \
  --db-cluster-identifier <cluster-name> \
  --preferred-maintenance-window sun:04:00-sun:04:30 \
  --apply-immediately

aws docdb describe-pending-maintenance-actions

aws docdb apply-pending-maintenance-action \
  --resource-identifier <cluster-arn> \
  --apply-action system-update \
  --opt-in-type next-maintenance
:
CIS_COMMANDS

setting 7.8 all review 'Ensure to Implement Monitoring and Alerting (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in; it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
aws sns create-topic \
  --name <topic-name>
aws sns subscribe \
  --topic-arn <topic-arn> \
  --protocol email \
  --notification-endpoint <address>

aws cloudwatch put-metric-alarm \
  --alarm-name <alarm-name> \
  --namespace AWS/DocDB \
  --metric-name CPUUtilization \
  --dimensions Name=DBClusterIdentifier,Value=<cluster-name> \
  --statistic Average \
  --period 300 \
  --evaluation-periods 3 \
  --threshold <value> \
  --comparison-operator GreaterThanThreshold \
  --alarm-actions <topic-arn>

aws docdb create-event-subscription \
  --subscription-name <name> \
  --sns-topic-arn <topic-arn> \
  --source-type db-cluster \
  --event-categories failure failover maintenance
:
CIS_COMMANDS

setting 7.9 all review 'Ensure to Implement Backup and Disaster Recovery (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
aws docdb modify-db-cluster \
  --db-cluster-identifier <cluster-name> \
  --backup-retention-period 7 \
  --apply-immediately

aws docdb create-db-instance \
  --db-instance-identifier <replica-id> \
  --db-instance-class <instance-class> \
  --engine docdb \
  --db-cluster-identifier <cluster-name> \
  --availability-zone <az>
:
CIS_COMMANDS

setting 7.10 all review 'Ensure to Configure Backup Window (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
aws docdb modify-db-cluster \
  --db-cluster-identifier <cluster-name> \
  --preferred-backup-window 02:00-02:30 \
  --apply-immediately
:
CIS_COMMANDS

setting 7.11 all review 'Ensure to Conduct Security Assessments (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
aws docdb describe-db-clusters \
  --filters Name=engine,Values=docdb \
  --query "DBClusters[].DBClusterIdentifier"

aws configservice put-config-rule \
  --config-rule file://<rule-definition>.json
aws securityhub enable-security-hub \
  --enable-default-standards
:
CIS_COMMANDS

setting 7.12 all review 'Ensure DocumentDB has delete protection enabled (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
aws docdb modify-db-cluster \
  --db-cluster-identifier <cluster-identifier> \
  --deletion-protection \
  --apply-immediately
:
CIS_COMMANDS

setting 8.1 all review 'Ensure Keyspace Security is Configured (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in; it removes or turns off something in your account' <<'CIS_COMMANDS'
set -e
aws iam create-policy \
  --policy-name <policy-name> \
  --policy-document file://<policy>.json
aws iam attach-role-policy \
  --role-name <role-name> \
  --policy-arn <policy-arn>

aws iam detach-role-policy \
  --role-name <role-name> \
  --policy-arn <broad-policy-arn>

aws iam list-service-specific-credentials \
  --user-name <user> \
  --service-name cassandra.amazonaws.com
aws iam delete-service-specific-credential \
  --user-name <user> \
  --service-specific-credential-id <credential-id>
:
CIS_COMMANDS

setting 8.2 all review 'Ensure Network Security is Enabled (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
aws ec2 create-vpc-endpoint \
  --vpc-id <vpc-id> \
  --vpc-endpoint-type Interface \
  --service-name com.amazonaws.<region>.cassandra \
  --subnet-ids <subnet-a> <subnet-b> \
  --security-group-ids <endpoint-sg-id>
:
CIS_COMMANDS

setting 8.3 all review 'Ensure Data at Rest and in Transit is Encrypted (Manual)' 'CIS marks it as Manual; a command was rejoined from several lines; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
aws keyspaces update-table \
  --keyspace-name <keyspace> \
  --table-name <table> \
  --encryption-specification type=CUSTOMER_MANAGED_KMS_KEY,kmsKeyIdentifier=<kms-key-arn>
:
CIS_COMMANDS

setting 8.4 all review 'Ensure Amazon Keyspaces tables have Point-in-Time Recovery (PITR) enabled (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
aws keyspaces update-table \
  --keyspace-name <keyspace-name> \
  --table-name <table-name> \
  --point-in-time-recovery status=ENABLED
:
CIS_COMMANDS

setting 9.1 all review 'Ensure Network Security is Enabled (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
aws neptune create-db-subnet-group \
  --db-subnet-group-name <name> \
  --db-subnet-group-description "<description>" \
  --subnet-ids <subnet-a> <subnet-b>

aws ec2 authorize-security-group-ingress \
  --group-id <neptune-sg-id> \
  --protocol tcp \
  --port 8182 \
  --source-group <app-sg-id>
:
CIS_COMMANDS

setting 9.2 all review 'Ensure Data at Rest is Encrypted (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
aws neptune create-db-cluster-snapshot \
  --db-cluster-identifier <cluster-name> \
  --db-cluster-snapshot-identifier <snapshot-name>

aws neptune restore-db-cluster-from-snapshot \
  --db-cluster-identifier <new-cluster-name> \
  --snapshot-identifier
:
CIS_COMMANDS

setting 9.3 all review 'Ensure Data in Transit is Encrypted (Manual)' 'CIS marks it as Manual; a command was rejoined from several lines; it has a placeholder to fill in; it restarts the computer or removes data' <<'CIS_COMMANDS'
set -e
aws neptune modify-db-cluster-parameter-group \
  --db-cluster-parameter-group-name <parameter-group> \
  --parameters "ParameterName=neptune_enforce_ssl,ParameterValue=1,ApplyMethod=pending-reboot"

aws neptune reboot-db-instance \
  --db-instance-identifier <instance-id>
:
CIS_COMMANDS

setting 9.4 all review 'Ensure Authentication and Access Control is Enabled (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
aws neptune modify-db-cluster \
  --db-cluster-identifier <cluster-name> \
  --enable-iam-database-authentication \
  --apply-immediately
:
CIS_COMMANDS

setting 9.5 all review 'Ensure Audit Logging is Enabled (Manual)' 'CIS marks it as Manual; a command was rejoined from several lines; it has a placeholder to fill in; it restarts the computer or removes data' <<'CIS_COMMANDS'
set -e
aws neptune modify-db-cluster-parameter-group \
  --db-cluster-parameter-group-name <parameter-group> \
  --parameters "ParameterName=neptune_enable_audit_log,ParameterValue=1,ApplyMethod=pending-reboot"

aws neptune modify-db-cluster \
  --db-cluster-identifier <cluster-name> \
  --cloudwatch-logs-export-configuration '{"EnableLogTypes":["audit"]}' \
  --apply-immediately
:
CIS_COMMANDS

setting 9.6 all review 'Ensure Security Configurations are Reviewed Regularly (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
aws neptune describe-db-clusters \
  --filters Name=engine,Values=neptune \
  --query "DBClusters[].DBClusterIdentifier"

aws configservice put-config-rule \
  --config-rule file://<rule-definition>.json
aws securityhub enable-security-hub \
  --enable-default-standards
:
CIS_COMMANDS

setting 9.7 all review 'Ensure Monitoring and Alerting is Enabled (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in; it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
aws sns create-topic \
  --name <topic-name>
aws sns subscribe \
  --topic-arn <topic-arn> \
  --protocol email \
  --notification-endpoint <address>

aws cloudwatch put-metric-alarm \
  --alarm-name <alarm-name> \
  --namespace AWS/Neptune \
  --metric-name CPUUtilization \
  --dimensions Name=DBClusterIdentifier,Value=<cluster-name> \
  --statistic Average \
  --period 300 \
  --evaluation-periods 3 \
  --threshold <value> \
  --comparison-operator GreaterThanThreshold \
  --alarm-actions <topic-arn>

aws neptune create-event-subscription \
  --subscription-name <name> \
  --sns-topic-arn <topic-arn> \
  --source-type db-cluster \
  --event-categories failure failover maintenance
:
CIS_COMMANDS

setting 9.8 all review 'Ensure Neptune Database is not Publicly accessible (Manual)' 'CIS marks it as Manual; a command was rejoined from several lines; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
aws neptune modify-db-instance \
  --db-instance-identifier <instance-identifier> \
  --no-publicly-accessible \
  --apply-immediately

aws neptune describe-db-instances \
  --db-instance-identifier <instance-identifier> \
  --query "DBInstances[0].{DBInstanceIdentifier:DBInstanceIdentifier,PubliclyAccessible:PubliclyAccessible}"
:
CIS_COMMANDS

setting 9.9 all review 'Ensure Neptune Database has automatic backups enabled (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
aws neptune modify-db-cluster \
  --db-cluster-identifier <cluster-identifier> \
  --backup-retention-period 7 \
  --preferred-backup-window "03:00-04:00" \
  --apply-immediately
:
CIS_COMMANDS

setting 9.10 all review 'Ensure Database has delete protection enabled (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
aws neptune modify-db-cluster \
  --db-cluster-identifier <cluster-identifier> \
  --deletion-protection \
  --apply-immediately
:
CIS_COMMANDS

setting 10.1 all review 'Ensure Data Ingestion is Secure (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
aws iam create-policy \
  --policy-name <policy-name> \
  --policy-document file://<write-only-policy>.json
aws iam attach-role-policy \
  --role-name <producer-role> \
  --policy-arn <policy-arn>
:
CIS_COMMANDS

setting 10.2 all review 'Ensure Data at Rest is Encrypted (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
aws timestream-write update-database \
  --database-name <database> \
  --kms-key-id <kms-key-id>
:
CIS_COMMANDS

setting 10.3 all review 'Ensure Encryption in Transit is Configured (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
aws ec2 create-vpc-endpoint \
  --vpc-id <vpc-id> \
  --vpc-endpoint-type Interface \
  --service-name com.amazonaws.<region>.timestream.query-<cell> \
  --subnet-ids
:
CIS_COMMANDS

setting 10.4 all review 'Ensure Access Control and Authentication is Enabled (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in; it removes or turns off something in your account' <<'CIS_COMMANDS'
set -e
aws iam create-policy \
  --policy-name <policy-name> \
  --policy-document file://<policy>.json
aws iam attach-role-policy \
  --role-name <role-name> \
  --policy-arn <policy-arn>

aws iam detach-role-policy \
  --role-name <role-name> \
  --policy-arn <broad-policy-arn>
:
CIS_COMMANDS

setting 10.5 all review 'Ensure Fine-Grained Access Control is Enabled (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
aws iam create-policy \
  --policy-name <reader-policy> \
  --policy-document file://<table-read-policy>.json
aws iam attach-role-policy \
  --role-name <reader-role> \
  --policy-arn <policy-arn>
:
CIS_COMMANDS

setting 10.6 all review 'Ensure Audit Logging is Enabled (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in; the next step depends on what the command shows' <<'CIS_COMMANDS'
set -e
aws cloudtrail create-trail \
  --name <trail-name> \
  --s3-bucket-name <log-bucket> \
  --is-multi-region-trail \
  --enable-log-file-validation
aws cloudtrail start-logging \
  --name <trail-name>
:
CIS_COMMANDS

setting 10.8 all review 'Ensure Monitoring and Alerting is Enabled (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in; it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
aws sns create-topic \
  --name <topic-name>
aws sns subscribe \
  --topic-arn <topic-arn> \
  --protocol email \
  --notification-endpoint <address>

aws cloudwatch put-metric-alarm \
  --alarm-name <alarm-name> \
  --namespace AWS/Timestream \
  --metric-name SystemErrors \
  --dimensions Name=Operation,Value=<operation> \
  --statistic Sum \
  --period 300 \
  --evaluation-periods 3 \
  --threshold <value> \
  --comparison-operator GreaterThanThreshold \
  --alarm-actions <topic-arn>
:
CIS_COMMANDS

setting 10.9 all review 'Ensure to Review and Update the Security Configuration (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
aws timestream-write list-databases \
  --query "Databases[].DatabaseName"

aws configservice start-configuration-recorder \
  --configuration-recorder-name <recorder-name>
aws securityhub enable-security-hub \
  --enable-default-standards
:
CIS_COMMANDS

setting 10.10 all review 'Ensure Database has automated Backups enabled (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
aws backup create-backup-plan --backup-plan '{
  "BackupPlanName": "<BackupPlanName>",
  "Rules": [
    {
      "RuleName": "Scheduled-OnDemand-Snapshots",
      "TargetBackupVaultName": "Default",
      "ScheduleExpression": "cron(0 3 ? * SUN *)",
      "StartWindowMinutes": 120,
      "CompletionWindowMinutes": 360,
      "Lifecycle": { "DeleteAfterDays": 90 },
      "RecoveryPointTags": { "BackupType": "OnDemand" }
    }
  ]
}'

aws backup create-backup-selection
--backup-plan-id <BackupPlanId>
 --backup-selection '{ "SelectionName": "timestream-tables", "IamRoleArn":
:
CIS_COMMANDS

setting 11.1 all review 'Ensure to Implement Identity and Access Management (IAM) (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in; it removes or turns off something in your account' <<'CIS_COMMANDS'
set -e
aws qldb update-ledger-permissions-mode \
  --name <ledger-name> \
  --permissions-mode STANDARD

aws iam create-policy \
  --policy-name <policy-name> \
  --policy-document file://<policy>.json
aws iam attach-role-policy \
  --role-name <role-name> \
  --policy-arn <policy-arn>

aws iam detach-role-policy \
  --role-name <role-name> \
  --policy-arn <broad-policy-arn>
:
CIS_COMMANDS

setting 11.2 all review 'Ensure Network Access is Secure (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
aws ec2 create-vpc-endpoint \
  --vpc-id <vpc-id> \
  --vpc-endpoint-type Interface \
  --service-name com.amazonaws.<region>.qldb.session \
  --subnet-ids <subnet-a> <subnet-b> \
  --security-group-ids <endpoint-sg-id>
:
CIS_COMMANDS

setting 11.3 all review 'Ensure Data at Rest is Encrypted (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
aws qldb update-ledger \
  --name <ledger-name> \
  --kms-key <kms-key-arn>
:
CIS_COMMANDS

setting 11.6 all review 'Ensure Monitoring and Logging is Enabled (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in; it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
aws cloudtrail create-trail \
  --name <trail-name> \
  --s3-bucket-name <log-bucket> \
  --is-multi-region-trail \
  --enable-log-file-validation
aws cloudtrail start-logging \
  --name <trail-name>

aws sns create-topic \
  --name <topic-name>
aws sns subscribe \
  --topic-arn <topic-arn> \
  --protocol email \
  --notification-endpoint <address>

aws cloudwatch put-metric-alarm \
  --alarm-name <alarm-name> \
  --namespace AWS/QLDB \
  --metric-name OccConflictExceptions \
  --dimensions Name=LedgerName,Value=<ledger-name> \
  --statistic Sum \
  --period 300 \
  --evaluation-periods 3 \
  --threshold <value> \
  --comparison-operator GreaterThanThreshold \
  --alarm-actions <topic-arn>
:
CIS_COMMANDS

setting 11.7 all review 'Ensure to Enable Backup and Recovery (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
aws qldb export-journal-to-s3 \
  --name <ledger-name> \
  --inclusive-start-time <start> \
  --exclusive-end-time <end> \
  --role-arn <export-role-arn> \
  --s3-export-configuration file://<s3-export-config>.json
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
