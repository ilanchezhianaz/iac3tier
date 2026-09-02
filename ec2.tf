data "aws_ssm_parameter" "windows_server_2022" {
  name = "/aws/service/ami-windows-latest/Windows_Server-2022-English-Full-Base"
}

resource "aws_instance" "web_a" {
  ami                    = data.aws_ssm_parameter.windows_server_2022.value
  instance_type          = "t3.medium"
  subnet_id              = aws_subnet.intranet_a.id
  vpc_security_group_ids = [aws_security_group.web.id]

  iam_instance_profile = aws_iam_instance_profile.ec2_ssm.name

  associate_public_ip_address = false

  metadata_options {
    http_endpoint = "enabled"
    http_tokens   = "required"
  }

  root_block_device {
    volume_type           = "gp3"
    volume_size           = 50
    encrypted             = true
    delete_on_termination = true
  }

  tags = {
    Name        = "${var.project_name}-Windows-Web-A"
    Environment = var.environment
    Project     = var.project_name
    Owner       = var.owner
    ManagedBy   = "Terraform"
    Tier        = "Web"
    OS          = "Windows Server 2022"
  }
}

resource "aws_instance" "web_b" {
  ami                    = data.aws_ssm_parameter.windows_server_2022.value
  instance_type          = "t3.medium"
  subnet_id              = aws_subnet.intranet_b.id
  vpc_security_group_ids = [aws_security_group.web.id]

  iam_instance_profile = aws_iam_instance_profile.ec2_ssm.name

  associate_public_ip_address = false

  metadata_options {
    http_endpoint = "enabled"
    http_tokens   = "required"
  }

  root_block_device {
    volume_type           = "gp3"
    volume_size           = 50
    encrypted             = true
    delete_on_termination = true
  }

  tags = {
    Name        = "${var.project_name}-Windows-Web-B"
    Environment = var.environment
    Project     = var.project_name
    Owner       = var.owner
    ManagedBy   = "Terraform"
    Tier        = "Web"
    OS          = "Windows Server 2022"
  }
}