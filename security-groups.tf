# =========================================================
# VPC ENDPOINT SECURITY GROUP
# =========================================================

resource "aws_security_group" "vpc_endpoint" {
  name        = "${var.project_name}-VPC-Endpoint-SG"
  description = "Allow HTTPS traffic to VPC interface endpoints"
  vpc_id      = aws_vpc.main.id

  ingress {
    description = "HTTPS from Intranet-A"
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["100.0.1.0/24"]
  }

  ingress {
    description = "HTTPS from Intranet-B"
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["100.0.2.0/24"]
  }

  egress {
    description = "Allow outbound traffic"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name    = "${var.project_name}-VPC-Endpoint-SG"
    Purpose = "VPC Interface Endpoints"
  }
}

# =========================================================
# ALB SECURITY GROUP
# =========================================================

resource "aws_security_group" "alb" {
  name        = "${var.project_name}-ALB-SG"
  description = "Security group for Application Load Balancer"
  vpc_id      = aws_vpc.main.id

  ingress {
    description = "HTTP from Internet"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "HTTPS from Internet"
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    description = "Allow outbound traffic"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "${var.project_name}-ALB-SG"
    Tier = "LoadBalancer"
  }
}

# =========================================================
# WEB TIER SECURITY GROUP
# =========================================================

resource "aws_security_group" "web" {
  name        = "${var.project_name}-Web-SG"
  description = "Security group for Windows Web Tier"
  vpc_id      = aws_vpc.main.id

  ingress {
    description     = "HTTP from ALB"
    from_port       = 80
    to_port         = 80
    protocol        = "tcp"
    security_groups = [aws_security_group.alb.id]
  }

  ingress {
    description     = "HTTPS from ALB"
    from_port       = 443
    to_port         = 443
    protocol        = "tcp"
    security_groups = [aws_security_group.alb.id]
  }

  egress {
    description = "Allow outbound traffic"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "${var.project_name}-Web-SG"
    Tier = "Web"
    OS   = "Windows Server 2022"
  }
}

# =========================================================
# APP TIER SECURITY GROUP
# =========================================================

resource "aws_security_group" "app" {
  name        = "${var.project_name}-App-SG"
  description = "Security group for Application Tier"
  vpc_id      = aws_vpc.main.id

  ingress {
    description     = "Application traffic from Web Tier"
    from_port       = 8080
    to_port         = 8080
    protocol        = "tcp"
    security_groups = [aws_security_group.web.id]
  }

  egress {
    description = "Allow outbound traffic"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "${var.project_name}-App-SG"
    Tier = "Application"
  }
}

# =========================================================
# DATABASE SECURITY GROUP
# =========================================================

resource "aws_security_group" "database" {
  name        = "${var.project_name}-Database-SG"
  description = "Security group for Database Tier"
  vpc_id      = aws_vpc.main.id

  ingress {
    description     = "MySQL from Application Tier"
    from_port       = 3306
    to_port         = 3306
    protocol        = "tcp"
    security_groups = [aws_security_group.app.id]
  }

  egress {
    description = "Allow outbound traffic"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "${var.project_name}-Database-SG"
    Tier = "Database"
  }
}