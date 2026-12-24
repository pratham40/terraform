resource "aws_s3_bucket" "remote_aws_s3_bucket" {
  bucket = "pratham-remote-bucket-17392"

  tags = {
    Name = "My bucket"
  }
}
