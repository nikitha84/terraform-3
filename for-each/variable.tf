variable "ami_id" {
    type = string
    default = "ami-09c813fb71547fc4f"
}

variable "instance_names" {
    type =map
    default = {
        mongodb ="t2.micro"
        car = "t3.small"
        web ="t2.micro"
        
    }
     
}
