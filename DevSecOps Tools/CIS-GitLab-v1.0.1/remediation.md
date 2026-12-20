# Remediation steps - CIS GitLab Benchmark v1.0.1

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1.1 Ensure any changes to code are tracked in a version control platform (Manual)

Level: L1

Upload existing code projects to a GitLab group or instance and create an identity for
each active team member who might contribute or need access to it.

## 1.1.2 Ensure any change to code can be traced back to its associated task (Manual)

Level: L1

Use GitLab issues to manage tasks as the starting point for each code change. Whether
it is a new feature, bug fix, or security fix - all should originate from a dedicated task
(GitLab issue) in your organization's task management system. Tasks (issues) should
be linked to Merge Requests, and Merge requests should be linked to Issues.

## 1.1.3 Ensure any change to code receives approval of two strongly authenticated users (Automated)

Level: L1

For every project in use, perform the next steps to require two approvals from the
specific project team in order to push new code to the code base:
• On the left sidebar, select Search or go to and find your project.
• Select Settings \> Merge requests.
• In the Merge request approvals section, in the Approval rules section, next to the
rule you want to edit, select Edit.
• Edit the field In Approvals required to ensure the value is 2 or above.
• Select Update approval rule.

## 1.1.4 Ensure previous approvals are dismissed when updates are introduced to a code change proposal (Manual)

Level: L1

For each code repository in use, perform the next steps to enforce dismissal of given
approvals to code change suggestions if those suggestions were updated:
• On GitLab, navigate to the main page of a repository.
• Navigate to Settings \> Merge Requests.
• Click Expand next to the Merge Request Approvals section.
• Configure approval rules and a list of eligible approvers for all protected branches
(or all branches).
• Select Remove all approvals under "When a commit is added".
• Click Save changes

## 1.1.5 Ensure there are restrictions on who can dismiss code change reviews (Manual)

Level: L1

Prerequisites:
You must have at least the Maintainer role. When granting a group Allowed to merge or
Allowed to push and merge permissions on a protected branch, the group must be
added to the project. To protect a branch:
1. On the left sidebar, select Search or go to and find your project.
2. Select Settings \> Repository.
3. Expand Protected branches.
4. Select Add protected branch.
5. From the Branch dropdown list, select the branch you want to protect.
6. From the Allowed to merge list, select a role that can merge into this branch.
7. From the Allowed to push and merge list, select a role that can push to this
branch.
In GitLab Premium and Ultimate, you can also add groups or individual users to Allowed
to merge and Allowed to push and merge. Select Protect. The protected branch
displays in the list of protected branches.

## 1.1.6 Ensure code owners are set for extra sensitive code or configuration (Manual)

Level: L1

Prerequisite: You must be able to either push to the default branch or create a merge
request.
1. Create a CODEOWNERS file in your preferred location.
2. Define some rules in the file following the Code Owners syntax reference. Some
suggestions:
o Configure All eligible approvers approval rule.

```text
o
```

Require Code Owner approval on a protected branch.
3. Commit your changes, and push them up to GitLab.

## 1.1.7 Ensure code owner's review is required when a change affects owned code (Manual)

Level: L1

Prerequisites:
• You must have at least the Maintainer role for the project.
• To add a group as an approver in GitLab.com, you must be a member of the
group or the group must be public.
To add a merge request approval rule:
1. On the left sidebar, select Search or go to and find your project.
2. Select Settings \> Merge requests.
3. In the Merge request approvals section, in the Approval rules section,
select Add approval rule.
4. Complete the fields:
o In Approvals required, a value of 0 makes the rule optional, and any
number greater than 0 creates a required rule. Maximum number of
required approvals is 100.
o From Add approvers, select users or groups that are eligible to approve.
GitLab suggests approvers based on previous authors of the files changed
by the merge request.
5. Select Add approval rule. You can add multiple approval rules.

## 1.1.8 Ensure inactive branches are periodically reviewed and removed (Manual)

Level: L1

For each project, review existing Git branches and remove those which were identified
during the audit as being non-compliant by performing the following:
• Navigate to the main page of the project.
• In the sidebar select Code \> Branches
• Next to each non-compliant branch select the vertical ellipsis
• Select 'Delete branch'
• Read the warning
• Select 'Yes, delete branch'
You can perform the next steps to reduce the likelihood of a stale branches remaining
after a merge request:
• Navigate to the main page of the project.
• In the left sidebar select Settings \> Merge requests
• Select 'Enable "Delete source branch" option by default'.

## 1.1.9 Ensure all checks have passed before merging new code (Manual)

Level: L1

To block the merging of merge requests when checks fail:
1. On the left sidebar, select Search or go to and find your project.
2. Select Settings \> Merge requests.
3. Select the Status checks must succeed checkbox.
4. Select Save changes.

## 1.1.10 Ensure open Git branches are up to date before they can be merged into code base (Manual)

Level: L1

For each project identified as being non-compliant, performing the following:
• Navigate to the main page of the project
• In the sidebar, select Settings \> Merge requests
• Under the 'Merge method' select either 'Merge commit with semi-linear history' or
'Fast-forward merge'.

## 1.1.11 Ensure all open comments are resolved before allowing code change merging (Manual)

Level: L2

You can prevent merge requests from being merged until all threads are resolved.
When this setting is enabled, the Unresolved threads counter in a merge request is
shown in orange when at least one thread remains unresolved.
1. On the left sidebar, select Search or go to and find your project.
2. Select Settings \> Merge requests.
3. In the Merge checks section, select the All threads must be
resolved checkbox.
4. Select Save changes.

## 1.1.12 Ensure verification of signed commits for new changes before merging (Manual)

Level: L2

Ensure only signed commits can be merged for every branch via branch protection rules
by performing the following steps for each project:
• Navigate to the main page of the project.
• In the sidebar, select Settings \> Repository.
• Expand the Push rules section.
• Under Select push rules select 'Reject unsigned commits'.
• Select 'Save push rules'.
As an administrator you can configure a secure default for new projects by performing
the following steps:
• Navigate to the Admin Area.
• In the sidebar, select Push Rules.
• Select 'Reject unsigned commits'.
• Select 'Save push rules'.

## 1.1.13 Ensure linear history is required (Manual)

Level: L2

For every project, perform the following steps:
• Navigate to your project
• In the sidebar, select Settings \> Repository
• Under 'Merge method', select 'Fast-forward merge'.

## 1.1.14 Ensure branch protection rules are enforced for administrators (Manual)

Level: L1

