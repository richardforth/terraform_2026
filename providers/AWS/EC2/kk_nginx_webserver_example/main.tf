resource "aws_instance" "webserver" {
  ami           = "ami-0dab43b6fa892279"
  instance_type = "t2.micro"
  tags = {
    Name        = "webserver"
    Description = "An Nginx WebServer on Ubuntu"
  }
  user_data              = <<-EOF
              #!/bin/bash
              sudo apt -y update
              sudo apt -y install nginx
              sudo systemctl enable nginx
              sudo systemctl start nginx
              EOF
  key_name               = aws_key_pair.web.id
  vpc_security_group_ids = [aws_security_group.ssh-access.id]
}

# Example of using an existing public key supplied by the user
# from their local machine
resource "aws_key_pair" "web" {
  public_key = file("/root/.ssh/web.pub")
}

resource "aws_security_group" "ssh-access" {
  name        = "ssh-access"
  description = "Allow SSH access from the internet"
  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

# Add an output var so we can get the IP of the machine
# to access it, saves clicking around the aws portal.
output "publicip" {
  value = aws_instance.webserver.public_ip
}
