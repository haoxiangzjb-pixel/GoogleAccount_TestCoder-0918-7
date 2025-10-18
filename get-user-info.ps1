# PowerShell脚本：获取当前用户信息
$currentUser = [System.Security.Principal.WindowsIdentity]::GetCurrent()
$userPrincipal = New-Object System.Security.Principal.WindowsPrincipal($currentUser)

Write-Host "当前用户信息：" -ForegroundColor Green
Write-Host "用户名: $($currentUser.Name)"
Write-Host "用户类型: $($currentUser.User)"
Write-Host "是否为管理员: $($userPrincipal.IsInRole([System.Security.Principal.WindowsBuiltInRole]::Administrator))"

# 获取环境变量中的用户相关信息
Write-Host "`n环境变量中的用户信息：" -ForegroundColor Green
Write-Host "USERNAME: $env:USERNAME"
Write-Host "USERDOMAIN: $env:USERDOMAIN"
Write-Host "COMPUTERNAME: $env:COMPUTERNAME"

# 创建随机命名的.ps1文件
$randomFileName = "UserInfo_" + (Get-Random -Maximum 10000) + ".ps1"
$scriptContent = @"
# 保存的用户信息 - 生成时间: $(Get-Date)
`$userInfo = @{
    UserName = '$($currentUser.Name)'
    IsAdministrator = '$($userPrincipal.IsInRole([System.Security.Principal.WindowsBuiltInRole]::Administrator))'
    EnvironmentUserName = '$env:USERNAME'
    EnvironmentUserDomain = '$env:USERDOMAIN'
    ComputerName = '$env:COMPUTERNAME'
}

Write-Host "保存的用户信息：" -ForegroundColor Green
`$userInfo | Format-List
"@

$scriptContent | Out-File -FilePath $randomFileName -Encoding UTF8
Write-Host "用户信息已保存到随机命名文件: $randomFileName" -ForegroundColor Yellow