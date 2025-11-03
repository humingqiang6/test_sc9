#!/usr/bin/perl
use strict;
use warnings;

# Test script to validate the log parser functionality
print "Testing log parser functionality...\n";

# Create a test log with various error patterns
open(my $fh, '>', 'test_errors.log') or die "Could not create test log: $!";
print $fh "2023-06-15 10:00:01 INFO Application started\n";
print $fh "2023-06-15 10:00:10 ERROR Connection timeout\n";
print $fh "2023-06-15 10:00:15 error: file not found\n";
print $fh "2023-06-15 10:00:20 FATAL system failure\n";
print $fh "2023-06-15 10:00:25 Critical error in module X\n";
print $fh "2023-06-15 10:00:30 ERROR Connection timeout\n";
close($fh);

print "Test log file created: test_errors.log\n";

# Run the log parser on the test file
system("perl /workspace/log_parser.pl test_errors.log");

print "Test completed.\n";