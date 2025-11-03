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
        print "Error: Log file '$log_file' does not exist!\n";
        return;
    }
    
    my $error_count = 0;
    my $warning_count = 0;
    my $info_count = 0;
    my @error_lines = ();
    
    open(my $fh, '<', $log_file) or die "Cannot open file '$log_file': $!";
    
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
    
    # Generate random filename
    my $output_file = generate_random_filename();
    
    # Write the statistics to the output file
    open(my $out_fh, '>', $output_file) or die "Cannot open output file '$output_file': $!";
    
    print $out_fh "#!/usr/bin/perl\n";
    print $out_fh "use strict;\n";
    print $out_fh "use warnings;\n\n";
    
    print $out_fh "# Log Analysis Results\n";
    print $out_fh "# Generated from log file: $log_file\n\n";
    
    print $out_fh "# Statistics\n";
    print $out_fh "my \$total_errors = $error_count;\n";
    print $out_fh "my \$total_warnings = $warning_count;\n";
    print $out_fh "my \$total_infos = $info_count;\n\n";
    
    print $out_fh "# Error details\n";
    print $out_fh "my \@errors = (\n";
    foreach my $error (@error_lines) {
        print $out_fh "    \"" . escape_string($error) . "\",\n";
    }
    print $out_fh ");\n\n";
    
    print $out_fh "print \"Log Analysis Results:\\n\";\n";
    print $out_fh "print \"Total Errors: \$total_errors\\n\";\n";
    print $out_fh "print \"Total Warnings: \$total_warnings\\n\";\n";
    print $out_fh "print \"Total Info: \$total_infos\\n\";\n";
    print $out_fh "print \"Errors found: \" . scalar(\@errors) . \"\\n\";\n";
    
    close($out_fh);
    
    print "Log analysis completed.\n";
    print "Statistics saved to: $output_file\n";
    print "Total errors found: $error_count\n";
    print "Total warnings found: $warning_count\n";
    print "Total info messages found: $info_count\n";
}

# Function to escape special characters in strings
sub escape_string {
    my ($str) = @_;
    $str =~ s/\\/\\\\/g;  # Escape backslashes
    $str =~ s/"/\\"/g;    # Escape quotes
    return $str;
}

# Main execution
if (@ARGV < 1) {
    print "Usage: $0 <log_file_path>\n";
    print "Example: $0 /path/to/your/logfile.log\n";
    exit 1;
}

my $log_file = $ARGV[0];
parse_log_file($log_file);