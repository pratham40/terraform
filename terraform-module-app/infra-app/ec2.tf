resource "aws_key_pair" "my_key_pair" {
    key_name   = "${var.env}-infra-my-key-pair"
    public_key = file("terraform-module-app.pub")
    tags={
        Name = "my-key-pair"
        Environment = var.env
    }
}

resource "aws_default_vpc" "default_vpc" {

}

resource "aws_security_group" "my_security_group" {
    name        = "${var.env}-infra-my-security-group"
    description = "My security group"
    vpc_id      = aws_default_vpc.default_vpc.id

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

    tags = {
      Name="${var.env}-infra-app-sg"
    }
}

resource "aws_instance" "my_ec2_instance" {
  count=var.instance_count

  depends_on = [ aws_key_pair.my_key_pair,aws_security_group.my_security_group,aws_default_vpc.default_vpc ]

  key_name = aws_key_pair.my_key_pair.key_name

  security_groups = [
    aws_security_group.my_security_group.name
   ]

   instance_type = var.instance_type

   ami = var.ec2_ami_id

    root_block_device {
        volume_size = var.env=="prod"? 20:10
        volume_type = "gp3"
    }

    tags = {
      Name="${var.env}-infra-app-instance"
      Environment=var.env
    }

}