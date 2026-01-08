# Terraform AWS Web Project (Free Tier)

This project demonstrates how to provision a complete AWS web infrastructure using **Terraform** with a **modular and environment-based design**.  
The infrastructure is created using AWS Free Tier resources and follows real-world DevOps best practices.

---

##  Project Overview

Using Terraform, this project automates the creation of:

- A custom VPC
- Public networking components
- Security configuration
- An EC2 instance running a web server (Nginx)

The EC2 instance is configured automatically using **user_data**, without using provisioners.

---

##  Architecture

- **VPC** (custom CIDR)
- **Public Subnet**
- **Internet Gateway**
- **Route Table & Association**
- **Security Group**
  - Port 22 (SSH)
  - Port 80 (HTTP)
- **EC2 Instance (Free Tier)**
- **Nginx installed via user_data**

---

##  Project Structure

---

terraform-aws-web-project/
├── modules/
│ ├── vpc/
│ ├── security-group/
│ └── ec2/
└── environments/
├── dev/
├── qa/
└── stage/

### Explanation:
- **modules/** → Reusable Terraform modules
- **environments/** → Environment-specific configuration (dev / qa / stage)

---

##  Tools & Technologies Used

- Terraform
- AWS (VPC, EC2, Security Groups)
- Git & GitHub
- Linux (user_data scripting)

---

##  How to Run the Project (Dev Environment)

> All Terraform commands should be run from the environment folder.

```bash
cd environments/dev
terraform init
terraform plan
terraform apply

---

After successful apply, get the EC2 public IP:
terraform output
Open in browser:
http://<PUBLIC_IP>

To avoid unnecessary AWS cost, destroy all resources after testing:
cd environments/dev
terraform destroy

---

##  Key Learnings

- Infrastructure as Code using Terraform
- Modular Terraform design for reusability
- Environment separation (dev / qa / stage)
- AWS networking fundamentals (VPC, Subnets, IGW, Route Tables)
- EC2 provisioning and configuration using user_data
- Security Group configuration for HTTP and SSH access
- Git and GitHub workflow for Infrastructure projects
- Cost-aware cloud practices using terraform destroy