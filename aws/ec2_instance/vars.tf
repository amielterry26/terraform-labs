variable "server_var" {
  default = "def_server"
}

variable "instance_size" {
  default = "t3.micro"
}
# We are using a t3.micro to start here but if necessary you can change the instance size.

variable "kp" {
  default = "name-of-keypair"
}

variable "aws_region" {
  default = us-west-2
}