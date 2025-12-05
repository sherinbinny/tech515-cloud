# monitoring


## **Step 1: Setup CloudWatch Dashboard**

A **CloudWatch dashboard** lets you visualize metrics from AWS services in one place, like CPU usage, memory, network, etc.

**Steps:**

1. **Login to AWS Console** → Search for **CloudWatch** and open it.
2. In the left menu, click **Dashboards** → **Create dashboard**.
3. Give your dashboard a name, e.g., `EC2-Monitoring-Dashboard`.
4. Click **Create dashboard**.
5. You’ll be asked to **Add widgets**:

   * Choose **Line** widget → click **Configure**.
   * Under **Metrics**, select **EC2** → **Per-Instance Metrics** → choose your **app EC2 instance** → select **CPUUtilization**.
   * Click **Create widget**.
6. You should now see a graph of your EC2’s CPU usage on the dashboard.
7. To enable **detailed monitoring**, your EC2 instance needs it turned on:

   * Go to **EC2 → Instances → select your app instance**.
   * Click **Actions → Monitor and troubleshoot → Enable detailed monitoring**.
   * This allows metrics to be collected every **1 minute** instead of 5 minutes (default).

**Result:** A dashboard that shows real-time CPU utilization for your EC2 instance. Take a **screenshot** of this graph.

---

## **Step 2: Create a CPU Usage Alarm**

A CPU alarm will **notify you via email** when your EC2 instance CPU goes above a threshold.

**Steps:**

1. In **CloudWatch**, click **Alarms → Create Alarm**.
2. Click **Select metric** → **EC2 → Per-Instance Metrics → CPUUtilization → your app EC2 instance → Select metric**.
3. Click **Next**.
4. Set **Threshold**:

   * For testing, set a **low threshold** like **5%**, so it will trigger easily.
   * Condition: **Greater than 5% for 1 datapoint within 1 minute**.
5. Click **Next → Configure actions**:

   * **Send a notification to an SNS topic** → click **Create topic**.
   * Give it a name, e.g., `CPUAlertTopic`.
   * Enter your **email address** → **Create topic**.
6. Click **Next → Add name**:

   * Alarm name: `AppInstance-CPU-Alarm`.
7. Click **Create alarm**.

---

## **Step 3: Trigger the Alarm**

To test the alarm:

1. SSH into your **EC2 app instance**.
2. Run CPU-intensive commands to push CPU usage above 5%:

   * Option 1: Run a loop command:

     ```bash
     yes > /dev/null &
     ```

     (This will run until you stop it with `killall yes`.)
   * Option 2: Run **Apache Bench** if installed:

     ```bash
     sudo apt update && sudo apt install apache2-utils
     ab -n 100000 -c 100 http://localhost/
     ```
3. Wait 1–2 minutes for CloudWatch to detect the spike.
4. Check your email → you should get an **alarm notification**.

**Result:** Screenshot of the email you received.

---

## **Step 4: Cleanup (Important!)**

CloudWatch dashboards and alarms cost money if left running. Remove them:

1. Go to **CloudWatch → Dashboards** → select your dashboard → **Actions → Delete dashboard**.
2. Go to **Alarms → select your CPU alarm → Actions → Delete**.
3. Go to **SNS → Topics → select your topic → Delete**.

---
---

## **Step 0: Pre-Requisites**

Before you start, make sure you have:

1. **An AWS account** with permissions to create CloudWatch dashboards, alarms, and SNS topics.
2. **An EC2 instance** running (your app instance).
3. **SSH access** to your EC2 instance (so you can simulate CPU usage).
4. **An email address** that you can access (for receiving notifications).

---

## **Step 1: Create a CloudWatch Dashboard**

A **dashboard** is like a control panel where you can **visualize metrics** (CPU, memory, network) from your EC2 or other services.

### **Step 1.1: Open CloudWatch**

1. Login to AWS console → search for **CloudWatch** in the top search bar → click it.
2. In the left menu, click **Dashboards**.

### **Step 1.2: Create a Dashboard**

1. Click **Create dashboard**.
2. Enter a **name**, e.g., `EC2-Monitoring-Dashboard`.
3. Click **Create dashboard**.

### **Step 1.3: Add a Widget**

1. After creating, AWS asks you to **add a widget**. Widgets are like graphs or charts on the dashboard.
2. Choose **Line** (good for CPU trends) → click **Configure**.

### **Step 1.4: Select Metrics**

1. Under **Metrics**, select **EC2 → Per-Instance Metrics → CPUUtilization**.
2. Select your **app EC2 instance** from the list.
3. Click **Create widget**.

✅ **Result:** You now have a live graph of CPU usage on your dashboard. Initially, it might be flat if your instance is idle.

