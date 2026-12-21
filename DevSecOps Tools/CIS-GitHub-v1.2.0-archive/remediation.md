# Remediation steps - CIS GitHub Benchmark v1.2.0 (archived)

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1.1 Ensure any changes to code are tracked in a version control platform (Manual)

Level: L1

Upload existing code projects to a dedicated Github organization and repositories and
create an identity for each active team member who might contribute or need access to
it.

## 1.1.2 Ensure any change to code can be traced back to its associated task (Manual)

Level: L1

Use a task management system to manage tasks as the starting point for each code
change. Whether it is a new feature, bug fix, or security fix - all should originate from a
dedicated task (ticket) in your organization's task management system. These tasks
should also be linked to the code changes themselves in a way that is easy to follow:
from code to task, and from task back to code.

## 1.1.3 Ensure any change to code receives approval of two strongly authenticated users (Automated)

Level: L1

For every code repository in use, perform the next steps to require two approvals from
the specific code repository team in order to push new code to the code base:
1. On GitHub, navigate to the main page of the repository.
2. Under your repository name, click Settings.
3. In the "Code and automation" section of the sidebar, click Branches.
4. Next to "Branch protection rules", verify that there is at least one rule for your
main branch. If there is, click Edit to its right. If there isn't, click Add rule.
5. If you added the rule, under "Branch name pattern", type the branch name or
pattern you want to protect.
6. Check Require a pull request before merging and Require approvals, and set
Required number of approvals before merging to 2.
7. Click Create or Save changes.

## 1.1.4 Ensure previous approvals are dismissed when updates are introduced to a code change proposal (Manual)

Level: L1

For each code repository in use, perform the next steps to enforce dismissal of given
approvals to code change suggestions if those suggestions were updated:
1. On GitHub, navigate to the main page of the repository.
2. Under your repository name, click Settings.
3. In the "Code and automation" section of the sidebar, click Branches.
4. Next to "Branch protection rules", verify that there is at least one rule for your
main branch. If there is, click Edit to its right. If there isn't, click Add rule.
5. If you added the rule, under "Branch name pattern", type the branch name or
pattern you want to protect.
6. Select Require pull request reviews before merging and then Dismiss stale
pull request approvals when new commits are pushed.
7. Click Create or Save changes.

## 1.1.5 Ensure there are restrictions on who can dismiss code change reviews (Manual)

Level: L1

For each code repository in use, perform the next steps to restrict dismissal of code
changes reviews unless it is necessary:
1. On GitHub, navigate to the main page of the repository.
2. Under your repository name, click Settings.
3. In the "Code and automation" section of the sidebar, click Branches.
4. Next to "Branch protection rules", verify that there is at least one rule for your
main branch. If there is, click Edit to its right. If there isn't, click Add rule.
5. If you added the rule, under "Branch name pattern", type the branch name or
pattern you want to protect.
6. Select Require pull request reviews before merging and Restrict who can
dismiss pull request reviews.
7. Do not add any user or team unless it is obligatory. If it is obligatory, carefully
select the users or teams whom you trust with the ability to dismiss code change
reviews.
8. Click Create or Save changes.

## 1.1.6 Ensure code owners are set for extra sensitive code or configuration (Manual)

Level: L1

In every code repository create a CODEOWNERS file in the root, docs/, or .github/
directory of the repository. In the file, specify codeowners for the .github/workflows/
directory atleast. Specify organization members you trust. For example:

```text
.github/workflows/ @user1 @user2
```

## 1.1.7 Ensure code owner's review is required when a change affects owned code (Manual)

Level: L1

For every code repository in use, perform the following steps to require code owners'
approvals for each change proposal related to code they own:
1. On GitHub, navigate to the main page of the repository.
2. Under your repository name, click Settings.
3. In the "Code and automation" section of the sidebar, click Branches.
4. Next to "Branch protection rules", verify that there is at least one rule for your
main branch. If there is, click Edit to its right. If there isn't, click Add rule.
5. If you add the rule, under "Branch name pattern", type the branch name or
pattern you want to protect.
6. Select Require pull request reviews before merging and Require review
from Code Owners.
7. Click Create or Save changes.

## 1.1.8 Ensure inactive branches are periodically reviewed and removed (Manual)

Level: L1

For each code repository in use, review existing Git branches and remove those which
have not been active for a period of time by performing the following:
1. On GitHub.com, navigate to the main page of the repository.
2. Above the list of files, click Branches.
3. Use the navigation at the top of the page to view the Stale branches. The Stale
view shows all branches that no one has committed to in the last three months,
ordered by the branches with the oldest commits first.
4. For each branch listed, either delete it by clicking the trash bin icon, or find the
valid reason it still exists.
You can perform the next steps to prevent pull request branches from becoming stale
branches:
1. On GitHub.com, navigate to the main page of the repository.
2. Under your repository name, click Settings.
3. Under "Pull Requests", select Automatically delete head branches.

