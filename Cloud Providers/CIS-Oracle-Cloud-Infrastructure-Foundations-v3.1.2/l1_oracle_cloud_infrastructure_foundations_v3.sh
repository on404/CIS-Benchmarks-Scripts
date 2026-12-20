#!/usr/bin/env bash
# CIS Oracle Cloud Infrastructure Foundations Benchmark v3.1.2 - Level 1
# Made by cis_repo_builder.py from the commands in the benchmark.
#
#   ./l1_oracle_cloud_infrastructure_foundations_v3.sh                          list the settings, change nothing
#   ./l1_oracle_cloud_infrastructure_foundations_v3.sh --show                   list them with their commands
#   ./l1_oracle_cloud_infrastructure_foundations_v3.sh --apply             run every "ready" setting
#   ./l1_oracle_cloud_infrastructure_foundations_v3.sh --apply --only ID   run one setting, also a "review" one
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
        echo "This script is for Oracle Cloud Infrastructure Foundations, but this computer runs $system $id $version."
        echo "Use the right script, or --force to run it anyway."
        exit 1
    fi
    LOG="$PWD/l1_oracle_cloud_infrastructure_foundations_v3-$(date +%Y%m%d-%H%M%S).log"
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

TOTAL=33; seen=0; LIVE=0; CLEAR=""; COLS=80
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

setting 1.1 all review 'Ensure service level admins are created to manage resources of particular service (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
oci iam policy create [OPTIONS]
:
CIS_COMMANDS

setting 1.2 all review 'Ensure permissions on all resources are given only to the tenancy administrator group (Automated)' 'part of it is file content or output, not a command; it has a placeholder to fill in; it removes or turns off something in your account' <<'CIS_COMMANDS'
set -e
oci iam policy delete --policy-id <policy-ocid>

oci iam policy update --policy-id <policy-ocid> --statements <json-array-of-
statements>
:
CIS_COMMANDS

setting 1.8 all review 'Ensure user API keys rotate within 90 days (Automated)' 'a command was rejoined from several lines; it has a placeholder to fill in; it removes or turns off something in your account' <<'CIS_COMMANDS'
set -e
oci iam user api-key delete --user-id _<user_ocid>_ --fingerprint <fingerprint_of_the_key_to_be_deleted>
:
CIS_COMMANDS

setting 1.12 all review 'Ensure API keys are not created for tenancy administrator users (Automated)' 'it also needs file content or a setting that is not a command; it has a placeholder to fill in; it removes or turns off something in your account' <<'CIS_COMMANDS'
set -e
oci iam user api-key list --user-id <user_id>

oci iam user api-key delete --user-id <user_id> --fingerprint <api_key_fingerprint>
:
CIS_COMMANDS

setting 1.16 all review 'Ensure OCI IAM credentials unused for 45 days or more are disabled (Automated)' 'part of it is file content or output, not a command; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
oci identity-domains user patch --from-json file://file.json --endpoint <identity-
domain-endpoint>
:
CIS_COMMANDS

setting 1.17 all review 'Ensure there is only one active API Key for any single OCI IAM user (Automated)' 'it has a placeholder to fill in; it removes or turns off something in your account' <<'CIS_COMMANDS'
set -e
oci identity-domains api-key delete –api-key-id <id> --endpoint <domain-endpoint>
:
CIS_COMMANDS

setting 2.1 all review 'Ensure no security lists allow ingress from 0.0.0.0/0 to port 22 (Automated)' 'a command was rejoined from several lines; it has a placeholder to fill in; a file has to be edited; the next step depends on what the command shows; it removes or turns off something in your account' <<'CIS_COMMANDS'
set -e
oci network security-list get --security-list-id <security list id>

oci network security-list update --security-list-id <security-list-id> --ingress-security-rules '<ingress security rules JSON>'

oci network security-list delete --security-list-id <security list id>
:
CIS_COMMANDS

setting 2.2 all review 'Ensure no security lists allow ingress from 0.0.0.0/0 to port 3389 (Automated)' 'a command was rejoined from several lines; it has a placeholder to fill in; a file has to be edited; the next step depends on what the command shows; it removes or turns off something in your account' <<'CIS_COMMANDS'
set -e
oci network security-list get --security-list-id <security list id>

