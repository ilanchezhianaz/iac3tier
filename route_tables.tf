# =========================================================
# INTERNET ROUTE TABLE
# =========================================================

resource "aws_route_table" "internet" {
  vpc_id = aws_vpc.main.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.main.id
  }

  tags = {
    Name = "${var.project_name}-Internet-RT"
    Tier = "Internet"
  }
}

# =========================================================
# INTERNET SUBNET A
# =========================================================

resource "aws_route_table_association" "internet_a" {
  subnet_id      = aws_subnet.internet_a.id
  route_table_id = aws_route_table.internet.id
}

# =========================================================
# INTERNET SUBNET B
# =========================================================

resource "aws_route_table_association" "internet_b" {
  subnet_id      = aws_subnet.internet_b.id
  route_table_id = aws_route_table.internet.id
}

# =========================================================
# INTRANET ROUTE TABLE
# =========================================================

resource "aws_route_table" "intranet" {
  vpc_id = aws_vpc.main.id

  tags = {
    Name = "${var.project_name}-Intranet-RT"
    Tier = "Intranet"
  }
}

# =========================================================
# INTRANET SUBNET A
# =========================================================

resource "aws_route_table_association" "intranet_a" {
  subnet_id      = aws_subnet.intranet_a.id
  route_table_id = aws_route_table.intranet.id
}

# =========================================================
# INTRANET SUBNET B
# =========================================================

resource "aws_route_table_association" "intranet_b" {
  subnet_id      = aws_subnet.intranet_b.id
  route_table_id = aws_route_table.intranet.id
}