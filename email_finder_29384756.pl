#!/usr/bin/perl
use strict;
use warnings;

# Regular expression to match email addresses
my $email_regex = qr/\b[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Z|a-z]{2,}\b/;

# Example text with email addresses
my $text = 'Contact us at support@example.com or sales@company.org for more information. 
            You can also reach John at john.doe@gmail.com or admin@website.net.';

# Find all email addresses in the text
my @emails = $text =~ /($email_regex)/g;

print "Found email addresses:\n";
foreach my $email (@emails) {
    print "$email\n";
}

# Alternative: Reading from a file
print "\nSearching in a file:\n";
if (@ARGV) {
    my $filename = $ARGV[0];
    if (open(my $fh, '<', $filename)) {
        my $content = do { local $/; <$fh> };
        my @file_emails = $content =~ /($email_regex)/g;
        print "Emails found in $filename:\n";
        foreach my $email (@file_emails) {
            print "$email\n";
        }
        close($fh);
    } else {
        warn "Could not open file $filename: $!";
    }
}