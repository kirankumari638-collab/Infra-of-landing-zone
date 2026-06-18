vnets = {
  vnet1 = {
    name          = "dev-vnet"
    location      = "centralindia"
    rgn           = "rg-dev"
    address_space = ["10.0.0.0/16"]
  }
  vnet2 = {
    name          = "prod-vnet"
    location      = "centralindia"
    rgn           = "rg-prod"
    address_space = ["10.1.0.0/16"]
  }
}