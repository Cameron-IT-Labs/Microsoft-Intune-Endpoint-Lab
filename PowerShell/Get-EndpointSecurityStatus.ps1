# Collects Windows endpoint security configuration and status.

# Microsoft Defender
$Defender = Get-MpComputerStatus

# Windows Firewall
$Firewall = Get-NetFirewallProfile

# BitLocker
$BitLocker = Get-BitLockerVolume -MountPoint "C:"

# TPM
$TPM = Get-Tpm

# Secure Boot
try {
    $SecureBoot = Confirm-SecureBootUEFI -ErrorAction Stop
}
catch {
    $SecureBoot = "Unable to verify"
}

# Build security report
$SecurityReport = [PSCustomObject]@{
    ComputerName = $env:COMPUTERNAME
    AntivirusEnabled = $Defender.AntivirusEnabled
    RealTimeProtection = $Defender.RealTimeProtectionEnabled
    BehaviorMonitoring = $Defender.BehaviorMonitorEnabled
    AntispywareEnabled = $Defender.AntispywareEnabled
    FirewallDomain = ($Firewall | Where-Object Name -eq "Domain").Enabled
    FirewallPrivate = ($Firewall | Where-Object Name -eq "Private").Enabled
    FirewallPublic = ($Firewall | Where-Object Name -eq "Public").Enabled
    BitLockerVolumeStatus = $BitLocker.VolumeStatus
    BitLockerProtection = $BitLocker.ProtectionStatus
    TPMReady = $TPM.TpmReady
    SecureBootEnabled = $SecureBoot
}

# Display security report
$SecurityReport | Format-List

# Export report
$OutputPath = "C:\Intune-Lab\EndpointSecurityStatus.csv"

$SecurityReport | Export-Csv -Path $OutputPath -NoTypeInformation

Write-Host "Security report exported to: $OutputPath" -ForegroundColor Green
