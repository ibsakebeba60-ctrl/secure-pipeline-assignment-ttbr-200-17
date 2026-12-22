
resource "aws_security_group" "demo" {
  name = "secure-demo"

  ingress {
    description = "Allow SSH only from private network"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["10.0.0.0/16"]
  }
}
