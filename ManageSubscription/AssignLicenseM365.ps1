
$userUPN = "usuario.noexiste@dominio.com"
$planName = "FLOW_FREE"

Connect-MgGraph -Scopes "User.ReadWrite.All", "Directory.ReadWrite.All"

try {
    $sku = Get-MgSubscribedSku -All | Where-Object { $_.SkuPartNumber -eq $planName }

    if ($null -eq $sku) {
        Write-Error "No se encontró el plan de licencia con el nombre '$planName'."
        return
    }

    Write-Host "SkuID encontrado para $planName: $($sku.SkuId)" -ForegroundColor Cyan

    $addLicenses = @(
        @{
            SkuId = $sku.SkuId
        }
    )

    $removeLicenses = @()

    Set-MgUserLicense -UserId $userUPN -AddLicenses $addLicenses -RemoveLicenses $removeLicenses -ErrorAction Stop

    Write-Host "Licencia '$planName' asignada correctamente a $userUPN" -ForegroundColor Green

} catch {
    Write-Error "Error al asignar la licencia: $($_.Exception.Message)"
}