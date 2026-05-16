package main

deny contains msg if {

  some i

  input.resource_changes[i].type == "aws_db_instance"

  input.resource_changes[i].change.after.publicly_accessible == true

  msg := "RDS database must not be publicly accessible"
}
