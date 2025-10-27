# 获取当前用户信息
Write-Host "当前用户信息：" -ForegroundColor Green
Write-Host "用户名: $env:USERNAME"
Write-Host "用户域: $env:USERDOMAIN"
Write-Host "用户主目录: $env:USERPROFILE"
Write-Host "计算机名: $env:COMPUTERNAME"

# 获取当前用户SID
try {
    $currentUser = [System.Security.Principal.WindowsIdentity]::GetCurrent()
    Write-Host "用户SID: $($currentUser.User.Value)"
} catch {
    Write-Host "无法获取用户SID: $($_.Exception.Message)"
}

# 检查是否为管理员
$currentPrincipal = New-Object Security.Principal.WindowsPrincipal([Security.Principal.WindowsIdentity]::GetCurrent())
Write-Host "是否为管理员: $($currentPrincipal.IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator))"

# 获取当前用户详细信息
Write-Host "`n详细用户信息：" -ForegroundColor Green
try {
    $currentUserDetails = Get-WmiObject -Class Win32_UserAccount | Where-Object {$_.Name -eq $env:USERNAME -and $_.Domain -eq $env:USERDOMAIN}
    if ($currentUserDetails) {
        Write-Host "全名: $($currentUserDetails.FullName)"
        Write-Host "描述: $($currentUserDetails.Description)"
        Write-Host "状态: $($currentUserDetails.Status)"
    }
} catch {
    Write-Host "无法获取详细用户信息: $($_.Exception.Message)"
}
