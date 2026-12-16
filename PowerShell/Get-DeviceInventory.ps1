# Collects Windows device hardware and operating system information.

$ComputerSystem = Get-CimInstance Win32_ComputerSystem
$OperatingSystem = Get-CimInstance Win32_OperatingSystem
$Processor = Get-CimInstance Win32_Processor | Select-Object -First 1
$BIOS = Get-CimInstance Win32_BIOS

$Inventory = [PSCustomObject]@{
    ComputerName = $env:COMPUTERNAME
    Manufacturer = $ComputerSystem.Manufacturer
    Model = $ComputerSystem.Model
    SerialNumber = $BIOS.SerialNumber
    OperatingSystem = $OperatingSystem.Caption
    OSVersion = $OperatingSystem.Version
    OSBuild = $OperatingSystem.BuildNumber
    Processor = $Processor.Name
    InstalledRAM_GB = [math]::Round($ComputerSystem.TotalPhysicalMemory / 1GB, 2)
    LastBootTime = $OperatingSystem.LastBootUpTime
    Domain = $ComputerSystem.Domain
    PartOfDomain = $ComputerSystem.PartOfDomain
}

# Display inventory information
$Inventory | Format-List

# Export inventory to CSV
$OutputPath = "C:\Intune-Lab\DeviceInventory.csv"

$Inventory | Export-Csv -Path $OutputPath -NoTypeInformation

Write-Host "Device inventory exported to: $OutputPath" -ForegroundColor Green
