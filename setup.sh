#!/usr/bin/env bash
# Part 1: install Python, Node.js, Git and pm2, then start both apps
set -e
# extra memory (swap) so Jenkins fits on a small server
if [ ! -f /swapfile ]; then
  sudo fallocate -l 2G /swapfile && sudo chmod 600 /swapfile
  sudo mkswap /swapfile && sudo swapon /swapfile
  echo '/swapfile none swap sw 0 0' | sudo tee -a /etc/fstab >/dev/null
fi
sudo apt-get update
sudo DEBIAN_FRONTEND=noninteractive apt-get install -y git python3-venv python3-pip nodejs npm
sudo npm install -g pm2
chmod 755 /home/ubuntu
cd /home/ubuntu
for repo in flask-backend express-frontend; do
  [ -d $repo ] || git clone https://github.com/patelnitya618-lgtm/$repo.git
done
cd /home/ubuntu/flask-backend
python3 -m venv venv
venv/bin/pip install -r requirements.txt
pm2 start app.py --name flask-backend --interpreter /home/ubuntu/flask-backend/venv/bin/python
cd /home/ubuntu/express-frontend
npm install
pm2 start server.js --name express-frontend
pm2 save
sudo env PATH=$PATH pm2 startup systemd -u ubuntu --hp /home/ubuntu
pm2 list
