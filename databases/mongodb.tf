resource "aws_spot_instance_request" "mongodb" {
  ami                           = data.aws_ami.ami.id
  instance_type                 = "t3.micro"
  vpc_security_group_ids        = ["sg-0d00b6b80c9e9b60c"]
  wait_for_fulfillment          = true
  tags                          = {
    Name                        = "mongodb-${var.ENV}"
  }
}


resource "aws_security_group" "allow_mongodb" {
  name                          = "allow_mongodb_${var.ENV}"
  description                   = "allow_mongodb_${var.ENV}"
  vpc_id                        = aws_vpc.main.id

  ingress = [
    {
      description      = "TLS from VPC"
      from_port        = 443
      to_port          = 443
      protocol         = "tcp"
      cidr_blocks      = [aws_vpc.main.cidr_block]
      ipv6_cidr_blocks = [aws_vpc.main.ipv6_cidr_block]
    }
  ]

  egress = [
    {
      from_port        = 0
      to_port          = 0
      protocol         = "-1"
      cidr_blocks      = ["0.0.0.0/0"]
      ipv6_cidr_blocks = ["::/0"]
    }
  ]

  tags = {
    Name = "allow_tls"
  }
}