GitLab administrators can disable this privilege for group owners, enforcing the
instance-level protection rule:
1. On the left sidebar, at the bottom, select Admin Area.
2. Select Settings \> Repository.
3. Expand the Default branch section.
4. Uncheck Allow owners to manage default branch protection per group checkbox.
5. Select Save changes.

## 1.1.15 Ensure pushing or merging of new code is restricted to specific individuals or teams (Manual)

Level: L2

Prerequisites: You must have at least the Maintainer role in the group.
For every code repository in use, allow only trusted and responsible users to push or
merge new code by performing the following:
1. On the left sidebar, select Search or go to and find your project.
2. Select Settings \> Repository.
3. Expand Protected branches.
4. Select Add protected branch.
5. From the Branch dropdown list, select the branch you want to protect.
6. From the Allowed to merge list, select a role that can merge into this branch.
7. From the Allowed to push and merge list, select a role that can push to this
branch.

## 1.1.16 Ensure force push code to branches is denied (Manual)

Level: L1

For each repository in use, block the option to "Force Push" code by performing the
following:
• On GitLab, navigate to the main page of the repository.
• Navigate to Settings \> Repository .
• Click Expand next to the Protected Branches section.
• Ensure your project's default branch is protected.
• Toggle "Allowed to force push" off.

## 1.1.17 Ensure branch deletions are denied (Manual)

Level: L1

For each repository that is being used, protect a branch in order to block the option to
delete branches. To protect a branch for one project:
1. On the left sidebar, select Search or go to and find your project.
2. Select Settings \> Repository.
3. Expand Protected branches.
4. Select Add protected branch.
5. From the Branch dropdown list, select the branch you want to protect.
6. From the Allowed to merge list, select a role that can merge into this branch.
7. From the Allowed to push and merge list, select a role that can push to this
branch.
Group owners can create protected branches at the group level. These settings are
inherited by all projects in the group and can’t be overridden by project settings. If a
specific branch is configured with Allowed to force push settings at both the group and
project levels, the Allowed to force push setting at the project level is ignored in favor
of the group level setting.
Prerequisites:
• You must have the Owner role in the group.
To protect a branch for all the projects in a group:
1. On the left sidebar, select Search or go to and find your group.
2. Select Settings \> Repository.
3. Expand Protected branches.
4. Select Add protected branch.
5. In the Branch text box, type the branch name or a wildcard. Branch names and
wildcards are case-sensitive.
6. From the Allowed to merge list, select a role that can merge into this branch.
7. From the Allowed to push and merge list, select a role that can push to this
branch.
8. Select Protect.

## 1.1.18 Ensure any merging of code is automatically scanned for risks (Manual)

Level: L1

For each project in use, ensure that every merge request must be scanned for risks by
creating a scan execution policy:
1. On the left sidebar, select Search or go to and search for the “go-example-
a” project.
2. Go to Secure \> Policies.
3. Select New policy.
4. In the Scan execution policy section, select Select policy.
5. Complete the fields.
o Name: Enforce secret detection.
o Policy status: Enabled.
o Actions: Run a Secret Detection scan.
o Conditions: Triggers every time a pipeline runs for all branches.
6. Select Configure with a merge request. The policy project “go-example-a”
security project is created, and a merge request is created.
7. Optional. Review the generated policy YAML in the merge
request’s Changes tab.
8. Go to the Overview tab and select Merge.
9. On the left sidebar, select Search or go to and search for the “go-example-
a” project.
10. Go to Secure \> Policies.
You now have a scan execution policy that runs a secret detection scan on every MR,
for any branch. Test the policy by creating a merge request in project A.

## 1.1.19 Ensure any changes to branch protection rules are audited (Manual)

Level: L1

Use the audit log to audit changes in branch protection rules by performing the
following:
1. On the left sidebar, select Search or go to.
2. Select Admin Area.
3. On the left sidebar, select Monitoring \> Audit Events.
4. Filter by the following:Event Type protected_branch_updated
5. Ensure every action is reasonable and secure and is investigated if not.

## 1.1.20 Ensure branch protection is enforced on the default branch (Manual)

Level: L1

Perform the following to enforce branch protection on the main or default branch at the
project level:
1. Navigate to your project page.
2. Select Settings \> Repository.
3. Expand Protected branches.
4. Select Add protected branch.
5. From the Branch dropdown list, select the project's main or default branch.
6. Choose the roles who should be Allowed to merge and Allowed to push and
merge for this protected default branch.
7. Select Protect.
Perform the following to enforce branch protection on the main or default branch of new
projects at the group level:
1. Navigate to the main page for your GitLab group.
2. Select Settings \> Repository.
3. Expand Default branch
4. Enable initial default branch protection for the "main" or default branch of new
repositories created in the group.
5. Select Save changes.
Perform the following to enforce branch protection on the main branch of new projects
at the instance level (self-managed GitLab administrators only):
1. Navigate to Admin Area.
2. Select Settings \> Repository.
3. Expand Default branch.
4. Enable initial default branch protection for the "main" or default branch of new
repositories created on this GitLab instance.
5. Select Save changes.

## 1.2.1 Ensure all public repositories contain a SECURITY.md file (Manual)

Level: L1

Ensure that each public repository has a SECURITY.md file by performing the following:
• Navigate to the main page of a repository without a SECURITY.md file in GitLab.
• Create a SECURITY.md file (in the web UI or locally) with security information
like supported versions of your project and how to report a vulnerability.
• Commit this file to the repository and push your changes.
• If you open a merge request to add the SECURITY.md file, make sure this
change is merged to your repository's default branch.

## 1.2.2 Ensure repository creation is limited to specific members (Manual)

Level: L1

Ensure that only trusted users and teams can create repositories by performing the
following. As an administrator:
• Navigate to the Admin Area
• In the sidebar, select Settings \> General
• Expand the Sign-up restrictions section
• (Option 1) Deselect 'Sign-up enabled', OR
• (Option 2) Select 'Sign-up enabled', select 'Require admin approval for new sign-
ups' are selected, and under 'Email confirmation settings' select 'Hard'
• Select 'Save changes'

## 1.2.3 Ensure repository deletion is limited to specific users (Manual)

Level: L1

Enforce repository deletion by a few trusted and responsible users only by performing
either of the following steps:
• On the left sidebar, select Search or go to and find your project.
• Select Manage \> Members.
• At the top of the member list, from the dropdown list, select Max role the
members have in the group and descending order.
• Next to the project member you want to remove, select Remove member.

## 1.2.4 Ensure issue deletion is limited to specific users (Manual)

Level: L1

