# Remediation steps - CIS Apple macOS 15.0 Sequoia Cloud-tailored Benchmark v1.0.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 Ensure All Apple-provided Software Is Current (Automated)

Level: L1

Run the following command to verify what packages need to be installed:

```text
% /usr/bin/sudo /usr/sbin/softwareupdate -l
```

The output will include the following:
Software Update found the following new or updated software:
Run the following command to install all the packages that need to be updated:
To install all updates run the command:

```text
% /usr/bin/sudo /usr/sbin/softwareupdate -i -a
```

Or run the following command to install individual packages:

```text
% /usr/bin/sudo /usr/sbin/softwareupdate -i '<package name>'
```

Note: If one of the software updates listed includes Action: restart, then you must
attach the -R flag to force a system restart. If the system update is complete but no
restart occurs, then the system is in an unknown state that requires a future restart. It is
advised to run updates and forced restarts during system downtime and not while in
active use.
example:

```text
% /usr/bin/sudo /usr/sbin/softwareupdate -l
Software Update Tool
Finding available software
Software Update found the following new or updated software:
* Label: ProVideoFormats-2.2.7
        Title: Pro Video Formats, Version: 2.2.7, Size: 9693KiB, Recommended: YES,
* Label: Command Line Tools for Xcode-15.0
        Title: Command Line Tools for Xcode, Version: 15.0, Size: 721962KiB,
Recommended: YES,
% /usr/bin/sudo /usr/sbin/softwareupdate -i 'ProVideoFormats-2.2.7'
Software Update Tool
Finding available software
Attempting to quit apps: (
    "com.apple.Compressor"
)
Waiting for user to quit any relevant apps
Successfully quit all apps
Downloaded Pro Video Formats
Installing Pro Video Formats
Done with Pro Video Formats
Done.
```

In the above example, if a restart was required, the command to remediate would be
/usr/bin/sudo /usr/sbin/softwareupdate -i 'ProVideoFormats-2.2.7' -R

## 1.2 Ensure Auto Update Is Enabled (Automated)

Level: L1

Run the following command to enable auto update:

```text
% /usr/bin/sudo /usr/bin/defaults write /Library/Preferences/com.apple.SoftwareUpdate AutomaticCheckEnabled -bool true
```

## 1.3 Ensure Download New Updates When Available Is Enabled (Automated)

Level: L1

Run the following command to enable auto update:

```text
% /usr/bin/sudo /usr/bin/defaults write /Library/Preferences/com.apple.SoftwareUpdate AutomaticDownload -bool true
```

## 1.4 Ensure Install of macOS Updates Is Enabled (Automated)

Level: L1

Run the following command to to enable automatic checking and installing of macOS
updates:

```text
% /usr/bin/sudo /usr/bin/defaults write /Library/Preferences/com.apple.SoftwareUpdate AutomaticallyInstallMacOSUpdates -bool TRUE
```

## 1.5 Ensure Install Application Updates from the App Store Is Enabled (Automated)

Level: L1

Run the following command to turn on App Store auto updating:

```text
% /usr/bin/sudo /usr/bin/defaults write /Library/Preferences/com.apple.commerce AutoUpdate -bool TRUE
```

## 1.6 Ensure Install Security Responses and System Files Is Enabled (Automated)

Level: L1

Run the following commands to enable automatic checking of system data files and
security updates:

```text
% /usr/bin/sudo  /usr/bin/defaults write /Library/Preferences/com.apple.SoftwareUpdate ConfigDataInstall -bool true
% /usr/bin/sudo  /usr/bin/defaults write /Library/Preferences/com.apple.SoftwareUpdate CriticalUpdateInstall -bool true
```

## 2.1.1 Ensure Firewall Is Enabled (Automated)

Level: L1

Run the following command to enable the firewall:

```text
% /usr/bin/sudo /usr/bin/defaults write /Library/Preferences/com.apple.alf globalstate -int <value>
```

For the \<value\>, use either 1, specific services, or 2, essential services only.

## 2.1.2 Ensure Firewall Stealth Mode Is Enabled (Automated)

Level: L1

Terminal Method:
Run the following command to enable stealth mode:

```text
% /usr/bin/sudo /usr/libexec/ApplicationFirewall/socketfilterfw --setstealthmode on
Stealth mode enabled
```

