
resource "aws_security_group" "assignment_sg" {
  name        = "assignment-security-group"
  description = "Security group for assignment"

  ingress {
    description = "SSH access from private network"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["10.0.0.0/16"]
  }

  egress {
    description = "Allow outbound traffic"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_instance" "assignment_server" {
  ami           = "ami-12345678"
  instance_type = "t2.micro"

  vpc_security_group_ids = [
    aws_security_group.assignment_sg.id
  ]
}