Enforce issue deletion by a few trusted and responsible users only by performing either
of the following steps:
• On the left sidebar, select Search or go to and find your project.
• Select Manage \> Members.
• At the top of the member list, from the dropdown list, select Max role the
members have in the group and descending order.
• Next to the project member you want to remove, select Remove member.

## 1.2.5 Ensure all copies (forks) of code are tracked and accounted for (Manual)

Level: L1

Track forks and examine them by performing the following on a regular basis:
• Navigate to the project home page.
• Find the 'Fork' button, and select the number next to it.
• Examine the forks listed there.

## 1.2.6 Ensure all code projects are tracked for changes in visibility status (Manual)

Level: L1

Ensure that every change in project visibility is investigated by performing the following
regularly. As an administrator:
• Navigate to the Admin Area.
• In the sidebar, select Monitoring \> Audit Events.
• Review the log for Actions with the content 'Changed visibility from Private to
Public' or 'Changed visibility from Internal to Public'.
• Ensure every change is reasonable and secure and is investigated if it is not.
• (Optional) Use Instance Audit Event Streaming
(https://docs.gitlab.com/ee/administration/audit_event_streaming/#instance-
streaming-destinations) to send visibility change events to a third party alerting
tool. Integrate these alerts in to your change management and/or incident
response processes.

## 1.2.7 Ensure inactive repositories are reviewed and archived periodically (Manual)

Level: L1

Perform the following to remediate the presence of inactive projects. For each inactive
project identified during the audit:
• Navigate to the project homepage.
• In the sidebar, select Settings \> General.
• In the 'Advanced' section, select 'Expand'.
• Select 'Archive project'.
• Read the warning.
• Select 'Archive project'.
To automate the deletion of inactive projects, perform the following steps as an
Administrator:
• On the left sidebar, at the bottom, select Admin Area.
• Select Settings \> Repository.
• Expand Repository maintenance.
• In the Inactive project deletion section, select Delete inactive projects.
• Configure the settings.
o The warning email is sent to users who have the Owner and Maintainer
role for the inactive project.
o The email duration must be less than the Delete project after duration.
• Select Save changes.

## 1.3.1 Ensure inactive users are reviewed and removed periodically (Manual)

Level: L2

As an Administrator:
• Navigate to the Admin Area
• In the sidebar, select Users
• Next to each inactive user, select the vertical ellipsis
• Select either 'Block' (recommended), 'Delete user', or 'Delete user and
contributions'
Perform the following steps as an Administrator to automatically deactivate dormant
users:
• Navigate to the Admin Area
• Select Settings \> General.
• Expand the Account and limit section.
• Under Dormant users, check Deactivate dormant users after a period of
inactivity.
• Under Days of inactivity before deactivation, enter the number of days before
deactivation. Minimum value is 90 days.
• Select Save changes.

## 1.3.2 Ensure top-level group creation is limited to specific members (Manual)

Level: L1

For every organization, limit top-level group creation to specific, trusted users by
performing the following:
• On the left sidebar, at the bottom, select Admin Area.
• Select Settings \> General.
• Expand Account and limit.
• Clear the Allow new users to create top-level groups checkbox.

## 1.3.3 Ensure minimum number of administrators are set for the organization (Manual)

Level: L1

Set the minimum number of administrators in your project by performing the following:
• On the left sidebar, select Search or go to and find your project.
• Select Manage \> Members.
• At the top of the member list, from the dropdown list, select Max role the
members have in the group and descending order.
• Next to the project member you want to remove, select Remove member.

## 1.3.4 Ensure Multi-Factor Authentication (MFA) is required for contributors of new code (Manual)

Level: L2

For your top-level group, enforce that Multi-Factor Authentication is enforced for
contributors and is the only way to authenticate, by doing the following:
• On the left sidebar, at the bottom, select Admin Area.
• Select Settings \> General.
• Expand Sign-in restrictions:
• Select Enforce two-factor authentication to enable this feature.

## 1.3.5 Ensure the organization is requiring members to use Multi- Factor Authentication (MFA) (Manual)

Level: L2

Use the UI:
1. On the left sidebar, select Search or go to.
2. Select Admin Area.
3. On the left sidebar, select Settings \> General.
4. Expand the Sign-in restrictions section:
o Select Enforce two-factor authentication to enable this feature.
o In Two-factor grace period, enter a number of hours. If you want to
enforce 2FA on next sign-in attempt, enter 0.
Use the API:
Use the application settings API to modify the following settings:
• require_two_factor_authentication, set to TRUE.

## 1.3.6 Ensure new members are required to be invited using company-approved email (Manual)

Level: L2

For each group, allow only users with company-approved email to be invited. If a user
was invited without company-approved email, perform the following:
On the left sidebar, select Search or go to and find your group.
Select Manage \> Members.
Members that are not automatically added are displayed on the Invited tab.
Verify that each invitation email is company approved by your company.
To cancel the user's invitation to join your organization, click Cancel invitation.

## 1.3.7 Ensure two administrators are set for each repository (Manual)

Level: L2

For every group in use, set two administrators by performing the following:
• On the left sidebar, at the bottom, select Admin Area.
• Select Overview \> Users.
• List users selecting the Admin tab.
• Find the team or person whose you'd like to revoke admin permissions. To edit a
user, in the user’s row, select Edit.

## 1.3.8 Ensure strict base permissions are set for repositories (Manual)

Level: L1

Set strict base permissions for the organization groups with the next steps:
• On the left sidebar, select Search or go to and find your project.
• Select Manage \> Members.
• At the top of the member list, from the dropdown list, select Max role the
members have in the group and descending order.
In GitLab, you set the specific role for each new user in your group. Ensure the
roles for your users match the least-privilege principle.

## 1.3.9 Ensure an organization’s identity is confirmed with a “Verified” badge (Manual)

Level: L2

Step 1:
• On the left sidebar, select Search or go to and find your top-level group.
• Select Settings \> Domain Verification.
• In the upper-right corner, select Add Domain.
• In Domain, enter the domain name.
• In Project, link to a project.
• In Certificate:
o If you do not have or do not want to use an SSL certificate, leave
Automatic certificate management using Let’s Encrypt selected.
o Optional. Turn on the Manually enter certificate information toggle to add
an SSL/TLS certificate. You can also add the certificate and key later.
• Select Add Domain.
Step 2:
After you create a new domain, the verification code prompts you. Copy the values from
GitLab and paste them in your domain’s control panel as a TXT record.
Step 3:
After you have added all the DNS records:
• On the left sidebar, select Search or go to and find your group.
• Select Settings \> Domain Verification.
• On the domain table row, Select Retry verification ().

