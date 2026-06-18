resource "azurerm_network_interface" "nic" {
  for_each            = var.nices
  name                = each.value.name
  location            = each.value.location
  resource_group_name = each.value.rgn
  ip_configuration {
    name                          = "internal"
    subnet_id                     = azurerm_subnet.subnet[each.value.subnet_id].id
    private_ip_address_allocation = "Dynamic"
  }
}