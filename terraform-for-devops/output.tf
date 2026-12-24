# output "ec2_public_ip" {
#   value = aws_instance.my_terraform_aws_ec2_instance[*].public_ip
# }

# output "ec2_private_ip" {
#   value = aws_instance.my_terraform_aws_ec2_instance[*].private_ip
# }

# output "ec2_instance_dns_name" {
#   value = aws_instance.my_terraform_aws_ec2_instance[*].public_dns
# }


output "ec2_instance_public_ip" {

  value = [
    for ip in aws_instance.my_terraform_aws_ec2_instance : ip.public_ip
  ]
  
}


output "ec2_instance_private_ip" {

  value = [
    for ip in aws_instance.my_terraform_aws_ec2_instance : ip.private_ip
  ]
  
}

output "ec2_instance_dns_name" {

  value = [
    for ip in aws_instance.my_terraform_aws_ec2_instance : ip.public_dns
  ]
  
}