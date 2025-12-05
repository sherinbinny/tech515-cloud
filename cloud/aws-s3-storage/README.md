# AWS S3

## What is AWS S3?

- Simple Storage Service
- Used to store and retrieve any amount of data from anywhere you are connected to the Internet
- Easy to configure to host a static website on the cloud
- Provides built-in redundancy
  - A copy of the data is in a minimum of 3 Availability Zones in the region
- Can be accessed from AWS Console & AWS CLI
- Equivalent to Azure Blob storage

## How is the data stored?

- In buckets (equivalent to containers in Azure)

## Commands to use

- List the buckets:
  `aws s3 ls`
- Make a bucket:
  `aws s3 mb s3://tech515-sherin-first-bucket`
- Upload a file to S3:
  `aws s3 cp test.txt s3://tech515-sherin-first-bucket`
- List files in a bucket:
  `aws s3 ls s3://tech515-sherin-first-bucket`
- Download files from bucket:
  `aws s3 sync s3://tech515-sherin-first-bucket .`
- Remove a single file from bucket:
  `aws s3 rm s3://tech515-sherin-first-bucket/test.txt`
- Remove all files from bucket - must use recursive option:
  `aws s3 rm s3://tech515-sherin-first-bucket --recursive`
  💥 Danger! Will delete ALL files in the bucket without prompting
- Remove bucket with files in it:
  `aws s3 rb s3://tech515-sherin-first-bucket --force`
  💥 Danger! Will delete the bucket and ALL files in the bucket without prompting


## Commands used

    1  sudo apt update
    2  sudo DEBIAN_FRONTEND=noninteractive apt upgrade -y
    3  sudo apt-get install python3
    4  sudo apt-get install python3-pip -y
    5  aws --version
    6  sudo pip install awscli
    7  aws --version
    8  alias python=python3
    9  python --version
    10  aws configure
    11  aws s3 ls
    12  aws s3 ls --help
    13  aws s3 ls help
    14* 
    15  aws s3 mb s3://tech515-sherin-first-bucket --region eu-west-1
    16  aws s3 ls
    17  echo This is the first line in a test file > test.txt
    18  ls
    19  aws s3 cp test.txt s3://tech515-sherin-first-bucket
    20  aws s3 ls s3://tech515-sherin-first-bucket
    21* 
    22  ls
    23  aws s3 cp test2.txt s3://tech515-sherin-first-bucket
    24  aws s3 ls s3://tech515-sherin-first-bucket
    25  mkdir downloads
    26  cd downloads/
    27  aws s3 sync s3://tech242-sherin-first-bucket .
    28  aws s3 sync s3://tech515-sherin-first-bucket .
    29  ls
    30  aws s3 rm s3://tech515-sherin-first-bucket/test.txt
    31  ls
    32  aws s3 ls s3://tech515-sherin-first-bucket
    33  aws s3 cp test.txt s3://tech515-sherin-first-bucket
    34  aws s3 ls s3://tech515-sherin-first-bucket
    35  aws s3 rm s3://tech515-sherin-first-bucket
    36  aws s3 ls s3://tech515-sherin-first-bucket
    37  aws s3 rm help
    38  aws s3 rm s3://tech515-sherin-first-bucket --recursive
    39  aws s3 ls s3://tech515-sherin-first-bucket
    40  aws s3 rm help
    41  aws s3 ls s3://tech515-sherin-first-bucket
    42  aws s3 cp test.txt s3://tech515-sherin-first-bucket
    43  aws s3 ls s3://tech515-sherin-first-bucket
    44  aws s3 rb s3://tech515-sherin-first-bucket
    45  aws s3 rb help
    46  aws s3 rb s3://tech515-sherin-first-bucket --force
    47  aws s3 ls

## Further Reading:

https://docs.aws.amazon.com/cli/latest/reference/s3/
https://docs.aws.amazon.com/cli/latest/userguide/cli-services-s3-commands.html#using-s3-commands-delete-buckets
