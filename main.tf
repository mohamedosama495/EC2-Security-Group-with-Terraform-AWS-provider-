###############################################
# SECURITY GROUP
###############################################
resource "aws_security_group" "web_sg" {
  name        = "terraform-lab-sg"
  description = "Security group for Terraform lab"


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
    Name = "terraform-lab-sg"
    Lab  = "Terraform-Lecture1"
  }
}


###############################################
# EC2 INSTANCE
###############################################
resource "aws_instance" "web_server" {
  ami           = "ami-0ef46b6cf044a28ae"   # Amazon Linux 2 (us-east-1)
  instance_type = "t2.micro"


  # ✅ References the SG above — SG is created before EC2
  vpc_security_group_ids = [aws_security_group.web_sg.id]


  tags = {
    Name = "terraform-lab-ec2"
    Lab  = "Terraform-Lecture1"
  }
}

