
# Active Directory Domain Services Installation
# Run as Administrator on a dedicated lab server

$ErrorActionPreference = "Stop"

Install-WindowsFeature `
    -Name AD-Domain-Services `
    -IncludeManagementTools

$DSRMPassword = Read-Host `
    "Enter DSRM password" -AsSecureString

Install-ADDSForest `
    -DomainName "corp.example.test" `
    -DomainNetbiosName "CORP" `
    -InstallDns `
    -SafeModeAdministratorPassword $DSRMPassword
