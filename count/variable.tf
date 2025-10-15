variable "ami_id" {
    type = string
    default = "ami-09c813fb71547fc4f"
}

variable "instance_type" {
    type = string
    default = "t2.micro"
}

variable "tags" {
    type = map
    default = {
        Name = "Terraform"
        Terraform = "true"
        Project = "joindevops"
        Environment = "dev"
    }
}
variable "sg_name" {
    type = string
    default = "allow_all"
    description = "security group to attach instances"
}

variable "ingress_from_port" {
    type = string
    default = "0"
}

variable "ingress_to_port" {
    type = string
    default = "0"
}
variable "cidr_blocks" {
    type = list
    default = ["0.0.0.0/0"]
}
variable "protocol" {
    type = string
    default = "-1"
}

variable "egress_from_port" {
    type = string
    default = "0"
}

variable "egress_to_port" {
    type = string
    default = "0"
}
variable "instances" {
    default = [ "mongodb", "redis", ]
}
