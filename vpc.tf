resource "aws_vpc" "main" {
  cidr_block       = var.cidr_block
  instance_tenancy = "default"

  tags = merge(var.vpc_tags,local.common_tags, {
    Name = "${local.common_name_suffix}-main-vpc"
  })
}

resource "aws_internet_gateway" "gw" {
  vpc_id = aws_vpc.main.id

   tags = merge(var.igw_tags,local.common_tags, {
    Name = "${local.common_name_suffix}-igw"
  })
}

resource "aws_subnet" "frontend" {
  count = length(var.public_subnet_cidr)
  vpc_id     = aws_vpc.main.id
  cidr_block = var.public_subnet_cidr[count.index]
  availability_zone = local.azs[count.index]
  map_public_ip_on_launch = true

  tags = merge(var.private_subnet_tags,local.common_tags, {
    Name = "${local.common_name_suffix}--frontend-${local.azs[count.index]}"
  })
}

resource "aws_subnet" "backend" {
  count = length(var.backend_subnet_cidr)
  vpc_id     = aws_vpc.main.id
  cidr_block = var.backend_subnet_cidr[count.index]
  availability_zone = local.azs[count.index]
 

  tags = merge(var.backend_subnet_tags,local.common_tags, {
    Name = "${local.common_name_suffix}--backend-${local.azs[count.index]}"
  })
}

resource "aws_subnet" "database" {
  count = length(var.database_subnet_cidr)
  vpc_id     = aws_vpc.main.id
  cidr_block = var.database_subnet_cidr[count.index]
  availability_zone = local.azs[count.index]
 

  tags = merge(var.database_subnet_tags,local.common_tags, {
    Name = "${local.common_name_suffix}-database-${local.azs[count.index]}"
  })
}

#  Public Route Table
resource "aws_route_table" "frontend" {
  vpc_id = aws_vpc.main.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.gw.id
  
  }

  tags = merge(var.frontend_route_table_tags,local.common_tags, {
    Name = "${local.common_name_suffix}-public"
  })
}

# Attach the route table to your public subnet(s)
resource "aws_route_table_association" "frontend" {
  count = length(var.public_subnet_cidr)
  subnet_id      = aws_subnet.frontend[count.index].id
  route_table_id = aws_route_table.frontend.id
} 



# resource "aws_nat_gateway" "this" {
#   allocation_id = aws_eip.nat.id
#   subnet_id     = aws_subnet.frontend[0].id

#   tags = {
#     Name = "${local.common_name_suffix}-NAT"
#   }
#     depends_on = [aws_internet_gateway.gw]

# }

# resource "aws_eip" "nat" {
#   domain = "vpc"

#   tags = {
#     Name = "${local.common_name_suffix}-EIP"
#   }
# }


#  Backend Route Table

resource "aws_route_table" "backend" {
  vpc_id = aws_vpc.main.id

  # route {
  # cidr_block    = "0.0.0.0/0"
  # nat_gateway_id = aws_nat_gateway.this.id
  # }
   tags = merge(var.backend_route_table_tags,local.common_tags, {
    Name = "${local.common_name_suffix}-public"
  })
}

# Attach the route table to your public subnet(s)
resource "aws_route_table_association" "backend" {
  count = length(var.backend_subnet_cidr)
  subnet_id      = aws_subnet.backend[count.index].id
  route_table_id = aws_route_table.backend.id
} 


#  Database Route Table

resource "aws_route_table" "database" {
  vpc_id = aws_vpc.main.id

  # route {
  # cidr_block    = "0.0.0.0/0"    # destination
  # nat_gateway_id = aws_nat_gateway.this.id   #target
  # }
   tags = merge(var.database_route_table_tags,local.common_tags, {
    Name = "${local.common_name_suffix}-public"
  })
}

# Attach the route table to your public subnet(s)
resource "aws_route_table_association" "database" {
  count = length(var.database_subnet_cidr)
  subnet_id      = aws_subnet.database[count.index].id
  route_table_id = aws_route_table.database.id
} 





