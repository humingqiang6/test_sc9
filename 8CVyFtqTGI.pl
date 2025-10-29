#!/usr/bin/perl
# 日志错误统计结果
# 生成时间: Wed Oct 29 12:56:20 2025

# 原始日志文件: /workspace/sample.log
# 总行数: 11
# 错误统计:
#   ERROR: 4
#   EXCEPTION: 1
#   FATAL: 1
#   WARNING: 2

# 错误统计哈希
my %error_stats = (
    'ERROR' => 4,
    'EXCEPTION' => 1,
    'FATAL' => 1,
    'WARNING' => 2,
);

# 总行数
my $total_lines = 11;

# 打印统计结果
print "错误统计结果:\n";
for my $error_type (sort keys %error_stats) {
    print "  $error_type: $error_stats{$error_type}\n";
}
