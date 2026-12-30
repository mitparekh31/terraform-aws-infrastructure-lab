#!/bin/bash

set -e

apt-get update -y
apt-get install -y nginx

systemctl enable nginx
systemctl start nginx

cat > /var/www/html/index.html <<EOF
<!DOCTYPE html>
<html>
<head>
    <title>${app_name}</title>
</head>
<body>
    <h1>${app_name}</h1>
    <h2>Environment: ${environment}</h2>
    <p>Configured automatically using Terraform templatefile()</p>
</body>
</html>
EOF
