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

# Create a simple HTML file in current directory
echo "<html><body><h1>This is a DevOps Terraform and Docker HandsOn</h1></body></html>" > index.html

# Run Docker Container and map the host's HTML file into the container
sudo docker run -d -p 80:80 -v $(pwd)/index.html:/usr/share/nginx/html/index.html sjimenezbauer/nginxhtml
