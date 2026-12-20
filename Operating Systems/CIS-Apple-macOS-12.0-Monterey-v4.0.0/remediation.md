# Remediation steps - CIS Apple macOS 12.0 Monterey Benchmark v4.0.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 Ensure All Apple-provided Software Is Current (Automated)

Level: L1

Graphical Method:
Perform the following steps to install all available software updates:
1. Open System Preferences
2. Select Software Update
3. Select Show Updates
4. Select Update All
Terminal Method:
Run the following command to verify what packages need to be installed:

```text
$ /usr/bin/sudo /usr/sbin/softwareupdate -l
```

The output will include the following:
Software Update found the following new or updated software:
Run the following command to install all the packages that need to be updated:
To install all updates runthe command:

```text
$ /usr/bin/sudo /usr/sbin/softwareupdate -i -a
```

Or run the following command to install individual packages:

```text
$ /usr/bin/sudo /usr/sbin/softwareupdate -i '<package name>'
```

Note: If one of the software updates listed includes Action: restart, then you must
attach the -R flag to force a system restart. If the system update is complete but no
restart occurs, then the system is in an unknown state that requires a future restart. It is
advised to run updates and forced restarts during system downtime and not while in
active use.
example:

```text
$ /usr/bin/sudo /usr/sbin/softwareupdate -l
Software Update Tool
Finding available software
Software Update found the following new or updated software:
* Label: ProVideoFormats-2.2.7
        Title: Pro Video Formats, Version: 2.2.7, Size: 9693KiB, Recommended: YES,
* Label: Command Line Tools for Xcode-15.0
        Title: Command Line Tools for Xcode, Version: 15.0, Size: 721962KiB,
Recommended: YES,
$ /usr/bin/sudo /usr/sbin/softwareupdate -i 'ProVideoFormats-2.2.7'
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

Graphical Method:
Perform the following steps to enable the system to automatically check for updates:
1. Open System Preferences
2. Select Software Update
3. Select Advanced
4. Set Check for updates to enabled
Terminal Method:
Run the following command to enable auto update:

```text
$ /usr/bin/sudo /usr/bin/defaults write /Library/Preferences/com.apple.SoftwareUpdate AutomaticCheckEnabled -bool true
```

Profile Method:
Create or edit a configuration profile with the following information:
1. The PayloadType string is com.apple.SoftwareUpdate
2. The key to include is AutomaticCheckEnabled
3. The key must be set to \<true/\>

## 1.3 Ensure Download New Updates When Available Is Enabled (Automated)

Level: L1

Graphical Method:
Perform the following steps to enable the system to automatically check for updates:
1. Open System Preferences
2. Select Software Update
3. Select Advanced
4. Set Download new updates when available to enabled
Terminal Method:
Run the following command to enable auto update:

```text
$ /usr/bin/sudo /usr/bin/defaults write /Library/Preferences/com.apple.SoftwareUpdate AutomaticDownload -bool true
```

Profile Method:
Create or edit a configuration profile with the following information:
1. The PayloadType string is com.apple.SoftwareUpdate
2. The key to include is AutomaticDownload
3. The key must be set to \<true/\>

## 1.4 Ensure Installation of App Update Is Enabled (Automated)

Level: L1

Graphical Method:
Perform the following steps to enable App Store updates to install automatically:
1. Open System Preferences
2. Select Software Updates
3. Select Advanced
4. Set Install app updates from the App Store to enabled
Terminal Method:
Run the following command to to enable automatic checking and installing of macOS
updates:

```text
$ /usr/bin/sudo /usr/bin/defaults write /Library/Preferences/com.apple.commerce AutoUpdate -bool TRUE
```

Profile Method:
Create or edit a configuration profile with the following information:
1. The PayloadType string is com.apple.SoftwareUpdate
2. The key to include is AutomaticallyInstallAppUpdates
3. The key must be set to \<true/\>

## 1.5 Ensure System Data Files and Security Updates Are Downloaded Automatically Is Enabled (Automated)

Level: L1

Graphical Method:
Perform the following steps to enable system data files and security updates to install
automatically:
1. Open System Preferences
2. Select Software Updates
3. Select Advanced
4. Set Install system data files and security updates to enabled
Terminal Method:
Run the following commands to enable automatic checking of system data files and
security updates:

```text
$ /usr/bin/sudo  /usr/bin/defaults write /Library/Preferences/com.apple.SoftwareUpdate ConfigDataInstall -bool true
$ /usr/bin/sudo  /usr/bin/defaults write /Library/Preferences/com.apple.SoftwareUpdate CriticalUpdateInstall -bool true
```

Note: This remediation requires a log out and log in to show in the GUI.
Profile Method:
Create or edit a configuration profile with the following information:
1. The PayloadType string is com.apple.SoftwareUpdate
2. The key to include is ConfigDataInstall
3. The key must be set to \<true/\>
4. The key to also include is CriticalUpdateInstall
5. The key must be set to \<true/\>

## 1.6 Ensure Install of macOS Updates Is Enabled (Automated)

Level: L1

Graphical Method:
Perform the following steps to enable macOS updates to run automatically:
1. Open System Preferences
2. Select Software Updates
3. Select Advanced
4. Set Install macOS updates to enabled
Terminal Method:
Run the following commands to enable automatic checking of system data files and
security updates:

```text
$ /usr/bin/sudo /usr/bin/defaults write /Library/Preferences/com.apple.SoftwareUpdate AutomaticallyInstallMacOSUpdates -bool TRUE
```

Profile Method:
Create or edit a configuration profile with the following information:
1. The PayloadType string is com.apple.SoftwareUpdate
2. The key to include is AutomaticallyInstallMacOSUpdates
3. The key must be set to \<true/\>

## 1.7 Ensure Software Update Deferment Is Less Than or Equal to 30 Days (Automated)

Level: L1

Profile Method:
Create or edit a configuration profile with the following information:
1. The PayloadType string is com.apple.applicationaccess
2. The key to include is enforcedSoftwareUpdateDelay
3. The key must be set to \<integer\>\<1-30\>\</integer\>

## 1.8 Ensure Computer Name Does Not Contain PII or Protected Organizational Information (Manual)

Level: L2

Graphical Method:
Perform the following steps to set the computer name:
1. Open System Preferences
2. Select Sharing
3. Set Computer Name to your organization's parameters

## 1.9 Ensure the System is Managed by a Mobile Device Management (MDM) Software (Manual)

Level: L1

Enroll the system in a Mobile Device Management software.

## 2.1.1 Ensure Show Bluetooth Status in Menu Bar Is Enabled (Automated)

Level: L1

Profile Method:
Create or edit a configuration profile with the following information:
1. The PayloadType string is com.apple.controlcenter
2. The key to include is Bluetooth
3. The key must be set to \<integer\>18\</integer\>
Graphical Method:
Perform the following steps to enable Bluetooth status in the menu bar:
1. Open System Preferences
2. Select Dock & Menu Bar
3. Select Bluetooth
4. Set Show in Menu Bar to enabled
Terminal Method:
For each user, run the following command to enable Bluetooth status in the menu bar:

```text
$ /usr/bin/sudo -u <username> /usr/bin/defaults -currentHost write com.apple.controlcenter.plist Bluetooth -int 18
```

example:

```text
$ /usr/bin/sudo -u firstuser /usr/bin/defaults -currentHost write com.apple.controlcenter.plist Bluetooth -int 18
```

## 2.1.2 Ensure Show Wi-Fi status in Menu Bar Is Enabled (Automated)

Level: L1

Profile Method:
Create or edit a configuration profile with the following information:
1. The PayloadType string is com.apple.controlcenter
2. The key to include is WiFi
3. The key must be set to \<integer\>18\</integer\>
Graphical Method:
Perform the following steps to enable Wi-Fi status in the menu bar:
1. Open System Preferences
2. Select Dock & Menu Bar
3. Select Wi-Fi
4. Set Show in Menu Bar to enabled
Terminal Method:
For each user, run the following command to enable Wi-Fi status in the menu bar:

```text
$ /usr/bin/sudo -u <username> defaults -currentHost write com.apple.controlcenter.plist WiFi -int 18
```

example:

```text
$ /usr/bin/sudo -u firstuser defaults -currentHost write com.apple.controlcenter.plist WiFi -int 18
```

## 2.2.1 Ensure "Set time and date automatically" Is Enabled (Automated)

Level: L1

Graphical Method:
Perform the following steps to enable the date and time to be set automatically:
1. Open System Preferences
2. Select Date & Time
3. Set Set date and time automatically to enabled
Note: By default, the operating system will use time.apple.com as the time server.
You can change to any time server that meets your organization's requirements.
Terminal Method:
Run the following commands to enable the date and time setting automatically:

```text
$ /usr/bin/sudo /usr/sbin/systemsetup -setnetworktimeserver <your.time.server>
setNetworkTimeServer: <your.time.server>
$ /usr/bin/sudo /usr/sbin/systemsetup -setusingnetworktime on
setUsingNetworkTime: On
```

example:

```text
$ /usr/bin/sudo /usr/sbin/systemsetup -setnetworktimeserver time.apple.com
setNetworkTimeServer: time.apple.com
$ /usr/bin/sudo /usr/sbin/systemsetup -setusingnetworktime on
setUsingNetworkTime: On
```

Run the following commands if you have not set, or need to set, a new time zone:

```text
$ /usr/bin/sudo /usr/sbin/systemsetup -listtimezones
$ /usr/bin/sudo /usr/sbin/systemsetup -settimezone <selected time zone>
```

example:

```text
$ /usr/bin/sudo /usr/sbin/systemsetup -listtimezones
Time Zones:
 Africa/Abidjan
 Africa/Accra
 ...
 Pacific/Wake
 Pacific/Wallis
