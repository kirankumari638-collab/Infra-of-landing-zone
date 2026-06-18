associations = {
  frontend_dev = {

    subnet_key = "subnet-frontend"

    nsg_key = "dev_frontend"
  }

  backend_dev = {

    subnet_key = "subnet-backend"

    nsg_key = "dev_backend"
  }

  db_dev = {

    subnet_key = "subnet-db"

    nsg_key = "dev_db"
  }

  frontend_prod = {

    subnet_key = "subnet-frontend"

    nsg_key = "prod_frontend"
  }

  backend_prod = {

    subnet_key = "subnet-backend"

    nsg_key = "prod_backend"
  }

  db_prod = {
    subnet_key = "subnet-db"

    nsg_key = "prod_db"
  }
}