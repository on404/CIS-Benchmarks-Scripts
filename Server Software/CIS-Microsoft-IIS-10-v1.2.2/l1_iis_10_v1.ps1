#Requires -Version 5.1
<#
  CIS Microsoft IIS 10 Benchmark v1.2.2 - Level 1
  The commands from the benchmark, one setting at a time. Nothing changes without -Apply.
  List the settings:             .\l1_iis_10_v1.ps1
  List them with the commands:   .\l1_iis_10_v1.ps1 -Show
  Preview settings:              .\l1_iis_10_v1.ps1 -Apply -Only 1.2,1.3 -WhatIf
  Run settings by number:        .\l1_iis_10_v1.ps1 -Apply -Only 1.2,1.3
  Needs: Windows PowerShell as administrator on the web server
  Every setting is marked review: read the commands and replace the example names and <...> values first.
  There is no undo. Test on a test system first.
#>
[CmdletBinding(SupportsShouldProcess)]
param(
    [switch]$Show,      # print the commands too
    [switch]$Apply,     # run the settings named with -Only
    [string[]]$Only     # settings by number
)

$settings = @(
    @{ Id = '1.2'; Title = 'Ensure ''Host headers'' are on all sites (Automated)'; Why = 'it has a value to fill in; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
cmd /c '%systemroot%\system32\inetsrv\appcmd.exe set config  -section:system.applicationHost/sites /"[name=''<website'
name>'].bindings.[protocol='http',bindingInformation='*:80:<host
header>'].bindingInformation:"*:80:<host header>""  /commit:apphost

Set-WebConfigurationProperty -pspath 'MACHINE/WEBROOT/APPHOST'  -filter 'system.applicationHost/sites/site[@name='<website
name>']/bindings/binding[@protocol='http' and @bindingInformation='*:80:']' -name 'bindingInformation' -value '*:80:<host header value>'
'@ }
    @{ Id = '1.3'; Title = 'Ensure ''Directory browsing'' is set to Disabled (Automated)'; Why = 'it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
cmd /c '%systemroot%\system32\inetsrv\appcmd set config /section:directoryBrowse /enabled:false'

Set-WebConfigurationProperty -Filter system.webserver/directorybrowse -PSPath iis:\ -Name Enabled  -Value False
'@ }
    @{ Id = '1.4'; Title = 'Ensure ''application pool identity'' is configured for all application pools (Automated)'; Why = 'it has a value to fill in; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
cmd /c '%systemroot%\system32\inetsrv\appcmd set config /section:applicationPools /[name=''<apppool name>''].processModel.identityType:ApplicationPoolIdentity'

Set-WebConfigurationProperty -pspath 'MACHINE/WEBROOT/APPHOST'  -filter 'system.applicationHost/applicationPools/add[@name='<apppool name>']/processModel' -name 'identityType' -value 'ApplicationPoolIdentity'
'@ }
    @{ Id = '1.5'; Title = 'Ensure ''unique application pools'' is set for sites (Automated)'; Why = 'it has a value to fill in; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
cmd /c '%systemroot%\system32\inetsrv\appcmd set app ''<website name>/'' /applicationpool:<apppool name>'

Set-ItemProperty -Path 'IIS:\Sites\<website name>' -Name applicationPool -Value <apppool name>
'@ }
    @{ Id = '1.6'; Title = 'Ensure ''application pool identity'' is configured for anonymous user identity (Automated)'; Why = 'it has a value to fill in; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
cmd /c '%systemroot%\system32\inetsrv\appcmd set config -section:anonymousAuthentication /username:"" --password'

Set-ItemProperty -Path IIS:\AppPools\<apppool name> -Name passAnonymousToken -Value True
'@ }
    @{ Id = '1.7'; Title = 'Ensure'' WebDav'' feature is disabled (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
Uninstall-WindowsFeature Web-DAV-Publishing
'@ }
    @{ Id = '2.1'; Title = 'Ensure ''global authorization rule'' is set to restrict access (Manual)'; Why = 'CIS marks it as Manual; it has a value to fill in; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
cmd /c '%systemroot%\system32\inetsrv\appcmd set config  -section:system.webServer/security/authorization /-"[users=''*'',roles='''',verbs='''']" %systemroot%\system32\inetsrv\appcmd set config  -section:system.webServer/security/authorization /+"[accessType=''Allow'',roles=''Administrators'']"'

Remove-WebConfigurationProperty  -pspath 'MACHINE/WEBROOT/APPHOST'  -filter "system.webServer/security/authorization" -name "." -AtElement @{users='*';roles='';verbs=''}
Add-WebConfigurationProperty -pspath 'MACHINE/WEBROOT/APPHOST'  -filter "system.webServer/security/authorization" -name "." -value @{accessType='Allow';roles='Administrators'}
'@ }
    @{ Id = '2.2'; Title = 'Ensure access to sensitive site features is restricted to authenticated principals only (Manual)'; Why = 'CIS marks it as Manual; it has a value to fill in; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
cmd /c '%systemroot%\system32\inetsrv\appcmd set config  -section:system.web/authentication /mode:<Windows|Passport|Forms>'

Set-WebConfigurationProperty -pspath 'MACHINE/WEBROOT/APPHOST' -location '<website
location>' -filter 'system.webServer/security/authentication/anonymousAuthentication' -name 'enabled' -value 'False'
Set-WebConfigurationProperty -pspath 'MACHINE/WEBROOT/APPHOST' -location '<website
location>' -filter 'system.webServer/security/authentication/windowsAuthentication' -name 'enabled' -value 'True'
'@ }
    @{ Id = '2.3'; Title = 'Ensure ''forms authentication'' require SSL (Automated)'; Why = 'it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
cmd /c '%systemroot%\system32\inetsrv\appcmd set config  -section:system.web/authentication /mode:Forms'

Set-WebConfigurationProperty -pspath 'MACHINE/WEBROOT/APPHOST/Default Web Site'  -filter 'system.web/authentication/forms' -name 'requireSSL' -value 'True'
'@ }
    @{ Id = '2.5'; Title = 'Ensure ''cookie protection mode'' is configured for forms authentication (Automated)'; Why = 'it has a value to fill in; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Set-WebConfigurationProperty -pspath 'MACHINE/WEBROOT/APPHOST/<website name>'  -filter 'system.web/authentication/forms' -name 'protection' -value 'All'
'@ }
    @{ Id = '2.6'; Title = 'Ensure transport layer security for ''basic authentication'' is configured (Automated)'; Why = 'it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Set-WebConfigurationProperty -pspath 'MACHINE/WEBROOT/APPHOST' -location '<website
name>' -filter 'system.webServer/security/access' -name 'sslFlags' -value 'Ssl'
'@ }
    @{ Id = '2.7'; Title = 'Ensure ''passwordFormat'' is not set to clear (Automated)'; Why = 'it has a value to fill in; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Set-WebConfigurationProperty -pspath 'MACHINE/WEBROOT/APPHOST/<website name>'  -filter 'system.web/authentication/forms/credentials' -name 'passwordFormat' -value 'SHA1'
'@ }
    @{ Id = '3.4'; Title = 'Ensure IIS HTTP detailed errors are hidden from displaying remotely (Automated)'; Why = 'it has a value to fill in; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Set-WebConfigurationProperty -pspath 'MACHINE/WEBROOT/APPHOST/<website name>'  -filter "system.webServer/httpErrors" -name "errorMode" -value "DetailedLocalOnly"
'@ }
    @{ Id = '3.9'; Title = 'Ensure ''MachineKey validation method - .Net 4.5'' is configured (Automated)'; Why = 'it has a value to fill in; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
cmd /c '%systemroot%\system32\inetsrv\appcmd set config /commit:WEBROOT /section:machineKey /validation:<validation method>'

Set-WebConfigurationProperty -pspath 'MACHINE/WEBROOT'  -filter "system.web/machineKey" -name "validation" -value "<validation method>"
'@ }
    @{ Id = '3.10'; Title = 'Ensure global .NET trust level is configured (Automated)'; Why = 'it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
cmd /c '%systemroot%\system32\inetsrv\appcmd set config /commit:WEBROOT /section:trust /level:Medium'

Set-WebConfigurationProperty -pspath 'MACHINE/WEBROOT'  -filter "system.web/trust" -name "level" -value "Medium"
'@ }
    @{ Id = '4.5'; Title = 'Ensure Double-Encoded requests will be rejected (Automated)'; Why = 'it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
cmd /c '%systemroot%\system32\inetsrv\appcmd set config /section:requestfiltering /allowDoubleEscaping:false'

Set-WebConfigurationProperty -pspath 'MACHINE/WEBROOT/APPHOST' -filter "system.webServer/security/requestFiltering" -name "allowDoubleEscaping" -value "False"
'@ }
    @{ Id = '4.6'; Title = 'Ensure ''HTTP Trace Method'' is disabled (Manual)'; Why = 'CIS marks it as Manual; it has a value to fill in; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
cmd /c '%systemroot%\system32\inetsrv\appcmd set config /section:requestfiltering /+verbs.[verb=''TRACE'',allowed=''false'']'

Add-WebConfigurationProperty -pspath 'MACHINE/WEBROOT/APPHOST'  -filter "system.webServer/security/requestFiltering/verbs" -name "." -value @{verb='TRACE';allowed='False'}
'@ }
    @{ Id = '4.7'; Title = 'Ensure Unlisted File Extensions are not allowed (Automated)'; Why = 'it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
cmd /c '%systemroot%\system32\inetsrv\appcmd set config /section:requestfiltering /fileExtensions.allowunlisted:false'

Set-WebConfigurationProperty -pspath 'MACHINE/WEBROOT/APPHOST'  -filter "system.webServer/security/requestFiltering/fileExtensions" -name "allowUnlisted" -value "False"
'@ }
    @{ Id = '4.8'; Title = 'Ensure Handler is not granted Write and Script/Execute (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
cmd /c '%systemroot%\system32\inetsrv\appcmd set config /section:handlers /accessPolicy:Read,Script'

Set-WebConfigurationProperty -pspath 'MACHINE/WEBROOT/APPHOST'  -filter "system.webServer/handlers" -name "accessPolicy" -value "Read,Script"
'@ }
    @{ Id = '4.9'; Title = 'Ensure ''notListedIsapisAllowed'' is set to false (Automated)'; Why = 'it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
cmd /c '%systemroot%\system32\inetsrv\appcmd.exe set config  -section:system.webServer/security/isapiCgiRestriction /notListedIsapisAllowed:false'

Set-WebConfigurationProperty -pspath 'MACHINE/WEBROOT/APPHOST'  -filter "system.webServer/security/isapiCgiRestriction" -name "notListedIsapisAllowed" -value "False"
'@ }
    @{ Id = '4.10'; Title = 'Ensure ''notListedCgisAllowed'' is set to false (Automated)'; Why = 'it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
cmd /c '%systemroot%\system32\inetsrv\appcmd.exe set config  -section:system.webServer/security/isapiCgiRestriction /notListedCgisAllowed:false'

Set-WebConfigurationProperty -pspath 'MACHINE/WEBROOT/APPHOST'  -filter "system.webServer/security/isapiCgiRestriction" -name "notListedCgisAllowed" -value "False"
'@ }
    @{ Id = '4.11'; Title = 'Ensure ''Dynamic IP Address Restrictions'' is enabled (Manual)'; Why = 'CIS marks it as Manual; it has a value to fill in; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Set-WebConfigurationProperty -pspath 'MACHINE/WEBROOT/APPHOST'  -filter "system.webServer/security/dynamicIpSecurity/denyByConcurrentRequests" -name "enabled" -value "True"
Set-WebConfigurationProperty -pspath 'MACHINE/WEBROOT/APPHOST'  -filter "system.webServer/security/dynamicIpSecurity/denyByConcurrentRequests" -name "maxConcurrentRequests" -value <number of requests>
'@ }
    @{ Id = '5.1'; Title = 'Ensure Default IIS web log location is moved (Automated)'; Why = 'it has a value to fill in; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
cmd /c '%systemroot%\system32\inetsrv\appcmd set config -section:sites -siteDefaults.logfile.directory:<new log location>'

Set-WebConfigurationProperty -pspath 'MACHINE/WEBROOT/APPHOST' -filter "system.applicationHost/sites/siteDefaults/logFile" -name "directory" -value <new log location>
'@ }
    @{ Id = '6.1'; Title = 'Ensure FTP requests are encrypted (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
cmd /c '%systemroot%\system32\inetsrv\appcmd.exe set config  -section:system.applicationHost/sites /siteDefaults.ftpServer.security.ssl.controlChannelPolicy:"SslRequire" /siteDefaults.ftpServer.security.ssl.dataChannelPolicy:"SslRequire"'
/commit:apphost

Set-WebConfigurationProperty -pspath 'MACHINE/WEBROOT/APPHOST' -filter "system.applicationHost/sites/siteDefaults/ftpServer/security/ssl" -name "controlChannelPolicy" -value "SslRequire"
Set-WebConfigurationProperty -pspath 'MACHINE/WEBROOT/APPHOST' -filter "system.applicationHost/sites/siteDefaults/ftpServer/security/ssl" -name "dataChannelPolicy" -value "SslRequire"
'@ }
    @{ Id = '6.2'; Title = 'Ensure FTP Logon attempt restrictions is enabled (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
cmd /c '%systemroot%\system32\inetsrv\appcmd.exe set config  -section:system.ftpServer/security/authentication /denyByFailure.enabled:"True" /commit:apphost'

Set-WebConfigurationProperty -pspath 'MACHINE/WEBROOT/APPHOST'  -filter "system.ftpServer/security/authentication/denyByFailure" -name "enabled" -value "True"
'@ }
    @{ Id = '7.2'; Title = 'Ensure SSLv2 is Disabled (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
New-Item 'HKLM:\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\SSL 2.0\Server' -Force | Out-Null
New-Item 'HKLM:\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\SSL 2.0\Client' -Force | Out-Null
New-ItemProperty -path 'HKLM:\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\SSL 2.0\Server' -name 'Enabled' -value '0' -PropertyType 'DWord' -Force | Out-Null
New-ItemProperty -path 'HKLM:\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\SSL 2.0\Client' -name 'Enabled' -value '0' -PropertyType 'DWord' -Force | Out-Null
New-ItemProperty -path 'HKLM:\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\SSL 2.0\Server' -name 'DisabledByDefault' -value '1' -PropertyType 'DWord' -Force | Out-Null
New-ItemProperty -path 'HKLM:\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\SSL 2.0\Client' -name 'DisabledByDefault' -value '1' -PropertyType 'DWord' -Force | Out-Null
'@ }
    @{ Id = '7.3'; Title = 'Ensure SSLv3 is Disabled (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
New-Item 'HKLM:\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\SSL 3.0\Server' -Force | Out-Null
New-Item 'HKLM:\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\SSL 3.0\Client' -Force | Out-Null
New-ItemProperty -path 'HKLM:\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\SSL 3.0\Server' -name 'Enabled' -value '0' -PropertyType 'DWord' -Force | Out-Null
New-ItemProperty -path 'HKLM:\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\SSL 3.0\Client' -name 'Enabled' -value '0' -PropertyType 'DWord' -Force | Out-Null
New-ItemProperty -path 'HKLM:\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\SSL 3.0\Server' -name 'DisabledByDefault' -value '1' -PropertyType 'DWord' -Force | Out-Null
New-ItemProperty -path 'HKLM:\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\SSL 3.0\Client' -name 'DisabledByDefault' -value '1' -PropertyType 'DWord' -Force | Out-Null
'@ }
    @{ Id = '7.4'; Title = 'Ensure TLS 1.0 is Disabled (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
New-Item 'HKLM:\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\TLS 1.0\Server' -Force | Out-Null
New-Item 'HKLM:\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\TLS 1.0\Client' -Force | Out-Null
New-ItemProperty -path 'HKLM:\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\TLS 1.0\Server' -name 'Enabled' -value '0' -PropertyType 'DWord' -Force | Out-Null
New-ItemProperty -path 'HKLM:\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\TLS 1.0\Client' -name 'Enabled' -value '0' -PropertyType 'DWord' -Force | Out-Null
New-ItemProperty -path 'HKLM:\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\TLS 1.0\Server' -name 'DisabledByDefault' -value '1' -PropertyType 'DWord' -Force | Out-Null
New-ItemProperty -path 'HKLM:\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\TLS 1.0\Client' -name 'DisabledByDefault' -value '1' -PropertyType 'DWord' -Force | Out-Null
'@ }
    @{ Id = '7.5'; Title = 'Ensure TLS 1.1 is Disabled (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
New-Item 'HKLM:\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\TLS 1.1\Server' -Force | Out-Null
New-Item 'HKLM:\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\TLS 1.1\Client' -Force | Out-Null
New-ItemProperty -path 'HKLM:\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\TLS 1.1\Server' -name 'Enabled' -value '0' -PropertyType 'DWord' -Force | Out-Null
New-ItemProperty -path 'HKLM:\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\TLS 1.1\Client' -name 'Enabled' -value '0' -PropertyType 'DWord' -Force | Out-Null
New-ItemProperty -path 'HKLM:\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\TLS 1.1\Server' -name 'DisabledByDefault' -value '1' -PropertyType 'DWord' -Force | Out-Null
New-ItemProperty -path 'HKLM:\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\TLS 1.1\Client' -name 'DisabledByDefault' -value '1' -PropertyType 'DWord' -Force | Out-Null
'@ }
    @{ Id = '7.6'; Title = 'Ensure TLS 1.2 is Enabled (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
New-Item 'HKLM:\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\TLS 1.2\Server' -Force | Out-Null
New-ItemProperty -path 'HKLM:\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\TLS 1.2\Server' -name 'Enabled' -value '1' -PropertyType 'DWord' -Force | Out-Null
New-ItemProperty -path 'HKLM:\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\TLS 1.2\Server' -name 'DisabledByDefault' -value '0' -PropertyType 'DWord' -Force | Out-Null
'@ }
    @{ Id = '7.7'; Title = 'Ensure NULL Cipher Suites is Disabled (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
New-Item 'HKLM:\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Ciphers\NULL' -Force | Out-Null
New-ItemProperty -path 'HKLM:\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Ciphers\NULL' -name 'Enabled' -value '0' -PropertyType 'DWord' -Force | Out-Null
'@ }
    @{ Id = '7.8'; Title = 'Ensure DES Cipher Suites is Disabled (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
(Get-Item 'HKLM:\').OpenSubKey('SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Ciphers', $true).CreateSubKey('DES 56/56')
New-ItemProperty -path 'HKLM:\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Ciphers\DES 56/56' -name 'Enabled' -value '0' -PropertyType 'DWord' -Force | Out-Null
'@ }
    @{ Id = '7.9'; Title = 'Ensure RC4 Cipher Suites is Disabled (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
(Get-Item 'HKLM:\').OpenSubKey('SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Ciphers', $true).CreateSubKey('RC4 40/128')
New-ItemProperty -path 'HKLM:\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Ciphers\RC4 40/128' -name 'Enabled' -value '0' -PropertyType 'DWord' -Force | Out-Null
(Get-Item 'HKLM:\').OpenSubKey('SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Ciphers', $true).CreateSubKey('RC4 56/128')
New-ItemProperty -path 'HKLM:\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Ciphers\RC4 56/128' -name 'Enabled' -value '0' -PropertyType 'DWord' -Force | Out-Null
(Get-Item 'HKLM:\').OpenSubKey('SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Ciphers', $true).CreateSubKey('RC4 64/128')
New-ItemProperty -path 'HKLM:\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Ciphers\RC4 64/128' -name 'Enabled' -value '0' -PropertyType 'DWord' -Force | Out-Null
(Get-Item 'HKLM:\').OpenSubKey('SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Ciphers', $true).CreateSubKey('RC4 128/128')
New-ItemProperty -path 'HKLM:\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Ciphers\RC4 128/128' -name 'Enabled' -value '0' -PropertyType 'DWord' -Force | Out-Null
'@ }
    @{ Id = '7.10'; Title = 'Ensure AES 128/128 Cipher Suite is Disabled (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
(Get-Item 'HKLM:\').OpenSubKey('SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Ciphers', $true).CreateSubKey('AES 128/128')
New-ItemProperty -path 'HKLM:\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Ciphers\AES 128/128' -name 'Enabled' -value '0' -PropertyType 'DWord' -Force | Out-Null
'@ }
    @{ Id = '7.11'; Title = 'Ensure AES 256/256 Cipher Suite is Enabled (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
(Get-Item 'HKLM:\').OpenSubKey('SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Ciphers', $true).CreateSubKey('AES 256/256')
New-ItemProperty -path 'HKLM:\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Ciphers\AES 256/256' -name 'Enabled' -value '1' -PropertyType 'DWord' -Force | Out-Null
'@ }
)

# -Only 1.1,1.2 arrives as one text when the script is started with powershell -File
$chosen = @($Only -split ',' | ForEach-Object { $_.Trim() } | Where-Object { $_ })
foreach ($id in $chosen) {
    if (@($settings | ForEach-Object { $_.Id }) -notcontains $id) { Write-Warning ('There is no setting ' + $id + ' in this script') }
}
if ($Apply -and $chosen.Count -eq 0) {
    Write-Warning 'Every setting here needs a review first. Name the ones to run: -Apply -Only 1.1,1.2'
    exit 2
}
$done = 0; $failed = 0; $listed = 0
foreach ($s in $settings) {
    if ($chosen.Count -gt 0 -and $chosen -notcontains $s.Id) { continue }
    if (-not $Apply) {
        $listed++
        Write-Host ('[review] ' + $s.Id + ' ' + $s.Title + ' - ' + $s.Why)
        if ($Show) { $s.Code -split "`r?`n" | ForEach-Object { Write-Host ('      ' + $_) } }
        continue
    }
    if ($s.Code -match "<'?[A-Za-z][^<>\r\n]*>") {
        $failed++; Write-Warning ($s.Id + ' not run: first replace ' + $Matches[0] + ' in this script'); continue
    }
    $tokens = $null; $problems = $null
    [void][System.Management.Automation.Language.Parser]::ParseInput($s.Code, [ref]$tokens, [ref]$problems)
    if ($problems.Count -gt 0) {
        $failed++; Write-Warning ($s.Id + ' not run: the commands are not complete, see remediation.md. ' + $problems[0].Message); continue
    }
    if (-not $PSCmdlet.ShouldProcess($s.Id + ' ' + $s.Title, $s.Code)) { continue }
    try {
        $ErrorActionPreference = 'Stop'
        & ([scriptblock]::Create($s.Code)) | Out-Host
        $done++; Write-Host ('[done] ' + $s.Id + ' ' + $s.Title)
    }
    catch { $failed++; Write-Warning ($s.Id + ' failed: ' + $_.Exception.Message) }
    finally { $ErrorActionPreference = 'Continue' }
}
if ($Apply) { Write-Host ([string]$done + ' done, ' + $failed + ' failed.') }
else { Write-Host ([string]$listed + ' settings to review. Nothing was changed.') }
if ($failed -gt 0) { exit 1 }
