#!/bin/bash

echo "=================AMI AUTOMATION============"

while true

do

echo "Create ami"
echo "List Ami"
echo "Delete Ami"
echo "exit"

read -p "Enter your choice: " choice

case $choice in

1) read -p "Enter Instance ID: " instance

AMI_NAME="backup-$(date +%Y%M%D-%H%M%S)"

IMAGE_ID=$(aws ec2 create-image \
--instance-id $instance \
--name "$AMI_NAME" \
--query 'ImageId' \
--output text) 

echo "AMI Creating...."
echo "AMI ID: $IMAGE_ID"
aws ec2 wait image-available --image-ids $IMAGE_ID
echo "AMI is Avalable"
;;

2) aws ec2 describe-images \
--owners self \
--query 'Images[*].
[ImageID,Name,State,CreationDate]' \
--output table
;;

3) read -p "Enter AMI ID to delete." ami_id
aws ec2 deregister-image \
--image-id $ami_id

echo "AMI DELETED"
;;

4) echo "goodbye"
exit
;;

*) echo "Invalid Choice"
;;
esac


done