#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# 检查命令行参数
if (@ARGV < 1) {
    print "用法: $0 <日志文件路径>\n";
    print "示例: $0 /var/log/system.log\n";
    exit 1;
}

my $log_file = $ARGV[0];

# 检查日志文件是否存在
unless (-e $log_file) {
    print "错误: 日志文件 '$log_file' 不存在\n";
    exit 1;
}

# 打开日志文件
open(my $fh, '<', $log_file) or die "无法打开文件 '$log_file': $!";

# 初始化计数器
my $error_count = 0;
my $warning_count = 0;
my $critical_count = 0;
my @error_lines = ();

# 逐行读取日志文件
while (my $line = <$fh>) {
    chomp $line;
    
    # 查找错误相关的关键词
    if ($line =~ /error|ERROR|Error/i) {
        $error_count++;
        push @error_lines, $line;
    }
    elsif ($line =~ /warning|WARNING|Warning/i) {
        $warning_count++;
    }
    elsif ($line =~ /critical|CRITICAL|Critical/i) {
        $critical_count++;
    }
}

close($fh);

# 输出统计结果
print "日志文件: $log_file\n";
print "错误数量: $error_count\n";
print "警告数量: $warning_count\n";
print "严重错误数量: $critical_count\n";

# 如果找到错误，显示前几个错误示例
if (@error_lines) {
    print "\n前5个错误示例:\n";
    my $count = 0;
    for my $error_line (@error_lines) {
        last if $count >= 5;
        print "  $error_line\n";
        $count++;
    }
    
    if (@error_lines > 5) {
        print "  ... 还有 " . (@error_lines - 5) . " 个错误\n";
    }
} else {
    print "\n未找到任何错误信息。\n";
}

print "\n统计完成。\n";