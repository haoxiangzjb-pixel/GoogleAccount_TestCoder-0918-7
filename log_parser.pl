#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# 检查命令行参数
if (@ARGV < 1) {
    print "用法: $0 <日志文件路径> [输出文件路径]\n";
    exit 1;
}

my $log_file = $ARGV[0];
my $output_file = $ARGV[1] || "error_summary_" . int(rand(10000)) . ".txt";

# 检查日志文件是否存在
unless (-e $log_file) {
    print "错误: 日志文件 '$log_file' 不存在\n";
    exit 1;
}

# 打开日志文件
open(my $fh, '<', $log_file) or die "无法打开日志文件 '$log_file': $!";

# 统计错误数量
my $total_errors = 0;
my $error_by_type = {};

while (my $line = <$fh>) {
    chomp $line;
    
    # 检查行中是否包含错误关键词（不区分大小写）
    if ($line =~ /error|exception|critical|fatal|fail/i) {
        $total_errors++;
        
        # 尝试提取错误类型
        if ($line =~ /(error|exception|critical|fatal|fail)/i) {
            my $error_type = lc($1);
            $error_by_type->{$error_type} = 0 unless defined $error_by_type->{$error_type};
            $error_by_type->{$error_type}++;
        }
    }
}

close($fh);

# 输出统计结果
print "日志文件: $log_file\n";
print "总错误数: $total_errors\n";
print "\n错误类型统计:\n";
foreach my $type (sort keys %$error_by_type) {
    print "$type: $error_by_type->{$type}\n";
}

# 将结果写入输出文件
open(my $out_fh, '>', $output_file) or die "无法创建输出文件 '$output_file': $!";
print $out_fh "日志文件: $log_file\n";
print $out_fh "总错误数: $total_errors\n";
print $out_fh "\n错误类型统计:\n";
foreach my $type (sort keys %$error_by_type) {
    print $out_fh "$type: $error_by_type->{$type}\n";
}
close($out_fh);

print "\n结果已保存到: $output_file\n";