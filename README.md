# Microsoft Intune Endpoint Management Lab

## Project Overview

This project is a hands-on Microsoft Intune and Windows endpoint management homelab designed to simulate the administration of corporate Windows devices in a small business environment.

The goal is to gain practical experience with Microsoft Intune, Microsoft Entra ID, Windows 11, endpoint security, application deployment, and PowerShell automation.

This lab will be used to practice real-world endpoint administration tasks and document the configuration, implementation process, and troubleshooting steps.

## Lab Environment

| Component | Configuration |
|---|---|
| Organization | CamTechLabs |
| Identity Provider | Microsoft Entra ID |
| Endpoint Management | Microsoft Intune |
| Client Operating System | Windows 11 Enterprise (planned) |
| Virtualization | Oracle VirtualBox |
| Scripting | PowerShell |
| Application Deployment | Microsoft Intune Win32 Apps / PSADT |
| Documentation | GitHub |

*Tenant identifiers, account details, and credentials are intentionally excluded from public documentation.*

## Project Objectives

- Configure a Microsoft Intune lab tenant.
- Create administrative and standard test accounts.
- Configure security groups and license assignments.
- Enroll a Windows 11 virtual machine into Microsoft Intune.
- Create and deploy Windows configuration profiles.
- Configure device compliance policies.
- Deploy applications using Win32 application packages.
- Configure Windows Update policies.
- Implement endpoint security policies.
- Develop PowerShell scripts for endpoint administration.
- Document configuration and troubleshooting procedures.

## Project Progress

### Phase 1 – Environment Setup

- [X] Create Microsoft 365 / Intune trial tenant
- [X] Create dedicated Intune administrator account
- [X] Create standard test user account
- [X] Create IT administrator security group
- [X] Create Intune user security group
- [X] Configure user licensing
- [X] Create Windows 11 virtual machine
- [X] Prepare the environment for Intune enrollment

### Phase 2 – Device Enrollment

- [ ] Configure automatic MDM enrollment
- [ ] Join Windows device to Microsoft Entra ID
- [ ] Enroll device into Microsoft Intune
- [ ] Verify device enrollment and management status

### Phase 3 – Configuration and Compliance

- [ ] Create Windows configuration profiles
- [ ] Configure device compliance policies
- [ ] Test policy deployment
- [ ] Troubleshoot policy conflicts and failures

### Phase 4 – Application Deployment

- [ ] Package applications as Win32 apps
- [ ] Deploy applications through Intune
- [ ] Configure detection and requirement rules
- [ ] Test application installation and reporting

### Phase 5 – Endpoint Security and Automation

- [ ] Configure endpoint security policies
- [ ] Configure Microsoft Defender settings
- [ ] Configure BitLocker policies
- [ ] Develop PowerShell endpoint inventory scripts
- [ ] Document troubleshooting procedures

## Documentation

Detailed implementation notes, configurations, and screenshots will be maintained in the `Documentation` and `Screenshots` folders.

## Technologies Used

- Microsoft Intune
- Microsoft Entra ID
- Windows 11 Enterprise
- PowerShell
- Oracle VirtualBox
- PSADT
- GitHub

## Disclaimer

This is a personal learning and demonstration environment. It is not connected to or configured using any employer production environment. No real employee data, credentials, or confidential information are included.
