variable "aws_region" {
  description = "AWS region for deployment."
  type        = string
  default     = "us-east-1"
}

variable "project_name" {
  description = "Prefix used for resource names."
  type        = string
  default     = "hospitalx"
}

variable "admin_cidr" {
  description = "CIDR block for SSH access to EC2 instances."
  type        = string
  default     = "0.0.0.0/0"
}

variable "key_pair_name" {
  description = "Existing AWS EC2 key pair name for SSH access. Leave empty to skip key association."
  type        = string
  default     = ""
}

variable "instance_type" {
  description = "EC2 instance type for frontend and backend."
  type        = string
  default     = "t3.micro"
}

variable "db_instance_class" {
  description = "RDS instance class for the MySQL database."
  type        = string
  default     = "db.t3.micro"
}

variable "db_allocated_storage" {
  description = "Allocated storage for the MySQL database in GB."
  type        = number
  default     = 20
}

variable "db_name" {
  description = "MySQL database name."
  type        = string
  default     = "hospitalx_suite"
}

variable "db_username" {
  description = "MySQL database user for the application."
  type        = string
  default     = "hospitalx_app"
}

variable "db_password" {
  description = "Optional override database password. If empty, Terraform will generate one."
  type        = string
  default     = ""
  sensitive   = true
}

variable "git_repo_url" {
  description = "Optional Git repository URL for site deployment. If provided, bootstrap scripts will attempt to clone it."
  type        = string
  default     = ""
}

variable "frontend_port" {
  description = "Port exposed by the frontend instance."
  type        = number
  default     = 80
}

variable "backend_port" {
  description = "Port exposed by the backend instance."
  type        = number
  default     = 5000
}

variable "vpc_cidr" {
  description = "CIDR block for the VPC."
  type        = string
  default     = "10.0.0.0/16"
}
