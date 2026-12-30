#!/bin/bash

apt-get update -y

apt-get install nginx -y

systemctl enable nginx

systemctl start nginx

echo "<h1>Terraform Infrastructure Lab</h1>" > /var/www/html/index.html

echo "<p>Configured automatically using EC2 User Data</p>" >> /var/www/html/index.html
