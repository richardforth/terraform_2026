resource "aws_instance" "webserver" {
  ami           = "ami-0dab43b6fa892279"
  instance_type = "t2.micro"
  tags = {
    Name        = "webserver"
    Description = "An Nginx WebServer on Ubuntu"
  }
  user_data = <<-EOF
              #!/bin/bash
              sudo apt -y update
              sudo apt -y install nginx
              sudo systemctl enable nginx
              sudo systemctl start nginx
              EOF
  key_name = aws_key_pair.web.id
}

# Example of using an existing public key supplied by the user
# from their local machine
resource "aws_key_pair" "web" {
  public_key = file("/root/.ssh/web.pub")
}
