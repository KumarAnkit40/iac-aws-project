package main

deny contains msg if {

  some i

  input.resource_changes[i].type == "aws_s3_bucket"

  not input.resource_changes[i].change.after.tags.Name

  msg := "S3 bucket must have tags"
}
