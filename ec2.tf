resource "aws_instance" "sukuna" {
  ami           = "ami-05d2d839d4f73aafb"
  instance_type = "t3.micro"
  key_name      = "terraform-key"

  subnet_id = aws_subnet.public.id

  vpc_security_group_ids = [aws_security_group.ssh_sg.id]

  tags = {
    Name = "terraform-ec2"
  }
}