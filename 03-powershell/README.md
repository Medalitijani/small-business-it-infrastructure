# Phase 3 — PowerShell Automation

This phase contains three PowerShell scripts for common IT support and system administration tasks.

## Scripts

| Script | Purpose | Test status |
|---|---|---|
| [Get-SystemInventory.ps1](scripts/Get-SystemInventory.ps1) | Collects computer, operating system, hardware, and fixed-disk information; exports a CSV report | Previously tested on Windows 11; revised output-path and error handling still needs a local rerun |
| [Check-DiskSpace.ps1](scripts/Check-DiskSpace.ps1) | Reports fixed-disk free space and warns below a configurable threshold | Previously tested on Windows 11; revised threshold and edge-case handling still needs a local rerun |
| [New-UsersFromCsv.ps1](scripts/New-UsersFromCsv.ps1) | Creates Active Directory users from a CSV file and adds them to department groups | Dry-run mode available; not tested against a live domain |

## Requirements

- Windows PowerShell or PowerShell 7 for the local inventory and disk scripts.
- For the Active Directory user-creation script: a domain-joined or domain-admin workstation with the Active Directory PowerShell module and permission to create users in the target OUs.

## Usage

Run these commands from the 03-powershell directory.

System inventory:

~~~powershell
.\scripts\Get-SystemInventory.ps1
.\scripts\Get-SystemInventory.ps1 -OutputPath .\reports\inventory.csv
~~~

Disk-space check (warn below 20% free):

~~~powershell
.\scripts\Check-DiskSpace.ps1 -ThresholdPercent 20
~~~

The threshold accepts values from 0 through 100. A disk with unavailable or zero capacity is skipped with a warning; a failed CIM query returns a non-zero exit code.

Preview user creation without changing Active Directory:

~~~powershell
.\scripts\New-UsersFromCsv.ps1 -CsvPath .\scripts\users.csv -DryRun
~~~

The script checks that the CSV contains FirstName, LastName, Username and Department. It accepts the Staff, Management and IT departments, skips invalid or duplicate rows, and reports separately if an account is created but group membership fails. The dry run validates input and previews planned actions; it does not verify that target OUs or groups exist in Active Directory.

## Results

**System inventory**

![System inventory output](screenshots/inventory-output.png)

**Disk-space check**

![Disk-space check output](screenshots/disk-check-output.png)

**Active Directory user creation dry run**

![User creation dry-run output](screenshots/dry-run-output.png)

## Safety and testing boundaries

- Inventory and disk-space scripts query the local Windows host and write a CSV or console report; they do not change system configuration.
- Inventory reports may contain device identifiers and hardware details. Review and sanitize reports before publishing them.
- The user-provisioning script changes Active Directory only when run without the DryRun switch. Use a test domain, confirm the target OUs and groups, and obtain authorization before execution.
- The inventory and disk-space scripts were tested previously on a Windows 11 PC. The revisions in this branch have not yet been executed on that PC.
- The user-provisioning script has not been executed against a live domain controller.
