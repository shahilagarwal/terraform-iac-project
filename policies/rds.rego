package terraform.policies

deny contains msg if {
  input.resource_type == "aws_db_instance"
  input.publicly_accessible == true

  msg := "RDS databases cannot be public"
}