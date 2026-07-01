# AWS Infrastructure Baseline: VPC, EC2 & S3 via Terraform

This repository provisions a standardized, secure, and automated AWS environment using HashiCorp Terraform. It represents a successful migration of a legacy cloud architecture previously managed by AWS CloudFormation into modern Infrastructure as Code (IaC) standards.

## 📂 Repository Structure

The project is organized with a clear separation between documentation and the infrastructure code folder, adopting community best practices for Terraform projects:

```text
.
├── .gitignore               # Prevents local Terraform state and sensitive files from being tracked
├── README.md                # Project documentation and deployment guide
└── terraform/               # Main directory containing the Infrastructure as Code (IaC)
    ├── main.tf              # Resource definitions (VPC, Security Groups, EC2, S3)
    ├── variables.tf         # Input variables configuration
    ├── outputs.tf           # Infrastructure deployment output values
    └── terraform.tfvars.example # Template for overriding default variable values
```
Note: All commands detailed in the deployment section should be executed from within the terraform/ directory.

---

## 🏗️ Architecture Design

The Terraform blueprint automates the provisioning of the following infrastructure elements:

* **Networking:**
    * 1 Custom VPC with custom CIDR block.
    * 1 Public Subnet explicitly mapped to handle dynamic public IP assignment.
    * 1 Internet Gateway linked to a Route Table directing public internet traffic (`0.0.0.0/0`).
* **Compute:**
    * 1 EC2 Instance (`t3.micro`) running Apache Web Server (`httpd`).
    * **Dynamic AMI Fetching:** Uses AWS Systems Manager (SSM) Parameter Store data source to always launch the latest Amazon Linux 2 AMI.
    * Automated shell scripting via `user_data` to bootstrap the web host on launch.
* **Security:**
    * 1 Custom Security Group allowing inbound **HTTP (80)** and **SSH (22)** traffic, with strict standard egress filtering.
* **Storage:**
    * 1 Amazon S3 Bucket leveraging `bucket_prefix` to guarantee global naming uniqueness without manual collisions.

---

## 🛠️ Inputs & Variables

You can customize the infrastructure configuration editing the defaults in `variables.tf` or passing them via command line:

| Name | Type | Default | Description |
| :--- | :--- | :--- | :--- |
| `aws_region` | String | `us-east-1` | Target region for the infrastructure |
| `lab_vpc_cidr` | String | `10.0.0.0/20` | CIDR notation for the managed VPC |
| `public_subnet_cidr` | String | `10.0.0.0/24` | Network space allocated to the public subnet |
| `key_name` | String | `default-lab-key` | Pre-existing KeyPair for secure SSH management |

---

## 🚀 Deployment Instructions

### Prerequisites
* Terraform CLI (`>= 1.0.0`) installed locally.
* Active AWS Account with credentials configured (`aws configure`).
* An active EC2 KeyPair created on your target region.

### Step-by-Step Execution

1. **Initialize the workspace:**
   Downloads the required HashiCorp AWS provider plugins.
   ```bash
   terraform init
   ```

2. Validate configuration syntax:
    
    Ensures that the HCL files are grammatically and structurally sound.
    ```bash
   terraform validate
    ```
3. Plan the changes:
    Generates a safe execution blueprint showing what resources will be added, changed, or destroyed.

    ```bash 
    terraform plan
    ```

4. Apply infrastructure state:
    Provisions the infrastructure securely in your AWS ecosystem.

    ```bash
    terraform apply --auto-approve
    ```

---

## 📊 Outputs
Upon execution completion, Terraform will output key values required to interface with your resources:

- bucket_name: The fully generated unique domain name of your S3 bucket.

- public_ip: The accessible IPv4 address of your instance. Visit http://<YOUR_PUBLIC_IP> in any web browser to see the live server.

- Tear Down

    To destroy all provisioned assets and avoid incurring ongoing AWS costs, run:

    ```bash
    terraform destroy --auto-approve
    ``` 


