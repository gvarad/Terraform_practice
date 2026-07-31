variable "ec2_instance_type" {
  default = "t3.micro"
  type = string
}

variable "ec2_default_root_storage_size" {
 default = 10
 type = number
}

variable "ec2_ami_id" {
  default = "ami-0aba19e56f3eaec05"
  type = string
}

variable "env" {
  default = "prod"
  type = string
}
