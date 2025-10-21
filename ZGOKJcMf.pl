#!/usr/bin/perl
use strict;
use warnings;

# 日志错误统计结果
# 原始日志文件: sample.log
# 错误总数: 5

# 错误详情:
# 1: 2023-10-01 10:00:02 ERROR Failed to connect to database
# 2: 2023-10-01 10:00:03 WARNING Low disk space
# 3: 2023-10-01 10:00:05 ERROR Authentication failed
# 4: 2023-10-01 10:00:07 WARNING Memory usage high
# 5: 2023-10-01 10:00:08 ERROR Exception occurred in module X

# 统计结果变量
my $total_errors = 5;
my @error_messages = (
    "2023-10-01 10:00:02 ERROR Failed to connect to database",
    "2023-10-01 10:00:03 WARNING Low disk space",
    "2023-10-01 10:00:05 ERROR Authentication failed",
    "2023-10-01 10:00:07 WARNING Memory usage high",
    "2023-10-01 10:00:08 ERROR Exception occurred in module X",
);

# 打印统计结果
print "日志文件 'sample.log' 中发现 $total_errors 个错误/警告\n";
print "详细错误信息:\n";
for my $i (0..$#error_messages) {
    print "  " . ($i+1) . ". $error_messages[$i]\n";
}

