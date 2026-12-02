# Create the S3 bucket
resource "aws_s3_bucket" "finance-20261201" {
  bucket = "finance-20261201"
  tags = {
    Description = "Finance and Payroll"
  }
}

# Upload an item to the new bucket
# using 'aws_s3_bucket_object' resource type.
resource "aws_s3_bucket_object" "finance-2026" {
  content = "/root/finance/finance-2026.docx"
  key     = "finance-2026.docx"
  bucket  = aws_s3_bucket.finance-20261201.id
}

# We fictitiously created a group manually in the AWS portal
# called 'finance-analysts'. We need to give them access to this bucket
# using a bucket policy, but first, because terraform is not aware of
# this group, we need to create a data resource to be able to read the
# attributes of this group to use in the upcoming bucket policy.

# A data resource pointing at the manually created 'finance-analysts'
# iam group.
data "aws_iam_group" "finance-data" {
  group_name = "finance-analysts"
}

# A bucket policy assigning the finance-analysts to the
# finance-20261201 bucket
resource "" "" {
  bucket = "finance-20261201"
  policy = <<EOF
  {
    "Version": "2012-10-17",
    "Statement": [
      {
        "Action": "*",
        "Effect": "Allow",
        "Resource": "arn:aws:s3:::${aws_s3_bucket.finance-20261201.id}/*",
        "Principal": {
          "AWS": [
            "${data.aws_iam_group.finance-data.arn}"
          ]
        }
      }
    ]
  }
EOF
}
