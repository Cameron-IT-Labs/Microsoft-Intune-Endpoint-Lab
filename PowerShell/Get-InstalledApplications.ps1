# Collects installed application information from Windows registry.

$RegistryPaths = @(
    "HKLM:\Software\Microsoft\Windows\CurrentVersion\Uninstall\*",
    "HKLM:\Software\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall\*"
)

$Applications = foreach ($Path in $RegistryPaths) {
    Get-ItemProperty -Path $Path -ErrorAction SilentlyContinue |
        Where-Object {
            $_.DisplayName -and
            $_.DisplayName.Trim() -ne ""
        } |
        Select-Object @{
            Name = "ComputerName"
            Expression = { $env:COMPUTERNAME }
        }, @{
            Name = "Application"
            Expression = { $_.DisplayName }
        }, @{
            Name = "Version"
            Expression = { $_.DisplayVersion }
        }, @{
            Name = "Publisher"
            Expression = { $_.Publisher }
        }, @{
            Name = "InstallDate"
            Expression = { $_.InstallDate }
        }
}

# Remove duplicate entries
$Applications = $Applications |
Sort-Object Application, Version -Unique

# Display installed applications
$Applications | Format-Table -AutoSize

# Export results to CSV
$OutputPath = "C:\Intune-Lab\InstalledApplications.csv"

$Applications | Export-Csv -Path $OutputPath -NoTypeInformation

Write-Host "Application inventory exported to: $OutputPath" -ForegroundColor Green
Write-Host "Applications found: $($Applications.Count)"
