# **Adding a Cat Image to the Sparta Test App Homepage**

## **Objective**

The goal of this task was to add a cat image to the homepage of the Sparta test app, upload it to S3 for storage, make it publicly accessible, and ensure the app displays it correctly.

---

## **Pre-requisites**

1. **An EC2 instance running the Sparta test app**

   * Node.js app with `app.js` as the main entry point.
   * `pm2` installed for process management.

2. **AWS CLI configured on the EC2 instance**

   * Access to an S3 bucket (created in this task).

3. **Local machine with SSH key**

   * `.pem` key for EC2 access if uploading from local machine.

---

## **Step 1: Prepare the EC2 environment**

Update the system and install required software:

```bash
sudo apt update
sudo DEBIAN_FRONTEND=noninteractive apt upgrade -y
sudo apt-get install python3 python3-pip -y
sudo pip install awscli
```

**Explanation:**

* Updates the package list (`apt update`) and upgrades packages (`apt upgrade`).
* Installs Python 3 and `pip` for running AWS CLI.
* Installs `awscli` to manage S3 from the command line.

---

## **Step 2: Configure AWS CLI**

```bash
aws configure
aws s3 ls
```

**Explanation:**

* `aws configure` sets up your AWS credentials (Access Key, Secret Key, region).
* `aws s3 ls` lists your existing S3 buckets to confirm access.

---

## **Step 3: Install Node.js and pm2**

```bash
curl -fsSL https://deb.nodesource.com/setup_20.x | sudo -E bash -
sudo apt-get install -y nodejs
sudo npm install -g pm2
```

**Explanation:**

* Node.js is required to run the Sparta app.
* `pm2` is a process manager that keeps the app running and allows easy restarts.

---

## **Step 4: Clone and start the Sparta test app**

```bash
git clone https://github.com/sherinbinny/tech515-sparta-app.git
cd tech515-sparta-app/app
npm install
pm2 start app.js --name sparta-app
pm2 list
```

**Explanation:**

* Clones the app code from GitHub.
* Installs dependencies via `npm install`.
* Starts the app with `pm2` so it runs in the background.

---

## **Step 5: Download a cat image onto the VM**

```bash
cd public
wget https://images.unsplash.com/photo-1574158622682-e40e69881006 -O cat.jpg
```

**Explanation:**

* Moves to `public` folder, where static assets like images are stored.
* Downloads a cat image from the web and saves it as `cat.jpg`.

---

## **Step 6: Upload the cat image to S3**

### **6a: Create an S3 bucket**

```bash
aws s3 mb s3://tech515-sherin-image-bucket
```

**Explanation:**

* `mb` stands for "make bucket". Creates a new bucket to store the image.

### **6b: Upload the image**

```bash
aws s3 cp cat.jpg s3://tech515-sherin-image-bucket/cat.jpg
```

**Explanation:**

* `cp` copies the file from your VM to the S3 bucket.

### **6c: Make the image publicly accessible**

1. Go to AWS S3 Console → your bucket → **Permissions → Bucket Policy**
2. Add this policy:

```json
{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Sid": "PublicReadForObjects",
      "Effect": "Allow",
      "Principal": "*",
      "Action": "s3:GetObject",
      "Resource": "arn:aws:s3:::tech515-sherin-image-bucket/*"
    }
  ]
}
```

3. Ensure in **Block Public Access** settings:

   * Only **Block Public Access to Objects** is turned OFF.

**Explanation:**

* This policy allows anyone to view objects (like `cat.jpg`) in the bucket.
* ACLs are blocked in this bucket, so using a bucket policy is required.

---

## **Step 7: Move the image to the correct folder**

```bash
mv cat.jpg images/
```

**Explanation:**

* Ensures the image is in `public/images/` so Express can serve it as `/images/cat.jpg`.

---

## **Step 8: Add the image to the homepage template**

Edit `views/index.ejs` (or `views/posts/index.ejs`) to include:

```html
<img src="/images/cat.jpg" alt="Cute Cat" style="width:300px;height:auto;">
```

**Explanation:**

* The `src` path corresponds to `public/images/cat.jpg`.
* Inline style ensures a reasonable display size.
* `alt` improves accessibility.

---

## **Step 9: Restart the app with pm2**

```bash
pm2 restart sparta-app
```

**Explanation:**

* Reloads the app so the template changes take effect.

---

## **Step 10: Verify**

* Open your browser and go to:

```
http://<EC2-IP>:3000/
```

