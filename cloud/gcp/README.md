# Creating an SSH Key Pair for Sparta App on GCP

## Overview

SSH keys provide secure, passwordless access to your virtual machines. Each key pair has:

- **Private key** → stays on your local machine, never share it.
- **Public key** → uploaded to the VM so it recognizes you.

> **Tip:** Use a separate key pair for each project or purpose. Don’t mix your GitHub key with your GCP VM keys.

---

## Steps

### 1. Open Terminal

- Mac/Linux: Terminal

### 2. Navigate to Your `.ssh` Folder

```bash
cd ~/.ssh
```

This keeps your keys organized.

### 3. Generate a New Key Pair

```bash
ssh-keygen -t rsa -b 4096 -C "sherinbinny@gmail.com"
```

- `-t rsa` → RSA algorithm
- `-b 4096` → strong 4096-bit encryption
- `-C` → label the key (your email)

When prompted for a passphrase, you can either type one for extra security or press Enter to skip.

### 4. Verify Your Keys

After running the command, you’ll have two files in your `.ssh` folder:

- `tech515-sherin-gcp-key` → **private key** (keep secret)
- `tech515-sherin-gcp-key.pub` → **public key** (share with the VM)

### 5. Secure Your Private Key

```bash
chmod 400 ~/.ssh/tech515-sherin-gcp-key
```

This ensures only you can read it.

### 6. Upload Public Key to VM

- Copy the contents of `tech515-sherin-gcp-key.pub` to your GCP VM’s `~/.ssh/authorized_keys` file.
- Add it in the VM’s metadata via the GCP Console.

### 7. Test SSH Connection

```bash
ssh -i ~/.ssh/tech515-sherin-gcp-key username@vm_ip
```

- Should connect without asking for a password (if no passphrase was set).

<br><br><br>

# **2-Tier Sparta App Deployment on GCP**

## **1️⃣ Setting up GCP and VMs**

- First, I logged into the **GCP console** and made sure the project `sparta-academy` was selected.
- I created an **SSH key pair** locally using `ssh-keygen` and added the public key to the Compute Engine metadata, so I could SSH into my VMs.
- I created two VMs of type **e2-small**:

  1. `tech515-sherin-db` → MongoDB
    * Region: europe-west2
    * Machine type: e2-small
    * Boot disk: Ubuntu 22.04 LTS
    * Firewall: No need to check HTTP/HTTPS

  2. `tech515-sherin-app` → Node.js app
    * Region: europe-west2
    * Machine type: e2-small
    * Boot disk: Ubuntu 22.04 LTS
    * Firewall: Allow HTTP/HTTPS


Command to use to SSH in: 

```bash
ssh -i ~/.ssh/tech515-sherin-gcp-key sherinbinny@34.105.18.22
```

---

## **2️⃣ Database VM — MongoDB setup**

- I tried installing MongoDB using `sudo apt install -y mongodb` and got **“Package ‘mongodb’ has no installation candidate”**.

  - I realized Ubuntu’s default repo no longer ships the old package.
  - So I switched to **MongoDB 7.x official repo** and installed it.

- Next, I had to make MongoDB **accessible to the App VM**. By default, it binds to `127.0.0.1` only, so remote connections were blocked.

  - I edited `/etc/mongod.conf` and added the internal DB VM IP to `bindIp`.
  - Restarted MongoDB.

- I also had to create a **firewall rule** so the App VM could reach port 27017 on the DB VM.

<br><br>
Go to **VPC Network → Firewall → Create Firewall Rule**

| Field                 | Value                                                             |
| --------------------- | ----------------------------------------------------------------- |
| **Name**              | allow-mongo-from-app                                              |
| **Direction**         | Ingress                                                           |
| **Targets**           | All instances in the network *(or specify “DB VM” if using tags)* |
| **Source filter**     | IP ranges                                                         |
| **Source IP range**   | `<APP_INTERNAL_IP>/32`                                            |
| **Protocols & Ports** | TCP → **27017**                                                   |

