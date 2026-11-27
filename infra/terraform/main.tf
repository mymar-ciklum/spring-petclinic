# Test fixture for AIRD-1780 (secret masking). All values are fake.
provider "aws" {
  region = "eu-west-1"
}

locals {
  api_token = "FakeLocalsToken-AIRD1780"
  token_ttl = 300
}

resource "aws_db_instance" "petclinic" {
  identifier     = "petclinic-db"
  engine         = "postgres"
  instance_class = "db.t3.micro"
  username       = "petclinic"
  password       = "FakeDbPassw0rd-AIRD1780"
}

output "db_endpoint" {
  value = aws_db_instance.petclinic.endpoint
}
