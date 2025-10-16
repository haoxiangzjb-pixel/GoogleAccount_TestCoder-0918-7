#!/usr/bin/perl
use strict;
use warnings;

# Error statistics generated from log file: /workspace/sample.log
# Generated on: Thu Oct 16 06:51:11 2025

# Error counts:
# database: 1
# disk: 1
# failed: 1
# file: 1
# invalid: 1
# memory: 1
# nullpointerexception: 1
# timeout: 1

# You can use this script to access error statistics
my %error_stats = (
    'database' => 1,
    'disk' => 1,
    'failed' => 1,
    'file' => 1,
    'invalid' => 1,
    'memory' => 1,
    'nullpointerexception' => 1,
    'timeout' => 1,
);

# Print summary
print "Error Summary for /workspace/sample.log:\n";
for my $error (sort keys %error_stats) {
    print "$error: $error_stats{$error}\n";
}

# Total errors
print "Total errors found: 8\n";
