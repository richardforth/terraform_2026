# This is an example of defense-in-depth
# 1. we prevent accidental deletion
# 2. we turn on versioning
# 3. we turn on server side encryption
# 4. we explicitly block all public access to this S3 bucket
# NOTE: I havent used this to actually deploy anything, I just used this as practice
#       to write out the terraform code. I will update later once really tested.
# NOTE: It will probably fail though as S3 bucket names need to be globally unique,
#       so chances are high that "terraform-up-and-running-state" is probably taken!

provider "aws" {
    region = "us-east-2"
}

resource "aws_s3_bucket" "terraform_state" {
    bucket = "terraform-up-and-running-state"

    # Prevent accidental deletion of this S3 bucket
    lifecycle {
        prevent_destrou = true
    }
}

# Enable versioning so you can see the ful revision history of your state files
resource "aws_s3_bucket_versioning" "enabled" {
    bucket = aws_s3_bucket.terraform_state.id
    versioning_configuration {
        status = "Enabled"
    }
}

# Enable server-side encryption by default
resource "aws_s3_bucket_server_side_encryption_configuration" "default" {
    bucket = aws_s3_bucket.terraform_state.id

    rule {
        apply_server_side_encryption_by_default {
            sse_algorithm = "AES256"
        }
    }
}

# Explicitly block all public access to this s3 bucket
resource "aws_s3_bucket_public_access_block" "public_access" {
    bucket = aws_s3_bucket.terraform_state.id
    block_public_acls       = true
    block_public_policy     = true
    ignore_public_acls      = true
    restrict_public_buckets = true
}

# Add a DynamoDB table for state locking
resource "aws_dynamodb_table" "terraform_locks" {
    name         = "terraform-up-and-running-locks"
    billing_mode = "PAY_PER_REQUEST"
    hash_key     = "LockID"

    attribute {
        name = "LockID"
        type = "S"
    }
}
