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
}
