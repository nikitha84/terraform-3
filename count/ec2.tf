resource "aws_instance" "terraform" {
    count = 2
    ami = var.ami_id
    instance_type= var.instance_type
    vpc_security_group_ids = [aws_security_group.allow_all.id]
    
    tags = var.tags
}

resource "aws_security_group" "allow_all" {
    name = var.sg_name

    ingress {
        from_port = var.ingress_from_port
        to_port = var.ingress_from_port
        protocol = var.protocol
        cidr_blocks= var.cidr_blocks
    }

    egress {
        from_port = var.ingress_from_port
        to_port = var.ingress_from_port
        protocol = "-1"
        cidr_blocks= var.cidr_blocks
    }

    tags = {
        Name = "allow-all"
    }
}