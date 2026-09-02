# =========================================================
# WINDOWS WEB A ADMINISTRATOR SECRET
# =========================================================

resource "aws_secretsmanager_secret" "windows_web_a_admin" {
  name        = "${var.project_name}/Windows-Web-A/Administrator"
  description = "Administrator password for ${var.project_name} Windows Web A"

  tags = {
    Name    = "${var.project_name}-Windows-Web-A-Admin"
    Purpose = "Windows Administrator Credentials"
  }
}

# =========================================================
# WINDOWS WEB B ADMINISTRATOR SECRET
# =========================================================

resource "aws_secretsmanager_secret" "windows_web_b_admin" {
  name        = "${var.project_name}/Windows-Web-B/Administrator"
  description = "Administrator password for ${var.project_name} Windows Web B"

  tags = {
    Name    = "${var.project_name}-Windows-Web-B-Admin"
    Purpose = "Windows Administrator Credentials"
  }
}