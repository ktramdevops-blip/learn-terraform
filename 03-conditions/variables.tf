
variable "Environment" {
  default = "dev1"
  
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
# # form_port i can mention dev.tfvars
