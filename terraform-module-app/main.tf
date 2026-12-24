module "dev-infra" {
    source = "./infra-app"
    env = "dev"
    bucket_name = "infra-bucket-app"
    instance_count = 1
    instance_type = "t2.micro"
    ec2_ami_id = "ami-043185b29ae38a3fc"
    hash_key = "student_id"
}

module "prod-infra" {
    source = "./infra-app"
    env = "prod"
    bucket_name = "infra-bucket-app"
    instance_count = 2
    instance_type = "t3.micro"
    ec2_ami_id = "ami-043185b29ae38a3fc"
    hash_key = "student_id"
}

module "staging-infra" {
    source = "./infra-app"
    env = "staging"
    bucket_name = "infra-bucket-app"
    instance_count = 1
    instance_type = "t3.micro"
    ec2_ami_id = "ami-043185b29ae38a3fc"
    hash_key = "student_id"
}