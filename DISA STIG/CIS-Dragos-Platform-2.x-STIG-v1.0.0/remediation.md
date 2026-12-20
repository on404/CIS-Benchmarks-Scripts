# Remediation steps - CIS Dragos Platform 2.x STIG Benchmark v1.0.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 DRAG-OT-000020 Dragos must configure idle timeouts at 10 minutes. (Manual)

Level: CAT II

Set session timeout configurations.
In the UI, navigate to Admin \>\> SiteStore Management \>\> Advanced Settings.
Click "Configurations".
Set Idle Auto-Logout Minutes to 10.
Set Re-Authenticate User Device (Inactive) to 1h.
Click "Save & Apply".

## 1.2 DRAG-OT-000090 Dragos Platform must use an Identity Provider (IDP) for authentication and authorization processes. (Manual)

Level: CAT II

Configure LDAP.
In the UI, navigate to Admin \>\> SiteStore Management \>\> Authentication Providers.
Next to LDAP/Active Directory, click "ADD PROVIDER".
Fill in the configuration in the "Add New LDAP Provider" form.
Click "Save".

## 1.3 DRAG-OT-000200 The Dragos Platform must display the Standard Mandatory DOD Notice and Consent Banner before granting local or remote access to the system. (Manual)

Level: CAT II

Configure the Dragos Platform to display the Standard Mandatory DOD Notice and
Consent Banner before granting access to the system:
1. Log in to the SiteStore or Sensor via SSH.
2. Input "config banner pre_login" into the CLI.
3. Input the banner text shown below, pressing "Enter" after each line. Press config
appl CTRL-D to save the text or CTRL-C to quit without saving.
4. Apply the banner by executing the following:

```text
5. config apply
```

The banner must be formatted in accordance with applicable DOD policy. Use the
following verbiage for operating systems that can accommodate banners of 1300
characters:

```text
"You are accessing a U.S. Government (USG) Information System (IS) that is provided for USG-authorized use only.
By using this IS (which includes any device attached to this IS), you consent to the following conditions:
- The USG routinely intercepts and monitors communications on this IS for purposes including, but not limited to, penetration testing, COMSEC monitoring, network operations and defense, personnel misconduct (PM), law enforcement (LE), and counterintelligence (CI) investigations.
- At any time, the USG may inspect and seize data stored on this IS.
- Communications using, or data stored on, this IS are not private, are subject to routine monitoring, interception, and search, and may be disclosed or used for any USG-authorized purpose.
- This IS includes security measures (e.g., authentication and access controls) to protect USG interests--not for your personal benefit or privacy. - Notwithstanding the above, using this IS does not constitute consent to PM, LE or CI investigative searching or monitoring of the content of privileged communications, or work product, related to personal representation or services by attorneys, psychotherapists, or clergy, and their assistants. Such communications and work product are private and confidential. See User Agreement for details."
```

Use the following verbiage for operating systems that have severe limitations on the
number of characters that can be displayed in the banner:

```text
"I've read & consent to terms in IS user agreem't."
```

## 1.4 DRAG-OT-000220 The publicly accessible Dragos Platform application must display the Standard Mandatory DOD Notice and Consent Banner before granting access to Dragos Platform. (Manual)

Level: CAT II

1. Download the following script and put it in the /root directory on the sitestore
where the DOD Banner is to be applied (see below).
2. Run the script with the following syntax: python3
DOD_Banner_Config_Utility.py, and go to the sitestore login page to verify
the banner is present.
3. Schedule the cron with the following syntax to ensure the change survives
reboots:

