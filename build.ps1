<#
.SYNOPSIS
  Builds Sonari from the code in this repository.
.DESCRIPTION
  Sonari's window, glass and menus are Mako's. This fetches Mako (https://github.com/trymakos/mako) at the
  commit in MAKO_COMMIT into the folder .mako, puts the code of this repository in it and builds there.
  It needs Git and Rust (https://rustup.rs) with the Visual Studio C++ build tools.
.EXAMPLE
  .\build.ps1
.EXAMPLE
  .\build.ps1 -Release
#>
param([switch]$Release)
$ErrorActionPreference = "Stop"

$mako = Join-Path $PSScriptRoot ".mako"
$commit = (Get-Content (Join-Path $PSScriptRoot "MAKO_COMMIT") -Raw).Trim()

if (-not (Test-Path (Join-Path $mako ".git"))) {
    git init --quiet $mako
    git -C $mako remote add origin https://github.com/trymakos/mako
}
git -C $mako rev-parse --quiet --verify "$commit^{commit}" | Out-Null
if ($LASTEXITCODE) {
    git -C $mako fetch --quiet --depth 1 origin $commit
    if ($LASTEXITCODE) { throw "Mako could not be fetched." }
}
git -C $mako -c advice.detachedHead=false checkout --quiet --force $commit
if ($LASTEXITCODE) { throw "Mako could not be checked out." }

# This repository's code takes the place of the one there.
foreach ($folder in "shell/platform-windows/src/sonari", "shell/shell-core/src/sonari", "shell/sonari-bin", "shell/sonari-torrents") {
    robocopy (Join-Path $PSScriptRoot $folder) (Join-Path $mako $folder) /MIR /NJH /NJS /NDL /NFL /NP | Out-Null
    if ($LASTEXITCODE -ge 8) { throw "$folder could not be copied." }
}

$cargo = @("build", "-p", "sonari-bin")
if ($Release) { $cargo += "--release" }
Push-Location $mako
try {
    cargo @cargo
    if ($LASTEXITCODE) { throw "It did not build." }
} finally {
    Pop-Location
}
$target = if ($env:CARGO_TARGET_DIR) { $env:CARGO_TARGET_DIR } else { Join-Path $mako "target" }
$kind = if ($Release) { "release" } else { "debug" }
"Built: " + (Join-Path $target "$kind\mako-sonari.exe")
