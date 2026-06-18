
resource "azurerm_subnet_network_security_group_association" "nsg-asso" {
  for_each = var.associations

  subnet_id                 = azurerm_subnet.subnet[each.value.subnet_id].id
  network_security_group_id = azurerm_network_security_group.nsg[each.value.nsg_key].id
}