## 1.3.10 Ensure Source Code Management (SCM) email notifications are restricted to verified domains (Manual)

Level: L2

Restrict Source Code Management email notifications to approved domains only by
performing the following:
• On the left sidebar, select Search or go to and find your top-level group.
• Select Settings \> Domain Verification.
• When viewing Domain Verification, select the project listed next to the relevant
domain.
• Ensure access is limited to the relevant domains.

## 1.3.11 Ensure an organization provides SSH certificates (Manual)

Level: L2

If you do not have an existing SSH key pair, generate a new one:
1. Open a terminal.
2. Run ssh-keygen -t followed by the key type and an optional comment. This
comment is included in the .pub file that’s created.
3. Press Enter.
4. Accept the suggested filename and directory, unless you are generating a deploy
key or want to save in a specific directory where you store other keys.
5. Specify a passphrase
6. A confirmation is displayed, including information about where your files are
stored. A public and private key are generated.
7. Add the public SSH key to your GitLab account and keep the private key secure.

## 1.3.12 Ensure Git access is limited based on IP addresses (Manual)

Level: L2

To restrict group access by IP address:
1. On the left sidebar, select Search or go to and find your group.
2. Select Settings \> General.
3. Expand the Permissions and group features section.
4. In the Restrict access by IP address text box, enter a list of IPv4 or IPv6
address ranges in CIDR notation. This list:
o Has no limit on the number of IP address ranges.
o Has a size limit of 1 GB.
o Applies to both SSH or HTTP authorized IP address ranges. You cannot
split this list by type of authorization.
5. Select Save changes.

## 1.3.13 Ensure anomalous code behavior is tracked (Manual)

Level: L1

For every project in use, track and investigate anomalous code behavior and activity.

## 1.4.1 Ensure administrator approval is required for every installed application (Manual)

Level: L1

Require an administrator approval for every installed application:
You are compliant by default. That is because by default only maintainers and owners
can integrate with external applications.
For OAuth Apps, perform the following:
• On the left sidebar, select your avatar.
• Select Edit profile and then select Applications.
• See the Authorized applications section.
• Update the scope level for the authorised applications with your credentials

## 1.4.2 Ensure stale applications are reviewed and inactive ones are removed (Manual)

Level: L1

1. Review all stale applications and periodically remove them.
2. Enable dependency scanning to automatically detect vulnerabilities in stale
applications.
3. Add the following to your .gitlab-ci.yml file:

```text
include: - template: Security/Dependency-Scanning.gitlab-ci.yml
```

## 1.4.3 Ensure the access granted to each installed application is limited to the least privilege needed (Manual)

Level: L1

Grant permissions to applications by the "least privilege" principle, meaning the lowest
possible permission necessary.
For any Integrations identified during the audit as needing modification:
• Next to the integration, select Configure.
• Edit the permissions or settings so that they grant the least possible privileges.
For example, restrict the branches it can access, or the features that are
enabled.
• (Optionally) Select 'Test settings'
• Select 'Save changes'.
For any Applications identified during the audit as needing modification:
• Next to the application, select 'Edit'.
• Edit the permissions or settings so that they grant the least possible privileges.
For example, restrict the API scopes it can use.
• Select 'Save application'.
If any user authorized applications were identified during the audit as having overly
permissive scopes, as an administrator perform the following:
• Navigate to the Admin Area
• In the sidebar, select Overview \> Users
o Select the user's first name
o On the users detail page, select 'Impersonate'
o Navigate to their Preferences page
o In the sidebar, select Applications
o Under 'Authorized applications', re-identify the overly permissive
application
o Select 'Revoke'
o Select the 'Stop impersonating' icon (next to the impersonated user's
avatar)

## 1.4.4 Ensure only secured webhooks are used (Manual)

Level: L1

Perform the following to secure all webhooks.
For each project and for each group:
• Navigate to the project or group
• Select Settings \> Webhooks on the side menu.
• Find any webhooks that start with 'http' and not 'https', or which have 'SSL
Verification: disabled'.
• Click Edit.
• Change the payload URL to begin with 'https'
• Select the 'Enable SSL verification' checkbox
• Click Update webhook.
As an Administrator:
• Navigate to the Admin Area
• Select System Hooks on the side menu.
• Find any webhooks that start with 'http' and not 'https', or which have 'SSL
Verification: disabled'.
• Click Edit.
• Change the payload URL to begin with 'https'
• Select the 'Enable SSL verification' checkbox
• Click Update webhook.

## 1.5.1 Ensure scanners are in place to identify and prevent sensitive data in code (Manual)

Level: L2

Remediation: For every repository in use, designate scanners to identify and prevent
sensitive data in code by performing the following:
1. On GitLab, navigate to the main page of the repository.
2.
Enable secret detection for this project.

## 1.5.2 Ensure scanners are in place to secure Continuous Integration (CI) pipeline instructions (Manual)

Level: L2

For every project identified during the Audit as having misconfigured or insecure CI
instructions:
• Update the CI instructions
• Consider using Scan Execution Policies at the project or group level to enforce
security scans
• Consider using the Compliance Framework feature to enforce pipeline
configuration
• Consider procuring and enabling a CI instructions scanning tool to identify and
prevent misconfigurations and insecure instructions and scans all CI pipelines.

## 1.5.3 Ensure scanners are in place to secure Infrastructure as Code (IaC) instructions (Manual)

Level: L2

Remediation: For every repository that holds IaC instructions files, configure GitLab's
Infrastructure as Code scanning (or another IaC scanning tool) to identify and prevent
misconfigurations and insecure instructions.
1. On GitLab, navigate to the main page of the repository.
2.
Enable IaC scanning for this project.

## 1.5.4 Ensure scanners are in place for code vulnerabilities (Manual)

Level: L2

Remediation: For every repository that is in use, set a scanning tool to identify and
prevent code vulnerabilities by performing the following:
1. On GitLab, navigate to the main page of the repository.
2. Configure SAST to run on this project.

## 1.5.5 Ensure scanners are in place for open-source vulnerabilities in used packages (Manual)

Level: L2

Remediation: For every repository that is in use, set a dependency scanning tool to
detect, prevent, and monitor vulnerabilities in project packages by performing the
following:
1. On GitLab, navigate to the main page of the repository.
2.
Configure Dependency Scanning to run on this project.

## 1.5.6 Ensure scanners are in place for open-source license issues in used packages (Manual)

Level: L2

