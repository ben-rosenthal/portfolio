# Draws the 1200x630 social-share (Open Graph) image: name + thesis on the site's paper color, maroon accent.
param([string]$Out = (Join-Path $PSScriptRoot '..\assets\share.png'))
Add-Type -AssemblyName System.Drawing
$w = 1200; $h = 630
$bmp = New-Object System.Drawing.Bitmap $w, $h
$g = [System.Drawing.Graphics]::FromImage($bmp)
$g.SmoothingMode = 'AntiAlias'; $g.TextRenderingHint = 'AntiAliasGridFit'
$paper  = [System.Drawing.ColorTranslator]::FromHtml('#F8F7F5')
$ink    = [System.Drawing.ColorTranslator]::FromHtml('#1E1A1B')
$muted  = [System.Drawing.ColorTranslator]::FromHtml('#675E60')
$accent = [System.Drawing.ColorTranslator]::FromHtml('#7B2341')
$g.Clear($paper)
$g.FillRectangle((New-Object System.Drawing.SolidBrush $accent), 0, 0, 24, $h)
# Monogram
$g.FillEllipse((New-Object System.Drawing.SolidBrush $accent), 960, 90, 150, 150)
$mono = New-Object System.Drawing.Font('Georgia', 54)
$sf = New-Object System.Drawing.StringFormat; $sf.Alignment = 'Center'; $sf.LineAlignment = 'Center'
$g.DrawString('BR', $mono, (New-Object System.Drawing.SolidBrush $paper), (New-Object System.Drawing.RectangleF 960, 92, 150, 150), $sf)
# Text
$name   = New-Object System.Drawing.Font('Georgia', 64)
$thesis = New-Object System.Drawing.Font('Georgia', 34, [System.Drawing.FontStyle]::Italic)
$sub    = New-Object System.Drawing.Font('Segoe UI', 22)
$g.DrawString('Benjamin Rosenthal', $name, (New-Object System.Drawing.SolidBrush $ink), 90, 110)
$g.DrawString("I bring clarity and direction to`nfuzzy, ambiguous problems.", $thesis, (New-Object System.Drawing.SolidBrush $accent), (New-Object System.Drawing.RectangleF 92, 250, 900, 140))
$dot = [string][char]0x00B7  # middle dot; kept as a code point so Windows PowerShell 5.1 reads this file correctly
$g.DrawString("Product management  $dot  Case studies  $dot  Journey",$sub, (New-Object System.Drawing.SolidBrush $muted), 94, 500)
$bmp.Save($Out, [System.Drawing.Imaging.ImageFormat]::Png)
$g.Dispose(); $bmp.Dispose()
"Wrote $Out"