## 1.1.9 Ensure all checks have passed before merging new code (Manual)

Level: L1

For each code repository in use, require all status checks to pass before permitting a
merge of new code by performing the following:
1. On GitHub.com, navigate to the main page of the repository.
2. Under your repository name, click Settings.
3. In the "Code and automation" section of the sidebar, click Branches.
4. Next to "Branch protection rules", check if there is a rule for your main branch. If
there is, click Edit to its right. If there isn't, click Add rule.
5. If you add the rule, under "Branch name pattern", type the branch name or
pattern you want to protect.
6. Select Require status checks to pass before merging.
7. Click Create or Save changes.

## 1.1.10 Ensure open Git branches are up to date before they can be merged into code base (Manual)

Level: L1

For each code repository in use, enforce a policy to only allow merging open branches if
they are current with the latest change from their original repository by performing the
following:
1. On GitHub.com, navigate to the main page of the repository.
2. Under your repository name, click Settings.
3. In the "Code and automation" section of the sidebar, click Branches.
4. Next to "Branch protection rules", verify that there is at least one rule for your
main branch. If there is, click Edit to its right. If there isn't, click Add rule.
5. If you add the rule, under "Branch name pattern", type the branch name or
pattern you want to protect.
6. Select Require status checks to pass before merging and Require branches
to be up to date before merging.
7. Click Create or Save changes.

## 1.1.11 Ensure all open comments are resolved before allowing code change merging (Manual)

Level: L2

For each code repository in use, require open comments to be resolved before the
relevant code change can be merged by performing the following:
1. On GitHub.com, navigate to the main page of the repository.
2. Under your repository name, click Settings.
3. In the "Code and automation" section of the sidebar, click Branches.
4. Next to "Branch protection rules", verify that there is at least one rule for your
main branch. If there is, click Edit to its right. If there isn't, click Add rule.
5. If you add the rule, under "Branch name pattern", type the branch name or
pattern you want to protect.
6. Select Require conversation resolution before merging.
7. Click Create or Save changes.

## 1.1.12 Ensure verification of signed commits for new changes before merging (Manual)

Level: L2

For each repository in use, enforce the branch protection rule of requiring signed
commits, and make sure only signed commits are capable of merging by performing the
following:
1. On GitHub.com, navigate to the main page of the repository.
2. Under your repository name, click Settings.
3. In the "Code and automation" section of the sidebar, click Branches.
4. Next to "Branch protection rules", verify that there is at least one rule for your
main branch. If there is, click Edit to its right. If there isn't, click Add rule.
5. If you add the rule, under "Branch name pattern", type the branch name or
pattern you want to protect.
6. Select Require signed commits.
7. Click Create or Save changes.

## 1.1.13 Ensure linear history is required (Manual)

Level: L2

For every code repository in use, perform the following steps to require linear history
and/or allow only rebase merge and squash merge:
1. On GitHub, navigate to the main page of the repository.
2. Under your repository name, click Settings.
3. In the "Code and automation" section of the sidebar, click Branches.
4. Next to "Branch protection rules", verify that there is at least one rule for your
main branch. If there is, click Edit to its right. If there isn't, click Add rule.
5. If you add the rule, under "Branch name pattern", type the branch name or
pattern you want to protect.
6. Select Require linear history.
7. Click Create or Save changes.

## 1.1.14 Ensure branch protection rules are enforced for administrators (Manual)

Level: L1

For every code repository in use, enforce branch protection rules on administrators as
well, by performing the following:
1. On GitHub, navigate to the main page of the repository.
2. Under your repository name, click Settings.
3. In the "Code and automation" section of the sidebar, click Branches.
4. Next to "Branch protection rules", verify that there is at least one rule for your
main branch. If there is, click Edit to its right. If there isn't, click Add rule.
5. If you add the rule, under "Branch name pattern", type the branch name or
pattern you want to protect.
6. Select Do not allow bypassing the above settings.
7. Click Create or Save changes.

## 1.1.15 Ensure pushing or merging of new code is restricted to specific individuals or teams (Manual)

Level: L2

For every code repository in use, allow only trusted and responsible users to push or
merge new code by performing the following:
1. On GitHub, navigate to the main page of the repository.
2. Under your repository name, click Settings.
3. In the "Code and automation" section of the sidebar, click Branches.
4.Next to "Branch protection rules", verify that there is at least one rule for your
main branch. If there is, click Edit to its right. If there isn't, click Add rule.
4. If you add the rule, under "Branch name pattern", type the branch name or
pattern you want to protect.
5. Select Restrict who can push to matching branches and choose trusted and
responsible users and teams who will have the permission to do so.
6. Click Create or Save changes.

## 1.1.16 Ensure force push code to branches is denied (Manual)

Level: L1

