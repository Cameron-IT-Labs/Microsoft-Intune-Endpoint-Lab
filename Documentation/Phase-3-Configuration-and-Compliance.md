# Phase 3 – Windows Configuration and Compliance

## 1. Overview

Phase 3 focused on configuring Windows endpoint security settings and implementing device compliance policies using Microsoft Intune.

The objective was to establish a security baseline for the Windows 11 endpoint, enforce security requirements, and verify that the device successfully meets the organization's compliance standards.

The implementation included:
- Creating and assigning a Windows Defender Firewall configuration profile.
- Enabling and verifying Windows Defender Firewall.
- Configuring Microsoft Intune device compliance requirements.
- Enabling and verifying BitLocker drive encryption protection.
- Verifying Microsoft Defender Antivirus, TPM, and Secure Boot.
- Confirming overall and individual device compliance in Intune.

## 2. Lab Environment

| Component | Configuration |
|---|---|
| Microsoft Entra ID Tenant | CamTechLabs |
| Endpoint Device | INTUNE-CLIENT01 |
| Operating System | Windows 11 Enterprise Evaluation |
| Device Management | Microsoft Intune |
| Device Group | GRP-Windows-Devices |
| Configuration Profile | CFG-WIN-Defender-Firewall |
| Compliance Policy | COMP-WIN-Endpoint-Security |

### Target Device Group:

Created an assigned Microsoft Entra security group:

**GRP-Windows-Devices**

The group was configured to contain the Windows endpoint device `INTUNE-CLIENT01`.

This group was used to target both the firewall configuration profile and the device compliance policy.

## 3. Windows Defender Firewall Configuration

### Configuration Profile:

Created a Windows configuration profile using the Intune Settings Catalog.

| Setting | Configuration |
|---|---|
| Profile Name | CFG-WIN-Defender-Firewall |
| Platform | Windows 10 and later |
| Profile Type | Settings Catalog |
| Assignment | GRP-Windows-Devices |

### Configured Settings:

Enabled all three Microsoft Defender Firewall profiles:

- Domain Profile: Enabled
- Private Profile: Enabled
- Public Profile: Enabled

The configuration profile was assigned to `GRP-Windows-Devices`.

### Deployment Verification:

After assigning the profile, the Windows endpoint was manually synchronized with Microsoft Intune.

The deployment status eventually reported **Succeeded**.

Local firewall configuration was verified using PowerShell:

```powershell
Get-NetFirewallProfile |
    Select-Object Name, Enabled
```

All three firewall profiles reported `Enabled: True`.

This confirmed that the firewall configuration was successfully applied to the endpoint.

## 4. Device Compliance Policy

### Compliance Policy Configuration:

Created a Windows device compliance policy in Microsoft Intune.

| Setting | Configuration |
|---|---|
| Policy Name | COMP-WIN-Endpoint-Security |
| Platform | Windows 10 and later |
| Assignment | GRP-Windows-Devices |
| Target Device | INTUNE-CLIENT01 |

### Configured Compliance Requirements:

The following security requirements were configured in the compliance policy.

**Device Health**
- Require BitLocker: Require
- Require Secure Boot: Require

**System Security**
- Firewall: Require
- Antivirus: Require
- Antispyware: Require
- TPM: Require

**Microsoft Defender**
- Microsoft Defender Antimalware: Require
- Real-time Protection: Require

Other optional settings were left as Not configured.

### Compliance Verification:

After saving the compliance policy, the Windows endpoint was synchronized with Microsoft Intune.

The device was evaluated against the configured security requirements.

The overall device compliance status reported:

**Compliant**

The individual setting status report also confirmed that all configured compliance requirements were reporting Compliant.

## 5. BitLocker Drive Encryption

BitLocker was enabled on the Windows 11 endpoint to provide operating system drive encryption.

### Initial Verification and Troubleshooting

During the initial compliance verification, BitLocker reported an unexpected protection status.

PowerShell initially returned:

- Volume Status: Fully Encrypted
- Protection Status: Off
- Encryption Percentage: 100%

Further investigation using `manage-bde` showed that no key protectors were present.

Although Intune initially reported the device as Compliant, local verification showed that BitLocker protection was not enabled.

BitLocker protection was subsequently enabled and verified locally.

### Final Verification

