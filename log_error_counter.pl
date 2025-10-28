#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# 检查命令行参数
if (@ARGV < 1) {
    print "用法: $0 <日志文件路径>\n";
    exit 1;
}

my $log_file = $ARGV[0];

# 检查日志文件是否存在
unless (-e $log_file) {
    print "错误: 日志文件 '$log_file' 不存在\n";
    exit 1;
}

# 打开并读取日志文件
open(my $fh, '<', $log_file) or die "无法打开日志文件 '$log_file': $!";

my $error_count = 0;
my $warning_count = 0;
my $info_count = 0;
my @error_lines = ();

# 逐行读取日志文件
while (my $line = <$fh>) {
    chomp $line;
    
    # 统计错误、警告和信息行
    if ($line =~ /error|ERROR|Error/i) {
        $error_count++;
        push @error_lines, $line;
    } elsif ($line =~ /warning|WARNING|Warning/i) {
        $warning_count++;
    } elsif ($line =~ /info|INFO|Info/i) {
        $info_count++;
    }
}

close($fh);

# 生成随机文件名
my $random_name = generate_random_filename();

# 创建包含统计结果的Perl脚本
open(my $output_fh, '>', $random_name) or die "无法创建输出文件 '$random_name': $!";

my $time_str = localtime();
print $output_fh <<EOF;
#!/usr/bin/perl
# 
# 日志分析结果
# 原始日志文件: $log_file
# 分析时间: $time_str

use strict;
use warnings;

# 统计结果
my \$error_count = $error_count;
my \$warning_count = $warning_count;
my \$info_count = $info_count;

print "日志分析结果:\\n";
print "错误数量: \$error_count\\n";
print "警告数量: \$warning_count\\n";
print "信息数量: \$info_count\\n";

# 错误详情
print "\\n错误详情:\\n";
EOF

# 写入错误行
foreach my $error_line (@error_lines) {
    print $output_fh "print \"  $error_line\\n\";\n";
}

print $output_fh "\nprint \"\\n分析完成\\n\";\n";

close($output_fh);

print "日志分析完成！\n";
print "错误数量: $error_count\n";
print "警告数量: $warning_count\n";
print "信息数量: $info_count\n";
print "结果已保存到: $random_name\n";

# 生成随机文件名的辅助函数
sub generate_random_filename {
    my @chars = ('a'..'z', 'A'..'Z', '0'..'9');
    my $random_string = '';
    for (1..10) {
        $random_string .= $chars[rand @chars];
    }
    return $random_string . ".pl";
}