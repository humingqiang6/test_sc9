# PowerShell脚本：获取当前用户信息并显示

# 获取当前用户信息
Write-Host "当前用户信息：" -ForegroundColor Green
Write-Host "用户名: $env:USERNAME"
Write-Host "用户域: $env:USERDOMAIN"
Write-Host "用户主目录: $env:USERPROFILE"
Write-Host "计算机名: $env:COMPUTERNAME"
Write-Host "用户SID: $((New-Object System.Security.Principal.WindowsIdentity([System.Security.Principal.WindowsIdentity]::GetCurrent().Name)).User.Value)"

# 获取当前用户对象
$currentPrincipal = New-Object Security.Principal.WindowsPrincipal([Security.Principal.WindowsIdentity]::GetCurrent())

Write-Host "是否为管理员: $($currentPrincipal.IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator))"