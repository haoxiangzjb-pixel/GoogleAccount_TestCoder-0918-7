#!/usr/bin/perl
use strict;
use warnings;

# 错误统计结果
my %error_counts = (
    'error' => 5,
    'exception' => 1,
    'fail' => 2,
);

# 打印结果
print "错误统计结果:\n";
for my $error_type (sort keys %error_counts) {
    print "$error_type: $error_counts{$error_type}\n";
}
