#create a file called as output.tf add this from 2 till 6 then do terraform apply
  output "lb_publicip" {
  description = "this is the public ip of the lb"
  value = azurerm_public_ip.web_lb_ip.ip_address
  #output will get the information from where. it should get it from state file
}
