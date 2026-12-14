# Removes turing (the tool way replaces): its git hooks in every repo under Path, its agent hooks and OTel settings,
# ~/.waydev/turing*, and the @waydev/turing npm package. way's own files and hooks are left alone.
# Usage: .\uninstall-turing.ps1 [-Path <dir>]   (Path defaults to the current folder)
param([string]$Path = (Get-Location).Path)
$ErrorActionPreference = 'Stop'

$turing = Join-Path $HOME '.waydev\turing.js'

if (Test-Path $turing) {
  if (-not (Get-Command node -ErrorAction SilentlyContinue)) { Write-Error 'node is required but not on PATH' }
  Write-Host "Removing turing's git hooks from repos under ${Path}:"
  node $turing disable $Path
  Write-Host "Removing turing's agent hooks and OTel settings:"
  node $turing teardown
  Remove-Item -Recurse -Force -ErrorAction SilentlyContinue (Join-Path $HOME '.waydev\turing'), $turing
} else {
  Write-Host 'turing is not installed in ~/.waydev.'
}

if (Get-Command npm -ErrorAction SilentlyContinue) {
  npm ls -g --depth=0 '@waydev/turing' *> $null
  if ($LASTEXITCODE -eq 0) { npm uninstall -g '@waydev/turing' }
}

Write-Host "Done. Install way with: npx @waydev/way install `"$Path`""
