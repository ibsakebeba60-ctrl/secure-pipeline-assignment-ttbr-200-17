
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
    description = "Allow HTTPS outbound traffic"
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_iam_role" "assignment_role" {
  name = "assignment-ec2-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect = "Allow"
      Principal = {
        Service = "ec2.amazonaws.com"
      }
      Action = "sts:AssumeRole"
    }]
  })
}

resource "aws_iam_instance_profile" "assignment_profile" {
  name = "assignment-ec2-profile"
  role = aws_iam_role.assignment_role.name
}

resource "aws_instance" "assignment_server" {
  ami                  = "ami-12345678"
  instance_type        = "t2.micro"
  ebs_optimized        = true
  monitoring           = true
  iam_instance_profile = aws_iam_instance_profile.assignment_profile.name

  metadata_options {
    http_endpoint = "enabled"
    http_tokens   = "required"
  }

  root_block_device {
    encrypted = true
  }

  vpc_security_group_ids = [
    aws_security_group.assignment_sg.id
  ]
}
