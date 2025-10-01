provider "aws" {
  region = "eu-north-1"
}

resource "aws_instance" "rhel9" {
  ami           = "ami-005019f47c98b4abd" # RHEL 9 in eu-north-1
  instance_type = "t3.small"

  tags = {
    Name = "RHEL9-Ephemeral"
  }
}
