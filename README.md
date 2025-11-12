# 📘 Terraform AWS Infrastructure Deployment Project

## 🚀 Project Overview
This project demonstrates **Infrastructure as Code (IaC)** using **Terraform** to deploy a full cloud environment on **AWS**.  
It automatically provisions a secure and scalable infrastructure with:
- A custom **VPC**
- **Public Subnet**
- **Internet Gateway** and **Route Table**
- A **Security Group** allowing SSH (22) and HTTP (80)
- An **EC2 instance** with **Nginx** web server installed automatically via Terraform

The deployment ends with a live web server accessible from your browser — proving full automation from zero to running infrastructure.

---

## 🏗️ Architecture

```
        ┌────────────────────────────┐
        │        AWS Cloud           │
        │                            │
        │  ┌──────────────────────┐  │
        │  │        VPC           │  │
        │  │   CIDR: 10.0.0.0/16  │  │
        │  │  ┌────────────────┐  │  │
        │  │  │   Subnet       │  │  │
        │  │  │ CIDR:10.0.1.0/24│ │  │
        │  │  └────────────────┘  │  │
        │  │   ↑ SSH + HTTP       │  │
        │  │   │                  │  │
        │  │  EC2 Instance        │  │
        │  │  (Nginx Server)      │  │
        │  └──────────────────────┘  │
        │  Internet Gateway + Route  │
        │  Security Group            │
        └────────────────────────────┘
```

---

## ⚙️ Tech Stack
- **Terraform** — Infrastructure as Code  
- **AWS EC2** — Virtual Server for Deployment  
- **AWS VPC** — Network isolation  
- **Nginx** — Web Server  
- **SSH (Key Pair)** — Secure login  
- **Amazon Linux 2023** — OS  

---

## 📂 Terraform File Structure

```
terraform-aws-infra/
│
├── main.tf          # Core resources (VPC, Subnet, IGW, EC2)
├── variables.tf     # Input variables (region, instance type, AMI)
├── outputs.tf       # Outputs (EC2 public IP, VPC ID)
├── provider.tf      # AWS provider setup
└── terraform.tfstate  # State file (auto-generated)
```

---

## 💻 How to Run This Project

1. **Clone the Repository**
   ```bash
   git clone https://github.com/Sarthakb-123/terraform-aws-infra.git
   cd terraform-aws-infra
   ```

2. **Initialize Terraform**
   ```bash
   terraform init
   ```

3. **Plan the Deployment**
   ```bash
   terraform plan
   ```

4. **Apply Configuration**
   ```bash
   terraform apply -auto-approve
   ```

5. **Get Public IP**
   ```bash
   terraform output
   ```

6. **Visit the Application**
   Open browser → `http://<your-public-ip>`

---

## 🌐 Expected Output
Once deployed, visiting your EC2 Public IP will show:

> 🟢 **“Deployed via Terraform by Sarthak 🚀”**

*(or the default Nginx welcome page if user_data wasn’t customized)*

---

## 🧹 Destroy Resources (Cleanup)
To avoid AWS charges, delete all created resources:
```bash
terraform destroy -auto-approve
```

---

## 🧾 Author
👨‍💻 **Sarthak Bahuguna**  
💼 *Aspiring DevOps Engineer*  
🌐 [LinkedIn](www.linkedin.com/in/sarthak-bahuguna-470418221) | [GitHub](https://github.com/Sarthakb-123)