For each repository in use, block the option to "Force Push" code by performing the
following:
Ensure that Trunk / Long-standing branches are protected by Policies and submitted to
PR while applying the 4-eyes approach
1. On GitHub, navigate to the main page of the repository.
2. Under your repository name, click Settings.
3. In the "Code and automation" section of the sidebar, click Branches.
4. Next to "Branch protection rules", verify that there is at least one rule for your
main branch. If there is, click Edit to its right. If there isn't, click Add rule.
5. If you add the rule, under "Branch name pattern", type the branch name or
pattern you want to protect.
6. Uncheck Allow force pushes.
7. Click Create or Save changes.

## 1.1.17 Ensure branch deletions are denied (Manual)

Level: L1

For each repository that is being used, block the option to delete protected branches by
performing the following:
1. On GitHub, navigate to the main page of the repository.
2. Under your repository name, click Settings.
3. In the "Code and automation" section of the sidebar, click Branches.
4. Next to "Branch protection rules", verify that there is at least one rule for your
main branch. If there is, click Edit to its right. If there isn't, click Add rule.
5. If you add the rule, under "Branch name pattern", type the branch name or
pattern you want to protect.
6. Uncheck Allow deletions.
7. Click Create or Save changes.

## 1.1.18 Ensure any merging of code is automatically scanned for risks (Manual)

Level: L1

For every repository in use, enforce risk scanning on every pull request by performing
the following:
1. On GitHub.com, navigate to the main page of the repository.
2. Under your repository name, click Actions.
3. If the repository already has at least one workflow set up and running, click New
workflow and go to step 5. If there are currently no workflows configured for the
repository, go to the next step.
4. Scroll down to the "Security" category and click Configure under the workflow
you want to configure or click View all to see all available security workflows.
5. On the right pane of the workflow page, click Documentation and follow the on-
screen instructions to tailor the workflow to your needs.

## 1.1.19 Ensure any changes to branch protection rules are audited (Manual)

Level: L1

Use the audit log to audit changes in branch protection rules by performing the
following:
1. In the top right corner of GitHub.com, click your profile photo, then click Your
organizations.
2. Next to the organization, click Settings.
3. In the "Archives" section of the sidebar, click Logs, then click Audit log.
4. Use the action qualifier in your query and look for protected_branch category.
Ensure every action is reasonable and secure and investigate if not.

## 1.1.20 Ensure branch protection is enforced on the default branch (Manual)

Level: L1

Perform the following to enforce branch protection on the main branch:
1. On GitHub.com, navigate to the main page of the repository.
2. Under your repository name, click Settings.
3. In the "Code and automation" section of the sidebar, click Branches.
4. Next to "Branch protection rules", click Add rule.
5. Under "Branch name pattern", type the branch name or pattern you want to
protect. Ensure it applies to the main branch name.
6. Configure policies you want.
7. Click Create.

## 1.2.1 Ensure all public repositories contain a SECURITY.md file (Manual)

Level: L1

Enforce that each public repository has a SECURITY.md file by performing the
following:
1. On GitHub.com, navigate to the main page of the repository.
2. Under the repository name, click Security.
3. In the left sidebar, click Security policy.
4. Click Start setup.
5. In the new SECURITY.md file, add information about supported versions of your
project and how to report a vulnerability.
6. At the bottom of the page, type a commit message.
7. Below the commit message fields, choose to create a new branch for your
commit and then create a pull request.
8. Click Propose file change.

## 1.2.2 Ensure repository creation is limited to specific members (Manual)

Level: L1

Restrict repository creation to trusted users and teams only by performing the following:
1. In the top right corner of GitHub.com, click your profile photo, then click Your
organizations.
2. Next to the organization, click Settings.
3. In the "Access" section of the sidebar, click Member privileges.
4. Under "Repository creation", unselect both options - Public and Private.
5. Click Save.

## 1.2.3 Ensure repository deletion is limited to specific users (Manual)

Level: L1

Enforce repository deletion by a few trusted and responsible users only by performing
either of the following steps:
If Your organizations \> Settings \> Access \> Member privileges \> Allow members to
delete or transfer repositories for this organization is selected, allow only trusted
members to have admin privileges:
1. In every repository, on GitHub.com, navigate to the main page of the repository.
2. Under your repository name, click Settings and then in the "Access" section of
the sidebar, click Collaborators & teams.
3. Under "Manage access" use the dropdown Role menu to filter and search for
admin members. Change their role by clicking the Role dropdown next to the
username until there are only two trusted and qualified users with admin
privileges.
If it is not selected, allow only trusted users to become an organization owner:
1. In the top right corner of GitHub.com, click your profile photo, then click Your
organizations.
2. Click the name of your organization and under your organization name, click
People.
3. You will see a list of the people in your organization. Click Role and select
Owners. Check every member you want to change permissions to. Above the list
of members, use the drop-down menu and click Change role and choose
Member \> change role. Do that until there are only a few trusted and qualified
users with organization owner privileges.
In any case, only members with administrator or organization owner privileges can
delete repositories, regardless of your setting.

