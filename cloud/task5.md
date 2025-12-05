### **1. What is piping?**

Piping is a way to **send the output of one command directly as input to another command**.

Instead of saving the output to a file first, piping passes it along the chain immediately.
Think of it like a “conveyor belt” between commands.

---

### **2. How is piping different from redirection using `>` or `>>`?**

* **Piping (`|`)** → sends output of one command to another command for further processing
* **Redirection (`>` or `>>`)** → sends output to a **file** instead of the terminal

Example:

* Piping: `ls | grep txt` → output of `ls` goes to `grep`
* Redirection: `ls > files.txt` → output of `ls` goes to `files.txt`

---

### **3. What character is used for piping?**

```
|
```

(The vertical bar)

---

### **4. Example of a command using piping once**

```
ls -l | grep ".txt"
```

* `ls -l` lists files
* `grep ".txt"` filters only files ending with `.txt`

---

### **5. Example of a command using piping twice**

```
ps aux | grep python | sort -k 3 -nr
```

* `ps aux` → lists all running processes
* `grep python` → filters only Python processes
* `sort -k 3 -nr` → sorts by CPU usage (column 3), descending

---

### **6. Example of a command using piping twice, then sending output to a file**

```
ps aux | grep python | sort -k 3 -nr > python_processes.txt
```

* Same as above, but now the final sorted output is saved to `python_processes.txt` instead of the terminal.