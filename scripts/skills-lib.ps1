param(
    [Parameter(Mandatory = $true, Position = 0)]
    [ValidateSet("install", "update", "sync", "maintain")]
    [string]$Command,

    [string]$Skills = "",
    [string]$TargetDir = "",
    [string]$Project = "",
    [string]$Proxy = "",
    [switch]$WithVendored
)

$ErrorActionPreference = "Stop"
$root = Split-Path -Parent $PSScriptRoot
$skillsRoot = Join-Path $root "skills"

function Get-SkillNames([string]$Spec) {
    if ($Spec) {
        return $Spec -split "," | ForEach-Object { $_.Trim() } | Where-Object { $_ }
    }
    return Get-ChildItem -Path $skillsRoot -Directory |
        Where-Object { $_.Name -ne "_inbox" } |
        ForEach-Object { $_.Name }
}

function Invoke-Install {
    if (-not $TargetDir) {
        throw "install requires -TargetDir <dir>"
    }
    if (-not (Test-Path $TargetDir)) {
        New-Item -ItemType Directory -Force -Path $TargetDir | Out-Null
    }

    foreach ($name in (Get-SkillNames $Skills)) {
        $source = Join-Path $skillsRoot $name
        if (-not (Test-Path (Join-Path $source "SKILL.md"))) {
            Write-Warning "skip ${name}: missing SKILL.md"
            continue
        }

        $dest = Join-Path $TargetDir $name
        if (Test-Path $dest) {
            $item = Get-Item $dest -Force
            if ($item.LinkType -eq "Junction" -or $item.LinkType -eq "SymbolicLink") {
                cmd /c rmdir $dest | Out-Null
            }
            else {
                Write-Warning "skip ${name}: $dest exists and is not a link"
                continue
            }
        }

        New-Item -ItemType Junction -Path $dest -Target $source | Out-Null
        Write-Output "linked $name -> $dest"
    }
}

function Invoke-Update {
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
    if ($TargetDir) {
        Invoke-Install
    }
}

function Invoke-Sync {
    if (-not $Project) {
        throw "sync requires -Project <dir>"
    }
    if (-not (Test-Path $Project)) {
        throw "project directory not found: $Project"
    }
    $dest = Join-Path $Project "AGENTS.md"
    Copy-Item -Path (Join-Path $root "AGENTS.md") -Destination $dest -Force
    Write-Output "synced AGENTS.md -> $dest"
}

function Invoke-Maintain {
    $errors = @()

    $registry = $null
    try {
        $registry = Get-Content -Raw -Encoding utf8 (Join-Path $root "registry.json") | ConvertFrom-Json
    }
    catch {
        $errors += "registry.json invalid: $_"
    }

    $catalogText = Get-Content -Raw -Encoding utf8 (Join-Path $root "CATALOG.md")
    if ($registry) {
        foreach ($repo in $registry.repos) {
            if (-not (Test-Path (Join-Path $root $repo.catalog))) {
                $errors += "missing catalog file: $($repo.catalog)"
            }
            if ($catalogText -notmatch [regex]::Escape($repo.id)) {
                $errors += "CATALOG.md missing repo id: $($repo.id)"
            }
        }
    }

    $skillDirs = @(Get-ChildItem -Path $skillsRoot -Directory | Where-Object { $_.Name -ne "_inbox" })
    foreach ($dir in $skillDirs) {
        if (-not (Test-Path (Join-Path $dir.FullName "SKILL.md"))) {
            $errors += "skill missing SKILL.md: $($dir.Name)"
        }
    }

    if ($errors.Count -gt 0) {
        $errors | ForEach-Object { Write-Output "FAIL: $_" }
        throw "maintain failed ($($errors.Count) issue(s))"
    }

    $repoCount = if ($registry) { $registry.repos.Count } else { 0 }
    Write-Output "ok: $repoCount repos, $($skillDirs.Count) skills"
}

switch ($Command) {
    "install" { Invoke-Install }
    "update" { Invoke-Update }
    "sync" { Invoke-Sync }
    "maintain" { Invoke-Maintain }
}
