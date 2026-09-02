variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "ap-southeast-1"
}

variable "project_name" {
  description = "Project name"
  type        = string
  default     = "3Tier"
}

variable "environment" {
  description = "Environment name"
  type        = string
  default     = "POC"
}

variable "owner" {
  description = "Resource owner"
  type        = string
  default     = "Ilan"
}

variable "vpc_cidr" {
  description = "Primary VPC CIDR"
  type        = string
  default     = "10.0.0.0/16"
}

variable "secondary_vpc_cidr" {
  description = "Secondary VPC CIDR"
  type        = string
  default     = "100.0.0.0/16"
}