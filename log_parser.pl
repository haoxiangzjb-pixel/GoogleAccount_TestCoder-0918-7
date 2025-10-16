#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# 生成随机文件名的函数
sub generate_random_filename {
    my $length = 8;
    my @chars = ('a'..'z', 'A'..'Z', '0'..'9');
    my $random_string = '';
    for (1..$length) {
        $random_string .= $chars[rand @chars];
    }
    return $random_string . ".pl";
}

# 主程序
print "日志文件错误统计解析器\n";

# 检查命令行参数
if (@ARGV != 1) {
    print "用法: $0 <日志文件路径>\n";
    exit 1;
}

my $log_file = $ARGV[0];

# 检查日志文件是否存在
unless (-e $log_file) {
    print "错误: 日志文件 '$log_file' 不存在!\n";
    exit 1;
}

# 打开日志文件
open(my $fh, '<', $log_file) or die "无法打开文件 '$log_file': $!";

# 统计错误数量
my $error_count = 0;
my $warning_count = 0;
my $critical_count = 0;
my @error_lines = ();

while (my $line = <$fh>) {
    chomp $line;
    
    # 检查是否包含错误关键字（不区分大小写）
    if ($line =~ /error|exception|fatal|critical|fail/i) {
        $error_count++;
        push @error_lines, $line;
    } 
    elsif ($line =~ /warning|warn/i) {
        $warning_count++;
    }
    elsif ($line =~ /critical/i) {
        $critical_count++;
    }
}

close($fh);

# 输出统计结果
print "统计结果:\n";
print "错误 (Error/Exception/Fatal/Fail) 数量: $error_count\n";
print "警告 (Warning) 数量: $warning_count\n";
print "严重 (Critical) 数量: $critical_count\n";

# 生成随机文件名
my $random_filename = generate_random_filename();
print "\n将结果保存到随机命名的文件: $random_filename\n";

# 创建包含统计结果的Perl脚本
open(my $output_fh, '>', $random_filename) or die "无法创建文件 '$random_filename': $!";

print $output_fh "#!/usr/bin/perl\n";
print $output_fh "use strict;\n";
print $output_fh "use warnings;\n\n";

print $output_fh "# 日志文件错误统计结果\n";
print $output_fh "# 原始日志文件: $log_file\n";
print $output_fh "# 生成时间: " . localtime() . "\n\n";

print $output_fh "# 统计结果\n";
print $output_fh "my \$error_count = $error_count;\n";
print $output_fh "my \$warning_count = $warning_count;\n";
print $output_fh "my \$critical_count = $critical_count;\n\n";

print $output_fh "# 错误行数\n";
print $output_fh "my \@error_lines = (\n";
foreach my $error_line (@error_lines) {
    # 转义特殊字符
    $error_line =~ s/\\/\\\\/g;
    $error_line =~ s/"/\\"/g;
    print $output_fh "  \"$error_line\",\n";
}
print $output_fh ");\n\n";

print $output_fh "# 输出结果\n";
print $output_fh "print \"日志文件错误统计结果:\\n\";\n";
print $output_fh "print \"错误数量: \$error_count\\n\";\n";
print $output_fh "print \"警告数量: \$warning_count\\n\";\n";
print $output_fh "print \"严重错误数量: \$critical_count\\n\";\n\n";

print $output_fh "# 如果需要，可以在这里添加更多处理逻辑\n";

close($output_fh);

print "脚本已成功保存到: $random_filename\n";
print "可以使用 'perl $random_filename' 来运行生成的脚本\n";