resource "aws_vpc" "main-vpc" {
  cidr_block = "10.0.0.0/16"
  tags = {
    Name = "Main-vpc"
  }
}

resource "aws_subnet" "subnet-1" {
  vpc_id = aws_vpc.main-vpc.id
  cidr_block = "10.0.1.0/24"
  availability_zone = "ap-south-1a"
  tags = {
    Name = "Public-subnet"
  }
  map_public_ip_on_launch = true
}

resource "aws_subnet" "subnet-2" {
  vpc_id = aws_vpc.main-vpc.id
  cidr_block = "10.0.2.0/24"
  availability_zone = "ap-south-1a"
  tags = {
    Name = "Private-subnet"
  }
}

resource "aws_instance" "main" {
  ami = "ami-0f559c3642608c138"
  instance_type = "t3.micro"
  vpc_security_group_ids = [aws_security_group.sg.id]
  key_name = "my-key"
  subnet_id = aws_subnet.subnet-1.id
  tags = {
    Name = "Jump-server"
  }
}

resource "aws_instance" "app" {
  ami = ""
  instance_type = "t3.micro"
  vpc_security_group_ids = [aws_security_group.sg.id]
  key_name = "my-key"
  subnet_id = aws_subnet.subnet-2
  tags = {
    Name = "Application-server"
  }
}



