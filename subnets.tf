# =========================================================
# INTERNET ZONE
# VPC CIDR: 10.0.0.0/16
# =========================================================

# Internet Subnet - AZ-A
resource "aws_subnet" "internet_a" {
  vpc_id                  = aws_vpc.main.id
  cidr_block              = "10.0.1.0/24"
  availability_zone       = "${var.aws_region}a"
  map_public_ip_on_launch = true

  tags = {
    Name        = "${var.project_name}-Internet-A"
    Environment = var.environment
    Project     = var.project_name
    Owner       = var.owner
    ManagedBy   = "Terraform"
    Zone        = "Internet"
    AZ          = "AZ-A"
  }
}


# Internet Subnet - AZ-B
resource "aws_subnet" "internet_b" {
  vpc_id                  = aws_vpc.main.id
  cidr_block              = "10.0.2.0/24"
  availability_zone       = "${var.aws_region}b"
  map_public_ip_on_launch = true

  tags = {
    Name        = "${var.project_name}-Internet-B"
    Environment = var.environment
    Project     = var.project_name
    Owner       = var.owner
    ManagedBy   = "Terraform"
    Zone        = "Internet"
    AZ          = "AZ-B"
  }
}


# =========================================================
# INTRANET ZONE
# VPC CIDR: 100.0.0.0/16
# =========================================================

# Intranet Subnet - AZ-A
resource "aws_subnet" "intranet_a" {
  vpc_id                  = aws_vpc.main.id
  cidr_block              = "100.0.1.0/24"
  availability_zone       = "${var.aws_region}a"
  map_public_ip_on_launch = false

  tags = {
    Name        = "${var.project_name}-Intranet-A"
    Environment = var.environment
    Project     = var.project_name
    Owner       = var.owner
    ManagedBy   = "Terraform"
    Zone        = "Intranet"
    AZ          = "AZ-A"
  }
}


# Intranet Subnet - AZ-B
resource "aws_subnet" "intranet_b" {
  vpc_id                  = aws_vpc.main.id
  cidr_block              = "100.0.2.0/24"
  availability_zone       = "${var.aws_region}b"
  map_public_ip_on_launch = false

  tags = {
    Name        = "${var.project_name}-Intranet-B"
    Environment = var.environment
    Project     = var.project_name
    Owner       = var.owner
    ManagedBy   = "Terraform"
    Zone        = "Intranet"
    AZ          = "AZ-B"
  }
}


# =========================================================
# ROUTE TABLE ASSOCIATIONS
# =========================================================

# Internet subnets → Internet Route Table

resource "aws_route_table_association" "internet_a" {
  subnet_id      = aws_subnet.internet_a.id
  route_table_id = aws_route_table.internet.id
}

resource "aws_route_table_association" "internet_b" {
  subnet_id      = aws_subnet.internet_b.id
  route_table_id = aws_route_table.internet.id
}


# Intranet subnets → Intranet Route Table

resource "aws_route_table_association" "intranet_a" {
  subnet_id      = aws_subnet.intranet_a.id
  route_table_id = aws_route_table.intranet.id
}

resource "aws_route_table_association" "intranet_b" {
  subnet_id      = aws_subnet.intranet_b.id
  route_table_id = aws_route_table.intranet.id
}