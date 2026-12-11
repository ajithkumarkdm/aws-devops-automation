#UBUNTU AMI LOOKUP
data "aws_ssm_parameter" "ubuntu_ami" {

  name = "/aws/service/canonical/ubuntu/server/24.04/stable/current/amd64/hvm/ebs-gp3/ami-id"

}

#PUBLIC EC2
resource "aws_instance" "public_ec2" {

  ami           = data.aws_ssm_parameter.ubuntu_ami.value
  instance_type = "t3.micro"

  subnet_id = aws_subnet.public_1.id

  vpc_security_group_ids = [
    aws_security_group.public_sg.id
  ]

  key_name = var.key_name

  associate_public_ip_address = true

  root_block_device {
    volume_size = 8
    volume_type = "gp3"
  }

  tags = {
    Name = "devops-public-server"
  }

}

#PRIVATE EC2
resource "aws_instance" "private_ec2" {

  ami           = data.aws_ssm_parameter.ubuntu_ami.value
  instance_type = "t3.micro"

  subnet_id = aws_subnet.private_1.id

  vpc_security_group_ids = [
    aws_security_group.private_sg.id
  ]

  key_name = var.key_name

  associate_public_ip_address = false

  root_block_device {
    volume_size = 8
    volume_type = "gp3"
  }

  tags = {
    Name = "devops-private-server"
  }

}