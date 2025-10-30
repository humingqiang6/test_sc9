#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# 生成随机文件名
sub generate_random_name {
    my $random_name = "";
    my @chars = ("a".."z", "A".."Z", "0".."9");
    for (1..12) {
        $random_name .= $chars[rand @chars];
    }
    return $random_name . ".pl";
}

# 检查命令行参数
if (@ARGV < 1) {
    print "用法: $0 <日志文件路径> [输出文件路径]\n";
    exit 1;
}

my $log_file = $ARGV[0];
my $output_file = $ARGV[1] || generate_random_name();

# 检查日志文件是否存在
unless (-e $log_file) {
    print "错误: 日志文件 '$log_file' 不存在\n";
    exit 1;
}

# 打开日志文件
open(my $fh, '<', $log_file) or die "无法打开日志文件 '$log_file': $!";

# 统计错误数量
my $error_count = 0;
my $warning_count = 0;
my $critical_count = 0;
my @error_lines = ();

while (my $line = <$fh>) {
    chomp $line;
    
    # 检查错误、警告和严重错误
    if ($line =~ /(?i)(ERROR|error|Error)/) {
        $error_count++;
        push @error_lines, $line;
    }
    
    if ($line =~ /(?i)(WARNING|warning|Warning|WARN|warn)/) {
        $warning_count++;
    }
    
    if ($line =~ /(?i)(CRITICAL|critical|Critical|FATAL|fatal)/) {
        $critical_count++;
    }
}

close($fh);

# 输出统计结果到控制台
print "日志分析结果:\n";
print "错误数量: $error_count\n";
print "警告数量: $warning_count\n";
print "严重错误数量: $critical_count\n";

# 将结果写入到随机命名的Perl脚本文件
open(my $out_fh, '>', $output_file) or die "无法创建输出文件 '$output_file': $!";

print $out_fh "#!/usr/bin/perl\n";
print $out_fh "use strict;\n";
print $out_fh "use warnings;\n\n";

print $out_fh "# 日志分析结果\n";
print $out_fh "my \$log_file_path = '$log_file';\n";
print $out_fh "my \$error_count = $error_count;\n";
print $out_fh "my \$warning_count = $warning_count;\n";
print $out_fh "my \$critical_count = $critical_count;\n\n";

print $out_fh "# 统计函数\n";
print $out_fh "sub get_error_count { return \$error_count; }\n";
print $out_fh "sub get_warning_count { return \$warning_count; }\n";
print $out_fh "sub get_critical_count { return \$critical_count; }\n\n";

print $out_fh "# 打印统计结果\n";
print $out_fh "print \"日志文件: \$log_file_path\\n\";\n";
print $out_fh "print \"错误数量: \$error_count\\n\";\n";
print $out_fh "print \"警告数量: \$warning_count\\n\";\n";
print $out_fh "print \"严重错误数量: \$critical_count\\n\";\n\n";

print $out_fh "# 生成时间\n";
print $out_fh "my \$generated_time = '" . localtime() . "';\n";
print $out_fh "print \"统计生成时间: \$generated_time\\n\";\n";

close($out_fh);

print "统计结果已保存到: $output_file\n";

# 如果需要，创建一个示例日志文件用于测试
if ($log_file eq "example.log") {
    open(my $example_fh, '>', 'example.log') or die "无法创建示例日志文件: $!";
    print $example_fh "2023-01-01 10:00:00 INFO Application started\n";
    print $example_fh "2023-01-01 10:01:00 ERROR Database connection failed\n";
    print $example_fh "2023-01-01 10:02:00 WARNING Low disk space\n";
    print $example_fh "2023-01-01 10:03:00 ERROR Failed to process request\n";
    print $example_fh "2023-01-01 10:04:00 CRITICAL Server is down\n";
    print $example_fh "2023-01-01 10:05:00 ERROR Unable to connect to API\n";
    close($example_fh);
    print "已创建示例日志文件 'example.log' 用于测试\n";
}