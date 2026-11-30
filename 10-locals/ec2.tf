resource "aws_instance" "local_demo" {
  ami           = var.ami_id
  instance_type = local.instance_type # we con't take here 'locals' ok sytaxs
  # be like this  
  vpc_security_group_ids=[
  aws_security_group.local_demo.id]

  # tags = var.ec2-tages
  tags = local.ec2_tags

}

resource "aws_security_group" "local_demo" {

  name        = "roboshop.local_demo"
  #here not posible to change the security group name right but u can use the 
  #By life cycle method its possible to create  
  #terraform will give special variabl each 
  description = "Allow TLS inbound traffic and allow outbound  traffic"
  ingress {
    from_port   = var.from_port
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }


  egress {
    from_port   = var.from_port
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

tags = {
Name="roboshop.local_demo"
}

  lifecycle {
    create_before_destroy = true
  }

}
  
  