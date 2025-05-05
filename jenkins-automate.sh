#!/bin/bash
cd terraform/pre-packer-terraform
terraform init
terraform apply -auto-approve

output_json=$(terraform output -json)
efs_mount_point=$(echo $output_json | jq -r '.efs_dns.value')
vpc_id=$(echo $output_json | jq -r '.vpc_id.value')
public_subnets=$(echo $output_json | jq -r '.vpc_public_subnets.value')


first_public_subnet=$(echo $public_subnets | jq -r '.[0]')


export EFS_MOUNT_POINT="$efs_mount_point"
export VPC_ID="$vpc_id"
export PUBLIC_SUBNET="$first_public_subnet"

cd ../../

packer init jenkins-controller.pkr.hcl
packer build jenkins-controller.pkr.hcl | tee output.log
AMI_ID_CONTROLLER=$(grep -oP '(?<=AMI: )[a-zA-Z0-9-]+' output.log)
packer init jenkins-agent.pkr.hcl
packer build jenkins-agent.pkr.hcl | tee output.log
AMI_ID_AGENT=$(grep -oP '(?<=AMI: )[a-zA-Z0-9-]+' output.log)


cd terraform/post-packer-terraform
terraform init
terraform apply -auto-approve -var "ami_id_controller=${AMI_ID_CONTROLLER}" -var "ami_id_agent=${AMI_ID_AGENT}"