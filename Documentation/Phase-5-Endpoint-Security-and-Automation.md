# Phase 5 – Endpoint Security and Automation

## 1. Overview

Phase 5 focuses on strengthening Windows endpoint security through Microsoft Intune and Microsoft Defender, configuring Attack Surface Reduction (ASR) rules, and developing PowerShell automation scripts to collect endpoint information.

This phase demonstrates practical endpoint security management, policy deployment, PowerShell scripting, and security verification.


## 2. Microsoft Defender Antivirus

### Policy Configuration

Created a Microsoft Defender Antivirus policy in the Microsoft Intune admin center.

**Policy Details**

| Setting | Configuration |
|---|---|
| Policy Name | `SEC-WIN-Defender-Antivirus` |
| Platform | Windows 11 and Windows Server |
| Profile | Microsoft Defender Antivirus |
| Assignment | `GRP-Windows-Devices` |

### Configured Security Settings

The following Microsoft Defender Antivirus settings were configured:

- Archive Scanning: Allowed
- Behavior Monitoring: Allowed
- Cloud Protection: Allowed
- Email Scanning: Allowed
- Full Scan Removable Drive Scanning: Allowed
- On-Access Protection: Allowed
- Real-Time Monitoring: Allowed
- Script Scanning: Allowed
- Cloud Block Level: High
- Cloud Extended Timeout: 50 seconds
- Potentially Unwanted Application (PUA) Protection: Enabled
- Real-Time Scan Direction: Monitor all files
- Sample Submission Consent: Send safe samples automatically

These settings were selected to establish a layered endpoint protection baseline. Combining real-time scanning, behavior monitoring, cloud protection, script scanning, and potentially unwanted application protection helps defend against a variety of common endpoint threats.

For this lab, the configuration demonstrates how Microsoft Intune can centrally manage Microsoft Defender Antivirus settings across enrolled Windows devices.

### PowerShell Verification

Used PowerShell on `INTUNE-CLIENT01` to verify Microsoft Defender Antivirus configuration and protection status.

```powershell
Get-MpComputerStatus | Select-Object `
    AMServiceEnabled,
    AntivirusEnabled,
    AntispywareEnabled,
    RealTimeProtectionEnabled,
    BehaviorMonitorEnabled,
    IoavProtectionEnabled,
    NISEnabled
```

Additional Defender preferences were verified using:

```powershell
Get-MpPreference | Select-Object `
    PUAProtection,
    MAPSReporting,
    SubmitSamplesConsent,
    CloudBlockLevel,
    DisableRealtimeMonitoring
```

### Verification Results

The local PowerShell verification confirmed:

- Microsoft Defender Antivirus is enabled.
- Antispyware protection is enabled.
- Real-time protection is enabled.
- Behavior monitoring is enabled.
- Network Inspection System is enabled.
- Potentially Unwanted Application protection is enabled.
- Cloud protection settings are configured.

---

## 3. Attack Surface Reduction (ASR)

### Policy Configuration

Created an Attack Surface Reduction policy in Microsoft Intune to help reduce common endpoint attack techniques.

**Policy Details**

| Setting | Configuration |
|---|---|
| Policy Name | `SEC-WIN-Attack-Surface-Reduction` |
| Platform | Windows 10, Windows 11, and Windows Server |
| Profile | Attack Surface Reduction Rules |
| Assignment | `GRP-Windows-Devices` |

### Configured ASR Rules

The following four Attack Surface Reduction rules were configured in **Audit mode**:

1. Block all Office applications from creating child processes.
2. Block Office applications from creating executable content.
3. Block Win32 API calls from Office macros.
4. Block credential stealing from the Windows local security authority subsystem (LSASS).

Audit mode allows the rules to monitor and log activity without actively blocking the associated behavior.

### PowerShell Verification

Verified the configured ASR rules using:

```powershell
Get-MpPreference | Select-Object `
    AttackSurfaceReductionRules_Ids,
    AttackSurfaceReductionRules_Actions
```

### Verification Results

- Intune reported the ASR policy deployment as **Successful**.
- PowerShell returned four configured ASR rule identifiers.
- All four rules reported an action value of `2`, indicating Audit mode.

**ASR Action Values**

| Value | Action |
|---|---|
| 0 | Disabled |
| 1 | Block |
| 2 | Audit |
| 6 | Warn |

---

## 4. PowerShell Automation

Developed three PowerShell scripts to automate endpoint inventory collection and security reporting.

All scripts were created and executed on the Windows 11 virtual machine.

**Script Directory**

```text
C:\Intune-Lab\PowerShell
```

### 4a. Get-DeviceInventory.ps1

Collects hardware and operating system information from the local Windows device.

**Collected Information**

- Computer name
- Manufacturer
- Model
- BIOS serial number
- Windows edition
- Windows version and build
- Processor information
- Installed RAM
- Last boot time
- Domain information

**Output:** `DeviceInventory.csv`

### 4b. Get-InstalledApplications.ps1

Collects installed application information from the Windows registry.

**Collected Information**

- Application name
- Application version
- Publisher
- Installation date
- Computer name

The script checks both 64-bit and 32-bit application uninstall registry locations and removes duplicate entries.

**Output:** `InstalledApplications.csv`

### 4c. Get-EndpointSecurityStatus.ps1

Collects endpoint security configuration and protection status.

**Collected Information**

- Microsoft Defender status
- Windows Firewall status
- BitLocker status for the C: drive
- TPM status
- Secure Boot status

The script uses error handling for checks that may not be available in every environment.

**Output:** `EndpointSecurityStatus.csv`

### Script Verification

All three PowerShell scripts were executed successfully on `INTUNE-CLIENT01`.

Verification confirmed:

- Scripts executed without reported errors.
- CSV reports were generated successfully.
- Generated reports were reviewed to confirm the expected information was collected.


## 5. Phase 5 Complete Checklist

- [x] Created Microsoft Defender Antivirus policy in Intune.
- [x] Assigned Defender policy to GRP Windows Devices.
- [x] Verified Defender Antivirus protection settings using PowerShell.
- [x] Created Attack Surface Reduction policy in Intune.
- [x] Configured four ASR rules in Audit mode.
- [x] Confirmed successful ASR policy deployment.
- [x] Created Get-DeviceInventory.ps1.
- [x] Created Get-InstalledApplications.ps1.
- [x] Created Get-EndpointSecurityStatus.ps1.
- [x] Successfully executed all three PowerShell scripts and verified CSV generated.

## 6. Outcome

Successfully implemented Microsoft Defender Antivirus and Attack Surface Reduction policies through Microsoft Intune to strengthen Windows endpoint security. Verified policy configurations locally using PowerShell and confirmed successful ASR deployment.

Developed three PowerShell automation scripts to collect hardware inventory, installed application information, and endpoint security status. Each script executed successfully and generated a corresponding CSV report.

This phase demonstrates practical experience with Microsoft Intune endpoint security management, Microsoft Defender configuration, Attack Surface Reduction, PowerShell automation, and Windows endpoint administration.

## 7. Evidence

Screenshots documenting endpoint security policy configurations, deployment status, PowerShell verification, automation script execution, and generated CSV reports will be stored in the `Screenshots` directory. The three PowerShell automation scripts will be stored in the `PowerShell` directory.