## 1.2.4 Ensure issue deletion is limited to specific users (Manual)

Level: L1

Restrict issue deletion to a few trusted and responsible users only by performing either
of the following steps:
If Your organizations \> Settings \> Access \> Member privileges \> Allow members to
delete issues for this organization is selected, allow only trusted members to have
admin privileges:
1. In every repository, on GitHub.com, navigate to the main page of the repository.
2. Under your repository name, click Settings and then in the "Access" section of
the sidebar, click Collaborators & teams.
3. Under "Manage access" use the dropdown Role menu to filter and search for
admin members. Change their role by clicking the Role dropdown next to the
username until there are only two trusted and qualified users with admin
privileges.
If it is not selected, allow only trusted users to become an organization owner:
1. In the top right corner of GitHub.com, click your profile photo, then click Your
organizations.
2. Click the name of your organization and under your organization name, click
People.
3. You will see a list of the people in your organization. Click Role and select
Owners. Check every member you want to change permissions to. Above the list
of members, use the drop-down menu and click Change role and choose
Member \> change role. Do that until there are only a few trusted and qualified
users with organization owner privileges.
In any case, only members with administrator or organization owner privileges can
delete issues, regardless of your setting.

## 1.2.5 Ensure all copies (forks) of code are tracked and accounted for (Manual)

Level: L1

Track forks and examine them by performing the following on a regular basis:
1. On GitHub.com, navigate to the main page of the repository.
2. Under your repository name, click Insights.
3. In the left sidebar, click Forks.
4. Examine the forks listed there.

## 1.2.6 Ensure all code projects are tracked for changes in visibility status (Manual)

Level: L1

Track every change in project visibility and investigate if suspicious behavior occurs, by
performing the following regularly:
1. In the top right corner of GitHub.com, click your profile photo, then click Your
organizations.
2. Next to the organization, click Settings.
3. In the "Archives" section of the sidebar, click Logs, then click Audit log.
4. Use the repo qualifier in your query and look for access category. Ensure every
change is reasonable and secure and investigate if it is not.

## 1.2.7 Ensure inactive repositories are reviewed and archived periodically (Manual)

Level: L1

Perform the following to review all inactive repositories and archive them periodically:
1. In the top right corner of GitHub.com, click your profile photo, then click Your
organizations.
2. Click on your organization name and then on repositories.
3. Ensure every repository listed has been active in the last 3 to 6 months. Every
repository that isn't active you should either review or archive by performing the
next steps:
1. On GitHub.com, navigate to the main page of the repository.
2. Under your repository name, click Settings.
3. Under "Danger Zone", click Archive this repository.
4. Read the warnings.
5. Type the name of the repository you want to archive.
6. Click I understand the consequences, archive this repository.

## 1.3.1 Ensure inactive users are reviewed and removed periodically (Manual)

Level: L2

If you have GitHub Enterprise Cloud, perform the following:
1. In the top-right corner of GitHub.com, click your profile photo, then click Your
enterprises.
2. In the list of enterprises, click the enterprise you want to view.
3. In the enterprise account sidebar, click Compliance.
4. To download your Dormant Users (beta) report as a CSV file, under "Other", click
Download.
5. Find the users listed in the file under Your organizations \> your organization \>
People and select them.
6. Click Remove from organization and Remove members.

## 1.3.2 Ensure team creation is limited to specific members (Manual)

Level: L1

For every organization, limit team creation to specific, trusted users by performing the
following:
1. In the top right corner of GitHub.com, click your profile photo, then click Your
organizations.
2. Next to the organization, click Settings.
3. In the "Access" section of the sidebar, click Member privileges.
4. Under "Team creation rules", deselect Allow members to create teams.
5. Click Save.

## 1.3.3 Ensure minimum number of administrators are set for the organization (Manual)

Level: L1

Set the minimum number of administrators in your organization by performing the
following:
1. In the top right corner of GitHub, click your profile photo, then click Your profile.
2. On the left side of your profile page, under "Organizations", click the icon for your
organization.
3. Under your organization name, click People.
4. In the Role drop-down, choose Owners.
5. Select the person or people you'd like to remove from owner role.
6. Above the list of members, use the drop-down menu and click Change role.
7. Select Member, then click Change role.

## 1.3.4 Ensure Multi-Factor Authentication (MFA) is required for contributors of new code (Manual)

Level: L2

For each repository in use, enforce Multi-Factor Authentication is the only way to
authenticate for contributors, by doing the following:
1. In the top right corner of GitHub.com, click your profile photo, then click Your
organizations.
2. Next to the organization, click Settings.
3. In the "Security" section of the sidebar, click Authentication security.
4. Under "Authentication", select Require two-factor authentication for everyone
in your organization, then click Save.

## 1.3.5 Ensure the organization is requiring members to use Multi- Factor Authentication (MFA) (Manual)

Level: L2