## 2.2.1.1 Ensure Set Time and Date Automatically Is Enabled (Automated)

Level: L1

Run the following commands to enable the date and time setting automatically:

```text
% /usr/bin/sudo /usr/sbin/systemsetup -setnetworktimeserver <your.time.server>
setNetworkTimeServer: <your.time.server>
% /usr/bin/sudo /usr/sbin/systemsetup -setusingnetworktime on
setUsingNetworkTime: On
```

example:

```text
% /usr/bin/sudo /usr/sbin/systemsetup -setnetworktimeserver time.apple.com
setNetworkTimeServer: time.apple.com
% /usr/bin/sudo /usr/sbin/systemsetup -setusingnetworktime on
setUsingNetworkTime: On
```

Run the following commands if you have not set, or need to set, a new time zone:

```text
% /usr/bin/sudo /usr/sbin/systemsetup -listtimezones
% /usr/bin/sudo /usr/sbin/systemsetup -settimezone <selected time zone>
```

example:

```text
% /usr/bin/sudo /usr/sbin/systemsetup -listtimezones
Time Zones:
 Africa/Abidjan
 Africa/Accra
 Africa/Addis_Ababa
 ...
% /usr/bin/sudo /usr/sbin/systemsetup -settimezone America/New_York
Set TimeZone: America/New_York
```

## 2.2.1.2 Ensure the Time Service Is Enabled (Automated)

Level: L1

Terminal Method:
Run the following commands to enable the timed service:

```text
$ /usr/bin/sudo /bin/launchctl load -w /System/Library/LaunchDaemons/com.apple.timed.plist
```

## 2.2.2.1 Ensure Remote Apple Events Is Disabled (Automated)

Level: L1

Run the following commands to set Remote Apple Events to Off:

```text
% /usr/bin/sudo /usr/sbin/systemsetup -setremoteappleevents off
setremoteappleevents: Off
```

## 2.2.2.2 Ensure Content Caching Is Disabled (Automated)

Level: L2

Run the following command to disable Content Caching:

```text
% /usr/bin/sudo /usr/bin/AssetCacheManagerUtil deactivate
```

The output will include Content caching deactivated

## 2.3.1 Ensure Sending Diagnostic and Usage Data to Apple Is Disabled (Automated)

Level: L2

Run the following commands to disable the sending of diagnostic data to Apple:

```text
% /usr/bin/sudo /usr/bin/defaults write /Library/Application\
Support/CrashReporter/DiagnosticMessagesHistory.plist AutoSubmit -bool false /usr/bin/sudo /usr/bin/defaults write /Library/Application\
Support/CrashReporter/DiagnosticMessagesHistory.plist ThirdPartyDataSubmit -bool false
% /usr/bin/sudo /bin/chmod 644 /Library/Application\
Support/CrashReporter/DiagnosticMessagesHistory.plist
% /usr/bin/sudo /usr/bin/chgrp admin /Library/Application\
Support/CrashReporter/DiagnosticMessagesHistory.plist
% /usr/bin/sudo -u <username> /usr/bin/defaults write /Users/<username>/Library/Preferences/com.apple.assistant.support "Siri Data Sharing Opt-In Status" -int 2
```

## 2.3.2 Ensure Limit Ad Tracking Is Enabled (Automated)

Level: L1

For each needed user, run the following command to enable limited ad tracking:

```text
% /usr/bin/sudo -u <username> /usr/bin/defaults write /Users/<username>/Library/Preferences/com.apple.Adlib.plist allowApplePersonalizedAdvertising -bool false
```

## 2.3.3 Ensure Gatekeeper Is Enabled (Automated)

Level: L1

Run the following command to enable Gatekeeper to allow applications from App Store
and identified developers:

```text
% /usr/bin/sudo /usr/sbin/spctl --global-enable
```

## 2.4.1 Ensure an Inactivity Interval of 20 Minutes Or Less for the Screen Saver Is Enabled (Automated)

Level: L1

Run the following command to verify that the idle time of the screen saver to 20 minutes
of less (≤1200)

```text
% sudo -u <username> defaults -currentHost write com.apple.screensaver idleTime -int <value ≤1200>
```

