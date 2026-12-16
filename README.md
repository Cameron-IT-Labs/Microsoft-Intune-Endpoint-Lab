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
| Client Operating System | Windows 11 Enterprise |
| Virtualization | Oracle VirtualBox |
| Scripting | PowerShell |
| Application Deployment | Microsoft Intune Win32 Apps / PSADT |
| Documentation | GitHub |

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

### Phase 1 – Environment Setup | [View Documentation](Documentation/Phase-1-Environment-Setup.md) |

- [X] Create Microsoft 365 / Intune trial tenant
- [X] Create dedicated Intune administrator account
- [X] Create standard test user account
- [X] Create IT administrator security group
- [X] Create Intune user security group
- [X] Configure user licensing
- [X] Create Windows 11 virtual machine
- [X] Prepare the environment for Intune enrollment

### Phase 2 – Device Enrollment | [View Documentation](Documentation/Phase-2-Device-Enrollment.md) |

- [X] Configure automatic MDM enrollment
- [X] Join Windows device to Microsoft Entra ID
- [X] Enroll device into Microsoft Intune
- [X] Verify device enrollment and management status

### Phase 3 – Configuration and Compliance | [View Documentation](Documentation/Phase-3-Configuration-and-Compliance.md) |

- [X] Create Windows configuration profiles
- [X] Configure device compliance policies
- [X] Test policy deployment
- [X] Confirm successful detection and compliance

### Phase 4 – Application Deployment | [View Documentation](Documentation/Phase-4-Application-Deployment.md) |

- [X] Package applications as Win32 apps
- [X] Deploy applications through Intune
- [X] Configure detection and requirement rules
- [X] Test application installation and reporting

### Phase 5 – Endpoint Security and Automation | [View Documentation](Documentation/Phase-5-Endpoint-Security-and-Automation.md) |

- [X] Configure Microsoft Defender Antivirus Policy Settings
- [X] Deploy Attack Surface Reduction (ASR) rules in Audit mode
- [X] Develop PowerShell scripts for device inventory and application reporting
- [X] Automate endpoint security status collection and CSV reporting

## Project Results

Successfully completed an end-to-end Microsoft Intune and Microsoft Entra ID endpoint management lab.

Key accomplishments:

- Enrolled and managed a Windows 11 Enterprise endpoint through Microsoft Intune.
- Configured Windows Defender Firewall profiles and verified deployment.
- Implemented device compliance policies covering BitLocker, TPM, Secure Boot, Firewall, and Microsoft Defender.
- Packaged and deployed applications using MSI, EXE, and PSAppDeployToolkit (PSADT).
- Configured Microsoft Defender Antivirus security policies.
- Implemented four Attack Surface Reduction (ASR) rules in Audit mode.
- Developed PowerShell automation scripts for device inventory, installed application reporting, and endpoint security assessments.
- Generated CSV reports to demonstrate automated endpoint data collection and reporting.

## Technologies Used

- Microsoft Intune
- Microsoft Entra ID
- Windows 11 Enterprise
- PowerShell
- Oracle VirtualBox
- PSADT
