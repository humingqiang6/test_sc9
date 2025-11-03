#!/usr/bin/perl
use strict;
use warnings;

# Log Analysis Results
# Generated from log file: sample.log

# Statistics
my $total_errors = 3;
my $total_warnings = 3;
my $total_infos = 4;

# Error details
my @errors = (
    "2023-10-01 10:06:45 ERROR Failed to connect to database",
    "2023-10-01 10:08:30 ERROR Connection timeout",
    "2023-10-01 10:11:22 ERROR Invalid user credentials",
);

print "Log Analysis Results:\n";
print "Total Errors: $total_errors\n";
print "Total Warnings: $total_warnings\n";
print "Total Info: $total_infos\n";
print "Errors found: " . scalar(@errors) . "\n";
