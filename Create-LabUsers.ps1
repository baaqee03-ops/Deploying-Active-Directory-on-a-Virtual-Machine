<CodeBlock language="powershell" editable>
Import-Module ActiveDirectory

$DomainDN = (Get-ADDomain).DistinguishedName
$DomainName = (Get-ADDomain).DNSRoot

$Departments = @("IT", "HR", "Finance", "Security")

foreach ($Department in $Departments) {

    $OUPath = "OU=$Department,$DomainDN"

if (-not (Get-ADOrganizationalUnit `
        -Identity $OUPath `
        -ErrorAction SilentlyContinue)) {

New-ADOrganizationalUnit `
            -Name $Department `
            -Path $DomainDN
    }
}

$Username = "SecurityAnalyst"

if (-not (Get-ADUser -Filter "SamAccountName -eq '$Username'")) {

$Password = Read-Host `
        "Enter test user password" -AsSecureString

New-ADUser `
        -Name "Security Analyst" `
        -SamAccountName $Username `
        -UserPrincipalName "$Username@$DomainName" `
        -Path "OU=Security,$DomainDN" `
        -AccountPassword $Password `
        -Enabled $true `
        -ChangePasswordAtLogon $true
}

Write-Host "Lab user configuration completed."
</CodeBlock>
