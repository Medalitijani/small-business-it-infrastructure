# Small Business IT Infrastructure

> A documented small-company infrastructure lab covering segmented networking, Windows domain administration concepts, PowerShell automation, and IT support procedures.

[![Cisco Packet Tracer](https://img.shields.io/badge/Network-Cisco%20Packet%20Tracer-1BA0D7)](https://www.netacad.com/cisco-packet-tracer)
[![PowerShell](https://img.shields.io/badge/Automation-PowerShell-5391FE?logo=powershell&logoColor=white)](https://learn.microsoft.com/powershell/)
[![Documentation](https://img.shields.io/badge/Focus-IT%20Operations-475569)](#operational-evidence)

## Project brief

Design and document a simulated IT environment for a 20-person company with Staff, Management, and IT departments. The lab is split into four workstreams: network infrastructure, directory services, PowerShell administration, and support procedures.

**Scope:** individual learning project. Network components are simulated in Cisco Packet Tracer; Active Directory and Group Policy were configured in the WinLab browser-based simulator. This is not a live company deployment.

## Architecture

### Network layer

| Component | Design |
|---|---|
| Router | Cisco 2911; router-on-a-stick inter-VLAN routing |
| Switch | Cisco 2960; 802.1Q VLAN trunking |
| VLAN 10 — Staff | 192.168.10.0/24; gateway 192.168.10.1 |
| VLAN 20 — Management / server | 192.168.20.0/24; gateway 192.168.20.1 |
| VLAN 30 — Guests | 192.168.30.0/24; gateway 192.168.30.1 |
| Server | 192.168.20.10 |
| Address assignment | DHCP for client devices |
| Guest policy | Extended ACL blocks Guest access to Staff and Management networks while permitting DHCP and other guest traffic |

The logical design separates employee, management/server, and guest traffic into distinct broadcast domains. Inter-VLAN routing is performed by router subinterfaces over an 802.1Q trunk.

### Directory services layer

The Windows Server environment was built in the WinLab simulator:

- Domain: `company.local` (NetBIOS: `COMPANY`)
- Domain controller name: `DC1`
- Organizational Units: Staff, Management, IT
- Department security groups: `GG_Staff`, `GG_Management`, `GG_IT`
- Group Policy examples: `GPO_Staff_Security`, `GPO_Management_Security`, `GPO_IT_Security`

The policies demonstrate department-based configuration and security controls. They were configured in the simulator, not applied to physical or production endpoints.

## Operational evidence

| Area | Verification performed | Recorded result / boundary |
|---|---|---|
| Staff connectivity | Staff PC to server | PASS in Packet Tracer |
| Guest isolation | Guest to server / Staff network | Blocked as intended in Packet Tracer |
| DHCP | Client address assignment | DHCP configured for client devices |
| Active Directory | Domain, OUs, users, groups and GPOs | Completed in WinLab simulation |
| System inventory | `Get-SystemInventory.ps1` | Tested on a Windows 11 PC; CSV output documented |
| Disk monitoring | `Check-DiskSpace.ps1` | Tested on a Windows 11 PC |
| Bulk user provisioning | `New-UsersFromCsv.ps1 -DryRun` | Input validation and planned actions previewed; not tested against a live domain |
| Support operations | Helpdesk, onboarding and backup procedures | Documentation completed; recommendations, not a deployed service |

### Selected screenshots and artefacts

- [Packet Tracer network topology](01-network/Topology.png)
- [Staff-to-server connectivity test](01-network/Staf-to-server-ping.png)
- [Active Directory users](02-active-directory/screenshots/ad-staff-users.png)
- [PowerShell inventory output](03-powershell/screenshots/inventory-output.png)
- [PowerShell disk-space check](03-powershell/screenshots/disk-check-output.png)
- [Active Directory user-creation dry run](03-powershell/screenshots/dry-run-output.png)

## Implementation phases

| Phase | Scope | Documentation |
|---|---|---|
| 1. Network design | VLANs, 802.1Q trunk, inter-VLAN routing, DHCP and guest ACL | [01-network](01-network/README.md) |
| 2. Directory services | Domain, OUs, users, groups and GPOs | [02-active-directory](02-active-directory/README.md) |
| 3. PowerShell | Inventory, disk-space reporting and CSV-driven AD user script | [03-powershell](03-powershell/README.md) |
| 4. IT support | Troubleshooting, onboarding, backup and restore guidance | [04-documentation](04-documentation/README.md) |

## Troubleshooting reference

A repeatable first-response sequence for common lab faults is documented in [Troubleshooting and validation](05-troubleshooting/README.md). It covers VLANs, trunks, DHCP, ACLs, DNS, Active Directory, and PowerShell execution. Treat proposed causes as hypotheses until confirmed by simulator or Windows-host evidence.

## Skills demonstrated

- **Network administration:** IPv4 subnetting, VLAN segmentation, 802.1Q, router-on-a-stick, DHCP and extended ACLs.
- **Windows administration concepts:** AD DS, domain structure, OUs, users, security groups and Group Policy.
- **PowerShell:** CIM-based inventory, disk-space checks, CSV input validation and dry-run design.
- **IT operations:** incident triage, onboarding/offboarding checklists, backup planning and technical documentation.
- **Verification:** connectivity tests, expected-versus-actual results, script test notes and explicit scope limitations.

## Repository structure

```text
01-network/            Packet Tracer topology, configuration and tests
02-active-directory/   WinLab AD DS and Group Policy documentation
03-powershell/         Scripts, sample CSV and test screenshots
04-documentation/      Helpdesk, onboarding and backup procedures
```

## Environment and testing boundaries

- Network design and connectivity tests: Cisco Packet Tracer simulation.
- Active Directory and GPO configuration: WinLab browser-based Windows Server simulator.
- System inventory and disk-space scripts: tested on a Windows 11 PC.
- AD user-provisioning script: dry-run preview only; not executed against a live domain controller.
- Support procedures: documented recommendations; not a production implementation.

## Author

**Mohamed Ali Tijani**  
**Career focus:** System & Network Administration · IT Support · Network Technician  
**Project type:** Individual infrastructure and operations lab

[GitHub profile](https://github.com/Medalitijani) · [LinkedIn](https://www.linkedin.com/in/mohamed-ali-tijani-0ab3a236b/)
