#!/usr/bin/perl
use strict;
use warnings;

# 日志文件错误统计结果
# 原始日志文件: /workspace/sample.log
# 生成时间: Thu Oct 16 06:49:24 2025

# 统计结果
my $error_count = 5;
my $warning_count = 2;
my $critical_count = 0;

# 错误行数
my @error_lines = (
  "2023-10-01 10:05:23 ERROR Database connection failed",
  "2023-10-01 10:08:33 CRITICAL Server memory usage exceeded limit",
  "2023-10-01 10:09:47 ERROR Failed to process request",
  "2023-10-01 10:12:33 ERROR Exception occurred in module",
  "2023-10-01 10:13:44 FATAL System shutdown initiated",
);

# 输出结果
print "日志文件错误统计结果:\n";
print "错误数量: $error_count\n";
print "警告数量: $warning_count\n";
print "严重错误数量: $critical_count\n";

# 如果需要，可以在这里添加更多处理逻辑