$ /usr/bin/sudo /usr/sbin/systemsetup -settimezone America/New_York
Set TimeZone: America/New_York
```

## 2.2.2 Ensure the Time Service Is Enabled (Automated)

Level: L1

Terminal Method:
Run the following commands to enable the timed service:

```text
$ /usr/bin/sudo /bin/launchctl load -w /System/Library/LaunchDaemons/com.apple.timed.plist
```

## 2.3.1 Ensure an Inactivity Interval of 20 Minutes Or Less for the Screen Saver Is Enabled (Automated)

Level: L1

Profile Method:
1. The PayloadType string is com.apple.screensaver
2. The key to include is idleTime
3. The key must be set to \<integer\>\<≤1200\>\</integer\>
Note: Since the profile method sets a system-wide setting and not a user-level one, the
profile method is the preferred method. It is always better to set system-wide than per
user.
Graphical Method:
Perform the following steps to set the screen saver to activate in 20 minutes or less:
1. Open System Preferences
2. Select Desktop & Screen Saver
3. Select Screen Saver
4. Select on option for Start after that is 20 minutes or less (≤1200)
Terminal Method:
Run the following command to set individual users to an idle time of the screen saver is
set to 20 minutes or less (≤1200):

```text
$ /usr/bin/sudo -u <username> /usr/bin/defaults -currentHost write com.apple.screensaver idleTime -int <value ≤1200>
```

example:

```text
$ /usr/bin/sudo -u seconduser /usr/bin/defaults -currentHost write com.apple.screensaver idleTime -int 600
$ /usr/bin/sudo -u seconduser /usr/bin/defaults -currentHost read com.apple.screensaver idleTime
600
```

Note: Issues arise if the command line is used to make the setting something other than
what is available in the GUI Menu. Choose either 1 (60), 2 (120), 5 (300), 10 (600), or
20 (1200) minutes to avoid any issues.

## 2.3.2 Ensure Screen Saver Corners Are Secure (Automated)

Level: L2

Profile Method:
Create or edit a configuration profile with the following information:
1. The PayloadType string is com.apple.dock
2. The key to include is Forced
3. The key must be set to the following:

```text
<array>
        <dict>
               <key>mcx_preference_settings</key>
                       <dict>
                               <key>wvous-bl-corner</key>
                               <integer><≠6></integer>
                               <key>wvous-br-corner</key>
                               <integer><≠6></integer>
                               <key>wvous-tl-corner</key>
                               <integer><≠6></integer>
                               <key>wvous-tr-corner</key>
                               <integer><≠6></integer>
                       </dict>
               </dict>