<br><br>
- Test with `nc -vz <DB_INTERNAL_IP> 27017` — initially it failed, then succeeded after the firewall fix.

---

## **3️⃣ App VM — Node.js and Sparta app**

- Installed **Node 18 LTS** via NodeSource script.
- Copied Sparta app code to `~/tech515-sparta-app/app` and ran `npm install` to install dependencies.

issue came up: **DB_HOST environment variable**.

- I had `.env` with `DB_HOST=mongodb://<DB_INTERNAL_IP>:27017/posts`.

- But `echo $DB_HOST` returned nothing. (environment variables in .env don’t automatically become shell variables unless you export them or your app loads them.)

- After setting the environment variable correctly, I tried starting the app with PM2:

```bash
pm2 start app.js --name sparta-app
```

- issue — **EADDRINUSE** on port 3000.

Turns out, there were zombie Node processes still listening on port 3000, probably from previous runs or PM2 auto-restarts.

- I had to:

  1. Kill PIDs
  2. Restart PM2 cleanly

After this, the app finally started.

---

## **4️⃣ Testing**

- Locally on the app VM: `curl http://localhost:3000/posts` → worked.
- Externally via browser: `http://<APP_EXTERNAL_IP>:3000/posts` → didn’t work.

Reason: **firewall was blocking external traffic to port 3000**.

- Created a firewall rule allowing TCP 3000 from 0.0.0.0/0.
- Afterwards, the `/posts` page loaded successfully.

> Side note: exposing port 3000 directly isn’t ideal for production — normally I’d use NGINX as a reverse proxy on port 80.

## **commands in db vm**

1. `sudo apt update -y` → Update package lists to get the latest versions.
2. `sudo apt install -y mongodb` → Attempt to install default MongoDB package (likely outdated).
3. `curl -fsSL https://pgp.mongodb.com/server-7.0.asc | sudo gpg -o /usr/share/keyrings/mongodb-server-7.0.gpg --dearmor` → Download and add MongoDB 7 GPG key.
4. `echo "deb [ signed-by=/usr/share/keyrings/mongodb-server-7.0.gpg ] https://repo.mongodb.org/apt/ubuntu jammy/mongodb-org/7.0 multiverse" | sudo tee /etc/apt/sources.list.d/mongodb-org-7.0.list` → Add official MongoDB 7 repository.
5. `sudo apt update` → Refresh package lists to include the new MongoDB repo.
6. `sudo apt install -y mongodb-org` → Install MongoDB 7.x packages.
7. `sudo systemctl start mongod` → Start the MongoDB service.
8. `sudo systemctl enable mongod` → Enable MongoDB to start on boot.
9. `mongod --version` → Check the installed MongoDB version.
10. `sudo systemctl status mongod` → Verify MongoDB service status.
11. `hostname -I` → Show the VM’s internal IP address.
12. `sudo systemctl status mongod` → Re-check MongoDB service status (redundant check).
13. `sudo nano /etc/mongod.conf` → Edit MongoDB configuration file (e.g., bindIp).
14. `sudo systemctl restart mongod` → Restart MongoDB to apply configuration changes.

## **commands in app vm**

