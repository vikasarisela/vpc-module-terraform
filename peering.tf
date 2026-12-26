resource "aws_vpc_peering_connection" "roboshop_to_default" {
      count = var.is_peering_required ? 1 : 0

  peer_vpc_id   = data.aws_vpc.default.id
  vpc_id        = aws_vpc.main.id
  auto_accept = true
}

resource "aws_route" "roboshop_public_subnet_to_default" {
     count = var.is_peering_required ? 1 : 0
 route_table_id = aws_route_table.frontend.id
 destination_cidr_block    = data.aws_vpc.default.cidr_block
 vpc_peering_connection_id = aws_vpc_peering_connection.roboshop_to_default[count.index].id
}

resource "aws_route" "default_to_foo" {
     count = var.is_peering_required ? 1 : 0
  route_table_id            = data.aws_vpc.default.main_route_table_id
  destination_cidr_block    = var.cidr_block
  vpc_peering_connection_id = aws_vpc_peering_connection.roboshop_to_default[count.index].id
}

# REMEMBER ROUTE IS ADDED TO ROUTE TABLE AND THAT IS ATTACHED TO SUBNETS SO CHOOSE WHICH ONE TO FLOW 