</array>
```

Graphical Method:
Perform the following steps to disable a Hot Corner set to Disable Screen Saver:
1. Open System Preferences
2. Select Desktop & Screen Saver
3. Select Screen Saver
4. Select Hot Corners... and set any corner that is set to Disable Screen
Saver to another setting that corresponds to your organization's requirements
Terminal Method: Run the following command to turn off Disable Screen Saver for a
Hot Corner:

```text
$ /usr/bin/sudo -u <username> /usr/bin/defaults write com.apple.dock <corner that is set to '6'> -int 0
```

example:

```text
$ /usr/bin/sudo -u seconduser /usr/bin/defaults write com.apple.dock wvous-tl-corner -int 0
$ /usr/bin/sudo -u seconduser /usr/bin/defaults read com.apple.dock wvous-tl-corner
0
```

## 2.4.1 Ensure Remote Apple Events Is Disabled (Automated)

Level: L1

Graphical Method:
Perform the following steps to disable Remote Apple Events:
1. Open `System Preferences
2. Select `Sharing
3. Set Remote Apple Events to disabled
Terminal Method:
Run the following commands to set Remote Apple Events to Off:

```text
$ /usr/bin/sudo /usr/sbin/systemsetup -setremoteappleevents off
setremoteappleevents: Off
```

## 2.4.2 Ensure Internet Sharing Is Disabled (Automated)

Level: L1

Graphical Method:
Perform the following steps to disable Internet Sharing:
1. Open System Preferences
2. Select Sharing
3. Set Internet Sharing to disabled
Terminal Method:
Run the following command to turn off Internet Sharing:

```text
$ usr/bin/sudo /usr/bin/defaults write /Library/Preferences/SystemConfiguration/com.apple.nat NAT -dict Enabled -int 0
```

Note: Using the Terminal Method will not be reflected in the GUI, but will disable the
underlying service.
Profile Method:
Create or edit a configuration profile with the following information:
1. The PayloadType string is com.apple.MCX
2. The key to include is forceInternetSharingOff
3. The key must be set to \<true/\>

## 2.4.3 Ensure Screen Sharing Is Disabled (Automated)

Level: L1

Graphical Method:
Perform the following steps to disable Screen Sharing:
1. Open System Preferences
2. Select Sharing
3. Set Screen Sharing to disabled
Terminal Method:
Run the following command to turn off Screen Sharing:

```text
$ /usr/bin/sudo /bin/launchctl disable system/com.apple.screensharing
```

## 2.4.4 Ensure Printer Sharing Is Disabled (Automated)

Level: L1

Graphical Method:
Perform the following steps to disable Printer Sharing:
1. Open System Preferences
2. Select Sharing
3. Set Printer Sharing to disabled
Terminal Method:
Run the following command to disable Printer Sharing:

```text
$ /usr/bin/sudo /usr/sbin/cupsctl --no-share-printers
```

## 2.4.5 Ensure Remote Login Is Disabled (Automated)

Level: L1

Graphical Method:
Perform the following steps to disable Remote Login:
1. Open System Preferences
2. Select Sharing
3. Set Remote Login to disabled
Terminal Method:
Run the following command to disable Remote Login:

```text
$ /usr/bin/sudo /usr/sbin/systemsetup -setremotelogin off
Do you really want to turn remote login off? If you do, you will lose this connection and can only turn it back on locally at the server (yes/no)?
```

Entering yes will disable remote login.

## 2.4.6 Ensure DVD or CD Sharing Is Disabled (Automated)

Level: L1

Graphical Method:
Perform the following steps to disable DVD or CD Sharing:
1. Open System Preferences
2. Select Sharing
3. Set DVD or CD sharing to disabled
Terminal Method:
Run the following command to disable DVD or CD Sharing:

```text
$ /usr/bin/sudo /bin/launchctl disable system/com.apple.ODSAgent
```

Note: If using the Terminal method, the GUI will still show the service checked until
after a reboot.

## 2.4.7 Ensure Bluetooth Sharing Is Disabled (Automated)

Level: L1

Graphical Method:
Perform the following steps to disable Bluetooth Sharing:
1. Open System Preferences
2. Select Sharing
3. Set Bluetooth Sharing to disabled
Terminal Method:
Run the following command to disable Bluetooth Sharing is disabled:

```text
$ /usr/bin/sudo -u <username> /usr/bin/defaults -currentHost write com.apple.Bluetooth PrefKeyServicesEnabled -bool false
$ /usr/bin/sudo -u firstuser /usr/bin/defaults -currentHost write com.apple.Bluetooth PrefKeyServicesEnabled -bool false
```

## 2.4.8 Ensure File Sharing Is Disabled (Automated)

Level: L1

Graphical Method:
Perform the following steps to disable File Sharing:
1. Open System Preferences
2. Select Sharing
3. Set File Sharing to disabled
Terminal Method:
Run the following command to disable File Sharing:

```text
$ /usr/bin/sudo /bin/launchctl disable system/com.apple.smbd
```

## 2.4.9 Ensure Remote Management Is Disabled (Automated)

Level: L1

Graphical Method:
Perform the following steps to disable Remote Management:
1. Open System Preferences
2. Select Sharing
3. Set Remote Management to disabled
Terminal Method:
Run the following command to disable Remote Management:

```text
$ /usr/bin/sudo /System/Library/CoreServices/RemoteManagement/ARDAgent.app/Contents/Resources/kickstart -deactivate -stop
Starting...
Removed preference to start ARD after reboot.
Done.
```

## 2.4.10 Ensure Content Caching Is Disabled (Automated)

Level: L2

Graphical Method:
Perform the following steps to disable Content Caching:
1. Open System Preferences
2. Select Sharing
3. Set Content Caching to disabled
Terminal Method:
Run the following command to disable Content Caching:

```text
$ /usr/bin/sudo /usr/bin/AssetCacheManagerUtil deactivate
```

The output will include Content caching deactivated
Profile Method:
Create or edit a configuration profile with the following information:
1. The PayloadType string is com.apple.applicationaccess
2. The key to include is allowContentCaching
3. The key must be set to \<false/\>

## 2.4.11 Ensure AirDrop Is Disabled When Not Actively Transferring Files (Automated)

Level: L1

Profile Method:
Create or edit a configuration profile with the following information:
1. The PayloadType string is com.apple.applicationaccess
2. The key to include is allowAirDrop
3. The key must be set to \<false/\>
Note: AirDrop can only be enabled or disabled through configuration profiles. If your
organization wants to use AirDrop, it would need to be set through Terminal or the GUI.
Please see the Additional Information for assistance with those options, but those
system will not technically be in compliance.
Graphical Method:
Perform the following steps to disable AirDrop:
1. Open System Settings in the Menu Bar
2. Select General
3. Select AirDrop & Handoff
4. Set AirDrop to No One
5. Open System Settings
6. Select Control Center
7. Set AirDrop to Don't show in Menu Bar
Terminal Method:
Run the following commands to disable AirDrop:

```text
$ /usr/bin/sudo -u <username> defaults write com.apple.NetworkBrowser DisableAirDrop -bool true
```

example:

```text
$ /usr/bin/sudo -u seconduser defaults write com.apple.NetworkBrowser DisableAirDrop -bool true
```

## 2.4.12 Ensure Media Sharing Is Disabled (Automated)

Level: L2

Profile Method:
Create or edit a configuration profile with the following information:
1. The PayloadType string is
com.apple.preferences.sharing.SharingPrefsExtension
2. The key to include is homeSharingUIStatus
3. The key must be set to \<integer\>0\</integer\>
4. The key to also include is legacySharingUIStatus
5. The key must be set to \<integer\>0\</integer\>
6. The key to also include is mediaSharingUIStatus
7. The key must be set to \<integer\>0\</integer\>
Note: Since the profile method sets a system-wide setting and not a user-level one, the
profile method is the preferred method. It is always better to set system-wide than per
user.
Graphical Method:
Perform the following steps to disable Media Sharing:
1. Open System Preferences
2. Select Sharing
3. Set Media Sharing to disabled
Terminal Method:
Run the following command to disable Media Sharing:

```text
$ /usr/bin/sudo -u <username> /usr/bin/defaults write com.apple.amp.mediasharingd home-sharing-enabled -int 0
```

example:

```text
$ sudo -u test2 /usr/bin/defaults write com.apple.amp.mediasharingd home-sharing-enabled -int 0
```

## 2.4.13 Ensure AirPlay Receiver Is Disabled (Automated)

Level: L1

Profile Method:
Create or edit a configuration profile with the following information:
1. The PayloadType string is com.apple.applicationaccess
2. The key to include is allowAirPlayIncomingRequests
3. The key must be set to \<false/\>
Graphical Method:
Perform the following steps to disable AirPlay Receiver:
1. Open System Preferences
2. Select Sharing
3. Set AirPlay Receiver to disabled
Terminal Method:
For each user, run the following command to disable AirPlay Receiver:

```text
$ /usr/bin/sudo -u <username> /usr/bin/defaults -currentHost write com.apple.controlcenter.plist AirplayRecieverEnabled -bool false
```

example:

```text
$ /usr/bin/sudo -u firstuser /usr/bin/defaults -currentHost write com.apple.controlcenter.plist AirplayRecieverEnabled -bool false
```

## 2.5.1.1 Ensure FileVault Is Enabled (Automated)

Level: L1

Graphical Method:
Perform the following steps to enable FileVault:
1. Open System Preferences
2. Select Security & Privacy
3. Select FileVault
4. Select Turn On FileVault
Note: This will allow you to create a recovery key for FileVault. Keep the key saved
securely in case it is needed at a later date.
Profile Method:
Create or edit a configuration profile with the following information:
1. The PayloadType string is com.apple.MCX
2. The key to include is dontAllowFDEDisable
3. The key must be set to \<true/\>
Note: This profile is required to pass the audit.

## 2.5.1.2 Ensure all user storage APFS volumes are encrypted (Manual)

Level: L1

Use Disk Utility to erase a user disk and format as APFS (Encrypted).
Note: APFS Encrypted disks will be described as "FileVault" whether they are the boot
volume or not in the ap list.

## 2.5.1.3 Ensure all user storage CoreStorage volumes are encrypted (Manual)

Level: L1

Use Disk Utility to erase a disk and format as macOS Extended (Journaled, Encrypted).

## 2.5.2.1 Ensure Firewall Is Enabled (Automated)

Level: L1

Graphical Method:
Perform the following steps to turn the firewall on:
1. Open System Preferences
2. Select Security & Privacy
3. Select Firewall
4. Select Turn On Firewall
Terminal Method:
Run the following command to enable the firewall:

```text
$ /usr/bin/sudo /usr/bin/defaults write /Library/Preferences/com.apple.alf globalstate -int <value>
```

For the \<value\>, use either 1, specific services, or 2, essential services only.
Profile Method:
Create or edit a configuration profile with the following information:
1. The PayloadType string is com.apple.security.firewall
2. The key to include is EnableFirewall
3. The key must be set to \<true/\>

## 2.5.2.2 Ensure Firewall Stealth Mode Is Enabled (Automated)

Level: L1

Graphical Method:
Perform the following steps to enable stealth mode:
1. Open System Preferences
2. Select Security & Privacy
3. Select Firewall Options...
4. Set Enable stealth mode to enabled
Terminal Method:
Run the following command to enable stealth mode:

```text
$ /usr/bin/sudo /usr/libexec/ApplicationFirewall/socketfilterfw --setstealthmode on
Stealth mode enabled
```

Profile Method:
Create or edit a configuration profile with the following information:
1. The PayloadType string is com.apple.security.firewall
2. The key to include is EnableStealthMode
3. The key must be set to \<true/\>
Note: This key must be set in the same configuration profile with EnableFirewall set
to \<true/\>. If it is set in its own configuration profile, it will fail.

## 2.5.3 Ensure Location Services Is Enabled (Automated)

Level: L2

Graphical Method:
Perform the following steps to enable Location Services:
1. Open System Preferences
2. Select Security & Privacy
3. Select Privacy
4. Set Enable Location Services to enabled
Terminal Method:
Run the following command to enable Location Services:

```text
$ /usr/bin/sudo /bin/launchctl load -w /System/Library/LaunchDaemons/com.apple.locationd.plist
```

If the com.apple.locationd.plist outputs 0, run the following command to also
ensure Location Services is running:

```text
$ /usr/bin/sudo /usr/bin/defaults write /var/db/locationd/Library/Preferences/ByHost/com.apple.locationd LocationServicesEnabled -bool false
$ /usr/bin/sudo /bin/launchctl kickstart -k system/com.apple.locationd
```

Note: In some use cases, organizations may not want Location Services running. To
disable Location Services, System Integrity Protection must be disabled.

## 2.5.4 Audit Location Services Access (Manual)

Level: L2

Graphical Method:
Perform the following to disable unnecessary applications from accessing Location
Services:
1. Open System Preferences
2. Select Security & Privacy
3. Select Privacy
4. Select Location Services
5. Set any applications that are not approved for access to Location Service
information to disabled
Perform the following to set websites to ask for permission to access Location Services:
1. Open Safari
2. Select Safari from the menu bar
3. Select Preferences
4. Select Websites
5. Select Location
6. Set When visiting other websites to Ask or Deny

## 2.5.5 Ensure Sending Diagnostic and Usage Data to Apple Is Disabled (Automated)

Level: L2

Profile Method:
Create or edit a configuration profile with the following information:
1. The PayloadType string is com.apple.applicationaccess
2. The key to include is allowDiagnosticSubmission
3. The key must be set to \<false/\>
4. There must also be a second PayloadType string of
com.apple.SubmitDiagInfo
5. The key to include is AutoSubmit
6. The key must be set to \<false/\>
7. There must also be a third PayloadType string of
com.apple.assistant.support
8. The key to also include is Siri Data Sharing Opt-In Status
9. The key must be set to \<integer\>2\<integer/\>
Graphical Method:
Perform the following steps to disable diagnostic data being sent to Apple:
1. Open System Preferences
2. Select Security & Privacy
3. Select Privacy
4. Select Analytics & Improvements
5. Set Share Mac Analytics to disabled
6. Set Share with App Developers to disabled
Terminal Method:
Run the following commands to disable the sending of diagnostic data to Apple:

```text
$ /usr/bin/sudo /usr/bin/defaults write /Library/Application\
Support/CrashReporter/DiagnosticMessagesHistory.plist AutoSubmit -bool false /usr/bin/sudo /usr/bin/defaults write /Library/Application\
Support/CrashReporter/DiagnosticMessagesHistory.plist ThirdPartyDataSubmit -bool false
$ /usr/bin/sudo /bin/chmod 644 /Library/Application\
Support/CrashReporter/DiagnosticMessagesHistory.plist
$ /usr/bin/sudo /usr/bin/chgrp admin /Library/Application\
Support/CrashReporter/DiagnosticMessagesHistory.plist
$ /usr/bin/sudo -u <username> /usr/bin/defaults write /Users/<username>/Library/Preferences/com.apple.assistant.support "Siri Data Sharing Opt-In Status" -int 2
```

example:

```text
$ /usr/bin/sudo -u seconduser /usr/bin/defaults write /Users/seconduser/Library/Preferences/com.apple.assistant.support "Siri Data Sharing Opt-In Status" -int 2
```

## 2.5.6 Ensure Limit Ad Tracking Is Enabled (Automated)

Level: L1

Profile Method:
Create or edit a configuration profile with the following information:
1. The PayloadType string is com.apple.applicationaccess
2. The key to include is allowApplePersonalizedAdvertising
3. The key must be set to \<false/\>
Note: Since the profile method sets a system-wide setting and not a user-level one, the
profile method is the preferred method. It is always better to set system-wide than per
user.
Graphical Method:
Perform the following steps to set limited ad tracking:
1. Open System Preferences
2. Select Security & Privacy
3. Select Privacy
4. Select Apple Advertising
5. Set Personalized Ads to disabled
Terminal Method:
For each needed user, run the following command to enable limited ad tracking:

```text
$ /usr/bin/sudo -u <username> /usr/bin/defaults write /Users/<username>/Library/Preferences/com.apple.Adlib.plist allowApplePersonalizedAdvertising -bool false
```

example:

```text
$ /usr/bin/sudo -u seconduser /usr/bin/defaults write /Users/seconduser/Library/Preferences/com.apple.Adlib.plist allowApplePersonalizedAdvertising -bool false
```

## 2.5.7 Ensure Gatekeeper Is Enabled (Automated)

Level: L1

Graphical Method:
Perform the following steps to enable Gatekeeper:
1. Open System Preferences
2. Select Security & Privacy
3. Select General
4. Set 'Allow apps downloaded from:' to 'App Store and identified developers'
Terminal Method:
Run the following command to enable Gatekeeper to allow applications from App Store
and identified developers:

```text
$ /usr/bin/sudo /usr/sbin/spctl --global-enable
```

Profile Method:
Create or edit a configuration profile with the following information:
1. The PayloadType string is com.apple.systempolicy.control
2. The key to include is AllowIdentifiedDevelopers
3. The key must be set to \<true/\>
4. The key to also include is EnableAssessment
5. The key must be set to \<true/\>

## 2.5.8 Ensure a Custom Message for the Login Screen Is Enabled (Automated)

Level: L1

Graphical Method:
Perform the following steps to enable a login banner set to your organization's required
text:
1. Open System Preferences
2. Select Security & Privacy
3. Select Show a message when the screen is locked
4. Select Set Lock Message
5. Insert text in the Set a message to appear on the lock screen that
matches your organization's required text
Terminal Method:
Run the following command to enable a custom login screen message:

```text
$ /usr/bin/sudo /usr/bin/defaults write /Library/Preferences/com.apple.loginwindow LoginwindowText "<custom message>"
```

example:

```text
$ /usr/bin/sudo /usr/bin/defaults write /Library/Preferences/com.apple.loginwindow LoginwindowText "Center for Internet Security Test Message"
```

Profile Method:
Create or edit a configuration profile with the following information:
1. The PayloadType string is com.apple.loginwindow
2. The key to include is LoginwindowText
3. The key must be set to \<string\>\<Your organization's required
text\>\</string\>

## 2.5.9 Ensure an Administrator Password Is Required to Access System-Wide Preferences (Automated)

Level: L1

Graphical Method:
Perform the following steps to verify that an administrator password is required to
access system-wide preferences:
1. Open System Preferences
2. Select Security & Privacy
3. Select General
4. Select Advanced...
5. Set Require an administrator password to access system-wide
preferences to enabled
Terminal Method:
The authorizationdb settings cannot be written to directly, so the plist must be exported
out to temporary file. Changes can be made to the temporary plist, then imported back
into the authorizationdb settings.
Run the following commands to enable that an administrator password is required to
access system-wide preferences:

```text
$ /usr/bin/sudo /usr/bin/security authorizationdb read system.preferences > /tmp/system.preferences.plist
YES (0)
$ /usr/bin/sudo /usr/bin/defaults write /tmp/system.preferences.plist shared -bool false
$ /usr/bin/sudo /usr/bin/security authorizationdb write system.preferences < /tmp/system.preferences.plist
YES (0)
```

## 2.5.10 Ensure a Password is Required to Wake the Computer From Sleep or Screen Saver Is Enabled (Automated)

Level: L1

Graphical Method:
Perform the following steps to enable a password for unlock after a screen saver begins
or after sleep:
1. Open System Preferences
2. Select Security & Privacy
3. Select General
4. Set Require password after or screensaver begins with a time of
immediately or 5 seconds
Terminal Method:
Run the following command to require a password to unlock the computer after the
screen saver engages or the computer sleeps:

```text
$ /usr/bin/sudo /usr/sbin/sysadminctl -screenLock immediate -password <administrator password>
```

or

```text
$ /usr/bin/sudo /usr/sbin/sysadminctl -screenLock 5 seconds -password <administrator password>
```

Profile Method:
Create or edit a configuration profile with the following information:
1. The PayloadType string is com.apple.screensaver
2. The key to include is askForPassword
3. The key must be set to \<true/\>
4. The key to also include is askForPasswordDelay
5. The key must be set to \<integer\>\<0,5\>\</integer\>

## 2.6.1.1 Audit iCloud Keychain (Manual)

Level: L2

Profile Method:
Create or edit a configuration profile with the following information:
1. The PayloadType string is com.apple.applicationaccess
2. The key to include is allowCloudKeychainSync
3. The key should be set \<true/\>, to allow iCloud keychain syncing, or \<false/\>,
to disable it, based on your organization's requirements
Note: Since the profile method sets a system-wide setting and not a user-level one, the
profile method is the preferred method. It is always better to set system-wide than per
user.
Graphical Method:
Perform the following steps to set iCloud keychain sync based on your organization's
requirements:
1. Open System Preferences
2. Select Apple ID
3. Select iCloud
4. Set Keychain to meet your organization's requirements

## 2.6.1.2 Audit iCloud Drive (Manual)

Level: L2

Profile Method:
Create or edit a configuration profile with the following information:
1. The PayloadType string is com.apple.applicationaccess
2. The key to include is allowCloudDocumentSync
3. The key should be set \<true/\>, to allow iCloud Drive, or \<false/\>, to disable it,
based on your organization's requirements
Note: Since the profile method sets a system-wide setting and not a user-level one, the
profile method is the preferred method. It is always better to set system-wide than per
user.
Graphical Method:
Perform the following steps to set iCloud Drive to your organization's requirements:
1. Open System Preferences
2. Select Apple ID
3. Select iCloud
4. Set iCloud Drive to for your organization's requirements
Perform the following to verify what applications are syncing with iCloud Drive:
1. Open System Preferences
2. Select Apple ID
3. Select iCloud
4. Select Options... next to iCloud Drive
5. Select Documents
6. Verify the applications that are syncing to iCloud Drive are set to your
organization's requirements

## 2.6.1.3 Ensure iCloud Drive Document and Desktop Sync Is Disabled (Automated)

Level: L2

Profile Method:
Create or edit a configuration profile with the following information:
1. The PayloadType string is com.apple.applicationaccess
2. The key to include is allowCloudDesktopAndDocuments
3. The key must be set to \<false/\>
Note: Since the profile method sets a system-wide setting and not a user-level one, the
profile method is the preferred method. It is always better to set system-wide than per
user.
Graphical Method:
Perform the following steps to disable iCloud Desktop and Document syncing:
1. Open `System Preferences
2. Select `Apple ID
3. Select `iCloud
4. Select Options... next to iCloud Drive
5. Set Desktop & Documents Folders to disabled

