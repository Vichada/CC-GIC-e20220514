provider "aws" {
  region = "us-east-1"
}

# Create the bucket with the AWS CLI
resource "terraform_data" "bucket" {
  input = "my-bucket-e20220514"

  provisioner "local-exec" {
    command = "aws s3api create-bucket --bucket ${self.input} --region us-east-1"
  }

  # Runs on terraform destroy
  provisioner "local-exec" {
    when    = destroy
    command = "aws s3 rb s3://${self.input} --force"
  }
}

resource "aws_s3_bucket_ownership_controls" "my_bucket" {
  bucket = terraform_data.bucket.output
  rule {
    object_ownership = "BucketOwnerPreferred"
  }
}

resource "aws_s3_bucket_public_access_block" "my_bucket" {
  bucket                  = terraform_data.bucket.output
  block_public_acls       = false
  block_public_policy     = false
  ignore_public_acls      = false
  restrict_public_buckets = false
}

resource "aws_s3_bucket_acl" "my_bucket" {
  depends_on = [
    aws_s3_bucket_ownership_controls.my_bucket,
    aws_s3_bucket_public_access_block.my_bucket,
  ]
  bucket = terraform_data.bucket.output
  acl    = "public-read"
}

resource "aws_s3_object" "my_object" {
  bucket       = terraform_data.bucket.output
  key          = "index.html"
  source       = "index.html"
  content_type = "text/html"
}

data "aws_iam_policy_document" "allow_access" {
  statement {
    principals {
      type        = "*"
      identifiers = ["*"]
    }
    actions = ["s3:GetObject"]
    resources = [
      "arn:aws:s3:::${terraform_data.bucket.output}",
      "arn:aws:s3:::${terraform_data.bucket.output}/*",
    ]
  }
}

resource "aws_s3_bucket_policy" "allow_access" {
  bucket = terraform_data.bucket.output
  policy = data.aws_iam_policy_document.allow_access.json
}

# Use the existing LabRole
data "aws_iam_role" "LambdaRole" {
  name = "LabRole"
}

# Zip lambda.py
data "archive_file" "lambda" {
  type        = "zip"
  source_file = "lambda.py"
  output_path = "lambda_function_payload.zip"
}

# Create the Lambda function
resource "aws_lambda_function" "LambdaFunction" {
  filename         = "lambda_function_payload.zip"
  function_name    = "LambdaFunction"
  role             = data.aws_iam_role.LambdaRole.arn
  handler          = "lambda.lambda_handler"
  source_code_hash = data.archive_file.lambda.output_base64sha256
  runtime          = "python3.11"
}

# Create a URL for the function
resource "aws_lambda_function_url" "LambdaFunction" {
  function_name      = aws_lambda_function.LambdaFunction.function_name
  authorization_type = "NONE"
}

# Allow anyone to call the URL
resource "aws_lambda_permission" "allow_function_url" {
  statement_id           = "AllowPublicFunctionUrl"
  action                 = "lambda:InvokeFunctionUrl"
  function_name          = aws_lambda_function.LambdaFunction.function_name
  principal              = "*"
  function_url_auth_type = "NONE"
}

# Print the URL
output "function_url" {
  value = aws_lambda_function_url.LambdaFunction.function_url
}

resource "aws_security_group" "instance_sg" {
  name        = "allow-port-3000"
  description = "Allow incoming traffic on port 3000"

  # Traffic coming in
  ingress {
    from_port   = 3000
    to_port     = 3000
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"] # from anywhere
  }

  # Traffic going out
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1" # all traffic
    cidr_blocks = ["0.0.0.0/0"]
  }
}

# Get the latest Amazon Linux 2023 image
data "aws_ssm_parameter" "al2023" {
  name = "/aws/service/ami-amazon-linux-latest/al2023-ami-kernel-default-x86_64"
}

resource "aws_instance" "my_app" {
  ami             = data.aws_ssm_parameter.al2023.value
  instance_type   = "t2.micro"
  key_name        = null
  security_groups = [aws_security_group.instance_sg.name]
  user_data       = <<-EOF
    #!/bin/bash
    sudo yum -y update &&\
    sudo yum -y install git &&\
    sudo yum install https://rpm.nodesource.com/pub_16.x/nodistro/repo/nodesource-release-nodistro-1.noarch.rpm -y &&\
    sudo yum install nodejs -y --setopt=nodesource-nodejs.module_hotfixes=1 &&\
    git clone https://github.com/Educative-Content/my-reactapp.git &&\
    cd my-reactapp &&\
    npm install &&\
    npm start
  EOF

  tags = {
    Name = "clab-app"
  }
}

output "public_ip" {
  value = aws_instance.my_app.public_ip
}

