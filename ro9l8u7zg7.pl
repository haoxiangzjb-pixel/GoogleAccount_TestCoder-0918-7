#!/usr/bin/perl
# 
# 日志分析结果
# 原始日志文件: /workspace/sample.log
# 分析时间: Tue Oct 28 12:39:45 2025

use strict;
use warnings;

# 统计结果
my $error_count = 4;
my $warning_count = 2;
my $info_count = 4;

print "日志分析结果:\n";
print "错误数量: $error_count\n";
print "警告数量: $warning_count\n";
print "信息数量: $info_count\n";

# 错误详情
print "\n错误详情:\n";
print "  2023-10-01 10:05:22 ERROR Database connection failed\n";
print "  2023-10-01 10:15:12 ERROR Failed to process request\n";
print "  2023-10-01 10:25:44 ERROR Connection timeout\n";
print "  2023-10-01 10:40:17 ERROR Invalid credentials\n";

print "\n分析完成\n";
