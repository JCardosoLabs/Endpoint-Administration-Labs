
# ==========================================
# Windows Endpoint Assessment
# Project: Endpoint Administration
# ==========================================

$ReportFolder = "$env:USERPROFILE\EndpointAssessment"

New-Item -Path $ReportFolder -ItemType Directory -Force | Out-Null

Write-Host "Starting Endpoint Assessment..." -ForegroundColor Cyan

# 1. Computer Information
Get-CimInstance Win32_ComputerSystem |
Select-Object Name, Manufacturer, Model, TotalPhysicalMemory |
Export-Csv "$ReportFolder\ComputerInfo.csv" -NoTypeInformation

# 2. Operating System
Get-CimInstance Win32_OperatingSystem |
Select-Object Caption, Version, OSArchitecture, LastBootUpTime |
Export-Csv "$ReportFolder\OperatingSystem.csv" -NoTypeInformation

# 3. Disk Information
Get-Volume |
Where-Object DriveLetter |
Select-Object DriveLetter, FileSystem, Size, SizeRemaining |
Export-Csv "$ReportFolder\DiskInventory.csv" -NoTypeInformation

# 4. Installed Software
$Paths = @(
    "HKLM:\Software\Microsoft\Windows\CurrentVersion\Uninstall\*",
    "HKLM:\Software\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall\*"
)

Get-ItemProperty $Paths |
Where-Object DisplayName |
Select-Object DisplayName, DisplayVersion, Publisher |
Export-Csv "$ReportFolder\SoftwareInventory.csv" -NoTypeInformation

# 5. Windows Updates
Get-HotFix |
Select-Object HotFixID, Description, InstalledOn |
Export-Csv "$ReportFolder\WindowsUpdates.csv" -NoTypeInformation

# 6. Network Adapters
Get-NetAdapter |
Select-Object Name, InterfaceDescription, Status, LinkSpeed |
Export-Csv "$ReportFolder\NetworkAdapters.csv" -NoTypeInformation

# 7. IP Configuration
Get-NetIPConfiguration |
Select-Object InterfaceAlias, IPv4Address, IPv4DefaultGateway, DNSServer |
Export-Csv "$ReportFolder\IPConfiguration.csv" -NoTypeInformation

Write-Host "Endpoint Assessment Complete!" -ForegroundColor Green
Write-Host "Reports saved to: $ReportFolder" -ForegroundColor Yellow
