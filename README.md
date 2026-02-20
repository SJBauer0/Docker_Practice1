
# Docker Practice 1: AWS Infrastructure & Docker Automation

This repository contains a Terraform-based infrastructure project designed to practice provisioning AWS resources and automating Docker container deployments. The project deploys a secure VPC environment hosting two specialized EC2 instances and an S3 bucket for artifact storage.

## Project Objectives

* Provision a custom AWS networking environment (VPC, Subnet, Internet Gateway).
* Deploy reusable Terraform modules for EC2 instances and S3 buckets.
* Automate Docker installation and container orchestration via EC2 User Data.
* Implement secure IAM roles and Security Groups to control resource access.

## Infrastructure Architecture

### Networking & Security

* **VPC & Subnet** : A dedicated VPC (`10.0.0.0/16`) with a public subnet (`10.0.1.0/24`) in `us-east-1a`.
* **Internet Access** : Outbound traffic is enabled via an Internet Gateway and Route Table.
* **EC2 Instance 1** : Ingress is restricted to port 80 (HTTP) exclusively from the developer's laptop IP address.
* **EC2 Instance 2** : Open HTTP ingress for broader accessibility.
* **Unified IAM Profile** : Both instances share an IAM role granting access to the S3 bucket and AWS Systems Manager (SSM) for secure management.

### Storage

* **S3 Bucket** : A bucket is created to store Docker image backups and other artifacts.

## Automation Workflows

The project utilizes two distinct bootstrap scripts to configure the EC2 instances upon launch:

### 1. Web Server Deployment (`docker_install.sh`)

* Updates system packages and installs Docker.
* Pulls the `sjimenezbauer/nginxhtml` image.
* Generates a custom `index.html` file.
* Runs a Docker container on port 80, mapping the local HTML file to the NGINX web directory.

### 2. Image Backup Workflow (`docker_pull_image.sh`)

* Installs Docker and pulls the application image.
* Archives the Docker image into a `.tar` file.
* Uploads the archived image directly to the provisioned S3 bucket using the AWS CLI.

## Project Structure

* `main.tf`: Root configuration orchestrating modules, IAM, and security groups.
* `network.tf`: Defines the VPC and networking components.
* `modules/ec2/`: Reusable module for standardizing EC2 deployment.
* `modules/s3/`: Reusable module for S3 bucket creation.
* `Dockerfile`: Definition for the NGINX-based application image.
* `index.html`: Sample web content used for the DevOps HandsOn demonstration.
