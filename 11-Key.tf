resource "tls_private_key" "MyLinuxBox" {
  algorithm = "RSA"
  rsa_bits  = 2048
}

data "tls_public_key" "MyLinuxBox" {
  private_key_pem = tls_private_key.MyLinuxBox.private_key_pem
}

# Registers the public key with EC2 so the launch template can use it
resource "aws_key_pair" "MyLinuxBox" {
  key_name   = "MyLinuxBox"
  public_key = tls_private_key.MyLinuxBox.public_key_openssh
}

output "private_key" {
  value     = tls_private_key.MyLinuxBox.private_key_pem
  sensitive = true
}

output "public_key" {
  value = data.tls_public_key.MyLinuxBox.public_key_openssh
}
