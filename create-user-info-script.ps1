# 获取当前用户信息并保存到随机命名的.ps1文件的脚本

# 获取当前用户的基本信息
$userName = $env:USERNAME
$computerName = $env:COMPUTERNAME
$userDomain = $env:USERDOMAIN
$homePath = $env:USERPROFILE

# 显示用户信息
Write-Host "当前用户信息：" -ForegroundColor Green
Write-Host "========================"
Write-Host "用户名: $userName"
Write-Host "计算机名: $computerName"
Write-Host "用户域: $userDomain"
Write-Host "用户主目录: $homePath"

# 生成随机文件名
$randomNumber = Get-Random -Maximum 1000000
$randomFileName = "UserInfo_$(Get-Date -Format 'yyyyMMdd_HHmmss')_$randomNumber.ps1"

# 创建包含用户信息的PowerShell脚本内容
$scriptContent = @"
# 用户信息脚本 - 生成时间: $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')

`$userInfo = @{
    UserName = '$userName'
    ComputerName = '$computerName'
    UserDomain = '$userDomain'
    HomePath = '$homePath'
    GeneratedAt = '$(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')'
}

Write-Host '用户信息:' -ForegroundColor Cyan
foreach (`$key in `$userInfo.Keys) {
    Write-Host "`$key = `$(`$userInfo[`$key])"
}
"@

# 将脚本内容写入随机命名的.ps1文件
$scriptContent | Out-File -FilePath $randomFileName -Encoding UTF8

Write-Host "用户信息已保存到随机命名的PowerShell脚本: $randomFileName" -ForegroundColor Green
Write-Host "脚本路径: $(Resolve-Path $randomFileName)" -ForegroundColor Yellow