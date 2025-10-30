#!/usr/bin/perl
use strict;
use warnings;
use File::Temp qw(tempfile);

# Get text input - either from command line argument (file) or use default text
my $text;
if (@ARGV && -f $ARGV[0]) {
    open(my $fh, '<', $ARGV[0]) or die "Could not open file '$ARGV[0]': $!";
    $text = do { local $/; <$fh> };
    close($fh);
} else {
    # Default sample text
    $text = "Perl is a powerful programming language. Perl is widely used for text processing.
Programming in Perl is fun. Text processing with Perl is efficient.";
}

# Create a hash to store word counts
my %word_count;

# Convert text to lowercase and split into words
my @words = split(/\s+/, lc($text));

# Count each word
foreach my $word (@words) {
    # Remove punctuation
    $word =~ s/[^\w]//g;
    
    # Skip empty strings
    next if $word eq '';
    
    $word_count{$word}++;
}

# Generate a random filename in the workspace directory
my ($fh, $filename) = tempfile(DIR => '/workspace', SUFFIX => '.txt', UNLINK => 0);
$filename =~ s|/workspace/||; # Remove directory path to just get the filename
print "Results saved to: /workspace/$filename\n";

# Write the word counts to the file
foreach my $word (sort keys %word_count) {
    print $fh "$word: $word_count{$word}\n";
}

close($fh);

print "Word counting completed. Results saved to /workspace/$filename\n";

# Print to console as well
print "\nWord counts:\n";
foreach my $word (sort keys %word_count) {
    print "$word: $word_count{$word}\n";
}