```text
5 * * * * python3 /root/DOD_Banner_Config_Utility.py --persist-banner DOD_Banner_Config_Utility.py
Utility: import os, json, sys, time
# Created by bdudley@dragos.com to assist with Dragos STIG implementation
# specifically related to DoD Banner for web UI before login
os.chdir("/root")
# version compatibility check
if 'Platform Version: 2.4.' not in os.popen("dragoscmd version").read():
    print("This version of the Dragos platform is incompatible with this script.")
    exit()
DOD_BANNER_JS = "alert('You are accessing a U.S. Government (USG) Information System (IS) that is provided for USG-authorized use only.\\nBy using this IS (which includes any device attached to this IS), you consent to the following conditions:\\n-The USG routinely intercepts and monitors communications on this IS for purposes including, but not limited to, penetration testing, COMSEC monitoring, network operations and defense, personnel misconduct (PM), law enforcement (LE), and counterintelligence (CI) investigations.\\n-At any time, the USG may inspect and seize data stored on this IS.\\n-Communications using, or data stored on, this IS are not private, are subject to routine monitoring, interception, and search, and may be disclosed or used for any USG-authorized purpose.\\n-This IS includes security measures (e.g., authentication and access controls) to protect USG interests--not for your personal benefit or privacy.\\n-Notwithstanding the above, using this IS does not constitute consent to PM, LE or CI investigative searching or monitoring of the content of privileged communications, or work product, related to personal representation or services by attorneys, psychotherapists, or clergy, and their assistants. Such communications and work product are private and confidential. See User Agreement for details.');"
fstream = open('banner.js', 'w')
fstream.write(DOD_BANNER_JS)
fstream.close()
# get the platform-ui container id
platformui = os.popen("kubectl get pods | grep platform-ui | grep -v platform-ui-logger | awk '{print $1}'").read().strip()
BANNER_DIR = '/usr/share/nginx/html/source/'
HTML_DIR = '/usr/share/nginx/html/'
if "--restore-defaults" in sys.argv:
    print("Restoring to default, no banner.")
    os.system("kubectl -n dragos-sitestore cp ./index.html.bak "+platformui+":"+HTML_DIR+"index.html")
    print("Done, reload the page to test changes.")
    exit()
# this will check periodically to make sure the banner changes persisted, and re-apply them if not
if "--persist-banner" in sys.argv:
    # check the current settings
    current_html = os.popen("curl -k https://localhost").read()
    if "./source/banner.js" in current_html:
        print("Banner is currently set, taking no action.")
        exit()
    else:
        fstream = open("banner.log", "a")
        fstream.write("["+time.ctime().replace("  ", "")+"] banner was not set, setting banner now.\n")
        fstream.close()
    # put the banner js file in the appropriate directory
    os.system("kubectl -n dragos-sitestore cp ./banner.js "+platformui+":"+BANNER_DIR+"banner.js")
    # update the current version of index.html in the pod
    os.system("kubectl -n dragos-sitestore cp ./index.html.patched "+platformui+":"+HTML_DIR+"index.html")
    exit()
# is the sitestore up and running?
if "System is ready." not in os.popen("dragoscmd system k3s status").read():
    print("System is not ready, wait until all pods are started before configuring banner.")
    exit()
# is there a backup of the old index.html file
if os.path.exists('index.html.bak') == False:
    print("Creating an index.html backup...")
    os.system("kubectl -n dragos-sitestore cp "+platformui+":"+HTML_DIR+"index.html ./index.html.bak")
    print("Done.")
# put the banner js file in the appropriate directory
os.system("kubectl -n dragos-sitestore cp ./banner.js "+platformui+":"+BANNER_DIR+"banner.js")
# perform appropriate patching on the index.html backup
fstream = open("index.html.bak", "r")
html = fstream.read()
fstream.close()
original = '<script nonce="**CSP_NONCE**" type="module" crossorigin' replacement = '<script src="./source/banner.js" nonce="**CSP_NONCE**"></script><script nonce="**CSP_NONCE**" type="module" crossorigin'
fstream = open("index.html.patched", "w")
fstream.write(html.replace(original, replacement))
fstream.close()
# update the current version of index.html in the pod
os.system("kubectl -n dragos-sitestore cp ./index.html.patched "+platformui+":"+HTML_DIR+"index.html")
print("Banner configuration changes complete, reload the login page (or logout) to see the popup.  If the formatting for the popup needs to be adjusted, make the changes in the banner block above and re-run this script.")
print("\nUse the below format to create a cron that makes the banner persist through reboots:\n\n*/5 * * * * python3 /root/DOD_Banner_Config_Utility.py --persist-banner\n\n")
```

## 1.5 DRAG-OT-000240 The Dragos Platform must only allow local administrative and service user accounts. (Manual)

Level: CAT II

Remove users except the UI Administrator and DragOS CLI Service Account.
While logged in to the Dragos Platform with a user account with administrative
privileges, navigate to Admin \>\> User Management \>\> Users.
Click the kebab menu next to the user and select "Delete User".
Click "DELETE" in the verification window.

## 1.6 DRAG-OT-000370 The Dragos Platform must have notification and audit services installed. (Manual)

Level: CAT II

If a notification does not appear, install KP-CW-24-001. This knowledge pack will add
this and other notifications relevant to the STIG to the Dragos Platform.
To add Knowledge Pack:
While logged in to the Dragos Platform with a user account with administrative
privileges, navigate to Admin \>\> SiteStore Management \>\> Knowledge Packs.
Locate all STIG-KP_Plus Knowledge Pack(s).
Click "Deploy" button next to the Knowledge Pack(s).
Fill in the form and click "DEPLOY".

## 1.7 DRAG-OT-000490 The Dragos Platform must be configured to send backup audit records. (Manual)

Level: CAT II

