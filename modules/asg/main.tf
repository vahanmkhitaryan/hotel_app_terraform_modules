##### LT #####
resource "aws_launch_template" "app_lt" {
  name_prefix   = "${var.asg_name}-lt-"
  image_id      = var.ami_id
  instance_type = var.instance_type

  key_name = var.key_name

  iam_instance_profile {
    name = var.iam_instance_profile
  }
  
  network_interfaces {
  security_groups             = [var.security_group_id]
  associate_public_ip_address = true
}

  user_data = base64encode(var.user_data)

  lifecycle {
    create_before_destroy = true
  }

  tag_specifications {
    resource_type = "instance"
    tags = {
      Name = "${var.asg_name}-instance"
    }
  }
}

#### ASG #####
resource "aws_autoscaling_group" "app_asg" {
  name                      = var.asg_name
  min_size                  = var.min_size
  max_size                  = var.max_size
  desired_capacity          = var.desired_capacity
  health_check_type         = "ELB"
  health_check_grace_period = 300

  vpc_zone_identifier = var.subnet_ids
  target_group_arns   = [var.target_group_arn]

  launch_template {
    id      = aws_launch_template.app_lt.id
    version = "$Latest"
  }

  tag {
    key                 = "Name"
    value               = "${var.asg_name}-asg"
    propagate_at_launch = true
  }
}