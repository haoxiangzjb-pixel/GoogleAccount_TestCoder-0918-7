#!/bin/bash

# 生成包含当前用户信息的PowerShell脚本并保存到随机命名的.ps1文件中

# 获取当前用户信息
current_user=$(whoami)
current_uid=$(id -u)
current_gid=$(id -g)
current_groups=$(groups)
current_home=$(eval echo ~$current_user)
current_shell=$SHELL
hostname=$(hostname)

# 生成随机文件名
random_number=$((RANDOM % 10000))
random_filename="UserInfo_${random_number}.ps1"

# 创建PowerShell脚本内容
cat > "$random_filename" << 'EOF'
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
EOF

echo "PowerShell脚本已生成并保存到: $random_filename"
echo "文件内容："
cat "$random_filename"