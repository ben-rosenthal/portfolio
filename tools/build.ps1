# Builds the deployable site into .\docs (GitHub Pages serves that folder) from the single source page (portfolio-prototype.html).
# Usage:  .\tools\build.ps1                                  (link-only, hidden from search engines)
#         .\tools\build.ps1 -SiteUrl https://benjaminrosenthal.com   (once the domain is live)
#         .\tools\build.ps1 -Public                          (drop the noindex tag when ready to be found)
# Keep this file ASCII-only: Windows PowerShell 5.1 misreads UTF-8 without a BOM.
param(
  [string]$SiteUrl = "",
  [switch]$Public
)
$ErrorActionPreference = "Stop"
$root = Split-Path $PSScriptRoot -Parent
$out  = Join-Path $root "docs"
if (Test-Path $out) { Remove-Item $out -Recurse -Force }
New-Item -ItemType Directory -Force $out | Out-Null

$utf8 = New-Object System.Text.UTF8Encoding $false
$body = [IO.File]::ReadAllText((Join-Path $root "portfolio-prototype.html"), $utf8)
# The source page is written for the artifact viewer, which supplies its own <head>; strip its title/meta lines.
$body = [regex]::Replace($body, '<title>.*?</title>\s*', '')
$body = [regex]::Replace($body, '<meta name="claude:[^>]*>\s*', '')

$title = "Benjamin Rosenthal"
$desc  = "Product manager who brings clarity and direction to fuzzy, ambiguous problems. Case studies, career journey, and contact."
$base  = $SiteUrl.TrimEnd('/')
$img   = if ($base) { "$base/share.png" } else { "share.png" }
$robots = if ($Public) { "" } else { '<meta name="robots" content="noindex, nofollow">' }
$canon  = if ($base) { "<link rel=`"canonical`" href=`"$base/`"><meta property=`"og:url`" content=`"$base/`">" } else { "" }

$head = @"
<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover">
<title>$title</title>
<meta name="description" content="$desc">
$robots
$canon
<meta property="og:type" content="website">
<meta property="og:title" content="$title">
<meta property="og:description" content="$desc">
<meta property="og:image" content="$img">
<meta property="og:image:width" content="1200">
<meta property="og:image:height" content="630">
<meta name="twitter:card" content="summary_large_image">
<meta name="theme-color" content="#F8F7F5" media="(prefers-color-scheme: light)">
<meta name="theme-color" content="#161314" media="(prefers-color-scheme: dark)">
<link rel="icon" href="favicon.svg" type="image/svg+xml">
<style>
:root { color-scheme: light; padding-top: env(safe-area-inset-top, 0px); padding-bottom: env(safe-area-inset-bottom, 0px); }
body { margin: 0; }
img { max-width: 100%; }
[hidden] { display: none !important; }
</style>
</head>
<body>
"@

[IO.File]::WriteAllText((Join-Path $out "index.html"), $head + $body + "`n</body>`n</html>`n", $utf8)

# Assets
Copy-Item (Join-Path $root "assets\favicon.svg") $out
Copy-Item (Join-Path $root "assets\share.png") $out
Copy-Item (Join-Path $root "assets\Benjamin-Rosenthal-Resume.pdf") $out
Copy-Item (Join-Path $root "logos") $out -Recurse
New-Item -ItemType Directory -Force (Join-Path $out "screenshots") | Out-Null
Copy-Item (Join-Path $root "screenshots\uxri-overview.png"), (Join-Path $root "screenshots\uxri-receipt.png") (Join-Path $out "screenshots")
# GitHub Pages: serve files as-is, and attach the custom domain when one is set.
[IO.File]::WriteAllText((Join-Path $out ".nojekyll"), "", $utf8)
if ($base) { [IO.File]::WriteAllText((Join-Path $out "CNAME"), ($base -replace '^https?://', '') + "`n", $utf8) }

Get-ChildItem $out -Recurse -File | ForEach-Object { $_.FullName.Substring($out.Length + 1) + "  " + $_.Length }
