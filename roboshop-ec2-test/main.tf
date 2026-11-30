
module "ec2" {
  source = "../terraform-aws-instance"
  project = "roboshop"
  environment = "dev"
  copmponent = "mongodb"
  sg_ids = ["sg-0d51c774b78ef16cc"]
}
