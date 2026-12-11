<#
.SYNOPSIS
    Reports fixed-disk free space and warns below a chosen percentage.
.PARAMETER ThresholdPercent
    Minimum free space percentage (0-100, default 20).
#>
[CmdletBinding()]
param(
    [ValidateRange(0, 100)]
    [int]$ThresholdPercent = 20
)

$ErrorActionPreference = "Stop"

try {
    $disks = @(Get-CimInstance Win32_LogicalDisk -Filter "DriveType=3" -ErrorAction Stop)
}
catch {
    Write-Error "Unable to query fixed disks: $($_.Exception.Message)"
    exit 1
}

if ($disks.Count -eq 0) {
    Write-Warning "No fixed disks were returned by Windows."
    exit 0
}

$failed = $false
foreach ($disk in $disks) {
    if (-not $disk.Size -or $disk.Size -le 0) {
        Write-Warning "Skipping $($disk.DeviceID): disk size is unavailable or zero."
        continue
    }

    $freePercent = [math]::Round(($disk.FreeSpace / $disk.Size) * 100, 1)
    $freeGB = [math]::Round($disk.FreeSpace / 1GB, 1)
    $totalGB = [math]::Round($disk.Size / 1GB, 1)

    if ($freePercent -lt $ThresholdPercent) {
        $failed = $true
        Write-Warning ("LOW SPACE: {0} has {1}% free ({2} GB of {3} GB); threshold is {4}%." -f $disk.DeviceID, $freePercent, $freeGB, $totalGB, $ThresholdPercent)
    }
    else {
        Write-Output ("OK: {0} has {1}% free ({2} GB of {3} GB)." -f $disk.DeviceID, $freePercent, $freeGB, $totalGB)
    }
}

if ($failed) {
    Write-Output "One or more fixed disks are below the configured threshold."
}
