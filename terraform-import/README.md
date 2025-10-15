EX: I was created a server in aws. And i want integrate with terraform, get back into terraform code in statefile

1. Give privder info
2. give resource infor

terraform init
terraform import aws_instance.linux <linux server id>

then state file will be crreated

2nd method
=============

1. Give privder info
2. give resource infor in imoprt command
3. run init
4.generate resource file
- $terraform plan -generate-config-out = resource.tf
 copy resource file & paste tf file
 run:
 $ terraform import aws_instance.linux <id>

then state file will be crreated

