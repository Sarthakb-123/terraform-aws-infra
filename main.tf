# --- VPC ---
resource "aws_vpc" "main_vpc" {
  cidr_block = var.vpc_cidr
  tags = {
    Name = "sarthak-vpc"
  }
}

# --- Subnet ---
resource "aws_subnet" "main_subnet" {
  vpc_id                  = aws_vpc.main_vpc.id
  cidr_block              = var.subnet_cidr
  availability_zone       = "us-east-1a"
  map_public_ip_on_launch = true

  tags = {
    Name = "sarthak-subnet"
  }
}


# --- Internet Gateway ---
resource "aws_internet_gateway" "main_igw" {
  vpc_id = aws_vpc.main_vpc.id

  tags = {
    Name = "sarthak-igw"
  }
}

# --- Route Table ---
resource "aws_route_table" "main_route_table" {
  vpc_id = aws_vpc.main_vpc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.main_igw.id
  }

  tags = {
    Name = "sarthak-route-table"
  }
}

# --- Route Table Association ---
resource "aws_route_table_association" "main_assoc" {
  subnet_id      = aws_subnet.main_subnet.id
  route_table_id = aws_route_table.main_route_table.id
}

# --- Security Group ---
resource "aws_security_group" "allow_ssh_http" {
  name        = "sarthak-sg"
  description = "Allow SSH and HTTP"
  vpc_id      = aws_vpc.main_vpc.id

  ingress {
    description = "SSH"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "HTTP"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "sarthak-sg"
  }
}

# --- EC2 Instance ---
resource "aws_instance" "main_ec2" {
  ami                         = "ami-0cae6d6fe6048ca2c"  # Amazon Linux 2023 (N. Virginia)
  instance_type               = var.instance_type
  subnet_id                   = aws_subnet.main_subnet.id
  vpc_security_group_ids      = [aws_security_group.allow_ssh_http.id]
  associate_public_ip_address = true
  key_name                    = "sarthak-key"

  # --- User Data for NGINX installation ---
  user_data = <<-EOF
              #!/bin/bash
              sudo yum update -y
              sudo dnf install nginx -y
              sudo systemctl start nginx
              sudo systemctl enable nginx
              echo "<h1>Deployed via Terraform by Sarthak 🚀</h1>" | sudo tee /usr/share/nginx/html/index.html
              EOF


  tags = {
    Name = "sarthak-ec2"
  }
}

