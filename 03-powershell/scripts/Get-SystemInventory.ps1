<#
.SYNOPSIS
    Collects a basic system inventory and exports it to CSV.
.DESCRIPTION
    Reads computer, OS, hardware and fixed-disk information with CIM.
.PARAMETER OutputPath
    Optional destination path for the CSV report.
#>
[CmdletBinding()]
param(
    [string]$OutputPath = (Join-Path $PSScriptRoot "inventory-report.csv")
)

$ErrorActionPreference = "Stop"

try {
    $os = Get-CimInstance Win32_OperatingSystem -ErrorAction Stop
    $computer = Get-CimInstance Win32_ComputerSystem -ErrorAction Stop
    $cpu = Get-CimInstance Win32_Processor -ErrorAction Stop | Select-Object -First 1
    $disks = @(Get-CimInstance Win32_LogicalDisk -Filter "DriveType=3" -ErrorAction Stop)

    $diskInfo = ($disks | ForEach-Object {
        if ($_.Size -gt 0) {
            "{0}: {1} GB free / {2} GB total" -f $_.DeviceID,
                [math]::Round($_.FreeSpace / 1GB, 1),
                [math]::Round($_.Size / 1GB, 1)
        }
        else {
            "{0}: capacity unavailable" -f $_.DeviceID
        }
    }) -join " | "

    if ([string]::IsNullOrWhiteSpace($diskInfo)) {
        $diskInfo = "No fixed disks returned"
    }

    $report = [PSCustomObject]@{
        ComputerName = $env:COMPUTERNAME
        OS           = $os.Caption
        OSVersion    = $os.Version
        Manufacturer = $computer.Manufacturer
        Model        = $computer.Model
        CPU          = if ($cpu) { $cpu.Name } else { "Unavailable" }
        RAM_GB       = [math]::Round($computer.TotalPhysicalMemory / 1GB, 1)
        Disks        = $diskInfo
        LastBoot     = $os.LastBootUpTime
        ReportDate   = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
    }

    $parent = Split-Path -Parent $OutputPath
    if ($parent -and -not (Test-Path -LiteralPath $parent -PathType Container)) {
        New-Item -ItemType Directory -Path $parent -Force | Out-Null
    }

    $report | Export-Csv -LiteralPath $OutputPath -NoTypeInformation -Encoding UTF8
    $report | Format-List
    Write-Output "Report saved to $OutputPath"
}
catch {
    Write-Error "Inventory collection or export failed: $($_.Exception.Message)"
    exit 1
}
