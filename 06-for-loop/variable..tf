
variable "instances" {
  default = {
    project="roboshop"
    Environment="dev"
    Terraform="true"
    
  }
  
}

variable "project" {
  default = "roboshop"
  
}
variable "Environment" {
  default = "dev"
  
}


variable "ami_id" {
  type = string
    default = "ami-0055977a6e828a4f4"
  description = "AMI ID of the instance"
}

# # here are are creating the instance type
variable "instance_type" {
  type        = string
  default     = "t3.micro"
  description = "Instance type of EC2"

  validation {
    condition     = contains(["t3.micro", "t3.small", "t3.medium", "t3.large"], var.instance_type)
    error_message = "Instance type must be t3.micro,t3.small,t3.medium,t3.large"
  }

}

variable "instance" {
  
  type=map
  default = {
    mongodb={
      instance_type="t3.micro"
      port_no=27017
    },
    redis={
      instance_type="t3.micro"
       port_no=6379

    },

#Here keys monogodb, redis here fontend is not as key so we get 0

#     mysql={
#          instance_type="t3.small"
#          port_no=3306
#     },
#     rabbitmq={
#  instance_type="t3.samll"
#      port_no=5672
#     },

#      catalogue={
#  instance_type="t3.medium"
#      port_no=8080
#     },

#          user={
#  instance_type="t3.small"
#      port_no=8080
#     },

#              cart={
#  instance_type="t3.medium"
#      port_no=8080
#     },
#              shipping={
#  instance_type="t3.medium"
#      port_no=8080
#     },

#                  payment={
#  instance_type="t3.small"
#      port_no=8080
#     },
                frontend={
 instance_type="t3.micro"
     port_no=80
    },
  }
  
  # default = ["mongodb","redis","mysql","rabbitmq","catalogue","user","cart","shipping",
  # "payment","frontend"]


}
variable "ec2_tags" {

  type = map(any)
  default = {
    Name        = "roboshop-conditions"
    Environment = "Dev"
    Terraform   = true
    Project     = "roboshop"
    Component   = "mongodb"
  }
}

variable "cidir" {
  type    = list(any)
  default = ["0.0.0.0/0"]

}

variable "from_port" {
  type    = number
  default = 0

}
# form_port i can mention dev.tfvars

variable "zone_id" {
  default ="Z05753321WUHTGDB89CH5"
  
  # this zone_id will get from aws console  route 53 , hosted zone details
}

variable "domain_name" {
  default = "ktdevops.online"
  
}