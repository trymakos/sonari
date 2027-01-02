<#
.SYNOPSIS
    Builds what a release of Sonari has.

.DESCRIPTION
    Into `dist/sonari-<version>/`:

      Sonari-Setup.exe     the installer (NSIS), what people download
      mako-sonari.exe      the program alone: what Sonari updates itself with, and what is portable
      sonari-update.json   what this version is, signed: Sonari looks for it in the latest release
      SHA256SUMS.txt       of the two programs

    The version is the one in `shell/sonari-bin/Cargo.toml`. The release is named `v<version>`, and
    the files keep these names: Sonari finds them by them.

    The private half of the key (`scripts/sonari-update-key.ps1`) is read from the environment
    variable SONARI_UPDATE_KEY, and never written anywhere.

    Authenticode signing is optional. With SONARI_SIGN_PFX (a .pfx file) or SONARI_SIGN_PFX_BASE64
    (the same, base64-encoded) and SONARI_SIGN_PFX_PASSWORD set, the program and the installer are
    signed with SHA-256 and a timestamp before the checksums and update manifest are made.
    SONARI_SIGN_TIMESTAMP_URL changes the timestamp service; SONARI_SIGNTOOL changes which
    signtool.exe is used. Nothing is signed when those variables are not set.

    For a release, set the GitHub secrets SONARI_SIGN_PFX_BASE64 and SONARI_SIGN_PFX_PASSWORD.

.EXAMPLE
    $env:SONARI_UPDATE_KEY = Get-Content "$env:USERPROFILE\sonari-update-key.txt"; .\scripts\package-sonari.ps1

.EXAMPLE
    .\scripts\package-sonari.ps1 -Unsigned

    The installer alone, to try. Sonari would not take it as an update.
#>
[CmdletBinding()]
param(
    # Refuses to go on when the code has another one.
    [string]$Version = "",
    [string]$OutputDir = "dist",
    # The commit of Mako it is built from, for the source code's address.
    [string]$Commit = "",
    # A program built before, instead of building it.
    [string]$Program = "",
    # Another name makes an installer to try beside the real one.
    [string]$Name = "Sonari",
    [string]$MakeNsis = "",
    [switch]$Unsigned
)

$ErrorActionPreference = "Stop"
Set-StrictMode -Version Latest

$repo = (Resolve-Path (Join-Path $PSScriptRoot "..")).Path
$plain = New-Object System.Text.UTF8Encoding $false

function ConvertFrom-Hex([string]$Text) {
    $Text = $Text.Trim()
    if ($Text.Length % 2 -or $Text -notmatch '^[0-9a-fA-F]+$') { throw "Not a key: it is not hexadecimal." }
    [byte[]]@(for ($i = 0; $i -lt $Text.Length; $i += 2) { [Convert]::ToByte($Text.Substring($i, 2), 16) })
}

function ConvertTo-Hex([byte[]]$Bytes) {
    -join ($Bytes | ForEach-Object { $_.ToString("x2") })
}

function Get-Sum([string]$Path) {
    (Get-FileHash $Path -Algorithm SHA256).Hash.ToLowerInvariant()
}

# The libraries that are inside the program, each with the license files it comes with.
function Get-Licenses {
    $names = @(& cargo tree --locked -p sonari-bin -e normal --target x86_64-pc-windows-msvc --prefix none --format "{p}") |
        ForEach-Object { ($_ -split " ")[0..1] -join " " } | Sort-Object -Unique
    if ($LASTEXITCODE -or -not $names) { throw "cargo tree failed ($LASTEXITCODE)" }
    $about = (& cargo metadata --locked --format-version 1 --filter-platform x86_64-pc-windows-msvc) | ConvertFrom-Json
    $line = "=" * 80
    $all = foreach ($one in $about.packages | Where-Object { $_.source -and "$($_.name) v$($_.version)" -in $names } | Sort-Object name, version) {
        "$line`n$($one.name) $($one.version)`n$($one.license)`n$($one.repository)`n$line`n"
        $files = @(Get-ChildItem (Split-Path $one.manifest_path) -File | Where-Object { $_.Name -match '^(LICEN[CS]E|COPYING|COPYRIGHT|NOTICE|UNLICENSE)' })
        foreach ($file in $files) { [System.IO.File]::ReadAllText($file.FullName).Trim() + "`n" }
    }
    if (-not $all) { throw "No library was found: the licenses would be missing." }
    ($all -join "`n").Replace("`r`n", "`n").Replace("`n", "`r`n")
}

