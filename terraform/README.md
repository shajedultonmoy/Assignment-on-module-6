# Terraform Deployment for HospitalX Suite

This directory contains Terraform configuration to provision a 3-tier AWS deployment for HospitalX Suite.

Architecture created by this configuration:
- VPC with public and private subnets
- Public EC2 instance for the frontend
- Public EC2 instance for the backend (restricted inbound access)
- Private AWS RDS MySQL instance for the database
- Security groups scoped to frontend, backend, and database tiers

## Usage

1. Install Terraform 1.5+.
2. Configure AWS credentials in your environment, e.g. `AWS_ACCESS_KEY_ID` and `AWS_SECRET_ACCESS_KEY`.
3. Change into the Terraform directory:

   ```bash
   cd terraform
   ```

4. Initialize Terraform:

   ```bash
   terraform init
   ```

5. Review the plan:

   ```bash
   terraform plan -var-file="terraform.tfvars"
   ```

6. Apply the configuration:

   ```bash
   terraform apply -var-file="terraform.tfvars"
   ```

## Notes

- The RDS password is generated automatically unless `db_password` is provided.
- The EC2 bootstrap scripts are minimal; use the `git_repo_url` variable if you want Terraform to clone a repository at instance startup.
- Replace `admin_cidr` with a restricted CIDR range for SSH access instead of `0.0.0.0/0`.
- The frontend and backend instances are currently placed in public subnets. Backend access is limited to the frontend security group and admin SSH.

## Recommended next steps

- Add a bastion host or VPN for more secure admin access.
- Add an application load balancer if you need a more resilient frontend/backend architecture.
- Use ACM and CloudFront for HTTPS and CDN delivery of the React frontend.
