
# **1. Does being the owner of a file mean you have full permissions on that file? Explain.**

**No.**
Being the owner **does not automatically mean** you have full permissions.

You only get **whatever permissions are set in the “User” section** of the file’s permissions.

Example:
If the file permissions are `r--r--r--`, the owner only has read access, not write or execute.

So ownership = control of the file’s permissions, **not** unlimited access.

---

# **2. If you give permissions to the User entity, what does this mean?**

The **User** entity refers to the *owner* of the file.

Giving permissions to User means:

* These are the permissions for the person who created or owns the file.
* Only the owner gets these permissions.

Example:
If user permissions are `rw-`, the owner can read and write the file.

---

# **3. If you give permissions to the Group entity, what does this mean?**

The **Group** entity refers to all users who belong to the file’s group.

Giving permissions to Group means:

* Anyone in that group will have those permissions.
* This is useful for team collaboration.

Example:
If group permissions are `r--`, all group members can read the file, but not write it.

---

# **4. If you give permissions to the Other entity, what does this mean?**

“**Other**” means **everybody else on the system** who is *not*:

* the owner
* in the group

Permissions here apply to all remaining users.

Example:
If Other permissions are `---`, everyone else has **no access at all**.

---

# **5. Scenario:**

**You give the following permissions to a file:**

* **User:** read-only → `r--`
* **Group:** read + write → `rw-`
* **Other:** read + write + execute → `rwx`

**You are logged in as the owner of the file. What permissions will *you* have?**

You will have **only the User permissions**.
Even if the Group or Other permissions are more powerful, **your access is determined only by the User section**.

So your permissions =
➡️ **read-only**

**Explanation:**
Linux checks permissions in this order:

1. Are you the user? → apply user permissions
2. If not, are you in the group? → apply group permissions
3. If not, apply other permissions

Since you *are* the owner, only the User section applies, so you get **read-only** access.

---

# **6. Analyse this line:**

```
-rwxr-xr-- 1 tcboony staff 123 Nov 25 18:36 keeprunning.sh
```

Let’s break it down:

### **File type:**

* `-` → this is a **regular file** (not a directory)

---

### **Permissions:** `rwx r-x r--`

* **User (owner):** `rwx`
  → read, write, execute
* **Group:** `r-x`
  → read, execute
  → cannot write
* **Other:** `r--`
  → read only
  → cannot write or execute

---

### **Owner:**

`tcboony` → this user owns the file.

### **Group:**

`staff` → this is the group assigned to the file.

---

### **Number of links:**

`1` → the file has one link (normal for most files)

---

### **Size:**

`123` → file size in bytes.

---

### **Last modification date/time:**

`Nov 25 18:36`

---

### **File name:**

`keeprunning.sh` → looks like a shell script
Also makes sense because it has execute permission.

