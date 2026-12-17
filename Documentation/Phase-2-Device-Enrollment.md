# Phase 2 – Windows Device Enrollment

## 1. Overview

The purpose of Phase 2 was to join a Windows 11 endpoint to Microsoft Entra ID and enroll the device into Microsoft Intune for centralized endpoint management.

## 2. Device Information

| Property | Configuration |
|---|---|
| Device Name | INTUNE-CLIENT01 |
| Operating System | Windows 11 Enterprise |
| Identity Provider | Microsoft Entra ID |
| Device Management | Microsoft Intune |
| Enrollment Method | Automatic MDM Enrollment |
| Join Type | Microsoft Entra Joined |

## 3. Automatic MDM Enrollment

Configured automatic MDM enrollment through the Microsoft Intune admin center.

**Configuration:**
- MDM user scope: Some
- Target group: GRP-Intune-Users
- WIP user scope: None
- MDM enrollment: Enabled for targeted users

## 4. Microsoft Entra ID Join

The Windows 11 virtual machine was joined to the CamTechLabs Microsoft Entra ID tenant using a standard test user account.

**Verification:**

Executed the following command in PowerShell:

```powershell
dsregcmd /status
```

Expected device state:

```text
AzureAdJoined : YES
DomainJoined  : NO
```

## 5. Microsoft Intune Enrollment

After joining Microsoft Entra ID, the Windows device automatically enrolled into Microsoft Intune.

**Verification:**
- Device appeared in Intune under All devices.
- Device name: INTUNE-CLIENT01
- Management platform: Microsoft Intune
- Device successfully reported as managed.

## 6. Device Synchronization

Performed a manual synchronization from Windows Settings under:

Settings → Accounts → Access work or school → Connected account → Info → Sync


## 7. Device Enrollment Verification

After joining the Windows 11 virtual machine to Microsoft Entra ID, I confirmed that the device was also successfully enrolled in Microsoft Intune.

1. Executed `dsregcmd /status` in PowerShell to inspect the device join state.
2. Verified that `AzureAdJoined` reported `YES`.
3. Checked the Microsoft Intune admin center under Devices to confirm the device appeared.
4. Reviewed the device management information to verify that Microsoft Intune was managing the endpoint.

Confirmed that the virtual machine was Microsoft Entra joined and successfully enrolled in Microsoft Intune.

## 8. Phase 2 Completion Checklist

The following checklist summarizes the tasks completed during the device enrollment phase.

- [x] Configure automatic MDM enrollment in Microsoft Intune.
- [x] Configure the MDM user scope for the designated Intune user group.
- [x] Join `INTUNE-CLIENT01` to Microsoft Entra ID.
- [x] Verify the device join status using `dsregcmd /status`.
- [x] Confirm that `INTUNE-CLIENT01` appears in the Microsoft Intune admin center.
- [x] Verify that Microsoft Intune is managing the enrolled device.
- [X] Perform a manual device synchronization.

## 9. Outcome

Successfully joined a Windows 11 Enterprise Evaluation virtual machine to Microsoft Entra ID and enrolled it into Microsoft Intune.

The endpoint is now available for centralized management and future configuration, compliance, application deployment, and endpoint security testing.

## 10. Evidence

Screenshots documenting the Intune enrollment setup, device join status using PowerShell, and device management status in Intune are stored in the `Screenshots/Phase-2` directory.
