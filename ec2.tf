resource "aws_instance" "creating_instacne" {
 ami = "ami-09c813fb71547fc4f"
 instance_type = "t2.small"
 vpc_security_group_ids = [ aws_security_group.example.id ]
 
 tags = {
    Name = "terraform"
    terraform="true"
  }
}
 resource "aws_security_group" "example" {

  egress {
    from_port        = 0
    to_port          = 0
    protocol         = "-1"
    cidr_blocks      = ["0.0.0.0/0"]
  }

   ingress {
    from_port        = 0
    to_port          = 0
    protocol         = "-1"
    cidr_blocks      = ["0.0.0.0/0"]
  }
  tags = {
    Name = "terraform_sg_group"
    terraform="true"
  }
 }
