resource "aws_security_group" "demo" {
  name = "secure-demo"

  description = "Security group without public SSH access"

  tags = {
    Name = "secure-demo"
  }
}