#!/bin/bash

AMI_ID="ami-0ea87431b78a82070" # Amazon Linux 2 (for us-east-1)
INSTANCE_TYPE="t2.micro"
KEY_NAME="luqman_keypair"  # Replace with your key
SECURITY_GROUP=""
INSTANCE_NAME="Luqman_EC2WithS3Access2"


# Launch EC2 instance
INSTANCE_ID=$(aws ec2 run-instances \
  --image-id $AMI_ID \
  --instance-type $INSTANCE_TYPE \
  --key-name $KEY_NAME \
  --security-groups $SECURITY_GROUP \
  --tag-specifications "ResourceType=instance,Tags=[{Key=Name,Value=$INSTANCE_NAME}]" \
  --query "Instances[0].InstanceId" \
  --output text) \
   >/dev/null 2>&1

echo "✅ EC2 Instance Launched: $INSTANCE_NAME with id $INSTANCE_ID"