## 2.6.1.4 Audit Find My Mac (Manual)

Level: L2

Graphical Method:
Perform the following steps to set Security Keys is set to your organization's
requirements:
1. Open System Settings
2. Select Apple ID
3. Select iCloud
4. Select Show More Apps..
5. Set Find My Mac is set to your organization's requirements

## 2.6.2 Audit App Store Password Settings (Manual)

Level: L2

Graphical Method:
Perform the following steps to set App Store Passwords to your organization's
requirements:
1. Open System Preferences
2. Select Apple ID
3. Select Media & Purchases
4. Select the setting for Free Downloads that are withing your organization's
requirements
5. Select the setting for Purchases and In-App Purchases that are within your
organization's requirements

## 2.7.1 Ensure Backup Automatically is Enabled If Time Machine Is Enabled (Automated)

Level: L2

Graphical Method:
Perform the following steps to enable to backup automatically if Time Machine is
enabled:
1. Open System Preferences
2. Select Time Machine
3. Verify that Time Machine is enabled
4. Set Back Up Automatically to enabled
Terminal Method:
Run the following command to enable automatic backups if Time Machine is enabled:

```text
$ /usr/bin/sudo /usr/bin/defaults write /Library/Preferences/com.apple.TimeMachine.plist AutoBackup -bool true
```

Profile Method:
Create or edit a configuration profile with the following information:
1. The PayloadType string is com.apple.TimeMachine
2. The key to include is Forced
3. The key must be set to:

```text
<array>
        <dict>
               <key>mcx_preference_settings</key>
                       <dict>
                               <key>AutoBackup</key>
                               <true/>
                       </dict>
        </dict>
</array>
```

## 2.7.2 Ensure Time Machine Volumes Are Encrypted If Time Machine Is Enabled (Automated)

Level: L1

Graphical Method:
Perform the following steps to enable encryption on the Time Machine drive:
1. Open `System Preferences
2. Select `Time Machine
3. Select Backup Disk...
4. Select the existing Time Machine backup drive from the Available Drive list
5. Set Encrypt backups to enabled
6. Select Use Disk
Note: You can set encryption through Disk Utility or /usr/bin/sudo
/usr/sbin/diskutil in terminal, but it is advised to use the GUI.

## 2.8.1.1 Ensure the OS Is Not Active When Resuming from Standby (Intel) (Manual)

Level: L2

Terminal Method:
Run the following command to set the hibernate delays and to ensure the FileVault keys
are set to be destroyed on standby:

```text
$ /usr/bin/sudo /usr/bin/pmset -a standbydelaylow <value≤900>
$ /usr/bin/sudo /usr/bin/pmset -a standbydelayhigh <value≤900>
$ /usr/bin/sudo /usr/bin/pmset -a highstandbythreshold <value≥90>
$ /usr/bin/sudo /usr/bin/pmset -a destroyfvkeyonstandby 1
$ /usr/bin/sudo /usr/bin/pmset -a hibernatemode 25
```

example:

```text
$ /usr/bin/sudo /usr/bin/pmset -a standbydelaylow 500
$ /usr/bin/sudo /usr/bin/pmset -a standbydelayhigh 500
$ /usr/bin/sudo /usr/bin/pmset -a highstandbythreshold 100
$ /usr/bin/sudo /usr/bin/pmset -a destroyfvkeyonstandby 1
$ /usr/bin/sudo /usr/bin/pmset -a hibernatemode 25
```

## 2.8.1.2 Ensure Sleep and Display Sleep Is Enabled on Apple Silicon Devices (Automated)

Level: L2

Terminal Method:
Run the following command to set the sleep time and hibernate mode:

```text
% /usr/bin/sudo /usr/bin/pmset -a sleep <value≤15>
% /usr/bin/sudo /usr/bin/pmset -a displaysleep <value≤10 & < value of sleep>
```

example:

```text
% /usr/bin/sudo /usr/bin/pmset -a sleep 15
% /usr/bin/sudo /usr/bin/pmset -a displaysleep 10
```

## 2.8.2 Ensure Wake for Network Access Is Disabled (Automated)

Level: L1

Graphical Method:
Perform the following steps to disable Wake for network access:
1. Open System Preferences
2. Select Battery
3. Select Power Adapter
4. Set Wake for network access to disabled
Terminal Method:
Run the following command to disable Wake for network access:

```text
$ /usr/bin/sudo /usr/bin/pmset -a womp 0
```

Profile Method:
Create or edit a configuration profile with the following information:
1. The PayloadType string is com.apple.MCX
2. The key to include is com.apple.EnergySaver.desktop.ACPower
3. The key must be set to:

```text
<dict>
        <key>Wake On LAN</key>
        <integer>0</integer>
        <key>Wake On Modem Ring</key>
        <integer>0</integer>
</dict>
```

4. The key to also include is com.apple.EnergySaver.portable.ACPower
5. The key must be set to:

```text
<dict>
        <key>Wake On LAN</key>
        <integer>0</integer>
        <key>Wake On Modem Ring</key>
        <integer>0</integer>
</dict>
```

6. The key to also include is com.apple.EnergySaver.portable.BatteryPower
7. The key must be set to:

```text
<dict>
        <key>Wake On LAN</key>
        <integer>0</integer>
        <key>Wake On Modem Ring</key>
        <integer>0</integer>
</dict>
```

Note: Both Wake on LAN and Wake on Modem Ring need to be set. Only setting Wake
On LAN will allow the profile to install but not set any settings. This profile will only apply
the setting at installation and is not sticky.

## 2.8.3 Ensure Power Nap Is Disabled for Intel Macs (Automated)

Level: L1

Graphical Method:
Perform the following steps to disable Power Nap:
1. Open System Preferences
2. Select Battery
3. Select Battery
4. Set Enable Power Nap to enabled
5. Select Power Adapter
6. Set Enable Power Nap to enabled
7. Select UPS
8. Set Enable Power Nap to enabled
Terminal Method:
Run the following command to disable Power Nap:

```text
$ /usr/bin/sudo /usr/bin/pmset -a powernap 0
```

## 2.9 Ensure Legacy EFI Is Valid and Updating (Automated)

Level: L1

If EFI does not pass the integrity check, you may send a report to Apple. Backing up
files and clean installing a known good Operating System and Firmware is
recommended.

## 2.10 Audit Siri Settings (Manual)

Level: L1

Profile Method:
Create or edit a configuration profile with the following information:
1. The PayloadType string is com.apple.applicationaccess
2. The key to include is allowAssistant
3. Set the key to \<true/\> or \<false/\> based on your organization's requirements
Note: Siri can only be enabled or disabled through configuration profiles. Any additional
settings need to be set through either System Settings or Terminal.
Graphical Method:
Perform the following steps to set Siri to your organization's parameters:
1. Open System Preferences
2. Select Siri
3. Select the settings that are within your organization's requirements
4. Select Show All
5. Select Accessibility
6. Select Siri 7 Select Enable Type to Siri to your organization's requirements
Terminal Method:
Run the following commands to enable or disable Siri settings:

```text
$ /usr/bin/sudo -u <username> /usr/bin/defaults write com.apple.assistant.support.plist 'Assistant Enabled' -bool <true/false>
$ /usr/bin/sudo -u <username> /usr/bin/defaults write com.apple.Siri.plist LockscreenEnabled -bool <true/false>
$ /usr/bin/sudo -u <username> /usr/bin/defaults write com.apple.Siri.plist StatusMenuVisible -bool <true/false>
$ /usr/bin/sudo -u <username> /usr/bin/defaults write com.apple.Siri.plist TypeToSiriEnabled -bool <true/false>
$ /usr/bin/sudo -u <username> /usr/bin/defaults write com.apple.Siri.plist VoiceTriggerUserEnabled -bool <true/false>
```

After running the default writes, the WindowServer needs to be restarted and the
caches cleared. Run the following commands to perform that action:

```text
$ /usr/bin/sudo /usr/bin/killall -HUP cfprefsd
$ /usr/bin/sudo /usr/bin/killall SystemUIServer
```

example:

