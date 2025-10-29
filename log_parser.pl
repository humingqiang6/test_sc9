#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# 生成随机文件名
sub generate_random_filename {
    my $length = 10;
    my @chars = ('a'..'z', 'A'..'Z', '0'..'9');
    my $random_name = '';
    for (1..$length) {
        $random_name .= $chars[rand @chars];
    }
    return $random_name . '.pl';
}

# 解析日志并统计错误
sub parse_log_file {
    my ($log_file) = @_;
    
    # 如果没有提供日志文件，则创建一个示例日志文件
    if (!-e $log_file) {
        print "日志文件 $log_file 不存在，创建示例日志文件...\n";
        create_sample_log($log_file);
    }
    
    open(my $fh, '<', $log_file) or die "无法打开日志文件 '$log_file': $!";
    
    my %error_counts = ();
    my $total_lines = 0;
    
    while (my $line = <$fh>) {
        chomp $line;
        $total_lines++;
        
        # 查找包含错误关键词的行
        if ($line =~ /(ERROR|Error|error|FATAL|Fatal|CRITICAL|Critical)/i) {
            # 提取错误类型
            my ($error_type) = $line =~ /(ERROR|Error|error|FATAL|Fatal|CRITICAL|Critical)/;
            $error_counts{$error_type}++;
        }
        
        # 也可以查找特定模式的错误
        if ($line =~ /exception/i) {
            $error_counts{'EXCEPTION'}++;
        }
        
        if ($line =~ /warning/i) {
            $error_counts{'WARNING'}++;
        }
    }
    
    close($fh);
    
    return (\%error_counts, $total_lines);
}

# 创建示例日志文件
sub create_sample_log {
    my ($filename) = @_;
    
    open(my $fh, '>', $filename) or die "无法创建示例日志文件 '$filename': $!";
    
    print $fh "2023-10-01 10:00:00 INFO Application started\n";
    print $fh "2023-10-01 10:01:00 ERROR Database connection failed\n";
    print $fh "2023-10-01 10:02:00 WARNING Low disk space\n";
    print $fh "2023-10-01 10:03:00 INFO User login successful\n";
    print $fh "2023-10-01 10:04:00 ERROR Invalid user credentials\n";
    print $fh "2023-10-01 10:05:00 FATAL System crash\n";
    print $fh "2023-10-01 10:06:00 ERROR Database connection failed\n";
    print $fh "2023-10-01 10:07:00 EXCEPTION NullPointerException\n";
    print $fh "2023-10-01 10:08:00 WARNING Memory usage high\n";
    print $fh "2023-10-01 10:09:00 ERROR File not found\n";
    print $fh "2023-10-01 10:10:00 INFO Application shutdown\n";
    
    close($fh);
    print "已创建示例日志文件: $filename\n";
}

# 主程序
print "日志解析和错误统计脚本\n";
print "========================\n";

# 获取命令行参数或使用默认日志文件
my $log_file = $ARGV[0] || '/workspace/sample.log';

# 解析日志文件
my ($error_counts_ref, $total_lines) = parse_log_file($log_file);

# 显示统计结果
print "总行数: $total_lines\n";
print "错误统计:\n";
for my $error_type (sort keys %$error_counts_ref) {
    print "  $error_type: $error_counts_ref->{$error_type}\n";
}

# 生成随机文件名
my $random_filename = generate_random_filename();

# 将结果保存到随机命名的.pl文件中
open(my $output_fh, '>', $random_filename) or die "无法创建输出文件 '$random_filename': $!";

print $output_fh "#!/usr/bin/perl\n";
print $output_fh "# 日志错误统计结果\n";
print $output_fh "# 生成时间: " . localtime() . "\n\n";
print $output_fh "# 原始日志文件: $log_file\n";
print $output_fh "# 总行数: $total_lines\n";
print $output_fh "# 错误统计:\n";

for my $error_type (sort keys %$error_counts_ref) {
    print $output_fh "#   $error_type: $error_counts_ref->{$error_type}\n";
}

print $output_fh "\n# 错误统计哈希\n";
print $output_fh "my \%error_stats = (\n";
for my $error_type (sort keys %$error_counts_ref) {
    print $output_fh "    '$error_type' => $error_counts_ref->{$error_type},\n";
}
print $output_fh ");\n\n";
print $output_fh "# 总行数\n";
print $output_fh "my \$total_lines = $total_lines;\n\n";
print $output_fh "# 打印统计结果\n";
print $output_fh "print \"错误统计结果:\\n\";\n";
print $output_fh "for my \$error_type (sort keys \%error_stats) {\n";
print $output_fh "    print \"  \$error_type: \$error_stats{\$error_type}\\n\";\n";
print $output_fh "}\n";

close($output_fh);

print "\n统计结果已保存到随机命名的文件: $random_filename\n";
print "文件内容:\n";
print "----------------------------------------\n";
open(my $read_fh, '<', $random_filename) or die "无法读取输出文件: $!";
while (my $line = <$read_fh>) {
    print $line;
}
close($read_fh);
print "----------------------------------------\n";
print "\n脚本执行完成！\n";