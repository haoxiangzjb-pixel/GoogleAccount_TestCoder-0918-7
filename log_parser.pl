#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# Function to generate a random filename
sub generate_random_filename {
    my $length = 8;
    my @chars = ('a'..'z', 'A'..'Z', '0'..'9');
    my $random_name = '';
    
    for (1..$length) {
        $random_name .= $chars[rand @chars];
    }
    
    return $random_name . '.pl';
}

# Function to parse log file and count errors
sub parse_log_and_count_errors {
    my ($log_file) = @_;
    my %error_counts = ();
    
    open(my $fh, '<', $log_file) or die "Cannot open log file '$log_file': $!";
    
    while (my $line = <$fh>) {
        chomp $line;
        
        # Look for common error patterns in the log line
        if ($line =~ /(?:ERROR|Error|error|FATAL|Fatal|CRITICAL|Critical|WARN|Warning|warning)/i) {
            # Extract the specific error type
            if ($line =~ /(ERROR|Error|error|FATAL|Fatal|CRITICAL|Critical|WARN|Warning|warning)/i) {
                my $error_type = $1;
                $error_counts{$error_type}++;
            }
        }
        
        # Also look for specific error codes like 404, 500, etc.
        if ($line =~ /\b(40[0-4]|40[6-9]|4[1-9][0-9]|[5-9][0-9]{2})\b/) {
            my $error_code = $1;
            $error_counts{"HTTP_$error_code"}++;
        }
    }
    
    close($fh);
    
    return %error_counts;
}

# Main script execution
sub main {
    # Check if log file is provided as argument
    if (@ARGV < 1) {
        print "Usage: $0 <log_file_path>\n";
        print "Example: $0 /path/to/your/logfile.log\n";
        exit 1;
    }
    
    my $log_file = $ARGV[0];
    
    # Check if the log file exists
    unless (-e $log_file) {
        die "Log file '$log_file' does not exist!\n";
    }
    
    print "Parsing log file: $log_file\n";
    
    # Parse the log file and count errors
    my %error_counts = parse_log_and_count_errors($log_file);
    
    # Generate a random filename for the output
    my $output_file = generate_random_filename();
    
    # Write the results to the randomly named file
    open(my $out_fh, '>', $output_file) or die "Cannot create output file '$output_file': $!";
    
    print $out_fh "#!/usr/bin/perl\n";
    print $out_fh "# Error statistics generated from log file: $log_file\n";
    print $out_fh "# Generated on: " . localtime() . "\n\n";
    print $out_fh "my \%error_statistics = (\n";
    
    for my $error_type (sort keys %error_counts) {
        print $out_fh "    '$error_type' => $error_counts{$error_type},\n";
    }
    
    print $out_fh ");\n\n";
    print $out_fh "# Total errors found: " . sum(values %error_counts) . "\n";
    print $out_fh "# Error types found: " . scalar(keys %error_counts) . "\n\n";
    print $out_fh "# Print error statistics\n";
    print $out_fh "for my \$error_type (sort keys \%error_statistics) {\n";
    print $out_fh "    print \"\$error_type: \$error_statistics{\$error_type}\\n\";\n";
    print $out_fh "}\n";
    
    close($out_fh);
    
    print "Error statistics have been saved to: $output_file\n";
    
    # Print summary to console
    print "\nSummary:\n";
    print "--------\n";
    for my $error_type (sort keys %error_counts) {
        print "$error_type: $error_counts{$error_type}\n";
    }
    print "Total errors: " . sum(values %error_counts) . "\n";
}

# Helper function to sum array values
sub sum {
    my $total = 0;
    $total += $_ for @_;
    return $total;
}

# Run the main function
main();