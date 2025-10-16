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
    return "result_$random_string.pl";
}

# Check if log file is provided as argument
if (@ARGV != 1) {
    print "Usage: $0 <log_file_path>\n";
    exit 1;
}

my $log_file = $ARGV[0];

# Check if the log file exists
unless (-e $log_file) {
    print "Error: Log file '$log_file' does not exist.\n";
    exit 1;
}

# Open the log file for reading
open(my $fh, '<', $log_file) or die "Cannot open log file '$log_file': $!";

# Initialize error count
my $error_count = 0;
my $warning_count = 0;
my $critical_count = 0;
my @error_lines = ();

# Process each line in the log file
while (my $line = <$fh>) {
    chomp $line;
    
    # Count different types of errors
    if ($line =~ /error/i) {
        $error_count++;
        push @error_lines, $line;
    }
    
    if ($line =~ /warning/i) {
        $warning_count++;
    }
    
    if ($line =~ /critical|fatal/i) {
        $critical_count++;
    }
}

close($fh);

# Generate random filename for the result
my $result_file = generate_random_filename();

# Open the result file for writing
open(my $out_fh, '>', $result_file) or die "Cannot create result file '$result_file': $!";

# Write the statistics to the result file
print $out_fh "#!/usr/bin/perl\n";
print $out_fh "# Log Analysis Results\n";
print $out_fh "# Generated from log file: $log_file\n\n";
print $out_fh "my \$log_file_analyzed = '$log_file';\n";
print $out_fh "my \$error_count = $error_count;\n";
print $out_fh "my \$warning_count = $warning_count;\n";
print $out_fh "my \$critical_count = $critical_count;\n\n";

print $out_fh "# Error lines found:\n";
print $out_fh "my \@error_lines = (\n";
foreach my $error_line (@error_lines) {
    # Escape special characters for Perl string
    $error_line =~ s/\\/\\\\/g;
    $error_line =~ s/"/\\"/g;
    print $out_fh "    \"$error_line\",\n";
}
print $out_fh ");\n\n";

print $out_fh "# Summary\n";
print $out_fh "print \"Log Analysis Summary for: \$log_file_analyzed\\n\";\n";
print $out_fh "print \"Errors found: \$error_count\\n\";\n";
print $out_fh "print \"Warnings found: \$warning_count\\n\";\n";
print $out_fh "print \"Critical issues found: \$critical_count\\n\";\n";
print $out_fh "print \"Total error lines: \" . scalar(\@error_lines) . \"\\n\";\n";
print $out_fh "\n1; # Return true for module loading\n";

close($out_fh);

print "Log analysis completed.\n";
print "Results saved to: $result_file\n";
print "Found $error_count errors, $warning_count warnings, and $critical_count critical issues.\n";