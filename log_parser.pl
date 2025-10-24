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

# Check if log file is provided as argument
if (@ARGV < 1) {
    print "Usage: $0 <log_file> [error_pattern]\n";
    print "Example: $0 /path/to/logfile.txt\n";
    print "Default error pattern is 'ERROR' or 'error'\n";
    exit 1;
}

my $log_file = $ARGV[0];
my $error_pattern = $ARGV[1] || 'ERROR|error';

# Check if log file exists
unless (-e $log_file) {
    print "Error: Log file '$log_file' does not exist!\n";
    exit 1;
}

# Open and read the log file
open(my $fh, '<', $log_file) or die "Could not open file '$log_file': $!";

my $error_count = 0;
my @error_lines = ();

while (my $line = <$fh>) {
    chomp $line;
    # Check if line contains the error pattern (case insensitive)
    if ($line =~ /$error_pattern/i) {
        $error_count++;
        push @error_lines, $line;
    }
}

close($fh);

# Generate random filename for the output script
my $output_filename = generate_random_filename();

# Create the output Perl script
open(my $out_fh, '>', $output_filename) or die "Could not create file '$output_filename': $!";

print $out_fh "#!/usr/bin/perl\n";
print $out_fh "use strict;\n";
print $out_fh "use warnings;\n\n";

print $out_fh "# Log Analysis Results\n";
print $out_fh "# Generated from log file: $log_file\n";
print $out_fh "# Error pattern searched: $error_pattern\n";
print $out_fh "# Total errors found: $error_count\n\n";

print $out_fh "# Error lines found:\n";
foreach my $error_line (@error_lines) {
    print $out_fh "# $error_line\n";
}

print $out_fh "\nprint \"Total errors found: $error_count\\n\";\n";
print $out_fh "print \"Log file analyzed: $log_file\\n\";\n";

close($out_fh);

print "Log analysis completed!\n";
print "Total errors found: $error_count\n";
print "Results saved to: $output_filename\n";

if (@error_lines) {
    print "First few errors:\n";
    for my $i (0..min(4, $#error_lines)) {
        print "  $error_lines[$i]\n";
    }
    if (@error_lines > 5) {
        print "  ... and " . (@error_lines - 5) . " more error lines\n";
    }
} else {
    print "No errors found in the log file.\n";
}

sub min {
    my ($a, $b) = @_;
    return $a < $b ? $a : $b;
}