### **Step 1.5: Enable Detailed Monitoring (Optional but Recommended)**

By default, EC2 sends metrics **every 5 minutes**. For better monitoring, enable **detailed monitoring** (1-minute intervals).

1. Go to **EC2 → Instances → select your app instance**.
2. Click **Actions → Monitor and troubleshoot → Enable detailed monitoring**.

Now your dashboard will update every minute instead of every 5 minutes.

---

## **Step 2: Create a CPU Usage Alarm**

A **CloudWatch alarm** notifies you when metrics cross a threshold. We’ll set it to **notify you by email** when CPU goes above 5% (so it’s easy to test).

### **Step 2.1: Open Alarms**

1. In CloudWatch, click **Alarms → All alarms → Create alarm**.
2. Click **Select metric → EC2 → Per-Instance Metrics → CPUUtilization → select your app EC2 instance** → **Select metric**.

### **Step 2.2: Set Alarm Threshold**

1. Set **Threshold type** to **Static**.
2. Choose **Greater than** → enter **5** (5% CPU).
3. **Period:** 1 minute (so it checks every minute).
4. **Datapoints to alarm:** 1 out of 1 (so it triggers immediately when threshold is exceeded).

### **Step 2.3: Configure Actions**

1. For **Notification**, select **Send a notification to an SNS topic**.
2. If you don’t have a topic yet, click **Create topic**:

   * Name: `CPUAlertTopic`
   * Email endpoint: enter your email.
3. Click **Create topic** → **Next**.

### **Step 2.4: Name Your Alarm**

* Name your alarm: `AppInstance-CPU-Alarm`
* Click **Create alarm**.

✅ **Result:** Your alarm is ready. It will turn **ALARM** if CPU > 5%, and AWS will send an email to the address you provided.

---

## **Step 3: Trigger the Alarm**

You need to generate CPU usage to trigger the alarm.

### **Step 3.1: SSH into Your EC2 Instance**

* On your local machine, run:

```bash
ssh -i your-key.pem ubuntu@<your-ec2-public-ip>
```

### **Step 3.2: Simulate High CPU Usage**

Option 1: **Simple CPU loop**

```bash
yes > /dev/null &
```

* This will push CPU usage to 100%.
* To stop it: `killall yes`

Option 2: **Use Apache Bench (ab) for web request stress**

```bash
sudo apt update && sudo apt install apache2-utils -y
ab -n 100000 -c 100 http://localhost/
```

* This sends many requests to your web server, increasing CPU.

### **Step 3.3: Check CloudWatch Dashboard**

* Go back to CloudWatch dashboard → CPU graph should spike.
* Within a minute, the alarm should change to **ALARM**.

### **Step 3.4: Check Your Email**

* AWS sends an email notification from **SNS**.
* It will say something like:

  > Alarm Name: AppInstance-CPU-Alarm
  > State: ALARM
  > Reason: Threshold Crossed: 5%

✅ **Result:** Screenshot of this email.

---

## **Step 4: Cleanup**

CloudWatch dashboards, alarms, and SNS topics cost money if left running.

1. **Delete dashboard:**

   * CloudWatch → Dashboards → Select your dashboard → Actions → Delete dashboard.
2. **Delete alarm:**

   * CloudWatch → Alarms → Select alarm → Actions → Delete.
3. **Delete SNS topic:**

   * SNS → Topics → Select your topic → Delete.

✅ **Result:** No unnecessary resources left in AWS.

---




![Image](images/alarm/1.png)
<br><br><br>

![Image](images/alarm/2.png)
<br><br><br>

![Image](images/alarm/3.png)
<br><br><br>

![Image](images/alarm/4.png)
<br><br><br>

![Image](images/alarm/5.png)
<br><br><br>

![Image](images/alarm/6.png)
<br><br><br>

![Image](images/alarm/7.png)
<br><br><br>

![Image](images/alarm/8.png)
<br><br><br>

![Image](images/alarm/9.png)
<br><br><br>

![Image](images/alarm/10.png)
<br><br><br>

![Image](images/alarm/11.png)
<br><br><br>

![Image](images/alarm/12.png)
<br><br><br>

![Image](images/alarm/13.png)
<br><br><br>

![Image](images/alarm/14.png)
<br><br><br>

![Image](images/alarm/15.png)
<br><br><br>

![Image](images/alarm/16.png)
<br><br><br>

![Image](images/alarm/17.png)
<br><br><br>

![Image](images/alarm/18.png)
<br><br><br>

![Image](images/alarm/19.png)
<br><br><br>

![Image](images/alarm/20.png)
<br><br><br>

![Image](images/alarm/21.png)
<br><br><br>

![Image](images/alarm/22.png)
<br><br><br>

![Image](images/alarm/23.png)
<br><br><br>
