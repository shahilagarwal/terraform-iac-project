package terraform.policies

deny contains msg if {
  input.resource_type == "aws_s3_bucket"
  not input.encryption

  msg := "S3 bucket encryption must be enabled"
}