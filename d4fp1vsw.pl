#!/usr/bin/perl
use strict;
use warnings;

# 日志分析结果
# 源日志文件: /workspace/test.log
# 错误模式: WARNING
# 总错误数: 0

# 错误详情
my @errors = (
);

# 打印结果
print "日志文件 '/workspace/test.log' 中包含 0 个 'WARNING' 条目\n";
foreach my $error (@errors) {
    print "错误: $error\n";
}