Create Syslog server and Rule.
1. Create a Syslog server on a third-party device. The steps may vary depending on
the chosen Syslog server software.
2. Create a syslog server output in the Dragos UI.
Navigate to Admin \>\> Integrations.
Click "LAUNCH" in the Syslog section.
Click "ADD NEW SERVER".
Enter third-party server information, select TLS or mTLS in the protocol
dropdown, and click "NEXT". Note: This step may require TLS certificate
generation.
Input Message Template.
Click "SAVE".
3. Create a rule.
Navigate to Notification \>\> RULES Tab.
Click "NEW RULE".
Fill in Name and Processing Order.
Select For Rule Criteria:

```text
If ANY of the following - "Notification Type" "Equals" "System"
Action = Send Syslog (third-party server)
```

Click "SAVE".

## 1.8 DRAG-OT-000500 The Dragos Platform must have disk encryption enabled on a virtual machines (VMs). (Manual)

Level: CAT II

If Dragos is running on an appliance, this check is Not Applicable.
If the hypervisor is using full disk encryption, this check is Not Applicable.
LUKS (Linux Unified Key Setup):
During the installation process, most Linux distributions provide an option to encrypt the
disk. Select this option to set up encryption.
To encrypt an existing installation, use tools such as cryptsetup to set up encryption
manually. Here is a general guide:
Execute the following (Replace /dev/sdX with the appropriate device name):

```text
sudo cryptsetup luksFormat /dev/sdX
sudo cryptsetup open /dev/sdX encrypted_disk
sudo mkfs.ext4 /dev/mapper/encrypted_disk
sudo mount /dev/mapper/encrypted_disk /mnt
```

## 1.9 DRAG-OT-000520 Dragos Platforms must limit privileges and not allow the ability to run shell. (Manual)

Level: CAT I

Uninstall shell environment:
Log in to the Dragos Platform CLI.
Execute the following command:

```text
run ushell
```

Once this is done, users cannot initiate communications outside low threshold (nonuser
configurable) ICMP packets. Nonsigned installation packages cannot be added to the
Dragos Platform. This command removes the shell from the Platform; it cannot be
reinstalled without installing Dragos Platform from baseline images.

## 1.10 DRAG-OT-000610 Dragos must allow only the individuals appointed by the information system security manager (ISSM) to have full admin rights to the system. (Manual)

Level: CAT II

Provide the list of individuals assigned by the ISSM to be members of the admin role to
the Dragos administrator.
Provide the list of individuals assigned by the ISSM to be members of the admin role to
the LDAP administrator to add to the LDAP group mapped to the admin role.
Create user accounts and assign the admin role for users provided in the lists.

## 1.11 DRAG-OT-000650 The Dragos Platform must configure local password policies. (Manual)

Level: CAT II

Change password configurations.
In the UI, navigate to Admin \>\> SiteStore Management \>\> Authentication Providers.
Click "EDIT" in the Local Authentication section.
Change the fields to the following settings:
• Password Expiration = 2 months or less
• Password Reuse Limit = 5 or less
• Minimum Length = 15 or greater
• Uppercase and lowercase letters = Checked
• Special characters = Checked
• Numeric characters = Checked
Click "SAVE".

## 1.12 DRAG-OT-001010 Dragos must use FIPS-validated encryption and hashing algorithms to protect the confidentiality and integrity of application configuration files and user-generated data stored or aggregated on the device. (Manual)

Level: CAT II

If using Dragos hardware, this check is Not Applicable.
Configuring FIPS compliance in a virtual environment involves enabling settings or
options that enforce the use of only FIPS-approved cryptographic algorithms and
modules. The exact steps may vary depending on the virtualization platform being used
(e.g., VMware, Hyper-V, VirtualBox) or the cloud service provider being used (e.g.,
AWS, Azure). Here is a general guide on how to configure FIPS compliance in a virtual
environment:
Review Documentation:
• Start by reviewing the documentation provided by the virtualization platform or
cloud service provider. Check for information on FIPS compliance and how to
enable it within the environment.
Enable FIPS Mode:
• Many virtualization platforms offer an option to enable FIPS mode. Depending on
the platform, this option may be found in the settings or configuration menu.
Update Software:
• Ensure the virtualization software and any guest operating systems are up to
date. Some updates may include patches or changes related to FIPS
compliance.
Configure Security Policies:
• Check if there are specific security policies or configurations related to FIPS
compliance that need to be set within the virtual environment. This could include
policies related to encryption, authentication, or other security-related settings.
Test Configuration:
• After enabling FIPS mode and configuring any necessary settings, perform
testing to ensure that only FIPS-approved cryptographic algorithms are being
used within the virtual environment. Test various cryptographic operations to
verify compliance.

## 1.13 DRAG-OT-001190 The Dragos Platform must notify system administrators and information system security officer (ISSO) of local account activity. (Manual)

Level: CAT II