oci network security-list update --security-list-id <security-list-id> --ingress-security-rules '<ingress security rules JSON>'

oci network security-list delete --security-list-id <security list id>
:
CIS_COMMANDS

setting 2.3 all review 'Ensure no network security groups allow ingress from 0.0.0.0/0 to port 22 (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in; it removes or turns off something in your account' <<'CIS_COMMANDS'
set -e
oci network nsg rules remove --nsg-id=<NSGID from audit output>

oci network nsg rules update --nsg-id=<NSGID from audit output> --security-rules='[<updated security-rules JSON (without isValid and TimrCreated fields)>]' eg:
 oci network nsg rules update --nsg-id=ocid1.networksecuritygroup.oc1.iad.xxxxxxxxxxxxxxxxxxxxxx --security-
rules='[{ "description": null, "destination": null, "destination-type": null, "direction": "INGRESS", "icmp-options": null, "id": "709001", "is-stateless": null, "protocol": "6", "source": "140.238.154.0/24", "source-type": "CIDR_BLOCK", "tcp-options": { "destination-port-range": { "max": 22, "min": 22 }, "source-port-range": null }, "udp-options": null }]'
:
CIS_COMMANDS

setting 2.4 all review 'Ensure no network security groups allow ingress from 0.0.0.0/0 to port 3389 (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in; it removes or turns off something in your account' <<'CIS_COMMANDS'
set -e
oci network nsg rules remove --nsg-id=<NSGID from audit output>

oci network nsg rules update --nsg-id=<NSGID from audit output>  --security-rules=<updated security-rules JSON (without the isValid or TimeCreated fields)>
eg:
 oci network nsg rules update --nsg-id=ocid1.networksecuritygroup.oc1.iad.xxxxxxxxxxxxxxxxxxxxxx --security-
rules='[{ "description": null, "destination": null, "destination-type": null, "direction": "INGRESS", "icmp-options": null, "id": "709001", "is-stateless": null, "protocol": "6", "source": "140.238.154.0/24", "source-type": "CIDR_BLOCK", "tcp-options": { "destination-port-range": { "max": 3389, "min": 3389 }, "source-port-range": null }, "udp-options": null }]'
:
CIS_COMMANDS

setting 2.6 all review 'Ensure Oracle Integration Cloud (OIC) access is restricted to allowed sources. (Manual)' 'CIS marks it as Manual; a command was rejoined from several lines; it also needs file content or a setting that is not a command; a file has to be edited; the next step depends on what the command shows' <<'CIS_COMMANDS'
set -e
oci integration integration-instance change-network-endpoint --generate-param-json-input
:
CIS_COMMANDS

setting 2.7 all review 'Ensure Oracle Analytics Cloud (OAC) access is restricted to allowed sources or deployed within a Virtual Cloud Network. (Manual)' 'CIS marks it as Manual; a command was rejoined from several lines; it has a placeholder to fill in; a file has to be edited; the next step depends on what the command shows' <<'CIS_COMMANDS'
set -e
oci analytics analytics-instance change-network-endpoint --generate-full-command-json-input

oci integration analytics-instance change-network-endpoint --from-json '<network endpoints JSON>'
:
CIS_COMMANDS

setting 2.8 all review 'Ensure Oracle Autonomous Shared Databases (ADB) access is restricted to allowed sources or deployed within a Virtual Cloud Network (Manual)' 'CIS marks it as Manual; a command was rejoined from several lines; it has a placeholder to fill in; a file has to be edited; the next step depends on what the command shows' <<'CIS_COMMANDS'
set -e
oci db autonomous-database update --generate-full-command-json-input

oci db autonomous-database update –-autonomous-database-id <ABD-S OCID> --from-json '<network endpoints JSON>'
:
CIS_COMMANDS

setting 3.1 all review 'Ensure Compute Instance Legacy Metadata service endpoint is disabled (Automated)' 'a command was rejoined from several lines; it has a placeholder to fill in; a file has to be edited' <<'CIS_COMMANDS'
set -e
oci compute instance update --instance-id [instance-ocid] --instance-options '{"areLegacyImdsEndpointsDisabled" :"true"}'
:
CIS_COMMANDS

