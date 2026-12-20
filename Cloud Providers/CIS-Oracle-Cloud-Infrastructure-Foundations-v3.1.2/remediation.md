# Remediation steps - CIS Oracle Cloud Infrastructure Foundations Benchmark v3.1.2

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 Ensure service level admins are created to manage resources of particular service (Manual)

Level: L1

Refer to the policy syntax document and create new policies if the audit results indicate
that the required policies are missing. This can be done via OCI console or OCI
CLI/SDK or API.
Creating a new policy:
From CLI:

```text
oci iam policy create [OPTIONS]
```

Creates a new policy in the specified compartment (either the tenancy or another of
your compartments). If you're new to policies, see Getting Started with Policies
You must specify a name for the policy, which must be unique across all policies in your
tenancy and cannot be changed.
You must also specify a description for the policy (although it can be an empty string). It
does not have to be unique, and you can change it anytime with UpdatePolicy.
You must specify one or more policy statements in the statements array. For
information about writing policies, see How Policies Work and Common Policies.

## 1.2 Ensure permissions on all resources are given only to the tenancy administrator group (Automated)

Level: L1

From Console:
1. Login to OCI console.
2. Go to Identity -\> Policies, In the compartment dropdown, choose the root
compartment. Open each policy to view the policy statements.
3. Remove any policy statement that allows any group other than
Administrators or any service access to manage all resources in the tenancy.
From CLI:
The policies can also be updated via OCI CLI, SDK and API, with an example of the CLI
commands below:
• Delete a policy via the CLI:

```text
oci iam policy delete --policy-id <policy-ocid>
```

• Update a policy via the CLI:

```text
oci iam policy update --policy-id <policy-ocid> --statements <json-array-of-
statements>
```

Note: You should generally not delete the policy that allows the Administrators
group the ability to manage all resources in the tenancy.

## 1.3 Ensure IAM administrators cannot update tenancy Administrators group (Automated)

Level: L1

From Console:
1. Login to OCI Console.
2. Select Identity from Services Menu.
3. Select Policies from Identity Menu.
4. Click on an individual policy under the Name heading.
5. Ensure Policy statements look like this -

```text
Allow group IAMAdmins to use users in tenancy where target.group.name != 'Administrators'
Allow group IAMAdmins to use groups in tenancy where target.group.name != 'Administrators'
```

## 1.4 Ensure IAM password policy requires minimum length of 14 or greater (Automated)

Level: L1

1. Go to Identity Domains: https://cloud.oracle.com/identity/domains/
2. Select the Compartment the Domain to remediate is in
3. Click on the Domain to remediate
4. Click on Settings
5. Click on Password policy to remediate
6. Click Edit password rules
7. Update the Password length (minimum) setting to 14 or greater
8. Under The Passwords must meet the following character
requirements section, update the number given in Special (minimum)
setting to 1 or greater
or
Under The Passwords must meet the following character requirements
section, update the number given in Numeric (minimum) setting to 1 or greater 7.
Click Save changes

## 1.5 Ensure IAM password policy expires passwords within 365 days (Manual)

Level: L1

1. Go to Identity Domains: https://cloud.oracle.com/identity/domains/
2. Select the Compartment the Domain to remediate is in
3. Click on the Domain to remediate
4. Click on Settings
5. Click on Password policy to remediate
6. Click Edit password rules
7. Change Expires after (days) to 365

## 1.6 Ensure IAM password policy prevents password reuse (Manual)

Level: L1

1. Go to Identity Domains: https://cloud.oracle.com/identity/domains/
2. Select the Compartment the Domain to remediate is in
3. Click on the Domain to remediate
4. Click on Settings
5. Click on Password policy to remediate
6. Click Edit password rules
7. Update the number of remembered passwords in Previous passwords
remembered setting to 24 or greater.

## 1.7 Ensure MFA is enabled for all users with a console password (Automated)

Level: L1

Each user must enable MFA for themselves using a device they will have access to
every time they sign in. An administrator cannot enable MFA for another user but can
enforce MFA by identifying the list of non-complaint users, notifying them or disabling
access by resetting the password for non-complaint accounts.
Disabling access from Console:
1. Go to https://cloud.oracle.com/identity/.
2. Select Domains from Identity menu.
3. Select the domain
4. Click Security
5. Click Sign-on polices then the "Default Sign-on Policy"
6. Under the sign-on rules header, click the three dots on the rule with the highest
priority.
7. Select Edit sign-on rule
8. Make a change to ensure that allow access is selected and prompt for an
additional factor is enabled

## 1.8 Ensure user API keys rotate within 90 days (Automated)

Level: L1

From Console:
1. Login to OCI Console.
2. Select Identity & Security from the Services menu.
3. Select Domains from the Identity menu.
4. For each domain listed, click on the name and select Users.
5. Click on an individual user under the Name heading.
6. Click on API Keys in the lower left-hand corner of the page.
7. Delete any API Keys that are older than 90 days under the Created column of
the API Key table.
From CLI:

```text
oci iam user api-key delete --user-id _<user_ocid>_ --fingerprint <fingerprint_of_the_key_to_be_deleted>
```

## 1.9 Ensure user customer secret keys rotate every 90 days (Automated)

Level: L1

From Console:
1. Login to OCI Console.
2. Select Identity & Security from the Services menu.
3. Select Domains from the Identity menu.
4. For each domain listed, click on the name and select Users.
5. Click on an individual user under the Username heading.
6. Click on Customer Secret Keys in the lower left-hand corner of the page.
7. Delete any Access Keys with a date older than 90 days under the Created
column of the Customer Secret Keys.

## 1.10 Ensure user auth tokens rotate within 90 days or less (Automated)

Level: L1

From Console:
1. Login to OCI Console.
2. Select Identity & Security from the Services menu.
3. Select Domains from the Identity menu.
4. For each domain listed, click on the name and select Users.
5. Click on an individual user under the Username heading.
6. Click on Auth Tokens in the lower left-hand corner of the page.
7. Delete any auth token with a date older than 90 days under the Created column
of the Customer Secret Keys.

## 1.11 Ensure user IAM Database Passwords rotate within 90 days (Manual)

Level: L1

OCI IAM with Identity Domains
From Console:
1. Login to OCI Console.
2. Select Identity & Security from the Services menu.
3. Select Domains from the Identity menu.
4. For each domain listed, click on the name and select Users.
5. Click on an individual user under the Username heading.
6. Click on IAM Database Passwords in the lower left-hand corner of the page.
7. Delete any Database Passwords with a date older than 90 days under the
Created column of the Database Passwords.

## 1.12 Ensure API keys are not created for tenancy administrator users (Automated)

Level: L1

From Console:
1. Login to OCI console.
2. Select Identity from Services menu.
3. Select Users from Identity menu, or select Domains, select a domain, and
select Users.
4. Select the username of a tenancy administrator user with an API key.
5. Select API Keys from the menu in the lower left-hand corner.
6. Delete any associated keys from the API Keys table.
7. Repeat steps 3-6 for all tenancy administrator users with an API key.
From CLI:
1. For each tenancy administrator user with an API key, execute the following
command to retrieve API key details:

```text
oci iam user api-key list --user-id <user_id>
```

2. For each API key, execute the following command to delete the key:

