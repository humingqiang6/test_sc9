#!/usr/bin/perl
# 日志错误统计结果
# 生成时间: Wed Oct 29 12:56:32 2025

# 原始日志文件: /workspace/test.log
# 总行数: 15
# 错误统计:
#   CRITICAL: 1
#   ERROR: 6
#   EXCEPTION: 1
#   FATAL: 1
#   WARNING: 3

# 错误统计哈希
my %error_stats = (
    'CRITICAL' => 1,
    'ERROR' => 6,
    'EXCEPTION' => 1,
    'FATAL' => 1,
    'WARNING' => 3,
);

# 总行数
my $total_lines = 15;

# 打印统计结果
print "错误统计结果:\n";
for my $error_type (sort keys %error_stats) {
    print "  $error_type: $error_stats{$error_type}\n";
}
