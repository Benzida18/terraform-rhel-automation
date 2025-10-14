# 🚀 Terraform AWS RHEL Automation

This project provisions a **Red Hat Enterprise Linux 9 (RHEL9)** EC2 instance on **AWS** using **Terraform** and automates its lifecycle with a **Bash script**.  
The instance is created automatically, kept running for 8 hours, and then destroyed — demonstrating **ephemeral infrastructure** and full **IaC automation**.

---

## 🧠 Overview

The project combines **Terraform** (for infrastructure provisioning) and **Bash scripting** (for automation scheduling).  
It’s designed to simulate a real-world workflow where cloud resources are created for testing or development and then automatically cleaned up to save costs.

---

## ⚙️ Components

| File | Description |
|------|--------------|
| `main.tf` | Terraform configuration to launch a RHEL 9 EC2 instance |
| `run_and_cleanup.sh` | Bash script that deploys, waits 8 hours, then destroys the instance automatically |
| `file3.sh` | Simple test script that prints “hello” (used for script validation) |

---

## 📜 main.tf

```hcl
provider "aws" {
  region = "eu-north-1"
}

resource "aws_instance" "rhel9" {
  ami           = "ami-005019f47c98b4abd" # RHEL 9 AMI (eu-north-1)
  instance_type = "t3.small"

  tags = {
    Name = "RHEL9-Ephemeral"
  }
}
