resource "local_file" "my-file" {
  filename = var.filename
  content  = "testing"
}