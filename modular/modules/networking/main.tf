
resource "aws_internet_gateway" "this" {
  vpc_id = var.vpc_id

  tags = merge(var.tags, {
    Name = var.internet_gateway_name
  })
}

resource "aws_route_table" "public" {
  vpc_id = var.vpc_id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.this.id
  }

  tags = merge(var.tags, {
    Name = var.route_table_name
    Tier = "public"
  })
}

resource "aws_route_table_association" "public" {
  for_each = var.subnet_ids

  subnet_id      = each.value
  route_table_id = aws_route_table.public.id
}
