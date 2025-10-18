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

# Function to count errors in a log file
sub count_errors {
    my ($log_file) = @_;
    my $error_count = 0;
    my $warning_count = 0;
    my $critical_count = 0;
    
    open(my $fh, '<', $log_file) or die "Could not open file '$log_file': $!";
    
    while (my $line = <$fh>) {
        chomp $line;
        
        # Count different types of errors
        if ($line =~ /error/i) {
            $error_count++;
        }
        if ($line =~ /warning/i) {
            $warning_count++;
        }
        if ($line =~ /critical/i) {
            $critical_count++;
        }
    }
    
    close($fh);
    
    return ($error_count, $warning_count, $critical_count);
}

# Main program
print "Log File Error Counter\n";
print "======================\n";

# Get log file from command line argument or use default
my $log_file = $ARGV[0] || '/workspace/sample.log';

# Check if the log file exists
unless (-e $log_file) {
    print "Log file '$log_file' does not exist. Creating a sample log file...\n";
    
    # Create a sample log file for demonstration
    open(my $fh, '>', $log_file) or die "Could not create sample log file: $!";
    print $fh "2023-01-01 10:00:00 INFO Application started\n";
    print $fh "2023-01-01 10:01:00 ERROR Database connection failed\n";
    print $fh "2023-01-01 10:02:00 WARNING Low memory\n";
    print $fh "2023-01-01 10:03:00 ERROR Invalid user input\n";
    print $fh "2023-01-01 10:04:00 CRITICAL System failure\n";
    print $fh "2023-01-01 10:05:00 ERROR File not found\n";
    print $fh "2023-01-01 10:06:00 INFO Application running\n";
    close($fh);
    
    print "Sample log file created: $log_file\n";
}

# Count errors in the log file
my ($errors, $warnings, $criticals) = count_errors($log_file);

# Display results
print "\nResults for log file: $log_file\n";
print "Total Errors: $errors\n";
print "Total Warnings: $warnings\n";
print "Total Criticals: $criticals\n";
print "Total Issues: " . ($errors + $warnings + $criticals) . "\n";

# Generate random filename for the script
my $random_filename = generate_random_filename();

# Save this script to a randomly named .pl file
open(my $output_fh, '>', $random_filename) or die "Could not create file '$random_filename': $!";
open(my $input_fh, '<', __FILE__) or die "Could not read current script: $!";

while (my $line = <$input_fh>) {
    print $output_fh $line;
}

close($input_fh);
close($output_fh);

print "\nThis script has been saved to a randomly named file: $random_filename\n";
print "The script can be run again with: perl $random_filename [log_file_path]\n";