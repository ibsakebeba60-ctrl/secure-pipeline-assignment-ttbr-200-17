resource "aws_security_group" "allow_ssh" {
  #checkov:skip=CKV2_AWS_5:Standalone security group for CI/CD IaC scan demo
  name        = "allow_ssh"
  description = "Allow SSH inbound traffic from internal network"

  ingress {
    description = "SSH from internal IP"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["10.0.0.0/8"]
  }
}
