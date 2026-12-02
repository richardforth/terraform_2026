# Create the DynamoDB Table with the Primary Key VIN, as type String
resource "aws_dynamodb_table" "cars" {
  name         = "cars"
  hash_key     = "VIN"
  billing_mode = "PAY_PER_REQUEST"
  attribute {
    name = "VIN"
    type = "S"
  }
}

# Adding an item
# Note: this is a simplified example and not designed for
# Managing large amounts of data with DynamoDB
resource "aws_dynamodb_table_item" "car-items" {
  table_name = aws_dynamodb_table.cars.name
  hash_key   = aws_dynamodb_table.cars.hash_key
  item       = <<EOF
  {
    "Manufacturer": "Toyota",
    "Make": "Corolla",
    "Year": 2004,
    "VIN": "4Y1SL65848Z411439"
  }
EOF
}
