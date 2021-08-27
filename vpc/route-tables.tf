resource "aws_route_table" "public" {
  vpc_id                  = aws_vpc.main.id

  route                   = []

  tags                    = {
    Name                  = "${var.ENV}-public-rt"
  }
}


resource "aws_route_table" "private" {
  vpc_id                  = aws_vpc.main.id

  route                   = []

  tags                    = {
    Name                  = "${var.ENV}-private-rt"
  }
}
