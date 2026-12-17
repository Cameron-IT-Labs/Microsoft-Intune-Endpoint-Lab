# Phase 4 – Application Deployment

## 1. Overview

The objective of Phase 4 was to configure and deploy Windows applications through Microsoft Intune using Win32 application deployment. This phase demonstrates application packaging, silent installation, detection rules, application assignments, and deployment verification.

Three application deployment exercises were completed:

- 7-Zip using a Windows Installer (MSI) package.
- Google Chrome using an executable (EXE) installer.
- 7-Zip using PSAppDeployToolkit (PSADT) v4.

All deployments were tested on the Windows 11 virtual machine `INTUNE-CLIENT01`.

## 2. 7-Zip MSI Deployment

### Application Information

| Setting | Configuration |
|---|---|
| Application Name | 7-Zip |
| Publisher | Igor Pavlov |
| Version | 26.06 |
| Installer Type | MSI |
| Install Behavior | System |
| Assignment | `GRP-Windows-Devices` |

### Packaging

The 7-Zip MSI installer was packaged using Microsoft's Win32 Content Prep Tool (`IntuneWinAppUtil.exe`) to generate an `.intunewin` application package.

### Installation Command

```powershell
msiexec /i "7z2606-x64.msi" /qn /norestart
```

### Uninstall Command

```powershell
msiexec /x "{23170F69-40C1-2702-2606-000001000000}" /qn /norestart
```

### Detection Rule

The application was configured with an MSI detection rule using the 7-Zip product code:

`{23170F69-40C1-2702-2606-000001000000}`

Version checking was disabled.

### Deployment Verification

Microsoft Intune reported the application as successfully installed on `INTUNE-CLIENT01`.

---

## 3. Google Chrome EXE Deployment

### Application Information

| Setting | Configuration |
|---|---|
| Application Name | Google Chrome |
| Installer Type | EXE |
| Installer Filename | `ChromeSetup.exe` |
| Install Behavior | System |
| Assignment | `GRP-Windows-Devices` |

### Packaging

The Chrome installer was packaged using Microsoft's Win32 Content Prep Tool to generate an `.intunewin` package.

### Installation Command

```powershell
ChromeSetup.exe /silent /install
```

### Uninstall Configuration

A PowerShell uninstall script was configured to locate the Chrome installer executable and perform a silent system-level uninstall.

```powershell
$Setup = Get-ChildItem "$env:ProgramFiles\Google\Chrome\Application\*\Installer\setup.exe" -ErrorAction SilentlyContinue | Select-Object -First 1

if ($Setup) {
    $Process = Start-Process $Setup.FullName -ArgumentList "--uninstall --system-level --force-uninstall" -Wait -PassThru

    if ($Process.ExitCode -eq 0) {
        exit 0
    }
    else {
        exit $Process.ExitCode
    }
}

Write-Output "Chrome is not installed."
exit 0
```

### Detection Rule

A file-based detection rule was configured to verify the existence of:

`C:\Program Files\Google\Chrome\Application\chrome.exe`

### Deployment Verification

Microsoft Intune reported Google Chrome as successfully installed on `INTUNE-CLIENT01`.

---

## 4. 7-Zip Deployment Using PSAppDeployToolkit v4

### Objective

PSAppDeployToolkit (PSADT) was introduced to demonstrate a more flexible application deployment approach using a PowerShell-based deployment framework.

The existing 7-Zip MSI installer was wrapped in a PSADT v4 deployment package.

### Package Structure

The application source directory contained the PSADT deployment files and the 7-Zip installer.

```text
7-Zip-PSADT/
└── Source/
    ├── Invoke-AppDeployToolkit.exe
    ├── Invoke-AppDeployToolkit.ps1
    ├── PSAppDeployToolkit/
    └── Files/
        └── 7z2606-x64.msi
```

### PSADT Configuration

Application metadata was configured in `Invoke-AppDeployToolkit.ps1`:

| Property | Value |
|---|---|
| AppVendor | 7-Zip |
| AppName | 7-Zip |
| AppVersion | 26.06 |
| AppArch | x64 |
| AppLang | EN |
| AppRevision | 01 |

### Installation Action

```powershell
Start-ADTMsiProcess -Action 'Install' -FilePath '7z2606-x64.msi'
```

### Uninstallation Action

```powershell
Start-ADTMsiProcess -Action 'Uninstall' -ProductCode '{23170F69-40C1-2702-2606-000001000000}'
```

### Intune Configuration

| Setting | Configuration |
|---|---|
| Application Name | 7-Zip (PSADT) |
| Installer Type | Win32 |
| Install Behavior | System |
| Install Command | `Invoke-AppDeployToolkit.exe -DeploymentType Install -DeployMode NonInteractive` |
| Uninstall Command | `Invoke-AppDeployToolkit.exe -DeploymentType Uninstall -DeployMode NonInteractive` |
| Detection Method | MSI Product Code |
| Assignment | `GRP-Windows-Devices` |

The original 7-Zip application's Required assignment was temporarily removed to avoid competing deployments during PSADT testing.

### Deployment Verification

The PSADT installation was first tested locally inside `INTUNE-CLIENT01`. The deployment completed without errors, and the PSADT log indicated successful execution.

The packaged application was subsequently deployed through Microsoft Intune.

Intune reported the PSADT application as successfully installed on `INTUNE-CLIENT01`.

Local PowerShell verification confirmed the installed 7-Zip application and version.

---

## 5. Deployment Results

| Application | Deployment Method | Result |
|---|---|---|
| 7-Zip 26.06 | MSI Win32 | Successful |
| Google Chrome | EXE Win32 | Successful |
| 7-Zip 26.06 | PSADT v4 Win32 | Successful |

All three deployment exercises were successfully completed and verified through Microsoft Intune.

## 6. Skills Demonstrated

- Microsoft Intune Win32 application deployment
- Application packaging using the Win32 Content Prep Tool
- MSI and EXE application deployment
- Silent installation and uninstallation
- MSI product code detection
- File-based application detection
- Application assignment using Entra ID security groups
- PSAppDeployToolkit v4 configuration and deployment
- PowerShell application deployment
- Application installation verification and log troubleshooting



## 7. Phase 4 Completion Checklist

- [x] Package 7-Zip MSI using the Win32 Content Prep Tool.
- [x] Create and configure the 7-Zip Win32 application.
- [x] Configure MSI detection rules.
- [x] Deploy and verify 7-Zip through Intune.
- [x] Package Google Chrome EXE using the Win32 Content Prep Tool.
- [x] Create and configure the Chrome Win32 application.
- [x] Configure file-based detection rules.
- [x] Deploy and verify Google Chrome through Intune.
- [x] Configure PSAppDeployToolkit v4 for 7-Zip.
- [x] Test the PSADT deployment locally.
- [x] Package and deploy the PSADT application through Intune.
- [x] Verify PSADT deployment success.

## 8. Outcome
Successfully implemented and tested three application deployment scenarios using Microsoft Intune: a traditional MSI deployment, an EXE deployment, and a PSAppDeployToolkit (PSADT) v4 deployment.

All three applications were successfully deployed to the Windows 11 virtual machine INTUNE-CLIENT01 and verified through Intune deployment reporting and local PowerShell checks.

This phase provided hands-on experience with enterprise application packaging, silent installations, detection methods, deployment assignments, PowerShell-based application management, and troubleshooting installation logs.


## 9. Evidence
Screenshots documenting application configuration, packaging, detection rules, assignments, deployment status, and local verification are stored in `Screenshots/Phase-4`.
