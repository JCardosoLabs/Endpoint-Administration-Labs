Windows 11 Administration Lab

Objective

Develop practical Windows 11 administration skills and document system configuration and troubleshooting procedures.

Environment

Operating System: Windows 11

Shell: PowerShell

Lab Type: Local Windows Administration

Tasks

Identify Windows system information

Identify the logged-in user

Review installed Windows services

Check Windows Update status

Review system information using PowerShell

Skills Developed

Windows 11 administration

PowerShell fundamentals

System information gathering

Windows troubleshooting

Results

Lab documentation and findings will be added as each task is completed.
## Completed Lab Exercises

### Exercise 1: Windows System Identification

**Commands used:**
- `hostname`
- `whoami`

**Results:**
- Successfully identified the Windows device hostname.
- Identified the currently logged-in user account.

### Exercise 2: Operating System Inventory

**Command used:**
- `Get-ComputerInfo`

**Results:**
- Operating System: Windows 11 Home
- Version: 25H2
- OS Build: 26200.9550

### Exercise 3: Hardware Inventory

**Commands used:**
- `Get-CimInstance Win32_ComputerSystem`
- `Get-CimInstance Win32_Processor`

**Results:**
- Manufacturer: Dell Inc.
- Model: Latitude 5420
- RAM: Approximately 16 GB
- Processor: Intel Core i5-1135G7
- CPU Cores: 4
- Logical Processors: 8

### Exercise 4: Windows Services Investigation

**Commands used:**
- `Get-Service`
- `Where-Object`
- `Select-Object`
- `Format-Table`

**Services investigated:**
- BitLocker Drive Encryption
- Base Filtering Engine
- Background Intelligent Transfer Service
- Microsoft Defender Antivirus
- Windows Update

Successfully retrieved service names, descriptions, and running statuses.

### Exercise 5: Windows Update History

**Command used:**
- `Get-HotFix`

**Additional PowerShell commands:**
- `Sort-Object`
- `Select-Object`

**Results:**
- Retrieved installed Windows update information.
- Identified security update entries.
- Reviewed update installation dates.

### Technical Skills Practiced

- Windows 11 administration
- PowerShell fundamentals
- Hardware and device inventory
- Windows service investigation
- Windows update history
- Endpoint troubleshooting fundamentals

**Lab Status:** Initial Windows 11 administration exercises completed.
