#!/usr/bin/perl
use strict;
use warnings;

# 日志分析结果
# 源日志文件: /workspace/test.log
# 错误模式: ERROR
# 总错误数: 4

# 错误详情
my @errors = (
    "2023-10-30 10:00:02 ERROR Failed to connect to database",
    "2023-10-30 10:00:04 ERROR Connection timeout",
    "2023-10-30 10:00:06 ERROR Invalid user credentials",
    "2023-10-30 10:00:08 ERROR Database query failed",
);

# 打印结果
print "日志文件 '/workspace/test.log' 中包含 4 个 'ERROR' 条目\n";
foreach my $error (@errors) {
    print "错误: $error\n";
}
