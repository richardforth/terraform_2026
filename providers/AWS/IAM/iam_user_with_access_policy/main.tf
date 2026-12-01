# the IAM User: "Lucy"
resource "aws_iam_user" "admin-user" {
  name = "lucy"
  tags = {
    Description = "Technical Team Leader"
  }
}

# The iam policy "aws_iam_policy.adminUser"
resource "aws_iam_policy" "adminUser" {
  name   = "AdminUsers"
  policy = <<-IAM_POLICY
     {
       "Version": "2012-10-17",
       "Statement": [
         {
           "Effect": "Allow",
           "Action": "",
           "Resource": "*"
         }
       ]
     }
  IAM_POLICY
}
# Here we used HEREDOC but we could have used the file() function
# eg policy = file(admin-user.json) and put the JSON into a separate file
# called admin-user.json.



# the policy attachment - links the policy to the user
# Lucy: "aws_iam_user.admin-user.name"
# using the arn "aws_iam_policy.adminUser.arn"
# (arn stands for AWS Resource Number)
resource "aws_iam_user_policy_attachment" "lucy-admin-access" {
  user       = aws_iam_user.admin-user.name
  policy_arn = aws_iam_policy.adminUser.arn
}
