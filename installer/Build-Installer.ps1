$ErrorActionPreference = 'Stop'
$ProjectRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
$RequiredFiles = @(
    'Tools\flips.exe',
    'Tools\flips-v198-source.zip',
    'Payload\RetroArchPortable\retroarch.exe',
    'Payload\GenesisPlusGX\genesis_plus_gx_libretro.dll',
    'Payload\GenesisPlusGX\Genesis Plus GX.opt',
    'Payload\Audio\psiv.cue'
)

$Missing = foreach ($RelativePath in $RequiredFiles) {
    $FullPath = Join-Path $ProjectRoot $RelativePath
    if (-not (Test-Path -LiteralPath $FullPath -PathType Leaf)) { $RelativePath }
}

$WavFiles = @(Get-ChildItem -LiteralPath (Join-Path $ProjectRoot 'Payload\Audio') -Filter '*.wav' -File -ErrorAction SilentlyContinue)
if ($WavFiles.Count -eq 0) { $Missing += 'Payload\Audio\*.wav (at least one referenced WAV file)' }

$CoreSourceArchive = Join-Path $ProjectRoot 'Payload\GenesisPlusGX\Source\genesis-plus-gx-wide-b7d3142-source.zip'
if (-not (Test-Path -LiteralPath $CoreSourceArchive -PathType Leaf)) {
    $Missing += 'Payload\GenesisPlusGX\Source\genesis-plus-gx-wide-b7d3142-source.zip (recommended corresponding-source inclusion)'
}

if ($Missing.Count -gt 0) {
    Write-Host 'The installer payload is incomplete. Add the following files before building:' -ForegroundColor Yellow
    $Missing | ForEach-Object { Write-Host " - $_" }
    exit 2
}

$ISCC = Get-Command 'ISCC.exe' -ErrorAction SilentlyContinue
if (-not $ISCC) {
    $Candidates = @(
        "${env:ProgramFiles(x86)}\Inno Setup 6\ISCC.exe",
        "$env:ProgramFiles\Inno Setup 6\ISCC.exe"
    )
    $ISCCPath = $Candidates | Where-Object { Test-Path -LiteralPath $_ -PathType Leaf } | Select-Object -First 1
} else {
    $ISCCPath = $ISCC.Source
}

if (-not $ISCCPath) {
    Write-Error 'ISCC.exe was not found. Install Inno Setup 6 or add its folder to PATH.'
    exit 3
}

& $ISCCPath (Join-Path $ProjectRoot 'Setup.iss')
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
Write-Host "Installer created in: $(Join-Path $ProjectRoot 'Output')" -ForegroundColor Green
