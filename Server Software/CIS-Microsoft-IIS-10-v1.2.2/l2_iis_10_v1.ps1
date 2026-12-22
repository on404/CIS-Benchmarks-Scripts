#Requires -Version 5.1
<#
  CIS Microsoft IIS 10 Benchmark v1.2.2 - Level 2
  The commands from the benchmark, one setting at a time. Nothing changes without -Apply.
  List the settings:             .\l2_iis_10_v1.ps1
  List them with the commands:   .\l2_iis_10_v1.ps1 -Show
  Preview settings:              .\l2_iis_10_v1.ps1 -Apply -Only 2.4,2.8 -WhatIf
  Run settings by number:        .\l2_iis_10_v1.ps1 -Apply -Only 2.4,2.8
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
    @{ Id = '2.4'; Title = 'Ensure ''forms authentication'' is set to use cookies (Automated)'; Why = 'it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
cmd /c '%systemroot%\system32\inetsrv\appcmd set config  -section:system.web/authentication /forms.cookieless:"UseCookies"'

Set-WebConfigurationProperty -pspath 'MACHINE/WEBROOT/APPHOST/Default Web Site'  -filter 'system.web/authentication/forms' -name 'cookieless' -value 'UseCookies'
'@ }
    @{ Id = '2.8'; Title = 'Ensure ''credentials'' are not stored in configuration files (Automated)'; Why = 'it has a value to fill in; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Remove-WebConfigurationProperty  -pspath 'MACHINE/WEBROOT/APPHOST/<website name>' -filter 'system.web/authentication/forms/credentials' -name '.'
'@ }
    @{ Id = '3.2'; Title = 'Ensure ''debug'' is turned off (Automated)'; Why = 'it has a value to fill in; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Set-WebConfigurationProperty -pspath 'MACHINE/WEBROOT/APPHOST/<website name>'  -filter "system.web/compilation" -name "debug" -value "False"
'@ }
    @{ Id = '3.3'; Title = 'Ensure custom error messages are not off (Automated)'; Why = 'it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Set-WebConfigurationProperty -pspath 'MACHINE/WEBROOT/APPHOST/Default Web Site'  -filter "system.web/customErrors" -name "mode" -value "RemoteOnly"
'@ }
    @{ Id = '3.5'; Title = 'Ensure ASP.NET stack tracing is not enabled (Automated)'; Why = 'it has a value to fill in; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
Set-WebConfigurationProperty -pspath 'MACHINE/WEBROOT/APPHOST/<website name>'  -filter "system.web/trace" -name "enabled" -value "False"
'@ }
    @{ Id = '3.6'; Title = 'Ensure ''httpcookie'' mode is configured for session state (Automated)'; Why = 'it has a value to fill in; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
cmd /c '%systemroot%\system32\inetsrv\appcmd set config /commit:WEBROOT /section:sessionState /cookieless:UseCookies /cookieName:ASP.NET_SessionID /timeout:20'

Set-WebConfigurationProperty -pspath 'MACHINE/WEBROOT/APPHOST/<website name>'  -filter "system.web/sessionState" -name "mode" -value "StateServer"
'@ }
    @{ Id = '3.8'; Title = 'Ensure ''MachineKey validation method - .Net 3.5'' is configured (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
cmd /c '%systemroot%\system32\inetsrv\appcmd set config /commit:WEBROOT /section:machineKey /validation:SHA1'
'@ }
    @{ Id = '3.11'; Title = 'Ensure X-Powered-By Header is removed (Manual)'; Why = 'CIS marks it as Manual; it has a value to fill in; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
cmd /c '%systemroot%\system32\inetsrv\appcmd.exe set config  -section:system.webServer/httpProtocol /-"customHeaders.[name=''X-Powered-By'']" /commit:apphost'

Remove-WebConfigurationProperty -pspath 'MACHINE/WEBROOT/APPHOST' -filter "system.webserver/httpProtocol/customHeaders" -name "." -AtElement @{name='X-Powered-By'}
'@ }
    @{ Id = '3.12'; Title = 'Ensure Server Header is removed (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
cmd /c '%systemroot%\system32\inetsrv\appcmd.exe set config -section:system.webServer/security/requestFiltering /removeServerHeader:"True" /commit:apphost'

Set-WebConfigurationProperty -pspath 'MACHINE/WEBROOT/APPHOST/' -filter "system.webServer/security/requestFiltering" -name "removeServerHeader" -value "True"
'@ }
    @{ Id = '4.1'; Title = 'Ensure ''maxAllowedContentLength'' is configured (Manual)'; Why = 'CIS marks it as Manual; it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
cmd /c '%systemroot%\system32\inetsrv\appcmd set config /section:requestfiltering /requestLimits.maxAllowedContentLength:30000000'

Set-WebConfigurationProperty -pspath 'MACHINE/WEBROOT/APPHOST'  -filter "system.webServer/security/requestFiltering/requestLimits" -name "maxAllowedContentLength" -value 30000000
'@ }
    @{ Id = '4.2'; Title = 'Ensure ''maxURL request filter'' is configured (Automated)'; Why = 'it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
cmd /c '%systemroot%\system32\inetsrv\appcmd set config /section:requestfiltering /requestLimits.maxURL:4096'

Set-WebConfigurationProperty -pspath 'MACHINE/WEBROOT/APPHOST'  -filter "system.webServer/security/requestFiltering/requestLimits" -name "maxUrl" -value 4096
'@ }
    @{ Id = '4.3'; Title = 'Ensure ''MaxQueryString request filter'' is configured (Automated)'; Why = 'it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
cmd /c '%systemroot%\system32\inetsrv\appcmd set config /section:requestfiltering /requestLimits.maxQueryString:2048'

Set-WebConfigurationProperty -pspath 'MACHINE/WEBROOT/APPHOST' -filter "system.webServer/security/requestFiltering/requestLimits" -name "maxQueryString" -value 2048
'@ }
    @{ Id = '4.4'; Title = 'Ensure non-ASCII characters in URLs are not allowed (Automated)'; Why = 'it has alternatives: use only one; it changes a live service and can use example names'; Code = @'
cmd /c '%systemroot%\system32\inetsrv\appcmd set config /section:requestfiltering /allowHighBitCharacters:false'

Set-WebConfigurationProperty -pspath 'MACHINE/WEBROOT/APPHOST' -filter "system.webServer/security/requestFiltering" -name "allowHighBitCharacters" -value "False"
'@ }
    @{ Id = '7.1'; Title = 'Ensure HSTS Header is set (Manual)'; Why = 'CIS marks it as Manual; it has a value to fill in; it changes a live service and can use example names'; Code = @'
cmd /c '%systemroot%\system32\inetsrv\appcmd.exe set config -section:system.webServer/httpProtocol /+"customHeaders.[name=''Strict-Transport-Security'',value=''max-age=480; preload'']"'

cmd /c '%systemroot%\system32\inetsrv\appcmd.exe set config -section:system.webServer/httpProtocol /+"customHeaders.[name=''Strict-Transport-Security'',value=''max-age=480; includeSubDomains; preload'']"'

cmd /c '%systemroot%\system32\inetsrv\appcmd.exe set config "<em>Website"</em> -section:system.webServer/httpProtocol /+"customHeaders.[name=''Strict-Transport-Security'',value=''max-age=480; preload'']"'

cmd /c '%systemroot%\system32\inetsrv\appcmd.exe set config "<em>Website"</em> -section:system.webServer/httpProtocol /+"customHeaders.[name=''Strict-Transport-Security'',value=''max-age=480; includeSubDomains; preload'']"'
'@ }
    @{ Id = '7.12'; Title = 'Ensure TLS Cipher Suite ordering is Configured (Automated)'; Why = 'it changes a live service and can use example names'; Code = @'
New-Item 'HKLM:\SOFTWARE\Policies\Microsoft\Cryptography\Configuration\SSL\00010002' -Force | Out-Null
New-ItemProperty -path 'HKLM:\SOFTWARE\Policies\Microsoft\Cryptography\Configuration\SSL\00010002' -name 'Functions' -value 'TLS_AES_256_GCM_SHA384,TLS_AES_128_GCM_SHA256,TLS_ECDHE_ECDSA_WITH_AES_256_GCM_SHA384,TLS_ECDHE_ECDSA_WITH_AES_128_GCM_SHA256,TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384,TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256,TLS_ECDHE_ECDSA_WITH_AES_256_CBC_SHA384,TLS_ECDHE_ECDSA_WITH_AES_128_CBC_SHA256,TLS_ECDHE_RSA_WITH_AES_256_CBC_SHA384,TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA256' -PropertyType 'MultiString' -Force | Out-Null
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
