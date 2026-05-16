package main

deny contains msg if {

  some i

  input.resource_changes[i].type == "aws_instance"

  input.resource_changes[i].change.after.instance_type == "t2.large"

  msg := "Large EC2 instances are not allowed"
}
