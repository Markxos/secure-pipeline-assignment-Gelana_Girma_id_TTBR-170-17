
resource "aws_security_group" "insecure_sg" {
  name        = "insecure-security-group"
  description = "Intentionally insecure security group"

  ingress {
    description = "Allow SSH from trusted private network only"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["192.168.1.0/24"]
  }

 egress {
  description = "Allow outbound HTTPS traffic only"
  from_port   = 443
  to_port     = 443
  protocol    = "tcp"
  cidr_blocks = ["0.0.0.0/0"]
}
}
resource "aws_instance" "secure_server" {
  ami                    = "ami-0123456789abcdef0"
  instance_type          = "t2.micro"
  vpc_security_group_ids = [aws_security_group.insecure_sg.id]
}
