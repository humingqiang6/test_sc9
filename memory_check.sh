#!/bin/bash

# Script to check system memory usage and save to a randomly named file

# Get memory usage information
memory_info=$(free -h)

# Create a random filename
random_name="memory_usage_$(date +%s%N | cut -c1-10).txt"

# Save memory information to the randomly named file
echo "Memory Usage Information - $(date)" > "$random_name"
echo "" >> "$random_name"
echo "$memory_info" >> "$random_name"

echo "Memory usage information saved to: $random_name"
cat "$random_name"