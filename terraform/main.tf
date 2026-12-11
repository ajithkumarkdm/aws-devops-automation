
#VPC
resource "aws_vpc" "devops_vpc" {

  cidr_block = "10.0.0.0/16"

  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name        = "devops-project-vpc"
    Environment = "dev"
    Project     = "DevOps-Automation"
  }

}

#PUBLIC SUBNET-1
resource "aws_subnet" "public_1" {

  vpc_id = aws_vpc.devops_vpc.id

  cidr_block = "10.0.1.0/24"

  availability_zone = "ap-south-1a"

  map_public_ip_on_launch = true

  tags = {
    Name = "devops-public-subnet-1"
  }

}

#PUBLIC SUBNET-2
resource "aws_subnet" "public_2" {

  vpc_id = aws_vpc.devops_vpc.id

  cidr_block = "10.0.2.0/24"

  availability_zone = "ap-south-1b"

  map_public_ip_on_launch = true

  tags = {
    Name = "devops-public-subnet-2"
  }

}

#PRIVATE SUBNET-1
resource "aws_subnet" "private_1" {

  vpc_id = aws_vpc.devops_vpc.id

  cidr_block = "10.0.3.0/24"

  availability_zone = "ap-south-1a"

  map_public_ip_on_launch = false

  tags = {
    Name = "devops-private-subnet-1"
  }

}

#PRIVATE SUBNET-2
resource "aws_subnet" "private_2" {

  vpc_id = aws_vpc.devops_vpc.id

  cidr_block = "10.0.4.0/24"

  availability_zone = "ap-south-1b"

  map_public_ip_on_launch = false

  tags = {
    Name = "devops-private-subnet-2"
  }

}

#INTERNET GATEWAY
resource "aws_internet_gateway" "devops_igw" {

  vpc_id = aws_vpc.devops_vpc.id

  tags = {
    Name = "devops-project-igw"
  }

}

#PUBLIC ROUTE TABLE
resource "aws_route_table" "public_rt" {

  vpc_id = aws_vpc.devops_vpc.id

  tags = {
    Name = "devops-public-route-table"
  }

}

#DEFAULT INTERNET ROUTE
resource "aws_route" "public_internet_route" {

  route_table_id = aws_route_table.public_rt.id

  destination_cidr_block = "0.0.0.0/0"

  gateway_id = aws_internet_gateway.devops_igw.id

}

#ASSOCIATE PUBLIC SUBNET-1
resource "aws_route_table_association" "public_1_association" {

  subnet_id = aws_subnet.public_1.id

  route_table_id = aws_route_table.public_rt.id

}

#ASSOCIATE PUBLIC SUBNET-2
resource "aws_route_table_association" "public_2_association" {

  subnet_id = aws_subnet.public_2.id

  route_table_id = aws_route_table.public_rt.id

}

#PRIVATE ROUTE TABLE
resource "aws_route_table" "private_rt" {

  vpc_id = aws_vpc.devops_vpc.id

  tags = {
    Name = "devops-private-route-table"
  }

}

# PRIVATE ROUTE TO NAT GATEWAY
resource "aws_route" "private_nat_route" {
  route_table_id         = aws_route_table.private_rt.id
  destination_cidr_block = "0.0.0.0/0"
  nat_gateway_id         = aws_nat_gateway.devops_nat.id
}

#ASSOCIATE PRIVATE SUBNET-1
resource "aws_route_table_association" "private_1_association" {

  subnet_id = aws_subnet.private_1.id

  route_table_id = aws_route_table.private_rt.id

}

#ASSOCIATE PRIVATE SUBNET-2
resource "aws_route_table_association" "private_2_association" {

  subnet_id = aws_subnet.private_2.id

  route_table_id = aws_route_table.private_rt.id

}

#PUBLIC SECURITY GROUP
resource "aws_security_group" "public_sg" {

  name        = "devops-public-sg"
  description = "Public EC2 security group"
  vpc_id      = aws_vpc.devops_vpc.id

  ingress {
    description = "SSH access"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["152.57.80.228/32"]
  }

  ingress {
    description = "HTTP access"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "devops-public-sg"
  }
}


# PRIVATE SECURITY GROUP
resource "aws_security_group" "private_sg" {

  name        = "devops-private-sg"
  description = "Private EC2 security group"
  vpc_id      = aws_vpc.devops_vpc.id

  ingress {
    description     = "SSH from public EC2"
    from_port       = 22
    to_port         = 22
    protocol        = "tcp"
    security_groups = [aws_security_group.public_sg.id]
  }

  ingress {
    description     = "Nginx from public EC2"
    from_port       = 8080
    to_port         = 8080
    protocol        = "tcp"
    security_groups = [aws_security_group.public_sg.id]
  }

    ingress {
    description     = "Custom Docker app from public EC2"
    from_port       = 8081
    to_port         = 8081
    protocol        = "tcp"
    security_groups = [aws_security_group.public_sg.id]
  }

  ingress {
  description     = "Allow Docker Compose from Public EC2"
  from_port       = 8082
  to_port         = 8082
  protocol        = "tcp"
  security_groups = [aws_security_group.public_sg.id]
}

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "devops-private-sg"
  }
}
