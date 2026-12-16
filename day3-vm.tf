#create a new file vm.tf copy from line 2 till 30
  resource "azurerm_linux_virtual_machine" "web_vm" {
 name                = "${local.prefix}-webvm"
  location            = azurerm_resource_group.my-rg.location 
  resource_group_name = azurerm_resource_group.my-rg.name 
  size                = "Standard_D2als_v6"
  admin_username      = "azureuser"
  network_interface_ids = [
    azurerm_network_interface.web_nic.id,
  ]

  admin_ssh_key {
    username   = "azureuser"
    public_key = file("${path.module}/ssh-keys/terraform-azure.pem.pub")
    #this is an meta argument in terraform used to look for your file in current directory
  }

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
     publisher = "Canonical"
    offer     = "ubuntu-24_04-lts"
    sku       = "ubuntu-pro"
    version   = "latest"
  }
  custom_data = filebase64("${path.module}/app.sh")
}

#exercise
  1. once the vm get deploymed go to your resource group you will see the virtual machine
  2. click on it you can see the public ip copy the public ip in the browser you can see the test page
  3. lets login inside the virtual machine also 
  cd ssh-keys
  #please change the public ip to your vm public ip
  ssh -i .\terraform-azure.pem azureuser@20.163.212.13 
  #once you login inside the vm 
  curl localhost
  ##this will show the same test page
  exit
  cd ..