```text
$ /usr/bin/sudo -u firstuser /usr/bin/defaults write com.apple.assistant.support.plist 'Assistant Enabled' -bool true
$ /usr/bin/sudo -u firstuser /usr/bin/defaults write com.apple.Siri.plist StatusMenuVisible -bool true
$ /usr/bin/sudo -u firstuser /usr/bin/defaults write com.apple.Siri.plist LockscreenEnabled -bool false
$ /usr/bin/sudo /usr/bin/killall -HUP cfprefsd
$ /usr/bin/sudo /usr/bin/killall SystemUIServer
$ /usr/bin/sudo -u seconduser /usr/bin/defaults write com.apple.assistant.support.plist 'Assistant Enabled' -bool false
$ /usr/bin/sudo /usr/bin/killall -HUP cfprefsd
$ /usr/bin/sudo /usr/bin/killall SystemUIServer
$ /usr/bin/sudo -u thirduser /usr/bin/defaults write com.apple.Siri.plist VoiceTriggerUserEnabled -bool false
$ /usr/bin/sudo -u thirduser /usr/bin/defaults write com.apple.Siri.plist TypeToSiriEnabled -bool false
$ /usr/bin/sudo /usr/bin/killall -HUP cfprefsd
$ /usr/bin/sudo /usr/bin/killall SystemUIServer
```

## 2.11 Audit Universal Control Settings (Manual)

Level: L1

Profile Method:
Create or edit a configuration profile with the following information:
1. The PayloadType string is com.apple.universalcontrol
2. The key to include is Disable
3. Set the key to \<true/\> or \<false/\> based on your organization's requirements
Note: Since the profile method sets a system-wide setting and not a user-level one, the
profile method is the preferred method. It is always better to set system-wide than per
user.
Graphical Method:
Perform the following steps to set Universal Control to your organization's requirements:
1. Open System Preferences
2. Select Display
3. Set the options that meet your organization's requirements
Terminal Method:
Run the following command to enable or disable Universal Control:

```text
$ /usr/bin/sudo -u <user> /usr/bin/defaults -currentHost read com.apple.universalcontrol Disable -bool <true/false>
$ /usr/bin/sudo -u <user> /usr/bin/defaults -currentHost read com.apple.universalcontrol DisableMagicEdges -bool <true/false>
```

example:

```text
$ /usr/bin/sudo -u firstuser /usr/bin/defaults -currentHost read com.apple.universalcontrol Disable -bool true
$ /usr/bin/sudo -u firstuser /usr/bin/defaults -currentHost read com.apple.universalcontrol DisableMagicEdges -bool true
$ /usr/bin/sudo -u seconduser /usr/bin/defaults -currentHost read com.apple.universalcontrol Disable -bool false
$ /usr/bin/sudo -u seconduser /usr/bin/defaults -currentHost read com.apple.universalcontrol DisableMagicEdges -bool false
```

## 2.12 Audit Touch ID (Manual)

Level: L1

Graphical Method:
Perform the following steps to set Touch ID to your organization's settings:
1. Open System Preferences
2. Select Touch ID
3. Select the Touch ID settings match your organization's settings
Terminal Method:
For each user, run the following commands to set TouchID to your organization's
parameters:
Use this command for TouchID to unlock the system. Use 0 to disable unlock or 1 to
enable unlock:

```text
$ /usr/bin/sudo -u <username> /usr/bin/bioutil -w -u <0,1>
```

Use this command for TouchID to use ApplePay. Use 0 to disable ApplePay or 1 to
enable ApplePay:

```text
$ /usr/bin/sudo -u <username> /usr/bin/bioutil -w -a <0,1>
```

Use this command to set the timeout at the system level:

```text
$ /usr/bin/sudo usr/bin/bioutil -w -s -o <value≤172800>
```

example:

```text
$ /usr/bin/sudo -u <username> /usr/bin/bioutil -w -u 1
$ /usr/bin/sudo -u <username> /usr/bin/bioutil -w -a 1
$ /usr/bin/sudo usr/bin/bioutil -w -s -o 86400
```

Note: The -s notates a system configuration and does not need to be ran for each user.

## 2.13 Audit Notification & Focus Settings (Manual)

Level: L1

Graphical Method:
Perform the following steps to set Notifications to your organization's requirements:
1. Open System Preferences
2. Select Notifications & Focus
3. Select the setting for Show previews that are withing your organization's
requirements
4. Turn off or mute notifications that may expose information to unauthorized people
that might be able to view screens of organizational computers.

## 2.14 Audit Passwords System Preference Setting (Manual)

Level: L1

Graphical Method:
Perform the following steps to set Password system settings to your organization's
settings:
1. Open System Preferences
2. Select Passwords
3. Enter the user password
4. Select the Detect compromised passwords setting to match your
organization's settings
5. Remove stored passwords that should not be saved.

## 2.15 Audit Dictation (Manual)

Level: L1

Graphical Method:
Perform the following steps to ensure the firewall is enabled:
1. Open System Preferences
2. Select Keyboard
3. Select Dictation
4. Set to your organization's requirements

## 2.16 Audit Internet Accounts for Authorized Use (Manual)

Level: L1

Graphical Method:
Perform the following steps to set accounts in Internet Accounts to your organization's
requirements:
1. Open System Preferences
2. Select Internet Accounts
3. For each account, select the account
4. Verify that each sync option is set to yout organizations requirements
5. (Optional) Select Delete Account... to remove the account
6. (Optional) Select Add Account... to add an account to the system

## 3.1 Ensure Security Auditing Is Enabled (Automated)

Level: L1

Terminal Method:
Perform the following to enable security auditing:
Run the following command to load auditd:

```text
$ /usr/bin/sudo /bin/launchctl load -w /System/Library/LaunchDaemons/com.apple.auditd.plist
```

## 3.2 Ensure Security Auditing Flags For User-Attributable Events Are Configured Per Local Organizational Requirements (Automated)

Level: L2

Terminal Method:
Perform the following to set the required Security Auditing Flags:
Edit the /etc/security/audit_control file and add -fm, ad, -ex, aa, -fr, lo, and -
fw to flags. You can also substitute -all for -fm, -ex, -fr, and -fw.

## 3.3 Ensure install.log Is Retained for 365 or More Days and No Maximum Size (Automated)

Level: L1

Terminal Method:
Perform the following to ensure that install logs are retained for at least 365 days:
Edit the /etc/asl/com.apple.install file and add or modify the ttl value to 365 or
greater on the file line. Also, remove the all_max= setting and value from the file
line.

## 3.4 Ensure Security Auditing Retention Is Enabled (Automated)

Level: L1

Terminal Method:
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

Terminal Method:
Run the following command to enable logging of the firewall:

```text
$ /usr/bin/sudo /usr/libexec/ApplicationFirewall/socketfilterfw --setloggingmode on
Turning on log mode
$ /usr/bin/sudo /usr/libexec/ApplicationFirewall/socketfilterfw --setloggingopt detail
Setting detail log option
```

## 3.7 Audit Software Inventory (Manual)

Level: L2

Delete any unnecessary applications from the system.

## 4.1 Ensure Bonjour Advertising Services Is Disabled (Automated)

Level: L2

Terminal Method:
Run the following command to disable Bonjour Advertising services:

```text
$ /usr/bin/sudo /usr/bin/defaults write /Library/Preferences/com.apple.mDNSResponder.plist NoMulticastAdvertisements -bool true
```

Profile Method:
Create or edit a configuration profile with the following information:
1. The PayloadType string is com.apple.mDNSResponder
2. The key to include is NoMulticastAdvertisements

## 4.2 Ensure HTTP Server Is Disabled (Automated)

Level: L1

Terminal Method:
Run the following command to disable the HTTP server services:

```text
$ sudo /usr/bin/sudo /bin/launchctl unload -w /System/Library/LaunchDaemons/org.apache.httpd.plist
```

## 4.3 Ensure NFS Server Is Disabled (Automated)

Level: L1

Terminal Method:
Run the following command to disable the nfsd fileserver services:

```text
$ /usr/bin/sudo /bin/launchctl disable system/com.apple.nfsd
```

Remove the exported Directory listing.

```text
$ /usr/bin/sudo /bin/rm /etc/exports
```

## 5.1.1 Ensure Home Folders Are Secure (Automated)

Level: L1

Terminal Method:
For each user, run the following command to secure all home folders:

```text
$ /usr/bin/sudo /bin/chmod -R og-rwx /Users/<username>
```

Alternately, run the following command if there needs to be executable access for a
home folder:

```text
$ /usr/bin/sudo /bin/chmod -R og-rw /Users/<username>
```

example:

```text
$ /usr/bin/sudo /bin/chmod -R og-rw /Users/thirduser/
$ /usr/bin/sudo /bin/chmod -R og-rwx /Users/fourthuser/
# /bin/ls -l /Users/
total 0
drwxr-xr-x+ 12 Guest       _guest  384 24 Jul 13:42 Guest
drwxrwxrwt   4 root        wheel   128 22 Jul 11:00 Shared
drwx--x--x+ 18 firstuser   staff   576 10 Aug 14:36 firstuser
drwx--x--x+ 15 seconduser  staff   480 10 Aug 09:16 seconduser
drwx--x--x+ 11 thirduser   staff   352 10 Aug 14:53 thirduser
drwx------+ 11 fourthuser  staff   352 10 Aug 14:53 fourthuser
```

## 5.1.2 Ensure System Integrity Protection Status (SIP) Is Enabled (Automated)

Level: L1

Terminal Method:
Perform the following steps to enable System Integrity Protection:
1. Reboot into the Recovery Partition (reboot and hold down Command (⌘) +
R)
2. Select Utilities
3. Select Terminal
4. Run the following command:

```text
$ /usr/bin/sudo /usr/bin/csrutil enable
Successfully enabled System Integrity Protection. Please restart the machine for the changes to take effect.
```

5. Reboot the computer
Note: If SIP has been disabled, the admin should research why it was disabled. You
might also want to assume that the operating system has been compromised. If you
believe this is the case, back up any files, and do a clean install to a known good
Operating System.
It might be a better option to erase the Mac and reinstall the operating system. That is at
your discretion.
Note: You cannot enable System Integrity Protection from the booted operating system.
If the remediation is attempted in the booted OS and not the Recovery Partition, the
output will give the error csrutil: failed to modify system integrity
configuration. This tool needs to be executed from the Recovery OS.

## 5.1.3 Ensure Apple Mobile File Integrity (AMFI) Is Enabled (Automated)

Level: L1

Terminal Method:
Run the following command to enable the Apple Mobile File Integrity service:

```text
$ /usr/bin/sudo /usr/sbin/nvram boot-args=""
```

## 5.1.4 Ensure Sealed System Volume (SSV) Is Enabled (Automated)

Level: L1

If SSV has been disabled, assume that the operating system has been compromised.
Back up any files, and do a clean install to a known good Operating System.

## 5.1.5 Ensure Appropriate Permissions Are Enabled for System Wide Applications (Automated)

Level: L1

Terminal Method:
Run the following command to change the permissions for each application that does
not meet the requirements:

```text
$ /usr/bin/sudo IFS=$'\n'
for apps in $( /usr/bin/find /System/Volumes/Data/Applications -iname "*\.app" -type d -perm -2 | grep -v Xcode.app ); do
  /bin/chmod -R o-w "$apps"
done
```

Note: Global changes should not be performed where mission-critical applications are
part of the improperly permissioned applications.

## 5.1.6 Ensure No World Writable Files Exist in the System Folder (Automated)

