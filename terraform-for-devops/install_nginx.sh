#!/bin/bash

sudo apt update -y
sudo apt-get install -y nginx
sudo systemctl start nginx
sudo systemctl enable nginx

echo "<h1>Welcome to my Terraform EC2 instance!</h1>" | sudo tee /var/www/html/index.html