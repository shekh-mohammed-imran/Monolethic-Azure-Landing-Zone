rg1 = {
  rg = {
    name     = "Producation"
    location = "eastus"
  }
}

vnet1 = {
  vnet = {
    name                = "prod-vnet"
    resource_group_name = "Producation"
    location            = "eastus"
    address_space       = ["10.0.0.0/16"]
  }
}

sd1 = {
  sd1 = {
    name                = "storage1234567prod"
    resource_group_name = "Producation"
    location            = "eastus"
  }
}

sub = {
  sub1 = {
    name                 = "front-subnet"
    resource_group_name  = "Producation"
    virtual_network_name = "prod-vnet"
    address_prefixes     = ["10.0.1.0/24"]
  }
  sub2 = {
    name                 = "backend-subnet"
    resource_group_name  = "Producation"
    virtual_network_name = "prod-vnet"
    address_prefixes     = ["10.0.2.0/24"]
  }

  sub3 = {
    name                 = "database-subnet"
    resource_group_name  = "Producation"
    virtual_network_name = "prod-vnet"
    address_prefixes     = ["10.0.3.0/24"]
  }

  sub4 = {
    name                 = "application-subnet"
    resource_group_name  = "Producation"
    virtual_network_name = "prod-vnet"
    address_prefixes     = ["10.0.4.0/24"]
  }
  sub5 = {
    name                 = "AzureBastionSubnet"
    resource_group_name  = "Producation"
    location             = "eastus"
    virtual_network_name = "prod-vnet"
    address_prefixes     = ["10.0.5.0/24"]
  }

}

pip = {
  pip1 = {
    name                = "pip1"
    resource_group_name = "Producation"
    location            = "eastus"
  }
  pip2 = {
    name                = "pip2"
    resource_group_name = "Producation"
    location            = "eastus"
  }
  pip3 = {
    name                = "pip3"
    resource_group_name = "Producation"
    location            = "eastus"
  }
}

nat = {
  nat1 = {
    name                = "nategateway"
    resource_group_name = "Producation"
    location            = "eastus"
    public_ip_name      = "pip1"
    subnet_name         = "backend-subnet"
    subnet1_name        = "front-subnet"
  virtual_network_name = "prod-vnet" }

}

bastion = {
  bastion1 = {
    name                 = "bastion"
    resource_group_name  = "Producation"
    location             = "eastus"
    subnet_name          = "AzureBastionSubnet"
    virtual_network_name = "prod-vnet"
  public_ip_name = "pip2" }

}

nsg = {
  nsg1 = {
    name                = "nsg1"
    resource_group_name = "Producation"
    location            = "eastus"
    subnet_name         = "front-subnet"
  virtual_network_name = "prod-vnet" }

  nsg2 = {
    name                = "nsg2"
    resource_group_name = "Producation"
    location            = "eastus"
    subnet_name         = "backend-subnet"
  virtual_network_name = "prod-vnet" }

  nsg3 = {
    name                = "nsg3"
    resource_group_name = "Producation"
    location            = "eastus"
    subnet_name         = "database-subnet"
  virtual_network_name = "prod-vnet" }
}


nic = {
  nic1 = {
    name                  = "nic1"
    resource_group_name   = "Producation"
    location              = "eastus"
    ip_configuration_name = "ipconfig1"
    subnet_name           = "backend-subnet"
  virtual_network_name = "prod-vnet" }

  nic2 = {
    name                  = "nic2"
    resource_group_name   = "Producation"
    location              = "eastus"
    ip_configuration_name = "ipconfig2"
    subnet_name           = "front-subnet"
  virtual_network_name = "prod-vnet" }


}

app = {
  app1 = {
    name                    = "appgateway"
    resource_group_name     = "Producation"
    location                = "eastus"
    subnet_name             = "application-subnet"
    virtual_network_name    = "prod-vnet"
    public_ip_name          = "pip3"
    network_interface_name  = "nic1"
    network_interface_name1 = "nic2"
} }
vms = {

  vm1 = {
    name                 = "vm1"
    resource_group_name  = "Producation"
    location             = "eastus"
    admin_username       = "adminuser"
    admin_password       = "Admin@123"
    subnet_name          = "backend-subnet"
    virtual_network_name = "prod-vnet"
    nic_name             = "nic1"
  }

  vm2 = {
    name                 = "vm2"
    resource_group_name  = "Producation"
    location             = "eastus"
    admin_username       = "adminuser1"
    admin_password       = "Admin@123"
    subnet_name          = "front-subnet"
    virtual_network_name = "prod-vnet"
    nic_name             = "nic2"
  }
}

db = {
  db1 = {
    name                = "sqldb"
    resource_group_name = "Producation"
    location            = "eastus"
    server_name         = "sqlserver"
  }
}
