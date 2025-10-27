# Terraform configuration for a virtual machine
terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

# Define variables
variable "instance_type" {
  description = "The type of instance to start"
  type        = string
  default     = "t3.micro"
}

variable "ami_id" {
  description = "The AMI to use for the instance"
  type        = string
  default     = "ami-0c55b159cbfafe1d0"  # Amazon Linux 2 AMI
}

# Create a virtual machine (EC2 instance)
resource "aws_instance" "example_vm" {
  ami           = var.ami_id
  instance_type = var.instance_type

  tags = {
    Name = "example-vm"
  }
}

# Output the instance ID
output "instance_id" {
  description = "The ID of the instance"
  value       = aws_instance.example_vm.id
}

# Output the public IP
output "public_ip" {
  description = "The public IP of the instance"
  value       = aws_instance.example_vm.public_ip
}