# The picture beside the installer's first and last page: Sonari's icon on its own soft sky.
function New-SidePicture([string]$Icon, [string]$Path) {
    Add-Type -AssemblyName System.Drawing
    $ico = [System.IO.File]::ReadAllBytes($Icon)
    $best = 0; $offset = 0; $length = 0
    for ($n = 0; $n -lt [BitConverter]::ToUInt16($ico, 4); $n++) {
        $at = 6 + 16 * $n
        $side = if ($ico[$at]) { [int]$ico[$at] } else { 256 }
        if ($side -gt $best) {
            $best = $side
            $length = [BitConverter]::ToInt32($ico, $at + 8)
            $offset = [BitConverter]::ToInt32($ico, $at + 12)
        }
    }
    $stream = New-Object System.IO.MemoryStream (, [byte[]]$ico[$offset..($offset + $length - 1)])
    $mark = [System.Drawing.Image]::FromStream($stream)
    $sheet = New-Object System.Drawing.Bitmap 328, 628, ([System.Drawing.Imaging.PixelFormat]::Format24bppRgb)
    $g = [System.Drawing.Graphics]::FromImage($sheet)
    try {
        $all = New-Object System.Drawing.Rectangle 0, 0, 328, 628
        $sky = New-Object System.Drawing.Drawing2D.LinearGradientBrush $all, ([System.Drawing.Color]::FromArgb(222, 238, 255)), ([System.Drawing.Color]::FromArgb(150, 196, 250)), 90
        $g.FillRectangle($sky, $all)
        $g.InterpolationMode = [System.Drawing.Drawing2D.InterpolationMode]::HighQualityBicubic
        $g.PixelOffsetMode = [System.Drawing.Drawing2D.PixelOffsetMode]::HighQuality
        $g.DrawImage($mark, 64, 200, 200, 200)
        $sheet.Save($Path, [System.Drawing.Imaging.ImageFormat]::Bmp)
    } finally {
        $g.Dispose(); $sheet.Dispose(); $mark.Dispose()
    }
}

# `signtool.exe`, from PATH, SONARI_SIGNTOOL, or the newest Windows SDK installed.
function Find-SignTool {
    if ($env:SONARI_SIGNTOOL) {
        if (-not (Test-Path -LiteralPath $env:SONARI_SIGNTOOL)) { throw "SONARI_SIGNTOOL is not a file: $env:SONARI_SIGNTOOL" }
        return (Resolve-Path -LiteralPath $env:SONARI_SIGNTOOL).Path
    }
    $found = Get-Command signtool.exe -ErrorAction SilentlyContinue | Select-Object -First 1 -ExpandProperty Source
    if ($found) { return $found }
    foreach ($root in @("${env:ProgramFiles(x86)}\Windows Kits\10\bin", "${env:ProgramFiles}\Windows Kits\10\bin")) {
        if (-not (Test-Path -LiteralPath $root)) { continue }
        foreach ($version in (Get-ChildItem -LiteralPath $root -Directory -ErrorAction SilentlyContinue | Sort-Object Name -Descending)) {
            $candidate = Join-Path $version.FullName "x64\signtool.exe"
            if (Test-Path -LiteralPath $candidate) { return $candidate }
        }
    }
    throw "signtool.exe was not found. Install the Windows SDK or set SONARI_SIGNTOOL to its path."
}

