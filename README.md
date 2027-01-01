# Terraform AWS EC2 & Security Group Lab

A lightweight Terraform configuration that provisions an Amazon EC2 instance (`t2.micro`) running Amazon Linux 2 in `us-east-1`, attached to a Security Group allowing SSH (`22`) and HTTP (`80`), and exports the instance's public IP address.

## Architecture & Resources

- **Provider:** AWS (`hashicorp/aws`)
- **Security Group (`aws_security_group.web_sg`):**
  - Name: `terraform-lab-sg`
  - Ingress: TCP `22` (SSH) from `0.0.0.0/0`
  - Ingress: TCP `80` (HTTP) from `0.0.0.0/0`
  - Egress: All traffic (`-1`) to `0.0.0.0/0`
  - Tags: `Name = terraform-lab-sg`, `Lab = Terraform-Lecture1`
- **EC2 Instance (`aws_instance.web_server`):**
  - AMI: `ami-0ef46b6cf044a28ae` (Amazon Linux 2, `us-east-1`)
  - Instance Type: `t2.micro`
  - Tags: `Name = terraform-lab-ec2`, `Lab = Terraform-Lecture1`
- **Outputs (`outputs.tf`):**
  - `web_server_public_ip`: Public IPv4 address of the EC2 instance.

## Project Structure

```text
.
├── main.tf
├── outputs.tf
└── README.md

# EC2-Security-Group-with-Terraform-AWS-provider-
