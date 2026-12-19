# This configuration doesnt actually build anything
# the REAL deal is in variables.tf, testing validation rules.
#
#  To test; run:
#
# terraform plan -var instance_type="x4_superlarge
# Returns:
# Instance type must be an approved type from the t3, m5, or c5 families. Graviton instances require architecture approval.
#
# terraform plan -var instance_type="t3.micro"
# Currently broken validation, see variables.tf comments
# Currently returns "No changes."
#
# terraform plan -var instance_type="m5.24xlarge"
# Returns:
# 
# Extra-large instances (24xlarge and above) require infrastructure team approval. Please submit a request ticket.
# (I don't even know if thats a real instance type, but it should fail)
# 
