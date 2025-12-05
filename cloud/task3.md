### **1. What numeric values are assigned to each permission?**

* **Read (r)** → 4
* **Write (w)** → 2
* **Execute (x)** → 1

---

### **2. What numeric values would you use to assign read + write permissions?**

* **Read + Write (`rw-`)** → 4 + 2 = **6**

---

### **3. What numeric values would you use to assign read, write and execute permissions?**

* **Read + Write + Execute (`rwx`)** → 4 + 2 + 1 = **7**

---

### **4. What numeric values would you use to assign read and execute permissions?**

* **Read + Execute (`r-x`)** → 4 + 0 + 1 = **5**

---

### **5. Often, a file or directory's mode/permissions are represented by 3 numbers. What do you think 644 would mean?**

* **6 (User/Owner)** → read + write (`rw-`)
* **4 (Group)** → read-only (`r--`)
* **4 (Other)** → read-only (`r--`)

So **644** means: the owner can read and write, and everyone else can only read.
