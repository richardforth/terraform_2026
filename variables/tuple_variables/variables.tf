variable "kitty" {
  type        = tuple([string, number, bool])
  default     = ["cat", 7, true]
  description = "A tuple can contain values of different types, unlike lists, which share the same type throughout"
}