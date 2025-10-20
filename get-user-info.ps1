# 获取当前用户信息的PowerShell脚本

# 获取当前用户信息
$currentUserInfo = @{
    "UserName" = $env:USERNAME
    "UserDomain" = $env:USERDOMAIN
    "ComputerName" = $env:COMPUTERNAME
    "UserProfile" = $env:USERPROFILE
    "HomePath" = $env:HOMEPATH
    "HomeDrive" = $env:HOMEDRIVE
}

# 输出用户信息
Write-Host "当前用户信息:"
Write-Host "用户名: $($currentUserInfo.UserName)"
Write-Host "用户域: $($currentUserInfo.UserDomain)"
Write-Host "计算机名: $($currentUserInfo.ComputerName)"
Write-Host "用户配置文件路径: $($currentUserInfo.UserProfile)"
Write-Host "用户主目录路径: $($currentUserInfo.HomePath)"
Write-Host "用户主驱动器: $($currentUserInfo.HomeDrive)"

# 也可以使用Get-CimInstance获取更详细的信息
try {
    $userDetails = Get-CimInstance -ClassName Win32_UserAccount | Where-Object {$_.Name -eq $env:USERNAME -and $_.Domain -eq $env:USERDOMAIN}
    if ($userDetails) {
        Write-Host "详细用户信息:"
        Write-Host "  全名: $($userDetails.FullName)"
        Write-Host "  描述: $($userDetails.Description)"
        Write-Host "  SID: $($userDetails.SID)"
    }
}
catch {
    Write-Host "无法获取详细用户信息 (可能在非Windows系统上)"
}

# 输出到控制台和保存到变量
$currentUserInfo