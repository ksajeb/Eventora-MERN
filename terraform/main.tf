

resource "aws_security_group" "eventora-sg" {
  name = "eventora-sg"
  description = "Security group for Eventora MERN application"

  ingress {
    from_port        = 0
    to_port          = 0
    protocol         = "tcp"
    cidr_blocks      = ["0.0.0.0/0"]
  }

  ingress {
    description = "Allow frontend"
    from_port   = 3000
    to_port     = 3000
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "Allow backend"
    from_port   = 5000
    to_port     = 5000
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port        = 0
    to_port          = 0
    protocol         = "-1"
    cidr_blocks      = ["0.0.0.0/0"]
  }

  tags = {
    Name = "Eventora-SG"
  }
}



resource "aws_instance" "eventora_ec2" {
  ami           = "ami-02254f23edf01d2b6"
  instance_type = "t2.micro"
  
  tags = {
    Name = "Eventora EC2"
  }
}

