resource "azurerm_subnet" "subnet" {
  for_each             = var.subnets
  name                 = each.value.name
  resource_group_name  = each.value.rgn
  virtual_network_name = each.value.vnn
  address_prefixes     = each.value.address_prefixes
}

resource "azurerm_network_interface" "nic" {
  for_each            = var.nic
  name                = each.value.name
  location            = "centralindia"
  resource_group_name = each.value.rgn
  ip_configuration {
    name                          = "internal"
    subnet_id                     = azurerm_subnet.subnet[each.value.subnet_id].id
    private_ip_address_allocation = "Dynamic"
  }
}

resource "azurerm_network_security_group" "nsg" {
  for_each            = var.nsg
  name                = each.value.name
  location            = "centralindia"
  resource_group_name = each.value.rgn
}

resource "azurerm_subnet_network_security_group_association" "nsg-asso" {
  for_each                  = var.nsg-asso
  subnet_id                 = azurerm_subnet.subnet[each.value.subnet_key].id
  network_security_group_id = azurerm_network_security_group.nsg[each.value.nsg_key].id
}
resource "azurerm_public_ip" "p-ip" {
  for_each            = var.p-ip
  name                = each.value.name
  resource_group_name = each.value.rgn
  location            = "centralindia"
  allocation_method   = "Static"
  sku                 = "Standard"
}

resource "azurerm_bastion_host" "bastion" {
  for_each            = var.bastion-h
  name                = each.value.name
  location            = "centralindia"
  resource_group_name = each.value.rgn

  ip_configuration {
    name                 = "configuration"
    subnet_id            = azurerm_subnet.subnet[each.value.subnet_id].id
    public_ip_address_id = azurerm_public_ip.p-ip.id
  }
}