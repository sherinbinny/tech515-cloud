### **1. What is a stream in Linux?**

A stream is a **flow of data** that a program reads from or writes to.

* Input streams → where a program gets data from
* Output streams → where a program sends data to

Linux uses streams to manage input and output in a consistent way.

---

### **2. What are the 3 data streams?**

| Stream                       | Number | Description                                        |
| ---------------------------- | ------ | -------------------------------------------------- |
| **Standard Input (stdin)**   | 0      | Data coming into a program (keyboard, file input)  |
| **Standard Output (stdout)** | 1      | Normal program output (text displayed on terminal) |
| **Standard Error (stderr)**  | 2      | Error messages from a program                      |

---

### **3. Create a new file and run a command that outputs to two streams**

```bash
touch new.txt
ls missing_directory new.txt
```

* `missing_directory` → **does not exist**, so `ls` outputs an **error message** → goes to **stderr**
* `new.txt` → exists, so `ls` outputs **normal listing** → goes to **stdout**

Now you have output on **two separate streams**.

---

### **4. How can we direct each stream to a file (one at a time)?**

* **Redirect stdout only:**

```bash
ls missing_directory new.txt > out.txt
```

* **Redirect stderr only:**

```bash
ls missing_directory new.txt 2> error.txt
```

Here:

* `>` or `1>` → redirects **stdout**
* `2>` → redirects **stderr**

---

### **5. How can we direct both streams to a file separately?**

* stdout → one file
* stderr → another file

```bash
ls missing_directory new.txt > out.txt 2> error.txt
```

---

### **6. Which stream is directed to a file by default?**

* By default, `>` redirects **stdout** (stream 1)

---

### **7. How can we direct both output streams to a file in one command?**

You can combine streams with `&>` (or `> file 2>&1`):

**Option 1:**

```bash
ls missing_directory new.txt &> combined.txt
```

**Option 2 (older syntax):**

```bash
ls missing_directory new.txt > combined.txt 2>&1
```

* This sends **both stdout and stderr** into `combined.txt`.