# 获取当前用户信息的PowerShell脚本

# 获取当前用户的基本信息
$currentUserInfo = @{
    UserName = $env:USERNAME
    UserDomain = $env:USERDOMAIN
    ComputerName = $env:COMPUTERNAME
    UserSID = (Get-CimInstance Win32_UserAccount | Where-Object {$_.Name -eq $env:USERNAME}).SID
    FullName = (Get-CimInstance Win32_UserAccount | Where-Object {$_.Name -eq $env:USERNAME}).FullName
    Description = (Get-CimInstance Win32_UserAccount | Where-Object {$_.Name -eq $env:USERNAME}).Description
    HomeDirectory = $env:USERPROFILE
    LogonServer = $env:LOGONSERVER
}

# 显示用户信息
Write-Host "当前用户信息：" -ForegroundColor Green
Write-Host "========================"
foreach ($key in $currentUserInfo.Keys) {
    Write-Host "$key : $($currentUserInfo[$key])"
}

# 生成随机文件名
$randomFileName = "UserInfo_" + (Get-Random -Maximum 10000) + ".ps1"

# 创建包含用户信息的新PowerShell脚本
$scriptContent = @"
# 当前用户信息 - 生成于 $(Get-Date)
`$userInfo = @{
    UserName = "$($currentUserInfo.UserName)"
    UserDomain = "$($currentUserInfo.UserDomain)"
    ComputerName = "$($currentUserInfo.ComputerName)"
    HomeDirectory = "$($currentUserInfo.HomeDirectory)"
}
"@

# 保存到随机命名的.ps1文件
$scriptContent | Out-File -FilePath $randomFileName -Encoding UTF8
Write-Host "用户信息已保存到随机命名的PowerShell脚本: $randomFileName" -ForegroundColor Green