# Remediation steps - CIS Visual Studio Code GPO Benchmark v1.0.1

The scripts in this folder set registry values. This file has the steps for every recommendation, including password policy, user rights, audit policy and the other settings the scripts leave out.

## 1.1.1 Ensure 'ChatMCP' is set to 'Disabled' (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to
Disabled:
Computer Configuration\Policies\Administrative Templates\Visual Studio
Code\Chat\ChatMCP
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template VScode.admx, which is available in the VS Code installation directory under
the policies folder.

## 1.1.2 Ensure 'ChatToolsAutoApprove' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:
Computer Configuration\Policies\Administrative Templates\Visual Studio
Code\Chat\ChatToolsAutoApprove
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template VScode.admx, which is available in the VS Code installation directory under
the policies folder.

## 1.2.1 Ensure 'AllowedExtensions' is configured (Manual)

Level: L2

To establish the recommended configuration via GP, set the following UI path to
Enabled along with a JSON string defining the approved extensions:
Computer Configuration\Policies\Administrative Templates\Visual Studio
Code\Extensions\AllowedExtensions
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template VScode.admx, which is available in the VS Code installation directory under
the policies folder.

## 1.3.1 Ensure 'EnableFeedback' is set to 'Disabled' (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to
Disabled:
Computer Configuration\Policies\Administrative Templates\Visual Studio
Code\Telemetry\EnableFeedback
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template VScode.admx, which is available in the VS Code installation directory under
the policies folder.

## 1.3.2 Ensure 'TelemetryLevel' is set to 'Enabled: off' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: off:
Computer Configuration\Policies\Administrative Templates\Visual Studio
Code\Telemetry\TelemetryLevel
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template VScode.admx, which is available in the VS Code installation directory under
the policies folder.

## 1.4.1 Ensure 'UpdateMode' is set to 'Enabled: Enable Automatic Update Checks. Code will check for updates automatically and periodically.' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: Enable Automatic Update Checks. Code will check for
updates automatically and periodically.:
Computer Configuration\Policies\Administrative Templates\Visual Studio
Code\Update\UpdateMode
Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template VScode.admx, which is available in the VS Code installation directory under
the policies folder.
