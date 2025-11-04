#!/bin/bash

# Initialize Terraform
terraform init

# Apply the configuration (this will create the resources)
terraform apply -auto-approve

# Get the public IP from Terraform output
public_ip=$(terraform output -raw public_ip)

# Generate a random filename
random_filename=$(mktemp --suffix=.txt)

# Save the public IP to the random filename
echo "$public_ip" > "$random_filename"

echo "Public IP saved to: $random_filename"
echo "Public IP: $public_ip"

# Optionally, list the file to verify
ls -la "$random_filename"
cat "$random_filename"