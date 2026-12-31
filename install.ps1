# Install the unpacked Windows distribution side by side with earlier versions.
[CmdletBinding()]
param([string]$Destination = (Join-Path $env:LOCALAPPDATA 'Programs/AgentHub/0.7'))
$ErrorActionPreference = 'Stop'
foreach ($file in 'agenthub.exe','agenthub-central.exe','CHANGELOG.md') {
    if (!(Test-Path -LiteralPath (Join-Path $PSScriptRoot $file) -PathType Leaf)) {
        throw 'Use install.ps1 from the unpacked release ZIP.'
    }
}
if (Test-Path -LiteralPath $Destination) { throw 'Destination exists. Select a new -Destination.' }
$target = New-Item -ItemType Directory -Path $Destination
foreach ($entry in 'agenthub.exe','agenthub-central.exe','README.md','AGENTS.md','CLAUDE.md','GEMINI.md','CHANGELOG.md','internal','docs') {
    Copy-Item -LiteralPath (Join-Path $PSScriptRoot $entry) -Destination $target.FullName -Recurse
}
Write-Output "Installed in $($target.FullName)"
Write-Output "Start: & '$($target.FullName)\agenthub.exe'"
Write-Output "Dashboard: & '$($target.FullName)\agenthub.exe' dashboard"
