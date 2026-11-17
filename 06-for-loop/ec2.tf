resource "aws_instance" "roboshop" {
  ami           = "ami-0055977a6e828a4f4"
  # instance_type = "t3.micro"
  for_each = var.instance
  instance_type=each.value.instance_type
  vpc_security_group_ids=[
    aws_security_group.common.id,
    aws_security_group.roboshop[each.key].id
  ]

  tags = {
    Name="${var.project}-${var.Environment}-${each.key}"
  
  }
  
  
}


resource "aws_security_group" "roboshop" {
  for_each = var.instance
  name        = "${var.project}-${var.Environment}-${each.key}"
  #terraform will give special vatiabl eeach 
  description = "Allow TLS inbound traffic and allow outbound  traffic"

  ingress {
    from_port   = each.value.port_no
    to_port     = each.value.port_no
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

tags = {
Name="${var.project}-${var.Environment}-${each.key}"
}

}


resource "aws_security_group" "common" {
  name        = "${var.project}-${var.Environment}-common"
  #terraform will give special vatiabl eeach 
  description = "Allow TLS inbound traffic and allow outbound  traffic"

  egress {
    from_port   = var.from_port
    to_port     = var.from_port
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

tags = {
Name="${var.project}-${var.Environment}-common"
}

}
  
  