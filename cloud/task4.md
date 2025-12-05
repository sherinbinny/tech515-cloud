### **1. What command changes file permissions?**

The command is:

```
chmod
```

(`chmod` = **change mode**)

---

### **2. To change permissions on a file, what must the end user be? (2 answers)**

* The **owner** of the file
* The **root/superuser**

Only the owner or root can modify a file’s permissions.

---

### **3. Examples of setting permissions on `testfile.txt`**

#### **a) Set User to read, Group to read + write + execute, and Other to read and write only**

**Symbolic syntax:**

```
chmod u=r,g=rwx,o=rw testfile.txt
```

**Numeric syntax:**

* User = read → 4
* Group = read+write+execute → 4+2+1=7
* Other = read+write → 4+2=6

```
chmod 476 testfile.txt
```

---

#### **b) Add execute permissions (to all entities)**

**Symbolic syntax:**

```
chmod +x testfile.txt
```

**Numeric syntax (example if current permissions are 644 → rw-r--r--):**

* 644 + execute → 755

```
chmod 755 testfile.txt
```

---

#### **c) Take write permissions away from Group**

**Symbolic syntax:**

```
chmod g-w testfile.txt
```

**Numeric syntax:**

* Example: if current permissions are 764 (`rwxrw-r--`), removing Group write → 744 (`rwxr--r--`)

```
chmod 744 testfile.txt
```

---

#### **d) Use numeric values to give read + write access to User, read access to Group, and no access to Other**

* User: read + write → 4 + 2 = 6
* Group: read → 4
* Other: none → 0

```
chmod 640 testfile.txt
```

