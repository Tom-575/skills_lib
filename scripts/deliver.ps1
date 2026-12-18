param(
    [Parameter(Mandatory = $true)]
    [string]$TargetDir,
    [string]$Skills = ""
)

$ErrorActionPreference = "Stop"
$root = Split-Path -Parent $PSScriptRoot
$skillsRoot = Join-Path $root "skills"

if (-not (Test-Path $TargetDir)) {
    New-Item -ItemType Directory -Force -Path $TargetDir | Out-Null
}

$names = @()
if ($Skills) {
    $names = $Skills -split "," | ForEach-Object { $_.Trim() } | Where-Object { $_ }
}
if ($names.Count -eq 0) {
    $names = Get-ChildItem -Path $skillsRoot -Directory |
        Where-Object { $_.Name -ne "_inbox" } |
        ForEach-Object { $_.Name }
}

foreach ($name in $names) {
    $source = Join-Path $skillsRoot $name
    if (-not (Test-Path (Join-Path $source "SKILL.md"))) {
        Write-Warning "skip $name`: missing SKILL.md"
        continue
    }

    $dest = Join-Path $TargetDir $name
    if (Test-Path $dest) {
        $item = Get-Item $dest -Force
        if ($item.LinkType -eq "Junction" -or $item.LinkType -eq "SymbolicLink") {
            Remove-Item $dest -Force
        }
        else {
            Write-Warning "skip $name`: $dest exists and is not a link"
            continue
        }
    }

    New-Item -ItemType Junction -Path $dest -Target $source | Out-Null
    Write-Output "linked $name -> $dest"
}
