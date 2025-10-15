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

# 解析日志文件并统计错误次数
sub parse_log_file {
    my ($log_file) = @_;
    my %error_counts = ();
    
    open(my $fh, '<', $log_file) or die "无法打开日志文件 $log_file: $!";
    
    while (my $line = <$fh>) {
        chomp $line;
        
        # 查找包含错误的行（可根据需要调整错误匹配模式）
        if ($line =~ /(error|Error|ERROR|exception|Exception|EXCEPTION|fail|Fail|FAIL)/i) {
            # 提取错误类型
            if ($line =~ /(\w*error\w*|\w*exception\w*|\w*fail\w*)/i) {
                my $error_type = lc($1);
                $error_counts{$error_type}++;
            } else {
                $error_counts{'other_errors'}++;
            }
        }
    }
    
    close($fh);
    
    return %error_counts;
}

# 保存结果到随机命名的Perl文件
sub save_results_to_file {
    my ($results_ref, $output_file) = @_;
    
    open(my $fh, '>', $output_file) or die "无法创建输出文件 $output_file: $!";
    
    print $fh "#!/usr/bin/perl\n";
    print $fh "use strict;\n";
    print $fh "use warnings;\n\n";
    print $fh "# 错误统计结果\n";
    print $fh "my \%error_counts = (\n";
    
    for my $error_type (sort keys %$results_ref) {
        print $fh "    '$error_type' => $results_ref->{$error_type},\n";
    }
    
    print $fh ");\n\n";
    print $fh "# 打印结果\n";
    print $fh "print \"错误统计结果:\\n\";\n";
    print $fh "for my \$error_type (sort keys \%error_counts) {\n";
    print $fh "    print \"\$error_type: \$error_counts{\$error_type}\\n\";\n";
    print $fh "}\n";
    
    close($fh);
    
    print "结果已保存到文件: $output_file\n";
}

# 主程序
sub main {
    # 检查命令行参数
    if (@ARGV < 1) {
        print "用法: $0 <日志文件路径> [输出目录]\n";
        print "示例: $0 /path/to/logfile.log [默认输出到当前目录]\n";
        exit 1;
    }
    
    my $log_file = $ARGV[0];
    my $output_dir = @ARGV > 1 ? $ARGV[1] : '.';
    
    # 验证日志文件是否存在
    unless (-e $log_file && -r $log_file) {
        die "日志文件 $log_file 不存在或不可读!\n";
    }
    
    print "正在解析日志文件: $log_file\n";
    
    # 解析日志文件
    my %error_counts = parse_log_file($log_file);
    
    # 生成随机文件名
    my $random_filename = generate_random_filename();
    my $output_file = "$output_dir/$random_filename";
    
    # 保存结果
    save_results_to_file(\%error_counts, $output_file);
    
    # 同时在控制台打印结果
    print "\n错误统计结果:\n";
    for my $error_type (sort keys %error_counts) {
        print "$error_type: $error_counts{$error_type}\n";
    }
}

# 运行主程序
main();
