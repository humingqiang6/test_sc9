# Define a basic Terraform configuration with a public IP output

# Define the provider (using null provider for demonstration since we don't have a real infrastructure resource)
terraform {
  required_providers {
    null = {
      source  = "hashicorp/null"
      version = "~> 3.2"
    }
  }
}

provider "null" {}

# Create a null resource to simulate having an IP address
resource "null_resource" "example" {}

# Define an output for the public IP
# In a real scenario, this would come from an actual resource like aws_instance, azurerm_public_ip, etc.
output "public_ip" {
  value = "203.0.113.1"  # Placeholder IP - in real usage, this would come from an actual resource
  description = "Public IP address"
  sensitive = false
}

# If you have a real resource with a public IP, the output would look like:
# output "public_ip" {
#   value = aws_instance.example.public_ip
#   description = "Public IP address of the instance"
# }