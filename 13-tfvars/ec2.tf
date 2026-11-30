resource "aws_instance" "tfvars_demo" {
  ami           = data.aws_ami.joindevops.id
  instance_type = var.instance_type
  # be like this  
  vpc_security_group_ids=[
  aws_security_group.tfvars_demo.id]

  # tags = var.ec2-tages
  tags = var.ec2_tags

}

resource "aws_security_group" "tfvars_demo" {

  name        = "roboshop.tfvars_demo-${var.environment}"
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
Name="roboshop.tfvars_demo-${var.environment}"
}

  lifecycle {
    create_before_destroy = true
  }

}
  
  