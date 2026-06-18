subnets = {
  frontend_dev = {
    name             = "frontend-subnet"
    rgn              = "rg-dev"
    vnn              = "dev-vnet"
    address_prefixes = ["10.0.0.0/24"]
  }

  backend_dev = {
    name             = "backend-subnet"
    rgn              = "rg-dev"
    vnn              = "dev-vnet"
    address_prefixes = ["10.0.1.0/24"]
  }

  db_dev = {
    name             = "db-subnet"
    rgn              = "rg-dev"
    vnn              = "dev-vnet"
    address_prefixes = ["10.0.2.0/24"]
  }

  frontend_prod = {
    name             = "frontend-subnet"
    rgn              = "rg-prod"
    vnn              = "prod-vnet"
    address_prefixes = ["10.1.0.0/24"]
  }

  backend_prod = {
    name             = "backend-subnet"
    rgn              = "rg-prod"
    vnn              = "prod-vnet"
    address_prefixes = ["10.1.1.0/24"]
  }

  db_prod = {
    name             = "db-subnet"
    rgn              = "rg-prod"
    vnn              = "prod-vnet"
    address_prefixes = ["10.1.2.0/24"]
  }
}

nic = {
  frontend_dev = {
    name      = "nic-1"
    location  = "centralindia"
    rgn       = "rg-dev"
    subnet_id = "frontend_dev"
  }

  backend_dev = {
    name      = "nic-2"
    location  = "centralindia"
    rgn       = "rg-dev"
    subnet_id = "backend_dev"
  }

  db_dev = {
    name      = "nic-3"
    location  = "centralindia"
    rgn       = "rg-dev"
    subnet_id = "db_dev"
  }

  frontend_prod = {
    name      = "nic-4"
    location  = "centralindia"
    rgn       = "rg-prod"
    subnet_id = "frontend_prod"
  }

  backend_prod = {
    name      = "nic-5"
    location  = "centralindia"
    rgn       = "rg-prod"
    subnet_id = "backend_prod"
  }

  db_prod = {
    name      = "nic-6"
    location  = "centralindia"
    rgn       = "rg-prod"
    subnet_id = "db_prod"
  }
}

nsg = {
  frontend_dev = {
    name     = "frontend-nsg"
    location = "centralindia"
    rgn      = "rg-dev"
  }

  backend_dev = {
    name     = "backend-nsg"
    location = "centralindia"
    rgn      = "rg-dev"
  }

  db_dev = {
    name     = "db-nsg"
    location = "centralindia"
    rgn      = "rg-dev"
  }

  frontend_prod = {
    name     = "frontend-nsg"
    location = "centralindia"
    rgn      = "rg-prod"
  }

  backend_prod = {
    name     = "backend-nsg"
    location = "centralindia"
    rgn      = "rg-prod"
  }

  db_prod = {
    name     = "db-nsg"
    location = "centralindia"
    rgn      = "rg-prod"
  }
}

nsg-asso = {
  frontend_dev = {
    subnet_key = "frontend_dev"
    nsg_key    = "frontend_dev"
  }

  backend_dev = {
    subnet_key = "backend_dev"
    nsg_key    = "backend_dev"
  }

  db_dev = {
    subnet_key = "db_dev"
    nsg_key    = "db_dev"
  }

  frontend_prod = {
    subnet_key = "frontend_prod"
    nsg_key    = "frontend_prod"
  }

  backend_prod = {
    subnet_key = "backend_prod"
    nsg_key    = "backend_prod"
  }

  db_prod = {
    subnet_key = "db_prod"
    nsg_key    = "db_prod"
  }
}

p-ip = {
  p1ips = {
    name = "p-ip1"
    rgn  = "rg-dev"
  }
  p2ips = {
    name = "p-ip2"
    rgn  = "rg-prod"
  }
}