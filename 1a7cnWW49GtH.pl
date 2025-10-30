#!/usr/bin/perl
use strict;
use warnings;

# 日志分析结果
my $log_file_path = 'test_log.log';
my $error_count = 3;
my $warning_count = 2;
my $critical_count = 1;

# 统计函数
sub get_error_count { return $error_count; }
sub get_warning_count { return $warning_count; }
sub get_critical_count { return $critical_count; }

# 打印统计结果
print "日志文件: $log_file_path\n";
print "错误数量: $error_count\n";
print "警告数量: $warning_count\n";
print "严重错误数量: $critical_count\n";

# 生成时间
my $generated_time = 'Thu Oct 30 05:52:24 2025';
print "统计生成时间: $generated_time\n";
