rgs = {
  rgs1 = {
    name       = "rg-dev"
    location   = "centralindia"
    managed_by = "terraform"
    tags = {
      env = "dev"
    }
  }
  rgs2 = {
    name       = "rg-prod"
    location   = "centralindia"
    managed_by = "terraform"
    tags = {
      env = "prod"
    }
  }
}