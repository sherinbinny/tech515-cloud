### **1. What does `>` do?**

The `>` symbol **redirects the output of a command to a file**, **overwriting** the file if it already exists.

Example:

```
echo "Hello world" > myfile.txt
```

* If `myfile.txt` exists, its content is **replaced** with "Hello world"
* If it doesn’t exist, it’s created with the content.

---

### **2. How is appending different?**

Appending uses `>>`. Instead of replacing the file content, it **adds the new output to the end** of the file.

* `>` → overwrite
* `>>` → append

---

### **3. Example of a command that appends to a file**

```
echo "Another line" >> myfile.txt
```

* This adds "Another line" to the **end of myfile.txt** without deleting existing content.