```text
oci iam user api-key delete --user-id <user_id> --fingerprint <api_key_fingerprint>
```

3. The following message will be displayed:

```text
Are you sure you want to delete this resource? [y/N]:
```

4. Type 'y' and press 'Enter'.

## 1.13 Ensure all OCI IAM local user accounts have a valid and current email address (Manual)

Level: L1

From Console:
1. Login to OCI Console.
2. Select Identity & Security from the Services menu.
3. Select Domains from the Identity menu.
4. For each domain listed, click on the name and select Users.
5. Click on each non-complaint user.
6. Click on Edit User.
7. Enter a valid and current email address in the Email and Recovery Email text
boxes.
8. Click Save Changes

## 1.14 Ensure Instance Principal authentication is used for OCI instances, OCI Cloud Databases and OCI Functions to access OCI resources. (Manual)

Level: L1

From Console (Dynamic Groups):
1. Go to https://cloud.oracle.com/identity/domains/
2. Select a Compartment
3. Click on the Domain
4. Click on Dynamic groups
5. Click Create Dynamic Group.
6. Enter a Name
7. Enter a Description
8. Enter Matching Rules to that includes the instances accessing your OCI
resources.
9. Click Create.

## 1.15 Ensure storage service-level admins cannot delete resources they manage. (Manual)

Level: L2

From Console:
1. Login to OCI console.
2. Go to Identity -\> Policies, In the compartment dropdown, choose the
compartment. Open each policy to view the policy statements.
3. Add the appropriate where condition to any policy statement that allows the
storage service-level to manage the storage service.

## 1.16 Ensure OCI IAM credentials unused for 45 days or more are disabled (Automated)

Level: L1

From Console:
1. Login to OCI Console.
2. Select Identity & Security from the Services menu.
3. Select Domains from the Identity menu.
4. For each domain listed, click on the name and select Users.
5. Click on an individual user under the Username heading.
6. Click More action
7. Select Deactivate
From CLI:
1. Create a input.json:

```text
{
    "operations": [
      { "op": "replace", "path": "active","value": false}
    ],
    "schemas": ["urn:ietf:params:scim:api:messages:2.0:PatchOp"],
    "userId": "<user-ocid>"
  }
```

2. Execute the below:

```text
oci identity-domains user patch --from-json file://file.json --endpoint <identity-
domain-endpoint>
```

## 1.17 Ensure there is only one active API Key for any single OCI IAM user (Automated)

Level: L1

From Console:
1. Login to OCI Console.
2. Select Identity & Security from the Services menu.
3. Select Domains from the Identity menu.
4. For each domain listed, click on the name and select Users.
5. Click on an individual user under the Name heading.
6. Click on API Keys in the lower left-hand corner of the page.
7. Delete one of the API Keys
From CLI:
1. Follow the audit procedure above.
2. For API Key ID to be removed execute the following command:

```text
oci identity-domains api-key delete –api-key-id <id> --endpoint <domain-endpoint>
```

## 2.1 Ensure no security lists allow ingress from 0.0.0.0/0 to port 22 (Automated)

Level: L1

From Console:
1. Follow the audit procedure above.
2. For each security list in the returned results, click the security list name
3. Either edit the ingress rule to be more restrictive, delete the ingress rule
or click on the VCN and terminate the security list as appropriate.
From CLI:
1. Follow the audit procedure.
2. For each of the security lists identified, execute the following command:

```text
oci network security-list get --security-list-id <security list id>
```

3. Then either:
• Update the security list by copying the ingress-security-rules
element from the JSON returned by the above command, edit it appropriately
and use it in the following command:

```text
oci network security-list update --security-list-id <security-list-id> --ingress-security-rules '<ingress security rules JSON>'
```

or
• Delete the security list with the following command:

```text
oci network security-list delete --security-list-id <security list id>
```

## 2.2 Ensure no security lists allow ingress from 0.0.0.0/0 to port 3389 (Automated)

Level: L1

From Console:
1. Follow the audit procedure above.
2. For each security list in the returned results, click the security list name
3. Either edit the ingress rule to be more restrictive, delete the ingress rule
or click on the VCN and terminate the security list as appropriate.
From CLI:
1. Follow the audit procedure.
2. For each of the security lists identified, execute the following command:

```text
oci network security-list get --security-list-id <security list id>
```

3. Then either:
• Update the security list by copying the ingress-security-rules
element from the JSON returned by the above command, edit it appropriately,
and use it in the following command

```text
oci network security-list update --security-list-id <security-list-id> --ingress-security-rules '<ingress security rules JSON>'
```

or
• Delete the security list with the following command:

```text
oci network security-list delete --security-list-id <security list id>
```

## 2.3 Ensure no network security groups allow ingress from 0.0.0.0/0 to port 22 (Automated)

Level: L1

From Console:
1. Login into the OCI Console.
2. Click the search bar at the top of the screen.
3. Type Advanced Resource Query and hit enter.
4. Click the Advanced Resource Query button in the upper right corner of the
screen.
5. Enter the following query in the query box:
query networksecuritygroup resources where lifeCycleState = 'AVAILABLE'
6. For each of the network security groups in the returned results, click the name
and inspect each of the security rules.
7. Remove all security rules with direction: Ingress, Source: 0.0.0.0/0, and
Destination Port Range: 22.
From CLI:
Issue the following command and identify the security rule to remove.

```text
 for region in `oci iam region list | jq -r '.data[] | .name'`;
   do
       for compid in `oci iam compartment list 2>/dev/null | jq -r '.data[]
| .id'`;
         do
            for nsgid in `oci network nsg list --compartment-id $compid --region $region --all 2>/dev/null | jq -r '.data[] | .id'`
              do
                   output=`oci network nsg rules list --nsg-id=$nsgid --all
2>/dev/null | jq -r '.data[] | select(.source == "0.0.0.0/0" and .direction == "INGRESS" and ((."tcp-options"."destination-port-range".max >=  22 and ."tcp-options"."destination-port-range".min <= 22) or ."tcp-options"."destination-port-range" == null))'`
                   if [ ! -z "$output" ]; then echo "NSGID=", $nsgid, "Security Rules=", $output; fi
              done
        done
   done
```

• Remove the security rules

```text
oci network nsg rules remove --nsg-id=<NSGID from audit output>
```

or
• Update the security rules

```text
oci network nsg rules update --nsg-id=<NSGID from audit output> --security-rules='[<updated security-rules JSON (without isValid and TimrCreated fields)>]' eg:
 oci network nsg rules update --nsg-id=ocid1.networksecuritygroup.oc1.iad.xxxxxxxxxxxxxxxxxxxxxx --security-
rules='[{ "description": null, "destination": null, "destination-type": null, "direction": "INGRESS", "icmp-options": null, "id": "709001", "is-stateless": null, "protocol": "6", "source": "140.238.154.0/24", "source-type": "CIDR_BLOCK", "tcp-options": { "destination-port-range": { "max": 22, "min": 22 }, "source-port-range": null }, "udp-options": null }]'
```

## 2.4 Ensure no network security groups allow ingress from 0.0.0.0/0 to port 3389 (Automated)

Level: L1

From CLI:
Using the details returned from the audit procedure either:
• Remove the security rules

```text
oci network nsg rules remove --nsg-id=<NSGID from audit output>
```

or
• Update the security rules

```text
oci network nsg rules update --nsg-id=<NSGID from audit output>  --security-rules=<updated security-rules JSON (without the isValid or TimeCreated fields)>
eg:
 oci network nsg rules update --nsg-id=ocid1.networksecuritygroup.oc1.iad.xxxxxxxxxxxxxxxxxxxxxx --security-
