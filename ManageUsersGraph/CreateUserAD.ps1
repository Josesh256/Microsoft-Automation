# Conectamos con Microsoft Graph con los scopes necesarios
Connect-MgGraph -Scopes "User.ReadWrite.All", "Directory.ReadWrite.All", "Organization.Read.All"

$PasswordProfile = @{
    Password = "Password123!"
    ForceChangePasswordNextSignIn = $false
}

#Creamos el usuario
New-MgUser -DisplayName "Juan Perez" `
           -GivenName "Juan" `
           -Surname "Perez" `
           -UserPrincipalName "juan.perez@dominio.com" `
           -UsageLocation "ES" `
           -MailNickname "juan.perez" `
           -PasswordProfile $PasswordProfile `
           -AccountEnabled $true


$userUPN = "juan.perez@dominio.com"

#Guardamos la licencia 
$planName = "O365_BUSINESS_PREMIUM"

# hacemos get de la licencia
$Sku = Get-MgSubscribedSku -All | Where-Object -Property SkuPartNumber -Value $planName -EQ

if ($Sku) {
    # Asignamos la licencia
    Set-MgUserLicense -UserId $userUPN -AddLicenses @{SkuId = $Sku.SkuId} -RemoveLicenses @()
} else {
    Write-Warning "License Plan '$planName' not found."
}
