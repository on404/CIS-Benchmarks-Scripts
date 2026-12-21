# Parse every PowerShell script in the repo and report syntax errors.
#   pwsh -NoProfile -File tools/check_powershell.ps1
$root = Split-Path -Parent $PSScriptRoot
$bad = 0
$files = @(Get-ChildItem -LiteralPath $root -Recurse -Filter '*.ps1' | Where-Object { $_.FullName -notmatch '[\\/]\.git[\\/]' })
foreach ($f in $files) {
    $tokens = $null; $errors = $null
    [void][System.Management.Automation.Language.Parser]::ParseFile($f.FullName, [ref]$tokens, [ref]$errors)
    if ($errors.Count -gt 0) {
        $bad++
        foreach ($e in $errors) {
            Write-Host ('ERROR ' + $f.FullName.Substring($root.Length + 1) + ':' + $e.Extent.StartLineNumber + ' ' + $e.Message)
        }
    }
}
Write-Host ('Parsed ' + $files.Count + ' PowerShell scripts, ' + $bad + ' with errors.')
if ($bad -gt 0) { exit 1 }
