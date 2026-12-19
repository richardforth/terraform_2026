variable "instance_type" {
  type        = string
  description = "EC2 instance type for the application server"
  validation {
    condition = contains([
      "t3.micro", "t3.small", "t3.medium",
      "t3.large", "t3.xlarge", "t3.2xlarge",
      "m5.large", "m5.xlarge", "m5.2xlarge",
      "c5. large", "c5.xlarge", "c5.2xlarge"
    ], var.instance_type)
    error_message = "Instance type must be an approved type from the t3, m5, or c5 families. Graviton instances require architecture approval."
  }

  # this one is actually wrong, if you run with t3.micro/t3.small,
  # this validation passes! the error_message only fires if the
  # condition is NOT met. Copied from a tutorial slide. I need to
  # fix this. I can see what they were trying to acheive....
  validation {
    condition = (
      var.instance_type == "t3.micro" ||
      var.instance_type == "t3.small" ||
    !startswith(var.instance_type, "t3"))
    error_message = "T3.micro and t3.small are only allowed for development environments. Use t3.medium or larger for staging and production."
  }

  validation {
      condition     = !can(regex("\\.(24|32)xlarge$", var.instance_type))
      error_message = "Extra-large instances (24xlarge and above) require infrastructure team approval. Please submit a request ticket."
  }
}