setting 4.1 all review 'Ensure default tags are used on resources (Automated)' 'a command was rejoined from several lines; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
oci iam tag-namespace create --compartment-id=<tenancy_ocid> --name=<name> --description=<description> --query data.{"\"Tag Namespace OCID\":id"} --output table

oci iam tag create --tag-namespace-id=<tag_namespace_ocid> --name=<tag_key_name> --description=<description> --query data.{"\"Tag Key Definition OCID\":id"} --output table

oci iam tag-default create --compartment-id=<tenancy_ocid> --tag-definition-id=<tag_key_definition_id> --value="\${iam.principal.name}"
:
CIS_COMMANDS

setting 4.2 all review 'Create at least one notification topic and subscription to receive monitoring alerts (Automated)' 'a command was rejoined from several lines; part of it is file content or output, not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
oci ons topic create --name <topic name> --description <topic description> --compartment-id <compartment OCID>

oci ons subscription create --compartment-id <compartment OCID> --topic-id <topic
OCID> --protocol <protocol> --subscription-endpoint <subscription endpoint>
:
CIS_COMMANDS

setting 4.3 all review 'Ensure a notification is configured for Identity Provider changes (Automated)' 'a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
oci ons topic list --compartment-id <compartment-ocid> --all --query "data [?name=='<topic-name>']".{"name:name,topic_id:\"topic-id\""} --output table

oci events rule create --from-json file://event_rule.json
:
CIS_COMMANDS

setting 4.4 all review 'Ensure a notification is configured for IdP group mapping changes (Automated)' 'a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
oci ons topic list --compartment-id <compartment-ocid> --all --query "data [?name=='<topic-name>']".{"name:name,topic_id:\"topic-id\""} --output table

oci events rule create --from-json file://event_rule.json
:
CIS_COMMANDS

setting 4.5 all review 'Ensure a notification is configured for IAM group changes (Automated)' 'a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
oci ons topic list --compartment-id <compartment-ocid> --all --query "data [?name=='<topic-name>']".{"name:name,topic_id:\"topic-id\""} --output table

oci events rule create --from-json file://event_rule.json
:
CIS_COMMANDS

setting 4.6 all review 'Ensure a notification is configured for IAM policy changes (Automated)' 'a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
oci ons topic list --compartment-id <compartment-ocid> --all --query "data [?name=='<topic-name>']".{"name:name,topic_id:\"topic-id\""} --output table

oci events rule create --from-json file://event_rule.json
:
CIS_COMMANDS

setting 4.7 all review 'Ensure a notification is configured for user changes (Automated)' 'a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
oci ons topic list --compartment-id <compartment-ocid> --all --query "data [?name=='<topic-name>']".{"name:name,topic_id:\"topic-id\""} --output table

oci events rule create --from-json file://event_rule.json
:
CIS_COMMANDS

setting 4.8 all review 'Ensure a notification is configured for VCN changes (Automated)' 'a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
oci ons topic list --compartment-id <compartment-ocid> --all --query "data [?name=='<topic-name>']".{"name:name,topic_id:\"topic-id\""} --output table

oci events rule create --from-json file://event_rule.json
:
CIS_COMMANDS

setting 4.9 all review 'Ensure a notification is configured for changes to route tables (Automated)' 'a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
oci ons topic list --compartment-id <compartment-ocid> --all --query "data [?name=='<topic-name>']".{"name:name,topic_id:\"topic-id\""} --output table

oci events rule create --from-json file://event_rule.json
:
CIS_COMMANDS

setting 4.10 all review 'Ensure a notification is configured for security list changes (Automated)' 'a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
oci ons topic list --compartment-id <compartment-ocid> --all --query "data [?name=='<topic-name>']".{"name:name,topic_id:\"topic-id\""} --output table

oci events rule create --from-json file://event_rule.json
:
CIS_COMMANDS

