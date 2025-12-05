#!bin/bash

# Purpose: provision Mongo DB v7 to work with Sparta Node JS test app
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


echo Install GPG for Mongo 
curl -fsSL https://www.mongodb.org/static/pgp/server-7.0.asc | \
   sudo gpg -o /usr/share/keyrings/mongodb-server-7.0.gpg \
   --dearmor
echo Done!
echo


echo Add list file for Mongo DB...
echo "deb [ arch=amd64,arm64 signed-by=/usr/share/keyrings/mongodb-server-7.0.gpg ] https://repo.mongodb.org/apt/ubuntu jammy/mongodb-org/7.0 multiverse" | sudo tee /etc/apt/sources.list.d/mongodb-org-7.0.list
echo Done!
echo


echo Run update...
sudo apt-get update
echo Done!
echo


echo Install Mongo DB...
# Need to test does not ask for user input on fresh VM
sudo apt-get install -y \
   mongodb-org=7.0.24 \
   mongodb-org-database=7.0.24 \
   mongodb-org-server=7.0.24 \
   mongodb-mongosh \
   mongodb-org-shell=7.0.24 \
   mongodb-org-mongos=7.0.24 \
   mongodb-org-tools=7.0.24 \
   mongodb-org-database-tools-extra=7.0.24
echo Done!
echo


# configure bind IP with sed command


echo Start mongo db
sudo systemctl start mongod
echo Done!
echo


echo Enable mongo db
sudo systemctl enable mongod
echo Done!
echo


