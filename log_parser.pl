#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# Function to generate a random filename
sub generate_random_filename {
    my $length = 8;
    my @chars = ('a'..'z', 'A'..'Z', '0'..'9');
    my $random_string = '';
    for (1..$length) {
        $random_string .= $chars[rand @chars];
    }
    return $random_string . ".pl";
}

# Function to parse log file and count errors
sub parse_log_file {
    my ($log_file) = @_;
    my %error_counts = ();
    
    open(my $fh, '<', $log_file) or die "Cannot open log file '$log_file': $!";
    
    while (my $line = <$fh>) {
        chomp $line;
        
        # Look for common error patterns in the log line
        if ($line =~ /error|ERROR|Error|exception|EXCEPTION|Exception|fail|FAIL|Fail|warning|WARNING|Warning/i) {
            # Extract the specific error type (word after error pattern)
            if ($line =~ /(error|ERROR|Error|exception|EXCEPTION|Exception|fail|FAIL|Fail|warning|WARNING|Warning)\s+([a-zA-Z]+)/i) {
                my $error_type = lc($2);
                $error_counts{$error_type}++;
            } else {
                # If no specific error type found, just count as general error
                $error_counts{"general"}++;
            }
        }
    }
    
    close($fh);
    
    return %error_counts;
}

# Main script
if (@ARGV < 1) {
    print "Usage: $0 <log_file_path>\n";
    exit 1;
}

my $log_file = $ARGV[0];

# Check if log file exists
unless (-e $log_file) {
    print "Log file '$log_file' does not exist.\n";
    exit 1;
}

# Parse the log file
my %error_counts = parse_log_file($log_file);

# Generate a random filename
my $random_filename = generate_random_filename();

# Write the results to the random-named Perl script
open(my $out_fh, '>', $random_filename) or die "Cannot create output file '$random_filename': $!";

print $out_fh "#!/usr/bin/perl\n";
print $out_fh "use strict;\n";
print $out_fh "use warnings;\n\n";

print $out_fh "# Error statistics generated from log file: $log_file\n";
print $out_fh "# Generated on: " . localtime() . "\n\n";

print $out_fh "# Error counts:\n";
for my $error_type (sort keys %error_counts) {
    print $out_fh "# $error_type: $error_counts{$error_type}\n";
}

print $out_fh "\n# You can use this script to access error statistics\n";
print $out_fh "my \%error_stats = (\n";
for my $error_type (sort keys %error_counts) {
    print $out_fh "    '$error_type' => $error_counts{$error_type},\n";
}
print $out_fh ");\n\n";

print $out_fh "# Print summary\n";
print $out_fh "print \"Error Summary for $log_file:\\n\";\n";
print $out_fh "for my \$error (sort keys \%error_stats) {\n";
print $out_fh "    print \"\$error: \$error_stats{\$error}\\n\";\n";
print $out_fh "}\n\n";

print $out_fh "# Total errors\n";
my $total_errors = 0;
$total_errors += $_ for values %error_counts;
print $out_fh "print \"Total errors found: $total_errors\\n\";\n";

close($out_fh);

print "Log parsing completed. Results saved to '$random_filename'\n";

# Print summary to console
print "\nError Summary:\n";
for my $error_type (sort keys %error_counts) {
    print "$error_type: $error_counts{$error_type}\n";
}
print "Total errors found: $total_errors\n";