* You should see the cat image on the homepage.

* Optional: check S3 URL:

```
https://tech515-sherin-image-bucket.s3.eu-west-1.amazonaws.com/cat.jpg
```

* Use `curl -I <URL>` to verify `HTTP 200 OK`.

---

## **Step 11: Additional notes**

* If downloading from local machine instead of VM, use:

```bash
scp -i /path/to/tech515-sherin-aws.pem ~/Downloads/cat.jpg ubuntu@<EC2-IP>:~/tech515-sparta-app/app/public/images/
```

* This copies the image directly to the EC2 server.






<br><br><br><br>
<br><br><br><br>


## Commands used

    sudo apt update
    sudo DEBIAN_FRONTEND=noninteractive apt upgrade -y
    aws --version
    sudo pip install awscli
    sudo apt-get install python3
    sudo apt-get install python3-pip -y
    sudo pip install awscli
    aws version
    aws --version
    aws configure
    aws s3 ls
    aws configure
    aws s3 ls
    aws s3 mb s3://tech515-sherin-image-bucket
    curl -fsSL https://deb.nodesource.com/setup_20.x | sudo -E bash -
    sudo apt-get install -y nodejs
    node -v
    npm -v
    sudo apt-get install -y nodejs
    node -v
    npm -v
    curl -fsSL https://deb.nodesource.com/setup_20.x | sudo -E bash -
    sudo apt-get install -y nodejs
    npm -v
    sudo npm install -g pm2
    pm2 -v
    ls
    git clone https://github.com/sherinbinny/tech515-sparta-app.git
    ls
    cd tech515-sparta-app
    cd app
    ls
    npm install
    pm2 start app.js --name sparta-app
    pm2 list
    ls
    cd public
    wget https://unsplash.com/photos/selective-focus-photography-of-orange-and-white-cat-on-brown-table-75715CVEJhI -O cat.jpg
    aws s3 cp cat.jpg s3://tech515-sherin-image-bucket/cat.jpg
    aws s3api put-object-acl --bucket tech515-sherin-image-bucket --key cat.jpg --acl public-read
    cd ..
    ls
    nano ~/tech515-sparta-app/app/src/App.js
    nano app.js
    ls-l
    ls -l
    nano app.js
    cd views
    ls
    cat index.ejs
    cd posts
    ls
    cat index.ejs
    cd ..
    nano index.ejs
    pm2 restart sparta-app
    nano index.ejs
    ls -l
    cd ..
    ls
    cd public
    ls
    mv cat.jpg images/
    ls
    cd images
    ls
    cd ..
    cd views
    ls
    cat index.ejs
    nano index.ejs
    pm2 restart sparta-app
    cd ..
    nano app.js
    ls -l /public/images/cat.jpg
    ls -l ~/tech515-sparta-app/app/public/images/cat.jpg
    file ~/tech515-sparta-app/app/public/images/cat.jpg
    cat ~/tech515-sparta-app/app/public/images/cat.jpg
    sudo apt-get install eog
    eog ~/tech515-sparta-app/app/public/images/cat.jpg
    curl -I http://52.213.118.20:3000/images/cat.jpg
    aws s3 ls s3://tech515-sherin-image-bucket/images/
    aws s3 cp ~/tech515-sparta-app/app/public/images/cat.jpg s3://tech515-sherin-image-bucket/images/cat.jpg
    aws s3 ls s3://tech515-sherin-image-bucket/images/
    cd ..
    ssh -i users/sherinbinny/.ssh/tech515-sherin-aws.pem ubuntu@52.213.118.20
    ls ~/tech515-sparta-app/app/public/images/
    scp -i /Users/sherinbinny/.ssh/tech515-sherin-aws.pem ~/Downloads/cat.jpg ubuntu@52.213.118.20:~/tech515-sparta-app/app/public/images/
    ssh -i /Users/sherinbinny/.ssh/tech515-sherin-aws.pem ubuntu@52.213.118.20
    ls -l ~/tech515-sparta-app/app/public/images/
    pm2 restart sparta-app

    scp -i /Users/sherinbinny/.ssh/tech515-sherin-aws.pem ~/Downloads/cat.jpg ubuntu@52.213.118.20:~/tech515-sparta-app/app/public/images/
    ssh -i /Users/sherinbinny/.ssh/tech515-sherin-aws.pem ubuntu@52.213.118.20
    ls -l ~/tech515-sparta-app/app/public/images/
