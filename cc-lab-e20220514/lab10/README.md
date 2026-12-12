# Cloud Lab 10 Submission — Infrastructure as Code

- **Student name:** Sar Vichada
- **Student ID:** e20220514
- **Learner Lab user name:** user5623185=SAR_VICHADA
- **Where I ran Terraform:** WSL (Ubuntu), Terraform v1.17.3
- **Date completed:** 13 December 2026

---

## Part 10.1 — AWS CloudFormation

### Stack created

![Stack resources](images/01-cf-resources.png)

![Stack outputs](images/02-cf-outputs.png)

![First instance in the browser](images/03-cf-browser.png)

### Stack updated

![Resources after the update](images/04-cf-updated-resources.png)

![Outputs after the update](images/05-cf-updated-outputs.png)

![Second instance in the browser](images/06-cf-second-browser.png)

Templates: [original](cloudformation/CloudFormation_Lab_Template.yaml) · [updated](cloudformation/CloudFormation_Lab_Updated_Template.yaml)

---

## Part 10.2 — Terraform

### S3 bucket, object and policy

![terraform apply: bucket](images/07-tf-s3-apply.png)

![terraform apply: index.html](images/08-tf-object-apply.png)

![index.html in the bucket](images/09-tf-s3-ls.png)

![Bucket policy](images/10-tf-bucket-policy.png)

### Lambda function and function URL

![terraform apply: Lambda](images/11-tf-lambda-apply.png)

![function_url output](images/12-tf-function-url.png)

![Function URL in the browser](images/13-tf-function-url-browser.png)

### EC2 instance

![Security group port 3000](images/14-tf-security-group.png)

![public_ip output](images/15-tf-public-ip.png)

![React app](images/16-tf-react-app.png)

My Terraform code: [main.tf](terraform/main.tf) · [lambda.py](terraform/lambda.py) · [index.html](terraform/index.html)

---

## Questions

1. **In the CloudFormation Changeset preview of the update, which resources were added, and was the first instance changed or replaced? How can you tell?**

   > **Answer:**
   >
   > - **Added:** `SecondSecurityGroup` and `SecondInstance`.
   > - **First instance:** It was changed, not replaced.
   > - **How I can tell:** Its status is `UPDATE_COMPLETE` and its instance ID stayed the same: `i-00fa161a7478a52ae`. A replaced instance would have a new ID.

2. **To remove everything in Part 10.1 you deleted one stack. What is the advantage compared with deleting each resource in the console?**

   > **Answer:**
   >
   > - One action deletes all the resources in the correct order.
   > - It is faster, and I do not forget a resource that could keep costing money.

3. **Why did you run `terraform init` again before creating the Lambda function?**

   > **Answer:**
   >
   > - The new code uses `archive_file`, which needs the `archive` provider.
   > - `terraform init` downloads and installs it.

4. **What is stored in `terraform.tfstate`, and why must it not be committed to Git?**

   > **Answer:**
   >
   > - It stores the resources Terraform manages, with their IDs and settings.
   > - It can contain sensitive data in plain text.
   > - An old copy from Git could also cause wrong changes.

5. **The `aws_s3_bucket_acl` block has a `depends_on`. What would go wrong without it?**

   > **Answer:**
   >
   > - Terraform might set the ACL before the ownership controls and public access settings are ready.
   > - AWS would reject the `public-read` ACL, and `terraform apply` would fail.

6. **Compare CloudFormation and Terraform: name one thing they have in common and one difference you noticed in this lab.**

   > **Answer:**
   >
   > - **Common:** Both create resources from code and can delete them all in one step.
   > - **Difference:** I used CloudFormation in the AWS console with YAML files. I ran Terraform on my computer with HCL code.

---

## Problems and how I solved them (optional)

### S3 bucket: AccessDenied

- **Problem:** `aws_s3_bucket` failed because the Learner Lab blocks `s3:GetBucketObjectLockConfiguration`.
- **Solution:** I created the bucket with the AWS CLI inside a `terraform_data` resource. The other S3 blocks use its output.

## AI note (optional)

An AI tool suggested using `terraform_data` with the AWS CLI to create the bucket. I checked it: `terraform apply` finished with _Apply complete_, and `aws s3 ls` showed `index.html`.

## Clean up

- [x] Stack `cf-lab-stack` deleted.
- [x] `terraform destroy` finished with _Destroy complete_.