setting 4.11 all review 'Ensure a notification is configured for network security group changes (Automated)' 'a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
oci ons topic list --compartment-id <compartment-ocid> --all --query "data [?name=='<topic-name>']".{"name:name,topic_id:\"topic-id\""} --output table

oci events rule create --from-json file://event_rule.json
:
CIS_COMMANDS

setting 4.12 all review 'Ensure a notification is configured for changes to network gateways (Automated)' 'a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
oci ons topic list --compartment-id <compartment-ocid> --all --query "data [?name=='<topic_name>']".{"name:name,topic_id:\"topic-id\""} --output table

oci events rule create --from-json file://event_rule.json
:
CIS_COMMANDS

setting 4.14 all review 'Ensure Cloud Guard is enabled in the root compartment of the tenancy (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
oci iam policy create --compartment-id '<tenancy-id>' --name 'CloudGuardPolicies' --description 'Cloud Guard Access Policy' --statements '[
    "allow service cloudguard to read vaults in tenancy",
    "allow service cloudguard to read keys in tenancy",
    "allow service cloudguard to read compartments in tenancy",
    "allow service cloudguard to read tenancies in tenancy",
    "allow service cloudguard to read audit-events in tenancy",
    "allow service cloudguard to read compute-management-family in tenancy",
    "allow service cloudguard to read instance-family in tenancy",
    "allow service cloudguard to read virtual-network-family in tenancy",
    "allow service cloudguard to read volume-family in tenancy",
    "allow service cloudguard to read database-family in tenancy",
    "allow service cloudguard to read object-family in tenancy",
    "allow service cloudguard to read load-balancers in tenancy",
    "allow service cloudguard to read users in tenancy",
    "allow service cloudguard to read groups in tenancy",
    "allow service cloudguard to read policies in tenancy",
    "allow service cloudguard to read dynamic-groups in tenancy",
    "allow service cloudguard to read authentication-policies in tenancy"
    ]'

oci cloud-guard configuration update --reporting-region '<region-name>' --compartment-id '<tenancy-id>' --status 'ENABLED'
:
CIS_COMMANDS

setting 4.15 all review 'Ensure a notification is configured for Oracle Cloud Guard problems detected (Automated)' 'a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
oci ons topic list --compartment-id=<compartment OCID> --all --query "data [?name=='<topic_name>']".{"name:name,topic_id:\"topic-id\""} --output table

oci events rule create --from-json file://event_rule.json
:
CIS_COMMANDS

setting 4.16 all review 'Ensure customer created Customer Managed Key (CMK) is rotated at least annually (Automated)' 'part of it is file content or output, not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
oci kms management key rotate --key-id <key-ocid> --endpoint <management-endpoint-
url>
:
CIS_COMMANDS

setting 4.18 all review 'Ensure a notification is configured for Local OCI User Authentication (Automated)' 'a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
oci ons topic list --compartment-id <tenacy-ocid> --all --query "data [?name=='<topic-name>']".{"name:name,topic_id:\"topic-id\""} --output table

oci events rule create --from-json file://event_rule.json
:
CIS_COMMANDS

setting 5.1.1 all review 'Ensure no Object Storage buckets are publicly visible. (Automated)' 'a command was rejoined from several lines; it has a placeholder to fill in; a file has to be edited' <<'CIS_COMMANDS'
set -e
oci os bucket update --bucket-name <bucket-name> --public-access-type NoPublicAccess
:
CIS_COMMANDS

setting 6.1 all review 'Create at least one compartment in your tenancy to store cloud resources (Automated)' 'part of it is file content or output, not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
oci iam compartment create --compartment-id '<tenancy-id>' --name '<compartment-
name>' --description '<compartment description>'
:
CIS_COMMANDS

setting 6.2 all review 'Ensure no resources are created in the root compartment (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
oci os bucket update --bucket-name <bucket-name> --compartment-id <not root
compartment-id>

oci <service-command> <resource-command> change-compartment --<item-id> <item-id> --compartment-id <not root compartment-id>
i. Example for an Autonomous Database:
oci db autonomous-database change-compartment --autonomous-database-id <autonmous-
database-id> --compartment-id <not root compartment-id>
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
