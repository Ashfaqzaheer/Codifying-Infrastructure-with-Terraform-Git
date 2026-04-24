resource "aws_instance" "web" {
  ami           = "ami-0f58b397bc5c1f2e8"
  instance_type = var.instance_type
  security_groups = [aws_security_group.web_sg.name]
  user_data = file("scripts/setup.sh")

  tags = {
    name = "terraform-WebServer"
  }
}