# Authenticode-signs `Path` with the PFX and checks that the signature is there. A certificate
# chain this PC does not trust (a test certificate, or a new CA) is a warning here; a release's
# signature is checked again by the release workflow.
function Sign-Authenticode([string]$Path, [string]$SignTool, [string]$Pfx, [string]$Password, [string]$TimestampUrl) {
    & $SignTool sign /fd SHA256 /td SHA256 /tr $TimestampUrl /f $Pfx /p $Password $Path
    if ($LASTEXITCODE) { throw "signtool could not sign $Path ($LASTEXITCODE)" }
    $signature = Get-AuthenticodeSignature -LiteralPath $Path
    if (-not $signature.SignerCertificate -or "$($signature.Status)" -in "NotSigned", "HashMismatch") {
        throw "$Path has no usable Authenticode signature ($($signature.Status))."
    }
    if ($signature.Status -ne "Valid") {
        Write-Warning "$Path is signed, but its certificate chain is not trusted on this PC: $($signature.Status). $($signature.StatusMessage)"
    }
    Write-Host "Authenticode signed: $Path ($($signature.Status))"
}

$signPfx = ""
$signPfxTemporary = $false
Push-Location $repo
try {
    $manifest = Get-Content "shell\sonari-bin\Cargo.toml" -Raw
    if ($manifest -notmatch '(?m)^version\s*=\s*"(\d+\.\d+\.\d+)"') { throw "No version in shell/sonari-bin/Cargo.toml" }
    $here = $Matches[1]
    if ($Version -and $Version.TrimStart("v") -ne $here) {
        throw "The code is version $here, not $Version. Sonari would look for the update again forever: change shell/sonari-bin/Cargo.toml first."
    }

    # Everything the signature needs is looked at before the long part.
    $secret = $null
    if (-not $Unsigned) {
        $public = @(Get-Content "shell\platform-windows\src\sonari\update-key.txt" | Where-Object { $_.Trim() -and -not $_.StartsWith("#") })
        if (-not $public.Count) { throw "Sonari has no key yet: run scripts\sonari-update-key.ps1 once, or give -Unsigned to try the installer." }
        if (-not $env:SONARI_UPDATE_KEY) { throw "SONARI_UPDATE_KEY has no private key." }
        $secret = ConvertFrom-Hex $env:SONARI_UPDATE_KEY
        if ($secret.Length -ne 96) { throw "SONARI_UPDATE_KEY is not a key of scripts\sonari-update-key.ps1." }
        if ((ConvertTo-Hex $secret[0..63]) -ne $public[0].Trim()) { throw "SONARI_UPDATE_KEY is not the other half of the key Sonari has: nobody could update." }
    }

    if (-not $MakeNsis) {
        $places = @(
            (Get-Command makensis -ErrorAction SilentlyContinue | Select-Object -First 1 -ExpandProperty Source),
            "${env:ProgramFiles(x86)}\NSIS\makensis.exe",
            "$env:LOCALAPPDATA\tauri\NSIS\makensis.exe"
        )
        $MakeNsis = $places | Where-Object { $_ -and (Test-Path $_) } | Select-Object -First 1
        if (-not $MakeNsis) { throw "NSIS 3 is not installed (https://nsis.sourceforge.io)." }
    }

    # Authenticode: all of it is checked before the long part, and nothing is signed when no
    # certificate is configured.
    $signTool = ""
    $signPassword = $env:SONARI_SIGN_PFX_PASSWORD
    $signPfxFile = $env:SONARI_SIGN_PFX
    $signBase64 = $env:SONARI_SIGN_PFX_BASE64
    $signTimestamp = if ($env:SONARI_SIGN_TIMESTAMP_URL) { $env:SONARI_SIGN_TIMESTAMP_URL.Trim() } else { "" }
    if (-not $signTimestamp) { $signTimestamp = "http://timestamp.digicert.com" }
    if ($signPfxFile -and $signBase64) { throw "Set only one of SONARI_SIGN_PFX and SONARI_SIGN_PFX_BASE64." }
    if ($signPfxFile -or $signBase64) {
        if (-not $signPassword) { throw "SONARI_SIGN_PFX_PASSWORD is empty: the signing certificate needs its password." }
        $signTool = Find-SignTool
        if ($signPfxFile) {
            $signPfx = (Resolve-Path -LiteralPath $signPfxFile).Path
        } else {
            $signPfx = Join-Path ([System.IO.Path]::GetTempPath()) ("sonari-sign-{0}.pfx" -f [guid]::NewGuid().ToString("N"))
            try {
                [System.IO.File]::WriteAllBytes($signPfx, [Convert]::FromBase64String($signBase64))
            } catch {
                Remove-Item -LiteralPath $signPfx -Force -ErrorAction SilentlyContinue
                throw "SONARI_SIGN_PFX_BASE64 is not a base64-encoded PFX."
            }
            $signPfxTemporary = $true
        }
    }

    if (-not $Program) {
        $flags, $trial = $env:RUSTFLAGS, $env:SONARI_UPDATE_TRIAL
        try {
            # The C runtime goes inside, so that no Visual C++ package is needed.
            $env:RUSTFLAGS = "$flags -C target-feature=+crt-static".Trim()
            # A build to try updating with trusts another key.
            $env:SONARI_UPDATE_TRIAL = $null
            & cargo build --release --locked -p sonari-bin
            if ($LASTEXITCODE) { throw "cargo build failed ($LASTEXITCODE)" }
        } finally {
            $env:RUSTFLAGS, $env:SONARI_UPDATE_TRIAL = $flags, $trial
        }
        $targets = if ($env:CARGO_TARGET_DIR) { $env:CARGO_TARGET_DIR } else { "target" }
        $Program = Join-Path $targets "release\mako-sonari.exe"
    }
    $built = (Get-Item $Program).VersionInfo.FileVersion
    if ($built -ne $here) { throw "$Program is version $built, not $here." }
    if ($signPfx) {
        Sign-Authenticode -Path $Program -SignTool $signTool -Pfx $signPfx -Password $signPassword -TimestampUrl $signTimestamp
    }

    $out = Join-Path ($ExecutionContext.SessionState.Path.GetUnresolvedProviderPathFromPSPath($OutputDir)) "sonari-$here"
    $stage = Join-Path $out "stage"
    if (Test-Path $stage) { Remove-Item $stage -Recurse -Force }
    New-Item -ItemType Directory -Force $stage | Out-Null

    if (-not $Commit) { $Commit = (& git rev-parse HEAD).Trim() }
    $about = @(
        "Sonari $here",
        "",
        "Sonari is free software under the GNU General Public License, version 3 (LICENSE.txt).",
        "Its source code: https://github.com/trymakos/mako/tree/$Commit",
        "",
        "Trackers and ads are recognized with EasyPrivacy and EasyList, by the EasyList authors",
        "(https://easylist.to), with the uBlock filters, by Raymond Hill and the uBlock Origin",
        "contributors (https://github.com/uBlockOrigin/uAssets), and with the AdGuard",
        "Spanish/Portuguese filter (https://github.com/AdguardTeam/AdguardFilters). The page scripts",
        "and stand-ins they name are uBlock Origin's (https://github.com/gorhill/uBlock). All of them",
        "are under the GNU General Public License, version 3, or later where they say so.",
        "Pages are translated with the translator of Firefox, by Mozilla and the Bergamot Project",
        "(https://github.com/mozilla/translations), under the Mozilla Public License 2.0",
        "(https://www.mozilla.org/MPL/2.0/). Its source code is at that address.",
        "The Web Inspector is WebKit's (https://webkit.org): LICENSE-WebInspector.txt.",
        "The letters are Mako iPanema, made from Inter (LICENSE-MakoiPanema.txt).",
        "The icons are Cupertino Icons (LICENSE-CupertinoIcons.txt).",
        "The photographs that tell what is new are from Unsplash (https://unsplash.com/license).",
        "The libraries inside the program, with their licenses, are in LICENSES.txt."
    )
    Copy-Item $Program (Join-Path $stage "mako-sonari.exe")
    Copy-Item "LICENSE" (Join-Path $stage "LICENSE.txt")
    Copy-Item "crates\mako-ui\assets\cupertino\LICENSE" (Join-Path $stage "LICENSE-CupertinoIcons.txt")
    Copy-Item "crates\mako-ui\assets\ipanema\OFL.txt" (Join-Path $stage "LICENSE-MakoiPanema.txt")
    Copy-Item "shell\platform-windows\src\sonari\inspector\NOTICES.txt" (Join-Path $stage "LICENSE-WebInspector.txt")
    [System.IO.File]::WriteAllText((Join-Path $stage "SOURCE.txt"), ($about -join "`r`n") + "`r`n", $plain)
    [System.IO.File]::WriteAllText((Join-Path $stage "LICENSES.txt"), (Get-Licenses), $plain)

    $icon = Join-Path $repo "shell\sonari-bin\assets\mako-sonari.ico"
    $side = Join-Path $out "side.bmp"
    New-SidePicture $icon $side
    $setup = Join-Path $out ("{0}-Setup.exe" -f $Name.Replace(" ", "-"))
    & $MakeNsis /V2 /INPUTCHARSET UTF8 "/DVERSION=$here" "/DNAME=$Name" "/DSTAGE=$stage" "/DICON=$icon" "/DSIDE=$side" "/DOUT=$setup" (Join-Path $repo "installer\sonari.nsi")
    if ($LASTEXITCODE) { throw "makensis failed ($LASTEXITCODE)" }
    Remove-Item $side
    if ($signPfx) {
        Sign-Authenticode -Path $setup -SignTool $signTool -Pfx $signPfx -Password $signPassword -TimestampUrl $signTimestamp
    }

    $alone = Join-Path $out "mako-sonari.exe"
    Move-Item (Join-Path $stage "mako-sonari.exe") $alone -Force
    Remove-Item $stage -Recurse -Force
    $sums = foreach ($file in $setup, $alone) { "$(Get-Sum $file)  $(Split-Path $file -Leaf)" }
    [System.IO.File]::WriteAllText((Join-Path $out "SHA256SUMS.txt"), ($sums -join "`n") + "`n", $plain)

    $update = Join-Path $out "sonari-update.json"
    if (Test-Path $update) { Remove-Item $update }
    if ($secret) {
        $size = (Get-Item $alone).Length
        $sum = Get-Sum $alone
        # Exactly what `Manifest::signed_text` says in shell-core/src/sonari/update.rs.
        $said = "sonari-update`n$here`nmako-sonari.exe`n$size`n$sum`n"
        $sha = [System.Security.Cryptography.SHA256]::Create()
        $hash = $sha.ComputeHash($plain.GetBytes($said))
        # BCRYPT_ECCKEY_BLOB of a private P-256 key: "ECS2", the length of a number, x, y and d.
        $blob = [byte[]]([System.Text.Encoding]::ASCII.GetBytes("ECS2") + [BitConverter]::GetBytes([uint32]32) + $secret)
        $key = [System.Security.Cryptography.CngKey]::Import($blob, [System.Security.Cryptography.CngKeyBlobFormat]::EccPrivateBlob)
        $signer = New-Object System.Security.Cryptography.ECDsaCng $key
        try {
            $signature = $signer.SignHash($hash)
            if (-not $signer.VerifyHash($hash, $signature)) { throw "The signature does not hold." }
        } finally {
            $signer.Dispose(); $key.Dispose(); $sha.Dispose()
        }
        $says = [ordered]@{ version = $here; file = "mako-sonari.exe"; size = $size; sha256 = $sum; signature = (ConvertTo-Hex $signature) }
        [System.IO.File]::WriteAllText($update, ($says | ConvertTo-Json) + "`n", $plain)
    }
    Get-ChildItem $out | Select-Object Name, Length | Format-Table | Out-String | Write-Host
    Write-Host "In $out"
} finally {
    Pop-Location
    if ($signPfxTemporary -and $signPfx) {
        Remove-Item -LiteralPath $signPfx -Force -ErrorAction SilentlyContinue
    }
}
