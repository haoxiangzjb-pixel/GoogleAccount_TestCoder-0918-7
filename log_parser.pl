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

# 解析日志并统计错误
sub parse_log_and_count_errors {
    my ($log_file) = @_;
    
    unless (-e $log_file) {
        die "日志文件 $log_file 不存在！\n";
    }
    
    open(my $fh, '<', $log_file) or die "无法打开日志文件 $log_file: $!";
    
    my $error_count = 0;
    my @error_lines = ();
    
    while (my $line = <$fh>) {
        chomp $line;
        # 检查是否包含错误关键字（可以根据需要调整）
        if ($line =~ /error|ERROR|Error|failed|FAILED|critical|CRITICAL|exception|EXCEPTION|warning|WARNING/i) {
            $error_count++;
            push @error_lines, $line;
        }
    }
    
    close($fh);
    
    return ($error_count, \@error_lines);
}

# 保存结果到随机命名的文件
sub save_results_to_random_file {
    my ($error_count, $error_lines_ref, $log_file) = @_;
    
    my $random_filename = generate_random_filename();
    
    open(my $out_fh, '>', $random_filename) or die "无法创建输出文件 $random_filename: $!";
    
    print $out_fh "#!/usr/bin/perl\n";
    print $out_fh "use strict;\n";
    print $out_fh "use warnings;\n\n";
    
    print $out_fh "# 日志文件: $log_file\n";
    print $out_fh "# 错误统计结果\n";
    print $out_fh "# 总错误数: $error_count\n\n";
    
    print $out_fh "# 错误详情:\n";
    for my $error_line (@$error_lines_ref) {
        print $out_fh "# $error_line\n";
    }
    
    print $out_fh "\n# 统计完成时间: " . localtime() . "\n";
    
    close($out_fh);
    
    print "结果已保存到: $random_filename\n";
    print "总错误数: $error_count\n";
    
    return $random_filename;
}

# 主程序
sub main {
    if (@ARGV < 1) {
        print "用法: $0 <log_file_path>\n";
        print "示例: $0 /path/to/your/logfile.log\n";
        exit 1;
    }
    
    my $log_file = $ARGV[0];
    
    print "正在解析日志文件: $log_file\n";
    
    my ($error_count, $error_lines) = parse_log_and_count_errors($log_file);
    
    my $output_file = save_results_to_random_file($error_count, $error_lines, $log_file);
    
    print "处理完成！\n";
}

# 运行主程序
main();

# 提供一个测试函数来创建示例日志文件
sub create_sample_log {
    my $sample_log = "sample.log";
    open(my $fh, '>', $sample_log) or die "无法创建示例日志文件: $!";
    print $fh "2023-01-01 10:00:00 INFO Application started\n";
    print $fh "2023-01-01 10:01:00 ERROR Database connection failed\n";
    print $fh "2023-01-01 10:02:00 WARNING Memory usage high\n";
    print $fh "2023-01-01 10:03:00 INFO User login successful\n";
    print $fh "2023-01-01 10:04:00 ERROR Failed to process request\n";
    print $fh "2023-01-01 10:05:00 CRITICAL Server timeout\n";
    close($fh);
    print "已创建示例日志文件: $sample_log\n";
    return $sample_log;
}