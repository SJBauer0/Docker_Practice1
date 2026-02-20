#!/bin/bash

# Update system packages
sudo yum update -y

# Install Docker
sudo yum install -y docker

# Start Docker service
sudo systemctl start docker

# Enable Docker to start on boot
sudo systemctl enable docker

# Install Docker Image
sudo docker pull sjimenezbauer/nginxhtml

# Save the image as a tar file
sudo docker save -o nginxhtml.tar sjimenezbauer/nginxhtml

#Upload the tar file to S3 bucket
sudo aws s3 cp nginxhtml.tar s3://my-terraform-s3-bucket-sjb-2026/
