#!/usr/bin/bash

sudo apt-get update -y

#install nginx
sudo apt-get install nginx -y

#starting nginx
sudo systemctl status nginx

#validation
curl -I localhost

sudo mkdir -p /etc/nginx/main.d && echo "Directory created successfully." || echo "Failed to create"

sudo ln -s /home/ubuntu/learning-project/Services/nginx/conf.d/http.conf /etc/nginx/conf.d/http.conf
sudo ln -s /home/ubuntu/learning-project/Services/nginx/main.d/main.conf /etc/nginx/main.d/main.conf
sudo ln -s /home/ubuntu/learning-project/Services/nginx/sites-available/server.conf /etc/nginx/sites-available/

