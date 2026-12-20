# Remediation steps - CIS Microsoft DotNet Framework 4.0 STIG Benchmark v1.0.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 APPNET0031 (Manual)

Level: CAT II

Use regedit to remove the values stored in Windows registry key
HKLM\Software\Microsoft\StrongName\Verification. There should be no assemblies or
hash values listed under this registry key.
All assemblies must require strong name verification in a production environment.
Strong name assemblies that do not require verification in a development or test
environment must have documented approvals from the IAO.

## 1.2 APPNET0046 (Manual)

Level: CAT II

This fix must be performed for each user on the system.
Using regedit, change the hexadecimal value of the "HKEY_USER[UNIQUE USER SID
VALUE]\Software\Microsoft\Windows\CurrentVersion\WinTrust\Trust
Providers\Software Publishing\State" registry key to 0x23C00.

## 1.3 APPNET0048 (Manual)

Level: CAT II

Trust must be established when utilizing Publishers Membership Condition. All
publisher's certificates must have documented approvals from the ISSO.

## 1.4 APPNET0052 (Manual)

Level: CAT II

Ask the Systems Programmer how the private keys used to sign the assembly are
protected.
Private keys are simply values stored as strings of data. Keys can be stored in files on
the file system or in a centralized data repository.
Adequate protection methods include, but are not limited to:
• utilizing centralized key management;
• using strict file permissions to limit access; and
• tying strong pass phrases to the key.
The private key(s) used to sign the assembly must be protected. Utilize centralized key
management or strict file permissions along with strong pass phrases and/or other well-
established industry practices for managing and controlling access to private keys.

## 1.5 APPNET0055 (Manual)

Level: CAT II

All CAS policy and policy configuration files must be included in the system backup.
All CAS policy and policy configuration files must be backed up prior to migration,
deployment, and reconfiguration.
CAS policy configuration files must be included in disaster recovery plan
documentation.

## 1.6 APPNET0060 (Manual)

Level: CAT II

If .NET remoting with HTTP channel is not used, this fix is Not Applicable.
Ensure encryption and message integrity are used for HTTP remoting channels.
The HTTP channel only supports encryption and message integrity when the remote
object is hosted in Internet Information Services (IIS) using TLS.
HTTP channels are protected via TLS (HTTPS).
\<channel ref=“http server” port=“443”/\>
Change the channel ref parameter to utilize a TLS port and leverage TLS on the remote
IIS server.

## 1.7 APPNET0061 (Manual)

Level: CAT II

Remove unsupported versions of the .NET Framework and upgrade legacy applications
that utilize unsupported versions of the .NET framework.

## 1.8 APPNET0062 (Manual)

Level: CAT II

Examine the .NET CLR configuration files to find the runtime element and then the
"enforceFIPSPolicy" element.
Example:
\<enforceFIPSPolicy enabled="true|false" /\>
Delete the "enforceFIPSPolicy" runtime element, change the setting to "true" or there
must be documented IAO approvals for the FIPS setting.

## 1.9 APPNET0063 (Manual)

Level: CAT II

For 32 bit production systems:
Set
“HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft.NETFramework\AllowStrongNameB
ypass" to a “DWORD” value of “0”.
On 64-bit production systems:
Set “HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft.NETFramework\
AllowStrongNameBypass” and
“HKEY_LOCAL_MACHINE\SOFTWARE\Wow6432Node\Microsoft.NETFramework\
AllowStrongNameBypass” to a “DWORD” value of “0”.
Or, obtain documented ISSO risk acceptance for each .Net application installed on the
system.
Approval documentation will include complete list of all installed .Net applications,
application versions, and acknowledgement of ISSO trust of each installed application.

## 1.10 APPNET0066 (Manual)

Level: CAT III

Open Windows explorer and search for all "*.exe.config" and "machine.config" files.
Search each file for the "defaultProxy" element.
Clear the values contained in the "defaultProxy" element, and the "bypasslist",
"module", and "proxy" child elements.
The IAO must provide documented approvals of any non-default proxy servers.

## 1.11 APPNET0067 (Manual)

Level: CAT II

Open Windows explorer and search for all .NET config files including application config
files (*.exe.config).
Examine the configuration settings for
\<etwEnable enabled="false" /\>.
Enable ETW Tracing by setting the etwEnable flag to "true" or obtain documented IAO
approvals.

## 1.12 APPNET0064 (Manual)

Level: CAT III

The infrastructure to enable CAS exists only in .NET Framework 2.x - 4.x.
The requirement is Not Applicable (NA) for .NET Framework \> 4.x.
(Note: The infrastructure is deprecated and is not receiving servicing or security fixes.)
Apply the .NET Framework Security Checklist for .Net versions 1 through 3.5 when
using the NetFx40_LegacySecurityPolicy setting.

## 1.13 APPNET0065 (Manual)

Level: CAT II

.Net application code loaded from a remote source must be run in a controlled
environment.
A controlled environment consists of a sandbox, such as running in an Internet Explorer
host environment or employing OS based software access controls, such as AppLocker
or Software Security Policies, when application design permits.
Obtain documented IAO approvals for all remotely loaded code.

## 1.14 APPNET0070 (Manual)

Level: CAT II

Document the existence of all .Net 4.0 applications that are not provided by the host
Windows OS or the Windows Secure Host Baseline (SHB).
Document the corresponding runtime hosts that are used to invoke the applications.
Document the applications security control requirements (restricting application access
to resources or user access to the application).

## 1.15 APPNET0071 (Manual)

Level: CAT II

If .NET remoting with TCP channel is not used, this fix is Not Applicable.
Ensure encryption and message integrity are used for TCP remoting channels.
TCP remoting connections are protected via the secure=true configuration parameter.
Include the secure="true" flag in the channel ref parameter of the machine.config and
[application name].exe.config file if the [application name].exe.config file exists on the
system.

## 1.16 APPNET0075 (Manual)

Level: CAT II

1. SchUseStrongCrypto enabled:
Use regedit to access the following registry key.
For 32-bit systems:
HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft.NETFramework\v4.0.30319\
For 64-bit systems:
HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft.NETFramework\v4.0.30319
HKEY_LOCAL_MACHINE\SOFTWARE\Wow6432Node\Microsoft.NETFramework\v4.0.
30319\
Modify or create the following Windows registry value: SchUseStrongCrypto.
Set SchUseStrongCrypto to a REG_DWORD value of "1".
2. SystemDefaultTlsVersions enabled (.NET Framework \>4.6):
3. For 64-bit Windows, create a .reg file with the following content and apply it:
4. Windows Registry Editor Version 5.00
[HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft.NETFramework\v4.0.30319]
"SystemDefaultTlsVersions"=dword:00000001
[HKEY_LOCAL_MACHINE\SOFTWARE\Wow6432Node\Microsoft.NETFramework\v4.0
.30319]
"SystemDefaultTlsVersions"=dword:00000001
3. Restart the system for changes to take effect.