• The Dependency Scanning or Container Scanning CI job must be configured for
your project.
• Your project uses at least one of the languages and package managers
supported by Gemnasium.
• A successful pipeline was run on the default branch. You should not change the
default behavior of allowing the application security jobs to fail.
• Take necessary actions based on the outcome of the scan in Secure \>
Dependency list.

## 1.5.7 Ensure scanners are in place for web application runtime security weaknesses (Manual)

Level: L2

1. Include the DAST.gitlab-ci.yml template in your .gitlab-ci.yml file.
2. Add a dast stage to your GitLab CI/CD stages configuration.
3. Define the URL to be scanned by DAST by setting the DAST_WEBSITE CI/CD
variable.
4. Add any additionally desired CI variables to customize the test.
5. After configuration, the analyzer will run in your pipeline.
6. View the results in the Vulnerability report and remediate the vulnerabilities.

## 1.5.8 Ensure scanners are in place for API runtime security weaknesses (Manual)

Level: L2

1. Include the DAST-API.gitlab-ci.yml template in your .gitlab-ci.yml file.
2. The configuration file has several testing profiles defined with different checks
enabled. Select a profile and provide it by adding the DAST_API_PROFILE
CI/CD variable to your .gitlab-ci.yml file.
3. Provide the location of the OpenAPI Specification as either a file or URL. Specify
the location by adding the DAST_API_OPENAPI variable.
4. The target API instance’s base URL is also required. Provide it by using the
DAST_API_TARGET_URL variable or an environment_url.txt file.
5. After configuration, the analyzer will run in your pipeline.
6. View the results in the Vulnerability report and remediate the vulnerabilities.

## 2.1.1 Ensure each pipeline has a single responsibility (Manual)

Level: L2

Divide each multi-responsibility pipeline into multiple pipelines, each having a single
responsibility with the least privilege. Additionally, create all new pipelines with a sole
purpose going forward.

## 2.1.2 Ensure all aspects of the pipeline infrastructure and configuration are immutable (Manual)

Level: L1

Use an immutable pipeline orchestrator and ensure that its configuration and all other
aspects of the built environment are immutable, as well.

## 2.1.3 Ensure the build environment is logged (Manual)

Level: L1

Keep logs of the build environment. Also, store the logs in a centralized organizational
log store.
This is automatically done by GitLab and can be retrieved in the paths mentioned in the
audit section.

## 2.1.4 Ensure the creation of the build environment is automated (Manual)

Level: L1

Automate the deployment of the build environment.
In GitLab, build environments are automatically created for each CI/CD pipeline. To
automate a deployment of the build environment, you need to create a CI/CD pipeline
using the gitlab-ci.yml file.

## 2.1.5 Ensure access to build environments is limited (Manual)

Level: L1

Restrict access to the build environment to trusted and qualified users.
In GitLab, viewing environments in private projects is limited to Reporter roles at least
and you must have at least the Developer role to create a new environment
• On the left sidebar, select Search or go to and find your project.
• Select Manage \> Members.
• At the top of the member list, from the dropdown list, select Max role the
members have in the group and descending order.
• Next to the project member you want to remove, select Remove member

## 2.1.6 Ensure users must authenticate to access the build environment (Manual)

Level: L1

Require authentication to access the build environment and disable anonymous access.
In GitLab, viewing environments in private projects is limited to Reporter roles at least
and you must have at least the Developer role to create a new environment. Both
require prior authentication.
• On the left sidebar, select Search or go to and find your project.
• Select Manage \> Members.
• At the top of the member list, from the dropdown list, select Max role the
members have in the group and descending order.
• Next to the project member you want to remove, select Remove member

## 2.1.7 Ensure build secrets are limited to the minimal necessary scope (Manual)

Level: L2

In the gitlab-ci.yml file, review the secrets defined in either a file or in an external secrets
manager and change over permissive scopes to more restrictive ones based on the
required access.

## 2.1.8 Ensure the build infrastructure is automatically scanned for vulnerabilities (Manual)

Level: L1

Ensure security hardening for your build infrastructure.
For a cloud environment, this could include:
• Configuring runner virtual machines in their own network segment
• Blocking SSH access from the Internet to runner virtual machines
• Restricting traffic between runner virtual machines
• Filtering access to cloud provider metadata endpoints
For static host runner, whether bare-metal or virtual machine, you should implement
security best practices for the host operating system:
Malicious code executed in the context of a CI job could compromise the host, so
security protocols can help mitigate the impact. Other points to keep in mind include
securing or removing files such as SSH keys from the host system that may enable an
attacker to access other endpoints in the environment.

## 2.1.9 Ensure default passwords are not used (Manual)

Level: L1

GitLab’s root password can be changed by an administrator using the UI, the
“gitlab:password:reset” rake task, or by using the Rails console.
For each build tool with a default password, change to a unique cryptographically
secure pseudorandom password.

## 2.1.10 Ensure webhooks of the build environment are secured (Manual)

Level: L1

For each webhook in use, change it to secured (over HTTPS).
• In your project or group, on the left sidebar, select Settings \> Webhooks.
• For each webhook, click Edit.
• Ensure the Enable SSL verification checkbox is checked.
• Select Save.

## 2.1.11 Ensure minimum number of administrators are set for the build environment (Manual)

Level: L1

Set the minimum number of administrators in the build environment.
• On the left sidebar, select Search or go to and find your project.
• Select Manage \> Members.
• At the top of the member list, from the dropdown list, select Max role the
members have in the group and descending order.
• Next to the project member you want to remove, select Remove member.

## 2.2.1 Ensure build workers are single-used (Manual)

Level: L1

Create a clean build worker for every pipeline that is being run, or use build platform-
hosted runners, as they typically offer a clean instance for every run.
In GitLab, use Runner SaaS to ensure all of these settings are available by default and
that each job runs in a dedicated VM.

## 2.2.2 Ensure build worker environments and commands are passed and not pulled (Manual)

Level: L1

For each build worker, pass its environment and commands to it instead of pulling it.
1.
Update .gitlab-ci.yml: Amend your .gitlab-ci.yml file to include all
necessary environment variables and configurations directly within the file or
through secure, project-level settings in GitLab. Avoid dynamic fetching of
configurations from external sources during runtime.
2.
Secure Runner Environment: Configure your GitLab Runner environments
(Docker, Kubernetes, VMs, etc.) to use pre-defined images and configurations
that do not require pulling additional settings or scripts during execution. Use
trusted, version-controlled base images and scripts.
3.
Utilize Secure Variables and Templates: Leverage GitLab's features for secure
variables and include templates for common configurations to ensure that
environment settings and commands are passed securely and consistently
across all projects.

