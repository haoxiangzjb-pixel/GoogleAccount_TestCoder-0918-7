#!/usr/bin/perl
# Error analysis results for log file: sample.log
# Generated on: Fri Oct 24 06:18:36 2025

use strict;
use warnings;

# Total lines processed: 13
my %error_counts = (
    'CRITICAL' => 1,
    'ERROR' => 3,
    'FATAL' => 1,
    'WARN' => 1,
    'WARNING' => 1,
);

# Print results
print "Error Analysis Results for 'sample.log':\n";
for my $error_type (sort keys %error_counts) {
    print "$error_type: $error_counts{$error_type}\n";
}

# Calculate and print error rate
my $total_errors = 0;
for my $count (values %error_counts) {
    $total_errors += $count;
}
my $total_lines_from_analysis = 13;  # Total lines from the log file
my $error_rate = $total_lines_from_analysis > 0 ? ($total_errors / $total_lines_from_analysis) * 100 : 0;
printf "Total Errors: %d\n", $total_errors;
printf "Error Rate: %.2f%%\n", $error_rate;
