data "aws_vpc" "default" { 
  default = true
}

data "aws_subnets" "default" {
  filter { #B
    name   = "vpc-id"
    values = [data.aws_vpc.default.id] 
  }
}

data "aws_ami" "ubuntu" {
  owners      = ["099720109477"] 
  most_recent = true

  filter { #E
    name   = "virtualization-type"
    values = ["hvm"]
  }

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd/ubuntu-xenial-16.04-amd64-server-*"]
  }
}
