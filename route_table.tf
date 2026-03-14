resource "aws_route_table" "my-rt" {
  vpc_id = aws_vpc.main-vpc.id
  tags = {
    Name = "My-rt"
  }
}

resource "aws_route" "internet-access" {
  route_table_id = aws_route_table.my-rt.id
  destination_cidr_block = "0.0.0.0/0"
  gateway_id = aws_internet_gateway.my-igw.id
}

resource "aws_route_table_association" "associate-to-subnet" {
  subnet_id = aws_subnet.subnet-1.id
  route_table_id = aws_route_table.my-rt.id
}