## 2.2.3 Ensure the duties of each build worker are segregated (Manual)

Level: L1

To ensure separation of duties, create runners dedicated to a single group or project.
For a group:
• On the left sidebar, select Search or go to and find your group.
• Select Build \> Runners.
• Select New group runner.
• Select the operating system where GitLab Runner is installed.
• In the Tags section, in the Tags field, enter the job tags to specify jobs the runner
can run. If there are no job tags for this runner, select Run untagged.
• Optional. In the Runner description field, add a runner description that displays in
GitLab.
• Optional. In the Configuration section, add additional configurations.
• Select Create runner.
• Follow the on-screen instructions to register the runner from the command line.
When prompted by the command line:
o For the GitLab instance URL, use the URL for your GitLab instance. For
example, if your project is hosted on
gitlab.example.com/yourname/yourproject, your GitLab instance URL is
https://gitlab.example.com.
o For the executor, enter the type of executor. The executor is the
environment where the runner executes the job.
For a project:
• On the left sidebar, select Search or go to and find your project.
• Select Settings \> CI/CD.
• Expand the Runners section.
• Select New project runner.
• Select the operating system where GitLab Runner is installed.
• In the Tags section, in the Tags field, enter the job tags to specify jobs the runner
can run. If there are no job tags for this runner, select Run untagged.
• Optional. In the Runner description field, add a description for the runner that
displays in GitLab.
• Optional. In the Configuration section, add additional configurations.
• Select Create runner.
• Follow the on-screen instructions to register the runner from the command line.
When prompted by the command line:
o For the GitLab instance URL, use the URL for your GitLab instance. For
example, if your project is hosted on
gitlab.example.com/yourname/yourproject, your GitLab instance URL is
https://gitlab.example.com.
o For the executor, enter the type of executor. The executor is the
environment where the runner executes the job.

## 2.2.4 Ensure build workers have minimal network connectivity (Manual)

Level: L1

Limit the network connectivity of build workers, environment, and any other components
to the necessary minimum.
Ensure these configuration measures are in place for your self-managed runners:
• Configuring runner virtual machines in their own network segment
• Blocking SSH access from the Internet to runner virtual machines
• Restricting traffic between runner virtual machines
• Filtering access to cloud provider metadata endpoints

## 2.2.5 Ensure run-time security is enforced for build workers (Manual)

Level: L1

Deploy and enforce a run-time security solution on build workers.

## 2.2.6 Ensure build workers are automatically scanned for vulnerabilities (Manual)

Level: L1

For each build worker, automatically scan its environmental sources, such as docker
image, for vulnerabilities.
• Create a new project.
• Add a Dockerfile file to the project. This Dockerfile contains minimal configuration
required to create a Docker image.
• Create pipeline configuration for the new project to create a Docker image from
the Dockerfile, build and push a Docker image to the container registry, and then
scan the Docker image for vulnerabilities.
• Check for reported vulnerabilities.
• Update the Docker image and scan the updated image.

## 2.2.7 Ensure build workers' deployment configuration is stored in a version control platform (Manual)

Level: L1

Document and store every deployment configuration of build workers in a version
control platform.
• On the left sidebar, select Code \> Repository.
• Above the file list, select the branch you want to commit to. If you’re not sure,
leave master or main. Then select the plus icon () and New file:
• For the Filename, type .gitlab-ci.yml.
• Select Commit changes.

## 2.2.8 Ensure resource consumption of build workers is monitored (Manual)

Level: L1

Set resources consumption monitoring for each build worker.
To learn how to set up a Prometheus server to scrape this HTTP endpoint and make
use of the collected metrics, see Prometheus’s Getting started guide. Once this is done,
the following information will be exposed:
The exposed information includes:
• Runner business logic metrics (e.g., the number of currently running jobs)
• Go-specific process metrics (garbage collection stats, goroutines, memstats,
etc.)
• general process metrics (memory usage, CPU usage, file descriptor usage, etc.)
• build version information

## 2.3.1 Ensure all build steps are defined as code (Manual)

Level: L1

Convert pipeline instructions into code-based syntax and upload them to the
organization's version control platform.
• On the left sidebar, select Code \> Repository.
• Above the file list, select the branch you want to commit to. If you’re not sure,
leave master or main. Then select the plus icon () and New file:
• For the Filename, type .gitlab-ci.yml.
• Select Commit changes.

## 2.3.2 Ensure steps have clearly defined build stage input and output (Manual)

Level: L1

For each build stage, clearly define what is expected for input and output.
• On the left sidebar, select Code \> Repository.
• Ensure the .gitlab-ci.yml file has build stage job input and output clearly defined.

## 2.3.3 Ensure output is written to a separate, secured storage repository (Manual)

Level: L1

For each pipeline that produces output artifacts, write them to a secured storage
repository.
One approach is to activate object storage and use an encrypted S3 bucket (or similar).
Once the storage is configured, these are the steps to activate it for job artifacts:
Linux package (Omnibus):
• Configure the object storage.
• Migrate the artifacts: sudo gitlab-rake gitlab:artifacts:migrate
• Verify that there are no files on disk in the artifacts directory: sudo find
/var/opt/gitlab/gitlab-rails/shared/artifacts -type f | grep -v tmp | wc -l
Self-compiled (source):
• Configure the object storage.
• Migrate the artifacts: sudo -u git -H bundle exec rake gitlab:artifacts:migrate
RAILS_ENV=production
• Verify that there are no files on disk in the artifacts directory: sudo find
/home/git/gitlab/shared/artifacts -type f | grep -v tmp | wc -l

## 2.3.4 Ensure changes to pipeline files are tracked and reviewed (Manual)

Level: L1

For each pipeline file, track changes to it and review them.
• On the left sidebar, select Code \> Repository.
• Above the file list, select the branch you want to commit to. If you’re not sure,
leave master or main. Then select the plus icon () and New file:
• For the Filename, type .gitlab-ci.yml.
• Select Commit changes.

## 2.3.5 Ensure access to build process triggering is minimized (Manual)

Level: L1

