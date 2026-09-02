# =========================================================
# S3 GATEWAY ENDPOINT
# =========================================================

resource "aws_vpc_endpoint" "s3" {
  vpc_id            = aws_vpc.main.id
  service_name      = "com.amazonaws.${var.aws_region}.s3"
  vpc_endpoint_type = "Gateway"

  route_table_ids = [
    aws_route_table.intranet.id
  ]

  tags = {
    Name    = "${var.project_name}-S3-Endpoint"
    Service = "S3"
  }
}

# =========================================================
# SSM INTERFACE ENDPOINT
# =========================================================

resource "aws_vpc_endpoint" "ssm" {
  vpc_id            = aws_vpc.main.id
  service_name      = "com.amazonaws.${var.aws_region}.ssm"
  vpc_endpoint_type = "Interface"
  subnet_ids = [
    aws_subnet.intranet_a.id,
    aws_subnet.intranet_b.id
  ]
  security_group_ids  = [aws_security_group.vpc_endpoint.id]
  private_dns_enabled = true

  tags = {
    Name    = "${var.project_name}-SSM-Endpoint"
    Service = "SSM"
  }
}

# =========================================================
# SSM MESSAGES INTERFACE ENDPOINT
# =========================================================

resource "aws_vpc_endpoint" "ssmmessages" {
  vpc_id            = aws_vpc.main.id
  service_name      = "com.amazonaws.${var.aws_region}.ssmmessages"
  vpc_endpoint_type = "Interface"
  subnet_ids = [
    aws_subnet.intranet_a.id,
    aws_subnet.intranet_b.id
  ]
  security_group_ids  = [aws_security_group.vpc_endpoint.id]
  private_dns_enabled = true

  tags = {
    Name    = "${var.project_name}-SSMMessages-Endpoint"
    Service = "SSMMessages"
  }
}

# =========================================================
# EC2 MESSAGES INTERFACE ENDPOINT
# =========================================================

resource "aws_vpc_endpoint" "ec2messages" {
  vpc_id            = aws_vpc.main.id
  service_name      = "com.amazonaws.${var.aws_region}.ec2messages"
  vpc_endpoint_type = "Interface"
  subnet_ids = [
    aws_subnet.intranet_a.id,
    aws_subnet.intranet_b.id
  ]
  security_group_ids  = [aws_security_group.vpc_endpoint.id]
  private_dns_enabled = true

  tags = {
    Name    = "${var.project_name}-EC2Messages-Endpoint"
    Service = "EC2Messages"
  }
}

# =========================================================
# SECRETS MANAGER INTERFACE ENDPOINT
# =========================================================

resource "aws_vpc_endpoint" "secretsmanager" {
  vpc_id            = aws_vpc.main.id
  service_name      = "com.amazonaws.${var.aws_region}.secretsmanager"
  vpc_endpoint_type = "Interface"
  subnet_ids = [
    aws_subnet.intranet_a.id,
    aws_subnet.intranet_b.id
  ]
  security_group_ids  = [aws_security_group.vpc_endpoint.id]
  private_dns_enabled = true

  tags = {
    Name    = "${var.project_name}-SecretsManager-Endpoint"
    Service = "SecretsManager"
  }
}