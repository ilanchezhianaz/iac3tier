# ============================================================
# VPC
# ============================================================

output "vpc_id" {
  description = "VPC ID"
  value       = aws_vpc.main.id
}

output "vpc_cidr" {
  description = "Primary VPC CIDR"
  value       = aws_vpc.main.cidr_block
}


# ============================================================
# SUBNETS
# ============================================================

output "internet_subnet_a_id" {
  description = "Internet subnet A ID"
  value       = aws_subnet.internet_a.id
}

output "internet_subnet_b_id" {
  description = "Internet subnet B ID"
  value       = aws_subnet.internet_b.id
}

output "intranet_subnet_a_id" {
  description = "Intranet subnet A ID"
  value       = aws_subnet.intranet_a.id
}

output "intranet_subnet_b_id" {
  description = "Intranet subnet B ID"
  value       = aws_subnet.intranet_b.id
}


# ============================================================
# WINDOWS EC2
# ============================================================

output "windows_web_a_instance_id" {
  description = "Windows Web A instance ID"
  value       = aws_instance.web_a.id
}

output "windows_web_a_private_ip" {
  description = "Windows Web A private IP"
  value       = aws_instance.web_a.private_ip
}

output "windows_web_b_instance_id" {
  description = "Windows Web B instance ID"
  value       = aws_instance.web_b.id
}

output "windows_web_b_private_ip" {
  description = "Windows Web B private IP"
  value       = aws_instance.web_b.private_ip
}


# ============================================================
# IAM
# ============================================================

output "ec2_ssm_role_arn" {
  description = "EC2 SSM IAM role ARN"
  value       = aws_iam_role.ec2_ssm.arn
}

output "ec2_ssm_instance_profile" {
  description = "EC2 SSM instance profile"
  value       = aws_iam_instance_profile.ec2_ssm.name
}


# ============================================================
# SECURITY GROUPS
# ============================================================

output "alb_security_group_id" {
  description = "ALB security group ID"
  value       = aws_security_group.alb.id
}

output "web_security_group_id" {
  description = "Web security group ID"
  value       = aws_security_group.web.id
}

output "app_security_group_id" {
  description = "App security group ID"
  value       = aws_security_group.app.id
}

output "database_security_group_id" {
  description = "Database security group ID"
  value       = aws_security_group.database.id
}

output "vpc_endpoint_security_group_id" {
  description = "VPC endpoint security group ID"
  value       = aws_security_group.vpc_endpoint.id
}


# ============================================================
# SECRETS MANAGER
# ============================================================

output "windows_web_a_admin_secret_name" {
  description = "Secrets Manager secret for Windows Web A Administrator"
  value       = aws_secretsmanager_secret.windows_web_a_admin.name
}

output "windows_web_a_admin_secret_arn" {
  description = "Secrets Manager ARN for Windows Web A Administrator"
  value       = aws_secretsmanager_secret.windows_web_a_admin.arn
}

output "windows_web_b_admin_secret_name" {
  description = "Secrets Manager secret for Windows Web B Administrator"
  value       = aws_secretsmanager_secret.windows_web_b_admin.name
}

output "windows_web_b_admin_secret_arn" {
  description = "Secrets Manager ARN for Windows Web B Administrator"
  value       = aws_secretsmanager_secret.windows_web_b_admin.arn
}


# ============================================================
# VPC ENDPOINT
# ============================================================

output "secretsmanager_endpoint_id" {
  description = "Secrets Manager VPC endpoint ID"
  value       = aws_vpc_endpoint.secretsmanager.id
}