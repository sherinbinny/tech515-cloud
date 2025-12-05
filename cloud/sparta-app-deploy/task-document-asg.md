# AWS Auto Scaling Group Deployment with Load Balancer

## Architecture

A single Load Balancer distributes traffic to three application virtual machines managed by an Auto Scaling Group.

```
User
  ↓
Application Load Balancer
  ↓     ↓     ↓
 VM-1  VM-2  VM-3
(Auto Scaling Group)
```

Diagram:

![AWS Auto Scaling Diagram](images/20.png)

---

## Step 1: Prepare a Working Application AMI

Before creating the Auto Scaling Group, a **fully working EC2 instance** must be created first.

This instance must include:
- Node.js installed
- Nginx installed and running
- PM2 installed
- Your application running correctly

Check the application is working by opening:

```
http://<EC2-PUBLIC-IP>:3000
```

### Why this is needed
Auto Scaling launches new servers by **cloning this image**, so everything must already be installed and working.

---

## Step 2: Create an AMI from the Working App

1. Go to **EC2 → Instances**
2. Select the app instance
3. Click **Actions → Image → Create Image**
4. Give it a clear name (e.g. `sparta-app-ami`)

This AMI will now be used by Auto Scaling.

---

## Step 3: Create a Launch Template (Only Pre-Created Resource)

The Launch Template defines how every Auto Scaling VM will be built.

1. Go to **EC2 → Launch Templates**
2. Click **Create Launch Template**
3. Select:
   - Your App AMI
   - Instance type: `t3.micro`
   - Your key pair
   - Security group allowing:
     - Port 22 (SSH)
     - Port 80 (HTTP)
     - Port 3000 (App)

### Why this is needed
The Launch Template acts as the **blueprint** for every instance created by the Auto Scaling Group.

---

## Step 4: Create the Auto Scaling Group

This step creates everything else automatically:
- Load Balancer
- Target Group
- EC2 Instances
- Health Checks

1. Go to **EC2 → Auto Scaling Groups**
2. Click **Create Auto Scaling Group**
3. Select your existing **Launch Template**

---

## Step 5: Configure Networking (Inside ASG)

- Select your **VPC**
- Select **multiple public subnets**

### Why this is needed
Using multiple subnets ensures the system remains available if one zone fails.

---

## Step 6: Attach Load Balancer (Inside ASG)

- Select **Create a new Application Load Balancer**
- Create a **new Target Group**
- Listener on **Port 80**

### Why this is needed
The Load Balancer:
- Distributes traffic evenly
- Performs health checks
- Prevents downtime

---

## Step 7: Set Auto Scaling Capacity

| Setting | Value |
|--------|--------|
| Desired | 2 |
| Minimum | 1 |
| Maximum | 3 |

This allows the system to scale safely without overloading.

---

## Step 8: Enable Health Checks

- Health check type: **ELB + EC2**
- Grace period: **300 seconds**

This allows new instances time to fully start before being checked.

---

## Step 9: Create the Auto Scaling Group

Once confirmed, AWS automatically launches:
- Multiple app instances
- Load Balancer
- Target Group
- Health monitoring

---

## Step 10: Access the Application

1. Go to **EC2 → Load Balancers**
2. Copy the **DNS name**
3. Open it in your browser:

```
http://<LOAD-BALANCER-DNS>
```

If the homepage loads, the deployment is successful.

---

## Step 11: Test Auto Healing (High Availability)

1. Go to **EC2 → Instances**
2. Manually **terminate one ASG instance**

### What should happen
- Auto Scaling detects the missing server
- A **new instance is automatically created**
- Traffic continues without interruption

This confirms that **high availability is working correctly**.





![AWS Auto Scaling Diagram](images/1.png)

<br><br><br>

![AWS Auto Scaling Diagram](images/2.png)

<br><br><br>

![AWS Auto Scaling Diagram](images/3.png)

<br><br><br>

![AWS Auto Scaling Diagram](images/4.png)

<br><br><br>

![AWS Auto Scaling Diagram](images/5.png)

<br><br><br>

![AWS Auto Scaling Diagram](images/6.png)

<br><br><br>

![AWS Auto Scaling Diagram](images/7.png)

<br><br><br>

![AWS Auto Scaling Diagram](images/8.png)

<br><br><br>

![AWS Auto Scaling Diagram](images/9.png)

<br><br><br>

![AWS Auto Scaling Diagram](images/10.png)

<br><br><br>

![AWS Auto Scaling Diagram](images/11.png)

<br><br><br>

![AWS Auto Scaling Diagram](images/12.png)

<br><br><br>

![AWS Auto Scaling Diagram](images/13.png)

<br><br><br>

