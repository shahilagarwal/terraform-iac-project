package terraform.policies

deny contains msg if {
  input.resource_type == "aws_instance"
  input.instance_type == "t2.micro"

  msg := "t2.micro instances are not allowed"
}