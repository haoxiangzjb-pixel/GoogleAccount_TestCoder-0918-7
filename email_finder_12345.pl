#!/usr/bin/perl
use strict;
use warnings;

# Sample text containing email addresses
my $text = "Please contact us at support\@example.com or sales\@company.org for more information. You can also reach john.doe\@test.net or admin\@website.co.uk";

# Regular expression to find email addresses
my @emails = $text =~ /[\w\.\-]+\@[\w\.\-]+\.\w+/g;

# Print found email addresses
print "Found emails: @emails\n";

# Save emails to a file (optional)
open(my $fh, '>', 'found_emails.txt') or die "Could not open file 'found_emails.txt' $!";
foreach my $email (@emails) {
    print $fh "$email\n";
}
close $fh;

print "Emails saved to found_emails.txt\n";