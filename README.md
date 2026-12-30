# Terraform AWS Infrastructure Lab

A hands-on Infrastructure as Code (IaC) project focused on provisioning, configuring, securing, and managing AWS infrastructure using Terraform.

The goal of this project is to develop practical experience with Terraform, AWS networking, compute resources, IAM, infrastructure security, state management, reusable modules, and automation.

> **Project status:** In progress — Phase 1 through Phase 6 are planned. Initial AWS infrastructure provisioning and IAM/S3 exercises have been implemented.

## Project Objectives

- Practise Infrastructure as Code using Terraform and AWS.
- Provision AWS infrastructure through reusable and maintainable configurations.
- Understand AWS networking, EC2, IAM, and S3.
- Automate EC2 configuration using User Data and Bash.
- Learn Terraform state management and infrastructure lifecycle operations.
- Implement security and cost estimation tools.
- Build scripting-based infrastructure deployment workflows.

## Technologies Used

| Technology | Purpose |
|---|---|
| Terraform | Infrastructure as Code |
| AWS | Cloud infrastructure |
| AWS VPC | Network isolation |
| AWS EC2 | Compute resources |
| AWS IAM | Identity and access management |
| AWS S3 | Object storage |
| AWS Systems Manager Parameter Store | Ubuntu AMI lookup |
| Nginx | Web server |
| Bash | Linux and infrastructure scripting |
| AWS CLI | AWS resource management |
| Git and GitHub | Version control |

## Implemented Infrastructure

### 1. AWS Networking

- Created a custom AWS VPC.
- Provisioned a public subnet.
- Configured an Internet Gateway.
- Created and associated a public route table.
- Configured security groups for SSH and HTTP traffic.

### 2. EC2 Provisioning

- Provisioned Ubuntu EC2 instances using Terraform.
- Retrieved the Ubuntu AMI dynamically through AWS Systems Manager Parameter Store.
- Configured instance types, networking, and resource tags.
- Generated an SSH key pair using Terraform TLS resources.
- Saved the private key locally using `local_sensitive_file` with restricted permissions.

### 3. EC2 User Data Automation

- Automated Nginx installation through EC2 User Data.
- Used Terraform `templatefile()` to pass dynamic application and environment values.
- Configured Nginx to start automatically.
- Deployed a custom HTML page.
- Used cloud-init logs to troubleshoot User Data execution failures.

### 4. IAM and Security

- Created an IAM role for EC2.
- Configured an IAM trust policy for EC2.
- Created a custom IAM policy.
- Attached the policy through an IAM instance profile.
- Used temporary IAM credentials instead of hardcoded AWS access keys.
- Practised least-privilege permissions and investigated IAM AccessDenied errors.

### 5. S3 Integration

- Provisioned an S3 practice bucket.
- Configured public access blocking and bucket versioning.
- Restricted EC2 access to the designated bucket.
- Tested object listing, uploading, and downloading through AWS CLI.
- Investigated denied operations caused by missing IAM permissions.

## Architecture Overview

```text
                    AWS
                     |
                    VPC
                     |
                Public Subnet
                     |
               Internet Gateway
                     |
                Route Table
                     |
                Security Group
                     |
                 EC2 Instance
                     |
              IAM Instance Profile
                     |
                Custom IAM Role
                     |
                 S3 Bucket

EC2 User Data
      |
      v
Install and Configure Nginx
      |
      v
Custom HTML Web Application
```

## Project Structure

```text
terraform-aws-infrastructure-lab/
│
├── environments/
│   ├── dev/
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   ├── outputs.tf
│   │   ├── terraform.tfvars
│   │   └── user_data.sh.tpl
│   │
│   ├── staging/
│   └── prod/
│
├── global/
│   └── backend/
│
├── modules/
│
├── scripts/
│
├── docs/
│
├── README.md
└── .gitignore
```

*The staging, production, global backend, modules, and scripts directories are reserved for upcoming project phases.*

## Getting Started

### Prerequisites

- AWS account
- Ubuntu/Linux environment
- Terraform CLI
- AWS CLI
- Git
- AWS credentials with the required infrastructure permissions

### Clone the Repository

```bash
git clone https://github.com/mitparekh31/terraform-aws-infrastructure-lab.git

cd terraform-aws-infrastructure-lab
```

### Configure AWS Credentials

Configure AWS credentials securely on your administration machine.

```bash
aws configure
```

Do not commit credentials, private keys, Terraform state files, or sensitive variable files to GitHub.

### Initialize Terraform

```bash
cd environments/dev

terraform init
```

### Format and Validate

```bash
terraform fmt -recursive
terraform validate
```

### Review Infrastructure Changes

```bash
terraform plan
```

### Provision Infrastructure

```bash
terraform apply
```

Review the proposed changes before confirming the deployment.

## Troubleshooting Experience

Practical issues investigated during this project include:

- Terraform provider configuration errors.
- Invalid Terraform resource attributes.
- Incorrect CIDR configurations.
- Sensitive output handling.
- SSH private-key path and authentication issues.
- EC2 User Data execution failures.
- Cloud-init script and shebang errors.
- Nginx installation and service troubleshooting.
- IAM role and instance-profile configuration.
- S3 AccessDenied errors caused by missing permissions.

## Project Roadmap

### Phase 1 — Terraform Intermediate Concepts
- Locals and built-in functions
- Conditional expressions
- `count` and `for_each`
- Dynamic blocks

### Phase 2 — AWS Networking and Load Balancing
- Private subnets
- Route 53 and DNS
- NAT Gateway and private routing
- Multiple Availability Zones
- Application Load Balancer

### Phase 3 — Terraform Modules and State Operations
- Reusable root and child modules
- Module inputs and outputs
- Module versioning
- Dev, staging, and production configurations
- Terraform workspaces
- Import existing AWS resources
- Resource refactoring with `moved` blocks
- State management and recovery

### Phase 4 — Remote State and Collaboration
- S3 remote backend
- S3 native state locking
- State encryption
- State backup and recovery
- Backend migration

### Phase 5 — Security and Quality Tools
- Checkov
- Trivy
- terraform-docs
- pre-commit
- Infracost

### Phase 6 — Automation and Scripting
- Bash automation
- Terraform deployment scripts
- Validation and plan automation
- Error handling
- State backup scripts
- Cleanup scripts
- Makefile integration

## Learning Approach

This project follows a practical learning approach:

1. Understand the infrastructure concept.
2. Implement it using Terraform.
3. Review the execution plan.
4. Introduce configuration or infrastructure failures.
5. Troubleshoot using Terraform, AWS CLI, and Linux.
6. Verify the infrastructure.
7. Document the implementation and troubleshooting process.

## Important Security Practices

- Never commit AWS access keys or private SSH keys.
- Keep Terraform state files out of public repositories.
- Use IAM roles and temporary credentials for EC2 access.
- Follow the principle of least privilege.
- Restrict SSH access to trusted source IP addresses.
- Enable S3 public access blocking.
- Review Terraform plans before applying or destroying resources.

## Author

**GitHub:** [mitparekh31](https://github.com/mitparekh31)

**Repository:** [Terraform AWS Infrastructure Lab](https://github.com/mitparekh31/terraform-aws-infrastructure-lab)

A practical learning project focused on building secure, reusable, and automated AWS infrastructure using Terraform.
