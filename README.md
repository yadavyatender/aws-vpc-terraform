# AWS VPC Terraform Module

This Terraform configuration creates a complete AWS VPC infrastructure with best practices for security and scalability.

## Files Overview

- `main.tf` - Main configuration calling the VPC module
- `variables.tf` - Variable definitions with defaults
- `terraform.tfvars.example` - Example configuration file (copy and customize)
- `outputs.tf` - Output definitions
- `backend.tf` - S3 backend configuration for state management
- `providers.tf` - AWS provider configuration
- `terraform.tf` - Terraform version and provider requirements
- `modules/vpc/` - Reusable VPC module
- `README.md` - This documentation

## Architecture

The module creates:
- 1 VPC with DNS support enabled
- 1 Internet Gateway (IGW)
- 1 Public subnet
- 3 Private subnets across multiple availability zones
- 1 Regional NAT Gateway (shared across all private subnets)
- Public and private route tables with proper routing
- Security groups for different access patterns
- VPC Flow Logs for monitoring

## Features

### Security Best Practices
- VPC Flow Logs enabled for network monitoring
- Security groups with least privilege access
- Private subnets for internal resources
- NAT Gateway for outbound internet access from private subnets
- No direct internet access for private subnets

### Scalability
- Modular design with separate route tables per private subnet
- Support for multiple availability zones
- Configurable CIDR blocks and names

## Usage

1. **Initialize Terraform:**
   ```bash
   ..\terraform.bat init
   ```

2. **Review the plan:**
   ```bash
   ..\terraform.bat plan
   ```

3. **Apply the configuration:**
   ```bash
   terraform apply
   ```

## Backend Configuration

The configuration uses S3 for remote state storage. S3 provides strong consistency and state locking by default in modern Terraform versions.

### Setup Steps
1. **Create an S3 bucket:**
   ```bash
   aws s3 mb s3://your-terraform-state-bucket --region us-east-1
   ```

2. **Update `backend.tf`** with your actual bucket name and region.

**Note:** For local development, comment out the backend block to use local state.

## Quick Start

**Option 1: Automated Setup (Recommended)**
```bash
# Run the setup script - it will guide you through the process
setup.bat
```

**Option 2: Manual Setup**
1. **Copy the example configuration:**
   ```bash
   cp terraform.tfvars.example terraform.tfvars
   ```

2. **Customize your values:**
   - Edit `terraform.tfvars` with your specific requirements
   - Update region, VPC CIDR, subnet names, etc.

3. **Deploy:**
   ```bash
   ..\terraform.bat init
   ..\terraform.bat plan
   ..\terraform.bat apply
   ```

**Note:** Use `..\terraform.bat` from the `aws-vpc-terraform` directory, or add `C:\terraform` to your system PATH for global access.

### Optional: Add Terraform to System PATH

To use Terraform from any directory:

1. **Right-click "This PC" → Properties → Advanced system settings**
2. **Click "Environment Variables"**
3. **Under "System variables", find "Path" and click "Edit"**
4. **Click "New" and add: `C:\terraform`**
5. **Click OK and restart your terminal**

After this setup, you can use `terraform` directly from any directory.

## Customization

The easiest way to customize your VPC is by editing the `terraform.tfvars` file. This file contains all configurable parameters with sensible defaults.

### Available Configuration Options

| Variable | Description | Example |
|----------|-------------|---------|
| `region` | AWS region | `"us-west-2"` |
| `environment` | Environment name | `"prod"` |
| `project_name` | Project identifier | `"my-app"` |
| `vpc_name` | VPC name | `"production-vpc"` |
| `vpc_cidr` | VPC CIDR block | `"10.1.0.0/16"` |
| `public_subnet_name` | Public subnet name | `"dmz-subnet"` |
| `public_subnet_cidr` | Public subnet CIDR | `"10.1.1.0/24"` |
| `private_subnet_names` | List of private subnet names | `["app-subnet", "db-subnet", "cache-subnet"]` |
| `private_subnet_cidrs` | List of private subnet CIDRs | `["10.1.10.0/24", "10.1.20.0/24", "10.1.30.0/24"]` |
| `availability_zones` | List of AZs | `["us-west-2a", "us-west-2b", "us-west-2c"]` |

### Example terraform.tfvars for Production

```hcl
region = "us-west-2"
environment = "prod"
project_name = "ecommerce-platform"

vpc_name = "prod-vpc"
vpc_cidr = "10.0.0.0/16"

public_subnet_name = "prod-public-subnet"
public_subnet_cidr = "10.0.1.0/24"

private_subnet_names = ["prod-app-subnet", "prod-db-subnet", "prod-cache-subnet"]
private_subnet_cidrs = ["10.0.10.0/24", "10.0.20.0/24", "10.0.30.0/24"]
availability_zones = ["us-west-2a", "us-west-2b", "us-west-2c"]
```

### Advanced Usage

You can also override variables directly on the command line:
```bash
terraform apply -var="environment=staging" -var="vpc_cidr=192.168.0.0/16"
```

Or use multiple tfvars files for different environments:
```bash
terraform apply -var-file="terraform.tfvars" -var-file="prod.tfvars"
```

## Security Groups

The module creates three security groups:

1. **Default SG**: Basic egress-only group
2. **Public SG**: Allows HTTP, HTTPS, and SSH from anywhere
3. **Private SG**: Allows all traffic from within the VPC

## Outputs

The module outputs important resource IDs that you can use in other Terraform configurations:

- VPC ID and CIDR
- Subnet IDs
- Gateway IDs
- Route table IDs
- Security group IDs

## Cost Considerations

- NAT Gateway: ~$0.045/hour + data transfer costs
- VPC Flow Logs: ~$0.50/GB of logs ingested
- Consider disabling flow logs in development environments to reduce costs

## Prerequisites

- AWS CLI configured with appropriate permissions
- Terraform >= 1.0
- AWS provider ~> 5.0