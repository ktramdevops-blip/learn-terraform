resource "aws_instance" "conditions" {
  ami                    = var.ami_id
  instance_type          = var.Environment == "dev" ? "t3.large" : "t3.medium"
  vpc_security_group_ids = [aws_security_group.conditions.id]
  tags                   = var.ec2_tags
}


resource "aws_security_group" "conditions" {
  name        = "conditions"
  description = "Allow TLS inbound traffic and allow outbound  traffic"

  ingress {
    from_port   = var.from_port
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = var.cidir
  }


  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }


  tags = {
    Name = "roboshop-conditions"
  }

}
