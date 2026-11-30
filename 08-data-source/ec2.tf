resource "aws_instance" "data_source" {
  ami           = data.aws_ami.joindevops.id
  instance_type = var.instance_type
  vpc_security_group_ids=[
    aws_security_group.data_source.id]

  tags=var.ec2_tags  
}

resource "aws_security_group" "data_source" {
  name        = "roboshop.data_source-demo"
  #terraform will give special vatiabl eeach 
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
Name="roboshop.data_source-demo"
}

}
  
  