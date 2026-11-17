resource "aws_instance" "roboshop" {
  count                  = length(var.instance)
  ami                    = var.ami_id
  instance_type          = var.instance_type
  vpc_security_group_ids = [
      aws_security_group.common.id,
      aws_security_group.roboshop[count.index].id
  ]

tags = {
  #this is the instance name we can see console 10 
  # Name = "${var.project}-${var.Environment}-${var.instance[count.index].id}"
  Name = "${var.project}-${var.Environment}-${var.instance[count.index]}"
}

}

resource "aws_security_group" "common" {
  
  name        = "${var.project}-${var.Environment}-common"
  description = "A common SG for all the instance of the roboshop"

  tags = {
    Name = "${var.project}-${var.Environment}-comman"
  }


}


resource "aws_security_group" "roboshop" {
   count = 10

  name = "${var.project}-${var.Environment}-${var.instance[count.index]}"
  description = "A common SG for all the instance of the roboshop"



  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
tags = {
   name = "${var.project}-${var.Environment}-${var.instance[count.index]}"
  
}



}
