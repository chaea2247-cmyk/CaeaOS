param(
    [ValidateSet("Debug", "Release")]
    [string]$Configuration = "Debug"
)

$ErrorActionPreference = "Stop"
$Root = Split-Path -Parent $PSScriptRoot

Write-Host "CaeaOS Phase 1 build check" -ForegroundColor Cyan
Write-Host "Repository: $Root"

$required = @("cmake")
foreach ($tool in $required) {
    if (-not (Get-Command $tool -ErrorAction SilentlyContinue)) {
        throw "Required tool '$tool' was not found on PATH. Install it and reopen the terminal."
    }
}

$buildDir = Join-Path $Root "build"
cmake -S $Root -B $buildDir -DCAEAOS_HOST_TOOLS_ONLY=ON
if ($LASTEXITCODE -ne 0) { throw "CMake configure failed with exit code $LASTEXITCODE" }

cmake --build $buildDir --target caeaos-info --config $Configuration
if ($LASTEXITCODE -ne 0) { throw "Build check failed with exit code $LASTEXITCODE" }

Write-Host "Repository build-system check completed." -ForegroundColor Green
Write-Host "Note: this is not a kernel build and does not create a bootable ISO."
