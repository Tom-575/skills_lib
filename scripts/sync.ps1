$ErrorActionPreference = "Stop"

$root = Split-Path -Parent $PSScriptRoot
$registryPath = Join-Path $root "registry.json"
$registry = Get-Content -Path $registryPath -Raw -Encoding utf8 | ConvertFrom-Json

foreach ($repo in $registry.repos) {
    $dest = Join-Path $root $repo.clone_path

    if (-not (Test-Path $dest)) {
        $parent = Split-Path -Parent $dest
        if (-not (Test-Path $parent)) {
            New-Item -ItemType Directory -Force -Path $parent | Out-Null
        }
        Write-Output "clone $($repo.id) -> $($repo.clone_path)"
        git clone --depth 1 $repo.source $dest
    }
    else {
        Write-Output "update $($repo.id) at $($repo.clone_path)"
        git -C $dest pull --ff-only
    }

    if ($LASTEXITCODE -ne 0) {
        throw "sync failed for $($repo.id)"
    }
}
