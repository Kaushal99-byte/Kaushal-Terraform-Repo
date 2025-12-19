resource "aws_instance" "nginx_server" {
  ami           = "ami-087d1c9a513324697" # Ubuntu 22.04 Mumbai
  instance_type = var.instance_type
  security_groups = [aws_security_group.nginx_sg.name]

  root_block_device {
    volume_size = 30
    volume_type = "gp3"
  }

  user_data = <<-EOF
              #!/bin/bash
              apt update -y
              apt install nginx -y
              systemctl start nginx
              systemctl enable nginx
              EOF

  tags = {
    Name = "Ubuntu-Nginx-Server"
  }
}