Level: L1

Terminal Method:
Run the following command to set permissions so that folders are not world-writable in
the /System folder:

```text
$ /usr/bin/sudo IFS=$'\n'
for sysPermissions in $( /usr/bin/find /System/Volumes/Data/System -type d -perm -2 | /usr/bin/grep -v "Drop Box" ); do
  /bin/chmod -R o-w "$sysPermissions"
done
```

## 5.1.7 Ensure No World Writable Files Exist in the Library Folder (Automated)

Level: L2

Terminal Method:
Run the following command to set permissions so that folders are not world-writable in
the /System/Volumes/Data/Library folder:

```text
$ /usr/bin/sudo IFS=$'\n'
for libPermissions in $( /usr/bin/find /System/Volumes/Data/Library -type d -perm -2 | /usr/bin/grep -v Caches | /usr/bin/grep -v /Preferences/Audio/Data ); do
  /bin/chmod -R o-w "$libPermissions"
done
```

## 5.2.1 Ensure Password Account Lockout Threshold Is Configured (Automated)

Level: L1

Terminal Method:
Run the following command to set the maximum number of failed login attempts to less
than or equal to 5:

```text
% /usr/bin/sudo /usr/bin/pwpolicy -n /Local/Default -setglobalpolicy "maxFailedLoginAttempts=<value≤5>"
```

example:

```text
% /usr/bin/sudo /usr/bin/pwpolicy -n /Local/Default -setglobalpolicy "maxFailedLoginAttempts=5"
```

Profile Method:
Create or edit a configuration profile with the following information:
1. The PayloadType string is com.apple.mobiledevice.passwordpolicy
2. The key to include is maxFailedAttempts
3. The key must be set to \<integer\>\<value≤5\>\</integer\>
Note: The profile method is the preferred method for setting password policy since -
setglobalpolicy in pwpolicy is deprecated and will likely be removed in a future
macOS release.
Note: This is for the login password only and does not affect the timeout of FileVault.

## 5.2.2 Ensure Password Minimum Length Is Configured (Automated)

Level: L1

Terminal Method:
Run the following command to set the password length to greater than or equal to 15:

```text
$ /usr/bin/sudo /usr/bin/pwpolicy -n /Local/Default -setglobalpolicy "minChars=<value≥15>"
```

example:

```text
$ /usr/bin/sudo /usr/bin/pwpolicy -n /Local/Default -setglobalpolicy "minChars=15"
```

Profile Method:
Create or edit a configuration profile with the following information:
1. The PayloadType string is com.apple.mobiledevice.passwordpolicy
2. The key to include is minLength
3. The key must be set to \<integer\>\<value≥15\>\</integer\>
Note: The profile method is the preferred method for setting password policy since -
setglobalpolicy in pwpolicy is deprecated and will likely be removed in a future
macOS release.

## 5.2.3 Ensure Complex Password Must Contain Alphabetic Characters Is Configured (Manual)

Level: L2

Terminal Method:
Run the following command to set that passwords must contain at least one letter:

```text
$ /usr/bin/sudo /usr/bin/pwpolicy -n /Local/Default -setglobalpolicy -setaccountpolicies "requiresAlpha=<value≥1>"
```

example:

```text
$ /usr/bin/sudo /usr/bin/pwpolicy -n /Local/Default -setglobalpolicy "requiresAlpha=1"
```

Profile Method:
Create or edit a configuration profile with the following information:
1. The PayloadType string is com.apple.mobiledevice.passwordpolicy
2. The key to include is requireAlphanumeric
3. The key must be set to \<true/\>
Note: This profile sets a requirement of both an alphabetical and a numeric character.
Note: The profile method is the preferred method for setting password policy since -
setglobalpolicy in pwpolicy is deprecated and will likely be removed in a future
macOS release.

## 5.2.4 Ensure Complex Password Must Contain Numeric Character Is Configured (Manual)

Level: L2

Terminal Method:
Run the following command to set passwords to require at least one number:

```text
$ /usr/bin/sudo /usr/bin/pwpolicy -n /Local/Default -setglobalpolicy -setaccountpolicies "requiresNumeric=<value≥1>"
```

example:

```text
$ /usr/bin/sudo /usr/bin/pwpolicy -n /Local/Default -setglobalpolicy "requiresNumeric=2"
```

Profile Method:
Create or edit a configuration profile with the following information:
1. The PayloadType string is com.apple.mobiledevice.passwordpolicy
2. The key to include is requireAlphanumeric
3. The key must be set to \<true/\>
Note: This profile sets a requirement of both an alphabetical and a numeric character.
Note: The profile method is the preferred method for setting password policy since -
setglobalpolicy in pwpolicy is deprecated and will likely be removed in a future
macOS release.

## 5.2.5 Ensure Complex Password Must Contain Special Character Is Configured (Manual)

Level: L2

Terminal Method:
Run the following command to set passwords to require at least one special character:

```text
$ /usr/bin/sudo /usr/bin/pwpolicy -n /Local/Default -setglobalpolicy -setaccountpolicies "requiresSymbol=<value≥1>"
```

example:

```text
$ /usr/bin/sudo /usr/bin/pwpolicy -n /Local/Default -setglobalpolicy "requiresSymbol=1"
```

Profile Method:
Create or edit a configuration profile with the following information:
1. The PayloadType string is com.apple.mobiledevice.passwordpolicy
2. The key to include is minComplexChars
3. The key must be set to \<integer\>\<value≥1\>\</integer\>
Note: The profile method is the preferred method for setting password policy since -
setglobalpolicy in pwpolicy is deprecated and will likely be removed in a future
macOS release.

## 5.2.6 Ensure Complex Password Must Contain Uppercase and Lowercase Characters Is Configured (Manual)

Level: L2

Terminal Method:
Run the following command to set passwords to require an upper and lower case letter:

```text
$ /usr/bin/sudo /usr/bin/pwpolicy -n /Local/Default -setglobalpolicy "requiresMixedCase=<value≥1>"
```

example:

```text
$ /usr/bin/sudo /usr/bin/pwpolicy -n /Local/Default -setglobalpolicy "requiresMixedCase=1"
```

## 5.2.7 Ensure Password Age Is Configured (Automated)

Level: L1

Terminal Method:
Run the following command to require that passwords expire after at most 365 days:

```text
$ /usr/bin/sudo /usr/bin/pwpolicy -n /Local/Default -setglobalpolicy "maxMinutesUntilChangePassword=<value≤525600>"
```

example:

```text
$ /usr/bin/sudo /usr/bin/pwpolicy -n /Local/Default -setglobalpolicy "maxMinutesUntilChangePassword=43200"
```

Profile Method:
Create or edit a configuration profile with the following information:
1. The PayloadType string is com.apple.mobiledevice.passwordpolicy
2. The key to include is maxPINAgeInDays
3. The key must be set to \<integer\>\<value≥365\>\</integer\>
Note: The profile method is the preferred method for setting password policy since -
setglobalpolicy in pwpolicy is deprecated and will likely be removed in a future
macOS release.

## 5.2.8 Ensure Password History Is Configured (Automated)

Level: L1

Terminal Method:
Run the following command to require that the password must be different from at least
the last 15 passwords:

```text
$ /usr/bin/sudo /usr/bin/pwpolicy -n /Local/Default -setglobalpolicy "usingHistory=<value≥15>"
```

example:

```text
$ /usr/bin/sudo /usr/bin/pwpolicy -n /Local/Default -setglobalpolicy "usingHistory=15"
```

Profile Method:
Create or edit a configuration profile with the following information:
1. The PayloadType string is com.apple.mobiledevice.passwordpolicy
2. The key to include is pinHistory
3. The key must be set to \<integer\>\<value≥15\>\</integer\>
Note: The profile method is the preferred method for setting password policy since -
setglobalpolicy in pwpolicy is deprecated and will likely be removed in a future
macOS release.

## 5.3 Ensure the Sudo Timeout Period Is Set to Zero (Automated)

Level: L1

Terminal Method:
Run the following command to edit the sudo settings:

```text
$ /usr/bin/sudo /usr/sbin/visudo -f /etc/sudoers.d/<configuration file name>
```

example: $ /usr/bin/sudo /usr/sbin/visudo -f
/etc/sudoers.d/10_cissudoconfiguration
Note: Unlike other Unix and/or Linux distros, macOS will ignore configuration files in the
sudoers.d folder that contain a . so do not add a file extension to the configuration file.
Add the line Defaults timestamp_timeout=0 to the configuration file.
If /etc/sudoers.d/ is not owned by root or in the wheel group, run the following to change
ownership and group:

```text
$ /usr/bin/sudo /usr/sbin/chown -R root:wheel /etc/sudoers.d/
```

## 5.4 Ensure a Separate Timestamp Is Enabled for Each User/tty Combo (Automated)

Level: L1

Terminal Method:
Run the following command to edit the sudo settings:

```text
$ /usr/bin/sudo /usr/sbin/visudo -f /etc/sudoers.d/<configuration file name>
```

example: $ /usr/bin/sudo /usr/sbin/visudo -f
/etc/sudoers.d/10_cissudoconfiguration
Note: Unlike other Unix and/or Linux distros, macOS will ignore configuration files in the
sudoers.d folder that contain a . so do not add a file extension to the configuration file.
Add the line Defaults timestamp_type=tty to the configuration file.
Note: The Defaults timestamp_type=tty line can be added to an existing
configuration file or a new one. That will depend on your organization's preference and
works either way.

## 5.5 Ensure the "root" Account Is Disabled (Automated)

Level: L1

Graphical Method:
Perform the following steps to ensure that the root user is disabled:
1. Open /System/Library/CoreServices/Applications/Directory Utility
2. Click the lock icon to unlock the service
3. Click Edit in the menu bar
4. Click Disable Root User
Terminal Method:
Run the following command to disable the root user:

```text
$ /usr/bin/sudo /usr/sbin/dsenableroot -d
username = root
user password:
```

## 5.6 Ensure Automatic Login Is Disabled (Automated)

Level: L1

Graphical Method:
Perform the following steps to set automatic login to off:
1. Open System Preferences
2. Select Users & Groups
3. Click the lock to authenticate
4. Select Login Options
5. Select Automatic login and set it to Off
Terminal Method:
Run the following command to disable automatic login:

```text
$ /usr/bin/sudo /usr/bin/defaults delete /Library/Preferences/com.apple.loginwindow autoLoginUser
```

Profile Method:
Create or edit a configuration profile with the following information:
1. The PayloadType string is com.apple.loginwindow
2. The key to include is com.apple.login.mcx.DisableAutoLoginClient
3. The key must be set to \<true/\>
Note: If both the profile is enabled and a user is set to autologin, the profile will take
precedent. In this case, the graphical or terminal remediation method should also be
applied in case the profile is ever removed.

## 5.7 Ensure an Administrator Account Cannot Log In to Another User's Active and Locked Session (Automated)

Level: L1

