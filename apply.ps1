<#
  Kilo Code -> SynthWave '84 patcher
  Re-run this after every Kilo Code update (updates overwrite dist/).

    powershell -ExecutionPolicy Bypass -File "$env:USERPROFILE\.vscode\extensions\kilo-synthwave-patch\apply.ps1"

  Restore stock look:   ... apply.ps1 -Revert
#>
param([switch]$Revert)

$ErrorActionPreference = 'Stop'
$here    = Split-Path -Parent $MyInvocation.MyCommand.Path
$targets = 'webview', 'agent-manager', 'diff-viewer', 'diff-virtual', 'kiloclaw', 'marketplace'

$ext = Get-ChildItem "$env:USERPROFILE\.vscode\extensions" -Directory |
       Where-Object { $_.Name -like 'kilocode.kilo-code-*' } |
       Sort-Object Name -Descending | Select-Object -First 1
if (-not $ext) { throw "Kilo Code extension not found." }
$dist = Join-Path $ext.FullName 'dist'
Write-Host "Kilo: $($ext.Name)" -ForegroundColor Cyan

if ($Revert) {
  foreach ($t in $targets) {
    $css = Join-Path $dist "$t.css"
    if (Test-Path "$css.bak") { Copy-Item "$css.bak" $css -Force; Write-Host "  reverted $t.css" -ForegroundColor Yellow }
  }
  Write-Host "Done. Reload Window." -ForegroundColor Green
  return
}

# Layers apply in filename order: 01-base, 02-pro, 03-states, ...
# Drop a new NN-*.css in here and it is picked up automatically.
$layers = Get-ChildItem (Join-Path $here '[0-9][0-9]-*.css') | Sort-Object Name
if (-not $layers) { throw "No layer CSS files found next to apply.ps1." }
Write-Host "Layers: $($layers.Name -join ', ')" -ForegroundColor Cyan

foreach ($t in $targets) {
  $css = Join-Path $dist "$t.css"
  if (-not (Test-Path $css)) { Write-Host "  skip $t.css (absent)" -ForegroundColor DarkGray; continue }

  # Back up only a stock file, never a patched one.
  if (-not (Test-Path "$css.bak")) {
    if ((Get-Content $css -Raw) -match 'KILO-SYNTHWAVE-BLOCK-START') {
      Write-Host "  skip $t.css (patched, no backup - cannot verify stock source)" -ForegroundColor Red; continue
    }
    Copy-Item $css "$css.bak" -Force
  }

  Copy-Item "$css.bak" $css -Force        # always patch from stock => idempotent
  foreach ($l in $layers) {
    Add-Content -Path $css -Value (Get-Content $l.FullName -Raw) -Encoding utf8 -NoNewline
  }

  $txt = Get-Content $css -Raw
  $ok  = ([regex]::Matches($txt,'\{').Count) -eq ([regex]::Matches($txt,'\}').Count)
  if ($ok) { Write-Host "  patched $t.css" -ForegroundColor Green }
  else     { Copy-Item "$css.bak" $css -Force; Write-Host "  FAILED $t.css (braces unbalanced) - reverted" -ForegroundColor Red }
}
Write-Host "Done. Run: Developer: Reload Window" -ForegroundColor Green
