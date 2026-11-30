
# variable "instance_type" {
#   type = string
#     default = "ami-0055977a6e828a4f4"
#   # description = "AMI ID of the instance"  
# }
# for ami we can create the dynamically in the data.tf 
# # here are are creating the instance type
variable "instance_type" {
  type        = map
  default =  {
    dev = "t3.micro"
    prod = "t3.midum"
    uat = "t3.samll"
  } 

}



variable "ec2_tags" {

  type = map
  default = {
    Name        = "roboshop-workspace_demo"
    Environment = "Dev"
    Terraform   = true
    Project     = "roboshop"
  }
}

variable "cidir" {
  type    = list
  default = ["0.0.0.0/0"]

}

variable "from_port" {
  type    = number
  default = 0

}
# form_port i can mention dev.tfvars

# variable "zone_id" {
#   default ="Z05753321WUHTGDB89CH5"
  
#   # this zone_id will get from aws console  route 53 , hosted zone details
# }

# variable "domain_name" {
#   default = "ktdevops.online"
  
# }