Terminal Method:
Run the following command to disable a user logging into another user's active and/or
locked session:

```text
$ /usr/bin/sudo /usr/bin/security authorizationdb write system.login.screensaver authenticate-session-owner
YES (0)
```

Running this command will disable Touch ID to unlock the screen saver. To re-enable
Touch ID for users, run the following command:

```text
$ /usr/bin/sudo /usr/bin/defaults write /Library/Preferences/com.apple.loginwindow screenUnlockMode -int 1
```

## 5.8 Ensure a Login Window Banner Exists (Automated)

Level: L2

Terminal Method:
Run the following commands to create or edit the login window text and set the proper
permissions:
Edit (or create) a PolicyBanner.txt or PolicyBanner.rtf file, in the
/Library/Security/ folder, to include the required login window banner text.
Perform the following to set permissions on the policy banner file:

```text
$ /usr/bin/sudo /bin/chmod o+r /Library/Security/PolicyBanner.txt
$ /usr/bin/sudo /bin/chmod o+r /Library/Security/PolicyBanner.rtf
```

Note: If your organization uses an .rtfd file to set the policy banner, run $
/usr/bin/sudo /bin/chmod o+rx /Library/Security/PolicyBanner.rtfd to
update the permissions.

## 5.9 Ensure Users' Accounts Do Not Have a Password Hint (Automated)

Level: L1

Graphical Method:
Perform the following steps to remove a user's password hint:
1. Open System Preferences
2. Select Users & Groups
3. Select the Current User
4. Select Change Password
5. Change the password and ensure that no text is entered in the Password hint
box
Note: This will only change the currently logged-in user's password, and not any others
that are not compliant on the Mac. Use the terminal method if multiple users are not in
compliance.
Terminal Method:
Run the following command to remove a user's password hint:

```text
$ /usr/bin/sudo /usr/bin/dscl . -delete /Users/<username> hint
```

example:

```text
$ /usr/bin/sudo /usr/bin/dscl . -delete  /Users/firstuser hint
$ /usr/bin/sudo /usr/bin/dscl . -delete  /Users/seconduser hint
```

## 5.10 Ensure Secure Keyboard Entry Terminal.app Is Enabled (Automated)

Level: L1

Graphical Method:
Perform the following steps to enable secure keyboard entries in Terminal:
1. Open the Applications folder
2. Open the Utilities folder
3. Open Terminal
4. Select Terminal in the Menu Bar
5. Set Secure Keyboard Entry to enabled
Terminal Method:

```text
$ /usr/bin/sudo -u <username> /usr/bin/defaults write -app Terminal SecureKeyboardEntry -bool true
```

example:

```text
$ /usr/bin/sudo -u firstuser /usr/bin/defaults write -app Terminal SecureKeyboardEntry -bool true
```

Profile Method:
Create or edit a configuration profile with the following information:
1. The PayloadType string is com.apple.Terminal
2. The key to include is SecureKeyboardEntry
3. The key must be set to \<true/\>
Note: Since the profile method sets a system-wide setting and not a user-level one, the
profile method is the preferred method. It is always better to set system-wide than per
user.

## 5.11 Ensure XProtect Is Running and Updated (Automated)

Level: L1

Terminal Method:
Run the following command to enable and update XProtect:

```text
$ /usr/bin/sudo /bin/launchctl load -w /Library/Apple/System/Library/LaunchDaemons/com.apple.XProtect.daemon.scan.plist
$ /usr/bin/sudo /bin/launchctl load -w /Library/Apple/System/Library/LaunchDaemons/com.apple.XprotectFramework.PluginService.plist
$ /usr/bin/sudo /usr/sbin/softwareupdate -l --background-critical softwareupdate[97180]: Triggering a background check with forced scan (critical and config-data updates only) ...
```

Note: Xprotect can only be enabled/disabled if SIP (System Integrity Protection) is
disabled. If Xprotect is disabled, the system might be compromised and needs to be
investigated.

## 6.1.1 Ensure Login Window Displays as Name and Password Is Enabled (Automated)

Level: L1

Graphical Method:
Perform the following steps to ensure the login window display name and password:
1. Open System Preferences
2. Select Users and Groups
3. Select Login Options
4. Set Display login window as: to Name and password
Terminal Method:
Run the following command to enable the login window to display name and password:

```text
$ /usr/bin/sudo /usr/bin/defaults write /Library/Preferences/com.apple.loginwindow SHOWFULLNAME -bool true
```

Note: The GUI will not display the updated setting until the current user(s) logs out.
Profile Method:
Create or edit a configuration profile with the following information:
1. The PayloadType string is com.apple.loginwindow
2. The key to include is SHOWFULLNAME
3. The key must be set to \<true/\>

## 6.1.2 Ensure Show Password Hints Is Disabled (Automated)

Level: L1

Graphical Method:
Perform the following steps to disable password hints from being shown:
1. Open System Preferences
2. Select Users & Groups
3. Select Login Options
4. Set Show password hints to disabled
Terminal Method:
Run the following command to disable password hints:

```text
$ /usr/bin/sudo /usr/bin/defaults write /Library/Preferences/com.apple.loginwindow RetriesUntilHint -int 0
```

Profile Method:
Create or edit a configuration profile with the following information:
1. The PayloadType string is com.apple.loginwindow
2. The key to include is RetriesUntilHint
3. The key must be set to \<integer\>0\</integer\>

## 6.1.3 Ensure Guest Account Is Disabled (Automated)

Level: L1

Graphical Method:
Perform the following steps to disable guest account availability:
1. Open System Preferences
2. Select Users & Groups
3. Select Guest User
4. Set Allow guests to log in to this computer to disabled
Terminal Method:
Run the following command to disable the guest account:

```text
$ /usr/bin/sudo /usr/bin/defaults write /Library/Preferences/com.apple.loginwindow GuestEnabled -bool false
```

Profile Method:
Create or edit a configuration profile with the following information:
1. The PayloadType string is com.apple.MCX
2. The key to include is DisableGuestAccount
3. The key must be set to \<true/\>

## 6.1.4 Ensure Guest Access to Shared Folders Is Disabled (Automated)

Level: L1

