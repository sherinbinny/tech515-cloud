# **Using AWS CLI & Python Boto3 on EC2 to Manage S3**

This document explains **every step I followed**, from setting up an EC2 Ubuntu instance to writing and running Python Boto3 scripts that create, upload, download, and delete S3 resources.

---

# **Overview**

1. Install AWS CLI and dependencies on an EC2 Ubuntu instance
2. Configure AWS CLI credentials
3. Install Python, pip, and Boto3
4. Use AWS CLI to verify access
5. Write **very simple Python scripts** to:

   - List S3 buckets
   - Create a bucket
   - Upload a file
   - Download a file
   - Delete a file
   - Delete a bucket

---

# **Step 1 — Prepare Your EC2 Instance**

You can either use an existing Ubuntu EC2 instance or create a new one.

```
tech515-sherin-s3-boto3-task
```

SSH into the instance.

---

# **Step 2 — Update the Server (Mandatory Before Any Install)**

```bash
sudo apt update
sudo DEBIAN_FRONTEND=noninteractive apt upgrade -y
```

### ✔ Why?

This ensures:

- Up-to-date security patches
- No package conflicts
- Smooth installation of AWS tools

---

# **Step 3 — Install Python3 and pip**

```bash
sudo apt-get install python3
sudo apt-get install python3-pip -y
```

### ✔ Why?

We need Python3 to run scripts, and pip to install Boto3.

---

# **Step 4 — Install / Check AWS CLI Installation**

Check first:

```bash
aws --version
```

If not installed:

```bash
sudo pip install awscli
```

Verify again:

```bash
aws --version
```

### ✔ Why?

AWS CLI is needed for:

- Authentication
- S3 testing
- Validating credentials before using Boto3

---

# **Step 5 — Install Boto3 (AWS Python SDK)**

```bash
pip3 install boto3
```

### ✔ Why?

Boto3 is the Python package that communicates with AWS services such as S3.

---

# **Step 6 — Set “python” Default to Python3**

```bash
alias python=python3
python --version
```

### ✔ Why?

This avoids errors when running scripts.

---

# **Step 7 — Configure AWS CLI With Your Credentials**

Run:

```bash
aws configure
```

Enter your details:

```
AWS Access Key ID: <your key>
AWS Secret Access Key: <your secret>
Default region: eu-west1
Default output format: json
```

Check configuration:

```bash
aws configure list
```

Test connection to S3:

```bash
aws s3 ls
```

### ✔ Why?

This step authenticates your EC2 instance to AWS.
Your Python boto3 scripts will automatically use these saved credentials.

---

# **Step 8 — Create a Working Directory**

```bash
mkdir boto3-task
cd boto3-task
```

### ✔ Why?

Keeps your S3 scripts organised in a clean workspace.

---

# **Step 9 — Python Script: List All S3 Buckets**

Create:

```bash
nano list_buckets.py
```

Paste:

```python
import boto3            # Import the AWS SDK for Python

s3 = boto3.client('s3') # Create an S3 client

for b in s3.list_buckets()['Buckets']:  # Get all buckets
    print(b['Name'])                    # Print each bucket name

```

Run it:

```bash
python list_buckets.py
```

### ✔ What It Does?

- Connects to S3
- Fetches all buckets in your account
- Prints their names

---

# **Step 10 — Python Script: Create a New S3 Bucket**

```
nano create_bucket.py
```

Content:

```python
import boto3  # Import the AWS SDK for Python

# Create an S3 client in the region you want to use
s3 = boto3.client('s3', region_name='eu-west-1')

# Create a bucket with your chosen name, in your chosen region
s3.create_bucket(
    Bucket='tech515-sherin-test-boto3',
    CreateBucketConfiguration={'LocationConstraint': 'eu-west-1'}
)

# Print confirmation message
print("Bucket created")
```

Run:

```bash
python create_bucket.py
```

Check:

```bash
python list_buckets.py
```

### ✔ Why?

Creates a new bucket dedicated to this task.

---

# **Step 11 — Create a Sample File**

```bash
echo "I have added some sample text here" > sample.txt
ls
```

### ✔ Why?

We need an actual text file to upload to S3.

---

# **Step 12 — Python Script: Upload a File to S3**

```
nano upload_file.py
```

Content:

```python
import boto3  # Import AWS SDK for Python

# Create an S3 client using your default AWS credentials and region
s3 = boto3.client('s3')

# Upload a local file to the specified S3 bucket
# Parameters: local file name, bucket name, name to use in S3
s3.upload_file('sample.txt', 'tech515-sherin-test-boto3', 'sample.txt')

# Print confirmation message
print("Uploaded sample.txt")

```

Run:

```bash
python upload_file.py
```

Verify:

```bash
aws s3 ls s3://tech515-sherin-test-boto3
```

### ✔ Why?

This check if your local file is in your S3 bucket.

---

# **Step 13 — Python Script: Download the File**

```
nano download_file.py
```

Content:

```python
import boto3  # Import AWS SDK for Python

# Create an S3 client using default credentials and region
s3 = boto3.client('s3')

# Download a file from the S3 bucket to your local machine
s3.download_file('tech515-sherin-test-boto3', 'sample.txt', 'downloaded.txt')

# Print confirmation message
print("Downloaded file")

```

Run:

```bash
python download_file.py
```

Check contents:

```bash
cat downloaded.txt
```

### ✔ Why?

Shows you can retrieve S3 files back into your EC2 instance.

---

# **Step 14 — Python Script: Delete an Object from S3**

```
nano delete_object.py
```

Content:

```python
import boto3  # Import AWS SDK for Python

# Create an S3 client using default credentials and region
s3 = boto3.client('s3')

# Delete a specific file (object) from the S3 bucket
s3.delete_object(
    Bucket='tech515-sherin-test-boto3',
    Key='sample.txt'
)

# Print confirmation message
print("Deleted file")

```

Run:

```bash
python delete_object.py
```

Check:

```bash
aws s3 ls s3://tech515-sherin-test-boto3
```

### ✔ Why?

You must delete all files before deleting a bucket.

---

# **Step 15 — Python Script: Delete the S3 Bucket**

```
nano delete_bucket.py
```

Content:

```python
import boto3  # Import AWS SDK for Python

# Create an S3 client using default credentials and region
s3 = boto3.client('s3')

# Delete the specified bucket
# Make sure the bucket is empty before running this
s3.delete_bucket(Bucket='tech515-sherin-test-boto3')

# Print confirmation message
print("Bucket deleted")

```

Run:

```bash
python delete_bucket.py
```

Check:

```bash
python list_buckets.py
```

### ✔ Why?

Removes the bucket created for this task.