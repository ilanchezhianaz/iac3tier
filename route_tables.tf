# Internet Zone Route Table
resource "aws_route_table" "internet" {
  vpc_id = aws_vpc.main.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.main.id
  }

  tags = {
    Name        = "${var.project_name}-Internet-RT"
    Environment = var.environment
    Project     = var.project_name
    Owner       = var.owner
    ManagedBy   = "Terraform"
    Zone        = "Internet"
    Purpose     = "Public Internet Zone"
  }
}


# Intranet Zone Route Table
resource "aws_route_table" "intranet" {
  vpc_id = aws_vpc.main.id

  tags = {
    Name        = "${var.project_name}-Intranet-RT"
    Environment = var.environment
    Project     = var.project_name
    Owner       = var.owner
    ManagedBy   = "Terraform"
    Zone        = "Intranet"
    Purpose     = "Private Intranet Zone"
  }
}