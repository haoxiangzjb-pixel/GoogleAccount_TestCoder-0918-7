#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# 生成随机文件名
sub generate_random_filename {
    my $length = 8;
    my @chars = ('a'..'z', 'A'..'Z', '0'..'9');
    my $random_name = '';
    for (1..$length) {
        $random_name .= $chars[rand @chars];
    }
    return $random_name . '.pl';
}

# 主函数
sub main {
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

    # 统计错误次数
    open my $fh, '<', $log_file or die "无法打开文件 '$log_file': $!";
    
    my $error_count = 0;
    my @error_lines = ();
    
    while (my $line = <$fh>) {
        chomp $line;
        # 检查是否包含错误关键词（可根据需要修改）
        if ($line =~ /error|ERROR|Error|failed|FAILED|Failed|exception|EXCEPTION|Exception|warning|WARNING|Warning/i) {
            $error_count++;
            push @error_lines, $line;
        }
    }
    
    close $fh;

    # 生成随机文件名
    my $output_file = generate_random_filename();
    
    # 将统计结果写入新的Perl脚本文件
    open my $out_fh, '>', $output_file or die "无法创建输出文件 '$output_file': $!";
    
    print $out_fh "#!/usr/bin/perl\n";
    print $out_fh "use strict;\n";
    print $out_fh "use warnings;\n\n";
    
    print $out_fh "# 日志错误统计结果\n";
    print $out_fh "# 原始日志文件: $log_file\n";
    print $out_fh "# 错误总数: $error_count\n\n";
    
    print $out_fh "# 错误详情:\n";
    for my $i (0..$#error_lines) {
        print $out_fh "# " . ($i+1) . ": " . $error_lines[$i] . "\n";
    }
    
    print $out_fh "\n# 统计结果变量\n";
    print $out_fh "my \$total_errors = $error_count;\n";
    print $out_fh "my \@error_messages = (\n";
    for my $error (@error_lines) {
        print $out_fh "    \"" . escape_string($error) . "\",\n";
    }
    print $out_fh ");\n\n";
    
    print $out_fh "# 打印统计结果\n";
    print $out_fh "print \"日志文件 '$log_file' 中发现 \$total_errors 个错误/警告\\n\";\n";
    print $out_fh "print \"详细错误信息:\\n\";\n";
    print $out_fh "for my \$i (0..\$#error_messages) {\n";
    print $out_fh "    print \"  \" . (\$i+1) . \". \$error_messages[\$i]\\n\";\n";
    print $out_fh "}\n\n";
    
    close $out_fh;

    print "统计完成！结果已保存到: $output_file\n";
    print "共发现 $error_count 个错误/警告\n";
}

# 转义字符串中的特殊字符
sub escape_string {
    my $str = shift;
    $str =~ s/\\/\\\\/g;  # 转义反斜杠
    $str =~ s/"/\\"/g;    # 转义双引号
    return $str;
}

# 运行主函数
main();