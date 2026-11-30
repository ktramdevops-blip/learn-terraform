variable "instance_type" {
  default = "t3.micro"
}

variable "sg_ids" {
  type = list
  
}
variable "project" {
  
}

variable "environment" {
  
}
# component for which resource u are going to create 
variable "copmponent" {
  
}

#if want extra tags we go with below ec2_tags
variable "ec2_tags" {
  default = {} #this is optional
    }
    

