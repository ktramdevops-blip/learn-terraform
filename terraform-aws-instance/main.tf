resource "aws_instance" "main" {
  ami           = "ami-0055977a6e828a4f4"
  instance_type = var.instance_type #"t3.micro" defined in the variables
  vpc_security_group_ids=var.sg_ids # "lsit" category defined in variables 

  tags = merge(
    var.ec2_tags, # not defiene in variables as of now it is optioanl
    local.common_tags,  # common_tags inside key values not bind anything
    {
        Name = "${var.project}-${var.environment}-${var.copmponent}"#roboshop-dev-mongodb
    }
  )
}
#this instance is common for all ok we can name is as "aws"
