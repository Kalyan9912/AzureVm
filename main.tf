resource "azurerm_resource_group" "demorg" {
  name     = "kalyanrg"
  location = "South India"

}
resource "azurerm_virtual_network" "kalyanvnet" {
  name                = "demovnet"
  location            = "South India"
  address_space       = ["10.0.0.0/16"]
  resource_group_name = azurerm_resource_group.demorg.name
}
resource "azurerm_subnet" "kalyansubnet" {
  name                 = "demosubnet"
  resource_group_name  = azurerm_resource_group.demorg.name
  virtual_network_name = azurerm_virtual_network.kalyanvnet.name
  address_prefixes     = ["10.0.0.0/24"]

}
resource "azurerm_linux_virtual_machine" "kalyanvm" {
  name                            = "demoVM"
  location                        = "South India"
  resource_group_name             = azurerm_resource_group.demorg.name
  size                            = "Standard_D2s_v3"
  admin_username                  = "azureuser"
  admin_password                  = "Password@1234"
  disable_password_authentication = false
  network_interface_ids = [
    azurerm_network_interface.kalyannic.id
  ]
  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }
  source_image_reference {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "22_04-lts"
    version   = "latest"
  }
}
resource "azurerm_public_ip" "kalyanpip" {
  name                = "demopublicip"
  location            = "South India"
  resource_group_name = azurerm_resource_group.demorg.name
  allocation_method   = "Static"
  sku                 = "Standard"

}
resource "azurerm_network_interface" "kalyannic" {
  name                = "demonic"
  location            = "South India"
  resource_group_name = azurerm_resource_group.demorg.name
  ip_configuration {
    name                          = "internal"
    subnet_id                     = azurerm_subnet.kalyansubnet.id
    private_ip_address_allocation = "Dynamic"

    public_ip_address_id = azurerm_public_ip.kalyanpip.id
  }

}
