provider "aws" {
   region = "us-east-1"
}

resource "aws_instance" "web-server" {
   ami = "ami-091138d0f0d41ff90"   #ubuntu
   instance_type = "t3.micro"
   key_name = "Linux-Key"

   tags = {
      Name = "Devops-Project"
  }
}

output "public_ip" {
   value = aws_instance.web-server.public_ip
}