1. `curl -fsSL https://deb.nodesource.com/setup_20.x | sudo -E bash -` → Sets up the Node.js 20 repository so you can install a supported Node version; avoids using an outdated system Node.
2. `sudo apt install -y nodejs` → Installs Node.js and npm so the app can run; without it, the app can’t start.
3. `node -v` → Checks Node version to confirm the installation worked and you’re on a supported version.
4. `git clone https://github.com/sherinbinny/tech515-sparta-app.git` → Gets the application code from GitHub to deploy on the VM.
5. `ls` → Verify that the repository was cloned successfully.
6. `cd tech515-sparta-app/app` → Navigate into the folder that contains the Node app; needed before installing dependencies.
7. `ls` → Check that required files (like `package.json`) exist in the folder.
8. `npm install` → Installs all Node.js dependencies listed in `package.json`; the app won’t run without these.
9. `sudo nano .env` → Open environment configuration to set the database host; app needs DB_HOST to connect to MongoDB.
10. `printenv` → Check if DB_HOST is already set in the shell; helps diagnose environment issues.
11. `echo $DB_HOST` → Confirms if the app can see the DB_HOST variable; if blank, the app can’t connect to MongoDB.
12. `cat .env` → View what’s actually written in `.env`; ensures correct DB URI.
13. `export DB_HOST=$(grep DB_HOST .env | cut -d '=' -f2-)` → Load DB_HOST into the shell so Node app can access it; solves the “variable not set” problem.
14. `echo $DB_HOST` → Verify that export worked; ensures Node will see the correct URI.
15. `printenv` → Double-check all environment variables; troubleshooting step to catch missing settings.
16. `sudo npm install -g pm2` → Install PM2 globally to manage Node app as a background process and auto-restart on failure.
17. `pm2 start app.js` → Start the Node app under PM2; ensures it runs continuously and survives SSH disconnects.
18. `pm2 startup` → Configure PM2 to start on system boot; prevents downtime after VM restarts.
19. `pm2 save` → Save current PM2 process list so it persists across reboots.
20. `pm2 status` → Check which processes are running and if the app started successfully.
21. `printenv` → Verify environment variables are still accessible in the PM2 process.
22. `node -v` → Double-check Node version again; ensures no conflicts with PM2 or app.
23. `npm -v` → Confirm npm version is compatible with Node and dependencies.
24. `nc -vz 10.154.0.4 27017` → Test connectivity to MongoDB; ensures the app can actually reach the database.
25. `printenv` → Another environment check, usually when debugging connectivity issues.
26. `npm install` → Reinstall dependencies if something went wrong the first time; sometimes needed after moving the repo.
27. `pm2 start app.js --name sparta-app` → Start app with a friendly name in PM2; makes process management easier.
28. `pm2 logs sparta-app` → Watch logs for errors, e.g., database connection failures or missing env vars.
29. `sudo lsof -i :3000` → See if port 3000 is already in use; prevents EADDRINUSE errors.
30. `sudo kill -9 5822` → Kill the process blocking port 3000; necessary before restarting the app.
31. `pm2 restart sparta-app` → Restart app cleanly under PM2 after freeing port 3000.
32. `pm2 logs sparta-app` → Check logs again; confirms app restarted successfully.
33. `sudo lsof -i :3000` → Verify port is now free; ensures restart won’t fail.
34. `sudo kill -9 6559` → Kill another leftover process using port 3000; port conflicts were recurring.
35. `pm2 restart sparta-app` → Restart app after clearing port conflict.
36. `curl http://localhost:3000/posts` → Test app endpoint locally; ensures app is working before opening firewall externally.
37. `npm start` → Run app manually to see if PM2-specific issues exist; helps debug startup problems.
38. `sudo lsof -i :3000` → Check port 3000 usage again; recurring zombie Node processes kept causing errors.
39. `sudo kill -9 6770` → Kill process blocking port.
40. `npm start` → Retry running app manually.
41. `sudo lsof -i :3000` → Verify port is free.
42. `sudo kill -9 6994` → Kill leftover process.
43. `sudo lsof -i :3000` → Confirm port cleared.
44. `sudo kill -9 7037` → Kill any remaining zombie process.
45. `sudo lsof -i :3000` → Final check for port availability.
46. `pm2 list` → See all PM2 processes; ensures only intended apps are running.
47. `pm2 kill` → Stop all PM2 processes to reset environment; clears zombie processes.
48. `sudo lsof -i :3000` → Confirm port is completely free.
49. _(empty)_ → No action.
50. `sudo lsof -i :3000` → Another check; double-confirmation before restart.
51. `pm2 restart sparta-app` → Restart app cleanly now that port is free and env is set.
52. `history` → Review all past commands; useful for documentation and debugging.
53. `pm2 start app.js --name sparta-app` → Start app cleanly under PM2 with a friendly name.
54. `pm2 logs sparta-app` → Watch logs for errors; final verification.
55. `curl http://localhost:3000/posts` → Confirm endpoint works locally; ensures deployment succeeded.
