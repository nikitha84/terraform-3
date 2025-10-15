resource "aws_instance" "mongodb" {
    ami = var.ami_id
    instance_type = var.instance_name == "mongodb" ? "t2.micro" : "t3.small"

}

# resource "aws_instance" "terraform" {
#     ami = "ami-09c813fb71547fc4f"
#     instance_type = var.environment == "dev" ? "t3.micro" : "t3.medium"
#     vpc_security_group_ids = [aws_security_group.allow_all.id]
#     tags = {
#         Name = "terraform"
#         Terraform = "true"
#     }
# }
# variable "environment" {
#     default = "qa"
# }