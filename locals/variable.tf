variable "ami_id" {
    type = string
    default = "ami-09c813fb71547fc4f"
}

variable "instance_names" {
    type =list
    default = ["mongodb", "cart"]
}
