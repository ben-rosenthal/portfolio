# Prints tools\resume-public.html (no phone or email) to assets\Benjamin-Rosenthal-Resume.pdf, the copy the website serves.
# Edit the resume text in tools\resume-public.html first when the vault resume changes. Keep this file ASCII-only.
$ErrorActionPreference = "Stop"
$root = Split-Path $PSScriptRoot -Parent
$src  = Join-Path $PSScriptRoot "resume-public.html"
$out  = Join-Path $root "assets\Benjamin-Rosenthal-Resume.pdf"
$browser = @("$env:ProgramFiles\Google\Chrome\Application\chrome.exe",
             "${env:ProgramFiles(x86)}\Microsoft\Edge\Application\msedge.exe",
             "$env:ProgramFiles\Microsoft\Edge\Application\msedge.exe") | Where-Object { Test-Path $_ } | Select-Object -First 1
if (-not $browser) { throw "Chrome or Edge not found." }
$url = "file:///" + ($src -replace '\\', '/')
$profile = Join-Path $env:TEMP "resume-pdf-profile"
Start-Process $browser -ArgumentList "--headless=new", "--disable-gpu", "--no-pdf-header-footer", "--user-data-dir=`"$profile`"", "--print-to-pdf=`"$out`"", "`"$url`"" -Wait
$text  = [IO.File]::ReadAllText($out, [Text.Encoding]::GetEncoding(28591))
$pages = ([regex]::Matches($text, '/Type\s*/Page[^s]')).Count
"Wrote $out ($((Get-Item $out).Length) bytes, $pages page(s))"
