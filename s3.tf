resource "aws_s3_bucket" "remote_s3" {
  bucket = "varad-state-bucket"

  tags = {
    Name = "varad-state-bucket"
  }
}
