# =========================================================
# EC2 SSM IAM ROLE
# =========================================================

resource "aws_iam_role" "ec2_ssm" {
  name = "${var.project_name}-EC2-SSM-Role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"

    Statement = [
      {
        Effect = "Allow"

        Principal = {
          Service = "ec2.amazonaws.com"
        }

        Action = "sts:AssumeRole"
      }
    ]
  })

  tags = {
    Name    = "${var.project_name}-EC2-SSM-Role"
    Purpose = "Systems Manager Fleet Manager"
  }
}

# =========================================================
# SYSTEMS MANAGER
# =========================================================

resource "aws_iam_role_policy_attachment" "ec2_ssm" {
  role       = aws_iam_role.ec2_ssm.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore"
}

# =========================================================
# SECRETS MANAGER ACCESS
# =========================================================

resource "aws_iam_role_policy" "ec2_secrets_manager" {
  name = "${var.project_name}-EC2-SecretsManager-Access"
  role = aws_iam_role.ec2_ssm.id

  policy = jsonencode({
    Version = "2012-10-17"

    Statement = [
      {
        Sid    = "WindowsAdministratorSecrets"
        Effect = "Allow"

        Action = [
          "secretsmanager:PutSecretValue",
          "secretsmanager:GetSecretValue"
        ]

        Resource = [
          aws_secretsmanager_secret.windows_web_a_admin.arn,
          aws_secretsmanager_secret.windows_web_b_admin.arn
        ]
      }
    ]
  })
}

# =========================================================
# EC2 INSTANCE PROFILE
# =========================================================

resource "aws_iam_instance_profile" "ec2_ssm" {
  name = "${var.project_name}-EC2-SSM-Profile"
  role = aws_iam_role.ec2_ssm.name

  tags = {
    Name    = "${var.project_name}-EC2-SSM-Profile"
    Purpose = "Systems Manager Fleet Manager"
  }
}