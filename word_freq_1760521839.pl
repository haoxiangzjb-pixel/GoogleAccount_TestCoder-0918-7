#!/usr/bin/perl
use strict;
use warnings;

# Check if a filename is provided
die "Usage: $0 <filename>\n" unless @ARGV;

my $filename = shift @ARGV;

# Hash to store word frequencies
my %word_count;

# Open the file for reading
open my $fh, "<", $filename or die "Could not open file '$filename': $!\n";

# Read the file line by line
while (my $line = <$fh>) {
    chomp $line;
    # Convert to lowercase and split into words (alphanumeric characters)
    my @words = split /\W+/, lc $line;
    # Count each word
    foreach my $word (@words) {
        # Skip empty strings resulting from split
        next if $word eq "";
        $word_count{$word}++;
    }
}

# Close the file handle
close $fh;

# Print the word frequencies
print "Word frequencies in '$filename':\n";
foreach my $word (sort keys %word_count) {
    print "$word: $word_count{$word}\n";
}

