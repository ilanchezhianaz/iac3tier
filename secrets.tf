# ============================================================
# Secrets Manager - Windows Web A Administrator Credentials
# ============================================================

resource "random_password" "windows_web_a_admin" {
  length           = 20
  special          = true
  override_special = "!@#$%^&*()-_=+"
}

resource "aws_secretsmanager_secret" "windows_web_a_admin" {
  name        = "3Tier/Windows-Web-A/Administrator"
  description = "Administrator password for 3Tier Windows Web A"

  tags = {
    Name        = "3Tier-Windows-Web-A-Admin"
    Project     = "3Tier"
    Environment = "POC"
    Owner       = "Ilan"
    Purpose     = "Windows Administrator Credentials"
    ManagedBy   = "Terraform"
  }
}

resource "aws_secretsmanager_secret_version" "windows_web_a_admin" {
  secret_id = aws_secretsmanager_secret.windows_web_a_admin.id

  secret_string = jsonencode({
    username = "Administrator"
    password = random_password.windows_web_a_admin.result
  })
}


# ============================================================
# Secrets Manager - Windows Web B Administrator Credentials
# ============================================================

resource "random_password" "windows_web_b_admin" {
  length           = 20
  special          = true
  override_special = "!@#$%^&*()-_=+"
}

resource "aws_secretsmanager_secret" "windows_web_b_admin" {
  name        = "3Tier/Windows-Web-B/Administrator"
  description = "Administrator password for 3Tier Windows Web B"

  tags = {
    Name        = "3Tier-Windows-Web-B-Admin"
    Project     = "3Tier"
    Environment = "POC"
    Owner       = "Ilan"
    Purpose     = "Windows Administrator Credentials"
    ManagedBy   = "Terraform"
  }
}

resource "aws_secretsmanager_secret_version" "windows_web_b_admin" {
  secret_id = aws_secretsmanager_secret.windows_web_b_admin.id

  secret_string = jsonencode({
    username = "Administrator"
    password = random_password.windows_web_b_admin.result
  })
}