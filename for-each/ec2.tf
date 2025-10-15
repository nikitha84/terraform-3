resource "aws_instance" "web" {
    for_each = var.instance_names
    #count = length(var.instance_names)
    ami = var.ami_id
    instance_type = each.value
   
    tags = {
        Name = each.key
    }
}

output "instance_info" {
    value = aws_instance.web
}