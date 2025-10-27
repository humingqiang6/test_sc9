#!/bin/bash

# Script to get list of processes and save to a file with random name

# Generate a random filename
random_name=$(openssl rand -hex 8)
filename="${random_name}.txt"

# Get the list of processes and save to the file
ps aux > "$filename"

echo "Process list saved to $filename"