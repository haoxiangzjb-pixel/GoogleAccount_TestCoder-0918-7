#!/bin/bash

# 脚本：检查系统内存使用情况
# 作者：Assistant
# 日期：$(date)

echo "系统内存使用情况报告"
echo "生成时间: $(date)"
echo "================================"

# 使用free命令获取内存信息
echo "内存使用详情："
free -h

echo ""
echo "内存使用百分比："
# 获取内存使用百分比
MEM_INFO=$(free | grep Mem)
TOTAL_MEM=$(echo $MEM_INFO | awk '{print $2}')
USED_MEM=$(echo $MEM_INFO | awk '{print $3}')
if [ $TOTAL_MEM -ne 0 ]; then
    PERCENTAGE=$((USED_MEM * 100 / TOTAL_MEM))
    echo "内存使用率: ${PERCENTAGE}%"
else
    echo "无法计算内存使用率"
fi

echo ""
echo "交换分区使用情况："
swapon --show

echo ""
echo "内存使用排名前10的进程："
ps aux --sort=-%mem | head -11

echo ""
echo "报告结束"