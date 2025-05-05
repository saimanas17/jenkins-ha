# Jenkins High Availability (HA) Setup on AWS

This project automates the deployment of a Jenkins High Availability (HA) environment on AWS using Terraform, Packer, and Ansible.

## Overview

- **Terraform** provisions AWS resources (VPC, EC2, EFS, IAM, Security Groups, Load Balancer).
- **Packer** builds custom AMIs for Jenkins Controller and Agent.
- **Ansible** configures instances with required software and settings.
- **Shell Script** (`jenkins-automate.sh`) orchestrates the entire workflow.

## Folder Structure

```
jenkins-automated/
├── ansible/
│   ├── jenkins-agent.yaml
│   ├── jenkins-controller.yaml
│   └── roles/
│       ├── jenkins-agent/
│       └── jenkins-controller/
├── terraform/
│   ├── modules/
│   ├── pre-packer-terraform/
│   └── post-packer-terraform/
├── jenkins-agent.pkr.hcl
├── jenkins-controller.pkr.hcl
├── jenkins-automate.sh
```

## Prerequisites

- AWS account and credentials configured
- [Terraform](https://www.terraform.io/downloads.html)
- [Packer](https://www.packer.io/downloads)
- [Ansible](https://docs.ansible.com/ansible/latest/installation_guide/intro_installation.html)
- [jq](https://stedolan.github.io/jq/) (for shell script)
- Bash shell (Linux/macOS or WSL on Windows)

## Usage

1. **Clone the repository:**

   ```bash
   git clone <repo-url>
   cd jenkins-automated
   ```

2. **Run the automation script:**

   ```bash
   bash jenkins-automate.sh
   ```

   This will:

   - Provision initial AWS resources with Terraform
   - Build Jenkins AMIs with Packer and Ansible
   - Deploy Jenkins Controller and Agent infrastructure for HA

## Customization

- **Terraform Variables:** Edit variables in `terraform/pre-packer-terraform/variables.tf` and `terraform/post-packer-terraform/variables.tf` or add your own variables in tfvars files
- **Packer Configuration:** Update `jenkins-agent.pkr.hcl` and `jenkins-controller.pkr.hcl` for instance types, regions, etc.
- **Ansible Playbooks:** Modify roles and playbooks in `ansible/` to customize Jenkins setup.

## Outputs

- Jenkins Controller and Agent EC2 instances (HA setup)
- EFS for persistent storage
- Security groups, IAM roles, and networking
- Custom AMIs for Jenkins

## Notes

- No secrets are stored in the repository.
- Add `output.log`, `manifest.json`, and other generated files to `.gitignore`.
