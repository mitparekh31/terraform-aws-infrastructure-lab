
### Terraform AWS Infrastructure Lab *(In Progress)*

**Terraform · AWS · VPC · EC2 · Security Groups · IAM · S3 · SSM Parameter Store · AWS CLI · Bash · Nginx · Linux**

A hands-on Terraform and AWS Infrastructure as Code lab focused on provisioning networking, compute, IAM security, automated server bootstrapping, and infrastructure troubleshooting.

**What I implemented:**
- Provisioned AWS VPC, public subnet, Internet Gateway, route table, and SSH/HTTP security groups using Terraform
- Deployed Ubuntu EC2 instances via dynamic AMI lookup and generated SSH key pairs with Terraform TLS resources
- Automated Nginx installation and web configuration using EC2 User Data, Bash, and Terraform `templatefile()`
- Configured EC2 IAM roles, instance profiles, and restricted S3 access tested with AWS CLI
- Practised troubleshooting Terraform configuration errors, SSH authentication, cloud-init failures, Nginx service issues, and IAM `AccessDenied` errors

[View Project →](https://github.com/mitparekh31/terraform-aws-infrastructure-lab)

---
