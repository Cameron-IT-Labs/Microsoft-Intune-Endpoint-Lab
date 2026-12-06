# Phase 1 – Environment Setup

## 1. Overview

The purpose of Phase 1 was to establish the foundation for a Microsoft Intune endpoint management lab.

A dedicated Microsoft 365 trial tenant was created to simulate a small business environment. Administrative accounts, standard user accounts, security groups, and licensing were prepared for future Windows device enrollment.

## 2. Environment Details

| Component | Configuration |
|---|---|
| Organization | CamTechLabs |
| Tenant Domain | Redacted in public documentation |
| Identity Provider | Microsoft Entra ID |
| Device Management | Microsoft Intune |
| Virtualization Platform | Oracle VirtualBox |
| Client Device | INTUNE-CLIENT01 |
| Operating System | Record the actual installed edition and version |

## 3. Administrative Account

A dedicated Intune administrator account was created to separate daily endpoint administration from the original Global Administrator account.

**Configuration:**
- Account type: Administrative user
- Assigned role: Intune Administrator
- Purpose: Manage devices, policies, and applications in Microsoft Intune
- Security: Multifactor authentication enabled where available

The original Global Administrator account was retained for tenant-level administration.

## 4. Standard Test User

A standard test user was created to simulate a typical employee using a company-managed Windows device.

**Configuration:**
- Account type: Standard user
- Usage location: United States
- Purpose: Windows device sign-in and Intune enrollment
- License: Record the actual assigned trial license

## 5. Security Groups

The following security groups were created to organize administrative users and devices targeted by Intune policies.

| Group | Purpose |
|---|---|
| GRP-IT-Admins | Identifies IT administrators |
| GRP-Intune-Users | Targets users for Intune management |

Both groups use assigned membership.

## 6. Licensing

The Microsoft Intune trial subscription was configured for the lab.

The test user requires an appropriate Intune license for enrollment and management.

**Licensing checks:**
- [ ] Set user Usage Location to United States
- [ ] Assign the appropriate Intune license
- [ ] Verify license assignment succeeded
- [ ] Verify required Entra ID licensing for automatic enrollment

## 7. Windows Virtual Machine

A Windows virtual machine is being prepared using Oracle VirtualBox.

**Planned configuration:**

| Setting | Value |
|---|---|
| VM Name | INTUNE-CLIENT01 |
| Operating System | Windows 11 Enterprise |
| Memory | 8 GB |
| Processors | 2 |
| Virtual Disk | 80 GB |
| Network | NAT |
| Firmware | EFI |
| TPM | 2.0 |

Record the actual installed Windows edition and version after installation.

## 8. Challenges and Troubleshooting

### License Assignment – Invalid Usage Location

**Issue:** Microsoft 365 admin center returned an error stating that the user had an invalid usage location when attempting to assign a license.

**Cause:** The user account did not have a valid Usage Location configured.

**Resolution:**
1. Opened Microsoft Entra admin center.
2. Navigated to Users and selected the test user.
3. Opened the user's Properties.
4. Set Usage Location to United States.
5. Retried the license assignment.

**Status:** Record whether the license assignment succeeded.

## 9. Phase 1 Completion Checklist

- [ ] Intune trial tenant accessible
- [ ] Dedicated Intune administrator created
- [ ] Standard test user created
- [ ] Security groups created
- [ ] Group memberships configured
- [ ] Test user Usage Location configured
- [ ] Test user license successfully assigned
- [ ] Windows virtual machine installed and verified

## 10. Outcome

Phase 1 establishes the identity, licensing, and virtual machine foundation needed for the next stage of the project.

The next phase will focus on joining the Windows client to Microsoft Entra ID and enrolling the device into Microsoft Intune.

## 11. Evidence

Screenshots documenting the tenant, accounts, security groups, licensing, and Windows virtual machine configuration will be stored in the `Screenshots` directory.

All screenshots must be reviewed and redacted before being published publicly.
