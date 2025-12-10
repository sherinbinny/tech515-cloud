### **Step 0: Current setup check**

- **What to check:** You have a DB VM and an App VM running in the default VPC. Likely, your DB VM currently has a public IP and allows incoming connections on the DB port (Mongo default: 27017) from anywhere.
- **Verify:** From your app VM, you can `mongosh` or connect to `mongodb://<DB_PUBLIC_IP>:27017/posts` and fetch data. `/posts` page works.

---

### **Step 1: Remove public IP from DB VM**

**Why:** Your DB should never be publicly accessible; only the app VM should talk to it.

1. In AWS console or Terraform, **disable the public IP** for the DB instance:

   - If using Terraform: set `associate_public_ip_address = false` in your DB EC2 resource.
   - If manually via console: stop the instance → Actions → Networking → Manage IP Addresses → uncheck “Auto-assign Public IP”.

2. **Restart the DB VM** to apply the changes if needed.

**What to expect:**

- The DB VM no longer has a public IP.
- You **cannot connect from your local machine** using the previous public IP.
- Connections from the App VM **should still work** if they use the private IP inside the VPC.

**Verify:**

```bash
# From App VM
mongosh mongodb://<DB_PRIVATE_IP>:27017/posts
# or
curl http://localhost:3000/posts  # assuming your app fetches DB correctly
```

- You should still get your posts. If not, note the connection string in the app—it must use the DB's **private IP**.

---

### **Step 2: Create a security group for DB**

**Why:** Limit DB access only to your app VM.

1. Create a new SG in the default VPC (e.g., `db-sg`):

   - Allow **inbound TCP** on Mongo port `27017`.
   - **Source:** your **App VM’s security group ID** (not an IP address!).
   - Outbound: default `All traffic` is fine.

2. Attach this SG to the DB VM.

**What to expect:**

- Only EC2 instances in the App SG can connect to Mongo.
- Any other connection (including your laptop) **will fail**.

**Verify:**

```bash
# From App VM
mongosh mongodb://<DB_PRIVATE_IP>:27017/posts  # should still work

# From your laptop
mongosh mongodb://<DB_PRIVATE_IP>:27017/posts  # should fail now
```

---

### **Step 3: Update App VM security group if needed**

- Usually, App VM doesn’t need changes unless it’s talking to the DB via a specific port.
- Ensure outbound rules allow **TCP 27017 to DB SG** (default outbound `All traffic` usually covers this).

**Verify:**

- `/posts` page should still load correctly.
- DB is now hidden from the internet, only reachable by your App VM.

---

### **Step 4 (Optional): Test isolation**

1. Try `mongosh` from a different VM in the same VPC **not in the App SG** → should **fail**.
2. `/posts` page on App VM → should **still succeed**.
