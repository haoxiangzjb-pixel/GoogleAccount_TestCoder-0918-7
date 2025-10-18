# PowerShell脚本：当前用户信息
# 生成时间: $(date)

Write-Host "当前用户信息：" -ForegroundColor Green
Write-Host "用户名: $env:USERNAME"
Write-Host "用户ID: $current_uid"
Write-Host "组ID: $current_gid"
Write-Host "所属组: $current_groups"
Write-Host "家目录: $current_home"
Write-Host "默认Shell: $current_shell"
Write-Host "主机名: $hostname"

# 模拟PowerShell用户对象
$UserInfo = [PSCustomObject]@{
    UserName = $env:USERNAME
    UserId = "$current_uid"
    GroupId = "$current_gid"
    Groups = "$current_groups"
    HomeDirectory = "$current_home"
    Shell = "$current_shell"
    HostName = "$hostname"
    DateTime = "$(date)"
}

Write-Host "`n用户信息对象：" -ForegroundColor Green
$UserInfo