For every organization that exists in your GitHub platform, enforce Multi-Factor
Authentication and define it as the only way to authenticate, by doing the following:
1. In the top right corner of GitHub.com, click your profile photo, then click Your
organizations.
2. Next to the organization, click Settings.
3. In the "Security" section of the sidebar, click Authentication security.
4. Under "Authentication", select Require two-factor authentication for everyone
in your organization, then click Save.
5. If prompted, read the information about members and outside collaborators who
will be removed from the organization. Type your organization's name to confirm
the change, then click Remove members & require two-factor authentication.

## 1.3.6 Ensure new members are required to be invited using company-approved email (Manual)

Level: L2

For each organization, allow only users with company-approved email to be invited. If a
user was invited without company-approved email, perform the following:
1. In the top right corner of GitHub.com, click your profile photo, then click Your
organizations.
2. Click the name of your organization and under your organization name, click
People.
3. On the People tab, click Invitations. Next to the username or email address of
the person whose invitation you'd like to cancel, click Edit invitation.
4. To cancel the user's invitation to join your organization, click Cancel invitation.

## 1.3.7 Ensure two administrators are set for each repository (Manual)

Level: L2

For every repository in use, set two administrators by performing the following:
1. On GitHub, navigate to the main page of the repository.
2. Under your repository name, click Settings.
3. In the "Access" section of the sidebar, click Collaborators & teams.
4. Under Manage access, find the team or person whose you'd like to revoke
admin permissions, then select the Role drop-down and click a new role.

## 1.3.8 Ensure strict base permissions are set for repositories (Manual)

Level: L1

Set strict base permissions for the organization repositories with the next steps:
1. In the top right corner of GitHub.com, click your profile photo, then click Your
organizations.
2. Next to the organization, click Settings.
3. In the "Access" section of the sidebar, click Member privileges.
4. Under "Base permissions", use the drop-down to select new base permissions -
"Read" or "None".
5. Review the changes. To confirm, click Change default permission to
PERMISSION.

## 1.3.9 Ensure an organization’s identity is confirmed with a “Verified” badge (Manual)

Level: L2

Only if you have an enterprise account, verify the organization's domains and secure a
"Verified" badge next to its name by performing the following:
1. In the top-right corner of GitHub.com, click your profile photo, then click Your
enterprises.
2. In the list of enterprises, click the enterprise you want to view. Then in the
enterprise account sidebar, click Settings.
3. Under "Settings", click Verified & approved domains.
4. Click Add a domain.
5. In the domain field, type the domain you'd like to verify, then click Add domain.
6. Follow the instructions under Add a DNS TXT record to create a DNS TXT
record with your domain hosting service. Wait for your DNS configuration to
change, which may take up to 72 hours. You can confirm your DNS configuration
has changed by running the dig command on the command line, replacing
ENTERPRISE-ACCOUNT with the name of your enterprise account, and
example.com with the domain you'd like to verify. You should see your new TXT
record listed in the command output.

```text
dig _github-challenge-ENTERPRISE-ACCOUNT.DOMAIN-NAME +nostats +nocomments +nocmd TXT
```

7. After confirming your TXT record is added to your DNS, follow steps one through
three above to navigate to your enterprise account's approved and verified
domains.
8. To the right of the domain that's pending verification, click the 3-dots, then click
Continue verifying. Click Verify.
9. Optionally, after the "Verified" badge is visible on your organizations' profiles,
delete the TXT entry from the DNS record at your domain hosting service.

## 1.3.10 Ensure Source Code Management (SCM) email notifications are restricted to verified domains (Manual)

Level: L2

Only if you have an enterprise account, restrict Source Code Management email
notifications to approved domains only by performing the following:
1. In the top-right corner of GitHub.com, click your profile photo, then click Your
enterprises.
2. In the list of enterprises, click the enterprise you want to view. Then in the
enterprise account sidebar, click Settings.
3. Under "Settings", click Verified & approved domains.
4. Under "Notification preferences", select Restrict email notifications to only
approved or verified domains.
5. Click Save.

## 1.3.11 Ensure an organization provides SSH certificates (Manual)

Level: L2

Only if you have an enterprise account, deploy an SSH Certificate Authority server and
configure it to provide an SSH certificate with which to sign keys by performing the
following:
1. In the top right corner of GitHub.com, click your profile photo, then click Your
organizations.
2. Next to the organization, click Settings.
3. In the "Security" section of the sidebar, click Authentication security.
4. To the right of "SSH Certificate Authorities", click New CA.
5. Under "Key," paste your public SSH key.
6. Click Add CA.
7. Click Save.

## 1.3.12 Ensure Git access is limited based on IP addresses (Manual)

Level: L2