Note: Issues arise if the command line is used to make the setting something other than
what is available in the GUI Menu. The GUI allows the options of 1 (60), 2 (120), 5
(300), 10 (600), or 20 (120) minutes, so use one of those values to avoid any issues.

## 2.4.2 Ensure Require Password After Screen Saver Begins or Display Is Turned Off Is Enabled for 5 Seconds or Immediately (Automated)

Level: L1

Run the following command to require a password to unlock the computer after the
screen saver engages or the computer sleeps:

```text
% /usr/bin/sudo /usr/sbin/sysadminctl -screenLock immediate -password <administrator password>
```

or

```text
% /usr/bin/sudo /usr/sbin/sysadminctl -screenLock 5 seconds -password <administrator password>
```

## 2.4.3 Ensure a Custom Message for the Login Screen Is Enabled (Automated)

Level: L1

Run the following command to enable a custom login screen message:

```text
% /usr/bin/sudo /usr/bin/defaults write /Library/Preferences/com.apple.loginwindow LoginwindowText -string "<custom
message>"
```

## 2.4.4 Ensure Login Window Displays as Name and Password Is Enabled (Automated)

Level: L1

Run the following command to enable the login window to display name and password:

```text
% /usr/bin/sudo /usr/bin/defaults write /Library/Preferences/com.apple.loginwindow SHOWFULLNAME -bool true
```

Note: The GUI will not display the updated setting until the current user(s) logs out.

## 2.4.5 Ensure Show Password Hints Is Disabled (Automated)

Level: L1

Run the following command to disable password hints:

```text
% /usr/bin/sudo /usr/bin/defaults write /Library/Preferences/com.apple.loginwindow RetriesUntilHint -int 0
```

## 2.5.1 Ensure Users' Accounts Do Not Have a Password Hint (Automated)

Level: L1

Run the following command to remove a user's password hint:

```text
% /usr/bin/sudo /usr/bin/dscl . -list /Users hint . -delete /Users/<username> hint
```

example:

```text
% /usr/bin/sudo /usr/bin/dscl . -list /Users hint . -delete /Users/firstuser hint
% /usr/bin/sudo /usr/bin/dscl . -list /Users hint . -delete /Users/seconduser hint
```

## 2.6.1 Ensure Guest Account Is Disabled (Automated)

Level: L1

Run the following command to disable the guest account:

```text
% /usr/bin/sudo /usr/bin/defaults write /Library/Preferences/com.apple.loginwindow GuestEnabled -bool false
```

## 2.6.2 Ensure Guest Access to Shared Folders Is Disabled (Automated)

Level: L1

Run the following commands to verify that shared folders are not accessible to guest
users:

```text
% /usr/bin/sudo /usr/sbin/sysadminctl -smbGuestAccess off
```

## 2.6.3 Ensure Automatic Login Is Disabled (Automated)

Level: L1

Run the following command to disable automatic login:

```text
% /usr/bin/sudo /usr/bin/defaults delete /Library/Preferences/com.apple.loginwindow autoLoginUser
```

## 3.1 Ensure Security Auditing Is Enabled (Automated)

Level: L1

Run the following command to load auditd:

```text
% /usr/bin/sudo /bin/launchctl load -w /System/Library/LaunchDaemons/com.apple.auditd.plist
```

## 3.2 Ensure Security Auditing Flags For User-Attributable Events Are Configured Per Local Organizational Requirements (Automated)

Level: L2

Perform the following to set the required Security Auditing Flags:
Edit the /etc/security/audit_control file and add -fm, ad, -ex, aa, -fr, lo, and -
fw to flags. You can also substitute -all for -fm, -ex, -fr, and -fw.

## 3.3 Ensure install.log Is Retained for 365 or More Days and No Maximum Size (Automated)

Level: L1

Perform the following to ensure that install logs are retained for at least 365 days:
Edit the /etc/asl/com.apple.install file and add or modify the ttl value to 365 or
greater on the file line. Also, remove the all_max= setting and value from the file
line.

## 3.4 Ensure Security Auditing Retention Is Enabled (Automated)

Level: L1

Perform the following to set the audit retention length:
Edit the /etc/security/audit_control file so that expire-after: is at least 60d OR
5G

## 3.5 Ensure Access to Audit Records Is Controlled (Automated)

Level: L1

Terminal Method:
Run the following to commands to set the audit records to the root user and wheel
group:

