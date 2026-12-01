# Add a launch configuration
resource "aws_launch_configuration" "example" {
  image_id        = "ami-0fb653ca2d3203ac1"
  instance_type   = "t2.micro"
  security groups = [aws_security_group.instance.id]

  user_data = <<-EOF
              #!/bin/bash
              echo "Hello, world!" > index.html
              nohup busybox httpd -f -p ${var.server_port} &
              EOF

  lifecycle {
    create_before_destroy = true
  }
}

# Add the AutoScaling Group (ASG) aws_autoscaling_group.example
resource "aws_autoscaling_group" "example" {
  launch_configuration = aws_launch_configuration.example.name
  vpc_zone_identifier  = data.aws_subnets.default.ids

  min_size = 2
  max_size = 10

  tag {
    key                 = "Name"
    value               = "terraform-asg-example"
    propagate_at_launch = true
  }
}

# Add a data source for aws_vpc.default
data "awc_vpc" "default" {
  default = true
}

# Add a data source for aws_subnets.default
data "aws_subnets" "default" {
  filter {
    name   = "vpc-id"
    values = [data.aws_vpc.default.id] 
  }
}

# Add a Load balancer as aws_lb.example using subnets data.aws_subnets.default.ids
resource "aws_lb" "example" {
  name               = "terraform-example"
  load_balancer_type = "application"
  subnets            = data.aws_subnets.default.ids
}


# TODO: Add a listener as aws_lb_listener.http using load_balancer_arn as was_lb.example.arn
# TODO: Add an AWS security Group for the alb as aws_security_group.alb with name terraform-example-alb
# TODO: Update the aws_lb.example resource to use the security group via security_groups argument
#       security_groups = [aws_security_group.alb.id]
# TODO: Create a target group for the ASG as aws_lb_target_group.asg 
# TODO: Update aws_autoscaling_group.example and set its target_group_arns to point to the new target group:
#       target_group_arns = [aws_lb_target_group.asg.arn]
# TODO: Create a lister rule aws_lb_listener_rule.asg with listener arn:
#       aws_lb_listener.http.arn

# output showing DNS name of the ALB
output "alb_dns_name" {
  value       = aws_lb.example.dns_name
  description = "The domain name of the load balancer"
}
