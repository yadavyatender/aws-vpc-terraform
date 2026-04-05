provider "aws" {
  region = var.region

  # Best practices: Use default tags
  default_tags {
    tags = {
      Environment = var.environment
      Project     = var.project_name
      ManagedBy   = "Terraform"
    }
  }
}