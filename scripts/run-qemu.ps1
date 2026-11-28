param(
    [string]$IsoPath = (Join-Path (Split-Path -Parent $PSScriptRoot) "dist/CaeaOS.iso"),
    [string]$OvmfCode = $env:OVMF_CODE
)

$ErrorActionPreference = "Stop"

$qemu = Get-Command "qemu-system-x86_64" -ErrorAction SilentlyContinue
if (-not $qemu) {
    throw "qemu-system-x86_64 was not found. Install QEMU and add its directory to PATH."
}

if (-not (Test-Path $IsoPath)) {
    throw "ISO not found: $IsoPath. The bootable ISO build is not implemented yet."
}

if ([string]::IsNullOrWhiteSpace($OvmfCode) -or -not (Test-Path $OvmfCode)) {
    throw "Set OVMF_CODE to the path of a compatible OVMF_CODE.fd firmware file."
}

& $qemu.Source -machine q35 -m 512M -bios $OvmfCode -cdrom $IsoPath -serial stdio -no-reboot -no-shutdown
if ($LASTEXITCODE -ne 0) {
    throw "QEMU exited with code $LASTEXITCODE"
}
