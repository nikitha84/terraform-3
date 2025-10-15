resource "aws_instance" "web" {

    count = length(var.instance_names)
    ami = var.ami_id
    instance_type = "t2.micro"
   
    tags = {
        Name = var.instance_names[count.index]
    }
}