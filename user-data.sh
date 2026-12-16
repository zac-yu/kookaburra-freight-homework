#!/bin/bash
set -e

dnf install -y nginx

cat > /usr/share/nginx/html/index.html <<'EOF'
<html>
<head>
    <title>KF Web Server</title>
</head>
<body>
    <h1>Hello from KF Web Server</h1>
    <p>Deployed automatically using EC2 User Data.</p>
</body>
</html>
EOF

systemctl enable nginx
systemctl start nginx