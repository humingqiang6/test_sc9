#!/usr/bin/perl
use strict;
use warnings;

# 函数：生成随机文件名
sub generate_random_filename {
    my $length = 8;
    my @chars = ('a'..'z', 'A'..'Z', '0'..'9');
    my $random_name = '';
    for (1..$length) {
        $random_name .= $chars[rand @chars];
    }
    return $random_name . '.pl';
}

# 主程序
sub main {
    # 检查命令行参数
    if (@ARGV < 1) {
        print "用法: $0 <日志文件路径> [错误模式]\n";
        print "示例: $0 /path/to/logfile.log\n";
        print "示例: $0 /path/to/logfile.log ERROR\n";
        exit 1;
    }
    
    my $log_file = $ARGV[0];
    my $error_pattern = $ARGV[1] || 'ERROR';  # 默认错误模式
    
    # 检查日志文件是否存在
    unless (-e $log_file) {
        print "错误: 日志文件 '$log_file' 不存在\n";
        exit 1;
    }
    
    # 统计错误次数
    open(my $fh, '<', $log_file) or die "无法打开文件 '$log_file': $!";
    my $error_count = 0;
    my @error_lines = ();
    
    while (my $line = <$fh>) {
        chomp $line;
        if ($line =~ /$error_pattern/i) {
            $error_count++;
            push @error_lines, $line;
        }
    }
    close($fh);
    
    # 生成随机文件名
    my $output_file = generate_random_filename();
    
    # 将结果写入随机命名的.pl文件
    open(my $out_fh, '>', $output_file) or die "无法创建输出文件 '$output_file': $!";
    
    print $out_fh "#!/usr/bin/perl\n";
    print $out_fh "use strict;\n";
    print $out_fh "use warnings;\n\n";
    
    print $out_fh "# 日志分析结果\n";
    print $out_fh "# 源日志文件: $log_file\n";
    print $out_fh "# 错误模式: $error_pattern\n";
    print $out_fh "# 总错误数: $error_count\n\n";
    
    print $out_fh "# 错误详情\n";
    print $out_fh "my \@errors = (\n";
    foreach my $error_line (@error_lines) {
        # 转义特殊字符以安全地放入Perl字符串中
        my $escaped_line = $error_line;
        $escaped_line =~ s/\\/\\\\/g;  # 转义反斜杠
        $escaped_line =~ s/"/\\"/g;    # 转义双引号
        print $out_fh "    \"$escaped_line\",\n";
    }
    print $out_fh ");\n\n";
    
    print $out_fh "# 打印结果\n";
    print $out_fh "print \"日志文件 '$log_file' 中包含 $error_count 个 '$error_pattern' 条目\\n\";\n";
    print $out_fh "foreach my \$error (\@errors) {\n";
    print $out_fh "    print \"错误: \$error\\n\";\n";
    print $out_fh "}\n";
    
    close($out_fh);
    
    print "日志分析完成！\n";
    print "错误统计: $error_count 个 '$error_pattern' 条目\n";
    print "结果已保存到: $output_file\n";
    
    # 显示前几行错误作为示例
    if (@error_lines > 0) {
        print "\n前5个错误示例:\n";
        my $count = 0;
        foreach my $error (@error_lines) {
            if ($count >= 5) { last; }
            print "  $error\n";
            $count++;
        }
    }
}

# 运行主程序
main();