# **Task: Use App VM as Jumpbox into DB VM**

**Objective:**
Access a DB VM that has **no public IP** by routing through the App VM, which acts as a jumpbox. Works in both:

1. Custom VPC (2-tier deployment)
2. Default VPC (with DB public IP removed)

---

## **Step 0: Prerequisites**

* **App VM** (jumpbox) in the same VPC as the DB VM

  * Must have **public IP** so you can SSH into it from your local machine
* **DB VM**

  * No public IP
  * Private IP reachable from App VM
* SSH key that can access both VMs

---

### **Step 1: Check DB VM Security Group**

1. Go to AWS → EC2 → Security Groups → DB VM SG.
2. Make sure the **inbound rule** allows SSH (port 22) **from the App VM only**. You can do it in two ways:

   * **Preferred:** Use the **App VM security group** as the source.

     * Type: SSH
     * Protocol: TCP
     * Port: 22
     * Source: `sg-xxxxxx` (App VM SG)
   * **Alternative (for testing):** Use the App VM **private IP** directly.

**Important:** Without this rule, the jumpbox cannot connect to DB VM on port 22 → timeout.

---

## **Step 2: Verify connectivity**

1. SSH into App VM from your local machine:

```bash
ssh -i my-key.pem ubuntu@<APP_PUBLIC_IP>
```

**Expected:** You log into the App VM successfully.

2. From App VM, test if you can reach DB VM via private IP:

```bash
ping <DB_PRIVATE_IP>

ping 172.31.60.227
# or
ssh -i my-key.pem ubuntu@<DB_PRIVATE_IP>
```

**Expected:**

* DB VM **responds to ping/SSH** if security group allows App VM SG as source for port 22.
* If you get timeout → adjust DB VM SG inbound rule to allow **SSH from App VM SG**.

---

## **Step 3: SSH into DB VM via Jumpbox**

Two common approaches: **direct SSH using ProxyJump** or **manual hopping**.

### **Option 1: Using ProxyJump (Recommended)**

From your local machine:

```bash
ssh -i my-key.pem -J ubuntu@<APP_PUBLIC_IP> ubuntu@<DB_PRIVATE_IP>

ssh -i /Users/sherinbinny/.ssh/tech515-sherin-aws.pem -J ubuntu@34.252.156.30 ubuntu@172.31.60.227
```

* `-J` tells SSH: first connect to App VM, then forward connection to DB VM.
* You only need the DB VM **private IP**.

**Expected:**

* You land inside DB VM.
* No public IP is needed on DB VM.

**Verify:**

```bash
whoami
hostname
```

* You can run MongoDB commands directly on the DB VM.

---

## **Step 4: Verify App Can Still Talk to DB**

1. SSH into App VM:

```bash
ssh ubuntu@<APP_PUBLIC_IP>

or ping command
```

2. Curl `/posts` page locally on App VM:

```bash
curl http://localhost:3000/posts
```

**Expected:**

* App can still connect to DB via private IP.
* Jumpbox setup does **not break your app functionality**.

---

## **Security Benefits**

* DB VM has **no public IP** → fully hidden.
* Only accessible from App VM.
* App VM acts as **controlled entry point**.
* You can restrict SSH access to App VM to your **IP only**.