Graphical Method:
Perform the following steps to no longer allow guest user access to shared folders:
1. Open `System Preferences
2. Select `Users & Groups
3. Select `Guest User
4. Set Allow guest users to connect to shared folders to disabled
Terminal Method:
Run the following commands to verify that shared folders are not accessible to guest
users:

```text
$ /usr/bin/sudo /usr/sbin/sysadminctl -smbGuestAccess off
```

## 6.1.5 Ensure the Guest Home Folder Does Not Exist (Automated)

Level: L1

Terminal Method:
Run the following command to remove the Guest user home folder:

```text
$ /usr/bin/sudo /bin/rm -R /Users/Guest
```

## 6.2 Ensure Show All Filename Extensions Setting is Enabled (Automated)

Level: L1

Graphical Method:
Perform the following steps to ensure file extensions are shown:
1. Open Finder
2. Select Finder in the menu bar
3. Select Preferences
4. Select Advanced
5. Set Show all filename extensions to enabled
Terminal Method:
Run the following command to enable displaying of file extensions:

```text
$ /usr/bin/sudo -u <username> /usr/bin/defaults write /Users/<username>/Library/Preferences/.GlobalPreferences.plist AppleShowAllExtensions -bool true
$ /usr/bin/sudo killall Finder
```

example:

```text
$ /usr/bin/sudo -u seconduser /usr/bin/defaults write /Users/secondname/Library/Preferences/.GlobalPreferences.plist AppleShowAllExtensions -bool true
$ /usr/bin/sudo killall Finder
```

## 7.1.1 Ensure Protect Mail Activity in Mail Is Enabled (Manual)

Level: L2

Graphical Method:
Perform the following steps to enabled protect mail activity:
1. Open Mail
2. Select Mail in the menu bar
3. Select Preferences...
4. Select Privacy
5. Set Protect Mail Activity to enabled

## 7.2.1 Ensure Automatic Opening of Safe Files in Safari Is Disabled (Automated)

Level: L1

Profile Method:
Create or edit a configuration profile with the following information:
1. The PayloadType string is com.apple.Safari
2. The key to include is AutoOpenSafeDownloads
3. The key must be set to: \<false/\>
Note: Since the profile method sets a system-wide setting and not a user-level one, the
profile method is the preferred method. It is always better to set system-wide than per
user.
Graphical Method:
Perform the following steps to set safe files to not open after downloading in Safari:
1. Open Safari
2. Select Safari from the menu bar
3. Select Preferences
4. Select General
5. Set Open "safe" files after downloading to disabled
Terminal Method:
Run the following command to disable safe files from not opening when downloaded in
Safari:

```text
$ /usr/bin/sudo -u <username> /usr/bin/defaults write /Users/<username>/Library/Containers/com.apple.Safari/Data/Library/Preferences/com.apple.Safari AutoOpenSafeDownloads -bool false
```

example:

```text
$ /usr/bin/sudo -u firstuser /usr/bin/defaults write /Users/firstuser/Library/Containers/com.apple.Safari/Data/Library/Preferences/com.apple.Safari AutoOpenSafeDownloads -bool false
```

Note: To run the Terminal commands, Terminal must be granted Full Disk Access in
the Security & Privacy pane in System Preferences.

## 7.2.2 Audit History and Remove History Items (Manual)

Level: L2

Profile Method:
Create or edit a configuration profile with the following information:
1. The PayloadType string is com.apple.Safari
2. The key to include is HistoryAgeInDaysLimit
3. The key must be set to: \<integer\>\<1,7,14,31,365,36500\>\</integer\>
Note: Setting the plist key to a value that is not represented by the GUI could cause
issues.
Note: Since the profile method sets a system-wide setting and not a user-level one, the
profile method is the preferred method. It is always better to set system-wide than per
user.
Graphical Method:
Perform the following steps to set Safari to remove history after a set amount of days:
1. Open Safari
2. Select Safari from the menu bar
3. Select Preferences
4. Select General
5. Set Remove history items to your organization's requirements
Terminal Method:
Run the following command to set when Safari will remove history items:

```text
$ /usr/bin/sudo -u <username> /usr/bin/defaults write /Users/<username>/Library/Containers/com.apple.Safari/Data/Library/Preferences/com.apple.Safari HistoryAgeInDaysLimit -int <1,7,14,31,365,36500>
```

example:

```text
$ /usr/bin/sudo -u firstuser /usr/bin/defaults write /Users/firstuser/Library/Containers/com.apple.Safari/Data/Library/Preferences/com.apple.Safari HistoryAgeInDaysLimit -int 36500
$ /usr/bin/sudo -u seconduser /usr/bin/defaults write /Users/seconduser/Library/Containers/com.apple.Safari/Data/Library/Preferences/com.apple.Safari HistoryAgeInDaysLimit -int 365
$ /usr/bin/sudo -u thirduser /usr/bin/defaults write /Users/thirduser/Library/Containers/com.apple.Safari/Data/Library/Preferences/com.apple.Safari HistoryAgeInDaysLimit -int 31
$ /usr/bin/sudo -u fourthuser /usr/bin/defaults write /Users/fourthuser/Library/Containers/com.apple.Safari/Data/Library/Preferences/com.apple.Safari HistoryAgeInDaysLimit -int 14
$ /usr/bin/sudo -u fifthuser /usr/bin/defaults write /Users/fifthuser/Library/Containers/com.apple.Safari/Data/Library/Preferences/com.apple.Safari HistoryAgeInDaysLimit -int 7
$ /usr/bin/sudo -u sixthuser /usr/bin/defaults write /Users/sixthuser/Library/Containers/com.apple.Safari/Data/Library/Preferences/com.apple.Safari HistoryAgeInDaysLimit -int 1
```

Note: Setting the plist key to a value that is not represented by the GUI could cause
issues.
Note: To run the Terminal commands, Terminal must be granted Full Disk Access in
the Security & Privacy pane in System Preferences.

## 7.2.3 Audit Passwords System Preference Setting (Manual)

Level: L1

Graphical Method:
Perform the following steps to set Password system settings to your organization's
settings:
1. Open System Preferences
2. Select Passwords
3. Enter the user password
4. Select the Detect compromised passwords setting to match your
organization's settings
5. Remove stored passwords that should not be saved.

## 7.2.4 Ensure Warn When Visiting A Fradulent Website in Safari Is Enabled (Automated)

Level: L1

Profile Method:
Create or edit a configuration profile with the following information:
1. The PayloadType string is com.apple.Safari
2. The key to include is WarnAboutFraudulentWebsites
3. The key must be set to: \<true/\>
Graphical Method:
Perform the following steps to set Safari to warn when visiting a fraudulent site:
1. Open Safari
2. Select Safari from the menu bar
3. Select Preferences
4. Select Security
5. Set Warn when visiting a fraudulent site to enabled
Terminal Method:
Run the following command to enable warn when visiting a fraudulent site in Safari:

```text
$ /usr/bin/sudo -u <username> /usr/bin/defaults write /Users/<username>/Library/Containers/com.apple.Safari/Data/Library/Preferences/com.apple.Safari WarnAboutFraudulentWebsites -bool false
```

example:

```text
$ /usr/bin/sudo -u firstuser /usr/bin/defaults write /Users/firstuser/Library/Containers/com.apple.Safari/Data/Library/Preferences/com.apple.Safari WarnAboutFraudulentWebsites -bool false
```

Note: To run the Terminal commands, Terminal must be granted Full Disk Access in
the Security & Privacy pane in System Preferences.

## 7.2.5 Ensure Prevent Cross-site Tracking in Safari Is Enabled (Automated)

Level: L1

Profile Method:
Create or edit a configuration profile with the following information:
1. The PayloadType string is com.apple.Safari
2. The key to include is BlockStoragePolicy
3. The key must be set to: 2
4. The key to also include is WebKitPreferences.storageBlockingPolicy
5. The key must be set to: 1
6. The key to also include is WebKitStorageBlockingPolicy
7. The key must be set to: 1
Note: Since the profile method sets a system-wide setting and not a user-level one, the
profile method is the preferred method. It is always better to set system-wide than per
user.
Graphical Method:
Perform the following steps to set prevent cross-site tracking in Safari to enabled:
1. Open Safari
2. Select Safari from the menu bar
3. Select Preferences
4. Select Privacy
5. Set Prevent cross-site tracking is enable
Terminal Method:
Run the following command to enable Safari to prevent cross-site tracking:

```text
$ /usr/bin/sudo -u <username> /usr/bin/defaults write /Users/<username>/Library/Containers/com.apple.Safari/Data/Library/Preferences/com.apple.Safari BlockStoragePolicy -int 2
$ /usr/bin/sudo -u <username> /usr/bin/defaults write /Users/<username>/Library/Containers/com.apple.Safari/Data/Library/Preferences/com.apple.Safari WebKitPreferences.storageBlockingPolicy -int 1
$ /usr/bin/sudo -u <username> /usr/bin/defaults write /Users/<username>/Library/Containers/com.apple.Safari/Data/Library/Preferences/com.apple.Safari WebKitStorageBlockingPolicy -int 1
```

example:

```text
$ /usr/bin/sudo -u firstuser /usr/bin/defaults write /Users/firstuser/Library/Containers/com.apple.Safari/Data/Library/Preferences/com.apple.Safari BlockStoragePolicy -int 2
$ /usr/bin/sudo -u firstuser /usr/bin/defaults write /Users/firstuser/Library/Containers/com.apple.Safari/Data/Library/Preferences/com.apple.Safari WebKitPreferences.storageBlockingPolicy -int 1
$ /usr/bin/sudo -u firstuser /usr/bin/defaults write /Users/firstuser/Library/Containers/com.apple.Safari/Data/Library/Preferences/com.apple.Safari WebKitStorageBlockingPolicy -int 1
```

Note: To run the Terminal commands, Terminal must be granted Full Disk Access in
the Security & Privacy pane in System Preferences.

## 7.2.6 Audit Hide IP Address in Safari Setting (Manual)

Level: L2

Graphical Method:
Perform the following steps to set Safari whether or not to hide IP addresses from
trackers:
1. Open Safari
2. Select Safari from the menu bar
3. Select Preferences
4. Select Privacy
5. Set Hide IP address from trackers to your organization's requirements
Terminal Method:
Run the following command to enable or disable hiding IP addresses from trackers in
Safari:

```text
$ /usr/bin/sudo -u <username> /usr/bin/defaults write /Users/<username>/Library/Containers/com.apple.Safari/Data/Library/Preferences/com.apple.Safari WBSPrivacyProxyAvailabilityTraffic -int <130272/130276>
```

33422560 will set hide IP address from trackers to disabled. 33422564 will enable from
Trackers Only, and 33422572 will enabled from Trackers and Websites.
example:

```text
$ /usr/bin/sudo -u firstuser /usr/bin/defaults write /Users/firstuser/Library/Containers/com.apple.Safari/Data/Library/Preferences/com.apple.Safari WBSPrivacyProxyAvailabilityTraffic -int 33422560
$ /usr/bin/sudo -u seconduser /usr/bin/defaults write /Users/seconduser/Library/Containers/com.apple.Safari/Data/Library/Preferences/com.apple.Safari WBSPrivacyProxyAvailabilityTraffic -int 33422564
$ /usr/bin/sudo -u thirduser /usr/bin/defaults write /Users/thirduser/Library/Containers/com.apple.Safari/Data/Library/Preferences/com.apple.Safari WBSPrivacyProxyAvailabilityTraffic -int 33422572
```

Note: To run the Terminal commands, Terminal must be granted Full Disk Access in
the Security & Privacy pane in System Preferences.

## 7.2.7 Ensure Advertising Privacy Protection in Safari Is Enabled (Automated)

Level: L1

Profile Method:
Create or edit a configuration profile with the following information:
1. The PayloadType string is com.apple.Safari
2. The key to include is WebKitPreferences.privateClickMeasurementEnabled
3. The key must be set to: \<true/\>
Note: A user can still uncheck this option in the GUI, but it remains on in the
background and will show it enabled when re-launching Safari.
Graphical Method:
Perform the following steps to set Safari to allow privacy-preserving measurement of ad
effectiveness:
1. Open Safari
2. Select Safari from the menu bar
3. Select Prefernces
4. Select Privacy
5. Set Warn when visiting a fraudulent site to enabled
Terminal Method:
Run the following command to enable allow privacy-preserving measurement of ad
effectiveness in Safari:

```text
$ /usr/bin/sudo -u <username> /usr/bin/defaults write /Users/<username>/Library/Containers/com.apple.Safari/Data/Library/Preferences/com.apple.Safari WebKitPreferences.privateClickMeasurementEnabled -bool true
```

example:

```text
$ /usr/bin/sudo -u firstuser /usr/bin/defaults write /Users/firstuser/Library/Containers/com.apple.Safari/Data/Library/Preferences/com.apple.Safari WebKitPreferences.privateClickMeasurementEnabled -bool true
```

Note: To run the Terminal commands, Terminal must be granted Full Disk Access in
the Security & Privacy pane in System Preferences.

## 7.2.8 Ensure Show Full Website Address in Safari Is Enabled (Automated)

Level: L1

Profile Method:
Create or edit a configuration profile with the following information:
1. The PayloadType string is com.apple.Safari
2. The key to include is ShowFullURLInSmartSearchField
3. The key must be set to: \<true/\>
Note: Since the profile method sets a system-wide setting and not a user-level one, the
profile method is the preferred method. It is always better to set system-wide than per
user.
Graphical Method:
Perform the following steps to set Safari to show full website addresses:
1. Open Safari
2. Select Safari from the menu bar
3. Select Preferences
4. Select Security
5. Set Show full website address to enabled
Terminal Method:
Run the following command to enable showing full website addresses in Safari:

```text
$ /usr/bin/sudo -u <username> /usr/bin/defaults write /Users/<username>/Library/Containers/com.apple.Safari/Data/Library/Preferences/com.apple.Safari ShowFullURLInSmartSearchField -bool true
```

example:

```text
$ /usr/bin/sudo -u firstuser /usr/bin/defaults write /Users/firstuser/Library/Containers/com.apple.Safari/Data/Library/Preferences/com.apple.Safari ShowFullURLInSmartSearchField -bool true
```

Note: To run the Terminal commands, Terminal must be granted Full Disk Access in
the Security & Privacy pane in System Preferences.

## 7.2.9 Audit AutoFill (Manual)

Level: L2

Profile Method:
Create or edit a configuration profile with the following information:
1. The PayloadType string is com.apple.Safari
2. The key to include is AutoFillFromAddressBook
3. The key must be set to: \<\<true/false\>/\>
4. The key to include is AutoFillPasswords
5. The key must be set to: \<\<true/false\>/\>
6. The key to include is AutoFillCreditCardData
7. The key must be set to: \<\<true/false\>/\>
8. The key to include is AutoFillMiscellaneousForms
9. The key must be set to: \<\<true/false\>/\>

## 7.2.10 Audit Pop-up Windows (Manual)

Level: L1

Graphical Method:
Perform the following to configure pop-ups in Safari:
1. Open Safari
2. Select Safari from the menu bar
3. Select Preferences
4. Select Websites
5. Select Pop-up Windows
6. Set all websites to Block and Notify or Block, listed in Allow pop-up
windows on the website below:, or select Remove to remove a website
7. Set that When visiting other websites is set to Block and Notify or
Block

## 7.2.11 Ensure Show Status Bar Is Enabled (Automated)

Level: L1

Profile Method:
Create or edit a configuration profile with the following information:
1. The PayloadType string is com.apple.Safari
2. The key to include is ShowOverlayStatusBar
3. The key must be set to: \<true/\>