Only if you have an enterprise account, create an IP allowlist and forbid all other IPs
from accessing the source code by performing the following:
1. In the top right corner of GitHub.com, click your profile photo, then click Your
organizations.
2. Next to the organization, click Settings.
3. In the "Security" section of the sidebar, click Authentication security.
4. At the bottom of the "IP allow list" section, enter an IP address, or a range of
addresses in CIDR notation. Optionally, enter a description of the allowed IP
address or range.
5. Click Add.
6. After that, under "IP allow list", select Enable IP allow list.
7. Click Save.

## 1.3.13 Ensure anomalous code behavior is tracked (Manual)

Level: L1

For every repository in use, track and investigate anomalous code behavior and activity.

## 1.4.1 Ensure administrator approval is required for every installed application (Manual)

Level: L1

Require an administrator approval for every installed application:
a. For GitHub Apps, you are compliant by default. That is because by default only
organization owners and administrators can install them.
b. For OAuth Apps, perform the following:
1. In the top right corner of GitHub.com, click your profile photo, then click Your
organizations.
2. Next to the organization, click Settings.
3. In the "Third-party Access" section of the sidebar, click OAuth application
policy.
4. Under "Third-party application access policy", click Setup application access
restrictions.
5. After you review the information about third-party access restrictions, click
Restrict third-party application access.

## 1.4.2 Ensure stale applications are reviewed and inactive ones are removed (Manual)

Level: L1

Review all stale applications and periodically remove them.

## 1.4.3 Ensure the access granted to each installed application is limited to the least privilege needed (Manual)

Level: L1

Grant permissions to applications by the "least privilege" principle, meaning the lowest
possible permission necessary:
a. For GitHub Apps, perform the following:
1. In the top right corner of GitHub.com, click your profile photo, then click Your
organizations.
2. Next to the organization, click Settings.
3. In the "Integrations" section of the sidebar, click GitHub Apps.
4. Next to every GitHub App, click Configure.
5. Review the GitHub App's permissions and repository access. Edit the
permissions granted to the least possible. For example, restrict the number of
repositories the App can access.
6. Click Save.

## 1.4.4 Ensure only secured webhooks are used (Manual)

Level: L1

Perform the following to secure all webhooks used(over HTTPS):
1. Navigate to your organization or repository and select Settings.
2. Select Webhooks on the side menu.
3. Find the webhooks that starts with 'http' and not 'https'.
4. Ensure the endpoint (URL) of the webhook listens to secured port (443) and uses
certificate.
5. Click Edit.
6. Change the payload URL to https and ensure Enable SSL verification is
checked.
7. Click Update webhook.

## 1.5.1 Ensure scanners are in place to identify and prevent sensitive data in code (Manual)

Level: L2

For every repository in use, designate scanners to identify and prevent sensitive data in
code by performing the following (enterprise only):
1. On GitHub.com, navigate to the main page of the repository.
2. Under your repository name, click Settings.
3. In the "Security" section of the sidebar, click Code security and analysis.
4. Scroll down to the bottom of the page and click Enable for secret scanning.

## 1.5.2 Ensure scanners are in place to secure Continuous Integration (CI) pipeline instructions (Manual)

Level: L2

Set a CI instructions scanning tool to identify and prevent misconfigurations and
insecure instructions and scans all CI pipelines.

## 1.5.3 Ensure scanners are in place to secure Infrastructure as Code (IaC) instructions (Manual)

Level: L2

For every repository that holds IaC instructions files, set a scanning tool to identify and
prevent misconfigurations and insecure instructions.

## 1.5.4 Ensure scanners are in place for code vulnerabilities (Manual)

Level: L2

For every repository that is in use, set a scanning tool to identify and prevent code
vulnerabilities by performing the following:
1. On GitHub.com, navigate to the main page of the repository.
2. Under the repository name, click Security.
3. To the right of "Code scanning alerts", click Set up code scanning.
4. Under "Get started with code scanning", click Set up this workflow on a workflow
of your choice.
5. To customize how code scanning scans your code, edit the workflow.
6. Use the Start commit drop-down and type a commit message.
7. Choose whether you'd like to commit directly to the default branch or create a
new branch and start a pull request.
8. Click Commit new file or Propose new file.

## 1.5.5 Ensure scanners are in place for open-source vulnerabilities in used packages (Manual)

Level: L2

Set scanners that will monitor, identify, and prevent open-source vulnerabilities in
packages by performing the following:
1. In the top right corner of GitHub.com, click your profile photo, then click Your
organizations.
2. Next to the organization, click Settings. In the "Security" section of the sidebar,
click Code security and analysis.
3. Under "Code security and analysis", to the right of Dependabot alerts, click
Disable all or Enable all.
4. Check the Enable by default for new repositories option and then click Enable
Dependabot alerts.
It is also recommended to use another additional solution for package scanning
because GitHub doesn't always recognize the vulnerabilities.

## 1.5.6 Ensure scanners are in place for open-source license issues in used packages (Manual)

Level: L2

Designate a license scanning tool to identify open-source license problems and fix them
and scan every package you use.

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

