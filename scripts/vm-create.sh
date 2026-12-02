#!/usr/bin/env bash
# Run on the Mac. Creates one x86_64 Ubuntu 24.04 box in the PayPilotLabs AWS account for the overnight run.
set -euo pipefail
export AWS_PROFILE=${AWS_PROFILE:-paypilotlabs} AWS_REGION=${AWS_REGION:-us-east-1}
TYPE=${TYPE:-c6a.2xlarge}   # 8 vCPU / 16 GiB x86_64, ~$0.31/h; harness wants 8 cores
DISK=${DISK:-200}           # GiB gp3; swebench harness wants 120+
NAME=ews-overnight
MYIP=$(curl -s https://checkip.amazonaws.com)
AMI=$(aws ssm get-parameter --name /aws/service/canonical/ubuntu/server/24.04/stable/current/amd64/hvm/ebs-gp3/ami-id --query Parameter.Value --output text)
aws ec2 describe-key-pairs --key-names $NAME >/dev/null 2>&1 || { aws ec2 create-key-pair --key-name $NAME --query KeyMaterial --output text > ~/.ssh/$NAME.pem; chmod 600 ~/.ssh/$NAME.pem; }
VPC=$(aws ec2 describe-vpcs --filters Name=isDefault,Values=true --query 'Vpcs[0].VpcId' --output text)
SG=$(aws ec2 describe-security-groups --filters Name=group-name,Values=$NAME Name=vpc-id,Values=$VPC --query 'SecurityGroups[0].GroupId' --output text 2>/dev/null)
[[ "$SG" == "None" || -z "$SG" ]] && SG=$(aws ec2 create-security-group --group-name $NAME --description "ews overnight ssh" --vpc-id $VPC --query GroupId --output text)
aws ec2 authorize-security-group-ingress --group-id $SG --protocol tcp --port 22 --cidr $MYIP/32 >/dev/null 2>&1 || true
ID=$(aws ec2 run-instances --image-id $AMI --instance-type $TYPE --key-name $NAME --security-group-ids $SG \
  --block-device-mappings "[{\"DeviceName\":\"/dev/sda1\",\"Ebs\":{\"VolumeSize\":$DISK,\"VolumeType\":\"gp3\",\"DeleteOnTermination\":true}}]" \
  --tag-specifications "ResourceType=instance,Tags=[{Key=Name,Value=$NAME},{Key=purpose,Value=phd-poc-b}]" \
  --query 'Instances[0].InstanceId' --output text)
aws ec2 wait instance-running --instance-ids $ID
IP=$(aws ec2 describe-instances --instance-ids $ID --query 'Reservations[0].Instances[0].PublicIpAddress' --output text)
echo "INSTANCE=$ID IP=$IP"; echo "$ID $IP" > ~/.ews-vm
echo "ssh -i ~/.ssh/$NAME.pem ubuntu@$IP"
