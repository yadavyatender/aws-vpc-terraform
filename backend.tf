# Backend configuration for remote state storage
# S3 provides strong consistency and state locking by default in modern Terraform versions
terraform {
  backend "s3" {
    bucket         = "your-terraform-state-bucket"  # Change this to your S3 bucket name
    key            = "aws-vpc-terraform/terraform.tfstate"
    region         = "us-east-1"                    # Change this to your preferred region
    encrypt        = true
  }
}