Keep logs of the build environment. For example, use the .buildinfo file for Debian build
workers. Also, store the logs in a centralized organizational log store.

## 2.1.4 Ensure the creation of the build environment is automated (Manual)

Level: L1

Automate the deployment of the build environment.

## 2.1.5 Ensure access to build environments is limited (Manual)

Level: L1

Restrict access to the build environment to trusted and qualified users.

## 2.1.6 Ensure users must authenticate to access the build environment (Manual)

Level: L1

Require authentication to access the build environment and disable anonymous access.

## 2.1.7 Ensure build secrets are limited to the minimal necessary scope (Manual)

Level: L2

For each build tool, review the secrets defined and their permissions scope and change
over permissive scopes to more restrictive ones based on the required access.

## 2.1.8 Ensure the build infrastructure is automatically scanned for vulnerabilities (Manual)

Level: L1

Set an automated vulnerability scanning for your build infrastructure.

## 2.1.9 Ensure default passwords are not used (Manual)

Level: L1

For each build tool, change the default password.

## 2.1.10 Ensure webhooks of the build environment are secured (Manual)

Level: L1

For each webhook in use, change it to secured (over HTTPS).

## 2.1.11 Ensure minimum number of administrators are set for the build environment (Manual)

Level: L1

Set the minimum number of administrators in the build environment.

## 2.2.1 Ensure build workers are single-used (Manual)

Level: L1

Create a clean build worker for every pipeline that is being run, or use build platform-
hosted runners, as they typically offer a clean instance for every run.

## 2.2.2 Ensure build worker environments and commands are passed and not pulled (Manual)

Level: L1

For each build worker, pass its environment and commands to it instead of pulling it.

## 2.2.3 Ensure the duties of each build worker are segregated (Manual)

Level: L1

For each build worker, limit its responsibility to one duty.

## 2.2.4 Ensure build workers have minimal network connectivity (Manual)

Level: L1

Limit the network connectivity of build workers, environment, and any other components
to the necessary minimum.

## 2.2.5 Ensure run-time security is enforced for build workers (Manual)

Level: L1

Deploy and enforce a run-time security solution on build workers.

## 2.2.6 Ensure build workers are automatically scanned for vulnerabilities (Manual)

Level: L1

For each build worker, automatically scan its environmental sources, such as docker
image, for vulnerabilities.

## 2.2.7 Ensure build workers' deployment configuration is stored in a version control platform (Manual)

Level: L1

Document and store every deployment configuration of build workers in a version
control platform.

## 2.2.8 Ensure resource consumption of build workers is monitored (Manual)

Level: L1

Set reources consumption monitoring for each build worker.

## 2.3.1 Ensure all build steps are defined as code (Manual)

Level: L1

Convert pipeline instructions into code-based syntax and upload them to the
organization's version control platform.

## 2.3.2 Ensure steps have clearly defined build stage input and output (Manual)

Level: L1

For each build stage, clearly define what is expected for input and output.

## 2.3.3 Ensure output is written to a separate, secured storage repository (Manual)

Level: L1

For each pipeline that produces output artifacts, write them to a secured storage
repository.

## 2.3.4 Ensure changes to pipeline files are tracked and reviewed (Manual)

Level: L1

For each pipeline file, track changes to it and review them.

## 2.3.5 Ensure access to build process triggering is minimized (Manual)

Level: L1

For every pipeline in use, grant only the necessary users permission to trigger it.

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

## 2.4.1 Ensure all artifacts on all releases are signed (Manual)

Level: L1 , L2

For every artifact in every release, verify that all are properly signed.

## 2.4.2 Ensure all external dependencies used in the build process are locked (Manual)

Level: L1

For all external dependencies being used in pipelines, verify they are locked.

## 2.4.3 Ensure dependencies are validated before being used (Manual)

Level: L1

For every dependency used in every pipeline, validate each one.

## 2.4.4 Ensure the build pipeline creates reproducible artifacts (Manual)

Level: L1

Create build pipelines that produce the same artifact given the same input (for example,
artifacts that do not rely on timestamps).

## 2.4.5 Ensure pipeline steps produce a Software Bill of Materials (SBOM) (Manual)

Level: L1

For each pipeline, configure it to produce a Software Bill of Materials on every run.

## 2.4.6 Ensure pipeline steps sign the Software Bill of Materials (SBOM) produced (Manual)

Level: L1

For each pipeline, configure it to sign its produced Software Bill of Materials on every
run.

## 3.1.1 Ensure third-party artifacts and open-source libraries are verified (Manual)

Level: L1

