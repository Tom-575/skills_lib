param(
    [Parameter(Mandatory = $true)]
    [string]$TargetDir,
    [string]$Proxy = "",
    [switch]$WithVendored
)

$ErrorActionPreference = "Stop"
$root = Split-Path -Parent $PSScriptRoot

Write-Output "pull skills_lib"
if ($Proxy) {
    git -C $root -c "http.proxy=$Proxy" -c "https.proxy=$Proxy" pull --ff-only
}
else {
    git -C $root pull --ff-only
}
if ($LASTEXITCODE -ne 0) {
    throw "git pull failed"
}

if ($WithVendored) {
    & (Join-Path $PSScriptRoot "sync.ps1")
}

& (Join-Path $PSScriptRoot "deliver.ps1") -TargetDir $TargetDir
