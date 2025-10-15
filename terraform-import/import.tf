provider "aws" {
    region= "us-east-1"
}

resource "aws_instance" "linux" {
   
}

2nd method

provider "aws" {
    region= "us-east-1"
}

import {
    id = "i-0e4db04804cc31033"
    to= aws_instance.linux
}