#!/usr/bin/env bash
set -e

echo "================================="
echo " DJ-MESH Android Setup"
echo "================================="

pkg update -y
pkg upgrade -y

pkg install -y git curl wget nano openssh nodejs python nginx jq termux-api

termux-setup-storage || true

mkdir -p ~/DJ-MESH/{bin,logs,data,shared,config,web}

cat > ~/DJ-MESH/web/index.html <<'HTML'
<!doctype html>

<html>  
<head>  
<meta charset="utf-8">  
<title>DJ-MESH</title>  
<meta name="viewport" content="width=device-width, initial-scale=1">  
<style>  
body{background:#050805;color:#20ff7a;font-family:monospace;padding:25px}  
.box{border:1px solid #20ff7a;padding:15px;margin:15px 0}  
</style>  
</head>  
<body>  
<h1>DJ-MESH ONLINE</h1>  
<div class="box">Android mesh node is running.</div>  
</body>  
</html>  
HTML  cat > ~/DJ-MESH/bin/start-web.sh <<'EOF2'
#!/usr/bin/env bash
nginx -s stop 2>/dev/null || true
cat > $PREFIX/etc/nginx/nginx.conf <<NGINX
events {}
http {
server {
listen 8088;
location / {
root $HOME/DJ-MESH/web;
index index.html;
}
}
}
NGINX
nginx
echo "DJ-MESH dashboard running:"
echo "http://127.0.0.1:8088"
EOF2

chmod +x ~/DJ-MESH/bin/start-web.sh

cat >> ~/.bashrc <<'EOF3'

DJ-MESH

export PATH="$HOME/DJ-MESH/bin:$PATH"
alias djmesh-start="$HOME/DJ-MESH/bin/start-web.sh"
EOF3

echo
echo "Setup complete."
echo "Run:"
echo "source ~/.bashrc"
echo "djmesh-start"
echo
