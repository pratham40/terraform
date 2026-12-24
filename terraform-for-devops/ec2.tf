resource "aws_key_pair" "my_key_pair" {
  key_name   = "terra-ec2-key"
  public_key = file("terra-key.pub")

}


resource "aws_default_vpc" "default_my_vpc" {

}

resource "aws_security_group" "my_security_group" {
  name        = "my-security-group"
  description = "My security group for initialize ec2 instance using terraform"
  vpc_id      = aws_default_vpc.default_my_vpc.id
  tags = {
    "terraform-ec2-key" = "ec2-terraform"
  }

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "Allow SSH access from anywhere"
  }

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "Allow HTTP access from anywhere"
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
    description = "Allow all outbound traffic"
  }
}

resource "aws_instance" "my_terraform_aws_ec2_instance" {

  # count = 2

  depends_on = [ aws_key_pair.my_key_pair,aws_security_group.my_security_group,aws_default_vpc.default_my_vpc ]

  for_each = {

    terraform-ec2-micro = "t2.micro",
    terraform-ec2-small = "t2.small"
   
  }

  key_name = aws_key_pair.my_key_pair.key_name
  security_groups = [
    aws_security_group.my_security_group.name
  ]
  # instance_type = "t2.micro"
  instance_type = each.value
  ami           = "ami-043185b29ae38a3fc"
  root_block_device {
    volume_type = "gp3"
    # volume_size = var.aws_root_block_device_volume_size_default
    volume_size = var.env == "production" ? var.aws_environment_production_root_block_device_volume_size : var.aws_root_block_device_volume_size_default
  }
  tags = {
    # Name = "my-terraform-ec2-instance"
    Name = each.key
  }

  user_data = file("install_nginx.sh")
}
