resource "aws_vpc" "main" {
  cidr_block = var.vpc_cidr

  tags = {
    Name        = "${var.prefix}-vpc"
    Environment = var.environment
  }
}

import {
  to = aws_subnet.app
  id = "subnet-0c1c31f0783d06eec"
}

resource "aws_subnet" "app" {
  vpc_id     = aws_vpc.main.id
  cidr_block = var.subnet_cidr

  tags = {
    Name        = "${var.prefix}-subnet"
    Environment = var.environment
  }
}

import {
  to = aws_security_group.main
  id = "sg-05e7042be3d1744b6"
}

resource "aws_security_group" "main" {
  name                   = "${var.prefix}-web-sg"
  description            = "Lab security group"
  vpc_id = aws_vpc.main.id

  tags = {
    Name        = "${var.prefix}-web-sg"
    Environment = var.environment 
  }
}
