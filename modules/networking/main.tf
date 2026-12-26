data "aws_availability_zones" "available" {
  state = "available"
}

resource "aws_vpc" "wp_vpc" {
  cidr_block                       = var.vpc_cidr
  assign_generated_ipv6_cidr_block = true
  enable_dns_hostnames             = true

  tags = {
    Name = var.vpc_name
  }
}

resource "aws_internet_gateway" "gw_wp" {
  vpc_id = aws_vpc.wp_vpc.id

  tags = {
    Name = "gw-wp"
  }
}


resource "aws_subnet" "sn_web_a" {
  vpc_id                          = aws_vpc.wp_vpc.id
  cidr_block                      = var.sn_web_a_cidr
  map_public_ip_on_launch         = true
  ipv6_cidr_block                 = cidrsubnet(aws_vpc.wp_vpc.ipv6_cidr_block, 8, var.sn_web_a_ipv6_num)
  assign_ipv6_address_on_creation = true
  availability_zone               = data.aws_availability_zones.available.names[0]

  tags = {
    Name = var.sn_web_a
  }
}

resource "aws_subnet" "sn_db_a" {
  vpc_id            = aws_vpc.wp_vpc.id
  cidr_block        = var.sn_db_a_cidr
  availability_zone = data.aws_availability_zones.available.names[0]

  tags = {
    Name = var.sn_db_a
  }
}

resource "aws_subnet" "sn_db_b" {
  vpc_id            = aws_vpc.wp_vpc.id
  cidr_block        = var.sn_db_b_cidr
  availability_zone = data.aws_availability_zones.available.names[1]

  tags = {
    Name = var.sn_db_b
  }
}



