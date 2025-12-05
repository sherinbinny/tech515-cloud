#!bin/bash

# Purpose: provision software + configuration to run Sparta Node JS test app
# tested by:Sherin
# tested when:
# works on: AWS EC2 instance running Ubuntu 22.04 LTS
# works on: fresh VM and if run multiple times


echo Update sources list...
sudo apt update
echo Done!
echo

echo Upgrade...
sudo DEBIAN_FRONTEND=noninteractive apt upgrade -y
echo Done!
echo

# Install nginx - will later be used as a reverse proxy
echo Install nginx...
sudo DEBIAN_FRONTEND=noninteractive apt install nginx -y
echo Done!
echo

# configure reverse proxy here
echo Apply changes to Nginx config...
sudo systemctl restart nginx
echo Done!
echo


echo Setup for install of Node JS 20...
curl -sL https://deb.nodesource.com/setup_20.x -o nodesource_setup.sh
# Purpose screen - Fix so does not need user input
sudo bash nodesource_setup.sh
echo Done!
echo

echo Install of Node JS 20...
# Test to make no user input

sudo apt install nodejs
sudo DEBIAN_FRONTEND=noninteractive apt install nodejs -y
echo Done!
echo


# copy app code to VM
# git clone <endpoint to your GitHub public repo with app code> repo

# cd into the app folder
cd repo/app

echo Run npm install
npm install
echo Done!
echo

echo Run app...
# NEEDS FIXING BECAUSE ENGAGES THE TERMINAL
# FIX BY RUNNING IN THE BACKGROUND INSTEAD
# npm start OR node app.js
echo Done!
echo

# uncomment next line if want app to connect to database
export DB_HOST=mongodb://172.31.22.221:27017/posts
 