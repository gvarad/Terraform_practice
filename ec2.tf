#resource "aws_key_pair" "my_key" {
# key_name = "medpharm-erp"
  #}

resource "aws_default_vpc" "default" {

}

resource "aws_security_group" "my_sg" {
 name = "automante-sg"
 description = "This will add a Tf generated SG"
 vpc_id = "vpc-0de131257f38ac1ce"
 
 #inbound rules
 ingress {
   from_port = 22
   to_port = 22
   protocol = "tcp"
   cidr_blocks = ["0.0.0.0/0"]
 }

 ingress {
   from_port = 80
   to_port = 80
   protocol = "tcp"
   cidr_blocks = ["0.0.0.0/0"]
 }

 ingress {
   from_port = 8000
   to_port = 8000
   protocol = "tcp"
   cidr_blocks = ["0.0.0.0/0"]
 }

 ingress {
   from_port = 80
   to_port = 80
   protocol = "tcp"
   cidr_blocks = ["0.0.0.0/0"]
  }

 #outbound rules
 egress {
   from_port = 0
   to_port = 0
   protocol = "-1"
   cidr_blocks = ["0.0.0.0/0"]
   description = "All access opened"
 }
}
 resource "aws_instance" "my_instance" {
 for_each = tomap ({
   Ubuntu-server-micro = "t3.micro"
   Ubuntu-server-c7ilarge = "c7i-flex.large"

 })

 depends_on = [ aws_security_group.my_sg ]
 key_name = "medpharm-erp"
 vpc_security_group_ids = [aws_security_group.my_sg.id] 
 instance_type = each.value
 ami = var.ec2_ami_id
 user_data = file("install_nginx.sh")
 #count = 3
 root_block_device {
  volume_type = "gp3"
  volume_size = var.env == "prod" ? 20 : var.ec2_default_root_storage_size
 }

 tags = {
   Name = each.key
   Environment = var.env
 }
}


