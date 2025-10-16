#!/usr/bin/perl
# Log Analysis Results
# Generated from log file: sample.log

my $log_file_analyzed = 'sample.log';
my $error_count = 3;
my $warning_count = 2;
my $critical_count = 1;

# Error lines found:
my @error_lines = (
    "2023-10-16 10:00:05 ERROR Database connection failed",
    "2023-10-16 10:00:20 ERROR Failed to process request",
    "2023-10-16 10:00:35 ERROR Invalid user credentials",
);

# Summary
print "Log Analysis Summary for: $log_file_analyzed\n";
print "Errors found: $error_count\n";
print "Warnings found: $warning_count\n";
print "Critical issues found: $critical_count\n";
print "Total error lines: " . scalar(@error_lines) . "\n";

1; # Return true for module loading
