variable "associations" {
  type = map(object({
    subnet_key = string
    nsg_key    = string
  }))
}