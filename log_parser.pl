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
    return "log_stats_$random_string.pl";
}

# Function to parse log file and count errors
sub parse_log_file {
    my ($log_file) = @_;
    
    # Check if log file exists
    unless (-e $log_file) {
        print "Error: Log file '$log_file' does not exist.\n";
        return;
    }
    
    # Open log file for reading
    open(my $fh, '<', $log_file) or die "Could not open file '$log_file': $!";
    
    my $error_count = 0;
    my $warning_count = 0;
    my $info_count = 0;
    my @error_lines = ();
    
    # Parse each line in the log file
    while (my $line = <$fh>) {
        chomp $line;
        
        # Count different types of log entries
        if ($line =~ /ERROR|error|Error/) {
            $error_count++;
            push @error_lines, $line;
        } elsif ($line =~ /WARNING|warning|Warning/) {
            $warning_count++;
        } elsif ($line =~ /INFO|info|Info/) {
            $info_count++;
        }
    }
    
    close($fh);
    
    # Prepare the statistics content
    my $stats_content = "#!/usr/bin/perl\n";
    $stats_content .= "use strict;\n";
    $stats_content .= "use warnings;\n\n";
    $stats_content .= "# Log file analysis results\n";
    $stats_content .= "my \$log_file = '$log_file';\n";
    $stats_content .= "my \$error_count = $error_count;\n";
    $stats_content .= "my \$warning_count = $warning_count;\n";
    $stats_content .= "my \$info_count = $info_count;\n\n";
    $stats_content .= "# Error entries found:\n";
    $stats_content .= "my \@error_lines = (\n";
    
    foreach my $error_line (@error_lines) {
        $stats_content .= "    \"" . escape_string($error_line) . "\",\n";
    }
    $stats_content .= ");\n\n";
    $stats_content .= "# Print statistics\n";
    $stats_content .= "print \"Log file: \$log_file\\n\";\n";
    $stats_content .= "print \"Total errors: \$error_count\\n\";\n";
    $stats_content .= "print \"Total warnings: \$warning_count\\n\";\n";
    $stats_content .= "print \"Total info: \$info_count\\n\";\n";
    $stats_content .= "print \"Errors found: \" . scalar(\@error_lines) . \"\\n\";\n\n";
    $stats_content .= "# Function to process errors\n";
    $stats_content .= "sub process_errors {\n";
    $stats_content .= "    foreach my \$error (\@error_lines) {\n";
    $stats_content .= "        print \"ERROR: \$error\\n\";\n";
    $stats_content .= "    }\n";
    $stats_content .= "}\n\n";
    $stats_content .= "# Call the function if this script is run directly\n";
    $stats_content .= "if (\$0 eq __FILE__) {\n";
    $stats_content .= "    process_errors();\n";
    $stats_content .= "}\n";
    
    # Generate a random filename for the output
    my $output_filename = generate_random_filename();
    
    # Write the statistics to the output file
    open(my $out_fh, '>', $output_filename) or die "Could not create file '$output_filename': $!";
    print $out_fh $stats_content;
    close($out_fh);
    
    print "Log analysis complete!\n";
    print "Statistics saved to: $output_filename\n";
    print "Total errors found: $error_count\n";
    print "Total warnings found: $warning_count\n";
    print "Total info entries found: $info_count\n";
}

# Helper function to escape special characters in strings
sub escape_string {
    my ($str) = @_;
    $str =~ s/\\/\\\\/g;  # Escape backslashes
    $str =~ s/"/\\"/g;    # Escape double quotes
    return $str;
}

# Main execution
if (@ARGV < 1) {
    print "Usage: $0 <log_file_path>\n";
    print "This script parses a log file and counts error occurrences.\n";
    print "Results are saved to a randomly named Perl file.\n";
    exit 1;
}

my $log_file = $ARGV[0];
parse_log_file($log_file);