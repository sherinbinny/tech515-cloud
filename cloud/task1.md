# **1. Why is managing file ownership important?**

Every file in Linux has an **owner** and a **group**, and each of these has specific **permissions**.
Managing ownership is important because:

* It controls **who can access or modify the file**
* It protects the system from **unauthorized changes**
* It ensures that **only the correct users** can run programs or edit configuration files
* It prevents accidental or harmful actions by users who shouldn’t have access

In short, ownership keeps the system secure and organized by deciding *who is allowed to do what* with each file.

---

# **2. What is the command to view file ownership?**

The standard command is:

```
ls -l
```

This displays a detailed list of files.
For each file, it shows:

* the permissions
* the **owner**
* the **group**
* size
* last modified date
* filename

Example output:

```
-rw-r--r-- 1 sherin staff 1200 Nov 19 notes.txt
```

Here:

* `sherin` = owner
* `staff` = group

---

# **3. What permissions are set when a user creates a file or directory? Who does it belong to?**

### **Ownership**

When you create a file or directory:

* **You** become the owner
* It is assigned to your **primary group** (e.g., `staff`, `users`, or something similar)

Linux does this automatically.

---

### **Permissions**

Permissions depend on the **umask** (a setting that controls default permissions).

But generally:

### **Files**

* Maximum possible permissions: **666** → rw-rw-rw-
  (Files never get execute permission by default)
* After umask (usually 022), you get:
  **rw-r--r-- (644)**
  → owner can read/write, others can only read

### **Directories**

* Maximum possible permissions: **777** → rwxrwxrwx
* After umask (usually 022), you get:
  **rwxr-xr-x (755)**
  → owner can read/write/enter, others can read/enter but not write

---

# **4. Why does the owner, by default, not receive X permissions when they create a file?**

Linux plays it safe.

Files start without **execute (x)** permissions because:

* The system cannot assume your new file is a program or script.
* Many newly created files are just text, notes, configs, or data — not executable code.
* Giving `x` automatically would be a security risk.

So, to run a script or program, you must *manually* add execute permission using:

```
chmod +x filename
```

Directories *do* get x permission because you need it to “enter” the directory.

---

# **5. What command is used to change the owner of a file or directory?**

The command is:

```
chown
```

### Examples:

Change owner:

```
sudo chown sherin file.txt
```

Change owner and group:

```
sudo chown sherin:staff file.txt
```
