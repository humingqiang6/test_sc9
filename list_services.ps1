# Generar nombre aleatorio para el archivo
$randomName = -join ((65..90) + (97..122) | Get-Random -Count 8 | ForEach-Object {[char]$_})

# Listar servicios en ejecución y guardarlos en el archivo
Get-Service | Where-Object {$_.Status -eq 'Running'} | Out-File -FilePath "$randomName.txt"

Write-Host "Servicios en ejecución guardados en: $randomName.txt"