```text
% /usr/bin/sudo /usr/sbin/chown -R root:wheel /etc/security/audit_control
% /usr/bin/sudo /bin/chmod -R og-rw /etc/security/audit_control
% /usr/bin/sudo /usr/sbin/chown -R root:wheel $(/usr/bin/sudo /usr/bin/grep '^dir' /etc/security/audit_control | /usr/bin/awk -F: '{print $2}')
% /usr/bin/sudo /bin/chmod -R og-rw $(/usr/bin/sudo /usr/bin/grep '^dir' /etc/security/audit_control | /usr/bin/awk -F: '{print $2}')
```

Note: It is recommended to do a thorough verification process on why the audit logs
have been changed before following the remediation steps. If the system has different
access controls on the audit logs, and the changes cannot be traced, a new install may
be prudent. Check for signs of file tampering as well as unapproved OS changes.
Note: In macOS 14, and versions going forward, Apple disabled auditd by default.
Since that is the default, the /etc/security/audit_control does not exist. If this
remediation is ran without copying the /etc/security/audit_control.example to
/etc/security/audit_control then it can cause a recursive permissions issue and
can cause an unsupported state (undesired results) and booting anomalies.

## 3.6 Ensure Firewall Logging Is Enabled and Configured (Automated)

Level: L1

Run the following command to enable logging of the firewall:

```text
% /usr/bin/sudo /usr/libexec/ApplicationFirewall/socketfilterfw --setloggingmode on
Turning on log mode
% /usr/bin/sudo /usr/libexec/ApplicationFirewall/socketfilterfw --setloggingopt detail
Setting detail log option
```

## 4.1 Ensure Bonjour Advertising Services Is Disabled (Automated)

Level: L2

Run the following command to disable Bonjour Advertising services:

```text
% /usr/bin/sudo /usr/bin/defaults write /Library/Preferences/com.apple.mDNSResponder.plist NoMulticastAdvertisements -bool true
```

## 4.2 Ensure HTTP Server Is Disabled (Automated)

Level: L1

Run the following command to disable the HTTP server services:

```text
% /usr/bin/sudo /usr/sbin/apachectl stop
% /usr/bin/sudo /bin/launchctl unload -w /System/Library/LaunchDaemons/org.apache.httpd.plist
```

## 4.3 Ensure NFS Server Is Disabled (Automated)

Level: L1

Run the following command to disable the nfsd fileserver services:

```text
% /usr/bin/sudo /sbin/nfsd stop
% /usr/bin/sudo /bin/launchctl disable system/com.apple.nfsd
```

Remove the exported Directory listing.

```text
% /usr/bin/sudo /bin/rm /etc/exports
```

## 5.1.1 Ensure Home Folders Are Secure (Automated)

Level: L1

For each user, run the following command to secure all home folders:

```text
% /usr/bin/sudo /bin/chmod -R og-rwx /Users/<username>
```

Alternately, run the following command if there needs to be executable access for a
home folder:

```text
% /usr/bin/sudo /bin/chmod -R og-rw /Users/<username>
```

## 5.1.2 Ensure Apple Mobile File Integrity (AMFI) Is Enabled (Automated)

Level: L1

Run the following command to enable the Apple Mobile File Integrity service:

```text
% /usr/bin/sudo /usr/sbin/nvram boot-args=""
```

## 5.1.3 Ensure Signed System Volume (SSV) Is Enabled (Automated)

Level: L1

If SSV has been disabled, assume that the operating system has been compromised.
Back up any files, and do a clean install to a known good Operating System.

## 5.1.4 Ensure Appropriate Permissions Are Enabled for System Wide Applications (Automated)

Level: L1

Run the following command to change the permissions for each application that does
not meet the requirements:

```text
% /usr/bin/sudo IFS=$'\n'
for apps in $( /usr/bin/find /System/Volumes/Data/Applications -iname "*\.app" -type d -perm -2 | grep -v Xcode.app ); do
  /bin/chmod -R o-w "$apps"
done
```

Note: Global changes should not be performed where mission-critical applications are
part of the improperly permissioned applications.

## 5.1.5 Ensure No World Writable Folders Exist in the System Folder (Automated)

Level: L1

Run the following command to set permissions so that folders are not world-writable in
the /System folder:

