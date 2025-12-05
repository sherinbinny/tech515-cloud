#!/bin/bash
# Update system
apt update -y
apt upgrade -y

# Install Node.js
curl -fsSL https://deb.nodesource.com/setup_20.x | bash -
apt install -y nodejs build-essential git

# Create folder for app
mkdir -p /home/ubuntu/tech515-sparta-app
cd /home/ubuntu/tech515-sparta-app

# Clone repo into the current folder
git clone https://github.com/sherinbinny/tech515-sparta-app.git
cd app/app

# Install dependencies
npm install

# Set DB host to the DB VM
export DB_HOST="mongodb://54.216.153.184:27017/sparta"

# Start app in background
nohup npm start &