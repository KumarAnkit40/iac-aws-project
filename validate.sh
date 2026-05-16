#!/bin/bash

echo "======================================="
echo " AWS Infrastructure Verification"
echo "======================================="

echo ""
echo "1. Checking AWS Identity..."
aws sts get-caller-identity

echo ""
echo "2. Checking VPCs..."
aws ec2 describe-vpcs \
--query "Vpcs[*].[VpcId,CidrBlock]" \
--output table

echo ""
echo "3. Checking Subnets..."
aws ec2 describe-subnets \
--query "Subnets[*].[SubnetId,AvailabilityZone,CidrBlock]" \
--output table

echo ""
echo "4. Checking Internet Gateways..."
aws ec2 describe-internet-gateways \
--query "InternetGateways[*].[InternetGatewayId]" \
--output table

echo ""
echo "5. Checking Route Tables..."
aws ec2 describe-route-tables \
--query "RouteTables[*].[RouteTableId]" \
--output table

echo ""
echo "6. Checking Security Groups..."
aws ec2 describe-security-groups \
--query "SecurityGroups[*].[GroupId,GroupName]" \
--output table

echo ""
echo "7. Checking EC2 Instances..."
aws ec2 describe-instances \
--query "Reservations[*].Instances[*].[InstanceId,State.Name,InstanceType,PublicIpAddress]" \
--output table

echo ""
echo "8. Checking S3 Buckets..."
aws s3 ls

echo ""
echo "9. Checking RDS Databases..."
aws rds describe-db-instances \
--query "DBInstances[*].[DBInstanceIdentifier,DBInstanceStatus,Engine]" \
--output table

echo ""
echo "10. Checking DynamoDB Tables..."
aws dynamodb list-tables \
--region us-east-1

echo ""
echo "11. Checking Terraform Remote State..."
aws s3 ls s3://terraform-state-ankit-12345/dev/

echo ""
echo "12. Checking Terraform State Resources..."
cd environments/dev || exit

terraform state list

echo ""
echo "======================================="
echo " INFRASTRUCTURE VERIFICATION COMPLETE"
echo "======================================="
