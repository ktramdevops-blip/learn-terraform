
# variable "instance_type" {
#   type = string
#     default = "ami-0055977a6e828a4f4"
#   description = "AMI ID of the instance"  
# }
# for ami we can create the dynamically in the data.tf 
# # here are are creating the instance type
variable "ami_id" {
  type = string
  default ="ami-0055977a6e828a4f4" 
  description = "AMI id for the instance "
  
}
variable "instance_type" {
  type        = string
  default     = "t3.small"
  description = "Instance type of EC2"

  validation {
    condition     = contains(["t3.micro", "t3.small", "t3.medium", "t3.large"], var.instance_type)
    error_message = "Instance type must be t3.micro,t3.small,t3.medium,t3.large"
  }

}

variable "project" {
  default = "roboshop"
  
}

variable "environment" {
  default = "dev"
  
}

variable "ec2-tages" {
  default ={Name:"roboshop-dev"} 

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