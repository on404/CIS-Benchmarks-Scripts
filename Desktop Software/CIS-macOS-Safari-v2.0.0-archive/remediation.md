# Remediation steps - CIS macOS Safari Benchmark v2.0.0 (archived)

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 Ensure 'Open "safe" files after downloading' is 'Disabled' (Scored)

Level: L1

Follow the below steps to set Open "safe" files after downloading to Disabled:
1. Click Safari.
2. Click Preferences.
3. Click General.
4. Uncheck the Open "safe" files after downloading checkbox.
To configure the plist follow the below steps:
1. Open the com.apple.Safari.plist.
2. Find the token \<key\>AutoOpenSafeDownloads\</key\>
3. Ensure this token is immediately followed by \<false/\>

## 3.1 Ensure 'AutoFill web forms: User names and passwords' is 'Disabled' (Scored)

Level: L2

Follow the below steps to set AutoFill web forms: User names and passwords to
Disabled:
1. Click Safari.
2. Click Preferences.
3. Click AutoFill.
4. Uncheck AutoFill web forms: User names and passwords.
To configure the plist follow the below steps:
1. Open the com.apple.Safari.plist.
2. Find the token \<key\>AutoFillPasswords\</key\>
3. Ensure this token is immediately followed by \<false/\>

## 3.2 Ensure 'AutoFill web forms: Credit cards' is 'Disabled' (Scored)

Level: L2

Follow the below steps to set AutoFill web forms: Credit cards to Disabled:
1. Click Safari.
2. Click Preferences.
3. Click AutoFill.
4. Uncheck AutoFill web forms: Credit cards.
To configure the plist follow the below steps:
1. Open the com.apple.Safari.plist.
2. Find the token \<key\>AutoFillCreditCardData\</key\>
3. Ensure this token is immediately followed by \<false/\>

## 3.3 Ensure 'AutoFill web forms: Other forms' is 'Disabled' (Scored)

Level: L2

Follow the below steps to set AutoFill web forms: Other forms to Disabled:
1. Click Safari.
2. Click Preferences.
3. Click AutoFill.
4. Uncheck AutoFill web forms: Other forms.
To configure the plist follow the below steps:
1. Open the com.apple.Safari.plist.
2. Find the token \<key\>AutoFillMiscellaneousForms\</key\>
3. Ensure this token is immediately followed by \<false/\>

## 4.1 Ensure 'AutoFill user names and passwords' is 'Disabled' (Scored)

Level: L2

Follow the below steps to set AutoFill user names and passwords to Disabled:
1. Click Safari.
2. Click Preferences.
3. Click Passwords.
4. Uncheck the AutoFill user names and passwords checkbox.
To configure the plist follow the below steps:
1. Open the com.apple.Safari.plist.
2. Find the token \<key\>AutoFillPasswords\</key\>
3. Ensure this token is immediately followed by \<false/\>

## 6.1 Ensure 'Warn when visiting a fraudulent website' is 'Enabled' (Scored)

Level: L1

Follow the below steps to set Warn when visiting a fraudulent website to Enabled:
1. Click Safari.
2. Click Preferences.
3. Click AutoFill.
4. Check the Warn when visiting a fraudulent website checkbox.
To configure the plist follow the below steps:
1. Open the com.apple.Safari.plist.
2. Find the token \<key\>WarnAboutFraudulentWebsites\</key\>
3. Ensure this token is immediately followed by \<true/\>

## 6.2 Ensure 'Enable JavaScript' is 'Disabled' (Scored)

Level: L2

Follow the below steps to set Enable JavaScript to Disabled:
1. Click Safari.
2. Click Preferences.
3. Click AutoFill.
4. Uncheck the Enable JavaScript checkbox.
To configure the plist follow the below steps:
1. Open the com.apple.Safari.plist.
2. Find the token \<key\>WebKitJavaScriptEnabled\</key\>
3. Ensure this token is immediately followed by \<false/\>

## 6.3 Ensure 'Block pop-up windows' is 'Enabled' (Scored)

Level: L2

Follow the below steps to set Block pop-up windows to Enabled:
1. Click Safari.
2. Click Preferences.
3. Click Security.
4. Check the Block pop-up windows checkbox
To configure the plist follow the below steps:
1. Open the com.apple.Safari.plist.
2. Find the token \<key\>WebKitJavaScriptCanOpenWindowsAutomatically\</key\>
3. Ensure this token is immediately followed by \<false/\>

## 7.1 Ensure 'Cookies and website data' is set to 'Allow from websites I visit' (Scored)

Level: L1

Follow the below steps to set Cookies and website data to Allow from websites I
visit:
1. Click Safari.
2. Click Preferences.
3. Click Privacy.
4. Set Cookies and website data to Allow from websites I visit.
To configure the plist follow the below steps:
1. Open the com.apple.Safari.plist.
2. Find the token \<key\>BlockStoragePolicy\</key\>
3. Ensure this token is immediately followed by \<integer\>3\</integer\>

## 10.1 Ensure 'Show full website address' is 'Enabled' (Scored)

Level: L1

Follow the below steps to set Show full website address to Enabled:
1. Click Safari.
2. Click Preferences.
3. Click Advanced.
4. Check Show full website address checkbox.
To configure the plist follow the below steps:
1. Open the com.apple.Safari.plist.
2. Find the token \<key\>ShowFullURLInSmartSearchField\</key\>
3. Ensure this token is immediately followed by \<true/\>

## 11.1 Ensure 'Show Status Bar' is not 'Hidden' (Scored)

Level: L1

Follow the below steps to set Show Status Bar:
1. Click View.
2. Click Show Status Bar.
To configure the plist follow the below steps:
1. Open the com.apple.Safari.plist.
2. Find the token \<key\>ShowOverlayStatusBar\<key\>
3. Ensure this token is immediately followed by \<true/\>
