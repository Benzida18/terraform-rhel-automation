#!/bin/bash
cd /Users/mac/aws-terraform-instance

# Create instance
/opt/homebrew/bin/terraform init -input=false
/opt/homebrew/bin/terraform apply -auto-approve

# Wait 8 hours (8h * 3600 = 28800s)
sleep 28800

# Destroy instance
/opt/homebrew/bin/terraform destroy -auto-approve
