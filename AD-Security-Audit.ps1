<CodeBlock language="powershell" editable>
Import-Module ActiveDirectory

Write-Host "`n--- Domain Information ---"
Get-ADDomain |
    Select-Object DNSRoot, DomainMode

Write-Host "`n--- Domain Controllers ---"
Get-ADDomainController -Filter * |
    Select-Object HostName, IPv4Address

Write-Host "`n--- Domain Administrators ---"
$AdminSID = "$((Get-ADDomain).DomainSID.Value)-512"

Get-ADGroupMember -Identity $AdminSID -Recursive |
    Select-Object Name, SamAccountName

Write-Host "`n--- Disabled Accounts ---"
Get-ADUser -Filter {Enabled -eq $false} |
    Select-Object Name, SamAccountName

Write-Host "`n--- Password Never Expires ---"
Get-ADUser -Filter  |
Select-Object Name, SamAccountName

Write-Host "`n--- Locked Accounts ---"
Search-ADAccount -LockedOut -UsersOnly |
    Select-Object Name, SamAccountName

Write-Host "`n--- Domain Password Policy ---"
Get-ADDefaultDomainPasswordPolicy |
    Select-Object MinPasswordLength,
                  ComplexityEnabled,
                  LockoutThreshold,
                  MaxPasswordAge

Write-Host "`n--- Security Audit Completed ---"
</CodeBlock>
