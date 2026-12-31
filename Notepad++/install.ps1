param(
    [ValidateSet("Dark", "Transparent")]
    [string]$Theme = "Dark"
)

$ErrorActionPreference = "Stop"

$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$udlSource = if ($Theme -eq "Transparent") {
    Join-Path $scriptDir "AFL-7.10-Transparent-Bg.xml"
} else {
    Join-Path $scriptDir "AFL-7.10-AmiBroker-Dark.xml"
}

$udlDestDir = Join-Path $env:APPDATA "Notepad++\userDefineLangs"
$udlDest    = Join-Path $udlDestDir "AFL-7.10.xml"

New-Item -ItemType Directory -Force -Path $udlDestDir | Out-Null
Copy-Item -Path $udlSource -Destination $udlDest -Force
Write-Host "Installed UDL ($Theme) to: $udlDest" -ForegroundColor Green

# Optional: install auto-completion file if Notepad++ installation directory is found and writable
$acSource = Join-Path $scriptDir "autoCompletion\AFL 7.10.xml"
$nppCandidates = @(
    (Join-Path $env:ProgramFiles "Notepad++\autoCompletion"),
    (Join-Path ${env:ProgramFiles(x86)} "Notepad++\autoCompletion")
)

$acInstalled = $false
foreach ($dir in $nppCandidates) {
    if (Test-Path $dir) {
        try {
            $acDest = Join-Path $dir "AFL 7.10.xml"
            Copy-Item -Path $acSource -Destination $acDest -Force
            Write-Host "Installed auto-completion to: $acDest" -ForegroundColor Green
            $acInstalled = $true
            break
        } catch {
            Write-Host "Skipped auto-completion (needs Administrator permissions to write to '$dir')." -ForegroundColor Yellow
            Write-Host "To enable auto-completion, re-run this script as Administrator or copy:" -ForegroundColor Yellow
            Write-Host "  `"$acSource`" -> `"$dir\AFL 7.10.xml`"" -ForegroundColor Yellow
            $acInstalled = $true
            break
        }
    }
}

if (-not $acInstalled) {
    Write-Host "Notepad++ autoCompletion directory not found in Program Files (portable install?)." -ForegroundColor Yellow
    Write-Host "For portable Notepad++, copy `"$acSource`" into your Notepad++\autoCompletion\ folder." -ForegroundColor Yellow
}

Write-Host ""
Write-Host "Done! Restart Notepad++ and open any .afl file (or select Language -> AFL 7.10)." -ForegroundColor Cyan
