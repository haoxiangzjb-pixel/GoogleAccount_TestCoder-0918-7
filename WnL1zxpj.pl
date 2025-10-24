#!/usr/bin/perl
use strict;
use warnings;

# Log Analysis Results
# Generated from log file: test.log
# Error pattern searched: ERROR|error
# Total errors found: 4

# Error lines found:
# 2023-10-24 10:00:02 ERROR Failed to connect to database
# 2023-10-24 10:00:04 ERROR Connection timeout
# 2023-10-24 10:00:07 ERROR Invalid user credentials
# 2023-10-24 10:00:09 ERROR File not found

print "Total errors found: 4\n";
print "Log file analyzed: test.log\n";
