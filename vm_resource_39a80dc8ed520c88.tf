# Terraform configuration for a virtual machine
terraform {
  required_version = ">= 1.0"
  required_providers {
    # Example provider - this would be specific to your cloud provider
    # For example, AWS, Azure, GCP, etc.
  }
}

# Example virtual machine resource (using AWS as an example)
resource "aws_instance" "example_vm" {
  ami           = "ami-0c55b159cbfafe1d0"  # Amazon Linux 2 AMI (us-east-1)
  instance_type = "t2.micro"
  
  tags = {
    Name = "example-vm"
  }
}

# You would need to configure your cloud provider's credentials
# and adjust the resource type according to your specific provider
