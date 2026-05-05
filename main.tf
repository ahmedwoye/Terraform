provider "aws" {
  region = "eu-west-1"
}

variable "key_name" {
  type        = string
  description = "The AWS EC2 Key Pair name to use for SSH"
  default     = "May206"
}

# Get default VPC
data "aws_vpc" "default" {
  default = true
}

# Create Security Group inside default VPC
resource "aws_security_group" "ec2_user_sg" {
  name        = "allow_ssh_http"
  description = "Allow SSH and HTTP inbound traffic"
  vpc_id      = data.aws_vpc.default.id

  ingress {
    description = "Allow SSH"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "Allow HTTP"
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
}




# Create Security Group inside default VPC
resource "aws_security_group" "ec2_user_python_sg" {
  name        = "allow_ssh_http_python_sg"
  description = "Allow SSH and HTTP inbound traffic"
  vpc_id      = data.aws_vpc.default.id

  ingress {
    description = "Allow SSH"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "Allow HTTP"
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
}

# Create EC2 instance
resource "aws_instance" "ec2_user" {
  ami                    = "ami-0442403fb8d244144"
  instance_type          = "t3.micro"
  key_name               = var.key_name
  vpc_security_group_ids = [aws_security_group.ec2_user_sg.id]

  tags = {
    Name = "FrontWebServer"
  }
}


# Create EC2 instance Two
resource "aws_instance" "ec2_user_python" {
  ami                    = "ami-0442403fb8d244144"
  instance_type          = "t3.micro"
  key_name               = var.key_name
  vpc_security_group_ids = [aws_security_group.ec2_user_python_sg.id]

  tags = {
    Name = "PythonWebServer"
  }
}