rules='[{ "description": null, "destination": null, "destination-type": null, "direction": "INGRESS", "icmp-options": null, "id": "709001", "is-stateless": null, "protocol": "6", "source": "140.238.154.0/24", "source-type": "CIDR_BLOCK", "tcp-options": { "destination-port-range": { "max": 3389, "min": 3389 }, "source-port-range": null }, "udp-options": null }]'
```

## 2.5 Ensure the default security list of every VCN restricts all traffic except ICMP within VCN (Automated)

Level: L1

From Console:
1. Login into the OCI Console
2. Click on Networking -\> Virtual Cloud Networks from the services
menu
3. For each VCN listed Click on Security Lists
4. Click on Default Security List for \<VCN Name\>
5. Identify the Ingress Rule with 'Source 0.0.0.0/0'
6. Either Edit the Security rule to restrict the source and/or port range or delete the
rule.
7. Identify the Egress Rule with 'Destination 0.0.0.0/0, All Protocols'
8. Either Edit the Security rule to restrict the source and/or port range or delete the
rule.

## 2.6 Ensure Oracle Integration Cloud (OIC) access is restricted to allowed sources. (Manual)

Level: L1

From Console:
1. Follow the audit procedure above.
2. For each OIC instance in the returned results, click the OIC Instance name
3. Click Network Access
4. Either edit the Network Access to be more restrictive
From CLI
1. Follow the audit procedure.
2. Get the json input format using the below command:

```text
oci integration integration-instance change-network-endpoint --generate-param-json-input
```

3.For each of the OIC Instances identified get its details. 4.Update the Network
Access, copy the network-endpoint-details element from the JSON returned by
the above get call, edit it appropriately and use it in the following command

```text
Oci integration integration-instance change-network-endpoint --id <oic-instance-id> --from-json '<network endpoints JSON>'
```

## 2.7 Ensure Oracle Analytics Cloud (OAC) access is restricted to allowed sources or deployed within a Virtual Cloud Network. (Manual)

Level: L1

From Console:
1. Follow the audit procedure above.
2. For each OAC instance in the returned results, click the OAC Instance name
3. Click Edit next to Access Control Rules
4. Click +Another Rule and add rules as required
From CLI:
1. Follow the audit procedure.
2. Get the json input format by executing the below command:

```text
oci analytics analytics-instance change-network-endpoint --generate-full-command-json-input
```

3. For each of the OAC Instances identified get its details.
4. Update the Access Control Rules, copy the network-endpoint-
details element from the JSON returned by the above get call, edit it
appropriately and use it in the following command:

```text
oci integration analytics-instance change-network-endpoint --from-json '<network endpoints JSON>'
```

## 2.8 Ensure Oracle Autonomous Shared Databases (ADB) access is restricted to allowed sources or deployed within a Virtual Cloud Network (Manual)

Level: L1

From Console:
1. Follow the audit procedure above.
2. For each ADB-S database in the returned results, click the ADB-S database
name
3. Click Edit next to Access Control Rules
4. Click +Another Rule and add rules as required
5. Click Save Changes
From CLI:
1. Follow the audit procedure.
2. Get the json input format by executing the following command:

```text
oci db autonomous-database update --generate-full-command-json-input
```

3. For each of the ADB-S Database identified get its details.
4. Update the whitelistIps, copy the WhiteListIPs element from the JSON
returned by the above get call, edit it appropriately and use it in the following
command:

```text
oci db autonomous-database update –-autonomous-database-id <ABD-S OCID> --from-json '<network endpoints JSON>'
```

## 3.1 Ensure Compute Instance Legacy Metadata service endpoint is disabled (Automated)

Level: L1

From Console:
1. Login to the OCI Console
2. Click on the search box at the top of the console and search for compute
instance name.
3. Click on the instance name, In the Instance Details section, next to Instance
Metadata Service, click Edit.
4. For the Instance metadata service, select the Version 2 only option.
5. Click Save Changes.
Note : Disabling IMDSv1 on an incompatible instance may result issues upon launch.
To re-enable IMDSv1, follow these steps:
1. On the Instance Details page in the Console, click Edit next to Instance
Metadata Service.
2. Choose the Version 1 and version 2 option, and save your changes.
From CLI:
Run Below Command,

```text
oci compute instance update --instance-id [instance-ocid] --instance-options '{"areLegacyImdsEndpointsDisabled" :"true"}'
```

This will set Instance Metadata Service to use Version 2 Only.

## 3.2 Ensure Secure Boot is enabled on Compute Instance (Automated)

Level: L2

Note: Secure Boot facility is available on selected VM images and Shapes in OCI. User
have to configure Secured Boot at time of instance creation only.
From Console:
1. Navigate to https://cloud.oracle.com/compute/instances
2. Select the instance from the Audit Procedure
3. Click Terminate.
4. Determine whether or not to permanently delete instance's attached boot volume.
5. Click Terminate instance.
6. Click on Create Instance.
7. Select Image and Shape which supports Shielded Instance configuration. Icon for
Shield in front of Image/Shape row indicates support of Shielded Instance.
8. Click on edit of Security Blade.
9. Turn On Shielded Instance, then Turn on the Secure Boot Toggle.
10. Fill in the rest of the details as per requirements.
11. Click Create.

## 3.3 Ensure In-transit Encryption is enabled on Compute Instance (Automated)

Level: L1

From Console (if available for instance):
1. Navigate to https://cloud.oracle.com/compute/instances
2. Select the instance from the Audit Procedure
3. Click More actions or Actions
4. Click Edit
5. Select Show Advanced Options
6. Enable Use in-transit encryption
7. Click Save changes
From Console (if above option is NOT available for instance):
1. Navigate to https://cloud.oracle.com/compute/instances
2. Select the instance from the Audit Procedure
3. Click Terminate.
4. Determine whether or not to permanently delete instance's attached boot volume.
5. Click Terminate instance.
6. Click on Create Instance.
7. Fill in the details as per requirements.
8. In the Boot volume section ensure Use in-transit encryption is
checked.
9. Fill in the rest of the details as per requirements.
10. Click Create.

## 4.1 Ensure default tags are used on resources (Automated)

Level: L1

From Console:
1. Login to OCI Console.
2. From the navigation menu, select Governance & Administration.
3. Under Tenancy Management, select Tag Namespaces.
4. Under Compartment, select the root compartment.
5. If no tag namespace exists, click Create Tag Namespace, enter a name and
description and click Create Tag Namespace.
6. Click the name of a tag namespace.
7. Click Create Tag Key Definition.
8. Enter a tag key (e.g. CreatedBy) and description, and click Create Tag Key
Definition.
9. From the navigation menu, select Identity & Security.
10. Under Identity, select Compartments.
11. Click the name of the root compartment.
12. Under Resources, select Tag Defaults.
13. Click Create Tag Default.
14. Select a tag namespace, tag key, and enter ${iam.principal.name} as
the tag value.
15. Click Create.
From CLI:
1. Create a Tag Namespace in the Root Compartment

```text
oci iam tag-namespace create --compartment-id=<tenancy_ocid> --name=<name> --description=<description> --query data.{"\"Tag Namespace OCID\":id"} --output table
```

2. Note the Tag Namespace OCID and use it when creating the Tag Key Definition

```text
oci iam tag create --tag-namespace-id=<tag_namespace_ocid> --name=<tag_key_name> --description=<description> --query data.{"\"Tag Key Definition OCID\":id"} --output table
```

3. Note the Tag Key Definition OCID and use it when creating the Tag Default in the
Root compartment

```text
oci iam tag-default create --compartment-id=<tenancy_ocid> --tag-definition-id=<tag_key_definition_id> --value="\${iam.principal.name}"
```

## 4.2 Create at least one notification topic and subscription to receive monitoring alerts (Automated)

Level: L1

From Console:
1. Go to the Notifications Service page: https://console.us-ashburn-
1.oraclecloud.com/notification/topics
2. Select the Compartment that hosts the notifications
3. Click Create Topic
4. Set the name to something relevant
5. Set the description to describe the purpose of the topic
6. Click Create
7. Click the newly created topic
8. Click Create Subscription
9. Choose the correct protocol
10. Complete the correct parameter, for instance email address
11. Click Create
From CLI:
1. Create a topic in a compartment

```text
oci ons topic create --name <topic name> --description <topic description> --compartment-id <compartment OCID>
```

2. Note the OCID of the topic using the topic-id field of the returned JSON and
use it to create a new subscription

```text
oci ons subscription create --compartment-id <compartment OCID> --topic-id <topic
OCID> --protocol <protocol> --subscription-endpoint <subscription endpoint>
```

3. The returned JSON includes the id of the subscription.

## 4.3 Ensure a notification is configured for Identity Provider changes (Automated)

Level: L1

From Console:
1. Go to the Events Service page: https://cloud.oracle.com/events/rules
2. Select the compartment that should host the rule
3. Click Create Rule
4. Provide a Display Name and Description
5. Create a Rule Condition by selecting Identity in the Service Name Drop-down
and selecting Identity Provider – Create, Identity Provider -
Delete and Identity Provider – Update
6. In the Actions section select Notifications as Action Type
7. Select the Compartment that hosts the Topic to be used.
8. Select the Topic to be used
9. Optionally add Tags to the Rule
10. Click Create Rule
From CLI:
1. Find the topic-id of the topic the Event Rule should use for sending
notifications by using the topic name and Compartment OCID

```text
oci ons topic list --compartment-id <compartment-ocid> --all --query "data [?name=='<topic-name>']".{"name:name,topic_id:\"topic-id\""} --output table
```

2. Create a JSON file to be used when creating the Event Rule. Replace topic id,
display name, description and compartment OCID.

```text
{
    "actions":
    {
        "actions": [
        {
            "actionType": "ONS",
            "isEnabled": true,
            "topicId": "<topic-id>"
        }]
    },
    "condition": "{\"eventType\":[\"com.oraclecloud.identitycontrolplane.createidentityprovider\",\"com.oraclecloud.identitycontrolplane.deleteidentityprovider\",\" com.oraclecloud.identitycontrolplane.updateidentityprovider\"],\"data\":{}}",
    "displayName": "<display-name>",
    "description": "<description>",
    "isEnabled": true,
    "compartmentId": "<compartment-ocid>"
}
```

3. Create the actual event rule

```text
oci events rule create --from-json file://event_rule.json
```

4. Note in the JSON returned that it lists the parameters specified in the JSON file
provided and that there is an OCID provided for the Event Rule

## 4.4 Ensure a notification is configured for IdP group mapping changes (Automated)

Level: L1

From Console:
1. Go to the Events Service page: https://cloud.oracle.com/events/rules
2. Select the compartment that should host the rule
3. Click Create Rule
4. Provide a Display Name and Description
5. Create a Rule Condition by selecting Identity in the Service Name Drop-down
and selecting Idp Group Mapping – Create, Idp Group Mapping –
Delete and Idp Group Mapping – Update
6. In the Actions section select Notifications as Action Type
7. Select the Compartment that hosts the Topic to be used.
8. Select the Topic to be used
9. Optionally add Tags to the Rule
10. Click Create Rule
From CLI:
1. Find the topic-id of the topic the Event Rule should use for sending
notifications by using the topic name and Compartment OCID

```text
oci ons topic list --compartment-id <compartment-ocid> --all --query "data [?name=='<topic-name>']".{"name:name,topic_id:\"topic-id\""} --output table
```

2. Create a JSON file to be used when creating the Event Rule. Replace topic id,
display name, description and compartment OCID.

```text
{
    "actions":
    {
        "actions": [
        {
            "actionType": "ONS",
            "isEnabled": true,
            "topicId": "<topic-id>"
        }]
    },
    "condition": "{\"eventType\":[\"com.oraclecloud.identitycontrolplane.addidpgroupmapping\",\"com.oraclecloud.identitycontrolplane.removeidpgroupmapping\",\"com.oraclecloud.identitycontrolplane.updateidpgroupmapping\"],\"data\":{}}",
    "displayName": "<display-name>",
    "description": "<description>",
    "isEnabled": true,
    "compartmentId": "<compartment-ocid>"
}
```

3. Create the actual event rule

```text
oci events rule create --from-json file://event_rule.json
```

4. Note in the JSON returned that it lists the parameters specified in the JSON file
provided and that there is an OCID provided for the Event Rule

## 4.5 Ensure a notification is configured for IAM group changes (Automated)

Level: L1

From Console:
1. Go to the Events Service page: https://cloud.oracle.com/events/rules
2. Select the compartment that should host the rule
3. Click Create Rule
4. Provide a Display Name and Description
5. Create a Rule Condition by selecting Identity in the Service Name Drop-down
and selecting Group – Create, Group – Delete and Group – Update
6. In the Actions section select Notifications as Action Type
7. Select the Compartment that hosts the Topic to be used.
8. Select the Topic to be used
9. Optionally add Tags to the Rule
10. Click Create Rule
From CLI:
1. Find the topic-id of the topic the Event Rule should use for sending
Notifications by using the topic name and Compartment OCID

```text
oci ons topic list --compartment-id <compartment-ocid> --all --query "data [?name=='<topic-name>']".{"name:name,topic_id:\"topic-id\""} --output table
```

2. Create a JSON file to be used when creating the Event Rule. Replace topic id,
display name, description and compartment OCID.

```text
{
    "actions":
    {
        "actions": [
        {
            "actionType": "ONS",
            "isEnabled": true,
            "topicId": "<topic-id>"
        }]
    },
    "condition": "{\"eventType\":[\"com.oraclecloud.identitycontrolplane.creategroup\",\"com.oraclecloud.identitycontrolplane.deletegroup\",\"com.oraclecloud.identitycontrolplane.updategroup\"],\"data\":{}}",
    "displayName": "<display-name>",
    "description": "<description>",
    "isEnabled": true,
    "compartmentId": "<compartment-ocid>"
}
```

3. Create the actual event rule

```text
oci events rule create --from-json file://event_rule.json
```

4. Note in the JSON returned that it lists the parameters specified in the JSON file
provided and that there is an OCID provided for the Event Rule

## 4.6 Ensure a notification is configured for IAM policy changes (Automated)

Level: L1

From Console:
1. Go to the Events Service page: https://cloud.oracle.com/events/rules
2. Select the compartment that should host the rule
3. Click Create Rule
4. Provide a Display Name and Description
5. Create a Rule Condition by selecting Identity in the Service Name Drop-down
and selecting Policy – Change Compartment, Policy – Create,
Policy - Delete and Policy – Update
6. In the Actions section select Notifications as Action Type
7. Select the Compartment that hosts the Topic to be used.
8. Select the Topic to be used
9. Optionally add Tags to the Rule
10. Click Create Rule
From CLI:
1. Find the topic-id of the topic the Event Rule should use for sending
Notifications by using the topic name and Compartment OCID

```text
oci ons topic list --compartment-id <compartment-ocid> --all --query "data [?name=='<topic-name>']".{"name:name,topic_id:\"topic-id\""} --output table
```

2. Create a JSON file to be used when creating the Event Rule. Replace topic id,
display name, description and compartment OCID.

```text
{
    "actions":
    {
        "actions": [
        {
            "actionType": "ONS",
            "isEnabled": true,
            "topicId": "<topic-id>"
        }]
    },
    "condition": "{\"eventType\":[\"com.oraclecloud.identitycontrolplane.createpolicy\",\"com.oraclecloud.identitycontrolplane.deletepolicy\",\"com.oraclecloud.identitycontrolplane.updatepolicy\"],\"data\":{}}",
    "displayName": "<display-name>",
    "description": "<description>",
    "isEnabled": true,
    "compartmentId": "<compartment-ocid>"
}
```

3. Create the actual event rule

```text
oci events rule create --from-json file://event_rule.json
```

4. Note in the JSON returned that it lists the parameters specified in the JSON file
provided and that there is an OCID provided for the Event Rule

## 4.7 Ensure a notification is configured for user changes (Automated)

Level: L1

From Console:
1. Using the search box to navigate to events
2. Navigate to the rules page
3. Select the compartment that should host the rule
4. Click Create Rule
5. Provide a Display Name and Description
6. Create a Rule Condition by selecting Identity in the Service Name Drop-down
and selecting: User – Create, User – Delete, User – Update, User
Capabilities – Update, User State – Update
7. In the Actions section select Notifications as Action Type
8. Select the Compartment that hosts the Topic to be used.
9. Select the Topic to be used
10. Optionally add Tags to the Rule
11. Click Create Rule
From CLI:
1. Find the topic-id of the topic the Event Rule should use for sending
Notifications by using the topic name and Compartment OCID

```text
oci ons topic list --compartment-id <compartment-ocid> --all --query "data [?name=='<topic-name>']".{"name:name,topic_id:\"topic-id\""} --output table
```

2. Create a JSON file to be used when creating the Event Rule. Replace topic id,
display name, description and compartment OCID.

```text
{
    "actions":
    {
        "actions": [
        {
            "actionType": "ONS",
            "isEnabled": true,
            "topicId": "<topic-id>"
        }]
    },
    "condition": "{\"eventType\":[\"com.oraclecloud.identitycontrolplane.createuser\",\"com.oraclecloud.identitycontrolplane.deleteuser\",\"com.oraclecloud.identitycontrolplane.updateuser\",\"com.oraclecloud.identitycontrolplane.updateusercapabilities\",\"com.oraclecloud.identitycontrolplane.updateuserstate\"],\"data\":{}}",
    "displayName": "<display-name>",
    "description": "<description>",
    "isEnabled": true,
    "compartmentId": "<compartment-ocid>"
}
```

3. Create the actual event rule

```text
oci events rule create --from-json file://event_rule.json
```

4. Note in the JSON returned that it lists the parameters specified in the JSON file
provided and that there is an OCID provided for the Event Rule

## 4.8 Ensure a notification is configured for VCN changes (Automated)

Level: L1

From Console:
1. Go to the Events Service page: https://cloud.oracle.com/events/rules
2. Select the compartment that should host the rule
3. Click Create Rule
4. Provide a Display Name and Description
5. Create a Rule Condition by selecting Networking in the Service Name Drop-
down and selecting VCN – Create, VCN - Delete and VCN – Update
6. In the Actions section select Notifications as Action Type
7. Select the Compartment that hosts the Topic to be used.
8. Select the Topic to be used
9. Optionally add Tags to the Rule
10. Click Create Rule
From CLI:
1. Find the topic-id of the topic the Event Rule should use for sending
Notifications by using the topic name and Compartment OCID

```text
oci ons topic list --compartment-id <compartment-ocid> --all --query "data [?name=='<topic-name>']".{"name:name,topic_id:\"topic-id\""} --output table
```

2. Create a JSON file to be used when creating the Event Rule. Replace topic id,
display name, description and compartment OCID.

```text
{
    "actions":
    {
        "actions": [
        {
            "actionType": "ONS",
            "isEnabled": true,
            "topicId": "<topic-id>"
        }]
    },
    "condition": "{\"eventType\":[\"com.oraclecloud.virtualnetwork.createvcn\",\"com.oraclecloud.virtualnetwork.deletevcn\",\"com.oraclecloud.virtualnetwork.updatevcn\"],\"data\":{}}",
    "displayName": "<display-name>",
    "description": "<description>",
    "isEnabled": true,
    "compartmentId": "<compartment-ocid>"
}
```

3. Create the actual event rule

```text
oci events rule create --from-json file://event_rule.json
```

4. Note in the JSON returned that it lists the parameters specified in the JSON file
provided and that there is an OCID provided for the Event Rule

## 4.9 Ensure a notification is configured for changes to route tables (Automated)

Level: L1

From Console:
1. Go to the Events Service page: https://cloud.oracle.com/events/rules
2. Select the compartment that should host the rule
3. Click Create Rule
4. Provide a Display Name and Description
5. Create a Rule Condition by selecting Networking in the Service Name Drop-
down and selecting Route Table – Change Compartment, Route Table
– Create, Route Table - Delete and Route Table – Update
6. In the Actions section select Notifications as Action Type
7. Select the Compartment that hosts the Topic to be used.
8. Select the Topic to be used
9. Optionally add Tags to the Rule
10. Click Create Rule
From CLI:
1. Find the topic-id of the topic the Event Rule should use for sending
Notifications by using the topic name and Compartment OCID

```text
oci ons topic list --compartment-id <compartment-ocid> --all --query "data [?name=='<topic-name>']".{"name:name,topic_id:\"topic-id\""} --output table
```

2. Create a JSON file to be used when creating the Event Rule. Replace topic id,
display name, description and compartment OCID.

```text
{
    "actions":
    {
        "actions": [
        {
            "actionType": "ONS",
            "isEnabled": true,
            "topicId": "<topic-id>"
        }]
    },
    "condition": "{\"eventType\":[\"com.oraclecloud.virtualnetwork.changeroutetablecompartment\",\"com.oraclecloud.virtualnetwork.createroutetable\",\"com.oraclecloud.virtualnetwork.deleteroutetable\",\"com.oraclecloud.virtualnetwork.updateroutetable\"],\"data\":{}}",
    "displayName": "<display-name>",
    "description": "<description>",
    "isEnabled": true,
    "compartmentId": "<compartment-ocid>"
}
```

3. Create the actual event rule

```text
oci events rule create --from-json file://event_rule.json
```

4. Note in the JSON returned that it lists the parameters specified in the JSON file
provided and that there is an OCID provided for the Event Rule

## 4.10 Ensure a notification is configured for security list changes (Automated)

Level: L1

From Console:
1. Go to the Events Service page: https://cloud.oracle.com/events/rules
2. Select the compartment that should host the rule
3. Click Create Rule
4. Provide a Display Name and Description
5. Create a Rule Condition by selecting Networking in the Service Name Drop-
down and selecting Security List – Change Compartment, Security
List – Create, Security List - Delete and Security List –
Update
6. In the Actions section select Notifications as Action Type
7. Select the Compartment that hosts the Topic to be used.
8. Select the Topic to be used
9. Optionally add Tags to the Rule
10. Click Create Rule
From CLI:
1. Find the topic-id of the topic the Event Rule should use for sending
Notifications by using the topic name and Compartment OCID

```text
oci ons topic list --compartment-id <compartment-ocid> --all --query "data [?name=='<topic-name>']".{"name:name,topic_id:\"topic-id\""} --output table
```

2. Create a JSON file to be used when creating the Event Rule. Replace topic-id,
display name, description and compartment OCID.

```text
{
    "actions":
    {
        "actions": [
        {
            "actionType": "ONS",
            "isEnabled": true,
            "topicId": "<topic-id>"
        }]
    },
    "condition": "{\"eventType\":[\"com.oraclecloud.virtualnetwork.changesecuritylistcompartment\",\"com.oraclecloud.virtualnetwork.createsecuritylist\",\"com.oraclecloud.virtualnetwork.deletesecuritylist\",\"com.oraclecloud.virtualnetwork.updatesecuritylist\"],\"data\":{}}",
    "displayName": "<display-name>",
    "description": "<description>",
    "isEnabled": true,
    "compartmentId": "<compartment-ocid>"
}
```

3. Create the actual event rule

```text
oci events rule create --from-json file://event_rule.json
```

4. Note in the JSON returned that it lists the parameters specified in the JSON file
provided and that there is an OCID provided for the Event Rule

## 4.11 Ensure a notification is configured for network security group changes (Automated)

Level: L1

From Console:
1. Go to the Events Service page: https://cloud.oracle.com/events/rules
2. Select the compartment that should host the rule
3. Click Create Rule
4. Provide a Display Name and Description
5. Create a Rule Condition by selecting Networking in the Service Name Drop-
down and selecting Network Security Group – Change Compartment,
Network Security Group – Create, Network Security Group -
Delete and Network Security Group – Update
6. In the Actions section select Notifications as Action Type
7. Select the Compartment that hosts the Topic to be used.
8. Select the Topic to be used
9. Optionally add Tags to the Rule
10. Click Create Rule
From CLI:
1. Find the topic-id of the topic the Event Rule should use for sending
Notifications by using the topic name and Compartment OCID

```text
oci ons topic list --compartment-id <compartment-ocid> --all --query "data [?name=='<topic-name>']".{"name:name,topic_id:\"topic-id\""} --output table
```

2. Create a JSON file to be used when creating the Event Rule. Replace topic id,
display name, description and compartment OCID.

```text
{
    "actions": {
        "actions": [
            {
                "actionType": "ONS",
                "isEnabled": true,
                "topicId": "<topic-id>"
            }
        ]
    },
    "condition": "{\"eventType\":[\"com.oraclecloud.virtualnetwork.changenetworksecuritygroupcompartment\",\"com.oraclecloud.virtualnetwork.createnetworksecuritygroup\",\"com.oraclecloud.virtualnetwork.deletenetworksecuritygroup\",\"com.oraclecloud.virtualnetwork.updatenetworksecuritygroup\"],\"data\":{}}",
    "displayName": "<display-name>",
    "description": "<description>",
    "isEnabled": true,
    "compartmentId": "<compartment-ocid>"
}
```

3. Create the actual event rule

```text
oci events rule create --from-json file://event_rule.json
```

4. Note in the JSON returned that it lists the parameters specified in the JSON file
provided and that there is an OCID provided for the Event Rule

## 4.12 Ensure a notification is configured for changes to network gateways (Automated)

Level: L1

From Console:
1. Go to the Events Service page: https://cloud.oracle.com/events/rules
2. Select the compartment that should host the rule
3. Click Create Rule
4. Provide a Display Name and Description
5. Create a Rule Condition by selecting Networking in the Service Name Drop-
down and selecting:

```text
DRG – Create
DRG – Delete
DRG – Update
DRG Attachment – Create
DRG Attachment – Delete
DRG Attachment – Update
Internet Gateway – Create
Internet Gateway – Delete
Internet Gateway – Update
Internet Gateway – Change Compartment
Local Peering Gateway – Create
Local Peering Gateway – Delete End
Local Peering Gateway – Update
Local Peering Gateway – Change Compartment
NAT Gateway – Create
NAT Gateway – Delete
NAT Gateway – Update
NAT Gateway – Change Compartment
Service Gateway – Create
Service Gateway – Delete End
Service Gateway – Update
Service Gateway – Attach Service
Service Gateway – Detach Service
Service Gateway – Change Compartment
```

6. In the Actions section select Notifications as Action Type
7. Select the Compartment that hosts the Topic to be used.
8. Select the Topic to be used
9. Optionally add Tags to the Rule
10. Click Create Rule
From CLI:
1. Find the topic-id of the topic the Event Rule should use for sending
Notifications by using the topic name and Compartment OCID

```text
oci ons topic list --compartment-id <compartment-ocid> --all --query "data [?name=='<topic_name>']".{"name:name,topic_id:\"topic-id\""} --output table
```

2. Create a JSON file to be used when creating the Event Rule. Replace topic id,
display name, description and compartment OCID.

```text
{
    "actions": {
        "actions": [
            {
                "actionType": "ONS",
                "isEnabled": true,
                "topicId": "<topic-id>"
           }
        ]
    },
    "condition": "{\"eventType\":[\"com.oraclecloud.virtualnetwork.createdrg\",\"com.oraclecloud.virtualnetwork.deletedrg\",\"com.oraclecloud.virtualnetwork.updatedrg\",\"com.oraclecloud.virtualnetwork.createdrgattachment\",\"com.oraclecloud.virtualnetwork.deletedrgattachment\",\"com.oraclecloud.virtualnetwork.updatedrgattachment\",\"com.oraclecloud.virtualnetwork.changeinternetgatewaycompartment\",\"com.oraclecloud.virtualnetwork.createinternetgateway\",\"com.oraclecloud.virtualnetwork.deleteinternetgateway\",\"com.oraclecloud.virtualnetwork.updateinternetgateway\",\"com.oraclecloud.virtualnetwork.changelocalpeeringgatewaycompartment\",\"com.oraclecloud.virtualnetwork.createlocalpeeringgateway\",\"com.oraclecloud.virtualnetwork.deletelocalpeeringgateway.end\",\"com.oraclecloud.virtualnetwork.updatelocalpeeringgateway\",\"com.oraclecloud.natgateway.changenatgatewaycompartment\",\"com.oraclecloud.natgateway.createnatgateway\",\"com.oraclecloud.natgateway.deletenatgateway\",\"com.oraclecloud.natgateway.updatenatgateway\",\"com.oraclecloud.servicegateway.attachserviceid\",\"com.oraclecloud.servicegateway.changeservicegatewaycompartment\",\"com.oraclecloud.servicegateway.createservicegateway\",\"com.oraclecloud.servicegateway.deleteservicegateway.end\",\"com.oraclecloud.servicegateway.detachserviceid\",\"com.oraclecloud.servicegateway.updateservicegateway\"],\"data\":{}}",
    "displayName": "<display-name>",
    "description": "<description>",
    "isEnabled": true,
    "compartmentId": "<compartment-ocid>"
}
```

3. Create the actual event rule

```text
oci events rule create --from-json file://event_rule.json
```

4. Note in the JSON returned that it lists the parameters specified in the JSON file
provided and that there is an OCID provided for the Event Rule

## 4.13 Ensure VCN flow logging is enabled for all subnets (Automated)

Level: L2

From Console:
First, if a Capture filter has not already been created, create a Capture Filter by the
following steps:
1. Go to the Network Command Center page
(https://cloud.oracle.com/networking/network-command-center)
2. Click 'Capture filters'
3. Click 'Create Capture filter'
4. Type a name for the Capture filter in the Name box.
5. Select 'Flow log capture filter'
6. For Sample rating select 100%
7. Scroll to Rules
8. For Traffic disposition select All
9. For Include/Exclude select Include
10. Level Source IPv4 CIDR or IPv6 prefix and Destination IPv4
CIDR or IPv6 prefix empty
11. For IP protocol select Include
12. Click Create Capture filter
Second, enable VCN flow logging for your VCN or subnet(s) by the following steps:
1. Go to the Logs page (https://cloud.oracle.com/logging/logs)
2. Click the Enable Service Log button in the middle of the screen.
3. Select the relevant resource compartment.
4. Select Virtual Cloud Networks - Flow logs from the Service drop down
menu.
5. Select the relevant resource level from the resource drop down menu either VCN
or subnet.
6. Select the relevant resource from the resource drop down menu.
7. Select the from the Log Category drop down menu that either Flow Logs -
subnet records or Flow Logs - vcn records.
8. Select the Capture filter from above
9. Type a name for your flow logs in the Log Name text box.
10. Select the Compartment for the Log Location
11. Select the Log Group for the Log Location or Click Create New Group to
create a new log group
12. Click the Enable Log button in the lower left-hand corner.

## 4.14 Ensure Cloud Guard is enabled in the root compartment of the tenancy (Automated)

Level: L1

From Console:
1. Type Cloud Guard into the Search box at the top of the Console.
2. Click Cloud Guard from the "Services" submenu.
3. Click Enable Cloud Guard.
4. Click Create Policy.
5. Click Next.
6. Under Reporting Region, select a region.
7. Under Compartments To Monitor, choose Select Compartment.
8. Under Select Compartments, select the root compartment.
9. Under Configuration Detector Recipe, select OCI Configuration
Detector Recipe (Oracle Managed).
10. Under Activity Detector Recipe, select OCI Activity Detector
Recipe (Oracle Managed).
11. Click Enable.
From CLI:
1. Create OCI IAM Policy for Cloud Guard

```text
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
```

2. Enable Cloud Guard in root compartment

```text
oci cloud-guard configuration update --reporting-region '<region-name>' --compartment-id '<tenancy-id>' --status 'ENABLED'
```

## 4.15 Ensure a notification is configured for Oracle Cloud Guard problems detected (Automated)

Level: L1

From Console:
1. Go to the Events Service page: https://cloud.oracle.com/events/rules
2. Select the compartment that should host the rule
3. Click Create Rule
4. Provide a Display Name and Description
5. Create a Rule Condition by selecting Cloud Guard in the Service Name Drop-
down and selecting: Detected – Problem, Remediated – Problem, and
Dismissed - Problem
6. In the Actions section select Notifications as Action Type
7. Select the Compartment that hosts the Topic to be used.
8. Select the Topic to be used
9. Optionally add Tags to the Rule
10. Click Create Rule
From CLI:
1. Find the topic-id of the topic the Event Rule should use for sending Notifications
by using the topic name and Compartment OCID

```text
oci ons topic list --compartment-id=<compartment OCID> --all --query "data [?name=='<topic_name>']".{"name:name,topic_id:\"topic-id\""} --output table
```

1. Create a JSON file to be used when creating the Event Rule. Replace topic id,
display name, description and compartment OCID.

```text
{
    "actions":
    {
        "actions": [
        {
            "actionType": "ONS",
            "isEnabled": true,
            "topicId": "<topic id>"
        }]
    },
    "condition":
"{\"eventType\":[\" com.oraclecloud.cloudguard.problemdetected\",\" com.oraclecloud.cloudguard.problemdismissed\",\" com.oraclecloud.cloudguard.problemremediated\"],\"data\":{}}",
    "displayName": "<display name>",
    "description": "<description>",
    "isEnabled": true,
    "compartmentId": "compartment OCID"
}
```

1. Create the actual event rule

```text
oci events rule create --from-json file://event_rule.json
```

2. Note in the JSON returned that it lists the parameters specified in the JSON file
provided and that there is an OCID provided for the Event Rule

## 4.16 Ensure customer created Customer Managed Key (CMK) is rotated at least annually (Automated)

Level: L1

From Console:
1. Go to: https://cloud.oracle.com/security/kms
2. Click on the individual Vault (under the Name heading).
3. Click on the overflow action menu next to the time created.
4. Click Rotate Key
From CLI:
1. Execute the following:

```text
oci kms management key rotate --key-id <key-ocid> --endpoint <management-endpoint-
url>
```

## 4.17 Ensure write level Object Storage logging is enabled for all buckets (Automated)

Level: L2

From Console:
1. Log into the OCI console.
2. Go to https://cloud.oracle.com/object-storage/buckets.
3. Click on the individual Bucket under the Name heading.
4. Click Monitoring from the Resource menu.
5. Scroll to Logs.
6. Click on the three dots ... on the line with Write Access Events.
7. Click Enable Log.
8. Select an existing log group from the list or select Create new group.
9. Under Configure Log the name of the log.
10. Select the time period in months each logging entry is to be retained from the
list
11. Select Enable log
From CLI:
First, if a log group for holding these logs has not already been created, create a log
group by the following steps:
1. Create a log group:

```text
oci logging log-group create --compartment-id <compartment-id> --display-name "<display-name>" --description "<description>"
```

The output of the command gives you a work request id. You can query the work
request to see the status of the job by issuing the following command:

```text
oci logging work-request get --work-request-id <work-request-id>
```

Look for status filed to be SUCCEEDED.
Second, enable Object Storage write log logging for your bucket(s) by the following
steps:
2. Get the Log group ID needed for creating the Log:

```text
oci logging log-group list --compartment-id <compartment-id> --query 'data[?contains("display-name", `'"<display-name>"'`)].id|join(`\n`, @)' --raw-output
```

3. Create a JSON file called config.json with the following content:

```text
{
    "compartment-id":"<compartment-id>",
    "source": {
        "resource": "<bucket-name.",
        "service": "ObjectStorage",
        "source-type": "OCISERVICE",
        "category": "write"
    }
}
```

The compartment-id is the Compartment OCID of where the bucket is exists. The
resource value is the bucket name.
4. Create the Service Log:

```text
oci logging log create --log-group-id <log-group-id> --display-name "<display-
name>" --log-type SERVICE --is-enabled TRUE --configuration file://config.json
```

The output of the command gives you a work request id. You can query the work
request to see that status of the job by issuing the following command:

```text
oci logging work-request get --work-request-id <work-request-id>
```

Look for the status filed to be SUCCEEDED.

## 4.18 Ensure a notification is configured for Local OCI User Authentication (Automated)

Level: L1

From Console:
1. Go to the Events Service page: https://cloud.oracle.com/events/rules
2. Select the Root compartment that should host the rule
3. Click Create Rule
4. Provide a Display Name and Description
5. Create a Rule Condition by selecting Identity SignOn in the Service Name
Drop-down and selecting Interactive Login
6. In the Actions section select Notifications as Action Type
7. Select the Compartment that hosts the Topic to be used.
8. Select the Topic to be used
9. Optionally add Tags to the Rule
10. Click Create Rule
From CLI:
1. Find the topic-id of the topic the Event Rule should use for sending
notifications by using the topic name and Tenancy OCID

```text
oci ons topic list --compartment-id <tenacy-ocid> --all --query "data [?name=='<topic-name>']".{"name:name,topic_id:\"topic-id\""} --output table
```

2. Create a JSON file to be used when creating the Event Rule. Replace topic id,
display name, description and compartment OCID.

```text
{
    "actions":
    {
        "actions": [
        {
            "actionType": "ONS",
            "isEnabled": true,
            "topicId": "<topic-id>"
        }]
    },
    "condition": "{\"eventType\":[\"com.oraclecloud.identitysignon.interactivelogin\",data\":{}}",
    "displayName": "<display-name>",
    "description": "<description>",
    "isEnabled": true,
    "compartmentId": "<tenancy-ocid>"
}
```

3. Create the actual event rule

```text
oci events rule create --from-json file://event_rule.json
```

4. Note in the JSON returned that it lists the parameters specified in the JSON file
provided and that there is an OCID provided for the Event Rule

## 5.1.1 Ensure no Object Storage buckets are publicly visible. (Automated)

Level: L1

From Console:
1. Follow the audit procedure above.
2. For each bucket in the returned results, click the Bucket Display Name
3. Click Edit Visibility
4. Select Private
5. Click Save Changes
From CLI:
1. Follow the audit procedure
2. For each of the buckets identified, execute the following command:

```text
oci os bucket update --bucket-name <bucket-name> --public-access-type NoPublicAccess
```

## 5.1.2 Ensure Object Storage Buckets are encrypted with a Customer Managed Key (CMK). (Automated)

Level: L2

From Console:
1. Go to https://cloud.oracle.com/object-storage/buckets
2. Click on an individual bucket under the Name heading.
3. Click Assign next to Encryption Key: Oracle managed key.
4. Select a Vault
5. Select a Master Encryption Key
6. Click Assign
From CLI:
1. Execute the following command

```text
oci os bucket update --bucket-name <bucket-name> --kms-key-id <master-encryption-
key-id>
```

## 5.1.3 Ensure Versioning is Enabled for Object Storage Buckets (Automated)

Level: L2

From Console:
1. Follow the audit procedure above.
2. For each bucket in the returned results, click the Bucket Display Name
3. Click Edit next to Object Versioning: Disabled
4. Click Enable Versioning
From CLI:
1. Follow the audit procedure
2. For each of the buckets identified, execute the following command:

```text
oci os bucket update --bucket-name <bucket name> --versioning Enabled
```

## 5.2.1 Ensure Block Volumes are encrypted with Customer Managed Keys (CMK). (Automated)

Level: L2

From Console:
1. Follow the audit procedure above.
2. For each block volume returned, click the link under Display name.
3. If the value for Encryption Key is Oracle-managed key, click Assign next
to Oracle-managed key.
4. Select a Vault Compartment and Vault.
5. Select a Master Encryption Key Compartment and Master
Encryption key.
6. Click Assign.
From CLI:
1. Follow the audit procedure.
2. For each boot volume identified, get the OCID.
3. Execute the following command:

```text
oci bv volume-kms-key update –volume-id <volume OCID> --kms-key-id <kms key OCID>
```

## 5.2.2 Ensure boot volumes are encrypted with Customer Managed Key (CMK). (Automated)

Level: L2

From Console:
1. Follow the audit procedure above.
2. For each Boot Volume in the returned results, click the Boot Volume name
3. Click Assign next to Encryption Key
4. Select the Vault Compartment and Vault
5. Select the Master Encryption Key Compartment and Master
Encryption key
6. Click Assign
From CLI:
1. Follow the audit procedure.
2. For each boot volume identified get its OCID. Execute the following command:

```text
oci bv boot-volume-kms-key update --boot-volume-id <Boot Volume OCID> --kms-key-id <KMS Key OCID>
```

## 5.3.1 Ensure File Storage Systems are encrypted with Customer Managed Keys (CMK) (Automated)

Level: L2

From Console:
1. Follow the audit procedure above.
2. For each File Storage System in the returned results, click the File System
Storage
3. Click Edit next to Encryption Key
4. Select Encrypt using customer-managed keys
5. Select the Vault Compartment and Vault
6. Select the Master Encryption Key Compartment and Master
Encryption key
7. Click Save Changes
From CLI:
1. Follow the audit procedure.
2. For each File Storage System identified get its OCID. Execute the following
command:

```text
oci bv volume-kms-key update –volume-id <volume OCID> --kms-key-id <kms key OCID>
```

## 6.1 Create at least one compartment in your tenancy to store cloud resources (Automated)

Level: L1

From Console:
1. Login to OCI Console.
2. Select Identity from the Services menu.
3. Select Compartments from the Identity menu.
4. Click Create Compartment
5. Enter a Name
6. Enter a Description
7. Select the root compartment as the Parent Compartment
8. Click Create Compartment
From CLI:
1. Execute the following command

```text
oci iam compartment create --compartment-id '<tenancy-id>' --name '<compartment-
name>' --description '<compartment description>'
```

## 6.2 Ensure no resources are created in the root compartment (Automated)

Level: L1

From Console:
1. Follow audit procedure above.
2. For each item in the returned results, click the item name.
3. Then select Move Resource or More Actions then Move Resource.
4. Select a compartment that is not the root compartment in CHOOSE NEW
COMPARTMENT.
5. Click Move Resource.
From CLI:
1. Follow the audit procedure above.
2. For each bucket item execute the below command:

```text
oci os bucket update --bucket-name <bucket-name> --compartment-id <not root
compartment-id>
```

3. For other resources use the change-compartment command for the resource
type:

```text
oci <service-command> <resource-command> change-compartment --<item-id> <item-id> --compartment-id <not root compartment-id>
i. Example for an Autonomous Database:
oci db autonomous-database change-compartment --autonomous-database-id <autonmous-
database-id> --compartment-id <not root compartment-id>
```
