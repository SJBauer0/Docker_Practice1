# ----------------------------------
#   Network for both EC2 instances
# ----------------------------------

# VPC for EC2 instances
resource "aws_vpc" "sjb-vpc" {
  cidr_block = "10.0.0.0/16"

  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name = "sjb-vpc"
  }
}

# Subnet for EC2 instances
resource "aws_subnet" "sjb-subnet" {
  vpc_id     = aws_vpc.sjb-vpc.id
  cidr_block = "10.0.1.0/24"

  # This subnet will make the instances be lauched in this AZ
  availability_zone = "us-east-1a"

  # Automatically get a Public IP
  map_public_ip_on_launch = true

  tags = {
    Name = "sjb-subnet"
  }
}

# Internet Gateway for the VPC
resource "aws_internet_gateway" "sjb-igw" {
  vpc_id = aws_vpc.sjb-vpc.id

  tags = {
    Name = "sjb-igw"
  }
}

# Route Table for the VPC
resource "aws_route_table" "sjb-rt" {
  vpc_id = aws_vpc.sjb-vpc.id

  tags = {
    Name = "sjb-rt"
  }
}

# Associate the subnet with the route table
resource "aws_route_table_association" "sjb-rt-association" {
  subnet_id      = aws_subnet.sjb-subnet.id
  route_table_id = aws_route_table.sjb-rt.id
}

# Route to allow internet access through the Internet Gateway
resource "aws_route" "internet-route" {
  route_table_id         = aws_route_table.sjb-rt.id
  destination_cidr_block = "0.0.0.0/0"
  gateway_id             = aws_internet_gateway.sjb-igw.id
}