For every pipeline in use, grant only the necessary users permission to trigger it.
• On the left sidebar, select Search or go to and find your project.
• Select Settings \> CI/CD.
• Expand Protected environments.
• Select Protect an environment.
• From the Environment list, select the environment you want to protect.
• In the Allowed to deploy list, select the role, users, or groups you want to give
deploy access to. Keep in mind that:
o There are two roles to choose from:
▪ Maintainers: Allows access to all of the project’s users with the
Maintainer role.
▪ Developers: Allows access to all of the project’s users with the
Maintainer and Developer role.
o You can only select groups that are already invited to the project.
o Users must have at least the Developer role to appear in the Allowed to
deploy list.
• In the Approvers list, select the role, users, or groups you want to give deploy
access to. Keep in mind that:
o There are two roles to choose from:
▪ Maintainers: Allows access to all of the project’s users with the
Maintainer role.
▪ Developers: Allows access to all of the project’s users with the
Maintainer and Developer role.
o You can only select groups that are already invited to the project.
o Users must have at least the Developer role to appear in the Approvers
list.
• In the Approval rules section:
o Ensure that this number is less than or equal to the number of members in
the rule.
o See Deployment Approvals for more information about this feature.
• Select Protect.

## 2.3.6 Ensure pipelines are automatically scanned for misconfigurations (Manual)

Level: L1

For each pipeline, set automated misconfiguration scanning.

## 2.3.7 Ensure pipelines are automatically scanned for vulnerabilities (Manual)

Level: L1

For each pipeline, set automated vulnerability scanning.

## 2.3.8 Ensure scanners are in place to identify and prevent sensitive data in pipeline files (Automated)

Level: L2

For every pipeline that is in use, set scanners that will identify and prevent sensitive
data within it.
• On the left sidebar, select Search or go to and find your project.
• Select Build \> Pipeline editor.
• Copy and paste the following to the bottom of the .gitlab-ci.yml file. If an include
line already exists, add only the template line below it.

```text
include:
  - template: Jobs/Secret-Detection.gitlab-ci.yml
```

• Select the Validate tab, then select Validate pipeline. The message Simulation
completed successfully indicates the file is valid.
• Select the Edit tab.
• Optional. In the Commit message text box, customize the commit message. In
the Branch text box, enter the name of the default branch.
• Select Commit changes.

## 2.4.1 Ensure all artifacts on all releases are signed (Manual)

Level: L1

For every artifact in every release, verify that all are properly signed.

## 2.4.2 Ensure all external dependencies used in the build process are locked (Manual)

Level: L1

For all external dependencies being used in pipelines, verify they are locked.
• Go to Code \> Repository in your project
• Review the following files at the root of your repository:
o Gemfiles
o package.jsons
o go.sum
• Ensure the version of the external dependencies corresponds to your internal
policies

## 2.4.3 Ensure dependencies are validated before being used (Manual)

Level: L1

For every dependency used in every pipeline, validate each one.
• On the left sidebar, select Code \> Repository.
• Check if a .gitlab-ci.yml file is at the root of your repository
• Include the following job is included in your .gitlab-ci.yml file:

```text
include:
- template: Jobs/Dependency-Scanning.gitlab-ci.yml
```

• Go to Build \> Pipelines and confirm that the latest pipeline completed
successfully. In the pipeline, dependency scanning runs and the vulnerabilities
are detected automatically.
• Go to Secure \> Vulnerability report.
• Select each of the vulnerabilities by selecting the checkbox in each row.
• Review the recommended solution for each vulnerability and investigate further if
needed.
• From the Set status dropdown list select the relevant option and select Change
status.

## 2.4.4 Ensure the build pipeline creates reproducible artifacts (Manual)

Level: L1

Create build pipelines that produce the same artifact given the same input (for example,
artifacts that do not rely on timestamps).
• On the left sidebar, select Code \> Repository.
• Check if a .gitlab-ci.yml file is at the root of your repository
• To create job artifacts, use the artifacts keyword in your .gitlab-ci.yml file, as in
this example:

```text
pdf:
  script: xelatex mycv.tex
  artifacts:
    paths:
      - mycv.pdf
```

In this example, a job named pdf calls the xelatex command to build a PDF file from the
LaTeX source file, mycv.tex.
The paths keyword determines which files to add to the job artifacts. All paths to files
and directories are relative to the repository where the job was created.

## 2.4.5 Ensure pipeline steps produce a Software Bill of Materials (SBOM) (Manual)

Level: L1

For each pipeline, configure it to produce a Software Bill of Materials on every run.
• On the left sidebar, select Search or go to and find your project.
• Select Build \> Pipeline editor.
• If no .gitlab-ci.yml file exists, select Configure pipeline, then delete the example
content.
• Copy and paste the following to the bottom of the .gitlab-ci.yml file. If an include
line already exists, add only the template line below it.

```text
include:
  - template: Jobs/Dependency-Scanning.gitlab-ci.yml
```

• Select the Validate tab, then select Validate pipeline. The message Simulation
completed successfully confirms the file is valid.
• Select the Edit tab.
• Complete the fields. Do not use the default branch for the Branch field.
• Select the Start a new merge request with these changes checkbox, then select
Commit changes.
• Complete the fields according to your standard workflow, then select Create
merge request.
• Review and edit the merge request according to your standard workflow, then
select Merge.
The CycloneDX SBOMs are:
• Named gl-sbom--.cdx.json.
• Available as job artifacts of the dependency scanning job.
• Saved in the same directory as the detected lock or build files.

## 2.4.6 Ensure pipeline steps sign the Software Bill of Materials (SBOM) produced (Manual)

Level: L1

For each pipeline, configure it to sign its produced Software Bill of Materials on every
run.

## 3.1.1 Ensure third-party artifacts and open-source libraries are verified (Manual)

Level: L1

Set third-party artifacts and open-source libraries to be verified.

## 3.1.2 Ensure Software Bill of Materials (SBOM) is required from all third-party suppliers (Manual)

Level: L1

For every third-party dependency in use, require a Software Bill of Materials from its
supplier.

## 3.1.3 Ensure signed metadata of the build process is required and verified (Manual)

Level: L1

For each artifact in use, require and verify signed metadata of the build process.

## 3.1.4 Ensure dependencies are monitored between open-source components (Manual)

Level: L1

For every repository that is in use, set a dependency scanning and container scanning
tools to detect, prevent, and monitor vulnerabilities in project packages and container
images by performing the following:
1. On GitLab, navigate to the main page of the repository.
2. Configure Dependency Scanning and Container Scanning to run on this project

## 3.1.5 Ensure trusted package managers and repositories are defined and prioritized (Manual)

Level: L1

For each package to be downloaded, configure it to be downloaded from a trusted
source. To view your GitLab package registry and its contents, click on "Deploy" --\>
"Package Registry."

## 3.1.6 Ensure a signed Software Bill of Materials (SBOM) of the code is supplied (Manual)

Level: L1

For every artifact supplied, require and verify a signed Software Bill of Materials from its
supplier.
1. To create an SBOM, you must run a dependency scan.
2. Enable dependency scanning, and an SBOM will be automatically generated for
your project.

