variable "aws_instance_type" {
  default = "t2.micro"
  type    = string
}

variable "aws_root_block_device_volume_size_default" {
  default = "8"
  type    = number
}

variable "aws_ami" {
  default = "ami-043185b29ae38a3fc"
  type    = string
} 


variable "env" {
  default = "production"
  type    = string
}

variable "aws_environment_production_root_block_device_volume_size" {
  default = "20"
  type    = number
}