![AWS Auto Scaling Diagram](images/14.png)

<br><br><br>

![AWS Auto Scaling Diagram](images/15.png)

<br><br><br>

![AWS Auto Scaling Diagram](images/16.png)

<br><br><br>

![AWS Auto Scaling Diagram](images/17.png)

<br><br><br>

![AWS Auto Scaling Diagram](images/18.png)

<br><br><br>

![AWS Auto Scaling Diagram](images/19.png)

<br><br><br>









## Load testing with Apache Bench
 
 
In AWS...
1. ssh into your app VM
2. select the app instance
3. scroll down and select the 'Monitoring' section
4. on the right hand side, select "Manage detailed monitoring"
5. select "enable" then "confirm". To disable, you go back and unselect "enable" the confirm.
6. click on the 3-dots under the "Manage detailed monitoring" button, select "Go to Dashboard".
 
## Step 1: Create Launch Template
 
**For App VM:**
 
1. Go to your AMI -> Actions -> Launch template
2. Naming convention: tech515-anika-for-asg-app-lt
3. Select "My AMIs" -> "Owned by me"
4. Instance type: t3.micro (same one as usual)
5. Select your keypair: tech515-anika-aws
6. Select security group:
   - Existing security group for the app: allows-ssh-http
7. Modify user data: Add the prov-app script (only app. not DB, ensure pm2 is running the app - at this stage this has to be manually done because we did not add to our script to automate the pm2 upon reboot -> 502 Bad Gateway). Add the following in user data:
 
   ```
   #!/bin/bash
   cd repo/app
   pm2 start app.js
   ```
 
<!-- Ctrl + ] for lining up code with bullet points -->
 
8. Select the template and 'Launch instance'
9.  Select Tags, give it a name tag (when instance is unnamed)
 
 
## Step 2: Create AWS ASG
 
10. Go to EC2 -> Auto Scaling Groups -> Create Auto Scaling Group
11. Name it: tech515-anika-app-asg
12. Availability Zones: must select three different availabilities // 1a, 1b, 1c:
 
    - euw1-az3 (eu-west-1a) | subnet-06a25b2686d2179e1 (tech264-priyan-public-subnet)172.31.4.0/24
 
    - euw1-az1 (eu-west-1b) | subnet-0e9b6138ff1ce18f2 (DevOpsStudentSubnet)172.31.1.0/24
 
    - euw1-az2 (eu-west-1c) | subnet-013b0b0deea20b0e5 (default-subnet-eu-west-1c)
 
![subnets to select](../../images/subnets.png)
 
13. Load balancer: Application Load Balancer
14. Name it: tech515-anika-app-asg-lb
15. Load balancer scheme: Internet facing
16. Listeners: port 80 (http), create a new target group the first time:
    - tech515-anika-app-asg-lb-tg
    - Next time select existing target group.
17. Under Health checks -> Turn on elastic health check types
18. Health check grace period: 180 seconds (3 minutes)
    - This is how long the health check waits for the app to load, otherwise if it doesn't allow the app to load on time the health check will break.
18. Group size:
    - Desired: 2
    - Min: 2
    - Max: 3
19. Add tag:
    - Key: Name
    - Value: tech515-anika-app-asg-HA-SC
20. Go inside the template -> Load balancer -> click on the link on your load balancer name tag -> Copy the Public DNS (and paste it on fresh URL and now you should have a frontdoor to the link instead of showing IP address alone)
   <br>
 
When an instance managed by the auto scaling group is deleted, the auto scaling will realise at some point of the missing instance and recreate it. Has good recovery.
 
How to delete the auto scaling group properly:
1. Delete the load balancer
2. Delete the target group (if the load balancer is gone already it will say None associated in the Load balancer column)
3. Delete the ASG (Auto Scaling group itself)
 
It is necessary to delete your ASG or it will keep making instances.
 
 
Inside terminal...
 
1. Run `sudo apt update -y && sudo apt upgrade -y`
2. Installing Apache Bench: `sudo apt-get install apache2-utils`
3. Format for ab command:
    (below if the sparta-app public IP address of the running app)
    ```
    ab -n 1000 -c 100 http://3.250.197.77/
    ```
    The ab command stands for "Apache Benchmark". It is a command-line utility used for testing the performance and load capacity of an HTTP web server. The tool works by sending a specified number of concurrent requests to a web server and then reports various metrics, such as:
      - The time taken for all requests to be processed.
      - The number of requests served per second.
      - The number of failed requests.
      - Average latency and response times for individual requests.
 
    While originally developed for testing the Apache HTTP Server, it can be used to benchmark any web server or HTTP-based API. The ab tool is a simple, lightweight option often included by default in Linux/Unix systems as part of the apache2-utils package