## 3.1.7 Ensure dependencies are pinned to a specific, verified version (Manual)

Level: L1

For every dependency in use, pin to a specific version.

## 3.1.8 Ensure all packages used are more than 60 days old (Manual)

Level: L2

If a package used is less than 60 days old, stop using it and find another solution.

## 3.2.1 Ensure an organization-wide dependency usage policy is enforced (Manual)

Level: L1

Enforce policies for dependency usage across the organization.

## 3.2.2 Ensure packages are automatically scanned for known vulnerabilities (Manual)

Level: L1

Enable Dependency scanning in order to automatically scan packages for
vulnerabilities. To enable the analyzer, either:
• Enable Auto DevOps, which includes dependency scanning.
• Edit the .gitlab-ci.yml file manually. Use this method if your .gitlab-ci.yml file is
complex.
• Use a preconfigured merge request.
• Create a scan execution policy that enforces dependency scanning.

## 3.2.3 Ensure packages are automatically scanned for license implications (Manual)

Level: L1

Enable Dependency scanning in order to automatically scan packages for license
implications. To enable the analyzer, either:
• Enable Auto DevOps, which includes dependency scanning.
• Edit the .gitlab-ci.yml file manually. Use this method if your .gitlab-ci.yml file is
complex.
• Use a preconfigured merge request.
• Create a scan execution policy that enforces dependency scanning.

## 3.2.4 Ensure packages are automatically scanned for ownership change (Manual)

Level: L1

Set automatic scanning of packages for ownership change.

## 4.1.1 Ensure all artifacts are signed by the build pipeline itself (Manual)

Level: L2

Sign every artifact produced with the build pipeline that created it. Configure the build
pipeline to sign each artifact.

## 4.1.2 Ensure artifacts are encrypted before distribution (Manual)

Level: L2

Encrypt every artifact before distribution.

## 4.1.3 Ensure only authorized platforms have decryption capabilities of artifacts (Manual)

Level: L2

Grant decryption capabilities of the organization's artifacts only for trusted and
authorized platforms.

## 4.2.1 Ensure the authority to certify artifacts is limited (Manual)

Level: L1

Limit which artifact can be certified by which authority.

## 4.2.2 Ensure number of permitted users who may upload new artifacts is minimized (Manual)

Level: L1

Allow only trusted and qualified users to upload new artifacts and limit them in number.
• On the left sidebar, select Search or go to and find your project.
• Select Manage \> Members.
• At the top of the member list, from the dropdown list, select Max role the
members have in the group and descending order.
• Next to the project member you want to remove, select Remove member.

## 4.2.3 Ensure user access to the package registry utilizes Multi- Factor Authentication (MFA) (Manual)

Level: L2

For each package registry in use, enforce Multi-Factor Authentication as the only way to
authenticate.
• On the left sidebar, at the bottom, select Admin Area.
• Select Settings \> General.
• Expand Sign-in restrictions:
• Select Enforce two-factor authentication to enable this feature.

## 4.2.4 Ensure user management of the package registry is not local (Manual)

Level: L1

For each package registry, use the main authentication server of the organization for
user management and do not manage locally.

## 4.2.5 Ensure anonymous access to artifacts is revoked (Manual)

Level: L1

Changing a project's visibility for artifacts:
• On the left sidebar, select Search or go to and find your project.
• Select Settings \> General.
• Expand Visibility, project features, permissions.
• From the Project visibility dropdown list, select an option. The visibility setting for
a project must be at least as restrictive as the visibility of its parent group.
• Select Save changes.

## 4.2.6 Ensure minimum number of administrators are set for the package registry (Manual)

Level: L1

Set the minimum number of administrators in your package registry. To accomplish this:
For each project that you administer on GitLab, you can see an overview of every team
or person with access to the repository. Provide access to the appropriate people or
teams.

## 4.3.1 Ensure all signed artifacts are validated upon uploading the package registry (Manual)

Level: L1

Validate every artifact with its signature before uploading it to the package registry. It is
recommended to do so automatically.

## 4.3.2 Ensure all versions of an existing artifact have their signatures validated (Manual)

Level: L1

For each artifact, sign and validate each version before uploading or using the artifact.

## 4.3.3 Ensure changes in package registry configuration are audited (Manual)

Level: L1

Audit the changes to the package registry configuration.

## 4.3.4 Ensure webhooks of the repository are secured (Manual)

Level: L1

For each webhook in use, change it to secured (over HTTPS).

## 4.4.1 Ensure artifacts contain information about their origin (Manual)

Level: L1

For each artifact supplied, supply information about its origin. For each artifact in use,
ask for information about its origin.

## 5.1.1 Ensure deployment configuration files are separated from source code (Manual)

Level: L2

Store each deployment configuration file in a dedicated repository separately from
source code.

## 5.1.2 Ensure changes in deployment configuration are audited (Manual)

Level: L1

For each deployment configuration, track and audit changes made to it.

## 5.1.3 Ensure scanners are in place to identify and prevent sensitive data in deployment configuration (Manual)

Level: L1

For each deployment configuration file, set scanners to identify and prevent sensitive
data within it.

## 5.1.4 Limit access to deployment configurations (Manual)

Level: L1

Restrict access to the deployment configuration to trusted and qualified users.

## 5.1.5 Scan Infrastructure as Code (IaC) (Manual)

Level: L2

For every Infrastructure as Code (IaC) instructions file, set scanners to identify and
prevent misconfigurations and insecure instructions.

## 5.1.6 Ensure deployment configuration manifests are verified (Manual)

Level: L1

Verify each deployment configuration manifest in use.

## 5.1.7 Ensure deployment configuration manifests are pinned to a specific, verified version (Manual)

Level: L1

For every deployment configuration manifest in use, pin to a specific version or commit
Secure Hash Algorithm (SHA).

## 5.2.1 Ensure deployments are automated (Manual)

Level: L1

Automate each deployment process of the production environment and application.

## 5.2.2 Ensure the deployment environment is reproducible (Manual)

Level: L1

Adjust the process that deploys the deployment/production environment to build the
same environment each time when the configuration has not changed.

## 5.2.3 Ensure access to production environment is limited (Manual)

Level: L1

Restrict access to the production environment to trusted and qualified users.

## 5.2.4 Ensure default passwords are not used (Manual)

Level: L1

GitLab’s root password can be changed by an administrator using the UI, the
“gitlab:password:reset” rake task, or by using the Rails console.
For each build tool with a default password, change to a unique cryptographically
secure pseudorandom password.
