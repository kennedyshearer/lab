# VPC
#resource "aws_vpc" "main" {
#  cidr_block = var.vpc_cidr
#
#  tags = {
#    Name        = "${var.prefix}-vpc"
#    Environment = var.environment
#  }
#}

# Subnet
module "network" {
  source = "./modules/network"

  vpc_id      = aws_vpc.main.id
  subnet_cidr = var.subnet_cidr
  prefix      = var.prefix
  environment = var.environment
}

moved {
  from = aws_subnet.app
  to   = module.network.aws_subnet.app
}

# Route Table
#resource "aws_route_table" "main" {
#  vpc_id = aws_vpc.main.id
#
#  tags = {
#    Name        = "${var.prefix}-rt"
#    Environment = var.environment
#  }
#}


# Security Group
#resource "aws_security_group" "app" {
#  name        = "${var.prefix}-web-sg"
#  description = "Lab security group"
#  vpc_id      = aws_vpc.main.id
#
#  tags = {
#    Name        = "${var.prefix}-web-sg"
#    Environment = var.environment
#  }
#}

#moved {
# from = aws_security_group.web
# to = aws_security_group.app
#}

remove {
  from = aws_route_table.main

  lifecycle {
    destroy = true
  }
}

removed {
  from = aws_vpc.main

  lifecycle {
    destroy = false
  }
}

removed {
  from = aws_subnet.app

  lifecycle {
    destroy = false
  }
}

removed {
  from = aws_security_group.app

  lifecycle {
    destroy = false
  }
}
