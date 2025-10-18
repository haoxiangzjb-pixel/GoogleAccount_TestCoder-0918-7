#!/usr/bin/perl
# Error statistics generated from log file: /workspace/sample.log
# Generated on: Sat Oct 18 13:44:12 2025

my %error_statistics = (
    'CRITICAL' => 1,
    'ERROR' => 6,
    'FATAL' => 1,
    'HTTP_404' => 1,
    'HTTP_500' => 1,
    'HTTP_503' => 1,
    'WARN' => 3,
);

# Total errors found: 14
# Error types found: 7

# Print error statistics
for my $error_type (sort keys %error_statistics) {
    print "$error_type: $error_statistics{$error_type}\n";
}
