# Terra-code

Terraform Multi-Environment AWS Infrastructure
📌 Overview

This project demonstrates Infrastructure as Code (IaC) using Terraform to provision and manage AWS infrastructure for multiple environments (Dev & Prod).

The configuration follows real-world DevOps best practices including:

Environment-based variable management
Remote backend configuration
Modular infrastructure structure
Secure networking setup
Reusable and scalable design

🏗 Infrastructure Components
This Terraform project provisions:

Custom VPC
Public Subnet
Internet Gateway
Route Tables & Associations
Security Groups
EC2 Instances (environment-specific)
Output values for automation

The infrastructure is fully parameterized using variables and environment-specific .tfvars files.

📂 Repository Structure
backend.tf          → Remote state configuration
provider.tf         → AWS provider configuration
variables.tf        → Input variable definitions
vpc.tf              → VPC and networking resources
security-group.tf   → Security group configuration
ec2.tf              → EC2 instance provisioning
outputs.tf          → Output values
dev.tfvars          → Development environment variables
prod.tfvars         → Production environment variables
🔁 Multi-Environment Strategy

This project supports separate environments using .tfvars files:

dev.tfvars
prod.tfvars

This enables:

✔ Different instance types per environment
✔ Different CIDR blocks
✔ Different tags and naming conventions
✔ Environment isolation

Example deployment:

terraform init
terraform plan -var-file="dev.tfvars"
terraform apply -var-file="dev.tfvars"

To deploy production:

terraform plan -var-file="prod.tfvars"
terraform apply -var-file="prod.tfvars"
🧠 Key Terraform Concepts Demonstrated

Infrastructure as Code (IaC)

Variable-driven configuration
Remote backend configuration
Resource dependency management
Output exposure for automation
Environment-based provisioning

🔐 Security Considerations

SSH private keys are managed outside version control
Sensitive values handled via variables
Security Groups restrict unnecessary public access
Backend state configuration separated
⚠ Note: Private key files should not be committed to Git repositories in production setups.

🎯 Real-World Use Case

This project simulates provisioning infrastructure for:
Development testing environments
Production-ready infrastructure
CI/CD pipeline-based infrastructure automation
Cloud environment bootstrapping
