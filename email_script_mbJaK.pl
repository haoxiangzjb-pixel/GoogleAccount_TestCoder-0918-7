use strict;
use warnings;

# Using single quotes to avoid interpolation issues
my $text = q{Please contact us at support@example.com or sales@company.org for more information.};

my @emails = $text =~ /[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}/g;

print "Found emails: @emails\n";
