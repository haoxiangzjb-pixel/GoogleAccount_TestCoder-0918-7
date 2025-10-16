# PowerShell脚本：获取当前用户信息并保存到随机命名的.ps1文件中

# 获取当前用户信息
$currentUserInfo = @{
    UserName = $env:USERNAME
    UserDomain = $env:USERDOMAIN
    ComputerName = $env:COMPUTERNAME
    UserPrincipalName = if (Get-Command "whoami" -ErrorAction SilentlyContinue) { (whoami /upn).Trim() } else { "N/A" }
    HomeDirectory = $env:USERPROFILE
    LogonServer = $env:LOGONSERVER
    SessionId = (Get-Process -Id $PID).SessionId
}

# 显示当前用户信息
Write-Host "当前用户信息：" -ForegroundColor Green
foreach ($key in $currentUserInfo.Keys) {
    Write-Host "$key : $($currentUserInfo[$key])"
}

# 生成随机文件名
$randomFileName = "UserInfo_" + (Get-Date -Format "yyyyMMdd_HHmmss") + "_" + (Get-Random -Maximum 10000).ToString("0000") + ".ps1"

# 将用户信息保存到随机命名的.ps1文件中
$content = @"
# 当前用户信息 - 生成于 $(Get-Date)
`$userInfo = @{
    UserName = '$($currentUserInfo.UserName)'
    UserDomain = '$($currentUserInfo.UserDomain)'
    ComputerName = '$($currentUserInfo.ComputerName)'
    UserPrincipalName = '$($currentUserInfo.UserPrincipalName)'
    HomeDirectory = '$($currentUserInfo.HomeDirectory)'
    LogonServer = '$($currentUserInfo.LogonServer)'
    SessionId = '$($currentUserInfo.SessionId)'
}

# 显示用户信息
Write-Host "保存的用户信息：" -ForegroundColor Green
foreach (`$key in `$userInfo.Keys) {
    Write-Host "`$key : `$(`$userInfo[`$key])"
}
"@

# 保存到文件
$content | Out-File -FilePath $randomFileName -Encoding UTF8

Write-Host "用户信息已保存到文件: $randomFileName" -ForegroundColor Yellow