```text
% /usr/bin/sudo IFS=$'\n'
for sysPermissions in $( /usr/bin/sudo /usr/bin/find /System/Volumes/Data/System -type d -perm -2 | /usr/bin/grep -v "downloadDir" ); do
  /bin/chmod -R o-w "$sysPermissions"
done
```

## 5.1.6 Ensure No World Writable Folders Exist in the Library Folder (Automated)

Level: L2

Run the following command to set permissions so that folders are not world-writable in
the /System/Volumes/Data/Library folder:

```text
% /usr/bin/sudo IFS=$'\n'
for libPermissions in $( /usr/bin/find /System/Volumes/Data/Library -type d -perm -2 | /usr/bin/grep -v Caches | /usr/bin/grep -v /Preferences/Audio/Data ); do
  /bin/chmod -R o-w "$libPermissions"
done
```

## 5.2.1 Ensure Password Account Lockout Threshold Is Configured (Automated)

Level: L1

Run the following command to set the maximum number of failed login attempts to less
than or equal to 5:

```text
% /usr/bin/sudo /usr/bin/pwpolicy -n /Local/Default -setglobalpolicy "maxFailedLoginAttempts=<value≤5>"
```

## 5.2.2 Ensure Password Minimum Length Is Configured (Automated)

Level: L1

Run the following command to set the password length to greater than or equal to 15:

```text
% /usr/bin/sudo /usr/bin/pwpolicy -n /Local/Default -setglobalpolicy "minChars=<value≥15>"
```

## 5.2.3 Ensure Complex Password Must Contain Alphabetic Characters Is Configured (Automated)

Level: L2

Terminal Method:
Run the following command to set that passwords must contain at least one letter:

```text
% /usr/bin/sudo /usr/bin/pwpolicy -n /Local/Default -setglobalpolicy -setaccountpolicies "requiresAlpha=<value≥1>"
```

## 5.2.4 Ensure Complex Password Must Contain Numeric Character Is Configured (Automated)

Level: L2

Run the following command to set passwords to require at least one number:

```text
% /usr/bin/sudo /usr/bin/pwpolicy -n /Local/Default -setglobalpolicy -setaccountpolicies "requiresNumeric=<value≥1>"
```

## 5.2.5 Ensure Complex Password Must Contain Special Character Is Configured (Automated)

Level: L2

Run the following command to set passwords to require at least one special character:

```text
% /usr/bin/sudo /usr/bin/pwpolicy -n /Local/Default -setglobalpolicy -setaccountpolicies "requiresSymbol=<value≥1>"
```

## 5.2.6 Ensure Complex Password Must Contain Uppercase and Lowercase Characters Is Configured (Automated)

Level: L2

Run the following command to set passwords to require an upper and lower case letter:

```text
% /usr/bin/sudo /usr/bin/pwpolicy -n /Local/Default -setglobalpolicy "requiresMixedCase=<value≥1>"
```

## 5.2.7 Ensure Password Age Is Configured (Automated)

Level: L1

Run the following command to require that passwords expire after at most 365 days:

```text
% /usr/bin/sudo /usr/bin/pwpolicy -n /Local/Default -setglobalpolicy "maxMinutesUntilChangePassword=<value≤525600>"
```

## 5.2.8 Ensure Password History Is Configured (Automated)

Level: L1

Run the following command to require that the password must be different from at least
the last 15 passwords:

```text
% /usr/bin/sudo /usr/bin/pwpolicy -n /Local/Default -setglobalpolicy "usingHistory=<value≥15>"
```

## 5.3 Ensure the Sudo Timeout Period Is Set to Zero (Automated)

Level: L1

Run the following command to edit the sudo settings:

```text
% /usr/bin/sudo /usr/sbin/visudo -f /etc/sudoers.d/<configuration file name>
```

example: $ /usr/bin/sudo /usr/sbin/visudo -f
/etc/sudoers.d/10_cissudoconfiguration
Note: Unlike other Unix and/or Linux distros, macOS will ignore configuration files in the
sudoers.d folder that contain a . so do not add a file extension to the configuration file.
Add the line Defaults timestamp_timeout=0 to the configuration file.
If /etc/sudoers.d/ is not owned by root or in the wheel group, run the following to change
ownership and group:

