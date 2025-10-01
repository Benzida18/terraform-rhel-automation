# Terraform AWS RHEL Automation 🚀

## Overview
This project provisions and manages **RHEL 9 EC2 instances (t3.small)** on AWS using **Terraform** and **AWS CLI**.  
It includes automation via a Bash script (`run_and_cleanup.sh`) to apply and clean up infrastructure.

## Features
- ✅ Provision RHEL 9 instance via Terraform  
- ✅ Automate lifecycle with `run_and_cleanup.sh`  
- ✅ Tested Bash automation for apply + destroy  
- ✅ Secure handling of AWS credentials (IAM user + keys)  

## Usage
```bash
terraform init
terraform apply
./run_and_cleanup.sh