1. If a notification does not appear, install KP-CW-24-001. This knowledge pack will
add this and other notifications relevant to the STIG to the Dragos Platform.
o Adding Knowledge Pack:
While logged in to the Dragos Platform with administrative privileges,
navigate to Admin \>\> SiteStore Management \>\> Knowledge Packs.
▪ Locate all STIG-KP_Plus Knowledge Pack(s).
▪ Click "Deploy" button next to the Knowledge Pack(s).
▪ Fill in the form and click "DEPLOY".
2. If a notification appears but is not received by the aggregate/syslog server,
ensure there is a rule to trigger a syslog export in the "Notifications" applet of the
Dragos Platform. If not, create one.
o To create a rule, navigate to Notification \>\> RULES Tab.
o Create two Attributes.
▪ Click "NEW RULE".
▪ Fill in Name and Processing Order.
▪ Click "ADD ATTRIBUTE" in the "If ANY of the following"
block

```text
Type = "Detected By"
Select Operation = "Equals"
Select Value = "Authentication to the Dragos Platform"
```

▪ Click "ADD ATTRIBUTE" in the "If ANY of the following"
block

```text
Type = "Detected By"
Select Operation = "Equals"
Select Value = "User Account Activity"
```

▪ In the "THEN perform the following actions block:
▪ Click "ADD ACTION"

```text
Action = Send Syslog (third-party server)
```

▪ Click "SAVE".

## 1.14 DRAG-OT-001430 Dragos Platform must allocate audit record storage retention length. (Manual)

Level: CAT II

In the UI, navigate to Admin \>\> SiteStore Management \>\> Advanced Settings.
Set "Deleted Retention Days" and "Source Data Retention Days" (length in days) in
accordance with organization-defined audit record storage requirements.
Click "Save & Apply".

## 1.15 DRAG-OT-001630 The Syslog client must use TCP connections. (Manual)

Level: CAT II

Changing UDP ports to TCP ports and using TCP instead involves modifying the
configuration of the application or service that uses UDP for communication.
Modify the syslog client configuration to specify TCP instead of UDP. This may involve
changing port numbers or selecting TCP as the communication protocol.
After making the necessary changes, restart the application or service to apply the new
configuration settings. This ensures that the syslog client starts using TCP ports instead
of UDP ports.

## 1.16 DRAG-OT-001750 Dragos Platform must accept the DOD CAC or other PKI credential for identity management and personal authentication. (Manual)

Level: CAT II

Configure an SSO proxy service using LDAP to provide PKI credentials.

## 1.17 DRAG-OT-001910 The Dragos Platform must only allow the use of DOD PKI established certificate authorities for verification of the establishment of protected sessions. (Manual)

Level: CAT II

Change Certificate via GUI.
In the UI, navigate to Admin \>\> SiteStore Management \>\> Advanced Settings.
Click "Change Certificate".
Fill in the correct fields and either upload or insert the certificate.
Click "Save & Apply".

## 1.18 DRAG-OT-002120 The Dragos Platform must alert the information system security officer (ISSO), information system security manager (ISSM), and other individuals designated by the local organization when events are detected that indicate a compromise or potential for compromise. (Manual)

Level: CAT II

1. Configure Servers.
o If using Syslog Server:
▪ Create a Syslog server on a third-party device.
▪ The steps may vary depending on the chosen Syslog server
software. Refer to 2.3.x Dragos Platform Syslog Integration Guide
in the Customer Portal for additional help.
o Create a syslog server output in the Dragos UI.
▪ Navigate to Admin \>\> Integrations.
▪ Click "LAUNCH" in the Syslog section.
▪ Click "ADD NEW SERVER".
▪ Enter third-party server information and click "NEXT".
▪ Input Message Template.
▪ Click "SAVE".
2. Creating System Rules:
o Navigate to Notification \>\> RULES Tab.
▪ Click "NEW RULE".
▪ Fill in Name and Processing Order.
o Create two Attributes.
▪ Click "ADD ATTRIBUTE" in the "If ANY of the following" block:

```text
Type = "Notification Type"
Select Operation = "Equals"
Select Value = "System"
```

▪ Click "ADD ATTRIBUTE" in the "If ANY of the following" block:

```text
Type = "Notification Type"
Select Operation = "Equals"
Select Value = "System failure"
```

o In the "THEN perform the following actions block:
▪ Click "ADD ACTION".

```text
Action = "Send ()"
```

o Click "SAVE".

## 1.19 DRAG-OT-002480 Before establishing a network connection with a Network Time Protocol (NTP) server, Dragos Platform must authenticate using a bidirectional, cryptographically based authentication method that uses a FIPS-validated Advanced Encryption Standard (AES) cipher block algorithm to authenticate with the NTP server. (Manual)

Level: CAT II

Configure NTP Server.
Log in to the Dragos Platform CLI.
Execute the following command:

```text
config ntp server add ["SERVER_NAME"]
```
