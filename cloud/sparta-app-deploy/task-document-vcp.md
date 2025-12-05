# AWS 2-Tier App Deployment – VPC to `/posts` Working

![Image](images/vcp/a.png)
<br><br><br>

![Image](images/vcp/b.png)
<br><br><br>


# PART 1 – NETWORK FOUNDATION (VPC)

## 1. Create the VPC (The Network Container)

![Image](images/vcp/1.png)
<br><br><br>

![Image](images/vcp/2.png)
<br><br><br>

* Created a new VPC with CIDR: `10.0.0.0/16`
* This acts as the **private cloud network**

✅ Output:

* 1 Custom VPC created

---

## 2. Create Subnets (Public & Private)

![Image](images/vcp/3.png)
<br><br><br>

![Image](images/vcp/4.png)
<br><br><br>

![Image](images/vcp/5.png)
<br><br><br>

Two subnets were created:

| Subnet Type    | CIDR          | Purpose    |
| -------------- | ------------- | ---------- |
| Public Subnet  | `10.0.2.0/24` | App Server |
| Private Subnet | `10.0.3.0/24` | Database   |

✅ Output:

* DB is not publicly accessible

---

## 3. Create and Attach Internet Gateway

![Image](images/vcp/7.png)
<br><br><br>

![Image](images/vcp/8.png)
<br><br><br>

![Image](images/vcp/9.png)
<br><br><br>

![Image](images/vcp/10.png)
<br><br><br>

* Created an **Internet Gateway**
* Attached it to the VPC

✅ Without this, the app cannot be accessed from the browser.

---

## 4. Public Route Table Configuration

![Image](images/vcp/11.png)
<br><br><br>

![Image](images/vcp/12.png)
<br><br><br>

![Image](images/vcp/13.png)
<br><br><br>

### 4.1 Create Public Route Table

![Image](images/vcp/11.png)
<br><br><br>

![Image](images/vcp/12.png)
<br><br><br>

![Image](images/vcp/13.png)
<br><br><br>

![Image](images/vcp/14.png)
<br><br><br>

![Image](images/vcp/15.png)
<br><br><br>

![Image](images/vcp/16.png)
<br><br><br>

* Associated it with the **Public Subnet**

### 4.2 Add Internet Route

* Destination: `0.0.0.0/0`
* Target: Internet Gateway

✅ This allows **only the public subnet** to access the internet.

<br><br><br>

![Image](images/vcp/17.png)
<br><br><br>


---

# PART 2 – DATABASE SETUP (PRIVATE SUBNET)

![Image](images/vcp/18.png)
<br><br><br>

![Image](images/vcp/19.png)
<br><br><br>

![Image](images/vcp/20.png)
<br><br><br>

![Image](images/vcp/21.png)
<br><br><br>


* Launched DB EC2 in **Private Subnet**

## DB Security Group

| Rule    | Port  | Source             |
| ------- | ----- | ------------------ |
| MongoDB | 27017 | App Security Group |

✅ Only the app can talk to the database.

✅ Database is running but **not publicly accessible**.

---

# PART 3 – APPLICATION SETUP (PUBLIC SUBNET)

![Image](images/vcp/22.png)
<br><br><br>

![Image](images/vcp/23.png)
<br><br><br>

![Image](images/vcp/24.png)
<br><br><br>

![Image](images/vcp/25.png)
<br><br><br>

![Image](images/vcp/26.png)
<br><br><br>

![Image](images/vcp/27.png)
<br><br><br>

![Image](images/vcp/28.png)
<br><br><br>


* Launched App EC2 in **Public Subnet**

## App Security Group

| Rule     | Port | Source    |
| -------- | ---- | --------- |
| HTTP     | 80   | 0.0.0.0/0 |
| Node App | 3000 | 0.0.0.0/0 |
| SSH      | 22   | My IP     |


## User data

```
cd ...
export DB_HOST=mongodb://<PRIVATE_DB_IP>:27017/posts
pm2 start app.js
```

* Deployed Sparta test app


# Deletion


![Image](images/vcp/29.png)
<br><br><br>