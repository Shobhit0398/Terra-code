resource "aws_key_pair" "web_key" {
  key_name   = "my-keypair"
  public_key = file("~/.ssh/my-keypair.pub")
}