Executed the following PowerShell command:

```powershell
Get-BitLockerVolume |
    Select-Object MountPoint, VolumeStatus, ProtectionStatus
```

Final verification confirmed:

- Protection Status: On
- Intune Compliance Status: Compliant



## 6. PowerShell Security Verification

PowerShell was used to validate the security configuration of the Windows endpoint independently of the Intune portal.

### Windows Defender Firewall

```powershell
Get-NetFirewallProfile |
    Select-Object Name, Enabled
```

Expected result: Domain, Private, and Public firewall profiles enabled.

### Microsoft Defender Antivirus

```powershell
Get-MpComputerStatus |
    Select-Object AntivirusEnabled,
                  AntispywareEnabled,
                  RealTimeProtectionEnabled,
                  AntivirusSignatureLastUpdated
```

Verification confirmed that Microsoft Defender protections were enabled.

### TPM Status

```powershell
Get-Tpm |
    Select-Object TpmPresent, TpmReady
```

Verification confirmed that the TPM was present and ready.

### Secure Boot Status

```powershell
Confirm-SecureBootUEFI
```

Verification returned `True`, confirming Secure Boot was enabled.

### BitLocker Protection Status

```powershell
Get-BitLockerVolume |
    Select-Object MountPoint, VolumeStatus, ProtectionStatus
```

Verification confirmed that BitLocker protection was On.

## 7. Intune Compliance Results

After the configuration profile and compliance policy were deployed, the device was synchronized and evaluated in Microsoft Intune.

### Final Results

| Security Requirement | Result |
|---|---|
| Windows Defender Firewall | Compliant |
| Microsoft Defender Antivirus | Compliant |
| Antispyware | Compliant |
| Real-time Protection | Compliant |
| TPM | Compliant |
| Secure Boot | Compliant |
| BitLocker | Compliant |
| Overall Device Compliance | Compliant |

The individual compliance setting report confirmed that all configured requirements were compliant.

This demonstrated successful integration between Microsoft Intune, Microsoft Entra ID, and the Windows 11 endpoint.

## 8. Challenges 

**Issue:** During initial compliance verification, BitLocker reported that the operating system volume was fully encrypted, but its protection status was Off.

**Troubleshooting:**
1. Executed `Get-BitLockerVolume` to inspect the encryption and protection status.
2. Identified that the volume was fully encrypted but protection was not enabled.
3. Used `manage-bde` to investigate the volume's key protector configuration.
4. Confirmed that no key protectors were present.

**Resolution:** Enabled BitLocker protection and verified that the final protection status reported On. The device subsequently reported Compliant in Microsoft Intune.

## 8. Phase 3 Completion Checklist

- [x] Create GRP-Windows-Devices security group.
- [x] Add INTUNE-CLIENT01 to the device group.
- [x] Create Windows Defender Firewall configuration profile.
- [x] Assign firewall configuration profile to GRP-Windows-Devices.
- [x] Verify successful firewall profile deployment.
- [x] Verify firewall settings locally using PowerShell.
- [x] Create COMP-WIN-Endpoint-Security compliance policy.
- [x] Configure BitLocker compliance requirement.
- [x] Enable and verify BitLocker protection.
- [x] Configure expanded compliance requirements.
- [x] Verify Microsoft Defender protections.
- [x] Verify TPM readiness.
- [x] Verify Secure Boot status.
- [x] Confirm overall device compliance.
- [x] Confirm individual compliance setting results.

## 9. Outcome

Successfully implemented and verified Windows endpoint security configuration and compliance using Microsoft Intune.

The Windows 11 endpoint `INTUNE-CLIENT01` was configured with Microsoft Defender Firewall protections, BitLocker drive encryption, and expanded device compliance requirements.

PowerShell was used to independently verify local security settings, while Microsoft Intune provided deployment and compliance reporting.

The endpoint successfully achieved an overall **Compliant** status, with all configured individual compliance settings reporting Compliant.

This phase provided hands-on experience with Microsoft Intune configuration profiles, endpoint security, BitLocker, PowerShell verification, and device compliance management.

## 10. Evidence

Screenshots documenting the Windows Defender Firewall configuration, Intune compliance policy settings, BitLocker protection status, PowerShell security verification, and overall device compliance results are stored in the `Screenshots/Phase-3` directory.
