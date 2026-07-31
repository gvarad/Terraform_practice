#resource "aws_key_pair" "my_key" {
# key_name = "${var.env}-infra-app"
#  public_key = file(medpharm-erp.pub)
#  tags = {
#  Environment = var.env
# }
#}

resource "aws_default_vpc" "default" {

}

resource "aws_security_group" "my_sg" {
 name = "${var.env}-infra-app-sg"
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

 tags = {
 Name = "${var.env}-infra-app-sg"
 }
}

 resource "aws_instance" "my_instance" {
  count = var.instance_count

 depends_on = [ aws_security_group.my_sg ]
 key_name = "medpharm-erp"
 vpc_security_group_ids = [aws_security_group.my_sg.id] 
 instance_type = var.instance_type
 ami = var.ec2_ami_id
 root_block_device {
  volume_type = "gp3"
  volume_size = var.env == "prod" ? 20 : 10
 }

 tags = {
   Name = "${var.env}-infra-app-ec2"
   Environment = var.env
 }
}
