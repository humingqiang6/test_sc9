#!/usr/bin/perl
use strict;
use warnings;
use List::Util qw(shuffle);

# Create an array with some initial values
my @array = (1..10);

print "Original array: @array\n";

# Manipulate the array: reverse, add elements, shuffle
@array = reverse @array;
print "Reversed array: @array\n";

push @array, (11..15);
print "Array after adding elements: @array\n";

@array = shuffle @array;
print "Shuffled array: @array\n";

# Generate a random filename
my $random_filename = "array_output_" . int(rand(10000)) . ".txt";

# Write the final array to the file
open my $fh, '>', $random_filename or die "Could not open file '$random_filename': $!";
print $fh "Final array: @array\n";
close $fh;

print "Array saved to $random_filename\n";