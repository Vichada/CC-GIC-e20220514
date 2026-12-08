# Cloud Lab 6 Submission — S3 Events with AWS Lambda

- **Student name: Sar Vichada**
- **Student ID: e20220514**
- **Learner Lab user name: user5623185=SAR_VICHADA**
- **Bucket name: my-bucket-049823604596**
- **Date completed: 08 December 2026**

---

## Files sorted by type

![Uploaded file moved into its type folder](images/01-s3-organized.png)

Which files did you upload, and which folders did the function create?

I uploaded `.png`, a `.pdf` file, a `.txt` file and a `.jpg` file. The function created the folders `png/`, `pdf/`, `txt/` and `jpg/` and moved each file into the folder for its type.

## CloudWatch logs

![CloudWatch log events](images/02-cloudwatch-logs.png)

## Function code

My function code is in [lambda_function.py](lambda_function.py).

---

## Questions

**1. Describe, step by step, what happens from the moment you click Upload until the log line appears in CloudWatch. Name each AWS service involved.**

1. I click **Upload**, and **Amazon S3** saves the file in my bucket. This is a PUT event.
2. The S3 trigger sends the event to **AWS Lambda**. The event contains the bucket name and the object key.
3. Lambda runs my function using the permissions of `LabRole`, which is managed by **AWS IAM**.
4. The function reads the file extension from the key.
5. It copies the file into the folder for that type and deletes the original in S3.
6. It lists the objects in the bucket and counts the files in each folder.
7. It prints the counts, and Lambda sends this output to **Amazon CloudWatch Logs**.

**2. Why was the trigger limited to PUT events? What would happen with All object create events?**

The function writes to the same bucket that triggers it. My upload is a PUT event, but the function's `copy_object` is a Copy event. With PUT only, the copy does not start the function again.

With **All object create events**, the copy would also start the function. In the second run, this code would try to copy the file onto itself. S3 refuses this, so the run fails and Lambda retries it. If the code created a new key each time, it could become an endless loop.

**3. The function uses LabRole. Which two permissions does this role need for the function to work?**

1. **Access to Amazon S3:** to list, read, write (copy) and delete objects in the bucket.
2. **Permission to write to CloudWatch Logs:** to create log groups and log streams and add log events.

**4. You never started or stopped a server in this lab. Who runs your code, and what do you pay for?**

AWS Lambda runs my code, and AWS manages the servers. For Lambda, I pay for the number of requests and for how long the code runs, based on the memory size. I do not pay for Lambda compute while the function is idle. Other services, such as S3 storage and CloudWatch Logs, have their own charges.

## Clean up

- [x] Lambda function deleted.
- [x] S3 bucket emptied and deleted.
