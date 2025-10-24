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
    
    # Check if log file exists
    unless (-e $log_file) {
        die "Log file '$log_file' does not exist!\n";
    }
    
    # Count errors in the log file
    open(my $fh, '<', $log_file) or die "Cannot open log file '$log_file': $!";
    
    my %error_counts = (
        'ERROR' => 0,
        'FATAL' => 0,
        'CRITICAL' => 0,
        'WARN' => 0,
        'WARNING' => 0
    );
    
    my $total_lines = 0;
    
    while (my $line = <$fh>) {
        chomp $line;
        $total_lines++;
        
        # Check for different error types
        if ($line =~ /ERROR/i) {
            $error_counts{'ERROR'}++;
        }
        if ($line =~ /FATAL/i) {
            $error_counts{'FATAL'}++;
        }
        if ($line =~ /CRITICAL/i) {
            $error_counts{'CRITICAL'}++;
        }
        if ($line =~ /WARN/i && $line !~ /WARNING/i) {  # Avoid double counting
            $error_counts{'WARN'}++;
        }
        if ($line =~ /WARNING/i) {
            $error_counts{'WARNING'}++;
        }
    }
    
    close($fh);
    
    return (\%error_counts, $total_lines);
}

# Function to create a result script with random name
sub create_result_script {
    my ($error_counts_ref, $total_lines, $log_file) = @_;
    
    my $random_filename = generate_random_filename();
    
    open(my $out_fh, '>', $random_filename) or die "Cannot create output file '$random_filename': $!";
    
    print $out_fh "#!/usr/bin/perl\n";
    print $out_fh "# Error analysis results for log file: $log_file\n";
    print $out_fh "# Generated on: " . localtime() . "\n\n";
    print $out_fh "use strict;\n";
    print $out_fh "use warnings;\n\n";
    
    print $out_fh "# Total lines processed: $total_lines\n";
    print $out_fh "my \%error_counts = (\n";
    
    for my $error_type (sort keys %$error_counts_ref) {
        print $out_fh "    '$error_type' => " . $error_counts_ref->{$error_type} . ",\n";
    }
    
    print $out_fh ");\n\n";
    
    print $out_fh "# Print results\n";
    print $out_fh "print \"Error Analysis Results for '$log_file':\\n\";\n";
    print $out_fh "for my \$error_type (sort keys \%error_counts) {\n";
    print $out_fh "    print \"\$error_type: \$error_counts{\$error_type}\\n\";\n";
    print $out_fh "}\n\n";
    
    print $out_fh "# Calculate and print error rate\n";
    print $out_fh "my \$total_errors = 0;\n";
    print $out_fh "for my \$count (values \%error_counts) {\n";
    print $out_fh "    \$total_errors += \$count;\n";
    print $out_fh "}\n";
    print $out_fh "my \$total_lines_from_analysis = $total_lines;  # Total lines from the log file\n";
    print $out_fh "my \$error_rate = \$total_lines_from_analysis > 0 ? (\$total_errors / \$total_lines_from_analysis) * 100 : 0;\n";
    print $out_fh "printf \"Total Errors: %d\\n\", \$total_errors;\n";
    print $out_fh "printf \"Error Rate: %.2f%%\\n\", \$error_rate;\n";
    
    close($out_fh);
    
    return $random_filename;
}

# Main script execution
sub main {
    print "Log File Parser and Error Counter\n";
    print "==================================\n";
    
    # Get log file path from command line or use default
    my $log_file = $ARGV[0] || '/workspace/sample.log';
    
    print "Parsing log file: $log_file\n";
    
    # Parse the log file
    my ($error_counts_ref, $total_lines) = parse_log_file($log_file);
    
    # Create a result script with random name
    my $result_filename = create_result_script($error_counts_ref, $total_lines, $log_file);
    
    print "Results saved to: $result_filename\n";
    print "Analysis complete!\n";
    
    # Print summary to console
    print "\nSummary:\n";
    print "Total lines processed: $total_lines\n";
    my $total_errors = 0;
    for my $error_type (sort keys %$error_counts_ref) {
        print "$error_type: $error_counts_ref->{$error_type}\n";
        $total_errors += $error_counts_ref->{$error_type};
    }
    my $error_rate = $total_lines > 0 ? ($total_errors / $total_lines) * 100 : 0;
    printf "Total Errors: %d\n", $total_errors;
    printf "Error Rate: %.2f%%\n", $error_rate;
}

# Run the main function
main();