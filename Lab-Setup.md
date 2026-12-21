
# Active Directory Lab Setup

## Project Objective

Deploy a Windows Server Active Directory environment
to demonstrate identity management, authentication,
Group Policy, and enterprise security administration.

## Lab Requirements

- Windows Server 2022
- Windows 11 Pro
- VMware, VirtualBox or Hyper-V
- Isolated virtual network

## Network Configuration

- Domain Controller: DC01
- Domain: corp.example.test
- Server IP: 192.168.56.10
- Client IP: 192.168.56.20
- Subnet Mask: 255.255.255.0
- Client DNS: 192.168.56.10

## Deployment Procedure

1. Create the Windows Server virtual machine.
2. Install Windows Server 2022.
3. Rename the server to DC01.
4. Configure a static IP address.
5. Install Active Directory Domain Services.
6. Promote the server to a domain controller.
7. Configure and verify DNS.
8. Create organizational units.
9. Create domain user accounts.
10. Join a Windows 11 workstation to the domain.
11. Configure Group Policy.
12. Validate authentication and security settings.

## Security Objectives

- Centralized identity management
- Role-based access control
- Password policy enforcement
- Account lockout policy
- Authentication auditing
- Least privilege access
- Security configuration monitoring

## Validation

Document actual results and screenshots after
completing the lab.
