# Sparta App Deployment Runbook – AWS (4 Stages)

## Overview

The Sparta app is deployed on AWS using a **2-tier architecture**:

1. **Application Tier (App VM)** – Runs Node.js app with Nginx reverse proxy
2. **Database Tier (DB VM)** – Runs MongoDB

The deployment process is split into **4 stages**: manual setup, automation with Bash scripts, user-data automation, and creating AMIs for repeatable deployments.

---

## Table of Contents

- [Sparta App Deployment Runbook – AWS (4 Stages)](#sparta-app-deployment-runbook--aws-4-stages)
  - [Overview](#overview)
  - [Table of Contents](#table-of-contents)
  - [Prerequisites](#prerequisites)
  - [Stage 1 – Manual Deployment](#stage-1--manual-deployment)
    - [Steps](#steps)
  - [Stage 2 – Automated Deployment with Bash Scripts](#stage-2--automated-deployment-with-bash-scripts)
    - [Example Bash Script for App VM](#example-bash-script-for-app-vm)
    - [Example Bash Script for DB VM](#example-bash-script-for-db-vm)
  - [Stage 3 – User Data for Automated EC2 Setup](#stage-3--user-data-for-automated-ec2-setup)
    - [Steps](#steps-1)
  - [Stage 4 – Creating AMIs for App \& DB](#stage-4--creating-amis-for-app--db)
    - [Steps](#steps-2)
  - [Network \& Security](#network--security)
  - [Troubleshooting \& Tips](#troubleshooting--tips)

---

## Prerequisites

* AWS account with IAM permissions for EC2, AMIs, and security groups
* Ubuntu 22.04 LTS for all EC2 instances
* Node.js 20+ on App VM
* MongoDB on DB VM
* PM2 and Nginx on App VM
* Ports: SSH 22, App 3000, MongoDB 27017

> Each stage builds on the previous one. Stage 1 is fully manual, Stage 2 automates deployments with scripts, Stage 3 uses user-data for one-step EC2 setup, and Stage 4 creates reusable images.

---

## Stage 1 – Manual Deployment

**Purpose:** Learn the full deployment process by doing it step-by-step manually.

### Steps

1. **Launch EC2 instances** for App and DB tiers
2. Configure **security groups**
3. **Install dependencies on App VM:**

```bash
sudo apt update
curl -fsSL https://deb.nodesource.com/setup_20.x | sudo -E bash -
sudo apt install -y nodejs
sudo npm install -g pm2
```

4. **Clone and install Sparta app:**

```bash
git clone https://github.com/sherinbinny/tech515-sparta-app.git
cd sparta-app
npm install
pm2 start app.js --name sparta-app
pm2 save
pm2 startup
pm2 status
```

5. **Install MongoDB on DB VM:**

```bash
sudo apt install -y mongodb-org
sudo systemctl start mongodb
sudo systemctl enable mongodb
mongod --version
sudo systemctl status  mongod
hostname -I
```

sudo nano /etc/mongod.conf: set bindIP to 0.0.0.0

6. **Configure Nginx** for reverse proxy to `http://localhost:3000` (optional)

**Outcome:** You now have a working Sparta app running manually on AWS.

---

## Stage 2 – Automated Deployment with Bash Scripts

**Purpose:** Automate the deployment of both App and DB tiers for repeatable, fast setup.

### Example Bash Script for App VM

[link](../sparta-app-deploy/scripts/scripts-stage3/prov-app.sh)

### Example Bash Script for DB VM


[link](../sparta-app-deploy/scripts/scripts-stage3/prov-db.sh)


---

## Stage 3 – User Data for Automated EC2 Setup

**Purpose:** Automate EC2 instance provisioning so that App VM is configured immediately upon launch.

### Steps

1. Create **user-data scripts** for App VM. Example:

**App VM user-data:**

```bash
#!/bin/bash
apt update && apt upgrade -y
apt install -y nodejs npm nginx
npm install -g pm2
git clone https://github.com/sherinbinny/tech515-sparta-app.git /home/ubuntu/sparta-app
cd /home/ubuntu/sparta-app
npm install
pm2 start app.js --name sparta-app
pm2 save
pm2 startup
```

1. During EC2 launch, paste the relevant script under **Advanced Details → User data**.

**Outcome:** App VM is fully provisioned on launch without any manual setup.

---

## Stage 4 – Creating AMIs for App & DB

**Purpose:** Create reusable images so new EC2 instances launch with pre-installed Sparta app or MongoDB.

### Steps

1. After configuring App and DB VMs (via manual, script, or user-data), **stop the instance**.
2. In AWS Console → EC2 → Instances → **Actions → Create Image**
3. Name the image clearly, e.g.:

   * App VM: `sparta-app-ami-v1`
   * DB VM: `sparta-db-ami-v1`
4. Wait for the AMI to finish creating.
5. Use these AMIs to launch new instances instantly with all dependencies and configurations already applied.


---

## Network & Security

* Security groups restrict access:

  * App VM: SSH + HTTP + App port 3000
  * DB VM: MongoDB port 27017 only from App VM


---

## Troubleshooting & Tips

| Issue                    | Fix                                                                  |
| ------------------------ | -------------------------------------------------------------------- |
| App not reachable        | Check Nginx config, firewall, PM2 status                             |
| MongoDB connection fails | Ensure security group allows App VM access, check DB_HOST variable                           |
| Deployment scripts fail  | Verify repo URL, Node.js version, script permissions                 |
