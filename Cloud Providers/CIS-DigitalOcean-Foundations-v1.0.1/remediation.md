# Remediation steps - CIS DigitalOcean Foundations Benchmark v1.0.1

Text between `<` and `>` is a placeholder to replace with your own value.

## 2.1 Ensure Secure Sign In for Teams is Enabled (Manual)

Level: L1

1. To require secure sign-in for a team, first switch to the team in the Control Panel
https://cloud.digitalocean.com/. Click the profile icon in the top right to open the
drop-down menu, click Switch Teams, then click the name of team you want to
update.
2. In the left menu of the control panel, click Settings to go to the team
settings page [https://cloud.digitalocean.com/account/team]
(https://cloud.digitalocean.com/account/team). In the Secure sign-in section,
click Enable.
3. In the window that opens, click Enable Secure Sign-In. This notifies all
team members via email that secure sign-in is now required.
If your DigitalOcean account doesn’t use a secure sign-in, you are then prompted to
update your sign-in method.
Similarly, when a team member without an accepted sign-in method tries to access the
team, they are prompted to update their sign-in method to regain access to the team.
This prevents team members from accessing the team until they switch to Google or
GitHub or enable 2FA on their DigitalOcean account.

## 2.2 Ensure Two Factor Authentication for all Accounts/ Teams is Enabled (Manual)

Level: L1

1. Log in to the Control Panel https://cloud.digitalocean.com/ and click the profile
icon in the top right corner.
2. In the menu that opens, click My Account to go to your My Account page.
Then, in the Two-factor authentication section, click Set Up 2FA.
3. When you click the Set Up 2FA button, the Set up two factor
authentication window opens on the Choose Methodstep. You need to
choose your authentication method: either using an authentication app or using
SMS.
Using an Authentication App (Recommended)
Authenticator apps like Google Authenticator, Authy, 1Password, Microsoft
Authenticator, and Duo are small, free mobile applications used to generate
security codes. They work globally and are more secure than SMS because they
don’t transmit the security codes across the network.
When you choose this method, you need to scan the provided QR code using the
authenticator app on your phone or tablet. This links your device to your
DigitalOcean account.
If you’re unable to scan the QR code, click the Try this instead link directly
underneath it to get a numerical code which you can enter manually. Follow the
directions in your specific authenticator app to enter the code, then enter the PIN
that the app gives you in the space provided. Once you’ve entered the PIN, the
app links with your DigitalOcean account.
Once your DigitalOcean account and 2FA app are linked, when you log in to
DigitalOcean, you need to open the app and enter the code provided in the
control panel to finish logging in.
Some authenticator apps have features like backups and syncing to help you
restore access to the app if you lose your device. We recommend using these
features for added reliability.
Using SMS
If you select SMS, your mobile carrier must be able to deliver a text message,
which means you need mobile signal or an internet connection. This may be
inconvenient when traveling internationally. In addition, because SMS messages
are vulnerable to being intercepted by hackers, they’re not as secure as an app.
However, using SMS for 2FA still provides much stronger security for your
account than not enabling 2FA at all.
When you select SMS, you are prompted for the phone number. You cannot use
VoIP or Telephony telephone numbers from services like Google Voice or Ooma.
Once you enter the code, DigitalOcean sends a code via SMS. When you receive
it, enter the code to link your phone and your account. From then on, you receive
codes via SMS to enter into the control panel to complete your login.
4. Once you’ve configured your primary method for 2FA, you need to add a backup
method. This is how you can regain access to your account if your 2FA device is
lost or stolen. You can use backup codes or an authenticator app. We
recommend using backup codes.
Backup Codes (Recommended)
Backup codes act like a second password, so store them in a secure place that
you can access without your phone.
Backup codes are visible on-screen when you enable 2FA. You can also
download a .txt file called digitalocean_backupcodes.txt.
Backup codes are single use, so it can be helpful to delete or cross out a backup
code once you use it. If you only have a few valid backup codes left, you can
generate more. When you regenerate backup codes, any remaining codes from
before are no longer valid.
Authenticator App
You can use an authenticator app like Google Authenticator or Duo as your
backup solution.
We do not recommend this because it is phone-based, and only selectable as a
backup option if you select SMS as your primary 2FA solution. In the scenario
where you can’t access your SMS messages and need to use a backup method,
your phone might not be a valid option to use due to whatever is preventing SMS
access.
For this reason, we recommend using an authenticator app as your primary 2FA
method with backup codes.

## 2.3 Ensure SSH Keys are Audited (Automated)

Level: L1

Add SSH Keys to a Team
Using the Control Panel
1. Log in to the Control Panel and switch to the team you want to use.
2. In the left menu, click Settings, then click the Security tab to go to the team
security settings page.
3. In the SSH Keys section, click Add SSH Key to open the New SSH key
window.
4. Copy your public key into the Public Key field. It’s safe to freely share your
public SSH keys because you cannot recreate a private key using a public key.
You can only use a public key to validate the user who holds the associated
private key.
5. Enter a name in the Key Name field, which lets you identify this key in the
Control Panel. We recommend using the name of the machine you copied the
public key from.
6. Finally, click Add SSH Key to add the key to your team.
Using the API or CLI
CLI
1. Install doctl, the official DigitalOcean CLI.
2. Create a personal access token and save it for use with doctl.
3. Use the token to grant doctl access to your DigitalOcean account.

```text
doctl auth init
```

4. Finally, run

```text
doctl compute ssh-key create
```

Basic usage looks like this, but you can read the usage docs for more details:

```text
doctl compute ssh-key create <key-name> [flags]
```

API
1. Create a personal access token and save it for use with the API.
2. Send a POST request to https://api.digitalocean.com/v2/account/keys.
cURL
Using cURL:

```text
curl -X POST \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $DIGITALOCEAN_TOKEN" \
  -d '{"name":"My SSH Public Key","public_key":"ssh-rsa AEXAMPLEaC1yc2EAAAADAQABAAAAQQDDHr/jh2Jy4yALcK4JyWbVkPRaWmhck3IgCoeOO3z1e2dBowLh64QAM+Qb72pxekALga2oi4GvT+TlWNhzPH4V example"}' \
  "https://api.digitalocean.com/v2/account/keys"
```

Go
Using Godo, the official DigitalOcean API client for Go:

```text
import (
    "context"
    "os"
    "github.com/digitalocean/godo"
)
func main() {
    token := os.Getenv("DIGITALOCEAN_TOKEN")
    client := godo.NewFromToken(token)
    ctx := context.TODO()
    createRequest := &godo.KeyCreateRequest{
        Name:      "My SSH Public Key",
        PublicKey: "ssh-rsa AEXAMPLEaC1yc2EAAAADAQABAAAAQQDDHr/jh2Jy4yALcK4JyWbVkPRaWmhck3IgCoeOO3z1e2dBowLh64QAM+Qb72pxekALga2oi4GvT+TlWNhzPH4V example",
    }
    transfer, _, err := client.Keys.Create(ctx, createRequest)
}
```

Ruby
Using DropletKit, the official DigitalOcean API client for Ruby:

```text
require 'droplet_kit'
token = ENV['DIGITALOCEAN_TOKEN']
client = DropletKit::Client.new(access_token: token)
ssh_key = DropletKit::SSHKey.new(
  name: 'My SSH Public Key',
  public_key: 'ssh-rsa AEXAMPLEaC1yc2EAAAADAQABAAAAQQDDHr/jh2Jy4yALcK4JyWbVkPRaWmhck3IgCoeOO3z1e2dBowLh64QAM+Qb72pxekALga2oi4GvT+TlWNhzPH4V example'
)
client.ssh_keys.create(ssh_key)
```

Python
Using PyDo, the official DigitalOcean API client for Python:

```text
import os
from pydo import Client
client = Client(token=os.environ.get("DIGITALOCEAN_TOKEN"))
req = {
  "public_key": "ssh-rsa AEXAMPLEaC1yc2EAAAADAQABAAAAQQDDHr/jh2Jy4yALcK4JyWbVkPRaWmhck3IgCoeOO3z1e2dBowLh64QAM+Qb72pxekALga2oi4GvT+TlWNhzPH4V example",
  "name": "My SSH Public Key"
}
resp = client.ssh_keys.create(body=req)
```

Remove SSH Keys from a Team with the Control Panel
1. Log in to the Control Panel and switch to the team you want to use.
2. In the left menu, click Settings, then click the Security tab to go to the
team security settings page. The SSH keys section lists any keys already added
to the team.
3. In the (…) menu next to each key in the table, you can edit the key or delete it
entirely. Deleting an SSH key from a team only removes the ability to create new
Droplets with that key already added. It does not remove that SSH key from any
Droplet’s SSH configuration.
Please refer to the following sources for additional information on working with SSH
keys on DigitalOcean:
1. SSH Essentials: Working with SSH Servers, Clients, and Keys
2. Understanding the SSH Encryption and Connection Process

## 2.4 Ensure a Distribution List is used as the Team Contact Email (Manual)

Level: L1

1. Create a distribution email list according to your email service provider’s
instructions.
2. Log in to the Control Panel.
3. Select Settings.
4. Find Team Contact Email in the Team tab and select Edit.
5. Change the email address to the distribution list email address.
6. Select Update.

## 3.1 Ensure Legacy Tokens are Replaced with Scoped Tokens (Manual)

Level: L1

This process requires knowledge of any associated scripts, services, or applications
that use the legacy token.
1. Log in to your Control Panel.
2. Navigate to API in the lower left hand corner.
3. Locate the Tokens tab.
4. Review your tokens. If a token has no scopes or only broad read/write access
and was created before March 31, 2023, it is a legacy token.
5. Select Generate New Token and follow the guidance in our How to Create a
Personal Access Token documentation.
6. Apply the new scoped token to the scripts and applications to which the legacy
token was applied.
7. Once the scoped token has been applied, delete the legacy token.

## 3.2 Ensure Access Tokens Do Not Have Over-Provisioned Scopes (Manual)

Level: L1

This process requires knowledge of internal access controls.
1. Log in to your Control Panel.
2. Navigate to API then Tokens.
3. Review the scope of your tokens in accordance with your internal access
controls.
4. If a token’s scope is not in accordance with your internal access controls, select
Generate New Token.
5. Create the token in accordance with your internal access controls.
6. Apply the newly generated token to scripts and/or applications associated with
the out of scope token.
7. Delete the out of scope token.

## 3.3 Ensure OAuth and Authorized Third-Party Applications are Appropriate (Automated)

Level: L1

1. Log in to your Control Panel.
2. Select API and click the OAuth tab.
3. Delete the OAuth applications you no longer use or cannot identify.
4. Select API and click the Authorized Applications tab.
5. Delete the OAuth applications you no longer use or cannot identify.

## 4.1 Ensure Role-Based Access Controls are Implemented (Manual)

Level: L1

Inviting New Members
If an Owner needs to invite additional team members to a team, they can do so through
the following steps:
1. From the Team Settings page, click the Invite Members button to go to the
Invite Team Members page.
2. Enter the email addresses of the team members you want to invite
3. Choose the role you want each new team member to have when they join the
team
4. Optionally; but, as a best practice, require secure sign-in if it isn’t already enabled
for your Team
Follow Up with Existing Members who haven’t Joined the Team
When someone has not accepted their invitation to the team, the Status column lists
them as “Pending.” The (…) menu on the far right for pending team members has two
options:
• Resend email: Sends the invitation to join the team again.
• Cancel invite: Revokes the invitation to join the team.
Change Team Members’ Roles
If a team member is assigned a role no longer congruent with their needs, the role
should be changed through the following steps:
1. From the Team Settings page, locate the team members’ name in the
Membership table and select the (...) at the far right.
2. Select Change Role.
Select the role which matches the team members’ needs.
When an Owner changes someone else’s role to Owner, the original owner receives an
email with a link to confirm the change. After the original Owner confirms the change,
the invited Owner receives an email invitation to accept the new role.
Remove Team Members
If an Owner needs to remove a team member from the team or the team member
wishes to leave the team, the following steps should be followed:
1. From the Team Settings page, locate the team members’ name in the
Membership table and select the (...) at the far right
2. Owners: Select Remove from team
3. Team members: Select Leave team

## 5.1 Ensure Security History is Reviewed Regularly (Manual)

Level: L1

Security History is a native feature to the DigitalOcean Control Panel; there is no
remediation procedures.
