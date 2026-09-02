# =========================================================
# INTERNET SUBNET A
# =========================================================

resource "aws_subnet" "internet_a" {
  vpc_id                  = aws_vpc.main.id
  cidr_block              = "10.0.1.0/24"
  availability_zone       = "${var.aws_region}a"
  map_public_ip_on_launch = true

  tags = {
    Name = "${var.project_name}-Internet-A"
    Tier = "Internet"
    AZ   = "${var.aws_region}a"
  }
}

# =========================================================
# INTERNET SUBNET B
# =========================================================

resource "aws_subnet" "internet_b" {
  vpc_id                  = aws_vpc.main.id
  cidr_block              = "10.0.2.0/24"
  availability_zone       = "${var.aws_region}b"
  map_public_ip_on_launch = true

  tags = {
    Name = "${var.project_name}-Internet-B"
    Tier = "Internet"
    AZ   = "${var.aws_region}b"
  }
}

# =========================================================
# INTRANET SUBNET A
# =========================================================

resource "aws_subnet" "intranet_a" {
  vpc_id                  = aws_vpc.main.id
  cidr_block              = "100.0.1.0/24"
  availability_zone       = "${var.aws_region}a"
  map_public_ip_on_launch = false

  depends_on = [
    aws_vpc_ipv4_cidr_block_association.secondary
  ]

  tags = {
    Name = "${var.project_name}-Intranet-A"
    Tier = "Intranet"
    AZ   = "${var.aws_region}a"
  }
}

# =========================================================
# INTRANET SUBNET B
# =========================================================

resource "aws_subnet" "intranet_b" {
  vpc_id                  = aws_vpc.main.id
  cidr_block              = "100.0.2.0/24"
  availability_zone       = "${var.aws_region}b"
  map_public_ip_on_launch = false

  depends_on = [
    aws_vpc_ipv4_cidr_block_association.secondary
  ]

  tags = {
    Name = "${var.project_name}-Intranet-B"
    Tier = "Intranet"
    AZ   = "${var.aws_region}b"
  }
}