#!/usr/bin/perl
use strict;
use warnings;

# This script finds email addresses in a given string using a regular expression.

my $text = 'Contact us at support@example.com or sales@company.org for more info. Invalid: @.com';

# Regular expression to match an email address.
# It looks for:
# - One or more word characters, dots, hyphens, or underscores (\w, \., \-, \_)
# - Followed by an '@' symbol
# - Followed by one or more word characters, dots, or hyphens
# - Must end with a word character (to avoid trailing dots).
my $email_regex = qr/[\w\.\-\_]+\@[\w\.\-]+\w/;

# Find all matches in the text.
my @emails = $text =~ /$email_regex/g;

print "Found emails:\n";
foreach my $email (@emails) {
    print " - $email\n";
}