resource "aws_key_pair" "mk_key" {
    key_name   = "mk-key"
    public_key = file("${path.module}/keys/mk-key.pub")
}

resource "aws_instance" "mk-ec2" {
    ami           = var.AMI_ID
    instance_type = "t2.micro"

    key_name = aws_key_pair.mk_key.key_name

    tags = {
        Name = "FirstInstance"
    }
}