```text
% /usr/bin/sudo /usr/sbin/chown -R root:wheel /etc/security/sudoers.d/
```

## 5.4 Ensure a Separate Timestamp Is Enabled for Each User/tty Combo (Automated)

Level: L1

Run the following command to edit the sudo settings:

```text
% /usr/bin/sudo /usr/sbin/visudo -f /etc/sudoers.d/<configuration file name>
```

example: % /usr/bin/sudo /usr/sbin/visudo -f
/etc/sudoers.d/10_cissudoconfiguration
Note: Unlike other Unix and/or Linux distros, macOS will ignore configuration files in the
sudoers.d folder that contain a . so do not add a file extension to the configuration file.
Add the line Defaults timestamp_type=tty to the configuration file.
Note: The Defaults timestamp_type=tty line can be added to an existing
configuration file or a new one. That will depend on your organization's preference and
works either way.

## 5.5 Ensure the "root" Account Is Disabled (Automated)

Level: L1

Run the following command to disable the root user:

```text
% /usr/bin/sudo /usr/sbin/dsenableroot -d
username = root
user password:
```

## 5.6 Ensure an Administrator Account Cannot Login to Another User's Active and Locked Session (Automated)

Level: L1

Run the following command to disable a user logging into another user's active and/or
locked session:

```text
% /usr/bin/sudo /usr/bin/security authorizationdb write system.login.screensaver authenticate-session-owner
YES (0)
```

## 5.7 Ensure a Login Window Banner Exists (Automated)

Level: L2

Run the following commands to create or edit the login window text and set the proper
permissions:
Edit (or create) a PolicyBanner.txt or PolicyBanner.rtf file, in the
/Library/Security/ folder, to include the required login window banner text.
Perform the following to set permissions on the policy banner file:

```text
% /usr/bin/sudo /usr/sbin/chown o+r /Library/Security/PolicyBanner.txt
% /usr/bin/sudo /usr/sbin/chown o+r /Library/Security/PolicyBanner.rtf
```

Note: If your organization uses an .rtfd file to set the policy banner, run %
/usr/bin/sudo /usr/sbin/chown -R o+rx
/Library/Security/PolicyBanner.rtfd to update the permissions.

## 5.8 Ensure the Guest Home Folder Does Not Exist (Automated)

Level: L1

Run the following command to remove the Guest user home folder:

```text
% /usr/bin/sudo /bin/rm -R /Users/Guest
```

## 5.9 Ensure XProtect Is Running and Updated (Automated)

Level: L1

Terminal Method:
Run the following command to enable and update XProtect:

```text
% /usr/bin/sudo /bin/launchctl load -w /Library/Apple/System/Library/LaunchDaemons/com.apple.XProtect.daemon.scan.plist
% /usr/bin/sudo /bin/launchctl load -w /Library/Apple/System/Library/LaunchDaemons/com.apple.XprotectFramework.PluginService.plist
% /usr/bin/sudo /usr/bin/xprotect update
Starting update.
Update succeeded: Activated update LocalUpdate[<newest XProtect version>]
```

Note: Xprotect can only be enabled/disabled if SIP (System Integrity Protection) is
disabled. If Xprotect is disabled, the system might be compromised and needs to be
investigated.

## 5.10 Ensure Secure Keyboard Entry Terminal.app Is Enabled (Automated)

Level: L1

Run the following command to ensure keyboard entries are secure in Terminal for every
user that is non-compliant:

```text
% /usr/bin/sudo -u <username> /usr/bin/defaults write -app Terminal SecureKeyboardEntry -bool true
```

## 5.11 Ensure Show All Filename Extensions Setting is Enabled (Automated)

Level: L1

Run the following command to enable displaying of file extensions:

```text
% /usr/bin/sudo -u <username> /usr/bin/defaults write /Users/<username>/Library/Preferences/.GlobalPreferences.plist AppleShowAllExtensions -bool true
% /usr/bin/sudo killall Finder
```

## 5.12 Ensure Logging Is Enabled for Sudo (Automated)

Level: L1

Terminal Method:
Run the following command to edit the sudo settings:

```text
% /usr/bin/sudo /usr/sbin/visudo -f /etc/sudoers
```

Remove the line, or comment out with # before the line, Defaults !log_allowed