Verify every GitHub action (building block of a GitHub workflow) in use by performing
the following:
1. In the top right corner of GitHub.com, click your profile photo, then click Your
organizations.
2. Next to the organization, click Settings.
3. In the left sidebar, click Actions, then click General.
4. Under "Policies", check Allow OWNER, and select non-OWNER, actions and
reusable workflows, and then Allow actions created by GitHub.
5. Click Save.
Alternatively, perform the following for each repository where GitHub actions are used:
1. On GitHub.com, navigate to the main page of the repository.
2. Under your repository name, click Settings.
3. In the left sidebar, click Actions, then click General.
4. Under "Actions permissions", check Allow OWNER, and select non-OWNER,
actions and reusable workflows, and then Allow actions created by GitHub.
5. Click Save.

## 3.1.2 Ensure Software Bill of Materials (SBOM) is required from all third-party suppliers (Manual)

Level: L1

For every third-party dependency in use, require a Software Bill of Materials from its
supplier.

## 3.1.3 Ensure signed metadata of the build process is required and verified (Manual)

Level: L1

For each artifact in use, require and verify signed metadata of the build process.

## 3.1.4 Ensure dependencies are monitored between open-source components (Manual)

Level: L1

For each open-source component, monitor its dependencies.

## 3.1.5 Ensure trusted package managers and repositories are defined and prioritized (Manual)

Level: L1

For each package to be downloaded, configure it to be downloaded from a trusted
source.

## 3.1.6 Ensure a signed Software Bill of Materials (SBOM) of the code is supplied (Manual)

Level: L1

For every artifact supplied, require and verify a signed Software Bill of Materials from its
supplier.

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

Set automatic scanning of packages for vulnerabilities.

## 3.2.3 Ensure packages are automatically scanned for license implications (Manual)

Level: L1

Set automatic package scanning for license implications.

## 3.2.4 Ensure packages are automatically scanned for ownership change (Manual)

Level: L1

Set automatic scanning of packages for ownership change.

## 4.1.1 Ensure all artifacts are signed by the build pipeline itself (Manual)

Level: L2

Sign every artifact produced with the build pipeline that created it. Configure the build
pipeline to sign each artifact.
Steps from GitHub Documentation:
You can follow the steps below to sign artifacts in GitHub actions. The trick involves
loading in your private key into GitHub Actions using the gpg command-line commands.
Export your gpg private key from the system that you have created it. Find your key-id
(using gpg --list-secret-keys --keyid-format=long) Export the gpg secret key to an ASCII
file using gpg --export-secret-keys -a \> secret.txt Edit secret.txt using a plain text editor,
and replace all newlines with a literal "\n" until everything is on a single line Set up
GitHub Actions secrets Create a secret called OSSRH_GPG_SECRET_KEY using the
text from your edited secret.txt file (the whole text should be in a single line) Create a
secret called OSSRH_GPG_SECRET_KEY_PASSWORD containing the password for
your gpg secret key Create a GitHub Actions step to install the gpg secret key Add an
action similar to:

```text
- id: install-secret-key
  name: Install gpg secret key
  run: |
    cat <(echo -e "${{ secrets.OSSRH_GPG_SECRET_KEY }}") | gpg --batch --import
    gpg --list-secret-keys --keyid-format LONG
```

Verify that the secret key is shown in the GitHub Actions logs You can remove the
output from list secret keys if you are confident that this action will work, but it is better
to leave it in there Bring it all together, and create a GitHub Actions step to publish Add
an action similar to:

```text
- id: publish-to-central
  name: Publish to Central Repository
  env:
    MAVEN_USERNAME: ${{ secrets.OSSRH_USERNAME }}
    MAVEN_PASSWORD: ${{ secrets.OSSRH_TOKEN }}
  run: |
    mvn \
      --no-transfer-progress \
      --batch-mode \
      -Dgpg.passphrase=${{ secrets.OSSRH_GPG_SECRET_KEY_PASSWORD }} \
      clean deploy
```

After a couple of hours, verify that the artifact got published to The Central Repository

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

## 4.2.3 Ensure user access to the package registry utilizes Multi- Factor Authentication (MFA) (Manual)

Level: L2

For each package registry in use, enforce Multi-Factor Authentication as the only way to
authenticate.

## 4.2.4 Ensure user management of the package registry is not local (Manual)

Level: L1

For each package registry, use the main authentication server of the organization for
user management and do not manage locally.

## 4.2.5 Ensure anonymous access to artifacts is revoked (Manual)

Level: L1

Changing a repository's visibility
1. On your GitHub Enterprise Server instance, navigate to the main page of the
repository.
2. Under your repository name, click Settings
3. Under "Danger Zone", to the right of to "Change repository visibility", click
Change visibility.
4. Select a visibility.
5. Choose
• Mark private
• Make Internal
6. To verify that you're changing the correct repository's visibility, type the name of
the repository you want to change the visibility of.

## 4.2.6 Ensure minimum number of administrators are set for the package registry (Manual)

Level: L1

Set the minimum number of administrators in your package registry.
To accomplish this:
For each repository that you administer on GitHub, you can see an overview of every
team or person with access to the repository. From the overview, choose Manage
access and provide access to the appropriate people or teams.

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

For each deployment tool, change the password.
