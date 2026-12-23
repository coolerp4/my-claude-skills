# Builds dist/<skill>.zip for every folder in skills/.
$ErrorActionPreference = 'Stop'
$skills = Join-Path $PSScriptRoot 'skills'
$dist = Join-Path $PSScriptRoot 'dist'
New-Item -ItemType Directory -Force $dist | Out-Null

foreach ($dir in Get-ChildItem $skills -Directory) {
    $file = Join-Path $dir.FullName 'SKILL.md'
    if (-not (Test-Path $file)) { throw "$($dir.Name): SKILL.md not found" }

    $text = [IO.File]::ReadAllText($file)
    if ($text -notmatch '(?m)^name:[ \t]*(\S+)[ \t]*\r?$') { throw "$($dir.Name): 'name' is missing" }
    if ($Matches[1] -cne $dir.Name) { throw "$($dir.Name): 'name' is '$($Matches[1])', it must match the folder" }
    if ($text -notmatch '(?m)^description:[ \t]*\S') { throw "$($dir.Name): 'description' is missing" }

    # tar.exe, because Compress-Archive in PowerShell 5.1 can write backslash paths.
    $zip = Join-Path $dist "$($dir.Name).zip"
    & "$env:SystemRoot\System32\tar.exe" -a -cf $zip -C $skills $dir.Name
    if ($LASTEXITCODE -ne 0) { throw "$($dir.Name): zip failed" }
    Write-Host "OK  $($dir.Name).zip"
}
