#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# Function to generate a random filename
sub generate_random_filename {
    my $length = 10;
    my @chars = ('a'..'z', 'A'..'Z', '0'..'9');
    my $random_string = '';
    for (1..$length) {
        $random_string .= $chars[rand @chars];
    }
    return $random_string . ".pl";
}

# Function to count errors in log file
sub count_errors {
    my ($log_file) = @_;
    open(my $fh, '<', $log_file) or die "Could not open file '$log_file': $!";
    
    my %error_count = ();
    my $total_errors = 0;
    
    while (my $line = <$fh>) {
        chomp $line;
        # Look for lines containing ERROR
        if ($line =~ /ERROR/) {
            $total_errors++;
            
            # Extract the error message part (after timestamp and "ERROR")
            if ($line =~ /\s+ERROR\s+(.+)/) {
                my $error_msg = $1;
                $error_count{$error_msg}++;
            } else {
                # If we can't extract specific error message, count the whole line
                $error_count{$line}++;
            }
        }
    }
    
    close($fh);
    
    return (\%error_count, $total_errors);
}

# Main script
my $log_file = $ARGV[0] || 'sample.log';

if (!-e $log_file) {
    die "Log file '$log_file' does not exist!";
}

my ($error_count_ref, $total_errors) = count_errors($log_file);
my %error_count = %$error_count_ref;

# Generate a random filename
my $random_filename = generate_random_filename();

# Write the results to the random-named Perl file
open(my $out_fh, '>', $random_filename) or die "Could not create output file '$random_filename': $!";

print $out_fh "#!/usr/bin/perl\n";
print $out_fh "# Log Analysis Results\n";
print $out_fh "# Generated from log file: $log_file\n\n";
print $out_fh "# Total ERROR occurrences: $total_errors\n\n";
print $out_fh "# Error breakdown:\n";

foreach my $error (sort keys %error_count) {
    print $out_fh "# $error_count{$error} occurrence(s): $error\n";
}

close($out_fh);

print "Log analysis completed.\n";
print "Results saved to: $random_filename\n";
print "Total errors found: $total_errors\n";

if (%error_count) {
    print "\nError breakdown:\n";
    foreach my $error (sort keys %error_count) {
        print "$error_count{$error} occurrence(s): $error\n";
    }
} else {
    print "No errors found in the log file.\n";
}

print "\n";